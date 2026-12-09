# people-administration Specification

## Purpose
Definir la administración de personas y asignaciones, disponible solo para
administradoras activas: listar, crear y editar personas; darlas de baja y
reactivarlas, sin eliminar a la persona, sus asignaciones ni sus entradas;
asignar y terminar asignaciones registrando quién las creó; rechazar
asignaciones activas repetidas; y operar sin leer ni mostrar feedback,
también en pantallas angostas.

## Requirements

### Requirement: Listado de administración de personas
La vista de administración SHALL listar todas las personas, activas e
inactivas, ordenadas por nombre y, en empate, por identificador. Cada
persona SHALL mostrar su nombre, su rol, su equipo o la indicación de que
falta uno, su estado en texto («Activa» o «Inactiva») y los nombres de los
líderes con una asignación activa. El listado SHALL ofrecer «Nueva persona».
Las vistas de administración SHALL mostrar la navegación interna
«Personas · Cuentas · Comparticiones», marcando la sección abierta.

#### Scenario: Listado con personas de varios líderes
- **WHEN** una administradora sin asignaciones abre la administración de personas, con una persona activa asignada a dos líderes y una persona inactiva sin asignaciones
- **THEN** ve las dos personas por nombre, con su rol, su equipo, «Activa» o «Inactiva» y los nombres de los dos líderes de la primera

#### Scenario: Navegación interna
- **WHEN** una administradora abre la administración de personas
- **THEN** ve la navegación interna con «Personas», «Cuentas» y «Comparticiones», y «Personas» marcada como la sección abierta

### Requirement: Ficha de administración de una persona
La ficha de administración SHALL mostrar el nombre, el rol, el equipo y el
estado de la persona, sus asignaciones activas, con el nombre y el correo
del líder y la fecha de inicio, y sus asignaciones terminadas, con el líder
y las fechas de inicio y de fin. SHALL ofrecer «Editar», asignar un líder y
terminar cada asignación activa.

#### Scenario: Persona con una asignación activa y una terminada
- **WHEN** una administradora abre la ficha de administración de una persona con una asignación activa y otra terminada
- **THEN** ve sus datos, la asignación activa con su líder y su inicio, y la terminada con su líder, su inicio y su fin

### Requirement: Crear una persona
Una administradora SHALL poder crear una persona con un nombre obligatorio
y, de forma opcional, un rol y un equipo como texto libre. Los textos MUST
guardarse sin espacios al principio ni al final, y un rol o un equipo
vacíos MUST guardarse como no indicados. La persona nueva SHALL quedar
activa. Sin nombre, MUST NOT guardarse y SHALL volver a mostrarse el
formulario con estado 422 y el error en español junto al campo.

#### Scenario: Persona con nombre, rol y equipo
- **WHEN** una administradora crea «Ema Ejemplo» con rol «Analista» y equipo «Equipo Faro»
- **THEN** la persona queda activa con esos tres datos y la administradora llega a su ficha de administración con un aviso

#### Scenario: Persona sin nombre
- **WHEN** una administradora envía el formulario sin nombre
- **THEN** la respuesta es 422, no se crea ninguna persona y ve «Indicá el nombre.» junto al campo, con los demás datos conservados

### Requirement: Editar una persona
Una administradora SHALL poder editar el nombre, el rol y el equipo de una
persona, con las mismas reglas que al crearla. Editar MUST NOT cambiar el
estado de la persona ni sus asignaciones.

#### Scenario: Cambio de equipo
- **WHEN** una administradora cambia el equipo de una persona asignada a un líder de «Equipo Faro» a «Equipo Norte»
- **THEN** la persona conserva su estado y su asignación, y el líder ve «Equipo Norte» en «Personas»

### Requirement: Asignar un líder
En la ficha de administración de una persona activa, una administradora
SHALL poder asignarle una cuenta activa sin asignación activa con esa
persona, incluida otra administradora. MUST NOT ofrecerse ni aceptarse su
propia cuenta ni una cuenta cuya invitación original emitió ella o cuyo
correo corrigió; haberla reenviado no la excluye. La
asignación SHALL empezar al crearla. A una persona inactiva MUST NOT
ofrecérsele asignar, y un pedido sobre ella SHALL responder 422 sin crear
nada.

#### Scenario: Asignar un segundo líder
- **WHEN** una administradora asigna a «Lara Líder» una persona que ya tiene asignado a «Luis Líder»
- **THEN** la persona queda con los dos líderes y «Lara Líder» la ve en «Personas» y abre su ficha

