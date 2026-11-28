# Asignación de una cuenta líder a una persona (GL-03). Activa mientras no
# tenga fecha de fin. La unicidad por par la garantiza la base (P-8).
class Assignment < ApplicationRecord
  belongs_to :leader, class_name: "User"
  belongs_to :person

  validates :started_at, presence: true
  # T1.2 de GL-04 (P-73): solo una cuenta activa recibe una asignación
  # nueva; ni una invitada que todavía no aceptó ni una desactivada (M443).
  # Solo al crear: desactivar una cuenta no termina ni cambia sus
  # asignaciones existentes (spec `assignments`).
  validate :leader_active, on: :create

  scope :active, -> { where(ended_at: nil) }

  private
    def leader_active
      return if leader.nil? || leader.active?

      message = leader.deactivated_at ? "Esa cuenta está desactivada." : "Esa cuenta todavía no aceptó su invitación."
      errors.add(:leader, message)
    end
end
