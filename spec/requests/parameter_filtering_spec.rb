require "rails_helper"

RSpec.describe "Filtrado de credenciales en los logs", type: :request do
  around do |example|
    original = ActionController::Base.logger
    @log = StringIO.new
    ActionController::Base.logger = ActiveSupport::Logger.new(@log)
    example.run
  ensure
    ActionController::Base.logger = original
  end

  it "no escribe la contraseña ni el correo de un intento de inicio de sesión" do
    password = generated_password

    post session_path, params: { email_address: "luis.lider@example.test", password: password }

    expect(@log.string).to include("[FILTERED]")
    expect(@log.string).not_to include(password)
    expect(@log.string).not_to include("luis.lider@example.test")
  end

  # GL-28 (P-106): el motivo de una revocación administrativa no aparece en
  # los logs.
  it "no escribe el motivo de una revocación administrativa" do
    admin = create_admin
    author = create_user(email_address: "luis.lider@example.test", name: "Luis Líder")
    lara = create_user(email_address: "lara.lider@example.test", name: "Lara Líder")
    ada = create_person(name: "Ada Ejemplo")
    assign(author, ada)
    entry = FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 12), context: "Contexto",
                                  dimension: "teamwork", signal: "positive", status: "ready")
    share = FeedbackEntryShare.create!(feedback_entry: entry, recipient: lara, assignment: assign(lara, ada), shared_by: author)
    reason = "Motivo-#{SecureRandom.hex(6)}"
    sign_in_as(admin)

    patch "/administracion/comparticiones/#{share.id}/revocar", params: { share: { revocation_reason: reason } }

    expect(share.reload.revocation_reason).to eq(reason)
    expect(@log.string).to include("[FILTERED]")
    expect(@log.string).not_to include(reason)
  end
end
