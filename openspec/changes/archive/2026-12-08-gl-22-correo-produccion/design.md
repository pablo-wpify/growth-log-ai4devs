# Design

> **Implementado y publicado en `d1206a4`; activación del envío preparada
> en local (08/12/2026), sin commit.** Fuente:
> `docs/tickets/GL-22-correo-produccion.md`.

## Context

| Fuente | Qué aporta |
|---|---|
| ADR-8 | correo transaccional, requisito del MVP; el proveedor estaba abierto |
| P-67 | solo dominios configurados; sin dominios no se invita; revisar el valor completo antes de guardarlo en Render |
| P-70 | token en la consulta filtrada; revisar los logs del proxy de Render antes de desplegar |
| P-71 | `deliver_now`; si el envío falla, la invitación se revoca y se informa el error; T1.2 no se publica en producción sin el correo configurado y verificado |
| Decisiones de Pablo (07/12/2026) | API de Gmail con OAuth 2.0 y solo `gmail.send` (la cuenta no ofrece contraseñas de aplicación); dominios `wpify.app` y `lidr.co`; HTTPS con `RENDER_EXTERNAL_HOSTNAME`; sin cambios de DNS; credenciales solo en Render; `delivery_ready` en `false` hasta su activación, autorizada el 08/12/2026 (D4) |

## Decisions

### D1. API de Gmail con OAuth 2.0 y solo `gmail.send`

Reemplaza la primera versión de D1 (SMTP de Google Workspace con
contraseña de aplicación), descartada porque la cuenta no ofrece
contraseñas de aplicación. No se usa SMTP ni la contraseña de la cuenta.

- **Forma de envío:** `GmailApiDelivery`, registrada en Action Mailer como
  `:gmail_api`. En cada envío canjea el token de actualización por uno de
  acceso (`https://oauth2.googleapis.com/token`) y manda el mensaje que
  arma Action Mailer, codificado en base64url, a
  `users.messages.send` (`/gmail/v1/users/me/messages/send`).
- **Permiso mínimo:** el canje devuelve los permisos del token; si no son
  exactamente `https://www.googleapis.com/auth/gmail.send`, no se envía.
  Así un token con más permisos no llega a usarse.
- **Variables, sin valores por defecto:**
  `GROWTH_LOG_GMAIL_CLIENT_ID`, `GROWTH_LOG_GMAIL_CLIENT_SECRET` y
  `GROWTH_LOG_GMAIL_REFRESH_TOKEN`. El remitente sigue en
  `GROWTH_LOG_MAIL_FROM` y tiene que ser la cuenta que autorizó el token o
  un alias suyo de «Enviar como»; si no, Gmail reemplaza el remitente.
- **Errores:** informan el paso (token o envío), el código HTTP y el código
  de error de Google (`invalid_grant`, `PERMISSION_DENIED`…), nunca tokens,
  secretos ni el cuerpo de la respuesta. Sin reintentos: el error llega a
  `AccountInvitations`, que revoca la invitación y lo informa (P-71), y su
  log registra solo la clase del error.
- **Sin gemas nuevas:** `net/http` de la biblioteca estándar, con tiempos
  de espera de 5 s para conectar y 10 s para leer.

**Alternativa descartada:** una cuenta de servicio con delegación de todo
el dominio. Pide que la administración de Workspace autorice el permiso
para el cliente y permite enviar como cualquier cuenta del dominio: más que
el mínimo.

### D2. Host de los enlaces

`RENDER_EXTERNAL_HOSTNAME`, que Render define en cada servicio web con su
host `onrender.com`. Los enlaces van por HTTPS. Se quitó la variable
`GROWTH_LOG_APP_HOST` de la primera versión, porque la decisión es usar el
host de Render. Sin host no se define uno de ejemplo: generar el enlace
falla, y el envío no sale: la invitación se revoca y se informa el error
(P-71).

### D3. Estado sin valores

- `growth_log:correo:estado` lista las seis variables requeridas
  (remitente, las tres de OAuth, dominios y host) como «presente» o
  «falta». No imprime valores, ni siquiera parciales.
- `growth_log:correo:oauth` canjea el token y confirma que el permiso es
  solo `gmail.send`, sin enviar correo. Imprime solo el resultado o el
  error saneado de D1. Hace un pedido a Google: no se corre en el CI. El
  plan gratuito de Render no tiene Shell, así que se corrió en local con
  las credenciales ingresadas sin eco (D4).

### D4. Activación del envío (08/12/2026)

