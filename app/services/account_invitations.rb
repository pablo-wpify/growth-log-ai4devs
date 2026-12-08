# Invitar, reenviar y corregir el correo de una cuenta invitada (T1.2 de
# GL-04; P-64 a P-68 y P-71).
#
# Cada operación corre en una transacción que primero reconcilia los
# dominios (M434). Crear la cuenta y emitir la invitación se confirman antes
# de enviar el correo; si el envío falla, la invitación queda revocada con
# el motivo `envio_fallido` y se informa el error (P-71). El código solo
# existe en memoria hasta el correo.
#
# Bloqueo de producción (P-71, ADR-8): sin un proveedor de correo
# configurado y verificado no se invita, no se reenvía ni se corrige.
# `config.x.invitations.delivery_ready` es falso en producción hasta
# resolver ADR-8 y revisar los logs del proxy de Render (P-70).
module AccountInvitations
  Result = Data.define(:status, :user, :errors) do
    def success? = status == :sent
  end

  DELIVERY_BLOCKED = "El envío de invitaciones está bloqueado en esta instalación hasta configurar y verificar el correo (ADR-8).".freeze
  DELIVERY_FAILED = "No se pudo enviar el correo de invitación. La invitación quedó anulada; probá reenviarla.".freeze

  module_function

  def delivery_ready?
    Rails.configuration.x.invitations.delivery_ready == true
  end

  # Mensaje que impide operar, o nil si se puede: envío bloqueado o
  # configuración de dominios en estado `ninguno` o inválida.
  def blocker(configuration = InvitationDomains.configuration)
    return DELIVERY_BLOCKED unless delivery_ready?
    return AccountInvitationForm::NO_DOMAINS if configuration.none?
    return AccountInvitationForm::INVALID_CONFIGURATION if configuration.invalid?

    nil
  end

  def invite(form, by:)
    issue_and_deliver(by: by) do |now, configuration|
      next [] unless form.valid?(configuration: configuration)

      user = User.create_invited!(email_address: form.email_address, name: form.name, admin: form.administrator?)
      [ user, Invitation.issue!(user: user, invited_by: by, now: now) ]
    end
  end

  def resend(user, by:)
    issue_and_deliver(by: by) do |now, configuration|
      user.lock!
      next [ AccountInvitationForm::DOMAIN_NOT_ALLOWED ] unless configuration.allows?(InvitationDomains.domain_of(user.email_address))

      user.invitations.pending.each { |invitation| invitation.revoke!("reenviada", at: now) }
      [ user, Invitation.issue!(user: user, invited_by: by, now: now) ]
    end
  end

  def correct_email(form, by:)
    issue_and_deliver(by: by) do |now, configuration|
      user = form.user
      user.lock!
      next [] unless form.valid?(configuration: configuration)

      user.invitations.pending.each { |invitation| invitation.revoke!("correo_corregido", at: now) }
      user.update!(email_address: form.email_address)
      [ user, Invitation.issue!(user: user, invited_by: by, now: now) ]
    end
  end

  # El bloque recibe el momento y la configuración reconciliada, y devuelve
  # [cuenta, [invitación, token]] o una lista de errores generales (vacía si
  # los errores están en los campos del formulario). La reconciliación se
  # confirma aunque la operación no siga.
  def issue_and_deliver(by:)
    now = Time.current
    outcome = ActiveRecord::Base.transaction do
      configuration = InvitationDomains.reconcile!(now: now)
      if (message = blocker(configuration))
        next [ message ]
      end

      yield(now, configuration)
    end

    return Result.new(status: :invalid, user: nil, errors: outcome) if errors?(outcome)

    user, (invitation, token) = outcome
    deliver(user, invitation, token)
  end

  def errors?(value)
    value.is_a?(Array) && value.all?(String)
  end

  def deliver(user, invitation, token)
    # El cuerpo del correo lleva el código (GL-22): el registro de Action
    # Mailer en nivel debug lo escribiría en el log. Se silencia solo ese
    # envío.
    message = InvitationMailer.invitation(user: user, token: token, expires_at: invitation.expires_at)
    logger = ActionMailer::Base.logger
    logger ? logger.silence(Logger::INFO) { message.deliver_now } : message.deliver_now
    Result.new(status: :sent, user: user, errors: [])
  rescue StandardError => error
    Rails.logger.error("Fallo al enviar la invitación #{invitation.id}: #{error.class}")
    invitation.revoke!("envio_fallido")
    Result.new(status: :delivery_failed, user: user, errors: [ DELIVERY_FAILED ])
  end
end
