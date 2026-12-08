require "rails_helper"

# Autor sin asignación (GL-24; I5, T5.1; 1.9, 3.10, 4.14, 5.12, PT-11;
# AM-1; P-92 a P-94). «Personas» lista, en una sección propia, las
# entradas del autor sobre personas con las que ya no tiene una asignación
# activa: nombre de la persona, fecha del hecho, estado y contexto
# recortado, con enlace solo al detalle. Datos ficticios propios.
RSpec.describe "Entradas sobre personas que ya no acompaña", type: :request do
  SECTION_TITLE = "Entradas sobre personas que ya no acompañás".freeze

  let!(:luis) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro") }
  let!(:bruno) { create_person(name: "Bruno Ejemplo", role: "Analista", team: "Equipo Sur") }
  let!(:luis_ada) { assign(luis, ada, started_at: 20.days.ago) }
  let!(:lara_ada) { assign(lara, ada, started_at: 20.days.ago) }
  let(:long_context) { "Explicó el plan de migración con un ejemplo concreto y respondió todas las dudas del equipo sobre los riesgos" }

  let!(:ready_entry) do
    FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 10), context: long_context,
                          dimension: "delivery", signal: "positive", status: "ready")
  end
  let!(:draft_entry) do
    FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 20), context: "Borrador sobre la demo")
  end

  def page = Nokogiri::HTML(response.body)
  def section = page.at_css("main [data-unassigned-entries]")
  def rows = section.css("[data-unassigned-entry]")

  def end_assignment(assignment)
    assignment.update!(ended_at: 1.day.ago)
  end

  def share_with_lara!
    FeedbackEntryShare.create!(feedback_entry: ready_entry, recipient: lara, assignment: lara_ada, shared_by: luis)
  end

  describe "con la asignación terminada" do
    before do
      end_assignment(luis_ada)
      sign_in_as(luis)
      get people_path
    end

    it "lista las entradas propias, también el borrador, con los datos mínimos y el contexto recortado (P-94)" do
      expect(section.at_css("h2").text.strip).to eq(SECTION_TITLE)
      texts = rows.map { |row| row.text.squish }
      expect(texts.size).to eq(2)
      expect(texts.first).to include("Ada Ejemplo", "10/11/2026", "Lista · solo vos", "#{long_context.first(80)}…")
      expect(texts.first).not_to include(long_context)
      expect(texts.last).to include("Ada Ejemplo", "20/11/2026", "Borrador · solo vos", "Borrador sobre la demo")
    end

    it "cada fila enlaza solo al detalle de la entrada, sin la ficha, sus datos ni acciones (P-92)" do
      expect(rows.map { |row| row.css("a").map { |a| a["href"] } }).to eq([ [ "/entradas/#{ready_entry.id}" ], [ "/entradas/#{draft_entry.id}" ] ])
      expect(section.css("a[href^='/personas']")).to be_empty
      expect(section.css("form, button")).to be_empty
      expect(section.text).not_to include("Desarrolladora", "Equipo Faro")
    end

    it "muestra la sección aunque no le queden personas asignadas" do
      expect(page.text).to include("Todavía no tenés personas asignadas.")
      expect(section).to be_present
    end
  end

  it "no lista entradas sobre personas asignadas, aunque estén inactivas, ni entradas de otras cuentas o recibidas (P-93)" do
    assign(luis, bruno)
    FeedbackEntry.create!(author: luis, person: bruno, occurred_on: Date.new(2026, 11, 12), context: "Sobre Bruno")
    bruno.update!(active: false)
    lara_entry = FeedbackEntry.create!(author: lara, person: ada, occurred_on: Date.new(2026, 11, 14), context: "Entrada de Lara",
                                       dimension: "delivery", signal: "neutral", status: "ready")
    FeedbackEntryShare.create!(feedback_entry: lara_entry, recipient: luis, assignment: luis_ada, shared_by: lara)
    end_assignment(lara_ada)

    sign_in_as(luis)
    get people_path

    expect(section).to be_nil
    expect(response.body).not_to include(SECTION_TITLE, "Sobre Bruno", "Entrada de Lara")
  end

  it "sin entradas sobre personas sin asignación no muestra la sección" do
    sign_in_as(luis)
    get people_path

    expect(section).to be_nil
    expect(response.body).not_to include(SECTION_TITLE)
  end

  it "al reasignar al autor, sus entradas salen de la sección y vuelven a la ficha" do
    end_assignment(luis_ada)
    assign(luis, ada)
    sign_in_as(luis)

    get people_path
    expect(section).to be_nil

    get person_path(ada)
    expect(page.css(".timeline .entry-row").map { |a| a["href"] }).to contain_exactly("/entradas/#{ready_entry.id}", "/entradas/#{draft_entry.id}")
  end

  # PT-11: lectura con datos mínimos desde la sección, sin escritura, con
  # revocación y sin acceso a la ficha.
  it "recorre PT-11: lee desde la sección, no escribe, revoca y no abre la ficha" do
    share_with_lara!
    end_assignment(luis_ada)
    sign_in_as(luis)

    get people_path
    expect(rows.first.text).to include("Lista · compartida con 1")
    get rows.first.at_css("a")["href"]

    expect(response).to have_http_status(:ok)
    expect(page.text).to include("Ya no acompañás a esta persona")
    expect(page.css("main a[href='#{person_path(ada)}']")).to be_empty
    expect(page.css("main a, main button, main input[type=submit]").map { |n| (n["value"] || n.text).strip }).not_to include("Editar", "Marcar como lista", "Compartir")
    expect(page.css("main form").map { |f| f["action"] }).to eq([ "/comparticiones/#{FeedbackEntryShare.sole.id}/revocar" ])

    patch revoke_feedback_entry_share_path(FeedbackEntryShare.sole)
    expect(FeedbackEntryShare.sole.revoked_at).to be_present

    get person_path(ada)
    expect(response).to have_http_status(:not_found)
  end
end
