# M771. Cierre de GL-22 sin Shell de Render

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | registro de una decisión, actualización documental y archivo (intentado y revertido) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `a8e396d59dd1bdaa774883c67a040aaef5495f17e04a1d143c07663fde44fedd` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M771 | 2026-12-08 18:33:57 |

**Numeración:** M771, por posición en la transcripción. M768 (17:41:11)
pidió registrar M750 a M767; M769 (18:21:43) pidió el stage documental;
M770 (18:33:06) es una copia pegada del informe del asistente sobre ese
stage, sin pedido, y no tiene registro propio. Se registra en el mismo
paso porque el pedido lo indica.

## Texto original

````text
Continuá en el checkout existente de Growth Log. Confirma la raíz con `pwd` y `git rev-parse --show-toplevel`, la rama `feature/entrega-final-pp` y HEAD `a721699`. Conserva el stage actual; no uses `git reset`.

Decisión de Pablo para cerrar GL-22 sin pagar Shell de Render:
- El envío y la activación se probaron de punta a punta en producción con una invitación a `wpify.app`.
- La configuración de dominios `wpify.app,lidr.co` fue informada por Pablo como guardada en Render.
- `lidr.co` no se probó; queda para que lo prueben los usuarios más adelante.
- Los comandos `growth_log:correo:estado` y `growth_log:correo:oauth` no se ejecutaron desde Render por falta de Shell.
- No afirmar que ambos dominios ni esos comandos se probaron en producción.

Actualiza GL-22 y el plan para reflejar este alcance. Cierra solo las tareas que puedan darse por satisfechas con esta evidencia; deja explícito el seguimiento de `lidr.co` fuera de la prueba controlada. Archiva el cambio OpenSpec solo si el procedimiento permite conservar esa limitación y el seguimiento sin declarar pruebas que no ocurrieron. Si no se puede archivar con honestidad, deja el cambio abierto y explica el bloqueo exacto.

Registra esta decisión en `docs/prompts/GL-22/` según la convención del repo: determina número y hora con la transcripción, no los inventes, y actualiza los índices. No incluyas códigos, contraseñas ni secretos.

Luego valida `git diff --check`, `openspec validate --all --strict` y los enlaces locales del registro. No corras pruebas de código, no cambies código ni Render, no envíes invitaciones.

Actualiza el stage agregando solo las rutas documentales previstas, una por una; conserva `.claude/` fuera. Informa el nuevo listado y SHA-256 del diff staged. No hagas commit ni push todavía.
````

## Resultado registrado

- **Decisión registrada:** 3.2 y 3.3 se cierran con alcance reducido.
  - El envío y la activación se probaron de punta a punta en producción
    solo con `wpify.app`.
  - `wpify.app,lidr.co` está guardada en Render, según Pablo.
  - `lidr.co` no se probó y queda en seguimiento, para que lo prueben los
    usuarios.
  - `growth_log:correo:estado` y `growth_log:correo:oauth` no se
    ejecutaron desde Render.
- **Documentos:** tareas y diseño de GL-22 (registro «Cierre sin Shell de
  Render»), ticket y plan de la entrega final.
- **Archivo intentado y revertido:** `openspec archive
  gl-22-correo-produccion -y` aplicó el delta, pero `openspec validate
  --all --strict` falló en la spec principal (23 de 24). Tres requisitos
  MODIFIED superan los 500 caracteres: 514, 742 y 632. Se revirtió a mano:
  se devolvió el cambio a su carpeta y se restauró la spec principal
  desde `a721699`. La validación volvió a 25 de 25. La tarea 4.3 sigue
  abierta, con la propuesta de acortar o dividir esos requisitos, sin
  cambiar su significado, sujeta a la aprobación de Pablo.
- **Sin hacer:** pruebas, cambios de código o de Render, commit, push,
  deploy ni envíos.
