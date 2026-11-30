# M463. Candidato de commit del registro de M458 a M461

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | publicación: preparación del stage |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `614d89ff0c42090d948f1484fd817366c58b7197440ff41b34049cbdadfccb6b` |
| Fecha y hora (UTC) | 2026-11-30 09:35:29 |

## Texto original

````text
Prepará un candidato de commit para registrar M458 a M461 y la evidencia del push/CI de d5e2f1d.

Incluí los cuatro registros nuevos y las actualizaciones de T1.2 en el diseño y tasks archivados. En el plan, ticket, README de GL-04 y prompts.md, prepará versiones staged que partan de HEAD y agreguen solo la evidencia de T1.2; dejá sus cambios de T1.3 sin stage y conserva el árbol de trabajo intacto.

Excluí docs/prompts/revision-ui-entrega-final/README.md, M427, M403, toda la documentación exclusiva de T1.3 y .claude/. No incluyas código ni .env.

Ejecutá openspec validate --all --strict. Después mostrame el diff staged completo, la lista exacta de archivos y git status. No hagas commit, push, amend ni archive; detenete para revisión.
````

## Resultado registrado

- **Stage:** 10 archivos, con 154 líneas agregadas y 3 quitadas.
  - Completos, iguales al árbol: M458 a M461 y el `design.md` y el
    `tasks.md` del cambio archivado.
  - Con la opción B: el plan, el ticket, el índice de GL-04 y
    `prompts.md`, armados desde HEAD (solo T1.2) más los fragmentos de
    M458 a M461. Las versiones completas del árbol no cambiaron.
- **Validación:** `openspec validate --all --strict`, 23 de 23.
- **Exclusiones:** sin T1.3, M403, M427, la revisión de UI ni `.claude/`.
- **Sin hacer:** sin commit, push, amend ni archive.
- Se registró después, con M462 a M476.
