# account-lifecycle Specification

## Purpose
Define el ciclo de vida de las cuentas en la administración (I7, GL-26):
desactivar una cuenta activa ajena, con sus sesiones invalidadas y sus
entradas y asignaciones intactas, cambiar su rol entre «Líder» y
«Administradora», proteger a la última administradora activa también con
operaciones simultáneas, y la cuenta con las dos funciones. No incluye
reactivar cuentas ni desactivar cuentas invitadas.

## Requirements

### Requirement: Acciones en el listado de cuentas
El listado de cuentas de la administración SHALL ofrecer, para cada cuenta
activa que no sea la propia, cambiar el rol y desactivarla, cada acción
con confirmación (P-98, P-100, P-101). La propia cuenta, las invitadas y
las desactivadas MUST NOT ofrecerlas. Un líder no llega al listado.

#### Scenario: Acciones sobre cuentas activas
- **WHEN** una administradora abre el listado con una cuenta activa ajena, su propia cuenta, una invitada y una desactivada
- **THEN** solo la cuenta activa ajena ofrece cambiar el rol y desactivarla

### Requirement: Desactivar una cuenta
Una administradora SHALL poder desactivar, con confirmación, una cuenta
activa que no sea la propia (T7.2, 1.11, AM-2, P-100, P-101). La cuenta
desactivada MUST NOT poder iniciar sesión, sus sesiones abiertas MUST
eliminarse y la siguiente petición de cada una se rechaza. Sus entradas y
asignaciones MUST conservarse sin cambios. No hay reactivación (P-99).
Pedirlo sobre una ya desactivada no cambia nada.

#### Scenario: Desactivación con sesión abierta
- **WHEN** una administradora desactiva la cuenta de un líder que tiene una sesión abierta
- **THEN** la siguiente petición del líder va al inicio de sesión, su sesión ya no existe, no puede volver a iniciar sesión y sus entradas conservan la autoría (PT-5)

#### Scenario: Cuenta invitada o propia
- **WHEN** una administradora pide por URL directa desactivar una cuenta invitada o su propia cuenta
- **THEN** la respuesta es 422 con el motivo y la cuenta no cambia

### Requirement: Entradas de una cuenta desactivada
Desactivar al autor MUST NOT cambiar quién lee sus entradas: el
destinatario de una compartición vigente SHALL seguir leyéndola con la
autoría, mientras mantenga su asignación, y sus entradas privadas MUST
NOT leerlas nadie, tampoco una administradora (5.11, PP-7, D5).

#### Scenario: Compartida y privada de un autor desactivado
- **WHEN** se desactiva a un autor con una entrada compartida con otro líder asignado y otra privada
- **THEN** el destinatario sigue viendo la compartida con la autoría en el detalle, la ficha y el feed, nadie ve la privada, y si termina la asignación del destinatario deja de verla (PT-6)

### Requirement: Cambiar el rol de una cuenta
Una administradora SHALL poder pasar, con confirmación, una cuenta activa
que no sea la propia de «Líder» a «Administradora» y de «Administradora» a
«Líder» (P-98, P-100). El cambio no toca asignaciones ni entradas. Pedir
el rol que ya tiene no cambia nada. Una cuenta invitada o desactivada
MUST NOT cambiar de rol.

#### Scenario: Dar y quitar el rol
- **WHEN** una administradora pasa a un líder activo a «Administradora» y después lo vuelve a «Líder»
- **THEN** primero abre la vista de administración y después ya no

### Requirement: Última administradora activa
MUST NOT poder desactivarse ni perder el rol la última administradora
activa, tampoco con operaciones simultáneas (T7.3, 1.12, AM-4). La
comprobación y el cambio SHALL ocurrir en una transacción con un bloqueo
que serializa los cambios de administradoras, el mismo que la creación del
primer administrador.

#### Scenario: Una sola administradora activa
- **WHEN** se intenta desactivar o quitarle el rol a la única administradora activa
- **THEN** se rechaza y sigue siendo administradora activa (PT-9)

#### Scenario: Cambios simultáneos
- **WHEN** dos administradoras activas intentan a la vez quitarse el rol o desactivarse entre sí
- **THEN** a lo sumo una operación se aplica y siempre queda al menos una administradora activa (PT-9)

### Requirement: Cuenta con las dos funciones
Una cuenta administradora con personas asignadas SHALL ver como líder, en
«Personas», la ficha y «Feedback», solo esas personas y sus entradas
visibles, y en la administración SHALL gestionar todas las personas,
cuentas y asignaciones sin ver resúmenes ni entradas; ninguna función
amplía la otra (T7.4, 1.21, PP-8, D1).

#### Scenario: Prueba combinada
- **WHEN** una administradora asignada a una persona abre «Personas», su ficha, «Feedback» y la administración
- **THEN** como líder ve solo esa persona y sus entradas visibles, sin las privadas de otros líderes, y en la administración ve todas las personas y cuentas sin textos de entradas
