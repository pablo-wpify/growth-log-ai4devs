# Design

> **Borrador documental (M429, 22/11/2026; decisiones en M440 y M441,
> 28/11/2026).** Pablo decidió P-56 a P-63 (`docs/plan-entrega-final.md`,
> sección 5.5), incluido el tratamiento del reenvío y de la corrección del
> correo en P-58 (R3, M441). Falta la autorización para implementar.

## Context

Ver proposal.md, «Why». Fuentes:

| Fuente | Uso |
|---|---|
| D1 (Anexo C), PP-2, PP-8 y PP-9 (Anexo A) | qué hace la administración, y que no lee feedback |
| Criterios 1.4, 1.5, 1.8, 1.9 (parcial), 1.10, 1.20 y 1.21 | comportamiento verificable de T1.3 |
| Anexo G, I1 y T1.3; plan de la entrega 2 (GL-04 diferido) | alcance y origen del ID |
| Specs vigentes `authorization`, `people`, `assignments`, `people-browsing` y `visual-language` | lo que se modifica con deltas y lo que se respeta |
| Relevamiento de M428 | estado actual: no hay rutas, controladores ni políticas de administración |
| Decisiones de M429 | documentos de GL-04 con el ID reservado; vista de administración según D1 y PP-8 |

**Estado actual en `dfb9c1e`:**

- **Rutas** (`config/routes.rb`): sesión, «Personas» (`index` y `show`), la
  captura, el formulario completo y las acciones sobre entradas. Nada de
  administración.
- **Autorización** (GL-03): `ApplicationController` exige
  `verify_authorized` y `verify_policy_scoped`, y responde 404 ante
  `Pundit::NotAuthorizedError` y `RecordNotFound`. `PersonPolicy` solo
  mira las asignaciones activas y el rol no interviene.
- **Modelos:** `Person` (nombre obligatorio, `role`, `team` y `active`),
  `Assignment` (`started_at` y `ended_at`, con un índice único parcial
  para la asignación activa por par y control de fechas) y `User`
  (`admin` y `deactivated_at`).
- **Pruebas que fijan rutas y cabecera:** `route_protection_spec.rb:25`,
  `authorization_coverage_spec.rb:154` y `navigation_spec.rb:68,82`.

## Goals / Non-Goals

**Goals:**

- Crear y editar personas, y asignar y terminar asignaciones por la
  interfaz, solo con el rol administrativo.
- Mantener intacto el acceso de líder y la lectura de feedback.

**Non-Goals:**

- Invitaciones, alta de cuentas y contraseña (T1.2); desactivar o reactivar
  cuentas o personas, y otorgar o quitar el rol (I7).
- Equipos como entidad, con catálogo o sugerencias.
- Ver los demás líderes desde la ficha del líder (PP-2), compartir y
  revocar (I4 e I8).
- Arreglar el quiebre de la cabecera entre unos 600 y 767 px (hallazgo
  separado de M411).

## Decisions

Pablo las decidió en M440 y completó P-58 en M441 (plan, sección 5.5).

### P-56. Rutas en español bajo `/administracion` y enlace en la cabecera (decidida con ajuste, M440)

**Decisión de Pablo (M440):** se aprueba con el ajuste propuesto en M439.
Como T1.2 se implementa antes (P-73), el enlace «Administración» nace en
T1.2 y lleva al listado de cuentas. T1.3 suma la sección «Personas» y una
navegación interna «Personas · Cuentas», que marca la sección abierta.
Desde T1.3, el enlace de la cabecera lleva a la administración de
personas, como decía la propuesta original; la otra sección queda a un
toque en la navegación interna.

| Verbo | Ruta | Acción |
|---|---|---|
| GET | `/administracion/personas` | listado |
| GET | `/administracion/personas/nueva` | formulario nuevo |
| POST | `/administracion/personas` | crear |
| GET | `/administracion/personas/:id` | ficha de administración |
| GET | `/administracion/personas/:id/editar` | formulario de edición |
| PATCH | `/administracion/personas/:id` | guardar la edición |
| POST | `/administracion/personas/:id/asignaciones` | asignar un líder |
| PATCH | `/administracion/asignaciones/:id/terminar` | terminar una asignación |

- **Cabecera:** el enlace «Administración» lleva al listado de personas
  y se ve solo con una cuenta administradora activa. Lleva `aria-current="page"` en las
  vistas de administración y «Personas» lo pierde.
- **Por qué:** el prefijo deja la administración separada de la ficha del
  líder, para que ninguna ruta de líder reciba reglas de administración.
  Ninguna ruta contiene «registr» ni «account», como exige
  `route_protection_spec.rb:47`.
- *Alternativa descartada:* acciones de administración dentro de
  `/personas`. Mezclarían las dos funciones que 1.21 pide separar.

### P-57. Qué muestra la administración (decidida, M440)

**Decisión de Pablo (M440):** aprobada tal cual.

