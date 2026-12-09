# feedback-feed Specification

## Purpose
Define el feed «Feedback» (I6, GL-25): las entradas que la cuenta puede
leer, propias y listas compartidas vigentes, más recientes primero y solo
listas por defecto, con filtros por estado, señal y dimensión aplicados
sin recargar la página, paginación de 20 entradas, enlaces al detalle y a
la ficha con asignación activa, y los estados vacíos. No incluye
compartir ni revocar, que siguen en el detalle de la entrada.

## Requirements

### Requirement: Feed de entradas visibles
«Feedback» SHALL listar solo las entradas que la cuenta puede leer: sus
propias entradas, borradores incluidos, y las listas compartidas con ella
con una compartición vigente (5.4, 5.5, 4.11, PP-3, PP-6). MUST NOT
mostrar entradas privadas ni borradores de otras cuentas, comparticiones
revocadas (5.7) ni comparticiones cuya asignación del destinatario
terminó, aunque lo reasignen (5.10). Una cuenta administradora ve solo
sus propias entradas (PP-8).

#### Scenario: Qué entradas aparecen
- **WHEN** un líder tiene una entrada lista y un borrador propios, otra cuenta le compartió una lista y tiene además una privada y un borrador sobre la misma persona
- **THEN** con «Todas» ve sus dos entradas y la recibida, y ninguna de las otras dos

#### Scenario: Revocada y asignación terminada
- **WHEN** el autor revoca una compartición, o termina la asignación del destinatario y después lo reasignan
- **THEN** la entrada deja de aparecer en el feed del destinatario (PT-3 y PT-4)

### Requirement: Orden y estado por defecto
El feed SHALL ordenar por fecha del hecho, de la más reciente a la más
antigua, y en empate por creación (5.1). Por defecto SHALL mostrar solo
las entradas listas.

#### Scenario: Primera carga
- **WHEN** un líder abre «Feedback» sin filtros
- **THEN** ve solo entradas listas, la más reciente primero

### Requirement: Filtros del feed
El feed SHALL ofrecer filtros por estado («Listas», «Borradores»,
«Todas»), señal y dimensión, aplicados en el servidor sobre las entradas
visibles y mostrados sin recargar la página (5.2, 4.6, P-95). «Borradores»
MUST devolver solo borradores propios. SHALL ofrecer «Limpiar», que
vuelve al estado por defecto (4.7). Un valor desconocido se ignora. No
hay filtros por origen ni por persona.

#### Scenario: Filtrar por señal y dimensión
- **WHEN** un líder elige la señal «A mejorar» y la dimensión «Comunicación»
- **THEN** ve solo las entradas visibles que cumplen las dos, sin recargar la página

#### Scenario: Limpiar
- **WHEN** usa «Limpiar» con filtros activos
- **THEN** vuelve a ver solo las listas, sin filtros de señal ni dimensión

### Requirement: Paginación del feed
El feed SHALL mostrar 20 entradas por página, con «Anterior»,
«Siguiente» y «Página N de M», y SHALL conservar los filtros al cambiar
de página (5.8, P-97). Una página fuera de rango muestra la más cercana.

#### Scenario: Segunda página
- **WHEN** un líder con 21 entradas listas visibles pasa a la página siguiente con un filtro activo
- **THEN** ve la entrada 21 en «Página 2 de 2», con el filtro conservado y «Anterior»

### Requirement: Filas del feed y enlaces
Cada fila SHALL mostrar la fecha del hecho, la persona, el estado con las
etiquetas vigentes (P-84), la señal, la dimensión y el comienzo del
contexto, y SHALL enlazar al detalle de la entrada. La persona SHALL
enlazar a su ficha solo si la cuenta tiene una asignación activa con ella
y la persona está activa (5.3).

#### Scenario: Entrada propia sin asignación
- **WHEN** terminó la asignación del autor y abre «Feedback» con «Todas»
- **THEN** su entrada aparece con el nombre de la persona sin enlace a la ficha, y con enlace al detalle

### Requirement: Feed vacío o sin resultados
Sin entradas visibles para los filtros por defecto, el feed SHALL decir
«Todavía no hay entradas listas para mostrar». Con filtros activos sin
resultados SHALL decir «Ninguna entrada coincide con los filtros» y
ofrecer «Limpiar».

#### Scenario: Filtros sin resultados
- **WHEN** los filtros activos no dejan ninguna entrada
- **THEN** ve «Ninguna entrada coincide con los filtros» y «Limpiar»
