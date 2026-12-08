# Aceptación de una invitación (T1.2 de GL-04; P-68 a P-70; adaptada en
# GL-22). Pública: la regla es el código, no una política, y la excepción se
# declara por acción.
#
# - El correo lleva un enlace genérico y un código de un solo uso. La página
#   (GET) solo muestra el formulario del código: no busca, no acepta ni
#   consume invitaciones, e ignora cualquier parámetro de la consulta.
# - El código viaja solo en el cuerpo de dos POST: `verify` muestra la
#   cuenta y el formulario de contraseña sin usar la invitación, y `create`
#   la acepta. Nunca en la ruta, la consulta, el fragmento ni una
#   redirección; el log lo escribe filtrado (`invitation_code`).
# - Todo código inválido responde el mismo 404 con el mismo mensaje, sin
#   nombrar la cuenta ni la causa.
# - Con la sesión de otra cuenta abierta, se pide cerrarla y no se ofrece el
#   formulario; la sesión y la invitación no cambian.
# - Al aceptar se vuelve al inicio de sesión sin iniciar sesión (P-69).
# - Límite por IP (E4), `same-origin` y `no-store` en todas sus respuestas.
#   `same-origin` (GL-22) no envía la URL a otros sitios y deja que el
#   navegador mande el origen real en los POST de sus propios formularios:
#   con `no-referrer` manda `Origin: null` y la protección CSRF de Rails, que
#   verifica el origen además del token, rechaza el envío. La URL de estas
#   páginas no lleva el código, así que el `Referer` del propio sitio no lo
#   expone.
class InvitationAcceptancesController < ApplicationController
  INVALID_CODE_MESSAGE = "Este código de invitación no es válido o venció. Pedile uno nuevo a quien te invitó.".freeze
  TOO_MANY_ATTEMPTS_MESSAGE = "Demasiados intentos. Probá de nuevo en unos minutos.".freeze

  allow_unauthenticated_access only: %i[ show verify create ]
  # Sin cuenta identificada no hay a quién autorizar. Excepción por acción.
  skip_after_action :verify_authorized, :verify_policy_scoped, only: %i[ show verify create ]

  before_action :protect_acceptance_page

  # Por IP: 10 pedidos en una ventana fija de 3 minutos, con el mismo almacén
  # que el inicio de sesión. La clave usa el SHA-256 de la IP.
  rate_limit to: 10, within: 3.minutes, only: %i[ show verify create ], name: "invitation-ip",
    by: -> { Digest::SHA256.hexdigest(request.remote_ip.to_s) },
    store: LoginAttemptStore.new,
    with: -> { render_too_many_attempts }

  def show
    render(:signed_in) if authenticated?
  end

  def verify
    acceptance = InvitationAcceptance.new(params[:invitation_code])
    invitation = acceptance.find
    return render_invalid_code unless invitation
    return render(:signed_in) if authenticated?

    @user = invitation.user
    @code = acceptance.code
    render :password
  end

  def create
    acceptance = InvitationAcceptance.new(params[:invitation_code])
    if authenticated?
      return acceptance.find ? render(:signed_in) : render_invalid_code
    end

    result = acceptance.accept(password: params[:password], password_confirmation: params[:password_confirmation])
    case result.status
    when :accepted
      redirect_to new_session_path, notice: "Tu cuenta está activa. Iniciá sesión.", status: :see_other
    when :invalid_password
      @user = result.user
      @code = acceptance.code
      render :password, status: :unprocessable_content
    else
      render_invalid_code
    end
  end

  private
    def protect_acceptance_page
      response.headers["Referrer-Policy"] = "same-origin"
      no_store
    end

    def render_invalid_code
      render :invalid, status: :not_found
    end

    def render_too_many_attempts
      render :too_many_attempts, status: :too_many_requests
    end
end
