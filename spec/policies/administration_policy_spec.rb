require "rails_helper"

# Vista de administración (T1.2 de GL-04; D1 y PP-8). T1.3 reutiliza la
# política sin cambios (tarea 1.1): estas pruebas caracterizan la regla ya
# publicada y su alcance aplicado a las personas y las asignaciones.
RSpec.describe AdministrationPolicy do
  let!(:admin) { create_admin }
  let!(:leader) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo") }
  let!(:inactive) { create_person(name: "Delia Pausa", active: false) }

  before { assign(leader, ada) }

  def manage?(user)
    described_class.new(user, nil).manage?
  end

  def scope_for(user, model)
    described_class::Scope.new(user, model.all).resolve
  end

  it "permite a una administradora activa, también sin asignaciones" do
    expect(admin.assignments).to be_empty
    expect(manage?(admin)).to be(true)
  end

  it "deniega a un líder, aunque tenga asignaciones" do
    expect(manage?(leader)).to be(false)
  end

  it "deniega a una administradora desactivada" do
    admin.update!(deactivated_at: Time.current)

    expect(manage?(admin)).to be(false)
  end

  it "deniega sin cuenta" do
    expect(manage?(nil)).to be(false)
  end

  it "el alcance de personas contiene todas, activas e inactivas, solo para una administradora activa" do
    expect(scope_for(admin, Person)).to contain_exactly(ada, inactive)
    expect(scope_for(leader, Person)).to be_empty
    expect(scope_for(nil, Person)).to be_empty
  end

  it "el alcance de asignaciones contiene todas solo para una administradora activa" do
    expect(scope_for(admin, Assignment)).to contain_exactly(Assignment.sole)
    expect(scope_for(leader, Assignment)).to be_empty
    admin.update!(deactivated_at: Time.current)
    expect(scope_for(admin, Assignment)).to be_empty
  end
end
