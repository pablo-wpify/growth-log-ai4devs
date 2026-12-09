require "rails_helper"

# Invitar y corregir el correo en el navegador (T1.2 de GL-04; P-68, M444).
# Con Turbo Drive, una respuesta 200 a un formulario no se muestra: la
# confirmación previa tiene que verse igual en el navegador. La acción
# principal es un botón con el texto claro de GL-13 sobre el terracota.
RSpec.describe "Invitaciones en el navegador", type: :system do
  let!(:admin) { create_admin }
  let(:password) { generated_password }

  before do
    admin.update!(password: password)
    visit new_session_path
    fill_in "Correo", with: admin.email_address
    fill_in "Contraseña", with: password
    click_button "Iniciar sesión"
    expect(page).to have_button("Cerrar sesión")
  end

  # Mantenimiento de pruebas (GL-27, como GL-20): los formularios de
  # invitación tienen Turbo desactivado, así que cada envío carga un documento
  # nuevo. Si una aserción con filtro de texto toma un nodo del documento
  # anterior y el documento cambia antes de leerlo, Chrome responde «Node with
  # given id does not belong to the document», que Capybara 3.40 no reintenta.
  # Esta espera busca algo que solo tiene el documento nuevo, con XPath y
  # `visible: :all`, sin consultas por nodo; cuando aparece, las aserciones
  # siguientes ya leen el documento nuevo. Sin esperas fijas ni reintentos.
  def expect_new_document_with(xpath)
    expect(page).to have_xpath(xpath, visible: :all)
  end

  def primary_text_color(label)
    page.evaluate_script("getComputedStyle(Array.from(document.querySelectorAll('main .button-primary')).find(e => e.textContent.trim() === #{label.to_json})).color")
  end

  { 1280 => 900, 375 => 812 }.each do |width, height|
    it "a #{width} px muestra la confirmación, invita y vuelve al listado" do
      page.driver.browser.manage.window.resize_to(width, height)
      visit administration_new_account_path
      expect(primary_text_color("Revisar la invitación")).to eq("rgb(255, 255, 255)")

      fill_in "Nombre", with: "Lara Líder"
      fill_in "Correo", with: "lara.lider@example.test"
      click_button "Revisar la invitación"

      expect_new_document_with("//h1[normalize-space()='Confirmar la invitación']")
      expect(page).to have_css("h1", text: "Confirmar la invitación")
      expect(page).to have_text("lara.lider@example.test")
      expect(User.where(email_address: "lara.lider@example.test")).to be_empty
      expect(primary_text_color("Confirmar e invitar")).to eq("rgb(255, 255, 255)")

      click_button "Confirmar e invitar"

      expect_new_document_with("//p[contains(concat(' ', normalize-space(@class), ' '), ' flash-notice ')][normalize-space()='Invitación enviada a lara.lider@example.test.']")
      expect(page).to have_text("Invitación enviada a lara.lider@example.test.")
      expect(page).to have_css("li.account-row", text: "Lara Líder")
      expect(page.evaluate_script("document.documentElement.scrollWidth <= document.documentElement.clientWidth")).to be(true)
    end
  end

  it "«Corregir los datos» vuelve al formulario con los datos" do
    visit administration_new_account_path
    fill_in "Nombre", with: "Lara Líder"
    fill_in "Correo", with: "lara.lider@example.test"
    click_button "Revisar la invitación"
    expect_new_document_with("//h1[normalize-space()='Confirmar la invitación']")
    click_button "Corregir los datos"

    expect_new_document_with("//h1[normalize-space()='Invitar una cuenta']")
    expect(page).to have_css("h1", text: "Invitar una cuenta")
    expect(page).to have_field("Nombre", with: "Lara Líder")
  end

  it "corrige el correo de una cuenta invitada con confirmación" do
    user, = create_invited_account(invited_by: admin, email_address: "lara.lidr@example.test")
    InvitationDomains.reconcile!
    visit administration_edit_account_path(user)

    fill_in "Correo corregido", with: "lara.lider@example.test"
    click_button "Revisar la corrección"
    expect_new_document_with("//h1[normalize-space()='Confirmar la corrección']")
    expect(page).to have_css("h1", text: "Confirmar la corrección")

    click_button "Confirmar y enviar"
    expect_new_document_with("//p[contains(concat(' ', normalize-space(@class), ' '), ' flash-notice ')][normalize-space()='Correo corregido. Invitación enviada a lara.lider@example.test.']")
    expect(page).to have_text("Correo corregido. Invitación enviada a lara.lider@example.test.")
    expect(user.reload.email_address).to eq("lara.lider@example.test")
  end

  # visual-language «Pantallas angostas» con el enlace «Administración»
  # (M444): la cabecera ocupa dos filas como máximo, sin elementos
  # superpuestos ni ocultos, y sus controles miden 44 px.
  [ 1280, 375 ].each do |width|
    it "a #{width} px la cabecera de una administradora ocupa dos filas como máximo, sin superposiciones" do
      page.driver.browser.manage.window.resize_to(width, 900)
      visit administration_accounts_path

      layout = page.evaluate_script(<<~JS)
        (function() {
          var items = Array.from(document.querySelector(".site-nav").children);
          var boxes = items.filter(function(e) { return e.getClientRects().length > 0; }).map(function(e) { return e.getBoundingClientRect(); });
          var overlaps = 0;
          for (var i = 0; i < boxes.length; i++) for (var j = i + 1; j < boxes.length; j++) {
            var a = boxes[i], b = boxes[j];
            if (a.left < b.right - 0.5 && b.left < a.right - 0.5 && a.top < b.bottom - 0.5 && b.top < a.bottom - 0.5) overlaps++;
          }
          var sorted = boxes.slice().sort(function(a, b) { return a.top - b.top; });
          var rows = 0, bottom = -Infinity;
          sorted.forEach(function(r) { if (r.top >= bottom - 0.5) { rows++; bottom = r.bottom; } else { bottom = Math.max(bottom, r.bottom); } });
          var controls = Array.from(document.querySelectorAll(".site-nav a, .site-nav button")).map(function(e) { return e.getBoundingClientRect().height; });
          var clipped = items.filter(function(e) { return e.scrollWidth > e.clientWidth + 1; }).length;
          return { items: items.length, visible: boxes.length, overlaps: overlaps, clipped: clipped, rows: rows, minControl: Math.min.apply(null, controls),
                   overflow: document.documentElement.scrollWidth > document.documentElement.clientWidth };
        })()
      JS

      expect(layout["visible"]).to eq(layout["items"])
      expect(layout["overlaps"]).to eq(0), "#{layout["overlaps"]} elementos superpuestos en la cabecera"
      expect(layout["clipped"]).to eq(0), "#{layout["clipped"]} elementos con el texto desbordado"
      expect(layout["rows"]).to be <= 2
      expect(layout["minControl"]).to be >= 44
      expect(layout["overflow"]).to be(false)
    end
  end
end
