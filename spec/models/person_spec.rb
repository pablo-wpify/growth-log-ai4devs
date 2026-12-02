require "rails_helper"

RSpec.describe Person, type: :model do
  it "no se guarda sin nombre, ni por el modelo ni en la base" do
    expect(Person.new(name: "")).not_to be_valid
    expect { Person.new.save!(validate: false) }.to raise_error(ActiveRecord::NotNullViolation)
  end

  it "conserva nombre, rol y equipo" do
    person = create_person(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro")

    expect(person.reload).to have_attributes(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro")
  end

  # T1.3 de GL-04 (P-62, tarea 1.3): textos sin espacios en los bordes, rol
  # o equipo vacíos como no indicados y el error de nombre en español.
  it "guarda nombre, rol y equipo sin espacios en los bordes, y los vacíos como no indicados" do
    person = create_person(name: "  Ema Ejemplo ", role: "  ", team: " Equipo Faro ")

    expect(person.reload).to have_attributes(name: "Ema Ejemplo", role: nil, team: "Equipo Faro")
  end

  it "rechaza un nombre de solo espacios con «Indicá el nombre.»" do
    person = Person.new(name: "   ")

    expect(person).not_to be_valid
    expect(person.errors.messages_for(:name)).to eq([ "Indicá el nombre." ])
  end

  it "queda activa al crearse sin indicar su estado" do
    expect(create_person).to be_active
  end

  it "al desactivarse se conserva junto con sus asignaciones activas" do
    person = create_person
    assignment = assign(create_user, person)

    person.update!(active: false)

    expect(Person.exists?(person.id)).to be(true)
    expect(assignment.reload.ended_at).to be_nil
  end

  it "filtra las personas activas" do
    active = create_person(name: "Ada Ejemplo")
    create_person(name: "Bruno Ejemplo", active: false)

    expect(Person.active).to contain_exactly(active)
  end
end