Primero `delivery_ready` siguió en `false` en producción, con la
habilitación como paso aparte. El 08/12/2026 Pablo autorizó pasarlo a
`true` solo en producción (tarea 4.1), con esta base:

- **Variables:** `growth_log:correo:estado` terminó en código 0, con
  todas las variables presentes y ninguna faltante, ejecutada en local
  (M744) con `RENDER_EXTERNAL_HOSTNAME` ingresada a mano, según informó
  Pablo en M746. El asistente no vio esa salida.
- **OAuth:** `growth_log:correo:oauth` terminó en código 0, con solo
  `gmail.send`, en la misma ejecución local con las credenciales nuevas,
  según informó Pablo en M745. El asistente no vio esa salida.
- **Render:** según Pablo, reporta `d1206a4` como Live. Las tareas no se
  ejecutaron desde el servicio: el plan gratuito no tiene Shell.
- **Logs del proxy (P-70):** cubiertos solo para GL-22 por la alternativa
  de D7 (M728), sin inspeccionarlos.

**Desvío respecto del orden original:** el envío controlado (3.5) se
pensaba antes de activar, pero en producción no se puede enviar con
`delivery_ready` en `false`. Queda como la primera verificación después de
desplegar la activación, y sigue pendiente hasta que se haga y se registre
su evidencia. Se hizo después del despliegue (ver «Despliegue y prueba en
producción»).

### D5. Obtención de las credenciales

El procedimiento completo está en `docs/desarrollo.md` («Correo de
producción: Google Cloud, Workspace y Render»). Lo hace Pablo; el
repositorio no ve ningún valor.

- **Google Cloud:** proyecto dentro de la organización de Workspace del
  dominio remitente, API de Gmail habilitada, pantalla de consentimiento de
  tipo **Interno** con solo el permiso `gmail.send`, y un cliente OAuth de
  tipo «Aplicación web».
  - «Interno» limita la autorización a cuentas de la organización, evita la
    verificación de Google y evita que el token venza a los 7 días, como
    pasa con una app externa en modo de prueba.
- **Token de actualización:** OAuth 2.0 Playground con las credenciales
  propias del cliente, solo el permiso `gmail.send` y la cuenta remitente.
  Es la opción sin código ni herramientas locales (no hay `gcloud`
  instalado); el token pasa directo de esa página a Render.
- **Administración de Workspace:** si los controles de API restringen las
  apps no configuradas o los servicios de Google, una cuenta
  administradora marca el cliente como de confianza o habilita la
  confianza en las apps internas; la API de Gmail tiene que estar
  habilitada para la unidad organizativa de la cuenta.
- **Vida del token:** se revoca si la cuenta cambia la contraseña, si se
  quita el acceso de la app o tras seis meses sin uso.

### D6. Código de invitación fuera de la URL

Pedido de Pablo del 07/12/2026, después de la versión OAuth. El token
viajaba en la consulta de un enlace GET (`?token=`), como fija P-70, y el
log de Rails lo escribía filtrado. Ahora el correo trae un enlace genérico
y un código de un solo uso, y el código viaja solo en el cuerpo de un POST.

- **Flujo:**
  1. GET `/invitaciones/aceptar` muestra solo el formulario del código. No
     busca, no acepta ni consume invitaciones, e ignora la consulta.
  2. POST `/invitaciones/aceptar` (`verify`) recibe el código en el cuerpo
     y muestra la cuenta y el formulario de contraseña, sin usar la
     invitación.
  3. POST `/invitaciones/activar` (`create`) recibe el código y la
     contraseña, y acepta.
  4. La redirección al inicio de sesión no lleva el código. Se quitó PATCH.
- **Código:** 52 caracteres en base32 de Crockford, 260 bits, frente a los
  256 del `urlsafe_base64(32)` anterior. Se eligió por el ingreso manual:
  sin mayúsculas que distinguir y sin letras confundibles. Se muestra en
  13 grupos de 4; al leerlo se quitan los guiones y espacios, se pasa a
  minúsculas y se mapean «o» a 0 e «i» y «l» a 1. Un valor que no tiene la
  forma de un código no consulta la base. La base guarda el SHA-256 en
  `token_digest`, sin migración.
- **Se conservan:**
  - el destinatario: solo la cuenta invitada, sin cambiar su correo;
  - el vencimiento a las 72 horas, el uso único con la actualización
    condicionada y la revocación;
  - el mismo 404 para toda causa;
  - el límite de 10 pedidos por IP cada 3 minutos, ahora sobre GET y los
    dos POST;
  - `no-store`. `no-referrer` pasó a `same-origin` (ver «Origen nulo en
    la aceptación»);
  - el silencio del registro de Action Mailer al enviar.
