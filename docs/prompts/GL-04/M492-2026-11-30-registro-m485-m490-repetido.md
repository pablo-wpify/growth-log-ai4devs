# M492. Pedido de registro de M485 a M490, repetido

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | documentación: pedido repetido, sin rehacer |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code. Es el mismo texto de M491 |
| Omisiones | ninguna |
| SHA-256 del texto | `c57d2b3c7db0d842027a63cb0a9ecea6aad5d527aa9143b5adb9badbce219099` |
| Fecha y hora (UTC) | 2026-11-30 19:00:38 |

## Texto original

````text
Registrá los pedidos posteriores a M484 que llevaron a publicar el commit `498f50c`. Determiná en la transcripción cuántos registros corresponden y asignales números por posición, continuando desde M484. Conservá los textos fuente literalmente y verificá los SHA-256; no inventes pedidos ni resultados.

Evidencia confirmada:
- Commit `498f50c62212f2ece277bb368af8639918163759`, con padre `68f67166626e157256c6b706d81a54e6fcff6fd6`, que contiene el registro M480–M484.
- Push fast-forward `68f6716..498f50c` en `feature/entrega-final-pp`, con `pablo-wpify`; luego quedó activa `ppeuscovich-collab`.
- CI remoto `46488327322` en success: lint, scan_ruby, scan_js y test; 568 ejemplos y 0 fallas.
- HEAD y upstream sincronizados en `498f50c`.
- Las tareas de producción 4.3 y 4.4 de T1.2 siguen bloqueadas por ADR-8 y la revisión de los logs del proxy de Render.

Seguí las convenciones de los registros anteriores. Actualizá solo la documentación de T1.2 necesaria. En las versiones staged, partí de HEAD para dejar fuera T1.3; conservá en el árbol las versiones completas con T1.3 sin modificar esa parte. Excluí M403, M427, la revisión de UI, `.claude/`, código, `.env` y cualquier otro cambio ajeno.

Prepará el candidato staged, mostrame el diff completo, la lista de archivos, los totales y `git status`. Ejecutá `openspec validate --all --strict` después de modificar los documentos OpenSpec.

No hagas commit, push, amend ni archive; detenete para revisión.
````

## Resultado registrado

- **No se rehízo:** el candidato de M491 ya estaba preparado.
- **Verificación de solo lectura:** después de traer el remoto, HEAD y
  upstream en `498f50c`, sin commits adelante ni atrás; el stage, con el
  mismo SHA-256 (`619a1ae0…`): 12 archivos, con 270 líneas agregadas y 3
  quitadas. `openspec validate --all --strict`, 23 de 23.
- **Sin cambios:** en el repositorio, el stage ni el árbol.
- Se registró después, con M491 a M495.
