## ADDED Requirements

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

## MODIFIED Requirements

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
