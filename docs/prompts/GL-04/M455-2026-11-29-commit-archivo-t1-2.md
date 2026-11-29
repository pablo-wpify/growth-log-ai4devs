# M455. Commit local del archivo de T1.2 de GL-04

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | publicación: commit local del archivo, sin push |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | escrito directamente en Claude Code, sin texto pegado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente, incluida la «s» final que falta en «ajeno» |
| Omisiones | ninguna |
| SHA-256 del texto | `795a02e40df4174adf368d782fb902481131d777a2cc8c504a5df5cbaf6e61bf` |
| Fecha y hora (UTC) | 2026-11-29 14:50:01 |

## Texto original

````text
Autorizo el commit local del archivo de T1.2, dejando fuera T1.3 y los cambios ajeno
````

## Resultado registrado

- **Commit local:** «docs: archive GL-04 T1.2», sin push. El SHA queda en
  el historial de Git, porque este registro va dentro del commit.
- **Incluye:**
  - el traslado del cambio a
    `openspec/changes/archive/2026-11-29-gl-04-invitaciones-cuentas`;
  - la spec nueva `account-invitations` y los deltas aplicados a
    `authentication`, `authorization`, `development-sample-data`,
    `people-browsing` y `user-accounts`;
  - los registros M448 a M455.
- **Versiones solo de T1.2, como en M447:** el plan, el ticket, el índice
  de GL-04 y `prompts.md` entran redactados a partir de la versión de
  `5ff4380`, sin tocar el árbol, que conserva las versiones completas con
  T1.3.
- **Fuera del commit:**
  - el cambio `gl-04-administracion-personas-asignaciones`;
  - los registros M429, M430 y M437 a M441;
  - M427 y el índice de la revisión de UI, M403 y `.claude/`.
- No se corrieron pruebas: no cambió código. La validación de OpenSpec es
  la de M454: 23 de 23.
