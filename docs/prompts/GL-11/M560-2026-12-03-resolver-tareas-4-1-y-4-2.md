# M560. Resolver las tareas 4.1 y 4.2 de GL-11

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-11` |
| Tipo | resolución documental de tareas |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `0f01023ee8d2cdea4b9fef9d7a8991c6ae555b327c888664e456e78cab395fcc` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M560 | 2026-12-03 11:40:33 |

**Numeración:** M560, por posición en la transcripción, con el mismo
procedimiento que M540 y M558. M559 fue una revisión documental de solo
lectura de las tareas 4.1, 4.2 y 4.4, sin ediciones; no tiene registro
propio.

## Texto original

````text
Aplicá esta resolución documental para GL-11. No aceptes retroactivamente el push directo de M242: debe quedar registrado como no autorizado.

Antes de editar, verificá rama feature/entrega-final-pp, HEAD 4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3, estado de Git y que 4.1 y 4.2 sigan abiertas. Revisá sus textos y los cambios actuales para preservar el trabajo previo. Si rama, HEAD o estado difieren, o las tareas ya están resueltas, detenete y reportalo.

Actualizá solo:
- openspec/changes/gl-11-presentacion-inicio-sesion/tasks.md
- el «Registro» de openspec/changes/gl-11-presentacion-inicio-sesion/design.md
- el registro de este pedido y sus índices en docs/prompts/GL-11/ y prompts.md, usando el próximo identificador disponible.

Resolución:
- 4.1: cerrarla administrativamente como «supersedida; no ejecutada según el criterio original». Registrar que en M242 se pusheó directamente 4e5c3ef a feature/entrega-2-pp sin PR y sin autorización; la rama está cerrada y un PR ya no tiene destino útil. Conservar la referencia al CI 43730010839 sobre cad6afe como evidencia citada por M242, sin volver a consultar GitHub. Aclarar que la resolución no acepta ni autoriza retroactivamente ese push.
- 4.2: cerrarla como «no aplica»: no hubo PR ni merge. No afirmar que hubo merge.
- Si marcás las casillas [x] para indicar resolución, aclará en el texto que esas marcas no significan que el PR o el merge se hayan ejecutado.
- 4.4 debe quedar pendiente, sin ejecutar openspec archive.

No edites proposal.md, el ticket, el plan ni otros archivos fuera de los índices de prompts indicados. No hagas stage, commit, push, archive, reset, checkout ni stash. No corras pruebas ni CI. Al terminar, ejecutá solo git diff --check y openspec validate --all --strict, e informá los archivos cambiados y los resultados.
````

## Resultado registrado

- **Estado inicial:** rama `feature/entrega-final-pp`, HEAD
  `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3`, stage vacío, 4.1 y 4.2
  abiertas y los cambios previos sin commit (M540, M558 y otros)
  conservados.
- **Tareas:** 4.1 cerrada como «supersedida; no ejecutada según el
  criterio original» y 4.2 como «no aplica», con casillas marcadas que
  indican resolución, no ejecución. El push directo de M242 sigue
  registrado como no autorizado; la resolución no lo acepta ni lo
  autoriza retroactivamente. El CI 43730010839 sobre `cad6afe` se conserva
  como evidencia citada por M242, sin volver a consultar GitHub.
- **Diseño:** entrada nueva «Resolución de las tareas 4.1 y 4.2
  (03/12/2026, M560)».
- **Validación:** `git diff --check` y `openspec validate --all --strict`.
- **Sin hacer:** el archivo (4.4, pendiente), pruebas, CI, stage, commit
  ni push. La propuesta, el ticket y el plan no se editaron.