- **Logs:** `invitation_code` se agrega a `filter_parameters`; `:token` no
  lo cubre por su nombre. El filtro también rige para los parámetros de
  las páginas de error de Rails.
- **Turbo:** el formulario del código lleva `data-turbo="false"`, porque
  Turbo no muestra una respuesta 200 a un formulario. La prueba de
  navegador falla sin ese atributo.
- **Sin dependencias nuevas:** `SecureRandom.alphanumeric` con `chars:` es
  de la biblioteca estándar.

**Exposición:** el código ya no está en ninguna URL. No queda en el
historial del navegador, en el `Referer`, en las redirecciones ni en la
línea de pedido que registra un proxy. Sigue en el cuerpo del correo, en
el cuerpo de los POST y en el campo oculto del formulario de contraseña,
servido con `no-store`.

**Relación con P-70:** este cambio no modifica el texto aprobado de P-70
ni cumple su revisión de los logs del proxy de Render.

- **Evidencia técnica que aporta:** pruebas que comprueban que el código
  no está en ningún componente de las URL del correo, en la ruta de la
  aceptación ni en la redirección, y que el log de Rails lo muestra
  filtrado.
- **Lo que no prueba:** qué registra el proxy de Render. No se comprobó
  que no guarde cuerpos ni encabezados de los pedidos; la evidencia es
  local.
- **Decisión de Pablo (M728, tarea 3.8):** la acepta como alternativa
  solo para GL-22. El detalle está en D7.

### D7. Alternativa a P-70 aceptada para GL-22 (M728)

**Decisión:** Pablo acepta el flujo con código manual por POST (D6) como
alternativa para este cambio. Reemplaza, solo en GL-22, dos condiciones de
P-70: el «token en la consulta filtrada» y la revisión de los logs del
proxy de Render antes del despliegue.

- **Alcance:**
  - vale solo para GL-22;
  - el texto general aprobado de P-70, en
    `docs/plan-entrega-final.md`, no cambia y sigue rigiendo fuera de este
    cambio;
  - la tarea 3.4 se cierra por esta alternativa, sin revisión.
- **Evidencia local (D6, tareas 1.6, 2.5 y 3.7):**
  - el correo trae un enlace genérico y el código aparte;
  - el código viaja solo en el cuerpo de un POST, como `invitation_code`;
  - las pruebas comprueban que no aparece en ningún componente de las URL
    del correo, en la ruta de la aceptación ni en la redirección, y que
    Rails lo filtra de sus parámetros y logs;
  - `bin/ci` en código 0, con 734 ejemplos y 0 fallos.
- **Limitación: los logs reales de Render no se inspeccionaron.**
  - No se contrató Pro.
  - Según lo que indicó Pablo en M728, la documentación de Render enumera
    el método, el estado y la URL entre los campos de esos registros. No
    lo comprobó el asistente.
  - Que el proxy no registre el cuerpo del POST, y por lo tanto tampoco
    el código, es una inferencia a partir de esa lista, no algo
    verificado. Este registro no afirma que Render garantice que nunca
    registra el cuerpo.
- **Sin cambios:** `delivery_ready` sigue en `false`. Siguen abiertos la
  aplicación y validación de las variables desde Render (3.2 y 3.3) y el
  envío controlado (3.5). No hubo envío ni despliegue.

## Risks / Trade-offs

- El dominio del remitente tiene SPF con Google y MX de Google, pero no
  publica DKIM con el selector `google` ni DMARC (consulta de DNS pública
  del 07/12/2026). La API de Gmail envía desde los servidores de Google, así
  que SPF alcanza para el volumen de la demo; sin DKIM ni DMARC, el correo
  hacia `lidr.co` puede terminar en spam. Corregirlo requiere cambiar el
  DNS, fuera de alcance.
- Un pedido a Google por cada invitación para el token de acceso: con el
  volumen de la demo no justifica guardar tokens en caché.
- Si la administración de Workspace bloquea el cliente, el paso del token
  falla y no se puede seguir sin esa cuenta administradora.
- El código tiene 52 caracteres: escribirlo a mano es largo. Se espera que
  se copie del correo; la normalización tolera guiones, espacios,
  mayúsculas y letras confundibles, y un error permite reintentarlo dentro
  del límite por IP.
