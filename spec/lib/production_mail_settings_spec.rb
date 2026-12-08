require "rails_helper"
require Rails.root.join("lib/production_mail_settings").to_s
require Rails.root.join("lib/gmail_api_delivery").to_s

# Correo de invitaciones en producción (GL-22; ADR-8, P-67, P-70 y P-71):
# credenciales OAuth de la API de Gmail y host de los enlaces a partir de
# variables, y estado de la configuración sin valores. Solo valores ficticios.
RSpec.describe ProductionMailSettings do
  let(:secret) { SecureRandom.alphanumeric(24) }
  let(:refresh_token) { SecureRandom.alphanumeric(32) }
  let(:complete_env) do
    {
      "GROWTH_LOG_MAIL_FROM" => "Growth Log <remitente@example.test>",
      "GROWTH_LOG_GMAIL_CLIENT_ID" => "cliente-ficticio.apps.example.test",
      "GROWTH_LOG_GMAIL_CLIENT_SECRET" => secret,
      "GROWTH_LOG_GMAIL_REFRESH_TOKEN" => refresh_token,
      "GROWTH_LOG_INVITATION_DOMAINS" => "example.test",
      "RENDER_EXTERNAL_HOSTNAME" => "growth-log-ejemplo.onrender.com"
    }
  end

  describe ".gmail" do
    it "toma las credenciales OAuth de sus variables" do
      expect(described_class.gmail(complete_env)).to include(
        client_id: "cliente-ficticio.apps.example.test", client_secret: secret, refresh_token: refresh_token
      )
    end

    it "no inventa credenciales cuando faltan" do
      expect(described_class.gmail({}).values_at(:client_id, :client_secret, :refresh_token)).to all(be_nil)
    end

    it "no tiene ajustes SMTP ni pide contraseñas de la cuenta" do
      expect(described_class).not_to respond_to(:smtp)
      expect(described_class::REQUIRED.grep(/SMTP|PASSWORD/)).to be_empty
    end
  end

  describe ".url_options" do
    it "usa HTTPS y el host que asigna Render" do
      expect(described_class.url_options(complete_env)).to eq(host: "growth-log-ejemplo.onrender.com", protocol: "https")
    end

    it "sin host no define uno de ejemplo" do
      expect(described_class.url_options({})).to eq(protocol: "https")
    end
  end

  describe ".status_lines" do
    it "marca cada variable como presente o faltante, sin valores" do
      env = complete_env.except("GROWTH_LOG_GMAIL_REFRESH_TOKEN")
      lines = described_class.status_lines(env)

      expect(lines).to include("GROWTH_LOG_GMAIL_REFRESH_TOKEN: falta", "GROWTH_LOG_GMAIL_CLIENT_ID: presente",
                               "GROWTH_LOG_GMAIL_CLIENT_SECRET: presente", "GROWTH_LOG_MAIL_FROM: presente",
                               "GROWTH_LOG_INVITATION_DOMAINS: presente", "RENDER_EXTERNAL_HOSTNAME: presente")
      output = lines.join("\n")
      complete_env.each_value { |value| expect(output).not_to include(value) }
      expect(described_class.missing(env)).to eq([ "GROWTH_LOG_GMAIL_REFRESH_TOKEN" ])
    end

    it "trata una variable vacía o con espacios como faltante" do
      env = complete_env.merge("GROWTH_LOG_GMAIL_CLIENT_SECRET" => "  ")
      expect(described_class.missing(env)).to eq([ "GROWTH_LOG_GMAIL_CLIENT_SECRET" ])
    end
  end

  describe ".oauth_report" do
    it "confirma el token sin imprimir valores" do
      delivery = instance_double(GmailApiDelivery, granted_scopes: [ GmailApiDelivery::SCOPE ])
      output = StringIO.new

      expect(described_class.oauth_report(delivery: delivery, output: output)).to eq(0)
      expect(output.string).to include("solo el permiso gmail.send")
    end

    it "termina con código 1 e informa el error saneado" do
      delivery = instance_double(GmailApiDelivery)
      allow(delivery).to receive(:granted_scopes).and_raise(GmailApiDelivery::Error, "Gmail API (token): HTTP 400 invalid_grant")
      output = StringIO.new

      expect(described_class.oauth_report(delivery: delivery, output: output)).to eq(1)
      expect(output.string).to include("invalid_grant")
    end
  end
end
