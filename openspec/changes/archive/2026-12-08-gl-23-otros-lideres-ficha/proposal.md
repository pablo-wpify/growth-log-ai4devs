# Proposal

> **Implementado y verificado en local, sin commit (08/12/2026).** Pedido
> por Pablo; P-88 a P-91 aprobadas y conformidad visual registrada (M781).
> Publicado en `6898279`, con el CI remoto en verde según Pablo (4.1); no
> desplegado en producción por decisión de Pablo (4.2) y archivado (4.3,
> M790). Fuente: `docs/tickets/GL-23-otros-lideres-ficha.md`.

## Why

El criterio 1.18 pide que, en la ficha de una persona asignada, el líder
vea los nombres de los demás líderes activos que la acompañan, sin sus
entradas privadas ni sus datos de contacto. Es T4.2 del Anexo G (PT-12).
GL-19 lo dejó fuera (P-85), y las specs vigentes lo prohíben.

## What Changes

- La ficha del líder muestra «Otros líderes: …» con los nombres de las
  cuentas activas que tienen una asignación activa con la persona, sin la
  cuenta propia, ordenados por nombre (P-88 y P-89).
- Sin otros líderes, la línea no aparece (P-90). Solo nombres: sin
  correo, fechas, enlaces ni acciones (P-91).
- Se quitan las prohibiciones de P-85 sobre la ficha en `people-browsing`
  y `entry-sharing`. El selector de destinatarios del detalle no cambia.

## Capabilities

### Modified Capabilities

- `people-browsing`: «Ficha con datos mínimos» incluye los nombres de los
  otros líderes activos asignados.
- `entry-sharing`: «Destinatarios elegibles» deja de prohibir que la ficha
  los liste.

## Impact

- `app/controllers/concerns/person_page.rb` y
  `app/views/people/show.html.erb`.
- Pruebas de peticiones de la ficha y de la compartición.
