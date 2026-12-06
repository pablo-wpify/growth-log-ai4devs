## ADDED Requirements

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

## MODIFIED Requirements

### Requirement: Ficha con datos mínimos
La ficha de una persona del alcance SHALL mostrar su nombre, su rol y su
equipo, o la indicación de que falta uno, y un enlace de vuelta a
«Personas». Además SHALL ofrecer «Captura rápida» y el resumen y la
cronología de las entradas visibles para la cuenta, según
`feedback-summary`. MUST NOT mostrar los nombres de otros líderes
asignados (P-85), entradas de otras cuentas sin compartición vigente ni
datos que ningún criterio vigente pida.

#### Scenario: Ficha de una persona asignada
- **WHEN** un líder abre la ficha de una persona que tiene asignada
- **THEN** ve su nombre, su rol, su equipo, el enlace a «Personas», «Captura rápida», el resumen y la cronología de sus propias entradas, y no ve los nombres de los otros líderes de esa persona ni sus entradas

#### Scenario: Ficha con una entrada recibida
- **WHEN** otro líder compartió con el líder una entrada lista sobre la persona y el líder abre la ficha
- **THEN** ve esa entrada en el resumen y la cronología como recibida, y no ve la lista de los otros líderes de la persona

### Requirement: Solo lectura y sin funciones inexistentes
El listado «Personas» MUST NOT ofrecer formularios ni acciones salvo
«Cerrar sesión», la búsqueda, el filtro, el orden, «Limpiar filtros» y
«Registrar la primera». La ficha MUST NOT ofrecer más acciones que
«Cerrar sesión», «Captura rápida», «+ Feedback» con su formulario y los
enlaces de la cronología al detalle de cada entrada visible. Crear,
editar o asignar personas, solo en la administración. Ninguna de las dos
MUST ofrecer compartir, filtros de entradas ni feed.

#### Scenario: Acciones disponibles
- **WHEN** un líder abre el listado «Personas»
- **THEN** solo tiene «Cerrar sesión», la búsqueda, el filtro por equipo y el orden; además, «Limpiar filtros» si hay una búsqueda o un filtro activos, y «Registrar la primera» en las personas sin entradas propias. No hay enlaces para crear, editar o asignar personas

#### Scenario: Acciones disponibles en la ficha
- **WHEN** un líder abre una ficha
- **THEN** el único formulario es «Cerrar sesión», los accesos para registrar feedback son «Captura rápida» y «+ Feedback», y no hay compartir, filtros ni enlaces de administración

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
