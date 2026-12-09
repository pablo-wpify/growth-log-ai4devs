require "rails_helper"

# Compartición de una entrada (GL-19, T4.1; D2, ADR-4, P-79 y P-87; tarea
# 1.1). Una fila por entrada y destinatario, ligada a la asignación activa
# del destinatario, con revocación registrada.
RSpec.describe FeedbackEntryShare, type: :model do
  let!(:author) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:leo) { create_user(email_address: "leo.lider@example.test", name: "Leo Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo") }
  let!(:author_assignment) { assign(author, ada) }
  let!(:lara_assignment) { assign(lara, ada) }
  let!(:entry) do
    FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 12), context: "Contexto",
                          dimension: "teamwork", signal: "positive", status: "ready")
  end

  def share(recipient: lara, assignment: lara_assignment, feedback_entry: entry)
    FeedbackEntryShare.new(feedback_entry: feedback_entry, recipient: recipient, assignment: assignment, shared_by: feedback_entry.author)
  end

  it "se guarda ligada a la asignación activa del destinatario, sin revocar" do
    record = share
    expect(record.save).to be(true)
    expect([ record.assignment_id, record.revoked_at, record.revoked_by_id ]).to eq([ lara_assignment.id, nil, nil ])
  end

  it "no comparte un borrador" do
    draft = FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 12), context: "Borrador")
    expect(share(feedback_entry: draft).save).to be(false)
  end

  it "el destinatario es distinto del autor" do
    expect(share(recipient: author, assignment: author_assignment).save).to be(false)
  end

  it "la asignación es del destinatario, sobre la misma persona y activa" do
    leo_assignment = assign(leo, ada)
    expect(share(recipient: lara, assignment: leo_assignment).save).to be(false)

    bruno = create_person(name: "Bruno Ejemplo")
    expect(share(assignment: assign(lara, bruno)).save).to be(false)

    lara_assignment.update!(ended_at: Time.current)
    expect(share.save).to be(false)
  end

  it "la base no admite dos comparticiones sin revocar de la entrada con la misma asignación" do
    share.save!
    duplicate = share
    expect { duplicate.save!(validate: false) }.to raise_error(ActiveRecord::RecordNotUnique)
  end

  it "admite varias comparticiones con destinatarios distintos (P-87) y una nueva después de revocar" do
    first = share.tap(&:save!)
    expect(share(recipient: leo, assignment: assign(leo, ada)).save).to be(true)

    first.update!(revoked_at: Time.current, revoked_by: author)
    expect(share.save).to be(true)
  end

  # GL-28 (I8, T8.1; AM-3, 1.13; P-104 y P-105): revocación administrativa
  # con motivo obligatorio, sin sobrescribir una revocación anterior. La
  # del autor sigue sin motivo (P-81).
  describe "revocación administrativa" do
    let!(:admin) { create_admin }
    let!(:record) { share.tap(&:save!) }

    it "registra quién, cuándo y el motivo, sin espacios sobrantes" do
      expect(record.revoke_by_administration(by: admin, reason: "  Pedido de Recursos Humanos  ")).to eq(:revoked)

      record.reload
      expect([ record.revoked_by, record.revocation_reason ]).to eq([ admin, "Pedido de Recursos Humanos" ])
      expect(record.revoked_at).to be_within(5.seconds).of(Time.current)
    end

    it "sin motivo, o solo con espacios, no revoca" do
      [ nil, "", "   \n " ].each do |reason|
        expect(record.revoke_by_administration(by: admin, reason: reason)).to eq(:reason_required)
      end
      expect(record.reload.revoked_at).to be_nil
    end

    it "no sobrescribe una revocación anterior del autor" do
      record.revoke!(by: author)
      expect(record.revoke_by_administration(by: admin, reason: "Motivo tardío")).to eq(:not_open)

      record.reload
      expect([ record.revoked_by, record.revocation_reason ]).to eq([ author, nil ])
    end

    it "no revoca una compartición con la asignación del destinatario terminada (P-104)" do
      lara_assignment.update!(ended_at: Time.current)
      expect(record.revoke_by_administration(by: admin, reason: "Motivo")).to eq(:not_open)
      expect(record.reload.revoked_at).to be_nil
    end

    it "revoca una compartición sobre una persona inactiva (P-104)" do
      ada.update!(active: false)
      expect(record.revoke_by_administration(by: admin, reason: "Motivo")).to eq(:revoked)
    end

    it "la revocación del autor sigue sin motivo (P-81)" do
      expect(record.revoke!(by: author)).to be(true)
      expect(record.reload.revocation_reason).to be_nil
    end

    it "la base no admite un motivo vacío ni un motivo sin revocación" do
      [ { revoked_at: Time.current, revoked_by_id: admin.id, revocation_reason: "  " }, { revocation_reason: "Motivo" } ].each do |columns|
        expect { FeedbackEntryShare.transaction(requires_new: true) { record.update_columns(columns) } }
          .to raise_error(ActiveRecord::StatementInvalid, /revocation_reason/)
      end
    end
  end

  it "el alcance administrativo de vigentes coincide con el del autor y no lee entradas (P-104)" do
    expect(FeedbackEntryShare.open_for_administration.to_sql).not_to include("feedback_entries")
    record = share.tap(&:save!)
    expect(FeedbackEntryShare.open_for_administration).to eq([ record ])
  end
end
