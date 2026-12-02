require "rails_helper"

# La administración no lee feedback (T1.3 de GL-04; D1, PP-8, 1.10 y 1.21;
# P-57 y P-58; tarea 1.4). La vista de administración no muestra ni consulta
# entradas, y el rol de administradora no da acceso a la ficha de líder.
RSpec.describe "Administración de personas: sin lectura de feedback", type: :request do
  let!(:admin) { create_admin }
  let!(:luis) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro") }
  let!(:bruno) { create_person(name: "Bruno Ejemplo") }

  let(:texts) { [] }

  def entry(author, person, status:, occurred_on:)
    context = "Contexto-#{SecureRandom.hex(6)}"
    texts << context
    FeedbackEntry.create!(author: author, person: person, occurred_on: occurred_on, context: context,
                          dimension: "teamwork", signal: "positive", status: status)
  end

  before do
    assign(luis, ada)
    assign(lara, ada)
    entry(luis, ada, status: "ready", occurred_on: Date.new(2026, 11, 7))
    entry(luis, ada, status: "draft", occurred_on: Date.new(2026, 11, 8))
    entry(lara, ada, status: "ready", occurred_on: Date.new(2026, 11, 9))
    entry(lara, ada, status: "draft", occurred_on: Date.new(2026, 11, 11))
  end

  def feedback_queries
    queries = []
    callback = ->(*, payload) { queries << payload[:sql] if payload[:sql].include?("feedback_entries") }
    ActiveSupport::Notifications.subscribed(callback, "sql.active_record") { yield }
    queries
  end

  it "el listado y la ficha de administración no muestran texto, conteos, resumen ni fechas de las entradas" do
    sign_in_as(admin)

    [ "/administracion/personas", "/administracion/personas/#{ada.id}", "/administracion/personas/#{ada.id}/editar" ].each do |path|
      get path
      expect(response).to have_http_status(:ok)
      body = response.body
      texts.each { |text| expect(body).not_to include(text), "#{path} mostró una entrada" }
      expect(body).not_to match(/entradas? listas?|borrador|Último hecho|Positivos|A mejorar|Sin entradas/i), "#{path} mostró conteos o resumen"
      expect(body).not_to include("07/11/2026", "08/11/2026", "09/11/2026", "11/11/2026")
    end
  end

  it "ninguna acción de administración consulta feedback_entries" do
    sign_in_as(admin)
    assignment = Assignment.find_by!(leader: luis, person: ada)

    queries = feedback_queries do
      get "/administracion/personas"
      get "/administracion/personas/#{ada.id}"
      get "/administracion/personas/nueva"
      get "/administracion/personas/#{ada.id}/editar"
      post "/administracion/personas", params: { person: { name: "Ema Ejemplo" } }
      patch "/administracion/personas/#{bruno.id}", params: { person: { name: "Bruno Ejemplo", team: "Equipo Sur" } }
      post "/administracion/personas/#{bruno.id}/asignaciones", params: { assignment: { leader_id: luis.id } }
      patch "/administracion/asignaciones/#{assignment.id}/terminar"
    end

    expect(queries).to be_empty
  end

  it "la administradora sin asignación recibe 404 en la ficha de líder" do
    sign_in_as(admin)

    get person_path(ada)

    expect(response).to have_http_status(:not_found)
    texts.each { |text| expect(response.body).not_to include(text) }
  end

  it "la cuenta que administra y acompaña ve en «Personas» solo lo suyo y en la administración todas las personas sin entradas" do
    other_admin = create_admin(email_address: "olga.admin@example.test", name: "Olga Admin")
    assign(other_admin, bruno)
    own = entry(other_admin, bruno, status: "ready", occurred_on: Date.new(2026, 11, 12))
    sign_in_as(other_admin)

    get people_path
    expect(response.body).to include("Bruno Ejemplo")
    expect(response.body).not_to include("Ada Ejemplo")

    get "/administracion/personas"
    expect(response.body).to include("Ada Ejemplo", "Bruno Ejemplo")
    expect(response.body).not_to include(own.context)
    texts.each { |text| expect(response.body).not_to include(text) }
  end
end
