# Correo transaccional (T1.2 de GL-04, P-71). El remitente es configuración
# externa de cada instalación: GROWTH_LOG_MAIL_FROM. En desarrollo y pruebas
# se usa un remitente ficticio; en producción el envío va por la API de
# Gmail (GL-22, ADR-8) y lo habilita config.x.invitations.delivery_ready.
class ApplicationMailer < ActionMailer::Base
  default from: -> { ENV.fetch("GROWTH_LOG_MAIL_FROM", "Growth Log <no-responder@example.test>") }
  layout "mailer"
end
