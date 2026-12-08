# M719. Envío por la API de Gmail con OAuth (GL-22)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | cambio de diseño e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | no literal: el texto es el del mensaje fuente sin las etiquetas de texto pegado, salvo la dirección del remitente, reemplazada por «[omitido: dato personal]» |
| Omisiones | la dirección de correo del remitente (1 vez), por ser un dato personal |
| SHA-256 del texto | `f1a4c010dd6a3690de8374631cfc15fb5478525b015b3684c5297e784257a629` (del texto del mensaje fuente, sin omisiones); del texto registrado: `eaf37c9c1eb6e2a3b0a663c5d418bbcb45a01f74505d185729ad0c544dd2bf13` |

| Envío | Fecha y hora (UTC) |
|---|---|
| M719 | 2026-12-07 19:48:40 |

**Numeración:** M719, por posición en la transcripción.

## Texto original

````text
Retomá GL-22 y adaptá el envío de invitaciones: la cuenta Google no ofrece contraseñas de aplicación, así que no uses Gmail SMTP con contraseña. Usá la API de Gmail con OAuth 2.0 y el permiso mínimo de envío `gmail.send`.

Antes de editar, revisá la rama, `git status --short` y el diff local existente de GL-22. Conservá esos cambios y no descartes ni sobrescribas trabajo ajeno. Revisá también ADR-8, P-67, P-70 y P-71 para mantener coherencia con las decisiones registradas.

Decisiones confirmadas:
- Remitente: `[omitido: dato personal]`.
- Dominios destinatarios permitidos: `wpify.app` y `lidr.co`; el valor previsto de `GROWTH_LOG_INVITATION_DOMAINS` es `wpify.app,lidr.co`.
- Los enlaces de invitación deben usar HTTPS con `RENDER_EXTERNAL_HOSTNAME`.
- `config.x.invitations.delivery_ready` debe seguir en `false`.

Adaptá la implementación y la documentación SDD para OAuth de Gmail. Determiná y documentá los nombres exactos de las variables OAuth necesarias, el flujo para obtenerlas, los pasos de Google Cloud y cualquier aprobación del administrador de Workspace. No imprimas ni registres secretos. No uses ni solicites la contraseña normal de Google.

No cambies variables en Render, no envíes correos, no despliegues, no cambies `delivery_ready` y no hagas stage, commit ni push. No ejecutes pruebas en esta etapa.

Al terminar, mostrame el diff y `git status --short`, explicá qué debe configurar Pablo en Google Cloud y Render, y señalá cualquier bloqueo que impida completar el envío.
````

## Resultado registrado

- **Decisiones registradas:** API de Gmail con OAuth 2.0 y solo
  `gmail.send`, sin SMTP ni contraseñas; dominios `wpify.app` y `lidr.co`
  (P-67); HTTPS con `RENDER_EXTERNAL_HOSTNAME`; `delivery_ready` en
  `false`. La dirección del remitente no se escribe en el repositorio.
- **Implementación:** `lib/gmail_api_delivery.rb` (canje del token,
  `users.messages.send`, exigencia de solo `gmail.send` y errores sin
  secretos); credenciales OAuth en `ProductionMailSettings`, sin
  `GROWTH_LOG_APP_HOST`; `delivery_method = :gmail_api`; tarea
  `growth_log:correo:oauth`. Sin gemas nuevas.
- **Documentación:** ticket, propuesta, diseño (D1 reemplazada, D5 nueva),
  tareas y delta; variables `GROWTH_LOG_GMAIL_CLIENT_ID`,
  `GROWTH_LOG_GMAIL_CLIENT_SECRET` y `GROWTH_LOG_GMAIL_REFRESH_TOKEN`, y el
  procedimiento en Google Cloud, Workspace y Render en
  `docs/desarrollo.md`.
- **Pruebas:** escritas y sin ejecutar, por pedido; desvío registrado: no
  se vieron fallar antes de implementar.
- **Sin hacer:** variables en Render, envíos, deploy, `delivery_ready`,
  stage, commit ni push.
