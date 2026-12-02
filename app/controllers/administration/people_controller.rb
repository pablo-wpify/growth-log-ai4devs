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

    private
      # El estado no se edita desde aquí (I7): solo nombre, rol y equipo.
      def person_params
        params.fetch(:person, {}).permit(:name, :role, :team)
      end
  end
end
