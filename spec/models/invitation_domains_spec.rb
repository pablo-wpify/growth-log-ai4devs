require "rails_helper"

# Dominios permitidos y revocación permanente (T1.2 de GL-04; P-67, M434 y
# M436, tarea 1.6). La configuración es la variable de entorno; la base
# recuerda los períodos de cada dominio.
RSpec.describe InvitationDomains do
  let(:admin) { create_admin }

  describe "estados de la configuración (M436)" do
    it "una lista válida se normaliza: espacios, mayúsculas, @ inicial y repetidos" do
      configuration = described_class.configuration(" Example.TEST, @otro.test ,example.test")

      expect(configuration).to be_valid
      expect(configuration.domains).to eq(%w[ example.test otro.test ])
      expect(configuration.allows?("otro.test")).to be(true)
      expect(configuration.allows?("equipo.example.test")).to be(false)
    end

    it "permite un proveedor público solo si está nombrado, sin subdominios ni parecidos (GL-30, P-114)" do
      configuration = described_class.configuration("example.test,auntap.com,gmail.com")

      expect(configuration).to be_valid
      expect(configuration.domains).to eq(%w[ example.test auntap.com gmail.com ])
      expect(configuration.allows?("auntap.com")).to be(true)
      expect(configuration.allows?("gmail.com")).to be(true)
      %w[ otro.test mail.gmail.com gmail.co ].each do |domain|
        expect(configuration.allows?(domain)).to be(false), "#{domain} no debería estar permitido"
      end
    end

    it "«ninguno» como valor único es el retiro intencional de todos" do
      configuration = described_class.configuration(" Ninguno ")

      expect(configuration).to be_none
      expect(configuration.domains).to eq([])
      expect(configuration.allows?("example.test")).to be(false)
    end

    it "ausente, vacía, solo espacios, entradas inválidas o «ninguno» mezclado son configuración inválida" do
      [ nil, "", "   ", "example.test,", "example", "exa mple.test", "-x.test", "ninguno, example.test", "example.test;otro.test" ].each do |raw|
        configuration = described_class.configuration(raw)

        expect(configuration).to be_invalid, "#{raw.inspect} debería ser inválida"
        expect(configuration.allows?("example.test")).to be(false)
      end
    end

    it "lee la variable GROWTH_LOG_INVITATION_DOMAINS" do
      configure_invitation_domains("otro.test")

      expect(described_class.configuration.domains).to eq(%w[ otro.test ])
    end
  end

  describe ".reconcile!" do
    def pending_invitation(email)
      _, invitation, = create_invited_account(invited_by: admin, email_address: email, name: "Cuenta #{email}")
      invitation
    end

    it "abre un período por cada dominio configurado, sin revocar nada" do
      configure_invitation_domains("example.test, otro.test")

      described_class.reconcile!

      expect(InvitationDomainPeriod.open.pluck(:domain)).to contain_exactly("example.test", "otro.test")
    end

    it "un dominio retirado revoca para siempre sus invitaciones pendientes, con el motivo, y no toca otros dominios ni subdominios" do
      configure_invitation_domains("example.test, otro.test, equipo.example.test")
      described_class.reconcile!
      lara = pending_invitation("lara@example.test")
      otro = pending_invitation("olivia@otro.test")
      equipo = pending_invitation("eli@equipo.example.test")

      configure_invitation_domains("otro.test, equipo.example.test")
      result = described_class.reconcile!

      expect(result).to be_valid
      expect(lara.reload.revoked_at).to be_present
      expect(lara.revocation_reason).to eq("dominio_retirado")
      expect(otro.reload.revoked_at).to be_nil
      expect(equipo.reload.revoked_at).to be_nil
      period = InvitationDomainPeriod.closed.find_by!(domain: "example.test")
      expect(period.revoked_invitations_count).to eq(1)
    end

    it "al volver el dominio se abre un período nuevo y las revocadas no reviven" do
      configure_invitation_domains("example.test, otro.test")
      described_class.reconcile!
      lara = pending_invitation("lara@example.test")
      configure_invitation_domains("otro.test")
      described_class.reconcile!

      configure_invitation_domains("example.test, otro.test")
      described_class.reconcile!

      expect(lara.reload.revoked_at).to be_present
      expect(InvitationDomainPeriod.where(domain: "example.test").count).to eq(2)
      expect(InvitationDomainPeriod.open.where(domain: "example.test").count).to eq(1)
    end

    it "«ninguno» revoca todas y una lista válida posterior abre períodos nuevos sin revivirlas" do
      configure_invitation_domains("example.test, otro.test")
      described_class.reconcile!
      invitations = [ pending_invitation("lara@example.test"), pending_invitation("olivia@otro.test") ]

      configure_invitation_domains("ninguno")
      expect(described_class.reconcile!).to be_none
      expect(invitations.map { |i| i.reload.revocation_reason }).to all(eq("dominio_retirado"))
      expect(InvitationDomainPeriod.open).to be_empty

      configure_invitation_domains("example.test")
      described_class.reconcile!
      expect(invitations.map { |i| i.reload.revoked_at }).to all(be_present)
      expect(InvitationDomainPeriod.open.pluck(:domain)).to eq(%w[ example.test ])
    end

    it "con configuración inválida no reconcilia, no cierra períodos ni revoca" do
      described_class.reconcile!
      lara = pending_invitation("lara@example.test")

      [ nil, "", "  ", "ninguno, example.test", "example" ].each do |raw|
        configure_invitation_domains(raw)

        expect(described_class.reconcile!).to be_invalid
        expect(lara.reload.revoked_at).to be_nil
        expect(InvitationDomainPeriod.open.pluck(:domain)).to eq(%w[ example.test ])
      end
    end

    it "quitar por error un dominio de una lista válida también lo revoca (M436)" do
      configure_invitation_domains("example.test, otro.test")
      described_class.reconcile!
      lara = pending_invitation("lara@example.test")

      configure_invitation_domains("otro.test") # se olvidó example.test
      described_class.reconcile!

      expect(lara.reload.revocation_reason).to eq("dominio_retirado")
    end

    it "no toca invitaciones ya usadas" do
      described_class.reconcile!
      lara = pending_invitation("lara@example.test")
      lara.update_columns(used_at: Time.current)
      configure_invitation_domains("otro.test")

      described_class.reconcile!

      expect(lara.reload.revoked_at).to be_nil
    end
  end

  describe ".acceptable?" do
    it "rechaza una invitación emitida antes de un retiro registrado, aunque no esté revocada" do
      # Emitida dentro de un período que después se cerró, y el dominio
      # volvió con un período nuevo: hubo un retiro registrado en el medio.
      InvitationDomainPeriod.create!(domain: "example.test", allowed_from: 2.hours.ago, allowed_until: 30.minutes.ago)
      _, invitation, = create_invited_account(invited_by: admin, at: 1.hour.ago)
      InvitationDomainPeriod.create!(domain: "example.test", allowed_from: 20.minutes.ago)

      expect(described_class.acceptable?(invitation)).to be(false)
    end

    it "acepta una invitación emitida dentro del período abierto de su dominio" do
      described_class.reconcile!
      _, invitation, = create_invited_account(invited_by: admin)

      expect(described_class.acceptable?(invitation)).to be(true)
    end
  end
end
