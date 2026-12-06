# Design

> **Publicado y archivado (06/12/2026).** P-74 a P-78 resueltas por Pablo.
> Implementado en M608, con `bin/ci` en código 0 (662 ejemplos, 0 fallas),
> y conformidad visual de Pablo (tarea 3.2, M610), con observaciones
> menores no bloqueantes. Publicado en `935b5e9` con el CI
> [47661073034](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47661073034) en verde (4.1) y archivado
> en M619 (4.2). Fuente:
> `docs/tickets/GL-18-baja-reactivacion-personas.md`.

## Context

| Fuente | Qué aporta |
|---|---|
| Anexo G, I7, T7.1 | baja y reactivación de personas; criterios 1.6, 1.7 y 1.14; depende de T1.3 |
| Anexo A, 1.6, 1.7 y 1.14; PP-8, PP-9 | dejar de aparecer en los listados conservando el historial; ver y reactivar en la administración; «Personas» solo con activas |
| Spec `people`, «Estado activo de la persona» | el estado es independiente de las asignaciones: desactivar **no termina ni borra** las asignaciones |
| Spec `people-administration` | el listado y la ficha ya muestran «Activa» o «Inactiva»; a una persona inactiva no se le asigna (P-59, M440) |
| Specs `people-browsing` y `authorization` | una persona inactiva no aparece en «Personas» y su ficha de líder responde 404, aunque haya asignación activa; las acciones de administración responden 404 a quien no es administradora activa |
| Specs `feedback-capture` y `authorization`; PP-9 | el autor conserva la lectura de sus entradas sobre una persona inactiva y no crea ni edita |

**Comprobado en el código (06/12/2026, HEAD `96bef4c`):**

- `people.active` (booleano, `true` por defecto) y `Person.active`
  existen; `PersonPolicy::Scope` exige persona activa y asignación activa.
- `FeedbackEntryPolicy#show?` es solo `author?`; crear y editar exigen la
  persona en el alcance, así que fallan con la persona inactiva.
- `Administration::PeopleController#update` solo permite `name`, `role` y
  `team`: no hay forma de cambiar `active` por la interfaz.
- La ficha de administración ya muestra `person_status_label` y, si la
  persona está inactiva, el aviso «Mientras la persona esté inactiva, sus
  líderes no acceden a su ficha.»
- `Administration::BaseController` autoriza `administration.manage?` en
  cada acción y ofrece `policy_scope` de `Person`.

## Goals / Non-Goals

**Goals:** las acciones de baja y reactivación en la ficha de
administración, autorizadas y con alcance, idempotentes, sin leer
feedback, y su verificación de punta a punta con las reglas vigentes.

**Non-Goals:** desactivar cuentas (T7.2), último administrador (T7.3),
doble función (T7.4), vista del autor sin asignación (I5), borrar personas,
cambios en `PersonPolicy` o en el alcance de personas.

## Decisions

### P-74. Asignaciones activas al dar de baja y al reactivar (decidida, 06/12/2026: A)

**Lo que ya está definido:** la spec `people` dice que desactivar no
termina ni borra las asignaciones, y P-59 (M440) se apoyó en esa regla.
Mientras la persona está inactiva, las asignaciones activas no dan acceso
(`authorization`).

**Lo que no está definido:** si eso es lo que se quiere también para la
baja hecha desde la interfaz, y qué pasa al reactivar.

| Alternativa | Al dar de baja | Al reactivar | Consecuencias |
|---|---|---|---|
| **A. Conservar (regla vigente)** | las asignaciones siguen activas | los líderes recuperan la ficha y la escritura sin otro paso | sin cambios de spec; una baja temporal se revierte sola; quien reactiva debe saber que devuelve el acceso |
| **B. Terminar al dar de baja** | se terminan todas, con fecha de fin | nadie recupera acceso; hay que reasignar | más conservador para la privacidad; cambia la spec `people` (`MODIFIED`) y contradice el supuesto de P-59; pierde la continuidad de una baja temporal |
| **C. Elegir en la confirmación** | la administradora elige conservar o terminar | según lo elegido | más flexible; más interfaz y pruebas; depende de P-75 |

**Decisión de Pablo:** A. Dar de baja conserva las asignaciones activas y
no borra asignaciones ni entradas. Al reactivar, los líderes con
asignación activa recuperan la visibilidad que les corresponde por las
reglas vigentes. No cambia la spec `people` ni P-59. La ficha y el aviso
del resultado dicen que reactivar devuelve el acceso (P-78).

### P-75. Confirmación (decidida, 06/12/2026: B solo para la baja)