- Verificar el código muestra la cuenta sin usar la invitación: confirma
  si un código es válido, como antes lo hacía el enlace. El límite por IP
  y los 260 bits lo protegen.

## Open Questions

- Si Pablo administra el Workspace del dominio o hace falta otra cuenta
  administradora para los controles de API (D5).
- ~~Revisión de los logs del proxy de Render (P-70), y si el código fuera
  de la URL (D6) se acepta en lugar del token en la consulta y alcanza
  como su cumplimiento (tarea 3.8).~~ Resuelta para GL-22 en M728 (D7):
  se acepta como alternativa, sin inspeccionar los logs.
- Si la demo de Render cuenta como «producción» a efectos de P-71. Sigue
  abierta al archivar; se sigue en el plan de la entrega final.
- ~~Si `growth_log:correo:estado` también terminó en código 0 en local con
  los valores de Render (tareas 3.2 y 3.3).~~ Resuelta en M746: según
  Pablo, código 0, con todas las variables presentes y ninguna faltante,
  en la ejecución local de M744 con `RENDER_EXTERNAL_HOSTNAME` ingresada a
  mano. No se ejecutó desde Render.

## Registro

### Registro de la implementación (07/12/2026, local, sin commit)

- **Documentos:** ticket, propuesta, diseño, tareas y delta de
  `account-invitations` (cuatro requisitos `ADDED`).
  `openspec validate --all --strict`: 25 de 25.
- **DNS del dominio del remitente** (consulta pública, sin cambios): SPF
  `include:_spf.google.com` y MX de Google; sin DKIM con el selector
  `google` ni DMARC.
- **Pruebas primero:** 12 ejemplos nuevos. Fallaron por la razón esperada:
  el módulo no existía y producción usaba `host: "example.com"` sin SMTP.
- **Implementación:** `lib/production_mail_settings.rb` (excluido del
  autoload y requerido desde `production.rb`), `production.rb` con SMTP y
  host desde variables, tarea `growth_log:correo:estado` y variables en
  `docs/desarrollo.md`. `delivery_ready` sigue en `false`.
- **Gate:** `bin/bundler-audit update` en código 0 y `bin/ci` en código 0,
  con 716 ejemplos y 0 fallos.
- **Privacidad:** la dirección del remitente y las credenciales no están en
  el repositorio; van solo como variables secretas de Render.

### Cambio a la API de Gmail con OAuth (07/12/2026, local, sin commit)

- **Motivo:** la cuenta no ofrece contraseñas de aplicación. Pablo pidió
  la API de Gmail con OAuth 2.0 y el permiso `gmail.send`, sin SMTP ni la
  contraseña normal de Google. También confirmó los dominios de P-67
  (`wpify.app` y `lidr.co`) y el host de `RENDER_EXTERNAL_HOSTNAME`.
- **Cambios:** `lib/gmail_api_delivery.rb` (nuevo, excluido del autoload y
  requerido desde `production.rb`); `ProductionMailSettings` con las
  credenciales OAuth en lugar del SMTP, sin `GROWTH_LOG_APP_HOST` y con
  `oauth_report`; `production.rb` con `delivery_method = :gmail_api`; tarea
  `growth_log:correo:oauth`; variables y procedimiento en
  `docs/desarrollo.md`. `delivery_ready` sigue en `false`.
- **Pruebas:** se reescribieron `spec/lib/production_mail_settings_spec.rb`,
  `spec/config/production_mail_spec.rb` y `spec/tasks/correo_estado_spec.rb`
  y se agregó `spec/lib/gmail_api_delivery_spec.rb`, sin red. **No se
  ejecutaron**, por pedido de Pablo para esta etapa: solo se comprobó la
  sintaxis con `ruby -c`. Verlas fallar antes de implementar no se hizo:
  la versión SMTP ya está reemplazada, así que ese paso no se puede
  reconstruir y se registra como desvío.
- **Sin cambios externos:** no se tocaron variables de Render, no se envió
  correo, no se desplegó y no se cambió el DNS.

### Verificación local de la versión OAuth (07/12/2026, sin commit)

Con autorización de Pablo (tareas 1.5 y 3.1):

- **Aislamiento revisado antes de correr:** ninguna prueba de GL-22 envía
  correos ni contacta Gmail. La red de `GmailApiDelivery` pasa solo por
  `perform`, que cada caso reemplaza por respuestas ficticias, y sin
  credenciales se comprueba que no se llame; `oauth_report` se prueba con
  un `instance_double`; la prueba de tareas no invoca
  `growth_log:correo:oauth`; la de producción arranca un proceso con
  valores ficticios, sin las variables OAuth heredadas, y solo lee la
  configuración. El resto de la suite usa `delivery_method = :test`.
