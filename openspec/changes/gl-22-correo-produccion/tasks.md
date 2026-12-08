# Tasks

## 0. Fase documental

- [x] 0.1 Ticket, propuesta, diseño, delta de `account-invitations` y estas tareas. Evidencia: 07/12/2026; adaptados a la API de Gmail con OAuth el mismo día
- [x] 0.2 `openspec validate --all --strict` en verde y registro en el diseño. Evidencia: 07/12/2026, 25 de 25 (diseño, «Registro»)
- [x] 0.3 Decisiones de Pablo. Evidencia: 07/12/2026, primer pedido (SMTP de Google Workspace, host `onrender.com`, sin cambios de DNS, credenciales solo en Render); segundo pedido del mismo día (API de Gmail con OAuth 2.0 y solo `gmail.send`, sin SMTP ni contraseñas; dominios `wpify.app` y `lidr.co`; HTTPS con `RENDER_EXTERNAL_HOSTNAME`)
- [x] 0.4 Aprobación para implementar con el proceso SDD, sin activar `delivery_ready` ni desplegar. Evidencia: 07/12/2026, los dos pedidos de Pablo
- [x] 0.5 Sumar GL-22 al plan de la entrega final, con su autorización. Evidencia: 07/12/2026, fila 10 de la sección 2, punto 13 de la sección 6 e «ID elegidos» de `docs/plan-entrega-final.md` (M724)

## 1. Pruebas primero

- [x] 1.1 Credenciales OAuth y host desde variables, sin valores por defecto; lista de variables faltantes; comprobación del token sin valores. Evidencia: `spec/lib/production_mail_settings_spec.rb`, reescrita para OAuth (sin ejecutar)
- [x] 1.2 Producción arrancada con variables ficticias: envío por `:gmail_api`, enlaces HTTPS con el host de Render y `delivery_ready` en `false`. Evidencia: `spec/config/production_mail_spec.rb`, reescrita para OAuth (sin ejecutar; proceso con `RAILS_ENV=production`, sin base ni red)
- [x] 1.3 Tareas `growth_log:correo:estado` y `growth_log:correo:oauth` sin valores en la salida. Evidencia: `spec/tasks/correo_estado_spec.rb`, reescrita (sin ejecutar)
- [x] 1.4 `GmailApiDelivery`: canje del token, envío con `users.messages.send`, rechazo de permisos distintos de `gmail.send`, sin red si faltan credenciales y errores sin secretos. Evidencia: `spec/lib/gmail_api_delivery_spec.rb`, nueva (sin ejecutar; sin red)
- [x] 1.5 Correr 1.1 a 1.4. Evidencia: 07/12/2026, con autorización de Pablo y tras revisar que las pruebas no envían correos ni contactan Gmail: 20 ejemplos, 0 fallos. Desvío: en la etapa anterior Pablo pidió no ejecutar pruebas, y la implementación OAuth se escribió antes de verlas fallar; ese paso ya no se puede reconstruir y queda registrado en el diseño

- [x] 1.6 Código de invitación fuera de la URL (pedido de Pablo del 07/12/2026): enlace genérico sin el código en ningún componente de la URL; GET sin cambios de estado y con el código en la consulta ignorado; POST válido que acepta; código inválido, vencido, revocado, usado o de un dominio retirado que no acepta, al verificar y al activar; filtro del código en los parámetros y el log de Rails; formato y normalización del código; flujo en el navegador. Evidencia: `spec/requests/invitation_acceptance_spec.rb` (reescrita), `spec/models/invitation_spec.rb`, `spec/requests/account_invitations_spec.rb`, listas de rutas y excepciones, y `spec/system/invitation_acceptance_spec.rb` (nueva); antes de implementar, 130 ejemplos y 29 fallos, todos por rutas, métodos o formato inexistentes. La prueba de navegador se escribió después del código del controlador y se comprobó que falla sin `data-turbo="false"` en el formulario del código

- [x] 1.7 Regresión del origen nulo (08/12/2026): prueba de navegador con CSRF y verificación de origen activos, y pruebas de request con `Origin: null`, otro origen, sin token y con token válido sin consumir la invitación. Evidencia: la prueba de navegador falló antes del cambio con el 422 de origen `null` de Rails

## 2. Implementación

- [x] 2.1 `lib/production_mail_settings.rb`. Evidencia: credenciales OAuth, host de `RENDER_EXTERNAL_HOSTNAME`, faltantes y reportes sin valores; excluido del autoload y requerido de forma explícita
- [x] 2.2 `lib/gmail_api_delivery.rb`. Evidencia: forma de envío `:gmail_api` con `net/http`, solo `gmail.send` y errores saneados; excluida del autoload y requerida de forma explícita
- [x] 2.3 `config/environments/production.rb`. Evidencia: `delivery_method = :gmail_api` y `default_url_options` desde `ProductionMailSettings`; `delivery_ready` en `false` hasta la tarea 4.1
- [x] 2.4 Tareas `growth_log:correo:estado` y `growth_log:correo:oauth`, y variables y procedimiento en `docs/desarrollo.md`
- [x] 2.5 Aceptación con código manual por POST. Evidencia: código de 52 caracteres en base32 de Crockford (260 bits) con normalización; GET solo con el formulario; POST `/invitaciones/aceptar` (verificar) y POST `/invitaciones/activar` (aceptar), sin PATCH; correo con enlace genérico y código en grupos; filtro `invitation_code`; flujo documentado en `docs/desarrollo.md`, sección 13

