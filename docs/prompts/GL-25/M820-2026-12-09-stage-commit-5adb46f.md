# M820. Stage y commit local de GL-25

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-25` |
| Tipo | stage parcial y commit local |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `3ba2a6873bd411690199fea06eb3a5db323797598b19b97bdda6efb102eae81f` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M820 | 2026-12-09 02:28:38 |

**Numeración:** M820, por posición en la transcripción, el siguiente
después de M819. Se registra en M823.

## Texto original

````text
Stageá y creá el commit local de GL-25. No hagas push ni deploy.

Confirmá que estás en /home/pablo/code/ai4devs-entrega-1-pp, rama feature/entrega-final-pp, HEAD e7f8e73. Revisá git status y los diffs antes de agregar; detenete si el estado difiere de lo informado o aparece contenido inesperado.

Incluí solo GL-25:
- sus archivos de código y pruebas;
- el ticket y el cambio OpenSpec de GL-25;
- los cambios de GL-25 en docs/plan-entrega-final.md;
- docs/prompts/GL-25/, incluidos M817–M819 y su README;
- solo el hunk de GL-25 en prompts.md.

Enumerá las rutas nuevas de GL-25 y agregalas por nombre explícito, sin -A, carpetas ni globs. En prompts.md, aplicá al stage solo el hunk de GL-25. Dejá afuera los registros M814/M815 de GL-24, el README de GL-24 y su hunk de prompts.md; también .claude/.

Antes del commit, mostrà git diff --cached --name-status, cantidad y SHA-256. Confirmá que todo el stage sea de GL-25 y que no queden cambios tracked unstaged de GL-25. Corré git diff --cached --check y openspec validate --all --strict. No repitas bin/ci: ya pasó con 773 ejemplos y 0 fallos.

Si el stage corresponde exactamente a GL-25 y las verificaciones pasan, creá el commit sin trailers:
feat(gl-25): agregar feed y filtros de feedback

Después informá SHA, padre, mensaje, archivos incluidos y git status --short. No hagas push ni deploy.
````

## Resultado registrado

- **Stage:** 31 rutas de GL-25 por nombre; en `prompts.md`, solo su fila,
  con un parche aplicado con `git apply --cached`; fuera, M814 y M815, el
  README de GL-24 y su fila. 1265 líneas agregadas y 19 eliminadas, con
  SHA-256
  `297a706c312a6cdee2e16fe9d6dad75427981d56d67def77b84d4aa78b422550`;
  `git diff --cached --check` en código 0 y `openspec validate --all
  --strict` en 25 de 25.
- **Commit:** `5adb46ff15bf90a352244b528660eeae9bbcb824`, padre `e7f8e73`,
  mensaje `feat(gl-25): agregar feed y filtros de feedback`, sin trailers;
  el SHA-256 de su diff coincide con el del stage.
- **Sin hacer:** push ni deploy.
