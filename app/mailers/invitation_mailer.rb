# Correo de invitación (T1.2 de GL-04; P-71 y requisito «Correo de
# invitación sin datos sensibles»). Contiene solo el nombre de la cuenta, el
# enlace y su vencimiento: nunca contraseñas, datos de personas acompañadas
# ni feedback. El token llega en memoria y solo vive en el enlace.
class InvitationMailer < ApplicationMailer
  def invitation(user:, token:, expires_at:)
    @name = user.name
    @url = invitation_acceptance_url(token: token)
    @expires_at = expires_at.in_time_zone.strftime("%d/%m/%Y a las %H:%M")

    mail to: user.email_address, subject: "Tu invitación a Growth Log"
  end
end