- [x] 2.6 `Referrer-Policy: same-origin` en las páginas de aceptación, en lugar de `no-referrer`, sin cambios en CSRF. Evidencia: diseño, «Origen nulo en la aceptación»

## 3. Verificación

- [x] 3.1 `bin/rails zeitwerk:check`, `bin/bundler-audit update` y `bin/ci` en código 0. Evidencia: 07/12/2026, `zeitwerk:check` en verde y `bin/bundler-audit update` en código 0; `bin/ci`, primera corrida en código 1 (724 ejemplos, 1 fallo intermitente en `spec/system/people_listing_spec.rb[1:1:6]`, ajeno a GL-22), segunda corrida en código 0 (724 ejemplos, 0 fallos). Antecedente: la versión SMTP pasó `bin/ci` con 716 ejemplos y 0 fallos
- [ ] 3.2 Google Cloud, Workspace y Render (Pablo): proyecto, API de Gmail, consentimiento interno con `gmail.send`, cliente OAuth, token de actualización, aprobación de la administración si hace falta, variables secretas en Render, y `growth_log:correo:estado` y `growth_log:correo:oauth` en código 0. Estado (07/12/2026, informado por Pablo; M725 y M726): las variables OAuth y el remitente están guardados en Render con «Save only». Estado (08/12/2026, informado por Pablo): Render reporta `d1206a4` como Live. **En local** (M744, con los valores ingresados sin eco y `RENDER_EXTERNAL_HOSTNAME` ingresada a mano): `growth_log:correo:estado` terminó en código 0, con todas las variables presentes y ninguna faltante (informado en M746), y `growth_log:correo:oauth` en código 0, con solo `gmail.send` (informado en M745). Las tareas no se ejecutaron desde Render: el plan gratuito no tiene Shell, así que la validación desde el servicio no es posible. El asistente no vio la salida ni tiene acceso a Render
- [ ] 3.3 `GROWTH_LOG_INVITATION_DOMAINS` con `wpify.app,lidr.co` en Render (P-67), revisando el valor completo antes de guardar. Estado (07/12/2026, informado por Pablo; M725 y M726): guardada en Render con «Save only», pendiente de aplicarse en un despliegue posterior y de validarse desde el servicio; no hubo envío ni despliegue. Estado (08/12/2026, informado por Pablo en M746): en la ejecución local de M744, `growth_log:correo:estado` terminó en código 0 con `GROWTH_LOG_INVITATION_DOMAINS` presente, sin faltantes. Sigue sin validarse desde el servicio, que no tiene Shell
- [x] 3.4 Revisión de los logs del proxy de Render (P-70). Cerrada sin revisión, por la alternativa que Pablo aceptó solo para GL-22 (3.8, M728): los logs del proxy de Render no se inspeccionaron. Para GL-22 la condición se cubre con el código manual por POST (1.6 y 2.5) y su evidencia local (3.7). El texto general de P-70 no cambia y sigue rigiendo fuera de GL-22
- [ ] 3.5 Envío controlado a un destinatario de un dominio permitido, con autorización
- [ ] 3.6 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente. Estado (08/12/2026): registrada la activación local de 4.1 («Activación del envío»); falta el envío controlado
- [x] 3.7 Verificación local del código fuera de la URL: pruebas afectadas, `bin/rails zeitwerk:check` y `bin/ci` en código 0. Evidencia: 07/12/2026, 211 ejemplos afectados en verde (con los de GL-22), `zeitwerk:check` en verde, `bin/bundler-audit update` en código 0 y `bin/ci` en código 0 (734 ejemplos, 0 fallos). Un fallo intermitente previo, ajeno, en `spec/system/account_invitations_spec.rb[1:1]`, que pasó 3 de 3 veces aislado
- [x] 3.8 Decisión de Pablo sobre P-70: si acepta el código por POST en lugar del «token en la consulta filtrada» y si eso alcanza como cumplimiento de la revisión de los logs del proxy o si esa revisión sigue siendo necesaria. Evidencia: M728, 07/12/2026 (2026-12-08 00:13 UTC). Pablo acepta, solo para GL-22, el flujo con código manual por POST como alternativa al token en la consulta y a la revisión de los logs del proxy antes del despliegue. No se contrató Pro y los logs no se inspeccionaron. El texto general de P-70 no cambia, y `delivery_ready` sigue en `false`

## 4. Activación y cierre (cada paso con su autorización)

- [ ] 4.1 `delivery_ready` en `true`, commit, push y CI remoto. Estado (08/12/2026): `delivery_ready` en `true` solo en `config/environments/production.rb`, con autorización de Pablo, y `spec/config/production_mail_spec.rb` actualizada; verificación local en el diseño. Faltan stage, commit, push y CI remoto
- [ ] 4.2 Deploy en Render y comprobación
- [ ] 4.3 Archivo del cambio
