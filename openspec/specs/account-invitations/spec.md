# account-invitations Specification

## Purpose
Define cómo una administradora da de alta cuentas de líderes y
administradoras por invitación al correo (T1.2 de GL-04, AM-5). La cuenta
existe invitada, sin contraseña, hasta que la persona abre el enlace
genérico del correo, escribe el código manual de un solo uso y elige su
contraseña (GL-22). Cubre los dominios permitidos, la revocación
permanente al retirar un dominio, la atribución de cada invitación y la
vista de cuentas. No incluye registro público, cuentas de
personas acompañadas (D4) ni inicio de sesión con proveedores externos
(ADR-2).

## Requirements

### Requirement: Invitar una cuenta
Una administradora activa SHALL poder invitar una cuenta desde la vista de
administración, con nombre, correo y rol: «Líder» o «Administradora». La
invitación MUST crear la cuenta como invitada, sin contraseña, con ese rol
y sin vínculo con ninguna persona acompañada, antes de enviar el correo con
el enlace. A cualquier otra cuenta MUST responderle 404 sin crear nada.

#### Scenario: Invitación de una líder
- **WHEN** una administradora invita y confirma a «Lara Líder», con el correo `lara.lider@example.test` y el rol «Líder»
- **THEN** existe una cuenta invitada con ese nombre y ese correo, sin contraseña ni rol de administrador, y se captura un correo dirigido a ese correo con el enlace

#### Scenario: Invitación de una administradora
- **WHEN** una administradora invita y confirma a «Ada Admin» con el rol «Administradora»
- **THEN** existe una cuenta invitada con rol de administrador, que no está activa ni abre la vista de administración hasta aceptar

#### Scenario: Líder que intenta invitar
- **WHEN** un líder sin rol de administrador envía una invitación, también por URL directa
- **THEN** la respuesta es 404 y no se crea ninguna cuenta ni se envía ningún correo

### Requirement: Confirmación antes de enviar
Antes de crear la cuenta y enviar el correo, la aplicación SHALL mostrar el
nombre, el rol y el correo normalizado para que la administradora los
confirme. Sin esa confirmación MUST NOT crearse ninguna cuenta ni enviarse
ningún correo. Lo mismo SHALL valer al corregir el correo de una cuenta
invitada.

#### Scenario: Envío sin confirmar
- **WHEN** una administradora envía el formulario de invitación con ` Lara.Lider@Example.TEST ` y todavía no confirmó
- **THEN** ve `lara.lider@example.test` para confirmar, y no existe ninguna cuenta nueva ni se capturó ningún correo

### Requirement: Dominios permitidos
Solo SHALL invitarse correos de dominios incluidos en una lista válida: no
vacía y de dominios válidos. El valor único `ninguno` SHALL significar el
retiro intencional de todos. Ausente, vacía, solo espacios, entradas
inválidas o `ninguno` con dominios MUST tratarse como configuración
inválida. Con `ninguno` o una configuración inválida, y con un correo fuera
de la lista, MUST responderse 422 al invitar, reenviar o corregir el
correo, sin crear la cuenta ni enviar correos.

#### Scenario: Dominio fuera de la lista
- **WHEN** la lista configurada es `example.test` y una administradora invita `lara@otro.test`
- **THEN** la respuesta es 422 con el error junto al correo, y no se crea ninguna cuenta ni se envía ningún correo

#### Scenario: Retiro intencional de todos los dominios
- **WHEN** la configuración es `ninguno` y una administradora intenta invitar o reenviar
- **THEN** la respuesta es 422, no se crea ninguna cuenta ni se envía ningún correo, y el formulario informa que no hay dominios permitidos

#### Scenario: Proveedor público nombrado en la lista
- **WHEN** la lista configurada es `example.test,auntap.com,gmail.com` y una administradora invita una dirección de `auntap.com` o de `gmail.com`
- **THEN** se crea la cuenta invitada y se envía el correo; una dirección de `otro.test`, `mail.gmail.com` o `gmail.co` responde 422 sin crear la cuenta ni enviar correos

### Requirement: Configuración de dominios inválida
Con una configuración inválida, la aplicación MUST bloquear invitar,
reenviar, corregir el correo y aceptar enlaces, y MUST NOT reconciliar,
cerrar períodos ni revocar invitaciones. Los enlaces SHALL responder con el
404 genérico y el listado de cuentas SHALL mostrar el aviso de
configuración inválida. Al corregirla, las invitaciones no revocadas y no
vencidas SHALL volver a funcionar.

