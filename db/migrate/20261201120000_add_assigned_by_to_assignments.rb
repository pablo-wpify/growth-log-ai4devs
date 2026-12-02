# Quién creó cada asignación (T1.3 de GL-04; P-58 C, M440). La vista de
# administración la completa siempre; queda nula en las asignaciones de
# procedimientos internos (datos ficticios, demo) y en las anteriores a esta
# migración, y no cambia al terminar la asignación. Es la única migración de
# T1.3: el índice de P-61 y la restricción de fechas de P-60 ya existen.
class AddAssignedByToAssignments < ActiveRecord::Migration[8.1]
  def change
    add_reference :assignments, :assigned_by, null: true, foreign_key: { to_table: :users }
  end
end
