# M756. Acceso de administrador en producción sin Shell

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | investigación de solo lectura |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | no literal: el texto es el del mensaje fuente sin las etiquetas de texto pegado, salvo la dirección reservada para la invitación de prueba, reemplazada por «[omitido: dato personal]» |
| Omisiones | la dirección de correo reservada para la invitación de prueba (1 vez), por ser un dato personal |
| SHA-256 del texto | `30c112b0e50d8bd60a04ddd2557941e394a109f46e5ac048999349991f4e2774` (del texto del mensaje fuente, sin omisiones); del texto registrado: `31f325059bf12a902a23301e1bccf4cf2c0dfd65274923f548bfc49a1c432667` |

| Envío | Fecha y hora (UTC) |
|---|---|
| M756 | 2026-12-08 13:07:00 |

**Numeración:** M756, por posición en la transcripción, el siguiente
después de M755. Se registra en M768.

## Texto original

````text
Antes de empezar, ubicate en la raíz del checkout de Growth Log: la carpeta que contiene .git, Gemfile, app/ y openspec/. Si estás en un scratchpad, cambia a la ruta real del repositorio; no crees ni clones otra copia. Confirma con pwd y git rev-parse --show-toplevel que estás en el checkout correcto.

Necesitamos terminar hoy el envío controlado de GL-22. El deploy d7a0590 está Live en Render y delivery_ready quedó habilitado. La sesión disponible es Martín Demo, que solo ve Personas; necesitamos una cuenta administradora para crear una invitación a [omitido: dato personal].

Investiga el procedimiento más seguro para obtener acceso de administrador en la instancia de producción, considerando que el plan gratuito de Render no ofrece Shell. Revisa las instrucciones locales (CLAUDE.md y documentación relevante) y el código de growth_log:crear_administrador.

Límites:
- No leas, imprimas, solicites ni guardes contraseñas, tokens, secretos ni valores de variables.
- No envíes correos ni invitaciones.
- No cambies código, base de datos, variables de Render, plan de Render ni configuración de seguridad.
- No agregues una ruta temporal, tarea web, backdoor ni mecanismo que permita crear administradores desde una solicitud HTTP.
- No hagas stage, commit, push ni deploy.
- No asumas que existe una cuenta administradora ni que Lucía o Martín tienen ese rol.

Devuélveme:
1. Qué permite hacer el código actual para crear el primer administrador y qué protecciones tiene.
2. Si hay evidencia verificable de que ya existe un administrador en producción; distingue lo que pudiste comprobar de lo que no.
3. El camino operativo seguro para crear o recuperar acceso sin Shell, incluyendo si requiere una función de pago y qué aprobación haría falta.
4. El siguiente paso concreto más rápido. Detente antes de cualquier cambio o acción en producción.
````

## Resultado registrado

- **Código revisado:** `growth_log:crear_administrador` con
  `InitialAdministratorCommand` e `InitialAdministrator`: contraseña
  pedida sin eco, nunca desde argumentos ni variables; se niega si ya hay
  un administrador activo, con un bloqueo de PostgreSQL.
- **Evidencia:** sin acceso a Render ni a la base, no se pudo comprobar
  si existía un administrador en producción.
- **Caminos:** Shell de Render, de pago y temporal, o la tarea ejecutada
  por Pablo desde su máquina contra la URL externa de la base.
- **Riesgo señalado:** con `GROWTH_LOG_DEMO_INSTANCE` en el panel, una
  cuenta fuera del conjunto demo hace fallar los builds siguientes,
  porque la tarea demo se niega.
- **Sin hacer:** cambios de código, base, variables o plan de Render, stage,
  commit, push, deploy ni envíos.
