# people Specification

## Purpose
Define las personas acompañadas: sus datos y su estado activo,
independiente de sus asignaciones y de las cuentas de sus líderes.

## Requirements

### Requirement: Persona acompañada
La aplicación SHALL registrar cada persona acompañada con un nombre
obligatorio y, de forma opcional, su rol y su equipo. Una administradora
SHALL poder crearlas y editarlas desde la vista de administración, según
la spec `people-administration`. El equipo SHALL ser un texto libre de la
persona, no una entidad propia.

#### Scenario: Persona sin nombre
- **WHEN** se intenta guardar una persona sin nombre
- **THEN** no se guarda

#### Scenario: Persona con rol y equipo
- **WHEN** se guarda una persona con nombre, rol y equipo
- **THEN** se conservan los tres datos

### Requirement: Estado activo de la persona
Una persona SHALL estar activa al crearse. Su estado activo MUST ser
independiente de sus asignaciones y de las cuentas de sus líderes:
desactivarla no termina ni borra sus asignaciones y no borra a la persona.

#### Scenario: Persona nueva
- **WHEN** se crea una persona sin indicar su estado
- **THEN** queda activa

#### Scenario: Desactivar una persona
- **WHEN** se desactiva una persona que tiene asignaciones activas
- **THEN** la persona se conserva y sus asignaciones siguen sin terminar
