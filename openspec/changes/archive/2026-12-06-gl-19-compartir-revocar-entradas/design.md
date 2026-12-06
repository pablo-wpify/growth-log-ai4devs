# Design

> **Publicado, con el CI remoto en verde, y archivado (06/12/2026).**
> `bin/ci` local con 699 ejemplos y 0 fallos, conformidad visual de Pablo
> (tarea 3.2), commit `46e0ff4` y CI [47676809546](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47676809546) en `success` (tarea 4.1), y
> archivado en M650 (tarea 4.2). P-79 a P-87
> resueltas por Pablo el 06/12/2026. Fuente:
> `docs/tickets/GL-19-compartir-revocar-entradas.md`.

## Context

| Fuente | Qué aporta |
|---|---|
| Anexo G, I4 (T4.1 a T4.6) | compartir, revocar, fin de asignación y reasignación; verificación en ficha, resumen y detalle; el feed llega en I6; **bloqueaba:** la propuesta adicional de ADR-4 o «otra forma de cumplir D2» (resuelta en P-79) |
| D2 (Anexo C) | solo el autor comparte entradas propias y listas, de a uno, con cuentas activas que acompañan a la persona; el destinatario lee, no edita ni reenvía; revocar registra `revoked_at`; terminar la asignación del destinatario quita el acceso y una nueva asignación no lo reactiva; todo se comprueba en el servidor |
| AM-1 | el autor sin asignación lee lo propio, no comparte y sí revoca |
| AM-3 | revocación administrativa sin leer la entrada, con quién, cuándo y por qué (I8) |
| ADR-4 (Anexo D) | **decidido:** una fila por entrada y destinatario, con `revoked_at`, `revoked_by_id` y motivo; la propuesta adicional de ligar la fila a la asignación del destinatario quedó decidida en P-79 |
| PP-2, PP-4, PP-5, PP-6, PP-8, PP-9 | quién comparte, quién lee y qué ve cada uno; administrar no da lectura |
| Criterios | 3.9, 3.10, 4.2, 4.3, 4.8, 4.9, 4.10, 4.12, 4.13, 5.6, 5.7, 5.9, 5.10, 5.12, 1.9, 1.15 |
| Casos PT | PT-2, PT-3 y PT-4 (sin el feed); PT-11 en su rama de revocación |
| Mock 3 (Anexo E) | sección «Compartir» en el detalle de una entrada lista: «¿Con quién? Líderes que acompañan a …», selección, «Compartir», «Compartida con: nadie todavía» y «Dejar de compartir» |
| P-39 (GL-13) | las etiquetas de origen quedaban para el ticket de compartir (P-84) |
| GL-18, P-74 | una persona inactiva conserva sus asignaciones activas; al reactivarla, sus líderes recuperan el acceso |

**Comprobado en el código y las specs (06/12/2026, HEAD `679c3de`):**

- No hay tabla ni modelo de comparticiones; `FeedbackEntryPolicy` dice
  «Compartir no existe en este cambio: nadie lee entradas ajenas», y su
  `Scope` es `where(author: user)`.
- `PersonPolicy::Scope` exige asignación activa y persona activa; las
  asignaciones se terminan con `ended_at` y una reasignación crea una fila
  nueva (GL-04 T1.3).
- Las specs `feedback-summary` («Solo entradas propias»),
  `feedback-capture` (textos «solo vos») y `people-browsing` (conteos)
  asumen que no hay comparticiones.

## Goals / Non-Goals

**Goals:** compartir con un destinatario por acción y revocar con
confirmación desde el detalle; lectura de solo lectura de la versión
vigente en detalle, cronología, resumen y conteos; corte de la lectura al
terminar la asignación ligada, sin reactivación al reasignar; sin lectura
ni compartición con la persona inactiva.

**Non-Goals:** feed y filtros (I6), revocación administrativa y su motivo
(I8), vista del autor sin asignación (I5), nombres de otros líderes en la
ficha (T4.2), compartir con grupos, notificaciones.

## Decisions

Las decidió Pablo el 06/12/2026.

### P-79. Compartición ligada a la asignación del destinatario (decidida: A)

Cada compartición queda ligada a la asignación activa concreta del
destinatario al compartir (`assignment_id`, la propuesta adicional de
ADR-4). La lectura exige que esa asignación siga activa. Al terminarla, el
destinatario pierde el acceso; una reasignación crea otra asignación, no
lo restaura y hace falta compartir de nuevo. Descartadas: revocar
automáticamente al terminar (B) y comparar fechas (C).