#### Scenario: Variable vacía por error
- **WHEN** la variable queda vacía, ausente o con solo espacios, y se abre un enlace vigente de `lara@example.test`
- **THEN** la respuesta es el 404 genérico, la invitación no se revoca y no se cierra ningún período

#### Scenario: Mezcla con ninguno
- **WHEN** la configuración es `ninguno, example.test` y una administradora abre el listado de cuentas
- **THEN** ve el aviso de configuración inválida, no puede invitar y ninguna invitación cambia

#### Scenario: Configuración corregida
- **WHEN** después de una configuración inválida se restablece `example.test` y se abre el mismo enlace antes de que venza
- **THEN** el enlace funciona y se puede aceptar la invitación

### Requirement: Revocación permanente al retirar un dominio
Con una lista válida o `ninguno`, antes de cada operación de invitación la
aplicación SHALL comparar la configuración con la última registrada en la
base. Si un dominio salió, también por error, SHALL registrar el retiro y
revocar para siempre sus invitaciones pendientes; con `ninguno`, las de
todos. Un enlace revocado o emitido antes de un retiro MUST NOT servir
aunque el dominio vuelva. Las de otros dominios MUST NOT cambiar.

#### Scenario: Dominio retirado
- **WHEN** la lista pasa de `example.test, otro.test` a `otro.test` y después se abre un enlace pendiente de `lara@example.test`
- **THEN** la respuesta es 404 con el mensaje de enlace inválido, y la invitación queda revocada con el motivo de dominio retirado

#### Scenario: Dominio que vuelve a la lista
- **WHEN** después de ese retiro registrado `example.test` vuelve a la lista y se abre el mismo enlace
- **THEN** la respuesta sigue siendo 404, y solo sirve una invitación nueva con un token nuevo enviada después

#### Scenario: Otro dominio intacto
- **WHEN** se registra el retiro de `example.test`
- **THEN** las invitaciones pendientes de `otro.test` y de `equipo.example.test` siguen vigentes

#### Scenario: Retiro total con ninguno
- **WHEN** la configuración pasa a `ninguno` y se abre el listado de cuentas
- **THEN** se registra el retiro de todos los dominios y todas las invitaciones pendientes quedan revocadas para siempre

#### Scenario: Lista válida después de ninguno
- **WHEN** después de ese retiro total se configura `example.test` y se abre un enlace revocado
- **THEN** la respuesta es 404, se abre un período nuevo para `example.test` y solo sirven las invitaciones emitidas después

### Requirement: Correo que ya tiene cuenta
Invitar un correo que ya pertenece a una cuenta, aunque difiera en
mayúsculas o en espacios, MUST NOT crear otra cuenta. Si la cuenta está
invitada, SHALL ofrecerse reenviar su invitación; si está activa o
desactivada, SHALL volver a mostrarse el formulario con estado 422 y el
error.

#### Scenario: Correo de una cuenta activa
- **WHEN** una administradora invita ` Luis.Lider@Example.TEST ` y ya existe una cuenta activa con `luis.lider@example.test`
- **THEN** la respuesta es 422, no se crea ninguna cuenta y no se envía ningún correo

#### Scenario: Correo de una cuenta invitada
- **WHEN** una administradora invita un correo que pertenece a una cuenta invitada
- **THEN** no se crea otra cuenta y se le ofrece reenviar la invitación existente

### Requirement: Enlace de un solo uso y con vencimiento
Cada invitación SHALL tener un código aleatorio de un solo uso, de no menos
de 256 bits, del que la base guarda solo un resumen. El código SHALL vencer
a las 72 horas de emitirse y MUST dejar de servir al vencer, al usarse o al
reenviarse, también ante dos usos simultáneos. Una cuenta MUST tener como
máximo una invitación vigente, y reenviar SHALL crear un código nuevo. El
código SHALL poder escribirse a mano.

#### Scenario: Token fuera de la base
- **WHEN** se crea una invitación
- **THEN** ninguna columna de la base contiene el código

#### Scenario: Código en grupos
- **WHEN** se muestra el código de una invitación
- **THEN** aparece separado en grupos para escribirlo a mano

