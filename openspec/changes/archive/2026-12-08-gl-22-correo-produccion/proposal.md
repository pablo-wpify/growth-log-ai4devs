# Proposal

> **En implementación local (07/12/2026), sin commit.** Fuente:
> `docs/tickets/GL-22-correo-produccion.md`.

## Why

Las invitaciones (T1.2) están bloqueadas en producción porque no hay
proveedor de correo (ADR-8) ni host real para los enlaces. Pablo eligió la
API de Gmail con OAuth 2.0 y solo el permiso `gmail.send`, porque la cuenta
de Google Workspace no ofrece contraseñas de aplicación para SMTP, y el host
`onrender.com` del servicio, para la entrega del 09/12.

## What Changes

- Producción envía por la API de Gmail con OAuth 2.0, configurada solo con
  variables de entorno secretas, y exige que el token tenga solo el
  permiso `gmail.send`.
- Los enlaces del correo usan HTTPS y el host público del servicio.
- El código de invitación sale de la URL (pedido de Pablo del 07/12/2026):
  el correo trae un enlace genérico y un código de un solo uso que la
  persona escribe en la página, que lo envía solo en el cuerpo de un POST.
  GET no acepta ni consume invitaciones, y el log filtra el código.
- Dos tareas informan qué variables faltan y si el token es válido, sin
  mostrar valores ni enviar correo.
- `delivery_ready` pasa a `true` en producción como paso separado y
  autorizado (tarea 4.1); el envío controlado queda pendiente hasta que se
  haga.

## Capabilities

### Modified Capabilities

- `account-invitations`: requisitos nuevos de envío en producción por la
  API de Gmail, host de los enlaces y estado de la configuración sin
  revelar valores. Modifica cuatro requisitos vigentes para la aceptación
  con código manual por POST: «Enlace de un solo uso y con vencimiento»,
  «Aceptar la invitación», «Enlace inválido sin revelar la causa» y
  «Correo de invitación sin datos sensibles».

## Impact

- `config/environments/production.rb`, `lib/gmail_api_delivery.rb`,
  `lib/production_mail_settings.rb` y `lib/tasks/growth_log.rake`;
  variables y procedimiento en `docs/desarrollo.md`. Sin gemas nuevas.
- Aceptación con código: `config/routes.rb`, `app/models/invitation.rb`,
  `app/services/invitation_acceptance.rb`,
  `app/services/account_invitations.rb` (comentarios),
  `app/controllers/invitation_acceptances_controller.rb`, las vistas de
  `invitation_acceptances` y del correo, `app/mailers/invitation_mailer.rb`
  y `config/initializers/filter_parameter_logging.rb`, con sus pruebas.
  Sin migraciones: la columna `token_digest` guarda el resumen del código.
