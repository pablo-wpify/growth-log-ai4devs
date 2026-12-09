## MODIFIED Requirements

### Requirement: La administración no lee feedback
La vista de administración MUST NOT mostrar ni consultar entradas,
resúmenes, conteos de entradas ni fechas de hechos; de una compartición
SHALL mostrar solo los metadatos de `entry-sharing`, sin consultar
entradas. Una administradora SHALL leer entradas solo por las reglas de
autoría, asignación y compartición de cualquier líder, y la ficha de líder
de una persona sin asignación activa MUST responderle 404 (PT-1, PT-10).

#### Scenario: Persona con entradas de otros líderes
- **WHEN** una administradora sin asignación abre la ficha de administración de una persona sobre la que dos líderes tienen entradas listas y borradores
- **THEN** ve los datos y las asignaciones de la persona, pero ningún texto, conteo, resumen ni fecha de esas entradas

#### Scenario: Ficha de líder sin asignación
- **WHEN** esa administradora pide la ficha de líder de la misma persona
- **THEN** la respuesta es 404

#### Scenario: Cuenta que administra y acompaña
- **WHEN** una administradora asignada a una sola persona abre «Personas» y después la administración de personas
- **THEN** en «Personas» ve solo esa persona con sus entradas visibles, y en la administración ve todas las personas sin entradas

#### Scenario: Recorrido de PT-1
- **WHEN** una administradora sin asignación ni compartición busca una entrada privada de otro líder en la administración, el detalle, la ficha y el feed, y después otra administradora la asigna a la persona
- **THEN** no la ve ni aparece contada en ningún lugar, tampoco asignada, hasta que el autor se la comparte

#### Scenario: Comparticiones sin consultar entradas
- **WHEN** una administradora abre «Comparticiones» o revoca una compartición
- **THEN** ninguna consulta lee `feedback_entries`