- **Pruebas de GL-22** (`spec/lib/gmail_api_delivery_spec.rb`,
  `spec/lib/production_mail_settings_spec.rb`,
  `spec/config/production_mail_spec.rb` y
  `spec/tasks/correo_estado_spec.rb`): 20 ejemplos, 0 fallos.
- **`bin/rails zeitwerk:check`:** en verde («All is good!»).
- **`bin/bundler-audit update`:** código 0.
- **`bin/ci`, primera corrida:** código 1, con 724 ejemplos y 1 fallo en
  `spec/system/people_listing_spec.rb[1:1:6]` (GL-14), ajeno a GL-22. Se
  cortó al iniciar sesión con el `<<ERROR>>` de Selenium ya visto en
  GL-20. Corrido aislado pasó 10 de 10 veces, y su archivo completo dio 27
  ejemplos y 0 fallos; GL-22 no toca `spec/system` ni `app`. Es una falla
  intermitente fuera de alcance, sin corregir.
- **`bin/ci`, segunda corrida:** código 0, con 724 ejemplos y 0 fallos.
- **Sin cambios externos:** no se cargaron credenciales, no se envió
  correo, no se desplegó y `delivery_ready` sigue en `false`.
- **Pendiente (no se puede avanzar sin Pablo):**
  - proyecto, consentimiento interno y cliente OAuth en Google Cloud, y la
    aprobación de la administración de Workspace si los controles de API lo
    piden (3.2);
  - token de actualización y variables secretas en Render (3.2);
  - `GROWTH_LOG_INVITATION_DOMAINS` con `wpify.app,lidr.co` en Render (3.3);
  - revisión de los logs del proxy de Render, P-70 (3.4);
  - envío controlado (3.5), y después la activación, el deploy y el
    archivo, cada paso con su autorización.

### Estado de Render (07/12/2026, informado por Pablo, sin commit)

- **Guardado con «Save only»** (M725 y M726): las variables OAuth
  (`GROWTH_LOG_GMAIL_CLIENT_ID`, `GROWTH_LOG_GMAIL_CLIENT_SECRET` y
  `GROWTH_LOG_GMAIL_REFRESH_TOKEN`), el remitente (`GROWTH_LOG_MAIL_FROM`)
  y los dominios de P-67 (`GROWTH_LOG_INVITATION_DOMAINS`). El repositorio
  no registra ningún valor.
- **Sin aplicar ni validar:** las variables se aplican recién en un
  despliegue posterior, y falta validarlas desde el servicio con
  `growth_log:correo:estado` y `growth_log:correo:oauth`. Las tareas 3.2 y
  3.3 siguen abiertas.
- **Sin comprobar por el asistente:** no hay acceso a Render; el estado es
  el que informó Pablo.
- **Workspace:** la aprobación de la administración solo haría falta si la
  validación muestra un bloqueo de los controles de API; hoy no hay
  ninguno observado.
- **Sin envío ni despliegue:** `delivery_ready` sigue en `false`. Siguen
  pendientes el despliegue que aplique las variables y la validación,
  cada uno con su autorización; la revisión de los logs del proxy (P-70,
  3.4), que P-70 pide antes del despliegue, y el envío controlado (3.5).

### Código de invitación fuera de la URL (07/12/2026, local, sin commit)

- **Pruebas primero:** las pruebas del flujo nuevo se escribieron antes que
  el código. Primera corrida: 130 ejemplos y 29 fallos, todos por rutas,
  métodos o formato que todavía no existían. Dos fallos posteriores eran
  de la prueba misma (el sufijo `(.:format)` de la ruta y un ejemplo que
  pasaba el límite por IP) y se corrigieron en la prueba.
- **Desvío:** la prueba de navegador se escribió después del controlador.
  Se comprobó que falla sin `data-turbo="false"` y pasa con él. La captura
  de esa corrida fallida mostraba un código ficticio en el campo y se
  borró de `tmp/capybara`.
- **Verificación:**
  - 211 ejemplos afectados en verde, incluidos los de GL-22;
  - `bin/rails zeitwerk:check` en verde y `bin/bundler-audit update` en
    código 0;
  - `bin/ci` en código 0: 734 ejemplos, 0 fallos, sin infracciones de
    estilo y Brakeman sin advertencias.
