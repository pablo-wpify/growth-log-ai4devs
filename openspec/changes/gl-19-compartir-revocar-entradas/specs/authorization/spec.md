## MODIFIED Requirements

### Requirement: Lectura de entradas por autoría
El alcance de entradas de una cuenta SHALL contener las entradas de su
autoría y las compartidas con ella según `entry-sharing`. La lectura de lo
propio MUST NOT depender de una asignación activa ni de que la persona
esté activa (PP-3, PP-4, PP-9, AM-1, P-7). Ninguna otra cuenta MUST leer
una entrada ajena sin una compartición vigente, tampoco si acompaña a la
persona o es administradora. Fuera del alcance, MUST responder como
inexistente.

#### Scenario: Autor con asignación activa
- **WHEN** el autor abre el detalle de su borrador o de su entrada lista
- **THEN** la política lo permite y la entrada está en su alcance

#### Scenario: Autor con la asignación terminada
- **WHEN** termina la asignación del autor con la persona y el autor pide el detalle de su borrador o de su entrada lista
- **THEN** la política permite la lectura de los dos y ambos siguen en su alcance (3.10, 4.14 y la lectura de entradas propias de la rama de lectura de PT-11)

#### Scenario: Autor de una entrada sobre una persona inactiva
- **WHEN** la persona de una entrada pasa a inactiva y el autor abre el detalle
- **THEN** la política permite la lectura

#### Scenario: Administradora sin asignación
- **WHEN** una cuenta administradora sin asignación pide por URL directa el detalle de una entrada ajena
- **THEN** la respuesta es 404, igual que para una entrada inexistente, y no contiene su texto

#### Scenario: Líder de la misma persona sin compartición
- **WHEN** un líder que acompaña a la misma persona pide por URL directa una entrada lista de otro líder que no la compartió con él
- **THEN** la respuesta es 404 y no contiene su texto

#### Scenario: Destinatario con la persona inactiva
- **WHEN** la persona pasa a inactiva y el destinatario de una compartición vigente pide la entrada
- **THEN** la respuesta es 404, aunque la compartición y su asignación sigan vigentes (P-80)