- **Listado:** nombre, rol, equipo («Sin rol indicado» o «Sin equipo
  indicado» si faltan, P-17), estado en texto («Activa» o «Inactiva») y
  los nombres de los líderes con asignación activa.
- **Ficha:** los mismos datos; las asignaciones activas, con el nombre y el
  correo del líder y la fecha de inicio; y las terminadas, con las fechas
  de inicio y de fin. El correo distingue cuentas con el mismo nombre; PP-8
  admite datos de cuentas en la vista de administración.
- **Quién creó cada asignación (P-58 C):** junto a cada asignación, activa
  o terminada; si se creó por un procedimiento interno, se indica que no
  hay registro.
- **Nunca:** entradas, resúmenes, conteos de entradas, «Último hecho» ni
  ningún dato derivado del feedback (1.10).

### P-58. Líderes que se pueden asignar y separación de permisos (decidida, M440 y M441)

**Decisión de Pablo (M440):** B+C, más una regla sobre quien invitó. En
M441 eligió R3 para el reenvío y la corrección del correo.

- **B:** una administradora no puede asignarse a sí misma.
- **C:** se registra quién creó cada asignación.
- **Regla adicional:** quien invitó una cuenta no puede asignarla. Con R3,
  tampoco quien corrigió su correo; quien solo reenvió, sí.

- **Separación de permisos (D1, PP-8, 1.10 y 1.21), sin cambios:**
  - El rol de administradora permite gestionar personas y asignaciones
    desde la vista de administración, y nada más.
  - Por sí solo no da acceso al feedback: ni a la ficha de líder, ni a
    entradas, ni a resúmenes.
  - Una cuenta administradora asignada como líder accede al feedback solo
    por esa asignación y con los permisos vigentes de líder: la ficha de
    esa persona y sus propias entradas (`PersonPolicy` y
    `FeedbackEntryPolicy`, que no miran `admin`).
  - Las entradas de otros líderes le siguen respondiendo 404, como exige la
    spec `authorization` («Aislamiento de las entradas entre líderes»).
  - GL-04 no agrega ningún acceso general al feedback desde la
    administración.
- **Elegibles:**
  - las cuentas activas sin asignación activa con esa persona, incluidas
    otras administradoras (D1: una cuenta puede administrar y acompañar);
  - **excepto** la cuenta de la administradora que asigna (B) y las cuentas
    cuya invitación original emitió ella o cuyo correo corrigió (regla
    adicional, R3).
- **Selector:** «Nombre (correo)», ordenado por nombre, sin las cuentas
  excluidas.
  - **Forma (decisión de Pablo, 01/12/2026, en las capturas de la tarea
    3.2):** una lista de opciones bajo la leyenda «Líder», no un
    `<select>`. A 375 px, el `<select>` cerrado cortaba «Nombre (correo)».
    Cada opción se ajusta en varias líneas y mide al menos 44 px. Ninguna
    viene elegida de antemano, y un envío sin elegir responde 422 con
    «Elegí un líder de la lista.».
- **Pedido con una cuenta excluida:** si llega en el pedido la propia
  cuenta, una cuenta que invitó o cuyo correo corrigió ella, una
  desactivada o un identificador
  inexistente, no se crea nada. Se responde con 422 en la ficha y «Elegí
  un líder de la lista.» (P-63). La regla se aplica en el servidor y no
  depende de que el selector no la ofrezca.
- **Registro (C):**
  - `assignments.assigned_by_id`, una referencia a `users` que admite
    nulos;
  - la vista de administración la completa siempre;
  - queda nula en las asignaciones creadas por procedimientos internos (la
    carga de datos ficticios, la demo y las existentes antes de la
    migración);
  - no cambia al terminar la asignación;
  - la ficha de administración la muestra (P-57).
- **Quién invitó, dependencia con T1.2:**
  - El diseño de T1.2 ya preveía `invitations.invited_by_id` (P-65), pero
    ningún requisito lo exigía. En M440 se agregó al delta
    `account-invitations` de T1.2 el requisito «Atribución de cada
    invitación»:
    - cada invitación registra la administradora que la emitió, al
      invitar, al reenviar y al corregir el correo;
    - las invitaciones no se borran.
  - **Invitación original:** la primera de la cuenta, la de menor fecha de
    creación. Su emisora no puede asignar la cuenta.
  - Las cuentas creadas por procedimientos internos (la administradora
    inicial, los datos ficticios y la demo) no tienen invitación, y la
    regla no les aplica.