### P-80. Persona inactiva (decidida: A)

Mientras la persona está inactiva no se crean comparticiones de sus
entradas y el destinatario no las lee. Al reactivarla, la lectura vuelve
solo si siguen vigentes la compartición y la asignación ligada, sin
interrupción. El autor conserva la lectura de lo propio. Es coherente con
la ficha y con P-74.

### P-81. Motivo de la revocación del autor (decidida: A)

El autor revoca sin indicar motivo; se registran cuándo y quién revocó. El
motivo de ADR-4, que AM-3 exige para la revocación administrativa, queda
para I8.

### P-82. Edición de una entrada ya compartida (decidida: A)

El destinatario ve la versión vigente de la entrada, sin copias.

### P-83. Interfaz de compartir y revocar (decidida)

En el detalle de una entrada lista propia, según el mock 3:

- un selector de **un** destinatario por acción con los líderes elegibles,
  y «Compartir»;
- «Compartida con: …» con cada destinatario vigente y su «Dejar de
  compartir», que pide la confirmación del navegador; «nadie todavía» si
  no hay;
- sin destinatarios elegibles, un aviso en lugar del formulario.

### P-84. Etiquetas de estado y de origen (decidida)

- autor, lista sin compartir: «Lista · solo vos»;
- autor, lista compartida: «Lista · compartida con N», con N la cantidad
  de destinatarios vigentes;
- destinatario: «Compartida por <Autor> · solo lectura».

Afecta a `feedback-capture`, `feedback-summary` y `visual-language`, con
sus deltas (tareas 0.3 y 0.6).

### P-85. Alcance del primer incremento (decidida: A)

Sin T4.2: la ficha de la persona no muestra la lista de los otros líderes.
El selector del detalle de la entrada muestra solo los destinatarios
elegibles.

### P-86. Dónde revoca el autor sin asignación (decidida: A)

El autor revoca desde el detalle de su entrada, también sin asignación.

### P-87. Varias comparticiones por entrada (precisión, confirmada)

Cada acción comparte con una sola persona, pero una entrada puede tener
varias comparticiones vigentes independientes, cada una ligada a su
propia asignación y revocable por separado. No es una regla nueva: se
deduce de D2 («con cuentas activas de líderes», individualmente) y de
ADR-4 («una fila por entrada y destinatario»); Pablo la confirmó y se
registra como P-87, el siguiente número libre.

## Diseño técnico (propuesto)

- Tabla `feedback_entry_shares`: `feedback_entry_id`, `recipient_id`,
  `assignment_id` (P-79), `shared_by_id` (el autor), `created_at`,
  `revoked_at` y `revoked_by_id`. Índice único parcial por entrada y
  destinatario sin revocar (P-87 permite varios destinatarios). El motivo
  de ADR-4 se suma con I8 (P-81).
- Alcance de lectura: lo propio `OR` compartido vigente (no revocado,
  destinatario activo, asignación ligada activa y persona activa).
- `FeedbackEntryPolicy`: lectura por autoría o compartición vigente;
  escribir, marcar y compartir, solo el autor con asignación activa y la
  persona activa; revocar, el autor siempre.
- Resumen, cronología y conteos usan el mismo alcance (T3.1).

## Risks / Trade-offs

- **Fuga por reactivación** si la lectura no comprueba la asignación
  ligada (P-79): se cubre con las pruebas de PT-4.
- **Confusión de estados** entre «lista» y «compartida»: P-84 fija los
  textos.
- **Entradas visibles y entradas propias** (precisión de Pablo,
  06/12/2026): los conteos, «Último hecho» y el orden «Hechos más
  recientes» usan las entradas visibles (propias y recibidas vigentes);
  los borradores y «Registrar la primera», solo las propias. Una entrada
  recibida no oculta «Registrar la primera». Queda en `people-browsing`
  («Entradas visibles y entradas propias en el listado») y en los dos
  requisitos de «Registrar la primera» de `feedback-capture`.

## Migration Plan

Una migración reversible para la tabla de comparticiones, probada en una
base descartable. Sin datos existentes que migrar.

## Open Questions

Ninguna de diseño: P-79 a P-87 están resueltas, los deltas están
completos (tarea 0.6) y GL-19 ya figura en el plan de la entrega final
(fila 8, tarea 0.5). La implementación está autorizada y completada
(tarea 0.4), la publicación tiene el CI remoto en verde (tarea 4.1) y
el cambio está archivado (tarea 4.2).

## Registro

