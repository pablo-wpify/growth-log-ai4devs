# people-browsing Specification

## Purpose
Define la navegación con sesión, el listado de personas asignadas, el
estado vacío, la ficha con datos mínimos y la respuesta ante una persona
fuera del alcance, de solo lectura y sin funciones que todavía no existen.

## Requirements

### Requirement: Navegación con sesión
Toda página con sesión SHALL mostrar una cabecera con el nombre de la
aplicación, los enlaces «Personas» y «Feedback» (GL-25), el nombre de la
cuenta y la acción «Cerrar sesión». Solo para una cuenta administradora activa, la cabecera
SHALL mostrar además el enlace «Administración», que lleva a la
administración de personas. Las páginas sin sesión
MUST NOT mostrarla. Tras iniciar sesión, la página de inicio SHALL ser el
listado «Personas».

#### Scenario: Después de iniciar sesión
- **WHEN** una cuenta activa inicia sesión
- **THEN** llega al listado «Personas» y la cabecera muestra «Personas», «Feedback», su nombre y «Cerrar sesión»

#### Scenario: Página de inicio de sesión
- **WHEN** se pide el formulario de inicio de sesión sin sesión
- **THEN** la página no muestra la cabecera de navegación

#### Scenario: Cabecera de una administradora
- **WHEN** una administradora abre «Personas»
- **THEN** la cabecera muestra «Personas», «Feedback», «Administración», su nombre y «Cerrar sesión»

#### Scenario: Cabecera de un líder
- **WHEN** un líder sin rol de administrador abre «Personas»
- **THEN** la cabecera no muestra «Administración»

### Requirement: Listado de personas asignadas
El listado «Personas» SHALL mostrar exactamente las personas del alcance de
la cuenta definido por la spec `authorization`: activas y con una
asignación activa de esa cuenta (1.14). Por defecto MUST ordenarlas por
nombre y, en empate, por identificador (1.14). Cada fila SHALL mostrar el
nombre como texto principal y, en una segunda línea, «rol · equipo». Ser
administrador MUST NOT agregar personas ni entradas.

#### Scenario: Líder con varias personas
- **WHEN** un líder con asignaciones activas con dos personas activas, una asignación terminada con otra y una asignación activa con una persona inactiva abre «Personas»
- **THEN** ve solo las dos personas activas asignadas, ordenadas por nombre, con el nombre en la primera línea y «rol · equipo» en la segunda

#### Scenario: Administradora asignada
- **WHEN** una cuenta administradora con una sola asignación activa abre «Personas»
- **THEN** ve solo esa persona

#### Scenario: Conteo de entradas listas
- **WHEN** un líder tiene dos entradas listas y un borrador sobre una persona, una entrada lista sobre otra, solo un borrador sobre una tercera y ninguna entrada sobre una cuarta, y abre «Personas»
- **THEN** la primera muestra «2 entradas listas · 1 borrador», la segunda «1 entrada lista», la tercera «Sin entradas listas · 1 borrador» y la cuarta «Sin entradas todavía»

#### Scenario: Conteo con otro líder de la misma persona
- **WHEN** otro líder asignado a la misma persona tiene sobre ella una entrada lista y un borrador, y el líder, sin entradas sobre ella, abre «Personas»
- **THEN** esa persona muestra «Sin entradas todavía»

### Requirement: Estado vacío
Si la cuenta no tiene personas en su alcance, el listado SHALL mostrar un
mensaje que explica que no tiene personas asignadas, sin búsqueda, filtro,
orden ni otras acciones (1.16). Este estado MUST distinguirse del de una
persona sin entradas, que aparece en el listado con «Sin entradas
todavía».

#### Scenario: Líder sin asignaciones
- **WHEN** un líder sin asignaciones activas abre «Personas»
- **THEN** ve el mensaje de que no tiene personas asignadas, ninguna persona y ningún control de búsqueda, filtro u orden

#### Scenario: Administradora sin asignaciones
- **WHEN** una cuenta administradora sin asignaciones abre «Personas»
- **THEN** ve el mismo mensaje y ninguna persona

