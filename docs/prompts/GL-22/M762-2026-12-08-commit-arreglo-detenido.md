# M762. Stage y commit del arreglo del origen nulo (detenido)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | stage y commit local (detenido) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `942387b12d140651816d6ab5a6dd8ede2a488bad5939924cbaa3d42caf973380` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M762 | 2026-12-08 16:19:40 |

**Numeración:** M762, por posición en la transcripción, el siguiente
después de M761. Se registra en M768.

## Texto original

````text
Hacé el stage y el commit local del arreglo de GL-22 para el error 422 al aceptar invitaciones. No hagas push ni deploy.

Primero ubicate en la raíz del checkout existente de Growth Log: la carpeta que contiene `.git`, `Gemfile`, `app/` y `openspec/`. Si estás en un scratchpad, cambia al checkout real; no clones ni crees otra copia. Confirma con `pwd` y `git rev-parse --show-toplevel`. Verifica rama, HEAD y estado de Git antes de actuar.

El cambio verificado en local consta de estos siete archivos. Confirma que son exactamente los cambios esperados antes de agregarlos:

- `app/controllers/invitation_acceptances_controller.rb`
- `spec/system/invitation_acceptance_spec.rb`
- `spec/requests/invitation_acceptance_spec.rb`
- `openspec/changes/gl-22-correo-produccion/specs/account-invitations/spec.md`
- `openspec/changes/gl-22-correo-produccion/design.md`
- `openspec/changes/gl-22-correo-produccion/tasks.md`
- `docs/desarrollo.md`

El arreglo cambia `Referrer-Policy` de `no-referrer` a `same-origin`, conservando CSRF y su verificación de origen. No agregues `.claude/agents/` ni `.claude/skills/impeccable/`, ni ningún otro archivo. Si hay una diferencia inesperada en rutas o contenido, detente y repórtala.

Agrega las siete rutas por nombre explícito, sin usar `git add -A` ni agregar carpetas completas. Luego verifica `git diff --cached --check`, el listado staged y que no queden cambios tracked unstaged. Confirma que ninguna ruta `.claude/` está staged. No vuelvas a correr pruebas: ya se verificaron 741 ejemplos y 0 fallos, `bin/ci` en código 0 y OpenSpec 25/25.

Crea el commit local con este mensaje exacto, sin agregar trailers:
`fix(gl-22): corregir origen en aceptación de invitaciones`

Al terminar, informa el SHA del commit, archivos incluidos, resultado de las verificaciones y estado de Git. No hagas push, no consultes ni cambies Render, no despliegues y no envíes invitaciones.
````

## Resultado registrado

- **Stage:** las siete rutas, por nombre; sin cambios tracked unstaged ni
  rutas `.claude/` en el stage.
- **Detenido antes del commit:** `git diff --cached --check` terminó en
  código 2 por una línea en blanco de más al final del diseño de GL-22.
- **Sin hacer:** commit, push ni deploy.
