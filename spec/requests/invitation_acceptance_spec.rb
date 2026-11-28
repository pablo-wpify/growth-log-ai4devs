require "rails_helper"

# Aceptar una invitación (T1.2 de GL-04; P-66, P-69 y P-70, tareas 1.3 y
# 1.4). El enlace va en la consulta; todo enlace inválido responde igual.
RSpec.describe "Aceptación de invitaciones", type: :request do
  INVALID_LINK_MESSAGE = "Este enlace de invitación no es válido o venció. Pedile uno nuevo a quien te invitó.".freeze

  let!(:admin) { create_admin }

  def page
    Nokogiri::HTML(response.body)
  end

  def accept(token, password: generated_password, confirmation: password)
    patch "/invitaciones/aceptar", params: { token: token, password: password, password_confirmation: confirmation }
  end

  def expect_invalid_link
    expect(response).to have_http_status(:not_found)
    expect(page.text).to include(INVALID_LINK_MESSAGE)
    expect(page.css("input[type='password']")).to be_empty
  end

  before { InvitationDomains.reconcile! }

  describe "enlace vigente" do
    it "muestra el nombre y el correo y el formulario de contraseña" do
      _, _, token = create_invited_account(invited_by: admin)

      get "/invitaciones/aceptar", params: { token: token }

      expect(response).to have_http_status(:ok)
      expect(page.text).to include("Lara Líder", "lara.lider@example.test")
      expect(page.at_css("input[name='password'][type='password']")).to be_present
      expect(page.at_css("header")).to be_nil
    end

    it "con una contraseña válida activa la cuenta, usa el enlace y vuelve al inicio de sesión sin sesión" do
      user, invitation, token = create_invited_account(invited_by: admin)
      password = generated_password(length: 20)

      expect { accept(token, password: password) }.not_to change(User, :count)

      expect(response).to redirect_to(new_session_path)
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
      user, invitation, token = create_invited_account(invited_by: admin)

      accept(token, password: "a" * 14)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css("#password-error").text).to include("15")
      expect(user.reload).to be_invited
      expect(invitation.reload.used_at).to be_nil
    end

    it "contraseñas que no coinciden responden 422 sin activar la cuenta" do
      user, _, token = create_invited_account(invited_by: admin)

      accept(token, password: generated_password, confirmation: generated_password)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.text).to include("Las contraseñas no coinciden.")
      expect(user.reload).to be_invited
    end

    it "actúa solo sobre la cuenta invitada y no cambia su correo aunque se envíe otro" do
      user, _, token = create_invited_account(invited_by: admin)
      other = create_user(email_address: "luis.lider@example.test")
      other_digest = other.password_digest

      patch "/invitaciones/aceptar", params: { token: token, password: "x" * 20, password_confirmation: "x" * 20,
                                               email_address: "otra@example.test", user_id: other.id }

      expect(user.reload.email_address).to eq("lara.lider@example.test")
      expect(other.reload.password_digest).to eq(other_digest)
    end
  end

  describe "enlaces inválidos (P-70)" do
    it "inexistente, usado (PT-7), vencido (PT-8), reemplazado y de un dominio retirado responden el mismo 404" do
      _, _, used = create_invited_account(invited_by: admin, email_address: "usada@example.test", name: "Usada")
      accept(used)
      follow_redirect!
      _, _, expired = create_invited_account(invited_by: admin, email_address: "vencida@example.test", name: "Vencida", at: 73.hours.ago)
      replaced_user, replaced_invitation, replaced = create_invited_account(invited_by: admin, email_address: "reemplazada@example.test", name: "Reemplazada")
      replaced_invitation.revoke!("reenviada")
      Invitation.issue!(user: replaced_user, invited_by: admin)
      configure_invitation_domains("example.test, otro.test")
      InvitationDomains.reconcile!
      _, retired_invitation, retired = create_invited_account(invited_by: admin, email_address: "olivia@otro.test", name: "Olivia")
      configure_invitation_domains("example.test")

      bodies = [ "token-inexistente", used, expired, replaced, retired ].map do |token|
        get "/invitaciones/aceptar", params: { token: token }
        expect_invalid_link
        page.at_css("main").text.squish
      end

      expect(bodies.uniq.size).to eq(1)
      expect(bodies.first).not_to include("Usada", "Vencida", "Reemplazada", "Olivia")
      expect(retired_invitation.reload.revocation_reason).to eq("dominio_retirado")
      get "/invitaciones/aceptar"
      expect_invalid_link
    end

    it "el segundo uso se rechaza y la contraseña no cambia" do
      user, _, token = create_invited_account(invited_by: admin)
      accept(token, password: "primera-clave-larga")
      digest = user.reload.password_digest

      accept(token, password: "segunda-clave-larga")

      expect_invalid_link
      expect(user.reload.password_digest).to eq(digest)
    end

    it "un enlace de un dominio que vuelve a la lista sigue sin servir; una invitación nueva sí" do
      configure_invitation_domains("example.test, otro.test")
      InvitationDomains.reconcile!
      user, _, old_token = create_invited_account(invited_by: admin, email_address: "olivia@otro.test", name: "Olivia")
      configure_invitation_domains("example.test")
      get "/invitaciones/aceptar", params: { token: old_token }
      configure_invitation_domains("example.test, otro.test")

      get "/invitaciones/aceptar", params: { token: old_token }
      expect_invalid_link

      sign_in_as(admin)
      post "/administracion/cuentas/#{user.id}/invitacion"
      delete session_path
      get "/invitaciones/aceptar", params: { token: invitation_token_from(invitation_mails.last) }
      expect(response).to have_http_status(:ok)
    end

    it "con configuración inválida responde el 404 genérico sin revocar, y al corregirla vuelve a servir" do
      _, invitation, token = create_invited_account(invited_by: admin)

      [ nil, "", "   ", "ninguno, example.test" ].each do |raw|
        configure_invitation_domains(raw)
        get "/invitaciones/aceptar", params: { token: token }
        expect_invalid_link
        accept(token)
        expect_invalid_link
      end
      expect(invitation.reload.revoked_at).to be_nil
      expect(InvitationDomainPeriod.open.pluck(:domain)).to eq(%w[ example.test ])

      configure_invitation_domains("example.test")
      get "/invitaciones/aceptar", params: { token: token }
      expect(response).to have_http_status(:ok)
    end
  end

  describe "sesión abierta de otra cuenta" do
    it "pide cerrar la sesión, no ofrece el formulario, no cambia la sesión y la invitación sigue vigente" do
      _, invitation, token = create_invited_account(invited_by: admin)
      leader = create_user(email_address: "luis.lider@example.test")
      sign_in_as(leader)

      get "/invitaciones/aceptar", params: { token: token }
      expect(response).to have_http_status(:ok)
      expect(page.text).to include("Cerrá la sesión actual para aceptar esta invitación.")
      expect(page.css("input[type='password']")).to be_empty

      accept(token)
      expect(page.text).to include("Cerrá la sesión actual para aceptar esta invitación.")

      expect(invitation.reload.used_at).to be_nil
      get people_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "seguridad del enlace (P-70)" do
    it "las páginas de aceptación envían no-referrer y no-store" do
      _, _, token = create_invited_account(invited_by: admin)

      get "/invitaciones/aceptar", params: { token: token }
      expect(response.headers["Referrer-Policy"]).to eq("no-referrer")
      expect(response.headers["Cache-Control"]).to include("no-store")

      get "/invitaciones/aceptar", params: { token: "token-inexistente" }
      expect(response.headers["Referrer-Policy"]).to eq("no-referrer")
      expect(response.headers["Cache-Control"]).to include("no-store")

      accept(token, password: "corta")
      expect(response.headers["Referrer-Policy"]).to eq("no-referrer")
      expect(response.headers["Cache-Control"]).to include("no-store")
    end

    it "limita los intentos por dirección IP (E4)" do
      statuses = Array.new(12) do
        get "/invitaciones/aceptar", params: { token: "token-#{SecureRandom.hex(4)}" }
        response.status
      end

      expect(statuses.first(10)).to all(eq(404))
      expect(statuses.last(2)).to all(eq(429))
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

      it "el log de la petición muestra el token filtrado y no su valor" do
        _, _, token = create_invited_account(invited_by: admin)

        get "/invitaciones/aceptar", params: { token: token }
        accept(token, password: "otra-clave-bien-larga")

        expect(@log.string).to include("token=[FILTERED]")
        expect(@log.string).not_to include(token)
      end

      it "el envío del correo no escribe el token en el log" do
        sign_in_as(admin)
        post "/administracion/cuentas", params: { account: { name: "Lara Líder", email_address: "lara@example.test", role: "leader" }, confirmed: "1" }

        token = invitation_token_from(invitation_mails.last)
        expect(@log.string).not_to include(token)
      end
    end
  end
end
