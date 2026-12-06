require "rails_helper"

# Compartir y revocar en el navegador (GL-19; P-83 y P-84; tarea 1.6). A
# 1280 y 375 px: selector de un destinatario, «Compartir», «Compartida con»
# y «Dejar de compartir» con confirmación, sin desplazamiento horizontal,
# con controles de 44 px y foco visible.
#
# La confirmación se comprueba reemplazando `window.confirm`, que Turbo
# llama para `data-turbo-confirm` (como en GL-18): un diálogo nativo en
# Chrome sin interfaz le quitaba el foco a la ventana.
RSpec.describe "Compartir y revocar en el navegador", type: :system do
  let(:password) { generated_password }
  let!(:author) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder", password: password) }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder con un nombre bastante largo") }
  let!(:ada) { create_person(name: "Ada Ejemplo") }
  let!(:entry) do
    FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 12), context: "Facilitó la retrospectiva",
                          dimension: "teamwork", signal: "positive", status: "ready")
  end

  REVOKE_CONFIRMATION = "¿Dejar de compartir esta entrada con Lara Líder con un nombre bastante largo? Va a dejar de verla desde su próxima consulta.".freeze

  before do
    assign(author, ada)
    assign(lara, ada)
    visit new_session_path
    fill_in "Correo", with: author.email_address
    fill_in "Contraseña", with: password
    click_button "Iniciar sesión"
    expect(page).to have_button("Cerrar sesión")
  end

  def no_horizontal_scroll?
    page.evaluate_script("document.documentElement.scrollWidth <= document.documentElement.clientWidth")
  end

  def min_control_height
    page.evaluate_script(<<~JS)
      Math.min.apply(null, Array.from(document.querySelectorAll("main a.button, main button, main .share-form label"))
        .filter(function(e) { return e.getClientRects().length > 0; })
        .map(function(e) { return e.getBoundingClientRect().height; }))
    JS
  end

  def expect_layout
    expect(no_horizontal_scroll?).to be(true), "el detalle se desplaza en horizontal"
    expect(min_control_height).to be >= 44, "el detalle tiene un control de menos de 44 px"
  end

  def answer_confirmations_with(answer)
    page.execute_script("window.__confirmations = []; window.confirm = function(m) { window.__confirmations.push(m); return #{answer}; };")
  end

  def confirmations = page.evaluate_script("window.__confirmations || []")

  [ [ 1280, 900 ], [ 375, 812 ] ].each do |width, height|
    it "a #{width} px comparte con un destinatario y revoca con confirmación" do
      page.driver.browser.manage.window.resize_to(width, height)
      visit "/entradas/#{entry.id}"
      expect(page).to have_text("Compartida con: nadie todavía")
      expect_layout

      choose "Lara Líder con un nombre bastante largo"
      click_button "Compartir"
      expect(page).to have_text("Compartiste la entrada con Lara Líder con un nombre bastante largo. Puede leerla, pero no editarla.")
      expect(page).to have_css(".entry-status", text: "Lista · compartida con 1")
      expect_layout

      answer_confirmations_with(false)
      click_button "Dejar de compartir"
      expect(confirmations).to eq([ REVOKE_CONFIRMATION ])
      expect(page).to have_css(".entry-status", text: "Lista · compartida con 1")

      answer_confirmations_with(true)
      click_button "Dejar de compartir"
      expect(page).to have_text("Dejaste de compartir la entrada con Lara Líder con un nombre bastante largo.")
      expect(page).to have_css(".entry-status", text: "Lista · solo vos")
      expect_layout
    end
  end

  it "muestra el foco por teclado en el selector, «Compartir» y «Dejar de compartir»" do
    page.driver.browser.manage.window.resize_to(1280, 900)
    FeedbackEntryShare.create!(feedback_entry: entry, recipient: lara, assignment: Assignment.find_by!(leader: lara), shared_by: author)
    leo = create_user(email_address: "leo.lider@example.test", name: "Leo Líder")
    assign(leo, ada)
    visit "/entradas/#{entry.id}"
    find("body").click

    seen = {}
    30.times do
      page.driver.browser.action.send_keys(:tab).perform
      info = page.evaluate_script(<<~JS)
        (function() {
          var e = document.activeElement, s = getComputedStyle(e);
          var label = e.tagName === "INPUT" ? e.name : (e.innerText || "").trim();
          return { label: label, ring: [ s.outlineStyle, s.outlineWidth, s.outlineOffset ].join(" ") };
        })()
      JS
      seen[info["label"]] ||= info["ring"]
    end

    [ "recipient_id", "Compartir", "Dejar de compartir" ].each do |label|
      expect(seen[label]).to eq("solid 3px 2px"), "«#{label}» sin el foco visible: #{seen[label].inspect}"
    end
  end
end
