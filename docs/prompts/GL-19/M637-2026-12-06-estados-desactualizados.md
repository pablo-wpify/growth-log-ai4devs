# M637. Estados desactualizados de GL-19

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-19` |
| Tipo | corrección documental |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `3726c72683fb7b50e3d21909c587895bb41eff267f87e396707de4ac16b5ca26` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M637 | 2026-12-06 16:04:13 |

**Numeración:** M637, por posición en la transcripción, con el mismo
procedimiento que M603 a M627 (las notificaciones automáticas de tareas no
se numeran).

## Texto original

````text
Actualizá únicamente los dos estados desactualizados de GL-19:
- En el ticket, reemplazá «todavía no figura en el plan» por el estado vigente: figura en la fila 8 como planificado y sin implementar (tarea 0.5).
- En design.md, actualizá «Open Questions»: GL-19 ya está en el plan (fila 8, tarea 0.5); sigue pendiente la aprobación para implementar (tarea 0.4).
No cambies el plan, otras tareas, el código ni los registros históricos. No hagas stage, commit ni push. Mostrá el diff y git status --short; ejecutá git diff --check y openspec validate --all --strict, sin correr pruebas.
````

## Resultado registrado

- **Ticket:** «todavía no figura en el plan» pasó a la fila 8 como
  planificado y sin implementar (tarea 0.5).
- **Diseño:** «Open Questions» dice que GL-19 ya está en el plan y que
  falta la aprobación para implementar (tarea 0.4).
- **Validación:** `git diff --check` en código 0 y `openspec validate
  --all --strict` en 24 de 24.
