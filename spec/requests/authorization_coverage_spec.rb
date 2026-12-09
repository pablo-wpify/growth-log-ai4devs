require "rails_helper"

# Cobertura de autorización con sesión (GL-03). Complementa
# route_protection_spec, que recorre las rutas sin sesión. Cada ruta del
# producto se prepara en ROUTES con un actor autorizado y uno sin permisos.
# Con el actor autorizado la acción termina, y así corren las verificaciones
# de Pundit: si falta `authorize` o `policy_scope`, la petición falla. Una
# ruta sin preparar hace fallar la prueba.
RSpec.describe "Cobertura de autorización con sesión", type: :request do
  # Rutas sin cuenta identificada, exceptuadas por acción (GL-02 y GL-03).
  EXEMPT_ROUTES = [
    [ "GET", "/up" ],
    [ "GET", "/session/new" ],
    [ "POST", "/session" ],
    # T1.2 de GL-04: la aceptación de una invitación, sin sesión (P-72).
    [ "GET", "/invitaciones/aceptar" ],
    [ "POST", "/invitaciones/aceptar" ],
    [ "POST", "/invitaciones/activar" ]
  ].freeze

  # Para cada ruta: cómo pedirla y qué esperar de cada actor. En cada
  # ejemplo existe «Ada Ejemplo», asignada solo al actor autorizado (GL-05).
  # El actor sin permisos ve el listado vacío y recibe 404 en la ficha. El
  # cierre de sesión es igual para toda cuenta identificada.
  LISTS_ASSIGNED = ->(spec) do
    spec.expect(spec.response).to spec.have_http_status(:ok)
    spec.expect(spec.response.body).to spec.include("Ada Ejemplo")
  end
  LISTS_NOTHING = ->(spec) do
    spec.expect(spec.response).to spec.have_http_status(:ok)
    spec.expect(spec.response.body).not_to spec.include("Ada Ejemplo")
    spec.expect(spec.response.body).to spec.include("Todavía no tenés personas asignadas.")
  end

  # Entradas (GL-06): el actor autorizado es el autor de `entry`; el actor
  # sin permisos es otro líder asignado a la misma persona (4.11), por eso
  # esas rutas lo asignan antes de la petición. Recibe 404 sin el texto.
  ENTRY_DENIED = ->(spec) do
    spec.expect(spec.response).to spec.have_http_status(:not_found)
    spec.expect(spec.response.body).not_to spec.include(spec.entry.context)
  end
  ASSIGN_TO_ADA = ->(spec, actor) { spec.assign(actor, spec.person) }

  # Administración de cuentas (T1.2 de GL-04): el actor autorizado es una
  # administradora sin asignaciones; el actor sin permisos, un líder, que
  # recibe 404 sin cambios en cuentas, invitaciones ni correos.
  ADMIN = ->(spec) { spec.admin_actor }
  ADMIN_DENIED = ->(spec) do
    spec.expect(spec.response).to spec.have_http_status(:not_found)
    spec.expect(spec.invitation_mails).to spec.be_empty
  end

  ROUTES = {
    [ "GET", "/personas/:person_id/entradas/nueva" ] => {
      request: ->(spec) { spec.get "/personas/#{spec.person.id}/entradas/nueva" },
      authorized: ->(spec) { spec.expect(spec.response).to spec.have_http_status(:ok) },
      unauthorized: ->(spec) { spec.expect(spec.response).to spec.have_http_status(:not_found) }
    },
    [ "POST", "/personas/:person_id/entradas" ] => {
      request: ->(spec) { spec.post "/personas/#{spec.person.id}/entradas", params: { feedback_entry: { context: "Captura de cobertura" } } },
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/personas/#{spec.person.id}")
        spec.expect(FeedbackEntry.where(context: "Captura de cobertura").count).to spec.eq(1)
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(FeedbackEntry.where(context: "Captura de cobertura")).to spec.be_empty
      end
      # Sin preparar: en la captura, el actor sin permisos es un líder sin
      # asignación. Un líder asignado sí puede crear su propia entrada.
    },
    # GL-15: formulario completo «+ Feedback». Como en la captura, el actor
    # sin permisos es un líder sin asignación con la persona.
    [ "GET", "/personas/:person_id/entradas/completa" ] => {
      request: ->(spec) { spec.get "/personas/#{spec.person.id}/entradas/completa" },
      authorized: ->(spec) { spec.expect(spec.response).to spec.have_http_status(:ok) },
      unauthorized: ->(spec) { spec.expect(spec.response).to spec.have_http_status(:not_found) }
    },
    [ "POST", "/personas/:person_id/entradas/completa" ] => {
      request: ->(spec) do
        spec.post "/personas/#{spec.person.id}/entradas/completa",
                  params: { feedback_entry: { occurred_on: "2026-11-12", context: "Formulario de cobertura", status: "draft" } }
      end,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/personas/#{spec.person.id}")
        spec.expect(FeedbackEntry.where(context: "Formulario de cobertura").count).to spec.eq(1)
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(FeedbackEntry.where(context: "Formulario de cobertura")).to spec.be_empty
      end
    },
    [ "GET", "/entradas/:id" ] => {
      request: ->(spec) { spec.get "/entradas/#{spec.entry.id}" },
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:ok)
        spec.expect(spec.response.body).to spec.include(spec.entry.context)
      end,
      unauthorized: ENTRY_DENIED,
      prepare_unauthorized: ASSIGN_TO_ADA
    },
    [ "GET", "/entradas/:id/editar" ] => {
      request: ->(spec) { spec.get "/entradas/#{spec.entry.id}/editar" },
      authorized: ->(spec) { spec.expect(spec.response).to spec.have_http_status(:ok) },
      unauthorized: ENTRY_DENIED,
      prepare_unauthorized: ASSIGN_TO_ADA
    },
    [ "PATCH", "/entradas/:id" ] => {
      request: ->(spec) { spec.patch "/entradas/#{spec.entry.id}", params: { feedback_entry: { evidence: "Evidencia de cobertura" } } },
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/entradas/#{spec.entry.id}")
        spec.expect(spec.entry.reload.evidence).to spec.eq("Evidencia de cobertura")
      end,
      unauthorized: ->(spec) do
        ENTRY_DENIED.call(spec)
        spec.expect(spec.entry.reload.evidence).to spec.be_nil
      end,
      prepare_unauthorized: ASSIGN_TO_ADA
    },
    [ "PATCH", "/entradas/:id/marcar-lista" ] => {
      request: ->(spec) { spec.patch "/entradas/#{spec.entry.id}/marcar-lista" },
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/entradas/#{spec.entry.id}")
        spec.expect(spec.entry.reload).to spec.be_ready
      end,
      unauthorized: ->(spec) do
        ENTRY_DENIED.call(spec)
        spec.expect(spec.entry.reload).to spec.be_draft
      end,
      prepare_unauthorized: ASSIGN_TO_ADA
    },
    # GL-25 (I6): el feed. El autor ve su entrada; otro líder asignado a la
    # misma persona no la ve (4.11).
    [ "GET", "/feedback" ] => {
      request: ->(spec) { spec.get "/feedback?estado=todas" },
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:ok)
        spec.expect(spec.response.body).to spec.include(spec.entry.context)
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:ok)
        spec.expect(spec.response.body).not_to spec.include(spec.entry.context)
      end,
      prepare_unauthorized: ASSIGN_TO_ADA
    },
    [ "GET", "/" ] => {
      request: ->(spec) { spec.get "/" },
      authorized: LISTS_ASSIGNED,
      unauthorized: LISTS_NOTHING
    },
    [ "GET", "/personas" ] => {
      request: ->(spec) { spec.get "/personas" },
      authorized: LISTS_ASSIGNED,
      unauthorized: LISTS_NOTHING
    },
    [ "GET", "/personas/:id" ] => {
      request: ->(spec) { spec.get "/personas/#{spec.person.id}" },
      authorized: LISTS_ASSIGNED,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(spec.response.body).not_to spec.include("Ada Ejemplo")
      end
    },
    [ "GET", "/administracion/cuentas" ] => {
      request: ->(spec) { spec.get "/administracion/cuentas" },
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:ok)
        spec.expect(spec.response.body).to spec.include("luis.lider@example.test")
      end,
      unauthorized: ADMIN_DENIED
    },
    [ "GET", "/administracion/cuentas/nueva" ] => {
      request: ->(spec) { spec.get "/administracion/cuentas/nueva" },
      authorized_actor: ADMIN,
      authorized: ->(spec) { spec.expect(spec.response).to spec.have_http_status(:ok) },
      unauthorized: ADMIN_DENIED
    },
    [ "POST", "/administracion/cuentas" ] => {
      request: ->(spec) do
        spec.post "/administracion/cuentas", params: { account: { name: "Cobertura", email_address: "cobertura@example.test", role: "leader" }, confirmed: "1" }
      end,
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/cuentas")
        spec.expect(User.where(email_address: "cobertura@example.test").count).to spec.eq(1)
      end,
      unauthorized: ->(spec) do
        ADMIN_DENIED.call(spec)
        spec.expect(User.where(email_address: "cobertura@example.test")).to spec.be_empty
      end
    },
    [ "GET", "/administracion/cuentas/:id/editar" ] => {
      request: ->(spec) { spec.get "/administracion/cuentas/#{spec.invited_target.id}/editar" },
      authorized_actor: ADMIN,
      authorized: ->(spec) { spec.expect(spec.response).to spec.have_http_status(:ok) },
      unauthorized: ADMIN_DENIED
    },
    [ "PATCH", "/administracion/cuentas/:id" ] => {
      request: ->(spec) do
        spec.patch "/administracion/cuentas/#{spec.invited_target.id}", params: { account: { email_address: "corregida@example.test" }, confirmed: "1" }
      end,
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/cuentas")
        spec.expect(spec.invited_target.reload.email_address).to spec.eq("corregida@example.test")
      end,
      unauthorized: ->(spec) do
        ADMIN_DENIED.call(spec)
        spec.expect(spec.invited_target.reload.email_address).to spec.eq("previa@example.test")
      end
    },
    [ "POST", "/administracion/cuentas/:id/invitacion" ] => {
      request: ->(spec) { spec.post "/administracion/cuentas/#{spec.invited_target.id}/invitacion" },
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/cuentas")
        spec.expect(spec.invited_target.invitations.count).to spec.eq(2)
      end,
      unauthorized: ->(spec) do
        ADMIN_DENIED.call(spec)
        spec.expect(spec.invited_target.invitations.count).to spec.eq(1)
      end
    },
    # GL-26 (I7): desactivar y cambiar el rol de una cuenta activa ajena. El
    # líder sin permisos recibe 404 y la cuenta no cambia.
    [ "PATCH", "/administracion/cuentas/:id/desactivar" ] => {
      request: ->(spec) { spec.patch "/administracion/cuentas/#{spec.second_leader.id}/desactivar" },
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/cuentas")
        spec.expect(spec.second_leader.reload.deactivated_at).to spec.be_present
      end,
      unauthorized: ->(spec) do
        ADMIN_DENIED.call(spec)
        spec.expect(spec.second_leader.reload.deactivated_at).to spec.be_nil
      end
    },
    [ "PATCH", "/administracion/cuentas/:id/rol" ] => {
      request: ->(spec) { spec.patch "/administracion/cuentas/#{spec.second_leader.id}/rol", params: { rol: "administradora" } },
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/cuentas")
        spec.expect(spec.second_leader.reload).to spec.be_admin
      end,
      unauthorized: ->(spec) do
        ADMIN_DENIED.call(spec)
        spec.expect(spec.second_leader.reload).not_to spec.be_admin
      end
    },
    # GL-28 (I8, T8.1): consulta y revocación administrativa de
    # comparticiones. El líder sin permisos recibe 404 sin ver la compartición
    # y la compartición no cambia.
    [ "GET", "/administracion/comparticiones" ] => {
      request: ->(spec) do
        spec.coverage_share
        spec.get "/administracion/comparticiones"
      end,
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:ok)
        spec.expect(spec.response.body).to spec.include("Lara Líder")
      end,
      unauthorized: ->(spec) do
        ADMIN_DENIED.call(spec)
        spec.expect(spec.response.body).not_to spec.include("Lara Líder")
      end
    },
    [ "PATCH", "/administracion/comparticiones/:id/revocar" ] => {
      request: ->(spec) do
        spec.patch "/administracion/comparticiones/#{spec.coverage_share.id}/revocar", params: { share: { revocation_reason: "Motivo de cobertura" } }
      end,
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/comparticiones")
        spec.expect(spec.coverage_share.reload.revocation_reason).to spec.eq("Motivo de cobertura")
      end,
      unauthorized: ->(spec) do
        ADMIN_DENIED.call(spec)
        spec.expect(spec.coverage_share.reload.revoked_at).to spec.be_nil
      end
    },
    # Administración de personas y asignaciones (T1.3 de GL-04): el actor
    # autorizado es una administradora sin asignaciones; el actor sin
    # permisos recibe 404 sin cambios en personas ni asignaciones.
    [ "GET", "/administracion/personas" ] => {
      request: ->(spec) { spec.get "/administracion/personas" },
      authorized_actor: ADMIN,
      authorized: LISTS_ASSIGNED,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(spec.response.body).not_to spec.include("Ada Ejemplo")
      end
    },
    [ "GET", "/administracion/personas/nueva" ] => {
      request: ->(spec) { spec.get "/administracion/personas/nueva" },
      authorized_actor: ADMIN,
      authorized: ->(spec) { spec.expect(spec.response).to spec.have_http_status(:ok) },
      unauthorized: ->(spec) { spec.expect(spec.response).to spec.have_http_status(:not_found) }
    },
    [ "POST", "/administracion/personas" ] => {
      request: ->(spec) { spec.post "/administracion/personas", params: { person: { name: "Cobertura Persona" } } },
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        created = Person.find_by!(name: "Cobertura Persona")
        spec.expect(spec.response).to spec.redirect_to("/administracion/personas/#{created.id}")
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(Person.where(name: "Cobertura Persona")).to spec.be_empty
      end
    },
    [ "GET", "/administracion/personas/:id" ] => {
      request: ->(spec) { spec.get "/administracion/personas/#{spec.person.id}" },
      authorized_actor: ADMIN,
      authorized: LISTS_ASSIGNED,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(spec.response.body).not_to spec.include("Ada Ejemplo")
      end
    },
    [ "GET", "/administracion/personas/:id/editar" ] => {
      request: ->(spec) { spec.get "/administracion/personas/#{spec.person.id}/editar" },
      authorized_actor: ADMIN,
      authorized: LISTS_ASSIGNED,
      unauthorized: ->(spec) { spec.expect(spec.response).to spec.have_http_status(:not_found) }
    },
    [ "PATCH", "/administracion/personas/:id" ] => {
      request: ->(spec) { spec.patch "/administracion/personas/#{spec.person.id}", params: { person: { name: "Ada Cambiada" } } },
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/personas/#{spec.person.id}")
        spec.expect(spec.person.reload.name).to spec.eq("Ada Cambiada")
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(spec.person.reload.name).to spec.eq("Ada Ejemplo")
      end
    },
    [ "POST", "/administracion/personas/:id/asignaciones" ] => {
      request: ->(spec) do
        spec.post "/administracion/personas/#{spec.person.id}/asignaciones", params: { assignment: { leader_id: spec.second_leader.id } }
      end,
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/personas/#{spec.person.id}")
        spec.expect(Assignment.active.where(leader: spec.second_leader, person: spec.person).count).to spec.eq(1)
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(Assignment.where(leader: spec.second_leader)).to spec.be_empty
      end
    },
    [ "PATCH", "/administracion/asignaciones/:id/terminar" ] => {
      request: ->(spec) { spec.patch "/administracion/asignaciones/#{spec.person.assignments.sole.id}/terminar" },
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/personas/#{spec.person.id}")
        spec.expect(spec.person.assignments.sole.ended_at).to spec.be_present
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(spec.person.assignments.sole.ended_at).to spec.be_nil
      end
    },
    # GL-18 (P-78): baja y reactivación desde la ficha de administración.
    [ "PATCH", "/administracion/personas/:id/baja" ] => {
      request: ->(spec) { spec.patch "/administracion/personas/#{spec.person.id}/baja" },
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/personas/#{spec.person.id}")
        spec.expect(spec.person.reload.active).to spec.be(false)
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(spec.person.reload.active).to spec.be(true)
      end
    },
    [ "PATCH", "/administracion/personas/:id/reactivar" ] => {
      request: ->(spec) do
        spec.person.update!(active: false)
        spec.patch "/administracion/personas/#{spec.person.id}/reactivar"
      end,
      authorized_actor: ADMIN,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/administracion/personas/#{spec.person.id}")
        spec.expect(spec.person.reload.active).to spec.be(true)
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(spec.person.reload.active).to spec.be(false)
      end
    },
    # GL-19 (P-83 y P-86): el autor comparte su entrada lista con otro líder
    # de la persona y revoca; una cuenta sin asignación no la encuentra.
    [ "POST", "/entradas/:id/comparticiones" ] => {
      request: ->(spec) do
        spec.entry.update!(status: "ready")
        spec.assign(spec.second_leader, spec.person)
        spec.post "/entradas/#{spec.entry.id}/comparticiones", params: { recipient_id: spec.second_leader.id }
      end,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/entradas/#{spec.entry.id}")
        spec.expect(FeedbackEntryShare.where(recipient: spec.second_leader, revoked_at: nil).count).to spec.eq(1)
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(FeedbackEntryShare.count).to spec.eq(0)
      end
    },
    [ "PATCH", "/comparticiones/:id/revocar" ] => {
      request: ->(spec) do
        spec.entry.update!(status: "ready")
        assignment = spec.assign(spec.second_leader, spec.person)
        share = FeedbackEntryShare.create!(feedback_entry: spec.entry, recipient: spec.second_leader, assignment: assignment, shared_by: spec.leader)
        spec.patch "/comparticiones/#{share.id}/revocar"
      end,
      authorized: ->(spec) do
        spec.expect(spec.response).to spec.redirect_to("/entradas/#{spec.entry.id}")
        spec.expect(FeedbackEntryShare.sole.revoked_at).to spec.be_present
      end,
      unauthorized: ->(spec) do
        spec.expect(spec.response).to spec.have_http_status(:not_found)
        spec.expect(FeedbackEntryShare.sole.revoked_at).to spec.be_nil
      end
    },
    [ "DELETE", "/session" ] => {
      request: ->(spec) { spec.delete "/session" },
      authorized: ->(spec) { spec.expect(spec.response).to spec.redirect_to(spec.new_session_path) },
      unauthorized: ->(spec) { spec.expect(spec.response).to spec.redirect_to(spec.new_session_path) }
    }
  }.freeze

  def product_routes
    Rails.application.routes.routes.filter_map do |route|
      next unless route.defaults[:controller]

      verb = route.verb.presence || "GET"
      path = route.path.spec.to_s.sub("(.:format)", "")
      [ verb, path ] unless EXEMPT_ROUTES.include?([ verb, path ])
    end.uniq
  end

  it "tiene preparadas todas las rutas del producto, y ninguna más" do
    expect(product_routes).to match_array(ROUTES.keys)
  end

  let!(:leader) { create_user(email_address: "luis.lider@example.test") }
  let!(:person) { create_person(name: "Ada Ejemplo") }

  before { assign(leader, person) }

  def admin_actor
    @admin_actor ||= create_admin
  end

  # Una cuenta activa sin asignaciones, para asignar desde la
  # administración (T1.3 de GL-04).
  def second_leader
    @second_leader ||= create_user(email_address: "lara.lider@example.test", name: "Lara Líder")
  end

  # Una cuenta invitada por la administradora, para corregir y reenviar.
  def invited_target
    @invited_target ||= create_invited_account(invited_by: admin_actor, email_address: "previa@example.test", name: "Previa").first
  end

  # GL-28: una entrada lista de `leader` compartida con `second_leader`,
  # para las rutas de la administración de comparticiones.
  def coverage_share
    @coverage_share ||= begin
      ready = FeedbackEntry.create!(author: leader, person: person, occurred_on: Date.new(2026, 11, 12), context: "Contexto-compartido",
                                    dimension: "teamwork", signal: "positive", status: "ready")
      FeedbackEntryShare.create!(feedback_entry: ready, recipient: second_leader, assignment: assign(second_leader, person), shared_by: leader)
    end
  end

  # Borrador completo de `leader` sobre Ada, para las rutas de entradas.
  let!(:entry) do
    FeedbackEntry.create!(author: leader, person: person, occurred_on: Date.new(2026, 11, 12),
                          context: "Contexto-cobertura-#{SecureRandom.hex(4)}", dimension: "teamwork", signal: "positive")
  end

  ROUTES.each do |(verb, path), setup|
    describe "#{verb} #{path}" do
      it "con un actor autorizado termina sin omisiones de autorización" do
        actor = setup[:authorized_actor]&.call(self) || leader
        invited_target if path.start_with?("/administracion/cuentas/:id")
        sign_in_as(actor)

        setup[:request].call(self)

        setup[:authorized].call(self)
      end

      it "con un actor sin permisos no expone recursos" do
        actor = create_user(email_address: "lia.sinpermisos@example.test", name: "Lía Sinpermisos")
        invited_target if path.start_with?("/administracion/cuentas/:id")
        setup[:prepare_unauthorized]&.call(self, actor)
        sign_in_as(actor)

        setup[:request].call(self)

        setup[:unauthorized].call(self)
      end
    end
  end
end
