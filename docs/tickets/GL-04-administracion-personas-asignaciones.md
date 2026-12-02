# GL-04. Administración de personas y asignaciones

> Ticket de la entrega final de Growth Log. Lugar en la secuencia: [plan de
> la entrega final](../plan-entrega-final.md), única fuente de la secuencia
> de esta entrega. GL-04 reúne las tareas T1.2 y T1.3 del Anexo G.
> **T1.3 (administración de personas y asignaciones):** cambio de OpenSpec
> [`gl-04-administracion-personas-asignaciones`](../../openspec/changes/gl-04-administracion-personas-asignaciones/proposal.md).
> Borrador documental en M429 (22/11/2026); Pablo decidió P-56 a P-63 en
> M440 y M441 (28/11/2026) y aprobó implementar el 01/12/2026.
> **Estado: implementada y verificada en local** el 01/12/2026, con
> `bin/ci` en código 0 y la conformidad visual de Pablo. Faltan el commit,
> la publicación y el archivo.
> **T1.2 (invitaciones y alta de cuentas):** cambio de OpenSpec
> [`gl-04-invitaciones-cuentas`](../../openspec/changes/archive/2026-11-29-gl-04-invitaciones-cuentas/proposal.md),
> con P-64 a P-73, todas decididas por Pablo (M432 y M433). Implementada en
> local en M442 (28/11/2026), publicada en `5ff4380` (M452) y archivada el
> 29/11/2026 (M454), sin despliegue. Ver la sección «T1.2» al final.

## Origen

GL-04 es un ID reservado desde la entrega 2: «Invitaciones y administración
de cuentas, personas y asignaciones», **diferido** (`docs/plan-entrega-2.md`,
secuencia y sección 3; tareas T1.1 a T1.3 del Anexo G). T1.1, las tablas de
personas y asignaciones, llegó con GL-03 y GL-08. Hasta M429 no tenía
ticket, cambio de OpenSpec ni registros propios.

En M428, un relevamiento de solo lectura confirmó que hoy ser
administradora no habilita ninguna función en la aplicación. En M429 Pablo
pidió el borrador de GL-04 **limitado a T1.3**. Ante dos bloqueos, eligió:

- crear los documentos de GL-04 con su ID reservado, sin inventar otro. Las
  invitaciones y el alta de la contraseña (T1.2) siguen diferidas dentro de
  GL-04, para una etapa posterior;
- seguir D1 y PP-8 para la vista de administración: ve los datos de todas
  las personas, sus asignaciones y las cuentas que pueden ser líderes, sin
  estar asignada, y nunca lee feedback.

## Problema

Las personas y las asignaciones solo se crean por procedimientos internos:
los datos ficticios de desarrollo (GL-08) y la tarea demo (GL-10). Las specs
`people` y `assignments` lo dicen: «no hay interfaz». No se puede dar de alta
una persona, corregir su rol o su equipo, ni asignarla a un líder o terminar
esa asignación sin acceso a la base. El hito «primer recorrido usable» (I1)
sigue pendiente por eso.

## Objetivo

Una vista de administración, disponible solo para cuentas administradoras,
para crear y editar personas y para asignar líderes y terminar
asignaciones, sin ampliar la lectura de feedback.

## Ya aprobado y sin cambios

- **D1 y PP-8:** el administrador crea y edita personas, asigna líderes y
  termina asignaciones desde la vista de administración, sin estar asignado.
  Administrar no permite leer entradas ni resúmenes. Una misma cuenta puede
  administrar y acompañar, con los permisos de cada función por separado.
- **Criterios del Anexo A:**
  - 1.4: una persona sin nombre no se guarda y se ve el error;
  - 1.5: se guardan el nombre, el rol y el equipo;
  - 1.8: el líder asignado accede a la ficha, y una persona puede tener
    varios líderes;
  - 1.9 (parcial): al terminar la asignación, el líder deja de acceder a la
    ficha y conserva la lectura de sus propias entradas;
  - 1.10: la vista de administración muestra los datos y las asignaciones,
    nunca el resumen ni las entradas;
  - 1.20: sin ser administrador no se puede crear, editar ni asignar;
  - 1.21: la cuenta que administra y acompaña mantiene separadas las dos
    funciones.
