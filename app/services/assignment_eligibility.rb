# Líderes que una administradora puede asignar a una persona (T1.3 de
# GL-04; P-58 B+C y R3, M440 y M441). Cuentas activas sin asignación activa
# con esa persona, incluidas otras administradoras, excepto:
#
# - la propia cuenta (B);
# - las cuentas cuya invitación original emitió ella: la primera de la
#   cuenta, aunque otra la haya reenviado o corregido después;
# - las cuentas cuyo correo corrigió ella: emitió la invitación siguiente a
#   una revocada con el motivo `correo_corregido` (R3).
#
# Quien solo reenvió puede asignar. Las cuentas sin invitación (la
# administradora inicial, los datos ficticios y la demo) no tienen
# exclusión por invitación. La misma regla vale para el selector y al crear.
class AssignmentEligibility
  def initialize(admin:, person:)
    @admin = admin
    @person = person
  end

  def leaders
    User.active
      .where.not(id: excluded_ids)
      .where.not(id: @person.assignments.active.select(:leader_id))
      .order(:name, :id)
  end

  # Si la cuenta se puede ofrecer y asignar, sin contar una asignación
  # activa repetida, que tiene su propio mensaje (P-61).
  def allowed?(leader)
    leader.present? && leader.active? && excluded_ids.exclude?(leader.id)
  end

  private
    def excluded_ids
      @excluded_ids ||= [ @admin.id, *invited_or_corrected_by_admin ].uniq
    end

    def invited_or_corrected_by_admin
      # Solo las cuentas con alguna invitación emitida por ella.
      candidates = Invitation.where(user_id: Invitation.where(invited_by_id: @admin.id).select(:user_id))
      candidates.order(:created_at, :id).group_by(&:user_id).filter_map do |user_id, invitations|
        user_id if issued_original?(invitations) || corrected_email?(invitations)
      end
    end

    def issued_original?(invitations)
      invitations.first.invited_by_id == @admin.id
    end

    def corrected_email?(invitations)
      invitations.each_cons(2).any? do |previous, following|
        previous.revocation_reason == "correo_corregido" && following.invited_by_id == @admin.id
      end
    end
end