- **Reenvío y corrección del correo (R3, decidida en M441):** reenviar y
  corregir el correo emiten invitaciones nuevas, cada una atribuida a
  quien la emite.
  - **Corregir excluye:** quien corrigió el correo eligió la dirección a la
    que llegó el enlace. Se reconoce con los datos de T1.2, sin columnas
    nuevas: las invitaciones de una cuenta forman una secuencia, porque
    solo una puede estar vigente, y quien corrigió es la emisora de la
    invitación siguiente a una revocada con el motivo `correo_corregido`.
  - **Reenviar no excluye:** el reenvío no cambia el destino. Quien solo
    reenvió, por ejemplo tras un vencimiento, puede asignar la cuenta.
  - La emisora de la invitación original sigue excluida aunque otra
    administradora haya reenviado o corregido después.
  - *Descartadas:* R1, que excluía a todas las emisoras y podía dejar una
    cuenta sin nadie que la asignara, y R2, que excluía solo a la original
    y dejaba abierta la corrección hacia un correo propio.
- **Límites, explícitos:** B+C y la regla de quien invitó reducen la vía
  indirecta, pero **no la cierran**:
  - otra administradora puede asignar a una administradora, y dos
    administradoras pueden asignarse entre sí. C solo deja registrado
    quién lo hizo;
  - no evitan que alguien use otra cuenta. Por ejemplo, una persona puede
    conseguir que otra administradora invite una segunda cuenta suya y
    después asignarla ella. PP-1 exige cuentas individuales, pero ninguna
    regla técnica lo garantiza;
  - no evitan que dos personas actúen de común acuerdo.
  - Lo que queda es un registro de quién invitó y quién asignó, consultable
    en la vista de administración y en la base.
- **Costo operativo:** una administradora que quiera acompañar personas
  necesita que otra administradora, que no la haya invitado, la asigne. Con
  una sola administradora, esa cuenta no puede acompañar personas desde la
  interfaz hasta que haya una segunda. Con T1.2, puede invitarla.
- *Alternativas descartadas en M440:*
  - **A:** permitir la autoasignación.
  - **C sola:** registrar quién asigna, sin prohibir nada.
  - **E:** no asignar cuentas administradoras desde la interfaz. Cierra la
    vía desde la interfaz, pero Render Free no tiene consola para el
    procedimiento interno.
  - **D:** las administradoras no son líderes. Incompatible con D1, 1.21 y
    `authorization`.
- **Dependencia con T1.2** (cambio `gl-04-invitaciones-cuentas`):
  - Pablo decidió en M432 (P-73) que no se asignan cuentas invitadas, y que
    T1.2 se implementa antes que T1.3.
  - Por eso, «cuenta activa» en este selector es la de T1.2: con contraseña
    y sin desactivación.
  - T1.2 crea `AdministrationPolicy`, y aquí se reutiliza.
  - T1.2 registra quién emitió cada invitación, y aquí se usa para la regla
    de quien invitó.
- **Cuentas desactivadas:** no se ofrecen (P-63).

### P-59. Personas inactivas (decidida, M440: A)

**Decisión de Pablo (M440):** alternativa A. No se asigna un líder a una
persona inactiva.

**Lo que ya fijan las reglas vigentes:**

- Desactivar una persona no termina ni borra sus asignaciones (specs
  `people` y `assignments`).
- Mientras la persona está inactiva, una asignación activa no da acceso a
  la ficha (`authorization`, escenario «Persona inactiva»).
- El autor conserva la lectura de sus entradas, pero no crea ni edita
  sobre esa persona (PP-9; escenarios de persona inactiva en
  `authorization`).
- GL-04 no cambia nada de esto y no revoca ni conserva accesos por su
  cuenta.

**Lo que se propone:**

- Las personas inactivas se listan con «Inactiva» y se pueden editar.
- Sus asignaciones activas se muestran y se pueden terminar.
- Desactivar o reactivar sigue fuera (I7).

**Asignar a una persona inactiva (A, decidida):**

- La ficha de una persona inactiva no ofrece asignar.
- Si el pedido llega igual, responde 422 en la ficha sin crear nada (P-63).
- Es una regla nueva de `people-administration`. Evita crear asignaciones
  que hoy no dan acceso. Reactivar sigue en I7.
- *Descartada, B:* permitirlo porque los estados son independientes.

**Consecuencia a mostrar en cualquier caso:** la ficha de administración de
una persona inactiva puede listar asignaciones activas que hoy no dan
acceso. Se propone una nota en esa ficha: «Mientras la persona esté
inactiva, sus líderes no acceden a su ficha.» Es solo texto y no cambia
ninguna regla.

### P-60. Terminar una asignación (decidida, M440: A)

**Decisión de Pablo (M440):** alternativa A. Terminar una asignación ya
terminada no cambia su fecha de fin y vuelve a la ficha sin error.

- **Representación vigente:**
  - `started_at` y `ended_at` son `datetime`, y la zona de la aplicación es
    `America/Argentina/Buenos_Aires` (`config/application.rb:45`).
  - Las marcas de tiempo del código usan `Time.current`.
  - La base exige `ended_at IS NULL OR ended_at >= started_at`
    (`assignments_end_not_before_start`).
