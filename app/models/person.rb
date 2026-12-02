# Persona acompañada (GL-03). Su estado activo es independiente de sus
# asignaciones y de las cuentas de sus líderes (P-9).
class Person < ApplicationRecord
  has_many :assignments, dependent: :restrict_with_exception
  has_many :feedback_entries, dependent: :restrict_with_exception

  # T1.3 de GL-04 (P-62): textos sin espacios en los bordes; un rol o un
  # equipo vacíos quedan como no indicados, y el error sale en español.
  normalizes :name, with: ->(value) { value.strip }
  normalizes :role, :team, with: ->(value) { value.strip.presence }

  validates :name, presence: { message: "Indicá el nombre." }

  scope :active, -> { where(active: true) }
end