#### Scenario: Código escrito a mano
- **WHEN** se escribe un código vigente con guiones, espacios o en mayúsculas
- **THEN** se reconoce la misma invitación

#### Scenario: Segundo uso
- **WHEN** se usa un código vigente para establecer la contraseña y después se intenta usarlo otra vez
- **THEN** el segundo uso se rechaza y la contraseña no cambia

#### Scenario: Enlace vencido
- **WHEN** alguien intenta usar una invitación emitida hace más de 72 horas
- **THEN** se rechaza y la administradora puede reenviarla

#### Scenario: Invitación reenviada
- **WHEN** una administradora reenvía la invitación de una cuenta invitada
- **THEN** el código anterior deja de servir y el nuevo es el único vigente

### Requirement: Aceptar la invitación
La página de aceptación SHALL ser genérica, y el código SHALL enviarse solo
en el cuerpo de un POST. Verificar un código vigente MUST NOT usar la
invitación. Establecer una contraseña válida según la política SHALL
activar la cuenta, usar la invitación y volver al inicio de sesión sin
crear una sesión. La aceptación MUST actuar solo sobre la cuenta invitada
y MUST NOT cambiar el correo. Ninguna administradora MUST ver ni fijar la
contraseña.

#### Scenario: Página genérica
- **WHEN** se abre la página de aceptación por GET, con o sin un código vigente en la consulta
- **THEN** se ve solo el formulario del código, sin datos de ninguna cuenta; no se busca, acepta ni consume ninguna invitación

#### Scenario: Código vigente
- **WHEN** se envía por POST un código vigente sin sesión
- **THEN** se ven el nombre y el correo de la cuenta y el formulario de contraseña, que reenvía el código por POST en el cuerpo, y la invitación sigue vigente

#### Scenario: Aceptación con contraseña válida
- **WHEN** quien recibió el código vigente establece una contraseña de 15 caracteres o más
- **THEN** la cuenta queda activa, el código deja de servir, llega al inicio de sesión sin una sesión iniciada y puede iniciar sesión con esa contraseña

#### Scenario: Contraseña corta
- **WHEN** quien recibió el código vigente envía una contraseña de 14 caracteres
- **THEN** la respuesta es 422, se informa la longitud mínima y la cuenta sigue invitada

#### Scenario: Sesión abierta de otra cuenta
- **WHEN** una cuenta con sesión abierta envía el código vigente de otra cuenta invitada
- **THEN** se le pide cerrar la sesión, no se ofrece el formulario, la sesión no cambia y la invitación sigue vigente

### Requirement: Corregir el correo de una cuenta invitada
Una administradora SHALL poder corregir el correo de una cuenta invitada,
con la misma normalización, unicidad, dominio y confirmación que al
invitar. Al corregirlo, la invitación vigente MUST dejar de servir y SHALL
emitirse una nueva, de 72 horas, enviada al correo corregido. El correo de
una cuenta activa o desactivada MUST NOT poder cambiarse.

#### Scenario: Correo mal escrito
- **WHEN** una administradora corrige y confirma el correo de una cuenta invitada de `lara.lidr@example.test` a `lara.lider@example.test`
- **THEN** el enlace anterior deja de servir y se captura un correo con un enlace nuevo dirigido a `lara.lider@example.test`

#### Scenario: Cuenta activa
- **WHEN** una administradora intenta corregir el correo de una cuenta activa
- **THEN** la acción no se ofrece y el correo no cambia

### Requirement: Cuenta invitada no asignable
Una asignación nueva MUST NOT crearse para una cuenta invitada: solo SHALL
poder asignarse una cuenta que aceptó su invitación o que se creó con
contraseña y está activa. La regla MUST NOT terminar ni cambiar
asignaciones existentes.

#### Scenario: Asignar una cuenta invitada
- **WHEN** se intenta crear una asignación activa cuyo líder es una cuenta invitada
- **THEN** la asignación no se guarda

### Requirement: Atribución de cada invitación
Cada invitación SHALL registrar la cuenta administradora que la emitió, al
invitar, al reenviar y al corregir el correo. El registro MUST conservarse
cuando la invitación se usa, vence o se revoca, y las invitaciones MUST NOT
borrarse, para que T1.3 sepa qué administradora emitió la invitación
original de cada cuenta y quién emitió las siguientes.