- **A. Sin confirmación**, como «Terminar asignación» (T1.3). Más simple.
- **B. Confirmación en el navegador** (`data-turbo-confirm`) solo para la
  baja. En M444 Turbo no mostraba una confirmación de 200; un diálogo
  previo al envío no tiene ese problema, pero hay que probarlo con Chrome.
- **C. Página de confirmación** sin Turbo Drive, como invitar (M444).

**Decisión de Pablo:** confirmación del navegador solo para «Dar de baja»
(B); «Reactivar» se envía sin confirmación (A). La confirmación se prueba
con Chrome en las pruebas de sistema.

### P-76. Buscar personas inactivas en la administración (decidida, 06/12/2026: A)

El criterio 1.7 dice «cuando las busco en la vista de administración,
puedo verlas y reactivarlas». Hoy el listado de administración ya muestra
**todas** las personas con su estado en texto, ordenadas por nombre.

- **A. Suficiente con el listado actual:** se las ve y se entra a su
  ficha para reactivarlas.
- **B. Sumar un filtro** «Todas / Activas / Inactivas» en el listado de
  administración.

**Decisión de Pablo:** A. Sin filtro: el listado de administración ya
incluye personas activas e inactivas con su estado, y eso cubre 1.7.

### P-77. Registro de quién y cuándo (decidida, 06/12/2026: A)

- **A. Sin registro:** solo cambia `people.active`. Sin migración.
- **B. Registrar** `deactivated_at` y quién dio de baja, como
  `assignments.assigned_by_id` (P-58). Requiere migración y amplía el
  alcance.

**Decisión de Pablo:** A. Sin registro de quién y cuándo y sin migración
en este cambio; solo cambia `people.active`.

### P-78. Rutas, textos, ubicación y avisos (decidida, 06/12/2026)

- **Ubicación:** en la ficha de administración, en `.actions`, junto a
  «Editar»: «Dar de baja» si está activa, «Reactivar» si está inactiva.
- **Avisos al volver:** «<Nombre> quedó inactiva. Sus líderes ya no acceden
  a su ficha.» y «<Nombre> quedó activa. Sus líderes asignados vuelven a
  acceder.».
- **Estado:** se conservan «Activa» e «Inactiva» del listado y la ficha.
- **Rutas (decididas):** `PATCH /administracion/personas/:id/baja` y
  `PATCH /administracion/personas/:id/reactivar`, explícitas como las de
  T1.3, sin `PUT`.

## Diseño técnico

- Dos acciones en `Administration::PeopleController` (`deactivate` y
  `reactivate`) o un controlador `Administration::PersonStatusesController`;
  cada una busca a la persona en `administration_people`
  (`policy_scope` de `AdministrationPolicy`) y actualiza solo `active`.
- Idempotencia: si el estado ya es el pedido, no se escribe y se vuelve a
  la ficha con el mismo destino.
- La ficha decide el botón según `@person.active?`; «Dar de baja» lleva
  la confirmación del navegador (P-75); el formulario de asignar ya se
  oculta para personas inactivas (P-59).
- Las asignaciones no se tocan en ninguna de las dos acciones (P-74).
- Sin cambios en `PersonPolicy`, `FeedbackEntryPolicy` ni el alcance.

## Risks / Trade-offs

- **Reactivar devuelve el acceso de golpe** (P-74). Mitigación: aviso en
  la ficha y en el resultado (P-78).
- **Baja por error.** Mitigación: confirmación del navegador (P-75).
- **Sin auditoría** (P-77): no se sabe quién ni cuándo dio de baja.

## Migration Plan

Ninguna (P-77).

## Open Questions

Ninguna: P-74 a P-78 están resueltas, GL-18 figura en la secuencia del
plan de la entrega final (fila 7, tarea 0.5) y la implementación está
autorizada (tarea 0.4) y completada (M608). La publicación (4.1) y el
archivo (4.2) también están completos.

## Registro

- **06/12/2026, borrador:** ticket, propuesta, delta de
  `people-administration`, este diseño y las tareas. Sin implementar, sin
  stage ni commit. La validación estricta queda en la tarea 0.2.
- **06/12/2026, validación (tarea 0.2):** `openspec validate --all --strict`
  en 24 de 24, código 0, con este cambio y sus deltas.
- **06/12/2026, decisiones de Pablo:** P-74 A (conservar las asignaciones;
  al reactivar, los líderes recuperan la visibilidad), P-75 confirmación del
  navegador solo para la baja, P-76 A (sin filtro), P-77 A (sin registro ni
  migración) y P-78 con las rutas `PATCH` propuestas. El delta de
  `people-administration` ya no deja condiciones abiertas; para cumplir la
  validación estricta (requisitos de menos de 500 caracteres), la
  repetición y la ausencia de feedback pasaron a un tercer requisito.

