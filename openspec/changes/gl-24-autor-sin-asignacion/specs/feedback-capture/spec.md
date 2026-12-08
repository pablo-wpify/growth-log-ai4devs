## MODIFIED Requirements

### Requirement: Detalle sin acceso a la ficha
Si el autor ya no puede abrir la ficha de la persona (asignación
terminada o persona inactiva), el detalle de su borrador o de su entrada
lista SHALL seguir disponible por URL directa con todos los campos. De la
persona MUST mostrar solo el nombre, y MUST NOT enlazar a la ficha ni
ofrecer acciones de escritura, salvo «Dejar de compartir» en sus
comparticiones vigentes (PP-9, AM-1, P-24, P-86). Con la asignación
terminada, el autor llega al detalle también desde «Personas» (GL-24).

#### Scenario: Asignación terminada
- **WHEN** termina la asignación del autor con la persona y el autor abre por URL directa el detalle de su borrador o de su entrada lista
- **THEN** ve todos los campos de su entrada y, de la persona, solo el nombre, sin enlace a la ficha, sin «Editar» y sin «Marcar como lista»

#### Scenario: Persona inactiva
- **WHEN** la persona pasa a inactiva y el autor abre por URL directa el detalle de su entrada
- **THEN** ve todos los campos de su entrada y, de la persona, solo el nombre, sin enlace a la ficha ni acciones de escritura

#### Scenario: Revocar sin asignación
- **WHEN** termina la asignación del autor y abre el detalle de su entrada lista con una compartición vigente
- **THEN** ve «Dejar de compartir» para esa compartición, sin «Editar», sin compartir y sin enlace a la ficha

#### Scenario: Llegar desde «Personas»
- **WHEN** termina la asignación del autor y abre una de sus entradas desde la sección de «Personas»
- **THEN** ve el detalle sin acceso a la ficha, con «Dejar de compartir» si tiene comparticiones vigentes
