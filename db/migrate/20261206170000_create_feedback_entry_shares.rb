# Comparticiones de entradas (GL-19, T4.1; D2, AM-3, ADR-4, P-79, P-81 y
# P-87). Una fila por entrada y destinatario, ligada a la asignación activa
# del destinatario al compartir: al terminar esa asignación la lectura se
# corta, y una reasignación crea otra asignación que no coincide. Revocar
# registra cuándo y quién, sin borrar la fila; el motivo de ADR-4 queda para
# la revocación administrativa (I8). El índice único parcial evita dos
# comparticiones sin revocar de la misma entrada con la misma asignación.
class CreateFeedbackEntryShares < ActiveRecord::Migration[8.1]
  def change
    create_table :feedback_entry_shares do |t|
      t.references :feedback_entry, null: false, foreign_key: true, index: false
      t.references :recipient, null: false, foreign_key: { to_table: :users }
      t.references :assignment, null: false, foreign_key: true
      t.references :shared_by, null: false, foreign_key: { to_table: :users }
      t.datetime :revoked_at
      t.references :revoked_by, null: true, foreign_key: { to_table: :users }
      t.timestamps
    end

    add_index :feedback_entry_shares, %i[feedback_entry_id assignment_id], unique: true, where: "revoked_at IS NULL",
              name: "index_feedback_entry_shares_one_open_per_assignment"
    add_index :feedback_entry_shares, :feedback_entry_id
    add_check_constraint :feedback_entry_shares, "recipient_id <> shared_by_id", name: "feedback_entry_shares_recipient_not_author"
    add_check_constraint :feedback_entry_shares, "(revoked_at IS NULL) = (revoked_by_id IS NULL)", name: "feedback_entry_shares_revocation_complete"
  end
end
