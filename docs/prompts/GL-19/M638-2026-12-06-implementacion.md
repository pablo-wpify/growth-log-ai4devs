# M638. Implementación de GL-19

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-19` |
| Tipo | implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto enviado sin las etiquetas de texto pegado; quién lo redactó no está verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `3a3c38a43ccf6a2c56587197b1a7fdba0817808c9e47cd40a01b7238aeebb55c` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M638 | 2026-12-06 16:07:02 |

**Numeración:** M638, por posición en la transcripción, con el mismo
procedimiento que M603 a M627 (las notificaciones automáticas de tareas no
se numeran).

## Texto original

````text
Autorizo implementar GL-19 según el alcance aprobado en el ticket y OpenSpec. Implementá con pruebas primero y actualizá las tareas con evidencia. No hagas stage, commit, push ni archive; al terminar, mostrámelos cambios, los resultados de las pruebas y git status --short.
````

## Resultado registrado

- **Autorización:** tarea 0.4 completa.
- **Pruebas primero:** `spec/models/feedback_entry_share_spec.rb` (6
  ejemplos), `spec/requests/entry_sharing_spec.rb`,
  `spec/requests/entry_sharing_visibility_spec.rb`,
  `spec/system/entry_sharing_spec.rb` y las rutas nuevas en
  `authorization_coverage_spec.rb` y `route_protection_spec.rb`. Antes de
  implementar, la prueba de modelo no cargaba y 31 ejemplos de peticiones
  y sistema fallaron por la razón esperada (sin modelo, rutas ni
  interfaz).
- **Implementación:** migración `CreateFeedbackEntryShares` (reversión
  probada en la base de pruebas), modelo `FeedbackEntryShare`, alcance y
  `FeedbackEntryPolicy` con lo compartido vigente,
  `FeedbackEntrySharesController` con `POST /entradas/:id/comparticiones`
  y `PATCH /comparticiones/:id/revocar`, sección «Compartir» del detalle,
  etiquetas de P-84 y conteos del listado.
- **Gate:** `bin/bundler-audit update` en código 0 y `bin/ci` en código
  0, con 699 ejemplos y 0 fallas, al primer intento; la suite de sistema
  pasó otra vez en orden aleatorio (74 de 74).
- **Desvío:** índice único por entrada y asignación sin revocar, no por
  entrada y destinatario, para poder volver a compartir tras una
  reasignación (PT-4); registrado en el diseño.
- **Tareas:** 0.4, 1.1 a 1.6, 2.1 a 2.4, 3.1 y 3.3.
- **Sin hacer:** stage, commit, push ni archivo.