- **Qué hace:** fija `ended_at = Time.current`, y `started_at` también se
  fija con `Time.current` al asignar. No borra la asignación. Reasignar
  después crea una asignación nueva, y la historia queda en la ficha.
- **Cómo se muestra:** las fechas de inicio y de fin, como `dd/mm/aaaa` en
  la zona de la aplicación, igual que `entry_date`.
- **Cómo se pide:** un botón «Terminar asignación» por asignación activa,
  como formulario `PATCH`, sin diálogo de JavaScript, así funciona sin JS.
- **Sin pisar el fin:** se escribe con una actualización condicionada a
  `ended_at IS NULL` (`Assignment.active.where(id:)`). Dos pedidos
  simultáneos no pueden cambiar la fecha de fin ya fijada.
- **Asignación ya terminada (A, decidida, como P-25):**
  - la asignación se busca entre todas las de la persona, por el alcance
    de administración;
  - si la actualización condicionada no cambia ninguna fila, se redirige a
    la ficha de administración sin aviso de éxito ni error;
  - el escenario «Terminar dos veces» lo exige.
  - *Descartada, B:* 404, porque un doble clic legítimo terminaría en una
    página de error.

### P-61. Asignación repetida (decidida, M440)

**Decisión de Pablo (M440):** aprobada tal cual.

- **Garantía en la base, verificada en `dfb9c1e`:** existe el índice único
  parcial `index_assignments_one_active_per_pair` sobre
  `(leader_id, person_id) WHERE ended_at IS NULL` (`db/schema.rb:24`,
  migración `20261103030740_create_assignments.rb`). La spec vigente
  `assignments` ya lo exige, también ante inserciones simultáneas.
- **Mecanismo propuesto:**
  1. Antes de insertar, se consulta si el par ya tiene una asignación
     activa, solo para dar el mensaje.
  2. La garantía la da el índice. Se rescata
     `ActiveRecord::RecordNotUnique` fuera de la transacción del guardado y
     se responde igual que en el paso 1. El rescate es obligatorio: hoy
     `ApplicationController` solo maneja Pundit y `RecordNotFound`
     (`application_controller.rb:13`), y sin él un duplicado simultáneo
     respondería 500.
- **Respuesta:** la ficha de administración con 422 y el error junto al
  selector: «<Nombre> ya está asignado a esta persona.» (P-63).
  - **Sin otros líderes elegibles (precisado el 02/12/2026, en la revisión
    del candidato):** la ficha no tiene selector, así que el error queda en
    el resumen accesible, con la misma respuesta 422 y sin crear otra
    asignación. El rechazo del duplicado no cambia.
- **Delta:** el índice no necesita migración. La única migración de T1.3
  es la de P-58 C. Se agrega el requisito «Asignación activa repetida» en
  `people-administration`, sobre lo que la UI muestra; `assignments` solo
  cambia para habilitar la interfaz.
- **Sin garantía en la base:**
  - Que la cuenta esté activa se valida en la aplicación;
    `deactivated_at` vive en otra tabla y ningún índice lo cubre.
  - Desactivar cuentas no existe en GL-04 (I7), así que hoy no hay una
    carrera posible desde la interfaz. Si I7 la agrega, la asignación de
    una cuenta desactivada se conserva sin terminar, según la spec
    `assignments`.

### P-62. Textos de la persona (decidida, M440)

**Decisión de Pablo (M440):** aprobada tal cual.

- **Convención vigente:**
  - `User` normaliza el correo con `strip`.
  - `FeedbackEntry` guarda los opcionales vacíos como ausencia de dato
    (`value.presence`).
  - `Person` todavía no normaliza nada.
- **Propuesta:**
  - `normalizes :name, with: ->(v) { v.strip }`.
  - `normalizes :role, :team, with: ->(v) { v.strip.presence }`.
  - Un rol o un equipo vacíos quedan como no indicados (`nil`), y el filtro
    de «Personas» sigue ofreciendo «Sin equipo indicado» (P-50).
  - Un nombre de solo espacios queda vacío y lo rechaza la validación.
- **Mensaje de error:**
  - `Person` hoy valida `presence: true` sin mensaje propio, y el proyecto
    solo tiene `config/locales/en.yml`, así que el error saldría en inglés.
  - Siguiendo `FeedbackEntry` («Contá qué pasó.»), se propone
    `presence: { message: "Indicá el nombre." }`.
  - Es un cambio de modelo, sin migración.
- No se agregan límites, catálogos ni sugerencias de equipo.

### P-63. Avisos, errores y destino (decidida, M440)

**Decisión de Pablo (M440):** aprobada tal cual.

- **Convención vigente** (`FeedbackEntriesController` y
  `SessionsController`):
  - Con errores, se vuelve a mostrar la vista con
    `status: :unprocessable_content` (422), con el resumen y el error de
    cada campo (`entry_error_summary`, `entry_field_errors` y
    `aria-describedby`).
  - Con éxito, se redirige con `notice:`.
  - Un formulario incrustado en una ficha que falla vuelve a mostrar esa
    ficha con 422 (`feedback_entries#create` muestra `people/show`).
