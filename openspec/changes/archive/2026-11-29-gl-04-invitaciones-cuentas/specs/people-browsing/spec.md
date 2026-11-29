## MODIFIED Requirements

### Requirement: Navegación con sesión
Toda página con sesión SHALL mostrar una cabecera con el nombre de la
aplicación, el enlace «Personas», el nombre de la cuenta y la acción
«Cerrar sesión». Solo para una cuenta administradora activa, la cabecera
SHALL mostrar además el enlace «Administración», que lleva al listado de
cuentas. Las páginas sin sesión MUST NOT mostrarla. Tras iniciar sesión,
la página de inicio SHALL ser el listado «Personas».

#### Scenario: Después de iniciar sesión
- **WHEN** una cuenta activa inicia sesión
- **THEN** llega al listado «Personas» y la cabecera muestra «Personas», su nombre y «Cerrar sesión»

#### Scenario: Página de inicio de sesión
- **WHEN** se pide el formulario de inicio de sesión sin sesión
- **THEN** la página no muestra la cabecera de navegación

#### Scenario: Cabecera de una administradora
- **WHEN** una administradora abre «Personas» y sigue el enlace «Administración»
- **THEN** la cabecera muestra «Personas», «Administración», su nombre y «Cerrar sesión», y el enlace lleva al listado de cuentas

#### Scenario: Cabecera de un líder
- **WHEN** un líder sin rol de administrador abre «Personas»
- **THEN** la cabecera no muestra «Administración»

### Requirement: Solo lectura y sin funciones inexistentes
El listado «Personas» MUST NOT ofrecer formularios ni acciones salvo
«Cerrar sesión», la búsqueda, el filtro, el orden, «Limpiar filtros» y
«Registrar la primera». La ficha MUST NOT ofrecer más acciones que
«Cerrar sesión», «Captura rápida», «+ Feedback» con su formulario y los
enlaces de la cronología a las entradas propias. El enlace
«Administración» de la cabecera se rige por «Navegación con sesión».
Ninguna de las dos MUST anunciar compartir, filtros de entradas ni feed.

#### Scenario: Acciones disponibles
- **WHEN** un líder abre el listado «Personas»
- **THEN** solo tiene «Cerrar sesión», la búsqueda, el filtro por equipo y el orden; además, «Limpiar filtros» si hay una búsqueda o un filtro activos, y «Registrar la primera» en las personas sin entradas. No hay enlaces para crear, editar o asignar personas

#### Scenario: Acciones disponibles en la ficha
- **WHEN** un líder abre una ficha
- **THEN** el único formulario es «Cerrar sesión», los accesos para registrar feedback son «Captura rápida» y «+ Feedback», y no hay compartir, filtros ni enlaces de administración