#### Scenario: Persona sin entradas
- **WHEN** un líder con una sola persona asignada, sin entradas sobre ella, abre «Personas»
- **THEN** ve esa persona con «Sin entradas todavía» y no ve el mensaje de que no tiene personas asignadas

### Requirement: Ficha con datos mínimos
La ficha de una persona del alcance SHALL mostrar su nombre, su rol y su
equipo, o la indicación de que falta uno, y un enlace de vuelta a
«Personas». Además SHALL ofrecer «Captura rápida» y el resumen y la
cronología de las entradas visibles para la cuenta, según
`feedback-summary`. SHALL mostrar los nombres de los demás líderes
activos asignados a la persona. MUST NOT mostrar sus datos de
contacto, entradas de otras cuentas sin compartición vigente ni datos que
ningún criterio vigente pida.

#### Scenario: Ficha de una persona asignada
- **WHEN** un líder abre la ficha de una persona que tiene asignada
- **THEN** ve su nombre, su rol, su equipo, el enlace a «Personas», «Captura rápida», el resumen y la cronología de sus propias entradas, y no ve las entradas de los otros líderes de esa persona

#### Scenario: Ficha con una entrada recibida
- **WHEN** otro líder compartió con el líder una entrada lista sobre la persona y el líder abre la ficha
- **THEN** ve esa entrada en el resumen y la cronología como recibida

#### Scenario: Otros líderes de la persona
- **WHEN** dos líderes activos tienen una asignación activa con la misma persona y uno abre su ficha
- **THEN** ve «Otros líderes:» con el nombre del otro, sin su correo ni sus entradas privadas (1.18, T4.2, PT-12)

#### Scenario: Quiénes se nombran
- **WHEN** la persona tiene además una cuenta invitada, una desactivada y un líder con la asignación terminada
- **THEN** la ficha no nombra a ninguno de ellos ni a la cuenta que mira, y los demás aparecen ordenados por nombre

#### Scenario: Administradora asignada
- **WHEN** una cuenta administradora tiene una asignación activa con la persona
- **THEN** los otros líderes de la persona la ven nombrada como líder

#### Scenario: Sin otros líderes
- **WHEN** la cuenta que mira es la única con una asignación activa con la persona
- **THEN** la ficha no muestra «Otros líderes:»

### Requirement: Persona fuera del alcance
La ficha de una persona fuera del alcance de la cuenta SHALL responder con
el estado 404 y la misma página que ante una persona inexistente, sin datos
de la persona, también cuando se pide por URL directa.

#### Scenario: Persona sin asignación
- **WHEN** un líder pide por URL directa la ficha de una persona con la que no tiene asignación
- **THEN** la respuesta es 404, igual que para una persona inexistente, y no contiene su nombre

#### Scenario: Persona inactiva
- **WHEN** un líder con asignación activa pide la ficha de una persona inactiva
- **THEN** la respuesta es 404, igual que para una persona inexistente

#### Scenario: Asignación terminada
- **WHEN** un líder cuya asignación con una persona terminó pide su ficha
- **THEN** la respuesta es 404, igual que para una persona inexistente

#### Scenario: Administradora sin asignación
- **WHEN** una cuenta administradora sin asignación con una persona pide su ficha
- **THEN** la respuesta es 404, igual que para una persona inexistente

### Requirement: Solo lectura y sin funciones inexistentes
El listado «Personas» MUST NOT ofrecer formularios ni acciones salvo
«Cerrar sesión», la búsqueda, el filtro, el orden, «Limpiar filtros» y
«Registrar la primera». La ficha MUST NOT ofrecer más acciones que
«Cerrar sesión», «Captura rápida», «+ Feedback» con su formulario, los
filtros de la cronología (GL-25) y los enlaces de la cronología al
detalle de cada entrada visible. Crear, editar o asignar personas, solo
en la administración. Ninguna de las dos MUST ofrecer compartir.

