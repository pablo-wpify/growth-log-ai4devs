# Aceptar una invitación (T1.2 de GL-04; P-66, P-69 y P-70).
#
# Recibe el código que la persona escribió en la página de aceptación y
# que llegó en el cuerpo de un POST (GL-22). Un código sirve solo si la
# configuración de dominios es válida, la invitación existe, no se usó ni se
# revocó, no venció, su dominio tiene un período abierto desde antes de
# emitirla y la cuenta sigue invitada. Si no, el estado es :invalid_link,
# sin distinguir la causa.
#
# Aceptar fija la contraseña de esa cuenta, y nada más: no cambia el correo
# ni toca otra cuenta. La invitación se marca usada con una actualización
# condicionada en la misma transacción, así un segundo uso, también
# simultáneo, no la acepta.
class InvitationAcceptance
  Result = Data.define(:status, :user) do
    def accepted? = status == :accepted
  end

  def initialize(code)
    @token = Invitation.normalize_code(code)
  end

  # El código normalizado, para reenviarlo en el cuerpo del formulario de
  # contraseña; nunca en una URL.
  def code
    @token
  end

  # La invitación vigente, o nil. Reconcilia antes (M434).
  def find
    ActiveRecord::Base.transaction { usable_invitation(Time.current) }
  end

  def accept(password:, password_confirmation:)
    ActiveRecord::Base.transaction do
      now = Time.current
      invitation = usable_invitation(now)
      next Result.new(status: :invalid_link, user: nil) unless invitation

      user = invitation.user
      user.password = password.to_s
      user.password_confirmation = password_confirmation.to_s
      next Result.new(status: :invalid_password, user: user) unless user.valid?(:invitation_acceptance)

      used = Invitation.pending.where(id: invitation.id).where("expires_at > ?", now).update_all(used_at: now, updated_at: now)
      unless used == 1
        user.restore_attributes
        next Result.new(status: :invalid_link, user: nil)
      end

      user.save!(context: :invitation_acceptance)
      Result.new(status: :accepted, user: user)
    end
  end

  private
    def usable_invitation(now)
      return if @token.blank?
      return if InvitationDomains.reconcile!(now: now).invalid?

      invitation = Invitation.find_by_token(@token)
      return unless invitation&.pending?
      return if invitation.expired?(at: now)
      return unless invitation.user.invited?
      return unless InvitationDomains.acceptable?(invitation)

      invitation
    end
end
