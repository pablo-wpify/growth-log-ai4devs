# M437. Matriz de P-56 a P-63 de T1.3 de GL-04

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | fase documental (SDD): análisis sin ediciones |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `46e4a85500b3402c271e99f46b9979f984440f573677c82e694009b95cc423e0` |
| Fecha y hora (UTC) | 2026-11-25 00:19:39 |

## Texto original

````text
Sigamos con la revisión de GL-04 T1.3. Leé el diseño, el ticket, los deltas, D1, PP-8, las specs vigentes y el código relacionado. No te bases solo en resúmenes anteriores.

Prepará una matriz de P-56 a P-63 con: propuesta actual, efecto visible para el producto, compatibilidad con las decisiones vigentes y tu recomendación. No edites documentos ni marques tareas hasta que yo decida.

Prestá especial atención a P-58:
- La administración de personas no debe dar acceso general al feedback.
- El rol de administradora, por sí solo, no concede acceso a feedback.
- El acceso de líder depende de una asignación y queda limitado a las personas asignadas.
- Analizá explícitamente si permitir que una administradora se asigne a sí misma como líder convierte su capacidad administrativa en una vía para obtener acceso al feedback. Revisá también qué pasa si una administradora asigna a otra cuenta administradora.
- Presentá alternativas concretas y su consecuencia; no des por aprobada ninguna.

Para P-59 y P-60, contrastá las alternativas con las reglas actuales de personas inactivas, asignaciones, fechas y respuestas idempotentes. Para P-61, comprobá el índice único parcial en esquema y specs. Para P-62 y P-63, verificá las convenciones de validación y respuestas 422.

Mantené fuera de alcance las invitaciones de T1.2, el cambio de D4 y cualquier implementación. No corras pruebas ni validaciones; no hagas stage, commit, push ni archive. Conservá los cambios previos sin tocar.

Al final, mostrámelas decisiones pendientes en formato breve, destacando las que necesitan una decisión de producto mía. Informá rama, HEAD y estado del stage.
````

## Resultado registrado

- **Sin ediciones:** el pedido prohibía editar documentos y marcar tareas
  hasta la decisión de Pablo. Se registra recién en M440, cuando editar
  quedó autorizado.
- **Matriz:** P-56 a P-63, con la propuesta, el efecto visible, la
  compatibilidad y una recomendación, contrastadas con el código y el
  esquema en `dfb9c1e`, D1 y PP-8.
- **P-56:** se detectó el choque con el orden de P-73. Se propuso que, en
  T1.2, el enlace «Administración» lleve a «Cuentas».
- **P-58:**
  - Ser administradora no da acceso al feedback de otros. La
    autoasignación da capacidad de líder, no lectura de entradas ajenas.
  - Una administradora que asigna a otra equivale a cualquier asignación.
  - Alternativas A (permitir), B (excluir la propia cuenta), C (permitir y
    registrar quién asigna) y D (descartada por D1).
  - **Recomendación:** C.
- **P-59 y P-60:** se recomendó A.
- **P-57 y P-61 a P-63:** aprobarlas tal cual.
- **Sin hacer:** sin pruebas ni validaciones, sin stage, commit, push ni
  archivo. Rama `feature/entrega-final-pp`, HEAD `dfb9c1e`, stage vacío.