#### Scenario: Acciones disponibles
- **WHEN** un líder abre el listado «Personas»
- **THEN** solo tiene «Cerrar sesión», la búsqueda, el filtro por equipo y el orden; además, «Limpiar filtros» si hay una búsqueda o un filtro activos, y «Registrar la primera» en las personas sin entradas propias. No hay enlaces para crear, editar o asignar personas

#### Scenario: Acciones disponibles en la ficha
- **WHEN** un líder abre una ficha
- **THEN** el único formulario es «Cerrar sesión», los accesos para registrar feedback son «Captura rápida» y «+ Feedback», y los filtros de la cronología no son un formulario, y no hay compartir ni enlaces de administración

### Requirement: Aviso de privacidad en la ficha
La ficha de una persona del alcance SHALL mostrar una sola vez, con un
tratamiento discreto y debajo de sus datos, el aviso breve «Ves solo a
quienes tenés asignados y las entradas que podés ver», el mismo que el
listado. MUST NOT mostrar un panel «Quién ve qué». Las etiquetas de cada
entrada que exige `feedback-capture` («… · solo vos», «Lista · compartida
con N» y «Compartida por <Autor> · solo lectura») SHALL conservarse.

#### Scenario: Aviso en la ficha
- **WHEN** un líder abre la ficha de una persona que tiene asignada
- **THEN** ve una sola vez «Ves solo a quienes tenés asignados y las entradas que podés ver», y no hay un panel «Quién ve qué»

#### Scenario: Aviso y etiquetas por entrada
- **WHEN** un líder con un borrador y una entrada lista sobre una persona abre su ficha
- **THEN** ve el aviso una sola vez y, en la cronología, «Borrador · solo vos · fuera del resumen» y «Lista · solo vos»

### Requirement: Conteos de entradas en el listado
Después de «rol · equipo», cada fila SHALL mostrar las entradas de la
cuenta sobre esa persona:
- sin entradas listas visibles ni borradores propios: «Sin entradas
  todavía»;
- con borradores propios y sin entradas listas visibles: «Sin entradas
  listas · N borradores»;
- con entradas listas visibles: «N entradas listas» y, si además hay
  borradores propios, «· N borradores».

Con una sola, en singular: «1 entrada lista», «1 borrador».

#### Scenario: Conteos en singular y en plural
- **WHEN** un líder tiene una entrada lista y un borrador sobre una persona, y tres entradas listas y dos borradores sobre otra, y abre «Personas»
- **THEN** la primera muestra «1 entrada lista · 1 borrador» y la segunda «3 entradas listas · 2 borradores»

### Requirement: Conteos limitados a lo visible para la cuenta
En los conteos del listado, las entradas listas MUST ser solo las del
alcance de entradas de la cuenta: las propias y las compartidas con ella
vigentes (1.15); los borradores, solo los propios. Una entrada de otro
líder sin compartición vigente con la cuenta, también revocada o con la
asignación ligada terminada, MUST NOT cambiar los conteos.

#### Scenario: Entradas de otro líder sobre una persona con entradas propias
- **WHEN** un líder tiene una entrada lista sobre una persona, otro líder asignado a la misma persona tiene sobre ella dos entradas listas y un borrador, y el primero abre «Personas»
- **THEN** esa persona muestra «1 entrada lista», sin borradores

#### Scenario: Entrada recibida y después revocada
- **WHEN** otro líder comparte con el líder una entrada lista sobre una persona sin entradas propias, el líder abre «Personas», y después el autor revoca la compartición y el líder vuelve a abrir «Personas»
- **THEN** primero la fila muestra «1 entrada lista», y después «Sin entradas todavía»

### Requirement: Fila del listado navegable con teclado
Cada fila SHALL abrir la ficha de su persona con un único enlace de fila
completa, cuyo nombre accesible es el nombre de la persona. Al recibir el
foco con el teclado, la fila SHALL mostrar un foco visible. La fila MUST
NOT anidar enlaces ni botones dentro de ese enlace: «Registrar la
primera», cuando existe, SHALL ser un enlace independiente, alcanzable con
el teclado después del de la persona.