- **Propuesta:**
  - **Destino:** después de crear o editar una persona, o de asignar o
    terminar una asignación, se redirige a la ficha de administración.
  - **Avisos:** «Persona creada.», «Persona actualizada.», «Asignación
    creada.» o «Asignación terminada.», con el aviso común de GL-13.
  - **Errores de persona:** el formulario nuevo o el de edición con 422,
    los datos conservados y el error junto al campo.
  - **Errores de asignación:** la ficha de administración con 422 y el
    error junto al selector. Aplica a un líder repetido, a una cuenta
    desactivada o inexistente, a la propia cuenta y a una cuenta que
    invitó la administradora (P-58; «Elegí un líder de la lista.», como
    «Elegí una señal de la lista.»), y a una persona inactiva (P-59 A).
  - **Texto para una persona inactiva (precisado el 01/12/2026, al
    implementar):** «No se asignan líderes a una persona inactiva.», en
    la ficha con 422 (P-59 A). Pablo decidió conservarlo.
  - **Sin líderes elegibles (decisión de Pablo, 01/12/2026):** la ficha
    no muestra un selector vacío ni «Asignar», sino «No hay líderes
    activos disponibles para asignar.». Un pedido directo sigue
    respondiendo 422 con «Elegí un líder de la lista.».
    - **Asignación repetida en ese caso (02/12/2026):** el error de P-61
      se muestra en el resumen accesible de la ficha, porque no hay
      selector junto al cual mostrarlo.
  - **Ayudantes de errores:** los de errores de las vistas de
    administración siguen el mismo patrón que los de entradas, sin
    depender de `FeedbackEntry`.

### Diseño técnico

- **Política:** `AdministrationPolicy`, creada y publicada en T1.2 y
  reutilizada sin cambios: una sola regla, `manage?` (cuenta presente,
  activa y con `admin`), y un `Scope` que devuelve `scope.all` si la regla
  se cumple y `scope.none` si no. T1.3 lo aplica a `Person` y a
  `Assignment`; las asignaciones de una persona se leen desde esa persona,
  dentro del alcance. No reutiliza `PersonPolicy` ni el alcance de
  entradas, y `PersonPolicy` no cambia.
- **Controladores:** `Administration::PeopleController` (`index`, `show`,
  `new`, `create`, `edit` y `update`) y
  `Administration::AssignmentsController` (`create` y `end`). Cada acción
  llama a `authorize :administration, :manage?` y lee por los alcances de
  administración, así siguen valiendo `verify_authorized` y
  `verify_policy_scoped`.
- **Sin lectura de feedback:** ningún controlador ni vista de
  administración referencia `FeedbackEntry`. Una prueba de peticiones
  suscribe a `sql.active_record` y falla si una acción de administración
  consulta `feedback_entries`.
- **Modelo (P-62):** `normalizes` en `Person` para `name`, `role` y `team`,
  y el mensaje propio de nombre obligatorio.
- **Migración (P-58 C):** `assignments.assigned_by_id`, una referencia a
  `users` con clave foránea, que admite nulos. Es la única migración de
  T1.3: el índice de P-61 y la restricción de fechas de P-60 ya existen.
- **Elegibilidad (P-58, R3):** una consulta del servicio de asignación
  excluye la cuenta actual, las cuentas cuya invitación original emitió y
  las cuentas cuyo correo corrigió (`Invitation`, de T1.2: la siguiente a
  una revocada por `correo_corregido`). La misma regla se valida al
  crear, no solo en el selector.
- **Terminar (P-60):** actualización condicionada a `ended_at IS NULL`.
- **Sin borrado:** GL-04 no tiene acciones de borrado, así que
  `dependent: :restrict_with_exception` de `Person` no entra en juego.
- **Vistas:** con los tokens y componentes de GL-13 (botón común, campos,
  tarjeta y aviso), sin colores nuevos. A 375 px, una columna y controles
  de 44 px.

### Esquema del listado (propuesta, no es una captura)

```
Administración · Personas                              [Nueva persona]
┌──────────────────────────────────────────────────────────────────┐
│ Ada Ejemplo        Desarrolladora · Equipo Faro      Activa       │
│                    Líderes: Luis Líder, Lara Líder               │
├──────────────────────────────────────────────────────────────────┤
│ Delia Pausa        Sin rol indicado · Sin equipo     Inactiva     │
│                    Sin líderes asignados                          │
└──────────────────────────────────────────────────────────────────┘
```

## Risks / Trade-offs

- [Una consulta de administración que toque feedback] → La política y las
  consultas son propias, y la prueba de SQL falla si aparece
  `feedback_entries`. Además, los escenarios con entradas de otros líderes
  verifican que no se muestren.
