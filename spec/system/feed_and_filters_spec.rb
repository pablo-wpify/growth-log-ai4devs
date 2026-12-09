require "rails_helper"

# Filtros sin recargar en el feed y en la ficha (GL-25; T6.2; 4.6, 4.7, 5.2;
# P-95 a P-97). Una marca en `window` comprueba que la página no se
# recargó: un cambio de documento la borraría. Datos ficticios.
RSpec.describe "Feed y filtros en el navegador", type: :system do
  let(:password) { generated_password }
  let!(:luis) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder", password:) }
  let!(:ada) { create_person(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro") }

  before do
    assign(luis, ada)
    FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 10), context: "Positiva de entrega",
                          status: "ready", signal: "positive", dimension: "delivery")
    FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 12), context: "A mejorar comunicación",
                          status: "ready", signal: "improvement", dimension: "communication")
    FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 14), context: "Borrador de la demo")
    visit new_session_path
    fill_in "Correo", with: luis.email_address
    fill_in "Contraseña", with: password
    click_button "Iniciar sesión"
    expect(page).to have_button("Cerrar sesión")
  end

  def mark_page = page.execute_script("window.__sinRecarga = true")
  def same_page? = page.evaluate_script("window.__sinRecarga === true")

  it "el feed filtra sin recargar la página, actualiza la URL y se limpia" do
    click_link "Feedback"
    expect(page).to have_css("[data-feed-entry]", count: 2)
    mark_page

    select "A mejorar", from: "Señal"
    expect(page).to have_css("[data-feed-entry]", count: 1, text: "A mejorar comunicación")
    expect(page).to have_current_path(/senal=improvement/)
    expect(same_page?).to be(true)

    select "Borradores", from: "Estado"
    expect(page).to have_text("Ninguna entrada coincide con los filtros")
    expect(same_page?).to be(true)

    within("[data-feed-results]") { click_link "Limpiar" }
    expect(page).to have_css("[data-feed-entry]", count: 2)
    expect(page).to have_select("Señal", selected: "Todas")
  end

  it "la ficha filtra la cronología en el navegador sin cambiar el resumen" do
    visit person_path(ada)
    expect(page).to have_css(".timeline .entry-row", count: 3)
    summary = find("[data-summary]").text
    mark_page

    select "Listas", from: "Estado"
    expect(page).to have_css(".timeline .entry-row", count: 2)
    select "Positivo", from: "Señal"
    expect(page).to have_css(".timeline .entry-row", count: 1, text: "Positiva de entrega")
    expect(find("[data-summary]").text).to eq(summary)

    select "Comunicación", from: "Dimensión"
    expect(page).to have_text("Ninguna entrada coincide con los filtros")
    click_button "Limpiar filtros"
    expect(page).to have_css(".timeline .entry-row", count: 3)
    expect(page).to have_no_button("Limpiar filtros")
    expect(same_page?).to be(true)
  end
end
