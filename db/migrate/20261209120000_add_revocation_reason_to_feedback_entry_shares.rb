# Motivo de la revocación administrativa (GL-28; I8, T8.1; AM-3, ADR-4,
# P-105). Texto libre como el contexto de una entrada: sin límite de largo y
# sin espacios solos. Solo existe en una compartición revocada; la
# revocación del autor sigue sin motivo (P-81).
class AddRevocationReasonToFeedbackEntryShares < ActiveRecord::Migration[8.1]
  def change
    add_column :feedback_entry_shares, :revocation_reason, :text
    add_check_constraint :feedback_entry_shares,
                         "revocation_reason IS NULL OR (revoked_at IS NOT NULL AND btrim(revocation_reason) <> '')",
                         name: "feedback_entry_shares_revocation_reason_present"
  end
end
