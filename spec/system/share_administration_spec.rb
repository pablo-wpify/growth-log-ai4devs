require "rails_helper"

# Revocación administrativa en el navegador (GL-28; I8, T8.1; P-102 a P-108).
# La confirmación se comprueba reemplazando `window.confirm`, que Turbo llama
# para `data-turbo-confirm`, como en GL-18 y GL-26.
RSpec.describe "Administración de comparticiones en el navegador", type: :system do
  let(:password) { generated_password }
  let!(:admin) { create_admin(password:) }
  let!(:author) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo") }
  let!(:entry) do
    assign(author, ada)
    FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 12), context: "Contexto-#{SecureRandom.hex(6)}",
                          dimension: "teamwork", signal: "positive", status: "ready")
  end
  let!(:share) { FeedbackEntryShare.create!(feedback_entry: entry, recipient: lara, assignment: assign(lara, ada), shared_by: author) }

  before do
    visit new_session_path
    fill_in "Correo", with: admin.email_address
    fill_in "Contraseña", with: password
    click_button "Iniciar sesión"
    expect(page).to have_button("Cerrar sesión")
  end

  def answer_confirm(answer)
    page.execute_script(<<~JS)
      window.__confirmations = [];
      window.confirm = function(message) { window.__confirmations.push(message); return #{answer}; };
    JS
  end

  def confirmations = page.evaluate_script("window.__confirmations || []")

  [ [ 1280, 900 ], [ 375, 812 ] ].each do |width, height|
    it "a #{width} px lista la compartición, cancelar no cambia nada y revoca con motivo sin desplazamiento horizontal" do
      page.driver.browser.manage.window.resize_to(width, height)
      visit "/administracion/personas"
      within("nav[aria-label='Administración']") { click_link "Comparticiones" }

      expect(page).to have_css("h1", text: "Comparticiones")
      row = find("li.share-row", text: "Ada Ejemplo")
      expect(row).to have_text("Luis Líder")
      expect(row).to have_text("Lara Líder")
      expect(page).to have_no_text(entry.context)
      expect(page.evaluate_script("document.documentElement.scrollWidth <= document.documentElement.clientWidth")).to be(true)

      answer_confirm(false)
      within(row) do
        fill_in "Motivo", with: "Pedido de Recursos Humanos"
        click_button "Revocar compartición"
      end
      expect(confirmations.first).to include("¿Revocar la compartición de Luis Líder con Lara Líder sobre Ada Ejemplo?")
      expect(share.reload.revoked_at).to be_nil

      answer_confirm(true)
      within(row) { click_button "Revocar compartición" }
      expect(page).to have_text("Revocaste la compartición de Luis Líder con Lara Líder.")
      expect(page).to have_text("No hay comparticiones vigentes.")
      expect(page).to have_no_text("Pedido de Recursos Humanos")
      expect(share.reload.revocation_reason).to eq("Pedido de Recursos Humanos")
    end
  end
end
