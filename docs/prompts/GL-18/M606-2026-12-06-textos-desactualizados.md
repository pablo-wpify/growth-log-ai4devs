# M606. Textos desactualizados y dependencias de GL-18

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-18` |
| Tipo | corrección documental |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `6689381a1fc71cdb0864ca93efee08189ca308240cef1ef4f5adb17158863c61` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M606 | 2026-12-06 13:05:42 |

**Numeración:** M606, por posición en la transcripción, con el mismo
procedimiento que M540 a M587 (las notificaciones automáticas de tareas no
se numeran).

## Texto original

````text
Actualizá solo los textos de GL-18 que quedaron desactualizados tras completar la tarea 0.5:
- En el ticket, reemplazá «todavía no figura en el plan».
- En design.md, cerrá la pregunta abierta que dice que falta sumar GL-18 al plan.
- En docs/plan-entrega-final.md, verificá la discrepancia entre las dependencias de la fila 7 y las del punto 10. Revisá si GL-03 y GL-05 son dependencias reales o antecedentes; ajustá ambos textos para que coincidan, sin inventar dependencias.
Conservá el estado «planificado, sin implementar» y que la tarea 0.4 aún requiere aprobación. No cambies código, la tarea 0.2 ni otras tareas; no hagas stage, commit ni push. Mostrame el diff y git status --short, y ejecutá git diff --check y openspec validate --all --strict.
````

## Resultado registrado

- **Ticket:** la cabecera ya no dice que GL-18 no figura en el plan.
- **Diseño:** «Open Questions» cerrada.
- **Plan:** la fila 7 y el punto 10 coinciden: la única dependencia es
  T1.3 de GL-04 (en el Anexo G, T7.1 depende solo de T1.3); GL-03 y GL-05
  son antecedentes, no dependencias.
- **Validación:** `git diff --check` en código 0 y `openspec validate
  --all --strict` en 24 de 24.
