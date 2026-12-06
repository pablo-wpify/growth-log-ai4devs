# M430. Revisión de P-56 a P-63 del borrador SDD de GL-04

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.3) |
| Tipo | fase documental (SDD): revisión del borrador |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `81ea22cf1112ae574f83f784bfd0be086a72d8dab2c5d27005fd280d9dbcf24d` |
| Fecha y hora (UTC) | 2026-11-22 21:37:45 |

## Texto original

````text
Continuá la revisión del borrador SDD de GL-04, limitado a T1.3. Revisá los documentos del cambio, el ticket, el plan y las decisiones vigentes D1 y PP-8, además de las specs relacionadas. No te bases solo en el resumen de la conversación.

Alcance: revisar P-56 a P-63 y corregir el borrador documental si hace falta. No implementes código, no corras pruebas, no hagas stage, commit, push ni archive.

Criterios para la revisión:

- P-56 y P-57: verificá que las rutas y la vista de administración permitan gestionar datos de personas sin consultar ni mostrar feedback.
- P-58: hacé explícita la separación de permisos. El rol de administradora permite gestionar personas y asignaciones; por sí solo no concede acceso a feedback. Una cuenta administradora asignada como líder puede acceder al feedback únicamente por esa asignación y dentro de los permisos vigentes de líder. No agregues acceso general a feedback desde la administración.
- P-59: revisá qué establecen las reglas actuales sobre asignaciones activas si una persona está inactiva. No inventes una revocación o conservación de acceso: si no está definido, dejalo como decisión pendiente y explicá la consecuencia.
- P-60: verificá cómo se representan y calculan las fechas en el proyecto. Especificá la fecha de fin según la convención existente y qué ocurre si se intenta terminar una asignación que ya terminó. Si la convención no permite decidirlo, dejalo señalado como pendiente.
- P-61: comprobá el modelo y los índices actuales. La protección contra duplicados concurrentes debe tener garantía en la base de datos, si el modelo la permite; identificá el mecanismo propuesto y su delta. No afirmes que ya existe sin verificarlo.
- P-62 y P-63: verificá que la normalización, los errores de validación y la respuesta 422 coincidan con las convenciones actuales.

Dejá P-56 a P-63 como propuestas pendientes de mi decisión. No marques 0.3 como completa ni 0.4 como autorizada. Si algún punto requiere una decisión mía, mostrala claramente con alternativas y consecuencias, sin bloquear el resto de la revisión.

Al terminar, informá:
1. qué documentos modificaste y por qué;
2. qué decisiones siguen pendientes, especialmente P-58, P-59 y P-60;
3. si cambió algún delta y el resultado de `openspec validate --all --strict`;
4. rama, HEAD, estado del stage y cambios ajenos que conservaste intactos.
````

## Resultado registrado

- **Revisión contra el código y el esquema en `dfb9c1e`**:
  - P-56 y P-57 se verificaron sin cambios de fondo.
  - Se ampliaron P-58 a P-63 en el diseño y en la sección 5.5 del plan.
- **P-58:** quedó explícita la separación de permisos.
  - El rol gestiona personas y asignaciones, y por sí solo no da acceso al
    feedback.
  - Asignada como líder, una administradora accede solo por esa asignación
    y con los permisos de líder.
  - Pendiente: la autoasignación.
- **P-59:** se documentaron las reglas vigentes de persona inactiva: la
  asignación se conserva y no da acceso a la ficha. Pendiente: asignar a
  una persona inactiva.
- **P-60:** `datetime`, `Time.current` y la zona de la aplicación;
  actualización condicionada a `ended_at IS NULL`. Pendiente: terminar
  una asignación ya terminada (A, como P-25, o B, 404).
- **P-61:** se verificó el índice único parcial
  `index_assignments_one_active_per_pair`; sin migración.
- **P-62:** convenciones de `normalizes` y el mensaje «Indicá el nombre.»,
  porque el proyecto solo tiene `en.yml`.
- **P-63:** 422 con `:unprocessable_content`; los errores de asignación
  vuelven a mostrar la ficha de administración.
- **Delta modificado:** `people-administration`, en «Crear una persona»,
  «Asignación activa repetida» y «Terminar una asignación» (escenario
  nuevo «Terminar dos veces»). Los requisitos miden menos de 500
  caracteres (el mayor, 423).
- **Otros archivos:** el diseño, las tareas (1.3) y el plan (sección 5.5).
- **Validación:** `openspec validate --all --strict`: 22 de 22, código 0.
- **Sin hacer:** sin código, sin pruebas, sin stage, commit, push ni
  archivo. Las tareas 0.3 y 0.4 siguen abiertas.
