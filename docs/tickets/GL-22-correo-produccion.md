# GL-22. Configuración del correo de invitaciones en producción

> Ticket de la entrega final de Growth Log. GL-22 es el siguiente ID libre
> después de GL-21: no aparece en el repositorio, los cambios de OpenSpec,
> las ramas ni el historial. Figura en la fila 10 del
> [plan de la entrega final](../plan-entrega-final.md) (tarea 0.5, M724).
> Cambio de OpenSpec:
> [`gl-22-correo-produccion`](../../openspec/changes/archive/2026-12-08-gl-22-correo-produccion/proposal.md), archivado.
> **Estado (08/12/2026): envío habilitado y desplegado en producción.**
> La versión OAuth y la aceptación con código manual se publicaron en
> `d1206a4`, y la activación (`delivery_ready` en `true`) en `d7a0590`.
> El arreglo del 422 por `Origin: null` al aceptar se publicó en
> `a721699` (CI remoto en verde, 741 ejemplos y 0 fallos). Según Pablo,
> el primer deploy de `a721699` falló por la tarea demo; tras quitar
> `GROWTH_LOG_DEMO_INSTANCE`, el siguiente terminó con éxito, y una
> persona invitada activó su cuenta e inició sesión.
> **Cierre sin Shell (M771):** Pablo dio por satisfechas las tareas 3.2 y
> 3.3 con alcance reducido.
> - El envío y la activación se probaron de punta a punta en producción
>   con una invitación a `wpify.app`.
> - La configuración `wpify.app,lidr.co` está guardada en Render, según
>   Pablo.
> - **`lidr.co` no se probó:** queda como seguimiento, para que lo
>   prueben los usuarios.
> - `growth_log:correo:estado` y `growth_log:correo:oauth` no se
>   ejecutaron desde Render.
>
> **Archivado (M772):** tres requisitos del delta se acortaron, con el
> detalle pasado a escenarios y el mismo significado, y el cambio se
> archivó con la spec principal actualizada.

## Problema

T1.2 de GL-04 está publicada, pero bloqueada en producción
(`config.x.invitations.delivery_ready = false`) por P-71 y P-70: no hay
proveedor de correo (ADR-8), los enlaces apuntan a `example.com` y no se
revisaron los logs del proxy de Render. Producción no tiene forma de envío
configurada.

## Decisiones de Pablo (07/12/2026)

- **Proveedor (ADR-8):** API de Gmail con OAuth 2.0 y solo el permiso
  `gmail.send`, con una cuenta de Google Workspace de Pablo como
  remitente. La dirección no se escribe en el repositorio: va solo en una
  variable secreta de Render.
- **Sin SMTP ni contraseñas (segunda decisión del 07/12/2026):** la cuenta
  no ofrece contraseñas de aplicación, así que se descartó el SMTP de Gmail
  de la primera decisión. No se usa ni se pide la contraseña normal de
  Google.
- **Dominios destinatarios (P-67):** `wpify.app` y `lidr.co`; el valor
  previsto de `GROWTH_LOG_INVITATION_DOMAINS` es `wpify.app,lidr.co`.
- **Host de los enlaces:** HTTPS con el `RENDER_EXTERNAL_HOSTNAME` que
  Render asigna al servicio.
- **DNS:** no se cambia el DNS del dominio del remitente.
- **Credenciales:** solo como variables secretas de Render; nunca en el
  repositorio ni en la salida de comandos.
- **Código fuera de la URL (pedido del 07/12/2026, después de la versión
  OAuth):** el correo trae un enlace genérico a la página de aceptación y
  un código de un solo uso. La persona lo escribe en la página, que lo
  envía solo en el cuerpo de un POST. GET no acepta ni consume
  invitaciones. Se conservan el destinatario, el vencimiento, el uso
  único, la revocación, los errores, la entropía y el límite de intentos.
- **Alternativa a P-70 solo para GL-22 (M728):** el código manual por
  POST reemplaza, en este cambio, el «token en la consulta filtrada» y la
  revisión de los logs del proxy de Render antes del despliegue.
  - Los logs de Render no se inspeccionaron y no se contrató Pro.
  - Que el proxy no registre el cuerpo es una inferencia, a partir de los
    campos que lista la documentación de Render según Pablo (método,
    estado y URL).
  - El texto general de P-70 no cambia.
