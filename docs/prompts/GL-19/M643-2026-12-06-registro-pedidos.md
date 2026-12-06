# M643. Registro de los pedidos de GL-19

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-19` |
| Tipo | registro de prompts |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `4e15aebad12c1dda04bc0b92545d2962961c7c70b2795285f6640c4315b5cd70` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M643 | 2026-12-06 16:53:54 |

**Numeración:** M643, por posición en la transcripción, con el mismo
procedimiento que M603 a M627 (las notificaciones automáticas de tareas no
se numeran).

## Texto original

````text
Autorizo registrar los pedidos de GL-19 pendientes desde M633 en docs/prompts/GL-19/ y actualizar sus índices según la convención existente.

Determiná la numeración por posición en la transcripción; no la supongas. Conservá literalmente cada pedido y verificá su SHA-256. No inventes autorías, horas ni contenido, y dejá constancia de cualquier límite de evidencia. No registres informes de estado como si fueran pedidos ni alteres registros históricos.

No toques código, tareas, el plan ni otros cambios. No hagas stage, commit, push ni archivo. Mostrame los archivos e índices modificados, las verificaciones y el estado de Git.
````

## Resultado registrado

- **Registro:** M632 a M643 en `docs/prompts/GL-19/`, con su índice y la
  fila de GL-19 en `prompts.md`. La numeración salió de la posición en la
  transcripción: la propuesta de GL-19 es M632, no M633 como se había
  informado antes en la conversación, y se registró con las demás.
- **Sin hacer:** código, tareas, plan, otros cambios, stage, commit, push
  ni archivo.