#### Scenario: Recorrido con el teclado
- **WHEN** un líder recorre el listado con Tab
- **THEN** cada fila recibe el foco una vez en el enlace de la persona, con un foco visible alrededor de la fila; en una persona sin entradas, el Tab siguiente va a «Registrar la primera», y Enter abre la ficha o la captura, según el enlace

#### Scenario: Sin enlaces anidados
- **WHEN** se inspecciona una fila con «Registrar la primera»
- **THEN** ese enlace no está dentro del enlace a la ficha y la fila no tiene otros controles anidados

### Requirement: Fecha del último hecho
Con al menos una entrada lista visible sobre la persona, la fila SHALL
mostrar «Último hecho: <fecha>», con la fecha del hecho más reciente entre
las entradas listas del alcance de entradas de la cuenta. Sin entradas
listas visibles, MUST NOT mostrar ninguna fecha. Los borradores y las
entradas fuera del alcance MUST NOT influir en esa fecha.

#### Scenario: Fecha con entradas listas y un borrador
- **WHEN** un líder tiene sobre una persona dos entradas listas, con fecha del hecho 12/03/2026 y 20/05/2026, y un borrador con fecha del hecho 08/06/2026
- **THEN** la fila muestra «Último hecho: 20/05/2026»

#### Scenario: Sin fecha con solo borradores
- **WHEN** un líder tiene sobre una persona solo un borrador
- **THEN** la fila no muestra «Último hecho»

#### Scenario: Fecha con otro líder de la misma persona
- **WHEN** otro líder asignado a la misma persona tiene sobre ella una entrada lista con una fecha del hecho posterior a la última del líder
- **THEN** la fila del líder muestra la fecha de su propia entrada lista más reciente

### Requirement: Búsqueda y filtro del listado
Con al menos una persona en el alcance, el listado SHALL ofrecer una
búsqueda por nombre y un filtro por equipo. Los dos MUST actuar solo sobre
las personas activas asignadas que ya muestra el listado. La búsqueda
SHALL admitir coincidencias parciales, sin distinguir mayúsculas ni
acentos. El filtro MUST ofrecer solo «Todos», los equipos de esas personas
y, si alguna no tiene equipo, «Sin equipo indicado». Con búsqueda o
filtro activos, haya o no resultados, SHALL ofrecer «Limpiar filtros».

#### Scenario: Búsqueda por nombre
- **WHEN** un líder con «Ada Ejemplo» y «Carla Muestra» asignadas busca «Ada»
- **THEN** el listado muestra solo «Ada Ejemplo»

#### Scenario: Búsqueda parcial sin mayúsculas ni acentos
- **WHEN** un líder con «Inés Prueba» y «Carla Muestra» asignadas busca «ines» o «PRU»
- **THEN** el listado muestra solo «Inés Prueba»

#### Scenario: Persona sin equipo
- **WHEN** un líder tiene asignadas una persona de «Equipo Faro» y otra sin equipo
- **THEN** el filtro ofrece «Todos», «Equipo Faro» y «Sin equipo indicado», y al elegir «Sin equipo indicado» muestra solo la persona sin equipo

#### Scenario: Sin «Sin equipo indicado» cuando todas tienen equipo
- **WHEN** todas las personas asignadas al líder tienen equipo
- **THEN** el filtro no ofrece «Sin equipo indicado»

#### Scenario: Equipos del filtro
- **WHEN** un líder tiene asignadas personas de «Equipo Faro» y «Equipo Norte», y existe otra persona activa de «Equipo Brújula» que no tiene asignada
- **THEN** el filtro ofrece «Todos», «Equipo Faro» y «Equipo Norte», y no ofrece «Equipo Brújula»

#### Scenario: Búsqueda sin ampliar el alcance
- **WHEN** un líder busca el nombre de una persona activa que no tiene asignada
- **THEN** esa persona no aparece

