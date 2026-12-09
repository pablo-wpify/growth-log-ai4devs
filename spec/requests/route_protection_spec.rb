require "rails_helper"

# Recorre todas las rutas de la aplicación sin sesión (GL-02). Fuera de las
# excepciones declaradas, cada ruta tiene que redirigir al inicio de sesión
# antes de ejecutar su acción y sin efectos en la base.
RSpec.describe "Rutas protegidas por defecto", type: :request do
  PUBLIC_ROUTES = [
    [ "GET", "/up" ],
    [ "GET", "/session/new" ],
    [ "POST", "/session" ],
    # T1.2 de GL-04 (P-72): la aceptación de una invitación, sin sesión.
    [ "GET", "/invitaciones/aceptar" ],
    [ "POST", "/invitaciones/aceptar" ],
    [ "POST", "/invitaciones/activar" ]
  ].freeze

  def app_routes
    Rails.application.routes.routes.map do |route|
      verb = route.verb.presence || "GET"
      path = route.path.spec.to_s.sub("(.:format)", "").gsub(/:\w+/, "1").gsub(/\*\w+/, "x")
      [ verb, path, route ]
    end
  end

  def database_snapshot
    [ User.count, Session.count, LoginAttemptCounter.count, FeedbackEntry.count, Invitation.count, InvitationDomainPeriod.count,
      Person.count, Assignment.count, Assignment.active.count ]
  end

  it "declara exactamente las rutas esperadas" do
    expect(app_routes.map { |verb, path, _| [ verb, path ] }).to contain_exactly(
      [ "GET", "/up" ],
      [ "GET", "/session/new" ],
      [ "POST", "/session" ],
      [ "DELETE", "/session" ],
      [ "GET", "/" ],
      [ "GET", "/personas" ],
      [ "GET", "/personas/1" ],
      # GL-06 (P-19): la captura bajo la persona; el resto, bajo /entradas.
      [ "GET", "/personas/1/entradas/nueva" ],
      [ "POST", "/personas/1/entradas" ],
      # GL-15: el formulario completo, también bajo la persona.
      [ "GET", "/personas/1/entradas/completa" ],
      [ "POST", "/personas/1/entradas/completa" ],
      [ "GET", "/entradas/1" ],
      [ "GET", "/entradas/1/editar" ],
      [ "PATCH", "/entradas/1" ],
      [ "PATCH", "/entradas/1/marcar-lista" ],
      # T1.2 de GL-04 (P-72): cuentas en la vista de administración y la
      # aceptación pública de una invitación.
      [ "GET", "/administracion/cuentas" ],
      [ "GET", "/administracion/cuentas/nueva" ],
      [ "POST", "/administracion/cuentas" ],
      [ "GET", "/administracion/cuentas/1/editar" ],
      [ "PATCH", "/administracion/cuentas/1" ],
      [ "POST", "/administracion/cuentas/1/invitacion" ],
      # GL-26 (I7): desactivar y cambiar el rol de una cuenta.
      [ "PATCH", "/administracion/cuentas/1/desactivar" ],
      [ "PATCH", "/administracion/cuentas/1/rol" ],
      # GL-28 (I8): consulta y revocación administrativa de comparticiones.
      [ "GET", "/administracion/comparticiones" ],
      [ "PATCH", "/administracion/comparticiones/1/revocar" ],
      # T1.3 de GL-04 (P-56): personas y asignaciones en la vista de
      # administración.
      [ "GET", "/administracion/personas" ],
      [ "GET", "/administracion/personas/nueva" ],
      [ "POST", "/administracion/personas" ],
      [ "GET", "/administracion/personas/1" ],
      [ "GET", "/administracion/personas/1/editar" ],
      [ "PATCH", "/administracion/personas/1" ],
      [ "POST", "/administracion/personas/1/asignaciones" ],
      [ "PATCH", "/administracion/asignaciones/1/terminar" ],
      # GL-18 (P-78): baja y reactivación de personas.
      [ "PATCH", "/administracion/personas/1/baja" ],
      [ "PATCH", "/administracion/personas/1/reactivar" ],
      # GL-19 (P-83 y P-86): compartir y revocar desde el detalle.
      [ "POST", "/entradas/1/comparticiones" ],
      [ "PATCH", "/comparticiones/1/revocar" ],
      # GL-25 (I6): el feed «Feedback».
      [ "GET", "/feedback" ],
      [ "GET", "/invitaciones/aceptar" ],
      [ "POST", "/invitaciones/aceptar" ],
      [ "POST", "/invitaciones/activar" ]
    )
  end

  it "no ofrece registro público ni recuperación de contraseña" do
    paths = app_routes.map { |_, path, _| path }

    expect(paths.grep(%r{password|registr|sign_?up|users/new|account}i)).to be_empty
  end

  it "responde sin sesión solo en las excepciones declaradas" do
    expect(app_routes.map { |verb, path, _| [ verb, path ] }).to include(*PUBLIC_ROUTES)

    get "/up"
    expect(response).to have_http_status(:ok)

    get "/session/new"
    expect(response).to have_http_status(:ok)

    # La página genérica del código (GL-22): sin sesión, sin redirección.
    get "/invitaciones/aceptar"
    expect(response).to have_http_status(:ok)
    post "/invitaciones/aceptar"
    expect(response).to have_http_status(:not_found)
  end

  it "redirige al inicio de sesión antes de ejecutar cualquier otra acción y sin efectos" do
    # Una cuenta, una persona y una asignación activa existentes, para
    # detectar cambios en la base (T1.3 de GL-04: crear, asignar y terminar).
    assign(create_user, create_person)

    app_routes.each do |verb, path, route|
      next if PUBLIC_ROUTES.include?([ verb, path ])

      controller_name = route.defaults[:controller]
      action = route.defaults[:action]

      if controller_name && action
        controller_class = "#{controller_name.camelize}Controller".constantize
        allow_any_instance_of(controller_class).to receive(action) do
          raise "#{verb} #{path} ejecutó #{controller_class}##{action} sin sesión"
        end
      end

      before = database_snapshot
      process verb.downcase.to_sym, path

      expect(response).to redirect_to(new_session_path), "#{verb} #{path} respondió #{response.status} sin sesión"
      expect(database_snapshot).to eq(before), "#{verb} #{path} modificó la base sin sesión"
    end
  end
end
