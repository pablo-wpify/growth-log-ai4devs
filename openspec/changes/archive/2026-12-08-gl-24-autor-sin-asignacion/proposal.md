# Proposal

> **Publicado y archivado, no desplegado (08/12/2026).** Pedido
> por Pablo; P-92 a P-94 decididas por Pablo; conformidad visual (M799).
> Publicado en `355ed01`, con el CI remoto en verde según Pablo (4.1); no
> desplegado en producción por decisión de Pablo (4.2) y archivado (4.3,
> M806). Fuente:
> `docs/tickets/GL-24-autor-sin-asignacion.md`.

## Why

I5 del Anexo G (T5.1, PT-11): un autor cuya asignación terminó sigue
leyendo sus entradas con datos mínimos y puede revocar sus comparticiones.
El detalle y la revocación ya existen (GL-06, GL-19), pero el autor no
tiene desde dónde llegar a sus entradas: la spec `feedback-capture` deja
3.10 y 4.14 parciales por falta de un listado.

## What Changes

- «Personas» suma la sección «Entradas sobre personas que ya no
  acompañás» con las entradas propias sobre personas sin asignación
  activa con la cuenta, incluidos los borradores (P-92 y P-93).
- Cada fila muestra el nombre de la persona, la fecha del hecho, el estado
  y el contexto recortado a 80 caracteres (P-94, AM-1), y enlaza solo al
  detalle de la entrada.
- `feedback-capture` deja de registrar la falta de listado.

## Capabilities

### Modified Capabilities

- `people-browsing`: requisito nuevo «Entradas sobre personas que ya no
  acompaña».
- `feedback-capture`: «Detalle sin acceso a la ficha» sin la nota de
  listado faltante.

## Impact

- `app/controllers/people_controller.rb`, `app/views/people/index.html.erb`
  y `app/assets/stylesheets/application.css`.
- Pruebas de peticiones de «Personas» y de sistema del recorrido PT-11.
