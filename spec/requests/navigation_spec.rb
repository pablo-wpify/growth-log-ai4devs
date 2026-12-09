require "rails_helper"

# Navegación con sesión (GL-05, P-15): la página de inicio es «Personas» y
# toda página con sesión lleva la cabecera. Solo lectura: el único
# formulario es «Cerrar sesión».
RSpec.describe "Navegación con sesión", type: :request do
  let!(:leader) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro") }

  before { assign(leader, ada) }

  def page
    Nokogiri::HTML(response.body)
  end

  def header
    page.at_css("header nav[aria-label='Principal']")
  end

  it "tras iniciar sesión se llega al listado «Personas» con la cabecera" do
    sign_in_as(leader)
    follow_redirect!

    expect(response).to have_http_status(:ok)
    expect(page.at_css("main h1").text.strip).to eq("Personas")
    expect(page.at_css("title").text).to eq("Personas · Growth Log")
    expect(header.text).to include("Growth Log", "Personas", "Sesión iniciada como Luis Líder")
    expect(header.at_css("form[action='#{session_path}'] button").text.strip).to eq("Cerrar sesión")
  end

  it "la cabecera marca «Personas» como actual en el listado y en la ficha" do
    sign_in_as(leader)

    [ people_path, person_path(ada) ].each do |path|
      get path
      current = header.at_css("a[aria-current='page']")
      expect(current&.text&.strip).to eq("Personas"), "sin «Personas» actual en #{path}"
      expect(current["href"]).to eq(people_path)
    end
  end

  it "la ficha titula la página con el nombre de la persona" do
    sign_in_as(leader)
    get person_path(ada)

    expect(page.at_css("title").text).to eq("Ada Ejemplo · Growth Log")
  end

  it "el inicio de sesión no muestra la cabecera" do
    get new_session_path

    expect(response).to have_http_status(:ok)
    expect(page.at_css("header")).to be_nil
    expect(response.body).not_to include("Cerrar sesión")
  end

  it "el cierre de sesión desde la cabecera lleva al inicio de sesión" do
    sign_in_as(leader)
    get people_path

    delete header.at_css("form")["action"]

    expect(response).to redirect_to(new_session_path)
    get people_path
    expect(response).to redirect_to(new_session_path)
  end

  it "en el listado el único formulario es «Cerrar sesión» y no hay funciones inexistentes" do
    sign_in_as(leader)
    get people_path

    forms = page.css("form")
    expect(forms.size).to eq(1)
    expect(forms.first["action"]).to eq(session_path)
    # GL-25 (I6): «Feedback» es un destino de la cabecera; en el contenido del
    # listado siguen sin aparecer funciones inexistentes.
    expect(page.at_css(".site-nav").text).to include("Feedback")
    expect(page.at_css("main").text).not_to match(/feedback|captura r[aá]pida|administr|crear|editar|asignar|nueva persona/i)
  end

  # Delta de people-browsing (GL-06 y GL-15): la ficha ofrece «Captura
  # rápida», que se abre en una página propia (P-22), y «+ Feedback», cuyo
  # formulario se abre en la ficha. Delta de GL-07: el resumen y la
  # cronología existen; siguen sin existir compartir y los filtros (4.6, 4.7).
  it "en la ficha el único formulario es «Cerrar sesión» y los accesos para registrar feedback son «Captura rápida» y «+ Feedback»" do
    sign_in_as(leader)
    get person_path(ada)

    forms = page.css("form")
    expect(forms.size).to eq(1)
    expect(forms.first["action"]).to eq(session_path)
    capture = page.css("main a").select { |link| link.text.strip == "Captura rápida" }
    expect(capture.size).to eq(1)
    expect(capture.first["href"]).to eq(new_person_feedback_entry_path(ada))
    expect(capture.first["class"].split).to include("button-primary")
    complete = page.css("main a").select { |link| link.text.strip == "+ Feedback" }
    expect(complete.size).to eq(1)
    expect(complete.first["href"]).to eq("/personas/#{ada.id}/entradas/completa")
    expect(complete.first["class"].split).to include("button")
    expect(complete.first["class"].split).not_to include("button-primary")
    expect(page.text).not_to match(/compartir|filtr|limpiar|administr|asignar|nueva persona/i)
  end

  # T1.2 de GL-04 (P-56 de T1.3, ajuste de M440): el enlace «Administración»
  # solo para administradoras activas. Desde T1.3 (tarea 1.5) lleva a la
  # administración de personas, y las vistas de administración muestran la
  # navegación interna «Personas · Cuentas», con la sección abierta marcada.
  # GL-28 (P-103) suma «Comparticiones».
  describe "enlace «Administración»" do
    def internal_nav
      page.at_css("nav[aria-label='Administración']")
    end

    it "una administradora lo ve, lleva a la administración de personas y queda marcado allí" do
      admin = create_admin
      sign_in_as(admin)

      get people_path
      link = header.css("a").find { |a| a.text.strip == "Administración" }
      expect(link["href"]).to eq("/administracion/personas")
      expect(link["aria-current"]).to be_nil
      expect(header.text).to include("Personas", "Administración", "Sesión iniciada como Ana Admin", "Cerrar sesión")

      get link["href"]
      current = header.at_css("a[aria-current='page']")
      expect(current.text.strip).to eq("Administración")
      expect(header.css("a").find { |a| a.text.strip == "Personas" }["aria-current"]).to be_nil
    end

    it "las vistas de administración marcan «Administración» en la cabecera y la sección abierta en la navegación interna" do
      admin = create_admin
      sign_in_as(admin)

      {
        "/administracion/personas" => "Personas",
        "/administracion/personas/nueva" => "Personas",
        "/administracion/personas/#{ada.id}" => "Personas",
        "/administracion/personas/#{ada.id}/editar" => "Personas",
        "/administracion/cuentas" => "Cuentas",
        "/administracion/cuentas/nueva" => "Cuentas",
        "/administracion/comparticiones" => "Comparticiones"
      }.each do |path, section|
        get path
        expect(header.at_css("a[aria-current='page']")&.text&.strip).to eq("Administración"), "cabecera sin «Administración» actual en #{path}"
        links = internal_nav.css("a")
        expect(links.map { |a| a.text.strip }).to eq(%w[ Personas Cuentas Comparticiones ]), "sin navegación interna en #{path}"
        expect(links.map { |a| a["href"] }).to eq(%w[ /administracion/personas /administracion/cuentas /administracion/comparticiones ])
        expect(internal_nav.at_css("a[aria-current='page']").text.strip).to eq(section), "sección mal marcada en #{path}"
      end
    end

    # Defecto de las capturas de la tarea 3.2: el error de asignación se
    # muestra en la ficha desde otro controlador y marcaba «Cuentas».
    it "la ficha con un error de asignación sigue marcando «Personas» en la navegación interna" do
      sign_in_as(create_admin)

      post "/administracion/personas/#{ada.id}/asignaciones", params: { assignment: { leader_id: leader.id } }

      expect(response).to have_http_status(:unprocessable_content)
      expect(header.at_css("a[aria-current='page']")&.text&.strip).to eq("Administración")
      expect(internal_nav.at_css("a[aria-current='page']").text.strip).to eq("Personas")
    end

    it "un líder sin rol de administrador no lo ve" do
      sign_in_as(leader)
      get people_path

      expect(header.text).not_to include("Administración")
    end
  end
end
