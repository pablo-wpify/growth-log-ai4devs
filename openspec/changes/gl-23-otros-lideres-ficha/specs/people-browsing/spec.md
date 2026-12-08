## MODIFIED Requirements

### Requirement: Ficha con datos mínimos
La ficha de una persona del alcance SHALL mostrar su nombre, su rol y su
equipo, o la indicación de que falta uno, y un enlace de vuelta a
«Personas». Además SHALL ofrecer «Captura rápida» y el resumen y la
cronología de las entradas visibles para la cuenta, según
`feedback-summary`. SHALL mostrar los nombres de los demás líderes
activos asignados a la persona (1.18, T4.2). MUST NOT mostrar sus datos de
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
- **THEN** ve «Otros líderes:» con el nombre del otro, sin su correo ni sus entradas privadas (PT-12)

#### Scenario: Quiénes se nombran
- **WHEN** la persona tiene además una cuenta invitada, una desactivada y un líder con la asignación terminada
- **THEN** la ficha no nombra a ninguno de ellos ni a la cuenta que mira, y los demás aparecen ordenados por nombre

#### Scenario: Administradora asignada
- **WHEN** una cuenta administradora tiene una asignación activa con la persona
- **THEN** los otros líderes de la persona la ven nombrada como líder

#### Scenario: Sin otros líderes
- **WHEN** la cuenta que mira es la única con una asignación activa con la persona
- **THEN** la ficha no muestra «Otros líderes:»
