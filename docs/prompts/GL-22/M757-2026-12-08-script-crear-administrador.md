# M757. Pasos para crear el administrador desde la máquina local

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | preparación de un procedimiento local |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | no literal: el texto es el del mensaje fuente sin las etiquetas de texto pegado, salvo la dirección reservada para la invitación de prueba, reemplazada por «[omitido: dato personal]» |
| Omisiones | la dirección de correo reservada para la invitación de prueba (2 veces), por ser un dato personal |
| SHA-256 del texto | `8a7467bfc3f7507a57af3d20fa34fe25c7d9b954957dd594162c06362577c445` (del texto del mensaje fuente, sin omisiones); del texto registrado: `57b4e7009d7f899138548fb76419a5655039c239d74693b47cfb625c7409b220` |

| Envío | Fecha y hora (UTC) |
|---|---|
| M757 | 2026-12-08 13:11:03 |

**Numeración:** M757, por posición en la transcripción, el siguiente
después de M756. Se registra en M768.

## Texto original

````text
Antes de empezar, ubicate en la raíz del checkout de Growth Log: la carpeta que contiene .git, Gemfile, app/ y openspec/. Si estás en un scratchpad, cambia a la ruta real del repositorio; no crees ni clones otra copia. Confirma con pwd y git rev-parse --show-toplevel que estás en el checkout correcto.

Queremos terminar hoy el envío controlado de GL-22 sin pagar por Shell de Render. El commit d7a0590 está desplegado y delivery_ready está habilitado. La sesión de Martín Demo no tiene acceso a la administración. El correo reservado para la invitación de prueba es [omitido: dato personal]. Tenemos otro correo de wpify.app para usar como administrador.

Revisa el código actual de growth_log:crear_administrador y la documentación de Render del repo. Prepará los pasos exactos para que yo ejecute esa tarea desde mi máquina contra la base externa de Render, sin mostrarte ni pegarte secretos.

Restricciones:
- No te conectes a Render ni a la base de producción.
- No ejecutes la tarea ni crees cuentas.
- No solicites, leas, guardes ni imprimas contraseñas, DATABASE_URL, tokens ni otros secretos.
- No cambies variables ni configuración de Render.
- No hagas cambios de código, stage, commit, push ni deploy.
- No envíes la invitación ni ningún correo.
- No agregues endpoints, tareas web ni mecanismos alternativos para crear administradores.

Entrega:
1. Confirma qué validaciones aplica la tarea y qué ocurre si ya existe un administrador activo.
2. Dame comandos seguros para correrla desde la raíz del repo: que la URL de la base se ingrese directamente en mi terminal, sin quedar en el historial; que la contraseña del administrador se solicite sin eco; y que las variables temporales se limpien al terminar.
3. Usa un email de admin distinto de [omitido: dato personal]. No incluyas el valor de DATABASE_URL ni pidas que te lo comparta.
4. Explica qué revisar en Render respecto de GROWTH_LOG_DEMO_INSTANCE antes de un deploy futuro, sin cambiarlo ahora.
5. Detente después de darme los pasos. No ejecutes acciones en producción.
````

## Resultado registrado

- **Script en el scratchpad (fuera del repositorio):** pide el correo
  del administrador (rechaza la dirección reservada y exige `wpify.app`),
  el nombre y la URL externa de la base sin eco; pide confirmación;
  corre la tarea con `RAILS_ENV=production` y TLS obligatorio; la
  contraseña la pide la tarea, sin eco, y las variables se eliminan al
  terminar. Solo se comprobó su sintaxis con `bash -n`.
- **`GROWTH_LOG_DEMO_INSTANCE`:** se indicó revisarla en el panel antes de
  un deploy futuro, sin cambiarla.
- **Sin hacer:** conexión a Render ni a la base, ejecución de la tarea, cuentas,
  cambios del repositorio, stage, commit, push, deploy ni envíos.
