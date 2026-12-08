require "rails_helper"

# Baja y reactivación de personas (GL-18, T7.1; criterios 1.6, 1.7 y 1.14;
# P-74 a P-78; tareas 1.1 a 1.4). Solo una administradora activa, desde la
# ficha de administración. La baja conserva las asignaciones y las entradas
# (P-74); al reactivar, los líderes con asignación activa recuperan el
# acceso. Ninguna de las dos acciones lee feedback.
RSpec.describe "Administración de personas: baja y reactivación", type: :request do
  let!(:admin) { create_admin }
  let!(:luis) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro") }
  let!(:assignment) { assign(luis, ada) }
  let!(:entry) do
    FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 12),
                          context: "Contexto-propio-#{SecureRandom.hex(4)}", dimension: "teamwork", signal: "positive")
  end

  def page
    Nokogiri::HTML(response.body)
  end

  def snapshot
    [ Person.order(:id).pluck(:id, :name, :role, :team, :active),
      Assignment.order(:id).pluck(:id, :leader_id, :person_id, :started_at, :ended_at),
      FeedbackEntry.order(:id).pluck(:id, :person_id, :status, :context) ]
  end

  def deactivate(person = ada)
    patch "/administracion/personas/#{person.id}/baja"
  end

  def reactivate(person = ada)
    patch "/administracion/personas/#{person.id}/reactivar"
  end

  def switch_to(user)
    delete session_path
    sign_in_as(user)
  end

  describe "autorización (tarea 1.1)" do
    it "un líder que tiene asignada a la persona recibe 404 al darla de baja y al reactivarla, sin cambios" do
      inactive = create_person(name: "Delia Pausa", active: false)
      assign(luis, inactive)
      sign_in_as(luis)
      before = snapshot

      deactivate
      expect(response).to have_http_status(:not_found)
      expect(response.body).not_to include("Ada Ejemplo")
      reactivate(inactive)
      expect(response).to have_http_status(:not_found)

      expect(snapshot).to eq(before)
      expect([ ada.reload.active, inactive.reload.active ]).to eq([ true, false ])
    end

    it "una administradora desactivada no tiene sesión y no da de baja" do
      admin.update!(deactivated_at: Time.current)
      before = snapshot

      sign_in_as(admin)
      deactivate

      expect(response).to redirect_to(new_session_path)
      expect(snapshot).to eq(before)
    end

    it "una persona inexistente responde 404" do
      sign_in_as(admin)

      patch "/administracion/personas/0/baja"
      expect(response).to have_http_status(:not_found)
      patch "/administracion/personas/0/reactivar"
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "comportamiento (tarea 1.2)" do
    before { sign_in_as(admin) }

    it "dar de baja deja a la persona inactiva, conserva la asignación sin fin y la entrada, y vuelve a la ficha con el aviso" do
      deactivate

      expect(response).to redirect_to("/administracion/personas/#{ada.id}")
      expect(ada.reload.active).to be(false)
      expect(assignment.reload.ended_at).to be_nil
      expect(FeedbackEntry.exists?(entry.id)).to be(true)

      follow_redirect!
      expect(page.at_css(".flash-notice").text).to eq("Ada Ejemplo quedó inactiva. Sus líderes ya no acceden a su ficha.")
      expect(page.at_css(".account-meta").text).to include("Inactiva")
      expect(page.text).to include("Mientras la persona esté inactiva, sus líderes no acceden a su ficha. Al reactivarla, los líderes asignados vuelven a acceder.")
      buttons = page.css("main button").map { |b| b.text.strip }
      expect(buttons).to include("Reactivar")
      expect(buttons).not_to include("Dar de baja")
      expect(page.at_css(".assignments-active").text).to include("Luis Líder")
    end

    it "reactivar deja a la persona activa, sin confirmación, y la ficha vuelve a ofrecer asignar y dar de baja" do
      # Otro líder elegible: Luis ya está asignado, y sin elegibles la ficha
      # no muestra el formulario de asignar (T1.3).
      create_user(email_address: "lara.lider@example.test", name: "Lara Líder")
      ada.update!(active: false)

      reactivate

      expect(response).to redirect_to("/administracion/personas/#{ada.id}")
      expect(ada.reload.active).to be(true)
      expect(assignment.reload.ended_at).to be_nil
      follow_redirect!
      expect(page.at_css(".flash-notice").text).to eq("Ada Ejemplo quedó activa. Sus líderes asignados vuelven a acceder.")
      expect(page.at_css(".account-meta").text).to include("Activa")
      expect(page.at_css("form[action='/administracion/personas/#{ada.id}/asignaciones']")).to be_present
      buttons = page.css("main button").map { |b| b.text.strip }
      expect(buttons).to include("Dar de baja")
      expect(buttons).not_to include("Reactivar")
    end

    it "solo «Dar de baja» pide la confirmación del navegador (P-75)" do
      get "/administracion/personas/#{ada.id}"
      deactivate_form = page.at_css("form[action='/administracion/personas/#{ada.id}/baja']")
      expect(deactivate_form["data-turbo-confirm"]).to eq("¿Dar de baja a Ada Ejemplo? Sus líderes dejarán de acceder a su ficha hasta que la reactives.")

      ada.update!(active: false)
      get "/administracion/personas/#{ada.id}"
      reactivate_form = page.at_css("form[action='/administracion/personas/#{ada.id}/reactivar']")
      expect(reactivate_form).to be_present
      expect(reactivate_form["data-turbo-confirm"]).to be_nil
    end

    it "dar de baja a una persona ya inactiva no cambia nada y vuelve a la ficha sin aviso ni error" do
      ada.update!(active: false)
      before = snapshot

      deactivate

      expect(response).to redirect_to("/administracion/personas/#{ada.id}")
      expect(snapshot).to eq(before)
      follow_redirect!
      expect(response).to have_http_status(:ok)
      expect(page.at_css(".flash-notice")).to be_nil
    end

    it "reactivar a una persona ya activa no cambia nada y vuelve a la ficha sin aviso ni error" do
      before = snapshot

      reactivate

      expect(response).to redirect_to("/administracion/personas/#{ada.id}")
      expect(snapshot).to eq(before)
      follow_redirect!
      expect(response).to have_http_status(:ok)
      expect(page.at_css(".flash-notice")).to be_nil
    end

    it "el listado de administración muestra a la persona dada de baja como «Inactiva» y sigue mostrándola (1.7, P-76)" do
      deactivate

      get "/administracion/personas"
      row = page.css(".admin-person-row").find { |r| r.text.include?("Ada Ejemplo") }
      expect(row.text).to include("Inactiva")
    end
  end

  describe "efecto con las reglas vigentes (tarea 1.3)" do
    it "después de la baja, el líder pierde «Personas» y la ficha, y como autor lee su entrada pero no edita ni crea" do
      sign_in_as(admin)
      deactivate
      switch_to(luis)

      get people_path
      expect(response.body).not_to include("Ada Ejemplo")
      get person_path(ada)
      expect(response).to have_http_status(:not_found)
      get feedback_entry_path(entry)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(entry.context)

      patch feedback_entry_path(entry), params: { feedback_entry: { context: "Cambiada" } }
      expect(response).to have_http_status(:not_found)
      post person_feedback_entries_path(ada), params: { feedback_entry: { context: "Nueva sobre inactiva" } }
      expect(response).to have_http_status(:not_found)
      expect(entry.reload.context).not_to eq("Cambiada")
      expect(FeedbackEntry.where(context: "Nueva sobre inactiva")).to be_empty
    end

    it "después de la reactivación, el líder con asignación activa vuelve a verla, abre su ficha y crea una entrada (P-74)" do
      sign_in_as(admin)
      deactivate
      reactivate
      switch_to(luis)

      get people_path
      expect(response.body).to include("Ada Ejemplo")
      get person_path(ada)
      expect(response).to have_http_status(:ok)
      post person_feedback_entries_path(ada), params: { feedback_entry: { context: "Nueva tras reactivar" } }
      expect(response).to redirect_to(person_path(ada))
      expect(FeedbackEntry.where(context: "Nueva tras reactivar", author: luis, person: ada).count).to eq(1)
    end

    it "un líder cuya asignación terminó durante la baja no recupera el acceso al reactivar" do
      sign_in_as(admin)
      deactivate
      patch "/administracion/asignaciones/#{assignment.id}/terminar"
      reactivate
      switch_to(luis)

      get people_path
      # GL-24 (P-92): la persona sale del listado de asignadas y su ficha no
      # se enlaza; sus entradas propias pueden aparecer en la sección de
      # entradas sobre personas que ya no acompaña.
      expect(page.css("main li[data-person-row]").map(&:text).join).not_to include("Ada Ejemplo")
      expect(page.css("main a[href='#{person_path(ada)}']")).to be_empty
      get person_path(ada)
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "sin lectura de feedback (tarea 1.4)" do
    def feedback_queries
      queries = []
      callback = ->(*, payload) { queries << payload[:sql] if payload[:sql].include?("feedback_entries") }
      ActiveSupport::Notifications.subscribed(callback, "sql.active_record") { yield }
      queries
    end

    it "ni la baja ni la reactivación consultan feedback_entries ni muestran texto, conteos o fechas de entradas" do
      sign_in_as(admin)

      queries = feedback_queries do
        deactivate
        follow_redirect!
        expect(response.body).not_to include(entry.context, "12/11/2026")
        expect(response.body).not_to match(/entradas? listas?|borrador|Último hecho|Positivos|A mejorar/i)
        reactivate
        follow_redirect!
        expect(response.body).not_to include(entry.context, "12/11/2026")
      end

      expect(queries).to be_empty
    end
  end
end