- [Una acción nueva sin autorización] → Las verificaciones de GL-03 y las
  pruebas de cobertura de rutas y de excepciones fallan.
- [Asignación duplicada en simultáneo] → La garantiza el índice único; P-61
  la convierte en un aviso. Se prueba con dos inserciones del mismo par.
- [Cabecera más cargada para las administradoras] → Se revisa a 1280, 640,
  639 y 375 px. El quiebre entre unos 600 y 767 px sigue fuera de GL-04.
- [Pruebas existentes] → `route_protection_spec.rb`,
  `authorization_coverage_spec.rb` y `navigation_spec.rb` cambian junto con
  sus escenarios y se registran.
- [Exponer correos de cuentas] → Solo en la ficha de administración y solo
  a administradoras (PP-8). La ficha del líder no cambia (PP-2).
- [La vía indirecta hacia la capacidad de líder] → B+C y la regla de quien
  invitó la reducen, pero no evitan otra cuenta de la misma persona ni el
  acuerdo entre dos personas (P-58, «Límites»). Queda el registro de quién
  invitó y quién asignó.
- [Una sola administradora] → no puede acompañar personas desde la
  interfaz hasta que haya otra que no la haya invitado (P-58, «Costo
  operativo»).

## Migration Plan

Una migración reversible (P-58 C): `assignments.assigned_by_id`, que
admite nulos, con clave foránea a `users`. Las asignaciones existentes
quedan sin registro, y la ficha lo indica. Se publica con el procedimiento
habitual (`bin/ci` en código 0 y CI remoto) y se revierte con el commit y
la migración. Ninguna cuenta gana permisos nuevos fuera de la vista de
administración.

## Open Questions

Ninguna. Pablo decidió P-56 a P-63 en M440, y en M441 eligió R3 para el
reenvío y la corrección del correo en P-58. El 01/12/2026 aprobó
implementar (tarea 0.4), y las tareas 1.1 a 2.6 están hechas (ver
«Registro», 01/12/2026).

## Registro

- **M429 (22/11/2026):** borrador creado a partir del relevamiento de M428.
  Pablo eligió crear los documentos de GL-04 con el ID reservado, limitados
  a T1.3, y seguir D1 y PP-8 para la vista de administración.
  `openspec validate --all --strict`: 22 de 22 (tarea 0.2). Los quince
  requisitos de los deltas miden menos de 500 caracteres (el mayor, 485).
  No se cambió código ni se corrieron pruebas.
- **M430 (22/11/2026):** revisión de P-56 a P-63 contra el código y el
  esquema en `dfb9c1e`.
  - **Sin cambios de fondo:** P-56 y P-57, verificadas. Las rutas no chocan
    con `route_protection_spec.rb:47`, y nada de la vista lee feedback.
  - **Ampliadas:**
    - P-58: separación de permisos explícita; autoasignación pendiente.
    - P-59: reglas vigentes de persona inactiva; asignar a una persona
      inactiva queda pendiente.
    - P-60: representación de fechas, fin sin pisar y asignación ya
      terminada pendiente.
    - P-61: índice verificado y mecanismo descrito.
    - P-62: convenciones de normalización y mensaje de error en español.
    - P-63: errores de asignación con 422 en la ficha.
  - **Deltas:** `people-administration` cambia en los requisitos «Crear una
    persona», «Asignación activa repetida» y «Terminar una asignación».
  - **Resultado:** el resultado de `openspec validate --all --strict` está
    en el registro de M430. No se cambió código ni se corrieron pruebas.
- **M437 (25/11/2026):** matriz de P-56 a P-63, sin editar archivos.
  - Recomendaciones: C para P-58 (permitir la autoasignación y registrar
    quién asigna), A para P-59 y P-60, y aprobar el resto.
  - Ajuste de P-56 por el orden de P-73: el enlace lleva primero a
    «Cuentas».
- **M438 (25/11/2026):** dictamen con citas, sin editar archivos.
  - P-58: alternativas A, B, C, B+C, D y E. Recomendación: B+C. D es
    incompatible con D1.
  - P-61: el rescate de `RecordNotUnique` es obligatorio, porque sin él la
    aplicación responde 500.
- **M439 (26/11/2026):** presentación breve de las decisiones pendientes,
  sin editar archivos. B+C frente a E, sin describir B+C como un bloqueo
  completo de la vía indirecta.
