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

  # T1.3 de GL-04 (P-57 y P-60): estado de la persona en texto, fechas de
  # las asignaciones como dd/mm/aaaa en la zona de la aplicación y quién
  # creó cada asignación.
  def person_status_label(person)
    person.active? ? "Activa" : "Inactiva"
  end

  def administration_date(time)
    time.in_time_zone.strftime("%d/%m/%Y")
  end

  # GL-28 (P-102): fecha y hora de una compartición, para distinguir dos del
  # mismo autor con el mismo destinatario sobre la misma persona.
  def administration_date_time(time)
    time.in_time_zone.strftime("%d/%m/%Y %H:%M")
  end

  def assignment_creator_label(assignment)
    assignment.assigned_by ? "Creada por #{assignment.assigned_by.name}" : "Sin registro de quién la creó"
  end

  def active_leaders_label(person)
    names = person.assignments.select { |assignment| assignment.ended_at.nil? }.map { |assignment| assignment.leader.name }.sort
    names.any? ? "Líderes: #{names.join(", ")}" : "Sin líderes asignados"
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