### Requirement: Orden por hechos más recientes
El listado SHALL ofrecer un orden con «Nombre», el predeterminado, y
«Hechos más recientes». Este último SHALL ordenar de la fecha del último
hecho más reciente a la más antigua, según el requisito «Fecha del último
hecho». Las personas sin entradas listas visibles SHALL ir al final. Los
empates, también entre las personas sin entradas listas visibles,
SHALL resolverse por nombre y después por identificador. Los borradores
MUST NOT intervenir.

#### Scenario: Orden con borradores y otro líder
- **WHEN** un líder tiene una entrada lista del 20/05/2026 sobre una persona, una del 01/04/2026 sobre otra y solo un borrador del 08/06/2026 sobre una tercera, otro líder tiene una entrada lista del 10/06/2026 sobre la segunda, y el líder elige «Hechos más recientes»
- **THEN** el orden es la primera, la segunda y la tercera

#### Scenario: Empate en la fecha del último hecho
- **WHEN** dos personas tienen la misma fecha del último hecho y el líder elige «Hechos más recientes»
- **THEN** aparecen por nombre y, si el nombre coincide, por identificador

#### Scenario: Orden predeterminado
- **WHEN** un líder abre «Personas» sin elegir un orden
- **THEN** el listado está ordenado por nombre

### Requirement: Sin resultados de búsqueda o filtro
Si la búsqueda o el filtro no dejan ninguna persona, el listado SHALL
mostrar «Ninguna persona coincide con la búsqueda o el filtro» y la
acción «Limpiar filtros». «Limpiar filtros» SHALL borrar la búsqueda y el
filtro por equipo y MUST conservar el orden elegido. Este estado MUST
distinguirse del estado vacío.

#### Scenario: Sin resultados
- **WHEN** un líder busca un nombre que no coincide con ninguna persona asignada
- **THEN** ve «Ninguna persona coincide con la búsqueda o el filtro» y «Limpiar filtros», no ve el mensaje de que no tiene personas asignadas, y al usar «Limpiar filtros» vuelven todas sus personas

#### Scenario: Limpiar filtros conserva el orden
- **WHEN** un líder eligió «Hechos más recientes», filtró por un equipo y usa «Limpiar filtros»
- **THEN** la búsqueda queda vacía, el filtro vuelve a «Todos» y el listado sigue ordenado por «Hechos más recientes»

### Requirement: Búsqueda, filtro y orden en el navegador
La búsqueda, el filtro y el orden SHALL aplicarse en el navegador sobre
las filas que el servidor ya mostró con el alcance de la cuenta, sin
pedir otras personas ni entradas. MUST NOT agregarse a la URL ni
conservarse al recargar: al recargar, el listado vuelve a mostrar todas
las personas por nombre. Sin JavaScript, el listado SHALL mostrar todas
las personas por nombre y no los controles.

#### Scenario: Búsqueda sin cambiar la URL
- **WHEN** un líder busca un nombre y filtra por un equipo
- **THEN** la URL no cambia y no se hace ninguna petición nueva al servidor

#### Scenario: Recargar la página
- **WHEN** un líder con una búsqueda, un filtro y el orden «Hechos más recientes» recarga «Personas»
- **THEN** ve todas sus personas, ordenadas por nombre, con la búsqueda vacía y el filtro en «Todos»

#### Scenario: Sin JavaScript
- **WHEN** un líder abre «Personas» sin JavaScript
- **THEN** ve todas sus personas ordenadas por nombre y no ve la búsqueda, el filtro ni el orden

### Requirement: Total de personas y aviso de privacidad
Con personas asignadas, «Personas» SHALL mostrar una vez, bajo el
título y discretamente, el total («1 persona que acompañás» o «N
personas que acompañás») y el aviso «Ves solo a quienes tenés asignados
y las entradas que podés ver». El total y el aviso SHALL ir en líneas
separadas, con el total arriba y sin separador. El total MUST contar
las personas asignadas del alcance, sin variar con la búsqueda ni el
filtro. Sin asignaciones, el mensaje vacío de 1.16 SHALL reemplazarlos.

