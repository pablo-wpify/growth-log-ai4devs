# M450. Diff staged de la propuesta de amend de T1.2 de GL-04

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | publicación: revisión del diff staged, solo lectura |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `ebaa734d8ae40896d5e142538d391acbc0bbd3803a2e95e48aaa91ed1bac7d17` |
| Fecha y hora (UTC) | 2026-11-29 12:38:13 |

## Texto original

````text
No hagas el amend. Mostrame el contenido completo de:

- `git diff --cached --no-ext-diff`
- `git status --short`

No ejecutes comandos que cambien el stage, el árbol de trabajo, HEAD o el remoto. No registres M448. Dejá todo exactamente como está.
````

## Resultado registrado

- **Sin cambios:** se mostraron completos `git diff --cached --no-ext-diff`
  y `git status --short`, con `git --no-optional-locks`. Se registra en
  M453.
- **Contenido del stage:** M447 nuevo, el índice de GL-04 y `prompts.md`.
- **Estado:** HEAD siguió en `d91cd05`, el stage con esos tres archivos y
  el árbol sin cambios.
