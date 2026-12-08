## ADDED Requirements

### Requirement: Entradas sobre personas que ya no acompaña
«Personas» SHALL mostrar, debajo del listado, la sección «Entradas sobre
personas que ya no acompañás» con las entradas propias, incluidos los
borradores, sobre personas con las que la cuenta ya no tiene una
asignación activa (AM-1, 4.14, P-92, P-93). Cada fila SHALL mostrar solo
el nombre de la persona, la fecha del hecho, el estado y el contexto
recortado a 80 caracteres (P-94), y SHALL enlazar al detalle de la
entrada. MUST NOT enlazar a la ficha ni mostrar otros datos de ella.

#### Scenario: Asignación terminada
- **WHEN** termina la asignación de un líder que tiene una entrada lista y un borrador sobre la persona, y abre «Personas»
- **THEN** ve la sección con las dos entradas, cada una con el nombre de la persona, la fecha del hecho, el estado y el contexto recortado, y enlaces solo a sus detalles

#### Scenario: Sin datos ni enlaces de la ficha
- **WHEN** el líder ve la sección
- **THEN** no aparecen el rol ni el equipo de la persona, ni enlaces a su ficha, ni acciones sobre las entradas

#### Scenario: Qué entradas no se listan
- **WHEN** el líder tiene entradas sobre una persona asignada, aunque esté inactiva, y otra cuenta tiene entradas sobre la persona cuya asignación terminó, una de ellas compartida con él
- **THEN** ninguna de esas entradas aparece en la sección

#### Scenario: Sin entradas sin asignación
- **WHEN** el líder no tiene entradas propias sobre personas sin asignación activa
- **THEN** la sección no aparece

#### Scenario: Reasignación
- **WHEN** el líder vuelve a quedar asignado a la persona
- **THEN** sus entradas sobre ella salen de la sección y vuelven a la ficha
