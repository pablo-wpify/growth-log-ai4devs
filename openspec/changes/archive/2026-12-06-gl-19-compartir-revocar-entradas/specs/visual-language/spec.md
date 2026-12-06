## MODIFIED Requirements

### Requirement: Estado, señal y origen siempre en texto
El estado de una entrada, su señal, su dimensión y, cuando exista, su
origen SHALL leerse en texto. El color, el borde o el ícono MAY
reforzarlos, pero MUST NOT ser la única forma de distinguirlos.

#### Scenario: Entrada lista en la cronología
- **WHEN** un líder abre la ficha de una persona con una entrada lista positiva en «Trabajo en equipo»
- **THEN** la cronología muestra en texto «Lista · solo vos», «Positivo» y «Trabajo en equipo», aunque se quiten los colores de la hoja

#### Scenario: Entrada compartida, para el autor y para el destinatario
- **WHEN** el autor y el destinatario de una entrada lista compartida con un líder la ven en su cronología, sin los colores de la hoja
- **THEN** el autor lee en texto «Lista · compartida con 1» y el destinatario, «Compartida por» con el nombre del autor y «solo lectura» (P-84)
