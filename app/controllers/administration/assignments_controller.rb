# Asignar y terminar asignaciones desde la vista de administración (T1.3 de
# GL-04; P-58 a P-61 y P-63). La elegibilidad se valida en el servidor, no
# solo en el selector, y cada asignación registra quién la creó.
module Administration
  class AssignmentsController < BaseController
    CHOOSE_FROM_LIST = "Elegí un líder de la lista.".freeze
    INACTIVE_PERSON = "No se asignan líderes a una persona inactiva.".freeze

    def create
      person = administered_people.find(params[:id])
      leader = administered_accounts.find_by(id: params.dig(:assignment, :leader_id))

      return render_person_page(person, status: :unprocessable_content, assignment_error: INACTIVE_PERSON) unless person.active?
      unless AssignmentEligibility.new(admin: Current.user, person: person).allowed?(leader)
        return render_person_page(person, status: :unprocessable_content, assignment_error: CHOOSE_FROM_LIST)
      end
      return render_duplicate(person, leader) if Assignment.active_between?(leader, person)

      begin
        # Punto de guardado propio: si el índice rechaza un par repetido
        # simultáneo, la transacción de la petición sigue utilizable (P-61).
        Assignment.transaction(requires_new: true) do
          Assignment.create!(leader: leader, person: person, started_at: Time.current, assigned_by: Current.user)
        end
      rescue ActiveRecord::RecordNotUnique
        return render_duplicate(person, leader)
      end

      redirect_to administration_person_path(person), notice: "Asignación creada."
    end

    # Terminar (P-60): actualización condicionada a `ended_at IS NULL`, así
    # dos pedidos no pisan la fecha de fin. Si ya estaba terminada, vuelve a
    # la ficha sin aviso ni error (A, como P-25).
    def finish
      assignment = administered_assignments.find(params[:id])
      now = Time.current
      ended = Assignment.active.where(id: assignment.id).update_all(ended_at: now, updated_at: now)

      if ended == 1
        redirect_to administration_person_path(assignment.person_id), notice: "Asignación terminada."
      else
        redirect_to administration_person_path(assignment.person_id)
      end
    end

    private
      def render_duplicate(person, leader)
        render_person_page(person, status: :unprocessable_content, assignment_error: "#{leader.name} ya está asignado a esta persona.")
      end
  end
end
