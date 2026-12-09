require "rails_helper"

# Administración de personas en el navegador (T1.3 de GL-04; requisito
# «Administración en pantalla angosta»; tarea 1.6). A 1280 y 375 px, el
# listado, la ficha y los formularios no se desplazan en horizontal, sus
# controles miden 44 px y el foco por teclado se ve.
RSpec.describe "Administración de personas en el navegador", type: :system do
  let!(:admin) { create_admin }
  let(:password) { generated_password }
  let!(:luis) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder con un nombre bastante largo") }
  let!(:leo) { create_user(email_address: "leo.lider@example.test", name: "Leo Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro") }

  before do
    assign(luis, ada)
    assign(lara, ada)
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

  # Alto mínimo de los controles visibles de la página (enlaces y botones de
  # acción, campos, selectores y las etiquetas de cada opción, que son el
  # área que se toca), sin los enlaces dentro del texto.
  def min_control_height
    page.evaluate_script(<<~JS)
      Math.min.apply(null, Array.from(document.querySelectorAll("main a.button, main button, main input:not([type=hidden]):not([type=radio]), main fieldset label, main select, main .back-link a, nav[aria-label='Administración'] a, header a, header button"))
        .filter(function(e) { return e.getClientRects().length > 0; })
        .map(function(e) { return e.getBoundingClientRect().height; }))
    JS
  end

  def expect_layout(path)
    visit path
    expect(no_horizontal_scroll?).to be(true), "#{path} se desplaza en horizontal"
    expect(min_control_height).to be >= 44, "#{path} tiene un control de menos de 44 px"
  end

  # Los formularios de personas y de asignación no usan Turbo: al enviarlos,
  # el navegador carga un documento nuevo. Si una aserción toma un nodo del
  # documento anterior (para leer su texto o su visibilidad, o para armar el
  # mensaje de una búsqueda que lo encontró) y el documento cambia antes de
  # consultarlo, Chrome responde «Node with given id does not belong to the
  # document», un UnknownError que Capybara no reintenta. Por eso, después de
  # cada envío se espera primero algo que solo tiene el documento nuevo, con
  # una búsqueda que en el anterior no encuentra nada: solo XPath y
  # `visible: :all`, sin consultas por nodo. Cuando aparece, el documento
  # nuevo ya está cargado y las aserciones siguientes lo leen a él.
  def expect_new_document_with(xpath)
    expect(page).to have_xpath(xpath, visible: :all)
  end

  def active_leader_xpath(name)
    "//ul[contains(concat(' ', normalize-space(@class), ' '), ' assignments-active ')]" \
      "//p[@class='account-name'][normalize-space()='#{name}']"
  end

  [ [ 1280, 900 ], [ 375, 812 ] ].each do |width, height|
    it "a #{width} px el listado, la ficha y los formularios no se desplazan y sus controles miden 44 px" do
      page.driver.browser.manage.window.resize_to(width, height)

      expect_layout("/administracion/personas")
      expect_layout("/administracion/personas/#{ada.id}")
      expect(page).to have_button("Terminar asignación", count: 2)
      expect(page).to have_field("Leo Líder (leo.lider@example.test)", type: "radio")
      expect_layout("/administracion/personas/nueva")
      expect_layout("/administracion/personas/#{ada.id}/editar")
    end

    it "a #{width} px crea una persona, le asigna un líder y termina la asignación" do
      page.driver.browser.manage.window.resize_to(width, height)
      visit "/administracion/personas"
      click_link "Nueva persona"
      expect(page).to have_css("h1", text: "Nueva persona")

      # Sin la validación del navegador, para recibir el error del servidor.
      page.execute_script("document.querySelector('form.admin-form').noValidate = true")
      click_button "Guardar"
      expect_new_document_with("//*[@id='name-error']")
      expect(page).to have_css("#name-error", text: "Indicá el nombre.")
      expect(no_horizontal_scroll?).to be(true)

      fill_in "Nombre", with: "Ema Ejemplo"
      fill_in "Rol", with: "Analista"
      click_button "Guardar"
      expect_new_document_with("//h1[normalize-space()='Ema Ejemplo']")
      expect(page).to have_text("Persona creada.")
      expect(page).to have_css("h1", text: "Ema Ejemplo")

      choose "Leo Líder (leo.lider@example.test)"
      click_button "Asignar"
      expect_new_document_with(active_leader_xpath("Leo Líder"))
      expect(page).to have_text("Asignación creada.")

      choose "Luis Líder (luis.lider@example.test)"
      click_button "Asignar"
      expect_new_document_with(active_leader_xpath("Luis Líder"))
      expect(page).to have_text("Asignación creada.")
      within(".assignments-active") { expect(page).to have_text("Leo Líder") }

      first(".assignments-active button", text: "Terminar asignación").click
      expect(page).to have_text("Asignación terminada.")
      expect(page).to have_css(".assignments-ended")
      expect(no_horizontal_scroll?).to be(true)
    end
  end

  # Foco visible por teclado (tarea 1.6): se recorre cada página con Tab y
  # todo control alcanzado en la navegación interna y en el contenido
  # muestra el contorno de foco común.
  def focus_ring_through_tab(steps)
    find("body").click
    Array.new(steps) do
      page.driver.browser.action.send_keys(:tab).perform
      page.evaluate_script(<<~JS)
        (function() {
          var e = document.activeElement, s = getComputedStyle(e);
          var inScope = !!e.closest("main") || !!e.closest("nav[aria-label='Administración']");
          var field = [ "INPUT", "SELECT", "TEXTAREA" ].indexOf(e.tagName) >= 0;
          return { label: ((field ? e.name : e.innerText) || e.tagName).trim(), inScope: inScope,
                   ring: [ s.outlineStyle, s.outlineWidth, s.outlineOffset ].join(" ") };
        })()
      JS
    end.select { |focus| focus["inScope"] }
  end

  def expect_focus_ring(path, steps:, includes:)
    visit path
    focused = focus_ring_through_tab(steps)
    expect(focused.map { |focus| focus["label"] }).to include(*includes), "en #{path} no se alcanzó con Tab: #{includes - focused.map { |f| f["label"] }}"
    focused.each do |focus|
      expect(focus["ring"]).to eq("solid 3px 2px"), "en #{path}, «#{focus["label"]}» sin el foco visible"
    end
  end

  it "muestra el foco por teclado en el listado, la ficha y los formularios" do
    # GL-25: «Feedback» suma un paso de Tab en la cabecera de cada página.
    expect_focus_ring("/administracion/personas", steps: 9, includes: [ "Personas", "Cuentas", "Nueva persona", "Ada Ejemplo" ])
    expect_focus_ring("/administracion/personas/#{ada.id}", steps: 11, includes: [ "Editar", "Terminar asignación", "assignment[leader_id]", "Asignar" ])
    expect_focus_ring("/administracion/personas/nueva", steps: 10, includes: [ "person[name]", "person[role]", "person[team]", "Guardar" ])
    expect_focus_ring("/administracion/personas/#{ada.id}/editar", steps: 10, includes: [ "person[name]", "person[role]", "person[team]", "Guardar" ])
  end

  # Hallazgo visual de la tarea 3.2: a 375 px, el <select> cerrado cortaba
  # «Nombre (correo)». Cada opción de la lista se lee completa, dentro de la
  # pantalla y sin desplazamiento horizontal.
  it "a 375 px cada líder de la lista se lee completo, también con un nombre y un correo largos" do
    create_user(email_address: "maria.jose.lider.de.equipo.extendido@example.test", name: "María José Líder con un nombre bastante largo")
    page.driver.browser.manage.window.resize_to(375, 812)
    visit "/administracion/personas/#{ada.id}"

    options = page.evaluate_script(<<~JS)
      Array.from(document.querySelectorAll("input[type=radio][name='assignment[leader_id]']")).map(function(radio) {
        var label = radio.closest("label") || document.querySelector("label[for='" + radio.id + "']");
        var box = label.getBoundingClientRect();
        return { text: label.innerText.trim(), clipped: label.scrollWidth > label.clientWidth,
                 inside: box.left >= 0 && box.right <= document.documentElement.clientWidth, height: box.height };
      })
    JS

    expect(options.map { |option| option["text"] }).to eq([ "Leo Líder (leo.lider@example.test)",
                                                            "María José Líder con un nombre bastante largo (maria.jose.lider.de.equipo.extendido@example.test)" ])
    options.each do |option|
      expect(option["clipped"]).to be(false), "«#{option["text"]}» se corta"
      expect(option["inside"]).to be(true), "«#{option["text"]}» sale de la pantalla"
      expect(option["height"]).to be >= 44
    end
    expect(no_horizontal_scroll?).to be(true)
  end

  it "con el error de una asignación repetida, la ficha a 375 px no se desplaza" do
    page.driver.browser.manage.window.resize_to(375, 812)
    visit "/administracion/personas/#{ada.id}"
    page.execute_script("var r = document.querySelector('input[name=\"assignment[leader_id]\"]'); r.value = '#{luis.id}'; r.checked = true;")
    click_button "Asignar"

    expect(page).to have_css("#leader_id-error", text: "Luis Líder ya está asignado a esta persona.")
    expect(no_horizontal_scroll?).to be(true)
  end
end
