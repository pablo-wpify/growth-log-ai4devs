# M761. Corrección del 422 al aceptar invitaciones (origen nulo)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | corrección e implementación local |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `549ce2660671dc972ed81998ae2b8356f6eb704108c6c2797b5fbc0bef05985c` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M761 | 2026-12-08 16:08:03 |

**Numeración:** M761, por posición en la transcripción, el siguiente
después de M760. M760 («si») confirma el reemplazo de la copia de Descargas, sin
registro propio. La continuación automática de la sesión no es un
mensaje de Pablo y no se numera. Se registra en M768.

## Texto original

````text
Quiero corregir y verificar el fallo de activación de invitaciones de GL-22 antes de que otras personas prueben el flujo.

Primero ubicate en la raíz real del checkout de Growth Log: la carpeta que contiene .git, Gemfile, app/ y openspec/. Si estás en un scratchpad, cambia al checkout existente; no crees ni clones otra copia. Confirma con `pwd` y `git rev-parse --show-toplevel`. Revisa rama, HEAD y `git status --short` antes de editar, y conserva cualquier cambio preexistente.

Contexto del fallo en producción:
- Al enviar el código de invitación en el formulario de `/invitaciones/aceptar`, la aplicación devolvió 422 antes de mostrar el formulario de contraseña.
- Los logs muestran `ActionController::InvalidAuthenticityToken`: Rails rechazó el POST porque recibió `Origin: null` con la protección contra falsificación basada en origen habilitada.
- El rechazo ocurrió en `verify_authenticity_token`, antes de ejecutar `InvitationAcceptancesController#verify`. Por eso el código no debería haberse validado ni consumido.
- No uses ni imprimas el código de invitación, contraseñas, tokens ni secretos.

Investiga el flujo publicado en `d7a0590` y el estado actual del checkout. Reproduce el fallo con una prueba de request o system que envíe `Origin: null`, identifica por qué ese contexto produce el origen nulo y corrige la causa para que el flujo de activación funcione de forma segura.

Requisitos:
- No desactives CSRF globalmente.
- No omitas `verify_authenticity_token` ni aceptes solicitudes sin un token CSRF válido.
- No agregues una excepción amplia para `Origin: null` sin demostrar, con el código y pruebas, que conserva la protección contra solicitudes de otros sitios.
- Agrega una prueba de regresión para el caso que falló y conserva pruebas de código inválido, contraseña inválida y aceptación normal.
- Verifica que el POST de verificación no consuma la invitación; solo debe consumirse al completar correctamente la contraseña.
- No consultes ni modifiques la base de producción, no envíes invitaciones, no cambies variables de Render y no despliegues.

Corre las pruebas afectadas y `bin/ci` si el entorno lo permite; informa exactamente qué corriste y sus resultados. Actualiza la documentación de GL-22 solo si el cambio modifica su comportamiento o sus criterios. No hagas stage, commit ni push. Al final informa archivos modificados, causa raíz, solución, límites de seguridad y estado de Git.
````

## Resultado registrado

- **Causa:** `Referrer-Policy: no-referrer` en las páginas de aceptación
  hace que el navegador envíe `Origin: null` en los POST de sus propios
  formularios, y Rails, con la verificación de origen, los rechaza con
  `InvalidAuthenticityToken` antes de la acción.
- **Solución:** `Referrer-Policy: same-origin`, sin cambios en CSRF.
- **Pruebas:** prueba de navegador con CSRF activo, que falló antes del
  cambio con el 422 de origen `null`, y pruebas de request para origen
  nulo, otro origen, falta de token y verificación sin consumir.
- **Verificación local:** 32 ejemplos afectados en verde,
  `zeitwerk:check` en verde, `bin/bundler-audit update` en código 0,
  `bin/ci` en código 0 (741 ejemplos, 0 fallos) y `openspec validate
  --all --strict` en 25 de 25. Delta, diseño, tareas 1.7 y 2.6 y
  `docs/desarrollo.md` actualizados.
- **Sin hacer:** stage, commit, push, deploy, consultas a la base de producción
  ni envíos.
