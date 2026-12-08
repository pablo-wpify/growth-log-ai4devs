# Ayudas de prueba para T1.2 de GL-04 (invitaciones). Solo datos ficticios:
# correos en example.test y tokens generados por la aplicación en cada
# prueba. La lista de dominios permitidos es una variable de entorno (P-67);
# cada ejemplo empieza con `example.test` y la restaura al terminar.
module InvitationHelpers
  DOMAINS_VARIABLE = "GROWTH_LOG_INVITATION_DOMAINS".freeze

  def configure_invitation_domains(value)
    if value.nil?
      ENV.delete(DOMAINS_VARIABLE)
    else
      ENV[DOMAINS_VARIABLE] = value
    end
  end

  def create_admin(email_address: "ana.admin@example.test", name: "Ana Admin", **attributes)
    create_user(email_address: email_address, name: name, admin: true, **attributes)
  end

  # Cuenta invitada sin pasar por la interfaz, con su invitación vigente.
  # Devuelve [cuenta, invitación, token].
  def create_invited_account(invited_by:, email_address: "lara.lider@example.test", name: "Lara Líder", admin: false, at: Time.current)
    user = User.create_invited!(email_address: email_address, name: name, admin: admin)
    invitation, token = Invitation.issue!(user: user, invited_by: invited_by, now: at)
    [ user, invitation, token ]
  end

  def invitation_mails
    ActionMailer::Base.deliveries
  end

  # El enlace genérico del correo capturado (GL-22): sin código en la URL.
  def invitation_link_from(mail)
    mail.text_part.body.decoded[%r{https?://\S+/invitaciones/aceptar\S*}]
  end

  # Todas las URL del correo, en el texto y en los `href` del HTML.
  def invitation_urls_from(mail)
    text = mail.text_part.body.decoded.scan(%r{https?://\S+})
    html = Nokogiri::HTML(mail.html_part.body.decoded).css("a[href]").map { |link| link["href"] }
    (text + html).uniq
  end

  # El código de un solo uso, tal como lo muestra el correo (en grupos).
  def invitation_code_from(mail)
    mail.text_part.body.decoded[/\b[0-9a-z]{4}(?:-[0-9a-z]{4}){12}\b/]
  end

  # Ingresar el código en la página de aceptación (POST, en el cuerpo).
  def submit_invitation_code(code)
    post "/invitaciones/aceptar", params: { invitation_code: code }
  end

  # Activar la cuenta con el código y la contraseña (POST, en el cuerpo).
  def activate_invitation(code, password:, confirmation: password, **extra)
    post "/invitaciones/activar", params: { invitation_code: code, password: password, password_confirmation: confirmation, **extra }
  end
end

RSpec.configure do |config|
  config.include InvitationHelpers

  config.around do |example|
    original = ENV[InvitationHelpers::DOMAINS_VARIABLE]
    ENV[InvitationHelpers::DOMAINS_VARIABLE] = "example.test"
    ActionMailer::Base.deliveries.clear
    example.run
  ensure
    original.nil? ? ENV.delete(InvitationHelpers::DOMAINS_VARIABLE) : ENV[InvitationHelpers::DOMAINS_VARIABLE] = original
  end
end
