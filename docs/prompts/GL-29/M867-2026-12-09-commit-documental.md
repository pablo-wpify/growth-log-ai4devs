# M867. Commit documental de GL-27, GL-28 y GL-29

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-29` |
| Tipo | stage, commit y push |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `392f582762e392e8895be19bbd15d88aaf53e539c5c68f95d2e7c7f7e94f6d02` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M867 | 2026-12-09 18:28:52 |

**Numeración:** M867, por posición en la transcripción, el siguiente
después de M866. Se registra en M868.

## Texto original

````text
Autorización confirmada: preparar, commitear y publicar un único commit documental con los cambios revisados de GL-27, GL-28 y GL-29.

En `/home/pablo/code/ai4devs-entrega-1-pp`, verificá raíz, rama `feature/entrega-final-pp`, HEAD `4ecc443` y stage vacío. Revisá todos los diffs y el estado. El alcance esperado es solo documental: registros e índices, tickets, plan y archivo OpenSpec de GL-29. `.claude/` debe quedar afuera. Si la base o el contenido difieren de lo informado, detenete.

Stageá únicamente las rutas documentales correspondientes, una por una; no uses `git add -A`, directorios ni globs. Mostrá la lista de rutas y el diff staged. Confirmá que no haya código ni `.claude/`, y corré `git diff --cached --check` y `openspec validate --all --strict`.

Si el stage coincide con el alcance informado, creá un solo commit, sin trailers, con un mensaje convencional apropiado. Después verificá SHA, padre, mensaje, archivos incluidos y estado.

Publicá solo ese commit a `pablo-wpify/growth-log-ai4devs`, rama `feature/entrega-final-pp`, sin force y sin usar `origin`. Verificá que la cuenta sea `pablo-wpify` antes del push; al terminar, restaurá `ppeuscovich-collab` y comprobalo con `gh api user`.

No consultes el CI todavía. No hagas deploy ni te conectes a Render.```
````

## Resultado registrado

- **Base:** raíz, rama `feature/entrega-final-pp`, HEAD `4ecc443` y stage
  vacío confirmados; los cambios eran solo los documentales de M865 y
  M866, más `.claude/`, que quedó afuera.
- **Stage:** 20 rutas agregadas una por una, sin `-A`, directorios ni
  globs, que Git muestra como 16 cambios: M861, M863, M865 y M866, los
  README de GL-29 y de mantenimiento de pruebas, `prompts.md`, el plan,
  los tickets de GL-27, GL-28 y GL-29, el cambio de GL-29 movido al
  archivo y la spec nueva `error-logging`. Sin código ni `.claude/`;
  `git diff --cached --check` limpio y `openspec validate --all --strict`
  en 27 de 27.
- **Commit:** `b63cf0480cce4c10e482dacb2f07a6c448e3cf32` («docs(gl-29):
  archivar incremento y registrar publicación de GL-27 y GL-29»), sin
  trailers, sobre `4ecc443`.
- **Publicación:** push fast-forward `4ecc443..b63cf04` a
  `growth-log-publico/feature/entrega-final-pp`, sin force y sin
  `origin`, con `pablo-wpify`; después se restauró `ppeuscovich-collab`.
- **CI:** no se consultó en este paso, a pedido.
