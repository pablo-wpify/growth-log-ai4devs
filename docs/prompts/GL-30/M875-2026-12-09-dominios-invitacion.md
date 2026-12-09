# M875. Agregar `auntap.com` y `gmail.com` a los dominios de invitación

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-30` |
| Tipo | consulta antes de editar |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `dc103b7872642adbcb089f6b7201645d3b79cdaea5006c73c5b6ba1abb317983` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M875 | 2026-12-09 19:13:52 |

**Numeración:** M875, por posición en la transcripción, el siguiente
después de M874. Se registra en M876.

## Texto original

````text
En el checkout de Growth Log, agregá auntap.com y gmail.com a los dominios permitidos para invitaciones.

Primero confirmá raíz, rama, HEAD, estado y diffs; revisá las instrucciones del repo y cómo se valida hoy el dominio. Conservá todo lo existente. Agregá pruebas para ambos dominios y mantené el rechazo de dominios no permitidos. Actualizá la documentación y el plan solo en lo necesario, siguiendo SDD y el precedente del repo. Si requiere un nuevo GL, elegí uno libre después de comprobarlo.

Corré las pruebas afectadas, bin/ci y las validaciones OpenSpec aplicables. Dejá todo sin stage, commit, push ni deploy. No te conectes a Render ni toques .claude/.
````

## Resultado registrado

- **Sin cambios:** el asistente confirmó la base (`c48861e`) y revisó la
  validación: la lista sale de `GROWTH_LOG_INVITATION_DOMAINS` y los dos
  dominios ya pasan el formato, así que habilitarlos en producción es
  cambiar esa variable en Render.
- **Conflicto señalado antes de editar:** P-67 permitía «Solo dominios
  corporativos» y `gmail.com` es un proveedor público. El asistente
  propuso P-114, GL-30 con delta de OpenSpec, pruebas y el valor previsto
  para producción, y preguntó en una sola consulta. Pablo lo aprobó en
  M876.