- **06/12/2026, borrador:** ticket, propuesta, deltas de `entry-sharing`
  (nueva) y `authorization` (`MODIFIED`), este diseño y las tareas. Sin
  implementar, sin stage ni commit.
- **06/12/2026, decisiones de Pablo:** P-79 A (compartición ligada a la
  asignación del destinatario), P-80 A (persona inactiva), P-81 A (el
  autor revoca sin motivo), P-82 A (versión vigente), P-83 (selector de
  un destinatario por acción y confirmación al revocar), P-84 (etiquetas
  propuestas), P-85 A (sin T4.2), P-86 A (revocar desde el detalle) y
  P-87 (varias comparticiones independientes, precisión de D2 y ADR-4).
  Deltas actualizados: `entry-sharing`, `authorization` y
  `visual-language` (nuevo).
- **06/12/2026, deltas de coherencia (tarea 0.6):** `feedback-summary`
  (resumen y cronología con las entradas visibles para la cuenta; dos
  requisitos renombrados, como el precedente de GL-01 con `RENAMED` y
  `MODIFIED` bajo el nombre nuevo), `feedback-capture` (detalle de solo
  lectura para el destinatario, «Dejar de compartir» sin asignación y
  textos de lo propio y lo recibido) y `people-browsing` (ficha, acciones,
  aviso y conteos). Se conservan las reglas vigentes para autores y
  administradoras.
- **06/12/2026, validación (tarea 0.2):** `openspec validate --all
  --strict` en 24 de 24, código 0, con los cinco deltas del cambio.
- **06/12/2026, precisión de Pablo (entradas visibles y propias):**
  «Registrar la primera» depende solo de las entradas propias; una entrada
  recibida aparece en la cronología, el resumen y los conteos, pero no lo
  oculta. Requisito nuevo en `people-browsing` y `MODIFIED` de «Registrar
  la primera desde el listado» y «"Registrar la primera" decidido con el
  alcance de la cuenta» en `feedback-capture`. El alcance de resúmenes y
  conteos no cambia. `openspec validate --all --strict`: 24 de 24.

### Registro de la implementación (06/12/2026, local, sin commit)

Autorizada por Pablo el 06/12/2026 (tarea 0.4).

- **Pruebas primero:** `spec/models/feedback_entry_share_spec.rb` (6),
  `spec/requests/entry_sharing_spec.rb`, `spec/requests/entry_sharing_visibility_spec.rb`,
  `spec/system/entry_sharing_spec.rb` y las dos rutas nuevas en las pruebas
  de cobertura de rutas. Antes de implementar, la prueba de modelo no
  cargaba (`FeedbackEntryShare` no existía) y 31 ejemplos de peticiones y
  sistema fallaron por la misma razón: sin modelo, rutas ni interfaz.
- **Implementación:**
  - migración `CreateFeedbackEntryShares` (tabla `feedback_entry_shares`
    con `assignment_id`, `revoked_at` y `revoked_by_id`; restricciones de
    destinatario distinto del autor y de revocación completa); la reversión
    se probó en la base de pruebas;
  - modelo `FeedbackEntryShare` con los alcances `vigente` (sin revocar,
    asignación ligada activa y persona activa) y `open_for_author` (sin
    revocar y con la asignación activa) y `revoke!` condicionado;
  - `FeedbackEntryPolicy`: alcance con lo propio y lo compartido vigente;
    `show?` para el destinatario; `share?` y `revoke_share?`;
  - `FeedbackEntrySharesController` y las rutas de P-83 y P-86;
  - detalle con la sección «Compartir» (mock 3), `EntryPage` para sus
    datos, etiquetas de P-84 en el detalle y la cronología;
  - listado: conteos y «Último hecho» con las visibles, «Registrar la
    primera» solo con las propias.
- **Gate:** `bin/bundler-audit update` en código 0 y `bin/ci` en código 0,
  con 699 ejemplos y 0 fallas, al primer intento; la suite de sistema pasó
  otra vez en orden aleatorio (74 de 74).
