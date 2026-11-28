# Período en que un dominio estuvo permitido para invitaciones (T1.2 de
# GL-04; M434). Un período abierto no tiene fin; al registrarse un retiro se
# cierra, y si el dominio vuelve se abre otro. Como máximo uno abierto por
# dominio, garantizado por un índice único parcial.
class InvitationDomainPeriod < ApplicationRecord
  scope :open, -> { where(allowed_until: nil) }
  scope :closed, -> { where.not(allowed_until: nil) }

  # Invitaciones revocadas por el retiro que cerró este período: la
  # reconciliación usa la misma marca de tiempo para las dos cosas.
  def revoked_invitations_count
    return 0 if allowed_until.nil?

    Invitation.where(email_domain: domain, revocation_reason: "dominio_retirado", revoked_at: allowed_until).count
  end
end
