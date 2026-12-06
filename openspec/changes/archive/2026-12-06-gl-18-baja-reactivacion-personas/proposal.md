# Proposal

> **Publicado y archivado (06/12/2026).** P-74 a P-78 resueltas por Pablo.
> Implementado en M608, con `bin/ci` en código 0 (662 ejemplos, 0 fallas),
> y conformidad visual de Pablo (tarea 3.2, M610), con observaciones
> menores no bloqueantes. Publicado en `935b5e9` con el CI
> [47661073034](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47661073034) en verde (4.1) y archivado
> en M619 (4.2). Fuente:
> `docs/tickets/GL-18-baja-reactivacion-personas.md`.

## Why

Una administradora crea y edita personas desde la vista de administración
(GL-04, T1.3), pero no puede darlas de baja ni reactivarlas: la acción no
existe en la interfaz. La tarea T7.1 del Anexo G (I7) y los criterios 1.6,
1.7 y 1.14 la piden. El modelo ya la soporta: `people.active`, el alcance
de personas que excluye a las inactivas y las reglas de lectura y
escritura sobre una persona inactiva están especificadas y probadas
(`people`, `people-browsing`, `authorization`, `feedback-capture` y
`people-administration`).

## What Changes

- **Dar de baja** a una persona activa y **reactivar** a una inactiva desde
  su ficha de administración, solo para administradoras activas.
  - Rutas propias bajo `/administracion`, con autorización y alcance en
    cada acción; responden 404 a cualquier otra cuenta (regla vigente de
    `authorization`).
  - «Dar de baja» pide confirmación del navegador; «Reactivar», no (P-75).
  - Repetir la acción sobre el estado ya alcanzado no cambia nada.
  - Ninguna acción lee ni muestra feedback.
- **Asignaciones (P-74):** dar de baja conserva las asignaciones activas,
  como fija la spec vigente `people`, y no borra asignaciones ni entradas.
  Al reactivar, los líderes con asignación activa recuperan la ficha y lo
  demás que les corresponde por las reglas vigentes.
- **No incluye:** desactivar cuentas, el último administrador, la doble
  función (T7.2 a T7.4), la vista del autor sin asignación (I5), borrar
  personas, un filtro en el listado de administración (P-76) ni el registro
  de quién y cuándo dio de baja (P-77).

## Capabilities

### New Capabilities

- Ninguna.

### Modified Capabilities

- `people-administration`: tres requisitos nuevos (`ADDED`), «Dar de baja
  una persona», «Reactivar una persona» y «Baja y reactivación repetidas y
  sin feedback».

`people-browsing`, `authorization` y `feedback-capture` ya cubren a la
persona inactiva y no cambian: este cambio las verifica después de una baja
hecha por la interfaz.

## Impact

- **Código, al implementar:** las dos rutas `PATCH` de P-78 y sus acciones
  en `Administration::PeopleController` (o un controlador propio), los
  botones en `app/views/administration/people/show.html.erb`, con la
  confirmación de P-75, y los avisos. Sin cambios en `PersonPolicy`,
  `AdministrationPolicy` ni el alcance de personas.
- **Esquema:** ninguno (P-77).
- **Pruebas, al implementar:** política, peticiones (con el actor que no
  debe poder, también por URL directa), comportamiento, privacidad y
  sistema a 1280 y 375 px.
- **Render y datos:** ninguno. No cambia la configuración ni los datos de
  la demo.
