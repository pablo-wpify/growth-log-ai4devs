# Vista de administración (T1.2 de GL-04; D1 y PP-8). Solo una cuenta
# administradora activa, sin depender de sus asignaciones. Administrar no da
# acceso a feedback: esta política no participa de PersonPolicy ni de
# FeedbackEntryPolicy. T1.3 la reutiliza sin cambios.
class AdministrationPolicy < ApplicationPolicy
  def manage?
    user.present? && user.active? && user.admin?
  end

  # Cuentas que la administración puede ver: todas, o ninguna para quien no
  # administra.
  class Scope < ApplicationPolicy::Scope
    def resolve
      AdministrationPolicy.new(user, nil).manage? ? scope.all : scope.none
    end
  end
end
