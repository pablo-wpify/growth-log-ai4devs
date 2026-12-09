Rails.application.routes.draw do
  # GL-02: solo iniciar y cerrar sesión; sin registro ni recuperación de contraseña.
  resource :session, only: %i[ new create destroy ]
  # GL-05 (P-15, P-16): «Personas» es la página de inicio con sesión; las
  # rutas van en español, como la interfaz. Solo lectura.
  root "people#index"
  resources :people, only: %i[ index show ], path: "personas" do
    # GL-06 (P-19): la captura rápida se abre desde la persona, en una página
    # propia (P-22).
    resources :feedback_entries, only: %i[ new create ], path: "entradas", path_names: { new: "nueva" }
    # GL-15: formulario completo «+ Feedback», anidado bajo la persona como la
    # captura (P-19), en una acción propia para no cambiar la captura (P-22).
    get "entradas/completa", to: "feedback_entries#new_complete", as: :complete_feedback_entry
    post "entradas/completa", to: "feedback_entries#create_complete"
  end
  # GL-06 (P-19): las acciones sobre una entrada no se anidan bajo la persona,
  # porque eso exigiría su alcance y rompería la lectura por autoría (PP-9).
  # Rutas explícitas para no exponer también PUT /entradas/:id.
  get "entradas/:id", to: "feedback_entries#show", as: :feedback_entry
  get "entradas/:id/editar", to: "feedback_entries#edit", as: :edit_feedback_entry
  patch "entradas/:id", to: "feedback_entries#update"
  patch "entradas/:id/marcar-lista", to: "feedback_entries#mark_ready", as: :mark_ready_feedback_entry
  # GL-19 (P-83 y P-86): compartir con un destinatario por acción y revocar
  # desde el detalle de la entrada. Rutas explícitas, sin PUT.
  post "entradas/:id/comparticiones", to: "feedback_entry_shares#create", as: :feedback_entry_shares
  patch "comparticiones/:id/revocar", to: "feedback_entry_shares#revoke", as: :revoke_feedback_entry_share
  # GL-25 (I6, T6.1 y T6.2): feed «Feedback» de las entradas visibles, con
  # filtros y página en la consulta (P-95, P-97). Solo lectura.
  get "feedback", to: "feed#index", as: :feed

  # T1.2 de GL-04 (P-72): cuentas en la vista de administración, en español y
  # bajo /administracion como la administración de personas de T1.3. Rutas
  # explícitas para no exponer PUT. Reenviar es una acción propia, como
  # marcar-lista.
  scope "administracion", module: "administration", as: "administration" do
    get "cuentas", to: "accounts#index", as: :accounts
    get "cuentas/nueva", to: "accounts#new", as: :new_account
    post "cuentas", to: "accounts#create"
    get "cuentas/:id/editar", to: "accounts#edit", as: :edit_account
    patch "cuentas/:id", to: "accounts#update", as: :account
    post "cuentas/:id/invitacion", to: "invitations#create", as: :account_invitation
    # GL-26 (I7; P-98 a P-101): desactivar una cuenta activa y cambiar su
    # rol, como acciones propias, sin PUT ni borrado.
    patch "cuentas/:id/desactivar", to: "accounts#deactivate", as: :deactivate_account
    patch "cuentas/:id/rol", to: "accounts#change_role", as: :account_role
    # T1.3 de GL-04 (P-56): personas y asignaciones. Rutas explícitas, sin
    # PUT ni borrado; terminar es una acción propia, como reenviar.
    get "personas", to: "people#index", as: :people
    get "personas/nueva", to: "people#new", as: :new_person
    post "personas", to: "people#create"
    get "personas/:id", to: "people#show", as: :person
    get "personas/:id/editar", to: "people#edit", as: :edit_person
    patch "personas/:id", to: "people#update"
    post "personas/:id/asignaciones", to: "assignments#create", as: :person_assignments
    patch "asignaciones/:id/terminar", to: "assignments#finish", as: :finish_assignment
    # GL-18 (T7.1; P-78): baja y reactivación de personas, explícitas como
    # las de T1.3, sin PUT.
    patch "personas/:id/baja", to: "people#deactivate", as: :deactivate_person
    patch "personas/:id/reactivar", to: "people#reactivate", as: :reactivate_person
    # GL-28 (I8, T8.1; P-103 y P-105): comparticiones vigentes y su
    # revocación administrativa con motivo, separada de la del autor.
    get "comparticiones", to: "shares#index", as: :shares
    patch "comparticiones/:id/revocar", to: "shares#revoke", as: :revoke_share
  end

  # T1.2 de GL-04 (P-72): aceptación pública de una invitación. GL-22: el
  # enlace del correo es genérico y el código de un solo uso se escribe en
  # la página y viaja solo en el cuerpo de un POST, nunca en la URL. GET solo
  # muestra el formulario; verificar y activar son POST explícitos.
  get "invitaciones/aceptar", to: "invitation_acceptances#show", as: :invitation_acceptance
  post "invitaciones/aceptar", to: "invitation_acceptances#verify"
  post "invitaciones/activar", to: "invitation_acceptances#create", as: :invitation_activation
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
