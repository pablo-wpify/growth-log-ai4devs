require "rails_helper"

RSpec.describe Assignment, type: :model do
  let(:leader) { create_user(email_address: "luis.lider@example.test") }
  let(:other_leader) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let(:person) { create_person(name: "Ada Ejemplo") }
  let(:other_person) { create_person(name: "Bruno Ejemplo") }

  describe "datos obligatorios" do
    it "la base rechaza una asignación sin líder" do
      expect {
        Assignment.new(person: person, started_at: Time.current).save!(validate: false)
      }.to raise_error(ActiveRecord::NotNullViolation)
    end

    it "la base rechaza una asignación sin persona" do
      expect {
        Assignment.new(leader: leader, started_at: Time.current).save!(validate: false)
      }.to raise_error(ActiveRecord::NotNullViolation)
    end

    it "la base rechaza una asignación sin fecha de inicio" do
      expect {
        Assignment.new(leader: leader, person: person).save!(validate: false)
      }.to raise_error(ActiveRecord::NotNullViolation)
    end

    it "la base rechaza un fin anterior al inicio" do
      expect {
        Assignment.new(leader: leader, person: person, started_at: Time.current, ended_at: 1.day.ago).save!(validate: false)
      }.to raise_error(ActiveRecord::CheckViolation)
    end

    it "acepta un fin igual al inicio" do
      now = Time.current

      expect(assign(leader, person, started_at: now, ended_at: now)).to be_persisted
    end
  end

  describe "una asignación activa por par líder y persona" do
    it "acepta dos líderes con asignación activa con la misma persona" do
      assign(leader, person)
      assign(other_leader, person)

      expect(Assignment.active.where(person: person).count).to eq(2)
    end

    it "acepta un líder con asignaciones activas con dos personas" do
      assign(leader, person)
      assign(leader, other_person)

      expect(Assignment.active.where(leader: leader).count).to eq(2)
    end

    it "la base rechaza una segunda asignación activa del mismo par" do
      assign(leader, person)

      expect {
        Assignment.new(leader: leader, person: person, started_at: Time.current).save!(validate: false)
      }.to raise_error(ActiveRecord::RecordNotUnique)
    end

    it "acepta una reasignación después de terminar la anterior, que se conserva" do
      first = assign(leader, person, started_at: 10.days.ago)
      first.update!(ended_at: 5.days.ago)

      second = assign(leader, person, started_at: 1.day.ago)

      expect(second).to be_persisted
      expect(Assignment.where(leader: leader, person: person).count).to eq(2)
      expect(Assignment.active.where(leader: leader, person: person)).to contain_exactly(second)
    end
  end

  describe "estados independientes" do
    it "terminar una asignación no cambia la persona ni la cuenta" do
      assignment = assign(leader, person)

      assignment.update!(ended_at: Time.current)

      expect(person.reload).to be_active
      expect(leader.reload).to be_active
    end

    it "desactivar la cuenta líder no termina sus asignaciones" do
      assignment = assign(leader, person)

      leader.update!(deactivated_at: Time.current)

      expect(assignment.reload.ended_at).to be_nil
    end
  end

  # T1.2 de GL-04 (P-73, tarea 1.5): solo se asignan cuentas que aceptaron
  # su invitación. La regla es al crear y no cambia asignaciones existentes.
  describe "cuenta invitada" do
    let(:admin) { create_admin }

    it "no está entre las cuentas activas y una asignación nueva con ella no se guarda" do
      invited, = create_invited_account(invited_by: admin)
      assignment = Assignment.new(leader: invited, person: person, started_at: Time.current)

      expect(User.active).not_to include(invited)
      expect(assignment).not_to be_valid
      expect(assignment.errors[:leader]).to include("Esa cuenta todavía no aceptó su invitación.")
      expect { assignment.save }.not_to change(Assignment, :count)
    end

    it "después de aceptar sí se puede asignar" do
      invited, = create_invited_account(invited_by: admin)
      invited.update!(password: generated_password)

      expect(assign(invited, person)).to be_persisted
    end

    # M443: P-73 admite solo cuentas activas; una desactivada tampoco
    # recibe una asignación nueva.
    it "una cuenta desactivada no recibe una asignación nueva" do
      leader.update!(deactivated_at: Time.current)
      assignment = Assignment.new(leader: leader, person: person, started_at: Time.current)

      expect(assignment).not_to be_valid
      expect(assignment.errors[:leader]).to include("Esa cuenta está desactivada.")
      expect { assignment.save }.not_to change(Assignment, :count)
    end

    it "las asignaciones existentes de cuentas desactivadas no cambian" do
      assignment = assign(leader, person)
      leader.update!(deactivated_at: Time.current)

      expect(assignment.reload).to be_valid
      expect(assignment.update(ended_at: Time.current)).to be(true)
    end
  end

  # T1.3 de GL-04 (P-58 C, tarea 1.7): quién creó la asignación. Admite
  # nulos para las de procedimientos internos y apunta a una cuenta.
  describe "quién la creó" do
    it "se guarda con la cuenta que la creó y admite no tener registro" do
      admin = create_user(email_address: "ana.admin@example.test", name: "Ana Admin", admin: true)

      created = Assignment.create!(leader: leader, person: person, started_at: Time.current, assigned_by: admin)
      internal = Assignment.create!(leader: other_leader, person: person, started_at: Time.current)

      expect(created.reload.assigned_by).to eq(admin)
      expect(internal.reload.assigned_by).to be_nil
    end

    it "la base rechaza una cuenta inexistente" do
      expect {
        Assignment.new(leader: leader, person: person, started_at: Time.current, assigned_by_id: User.maximum(:id).to_i + 100).save!(validate: false)
      }.to raise_error(ActiveRecord::InvalidForeignKey)
    end
  end
end
