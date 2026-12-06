## ADDED Requirements

### Requirement: Dar de baja una persona
En la ficha de administración de una persona activa, una administradora
activa SHALL poder darla de baja, después de una confirmación del
navegador. La baja SHALL dejar a la persona inactiva, MUST conservar sus
asignaciones activas sin terminarlas y MUST NOT borrar a la persona, sus
asignaciones, sus entradas ni sus datos. Después SHALL volver a la ficha
de administración, que muestra el estado «Inactiva».

#### Scenario: Baja de una persona con un líder asignado
- **WHEN** una administradora da de baja, desde su ficha de administración, a una persona activa con un líder asignado y entradas de ese líder
- **THEN** la persona queda inactiva, sigue existiendo con sus datos, sus entradas y la asignación activa del líder, sin fecha de fin; la ficha y el listado de administración la muestran como «Inactiva», y el líder ya no la ve en «Personas» y recibe 404 al pedir su ficha, también por URL directa

#### Scenario: Confirmación antes de la baja
- **WHEN** una administradora pulsa «Dar de baja» en la ficha de administración y cancela la confirmación del navegador
- **THEN** no se envía ningún pedido y la persona sigue activa

#### Scenario: El autor conserva la lectura
- **WHEN** una persona es dada de baja y el autor de una entrada sobre ella abre el detalle de esa entrada por URL directa
- **THEN** la ve, pero no puede editarla ni crear entradas nuevas sobre la persona

#### Scenario: Líder por URL directa
- **WHEN** un líder sin rol de administrador, que tiene asignada a la persona, envía por URL directa un pedido para darla de baja
- **THEN** la respuesta es 404 y la persona sigue activa

### Requirement: Reactivar una persona
En la ficha de administración de una persona inactiva, una administradora
activa SHALL poder reactivarla, sin confirmación. La reactivación SHALL
dejar a la persona activa y SHALL volver a la ficha de administración, que
muestra el estado «Activa» y vuelve a ofrecer asignar un líder. Los
líderes cuyas asignaciones siguieron activas durante la baja SHALL
recuperar el acceso que les dan las reglas vigentes, sin otro paso.

#### Scenario: Reactivar y volver a asignar
- **WHEN** una administradora reactiva, desde su ficha de administración, a una persona inactiva
- **THEN** la persona queda activa, la ficha y el listado de administración la muestran como «Activa», y la ficha vuelve a ofrecer asignar un líder

#### Scenario: Los líderes recuperan el acceso
- **WHEN** una administradora reactiva a una persona inactiva que conserva la asignación activa de un líder
- **THEN** el líder vuelve a verla en «Personas» y a abrir su ficha, con sus propias entradas, y puede crear entradas nuevas sobre ella

#### Scenario: Líder por URL directa
- **WHEN** un líder sin rol de administrador envía por URL directa un pedido para reactivar a una persona inactiva
- **THEN** la respuesta es 404 y la persona sigue inactiva

### Requirement: Baja y reactivación repetidas y sin feedback
Dar de baja a una persona que ya está inactiva, o reactivar a una que ya
está activa, MUST NOT cambiar nada y SHALL volver a su ficha de
administración sin error. Las dos acciones MUST NOT leer ni mostrar
entradas, resúmenes ni conteos de entradas.

#### Scenario: Baja repetida
- **WHEN** una administradora envía un pedido para dar de baja a una persona que ya está inactiva
- **THEN** la persona no cambia y la respuesta vuelve a su ficha de administración sin error

#### Scenario: Reactivación repetida
- **WHEN** una administradora envía un pedido para reactivar a una persona que ya está activa
- **THEN** la persona no cambia y la respuesta vuelve a su ficha de administración sin error

#### Scenario: Sin feedback
- **WHEN** una administradora sin asignación da de baja y después reactiva a una persona sobre la que dos líderes tienen entradas
- **THEN** ni la ficha ni los avisos muestran texto, conteos ni fechas de esas entradas
