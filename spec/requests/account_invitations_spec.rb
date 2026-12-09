require "rails_helper"

# Invitar, reenviar y corregir el correo desde la vista de administración
# (T1.2 de GL-04; P-64, P-67, P-68, P-71 y P-72, tarea 1.2).
RSpec.describe "Invitaciones de cuentas", type: :request do
  let!(:admin) { create_admin }

  def page
    Nokogiri::HTML(response.body)
  end

  def invite(name: "Lara Líder", email: "lara.lider@example.test", role: "leader", confirmed: false)
    params = { account: { name: name, email_address: email, role: role } }
    params[:confirmed] = "1" if confirmed
    post "/administracion/cuentas", params: params
  end

  describe "invitar" do
    before { sign_in_as(admin) }

    it "el formulario ofrece nombre, correo y rol «Líder» o «Administradora»" do
      get "/administracion/cuentas/nueva"

      expect(response).to have_http_status(:ok)
      expect(page.css("select[name='account[role]'] option").map { |o| o.text.strip }).to eq(%w[ Líder Administradora ])
      expect(page.at_css("input[name='account[name]']")).to be_present
      expect(page.at_css("input[name='account[email_address]']")).to be_present
    end

    it "sin confirmar muestra el correo normalizado y no crea ni envía nada" do
      expect {
        invite(email: " Lara.Lider@Example.TEST ")
      }.not_to change(User, :count)

      expect(response).to have_http_status(:ok)
      expect(page.text).to include("lara.lider@example.test", "Lara Líder", "Líder")
      expect(page.at_css("input[name='confirmed'][value='1']")).to be_present
      expect(invitation_mails).to be_empty
    end

    it "con la confirmación crea una líder invitada, la invitación atribuida y envía el correo" do
      expect {
        invite(email: " Lara.Lider@Example.TEST ", confirmed: true)
      }.to change(User, :count).by(1).and change(Invitation, :count).by(1)

      user = User.find_by!(email_address: "lara.lider@example.test")
      expect(user).to be_invited
      expect(user.admin).to be(false)
      expect(user.password_digest).to be_nil
      expect(user.invitations.sole.invited_by).to eq(admin)
      expect(response).to redirect_to("/administracion/cuentas")
      expect(invitation_mails.size).to eq(1)
      expect(invitation_mails.last.to).to eq([ "lara.lider@example.test" ])
      expect(Invitation.find_by_token(invitation_code_from(invitation_mails.last))).to eq(user.invitations.sole)
    end

    it "invita una administradora que no está activa ni administra hasta aceptar" do
      invite(name: "Ada Admin", email: "ada.admin@example.test", role: "admin", confirmed: true)

      user = User.find_by!(email_address: "ada.admin@example.test")
      expect(user.admin).to be(true)
      expect(user).not_to be_active
    end

    it "rechaza un rol fuera de la lista" do
      expect { invite(role: "root", confirmed: true) }.not_to change(User, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.text).to include("Elegí un rol de la lista.")
    end

    it "exige nombre y un correo válido, con los errores junto a cada campo" do
      invite(name: " ", email: "sin-arroba", confirmed: true)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css("#name-error").text).to include("Indicá el nombre.")
      expect(page.at_css("#email_address-error").text).to include("Indicá un correo válido.")
      expect(User.count).to eq(1)
    end

    it "un dominio fuera de la lista responde 422 sin cuenta ni correo" do
      expect { invite(email: "lara@otro.test", confirmed: true) }.not_to change(User, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.at_css("#email_address-error").text).to include("dominio")
      expect(invitation_mails).to be_empty
    end

    # GL-30 (P-114): un dominio nombrado en la lista se permite aunque sea un
    # proveedor público. Las direcciones son ficticias y el correo queda
    # capturado en la prueba: no sale de la aplicación.
    context "con dominios nombrados explícitamente, incluido un proveedor público (GL-30, P-114)" do
      before { configure_invitation_domains("example.test,auntap.com,gmail.com") }

      %w[ invitacion.ficticia.gl30@auntap.com invitacion.ficticia.gl30@gmail.com ].each do |email|
        it "invita a #{email.split('@').last}: crea la cuenta y envía el correo" do
          expect { invite(email: email, confirmed: true) }.to change(User, :count).by(1).and change(Invitation, :count).by(1)

          expect(response).to redirect_to("/administracion/cuentas")
          expect(User.find_by!(email_address: email)).to be_invited
          expect(invitation_mails.last.to).to eq([ email ])
        end
      end

      %w[ lara@otro.test lara@mail.gmail.com lara@gmail.co ].each do |email|
        it "rechaza #{email.split('@').last} con 422, sin cuenta ni correo" do
          expect { invite(email: email, confirmed: true) }.not_to change(User, :count)

          expect(response).to have_http_status(:unprocessable_content)
          expect(page.at_css("#email_address-error").text).to include("dominio")
          expect(invitation_mails).to be_empty
        end
      end
    end

    it "con «ninguno» responde 422 e informa que no hay dominios permitidos" do
      configure_invitation_domains("ninguno")

      get "/administracion/cuentas/nueva"
      expect(page.text).to include("No hay dominios permitidos")

      expect { invite(confirmed: true) }.not_to change(User, :count)
      expect(response).to have_http_status(:unprocessable_content)
      expect(page.text).to include("No hay dominios permitidos")
      expect(invitation_mails).to be_empty
    end

    it "con configuración inválida responde 422, informa el bloqueo y no revoca nada" do
      _, pending, = create_invited_account(invited_by: admin, email_address: "previa@example.test", name: "Previa")
      InvitationDomains.reconcile!
      configure_invitation_domains("ninguno, example.test")

      expect { invite(confirmed: true) }.not_to change(User, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.text).to include("configuración de dominios")
      expect(pending.reload.revoked_at).to be_nil
      expect(invitation_mails).to be_empty
    end

    it "el correo de una cuenta activa o desactivada responde 422 sin crear nada" do
      create_user(email_address: "luis.lider@example.test")
      create_user(email_address: "eva.inactiva@example.test", name: "Eva Inactiva", deactivated_at: Time.current)

      [ " Luis.Lider@Example.TEST ", "eva.inactiva@example.test" ].each do |email|
        expect { invite(email: email, confirmed: true) }.not_to change(User, :count)
        expect(response).to have_http_status(:unprocessable_content)
        expect(page.at_css("#email_address-error").text).to include("Ya existe una cuenta con ese correo.")
      end
      expect(invitation_mails).to be_empty
    end

    it "el correo de una cuenta invitada no crea otra y ofrece reenviar la invitación" do
      user, = create_invited_account(invited_by: admin)

      expect { invite(email: "LARA.LIDER@example.test", confirmed: true) }.not_to change(User, :count)

      expect(response).to have_http_status(:unprocessable_content)
      resend = page.at_css("form[action='/administracion/cuentas/#{user.id}/invitacion'] button")
      expect(resend.text.strip).to eq("Reenviar invitación")
      expect(invitation_mails).to be_empty
    end

    it "el correo capturado tiene el nombre, el enlace y el vencimiento, sin contraseña, personas ni feedback" do
      leader = create_user(email_address: "luis.lider@example.test")
      person = create_person(name: "Ada Ejemplo")
      assign(leader, person)
      FeedbackEntry.create!(author: leader, person: person, occurred_on: Date.current, context: "Texto-privado-de-entrada")

      invite(confirmed: true)

      mail = invitation_mails.last
      body = mail.text_part.body.decoded + mail.html_part.body.decoded
      expect(body).to include("Lara Líder")
      expect(invitation_link_from(mail)).to eq("http://example.com/invitaciones/aceptar")
      expect(body).to include(invitation_code_from(mail))
      expect(body).to include("vence")
      expect(body).not_to match(/contraseña:/i)
      expect(body).not_to include("Ada Ejemplo", "Texto-privado-de-entrada")
    end

    it "el código no aparece en ningún componente de las URL del correo (GL-22)" do
      invite(confirmed: true)

      mail = invitation_mails.last
      code = invitation_code_from(mail)
      urls = invitation_urls_from(mail)
      expect(code).to be_present
      expect(urls).not_to be_empty
      urls.each do |url|
        uri = URI(url)
        expect([ uri.scheme, uri.host, uri.path ]).to eq([ "http", "example.com", "/invitaciones/aceptar" ])
        expect([ uri.userinfo, uri.query, uri.fragment ]).to all(be_nil)
        expect(url).not_to include(code)
        expect(url).not_to include(Invitation.normalize_code(code))
      end
    end

    it "si el envío falla, la invitación queda revocada y se informa el error" do
      allow(InvitationMailer).to receive(:invitation).and_raise(StandardError, "fallo simulado")

      invite(confirmed: true)

      user = User.find_by!(email_address: "lara.lider@example.test")
      expect(user).to be_invited
      expect(user.invitations.sole.revocation_reason).to eq("envio_fallido")
      expect(response).to have_http_status(:unprocessable_content)
      expect(page.text).to include("No se pudo enviar el correo de invitación")
    end

    it "con el envío de correo sin configurar (producción, ADR-8) bloquea invitar sin crear nada" do
      allow(AccountInvitations).to receive(:delivery_ready?).and_return(false)

      expect { invite(confirmed: true) }.not_to change(User, :count)

      expect(response).to have_http_status(:unprocessable_content)
      expect(page.text).to include("El envío de invitaciones está bloqueado")
      expect(invitation_mails).to be_empty
    end
  end

  describe "reenviar" do
    let(:other_admin) { create_admin(email_address: "olga.admin@example.test", name: "Olga Admin") }

    it "invalida el enlace anterior, emite uno nuevo de 72 horas y lo atribuye a quien reenvía (M440)" do
      user, original, old_token = create_invited_account(invited_by: admin)
      sign_in_as(other_admin)

      freeze_time do
        post "/administracion/cuentas/#{user.id}/invitacion"

        current = user.invitations.pending.sole
        expect(current).not_to eq(original)
        expect(current.invited_by).to eq(other_admin)
        expect(current.expires_at).to eq(72.hours.from_now)
      end
      expect(response).to redirect_to("/administracion/cuentas")
      expect(original.reload.revocation_reason).to eq("reenviada")
      expect(original.invited_by).to eq(admin)
      expect(Invitation.find_by_token(old_token)).to eq(original)
      expect(Invitation.normalize_code(invitation_code_from(invitation_mails.last))).not_to eq(old_token)
    end

    it "reenvía una invitación vencida" do
      user, = create_invited_account(invited_by: admin, at: 4.days.ago)
      sign_in_as(admin)

      post "/administracion/cuentas/#{user.id}/invitacion"

      expect(user.invitations.pending.sole).not_to be_expired
      expect(invitation_mails.size).to eq(1)
    end

    it "con «ninguno» responde 422 y no envía nada" do
      user, = create_invited_account(invited_by: admin)
      sign_in_as(admin)
      configure_invitation_domains("ninguno")

      post "/administracion/cuentas/#{user.id}/invitacion"

      expect(response).to have_http_status(:unprocessable_content)
      expect(invitation_mails).to be_empty
    end

    it "no reenvía a una cuenta activa" do
      active = create_user(email_address: "luis.lider@example.test")
      sign_in_as(admin)

      post "/administracion/cuentas/#{active.id}/invitacion"

      expect(response).to have_http_status(:not_found)
      expect(Invitation.count).to eq(0)
    end
  end

  describe "corregir el correo" do
    def correct(user, email, confirmed: false)
      params = { account: { email_address: email } }
      params[:confirmed] = "1" if confirmed
      patch "/administracion/cuentas/#{user.id}", params: params
    end

    it "pide confirmación, cambia el correo, invalida el enlace anterior y envía uno nuevo al correo corregido" do
      user, original, = create_invited_account(invited_by: admin, email_address: "lara.lidr@example.test")
      sign_in_as(admin)

      get "/administracion/cuentas/#{user.id}/editar"
      expect(response).to have_http_status(:ok)

      correct(user, " Lara.Lider@example.test ")
      expect(response).to have_http_status(:ok)
      expect(page.text).to include("lara.lider@example.test")
      expect(user.reload.email_address).to eq("lara.lidr@example.test")
      expect(invitation_mails).to be_empty

      correct(user, " Lara.Lider@example.test ", confirmed: true)
      expect(response).to redirect_to("/administracion/cuentas")
      expect(user.reload.email_address).to eq("lara.lider@example.test")
      expect(original.reload.revocation_reason).to eq("correo_corregido")
      current = user.invitations.pending.sole
      expect(current.invited_by).to eq(admin)
      expect(current.email_domain).to eq("example.test")
      expect(invitation_mails.last.to).to eq([ "lara.lider@example.test" ])
    end

    it "atribuye la invitación nueva a quien corrige (R3 depende de esto)" do
      corrector = create_admin(email_address: "olga.admin@example.test", name: "Olga Admin")
      user, = create_invited_account(invited_by: admin, email_address: "lara.lidr@example.test")
      sign_in_as(corrector)

      correct(user, "lara.lider@example.test", confirmed: true)

      expect(user.invitations.pending.sole.invited_by).to eq(corrector)
      expect(user.invitations.where(revocation_reason: "correo_corregido").sole.invited_by).to eq(admin)
    end

    it "aplica el dominio y la unicidad" do
      user, = create_invited_account(invited_by: admin, email_address: "lara.lidr@example.test")
      create_user(email_address: "luis.lider@example.test")
      sign_in_as(admin)

      correct(user, "lara@otro.test", confirmed: true)
      expect(response).to have_http_status(:unprocessable_content)

      correct(user, "luis.lider@example.test", confirmed: true)
      expect(response).to have_http_status(:unprocessable_content)
      expect(page.text).to include("Ya existe una cuenta con ese correo.")
      expect(user.reload.email_address).to eq("lara.lidr@example.test")
      expect(invitation_mails).to be_empty
    end

    it "no corrige el correo de una cuenta activa" do
      active = create_user(email_address: "luis.lider@example.test")
      sign_in_as(admin)

      get "/administracion/cuentas/#{active.id}/editar"
      expect(response).to have_http_status(:not_found)

      correct(active, "luis.otro@example.test", confirmed: true)
      expect(response).to have_http_status(:not_found)
      expect(active.reload.email_address).to eq("luis.lider@example.test")
    end
  end

  describe "configuración inválida en reenviar y corregir (M436)" do
    it "bloquea reenviar y corregir el correo con 422, sin revocar ni enviar nada" do
      user, invitation, = create_invited_account(invited_by: admin, email_address: "lara.lidr@example.test")
      InvitationDomains.reconcile!
      sign_in_as(admin)

      [ nil, "   ", "ninguno, example.test" ].each do |raw|
        configure_invitation_domains(raw)

        post "/administracion/cuentas/#{user.id}/invitacion"
        expect(response).to have_http_status(:unprocessable_content)
        expect(page.text).to include("configuración de dominios")

        patch "/administracion/cuentas/#{user.id}", params: { account: { email_address: "lara.lider@example.test" }, confirmed: "1" }
        expect(response).to have_http_status(:unprocessable_content)
      end

      expect(invitation.reload.revoked_at).to be_nil
      expect(user.reload.email_address).to eq("lara.lidr@example.test")
      expect(InvitationDomainPeriod.open.pluck(:domain)).to eq(%w[ example.test ])
      expect(invitation_mails).to be_empty
    end
  end

  describe "listado de cuentas" do
    it "muestra nombre, correo, rol, estado y la vigencia de la invitación, sin contraseñas, tokens ni feedback" do
      _, _, token = create_invited_account(invited_by: admin, at: 4.days.ago)
      leader = create_user(email_address: "luis.lider@example.test")
      create_user(email_address: "eva.inactiva@example.test", name: "Eva Inactiva", deactivated_at: Time.current)
      person = create_person(name: "Ada Ejemplo")
      assign(leader, person)
      sign_in_as(admin)

      get "/administracion/cuentas"

      expect(response).to have_http_status(:ok)
      row = page.css("li.account-row").find { |li| li.text.include?("Lara Líder") }
      expect(row.text).to include("lara.lider@example.test", "Líder", "Invitada", "Invitación vencida")
      expect(row.at_css("form[action$='/invitacion'] button").text.strip).to eq("Reenviar invitación")
      expect(row.at_css("a[href$='/editar']").text.strip).to eq("Corregir correo")
      expect(page.text).to include("Ana Admin", "Administradora", "Activa", "Eva Inactiva", "Desactivada")
      expect(response.body).not_to include(token, "password_digest", "Ada Ejemplo")
    end

    it "muestra los dominios retirados con la fecha y la cantidad de invitaciones revocadas" do
      configure_invitation_domains("example.test, otro.test")
      InvitationDomains.reconcile!
      create_invited_account(invited_by: admin)
      configure_invitation_domains("otro.test")
      sign_in_as(admin)

      get "/administracion/cuentas"

      retired = page.at_css(".retired-domains")
      expect(retired.text).to include("example.test", "1 invitación revocada", Date.current.strftime("%d/%m/%Y"))
    end

    it "muestra el aviso de configuración inválida" do
      configure_invitation_domains("ninguno, example.test")
      sign_in_as(admin)

      get "/administracion/cuentas"

      expect(page.at_css("[role='alert']").text).to include("configuración de dominios")
    end
  end

  describe "acceso" do
    it "un líder recibe 404 en cada acción, también por URL directa, sin crear ni enviar nada" do
      leader = create_user(email_address: "luis.lider@example.test")
      user, invitation, = create_invited_account(invited_by: admin, email_address: "previa@example.test", name: "Previa")
      sign_in_as(leader)

      get "/administracion/cuentas"
      expect(response).to have_http_status(:not_found)
      get "/administracion/cuentas/nueva"
      expect(response).to have_http_status(:not_found)
      expect { invite(confirmed: true) }.not_to change(User, :count)
      expect(response).to have_http_status(:not_found)
      post "/administracion/cuentas/#{user.id}/invitacion"
      expect(response).to have_http_status(:not_found)
      get "/administracion/cuentas/#{user.id}/editar"
      expect(response).to have_http_status(:not_found)
      patch "/administracion/cuentas/#{user.id}", params: { account: { email_address: "otra@example.test" }, confirmed: "1" }
      expect(response).to have_http_status(:not_found)

      expect(invitation.reload.revoked_at).to be_nil
      expect(user.reload.email_address).to eq("previa@example.test")
      expect(invitation_mails).to be_empty
    end

    it "una administradora desactivada no tiene sesión y no invita" do
      admin.update!(deactivated_at: Time.current)
      sign_in_as(admin)

      expect { invite(confirmed: true) }.not_to change(User, :count)
      expect(response).to redirect_to(new_session_path)
    end
  end
end
