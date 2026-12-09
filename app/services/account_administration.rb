# Desactivación y cambio de rol de cuentas (GL-26; I7, T7.2 y T7.3; 1.11,
# 1.12; AM-2 y AM-4; P-98 a P-101). Cada cambio ocurre en una transacción
# con el bloqueo consultivo de InitialAdministrator, que serializa todo
# cambio de administradoras: dos pedidos simultáneos no pueden dejar a la
# instalación sin una administradora activa (AM-4). Desactivar elimina las
# sesiones de la cuenta y no toca entradas ni asignaciones (AM-2).
class AccountAdministration
  LAST_ADMIN = "No se puede desactivar ni quitar el rol a la última administradora activa.".freeze
  OWN_ACCOUNT = "No podés desactivar tu propia cuenta ni cambiar tu propio rol.".freeze
  NOT_ACTIVE = "Solo se pueden desactivar cuentas activas o cambiarles el rol.".freeze

  # changed: se aplicó; unchanged: ya estaba así (sin aviso, como terminar una
  # asignación, P-60); error: el motivo del rechazo.
  Result = Data.define(:account, :status, :error) do
    def changed? = status == :changed
    def unchanged? = status == :unchanged
    def rejected? = status == :rejected
  end

  def self.deactivate(account:, by:)
    new(account, by).deactivate
  end

  def self.change_role(account:, by:, admin:)
    new(account, by).change_role(admin)
  end

  def initialize(account, actor)
    @account = account
    @actor = actor
  end

  def deactivate
    User.transaction do
      InitialAdministrator.acquire_lock!
      account = User.lock.find(@account.id)
      next result(account, :unchanged) if account.deactivated_at
      next reject(account, NOT_ACTIVE) unless account.active?
      next reject(account, LAST_ADMIN) if last_active_admin?(account)
      next reject(account, OWN_ACCOUNT) if account.id == @actor.id

      account.update!(deactivated_at: Time.current)
      Session.where(user: account).delete_all
      result(account, :changed)
    end
  end

  def change_role(admin)
    User.transaction do
      InitialAdministrator.acquire_lock!
      account = User.lock.find(@account.id)
      next reject(account, NOT_ACTIVE) unless account.active?
      next result(account, :unchanged) if account.admin? == admin
      next reject(account, LAST_ADMIN) if !admin && last_active_admin?(account)
      next reject(account, OWN_ACCOUNT) if account.id == @actor.id

      account.update!(admin: admin)
      result(account, :changed)
    end
  end

  private
    def last_active_admin?(account)
      account.admin? && !User.active.where(admin: true).where.not(id: account.id).exists?
    end

    def result(account, status) = Result.new(account:, status:, error: nil)
    def reject(account, error) = Result.new(account:, status: :rejected, error:)
end