- **Fallo intermitente ajeno a GL-22:** antes de `bin/ci`, una corrida de
  las pruebas afectadas falló en `spec/system/account_invitations_spec.rb[1:1]`,
  que invita desde la administración en el navegador a 1280 px. Aislado
  pasó 3 de 3 veces.
- **Aislamiento:** ninguna prueba envía correo ni llama a Gmail. Los correos
  quedan en `ActionMailer::Base.deliveries` y los códigos son ficticios,
  generados en cada prueba.
- **Sin cambios en:** `delivery_ready`, que sigue en `false`, las variables
  de Render, el plan global y el texto de P-70. No hubo envío, pedidos a
  Render ni despliegue, y no se registró el prompt (pedido de Pablo).
- **Pendiente:**
  - la decisión de Pablo sobre P-70 (3.8) y la revisión de los logs del
    proxy (3.4) mientras esa decisión no la reemplace;
  - el registro del prompt;
  - stage, commit y push, cada uno con su autorización.

### Decisión de Pablo sobre P-70 (M728, 07/12/2026, sin commit)

- **Decisión:** Pablo acepta, para GL-22, el código manual por POST como
  alternativa a la revisión de los logs del proxy (D7). Las tareas 3.8 y
  3.4 quedan cerradas; la 3.4, sin revisión.
- **Logs de Render:** no se inspeccionaron y no se contrató Pro. Que el
  proxy no registre el cuerpo es una inferencia, según la lista de campos
  de la documentación de Render que indicó Pablo (método, estado y URL),
  no una comprobación.
- **Actualización solo documental:** código y pruebas sin cambios desde
  la adaptación (3.7), cuya evidencia sigue siendo `bin/ci` en código 0
  con 734 ejemplos y 0 fallos. Texto general de P-70 sin cambios.
- **Siguen abiertas:** las tareas 3.2, 3.3 y 3.5. `delivery_ready` sigue
  en `false`; sin envío, cambios en Render, despliegue, stage, commit ni
  push.

### Activación del envío (08/12/2026, local, sin commit)

- **Autorización:** Pablo pidió preparar `delivery_ready` en `true` solo en
  producción (tarea 4.1), sin stage, commit, push, despliegue ni envío.
- **Base informada por Pablo, sin comprobación del asistente:**
  - `growth_log:correo:oauth` terminó en código 0, con solo `gmail.send`,
    en local, con las credenciales nuevas ingresadas sin eco. El asistente
    no vio esa salida ni ningún valor.
  - Render reporta `d1206a4` como Live. Las tareas no se ejecutaron desde
    Render: el plan gratuito no tiene Shell. El asistente no tiene acceso
    a Render.
  - `growth_log:correo:estado` terminó en código 0, con todas las
    variables presentes y ninguna faltante, en la misma ejecución local
    (M744), con `RENDER_EXTERNAL_HOSTNAME` ingresada a mano. Pablo lo
    informó después, en M746. El asistente no vio esa salida.
- **Cambios:**
  - `config/environments/production.rb`: `delivery_ready = true`, con los
    comentarios del bloqueo actualizados;
  - `spec/config/production_mail_spec.rb`: espera `delivery_ready` en
    `true`, con credenciales y sin ellas;
  - comentarios de `AccountInvitations`, `ApplicationMailer` y
    `ProductionMailSettings`;
  - delta de `account-invitations`: «Envío bloqueado hasta verificar» pasa
    a «Habilitación autorizada del envío», con el envío controlado
    pendiente; el escenario de la alternativa de M728 ya no exige
    `delivery_ready` en falso;
  - D3, D4 y Open Questions de este diseño, tareas 2.3, 3.2, 3.6 y 4.1,
    propuesta, ticket (estado, orden, alcance, exclusiones y CA6) y
    `docs/desarrollo.md` (producción habilitada y comprobación en local
    cuando Render no tiene Shell).
- **Pruebas primero, con desvío:** la prueba se actualizó junto con la
  configuración, no antes. Se comprobó después: con el
  `production.rb` de `d1206a4` dio 2 ejemplos y 2 fallos, ambos por
  `delivery_ready` en `false`; con el cambio, 2 ejemplos y 0 fallos.
- **Verificación local:**
  - pruebas afectadas (`spec/config`, `spec/lib`, `spec/tasks` e
    invitaciones): 127 ejemplos, 0 fallos;
  - `bin/rails zeitwerk:check` en verde y `bin/bundler-audit update` en
    código 0;
  - `openspec validate --all --strict`: 25 de 25, código 0 (la primera
    corrida avisó que el requisito nuevo superaba los 500 caracteres y se
    acortó);
  - `bin/ci` en código 0: 734 ejemplos, 0 fallos, sin infracciones de
    estilo y Brakeman sin advertencias.
