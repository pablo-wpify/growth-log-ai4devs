# Personas en la vista de administración (T1.3 de GL-04; P-56, P-57, P-62 y
# P-63): listado, ficha, crear y editar. Solo administradoras activas
# (BaseController); nada de esta vista consulta feedback.
module Administration
  class PeopleController < BaseController
    def index
      @people = administered_people.includes(assignments: :leader).order(:name, :id)
    end

    def show
      render_person_page(administered_people.find(params[:id]))
    end

    def new
      @person = administered_people.new
    end

    def create
      @person = administered_people.new(person_params)

      if @person.save
        redirect_to administration_person_path(@person), notice: "Persona creada."
      else
        render :new, status: :unprocessable_content
      end
    end

    def edit
      @person = administered_people.find(params[:id])
    end

    def update
      @person = administered_people.find(params[:id])

      if @person.update(person_params)
        redirect_to administration_person_path(@person), notice: "Persona actualizada."
      else
        render :edit, status: :unprocessable_content
      end
    end

    # Baja y reactivación (GL-18, T7.1; P-74, P-77 y P-78). Solo cambian
    # `active`: las asignaciones y las entradas no se tocan, así que al
    # reactivar los líderes con asignación activa recuperan el acceso por
    # las reglas vigentes. Sin registro de quién ni cuándo (P-77).
    def deactivate
      change_active_state(false) { |person| "#{person.name} quedó inactiva. Sus líderes ya no acceden a su ficha." }
    end

    def reactivate
      change_active_state(true) { |person| "#{person.name} quedó activa. Sus líderes asignados vuelven a acceder." }
    end

    private
      # El estado no se edita desde el formulario: solo nombre, rol y equipo.
      # La baja y la reactivación tienen sus propias acciones (GL-18).
      def person_params
        params.fetch(:person, {}).permit(:name, :role, :team)
      end

      # Actualización condicionada al estado contrario, como terminar una
      # asignación (P-60): si ya estaba en el estado pedido, vuelve a la
      # ficha sin aviso ni error, y dos pedidos simultáneos no se pisan.
      def change_active_state(active)
        person = administered_people.find(params[:id])
        changed = Person.where(id: person.id, active: !active).update_all(active: active, updated_at: Time.current)

        if changed == 1
          redirect_to administration_person_path(person), notice: yield(person)
        else
          redirect_to administration_person_path(person)
        end
      end
  end
end
