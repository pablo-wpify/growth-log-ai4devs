# M449. Propuesta de amend del commit de T1.2 de GL-04

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | publicación: propuesta de amend, detenida antes de modificar el commit |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `601a29a5542935068be979f118170e2c31f18da0f86e85edf0f581d02a7fdf06` |
| Fecha y hora (UTC) | 2026-11-28 23:46:50 |

## Texto original

````text
Prepará una propuesta de amend para `d91cd05`, pero detenete antes de modificar el commit.

Incluí M447 y las referencias/índices necesarios para que las menciones a M447 en el plan y el ticket apunten a un registro incluido. Mantené el alcance de T1.2; dejá fuera M440, M441, la documentación exclusiva de T1.3, M403, M427 y `.claude/`. No cambies la fila T1.2 de prompts.md para agregar el estado de T1.3.

No modifiques el árbol de trabajo: prepará el stage con los fragmentos necesarios y mostrame el diff staged completo, la lista de archivos y el estado de Git. No hagas amend, commit, push ni archive. No registres M448 en esta operación.

Esperá mi revisión antes de modificar el commit.
````

## Resultado registrado

- **Sin amend, commit ni push.** Se registra en M453.
- **Stage preparado sin tocar el árbol:**
  - M447, en una versión ajustada: decía que el commit se creó primero
    como `d91cd05` y se corrigió con un amend, sin citar el SHA final, y
    ya no decía que M447 quedaba fuera;
  - la fila de M447 en el índice de GL-04;
  - la fila de T1.2 de `prompts.md`, extendida a M447, sin el estado de
    T1.3.
- El plan y el ticket ya mencionaban M447 y no cambiaron.