#### Scenario: Total y aviso
- **WHEN** un líder con tres personas asignadas abre «Personas» y filtra por un equipo con una sola
- **THEN** ve una vez «3 personas que acompañás» y el aviso, antes y después de filtrar

#### Scenario: Total y aviso en líneas separadas
- **WHEN** un líder con personas asignadas abre «Personas» a 1280 px y a 375 px
- **THEN** el total ocupa su propia línea, el aviso empieza en la línea siguiente y entre los dos no hay «·»

#### Scenario: Sin total en el estado vacío
- **WHEN** un líder sin asignaciones activas abre «Personas»
- **THEN** ve solo el mensaje de que no tiene personas asignadas, sin total ni aviso

### Requirement: Listado en pantalla angosta
A 375 px de ancho, el listado SHALL verse sin desplazamiento horizontal.
La búsqueda, el filtro y el orden SHALL apilarse a todo el ancho. En cada
fila, el nombre y «rol · equipo» SHALL quedar arriba, y los conteos, la
fecha y «Registrar la primera», debajo. Los controles y los enlaces SHALL
medir al menos 44 px de alto.

#### Scenario: Listado a 375 px
- **WHEN** un líder con tres personas, una sin entradas, abre «Personas» en una ventana de 375 px
- **THEN** la página no se desplaza en horizontal, los controles quedan uno debajo del otro y «Registrar la primera» mide al menos 44 px de alto

### Requirement: «Registrar la primera» como acción secundaria
«Registrar la primera» SHALL verse como una acción secundaria pequeña,
con un borde visible, distinta del enlace de la fila y de la píldora del
conteo. MUST NOT presentarse como acción principal ni ocupar el ancho de
la fila. SHALL medir al menos 44 px de alto y conservar su texto y su
nombre accesible.

#### Scenario: Acción distinta de la fila y del conteo
- **WHEN** un líder abre «Personas» con una persona sin entradas
- **THEN** «Registrar la primera» tiene un borde visible, mide al menos 44 px de alto, no tiene el fondo de la píldora «Sin entradas todavía» ni el de un botón principal, y es más angosta que la fila

#### Scenario: Comportamiento sin cambios
- **WHEN** un líder elige «Registrar la primera» en una persona sin entradas
- **THEN** llega a la misma captura que antes de este cambio, con la misma autorización y la vuelta a la ficha que pide `feedback-capture`

### Requirement: Detalles de la fila en pantalla ancha
Desde 40 rem de ancho, la fecha del último hecho, el conteo y, cuando
exista, «Registrar la primera» SHALL ubicarse a la derecha del nombre y
de «rol · equipo», antes del chevron. Más angosto, SHALL quedar debajo,
según «Listado en pantalla angosta». La ubicación MUST NOT cambiar el
orden de foco ni el enlace de la fila.

#### Scenario: Fila a 1280 px
- **WHEN** un líder con una persona sin entradas abre «Personas» a 1280 px
- **THEN** en esa fila, «Sin entradas todavía» y «Registrar la primera» están a la derecha del nombre y de «rol · equipo»

#### Scenario: Fila a 375 px
- **WHEN** un líder con una persona sin entradas abre «Personas» a 375 px
- **THEN** «Sin entradas todavía» y «Registrar la primera» están debajo de «rol · equipo» y la página no se desplaza en horizontal

#### Scenario: Corte en 40 rem
- **WHEN** un líder con una persona sin entradas abre «Personas» en una ventana de 640 px (40 rem) y en otra de 639 px de ancho
- **THEN** a 640 px «Sin entradas todavía» y «Registrar la primera» están a la derecha del nombre y de «rol · equipo»; a 639 px están debajo de «rol · equipo», y en los dos anchos la página no se desplaza en horizontal

#### Scenario: Orden de foco
- **WHEN** un líder recorre con Tab una fila con «Registrar la primera» a 1280 px
- **THEN** el foco pasa primero por el enlace de la persona y después por «Registrar la primera», como a 375 px

