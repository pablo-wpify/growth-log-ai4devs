# Invitaciones de cuentas (T1.2 de GL-04; P-65, P-66 y P-67, M434).
#
# - users.password_digest admite nulos: una cuenta sin contraseña es una
#   cuenta invitada, que no está activa.
# - invitations guarda el resumen SHA-256 del token, nunca el token; como
#   máximo una vigente por cuenta, garantizado por un índice único parcial.
#   Cada invitación registra quién la emitió (M440) y no se borra.
# - invitation_domain_periods recuerda desde cuándo y hasta cuándo estuvo
#   permitido cada dominio, para que un retiro registrado no se deshaga.
#
# Reversible solo si no quedan cuentas invitadas.
class CreateInvitations < ActiveRecord::Migration[8.1]
  def up
    change_column_null :users, :password_digest, true

    create_table :invitations do |t|
      t.references :user, null: false, foreign_key: true, index: false
      t.references :invited_by, null: false, foreign_key: { to_table: :users }
      t.string :token_digest, null: false
      t.string :email_domain, null: false
      t.datetime :expires_at, null: false
      t.datetime :used_at
      t.datetime :revoked_at
      t.string :revocation_reason
      t.timestamps

      t.index :token_digest, unique: true
      t.index :user_id
      t.index :user_id, unique: true, where: "used_at IS NULL AND revoked_at IS NULL",
        name: "index_invitations_one_pending_per_user"
      t.index [ :email_domain, :revoked_at ]
      t.check_constraint "revocation_reason IS NULL OR revocation_reason IN ('reenviada', 'correo_corregido', 'envio_fallido', 'dominio_retirado')",
        name: "invitations_revocation_reason_allowed"
      t.check_constraint "(revoked_at IS NULL) = (revocation_reason IS NULL)",
        name: "invitations_revocation_with_reason"
      t.check_constraint "NOT (used_at IS NOT NULL AND revoked_at IS NOT NULL)",
        name: "invitations_used_or_revoked"
    end

    create_table :invitation_domain_periods do |t|
      t.string :domain, null: false
      t.datetime :allowed_from, null: false
      t.datetime :allowed_until

      t.index :domain, unique: true, where: "allowed_until IS NULL",
        name: "index_invitation_domain_periods_one_open_per_domain"
      t.check_constraint "allowed_until IS NULL OR allowed_until >= allowed_from",
        name: "invitation_domain_periods_until_not_before_from"
    end
  end

  def down
    if select_value("SELECT COUNT(*) FROM users WHERE password_digest IS NULL").to_i.positive?
      raise ActiveRecord::IrreversibleMigration, "Hay cuentas invitadas sin contraseña: no se puede volver a exigir password_digest."
    end

    drop_table :invitation_domain_periods
    drop_table :invitations
    change_column_null :users, :password_digest, false
  end
end
