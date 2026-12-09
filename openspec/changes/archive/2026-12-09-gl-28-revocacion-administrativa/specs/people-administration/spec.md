## MODIFIED Requirements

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
