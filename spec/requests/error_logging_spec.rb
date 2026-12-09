require "rails_helper"

# Errores sin contenido de feedback en los logs (GL-29; I9, T9.4; RN-5,
# ADR-8; P-110 a P-113). Cuando PostgreSQL rechaza una fila, su mensaje
# copia la fila completa («Failing row contains …»). La prueba fuerza un
# rechazo real de la base con una restricción agregada dentro de la
# transacción del ejemplo, que se deshace al terminar, y comprueba que el
# texto no llega al log, a las causas, al backtrace ni a la respuesta, y
# que el log conserva la clase del error, el código de PostgreSQL, el
# `request_id` y el backtrace de la aplicación. Se activa
# `show_exceptions: :all`, como en producción, para que el error termine en
# un 500 y se registre como allí.
RSpec.describe "Errores sin contenido de feedback en los logs", type: :request do
  let(:marker) { "Rechazo-GL29-#{SecureRandom.hex(6)}" }
  let(:request_id) { "gl29-prueba-#{SecureRandom.hex(6)}" }

  around do |example|
    env_config = Rails.application.env_config
    originals = { show: env_config["action_dispatch.show_exceptions"], logger: env_config["action_dispatch.logger"],
                  controller: ActionController::Base.logger, record: ActiveRecord::Base.logger }
    @log = StringIO.new
    logger = ActiveSupport::Logger.new(@log).tap { |log| log.level = :debug }
    env_config["action_dispatch.show_exceptions"] = :all
    env_config["action_dispatch.logger"] = logger
    ActionController::Base.logger = logger
    ActiveRecord::Base.logger = logger
    example.run
  ensure
    env_config["action_dispatch.show_exceptions"] = originals[:show]
    env_config["action_dispatch.logger"] = originals[:logger]
    ActionController::Base.logger = originals[:controller]
    ActiveRecord::Base.logger = originals[:record]
  end

  def reject_in_database(table, column)
    ActiveRecord::Base.connection.execute(<<~SQL)
      ALTER TABLE #{table} ADD CONSTRAINT gl29_rechazo_de_prueba CHECK (#{column} IS NULL OR #{column} NOT LIKE 'Rechazo-GL29-%')
    SQL
  end

  def expect_redacted_error_log
    expect(response).to have_http_status(:internal_server_error)
    log = @log.string
    expect(log).to include("ActiveRecord::CheckViolation")
    expect(log).to include("23514")
    expect(log).to include(request_id)
    expect(log).to match(%r{app/(controllers|models)/\S+\.rb:\d+})
    expect(log).not_to include("Failing row")
    expect(log).not_to include("Causes:")
    expect(log).not_to include(marker)
    expect(response.body).not_to include(marker)
  end

  it "una captura que la base rechaza deja un 500 y un log sin el contexto" do
    leader = create_user(email_address: "luis.lider@example.test", name: "Luis Líder")
    person = create_person(name: "Ada Ejemplo")
    assign(leader, person)
    sign_in_as(leader)
    reject_in_database("feedback_entries", "context")

    post person_feedback_entries_path(person), params: { feedback_entry: { context: marker } }, headers: { "X-Request-Id" => request_id }

    expect_redacted_error_log
  end

  it "una revocación administrativa que la base rechaza deja un 500 y un log sin el motivo" do
    admin = create_admin
    author = create_user(email_address: "luis.lider@example.test", name: "Luis Líder")
    lara = create_user(email_address: "lara.lider@example.test", name: "Lara Líder")
    ada = create_person(name: "Ada Ejemplo")
    assign(author, ada)
    entry = FeedbackEntry.create!(author: author, person: ada, occurred_on: Date.new(2026, 11, 12), context: "Contexto-#{SecureRandom.hex(6)}",
                                  dimension: "teamwork", signal: "positive", status: "ready")
    share = FeedbackEntryShare.create!(feedback_entry: entry, recipient: lara, assignment: assign(lara, ada), shared_by: author)
    sign_in_as(admin)
    reject_in_database("feedback_entry_shares", "revocation_reason")

    patch administration_revoke_share_path(share), params: { share: { revocation_reason: marker } }, headers: { "X-Request-Id" => request_id }

    expect_redacted_error_log
    expect(@log.string).not_to include(entry.context)
  end

  it "los demás errores conservan su manejo actual: una entrada ajena sigue respondiendo 404" do
    leader = create_user(email_address: "luis.lider@example.test", name: "Luis Líder")
    sign_in_as(leader)

    get feedback_entry_path(id: 0), headers: { "X-Request-Id" => request_id }

    expect(response).to have_http_status(:not_found)
    expect(@log.string).not_to include("RedactedDatabaseError")
  end
end
