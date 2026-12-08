# M742. Despliegue en Render y validación de OAuth

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | despliegue y validación (detenido) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `2ec2c81a288a479bd375444452d0f99543ad7dddc9bc8acd48b782116b068435` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M742 | 2026-12-08 03:44:01 |

**Numeración:** M742, por posición en la transcripción, el siguiente
después de M741. Se registra en M746.

## Texto original

````text
Aplicá en Render el código de GL-22 y validá la configuración OAuth. No envíes correos ni invitaciones.

Primero confirmá que el checkout local sigue en /home/pablo/code/ai4devs-entrega-1-pp con pwd y git rev-parse --show-toplevel, en la rama feature/entrega-final-pp y en el commit d1206a4792586e77485685254bf4f94f0181287d. No modifiques archivos ni Git.

En Render, revisá en modo de solo lectura el servicio growth-log-ai4devs:
- Si ya está desplegado exactamente d1206a4 y las variables guardadas se aplicaron, no hagas otro despliegue; seguí con las validaciones.
- Si no está desplegado ese commit, desplegá solo d1206a4 en ese servicio.
- Si no podés confirmar el servicio, el commit objetivo o que `delivery_ready` permanezca en false, detenete e informá el bloqueo.

Después de que el servicio esté listo, usá su shell para ejecutar:
1. `bin/rails growth_log:correo:estado`
2. `bin/rails growth_log:correo:oauth`

Estas tareas validan la configuración y el acceso OAuth; no ejecutes ninguna tarea de envío. No muestres valores de variables, secretos, tokens ni respuestas completas de Google. Si una validación falla, informá el código y el error sanitizado, y detenete sin cambiar configuración.

Confirmá al final el commit desplegado, que `delivery_ready` sigue en false, los resultados de ambas tareas y que no se envió ningún correo. No cambies variables en Render, no actives invitaciones y no hagas otro despliegue.
````

## Resultado registrado

- **Detenido:** el asistente no tiene acceso a Render (sin conector, CLI
  ni credenciales), así que no pudo confirmar el servicio, el commit
  desplegado ni `delivery_ready`.
- **Sin hacer:** despliegue, tareas de correo, cambios de variables ni
  envíos.
