require "rails_helper"

# Revocación administrativa de comparticiones (GL-28; I8, T8.1; 1.13, AM-3,
# PP-5, PP-8, RN-9, RN-11, PT-1 y PT-10; P-102 a P-109). La administración
# ve solo metadatos de las comparticiones vigentes y revoca una con motivo,
# sin leer la entrada ni consultar `feedback_entries`.
RSpec.describe "Administración de comparticiones", type: :request do
  let!(:admin) { create_admin }
  let!(:author) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:lara) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo") }
  let!(:author_assignment) { assign(author, ada) }
  let!(:lara_assignment) { assign(lara, ada) }
  let!(:entry) do
    FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 12),
                          context: "Contexto-#{SecureRandom.hex(6)}", evidence: "Evidencia-#{SecureRandom.hex(6)}",
                          impact: "Impacto-#{SecureRandom.hex(6)}", dimension: "teamwork", signal: "positive", status: "ready")
  end
  let!(:share) { share_entry(entry, lara, lara_assignment) }

  let(:reason) { "Motivo-#{SecureRandom.hex(6)}" }

  def share_entry(target, recipient, assignment)
    FeedbackEntryShare.create!(feedback_entry: target, recipient: recipient, assignment: assignment, shared_by: target.author)
  end

  def ready_entry(person: ada, by: author)
    FeedbackEntry.create!(author: by, person: person, occurred_on: Date.new(2026, 11, 12), context: "Contexto-#{SecureRandom.hex(6)}",
                          dimension: "teamwork", signal: "positive", status: "ready")
  end

  def switch_to(user)
    delete session_path
    sign_in_as(user)
  end

  def revoke_as_admin(target, motivo)
    patch "/administracion/comparticiones/#{target.id}/revocar", params: { share: { revocation_reason: motivo } }
  end

  def rows = Nokogiri::HTML(response.body).css("li.share-row")

  def share_time(target) = target.created_at.in_time_zone.strftime("%d/%m/%Y %H:%M")

  def feedback_queries
    queries = []
    callback = ->(*, payload) { queries << payload[:sql] if payload[:sql].include?("feedback_entries") }
    ActiveSupport::Notifications.subscribed(callback, "sql.active_record") { yield }
    queries
  end

  # Nada de la entrada, ni correos (P-102).
  def expect_no_entry_data(body, target = entry)
    expect(body).not_to include(target.context, target.evidence, target.impact, "12/11/2026")
    expect(body).not_to match(/Positivo|A mejorar|Neutral|Trabajo en equipo|Calidad técnica|Comunicación|Iniciativa/)
    expect(body).not_to include(author.email_address, lara.email_address)
  end

  describe "consulta" do
    before { sign_in_as(admin) }

    it "muestra solo persona, autor, destinatario y fecha y hora de las vigentes, también con la persona inactiva (P-102 a P-104)" do
      leo = create_user(email_address: "leo.lider@example.test", name: "Leo Líder")
      bruno = create_person(name: "Bruno Ejemplo")
      assign(author, bruno)
      inactive_share = share_entry(ready_entry(person: bruno), leo, assign(leo, bruno))
      bruno.update!(active: false)
      rita = create_user(email_address: "rita.lider@example.test", name: "Rita Revocada")
      share_entry(ready_entry, rita, assign(rita, ada)).revoke!(by: author)
      ended_recipient = create_user(email_address: "tomas.lider@example.test", name: "Tomás Terminado")
      ended_assignment = assign(ended_recipient, ada)
      share_entry(ready_entry, ended_recipient, ended_assignment)
      ended_assignment.update!(ended_at: Time.current)

      get "/administracion/comparticiones"

      expect(response).to have_http_status(:ok)
      expect(rows.size).to eq(2)
      expect(rows.first.text).to include("Bruno Ejemplo", "Luis Líder", "Leo Líder", share_time(inactive_share))
      expect(rows.last.text).to include("Ada Ejemplo", "Luis Líder", "Lara Líder", share_time(share))
      expect(response.body).not_to include("Rita Revocada", "Tomás Terminado")
      expect_no_entry_data(response.body)
    end

    it "pagina de a 20, de la más reciente a la más antigua (P-108)" do
      20.times { |i| travel_to(i.minutes.from_now) { share_entry(ready_entry, lara, lara_assignment) } }

      get "/administracion/comparticiones"
      expect(rows.size).to eq(20)
      expect(response.body).to include("Página 1 de 2")

      get "/administracion/comparticiones?pagina=2"
      expect(rows.size).to eq(1)
      expect(rows.sole.text).to include(share_time(share))
      expect(response.body).to include("Página 2 de 2")
    end

    it "sin comparticiones vigentes lo dice" do
      share.revoke!(by: author)

      get "/administracion/comparticiones"

      expect(rows).to be_empty
      expect(response.body).to include("No hay comparticiones vigentes.")
    end
  end

  # PT-10 de punta a punta: consulta con metadatos, revocación con motivo,
  # registro, efecto sobre el destinatario y límites de la administradora.
  it "recorre PT-10: revoca sin leer, L2 deja de verla y la administradora no comparte, no edita ni lee" do
    sign_in_as(admin)
    get "/administracion/comparticiones"
    expect(rows.sole.text).to include("Ada Ejemplo", "Luis Líder", "Lara Líder")

    revoke_as_admin(share, reason)

    expect(response).to redirect_to("/administracion/comparticiones")
    follow_redirect!
    expect(response.body).to include("Revocaste la compartición de Luis Líder con Lara Líder.")
    expect(response.body).not_to include(reason)
    expect(rows).to be_empty
    share.reload
    expect([ share.revoked_by, share.revocation_reason ]).to eq([ admin, reason ])
    expect(share.revoked_at).to be_within(1.minute).of(Time.current)

    post "/entradas/#{entry.id}/comparticiones", params: { recipient_id: lara.id }
    expect(response).to have_http_status(:not_found)
    patch "/entradas/#{entry.id}", params: { feedback_entry: { context: "Editado por la administración" } }
    expect(response).to have_http_status(:not_found)
    get "/entradas/#{entry.id}"
    expect(response).to have_http_status(:not_found)
    expect(response.body).not_to include(entry.context)
    expect(FeedbackEntryShare.where(revoked_at: nil)).to be_empty
    expect(entry.reload.context).not_to eq("Editado por la administración")

    switch_to(lara)
    get "/entradas/#{entry.id}"
    expect(response).to have_http_status(:not_found)
    expect(response.body).not_to include(reason)
    get "/feedback?estado=todas"
    expect(response.body).not_to include(entry.context, reason)
    get "/personas/#{ada.id}"
    expect(response.body).not_to include(entry.context, reason)

    switch_to(author)
    get "/entradas/#{entry.id}"
    expect(response.body).to include("Lista · solo vos")
    expect(response.body).not_to include(reason)
    get "/feedback?estado=todas"
    expect(response.body).not_to include(reason)
  end

  describe "revocar" do
    before { sign_in_as(admin) }

    it "sin motivo responde 422 con el error y la compartición sigue vigente (P-105)" do
      [ "", "   " ].each do |motivo|
        revoke_as_admin(share, motivo)

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.body).to include("Indicá el motivo de la revocación.")
        expect(rows.size).to eq(1)
      end
      expect(share.reload.revoked_at).to be_nil
    end

    it "no sobrescribe una revocación anterior del autor y vuelve a la lista" do
      share.revoke!(by: author)

      revoke_as_admin(share, reason)

      expect(response).to redirect_to("/administracion/comparticiones")
      share.reload
      expect([ share.revoked_by, share.revocation_reason ]).to eq([ author, nil ])
    end

    it "una compartición inexistente responde 404" do
      revoke_as_admin(FeedbackEntryShare.new(id: share.id + 1000), reason)
      expect(response).to have_http_status(:not_found)
    end

    it "ni la consulta ni la revocación, tampoco con error, consultan feedback_entries" do
      leo = create_user(email_address: "leo.lider@example.test", name: "Leo Líder")
      other = share_entry(ready_entry, leo, assign(leo, ada))

      queries = feedback_queries do
        get "/administracion/comparticiones"
        revoke_as_admin(share, "")
        revoke_as_admin(share, reason)
        revoke_as_admin(share, reason)
        get "/administracion/comparticiones?pagina=1"
        revoke_as_admin(other, reason)
      end

      expect(queries).to be_empty
    end
  end

  it "un líder, también el autor o la destinataria, recibe 404 y la compartición no cambia" do
    [ author, lara, create_user(email_address: "oto.lider@example.test", name: "Oto Líder") ].each do |leader|
      sign_in_as(leader)

      get "/administracion/comparticiones"
      expect(response).to have_http_status(:not_found)
      expect(response.body).not_to include("Lara Líder")

      revoke_as_admin(share, reason)
      expect(response).to have_http_status(:not_found)
      expect(share.reload.revoked_at).to be_nil

      delete session_path
    end
  end

  # PT-1 de punta a punta, incluido el feed. Por P-58 la administradora no se
  # asigna a sí misma: la asigna otra administradora (P-109).
  it "recorre PT-1: sin asignación ni compartición no ve la entrada privada en ningún lugar, tampoco asignada, hasta que se la comparten" do
    olga = create_admin(email_address: "olga.admin@example.test", name: "Olga Admin")
    private_entry = ready_entry
    draft = FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 14), context: "Borrador-#{SecureRandom.hex(6)}")
    texts = [ private_entry.context, draft.context ]

    sign_in_as(olga)
    get "/administracion/personas/#{ada.id}"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Ada Ejemplo", "Luis Líder", "Lara Líder")
    expect(response.body).not_to include(*texts)
    expect(response.body).not_to match(/entradas? lista|borrador|Último hecho|14\/11\/2026|12\/11\/2026/i)
    get "/entradas/#{private_entry.id}"
    expect(response).to have_http_status(:not_found)
    get "/personas/#{ada.id}"
    expect(response).to have_http_status(:not_found)
    get "/personas"
    expect(response.body).not_to include("Ada Ejemplo")
    get "/feedback?estado=todas"
    expect(response.body).not_to include(*texts)

    switch_to(admin)
    post "/administracion/personas/#{ada.id}/asignaciones", params: { assignment: { leader_id: olga.id } }
    expect(Assignment.active.where(leader: olga, person: ada)).to exist

    switch_to(olga)
    get "/personas/#{ada.id}"
    expect(response).to have_http_status(:ok)
    expect(response.body).not_to include(*texts)
    get "/personas"
    expect(response.body).to include("Ada Ejemplo", "Sin entradas todavía")
    get "/entradas/#{private_entry.id}"
    expect(response).to have_http_status(:not_found)
    get "/feedback?estado=todas"
    expect(response.body).not_to include(*texts)

    switch_to(author)
    post "/entradas/#{private_entry.id}/comparticiones", params: { recipient_id: olga.id }

    switch_to(olga)
    get "/entradas/#{private_entry.id}"
    expect(response).to have_http_status(:ok)
    expect(response.body).to include(private_entry.context)
    get "/feedback?estado=todas"
    expect(response.body).to include(private_entry.context)
    expect(response.body).not_to include(draft.context)
  end
end