- **Orden:** `delivery_ready` no pasaba a `true`, no se enviaban
  invitaciones reales y no se desplegaba hasta verificar el remitente, el
  host, los dominios permitidos (P-67), los logs del proxy (P-70; para
  GL-22, la alternativa de M728) y un envío controlado.
- **Activación (08/12/2026):** Pablo autorizó `delivery_ready` en `true`
  solo en producción, con `growth_log:correo:oauth` en código 0 y solo
  `gmail.send` (ejecutada en local: el plan gratuito de Render no tiene
  Shell) y `d1206a4` Live en Render, según informó. El envío controlado,
  que con el envío bloqueado no se puede hacer, queda como primera
  verificación después de desplegar la activación.

## Alcance

- `lib/gmail_api_delivery.rb`: forma de envío de Action Mailer por la API
  de Gmail, con el canje del token de actualización y la exigencia de que
  el permiso sea solo `gmail.send`.
- `lib/production_mail_settings.rb`: credenciales OAuth y host de los
  enlaces a partir de variables de entorno, y la lista de variables que
  faltan, sin valores.
- `config/environments/production.rb`: envío por la API de Gmail y
  enlaces con el host del servicio por HTTPS; `delivery_ready` en `true`
  desde la activación autorizada (tarea 4.1).
- `lib/tasks/growth_log.rake`: `growth_log:correo:estado`, que informa qué
  variables están presentes o faltan, y `growth_log:correo:oauth`, que
  comprueba el token sin enviar correo; ninguna muestra valores.
- Aceptación con código manual: rutas, controlador y vistas de
  `invitation_acceptances`, el modelo `Invitation` (formato y
  normalización del código), `InvitationAcceptance`, el correo y el filtro
  de parámetros de Rails.
- Pruebas, y en `docs/desarrollo.md` las variables, el procedimiento en
  Google Cloud, Workspace y Render, y el flujo con código manual.

## Exclusiones

- Enviar correos reales, cambiar variables en Render y desplegar sin su
  autorización. Activar `delivery_ready` quedó excluido hasta la
  autorización del 08/12/2026.
- Cambios de DNS o de otras pantallas, y cambios de la lógica de
  invitaciones fuera de la aceptación con código (invitar, reenviar,
  corregir el correo y los dominios no cambian).
- Cambiar el texto aprobado de P-70 o dar por cumplida su revisión de los
  logs del proxy.
- Guardar credenciales o la dirección del remitente en el repositorio.
- Cuentas de servicio con delegación de todo el dominio: darían permiso
  para enviar como cualquier cuenta del dominio, más que el mínimo.

## Criterios de aceptación

- **CA1.** En producción, el correo sale por la API de Gmail con OAuth 2.0,
  configurado solo con variables de entorno; sin credenciales no hay
  valores por defecto que las reemplacen, y no se usa SMTP ni contraseña.
- **CA2.** El envío exige que el token tenga solo el permiso `gmail.send`;
  con otro permiso, o sin ese, falla sin enviar.
- **CA3.** Los errores del envío informan el paso, el código HTTP y el
  código de error de Google, nunca tokens, secretos ni el cuerpo de la
  respuesta.
- **CA4.** Los enlaces usan HTTPS y el `RENDER_EXTERNAL_HOSTNAME` del
  servicio; sin host, no se generan enlaces con un host de ejemplo.
- **CA5.** `growth_log:correo:estado` y `growth_log:correo:oauth` nunca
  imprimen valores.
- **CA6.** `delivery_ready` pasa a `true` en producción solo con la
  autorización de Pablo (08/12/2026), y el envío controlado no se da por
  hecho sin su evidencia.
- **CA7.** `bin/ci` en código 0 y `openspec validate --all --strict` en
  verde.
- **CA8.** Ninguna URL del correo lleva el código en la ruta, la consulta,
  el fragmento ni los datos de usuario; el correo trae el código aparte.
- **CA9.** GET de la página de aceptación no cambia ninguna invitación,
  aunque la consulta traiga un código; solo un POST con el código en el
  cuerpo verifica o acepta, y un código inválido, vencido, revocado o
  usado responde el mismo 404 sin aceptar.
- **CA10.** El código aparece como `[FILTERED]` en los parámetros y el log
  de Rails, y no aparece en redirecciones ni mensajes de error.
