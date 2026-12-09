# Errores de base de datos sin contenido de feedback (GL-29; I9, T9.4; RN-5,
# ADR-8; P-110 a P-113).
#
# Cuando PostgreSQL rechaza una fila, el mensaje del error copia la fila
# completa («DETAIL: Failing row contains (…)»), con el texto de la entrada
# o el motivo de una revocación. Rails escribe ese mensaje, y el de sus
# causas, en el log del error 500. Este middleware va justo debajo de
# `ActionDispatch::DebugExceptions` y reemplaza cualquier
# `ActiveRecord::StatementInvalid` por un error redactado que conserva solo
# la clase original, el código de PostgreSQL (SQLSTATE), el `request_id` y
# el backtrace. Lo lanza sin causa, para que el mensaje original no
# aparezca en «Causes:». La respuesta sigue siendo 500. Los demás errores
# pasan sin cambios.
#
# Se carga de forma explícita desde config/application.rb, antes de armar
# la pila de middlewares, y por eso Zeitwerk lo ignora.
class DatabaseErrorRedaction
  class RedactedDatabaseError < StandardError
    def self.from(error, request_id:)
      details = [ error.class.name, ("SQLSTATE #{sqlstate(error)}" if sqlstate(error)), ("request_id #{request_id}" if request_id) ]
      new("Error de base de datos redactado (#{details.compact.join(', ')})").tap do |redacted|
        # Rails arma el backtrace del log con `backtrace_locations`. El error
        # de Active Record no las trae; su causa de PG sí, con la misma pila.
        backtrace = error.backtrace_locations || error.cause&.backtrace_locations || error.backtrace
        redacted.set_backtrace(backtrace) if backtrace
      end
    end

    def self.sqlstate(error)
      result = error.cause.respond_to?(:result) ? error.cause.result : nil
      result&.error_field(PG::Result::PG_DIAG_SQLSTATE)
    end
  end

  def initialize(app)
    @app = app
  end

  def call(env)
    @app.call(env)
  rescue ActiveRecord::StatementInvalid => error
    raise RedactedDatabaseError.from(error, request_id: env["action_dispatch.request_id"]), cause: nil
  end
end