- **Pendiente:** el envío controlado (3.5) y su evidencia; el registro de
  este pedido en `docs/prompts/GL-22/`; el plan global
  (`docs/plan-entrega-final.md`), que sigue diciendo `delivery_ready` en
  `false`; stage, commit, push, CI remoto y despliegue, cada uno con su
  autorización.

### Origen nulo en la aceptación (08/12/2026, local, sin commit)

- **Fallo en producción (informado por Pablo):** el POST del código en
  `/invitaciones/aceptar` respondió 422 con
  `ActionController::InvalidAuthenticityToken`, por `Origin: null`. El
  rechazo ocurre en `verify_authenticity_token`, antes de `verify`, así que
  el código no se validó ni se consumió.
- **Causa:** las páginas de aceptación enviaban `Referrer-Policy:
  no-referrer`. Con esa política el navegador serializa el origen de los
  POST como `null`, también en los formularios del propio sitio, y Rails,
  con `forgery_protection_origin_check` activo (valor por defecto),
  rechaza el origen `null`. Las pruebas no lo detectaban porque el
  entorno de pruebas desactiva CSRF. Afectaba también a
  `/invitaciones/activar`.
- **Solución:** `Referrer-Policy: same-origin` en las páginas de
  aceptación. Los sitios externos siguen sin recibir `Referer`, y el del
  propio sitio no lleva el código, que nunca está en la URL. CSRF no
  cambia: sigue global, con token y verificación de origen, sin
  excepciones para `Origin: null`.
- **Pruebas:**
  - Prueba de navegador con CSRF y la verificación de origen activos.
    Antes del cambio falló con el 422 y el mensaje de origen `null` de
    Rails; después pasa.
  - Pruebas de request: con token válido y el origen del sitio, se muestra
    la contraseña sin usar la invitación; con `Origin: null` o el de otro
    sitio, 422 sin llegar a la acción; sin token, 422; activar con
    `Origin: null` no acepta.
- **Pendiente:** stage, commit, push, CI remoto y despliegue, cada uno con
  autorización. La invitación ya enviada sigue vigente si no venció.

### Despliegue y prueba en producción (08/12/2026, informado por Pablo)

Lo que sigue lo informó Pablo; el asistente no vio Render, el correo ni la
base de producción. No se registran el código de invitación, contraseñas,
el destinatario ni otros secretos.

- **CI remoto de `a721699`:**
  [48105451193](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48105451193),
  en `success`, con `scan_ruby`, `scan_js`, `lint` y `test` en success y
  741 ejemplos, 0 fallos (consultado por el asistente).
- **Primer deploy de `a721699`, fallido:** falló en `bin/render-build.sh`.
  La tarea demo (GL-10) encontró dos cuentas fuera del conjunto demo y se
  negó, sin crear ni modificar registros. Es la guarda de `DemoData`, que
  se niega si la base tiene registros que no son de la demo.
- **Variable quitada:** Pablo quitó `GROWTH_LOG_DEMO_INSTANCE` de Render.
  Sin ella, `bin/render-build.sh` solo migra y no invoca la tarea demo.
- **Deploy siguiente:** terminó con éxito.
- **Prueba en producción (3.5 y 4.2):** la persona invitada ingresó el
  código, eligió contraseña, activó la cuenta e inició sesión en Personas,
  que mostró que todavía no tenía personas asignadas. La invitación quedó
  consumida.
- **Qué confirma:** el envío por la API de Gmail y la aceptación con
  código manual en producción, incluido el arreglo del origen nulo.
- **Qué no confirma:** `growth_log:correo:estado` y
  `growth_log:correo:oauth` no se ejecutaron desde Render, porque el plan
  no tiene Shell; solo en local (M744). Tampoco que el valor completo de
  `GROWTH_LOG_INVITATION_DOMAINS` en Render sea `wpify.app,lidr.co`. Las
  tareas 3.2 y 3.3 siguen abiertas.
- **Desvíos:**
  - el envío controlado se hizo después de desplegar la activación (D4);
  - el primer intento de aceptar falló con un 422, corregido en
    `a721699`;
  - el primer deploy de `a721699` falló por la tarea demo.
