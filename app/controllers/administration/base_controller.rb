# Base de la vista de administración (T1.2 de GL-04; D1, PP-8 y P-72). Cada
# acción toma la decisión de AdministrationPolicy antes de leer nada: a
# quien no es administradora activa le responde 404, también por URL
# directa y en las acciones que escriben. Las lecturas usan el alcance de
# administración. Nada de esta vista consulta feedback.
module Administration
  class BaseController < ApplicationController
    before_action :authorize_administration

    private
      def authorize_administration
        authorize :administration, :manage?
      end

      def administered_accounts
        policy_scope(User, policy_scope_class: AdministrationPolicy::Scope)
      end

      # T1.3 de GL-04: personas y asignaciones, por el mismo alcance de
      # administración, sin PersonPolicy ni el alcance de entradas.
      def administered_people
        policy_scope(Person, policy_scope_class: AdministrationPolicy::Scope)
      end

      def administered_assignments
        policy_scope(Assignment, policy_scope_class: AdministrationPolicy::Scope)
      end

      # GL-28 (I8): comparticiones por el mismo alcance de administración,
      # sin FeedbackEntryPolicy ni el alcance de entradas.
      def administered_shares
        policy_scope(FeedbackEntryShare, policy_scope_class: AdministrationPolicy::Scope)
      end

      # Ficha de administración de una persona (P-57), también con 422
      # cuando falla asignar (P-63). Nada de esto consulta feedback.
      def render_person_page(person, status: :ok, assignment_error: nil)
        assignments = person.assignments.includes(:leader, :assigned_by).order(:started_at, :id)
        @person = person
        @active_assignments = assignments.select { |assignment| assignment.ended_at.nil? }
        @ended_assignments = assignments.reject { |assignment| assignment.ended_at.nil? }
        @eligible_leaders = person.active? ? AssignmentEligibility.new(admin: Current.user, person: person).leaders.to_a : []
        @assignment_error = assignment_error
        render "administration/people/show", status: status
      end

      # Cuenta invitada del alcance de administración; las activas o
      # desactivadas responden 404, porque no se corrigen ni se reenvían.
      def invited_account
        account = administered_accounts.find(params[:id])
        raise ActiveRecord::RecordNotFound unless account.invited?

        account
      end

      # Datos del listado de cuentas, que también se muestra con 422 cuando
      # falla reenviar o enviar una invitación.
      def load_accounts_index(configuration: InvitationDomains.reconcile!)
        @configuration = configuration
        @accounts = administered_accounts.includes(:invitations).order(:name, :id)
        @retired_periods = InvitationDomainPeriod.closed.order(allowed_until: :desc, domain: :asc)
      end

      def render_accounts_index_with(errors)
        load_accounts_index
        @alerts = errors
        render "administration/accounts/index", status: :unprocessable_content
      end
  end
end
