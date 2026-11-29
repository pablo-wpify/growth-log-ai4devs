## MODIFIED Requirements

### Requirement: Estado activo de la cuenta
Una cuenta SHALL estar activa cuando tiene contraseña y no tiene fecha de
desactivación. Una cuenta invitada, que todavía no estableció su
contraseña, MUST NOT estar activa. Una cuenta desactivada MUST conservarse
con todos sus datos.

#### Scenario: Cuenta nueva
- **WHEN** un procedimiento interno crea una cuenta con contraseña
- **THEN** está activa

#### Scenario: Cuenta invitada
- **WHEN** una administradora invita una cuenta que todavía no aceptó la invitación
- **THEN** la cuenta existe sin contraseña y no está activa

#### Scenario: Cuenta desactivada
- **WHEN** una cuenta tiene fecha de desactivación
- **THEN** no está activa y sigue existiendo en la base

### Requirement: Sin registro público
La aplicación MUST NOT ofrecer ninguna ruta para que una persona cree su
propia cuenta ni para recuperar una contraseña. Las cuentas SHALL crearse
solo por procedimientos internos o por invitación de una administradora.
Aceptar una invitación SHALL solo establecer la contraseña de una cuenta ya
creada.

#### Scenario: Rutas declaradas
- **WHEN** se listan las rutas de la aplicación
- **THEN** ninguna permite crear cuentas sin sesión ni restablecer contraseñas

#### Scenario: Aceptación sin alta de cuentas
- **WHEN** se acepta una invitación
- **THEN** la cantidad de cuentas no cambia y solo la cuenta invitada recibe su contraseña
