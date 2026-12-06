## MODIFIED Requirements

### Requirement: Detalle de una entrada propia
El detalle de una entrada SHALL mostrar al autor, la fecha del hecho, el
estado y todos sus campos con sus etiquetas (2.8, 4.8). Si el autor puede
escribir en la entrada, SHALL ofrecer «Editar», «Marcar como lista» si es
un borrador, y un enlace a la ficha; en una entrada lista, además,
compartir y revocar según `entry-sharing`. Para un destinatario, el
detalle SHALL ser de solo lectura, sin «Editar», «Marcar como lista» ni
compartir (4.10, 5.9).

#### Scenario: Detalle de un borrador propio con asignación activa
- **WHEN** el autor abre el detalle de su borrador
- **THEN** ve su nombre como autor, la fecha, «Borrador», todos los campos, «Editar», «Marcar como lista» y el enlace a la ficha

#### Scenario: Detalle de una entrada lista propia con asignación activa
- **WHEN** el autor abre el detalle de su entrada lista
- **THEN** ve su nombre como autor, la fecha, «Lista · solo vos», todos los campos, «Editar» y el enlace a la ficha, y no ve «Marcar como lista»

#### Scenario: Detalle para el destinatario
- **WHEN** el destinatario de una compartición vigente abre el detalle de la entrada
- **THEN** ve el autor, la fecha, «Compartida por» con el nombre del autor y «solo lectura», y todos los campos, sin «Editar», «Marcar como lista» ni compartir

### Requirement: Detalle sin acceso a la ficha
Si el autor ya no puede abrir la ficha de la persona (asignación
terminada o persona inactiva), el detalle de su borrador o de su entrada
lista SHALL seguir disponible por URL directa con todos los campos. De la
persona MUST mostrar solo el nombre, y MUST NOT enlazar a la ficha ni
ofrecer acciones de escritura, salvo «Dejar de compartir» en sus
comparticiones vigentes (PP-9, AM-1, P-24, P-86). Sin listado: 3.10 y 4.14
quedan parciales.

#### Scenario: Asignación terminada
- **WHEN** termina la asignación del autor con la persona y el autor abre por URL directa el detalle de su borrador o de su entrada lista
- **THEN** ve todos los campos de su entrada y, de la persona, solo el nombre, sin enlace a la ficha, sin «Editar» y sin «Marcar como lista»

#### Scenario: Persona inactiva
- **WHEN** la persona pasa a inactiva y el autor abre por URL directa el detalle de su entrada
- **THEN** ve todos los campos de su entrada y, de la persona, solo el nombre, sin enlace a la ficha ni acciones de escritura

#### Scenario: Revocar sin asignación
- **WHEN** termina la asignación del autor y abre el detalle de su entrada lista con una compartición vigente
- **THEN** ve «Dejar de compartir» para esa compartición, sin «Editar», sin compartir y sin enlace a la ficha

### Requirement: Textos que separan «lista» de «compartida»
Ningún texto de entradas MUST decir «Publicar». Para el autor, los estados
SHALL ser «Borrador · solo vos», «Lista · solo vos» o, con comparticiones
vigentes, «Lista · compartida con N»; en la cronología, un borrador SHALL
ser «Borrador · solo vos · fuera del resumen» (P-10). Para el destinatario,
«Compartida por <Autor> · solo lectura» (P-84). Los avisos de guardar y
marcar como lista no cambian la privacidad.

#### Scenario: Páginas de entradas
- **WHEN** el autor recorre la ficha, la captura, el detalle y la edición de entradas propias sin comparticiones
- **THEN** ninguna página contiene «Publicar» y los estados indican «solo vos»

#### Scenario: Borrador en la cronología
- **WHEN** el autor abre la ficha con un borrador propio sobre la persona
- **THEN** la cronología lo muestra como «Borrador · solo vos · fuera del resumen»

#### Scenario: Aviso genérico al guardar como lista
- **WHEN** el autor guarda como lista desde el formulario completo
- **THEN** el aviso es exactamente «Feedback guardado como lista.», sin el texto del feedback ni a quién se refiere, la cronología muestra la entrada como «Lista · solo vos» y otro líder de la misma persona no la ve

#### Scenario: Entrada compartida
- **WHEN** el autor comparte su entrada lista con un líder y los dos la ven
- **THEN** el autor ve «Lista · compartida con 1» y el destinatario «Compartida por» con el nombre del autor y «solo lectura»; ninguno ve «solo vos» en esa entrada

### Requirement: Registrar la primera desde el listado
En el listado «Personas», una persona del alcance sobre la que la cuenta
no tiene entradas propias, listas ni borradores, SHALL ofrecer «Registrar
la primera», como un enlace independiente del de la fila, aunque haya
entradas recibidas visibles. Lleva a la misma captura que «Captura
rápida», con la misma autorización y vuelta a la ficha, y al guardar
SHALL volver a la ficha. Fuera del alcance, la página MUST responder 404.

#### Scenario: Registrar la primera desde el listado
- **WHEN** un líder elige «Registrar la primera» en una persona asignada sin entradas y guarda un texto
- **THEN** se abre la misma página de captura de esa persona, con el enlace de vuelta a su ficha, y al guardar se crea un borrador de su autoría y vuelve a la ficha de esa persona

#### Scenario: Sin el acceso cuando ya hay entradas
- **WHEN** un líder tiene un borrador o una entrada lista propios sobre una persona y abre «Personas»
- **THEN** esa fila no muestra «Registrar la primera»

#### Scenario: Una entrada recibida no lo oculta
- **WHEN** otro líder compartió con el líder una entrada lista sobre una persona sobre la que el líder no tiene entradas propias, y el líder abre «Personas»
- **THEN** esa fila muestra «1 entrada lista» y también «Registrar la primera»

#### Scenario: Persona fuera del alcance
- **WHEN** un líder pide por URL directa la página de captura de una persona con la que no tiene asignación activa, o la envía
- **THEN** la respuesta es 404 y no se crea ninguna entrada

### Requirement: «Registrar la primera» decidido con el alcance de la cuenta
La disponibilidad de «Registrar la primera» MUST decidirse solo con las
entradas propias de la cuenta sobre la persona, listas y borradores. Las
entradas recibidas MUST NOT intervenir, y la decisión MUST NOT consultar
entradas fuera del alcance de la cuenta ni revelar si existen entradas
que la cuenta no puede ver.

#### Scenario: Entradas de otro líder sobre la misma persona
- **WHEN** otro líder asignado a la misma persona tiene sobre ella una entrada lista y un borrador, y el líder, sin entradas sobre ella, abre «Personas»
- **THEN** esa fila muestra «Sin entradas todavía» y «Registrar la primera», igual que si nadie tuviera entradas sobre esa persona