### Registro de la implementación (06/12/2026, local, sin commit)

Autorizada por Pablo el 06/12/2026 (tarea 0.4), sin ampliar a T7.2–T7.4
ni I5 y sin desplegar.

- **Pruebas primero:** `spec/requests/people_status_spec.rb` (13 ejemplos:
  autorización, comportamiento, efecto con las reglas vigentes y sin
  lectura de feedback), `spec/system/people_status_spec.rb` (3 ejemplos) y
  las dos rutas nuevas en `authorization_coverage_spec.rb` y
  `route_protection_spec.rb`. Antes de implementar fallaron 16 ejemplos,
  por la razón esperada: las rutas no existían (404 o persona sin cambios).
- **Implementación:**
  - rutas `PATCH /administracion/personas/:id/baja` y
    `PATCH /administracion/personas/:id/reactivar` (P-78);
  - acciones `deactivate` y `reactivate` en
    `Administration::PeopleController`, con la persona del alcance de
    administración y una actualización condicionada al estado contrario
    (como terminar una asignación, P-60): si ya estaba en el estado
    pedido, vuelve a la ficha sin aviso;
  - en la ficha, «Dar de baja» con `data-turbo-confirm` («¿Dar de baja a
    <Nombre>? Sus líderes dejarán de acceder a su ficha hasta que la
    reactives.») y «Reactivar» sin confirmación (P-75);
  - avisos de P-78, y el aviso de la ficha de una persona inactiva suma
    «Al reactivarla, los líderes asignados vuelven a acceder.» (P-74);
  - solo cambia `people.active`; asignaciones, entradas y esquema, sin
    cambios (P-74 y P-77). `PersonPolicy` y el alcance no cambiaron.
- **Gate:** `bin/bundler-audit update` en código 0 y `bin/ci` en código 0,
  con 662 ejemplos y 0 fallas.
- **Desvíos y hallazgos:**
  - **Texto de la confirmación:** P-75 no fijaba el texto; se eligió el de
    arriba.
  - **Confirmación en la prueba de sistema:** en lugar del diálogo nativo
    (`accept_confirm`), la prueba reemplaza `window.confirm`, que Turbo
    llama para `data-turbo-confirm`, registra el texto y elige la
    respuesta. Comprueba lo mismo (el texto, que cancelar no envía nada y
    que reactivar no pide confirmación) sin depender del diálogo.
  - **Dependencia de orden en pruebas de sistema:** en las primeras
    corridas de `bin/ci`, la prueba existente del foco inicial del login
    (`sign_in_presentation_spec.rb:144`) falló después de las pruebas
    nuevas, aunque sola pasaba. Se reprodujo en orden fijo y se resolvió
    fijando el tamaño de la ventana (1280 × 900) en la prueba de foco de
    GL-18, que corría al ancho de 375 px que dejaba la anterior. Después,
    la suite de sistema pasó dos veces en orden aleatorio (71 de 71) y
    `bin/ci` en código 0.
  - **Prueba intermitente ajena:** en una corrida, una prueba existente de
    T1.3 (`people_administration_spec.rb`, «crea una persona, le asigna
    un líder y termina la asignación») falló con un nodo obsoleto de
    Selenium; pasó tres veces sola y en las corridas siguientes. No se
    modificó.
  - **Cuenta invitada en la 1.1:** no puede tener sesión (sin
    contraseña); se cubre la administradora desactivada.
  - **Prueba de reactivar:** necesita un segundo líder elegible, porque
    sin elegibles la ficha no muestra el formulario de asignar (T1.3).
- **Pendiente:** la conformidad visual de Pablo (3.2), la validación
  registrada (0.2), y el commit, el push, el CI remoto y el archivo (4.1 y
  4.2), cada paso con su autorización.

### Conformidad visual (06/12/2026, tarea 3.2)

- **Veredicto de Pablo:** conforme, con observaciones menores no
  bloqueantes. Se basó en el informe y las mediciones compartidas en la
  conversación; las imágenes no se agregan al repositorio.
- **Capturas** en `~/Descargas/gl-18-3-2/`, fuera del repositorio, con
  `mediciones.json`:
  - `gl18-ficha-inactiva-1280.png` y `gl18-ficha-inactiva-375.png`:
    estado «Inactiva», acción «Reactivar» sin confirmación, aviso «Ada
    Ejemplo quedó inactiva. Sus líderes ya no acceden a su ficha.» y la
    nota de la persona inactiva;
  - `gl18-ficha-activa-1280.png` y `gl18-ficha-activa-375.png`: estado
    «Activa», acción «Dar de baja» con `data-turbo-confirm` y aviso «Ada
    Ejemplo quedó activa. Sus líderes asignados vuelven a acceder.».
  - En las cuatro, a 1280 × 900 y 375 × 812, los botones de `.actions`
    miden 44 px y no hay desplazamiento horizontal.
