# Invitación de una cuenta (T1.2 de GL-04; P-65 y P-66).
#
# - La base guarda el SHA-256 del token, nunca el token, que solo viaja en
#   el correo. SHA-256 y no bcrypt porque hay que buscar por el resumen.
# - Vence a las 72 horas de emitirse y sirve una sola vez.
# - Como máximo una vigente (sin usar ni revocar) por cuenta: lo garantiza el
#   índice único parcial index_invitations_one_pending_per_user.
# - Registra quién la emitió, al invitar, al reenviar y al corregir el
#   correo, y no se borra (M440): T1.3 lo usa para la regla de quien invitó.
class Invitation < ApplicationRecord
  TTL = 72.hours
  REVOCATION_REASONS = %w[ reenviada correo_corregido envio_fallido dominio_retirado ].freeze

  belongs_to :user
  belongs_to :invited_by, class_name: "User", inverse_of: :issued_invitations

  validates :token_digest, :email_domain, :expires_at, presence: true
  validates :revocation_reason, inclusion: { in: REVOCATION_REASONS }, allow_nil: true

  before_destroy { throw :abort }

  scope :pending, -> { where(used_at: nil, revoked_at: nil) }

  def self.digest(token)
    Digest::SHA256.hexdigest(token.to_s)
  end

  def self.find_by_token(token)
    return if token.blank?

    find_by(token_digest: digest(token))
  end

  # Emite una invitación para la cuenta y devuelve [invitación, token]. El
  # token no se guarda: solo se devuelve para el correo.
  def self.issue!(user:, invited_by:, now: Time.current)
    token = SecureRandom.urlsafe_base64(32)
    invitation = create!(
      user: user,
      invited_by: invited_by,
      token_digest: digest(token),
      email_domain: InvitationDomains.domain_of(user.email_address),
      expires_at: now + TTL,
      created_at: now,
      updated_at: now
    )
    [ invitation, token ]
  end

  def pending?
    used_at.nil? && revoked_at.nil?
  end

  def expired?(at: Time.current)
    expires_at <= at
  end

  # Revoca solo si sigue pendiente; devuelve si la revocó.
  def revoke!(reason, at: Time.current)
    raise ArgumentError, "motivo de revocación desconocido: #{reason}" unless REVOCATION_REASONS.include?(reason)

    revoked = self.class.pending.where(id: id).update_all(revoked_at: at, revocation_reason: reason, updated_at: at)
    reload
    revoked == 1
  end
end
