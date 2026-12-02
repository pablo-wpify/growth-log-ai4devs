require "rails_helper"

# Administración de personas y asignaciones (T1.3 de GL-04; D1, PP-8, P-56;
# tarea 1.2). Solo una administradora activa: a un líder cada ruta le
# responde 404, igual que ante un recurso inexistente, también por URL
# directa, y las rutas que escriben no cambian personas ni asignaciones.
RSpec.describe "Administración de personas: autorización", type: :request do
  let!(:leader) { create_user(email_address: "luis.lider@example.test", name: "Luis Líder") }
  let!(:other) { create_user(email_address: "lara.lider@example.test", name: "Lara Líder") }
  let!(:ada) { create_person(name: "Ada Ejemplo", role: "Desarrolladora", team: "Equipo Faro") }
  let!(:assignment) { assign(leader, ada) }

  def snapshot
    [ Person.count, Person.order(:id).pluck(:name, :role, :team, :active), Assignment.count,
      Assignment.order(:id).pluck(:leader_id, :person_id, :started_at, :ended_at) ]
  end

  def expect_not_found
    expect(response).to have_http_status(:not_found)
    expect(response.body).not_to include("Ada Ejemplo")
  end

  describe "un líder sin rol de administrador" do
    before { sign_in_as(leader) }

    it "recibe 404 en el listado, el formulario nuevo, la ficha y la edición, también de una persona que tiene asignada" do
      [ "/administracion/personas", "/administracion/personas/nueva",
        "/administracion/personas/#{ada.id}", "/administracion/personas/#{ada.id}/editar" ].each do |path|
        get path
        expect(response).to have_http_status(:not_found), "#{path} respondió #{response.status}"
      end
    end

    it "recibe 404 al crear, editar, asignar y terminar, sin cambios" do
      before = snapshot

      post "/administracion/personas", params: { person: { name: "Ema Ejemplo" } }
      expect_not_found
      patch "/administracion/personas/#{ada.id}", params: { person: { name: "Cambiada" } }
      expect_not_found
      post "/administracion/personas/#{ada.id}/asignaciones", params: { assignment: { leader_id: other.id } }
      expect_not_found
      patch "/administracion/asignaciones/#{assignment.id}/terminar"
      expect_not_found

      expect(snapshot).to eq(before)
    end
  end

  it "una administradora desactivada no tiene sesión y no escribe" do
    admin = create_admin
    admin.update!(deactivated_at: Time.current)
    before = snapshot

    sign_in_as(admin)
    post "/administracion/personas", params: { person: { name: "Ema Ejemplo" } }

    expect(response).to redirect_to(new_session_path)
    expect(snapshot).to eq(before)
  end

  it "una administradora sin asignaciones abre la administración y ve todas las personas" do
    admin = create_admin
    create_person(name: "Delia Pausa", active: false)
    sign_in_as(admin)

    get "/administracion/personas"

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Ada Ejemplo", "Delia Pausa")
  end
end
