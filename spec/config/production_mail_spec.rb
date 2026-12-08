require "rails_helper"
require "json"
require "open3"

# Configuración de producción del correo (GL-22). Arranca un proceso con
# RAILS_ENV=production y variables ficticias, sin base de datos ni red, y
# devuelve la forma de envío, el host de los enlaces y `delivery_ready`,
# habilitado en producción desde la tarea 4.1 de GL-22.
# Nunca imprime credenciales: solo si están presentes.
RSpec.describe "Correo de producción (GL-22)" do
  PRODUCTION_MAIL_PROBE = <<~'RUBY'.freeze
    gmail = ActionMailer::Base.gmail_api_settings
    puts JSON.generate(
      delivery_method: ActionMailer::Base.delivery_method,
      delivery_class: ActionMailer::Base.delivery_methods[:gmail_api].to_s,
      credentials_present: %i[client_id client_secret refresh_token].to_h { |key| [ key, !gmail[key].to_s.strip.empty? ] },
      url_options: Rails.application.config.action_mailer.default_url_options,
      delivery_ready: Rails.configuration.x.invitations.delivery_ready
    )
  RUBY

  def production_config(extra_env)
    base = { "RAILS_ENV" => "production", "SECRET_KEY_BASE_DUMMY" => "1", "RAILS_LOG_LEVEL" => "fatal",
             "RENDER_EXTERNAL_HOSTNAME" => nil, "GROWTH_LOG_GMAIL_CLIENT_ID" => nil,
             "GROWTH_LOG_GMAIL_CLIENT_SECRET" => nil, "GROWTH_LOG_GMAIL_REFRESH_TOKEN" => nil }
    out, err, status = Open3.capture3(base.merge(extra_env), "bin/rails", "runner", PRODUCTION_MAIL_PROBE, chdir: Rails.root.to_s)
    expect(status).to be_success, err
    JSON.parse(out.lines.last)
  end

  it "envía por la API de Gmail, con enlaces HTTPS al host de Render y delivery_ready en verdadero" do
    config = production_config(
      "GROWTH_LOG_GMAIL_CLIENT_ID" => "cliente-ficticio.apps.example.test",
      "GROWTH_LOG_GMAIL_CLIENT_SECRET" => SecureRandom.alphanumeric(24),
      "GROWTH_LOG_GMAIL_REFRESH_TOKEN" => SecureRandom.alphanumeric(32),
      "RENDER_EXTERNAL_HOSTNAME" => "growth-log-ejemplo.onrender.com"
    )

    expect(config).to include(
      "delivery_method" => "gmail_api", "delivery_class" => "GmailApiDelivery",
      "credentials_present" => { "client_id" => true, "client_secret" => true, "refresh_token" => true },
      "url_options" => { "host" => "growth-log-ejemplo.onrender.com", "protocol" => "https" },
      "delivery_ready" => true
    )
  end

  it "sin host ni credenciales no usa valores de ejemplo" do
    config = production_config({})

    expect(config["url_options"]).to eq("protocol" => "https")
    expect(config["credentials_present"].values).to all(be(false))
    expect(config["delivery_ready"]).to be(true)
  end
end