- **Entorno:** app local en un servidor aparte, con una base descartable
  (`growth_log_gl18_capturas`) y solo datos ficticios (una administradora,
  un líder y una persona asignada). La base se eliminó después de las
  capturas; la base de desarrollo no se tocó. Chrome 158.0.8127.36 sin
  interfaz; la confirmación se respondió reemplazando `window.confirm`.
- **Observaciones menores, no bloqueantes, sin cambios:**
  - «Editar» (enlace con `.button`, peso 600) se ve en negrita y «Dar de
    baja» o «Reactivar» (`<button>`), con peso normal, como ya pasa con
    «Terminar asignación»;
  - en la ficha inactiva, la nota queda algo pegada debajo de los
    botones;
  - en la ficha activa aparece «No hay líderes activos disponibles para
    asignar.» porque los datos de prueba tienen un solo líder, ya
    asignado (comportamiento de T1.3);
  - la barra de desplazamiento vertical a 375 px y la fuente genérica del
    cuerpo son propias de Chrome sin interfaz con un perfil nuevo.
- **Pendiente:** el commit, el push, el CI remoto y el archivo (4.1 y 4.2),
  cada paso con su autorización. La validación (0.2) quedó registrada.

### Publicación y archivo (06/12/2026, M613 a M619)

- **Estados vigentes antes del commit (M613 y M614):** ticket, plan,
  propuesta y diseño pasaron a «implementado y verificado en local».
- **Commit (M615):** `935b5e945d8d715568855235f42505f6f6775474`
  («feat(gl-18): dar de baja y reactivar personas»), con 25 archivos.
- **Publicación (M617):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, desde `96bef4c`, sin
  force, con la cuenta `pablo-wpify`; después se restauró
  `ppeuscovich-collab`.
- **CI remoto (M618):** run [47661073034](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47661073034), workflow «CI», evento push, en `success`
  al primer intento, con `scan_ruby`, `scan_js`, `lint` y `test` en
  `success`. No se consultaron los registros de `test`; no se informa la
  cantidad de ejemplos del CI remoto.
- **Archivo (M619):** `openspec archive gl-18-baja-reactivacion-personas
  -y` movió el cambio a `openspec/changes/archive/2026-12-06-gl-18-baja-reactivacion-personas/` y aplicó el delta
  a la spec principal `people-administration`, con tres requisitos
  agregados. `openspec validate --all --strict`: 23 de 23, código 0.
- **Estado:** GL-18 publicado y archivado. El commit del archivo y su
  publicación quedan pendientes, cada uno con su autorización.

### Seguimiento posterior al archivo (06/12/2026, M621 a M627)

La sección anterior describe el estado de M619, antes del commit del
cierre.

- **Commit del cierre (M622):** `2434dccc7266573f249c6af30d1934f13c08e834`
  («docs(gl-18): registrar cierre y archivar baja de personas»), con el
  archivo del cambio, la spec principal, los estados vigentes y los
  registros M619 y M620.
- **Publicación (M623):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, desde `935b5e9`, sin
  force, con la cuenta `pablo-wpify`; después se restauró
  `ppeuscovich-collab`.
- **CI [47663926737](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47663926737), intento 1 (M624):** `failure`, solo en `test`.
  `scan_ruby`, `scan_js` y `lint` pasaron. Falló una prueba de sistema de
  T1.3, `spec/system/people_administration_spec.rb[1:4]` («a 375 px crea
  una persona, le asigna un líder y termina la asignación»), con el error
  intermitente de Selenium «Node with given id does not belong to the
  document». Es la misma falla intermitente vista una vez en local durante
  la implementación (M608), en una prueba que GL-18 no modificó.
- **Intento 2 (M625 y M626):** con la autorización de Pablo, se reintentó
  solo el job fallido (`gh run rerun 47663926737 --failed`), una vez, y
  `test` pasó; el run terminó en `success`. No se consultaron los
  registros de `test` del intento 2, así que no se informa su cantidad de
  ejemplos. La prueba de T1.3 no se modificó: sigue siendo intermitente.
- **Estado:** GL-18 implementado, publicado y archivado. El código está en
  `935b5e9` (CI 47661073034, en verde) y el cierre en `2434dcc` (CI
  47663926737, en verde en el intento 2). La prueba intermitente de T1.3
  queda como hallazgo aparte, sin cambios.
