require "rails_helper"
require "rake"
require Rails.root.join("lib/production_mail_settings").to_s

# Tareas growth_log:correo:estado y growth_log:correo:oauth (GL-22):
# informan el estado del correo sin imprimir valores.
RSpec.describe "Tareas del correo de producción" do
  before(:all) do
    Rails.application.load_tasks unless Rake::Task.task_defined?("growth_log:correo:estado")
  end

  it "están definidas" do
    expect(Rake::Task.task_defined?("growth_log:correo:estado")).to be(true)
    expect(Rake::Task.task_defined?("growth_log:correo:oauth")).to be(true)
  end

  it "lista las variables sin valores" do
    env = { "GROWTH_LOG_MAIL_FROM" => "remitente@example.test",
            "GROWTH_LOG_GMAIL_CLIENT_ID" => "cliente-ficticio.apps.example.test",
            "GROWTH_LOG_GMAIL_CLIENT_SECRET" => SecureRandom.alphanumeric(24),
            "GROWTH_LOG_GMAIL_REFRESH_TOKEN" => SecureRandom.alphanumeric(32),
            "GROWTH_LOG_INVITATION_DOMAINS" => "example.test",
            "RENDER_EXTERNAL_HOSTNAME" => "growth-log-ejemplo.onrender.com" }
    output = StringIO.new
    status = ProductionMailSettings.report(env: env, output: output)

    expect(status).to eq(0)
    expect(output.string).to include("GROWTH_LOG_GMAIL_REFRESH_TOKEN: presente", "Sin variables faltantes.")
    env.each_value { |value| expect(output.string).not_to include(value) }
  end

  it "termina con código 1 y cuenta las faltantes cuando hay alguna" do
    output = StringIO.new
    status = ProductionMailSettings.report(env: {}, output: output)

    expect(status).to eq(1)
    expect(output.string).to include("GROWTH_LOG_GMAIL_REFRESH_TOKEN: falta", "Faltan 6 variables.")
  end
end
