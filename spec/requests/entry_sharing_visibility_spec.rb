require "rails_helper"

# Lectura por compartición en la ficha y el listado (GL-19, T4.6; specs
# `feedback-summary`, `feedback-capture` y `people-browsing`; 1.15, 4.2,
# 4.3, 4.12 y 4.13; tarea 1.5). El resumen, la cronología, los conteos y
# «Último hecho» usan las entradas visibles (propias y recibidas vigentes);
# los borradores y «Registrar la primera», solo las propias.
RSpec.describe "Entradas compartidas en la ficha y el listado", type: :request do
  let!(:author) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo") }
  let!(:author_assignment) { assign(author, ada) }
  let!(:lara_assignment) { assign(lara, ada) }
  let!(:entry) do
    FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 12),
                          context: "Contexto-recibido-#{SecureRandom.hex(4)}", dimension: "delivery",
                          signal: "positive", status: "ready")
  end
  let!(:private_entry) do
    FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 20),
                          context: "Contexto-privado-#{SecureRandom.hex(4)}", dimension: "teamwork",
                          signal: "neutral", status: "ready")
  end

  def page = Nokogiri::HTML(response.body)

  def share!(recipient: lara, assignment: lara_assignment)
    FeedbackEntryShare.create!(feedback_entry: entry, recipient: recipient, assignment: assignment, shared_by: author)
  end

  def row_for(person)
    get people_path
    page.css(".person-row").find { |row| row.at_css(".person-name").text.strip == person.name }
  end

  def summary_rows
    page.css(".summary-table tbody tr").map { |tr| tr.css("th, td").map { |c| c.text.strip } }
  end

  describe "con una compartición vigente" do
    before do
      share!
      sign_in_as(lara)
    end

    it "el resumen y la cronología del destinatario incluyen la entrada recibida, no la privada del autor" do
      get person_path(ada)

      expect(summary_rows).to eq([ [ "Entrega", "1", "0", "0", "1" ] ])
      items = page.css(".timeline .entry-row")
      expect(items.size).to eq(1)
      expect(items.first.at_css(".entry-row-status").text).to eq("Compartida por Luis Líder · solo lectura")
      expect(items.first["href"]).to eq("/entradas/#{entry.id}")
      expect(response.body).not_to include(private_entry.context)
      expect(page.text).not_to include("Todavía no registraste entradas")
    end

    it "la ficha nombra a los otros líderes (GL-23, T4.2) pero no ofrece compartir (P-91)" do
      get person_path(ada)
      expect(page.css("main form").map { |f| f["action"] }.grep(/comparticiones/)).to be_empty
      expect(page.at_css(".person-header [data-other-leaders]").text.squish).to eq("Otros líderes: Luis Líder")
    end

    it "el listado cuenta la recibida y su fecha, y una recibida no oculta «Registrar la primera»" do
      row = row_for(ada)
      expect(row.at_css("[data-entry-count]").text).to eq("1 entrada lista")
      expect(row.at_css("[data-last-fact-text]").text).to eq("Último hecho: 12/11/2026")
      expect(row.at_css("[data-first-entry]")).to be_present

      FeedbackEntry.create!(author: lara, person: ada, occurred_on: Date.new(2026, 11, 13), context: "Borrador propio")
      row = row_for(ada)
      expect(row.at_css("[data-entry-count]").text).to eq("1 entrada lista · 1 borrador")
      expect(row.at_css("[data-first-entry]")).to be_nil
    end

    it "el autor ve «Lista · compartida con 1» en la cronología y su resumen no cambia" do
      delete session_path
      sign_in_as(author)
      get person_path(ada)

      statuses = page.css(".timeline .entry-row-status").map { |s| s.text.strip }
      expect(statuses).to eq([ "Lista · compartida con 1", "Lista · solo vos" ])
      expect(summary_rows).to eq([ [ "Entrega", "1", "0", "0", "1" ], [ "Trabajo en equipo", "0", "0", "1", "1" ] ])
    end
  end

  it "dos líderes de la misma persona ven resúmenes distintos (4.12)" do
    share!
    sign_in_as(author)
    get person_path(ada)
    author_rows = summary_rows
    delete session_path
    sign_in_as(lara)
    get person_path(ada)
    expect(summary_rows).not_to eq(author_rows)
  end

  it "sin compartición, otro líder no la ve ni la cuenta" do
    sign_in_as(lara)
    get person_path(ada)
    expect(page.text).to include("Todavía no hay entradas listas para el resumen", "Todavía no registraste entradas sobre Ada Ejemplo")
    expect(response.body).not_to include(entry.context)
    expect(row_for(ada).at_css("[data-entry-count]").text).to eq("Sin entradas todavía")
  end

  it "revocada o con la asignación ligada terminada, deja de aparecer y de contar" do
    share = share!
    sign_in_as(lara)
    expect(row_for(ada).at_css("[data-entry-count]").text).to eq("1 entrada lista")

    share.update!(revoked_at: Time.current, revoked_by: author)
    get person_path(ada)
    expect(response.body).not_to include(entry.context)
    expect(row_for(ada).at_css("[data-entry-count]").text).to eq("Sin entradas todavía")

    share.update!(revoked_at: nil, revoked_by: nil)
    lara_assignment.update!(ended_at: Time.current)
    assign(lara, ada, started_at: Time.current)
    get person_path(ada)
    expect(response.body).not_to include(entry.context)
    expect(row_for(ada).at_css("[data-entry-count]").text).to eq("Sin entradas todavía")
  end
end
