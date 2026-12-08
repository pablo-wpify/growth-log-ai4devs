# M732. Stage de los cambios revisados de GL-22

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | stage |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `b97aaab701f689ccab4c3818ac7481703cba8ce92629d781e7e6ea0622136145` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M732 | 2026-12-08 00:35:48 |

**Numeración:** M732, por posición en la transcripción, el siguiente después de M731.
Se registra en M733, que lo pidió.

## Texto original

````text
Stageá los cambios unstaged de GL-22 que ya fueron revisados. No hagas commit ni push.

Antes de tocar el stage:
- Confirmá que la rama sea `feature/entrega-final-pp`.
- Confirmá que los 26 archivos staged conserven el SHA `d931aa020229b6c08f49ecdbed734575754d4beed3c7e8ade1247a4b425d5b19`.
- Revisá `git status --short` y los nombres del diff unstaged. Stageá solo las rutas de GL-22 que aparecen en la revisión aprobada. Si aparece alguna ruta nueva o ajena, no la agregues y reportala.
- No incluyas `.claude/agents/` ni `.claude/skills/impeccable/`.

Agregá las rutas una por una con nombres explícitos; no uses `git add -A` ni agregues carpetas completas. Esto debe actualizar en el stage la versión revisada de los archivos ya staged y sumar los archivos nuevos aprobados.

Después:
- Ejecutá `git diff --cached --check` y `openspec validate --all --strict`.
- Mostrá `git diff --cached --name-status`, el resumen, el SHA-256 del diff staged y `git status --short`.
- Confirmá que no queden cambios de GL-22 unstaged y que `.claude/` siga fuera del stage.

No corras pruebas, no cambies archivos, no hagas commit, push ni deploy.
````

## Resultado registrado

- **Stage:** las 35 rutas pendientes coincidían con la revisión de M731
  (29 modificadas y 6 nuevas) y se agregaron una por una, con su nombre.
  El stage pasó de 26 a 52 archivos, con 2495 líneas agregadas y 178
  eliminadas.
- **SHA-256 del diff staged:** de `d931aa02…5b19` a
  `3f577f9d2a7b61069f5c49cb3788ddf477f2dc807eaca274d44052d7034a3145`.
- **Verificación:** `git diff --cached --check` sin problemas y `openspec
  validate --all --strict` en 25 de 25. Sin cambios de GL-22 unstaged;
  `.claude/` fuera del stage.
- **Sin hacer:** pruebas, ediciones, commit, push ni deploy.
