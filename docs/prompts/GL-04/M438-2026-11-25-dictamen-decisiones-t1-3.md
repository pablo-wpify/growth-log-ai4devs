# M438. Dictamen sobre P-56 a P-63 de T1.3 de GL-04

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | fase documental (SDD): dictamen sin ediciones |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `6e7d7dc556c8730195a13a38bc8abaac45bdd10b2f5a22ab27b9822e06fb30cf` |
| Fecha y hora (UTC) | 2026-11-25 03:24:32 |

## Texto original

````text
Revisá el borrador de GL-04 T1.3 y las decisiones P-56 a P-63. Quiero un dictamen para decidirlas; no edites archivos.

Leé el diseño, el ticket, los deltas, D1, PP-8 y las specs vigentes. Contrastalos con el código y el esquema actuales: verificá cómo se representan los roles, las cuentas activas, las personas inactivas, las asignaciones y el acceso a feedback. Citá archivos y líneas concretos. No des por supuesto que los roles de administradora y líder son excluyentes.

Para P-56 a P-63, presentá una tabla con:
- propuesta actual;
- comportamiento observado en código/specs;
- compatibilidad con las decisiones ya aprobadas;
- recomendación y consecuencia para el producto.

En P-58 analizá expresamente:
- que ser administradora no otorgue acceso general al feedback;
- que una asignación como líder sí otorgue acceso solo a las personas asignadas, según las reglas vigentes;
- si una administradora puede asignarse a sí misma como líder;
- si otra administradora puede asignarla;
- qué alternativa evita que el permiso de administración se convierta, directa o indirectamente, en una forma de obtener acceso al feedback.

Para P-59 y P-60, verificá el comportamiento actual ante personas inactivas y asignaciones ya terminadas. Para P-61, comprobá el índice único parcial y cómo se comporta la aplicación frente a duplicados concurrentes. Para P-62 y P-63, contrastá normalización, errores y respuestas con las convenciones existentes.

Tené presente que T1.2 ya está diseñada para invitar cuentas de líderes y administradoras, pero su implementación no está autorizada; T1.3 tampoco está autorizada. No cambies D4, ADR-2 ni el alcance de T1.2.

No edites archivos, no corras pruebas ni validaciones, y no hagas stage, commit, push o archive. Terminá con las decisiones que requieren mi criterio y una recomendación clara para cada una. Informá rama, HEAD y estado del stage.
````

## Resultado registrado

- **Sin ediciones:** el pedido prohibía editar archivos. Se registra
  recién en M440.
- **Dictamen:** una tabla de P-56 a P-63 con citas de archivos y líneas.
  Cubre roles (`users.admin`, no excluyente con ser líder), cuentas
  activas, personas inactivas, asignaciones y acceso a feedback.
- **P-58:**
  - Alternativas A, B, C, B+C, E (no asignar administradoras desde la
    interfaz) y D (incompatible con D1, 1.21 y `authorization`).
  - **Recomendación:** B+C, en lugar de la C de M437.
- **P-61:** el rescate de `ActiveRecord::RecordNotUnique` es obligatorio;
  sin él, un duplicado simultáneo respondería 500.
- **P-59 y P-60:** A. **P-56:** el ajuste hacia «Cuentas». **P-57, P-62 y
  P-63:** aprobar.
- **Sin hacer:** sin pruebas ni validaciones, sin stage, commit, push ni
  archivo. Rama `feature/entrega-final-pp`, HEAD `dfb9c1e`, stage vacío.