#### Scenario: Propia cuenta
- **WHEN** una administradora abre la ficha de administración de una persona activa y después envía un pedido para asignarse a sí misma
- **THEN** su cuenta no figura en el selector, la respuesta es 422 con «Elegí un líder de la lista.» y no se crea ninguna asignación

#### Scenario: Cuenta que invitó ella
- **WHEN** una administradora intenta asignar una cuenta activa cuya invitación original emitió ella, aunque otra administradora la haya reenviado
- **THEN** la cuenta no figura en su selector, el pedido responde 422 y no se crea ninguna asignación

#### Scenario: Cuenta cuyo correo corrigió
- **WHEN** una administradora intenta asignar una cuenta activa que invitó otra administradora y cuyo correo corrigió ella antes de la aceptación
- **THEN** la cuenta no figura en su selector, el pedido responde 422 y no se crea ninguna asignación

#### Scenario: Cuenta que solo reenvió
- **WHEN** una administradora asigna una cuenta activa que invitó otra administradora y cuya invitación ella solo reenvió
- **THEN** la asignación se crea y queda registrado que la creó ella

#### Scenario: Otra administradora la asigna
- **WHEN** una segunda administradora, que no invitó a la primera, asigna a la primera administradora como líder de una persona
- **THEN** la asignación se crea y queda registrado que la creó la segunda administradora

#### Scenario: Persona inactiva
- **WHEN** una administradora abre la ficha de administración de una persona inactiva y después envía un pedido para asignarle un líder
- **THEN** no se le ofrece asignar, la respuesta es 422 y no se crea ninguna asignación

### Requirement: Registro de quién crea cada asignación
Cada asignación creada desde la vista de administración MUST registrar la
cuenta administradora que la creó, y ese registro MUST NOT cambiar al
terminarla. La ficha de administración SHALL mostrar, junto a cada
asignación, quién la creó, o que no hay registro si se creó por un
procedimiento interno.

#### Scenario: Asignación creada desde la administración
- **WHEN** una administradora asigna un líder y después termina esa asignación
- **THEN** la ficha de administración muestra, en la asignación terminada, que la creó esa administradora

#### Scenario: Asignación de un procedimiento interno
- **WHEN** una administradora abre la ficha de una persona cuya asignación creó la carga de datos ficticios
- **THEN** la asignación se muestra con la indicación de que no hay registro de quién la creó

### Requirement: Asignación activa repetida
Si al asignar ya existe una asignación activa para el mismo líder y la
misma persona, la aplicación MUST NOT crear otra, también cuando dos
pedidos llegan a la vez, y SHALL responder 422 con la ficha y «<Nombre> ya
está asignado a esta persona.»: junto al selector si quedan líderes
elegibles, o en el resumen accesible, sin selector vacío, si no queda
ninguno. Una cuenta desactivada o inexistente MUST NOT asignarse y SHALL
responderse igual.

#### Scenario: Pedido repetido
- **WHEN** una administradora envía dos veces la asignación del mismo líder a la misma persona
- **THEN** queda una sola asignación activa y la segunda respuesta es 422 con la ficha que informa que ese líder ya está asignado

#### Scenario: Pedido repetido sin otros líderes elegibles
- **WHEN** la única cuenta elegible ya está asignada a la persona y una administradora vuelve a enviar su asignación
- **THEN** la respuesta es 422, queda una sola asignación activa, el resumen accesible de la ficha muestra «<Nombre> ya está asignado a esta persona.» y la ficha no muestra el selector vacío ni «Asignar»

### Requirement: Terminar una asignación
Una administradora SHALL poder terminar una asignación activa. Terminarla
SHALL fijar su fecha de fin en ese momento y MUST NOT borrarla, ni cambiar
el estado de la persona o de la cuenta. Terminar una asignación ya
terminada MUST NOT cambiar su fecha de fin y SHALL volver a la ficha de
administración sin error. Reasignar después SHALL crear una asignación
nueva.

#### Scenario: Terminar y perder el acceso
- **WHEN** una administradora termina la asignación de un líder con una persona sobre la que ese líder escribió una entrada
- **THEN** la asignación figura como terminada, el líder ya no ve a la persona en «Personas» y su ficha le responde 404, y sigue abriendo su propia entrada

#### Scenario: Terminar dos veces
- **WHEN** una administradora envía dos veces «Terminar asignación» sobre la misma asignación
- **THEN** la fecha de fin es la del primer envío, la asignación se conserva y el segundo envío vuelve a la ficha de administración sin error ni aviso de éxito

