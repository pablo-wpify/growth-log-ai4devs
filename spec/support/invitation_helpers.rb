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

  # El enlace del correo capturado, y su token.
  def invitation_link_from(mail)
    mail.text_part.body.decoded[%r{https?://\S+/invitaciones/aceptar\?token=\S+}]
  end

  def invitation_token_from(mail)
    Rack::Utils.parse_query(URI(invitation_link_from(mail)).query).fetch("token")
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
