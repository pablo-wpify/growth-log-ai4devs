# Design

> Implementado y verificado en local, sin commit (08/12/2026). Decisiones
> P-88 a P-91 aprobadas y conformidad visual registrada (M781). Fuente:
> `docs/tickets/GL-23-otros-lideres-ficha.md`.

## Context

T4.2 del Anexo G: «nombres de los otros líderes en la ficha» (1.18,
PT-12). GL-19 la dejó fuera con P-85, y las specs `people-browsing` y
`entry-sharing` prohíben hoy que la ficha nombre a los otros líderes. El
selector de destinatarios del detalle (GL-19) ya calcula un conjunto
parecido: cuentas activas con una asignación activa con la persona, sin
el autor.

## Decisions

### D1. Quiénes se nombran (P-89, aprobada)

`User.active` (sin `deactivated_at` y con contraseña, es decir, sin las
invitadas) con una asignación activa (`ended_at` nulo) con la persona,
sin la cuenta que mira, ordenadas por nombre e id. Es la misma base que
`EntryPage#eligible_recipients`, sin el filtro de comparticiones. Una
administradora asignada se nombra porque, para esa persona, es líder
(1.21). La persona ya llega del alcance de `PersonPolicy`: sin asignación
activa, la ficha responde 404 y no hay nombres que mostrar.

### D2. Solo nombres (P-91, aprobada)

La consulta toma solo `name` (`pluck`). La vista no recibe registros de
`User`, así que no puede mostrar el correo ni otros datos por descuido.
La línea no tiene enlaces ni acciones; compartir sigue en el detalle de
la entrada (P-83).

### D3. Ubicación y texto (P-88 y P-90, aprobadas)

Debajo del rol y el equipo, en el encabezado de la ficha: «Otros líderes:
Lara Líder y Zoe Líder», con `to_sentence` y la conjunción «y». Sin otros
líderes, la línea no se muestra. Se agrega una regla de estilo mínima
(`.person-other-leaders`) con los tokens existentes.

### D4. Specs

- `people-browsing`, «Ficha con datos mínimos»: pasa de prohibir los
  nombres (P-85) a exigirlos, sin datos de contacto ni entradas ajenas,
  con escenarios para PT-12, las exclusiones, la administradora asignada
  y la ficha sin otros líderes.
- `entry-sharing`, «Destinatarios elegibles»: deja de prohibir que la
  ficha liste a los otros líderes y exige que no ofrezca compartir.

## Risks / Trade-offs

- La ficha revela a un líder quién más acompaña a la persona. Es lo que
  pide 1.18; la privacidad de las entradas no cambia (PP-2).
- Una consulta más por ficha, acotada por la persona.

## Open Questions

Ninguna. P-88 a P-91 fueron aprobadas por Pablo (M781), y la conformidad
visual está registrada (tarea 3.2).

## Registro

### Implementación (08/12/2026, local, sin commit)

- **Pruebas primero:** en `spec/requests/people_spec.rb`, las dos pruebas
  que exigían que la ficha no nombrara al otro líder se reemplazaron por
  el bloque «otros líderes en la ficha», con 6 ejemplos: PT-12 en los dos
  sentidos; sin correo, entradas privadas ni acciones; exclusiones y
  orden; administradora asignada; sin otros líderes; líder sin
  asignación (404). En `spec/requests/entry_sharing_visibility_spec.rb`,
  la prueba de P-85 pasó a exigir los nombres sin formulario de
  compartir. Antes de implementar fallaron 5, todos porque no existía la
  línea; los de «sin otros líderes» y «sin asignación» ya pasaban, porque
  protegen algo que se cumplía.
- **Código:** `PersonPage#other_leaders_of` y la línea en
  `app/views/people/show.html.erb`, con `.person-other-leaders` en
  `app/assets/stylesheets/application.css`.
- **Verificación local:** pruebas afectadas (ficha, compartición,
  entradas de la persona, listado en el navegador y autorización): 87
  ejemplos, 0 fallos. `bin/bundler-audit update` en código 0. `bin/ci`:
  la primera corrida terminó en código 1 solo por RuboCop, por líneas en
  blanco de más en la prueba. Corregidas, la segunda terminó en código 0,
  con 746 ejemplos, 0 fallos, sin infracciones y Brakeman sin
  advertencias. `openspec validate --all --strict`: 25 de 25.
- **Pendiente en ese momento:** confirmación de P-88 a P-91 (0.3),
  conformidad visual (3.2), commit, push y CI remoto (4.1), despliegue si
  Pablo lo decide (4.2) y archivo (4.3).

### Decisiones y conformidad visual (08/12/2026, M780 y M781)

- **Captura (M780):** una prueba de sistema fuera del repositorio abrió la
  ficha en Chrome sin interfaz, con datos ficticios en la base de
  pruebas, y guardó la pantalla renderizada en
  `/home/pablo/Descargas/gl-23-otros-lideres-ficha.png` (1280 × 757 px). Muestra
  «Otros líderes: Lara Líder y Zoe Líder» debajo del rol y el equipo, sin
  correos. La imagen no se copió al repositorio.
- **Decisiones (M781):** Pablo aprobó P-88 a P-91 sin cambios (tarea 0.3).
- **Conformidad visual (M781):** registrada sobre esa captura (tarea 3.2).
- **Pendiente, cada paso con su autorización:** commit, push y CI remoto
  (4.1), despliegue si Pablo lo decide (4.2) y archivo (4.3).
