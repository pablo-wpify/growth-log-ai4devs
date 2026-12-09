# M829. Conformidad visual de GL-26

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-26` |
| Tipo | conformidad visual y registro de prompts |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `975d19336b3579751876a59419acadb433b5d2e065d8b088445bd5be0511c34c` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M829 | 2026-12-09 10:20:28 |

**Numeración:** M829, por posición en la transcripción, el siguiente
después de M828. Se registra en el mismo paso, porque es la fuente de la
decisión que el pedido registra.

## Texto original

````text
Actualiza la documentación de GL-26 con la revisión visual de la captura que acabo de compartir.

- Confirma la raíz del repo, rama, HEAD, estado y diffs; conserva cualquier cambio existente.
- Registra la revisión de la captura de /home/pablo/Descargas/gl-26-cuentas.png como conforme a 1280 px. Aclara que no hubo revisión móvil.
- Cierra la tarea 3.2 en OpenSpec con evidencia de esta revisión. Actualiza solo las referencias necesarias en diseño, propuesta, ticket y plan.
- Registra este pedido según la convención: verifica el número, hora, texto fuente y hash contra la transcripción disponible. No inventes datos ni registres informes del asistente como mensajes míos.
- Conserva cualquier pendiente de GL-25, incluido M826/M827; no lo mezcles con GL-26.
- Ejecuta git diff --check, openspec validate --all --strict y las verificaciones de enlaces aplicables.
- Al final informa los archivos modificados y pendientes.

No cambies código ni .claude/. No hagas stage, commit, push ni deploy; no toques Render.
````

## Resultado registrado

- **Conformidad visual:** a la captura del listado de cuentas
  (`/home/pablo/Descargas/gl-26-cuentas.png`), a 1280 px. Tarea 3.2 cerrada; no hubo revisión en móvil.
- **Documentos:** tareas, diseño (registro «Captura y conformidad visual»
  y Open Questions), propuesta y ticket de GL-26; fila 14 y punto 17 del
  plan.
- **Registro:** M829 en GL-26, con su README y la fila de `prompts.md`.
  M826 y M827, de GL-25, siguen pendientes y no se mezclan con GL-26.
- **Sin hacer:** cambios de código, pruebas de código, stage, commit, push
  ni deploy.
