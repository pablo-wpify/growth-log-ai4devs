## MODIFIED Requirements

### Requirement: Acceso de un líder a una persona
La aplicación SHALL dar acceso a una persona solo a una cuenta que tenga
una asignación activa con ella, y solo si la persona está activa. El rol de
administrador MUST NOT dar acceso a la ficha de ninguna persona ni a sus
entradas; la vista de administración se rige por sus propios requisitos.
El alcance de personas de una cuenta MUST contener exactamente las personas
a las que tiene acceso.

#### Scenario: Líder con asignación activa
- **WHEN** una cuenta con una asignación activa con una persona activa consulta esa persona
- **THEN** la política la permite y la persona está en su alcance

#### Scenario: Líder sin asignación
- **WHEN** una cuenta sin asignación con una persona la consulta
- **THEN** la política la deniega y la persona no está en su alcance

#### Scenario: Asignación terminada
- **WHEN** termina la asignación de una cuenta con una persona y la cuenta vuelve a consultarla
- **THEN** la política la deniega y la persona ya no está en su alcance

#### Scenario: Persona inactiva
- **WHEN** una cuenta con asignación activa consulta una persona inactiva
- **THEN** la política la deniega y la persona no está en su alcance

#### Scenario: Administradora sin asignación
- **WHEN** una cuenta administradora sin asignaciones consulta cualquier persona
- **THEN** la política la deniega y su alcance está vacío

#### Scenario: Administradora con asignación
- **WHEN** una cuenta administradora tiene una asignación activa con una sola persona
- **THEN** su alcance contiene solo esa persona, igual que el de cualquier líder

#### Scenario: Varios líderes de una persona
- **WHEN** dos cuentas tienen asignaciones activas con la misma persona
- **THEN** la persona está en el alcance de las dos

## ADDED Requirements

### Requirement: Vista de administración solo para administradoras
Las acciones de la vista de administración SHALL permitirse solo a cuentas
administradoras activas, sin depender de sus asignaciones. A cualquier otra
cuenta MUST responder con 404, igual que ante un recurso inexistente,
también por URL directa, y las acciones que escriben MUST NOT cambiar
ningún dato.

#### Scenario: Líder por URL directa
- **WHEN** un líder sin rol de administrador pide por URL directa la administración de personas, el formulario de una persona nueva o la ficha de administración de una persona que tiene asignada
- **THEN** cada respuesta es 404, igual que ante un recurso inexistente

#### Scenario: Líder que intenta escribir
- **WHEN** un líder sin rol de administrador envía crear o editar una persona, asignar un líder o terminar una asignación
- **THEN** la respuesta es 404 y no cambia ninguna persona ni asignación

#### Scenario: Administradora sin asignaciones
- **WHEN** una administradora sin asignaciones abre la administración de personas
- **THEN** la vista se permite y muestra todas las personas

### Requirement: La administración no lee feedback
La vista de administración MUST NOT mostrar ni consultar entradas,
resúmenes, conteos de entradas ni fechas de hechos. Una administradora
SHALL leer entradas solo por las reglas de autoría y de asignación que
rigen para cualquier líder, y la ficha de líder de una persona sin
asignación activa MUST responderle 404.

#### Scenario: Persona con entradas de otros líderes
- **WHEN** una administradora sin asignación abre la ficha de administración de una persona sobre la que dos líderes tienen entradas listas y borradores
- **THEN** ve los datos y las asignaciones de la persona, pero ningún texto, conteo, resumen ni fecha de esas entradas

#### Scenario: Ficha de líder sin asignación
- **WHEN** esa administradora pide la ficha de líder de la misma persona
- **THEN** la respuesta es 404

#### Scenario: Cuenta que administra y acompaña
- **WHEN** una administradora asignada a una sola persona abre «Personas» y después la administración de personas
- **THEN** en «Personas» ve solo esa persona con sus entradas visibles, y en la administración ve todas las personas sin entradas
