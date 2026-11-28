require "rails_helper"

# Cuenta invitada e invitación (T1.2 de GL-04; P-65 y P-66, tarea 1.1).
RSpec.describe Invitation, type: :model do
  let(:admin) { create_admin }

  describe "cuenta invitada" do
    it "existe sin contraseña, no está activa y no inicia sesión con ninguna contraseña" do
      user, = create_invited_account(invited_by: admin)

      expect(user.reload.password_digest).to be_nil
      expect(user).to be_invited
      expect(user).not_to be_active
      expect(User.active).not_to include(user)
      expect(User.authenticate_by(email_address: user.email_address, password: generated_password)).to be_nil
      expect(User.authenticate_by(email_address: user.email_address, password: "")).to be_nil
    end

    it "conserva el rol elegido sin poder usarlo hasta aceptar" do
      user, = create_invited_account(invited_by: admin, email_address: "ada.admin@example.test", admin: true)

      expect(user.reload.admin).to be(true)
      expect(user).not_to be_active
    end

    it "no tiene vínculo con ninguna persona acompañada" do
      expect(User.column_names.grep(/person/)).to be_empty
    end

    it "sigue exigiendo contraseña a las cuentas creadas por procedimientos internos" do
      user = User.new(email_address: "sin.clave@example.test", name: "Sin Clave")

      expect(user).not_to be_valid
      expect(user.errors[:password]).to be_present
    end

    it "distingue los tres estados" do
      invited, = create_invited_account(invited_by: admin)
      active = create_user(email_address: "luis.lider@example.test")
      deactivated = create_user(email_address: "eva.inactiva@example.test", deactivated_at: Time.current)

      expect([ invited, active, deactivated ].map(&:account_status)).to eq(%i[ invited active deactivated ])
    end
  end

  describe "token" do
    it "la base guarda solo el resumen SHA-256, nunca el token" do
      user, invitation, token = create_invited_account(invited_by: admin)
      stored = Invitation.connection.select_all("SELECT * FROM invitations").to_a

      expect(token.length).to be >= 40
      expect(invitation.token_digest).to eq(Digest::SHA256.hexdigest(token))
      expect(stored.flat_map(&:values).map(&:to_s)).not_to include(token)
      expect(stored.flat_map(&:values).map(&:to_s).join).not_to include(token)
      expect(Invitation.find_by_token(token)).to eq(invitation)
      expect(Invitation.find_by_token("")).to be_nil
      expect(user.reload.invitations).to eq([ invitation ])
    end

    it "vence a las 72 horas de emitirse" do
      now = Time.current.change(usec: 0)
      _, invitation, = create_invited_account(invited_by: admin, at: now)

      expect(invitation.expires_at).to eq(now + 72.hours)
      expect(invitation).not_to be_expired(at: now + 72.hours - 1.second)
      expect(invitation).to be_expired(at: now + 72.hours)
    end

    it "guarda el dominio normalizado del correo al emitirla" do
      _, invitation, = create_invited_account(invited_by: admin, email_address: " Lara@Example.TEST ")

      expect(invitation.email_domain).to eq("example.test")
    end
  end

  describe "una sola invitación vigente por cuenta" do
    it "la base rechaza una segunda invitación sin usar ni revocar" do
      user, = create_invited_account(invited_by: admin)

      expect {
        Invitation.create!(user: user, invited_by: admin, token_digest: Digest::SHA256.hexdigest("otro"),
                           email_domain: "example.test", expires_at: 72.hours.from_now)
      }.to raise_error(ActiveRecord::RecordNotUnique)
    end

    it "admite una nueva después de revocar la anterior" do
      user, invitation, = create_invited_account(invited_by: admin)
      invitation.revoke!("reenviada")

      expect { Invitation.issue!(user: user, invited_by: admin) }.to change(Invitation, :count).by(1)
      expect(invitation.reload.revocation_reason).to eq("reenviada")
    end

    it "la base rechaza motivos de revocación desconocidos" do
      _, invitation, = create_invited_account(invited_by: admin)

      expect {
        invitation.update_columns(revoked_at: Time.current, revocation_reason: "otro")
      }.to raise_error(ActiveRecord::StatementInvalid)
    end
  end

  describe "atribución (M440)" do
    it "registra la administradora que emitió cada invitación y no se puede borrar" do
      other_admin = create_admin(email_address: "olga.admin@example.test", name: "Olga Admin")
      user, original, = create_invited_account(invited_by: admin)
      original.revoke!("reenviada")
      resent, = Invitation.issue!(user: user, invited_by: other_admin)

      expect(original.reload.invited_by).to eq(admin)
      expect(resent.invited_by).to eq(other_admin)
      expect(original.destroy).to be(false)
      expect { user.destroy }.to raise_error(ActiveRecord::DeleteRestrictionError)
      expect(Invitation.where(user: user).count).to eq(2)
    end
  end
end