- **Specs vigentes:** `authorization` (denegar por defecto, 404 ante un
  acceso denegado y acceso de líder por asignación activa), `assignments`
  (una sola asignación activa por par, garantizada por la base) y `people`.

## Decidido por Pablo en M440 y M441

El detalle está en el
[diseño](../../openspec/changes/gl-04-administracion-personas-asignaciones/design.md)
(sección «Decisions») y en el plan de la entrega final (sección 5.5).

- **P-56, aprobado el ajuste:**
  - en T1.2 el enlace «Administración» lleva a «Cuentas»;
  - T1.3 suma «Personas» y una navegación interna entre las dos.
- **P-57, aprobada:** datos de personas, cuentas y asignaciones; nunca
  feedback, conteos, resúmenes ni «Último hecho».
- **P-58, B+C con una regla adicional:**
  - una administradora no se asigna a sí misma;
  - se registra quién creó cada asignación;
  - quien invitó una cuenta no puede asignarla.
  - **Límites:** reduce la vía indirecta hacia la capacidad de líder, pero
    no evita que alguien use otra cuenta ni que dos personas actúen de
    común acuerdo.
- **P-59, A:** no se asigna un líder a una persona inactiva.
- **P-60, A:** terminar una asignación ya terminada no cambia su fecha y
  vuelve a la ficha sin error.
- **P-61 a P-63:** aprobadas tal cual.

**Reenvío y corrección del correo (M441, R3).** No puede asignar una
cuenta quien emitió su invitación original ni quien corrigió su correo,
aunque después otra la haya reenviado o corregido. Quien solo reenvió la
invitación sí puede asignarla.

## Alcance

- **Nueva capability `people-administration`:** listado y ficha de
  administración, crear y editar personas (nombre, rol y equipo como texto
  libre), asignar un líder y terminar una asignación, y 375 px.
- **Registro de quién crea cada asignación (P-58 C):**
  `assignments.assigned_by_id`, la única migración de T1.3, visible en la
  ficha de administración.
- **`authorization`:** se precisa el acceso de líder y se agregan dos
  requisitos: la vista de administración, solo para administradoras, y que
  administrar no lee feedback.
- **`people` y `assignments`:** cambia la oración «no hay interfaz».
- **`people-browsing`:** el enlace «Administración» de la cabecera, solo para
  administradoras, y la lista de funciones inexistentes, que deja de
  incluir la administración.

## Exclusiones

- Invitaciones, alta de cuentas y establecer la contraseña (T1.2, ADR-8):
  tienen su propio cambio desde M431 (sección «T1.2»).
- Desactivar o reactivar cuentas o personas (I7, T7.1 y T7.2).
- Otorgar o quitar el rol de administrador y proteger al último
  administrador (I7, T7.3; decisión sin tomar).
- Equipos como entidad gestionable: el equipo sigue siendo texto libre en la
  persona.
- Compartir, revocar y la revocación administrativa (I4 e I8).
- Ver los nombres de los demás líderes desde la ficha del líder (PP-2): no
  está pedido para T1.3.
- Cambios en la ficha, el listado «Personas», la captura, el resumen o la
  cronología del líder, salvo el enlace de la cabecera.

## Criterios de aceptación

Son los escenarios de los deltas:

- **CA1.** Solo una cuenta administradora activa abre la vista de
  administración. Cualquier otra recibe 404, también por URL directa y en
  las acciones que escriben, sin cambios en los datos (1.20).
- **CA2.** La vista de administración no muestra entradas, resúmenes,
  conteos ni fechas de hechos. Ser administradora no abre la ficha de líder
  de una persona sin asignación (1.10).
- **CA3.** Crear una persona con nombre, rol y equipo. Sin nombre, se ve el
  error y no se guarda (1.4 y 1.5).
- **CA4.** Editar el nombre, el rol y el equipo, sin cambiar el estado ni
  las asignaciones (1.5).
- **CA5.** Asignar un líder activo: accede a la ficha. Una persona puede
  tener varios líderes, y no se crea una segunda asignación activa para el
  mismo par (1.8): responde 422 con el error junto al selector o, si no
  quedan otros líderes elegibles, en el resumen accesible de la ficha, sin
  selector vacío ni «Asignar». A una persona inactiva no se le asigna
  (P-59).
