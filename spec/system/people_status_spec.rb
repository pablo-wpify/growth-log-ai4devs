require "rails_helper"

# Baja y reactivación de personas en el navegador (GL-18, T7.1; P-75 y P-78;
# tarea 1.5). A 1280 y 375 px, «Dar de baja» pide la confirmación del
# navegador y, si se cancela, no cambia nada; «Reactivar» se envía sin
# confirmación. La ficha no se desplaza en horizontal, sus controles miden
# 44 px y el foco por teclado se ve.
#
# La confirmación se comprueba reemplazando `window.confirm`, que Turbo
# llama para `data-turbo-confirm`: se registra el texto pedido y se elige la
# respuesta. Un diálogo nativo en Chrome sin interfaz le quitaba el foco a
# la ventana y hacía fallar después la prueba del foco inicial del login.
RSpec.describe "Baja y reactivación de personas en el navegador", type: :system do
  let!(:admin) { create_admin }
  let(:password) { generated_password }
  let!(:luis) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro") }

  before do
    assign(luis, ada)
    admin.update!(password: password)
    visit new_session_path
    fill_in "Correo", with: admin.email_address
    fill_in "Contraseña", with: password
    click_button "Iniciar sesión"
    expect(page).to have_button("Cerrar sesión")
  end

  def no_horizontal_scroll?
    page.evaluate_script("document.documentElement.scrollWidth <= document.documentElement.clientWidth")
  end

  def min_button_height
    page.evaluate_script(<<~JS)
      Math.min.apply(null, Array.from(document.querySelectorAll("main a.button, main button"))
        .filter(function(e) { return e.getClientRects().length > 0; })
        .map(function(e) { return e.getBoundingClientRect().height; }))
    JS
  end

  def expect_layout
    expect(no_horizontal_scroll?).to be(true), "la ficha se desplaza en horizontal"
    expect(min_button_height).to be >= 44, "la ficha tiene un botón de menos de 44 px"
  end

  CONFIRMATION = "¿Dar de baja a Ada Ejemplo? Sus líderes dejarán de acceder a su ficha hasta que la reactives.".freeze

  # Responde `answer` a la próxima confirmación y registra sus textos.
  def answer_confirmations_with(answer)
    page.execute_script(<<~JS)
      window.__confirmations = [];
      window.confirm = function(message) { window.__confirmations.push(message); return #{answer}; };
    JS
  end

  def confirmations
    page.evaluate_script("window.__confirmations || []")
  end

  [ [ 1280, 900 ], [ 375, 812 ] ].each do |width, height|
    it "a #{width} px da de baja con confirmación, la cancela sin cambios y reactiva sin confirmación" do
      page.driver.browser.manage.window.resize_to(width, height)
      visit "/administracion/personas/#{ada.id}"
      expect_layout

      answer_confirmations_with(false)
      click_button "Dar de baja"
      expect(page).to have_button("Dar de baja")
      expect(confirmations).to eq([ CONFIRMATION ])
      expect(ada.reload.active).to be(true)

      answer_confirmations_with(true)
      click_button "Dar de baja"
      expect(page).to have_text("Ada Ejemplo quedó inactiva. Sus líderes ya no acceden a su ficha.")
      expect(page).to have_button("Reactivar")
      expect(page).to have_css(".assignments-active", text: "Luis Líder")
      expect(ada.reload.active).to be(false)
      expect_layout

      answer_confirmations_with(false)
      click_button "Reactivar"
      expect(page).to have_text("Ada Ejemplo quedó activa. Sus líderes asignados vuelven a acceder.")
      expect(confirmations).to eq([])
      expect(page).to have_button("Dar de baja")
      expect(ada.reload.active).to be(true)
      expect_layout
    end
  end

  it "muestra el foco por teclado en «Dar de baja» y en «Reactivar»" do
    # Tamaño fijo: no depender del que dejó otra prueba.
    page.driver.browser.manage.window.resize_to(1280, 900)
    [ [ "Dar de baja", -> { } ], [ "Reactivar", -> { ada.update!(active: false) } ] ].each do |label, prepare|
      prepare.call
      visit "/administracion/personas/#{ada.id}"
      button = find("main button", text: label)
      page.execute_script("arguments[0].scrollIntoView()", button.native)
      find("body").click
      ring = nil
      20.times do
        page.driver.browser.action.send_keys(:tab).perform
        info = page.evaluate_script(<<~JS)
          (function() {
            var e = document.activeElement, s = getComputedStyle(e);
            return { label: (e.innerText || "").trim(), ring: [ s.outlineStyle, s.outlineWidth, s.outlineOffset ].join(" ") };
          })()
        JS
        if info["label"] == label
          ring = info["ring"]
          break
        end
      end
      expect(ring).to eq("solid 3px 2px"), "«#{label}» no recibió el foco visible con Tab"
    end
  end
end
