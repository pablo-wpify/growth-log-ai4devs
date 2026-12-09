# error-logging Specification

## Purpose
Define cómo se registran los errores de la aplicación sin contenido de
feedback: solo en los logs internos, sin servicios externos, y los errores
de base de datos sin el mensaje ni la causa original, que pueden copiar la
fila rechazada (I9, T9.4; RN-5, ADR-8).

## Requirements

### Requirement: Errores de base de datos sin contenido
Un error de la base de datos que llega sin manejar a la pila de la
aplicación SHALL registrarse en los logs internos solo con la clase del
error, el código de PostgreSQL, el `request_id` y el backtrace. El log
MUST NOT contener el mensaje ni la causa original del error, que pueden
copiar la fila rechazada, y la respuesta SHALL ser 500 (T9.4, RN-5,
P-111, P-112).

#### Scenario: Captura rechazada por la base
- **WHEN** la base rechaza una entrada nueva con un texto en el contexto
- **THEN** la respuesta es 500 y el log tiene la clase, el código de PostgreSQL, el `request_id` y el backtrace, sin el texto, sin la fila y sin causas

#### Scenario: Revocación rechazada por la base
- **WHEN** la base rechaza una revocación administrativa con un motivo
- **THEN** la respuesta es 500 y ni el log ni la respuesta contienen el motivo ni el contexto de la entrada

### Requirement: Solo logs internos
Los errores SHALL registrarse solo en los logs de la aplicación; MUST NOT
enviarse a un servicio externo de seguimiento de errores. Los errores que
no son de la base de datos MUST conservar su manejo actual (ADR-8, P-111,
P-112).

#### Scenario: Otro error
- **WHEN** una cuenta pide una entrada que no existe
- **THEN** la respuesta sigue siendo 404, sin redacción
