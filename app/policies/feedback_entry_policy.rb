# Acceso a las entradas de feedback (GL-06; P-7, P-9, P-20; PP-3, PP-4, PP-9;
# GL-19: D2, PP-5, P-79 a P-87).
# - Leer: ser el autor, o el destinatario de una compartición vigente (sin
#   revocar, con su asignación ligada activa y la persona activa). La lectura
#   del autor no depende de la asignación ni del estado de la persona (PP-9,
#   AM-1).
# - Escribir (crear, editar, marcar como lista) y compartir: ser el autor y
#   que la persona esté en el alcance de personas de GL-03, que ya exige
#   asignación activa y persona activa. Compartir, además, una entrada lista.
# - Revocar: el autor, aun sin asignación (PP-9, AM-1, P-86).
# El rol de administrador no aparece en ninguna condición (PP-8): no lee,
# no comparte ni revoca (la revocación administrativa es I8).
class FeedbackEntryPolicy < ApplicationPolicy
  # GL-25: el feed lo ve toda cuenta identificada; qué entradas aparecen lo
  # decide el alcance (Scope), no esta regla.
  def index? = user.present?
  def show? = author? || shared_with_user?
  def create? = author? && writable_person?
  def update? = author? && writable_person?
  def mark_ready? = update?
  def share? = update? && record.ready?
  def revoke_share? = author?

  class Scope < ApplicationPolicy::Scope
    def resolve
      return scope.none unless user

      scope.where(author: user).or(scope.where(id: FeedbackEntryShare.vigente.where(recipient: user).select(:feedback_entry_id)))
    end
  end

  private
    def author?
      user.present? && record.author_id == user.id
    end

    def shared_with_user?
      user.present? && FeedbackEntryShare.vigente.exists?(feedback_entry_id: record.id, recipient_id: user.id)
    end

    def writable_person?
      PersonPolicy::Scope.new(user, Person.all).resolve.exists?(record.person_id)
    end
end
