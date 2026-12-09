require "rails_helper"

# Desactivar y cambiar el rol desde el listado de cuentas en el navegador
# (GL-26; T7.2 y T7.3; P-98 a P-101). La confirmación se comprueba
# reemplazando `window.confirm`, que Turbo llama para `data-turbo-confirm`,
# como en la baja de personas (GL-18).
RSpec.describe "Ciclo de vida de cuentas en el navegador", type: :system do
  let(:password) { generated_password }
  let!(:admin) { create_admin(password:) }
  let!(:luis) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }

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
  def luis_row = find(".account-row", text: "Luis Líder")

  [ [ 1280, 900 ], [ 375, 812 ] ].each do |width, height|
    it "a #{width} px pide confirmación, cancelar no cambia nada, y cambia el rol y desactiva sin desplazamiento horizontal" do
      page.driver.browser.manage.window.resize_to(width, height)
      visit "/administracion/cuentas"
      expect(page.evaluate_script("document.documentElement.scrollWidth <= window.innerWidth")).to be(true)

      answer_confirm(false)
      within(luis_row) { click_button "Desactivar cuenta" }
      expect(confirmations.first).to include("¿Desactivar la cuenta de Luis Líder?")
      expect(luis.reload.deactivated_at).to be_nil

      answer_confirm(true)
      within(luis_row) { click_button "Hacer administradora" }
      expect(page).to have_text("Luis Líder ahora es administradora.")
      expect(luis.reload).to be_admin
      within(luis_row) { expect(page).to have_button("Quitar rol de administradora") }

      answer_confirm(true)
      within(luis_row) { click_button "Desactivar cuenta" }
      expect(page).to have_text("Cuenta de Luis Líder desactivada.")
      expect(luis.reload.deactivated_at).to be_present
      within(luis_row) do
        expect(page).to have_text("Desactivada")
        expect(page).to have_no_button("Desactivar cuenta")
      end
    end
  end
end
