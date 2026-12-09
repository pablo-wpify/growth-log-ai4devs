# entry-sharing Specification

## Purpose
Definir cómo el autor comparte una entrada lista propia con otro líder
que acompaña a la misma persona, de a un destinatario por acción y con
varias comparticiones independientes; la lectura de solo lectura del
destinatario, ligada a su asignación activa y a la persona activa; y la
revocación por el autor, también sin asignación, registrando cuándo y
quién.

## Requirements

### Requirement: Compartir una entrada lista propia
El autor de una entrada lista, con asignación activa con una persona
activa, SHALL poder compartirla eligiendo un solo destinatario por acción
en el detalle de la entrada. Un borrador MUST NOT compartirse, y una
cuenta que no es la autora MUST NOT compartirla, tampoco por URL directa.
Ser administradora MUST NOT permitir crear comparticiones (D2, PP-4,
PP-5, PP-8, 3.9, P-83).

#### Scenario: Compartir con un líder de la misma persona
- **WHEN** el autor, con asignación activa, elige en el detalle de su entrada lista a otro líder que acompaña a la misma persona y pulsa «Compartir»
- **THEN** queda una compartición vigente para ese destinatario

#### Scenario: Borrador
- **WHEN** el autor pide por URL directa compartir un borrador propio
- **THEN** la compartición no se crea

#### Scenario: Autor sin asignación
- **WHEN** terminó la asignación del autor con la persona y pide compartir su entrada lista
- **THEN** la compartición no se crea (3.10)

### Requirement: Destinatarios elegibles
El selector del detalle SHALL ofrecer solo destinatarios elegibles:
cuentas activas, distintas del autor, con una asignación activa con la
misma persona y sin una compartición vigente de esa entrada. Un pedido con
otra cuenta MUST NOT crear una compartición. La ficha de la persona solo
nombra a los otros líderes, según `people-browsing`, y MUST NOT ofrecer
compartir (D2, 5.6, P-91).

#### Scenario: Líder sin asignación con la persona
- **WHEN** el autor pide por URL directa compartir su entrada con un líder que no acompaña a la persona
- **THEN** la compartición no se crea

#### Scenario: Compartición repetida
- **WHEN** el autor pide compartir con un destinatario que ya tiene una compartición vigente de esa entrada
- **THEN** sigue habiendo una sola compartición vigente con ese destinatario

#### Scenario: Ficha sin acciones de compartir
- **WHEN** un líder abre la ficha de una persona con otros líderes asignados
- **THEN** ve sus nombres y no hay ningún formulario de compartir en la ficha

### Requirement: Varias comparticiones independientes
Una entrada SHALL poder tener varias comparticiones vigentes, cada una con
un destinatario distinto, creada por una acción propia, ligada a su propia
asignación y revocable por separado. Revocar o cortar una MUST NOT afectar
a las demás (D2, ADR-4, P-87).

#### Scenario: Dos destinatarios
- **WHEN** el autor comparte la misma entrada con dos líderes en dos acciones y después revoca solo la del primero
- **THEN** el primero deja de leerla y el segundo la sigue leyendo

### Requirement: Compartición ligada a la asignación del destinatario
Cada compartición MUST quedar ligada a la asignación activa concreta del
destinatario al momento de compartir, y su lectura SHALL exigir que esa
asignación siga activa. Al terminarla, MUST NOT leer la entrada; una
asignación nueva MUST NOT devolverle la compartición: el autor SHALL
tener que compartir otra vez (D2, ADR-4, 1.9, 5.10, PT-4, P-79).

#### Scenario: Terminar y reasignar
- **WHEN** se termina la asignación del destinatario y después se lo vuelve a asignar a la misma persona
- **THEN** tras el fin no lee la entrada; tras la reasignación abre la ficha, pero la entrada no está en su alcance hasta que el autor la comparta de nuevo

### Requirement: Lectura de solo lectura por compartición
Mientras la compartición esté vigente, el destinatario siga activo, su
asignación ligada siga activa y la persona esté activa, SHALL leer la
versión vigente de la entrada, sin copias: autor, fecha y todos sus
campos. MUST NOT editarla, marcarla ni compartirla, tampoco por URL
directa (PP-5, 4.8, 4.10, 5.9, PT-2, P-82).

#### Scenario: El destinatario lee la versión vigente
- **WHEN** el autor edita una entrada ya compartida y después el destinatario abre su detalle
- **THEN** ve la versión editada, con el autor, la fecha y todos los campos, sin «Editar» ni compartir

#### Scenario: El destinatario intenta editar o reenviar
- **WHEN** el destinatario envía por URL directa una edición o una compartición de esa entrada
- **THEN** el pedido se rechaza y la entrada y sus comparticiones no cambian

