## MODIFIED Requirements

### Requirement: Excepciones declaradas por acción
Solo las acciones sin cuenta identificada, el formulario y el envío del
inicio de sesión, el formulario y el envío de la aceptación de una
invitación, y el chequeo de salud SHALL quedar fuera de las verificaciones
de autorización. Cada omisión MUST declararse por acción concreta en una
lista, nunca para un controlador completo, y una prueba MUST fallar si
aparece una omisión que no está en la lista.

#### Scenario: Omisión no declarada
- **WHEN** una acción del producto omite la verificación de autorización o de alcance sin figurar en la lista declarada
- **THEN** la prueba de excepciones falla

#### Scenario: Acción nueva en un controlador con excepciones
- **WHEN** se agrega una acción a un controlador que tiene acciones exceptuadas
- **THEN** la acción nueva queda sujeta a las verificaciones

#### Scenario: Cierre de sesión
- **WHEN** una cuenta con sesión cierra su sesión
- **THEN** la acción toma una decisión de autorización que la permite
