# account-invitations Specification

## Purpose
Define cómo una administradora da de alta cuentas de líderes y
administradoras por invitación al correo (T1.2 de GL-04, AM-5). La cuenta
existe invitada, sin contraseña, hasta que la persona acepta con un enlace
de un solo uso y elige su contraseña. Cubre los dominios permitidos, la
revocación permanente al retirar un dominio, la atribución de cada
invitación y la vista de cuentas. No incluye registro público, cuentas de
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

### Requirement: Dominios corporativos permitidos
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
Cada invitación SHALL tener un token aleatorio del que la base guarda solo
un resumen, nunca el token. El enlace SHALL vencer a las 72 horas de
emitirse y MUST dejar de servir al vencer, al usarse o al reenviarse,
también ante dos usos simultáneos. Una cuenta MUST tener como máximo una
invitación vigente, y reenviar SHALL crear un token nuevo.

#### Scenario: Token fuera de la base
- **WHEN** se crea una invitación
- **THEN** ninguna columna de la base contiene el token del enlace

#### Scenario: Segundo uso
- **WHEN** se usa un enlace vigente para establecer la contraseña y después se intenta usarlo otra vez
- **THEN** el segundo uso se rechaza y la contraseña no cambia

#### Scenario: Enlace vencido
- **WHEN** alguien intenta usar una invitación emitida hace más de 72 horas
- **THEN** se rechaza y la administradora puede reenviarla

#### Scenario: Invitación reenviada
- **WHEN** una administradora reenvía la invitación de una cuenta invitada
- **THEN** el enlace anterior deja de servir y el nuevo es el único vigente

### Requirement: Aceptar la invitación
Quien abre un enlace vigente sin sesión SHALL ver el nombre y el correo de
la cuenta y establecer su contraseña según la política. Al aceptar, la
cuenta SHALL quedar activa, la invitación usada, y SHALL volverse al inicio
de sesión sin crear una sesión. La aceptación MUST actuar solo sobre la
cuenta invitada y MUST NOT cambiar el correo. Ninguna administradora MUST
ver ni fijar la contraseña.

#### Scenario: Aceptación con contraseña válida
- **WHEN** quien recibió el enlace vigente establece una contraseña de 15 caracteres o más
- **THEN** la cuenta queda activa, el enlace deja de servir, llega al inicio de sesión sin una sesión iniciada y puede iniciar sesión con esa contraseña

#### Scenario: Contraseña corta
- **WHEN** quien recibió el enlace vigente envía una contraseña de 14 caracteres
- **THEN** la respuesta es 422, se informa la longitud mínima y la cuenta sigue invitada

#### Scenario: Sesión abierta de otra cuenta
- **WHEN** una cuenta con sesión abierta abre el enlace vigente de otra cuenta invitada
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
Un enlace inexistente, usado, vencido, reemplazado, de un dominio retirado
o abierto con la configuración inválida SHALL responder 404 con el mismo
mensaje, sin nombrar la cuenta ni la causa. Los intentos SHALL limitarse por dirección IP. El token
SHALL ir en la consulta y MUST NOT aparecer en los logs de la aplicación, y
las páginas de aceptación SHALL enviar `Referrer-Policy: no-referrer` y
`Cache-Control: no-store`.

#### Scenario: Enlaces inválidos
- **WHEN** se piden un enlace inexistente, uno usado, uno vencido, uno reemplazado y uno vigente cuyo dominio salió de la configuración
- **THEN** las cinco respuestas son 404 con el mismo mensaje

#### Scenario: Encabezados de la aceptación
- **WHEN** se abre un enlace de invitación vigente
- **THEN** la respuesta envía `Referrer-Policy: no-referrer` y `Cache-Control: no-store`

#### Scenario: Token fuera de los logs
- **WHEN** se abre un enlace de invitación
- **THEN** el log de la petición muestra el token filtrado y no su valor

### Requirement: Correo de invitación sin datos sensibles
El correo de invitación SHALL contener el nombre de la cuenta, el enlace y
su vencimiento. MUST NOT contener contraseñas, datos de personas
acompañadas ni contenido de feedback.

#### Scenario: Contenido del correo
- **WHEN** se captura el correo de una invitación a una cuenta que ya tiene asignaciones
- **THEN** contiene el nombre, el enlace y el vencimiento, y ninguna contraseña, nombre de persona acompañada ni texto de entradas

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