- **M440 (28/11/2026):** decisiones de Pablo.
  - P-56: aprobado el ajuste: «Cuentas» en T1.2, «Personas» y la
    navegación interna en T1.3.
  - P-57: aprobada.
  - P-58: B+C y la regla de quien invitó. Quedan explícitos los límites:
    reduce la vía indirecta, pero no evita otra cuenta ni el acuerdo entre
    dos personas.
  - P-59 y P-60: alternativa A.
  - P-61 a P-63: aprobadas.
  - **Deltas actualizados:**
    - `people-administration`: «Asignar un líder», «Ficha de
      administración», «Listado», con la navegación interna, «Terminar una
      asignación» y el requisito nuevo «Registro de quién crea cada
      asignación»;
    - `assignments`: el registro de quién crea la asignación;
    - `people-browsing`: el destino del enlace.
  - **Dependencias en T1.2:**
    - requisito «Atribución de cada invitación» en `account-invitations`;
    - delta nuevo de `people-browsing`, con el enlace a «Cuentas».
  - **Abierto:** el reenvío y la corrección del correo en la regla de
    quien invitó («Open Questions»), así que la tarea 0.3 sigue abierta.
  - La validación está en el registro de M440. No se cambió código ni se
    corrieron pruebas.
- **M441 (28/11/2026):** Pablo eligió R3: no puede asignar una cuenta
  quien emitió su invitación original ni quien corrigió su correo; quien
  solo reenvió, sí.
  - **P-58, delta y tareas:** actualizados; nuevos escenarios «Cuenta cuyo
    correo corrigió» y «Cuenta que solo reenvió».
  - **Tareas:** la 0.3 queda completa; la 0.4 sigue sin autorización.
  - La validación está en el registro de M441. No se cambió código ni se
    corrieron pruebas.
- **01/12/2026 (registro de prompts pendiente):** Pablo autorizó
  implementar T1.3 (tarea 0.4). Se implementó en local, con pruebas
  primero, sin commit, push ni archivo.
  - **Pruebas primero:**
    - las de la 1.1 caracterizan `AdministrationPolicy` y pasaron desde el
      principio, con la política sin cambios;
    - las de la 1.2 a la 1.7 se vieron fallar antes de implementar, por las
      rutas inexistentes, `Person` sin normalizar, el error en inglés y la
      falta de `assigned_by`, y quedaron en verde después.
  - **Código:**
    - la migración `20261201120000_add_assigned_by_to_assignments`;
    - `normalizes` y la validación en español de `Person`, y
      `assigned_by` en `Assignment`;
    - el servicio `AssignmentEligibility` (P-58 y R3);
    - los controladores `Administration::PeopleController` y
      `Administration::AssignmentsController`, con `AdministrationPolicy`
      y su `Scope` desde `Administration::BaseController`;
    - las vistas de listado, ficha y formularios, la navegación interna
      `_section_nav` y el enlace de la cabecera, con los tokens de GL-13.
  - **Desvíos y detalles resueltos al implementar:**
    - **Terminar:** la acción se llama `finish`, porque `end` es una
      palabra reservada de Ruby. La ruta es la de P-56.
    - **Cabecera:** «Personas» se marca solo en las vistas del líder
      (`controller_path == "people"`). Con `controller_name`, también se
      marcaba en la administración de personas.
    - **Navegación interna:** se muestra después del aviso, en todas las
      vistas de administración. Marca «Personas» también en la ficha que
      muestra un error de asignación, que responde desde
      `AssignmentsController`. El defecto apareció en las capturas y se
      corrigió con una prueba primero en `navigation_spec.rb`.
    - **Sin líderes elegibles:** decisión de Pablo, registrada en P-63.
    - **Texto para una persona inactiva:** se conservó; registrado en P-63.
    - **Foco por teclado (1.6):** la prueba de sistema recorre con Tab el
      listado, la ficha y los dos formularios. Pasó sin cambios de estilo.
    - **Selector de líder:** pasó a ser una lista de opciones, por decisión
      de Pablo en las capturas; registrado en P-58. Las pruebas que leían
      el `<select>` se adaptaron, y la medición de 44 px toma la etiqueta
      de cada opción, que es el área que se toca.
    - **`db/schema.rb`:** solo la columna, el índice, la clave foránea y
      la versión nuevos. Se conservó el texto de la restricción
      `assignments_end_not_before_start` de HEAD, que el volcado local de
      PostgreSQL reescribía.
    - **Brakeman:** `PermitAttributes` marcó `:role` en
      `Administration::PeopleController#person_params`. Es un falso
      positivo: `Person#role` es el rol laboral y no interviene en la
      autorización. Con la autorización de Pablo, se ignoró solo esa
      advertencia, con su huella y una nota, en `config/brakeman.ignore`;
      el `permit` explícito no cambió.
  - **Observaciones de las capturas que quedaron sin cambios:**
    - **Nombres largos del listado:** quedan con menos espacio debajo,
      porque el enlace del nombre tiene un alto mínimo de 44 px. No hay
      solapamiento ni pérdida de lectura, y ningún criterio fija ese
      espaciado.
    - **Cabecera de una administradora en «Personas»:** cumple el
      escenario «Cabecera de una administradora». Si no tiene personas
      asignadas, ve el mensaje vacío del líder, que es el comportamiento
      vigente (D1).
  - **Verificación:**
    - **3.1:** el primer `bin/ci` terminó con código 1 solo por la
      advertencia de Brakeman. Después, `bin/bundler-audit update`, con la
      base ya al día, y `bin/ci` en código 0, con 637 ejemplos y 0 fallas.
      Tras los cambios de las capturas, `bin/bundler-audit update` y
      `bin/ci` volvieron a terminar en código 0, con 641 ejemplos y 0
      fallas, y todos los pasos en verde.
    - **Logs:** los de esa última ejecución están en
      `~/Descargas/gl-04-t1-3-implementacion/logs/`, fuera del
      repositorio.
    - **Falla intermitente:** una corrida local de la suite completa, entre
      la corrección de la navegación interna y la lista de opciones, dio
      638 ejemplos y 1 falla. Las dos corridas siguientes, con el mismo
      código, dieron 0 fallas. No se guardó el detalle, así que no se sabe
      qué prueba falló.
    - `openspec validate --all --strict`: 23 de 23.
  - **3.2:** las capturas, las mediciones y las láminas están en
    `~/Descargas/gl-04-t1-3-implementacion/`, fuera del repositorio. El
    guion que las genera está en la misma carpeta y no forma parte de la
    suite. Pablo dio su conformidad visual sobre las capturas finales.
    `mediciones.md` conserva las filas de la ficha y del aviso de
    asignación repetida de antes de la lista de opciones; las vigentes
    están en `mediciones-02-03.md`.
  - **Pendiente:**
    - la 3.1 no está marcada en las tareas, aunque `bin/ci` terminó en
      código 0 y queda registrada aquí;
    - el registro de los prompts de esta etapa en `docs/prompts/GL-04/`;
    - commit, push y CI remoto (4.1), cada uno con su autorización;
    - el archivo (4.2).
