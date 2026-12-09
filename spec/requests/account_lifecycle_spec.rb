require "rails_helper"

# Ciclo de vida de cuentas (GL-26; I7, T7.2 a T7.4; 1.11, 1.12, 1.21, 5.11;
# PT-5, PT-6 y PT-9; AM-2 y AM-4; P-98 a P-101). Datos ficticios propios.
RSpec.describe "Ciclo de vida de cuentas", type: :request do
  let!(:admin) { create_admin }
  let!(:luis) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo") }

  def page = Nokogiri::HTML(response.body)
  def row_for(name) = page.css("main .account-row").find { |row| row.at_css(".account-name").text.strip == name }
  def deactivate(user) = patch("/administracion/cuentas/#{user.id}/desactivar")
  def change_role(user, role) = patch("/administracion/cuentas/#{user.id}/rol", params: { rol: role })

  describe "desactivar (T7.2)" do
    it "con sesión abierta, la siguiente petición se rechaza, no vuelve a entrar y sus entradas conservan la autoría (PT-5)" do
      assign(luis, ada)
      entry = FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 10), context: "Entrada de Luis")
      luis_session = open_session { |s| s.post session_path, params: { email_address: luis.email_address, password: luis.password } }
      luis_session.get people_path
      expect(luis_session.response).to have_http_status(:ok)

      sign_in_as(admin)
      deactivate(luis)
      expect(response).to redirect_to("/administracion/cuentas")
      follow_redirect!
      expect(page.at_css(".flash-notice").text).to include("Luis Líder", "desactivada")
      expect(luis.reload.deactivated_at).to be_present
      expect(Session.where(user: luis)).to be_empty

      luis_session.get people_path
      expect([ luis_session.response.status, luis_session.response.location ]).to eq([ 302, "http://www.example.com/session/new" ])
      luis_session.post session_path, params: { email_address: luis.email_address, password: luis.password }
      expect(Session.where(user: luis)).to be_empty
      expect(entry.reload.author).to eq(luis)
      expect(luis.assignments.active.count).to eq(1)
      expect(row_for("Luis Líder").text).to include("Desactivada")
    end

    it "pedirlo otra vez no cambia nada ni muestra aviso" do
      sign_in_as(admin)
      deactivate(luis)
      follow_redirect!
      at = luis.reload.deactivated_at
      deactivate(luis)
      expect(response).to redirect_to("/administracion/cuentas")
      follow_redirect!
      expect(page.at_css(".flash-notice")).to be_nil
      expect(luis.reload.deactivated_at).to eq(at)
    end

    it "rechaza la cuenta propia y las invitadas con 422 y sin cambios (P-100, P-101)" do
      other_admin = create_user(email_address: "eva.admin@example.test", name: "Eva Admin", admin: true)
      invited = User.create_invited!(email_address: "ines.lider@example.test", name: "Inés Invitada", admin: false)
      sign_in_as(admin)

      deactivate(admin)
      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css(".error-summary").text).to include("propia cuenta")
      deactivate(invited)
      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css(".error-summary").text).to include("cuentas activas")
      expect([ admin, invited, other_admin ].map { |u| u.reload.deactivated_at }).to all(be_nil)
    end

    it "un líder no puede desactivar cuentas: 404 y sin cambios" do
      sign_in_as(luis)
      deactivate(lara)
      expect(response).to have_http_status(:not_found)
      expect(lara.reload.deactivated_at).to be_nil
    end
  end

  describe "entradas de un autor desactivado (5.11, PT-6)" do
    it "el destinatario sigue viendo la compartida con la autoría; nadie ve la privada; al terminar su asignación deja de verla" do
      assign(luis, ada)
      lara_assignment = assign(lara, ada)
      shared = FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 10), context: "Compartida de Luis",
                                     status: "ready", signal: "positive", dimension: "delivery")
      private_entry = FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 11), context: "Privada de Luis",
                                            status: "ready", signal: "neutral", dimension: "teamwork")
      FeedbackEntryShare.create!(feedback_entry: shared, recipient: lara, assignment: lara_assignment, shared_by: luis)
      sign_in_as(admin)
      deactivate(luis)
      delete session_path

      sign_in_as(lara)
      get feedback_entry_path(shared)
      expect(response).to have_http_status(:ok)
      expect(page.text).to include("Escrita por Luis Líder", "Compartida de Luis")
      get person_path(ada)
      expect(page.css(".timeline .entry-row-status").map(&:text)).to eq([ "Compartida por Luis Líder · solo lectura" ])
      get feed_path
      expect(page.text).to include("Compartida de Luis")
      expect(page.text).not_to include("Privada de Luis")
      get feedback_entry_path(private_entry)
      expect(response).to have_http_status(:not_found)

      delete session_path
      sign_in_as(admin)
      get feedback_entry_path(private_entry)
      expect(response).to have_http_status(:not_found)
      get "/administracion/personas/#{ada.id}"
      expect(response.body).not_to include("Privada de Luis", "Compartida de Luis")

      lara_assignment.update!(ended_at: Time.current)
      delete session_path
      sign_in_as(lara)
      get feed_path
      expect(page.text).not_to include("Compartida de Luis")
    end
  end

  describe "cambiar el rol (P-98)" do
    it "da y quita el rol de administradora a una cuenta activa ajena" do
      sign_in_as(admin)
      change_role(luis, "administradora")
      expect(response).to redirect_to("/administracion/cuentas")
      follow_redirect!
      expect(page.at_css(".flash-notice").text).to include("Luis Líder", "administradora")
      expect(luis.reload).to be_admin

      delete session_path
      sign_in_as(luis)
      get "/administracion/cuentas"
      expect(response).to have_http_status(:ok)
      delete session_path

      sign_in_as(admin)
      change_role(luis, "lider")
      follow_redirect!
      expect(page.at_css(".flash-notice").text).to include("Luis Líder", "líder")
      expect(luis.reload).not_to be_admin
      delete session_path
      sign_in_as(luis)
      get "/administracion/cuentas"
      expect(response).to have_http_status(:not_found)
    end

    it "rechaza la cuenta propia, las invitadas, las desactivadas y valores desconocidos" do
      create_user(email_address: "eva.admin@example.test", name: "Eva Admin", admin: true)
      invited = User.create_invited!(email_address: "ines.lider@example.test", name: "Inés Invitada", admin: false)
      off = create_user(email_address: "olga.lider@example.test", name: "Olga Desactivada", deactivated_at: Time.current)
      sign_in_as(admin)

      change_role(admin, "lider")
      expect(response).to have_http_status(:unprocessable_content)
      change_role(invited, "administradora")
      expect(response).to have_http_status(:unprocessable_content)
      change_role(off, "administradora")
      expect(response).to have_http_status(:unprocessable_content)
      change_role(luis, "superusuaria")
      expect(response).to have_http_status(:unprocessable_content)
      expect([ admin.reload.admin?, invited.reload.admin?, off.reload.admin?, luis.reload.admin? ]).to eq([ true, false, false, false ])
    end
  end

  describe "última administradora activa (T7.3, PT-9)" do
    it "rechaza desactivar o quitarle el rol a la única administradora activa" do
      sign_in_as(admin)
      deactivate(admin)
      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css(".error-summary").text).to include("última administradora activa")
      change_role(admin, "lider")
      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css(".error-summary").text).to include("última administradora activa")
      expect(admin.reload).to be_admin
      expect(admin.deactivated_at).to be_nil
    end

    it "una administradora invitada no cuenta como activa" do
      User.create_invited!(email_address: "eva.admin@example.test", name: "Eva Admin", admin: true)
      expect(AccountAdministration.deactivate(account: admin, by: admin).error).to include("última administradora activa")
    end
  end

  describe "acciones en el listado de cuentas" do
    it "solo la cuenta activa ajena ofrece cambiar el rol y desactivarla, con confirmación" do
      User.create_invited!(email_address: "ines.lider@example.test", name: "Inés Invitada", admin: false)
      create_user(email_address: "olga.lider@example.test", name: "Olga Desactivada", deactivated_at: Time.current)
      sign_in_as(admin)
      get "/administracion/cuentas"

      actions = ->(name) { row_for(name).css("form button, form input[type=submit]").map { |b| (b["value"] || b.text).strip } }
      expect(actions.("Luis Líder")).to contain_exactly("Hacer administradora", "Desactivar cuenta")
      expect(actions.("Ana Admin")).to be_empty
      expect(actions.("Inés Invitada")).to eq([ "Reenviar invitación" ])
      expect(actions.("Olga Desactivada")).to be_empty
      confirms = row_for("Luis Líder").css("form[data-turbo-confirm]").map { |f| f["data-turbo-confirm"] }
      expect(confirms.size).to eq(2)
      expect(confirms.join(" ")).to include("Luis Líder")
    end
  end

  # T7.4 (1.21): una administradora con personas asignadas ve como líder solo
  # lo suyo y administra todo sin ver entradas; ninguna función amplía la otra.
  describe "cuenta con las dos funciones (T7.4)" do
    it "prueba combinada de las vistas de líder y de la administración" do
      bruno = create_person(name: "Bruno Ejemplo")
      assign(admin, ada)
      assign(luis, ada)
      assign(luis, bruno)
      own = FeedbackEntry.create!(author: admin, person: ada, occurred_on: Date.new(2026, 11, 3), context: "Propia de Ana",
                                  status: "ready", signal: "positive", dimension: "delivery")
      FeedbackEntry.create!(author: luis, person: ada, occurred_on: Date.new(2026, 11, 4), context: "Privada de Luis sobre Ada",
                            status: "ready", signal: "neutral", dimension: "teamwork")
      FeedbackEntry.create!(author: luis, person: bruno, occurred_on: Date.new(2026, 11, 5), context: "Privada de Luis sobre Bruno",
                            status: "ready", signal: "neutral", dimension: "teamwork")
      sign_in_as(admin)

      get people_path
      expect(page.css("main li[data-person-row] [data-person-name]").map { |n| n.text.strip }).to eq([ "Ada Ejemplo" ])
      get person_path(ada)
      expect(page.css(".timeline .entry-row-text").map { |n| n.text.strip }).to eq([ "Propia de Ana" ])
      get person_path(bruno)
      expect(response).to have_http_status(:not_found)
      get feed_path(estado: "todas")
      expect(page.text).to include("Propia de Ana")
      expect(page.text).not_to include("Privada de Luis")

      get "/administracion/personas"
      expect(page.text).to include("Ada Ejemplo", "Bruno Ejemplo")
      get "/administracion/personas/#{bruno.id}"
      expect(response).to have_http_status(:ok)
      expect(page.text).not_to include("Privada de Luis", "Propia de Ana")
      get "/administracion/cuentas"
      expect(page.text).to include("Luis Líder", "Lara Líder")
      expect(page.text).not_to include(own.context)
    end
  end
end