- **Pendiente:**
  - 3.2 y 3.3, que exigen comprobaciones desde el servicio;
  - el archivo del cambio (4.3), con su autorización;
  - el registro de estos pedidos en `docs/prompts/GL-22/`.

### Cierre sin Shell de Render (M771, 08/12/2026)

Decisión de Pablo para cerrar GL-22 sin pagar Shell de Render:

- **Probado en producción:** el envío y la activación de punta a punta,
  con una invitación a una cuenta de `wpify.app` (3.5 y 4.2).
- **Informado por Pablo, sin comprobación desde el servicio:**
  `GROWTH_LOG_INVITATION_DOMAINS` guardada en Render con
  `wpify.app,lidr.co`.
- **No probado:**
  - `lidr.co`: queda para que lo prueben los usuarios más adelante,
    como seguimiento fuera de la prueba controlada;
  - `growth_log:correo:estado` y `growth_log:correo:oauth` desde Render,
    por falta de Shell. Solo se ejecutaron en local (M744).
- **Tareas:** 3.2 y 3.3 se cierran por esta decisión, con el alcance
  reducido escrito en cada una, como 3.4 con M728. No se declara que
  ambos dominios ni esos comandos se probaron en producción.
- **Archivo, sin bloqueo de honestidad:** ningún requisito del delta
  exige probar los dos dominios ni ejecutar las tareas desde Render. La
  regla de `openspec/config.yaml` que impide archivar se refiere a
  criterios que solo se verifican en GitHub Actions, y el CI de
  `a721699` está en verde. La limitación quedaría en estas tareas y este
  diseño, y el seguimiento de `lidr.co` y la pregunta abierta sobre P-71,
  en el plan de la entrega final.
- **Archivo intentado y revertido (bloqueo técnico):** `openspec archive
  gl-22-correo-produccion -y` aplicó el delta a
  `openspec/specs/account-invitations/spec.md` (5 requisitos agregados y 4
  modificados), pero después `openspec validate --all --strict` dio 23 de
  24, con la spec principal rechazada. Tres requisitos MODIFIED del delta
  superan los 500 caracteres:
  - «Enlace de un solo uso y con vencimiento»: 514;
  - «Aceptar la invitación»: 742;
  - «Enlace inválido sin revelar la causa»: 632.

  La validación del cambio no lo detectaba. Corregirlo exige reescribir
  el texto de esos requisitos y pasar detalle a escenarios, sin cambiar
  su significado, y eso no estaba autorizado. El archivo se revirtió: el
  cambio volvió a `openspec/changes/gl-22-correo-produccion/` y la spec
  principal, a su versión de `a721699`; `openspec validate --all
  --strict` volvió a 25 de 25. La tarea 4.3 sigue abierta.
- **Propuesta para desbloquear, sujeta a la aprobación de Pablo:** en el
  delta, dividir esos tres requisitos o pasar sus detalles a escenarios,
  sin cambiar su significado, hasta quedar debajo de 500 caracteres. Luego
  repetir el archivo y la validación estricta.

### Archivo (M772, 08/12/2026)

- **Requisitos acortados en el delta, con aprobación de Pablo:** cada
  cuerpo queda por debajo de 500 caracteres y el detalle pasa a
  escenarios, sin cambiar el significado:
  - «Enlace de un solo uso y con vencimiento», de 514 a 413 caracteres,
    con el escenario nuevo «Código en grupos»;
  - «Aceptar la invitación», de 742 a 445 caracteres. El GET que no busca,
    no acepta y no consume, y el reenvío del código por POST, pasan a los
    escenarios «Página genérica» y «Código vigente»;
  - «Enlace inválido sin revelar la causa», de 632 a 465 caracteres. La
    lista de causas se completa en «Enlaces inválidos», con el código
    reemplazado. Se suman los escenarios «Configuración de dominios
    inválida», «Límite por dirección IP» y «Código fuera de la URL», y el
    filtro de Rails pasa a «Token fuera de los logs». El rechazo de un
    origen nulo o ajeno pasa al cuerpo.
- **Validación y archivo:** `openspec validate --all --strict` dio 25 de
  25. `openspec archive gl-22-correo-produccion -y` aplicó 5 requisitos
  agregados y 4 modificados a la spec principal. Después, 24 de 24 y
  `git diff --check` en código 0.
- **Siguen vigentes:** las limitaciones de «Cierre sin Shell de Render».
  `lidr.co` no se probó, y las tareas de correo no se ejecutaron desde
  Render. El seguimiento de `lidr.co` y la pregunta sobre P-71 quedan en
  el plan de la entrega final.