- **01/12/2026, tarea 3.1:** quedó completa. `bin/bundler-audit update`,
  con la base de avisos actualizada, y después `bin/ci` terminaron con
  código 0, con 641 ejemplos y 0 fallas, y todos los pasos en verde.
- **02/12/2026, revisión del candidato:** asignación repetida cuando no
  quedan otros líderes elegibles.
  - **Comportamiento:** ya cumplía y no cambió: 422, una sola asignación
    activa y el error en el resumen accesible de la ficha, sin selector
    vacío ni «Asignar».
  - **Especificación:** el requisito «Asignación activa repetida» de
    `people-administration` distingue dónde se muestra el error y suma el
    escenario «Pedido repetido sin otros líderes elegibles». P-61 y P-63
    lo reflejan, igual que CA5 del ticket. El rechazo de duplicados y la
    decisión de ocultar el selector sin opciones no cambiaron.
  - **Prueba:** una nueva en `people_administration_spec.rb`, que pasó
    desde el principio porque el comportamiento ya existía.
  - **Evidencia de `bin/ci`:** la del 01/12/2026, con 641 ejemplos, es
    anterior a esta prueba. Sobre el candidato resultante, que suma esa
    prueba, pasaron la prueba enfocada y su archivo, con 23 ejemplos, y
    `openspec validate --all --strict` dio 23 de 23. Falta volver a correr
    `bin/ci` antes del commit.
- **02/12/2026, `bin/ci` sobre el candidato:** con los 41 archivos de T1.3
  en el stage y ninguno con cambios sin stagear, `bin/ci` terminó con
  código 0, con los 7 pasos en verde:
  - Setup;
  - Style: Ruby, con 162 archivos sin ofensas;
  - Security: Gem audit, sin vulnerabilidades;
  - Security: Importmap, sin paquetes vulnerables;
  - Security: Brakeman, con 0 advertencias y 1 ignorada;
  - Tests: Prepare test database;
  - Tests: RSpec, con 642 ejemplos y 0 fallas.

  Reemplaza la evidencia de 641 ejemplos del 01/12/2026 para el candidato
  actual. No se corrió `bin/bundler-audit update` antes. El log está en
  `~/Descargas/gl-04-t1-3-implementacion/logs/`, fuera del repositorio.
- **02/12/2026, tarea 4.1:** quedó completa. El commit
  `32a48fe40522d9eedb498ee6c44a271580c1dc38` se publicó en
  `feature/entrega-final-pp`, y la rama remota apunta a ese SHA.
  - **CI remoto:** el run `46890045293` del workflow `CI`, disparado por el
    evento `push`, corresponde exactamente a ese SHA. Terminó `completed`,
    con conclusión `success`:
    https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46890045293
  - **Jobs:** `lint`, `scan_ruby`, `scan_js` y `test`, todos en `success`.
  - **Archivo (4.2):** se completó el 02/12/2026, en
    `openspec/changes/archive/2026-12-02-gl-04-administracion-personas-asignaciones/`,
    con los deltas aplicados a las specs principales. `openspec validate
    --all --strict` dio 23 de 23, código 0.
