require "rails_helper"

# Administración de personas y asignaciones (T1.3 de GL-04; P-57 y P-59 a
# P-63; tarea 1.3): crear y editar personas, asignar líderes y terminar
# asignaciones, con los avisos, los errores y el destino de P-63.
RSpec.describe "Administración de personas", type: :request do
  let!(:admin) { create_admin }
  let!(:luis) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro") }

  def page
    Nokogiri::HTML(response.body)
  end

  def assign_leader(person, leader)
    post "/administracion/personas/#{person.id}/asignaciones", params: { assignment: { leader_id: leader.id } }
  end

  before { sign_in_as(admin) }

  describe "listado" do
    it "muestra todas las personas por nombre, con rol, equipo, estado y líderes activos" do
      create_person(name: "Delia Pausa", active: false)
      assign(luis, ada)
      assign(lara, ada)
      ended = create_person(name: "Bruno Ejemplo")
      assign(luis, ended, ended_at: Time.current)

      get "/administracion/personas"

      expect(response).to have_http_status(:ok)
      rows = page.css(".admin-person-row")
      expect(rows.map { |row| row.at_css(".admin-person-name").text.strip }).to eq([ "Ada Ejemplo", "Bruno Ejemplo", "Delia Pausa" ])
      expect(rows[0].text).to include("Desarrolladora · Equipo Faro", "Activa", "Líderes: Lara Líder, Luis Líder")
      expect(rows[1].text).to include("Sin líderes asignados")
      expect(rows[2].text).to include("Sin rol indicado · Sin equipo indicado", "Inactiva", "Sin líderes asignados")
      expect(page.css("main a").map { |a| a.text.strip }).to include("Nueva persona")
    end
  end

  describe "crear" do
    it "guarda la persona activa con los textos sin espacios y llega a su ficha con un aviso" do
      expect {
        post "/administracion/personas", params: { person: { name: "  Ema Ejemplo ", role: " Analista ", team: " Equipo Faro  " } }
      }.to change(Person, :count).by(1)

      ema = Person.find_by!(name: "Ema Ejemplo")
      expect([ ema.role, ema.team, ema.active ]).to eq([ "Analista", "Equipo Faro", true ])
      expect(response).to redirect_to("/administracion/personas/#{ema.id}")
      follow_redirect!
      expect(page.at_css(".flash-notice").text).to eq("Persona creada.")
    end

    it "guarda un rol o un equipo vacíos como no indicados" do
      post "/administracion/personas", params: { person: { name: "Ema Ejemplo", role: "   ", team: "" } }

      ema = Person.find_by!(name: "Ema Ejemplo")
      expect([ ema.role, ema.team ]).to eq([ nil, nil ])
    end

    it "sin nombre responde 422, no crea nada y conserva los demás datos" do
      expect {
        post "/administracion/personas", params: { person: { name: "   ", role: "Analista", team: "Equipo Faro" } }
      }.not_to change(Person, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css("#name-error").text).to eq("Indicá el nombre.")
      expect(page.at_css("input[name='person[name]']")["aria-describedby"]).to eq("name-error")
      expect(page.at_css("input[name='person[role]']")["value"]).to eq("Analista")
      expect(page.at_css("input[name='person[team]']")["value"]).to eq("Equipo Faro")
    end
  end

  describe "editar" do
    it "cambia el equipo sin tocar el estado ni las asignaciones, y el líder lo ve en «Personas»" do
      assignment = assign(luis, ada)

      patch "/administracion/personas/#{ada.id}", params: { person: { name: "Ada Ejemplo", role: "Desarrolladora", team: " Equipo Norte " } }

      expect(response).to redirect_to("/administracion/personas/#{ada.id}")
      follow_redirect!
      expect(page.at_css(".flash-notice").text).to eq("Persona actualizada.")
      expect(ada.reload.team).to eq("Equipo Norte")
      expect(ada.active).to be(true)
      expect(assignment.reload.ended_at).to be_nil

      delete session_path
      sign_in_as(luis)
      get people_path
      expect(response.body).to include("Equipo Norte")
    end

    it "sin nombre responde 422 en el formulario de edición y no guarda" do
      patch "/administracion/personas/#{ada.id}", params: { person: { name: "" } }

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css("#name-error").text).to eq("Indicá el nombre.")
      expect(ada.reload.name).to eq("Ada Ejemplo")
    end

    it "edita una persona inactiva" do
      delia = create_person(name: "Delia Pausa", active: false)

      patch "/administracion/personas/#{delia.id}", params: { person: { name: "Delia Pausa", team: "Equipo Sur" } }

      expect(response).to redirect_to("/administracion/personas/#{delia.id}")
      expect(delia.reload.team).to eq("Equipo Sur")
      expect(delia.active).to be(false)
    end
  end

  describe "ficha" do
    it "muestra los datos, la asignación activa con correo e inicio y la terminada con inicio y fin" do
      travel_to Time.zone.local(2026, 11, 20, 10) do
        assign(luis, ada, started_at: Time.zone.local(2026, 11, 3, 9))
        assign(lara, ada, started_at: Time.zone.local(2026, 11, 4, 9), ended_at: Time.zone.local(2026, 11, 10, 9))

        get "/administracion/personas/#{ada.id}"
      end

      expect(response).to have_http_status(:ok)
      main = page.at_css("main")
      expect(main.text).to include("Ada Ejemplo", "Desarrolladora · Equipo Faro", "Activa")
      active = main.at_css(".assignments-active")
      expect(active.text).to include("Luis Líder", "luis.lider@example.test", "Desde el 03/11/2026")
      ended = main.at_css(".assignments-ended")
      expect(ended.text).to include("Lara Líder", "Del 04/11/2026 al 10/11/2026")
      expect(main.css("a").map { |a| a.text.strip }).to include("Editar")
      expect(main.css("button").map { |b| b.text.strip }).to include("Asignar", "Terminar asignación")
    end
  end

  describe "asignar" do
    it "asigna un segundo líder, que ve a la persona en «Personas» y abre su ficha" do
      assign(luis, ada)

      freeze_time do
        assign_leader(ada, lara)
        expect(Assignment.active.find_by!(leader: lara, person: ada).started_at).to eq(Time.current)
      end

      expect(response).to redirect_to("/administracion/personas/#{ada.id}")
      follow_redirect!
      expect(page.at_css(".flash-notice").text).to eq("Asignación creada.")
      expect(Assignment.active.where(person: ada).count).to eq(2)

      delete session_path
      sign_in_as(lara)
      get people_path
      expect(response.body).to include("Ada Ejemplo")
      get person_path(ada)
      expect(response).to have_http_status(:ok)
    end

    # Hallazgo visual de la tarea 3.2: un <select> cerrado corta «Nombre
    # (correo)» a 375 px. Decisión de Pablo (01/12/2026): lista de opciones.
    it "ofrece los líderes como lista de opciones «Nombre (correo)» bajo «Líder», sin elegir ninguno de antemano" do
      get "/administracion/personas/#{ada.id}"

      form = page.at_css("form[action='/administracion/personas/#{ada.id}/asignaciones']")
      expect(form.at_css("select")).to be_nil
      fieldset = form.at_css("fieldset")
      expect(fieldset.at_css("legend").text.strip).to eq("Líder")
      radios = fieldset.css("input[type='radio'][name='assignment[leader_id]']")
      expect(radios.map { |radio| radio["value"].to_i }).to eq([ lara.id, luis.id ])
      expect(radios.map { |radio| fieldset.at_css("label[for='#{radio["id"]}']").text.strip })
        .to eq([ "Lara Líder (lara.lider@example.test)", "Luis Líder (luis.lider@example.test)" ])
      expect(radios.none? { |radio| radio["checked"] }).to be(true)
    end

    it "sin elegir un líder responde 422 con «Elegí un líder de la lista.» y no crea nada" do
      expect { post "/administracion/personas/#{ada.id}/asignaciones", params: { assignment: { leader_id: "" } } }
        .not_to change(Assignment, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css("#leader_id-error").text).to eq("Elegí un líder de la lista.")
    end

    it "una asignación repetida responde 422 en la ficha y queda una sola activa" do
      assign(luis, ada)

      assign_leader(ada, luis)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css("#leader_id-error").text).to eq("Luis Líder ya está asignado a esta persona.")
      expect(Assignment.active.where(leader: luis, person: ada).count).to eq(1)
    end

    it "con dos inserciones del mismo par, el índice deja una sola activa y la segunda responde 422" do
      assign(luis, ada)
      allow(Assignment).to receive(:active_between?).and_return(false)

      assign_leader(ada, luis)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css("#leader_id-error").text).to eq("Luis Líder ya está asignado a esta persona.")
      expect(Assignment.active.where(leader: luis, person: ada).count).to eq(1)
    end

    it "una persona inactiva no ofrece asignar y el pedido directo responde 422 sin crear nada" do
      delia = create_person(name: "Delia Pausa", active: false)

      get "/administracion/personas/#{delia.id}"
      expect(page.at_css("[name='assignment[leader_id]']")).to be_nil
      expect(page.text).to include("Mientras la persona esté inactiva, sus líderes no acceden a su ficha.")

      expect { assign_leader(delia, luis) }.not_to change(Assignment, :count)
      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css(".error-summary").text.strip).to eq("No se asignan líderes a una persona inactiva.")
    end

    # Revisión de T1.3: sin otros líderes elegibles no hay selector, así que
    # el error de la asignación repetida queda en el resumen accesible.
    it "repetir la única cuenta elegible responde 422 con el error en el resumen, sin selector vacío ni «Asignar»" do
      lara.update!(deactivated_at: Time.current)
      assign(luis, ada)

      assign_leader(ada, luis)

      expect(response).to have_http_status(:unprocessable_content)
      expect(Assignment.active.where(leader: luis, person: ada).count).to eq(1)
      summary = page.at_css(".error-summary[role='alert']")
      expect(summary.text.strip).to eq("Luis Líder ya está asignado a esta persona.")
      expect(page.at_css("[name='assignment[leader_id]']")).to be_nil
      expect(page.at_css("main fieldset")).to be_nil
      expect(page.css("main button").map { |b| b.text.strip }).not_to include("Asignar")
      expect(page.at_css(".no-eligible-leaders").text.strip).to eq("No hay líderes activos disponibles para asignar.")
    end

    # Sin líderes elegibles (decisión de Pablo, 01/12/2026): ni selector
    # vacío ni «Asignar», sino un aviso.
    it "sin líderes elegibles no muestra el selector ni «Asignar» y lo avisa" do
      assign(luis, ada)
      assign(lara, ada)

      get "/administracion/personas/#{ada.id}"

      expect(page.at_css("[name='assignment[leader_id]']")).to be_nil
      expect(page.css("main button").map { |b| b.text.strip }).not_to include("Asignar")
      expect(page.at_css(".no-eligible-leaders").text.strip).to eq("No hay líderes activos disponibles para asignar.")
    end

    it "una cuenta desactivada o inexistente responde 422 sin crear nada" do
      eva = create_user(email_address: "eva.inactiva@example.test", name: "Eva Inactiva", deactivated_at: Time.current)

      get "/administracion/personas/#{ada.id}"
      expect(page.css("select[name='assignment[leader_id]'] option").map(&:text).join).not_to include("Eva Inactiva")

      [ eva.id, User.maximum(:id) + 100 ].each do |leader_id|
        expect {
          post "/administracion/personas/#{ada.id}/asignaciones", params: { assignment: { leader_id: leader_id } }
        }.not_to change(Assignment, :count)
        expect(response).to have_http_status(:unprocessable_content)
        expect(page.at_css("#leader_id-error").text).to eq("Elegí un líder de la lista.")
      end
    end

    it "una cuenta invitada que todavía no aceptó no se ofrece ni se asigna" do
      invited, = create_invited_account(invited_by: create_admin(email_address: "otra.admin@example.test", name: "Otra Admin"),
                                        email_address: "ines.invitada@example.test", name: "Inés Invitada")

      get "/administracion/personas/#{ada.id}"
      expect(page.css("select[name='assignment[leader_id]'] option").map(&:text).join).not_to include("Inés Invitada")

      expect { assign_leader(ada, invited) }.not_to change(Assignment, :count)
      expect(response).to have_http_status(:unprocessable_content)
    end
  end

  describe "terminar" do
    let!(:entry) do
      FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 12),
                            context: "Contexto-propio-#{SecureRandom.hex(4)}", dimension: "teamwork", signal: "positive")
    end
    let!(:assignment) { assign(luis, ada) }

    it "fija la fecha de fin, conserva la asignación, y el líder pierde la ficha pero lee su entrada" do
      freeze_time do
        patch "/administracion/asignaciones/#{assignment.id}/terminar"
        expect(assignment.reload.ended_at).to eq(Time.current)
      end

      expect(response).to redirect_to("/administracion/personas/#{ada.id}")
      follow_redirect!
      expect(page.at_css(".flash-notice").text).to eq("Asignación terminada.")
      expect(Assignment.exists?(assignment.id)).to be(true)
      expect(ada.reload.active).to be(true)

      delete session_path
      sign_in_as(luis)
      get people_path
      # GL-24 (P-92): la persona sale del listado de asignadas y su ficha no
      # se enlaza; sus entradas propias pueden aparecer en la sección de
      # entradas sobre personas que ya no acompaña.
      expect(page.css("main li[data-person-row]").map(&:text).join).not_to include("Ada Ejemplo")
      expect(page.css("main a[href='#{person_path(ada)}']")).to be_empty
      get person_path(ada)
      expect(response).to have_http_status(:not_found)
      get feedback_entry_path(entry)
      expect(response).to have_http_status(:ok)
    end

    it "terminar dos veces no cambia la fecha de fin y vuelve a la ficha sin aviso ni error" do
      assignment.update!(started_at: Time.zone.local(2026, 11, 1, 9))
      first_end = nil
      travel_to Time.zone.local(2026, 11, 20, 10) do
        patch "/administracion/asignaciones/#{assignment.id}/terminar"
        first_end = assignment.reload.ended_at
        follow_redirect!
        expect(page.at_css(".flash-notice").text).to eq("Asignación terminada.")
      end

      travel_to Time.zone.local(2026, 11, 21, 10) do
        patch "/administracion/asignaciones/#{assignment.id}/terminar"
      end

      expect(assignment.reload.ended_at).to eq(first_end)
      expect(response).to redirect_to("/administracion/personas/#{ada.id}")
      follow_redirect!
      expect(page.at_css(".flash-notice")).to be_nil
      expect(page.at_css(".error-summary")).to be_nil
    end

    it "reasignar después crea una asignación nueva y conserva la terminada" do
      patch "/administracion/asignaciones/#{assignment.id}/terminar"
      assign_leader(ada, luis)

      expect(Assignment.where(leader: luis, person: ada).count).to eq(2)
      expect(Assignment.active.where(leader: luis, person: ada).count).to eq(1)
    end

    it "termina la asignación activa de una persona inactiva" do
      ada.update!(active: false)

      patch "/administracion/asignaciones/#{assignment.id}/terminar"

      expect(assignment.reload.ended_at).to be_present
    end

    it "una asignación inexistente responde 404" do
      patch "/administracion/asignaciones/#{Assignment.maximum(:id) + 100}/terminar"

      expect(response).to have_http_status(:not_found)
    end
  end
end