- **CA5b.** Una administradora no se asigna a sí misma ni asigna una
  cuenta cuya invitación original emitió ella o cuyo correo corrigió; si
  solo la reenvió, puede asignarla (R3). Otra administradora sí
  puede asignarla, y queda registrado quién creó cada asignación (P-58).
- **CA6.** Terminar una asignación: el líder deja de acceder a la ficha,
  también por URL directa, y sigue leyendo sus propias entradas (1.9
  parcial).
- **CA7.** La cuenta que administra y acompaña ve en «Personas» solo sus
  asignadas, y en la administración, todas sin feedback (1.21).
- **CA8.** La cabecera muestra «Administración» solo a las administradoras.
- **CA9.** A 375 px, sin desplazamiento horizontal y con controles de 44 px.

## Dependencias

- GL-02 (la cuenta administradora inicial), GL-03 (autorización, personas y
  asignaciones), GL-05 (la ficha del líder) y GL-13 (tokens, componentes y
  cabecera). Todos archivados.
- T1.2 (cambio `gl-04-invitaciones-cuentas`), que se implementó antes y
  está publicada en `5ff4380`:
  - la cuenta activa (P-73);
  - `AdministrationPolicy`;
  - el enlace «Administración»;
  - la atribución de cada invitación, que usa la regla de quien invitó
    (M440).
- La autorización para implementar (tarea 0.4), dada el 01/12/2026.

## Riesgos

- **Que una regla de administración amplíe la lectura de feedback.** La
  vista de administración usa su propia política y sus propias consultas, y
  nunca el alcance de personas del líder ni el de entradas. Se prueba con
  una administradora sin asignación sobre una persona con entradas de otros
  líderes.
- **La vía indirecta hacia la capacidad de líder.** B+C y la regla de quien
  invitó la reducen, pero no evitan que alguien use otra cuenta ni que dos
  personas actúen de común acuerdo. Queda el registro de quién invitó y
  quién asignó.
- **Acciones de escritura sin autorización.** Cada acción nueva queda sujeta
  a las verificaciones de GL-03, y las pruebas de cobertura de rutas y de
  excepciones fallan si falta alguna.
- **Asignaciones duplicadas en simultáneo.** Las evita el índice único de la
  base. La interfaz muestra un mensaje en vez de un error.
- **La cabecera entre unos 600 y 767 px** ya se parte en dos filas (M411).
  Sumar «Administración» puede empeorarlo para las administradoras. Se
  revisa en la verificación visual; el quiebre sigue fuera de este ticket.
- **Pruebas que fijan las rutas y la cabecera**
  (`spec/requests/route_protection_spec.rb`,
  `spec/requests/authorization_coverage_spec.rb` y
  `spec/requests/navigation_spec.rb`). Cambian junto con sus escenarios y se
  registran.

## T1.2. Invitaciones y alta de cuentas (borrador, M431; decisiones en M432 y M433)

> Borrador documental del 23/11/2026. Cambio de OpenSpec:
> [`gl-04-invitaciones-cuentas`](../../openspec/changes/archive/2026-11-29-gl-04-invitaciones-cuentas/proposal.md).
> En M432 Pablo aprobó P-64 a P-69, P-71 y P-73, y en M433, P-70 y P-72
> (plan, sección 5.6). Autorizó implementar en M442; ver
> «Implementación».

### Alcance elegido por Pablo (M431 y M432)

- **Qué cuentas:** T1.2 trata las cuentas de líderes y administradoras
  (Anexo G, AM-5 y criterios 1.1 a 1.3). Al invitar se elige el rol.
- **Qué queda fuera:**
  - la cuenta de la persona acompañada y su vínculo con la ficha. La
    propuesta del MVP dice que no tiene cuenta, y su acceso es D4, abierta
    y fuera del MVP;
  - cambiar el rol de una cuenta existente (I7).

### Problema

Las cuentas solo se crean por procedimientos internos. Una asignación
(T1.3) necesita una cuenta líder concreta, y hoy no se puede dar de alta
ninguna desde la aplicación.

### Ya aprobado y sin cambios

- **AM-5:** invitación con un enlace de un solo uso y con vencimiento; la
  cuenta establece su contraseña, y no hay contraseñas fijas ni enviadas.
- **Criterios 1.1 a 1.3 y casos PT-7 y PT-8.**
- **E4:** límite de intentos también en los enlaces de invitación.
- **ADR-2 y ADR-8:** las dos siguen abiertas.

