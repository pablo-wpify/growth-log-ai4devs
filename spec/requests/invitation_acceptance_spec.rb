require "rails_helper"

# Aceptar una invitación (T1.2 de GL-04; P-66, P-69 y P-70; adaptado en
# GL-22). El correo lleva un enlace genérico y un código de un solo uso: la
# persona abre la página, escribe el código y la página lo envía por POST en
# el cuerpo. El código nunca viaja en la URL y GET no acepta ni consume.
# Todo código inválido responde igual.
RSpec.describe "Aceptación de invitaciones", type: :request do
  INVALID_CODE_MESSAGE = "Este código de invitación no es válido o venció. Pedile uno nuevo a quien te invitó.".freeze

  let!(:admin) { create_admin }

  def page
    Nokogiri::HTML(response.body)
  end

  def accept(code, password: generated_password, confirmation: password)
    activate_invitation(code, password: password, confirmation: confirmation)
  end

  def expect_invalid_code
    expect(response).to have_http_status(:not_found)
    expect(page.text).to include(INVALID_CODE_MESSAGE)
    expect(page.css("input[type='password']")).to be_empty
  end

  before { InvitationDomains.reconcile! }

  describe "página de aceptación (GET)" do
    it "muestra solo el formulario del código, que se envía por POST, sin datos de ninguna cuenta" do
      create_invited_account(invited_by: admin)

      get "/invitaciones/aceptar"

      expect(response).to have_http_status(:ok)
      form = page.at_css("form:has(input[name='invitation_code'])")
      expect(form["method"]).to eq("post")
      expect(form["action"]).to eq("/invitaciones/aceptar")
      expect(form.at_css("input[name='_method']")).to be_nil
      expect(page.at_css("input[name='invitation_code']")["value"]).to be_blank
      expect(page.css("input[type='password']")).to be_empty
      expect(page.text).not_to include("Lara Líder", "lara.lider@example.test")
      expect(page.at_css("header")).to be_nil
    end

    it "con el código en la consulta no lo usa, no muestra la cuenta y no cambia la invitación" do
      user, invitation, code = create_invited_account(invited_by: admin)
      get "/invitaciones/aceptar"
      generic = page.at_css("main").text.squish

      [ { token: code }, { invitation_code: code } ].each do |query|
        expect { get "/invitaciones/aceptar", params: query }.not_to change { invitation.reload.attributes }

        expect(response).to have_http_status(:ok)
        expect(page.at_css("main").text.squish).to eq(generic)
        expect(page.text).not_to include("Lara Líder", "lara.lider@example.test")
        expect(response.body).not_to include(code)
      end
      expect(user.reload).to be_invited
    end

    it "ninguna ruta GET acepta ni consume invitaciones" do
      routes = Rails.application.routes.routes.select { |route| route.defaults[:controller] == "invitation_acceptances" }

      expect(routes.map { |route| [ route.verb, route.defaults[:action] ] }).to contain_exactly(
        [ "GET", "show" ], [ "POST", "verify" ], [ "POST", "create" ]
      )
      routes.each { |route| expect(route.path.spec.to_s.delete_suffix("(.:format)")).not_to match(/[:*(]/) }
    end
  end

  describe "código vigente (POST)" do
    it "muestra el nombre y el correo y el formulario de contraseña, sin usar la invitación" do
      _, invitation, code = create_invited_account(invited_by: admin)

      submit_invitation_code(code)

      expect(response).to have_http_status(:ok)
      expect(page.text).to include("Lara Líder", "lara.lider@example.test")
      expect(page.at_css("input[name='password'][type='password']")).to be_present
      form = page.at_css("form:has(input[name='password'])")
      expect(form["method"]).to eq("post")
      expect(form["action"]).to eq("/invitaciones/activar")
      expect(form.at_css("input[name='_method']")).to be_nil
      expect(page.at_css("header")).to be_nil
      expect(invitation.reload.used_at).to be_nil
    end

    it "acepta el código como lo muestra el correo, con guiones, espacios o mayúsculas" do
      _, _, code = create_invited_account(invited_by: admin)
      grouped = code.scan(/.{4}/).join("-")

      [ grouped, grouped.upcase, " #{code.scan(/.{4}/).join(" ")} " ].each do |typed|
        submit_invitation_code(typed)
        expect(response).to have_http_status(:ok)
        expect(page.text).to include("Lara Líder")
      end
    end

    it "con una contraseña válida activa la cuenta, usa el código y vuelve al inicio de sesión sin sesión" do
      user, invitation, code = create_invited_account(invited_by: admin)
      password = generated_password(length: 20)

      expect { accept(code, password: password) }.not_to change(User, :count)

      expect(response).to redirect_to(new_session_path)
      expect(response.location).not_to include(code)
      follow_redirect!
      expect(page.text).to include("Tu cuenta está activa. Iniciá sesión.")
      expect(user.reload).to be_active
      expect(user.email_address).to eq("lara.lider@example.test")
      expect(invitation.reload.used_at).to be_present
      expect(cookies[:session_id]).to be_blank

      get people_path
      expect(response).to redirect_to(new_session_path)

      sign_in_as(user, password: password)
      expect(Session.where(user: user)).to exist
    end

    it "una contraseña de 14 caracteres responde 422, informa el mínimo y la cuenta sigue invitada" do
      user, invitation, code = create_invited_account(invited_by: admin)

      accept(code, password: "a" * 14)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css("#password-error").text).to include("15")
      expect(page.at_css("form[action='/invitaciones/activar']")).to be_present
      expect(user.reload).to be_invited
      expect(invitation.reload.used_at).to be_nil
    end

    it "contraseñas que no coinciden responden 422 sin activar la cuenta" do
      user, _, code = create_invited_account(invited_by: admin)

      accept(code, password: generated_password, confirmation: generated_password)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.text).to include("Las contraseñas no coinciden.")
      expect(user.reload).to be_invited
    end

    it "actúa solo sobre la cuenta invitada y no cambia su correo aunque se envíe otro" do
      user, _, code = create_invited_account(invited_by: admin)
      other = create_user(email_address: "luis.lider@example.test")
      other_digest = other.password_digest
      password = generated_password(length: 20)

      activate_invitation(code, password: password, email_address: "otra@example.test", user_id: other.id)

      expect(user.reload.email_address).to eq("lara.lider@example.test")
      expect(other.reload.password_digest).to eq(other_digest)
    end
  end

  describe "códigos inválidos (P-70)" do
    # Siete códigos inválidos, cada uno con su causa. El usado se acepta
    # antes. Lo usan los dos ejemplos siguientes, separados para no pasar
    # el límite por IP.
    def invalid_codes
      _, _, used = create_invited_account(invited_by: admin, email_address: "usada@example.test", name: "Usada")
      accept(used)
      follow_redirect!
      _, _, expired = create_invited_account(invited_by: admin, email_address: "vencida@example.test", name: "Vencida", at: 73.hours.ago)
      replaced_user, replaced_invitation, replaced = create_invited_account(invited_by: admin, email_address: "reemplazada@example.test", name: "Reemplazada")
      replaced_invitation.revoke!("reenviada")
      Invitation.issue!(user: replaced_user, invited_by: admin)
      configure_invitation_domains("example.test, otro.test")
      InvitationDomains.reconcile!
      _, @retired_invitation, retired = create_invited_account(invited_by: admin, email_address: "olivia@otro.test", name: "Olivia")
      configure_invitation_domains("example.test")

      [ Invitation.generate_code, used, expired, replaced, retired, "", "corto" ]
    end

    def expect_same_generic_bodies(bodies)
      expect(bodies.uniq.size).to eq(1)
      expect(bodies.first).not_to include("Usada", "Vencida", "Reemplazada", "Olivia")
    end

    it "al verificar, inexistente, usado (PT-7), vencido (PT-8), revocado y de un dominio retirado responden el mismo 404" do
      bodies = invalid_codes.map do |code|
        submit_invitation_code(code)
        expect_invalid_code
        page.at_css("main").text.squish
      end

      expect_same_generic_bodies(bodies)
      expect(@retired_invitation.reload.revocation_reason).to eq("dominio_retirado")
    end

    it "al activar, los mismos códigos responden el mismo 404 y no activan ninguna cuenta" do
      codes = invalid_codes
      active_before = User.all.count(&:active?)

      bodies = codes.map do |code|
        accept(code)
        expect_invalid_code
        page.at_css("main").text.squish
      end

      expect_same_generic_bodies(bodies)
      expect(User.all.count(&:active?)).to eq(active_before)
    end

    it "el segundo uso se rechaza y la contraseña no cambia" do
      user, _, code = create_invited_account(invited_by: admin)
      accept(code, password: "primera-clave-larga")
      digest = user.reload.password_digest

      accept(code, password: "segunda-clave-larga")

      expect_invalid_code
      expect(user.reload.password_digest).to eq(digest)
    end

    it "un código de un dominio que vuelve a la lista sigue sin servir; una invitación nueva sí" do
      configure_invitation_domains("example.test, otro.test")
      InvitationDomains.reconcile!
      user, _, old_code = create_invited_account(invited_by: admin, email_address: "olivia@otro.test", name: "Olivia")
      configure_invitation_domains("example.test")
      submit_invitation_code(old_code)
      configure_invitation_domains("example.test, otro.test")

      submit_invitation_code(old_code)
      expect_invalid_code

      sign_in_as(admin)
      post "/administracion/cuentas/#{user.id}/invitacion"
      delete session_path
      submit_invitation_code(invitation_code_from(invitation_mails.last))
      expect(response).to have_http_status(:ok)
    end

    it "con configuración inválida responde el 404 genérico sin revocar, y al corregirla vuelve a servir" do
      _, invitation, code = create_invited_account(invited_by: admin)

      [ nil, "", "   ", "ninguno, example.test" ].each do |raw|
        configure_invitation_domains(raw)
        submit_invitation_code(code)
        expect_invalid_code
        accept(code)
        expect_invalid_code
      end
      expect(invitation.reload.revoked_at).to be_nil
      expect(InvitationDomainPeriod.open.pluck(:domain)).to eq(%w[ example.test ])

      configure_invitation_domains("example.test")
      submit_invitation_code(code)
      expect(response).to have_http_status(:ok)
    end
  end

  describe "sesión abierta de otra cuenta" do
    it "pide cerrar la sesión, no ofrece el formulario, no cambia la sesión y la invitación sigue vigente" do
      _, invitation, code = create_invited_account(invited_by: admin)
      leader = create_user(email_address: "luis.lider@example.test")
      sign_in_as(leader)

      get "/invitaciones/aceptar"
      expect(response).to have_http_status(:ok)
      expect(page.text).to include("Cerrá la sesión actual para aceptar esta invitación.")
      expect(page.css("input[type='password'], input[name='invitation_code']")).to be_empty

      submit_invitation_code(code)
      expect(page.text).to include("Cerrá la sesión actual para aceptar esta invitación.")
      expect(page.css("input[type='password']")).to be_empty

      accept(code)
      expect(page.text).to include("Cerrá la sesión actual para aceptar esta invitación.")

      expect(invitation.reload.used_at).to be_nil
      get people_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "seguridad del código (P-70)" do
    it "las páginas de aceptación envían same-origin y no-store" do
      _, _, code = create_invited_account(invited_by: admin)

      [
        -> { get "/invitaciones/aceptar" },
        -> { submit_invitation_code(code) },
        -> { submit_invitation_code("codigo-inexistente") },
        -> { accept(code, password: "corta") }
      ].each do |request|
        request.call
        expect(response.headers["Referrer-Policy"]).to eq("same-origin")
        expect(response.headers["Cache-Control"]).to include("no-store")
      end
    end

    # Regresión de GL-22: con `no-referrer` el navegador mandaba `Origin: null`
    # en los POST de la página y Rails los rechazaba antes de la acción. La
    # política nueva no relaja CSRF: siguen haciendo falta el token y un origen
    # que sea el del propio sitio o que falte.
    describe "protección CSRF con la verificación de origen de producción" do
      around do |example|
        original = ActionController::Base.allow_forgery_protection
        ActionController::Base.allow_forgery_protection = true
        example.run
      ensure
        ActionController::Base.allow_forgery_protection = original
      end

      let(:own_origin) { "http://www.example.com" }

      def form_token
        get "/invitaciones/aceptar"
        page.at_css("input[name=authenticity_token]")["value"]
      end

      def post_code(code, token:, origin:)
        headers = origin ? { "Origin" => origin } : {}
        params = { invitation_code: code }
        params[:authenticity_token] = token if token
        post "/invitaciones/aceptar", params: params, headers: headers
      end

      it "usa la verificación de origen" do
        expect(ActionController::Base.forgery_protection_origin_check).to be(true)
      end

      it "con token válido y el origen del sitio muestra la contraseña sin consumir la invitación" do
        user, invitation, code = create_invited_account(invited_by: admin)
        token = form_token

        expect { post_code(code, token: token, origin: own_origin) }.not_to change { invitation.reload.attributes }

        expect(response).to have_http_status(:ok)
        expect(page.css("input[type='password']").size).to eq(2)
        expect(invitation.used_at).to be_nil
        expect(user.reload).to be_invited
      end

      [
        [ "con Origin: null", "null" ],
        [ "con el origen de otro sitio", "https://otro-sitio.example.test" ]
      ].each do |description, origin|
        it "#{description} rechaza el envío aunque el token sea válido, sin llegar a la acción" do
          user, invitation, code = create_invited_account(invited_by: admin)
          token = form_token
          expect(InvitationAcceptance).not_to receive(:new)

          expect { post_code(code, token: token, origin: origin) }.not_to change { invitation.reload.attributes }

          expect(response).to have_http_status(:unprocessable_content)
          expect(page.css("input[type='password']")).to be_empty
          expect(page.text).not_to include("Lara Líder", "lara.lider@example.test")
          expect(user.reload).to be_invited
        end
      end

      it "sin token rechaza el envío aunque el origen sea el del sitio" do
        _, invitation, code = create_invited_account(invited_by: admin)
        form_token
        expect(InvitationAcceptance).not_to receive(:new)

        expect { post_code(code, token: nil, origin: own_origin) }.not_to change { invitation.reload.attributes }

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "la activación con Origin: null tampoco acepta la invitación" do
        user, invitation, code = create_invited_account(invited_by: admin)
        token = form_token
        password = generated_password

        expect {
          post "/invitaciones/activar",
            params: { invitation_code: code, password: password, password_confirmation: password, authenticity_token: token },
            headers: { "Origin" => "null" }
        }.not_to change { invitation.reload.attributes }

        expect(response).to have_http_status(:unprocessable_content)
        expect(user.reload).to be_invited
      end
    end

    it "limita los intentos por dirección IP (E4)" do
      statuses = Array.new(12) do
        submit_invitation_code("codigo-#{SecureRandom.hex(4)}")
        response.status
      end

      expect(statuses.first(10)).to all(eq(404))
      expect(statuses.last(2)).to all(eq(429))
    end

    it "el filtro de parámetros de Rails oculta el código" do
      filter = ActiveSupport::ParameterFilter.new(Rails.application.config.filter_parameters)

      expect(filter.filter("invitation_code" => "abcd-efgh")).to eq("invitation_code" => "[FILTERED]")
    end

    describe "logs" do
      around do |example|
        original = Rails.logger
        @log = StringIO.new
        logger = ActiveSupport::Logger.new(@log)
        logger.level = Logger::DEBUG
        Rails.logger = ActionController::Base.logger = ActionMailer::Base.logger = logger
        example.run
      ensure
        Rails.logger = ActionController::Base.logger = ActionMailer::Base.logger = original
      end

      it "el log de las peticiones muestra el código filtrado y no su valor" do
        _, _, code = create_invited_account(invited_by: admin)

        submit_invitation_code(code)
        accept(code, password: "corta")
        accept(code, password: "otra-clave-bien-larga")

        expect(@log.string).to include("invitation_code")
        expect(@log.string).to include("[FILTERED]")
        expect(@log.string).not_to include(code)
        expect(@log.string).not_to include(code.scan(/.{4}/).join("-"))
      end

      it "el envío del correo no escribe el código en el log" do
        sign_in_as(admin)
        post "/administracion/cuentas", params: { account: { name: "Lara Líder", email_address: "lara@example.test", role: "leader" }, confirmed: "1" }

        code = invitation_code_from(invitation_mails.last)
        expect(code).to be_present
        expect(@log.string).not_to include(code)
        expect(@log.string).not_to include(code.delete("-"))
      end
    end
  end
end
