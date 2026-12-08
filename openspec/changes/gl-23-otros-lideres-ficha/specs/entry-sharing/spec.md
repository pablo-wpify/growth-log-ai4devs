## MODIFIED Requirements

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