#### Scenario: Reenvío por otra administradora
- **WHEN** una administradora invita una cuenta y otra administradora reenvía después esa invitación
- **THEN** quedan dos invitaciones: la original, revocada y atribuida a la primera, y la vigente, atribuida a la segunda

### Requirement: Enlace inválido sin revelar la causa
Todo código inválido SHALL responder 404 con el mismo mensaje, al
verificarlo y al activar, sin nombrar la cuenta ni la causa, y los
intentos SHALL limitarse por dirección IP. El código MUST NOT viajar en
ninguna URL ni redirección, ni aparecer en los logs o los mensajes de
error. Las páginas de aceptación SHALL enviar `Referrer-Policy:
same-origin` y `Cache-Control: no-store`, y sus POST SHALL exigir un token
CSRF válido y MUST rechazar un origen nulo o ajeno.

#### Scenario: Enlaces inválidos
- **WHEN** se envían un código inexistente, uno usado, uno vencido, uno reemplazado, uno revocado y uno vigente cuyo dominio salió de la configuración
- **THEN** las respuestas son 404 con el mismo mensaje y ninguna cuenta se activa

#### Scenario: Configuración de dominios inválida
- **WHEN** se envía un código vigente con la configuración de dominios inválida
- **THEN** la respuesta es 404 con el mismo mensaje y ninguna cuenta se activa

#### Scenario: Límite por dirección IP
- **WHEN** una dirección IP supera el límite de intentos en la aceptación
- **THEN** los pedidos siguientes se rechazan durante la ventana del límite

#### Scenario: Encabezados de la aceptación
- **WHEN** se abre la página de aceptación o se envía un código
- **THEN** la respuesta envía `Referrer-Policy: same-origin` y `Cache-Control: no-store`

#### Scenario: Envío del código con la protección CSRF de producción
- **WHEN** el navegador envía el código y la contraseña desde las páginas de aceptación, con la verificación de token y de origen activa
- **THEN** los dos POST se aceptan, y la invitación se usa solo al activar con una contraseña válida

#### Scenario: Envío sin token o desde otro origen
- **WHEN** se envía un código sin token CSRF, o con token válido y `Origin: null` o el de otro sitio
- **THEN** la respuesta es 422 antes de la acción, sin mostrar la cuenta ni cambiar la invitación

#### Scenario: Código fuera de la URL
- **WHEN** se verifica o se acepta un código
- **THEN** ninguna ruta, consulta, fragmento ni redirección lo contiene

#### Scenario: Token fuera de los logs
- **WHEN** se envía un código por POST
- **THEN** el filtro de parámetros de Rails lo oculta: el log de la petición y los mensajes de error muestran el parámetro filtrado y no su valor

#### Scenario: Redirección sin código
- **WHEN** se acepta una invitación
- **THEN** la redirección al inicio de sesión no contiene el código

### Requirement: Correo de invitación sin datos sensibles
El correo de invitación SHALL contener el nombre de la cuenta, un enlace
genérico a la página de aceptación, el código de un solo uso y su
vencimiento. El código MUST NOT aparecer en ningún componente de una URL
del correo. El correo MUST NOT contener contraseñas, datos de personas
acompañadas ni contenido de feedback.

#### Scenario: Contenido del correo
- **WHEN** se captura el correo de una invitación a una cuenta que ya tiene asignaciones
- **THEN** contiene el nombre, el enlace, el código y el vencimiento, y ninguna contraseña, nombre de persona acompañada ni texto de entradas

#### Scenario: Enlace sin código
- **WHEN** se revisan todas las URL del correo, en texto y en HTML
- **THEN** ninguna lleva el código en la ruta, la consulta, el fragmento ni los datos de usuario

### Requirement: Cuentas en la vista de administración
La vista de administración SHALL listar las cuentas con su nombre, su
correo, su rol y su estado («Invitada», «Activa» o «Desactivada»), y, para
las invitadas, si la invitación está vigente o vencida, con las acciones de
reenviarla y de corregir el correo. SHALL mostrar los dominios retirados,
con la fecha y la cantidad de invitaciones revocadas, y el aviso de
configuración inválida cuando corresponda. MUST NOT mostrar
contraseñas, tokens ni datos de feedback.

#### Scenario: Cuenta invitada con invitación vencida
- **WHEN** una administradora abre el listado de cuentas y una cuenta invitada tiene la invitación vencida
- **THEN** ve la cuenta como «Invitada», la invitación como vencida y las acciones para reenviarla y corregir el correo

