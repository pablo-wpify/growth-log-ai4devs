## MODIFIED Requirements

### Requirement: Cabecera superior
La navegación con sesión SHALL ser una cabecera en la parte superior de
la página, con el nombre de la aplicación a la izquierda y los destinos
principales que existan. El destino actual SHALL marcarse con
`aria-current="page"` y con un tratamiento visual que no dependa solo del
color. La cabecera MUST NOT mostrar destinos de funciones que todavía no
existen.

#### Scenario: Cabecera en «Personas»
- **WHEN** un líder abre el listado «Personas»
- **THEN** la cabecera está arriba, muestra «Growth Log», «Personas» marcado como destino actual, «Feedback», su nombre y «Cerrar sesión», y no muestra «Administración»

#### Scenario: Cabecera en «Feedback»
- **WHEN** un líder abre «Feedback» (GL-25)
- **THEN** «Feedback» queda marcado como destino actual y «Personas» no