- **Desvíos y precisiones:**
  - **Índice único por entrada y asignación,** no por entrada y
    destinatario como decía el diseño técnico propuesto: con P-79, una
    compartición cuya asignación terminó no se revoca, y un índice por
    destinatario impediría volver a compartir tras la reasignación (PT-4).
    Como hay una sola asignación activa por par, sigue habiendo a lo sumo
    una compartición abierta por entrada y destinatario.
  - **«Lista · compartida con N» y «Compartida con»** cuentan y listan las
    comparticiones sin revocar con la asignación ligada activa; las que
    perdieron su asignación no se muestran ni se ofrecen para revocar,
    porque ya no dan lectura y no pueden volver a darla.
  - **El detalle del destinatario** enlaza a la ficha: una compartición
    vigente exige su asignación activa y la persona activa.
  - **Confirmación en la prueba de sistema:** `window.confirm` reemplazado,
    como en GL-18.
  - **`db/schema.rb`:** el volcado reescribía cuatro restricciones
    existentes con otro formato de PostgreSQL, sin cambio de significado;
    se restauraron como en HEAD para que el diff tenga solo la tabla nueva.
- **Publicación y archivo:** ver «Publicación» y «Archivo» (4.1 y
  4.2).

### Conformidad visual (06/12/2026, tarea 3.2)

- **Veredicto de Pablo:** conforme, con observaciones menores no
  bloqueantes. Se basó en las capturas y las mediciones compartidas; las
  imágenes no se agregan al repositorio.
- **Alcance de la revisión:** 14 capturas de página completa en
  `~/Descargas/gl-19-3-2/`, con `mediciones.json`: siete escenarios a
  1280 × 900 y 375 × 812.
  - `gl19-01-autor-detalle-sin-compartir`: selector de un destinatario
    (Lara y Leo), «Compartir» y «Compartida con: nadie todavía»;
  - `gl19-02-autor-detalle-compartida`: aviso «Compartiste la entrada con
    Lara Líder. Puede leerla, pero no editarla.», «Lista · compartida con
    1» y «Dejar de compartir»;
  - `gl19-03-destinataria-detalle`: «Compartida por Luis Líder · solo
    lectura», sin acciones de escritura;
  - `gl19-04-destinataria-ficha`: la entrada recibida en la cronología y el
    resumen, sin compartir ni la lista de otros líderes;
  - `gl19-05-destinataria-listado`: «1 entrada lista», «Último hecho» y
    «Registrar la primera» con una entrada recibida; sin «Registrar la
    primera» donde hay una propia;
  - `gl19-06-autor-detalle-revocada`: aviso «Dejaste de compartir la
    entrada con Lara Líder.» y vuelta a «Lista · solo vos»;
  - `gl19-07-destinataria-listado-tras-revocar`: «Sin entradas todavía» y
    «Registrar la primera»; el detalle le responde 404.
- **Resultado:** estados y permisos esperados; sin desplazamiento
  horizontal de la página; controles medidos de al menos 44 px; foco por
  teclado visible en los dos tamaños (contorno terracota de 3 px con 2 px
  de separación en el selector, «Compartir», «Dejar de compartir» y
  «Registrar la primera»).
- **Entorno:** base descartable `growth_log_gl19_capturas` con datos
  ficticios, servidor aparte y dos perfiles de Chrome 158.0.8127.36 sin
  interfaz; la base, las contraseñas temporales, los perfiles y el
  servidor se eliminaron al terminar. La base de desarrollo no se tocó.
- **Observaciones menores, no bloqueantes, sin cambios:**
  - a 375 px, la tabla del resumen requiere desplazamiento horizontal
    dentro de su contenedor; la página no se desplaza. Ya ocurría antes de
    GL-19;
  - la leyenda del selector ocupa dos líneas sobre el borde del fieldset a
    375 px;
  - la barra vertical y la tipografía del cuerpo corresponden a Chrome sin
    interfaz con un perfil nuevo.
- **Publicación y archivo:** ver «Publicación» y «Archivo» (4.1 y
  4.2).

### Publicación (06/12/2026, tarea 4.1, M645 a M648)

- **Stage (M645):** 47 archivos por ruta explícita, con `.claude/` fuera.
- **Commit (M646):** `46e0ff4c33efd6af0fd95f0d6edcc5f61237a9e0` («feat(gl-19): compartir y revocar
  entradas»), con 47 archivos, sobre `679c3de`.
- **Publicación (M647):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, desde `679c3de`, sin
  force, con la cuenta `pablo-wpify`; después se restauró
  `ppeuscovich-collab`.
- **CI remoto (M648):** run [47676809546](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47676809546), workflow «CI», evento push, en `success`
  al primer intento, con `scan_ruby`, `scan_js`, `lint` y `test` en
  `success`. No se consultaron los registros de `test`; no se informa la
  cantidad de ejemplos remotos.
- **Archivo:** ver la sección siguiente (4.2).

### Archivo (06/12/2026, tarea 4.2, M650)

