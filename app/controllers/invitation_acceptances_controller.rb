# Aceptación de una invitación (T1.2 de GL-04; P-68 a P-70). Pública: la
# regla es el token, no una política, y la excepción se declara por acción.
#
# - Todo enlace inválido responde el mismo 404 con el mismo mensaje, sin
#   nombrar la cuenta ni la causa.
# - Con la sesión de otra cuenta abierta, se pide cerrarla y no se ofrece el
#   formulario; la sesión y la invitación no cambian.
# - Al aceptar se vuelve al inicio de sesión sin iniciar sesión (P-69).
# - Límite por IP (E4), `no-referrer` y `no-store` en todas sus respuestas.
class InvitationAcceptancesController < ApplicationController
  INVALID_LINK_MESSAGE = "Este enlace de invitación no es válido o venció. Pedile uno nuevo a quien te invitó.".freeze
  TOO_MANY_ATTEMPTS_MESSAGE = "Demasiados intentos. Probá de nuevo en unos minutos.".freeze

  allow_unauthenticated_access only: %i[ show update ]
  # Sin cuenta identificada no hay a quién autorizar. Excepción por acción.
  skip_after_action :verify_authorized, :verify_policy_scoped, only: %i[ show update ]

  before_action :protect_link_page

  # Por IP: 10 pedidos en una ventana fija de 3 minutos, con el mismo almacén
  # que el inicio de sesión. La clave usa el SHA-256 de la IP.
  rate_limit to: 10, within: 3.minutes, only: %i[ show update ], name: "invitation-ip",
    by: -> { Digest::SHA256.hexdigest(request.remote_ip.to_s) },
    store: LoginAttemptStore.new,
    with: -> { render_too_many_attempts }

  def show
    invitation = InvitationAcceptance.new(params[:token]).find
    return render_invalid_link unless invitation
    return render(:signed_in) if authenticated?

    @user = invitation.user
    @token = params[:token]
  end

  def update
    acceptance = InvitationAcceptance.new(params[:token])
    if authenticated?
      return acceptance.find ? render(:signed_in) : render_invalid_link
    end

    result = acceptance.accept(password: params[:password], password_confirmation: params[:password_confirmation])
    case result.status
    when :accepted
      redirect_to new_session_path, notice: "Tu cuenta está activa. Iniciá sesión.", status: :see_other
    when :invalid_password
      @user = result.user
      @token = params[:token]
      render :show, status: :unprocessable_content
    else
      render_invalid_link
    end
  end

  private
    def protect_link_page
      response.headers["Referrer-Policy"] = "no-referrer"
      no_store
    end

    def render_invalid_link
      render :invalid, status: :not_found
    end

    def render_too_many_attempts
      render :too_many_attempts, status: :too_many_requests
    end
end