### Requirement: Administración en pantalla angosta
A 375 px de ancho, el listado, la ficha y los formularios de administración
SHALL verse sin desplazamiento horizontal de la página, y sus controles,
enlaces y botones SHALL medir al menos 44 px de alto.

#### Scenario: Ficha de administración a 375 px
- **WHEN** una administradora abre la ficha de administración de una persona con dos asignaciones activas en una ventana de 375 px
- **THEN** la página no se desplaza en horizontal y «Editar», el selector de líder, «Asignar» y cada «Terminar asignación» miden al menos 44 px de alto

### Requirement: Dar de baja una persona
En la ficha de administración de una persona activa, una administradora
activa SHALL poder darla de baja, después de una confirmación del
navegador. La baja SHALL dejar a la persona inactiva, MUST conservar sus
asignaciones activas sin terminarlas y MUST NOT borrar a la persona, sus
asignaciones, sus entradas ni sus datos. Después SHALL volver a la ficha
de administración, que muestra el estado «Inactiva».

#### Scenario: Baja de una persona con un líder asignado
- **WHEN** una administradora da de baja, desde su ficha de administración, a una persona activa con un líder asignado y entradas de ese líder
- **THEN** la persona queda inactiva, sigue existiendo con sus datos, sus entradas y la asignación activa del líder, sin fecha de fin; la ficha y el listado de administración la muestran como «Inactiva», y el líder ya no la ve en «Personas» y recibe 404 al pedir su ficha, también por URL directa

#### Scenario: Confirmación antes de la baja
- **WHEN** una administradora pulsa «Dar de baja» en la ficha de administración y cancela la confirmación del navegador
- **THEN** no se envía ningún pedido y la persona sigue activa

#### Scenario: El autor conserva la lectura
- **WHEN** una persona es dada de baja y el autor de una entrada sobre ella abre el detalle de esa entrada por URL directa
- **THEN** la ve, pero no puede editarla ni crear entradas nuevas sobre la persona

#### Scenario: Líder por URL directa
- **WHEN** un líder sin rol de administrador, que tiene asignada a la persona, envía por URL directa un pedido para darla de baja
- **THEN** la respuesta es 404 y la persona sigue activa

### Requirement: Reactivar una persona
En la ficha de administración de una persona inactiva, una administradora
activa SHALL poder reactivarla, sin confirmación. La reactivación SHALL
dejar a la persona activa y SHALL volver a la ficha de administración, que
muestra el estado «Activa» y vuelve a ofrecer asignar un líder. Los
líderes cuyas asignaciones siguieron activas durante la baja SHALL
recuperar el acceso que les dan las reglas vigentes, sin otro paso.

#### Scenario: Reactivar y volver a asignar
- **WHEN** una administradora reactiva, desde su ficha de administración, a una persona inactiva
- **THEN** la persona queda activa, la ficha y el listado de administración la muestran como «Activa», y la ficha vuelve a ofrecer asignar un líder

#### Scenario: Los líderes recuperan el acceso
- **WHEN** una administradora reactiva a una persona inactiva que conserva la asignación activa de un líder
- **THEN** el líder vuelve a verla en «Personas» y a abrir su ficha, con sus propias entradas, y puede crear entradas nuevas sobre ella

#### Scenario: Líder por URL directa
- **WHEN** un líder sin rol de administrador envía por URL directa un pedido para reactivar a una persona inactiva
- **THEN** la respuesta es 404 y la persona sigue inactiva

### Requirement: Baja y reactivación repetidas y sin feedback
Dar de baja a una persona que ya está inactiva, o reactivar a una que ya
está activa, MUST NOT cambiar nada y SHALL volver a su ficha de
administración sin error. Las dos acciones MUST NOT leer ni mostrar
entradas, resúmenes ni conteos de entradas.

#### Scenario: Baja repetida
- **WHEN** una administradora envía un pedido para dar de baja a una persona que ya está inactiva
- **THEN** la persona no cambia y la respuesta vuelve a su ficha de administración sin error

#### Scenario: Reactivación repetida
- **WHEN** una administradora envía un pedido para reactivar a una persona que ya está activa
- **THEN** la persona no cambia y la respuesta vuelve a su ficha de administración sin error

#### Scenario: Sin feedback
- **WHEN** una administradora sin asignación da de baja y después reactiva a una persona sobre la que dos líderes tienen entradas
- **THEN** ni la ficha ni los avisos muestran texto, conteos ni fechas de esas entradas