### Decidido por Pablo en M432

- **P-64 y P-65:** se invita a líderes y administradoras. La cuenta se crea
  en estado invitado antes de enviar el enlace, y la persona acepta y
  establece su propia contraseña. No hay autorregistro.
- **P-66:** el enlace vence a las 72 horas, y reenviar invalida el
  anterior.
- **P-67:** solo dominios incluidos en la configuración; sin dominios
  configurados, no se envían invitaciones. No se exige Google Workspace.
- **P-68:**
  - se confirma el correo antes de enviar;
  - con una sesión de otra cuenta, se pide cerrarla;
  - el correo de una cuenta invitada se puede corregir, con un enlace
    nuevo.
- **P-69:** después de aceptar se vuelve al inicio de sesión.
- **P-71:** no se despliega en producción hasta resolver ADR-8 y verificar
  el envío.
- **P-73:** no se asignan cuentas invitadas, y T1.2 se implementa antes que
  T1.3.

### Decidido por Pablo en M433

- **P-64:** confirmó que quien invita elige «Líder» o «Administradora», y
  que la cuenta no puede usar ese rol hasta aceptar.
- **P-70, aprobada con condiciones:**
  - la misma respuesta 404 y el mismo mensaje para enlaces inexistentes,
    usados, vencidos o reemplazados;
  - se conservan el límite por IP, el token en la consulta filtrada,
    `no-referrer` y `no-store`;
  - si un dominio deja de estar permitido, sus invitaciones pendientes no
    se aceptan. En M434 se precisó que quedan revocadas para siempre;
  - los logs del proxy de Render se revisan antes del despliegue, y hasta
    entonces producción sigue bloqueada.
- **P-72, aprobada:** las rutas de M431 más las de corregir el correo.

### Decidido por Pablo en M434

- **Regla:** cuando un dominio sale de la lista permitida, sus invitaciones
  pendientes quedan revocadas para siempre. Si vuelve, los enlaces
  anteriores no reviven, y hay que enviar una invitación nueva.
- **Mecanismo (diseño, P-67):**
  - la base recuerda los períodos de cada dominio y reconcilia antes de
    cada operación de invitación;
  - el motivo de cada revocación queda registrado.
- **Dependencia:** un retiro que la aplicación nunca vio, porque el dominio
  se quitó y se volvió a agregar sin correr con la lista nueva, depende de
  pasos operativos documentados.
- **Consecuencia (reemplazada en M436):** M434 decía que una lista vacía
  revocaba todas las invitaciones pendientes.

### Decidido por Pablo en M436

- **Lista válida:** opera normalmente.
- **`ninguno` como valor único:** retiro intencional de todos los dominios.
  - Revoca para siempre todas las invitaciones pendientes.
  - Una lista válida posterior abre períodos nuevos, y las revocadas no
    reviven.
- **Configuración inválida** (ausente, vacía, solo espacios, entradas
  inválidas o `ninguno` mezclado con dominios):
  - bloquea invitar, reenviar, corregir y aceptar, con el 404 genérico y el
    aviso en el listado;
  - no reconcilia ni revoca;
  - al corregirla, vuelven a funcionar las invitaciones no revocadas ni
    vencidas.
- **Retiro accidental de un dominio:** si se quita por error de una lista
  válida, también se revoca. Lo evita la revisión de la variable antes de
  desplegar.
- **Render:** para retirar todos se usa `ninguno` como valor único, «Save
  and deploy», se abre Administración › Cuentas y se verifica la
  revocación. Nunca se usa una variable vacía para eso.

### Criterios de aceptación

Son los escenarios de los deltas del cambio:

- **CT1.** Solo una administradora activa invita. Para cualquier otra
  cuenta, 404 sin crear nada (1.20).
- **CT2.** Se confirma antes de enviar. La invitación crea una cuenta
  invitada, con el rol elegido, que no inicia sesión, y el correo
  capturado no tiene contraseña, datos de personas ni feedback (1.1).
- **CT3.** Solo dominios configurados; sin configuración, no se envía
  nada. Retirar un dominio revoca para siempre sus invitaciones
  pendientes, sin tocar las de otros dominios, y al volver no reviven
  (M434). `ninguno` revoca todas, y una configuración inválida bloquea sin
  revocar (M436).
