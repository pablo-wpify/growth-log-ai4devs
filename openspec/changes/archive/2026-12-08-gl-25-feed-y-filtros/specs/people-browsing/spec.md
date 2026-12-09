## ADDED Requirements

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

## MODIFIED Requirements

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
