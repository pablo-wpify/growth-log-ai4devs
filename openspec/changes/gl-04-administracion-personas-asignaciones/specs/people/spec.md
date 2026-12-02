## MODIFIED Requirements

### Requirement: Persona acompañada
La aplicación SHALL registrar cada persona acompañada con un nombre
obligatorio y, de forma opcional, su rol y su equipo. Una administradora
SHALL poder crearlas y editarlas desde la vista de administración, según
la spec `people-administration`. El equipo SHALL ser un texto libre de la
persona, no una entidad propia.

#### Scenario: Persona sin nombre
- **WHEN** se intenta guardar una persona sin nombre
- **THEN** no se guarda

#### Scenario: Persona con rol y equipo
- **WHEN** se guarda una persona con nombre, rol y equipo
- **THEN** se conservan los tres datos