### Requirement: Persona inactiva
Mientras la persona esté inactiva, MUST NOT crearse comparticiones de sus
entradas y el destinatario MUST NOT leerlas. Al reactivarla, la lectura
SHALL volver solo si la compartición sigue vigente y la asignación ligada
siguió activa sin interrumpirse. El autor conserva la lectura de lo propio
(P-80, P-74).

#### Scenario: Baja y reactivación
- **WHEN** la persona pasa a inactiva, el destinatario pide la entrada compartida, y después la persona se reactiva sin que cambien la compartición ni la asignación
- **THEN** durante la baja recibe 404, y tras la reactivación vuelve a leerla

#### Scenario: Compartir durante la baja
- **WHEN** el autor pide compartir una entrada sobre una persona inactiva
- **THEN** la compartición no se crea

### Requirement: Revocar por el autor
El autor SHALL poder revocar desde el detalle de su entrada cada
compartición vigente, después de una confirmación del navegador y aun sin
asignación con la persona. Sin motivo; MUST registrar cuándo y quién
revocó, y MUST NOT borrar la compartición. Desde la siguiente consulta, el
destinatario MUST NOT leer la entrada (D2, AM-1, 5.7, 5.12, PT-3, P-81,
P-83, P-86).

#### Scenario: Revocar
- **WHEN** el autor pulsa «Dejar de compartir» para un destinatario y confirma
- **THEN** queda registrada la revocación con la fecha y el autor, y el destinatario recibe 404 al pedir la entrada

#### Scenario: Cancelar la confirmación
- **WHEN** el autor pulsa «Dejar de compartir» y cancela la confirmación
- **THEN** no se envía ningún pedido y la compartición sigue vigente

#### Scenario: Revocar sin asignación
- **WHEN** terminó la asignación del autor y revoca desde el detalle de su entrada una compartición vigente
- **THEN** la revocación se registra igual

### Requirement: Estados de una entrada compartida
Para el autor, una entrada lista con comparticiones vigentes SHALL
mostrar «Lista · compartida con N», con N la cantidad de destinatarios
vigentes; sin ninguna, «Lista · solo vos». Para el destinatario, SHALL
mostrar «Compartida por <Autor> · solo lectura» (P-84, 4.3).

#### Scenario: Autor con dos destinatarios
- **WHEN** el autor abre el detalle de su entrada lista compartida con dos líderes
- **THEN** ve «Lista · compartida con 2»

#### Scenario: Destinatario
- **WHEN** el destinatario abre la entrada compartida con él
- **THEN** ve «Compartida por» con el nombre del autor y «solo lectura»

### Requirement: Consulta administrativa de comparticiones
Una administradora activa SHALL ver en «Comparticiones» las vigentes, sin
revocar y con la asignación del destinatario activa, también con la
persona inactiva, de la más reciente a la más antigua, 20 por página. Cada
fila SHALL mostrar solo los nombres de la persona, el autor y el
destinatario, y la fecha y hora de la compartición; MUST NOT mostrar
correos ni datos de la entrada (1.13, AM-3, P-102 a P-104).

#### Scenario: Qué comparticiones aparecen
- **WHEN** hay una compartición vigente, una con la persona inactiva, una revocada y una con la asignación del destinatario terminada
- **THEN** la administradora ve las dos primeras, con persona, autor, destinatario y fecha y hora, sin correos ni contenido

#### Scenario: Paginación
- **WHEN** hay 21 comparticiones vigentes
- **THEN** la primera página muestra 20 y «Página 1 de 2», y la segunda, la restante

### Requirement: Revocación administrativa con motivo
Una administradora activa SHALL revocar una compartición vigente desde
«Comparticiones» con un motivo obligatorio, tras una confirmación del
navegador. MUST registrar quién, cuándo y el motivo en la compartición,
sin leer la entrada, y MUST NOT sobrescribir una revocación anterior. El
motivo MUST NOT mostrarse en ninguna vista. La revocación del autor no
cambia (AM-3, PT-10, P-105 a P-108).

#### Scenario: Revocar con motivo
- **WHEN** la administradora escribe un motivo para una compartición vigente con L2 y confirma
- **THEN** queda registrada con ella, la fecha y el motivo; L2 deja de leer la entrada, también en el feed, y nadie ve el motivo

#### Scenario: Sin motivo
- **WHEN** la administradora envía la revocación con el motivo vacío o solo con espacios
- **THEN** recibe 422 con «Indicá el motivo de la revocación.» y la compartición sigue vigente

#### Scenario: Revocada antes
- **WHEN** la administradora envía la revocación de una compartición que el autor ya revocó
- **THEN** se conservan quién y cuándo la revocó el autor, sin motivo, y vuelve a la lista

#### Scenario: Cuenta sin rol de administradora
- **WHEN** un líder, incluidos el autor o el destinatario, pide la lista o la revocación administrativa por URL directa
- **THEN** recibe 404 y la compartición no cambia
