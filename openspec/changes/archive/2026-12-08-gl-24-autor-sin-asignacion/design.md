# Design

> Publicado y archivado, no desplegado (08/12/2026). Conformidad
> visual de Pablo registrada (M799). Publicado en `355ed01`, con el CI
> remoto en verde según Pablo (4.1); no desplegado en producción por
> decisión de Pablo (4.2) y archivado (4.3, M806). Fuente:
> `docs/tickets/GL-24-autor-sin-asignacion.md`.

## Context

I5 del Anexo G (T5.1, PT-11). Las dos decisiones que el Anexo G marcaba
como bloqueantes están resueltas en el Anexo C (C3): los datos mínimos
del autor sin asignación (AM-1) son el nombre de la persona, la fecha del
hecho, el estado y su propio texto, y el motivo del autor al revocar es
opcional, que P-81 (GL-19) fijó como revocación sin motivo.

Lo que ya existía: el detalle propio sin asignación, por URL directa, sin
enlace a la ficha ni escritura (GL-06, P-24); «Dejar de compartir» sin
asignación (GL-19, P-86); la escritura vuelve al reasignar, y las
comparticiones perdidas como destinatario no se recuperan (P-79). Faltaba
desde dónde llegar a esas entradas: la spec `feedback-capture` dejaba 3.10
y 4.14 parciales por falta de listado. Ni el Anexo G ni el Anexo A dicen
dónde se muestran; el asistente lo preguntó antes de implementar.

## Decisions

### D1. Sección en «Personas» (P-92)

Debajo del listado de personas asignadas, «Entradas sobre personas que ya
no acompañás», solo si hay alguna. También aparece cuando la cuenta no
tiene personas asignadas. Sin ruta ni navegación nuevas.

### D2. Qué entradas (P-93)

Las entradas propias, borradores incluidos, sobre personas con una
asignación terminada de la cuenta y sin otra activa. Parte del alcance de
entradas (`policy_scope`) y filtra por autor. Una persona inactiva con la
asignación activa no entra: su detalle sigue solo por URL directa. Si la
cuenta no tiene asignaciones terminadas, no se consultan entradas, y los
conteos de «Personas» siguen en una sola consulta (GL-14).

### D3. Datos de cada fila (P-94, AM-1)

Fecha del hecho, nombre de la persona, estado (con «Lista · compartida con
N» contado en una sola consulta) y los primeros 80 caracteres del
contexto, como la cronología. Cada fila enlaza solo al detalle. Sin rol,
equipo, enlace a la ficha ni acciones. Orden: persona por nombre y, dentro
de cada una, la cronología (P-10).

### D4. Specs

- `people-browsing`: requisito nuevo «Entradas sobre personas que ya no
  acompaña».
- `feedback-capture`, «Detalle sin acceso a la ficha»: reemplaza «Sin
  listado: 3.10 y 4.14 quedan parciales» por la llegada desde
  «Personas», con un escenario nuevo.

## Risks / Trade-offs

- Una consulta a `assignments` más en cada carga de «Personas», y otra de
  entradas solo con asignaciones terminadas.
- La sección puede crecer sin paginación; el volumen de la demo no lo
  justifica.

## Open Questions

Ninguna. La conformidad visual está registrada (tarea 3.2, M799).

## Registro

### Implementación (08/12/2026, local, sin commit)

- **Decisiones:** antes de implementar, el asistente preguntó dónde
  mostrar la lista, si incluir personas inactivas y qué texto mostrar;
  Pablo eligió las opciones recomendadas (P-92 a P-94).
- **Pruebas primero:** `spec/requests/people_unassigned_entries_spec.rb`,
  con 7 ejemplos: datos mínimos y contexto recortado, también del
  borrador; enlaces solo al detalle, sin datos de la ficha ni acciones;
  sección sin personas asignadas; exclusiones (persona asignada inactiva,
  entradas de otra cuenta y recibidas); sin sección; reasignación; y el
  recorrido de PT-11 hasta revocar. Antes de implementar fallaron 4,
  todos porque la sección no existía; los 3 negativos ya pasaban.
