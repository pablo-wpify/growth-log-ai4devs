## ADDED Requirements

### Requirement: Encabezado del inicio de sesión
Antes de los avisos y del formulario, la página SHALL mostrar en este
orden el nombre «Growth Log», el texto «Feedback privado para líderes.» y
el título «Iniciar sesión». El nombre MUST ser texto con
la tipografía de la página, sin logo, imagen ni cabecera de navegación. El
encabezado MUST NOT mencionar registro, invitaciones, Google ni otras
formas de acceso.

#### Scenario: Orden del encabezado
- **WHEN** se abre la página de inicio de sesión
- **THEN** se leen «Growth Log», «Feedback privado para líderes.» e «Iniciar sesión», en ese orden y antes del formulario

#### Scenario: Con un aviso de fallo
- **WHEN** un intento de inicio de sesión falla
- **THEN** el encabezado sigue antes del aviso, y el aviso antes del formulario

#### Scenario: Sin promesas de acceso
- **WHEN** se abre la página de inicio de sesión
- **THEN** no hay imagen, cabecera ni texto sobre registro, invitaciones o Google

### Requirement: Bloque alineado del inicio de sesión
El encabezado, los avisos y el formulario SHALL compartir el borde
izquierdo y el ancho máximo de 24 rem del formulario; por debajo de ese
ancho, ocupan el ancho disponible del contenedor.

#### Scenario: Escritorio
- **WHEN** se abre la página de inicio de sesión en una ventana de 1280 px, también con un aviso de fallo
- **THEN** el nombre, el texto, el título, el aviso y el formulario empiezan en el mismo borde izquierdo y ninguno mide más de 24 rem

## MODIFIED Requirements

### Requirement: Adaptación a pantallas angostas
A 375 px de ancho, la página de inicio de sesión MUST NOT tener
desplazamiento horizontal, y el encabezado, los campos y el botón SHALL
verse completos dentro de la página.

#### Scenario: Ventana de 375 px
- **WHEN** se abre la página de inicio de sesión en una ventana de 375 px de ancho, también con un aviso de error
- **THEN** el ancho del documento no supera el de la ventana y el encabezado, los campos y el botón entran completos