### Requirement: Envío de correo en producción
En producción, el correo de invitación SHALL enviarse por la API de Gmail
con OAuth 2.0, configurada solo con variables de entorno. El ID y el
secreto del cliente y el token de actualización MUST venir de variables
secretas, sin valores por defecto, y MUST NOT guardarse en el repositorio
ni mostrarse en la salida de comandos ni en los mensajes de error. El envío
MUST NOT usar SMTP ni la contraseña de la cuenta, y MUST exigir que el
token tenga solo el permiso `gmail.send`.

#### Scenario: Envío con el permiso mínimo
- **WHEN** se envía un correo y el canje del token devuelve solo el permiso `gmail.send`
- **THEN** el mensaje se envía con `users.messages.send` y el token de acceso obtenido

#### Scenario: Token con otros permisos
- **WHEN** el canje del token devuelve un permiso además de `gmail.send`, o no lo incluye
- **THEN** no se envía el mensaje y el envío falla

#### Scenario: Sin credenciales
- **WHEN** falta el ID, el secreto o el token de actualización
- **THEN** no hay valores por defecto que los reemplacen, no se llama a Google y el envío falla

#### Scenario: Error de Google
- **WHEN** Google rechaza el canje o el envío
- **THEN** el error informa el paso, el código HTTP y el código de error de Google, sin tokens, secretos ni el cuerpo de la respuesta

### Requirement: Host público de los enlaces
Los enlaces del correo SHALL usar HTTPS y el host de
`RENDER_EXTERNAL_HOSTNAME`. Sin host MUST NOT usarse un host de ejemplo.

#### Scenario: Host asignado por Render
- **WHEN** producción arranca con `RENDER_EXTERNAL_HOSTNAME`
- **THEN** los enlaces usan `https` y ese host

#### Scenario: Sin host
- **WHEN** producción arranca sin `RENDER_EXTERNAL_HOSTNAME`
- **THEN** no queda configurado un host de ejemplo para los enlaces

### Requirement: Estado de la configuración sin valores
La tarea `growth_log:correo:estado` SHALL listar cada variable requerida
para el envío como presente o faltante, y la tarea `growth_log:correo:oauth`
SHALL comprobar el token sin enviar correo. Ninguna MUST imprimir valores.

#### Scenario: Variables incompletas
- **WHEN** se ejecuta `growth_log:correo:estado` sin el token de actualización
- **THEN** la salida marca esa variable como faltante, las demás como presentes, y no contiene ningún valor

#### Scenario: Comprobación del token
- **WHEN** se ejecuta `growth_log:correo:oauth`
- **THEN** informa si el token es válido con solo `gmail.send`, o el error saneado, sin enviar correo ni imprimir valores

### Requirement: Habilitación autorizada del envío
En producción, el envío de invitaciones SHALL habilitarse
(`delivery_ready` en verdadero) solo como un paso separado y autorizado por
Pablo, después de comprobar el token con solo `gmail.send`. La condición de
los logs del proxy se cubre con la alternativa de M728. El envío controlado
MUST figurar pendiente hasta que se haga.

#### Scenario: Producción habilitada
- **WHEN** producción arranca con todas las variables del correo definidas
- **THEN** `delivery_ready` está en verdadero y se puede invitar a los dominios permitidos

#### Scenario: Envío controlado pendiente
- **WHEN** se registra el estado de GL-22 después de habilitar el envío y antes del envío controlado
- **THEN** el envío controlado figura pendiente, sin evidencia de entrega

### Requirement: Alternativa a la revisión de los logs del proxy
Para este cambio, la condición de los logs del proxy SHALL darse por
cubierta con la alternativa que Pablo aceptó en M728: el código de un solo
uso viaja solo en el cuerpo de un POST, fuera de toda URL, y los logs de
Rails lo filtran. Los logs del proxy de Render no se inspeccionaron, y esta
alternativa MUST NOT presentarse como su revisión. La política general de
P-70 no cambia fuera de este cambio.

#### Scenario: Condición cubierta sin revisión
- **WHEN** se registra el estado de la condición de los logs del proxy de GL-22
- **THEN** figura cubierta por la alternativa de M728 y consta que los logs de Render no se inspeccionaron
