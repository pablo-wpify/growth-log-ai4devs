# GL-04. Administración de personas y asignaciones

> Ticket de la entrega final de Growth Log. Lugar en la secuencia: [plan de
> la entrega final](../plan-entrega-final.md), única fuente de la secuencia
> de esta entrega. GL-04 reúne las tareas T1.2 y T1.3 del Anexo G. Esta
> versión contiene T1.2 (invitaciones y alta de cuentas), implementada en
> local en M442 (28/11/2026), publicada en `5ff4380` (M452) y archivada el
> 29/11/2026 (M454), sin despliegue. La sección de T1.3 se agrega con su
> propio cambio.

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
