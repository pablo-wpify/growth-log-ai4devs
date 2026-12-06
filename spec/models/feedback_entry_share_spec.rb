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
end