- **Desvío corregido:** la primera versión consultaba entradas en cada
  carga y rompió `people_counts_spec.rb` («una sola consulta de
  entradas», GL-14). Se resolvió consultando primero las asignaciones
  terminadas, sin cambiar esa prueba.
- **Código:** `PeopleController#load_unassigned_entries`, la sección en
  `app/views/people/index.html.erb` y sus reglas en
  `app/assets/stylesheets/application.css`.
- **Pruebas existentes ajustadas:** `people_administration_spec.rb`
  (terminar, T1.3 de GL-04) y `people_status_spec.rb` (asignación
  terminada durante la baja, GL-18) comprobaban que el HTML de «Personas»
  no contuviera «Ada Ejemplo». Con P-92, el nombre aparece en la sección
  nueva, sin enlace a la ficha. Ahora comprueban que la persona no esté en
  el listado de asignadas y que no haya enlace a su ficha; el 404 de la
  ficha no cambia.
- **Verificación local:** pruebas afectadas (Personas, conteos,
  compartición, ficha, listado en el navegador y autorización): 113
  ejemplos, 0 fallos. `bin/bundler-audit update` en código 0. `bin/ci`:
  la primera corrida terminó en código 1 por esas 2 pruebas; ajustadas, la
  segunda terminó en código 0, con 753 ejemplos, 0 fallos, sin
  infracciones y Brakeman sin advertencias. `openspec validate --all
  --strict`: 25 de 25.
- **Pendiente:** conformidad visual (3.2), commit, push y CI remoto (4.1),
  despliegue si Pablo lo decide (4.2) y archivo (4.3), cada paso con su
  autorización.

### Captura para la revisión visual (08/12/2026, M798)

- Una prueba de sistema fuera del repositorio, con Chrome sin interfaz y
  datos ficticios en la base de pruebas, abrió «Personas» y guardó la
  pantalla renderizada en
  `/home/pablo/Descargas/gl-24-entradas-sin-asignacion.png` (1280 × 757
  px). Se ven la persona asignada y la sección «Entradas sobre personas
  que ya no acompañás» con dos filas: «10/11/2026 · Ada Ejemplo · Lista ·
  compartida con 1» con el contexto recortado, y «20/11/2026 · Ada Ejemplo
  · Borrador · solo vos». La prueba comprobó que no hubiera correos en la
  página. La imagen no se copió al repositorio.
- La conformidad visual (3.2) quedó pendiente de la revisión de Pablo.

### Conformidad visual (08/12/2026, tarea 3.2, M799)

- **Revisión:** Pablo revisó en esta conversación la captura de M798,
  `/home/pablo/Descargas/gl-24-entradas-sin-asignacion.png`, y dio su conformidad: la
  sección se distingue, las filas se leen y el borrador tiene un
  tratamiento visual diferente.
- **Alcance:** la captura es a 1280 px; no se revisó en móvil.
- **Pendiente, cada paso con su autorización:** commit, push y CI remoto
  (4.1), despliegue si Pablo lo decide (4.2) y archivo (4.3).

### Publicación y cierre sin despliegue (08/12/2026, tareas 4.1 y 4.2, M800 a M806)

- **Stage y commit (M800):** 18 rutas de GL-24; en `prompts.md`, solo su
  fila, separada con un parche aplicado con `git apply --cached`. Commit
  `355ed01` («feat(gl-24): listar entradas propias sin asignación»).
- **Push (M801):** `8f96413..355ed01` en
  `growth-log-publico/feature/entrega-final-pp`, sin force, con la cuenta
  `pablo-wpify`.
- **CI remoto, según informó Pablo (M806):**
  [48183648148](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48183648148),
  en `success`. `scan_ruby`, `scan_js` y `lint` en success, y `test` en
  success con 753 ejemplos y 0 fallos.
- **Decisión de Pablo (M806):** GL-24 no se despliega para esta entrega.
  La tarea 4.2 se cierra como decisión de alcance: está publicado y con
  el CI en verde, pero **no desplegado en producción**.
- **Archivo (4.3, M806):** sin ajustes editoriales, `openspec archive
  gl-24-autor-sin-asignacion -y` aplicó el requisito agregado a
  `people-browsing` y el modificado a `feedback-capture`, y `openspec
  validate --all --strict` dio 24 de 24.
