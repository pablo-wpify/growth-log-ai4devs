# Textos de la vista de administración de cuentas (T1.2 de GL-04). Nunca
# muestran contraseñas, tokens ni datos de feedback.
module AdministrationHelper
  ACCOUNT_STATUS_LABELS = { invited: "Invitada", active: "Activa", deactivated: "Desactivada" }.freeze
  REVOCATION_LABELS = {
    "dominio_retirado" => "anulada porque su dominio se retiró",
    "envio_fallido" => "anulada porque falló el envío",
    "reenviada" => "reemplazada",
    "correo_corregido" => "reemplazada al corregir el correo"
  }.freeze

  def account_role_label(user)
    user.admin? ? "Administradora" : "Líder"
  end

  def account_status_label(user)
    ACCOUNT_STATUS_LABELS.fetch(user.account_status)
  end

  # Estado de la última invitación de una cuenta invitada.
  def invitation_status_label(user, at: Time.current)
    invitation = user.invitations.max_by(&:created_at)
    return "Sin invitación" unless invitation

    if invitation.revoked_at
      "Sin invitación vigente: #{REVOCATION_LABELS.fetch(invitation.revocation_reason)}"
    elsif invitation.expired?(at: at)
      "Invitación vencida"
    else
      "Invitación vigente hasta el #{invitation.expires_at.in_time_zone.strftime("%d/%m/%Y a las %H:%M")}"
    end
  end

  def revoked_invitations_label(count)
    count == 1 ? "1 invitación revocada" : "#{count} invitaciones revocadas"
  end

  # Errores de un campo, junto al campo, como en las entradas (P-63).
  def form_field_errors(form, attribute)
    messages = form.errors.messages_for(attribute)
    return if messages.empty?

    tag.p(messages.to_sentence, class: "field-error", id: "#{attribute}-error")
  end

  def form_error_summary(form, extra = [])
    messages = Array(extra) + form.errors.map(&:message)
    return if messages.empty?

    tag.div(class: "error-summary", role: "alert") do
      tag.ul { safe_join(messages.uniq.map { |message| tag.li(message) }) }
    end
  end
end
