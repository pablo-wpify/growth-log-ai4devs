# M612. Candidato de commit de GL-18

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-18` |
| Tipo | publicación: preparación del stage |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `3dc46d7a5d82bf4217844c7645bb5e5cc459feb34947a2b2eed5e01813d3fc51` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M612 | 2026-12-06 14:02:04 |

**Numeración:** M612, por posición en la transcripción, con el mismo
procedimiento que M540 a M587 (las notificaciones automáticas de tareas no
se numeran).

## Texto original

````text
Prepará el candidato de commit de GL-18, sin commitear ni publicar.

Primero, según CLAUDE.md y el método de numeración vigente, registrá los pedidos de GL-18 que todavía faltan en docs/prompts/, incluidos los de implementación y el veredicto visual. No inventes números, textos literales, fechas ni hashes; si no podés verificarlos, señalalo. Actualizá los índices necesarios.

Después, verificá rama feature/entrega-final-pp y HEAD 96bef4c9eb9f80387aeb16859028a163656b30d9. Prepará un stage selectivo con los cambios de GL-18: código, pruebas, ticket, OpenSpec, plan y registros de pedidos. Excluí .claude/ y cualquier otro cambio ajeno.

No hagas commit, push ni archivo. Mostrame git diff --cached, git diff --cached --name-status, git status --short y el resultado de git diff --cached --check para revisar el candidato.
````

## Resultado registrado

- **Registros:** este archivo y los de M603 a M611, con el índice de
  GL-18 y la fila de `prompts.md`.
- **Stage selectivo:** código, pruebas, ticket, cambio de OpenSpec, plan
  y registros de GL-18, sin `.claude/`.
- **Sin hacer:** commit, push ni archivo.