### Requirement: Entradas visibles y entradas propias en el listado
En el listado, los conteos de entradas listas, «Último hecho» y el orden
«Hechos más recientes» SHALL usar las entradas visibles para la cuenta:
las propias y las compartidas con ella vigentes. Los borradores y
«Registrar la primera» SHALL depender solo de las entradas propias. Una
entrada recibida, de solo lectura, MUST NOT ocultar «Registrar la
primera».

#### Scenario: Una entrada recibida no oculta «Registrar la primera»
- **WHEN** otro líder compartió con el líder una entrada lista sobre una persona sobre la que el líder no tiene entradas propias, y el líder abre «Personas»
- **THEN** la fila de esa persona muestra «1 entrada lista», «Último hecho» con la fecha de esa entrada y «Registrar la primera»

#### Scenario: Con una entrada propia
- **WHEN** el líder tiene además un borrador propio sobre esa persona y vuelve a abrir «Personas»
- **THEN** la fila muestra «1 entrada lista · 1 borrador» y no muestra «Registrar la primera»

### Requirement: Entradas sobre personas que ya no acompaña
«Personas» SHALL mostrar, debajo del listado, la sección «Entradas sobre
personas que ya no acompañás» con las entradas propias, incluidos los
borradores, sobre personas con las que la cuenta ya no tiene una
asignación activa (AM-1, 4.14, P-92, P-93). Cada fila SHALL mostrar solo
el nombre de la persona, la fecha del hecho, el estado y el contexto
recortado a 80 caracteres (P-94), y SHALL enlazar al detalle de la
entrada. MUST NOT enlazar a la ficha ni mostrar otros datos de ella.

#### Scenario: Asignación terminada
- **WHEN** termina la asignación de un líder que tiene una entrada lista y un borrador sobre la persona, y abre «Personas»
- **THEN** ve la sección con las dos entradas, cada una con el nombre de la persona, la fecha del hecho, el estado y el contexto recortado, y enlaces solo a sus detalles

#### Scenario: Sin datos ni enlaces de la ficha
- **WHEN** el líder ve la sección
- **THEN** no aparecen el rol ni el equipo de la persona, ni enlaces a su ficha, ni acciones sobre las entradas

#### Scenario: Qué entradas no se listan
- **WHEN** el líder tiene entradas sobre una persona asignada, aunque esté inactiva, y otra cuenta tiene entradas sobre la persona cuya asignación terminó, una de ellas compartida con él
- **THEN** ninguna de esas entradas aparece en la sección

#### Scenario: Sin entradas sin asignación
- **WHEN** el líder no tiene entradas propias sobre personas sin asignación activa
- **THEN** la sección no aparece

#### Scenario: Reasignación
- **WHEN** el líder vuelve a quedar asignado a la persona
- **THEN** sus entradas sobre ella salen de la sección y vuelven a la ficha

### Requirement: Filtros de la cronología de la ficha
La cronología de la ficha SHALL ofrecer filtros por estado («Todos»,
«Listas», «Borradores»), señal y dimensión, que actúan en el navegador
sobre las entradas que el servidor ya mostró con el alcance de la cuenta,
sin recargar la página (4.6, P-96). Por defecto SHALL mostrar todas. Con
algún filtro activo SHALL ofrecer «Limpiar filtros» (4.7). Los filtros
MUST NOT cambiar el resumen por dimensión. Sin JavaScript, los controles
quedan ocultos y se ve la cronología completa.

#### Scenario: Filtrar la cronología
- **WHEN** un líder con una entrada lista positiva de Entrega y un borrador elige «Listas» y después la señal «Positivo»
- **THEN** la cronología muestra solo la entrada lista, sin recargar la página, y el resumen no cambia

#### Scenario: Limpiar y sin resultados
- **WHEN** los filtros no dejan ninguna entrada y el líder usa «Limpiar filtros»
- **THEN** primero ve «Ninguna entrada coincide con los filtros» y después la cronología completa