- **CT4.** Con un enlace vigente y sin sesión se establece la contraseña,
  la cuenta queda activa y se vuelve al inicio de sesión. El enlace no
  sirve dos veces (1.2 y PT-7).
- **CT5.** A las 72 horas el enlace vence y se puede reenviar. Reenviar o
  corregir el correo invalida el enlace anterior (1.3 y PT-8).
- **CT6.** Un correo que ya tiene cuenta no crea otra, y una cuenta
  invitada no se puede asignar.
- **CT7.** El token no queda en la base ni en los logs de la aplicación.
  Un enlace inválido, incluido uno de un dominio que dejó de estar
  permitido, responde 404 con el mismo mensaje, con `no-referrer` y
  `no-store` (P-70).

### Relación con T1.3

- **Orden:** T1.2 va primero, porque define qué cuenta es elegible (P-73).
- **Elegibles:** solo cuentas activas, con contraseña y sin desactivación.
- **`AdministrationPolicy`:** la crea T1.2, y T1.3 la reutiliza.
- **Dependencias de T1.3 decididas en M440:**
  - **P-58:** cada invitación registra la administradora que la emitió, al
    invitar, reenviar o corregir el correo, y no se borra. Es el requisito
    «Atribución de cada invitación».
  - **P-56:** T1.2 agrega el enlace «Administración», solo para
    administradoras, hacia «Cuentas». Es el delta nuevo de
    `people-browsing`.
  - El resto del alcance de T1.2 y P-64 a P-73 no cambian.

### Implementación (M442, 28/11/2026)

- **Autorización:** Pablo autorizó implementar T1.2. Se hizo en local, con
  pruebas primero.
- **Conformidad visual de Pablo (M445, 28/11/2026):** sobre las 12
  capturas a 1280 y 375 px. El correo sin estilos propios es una
  limitación aceptada y no bloqueante.
- **Publicado (M452):** commit `5ff4380`, con el CI remoto en verde.
- **Archivado (M454, 29/11/2026):** en
  `openspec/changes/archive/2026-11-29-gl-04-invitaciones-cuentas`, con los
  deltas aplicados a las specs principales. Commit `4cad893`, publicado
  con el CI remoto en verde (M455 y M456). Su registro, en el commit
  `d5e2f1d`, también publicado con el CI remoto en verde (M460 y M461).
  El commit siguiente, `98e271b`, tuvo el CI en rojo por un aviso nuevo
  de `websocket-driver` 0.8.2; con la 0.9.1 en `Gemfile.lock` (commit
  `68f0ac1`) volvió a verde (M462 a M476). El registro de esa
  corrección, commit `83ec26b`, también se publicó con el CI en verde
  (M477 a M479). Su propio registro, commit `68f6716`, también (M480 a
  M484). El de ese registro, commit `498f50c`, también (M485 a M490).
  El siguiente, commit `be1fad8`, también, con el CI en verde en el
  segundo intento (M491 a M495). Su registro, commit `e8b272e`,
  también (M496 a M502).
- **Pendiente:** producción (4.3 y 4.4), bloqueada por ADR-8 y por la
  revisión de los logs del proxy de Render.
- **Correcciones de M443:**
  - **P-73:** una asignación nueva exige una cuenta activa, y GL-08 crea la
    asignación de su cuenta desactivada antes de desactivarla.
  - **puma:** 8.0.4, por dos avisos de seguridad.
  - **Pruebas de sistema:** un ajuste en la configuración de pruebas para
    Capybara 3.40 con Chrome 158.
  - `bin/ci` terminó en código 0.
- **Aprobado en M444:** el conflicto de GL-08. Si la cuenta desactivada del
  conjunto ya existe y falta su asignación, la tarea informa el conflicto y
  no escribe nada. Si la asignación existe, una ejecución normal la
  conserva.
- **Producción:** bloqueada por configuración hasta resolver ADR-8 y
  revisar el proxy de Render.

### Dependencias

- **Para implementar:**
  - GL-02 y GL-03, archivados;
  - la aprobación de Pablo (tarea 0.4, M442).
- **Para desplegar en producción:**
  - ADR-8 resuelta y el envío de correo configurado y verificado (P-71);
  - la lista de dominios configurada (P-67);
  - la revisión de los logs del proxy de Render (P-70).
- **Configuración externa:** la lista de dominios, el remitente y el
  dominio de los enlaces.
