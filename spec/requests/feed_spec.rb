require "rails_helper"

# Feed «Feedback» (GL-25; I6, T6.1 y T6.2; 4.6, 4.7, 4.11, 5.1 a 5.5, 5.7,
# 5.8 y 5.10; PT-3 y PT-4; P-95 a P-97). Solo entradas visibles: propias y
# listas compartidas vigentes. Datos ficticios propios de cada prueba.
RSpec.describe "Feed «Feedback»", type: :request do
  let!(:luis) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo") }
  let!(:luis_ada) { assign(luis, ada, started_at: 30.days.ago) }
  let!(:lara_ada) { assign(lara, ada, started_at: 30.days.ago) }

  def entry(author:, on:, context:, status: "ready", signal: "positive", dimension: "delivery", person: ada)
    attrs = { author:, person:, occurred_on: on, context: }
    attrs.merge!(status:, signal:, dimension:) if status == "ready"
    FeedbackEntry.create!(**attrs)
  end

  def share(entry, recipient:, assignment:)
    FeedbackEntryShare.create!(feedback_entry: entry, recipient:, assignment:, shared_by: entry.author)
  end

  def page = Nokogiri::HTML(response.body)
  def rows = page.css("main [data-feed-entry]")
  def texts = rows.map { |row| row.at_css(".entry-row-text").text.strip }

  describe "alcance (T6.1)" do
    let!(:own_ready) { entry(author: luis, on: Date.new(2026, 11, 10), context: "Lista propia") }
    let!(:own_draft) { entry(author: luis, on: Date.new(2026, 11, 11), context: "Borrador propio", status: "draft") }
    let!(:received) { entry(author: lara, on: Date.new(2026, 11, 12), context: "Recibida de Lara") }
    let!(:foreign_private) { entry(author: lara, on: Date.new(2026, 11, 13), context: "Privada de Lara") }
    let!(:foreign_draft) { entry(author: lara, on: Date.new(2026, 11, 14), context: "Borrador de Lara", status: "draft") }

    before do
      share(received, recipient: luis, assignment: luis_ada)
      sign_in_as(luis)
    end

    it "con «Todas» muestra las propias y la recibida, nunca privadas ni borradores ajenos (5.4, 5.5, 4.11)" do
      get feed_path(estado: "todas")
      expect(texts).to contain_exactly("Lista propia", "Borrador propio", "Recibida de Lara")
      expect(response.body).not_to include("Privada de Lara", "Borrador de Lara")
    end

    it "por defecto muestra solo listas, de la más reciente a la más antigua (5.1)" do
      get feed_path
      expect(texts).to eq([ "Recibida de Lara", "Lista propia" ])
    end

    it "«Borradores» devuelve solo los borradores propios" do
      get feed_path(estado: "borradores")
      expect(texts).to eq([ "Borrador propio" ])
    end

    it "usa las etiquetas de estado vigentes y distingue la recibida (P-84, 4.3)" do
      get feed_path(estado: "todas")
      labels = rows.to_h { |row| [ row.at_css(".entry-row-text").text.strip, row.at_css(".entry-row-status").text.strip ] }
      expect(labels).to eq("Recibida de Lara" => "Compartida por Lara Líder · solo lectura",
                           "Borrador propio" => "Borrador · solo vos",
                           "Lista propia" => "Lista · solo vos")
    end

    it "una compartición revocada deja de aparecer en el feed del destinatario (5.7, PT-3)" do
      FeedbackEntryShare.sole.revoke!(by: lara)
      get feed_path
      expect(texts).to eq([ "Lista propia" ])
    end

    it "al terminar la asignación del destinatario la recibida desaparece y no vuelve al reasignar (5.10, PT-4)" do
      luis_ada.update!(ended_at: 1.day.ago)
      assign(luis, ada)
      get feed_path
      expect(texts).to eq([ "Lista propia" ])
    end

    it "una administradora sin asignaciones no ve entradas de otros (PP-8)" do
      admin = create_user(email_address: "ana.admin@example.test", name: "Ana Admin", admin: true)
      delete session_path
      sign_in_as(admin)
      get feed_path(estado: "todas")
      expect(rows).to be_empty
      expect(response.body).not_to include("Lista propia", "Recibida de Lara", "Privada de Lara")
    end
  end

  describe "filtros (T6.2)" do
    before do
      entry(author: luis, on: Date.new(2026, 11, 1), context: "Positiva de entrega")
      entry(author: luis, on: Date.new(2026, 11, 2), context: "A mejorar comunicación", signal: "improvement", dimension: "communication")
      entry(author: luis, on: Date.new(2026, 11, 3), context: "Neutral de comunicación", signal: "neutral", dimension: "communication")
      entry(author: lara, on: Date.new(2026, 11, 4), context: "Privada de Lara a mejorar", signal: "improvement", dimension: "communication")
      sign_in_as(luis)
    end

    it "filtra por señal y dimensión solo entre las entradas visibles (4.6, 5.2)" do
      get feed_path(senal: "improvement", dimension: "communication")
      expect(texts).to eq([ "A mejorar comunicación" ])
    end

    it "ignora valores desconocidos" do
      get feed_path(estado: "x", senal: "y", dimension: "z")
      expect(texts).to eq([ "Neutral de comunicación", "A mejorar comunicación", "Positiva de entrega" ])
    end

    it "ofrece los filtros de estado, señal y dimensión, sin origen ni persona, y «Limpiar» (P-95, 4.7)" do
      get feed_path(senal: "neutral")
      form = page.at_css("main form[data-feed-filters]")
      expect(form["method"]).to eq("get")
      expect(form.css("select").map { |s| s["name"] }).to eq(%w[estado senal dimension])
      expect(form.at_css("select[name=estado]").css("option").map(&:text)).to eq(%w[Listas Borradores Todas])
      expect(page.at_css("main a[data-feed-clear]")["href"]).to eq(feed_path)
    end

    it "sin resultados con filtros muestra el aviso y «Limpiar»" do
      get feed_path(senal: "positive", dimension: "communication")
      expect(rows).to be_empty
      expect(page.text).to include("Ninguna entrada coincide con los filtros")
      expect(page.at_css("main [data-feed-results] a[data-feed-clear]")).to be_present
    end
  end

  it "sin entradas visibles muestra el estado vacío" do
    sign_in_as(luis)
    get feed_path
    expect(page.text).to include("Todavía no hay entradas listas para mostrar")
    expect(page.text).not_to include("Ninguna entrada coincide")
  end

  describe "paginación (5.8, P-97)" do
    before do
      21.times { |i| entry(author: luis, on: Date.new(2026, 10, 1) + i, context: "Entrada #{format('%02d', i + 1)}") }
      entry(author: luis, on: Date.new(2026, 12, 1), context: "Neutral fuera de filtro", signal: "neutral")
      sign_in_as(luis)
    end

    it "muestra 20 por página y conserva los filtros al pasar de página" do
      get feed_path(senal: "positive")
      expect(rows.size).to eq(20)
      expect(texts.first).to eq("Entrada 21")
      expect(page.at_css("[data-feed-pagination]").text).to include("Página 1 de 2")
      next_link = page.at_css("[data-feed-pagination] a[rel=next]")["href"]
      expect(Rack::Utils.parse_query(URI(next_link).query)).to include("senal" => "positive", "pagina" => "2")

      get next_link
      expect(texts).to eq([ "Entrada 01" ])
      expect(page.at_css("[data-feed-pagination]").text).to include("Página 2 de 2")
      expect(page.at_css("[data-feed-pagination] a[rel=prev]")).to be_present
      expect(page.at_css("[data-feed-pagination] a[rel=next]")).to be_nil
    end

    it "una página fuera de rango muestra la más cercana" do
      get feed_path(senal: "positive", pagina: 99)
      expect(texts).to eq([ "Entrada 01" ])
    end
  end

  describe "enlaces de cada fila (5.3)" do
    it "enlaza al detalle siempre y a la ficha solo con asignación activa" do
      assigned = entry(author: luis, on: Date.new(2026, 11, 5), context: "Sobre Ada")
      bruno = create_person(name: "Bruno Ejemplo")
      bruno_assignment = assign(luis, bruno, started_at: 30.days.ago)
      ended = entry(author: luis, on: Date.new(2026, 11, 6), context: "Sobre Bruno", person: bruno)
      bruno_assignment.update!(ended_at: 1.day.ago)
      sign_in_as(luis)

      get feed_path
      by_text = rows.to_h { |row| [ row.at_css(".entry-row-text").text.strip, row ] }
      expect(by_text["Sobre Ada"].at_css("a.entry-row")["href"]).to eq(feedback_entry_path(assigned))
      expect(by_text["Sobre Ada"].at_css(".feed-person a")["href"]).to eq(person_path(ada))
      expect(by_text["Sobre Bruno"].at_css("a.entry-row")["href"]).to eq(feedback_entry_path(ended))
      expect(by_text["Sobre Bruno"].at_css(".feed-person a")).to be_nil
      expect(by_text["Sobre Bruno"].at_css(".feed-person").text.strip).to eq("Bruno Ejemplo")
    end
  end

  it "marca «Feedback» como destino actual en la cabecera" do
    sign_in_as(luis)
    get feed_path
    expect(page.at_css(".site-nav a[aria-current=page]").text.strip).to eq("Feedback")
  end
end
