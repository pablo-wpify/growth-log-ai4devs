# Compartición de una entrada lista con otro líder (GL-19; D2, ADR-4, P-79,
# P-80 y P-87). Ligada a la asignación activa del destinatario al compartir;
# la lectura exige que esa asignación siga activa y la persona esté activa.
# Revocar registra cuándo y quién, sin borrar la fila.
class FeedbackEntryShare < ApplicationRecord
  belongs_to :feedback_entry
  belongs_to :recipient, class_name: "User"
  belongs_to :assignment
  belongs_to :shared_by, class_name: "User"
  belongs_to :revoked_by, class_name: "User", optional: true

  validate :entry_ready, :recipient_not_author, :assignment_of_recipient, on: :create

  scope :unrevoked, -> { where(revoked_at: nil) }

  # Comparticiones que dan lectura hoy: sin revocar, con la asignación ligada
  # activa y la persona activa (P-79, P-80). El destinatario activo lo
  # garantiza la sesión: una cuenta desactivada no inicia sesión.
  scope :vigente, -> { unrevoked.joins(:assignment, feedback_entry: :person).merge(Assignment.active).where(people: { active: true }) }

  # Comparticiones que el autor todavía puede revocar y que cuentan en
  # «Lista · compartida con N»: sin revocar y con la asignación ligada activa.
  scope :open_for_author, -> { unrevoked.joins(:assignment).merge(Assignment.active) }

  # Revoca una sola vez: si ya estaba revocada, no cambia nada (como terminar
  # una asignación, P-60). Devuelve si la revocó.
  def revoke!(by:)
    now = Time.current
    self.class.unrevoked.where(id: id).update_all(revoked_at: now, revoked_by_id: by.id, updated_at: now) == 1
  end

  private
    def entry_ready
      errors.add(:feedback_entry, "Solo se comparte una entrada lista.") unless feedback_entry&.ready?
    end

    def recipient_not_author
      errors.add(:recipient, "No se comparte con el autor.") if feedback_entry && recipient_id == feedback_entry.author_id
    end

    def assignment_of_recipient
      return if assignment && feedback_entry && assignment.ended_at.nil? &&
                assignment.leader_id == recipient_id && assignment.person_id == feedback_entry.person_id

      errors.add(:assignment, "El destinatario tiene que acompañar a la persona.")
    end
end
