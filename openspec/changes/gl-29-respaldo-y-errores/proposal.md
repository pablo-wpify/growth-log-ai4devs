# Proposal

> **Implementado y verificado en local, sin commit (09/12/2026).** Fuente:
> `docs/tickets/GL-29-respaldo-y-errores.md`.

## Why

I9 del Anexo G exige backups con una restauración probada (T9.3) y un
seguimiento de errores sin contenido de feedback (T9.4) antes de cargar
datos reales. No había ninguna restauración probada, y un error de la base
copiaba la fila rechazada, con el texto de la entrada, en el log del error
500 (RN-5).

## What Changes

- T9.3: se registra como cumplida, con alcance acotado, la restauración
  offline de una copia manual cifrada en un PostgreSQL 18.7 descartable,
  informada por Pablo (P-113). Sin código.
- T9.4: un middleware reemplaza cualquier error de base de datos sin
  manejar por uno redactado, con la clase, el código de PostgreSQL, el
  `request_id` y el backtrace, sin el mensaje ni la causa original; la
  respuesta sigue siendo 500 (P-111 y P-112).
- Solo logs internos, sin servicio externo (P-111).

## Capabilities

### New Capabilities

- `error-logging`: registro de errores sin contenido de feedback.

## Impact

- `lib/database_error_redaction.rb` y `config/application.rb`.
- Pruebas de peticiones en `spec/requests/error_logging_spec.rb`.
- Sin migraciones, sin cambios en vistas ni en el filtrado de parámetros.