- **Archivo:** `openspec archive gl-19-compartir-revocar-entradas -y`
  movió el cambio a `openspec/changes/archive/2026-12-06-gl-19-compartir-revocar-entradas/` y aplicó los deltas a las specs principales:
  `entry-sharing` (nueva, 8 requisitos), `authorization` (1 modificado),
  `feedback-capture` (5 modificados), `feedback-summary` (5 modificados y
  2 renombrados), `people-browsing` (1 agregado y 4 modificados) y
  `visual-language` (1 modificado). La herramienta avisó una tarea
  incompleta, la 4.2, que se marcó después con esta evidencia.
- **Purpose:** la spec nueva `entry-sharing` recibió su Purpose
  definitivo en lugar del texto provisorio que genera el archivo.
- **Validación:** `openspec validate --all --strict`: 24 de 24 (24 specs y ningún cambio activo), código 0.
- **Estado:** GL-19 publicado, con el CI remoto en verde, y archivado. El
  commit del archivo y su publicación quedan pendientes, cada uno con su
  autorización.

### Seguimiento posterior al archivo (06/12/2026, M652 a M660)

La sección anterior describe el estado de M650, antes del commit del
cierre.

- **Código:** `46e0ff4` pasó el CI [47676809546](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47676809546) al primer intento (tarea 4.1).
- **Purpose (M651):** las specs principales `feedback-summary` y
  `feedback-capture` describen las entradas compartidas vigentes que la
  cuenta recibe.
- **Stage y commit del cierre (M652 y M653):** 22 entradas por ruta
  explícita, con `.claude/` fuera; commit
  `88aecf7e9af778aaed84ae0084b5bf826ef0a82c` («docs(gl-19): archivar
  compartir y revocar entradas»), sobre `46e0ff4`, con el archivo del
  cambio, las specs principales, los estados vigentes y los registros M649
  a M651.
- **Publicación (M654):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, desde `46e0ff4`, sin
  force, con la cuenta `pablo-wpify`; después se restauró
  `ppeuscovich-collab`.
- **CI [47679090270](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47679090270), intento 1 (M655 y M656):** `failure`, solo en `test`.
  `scan_ruby`, `scan_js` y `lint` pasaron. Falló una prueba de sistema de
  T1.3, `spec/system/people_administration_spec.rb[1:4]` («a 375 px crea
  una persona, le asigna un líder y termina la asignación»), con el error
  intermitente de Selenium «Node with given id does not belong to the
  document» (699 ejemplos, 1 fallo). Es la misma falla del intento 1 del
  CI del cierre de GL-18 ([47663926737](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47663926737)); el commit del cierre no cambia código,
  pruebas ni configuración.
- **Intento 2 (M657 a M659):** con la autorización de Pablo, se reintentó
  solo el job fallido (`gh run rerun 47679090270 --failed`), una vez, y
  `test` pasó; el run terminó en `success`. No se consultaron los
  registros de `test` del intento 2, así que no se conoce su cantidad de
  ejemplos.
- **Estado:** GL-19 implementado, publicado y archivado. El código está en
  `46e0ff4` (CI 47676809546, en verde al primer intento) y el cierre en
  `88aecf7` (CI 47679090270, en verde en el intento 2). La prueba
  intermitente no se modificó: corresponde a T1.3, fuera de GL-19, y queda
  como hallazgo aparte.

### Publicación del seguimiento (06/12/2026, M661 a M665)

La sección anterior describe el estado de M660, antes del commit del
seguimiento.

- **Stage y commit (M661 y M662):** 6 archivos por ruta explícita, con
  `.claude/` fuera; commit `bf109b09deb93e4a36342f101266f9c93e63166e` («docs(gl-19): registrar resultado del
  CI de cierre»), sobre `88aecf7`, con el registro M660 y la sección
  anterior.
- **Publicación (M663):** push fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, desde `88aecf7`, sin
  force, con la cuenta `pablo-wpify`; después se restauró
  `ppeuscovich-collab`.
- **CI [47706478202](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47706478202) (M664):** workflow «CI», evento push, en `success` al primer
  intento, con `scan_ruby`, `scan_js`, `lint` y `test` en `success`. No se
  consultaron los registros de `test`; no se informa la cantidad de
  ejemplos remotos.
- **Estado:** GL-19 cerrado. Código en `46e0ff4` (CI 47676809546), cierre
  en `88aecf7` (CI 47679090270, intento 2) y seguimiento en `bf109b0` (CI
  47706478202), todos en verde. La prueba intermitente de T1.3 no se
  modificó.
