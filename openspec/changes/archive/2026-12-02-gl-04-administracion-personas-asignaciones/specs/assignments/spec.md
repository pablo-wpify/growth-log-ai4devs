## MODIFIED Requirements

### Requirement: Asignación entre un líder y una persona
Una asignación SHALL vincular una cuenta líder con una persona, con una
fecha de inicio obligatoria. Está activa mientras no tenga fecha de fin.
La fecha de fin, si existe, MUST ser igual o posterior a la de inicio. Una
administradora SHALL poder crearlas y terminarlas desde la vista de
administración, según `people-administration`; terminar una asignación
MUST conservarla con su fecha de fin. Las creadas desde esa vista MUST
registrar la cuenta que las creó.

#### Scenario: Asignación sin líder o sin persona
- **WHEN** se intenta guardar una asignación sin cuenta líder o sin persona
- **THEN** la base la rechaza

#### Scenario: Fin anterior al inicio
- **WHEN** se intenta guardar una asignación cuya fecha de fin es anterior a la de inicio
- **THEN** la base la rechaza

#### Scenario: Asignación terminada
- **WHEN** se termina una asignación activa
- **THEN** la asignación se conserva con su fecha de fin y deja de estar activa

#### Scenario: Asignación creada desde la administración
- **WHEN** una administradora crea una asignación desde la vista de administración
- **THEN** la asignación guarda la cuenta de esa administradora como quien la creó
