## ADDED Requirements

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
