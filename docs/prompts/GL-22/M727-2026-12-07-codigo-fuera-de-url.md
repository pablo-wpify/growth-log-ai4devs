# M727. Código de invitación fuera de la URL (GL-22)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | cambio de diseño e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `0077b5a3df282a126f5db8a77d02bded4b041ecdf1b2fa8dffb0d3d287e15704` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M727 | 2026-12-07 23:21:18 |

**Numeración:** M727, por posición en la transcripción, el siguiente
después de M726. Se registra después de M728: el propio pedido decía «No
edites el plan global ni registres este prompt todavía», y el registro se
autorizó en M729.

## Texto original

````text
Adaptá GL-22 para que el código de invitación no viaje en la URL. El correo debe incluir un enlace a una página de aceptación sin credenciales en la URL y un código de un solo uso que la persona ingrese allí. La página enviará ese código mediante POST en el cuerpo de la solicitud.

Antes de editar:
- Revisá el estado de Git, el diff staged y el diff unstaged. El stage de GL-22 ya contiene cambios: no lo limpies, resetees, reemplaces ni amplíes.
- Tomá el código, las pruebas, el OpenSpec y docs/desarrollo.md como fuente de verdad.
- Conservá cualquier trabajo existente y no toques archivos ajenos a GL-22.

Implementación:
- Conservá las propiedades de seguridad actuales de las invitaciones: destinatario, expiración, uso único, revocación y manejo de errores. No reduzcas la entropía ni la protección contra intentos.
- El token/código nunca debe aparecer en query string, path, fragmento, encabezados URL ni redirecciones. El enlace del correo debe ser genérico; el código se escribe en un formulario y se envía solo en el cuerpo del POST.
- No aceptes ni consumas invitaciones por GET.
- Revisá cómo Rails registra parámetros. Añadí el filtro necesario para que el código no aparezca en logs de aplicación ni en mensajes de error.
- Evitá mostrar códigos, tokens, secretos o valores personales en logs, errores, capturas o salida de comandos.
- No agregues dependencias salvo que sean imprescindibles; justificalas si lo fueran.

Pruebas:
- Escribí pruebas primero para el nuevo flujo.
- Verificá que el enlace no contenga el código en ningún componente de URL; que un POST válido acepte la invitación; y que un código inválido, vencido, revocado o reutilizado no lo haga.
- Verificá que GET no cambie el estado de la invitación y que el código quede filtrado de los parámetros/logs de Rails.
- Mantené las pruebas aisladas: no deben enviar correo ni llamar a Gmail real.
- Ejecutá las pruebas afectadas, zeitwerk:check y bin/ci. Informá por separado fallos intermitentes ajenos a GL-22.

Documentación:
- Actualizá solo los archivos de GL-22 necesarios: OpenSpec, ticket y docs/desarrollo.md.
- Explicá el flujo con código manual y su efecto sobre la exposición en la URL y los logs.
- No cambies el texto aprobado de P-70 ni afirmes que se cumplió su revisión de logs. Dejá claro qué evidencia técnica aporta este cambio y si todavía falta una decisión para que esa alternativa sea aceptada como cumplimiento de P-70.
- No marques tareas de verificación, envío o despliegue como completas sin evidencia.

Límites:
- `delivery_ready` permanece en false.
- No cargues ni cambies variables de Render.
- No envíes invitaciones ni correos.
- No hagas solicitudes de prueba a Render ni despliegues.
- No edites el plan global ni registres este prompt todavía.
- No hagas stage, commit ni push. No toques `.claude/`.

Al terminar, mostrá el diff y `git status --short`, confirmá que el stage anterior sigue intacto y resumí las verificaciones y cualquier bloqueo pendiente.
````

## Resultado registrado

- **Flujo:** el correo trae un enlace genérico a `/invitaciones/aceptar` y
  un código de un solo uso aparte. GET muestra solo el formulario. El
  código viaja en el cuerpo de dos POST como `invitation_code`: uno
  verifica y muestra la cuenta, y el otro (`/invitaciones/activar`)
  acepta. Se quitó PATCH.
- **Código:** 52 caracteres en base32 de Crockford (260 bits, frente a los
  256 anteriores), normalizado al leerlo. Se conservan el destinatario, el
  vencimiento, el uso único, la revocación, el mismo 404 y el límite por
  IP.
- **Logs:** filtro `invitation_code` en los parámetros de Rails.
- **Pruebas primero:** 130 ejemplos y 29 fallos esperados antes de
  implementar. Desvío: la prueba de navegador se escribió después del
  controlador, y se comprobó que falla sin `data-turbo="false"`.
- **Verificación local:**
  - 211 ejemplos afectados en verde;
  - `zeitwerk:check` en verde y `bin/bundler-audit update` en código 0;
  - `bin/ci` en código 0, con 734 ejemplos y 0 fallos;
  - un fallo intermitente ajeno en
    `spec/system/account_invitations_spec.rb[1:1]`, que pasó 3 de 3 veces
    aislado.
- **Documentos:** delta de OpenSpec con cuatro requisitos MODIFIED, D6 en
  el diseño, tareas 1.6, 2.5 y 3.7, ticket (CA8 a CA10) y sección 13 de
  `docs/desarrollo.md`.
- **P-70:** quedó pendiente la decisión de Pablo (tarea 3.8), que se tomó
  en M728.
- **Sin hacer:** cambios en el plan, en `delivery_ready` (sigue en
  `false`) y en Render; envío, despliegue, stage, commit ni push.
