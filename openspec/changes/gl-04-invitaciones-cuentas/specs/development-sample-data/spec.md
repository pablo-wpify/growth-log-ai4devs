## ADDED Requirements

### Requirement: Cuenta desactivada creada en su ciclo
La cuenta que el conjunto define como desactivada SHALL crearse activa,
recibir sus asignaciones y desactivarse al final de la misma ejecución,
porque solo una cuenta activa recibe una asignación nueva (P-73). Sus
asignaciones SHALL conservarse activas. Si en una ejecución posterior esa
cuenta existe desactivada y falta su asignación, la tarea MUST terminar con
error sin reactivarla ni crear, modificar o marcar ningún registro.

#### Scenario: Primera ejecución con la cuenta desactivada
- **WHEN** se ejecuta la tarea sobre una base sin el conjunto
- **THEN** la cuenta desactivada tiene su asignación activa, creada antes de su fecha de desactivación

#### Scenario: Falta la asignación de una cuenta desactivada
- **WHEN** la cuenta desactivada del conjunto existe y falta la marca de su asignación
- **THEN** la tarea termina con error, la cuenta sigue desactivada y no se crea, modifica ni marca ningún registro
