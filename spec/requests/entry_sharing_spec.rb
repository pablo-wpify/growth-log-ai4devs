require "rails_helper"

# Compartir y revocar una entrada lista (GL-19; spec `entry-sharing`; D2,
# AM-1, PP-5, PP-9, P-79 a P-87; tareas 1.2 a 1.4). Solo el autor con
# asignación activa comparte; el destinatario lee en solo lectura mientras
# la compartición, su asignación ligada y la persona sigan vigentes.
RSpec.describe "Compartir y revocar entradas", type: :request do
  let!(:author) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:leo) { create_user(email_address: "leo.lider@example.test", name: "Leo Líder") }
  let!(:outsider) { create_user(email_address: "oto.lider@example.test", name: "Oto Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo") }
  let!(:author_assignment) { assign(author, ada) }
  let!(:lara_assignment) { assign(lara, ada) }
  let!(:entry) do
    FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 12),
                          context: "Contexto-compartido-#{SecureRandom.hex(4)}", dimension: "teamwork",
                          signal: "positive", status: "ready")
  end

  def page = Nokogiri::HTML(response.body)

  def switch_to(user)
    delete session_path
    sign_in_as(user)
  end

  def share_with(recipient, target = entry)
    post "/entradas/#{target.id}/comparticiones", params: { recipient_id: recipient.id }
  end

  def revoke(share)
    patch "/comparticiones/#{share.id}/revocar"
  end

  def vigentes = FeedbackEntryShare.where(revoked_at: nil)

  def expect_hidden_from(user, target = entry)
    switch_to(user)
    get "/entradas/#{target.id}"
    expect(response).to have_http_status(:not_found)
    expect(response.body).not_to include(target.context)
  end

  def expect_readable_by(user, target = entry)
    switch_to(user)
    get "/entradas/#{target.id}"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include(target.context)
  end

  describe "compartir" do
    before { sign_in_as(author) }

    it "el autor comparte su entrada lista con un líder de la misma persona, ligada a la asignación de ese líder" do
      share_with(lara)

      expect(response).to redirect_to("/entradas/#{entry.id}")
      share = vigentes.sole
      expect([ share.recipient, share.assignment, share.shared_by ]).to eq([ lara, lara_assignment, author ])
      follow_redirect!
      expect(page.at_css(".flash-notice").text).to eq("Compartiste la entrada con Lara Líder. Puede leerla, pero no editarla.")
      expect(page.at_css(".entry-status").text).to eq("Lista · compartida con 1")
      expect(page.at_css(".entry-shares").text).to include("Compartida con:", "Lara Líder")
    end

    it "el selector ofrece solo los destinatarios elegibles, de a uno" do
      assign(leo, ada)
      leo.update!(deactivated_at: Time.current)

      get "/entradas/#{entry.id}"
      options = page.css("form.share-form input[type=radio]").map { |input| input.parent.text.strip }
      expect(options).to eq([ "Lara Líder" ])
      expect(page.css("form.share-form input[type=checkbox]")).to be_empty

      share_with(lara)
      get "/entradas/#{entry.id}"
      expect(page.at_css("form.share-form")).to be_nil
      expect(page.text).to include("No hay otros líderes que acompañen a Ada Ejemplo para compartirla.")
    end

    it "un pedido con un líder no elegible, repetido o ausente responde 422 y no crea nada" do
      share_with(outsider)
      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css(".error-summary").text).to include("Elegí un líder de la lista.")
      post "/entradas/#{entry.id}/comparticiones", params: {}
      expect(response).to have_http_status(:unprocessable_content)
      expect(vigentes).to be_empty

      share_with(lara)
      share_with(lara)
      expect(response).to have_http_status(:unprocessable_content)
      expect(vigentes.count).to eq(1)
    end

    it "un borrador no se comparte, tampoco por URL directa (3.9)" do
      draft = FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 12), context: "Borrador")
      get "/entradas/#{draft.id}"
      expect(page.at_css("form.share-form")).to be_nil

      share_with(lara, draft)
      expect(response).to have_http_status(:not_found)
      expect(FeedbackEntryShare.count).to eq(0)
    end

    it "sin asignación el autor no comparte (3.10)" do
      author_assignment.update!(ended_at: Time.current)

      share_with(lara)
      expect(response).to have_http_status(:not_found)
      expect(FeedbackEntryShare.count).to eq(0)
    end

    it "varias comparticiones independientes: revocar una no afecta a la otra (P-87)" do
      assign(leo, ada)
      share_with(lara)
      share_with(leo)
      expect(vigentes.count).to eq(2)
      get "/entradas/#{entry.id}"
      expect(page.at_css(".entry-status").text).to eq("Lista · compartida con 2")

      revoke(vigentes.find_by!(recipient: lara))
      expect_hidden_from(lara)
      expect_readable_by(leo)
    end
  end

  describe "quién no comparte (PT-2)" do
    before do
      sign_in_as(author)
      share_with(lara)
    end

    it "el destinatario no edita, no marca ni reenvía, también por URL directa" do
      switch_to(lara)
      assign(leo, ada)
      before_state = [ entry.reload.attributes, FeedbackEntryShare.order(:id).pluck(:id, :recipient_id, :revoked_at) ]

      get "/entradas/#{entry.id}/editar"
      expect(response).to have_http_status(:not_found)
      patch "/entradas/#{entry.id}", params: { feedback_entry: { context: "Cambiada" } }
      expect(response).to have_http_status(:not_found)
      patch "/entradas/#{entry.id}/marcar-lista"
      expect(response).to have_http_status(:not_found)
      share_with(leo)
      expect(response).to have_http_status(:not_found)
      revoke(FeedbackEntryShare.sole)
      expect(response).to have_http_status(:not_found)

      expect([ entry.reload.attributes, FeedbackEntryShare.order(:id).pluck(:id, :recipient_id, :revoked_at) ]).to eq(before_state)
    end

    it "otro líder de la misma persona sin compartición no lee ni comparte" do
      assign(leo, ada)
      expect_hidden_from(leo)
      share_with(outsider)
      expect(response).to have_http_status(:not_found)
    end

    it "una administradora sin asignación no lee, no comparte ni revoca (PP-8)" do
      admin = create_admin
      expect_hidden_from(admin)
      share_with(lara)
      expect(response).to have_http_status(:not_found)
      revoke(FeedbackEntryShare.sole)
      expect(response).to have_http_status(:not_found)
      expect(FeedbackEntryShare.sole.revoked_at).to be_nil
    end
  end

  describe "lectura del destinatario" do
    before do
      sign_in_as(author)
      share_with(lara)
    end

    it "lee autor, fecha y campos, con «Compartida por … · solo lectura» y sin acciones" do
      switch_to(lara)
      get "/entradas/#{entry.id}"

      expect(response).to have_http_status(:ok)
      expect(page.at_css(".entry-status").text).to eq("Compartida por Luis Líder · solo lectura")
      expect(page.at_css(".entry-meta").text).to include("Luis Líder", "12/11/2026")
      expect(page.text).to include(entry.context, "Trabajo en equipo", "Positivo")
      expect(page.css("main a, main button").map { |e| e.text.strip }).not_to include("Editar", "Marcar como lista", "Compartir", "Dejar de compartir")
      expect(page.text).not_to include("solo vos", "Ya no acompañás")
    end

    it "ve la versión vigente si el autor la edita después (P-82)" do
      patch "/entradas/#{entry.id}", params: { feedback_entry: { context: "Versión editada" } }

      switch_to(lara)
      get "/entradas/#{entry.id}"
      expect(response.body).to include("Versión editada")
    end
  end

  describe "revocar (PT-3)" do
    before do
      sign_in_as(author)
      share_with(lara)
    end

    let(:share) { FeedbackEntryShare.sole }

    it "registra cuándo y quién revocó, sin borrar ni pedir motivo, y el destinatario deja de leerla" do
      freeze_time do
        revoke(share)
        expect([ share.reload.revoked_at, share.revoked_by ]).to eq([ Time.current, author ])
      end
      expect(response).to redirect_to("/entradas/#{entry.id}")
      follow_redirect!
      expect(page.at_css(".flash-notice").text).to eq("Dejaste de compartir la entrada con Lara Líder.")
      expect(page.at_css(".entry-status").text).to eq("Lista · solo vos")
      expect_hidden_from(lara)
    end

    it "«Dejar de compartir» pide la confirmación del navegador (P-83)" do
      get "/entradas/#{entry.id}"
      form = page.at_css("form[action='/comparticiones/#{share.id}/revocar']")
      expect(form["data-turbo-confirm"]).to eq("¿Dejar de compartir esta entrada con Lara Líder? Va a dejar de verla desde su próxima consulta.")
    end

    it "revocar dos veces no cambia la revocación y vuelve sin aviso" do
      revoke(share)
      follow_redirect!
      first = share.reload.revoked_at
      revoke(share)
      expect(response).to redirect_to("/entradas/#{entry.id}")
      expect(share.reload.revoked_at).to eq(first)
      follow_redirect!
      expect(page.at_css(".flash-notice")).to be_nil
    end

    it "el autor sin asignación revoca desde el detalle, que no ofrece editar ni compartir (P-86, 5.12)" do
      author_assignment.update!(ended_at: Time.current)
      get "/entradas/#{entry.id}"
      buttons = page.css("main button, main a").map { |e| e.text.strip }
      expect(buttons).to include("Dejar de compartir")
      expect(buttons).not_to include("Editar", "Compartir")
      expect(page.at_css("form.share-form")).to be_nil

      revoke(share)
      expect(share.reload.revoked_by).to eq(author)
      expect_hidden_from(lara)
    end
  end

  describe "fin de la asignación del destinatario y reasignación (PT-4, P-79)" do
    before do
      sign_in_as(author)
      share_with(lara)
    end

    it "al terminar pierde la lectura y al reasignarlo no la recupera hasta compartir de nuevo" do
      lara_assignment.update!(ended_at: Time.current)
      expect_hidden_from(lara)

      new_assignment = assign(lara, ada, started_at: Time.current)
      expect_hidden_from(lara)
      get "/personas/#{ada.id}"
      expect(response).to have_http_status(:ok)

      switch_to(author)
      share_with(lara)
      expect(FeedbackEntryShare.where(revoked_at: nil, assignment: new_assignment).count).to eq(1)
      expect_readable_by(lara)
    end
  end

  describe "persona inactiva (P-80)" do
    before do
      sign_in_as(author)
      share_with(lara)
    end

    it "durante la baja no se lee ni se comparte; al reactivarla vuelve la lectura vigente" do
      ada.update!(active: false)
      expect_hidden_from(lara)

      switch_to(author)
      assign(leo, ada)
      share_with(leo)
      expect(response).to have_http_status(:not_found)
      get "/entradas/#{entry.id}"
      expect(response).to have_http_status(:ok)

      ada.update!(active: true)
      expect_readable_by(lara)
    end
  end
end
