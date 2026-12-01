# Design

> **Implementado en local (M442, 28/11/2026), sin commit ni despliegue.**
> Pablo decidió P-64 a P-73: P-64 a P-69, P-71 y P-73 en M432; P-70 y P-72
> en M433, cuando también confirmó la interpretación de P-64
> (`docs/plan-entrega-final.md`, sección 5.6). Autorizó implementar en M442.
> En M443 se corrigió el desvío de P-73 y `bin/ci` terminó en código 0.
> Pablo dio su conformidad visual en M445 (tarea 3.2). Publicado en
> `5ff4380` con el CI remoto en verde (M451 y M452, tarea 4.1). Pendiente:
> producción, bloqueada por ADR-8 y el proxy de Render (4.3 y 4.4). Archivado
> el 29/11/2026 (M454, tarea 4.2). Ver «Registro», M442 a M454.

## Context

| Fuente | Uso |
|---|---|
| AM-5 (Anexo C) | invitación de un solo uso y con vencimiento; la cuenta establece su contraseña; correo transaccional requerido |
| D1, PP-1 y PP-8 | la administradora da de alta cuentas; cuentas individuales; administrar no lee feedback |
| Criterios 1.1 a 1.3, PT-7 y PT-8 (Anexo A) | comportamiento verificable |
| Anexo G: T1.2, E4 e I9 (T9.2) | alcance, límite de intentos en los enlaces y entrega real diferida |
| ADR-2 y ADR-8 (Anexo D) | biblioteca de autenticación y proveedor de correo, los dos **abiertos** |
| `propuesta-mvp.md` (actores) y D4 | la persona acompañada **no tiene cuenta** en el MVP; su acceso es D4, abierta |
| Specs `user-accounts`, `authentication`, `authorization` e `initial-administrator` | lo que se modifica y lo que se respeta |
| Borrador de T1.3 (`gl-04-administracion-personas-asignaciones`) | P-56 a P-63, en especial P-58 |
| Decisión de M431 | T1.2 trata cuentas de líderes y administradoras; el vínculo cuenta↔ficha de la persona acompañada queda fuera, atado a D4 |

**Estado actual en `dfb9c1e`** (verificado):

- **Autenticación:** generador de autenticación de Rails, con
  `has_secure_password` (bcrypt), sesiones en el servidor y límite de
  intentos (`LoginAttemptStore`). Inicia sesión con correo y contraseña, y
  exige `user.active?` (`sessions_controller.rb:27-29` y
  `authentication.rb:39`).
- **Sin OAuth:** no hay ninguna gema de OAuth ni de Google en el `Gemfile`,
  ni configuración de proveedor. ADR-2 sigue abierta. Google Workspace no
  existe en el proyecto y no se puede habilitar sin código, configuración
  externa y una decisión.
- **`users`:**
  - columnas `email_address` (normalizado y único), `name`,
    `password_digest` (**`NOT NULL`**), `admin` y `deactivated_at`;
  - `active?` significa solo `deactivated_at.nil?`;
  - no hay relación con `people`.
- **`people`:** sin correo ni cuenta; la persona acompañada es sujeto del
  feedback, no una cuenta.
- **Correo:** no hay `app/mailers`. En pruebas,
  `delivery_method = :test`; en desarrollo y producción, nada configurado
  más allá de `default_url_options`. No hay cola de trabajos configurada
  en producción.
- **Logs:** `filter_parameters` ya filtra los parámetros que contienen
  `token`, `passw` y `email`.
- **Rutas:** `route_protection_spec.rb` prohíbe rutas que coincidan con
  `password|registr|sign_?up|users/new|account` y declara como públicas
  solo `/up`, `/session/new` y `POST /session`.

## Goals / Non-Goals

**Goals:**

- Dar de alta cuentas de líderes por invitación, sin que la administradora
  establezca ni conozca la contraseña.
- Que la persona invitada pruebe que controla el correo antes de activar la
  cuenta.
- Evitar cuentas duplicadas y la activación de una cuenta equivocada.
- Dejar definida la identidad que usan las asignaciones de T1.3.

**Non-Goals:**

- Cuentas de personas acompañadas y su vínculo con la ficha (D4).
- OAuth, Google Workspace o SSO (ADR-2).
- Recuperar la contraseña (ADR-2: mejora fuera de lo comprometido).
- Cambiar el rol de una cuenta existente, proteger al último
  administrador, y desactivar o reactivar cuentas (I7). Elegir el rol al
  invitar sí entra (P-64, M432).
- La entrega real del correo (I9, T9.2).

## Comparación de flujos

### Flujo 1. Alta propia y vinculación posterior

La persona se registra o inicia sesión con su cuenta corporativa, y después
una administradora la vincula y le asigna personas.

- **Choca con lo aprobado:**
  - la spec `user-accounts` («Sin registro público»);
  - AM-5, porque el alta es por invitación;
  - E2 («sin registro público»).
- **Con Google:** el alta propia con cuenta corporativa necesitaría OAuth,
  que no existe (ADR-2 abierta), y una configuración externa de Google
  Workspace: cliente OAuth, dominio y consentimiento.
- **Riesgo:** cualquiera con un correo del dominio crea una cuenta que
  después hay que vincular a mano. El error típico es vincular una cuenta
  equivocada con el mismo nombre.
- **Conclusión:** se descarta para T1.2. Exigiría reabrir AM-5 y E2.

### Flujo 2. Invitación al correo (recomendado, P-64)

La administradora da de alta la cuenta con nombre y correo, y se envía un
enlace de un solo uso. La persona lo abre, ve su nombre y su correo, y
establece su contraseña.

- **Es lo que piden AM-5, 1.1 a 1.3, PT-7 y PT-8.**
- **Separación:** crear la cuenta y la invitación es tarea de la
  administradora; crear la credencial es tarea de la persona invitada.
  - La administradora nunca ve, envía ni fija una contraseña.
  - La cuenta no puede iniciar sesión hasta aceptar.
- **Prueba de control del correo:** el enlace llega solo a ese correo.
- **Identidad concreta para T1.3:** la cuenta existe desde la invitación
  (P-65), así que puede asignarse antes de aceptar si se elige P-73 B.

### Variantes que surgen del código y del modelo actuales

- **2a. Invitación sin cuenta previa:** la tabla de invitaciones guarda
  nombre y correo, y la cuenta se crea al aceptar.
  - Evita el estado «invitada» en `users` y la migración de
    `password_digest`.
  - Ninguna asignación puede apuntar a alguien que todavía no aceptó, y
    detectar duplicados exige mirar dos tablas.
  - Es la alternativa de P-65.
- **2b. Contraseña aleatoria inutilizable en lugar de nula:** evita la
  migración, pero «invitada» deja de distinguirse en la base y queda un
  hash que nadie conoce. Se descarta.
- **2c. Invitación aceptada con Google:** el enlace lleva a un inicio de
  sesión con Google que confirma el correo, en vez de establecer una
  contraseña.
  - Depende de ADR-2, de OAuth y de configurar Google Workspace.
  - Cambia la spec `authentication` («correo y contraseña»).
  - Queda como evolución posible y no se diseña en T1.2.
- **2d. Enlace mágico sin contraseña:** contradice `authentication` y
  AM-5. Se descarta.

## Decisions

Estado al 24/11/2026 (M433): **todas decididas por Pablo.**

- P-64 a P-69, P-71 y P-73, en M432.
- P-70 y P-72, en M433, cuando Pablo también confirmó la interpretación
  del rol de P-64.

El plan las registra en la sección 5.6. Lo que una decisión no cubre se
marca como detalle de diseño.

### P-64. Flujo: invitación al correo (decidida en M432; rol confirmado en M433)

- **Decisión de Pablo:**
  - Se invita a líderes y a administradoras.
  - La cuenta se crea en estado invitado **antes** de enviar el enlace.
  - La persona acepta y establece su propia contraseña.
  - No hay autorregistro público ni cuentas de personas acompañadas en el
    MVP (D4 sigue abierta y fuera).
- **Descartados:** el alta propia (flujo 1), la invitación sin cuenta
  previa (2a), la contraseña aleatoria (2b) y el enlace mágico (2d).
- **Google como forma de aceptar (2c):** no se diseña. ADR-2 sigue
  abierta.
- **Rol al invitar (confirmado por Pablo en M433):** quien invita elige
  «Líder» o «Administradora» al crear la cuenta invitada. La cuenta no
  puede usar ese rol hasta aceptar.
  - Cambiar el rol de una cuenta que ya existe, y proteger al último
    administrador, siguen fuera (I7, T7.3, AM-4).
  - Una cuenta administradora invitada no administra nada hasta aceptar,
    porque no está activa.
- **Consecuencia:** el borrador de M431 dejaba fuera invitar
  administradoras. M432 lo incorpora solo al crear la cuenta.

### P-65. Modelo: cuenta invitada y tabla de invitaciones (decidida, M432)

- **Decisión de Pablo:** la cuenta existe en estado invitado antes del
  enlace.
- **Diseño:**
  - **`users`:** `password_digest` admite nulos. Una cuenta es:
    - **invitada** si no tiene contraseña;
    - **activa** si tiene contraseña y no tiene fecha de desactivación;
    - **desactivada** si tiene fecha de desactivación.
  - **`invitations`:** `user_id`, `token_digest` (único), `invited_by_id`,
    `expires_at`, `used_at`, `revoked_at` y las marcas de tiempo, con un
    índice único parcial sobre `user_id` con `used_at IS NULL AND
    revoked_at IS NULL`: como máximo una vigente por cuenta, garantizado
    por la base.
  - **`has_secure_password`:** se crea la cuenta invitada con
    `validations: false` y validaciones propias, que conservan la política
    de 15 caracteres y 72 bytes.
  - **`User.active` y `active?`:** exigen contraseña y ninguna fecha de
    desactivación. Lo usan el inicio de sesión, la sesión y la elegibilidad
    para asignaciones (P-73).
  - **Sin vínculo con `people`:** no se agrega ninguna referencia entre
    cuentas y personas (D4).
  - **Atribución (M440, dependencia de P-58 de T1.3):**
    - `invitations.invited_by_id` se completa en cada invitación emitida:
      al invitar, al reenviar y al corregir el correo;
    - las invitaciones no se borran, ni siquiera revocadas o vencidas;
    - lo exige el requisito «Atribución de cada invitación».
    - T1.3 lo usa para que una administradora no asigne una cuenta cuya
      invitación original emitió ella.
    - Con R3 (M441), también excluye a quien corrigió el correo, y no a
      quien solo reenvió. T1.3 lo deduce de estos datos, sin columnas
      nuevas: quien corrigió es la emisora de la invitación siguiente a una
      revocada con `correo_corregido`.
    - No cambia ninguna decisión de T1.2.

### P-66. Token, un solo uso y vencimiento (decidida, M432)

- **Decisión de Pablo:**
  - el enlace vence a las **72 horas** de emitirse;
  - reenviar genera un token nuevo e invalida el anterior.
- **Diseño:**
  - **Token:** `SecureRandom.urlsafe_base64(32)`. La base guarda el SHA-256
    del token, nunca el token (verificación de T1.1). Se usa SHA-256 y no
    bcrypt porque hay que buscar por el resumen.
  - **Un solo uso:** aceptar es una actualización condicionada a `used_at
    IS NULL AND revoked_at IS NULL AND expires_at > now()`, en la misma
    transacción que fija la contraseña.
  - **Reenviar:** revoca la vigente y crea otra en una transacción.
  - **Plazo:** una constante del modelo, no una configuración.

### P-67. Dominios corporativos permitidos (decidida, M432)

- **Decisión de Pablo:**
  - Solo se invitan correos de dominios corporativos incluidos en la
    configuración.
  - Si no hay dominios configurados, no se envían invitaciones.
  - No se exige Google Workspace (ADR-2 sigue abierta).
- **Lo que prueba el enlace:** que la persona controla el buzón. Que el
  dominio es corporativo lo afirma la configuración, no la aplicación.
- **Diseño (detalle propuesto):**
  - una variable de entorno con la lista de dominios separados por comas,
    por ejemplo `GROWTH_LOG_INVITATION_DOMAINS`, que se normalizan en
    minúsculas;
  - se compara la parte del correo después de `@`, completa, sin
    subdominios implícitos.
  - Es configuración externa de cada instalación (`.env` local, Render):
    hoy no existe.
- **Estados de la configuración (decididos por Pablo en M436):**
  1. **Lista válida:** una lista no vacía de dominios válidos. Se opera
     normalmente.
  2. **`ninguno`:** el valor único `ninguno`, sin otros dominios, es el
     retiro **intencional** de todos los dominios.
     - La reconciliación cierra todos los períodos y revoca para siempre
       todas las invitaciones pendientes.
     - No se envían invitaciones.
     - Si después se configura una lista válida, se abren períodos nuevos,
       y las invitaciones revocadas no reviven.
  3. **Configuración inválida:** variable ausente, vacía, con solo
     espacios, con alguna entrada que no es un dominio válido, o con
     `ninguno` mezclado con dominios.
     - Se bloquean invitar, reenviar, corregir el correo y aceptar
       enlaces.
     - Los enlaces responden con el 404 genérico de P-70, y el listado de
       cuentas muestra el aviso de configuración inválida.
     - **No** se reconcilia, no se cierran períodos y no se revoca nada.
     - Al corregir la configuración, las invitaciones no revocadas y no
       vencidas vuelven a funcionar. El plazo de 72 horas sigue corriendo
       durante el bloqueo.
  - «Sin dominios configurados no se envían invitaciones» se cumple en los
    estados 2 y 3.
- **Dónde se aplica:** al invitar, al reenviar y al corregir el correo.
  - En los estados 2 y 3, el formulario lo informa y cualquier envío
    responde 422 sin crear cuentas ni enviar correos.
  - Con un dominio fuera de una lista válida, 422 y el error junto al
    correo.
- **Dominio que sale de la configuración (decidido por Pablo en M434):**
  - las invitaciones pendientes de ese dominio quedan **revocadas para
    siempre**;
  - si el dominio vuelve a la lista, los enlaces anteriores no reviven, y
    la administradora tiene que enviar una invitación nueva, con un token
    nuevo.
  - El mecanismo está abajo.

#### Mecanismo de revocación por dominio retirado (M434)

**Por qué no alcanza comprobar la lista vigente:**

- La lista es configuración externa, y la aplicación no recibe ningún
  aviso cuando cambia.
- Si solo se compara la lista vigente al abrir o al aceptar, un enlace
  pendiente vuelve a servir cuando el dominio se agrega otra vez. Eso
  contradice la regla.
- En Render, cambiar una variable puede guardarse sin reconstruir ni
  reiniciar. Además, Render Free no tiene pre-deploy ni shell
  (`bin/render-build.sh`), así que tampoco alcanza una tarea en el build.

**Mecanismo propuesto: la base recuerda la última lista observada.**

1. **Datos:**
   - `invitations.email_domain`: el dominio normalizado del correo al
     emitir la invitación. No cambia, porque corregir el correo emite una
     invitación nueva.
   - `invitations.revocation_reason`: `reenviada`, `correo_corregido`,
     `envio_fallido` o `dominio_retirado`.
   - Tabla `invitation_domain_periods`: `domain`, `allowed_from` y
     `allowed_until` (nulo mientras sigue permitido), con un índice único
     parcial sobre `domain` con `allowed_until IS NULL`.
2. **Reconciliación** (`InvitationDomains.reconcile!`):
   - Corre en una transacción, con `pg_advisory_xact_lock` para que dos
     procesos no la corran a la vez.
   - Primero interpreta la configuración (estados de P-67).
     - **Configuración inválida (estado 3):** la reconciliación no corre;
       la operación se bloquea sin tocar períodos ni invitaciones.
     - **`ninguno` (estado 2):** se compara como una lista vacía
       intencional, así que todos los períodos abiertos se cierran.
     - **Lista válida (estado 1):** se compara la lista normalizada con
       los períodos abiertos.
   - **Dominio que ya no está en la lista:** cierra su período
     (`allowed_until = now()`) y revoca todas sus invitaciones pendientes,
     con `revoked_at = now()` y `revocation_reason = 'dominio_retirado'`.
   - **Dominio nuevo o que vuelve:** abre un período nuevo. No toca las
     invitaciones revocadas: la revocación es definitiva.
3. **Cuándo corre:** al principio de cada operación de invitación (invitar,
   reenviar, corregir el correo, abrir el enlace y aceptar), y al abrir el
   listado de cuentas. Corre en la misma transacción que la operación, así
   ninguna aceptación se evalúa con una lista sin reconciliar.
4. **Doble resguardo al aceptar:**
   - la actualización condicionada de P-66 exige `revoked_at IS NULL`;
   - además, la invitación tiene que haberse emitido después de
     `allowed_from` del período abierto de su dominio. Una invitación
     anterior a un retiro registrado nunca se acepta, aunque no la haya
     revocado la reconciliación.
5. **Visibilidad:** el listado de cuentas muestra los dominios retirados,
   con la fecha y la cantidad de invitaciones revocadas por ese retiro.

**Lo que el mecanismo garantiza y lo que no:**

- **Garantiza:**
  - un retiro observado por cualquier proceso queda registrado en la base
    y no se deshace;
  - ningún enlace de ese dominio vuelve a servir;
  - mientras el dominio no está en la lista vigente, ningún enlace suyo se
    acepta, aunque todavía no se haya reconciliado (P-70).
- **No garantiza, y no se afirma que ocurra solo:** detectar un retiro que
  la aplicación nunca vio. Pasa si el dominio se quita y se vuelve a
  agregar sin que ningún proceso haya corrido con la lista sin ese
  dominio.

**Dependencia operativa: procedimiento en Render.**

- **Antes de cualquier cambio de la variable**
  (`GROWTH_LOG_INVITATION_DOMAINS`, detalle de P-67): revisar el valor
  completo antes de «Save and deploy».
  - Quitar por error un dominio de una lista que sigue siendo válida
    **también lo revoca**: la aplicación no distingue un retiro accidental
    de uno intencional.
  - El único control es esta revisión previa.
- **Retirar un dominio:**
  1. Quitarlo de la lista, dejando al menos un dominio válido, y «Save and
     deploy», no «Save only».
  2. Abrir Administración › Cuentas con una cuenta administradora: esa
     apertura reconcilia.
  3. Verificar que el dominio figura como retirado, con su fecha y sus
     invitaciones revocadas.
  4. Recién después, si hace falta, volver a agregarlo. Las invitaciones
     nuevas se envían desde la vista de cuentas.
- **Retirar todos los dominios a propósito:**
  1. Poner `ninguno` como valor único y «Save and deploy».
  2. Abrir Administración › Cuentas.
  3. Verificar que todos los dominios figuran como retirados, con sus
     invitaciones revocadas.
  - **Nunca usar una variable vacía ni borrarla para esto.** Eso es
    configuración inválida: bloquea sin revocar, y al corregirla los
    enlaces vuelven a funcionar.
- **Si el listado muestra el aviso de configuración inválida:** corregir
  la variable y volver a desplegar. Las invitaciones no revocadas y no
  vencidas vuelven a funcionar; las vencidas se reenvían.

- En desarrollo, el mismo procedimiento con `.env` y reiniciando el
  servidor.
- Una tarea `bin/rails growth_log:reconciliar_dominios`, para quien tenga
  consola, hace lo mismo que el paso 2 e informa los conteos.
- **Alternativa descartada: la lista en la base, administrada desde la
  aplicación.**
  - Elimina la dependencia operativa, porque el retiro sería una operación
    de la aplicación que revoca en la misma transacción.
  - Pero exige una pantalla para administrar dominios, que no está en el
    alcance. Tampoco hay consola en Render Free para hacerlo con una tarea.
  - Además, cambiaría el «incluidos en la configuración» de P-67.

**Consecuencias para invitaciones de otros dominios:**

- **Solo se revocan las del dominio retirado.** La comparación es exacta,
  sin subdominios implícitos: retirar `example.test` no toca
  `equipo.example.test`.
- **Formato:** la lista se normaliza (espacios, mayúsculas y un `@`
  inicial), así un cambio de formato no cuenta como retiro.
- **Retiro accidental de un dominio:** si se quita por error un dominio
  de una lista que sigue siendo válida, la reconciliación lo trata como un
  retiro y revoca para siempre sus invitaciones pendientes (regla de
  M434). Lo evita solo la revisión previa del procedimiento en Render.
- **`ninguno` (retiro total intencional):** revoca para siempre las
  invitaciones pendientes de **todos** los dominios. Es la única forma de
  revocarlas todas a la vez.
- **Configuración inválida** (ausente, vacía, solo espacios, entradas
  inválidas o `ninguno` mezclado):
  - bloquea todo sin revocar nada, así que un error al editar la variable
    no destruye invitaciones;
  - mientras dura, ninguna invitación de ningún dominio se puede usar;
  - al corregirla, las que no estaban revocadas ni vencidas vuelven a
    funcionar.
- **Lo que el mecanismo no distingue:** la intención de quien edita la
  variable.
  - Un valor vacío, ausente o con solo espacios no indica si fue a
    propósito; por eso se trata como inválido y nunca como retiro total.
  - El retiro total exige el valor explícito `ninguno`.
  - Un dominio faltante en una lista válida sí se trata como retiro.
- **Invitaciones ya aceptadas:** no se tocan. Las cuentas activas siguen
  activas; la regla es solo para invitaciones pendientes.

### P-68. Confirmación, sesión abierta y corrección del correo (decidida, M432)

- **Decisión de Pablo:**
  - confirmar el correo antes de enviar;
  - si quien abre el enlace tiene sesión con otra cuenta, pedirle que la
    cierre;
  - permitir corregir el correo de una cuenta invitada: al corregirlo, se
    invalida el enlace anterior y se emite uno nuevo.
- **Duplicados (sin cambios):**
  - el índice existente `index_users_on_email_address` mantiene el correo
    único y normalizado;
  - invitar un correo existente no crea otra cuenta: si está invitada, se
    ofrece «Reenviar invitación»; si está activa o desactivada, 422 con
    «Ya existe una cuenta con ese correo.».
- **Confirmación:**
  - el primer envío del formulario valida y muestra una página con el
    nombre, el rol y el correo normalizado, sin crear nada;
  - recién el segundo envío, con la confirmación, crea la cuenta y envía.
  - Lo mismo vale para corregir el correo.
- **Sesión abierta de otra cuenta:**
  - el enlace muestra «Cerrá la sesión actual para aceptar esta
    invitación.» y no ofrece el formulario;
  - la sesión no cambia y la invitación sigue vigente;
  - la aceptación nunca toca la cuenta de la sesión.
- **Corregir el correo:**
  - solo para cuentas invitadas, con la misma normalización, unicidad y
    dominio;
  - en una transacción, se cambia el correo, se revoca la invitación
    vigente y se emite una nueva con 72 horas, enviada al correo nuevo;
  - el enlace anterior responde como cualquier enlace inválido (P-70).
  - Las cuentas activas o desactivadas no se editan (I7).

### P-69. Después de aceptar (decidida, M432)

- **Decisión de Pablo:** después de aceptar se vuelve al inicio de sesión,
  sin iniciar sesión automáticamente.
- **Diseño:**
  - en una transacción, se fija la contraseña, la invitación queda usada y
    la cuenta queda activa;
  - después se redirige al inicio de sesión con «Tu cuenta está activa.
    Iniciá sesión.»;
  - con errores, el formulario se vuelve a mostrar con 422 y el error
    junto al campo (convención de P-63).

### P-70. Enlace inválido, límites y exposición del token (decidida, M433)

- **Decisión de Pablo (M433):** aprobada con estas condiciones.
  - La misma respuesta 404 y el mismo mensaje para enlaces inexistentes,
    usados, vencidos o reemplazados.
  - Se conservan el límite por IP, el token en la consulta filtrada,
    `Referrer-Policy: no-referrer` y `Cache-Control: no-store`.
  - Si un dominio deja de estar permitido, sus invitaciones pendientes
    dejan de poder aceptarse.
  - Antes del despliegue se revisan los logs del proxy de Render. Es un
    bloqueo de producción hasta confirmar que el token no queda expuesto
    en la URL registrada.
- **Diseño:**
  - **Respuesta:** el mensaje es «Este enlace de invitación no es válido o
    venció. Pedile uno nuevo a quien te invitó.», sin nombrar la cuenta.
  - **Límite por IP (E4):** se reutiliza `LoginAttemptStore` con una clave
    propia para los intentos con enlaces.
  - **Token en la consulta, no en la ruta:**
    `/invitaciones/aceptar?token=…`. Rails escribe en el log la ruta
    filtrada (`filtered_path`), y el filtro existente de `token` oculta el
    valor de la consulta, pero no un segmento de la ruta. Se verifica con
    una prueba de logs.
  - **Encabezados:** `Referrer-Policy: no-referrer` y `Cache-Control:
    no-store` en las páginas de aceptación.
  - **Dominio que deja de estar permitido** (regla de M434; mecanismo en
    P-67):
    - al abrir el enlace y al aceptar, primero se reconcilia la lista, y
      el dominio se comprueba contra la lista vigente;
    - si el dominio salió, sus invitaciones pendientes quedan revocadas
      para siempre y el enlace no se acepta;
    - si el dominio vuelve, los enlaces anteriores siguen sin servir;
    - con `ninguno`, lo mismo vale para todos los dominios (M436).
    - **Detalle de diseño:** ese caso responde con el mismo 404 y el mismo
      mensaje que los demás enlaces inválidos, así no revela la causa.
  - **Configuración inválida (M436):** abrir el enlace o aceptar responde
    con el mismo 404 genérico, sin reconciliar ni revocar.
    - Al corregir la configuración, el enlace vuelve a servir si no estaba
      revocado ni vencido.
    - No contradice la regla de M434, porque en este estado ningún dominio
      se considera retirado.
    - **Reemplaza** la consecuencia anotada en M433, según la cual el
      enlace volvía a servir si el dominio volvía a la lista.
- **Proxy de Render (tarea 4.4):**
  - la revisión de sus logs es externa a la aplicación y no la cubren las
    pruebas;
  - se hace antes del despliegue, y si el token queda en la URL
    registrada, producción sigue bloqueada;
  - se suma al bloqueo de P-71 por ADR-8, sin reemplazarlo.

### P-71. Envío del correo y publicación (decidida, M432)

- **Decisión de Pablo:** T1.2 no se publica en producción hasta que ADR-8
  esté resuelta y el envío de correo esté configurado y verificado.
- **Diseño:**
  - **Mailer:** `InvitationMailer#invitation`, con texto y HTML en
    español.
    - **Contiene solo:** el nombre de la cuenta, el enlace y su
      vencimiento.
    - **No contiene:** contraseñas, datos de personas ni feedback.
  - **Envío:** `deliver_now`, porque no hay cola configurada. Si el envío
    falla, la invitación se revoca y se informa el error.
  - **Desarrollo y pruebas:** el correo queda capturado (`:test` en
    pruebas; en desarrollo, a definir entre `:test` y `:file`).
- **Consecuencia:** se pueden hacer el commit, el push y el CI de la rama,
  cada uno con su autorización.
  - El despliegue a producción, incluida la demo de Render si corre como
    producción, queda bloqueado por ADR-8 (tarea 4.3) y por la revisión de
    los logs del proxy de P-70 (tarea 4.4).
  - El remitente y el dominio de los enlaces son configuración externa.

### P-72. Rutas y vista de cuentas (decidida, M433)

**Decisión de Pablo (M433):** aprobada. Se conservan las rutas de M431 y
las agregadas en M432 para corregir el correo de una cuenta invitada
(P-68). La comprobación contra las convenciones no encontró conflictos.

| Verbo | Ruta | Acción | Acceso | Origen |
|---|---|---|---|---|
| GET | `/administracion/cuentas` | listado de cuentas con rol, estado y vigencia de la invitación | administradora | M431 |
| GET | `/administracion/cuentas/nueva` | formulario de invitación | administradora | M431 |
| POST | `/administracion/cuentas` | validar y confirmar (primer envío) o invitar (con confirmación) | administradora | M431; la confirmación, P-68 |
| POST | `/administracion/cuentas/:id/invitacion` | reenviar | administradora | M431 |
| GET | `/administracion/cuentas/:id/editar` | formulario para corregir el correo de una cuenta invitada | administradora | P-68 |
| PATCH | `/administracion/cuentas/:id` | validar y confirmar o corregir el correo | administradora | P-68 |
| GET | `/invitaciones/aceptar` | formulario de aceptación | pública, declarada | M431 |
| PATCH | `/invitaciones/aceptar` | aceptar | pública, declarada | M431 |

**Comprobación contra las convenciones vigentes:**

- **Patrón prohibido:** `route_protection_spec.rb:50` prohíbe las rutas que
  coincidan con `password|registr|sign_?up|users/new|account`. Ninguna
  ruta de la tabla coincide: «cuentas», «invitacion», «invitaciones»,
  «aceptar», «nueva» y «editar» no contienen esas cadenas.
- **Rutas en español:**
  - `config/routes.rb` usa `path: "personas"`, `path_names: { new:
    "nueva" }`, `entradas/:id/editar` y acciones propias con su nombre en
    la ruta (`entradas/:id/marcar-lista`);
  - la tabla sigue esos patrones, y `invitacion` es una acción propia como
    `marcar-lista`.
- **Prefijo:** `/administracion`, igual que P-56 de T1.3, sin mezclar con
  rutas de líder.
- **Rutas públicas:** las dos de aceptación se agregan a `PUBLIC_ROUTES` y
  a la lista de excepciones por acción. Lo cubren los deltas de
  `authentication` y `authorization`.
- **Conflictos:**
  - `nueva` frente a `:id` lo resuelve `resources`, como en las rutas de
    entradas;
  - `/invitaciones/aceptar` no choca con ninguna ruta existente.
  - No se encontró ningún conflicto.
- **Listado de cuentas:** nombre, correo, rol, «Invitada», «Activa» o
  «Desactivada», y si la invitación está vigente o vencida. Nunca
  contraseñas, tokens ni feedback.
- **Política:** `AdministrationPolicy#manage?`. Como T1.2 va antes que
  T1.3 (P-73), la crea T1.2, y T1.3 la reutiliza sin cambios.
- **Enlace de la cabecera (P-56 de T1.3, ajuste decidido en M440):**
  - T1.2 agrega el enlace «Administración», solo para administradoras
    activas; lleva al listado de cuentas.
  - T1.3 suma después «Personas» y la navegación interna.
  - Lo cubre el delta nuevo de `people-browsing`: «Navegación con sesión»,
    y «Solo lectura y sin funciones inexistentes», donde la administración
    deja de figurar como función inexistente.

### P-73. Relación con T1.3 (decidida, M432)

- **Decisión de Pablo:**
  - no se asignan cuentas invitadas, solo cuentas que aceptaron;
  - T1.2 se implementa **antes** que T1.3, porque define cuándo una cuenta
    es elegible para asignaciones.
- **Diseño:**
  - **Elegibles:** las cuentas activas según P-65, con contraseña y sin
    desactivación.
  - **Garantía:** T1.2 agrega en `Assignment` una validación al crear: el
    líder tiene que estar activo. T1.3 la hereda, y su selector usa
    `User.active`.
  - La regla es solo para crear asignaciones nuevas: desactivar una
    cuenta sigue sin terminar sus asignaciones (spec `assignments`).
- **Efecto en T1.3:** ninguno sobre su alcance.
  - P-58 ya habla de «cuentas activas», y su requisito «Asignar un líder»
    ya dice «cuenta activa».
  - Solo cambia el orden de implementación y la nota de dependencia de su
    diseño.
  - P-58 la decidió Pablo en M440: B+C y la regla de quien invitó. Su
    dependencia con T1.2 es la atribución de cada invitación (P-65).

## Risks / Trade-offs

- **Que una cuenta invitada inicie sesión.** `active?` exige contraseña, y
  el inicio de sesión responde con el mensaje genérico. Se prueba que
  `authenticate_by` con `password_digest` nulo no autentica.
- **Reutilizar un enlace.** La actualización condicionada y el índice
  parcial lo impiden también con envíos simultáneos (PT-7).
- **Enumerar cuentas a partir de enlaces.** La respuesta es siempre la
  misma, con límite por IP.
- **Que el token quede en logs o en el `Referer`.** Va en la consulta
  filtrada y con `no-referrer`. Los logs del proxy de Render se revisan
  antes del despliegue, y hasta confirmarlo producción sigue bloqueada
  (P-70, tarea 4.4).
- **Correo a la persona equivocada.** Lo mitigan:
  - la lista de dominios (P-67);
  - la confirmación antes de enviar y la corrección del correo, que
    invalida el enlace anterior (P-68);
  - que la invitación apunta a una cuenta concreta.
  - Aun así, quien recibe un enlace vigente puede activarla.
- **Instalación sin dominios configurados.** No se envían invitaciones
  (P-67). Es el comportamiento decidido y se prueba.
- **Revocación masiva.** Desde M436, solo la produce el valor explícito
  `ninguno`. Una variable borrada, vacía o inválida bloquea sin revocar. Lo
  refuerzan los pasos operativos de P-67 y el listado, que muestra los
  dominios retirados y el aviso de configuración inválida.
- **Retiro accidental de un dominio en una lista válida.** Lo revoca para
  siempre. Solo lo evita la revisión de la variable antes de desplegar.
- **Bloqueo por configuración inválida.** Mientras dura, nadie puede
  invitar ni aceptar, y el plazo de 72 horas sigue corriendo.
- **Retiro no observado.** Si se quita un dominio y se vuelve a agregar sin
  que la aplicación corra con la lista nueva, no hay revocación. Es la
  dependencia operativa documentada en P-67.
- **Ampliar la lectura de feedback.** La invitación no crea asignaciones
  ni toca `PersonPolicy` ni `FeedbackEntryPolicy`.
- **Producción sin proveedor de correo.** Por P-71, T1.2 no se despliega
  en producción hasta resolver ADR-8 y verificar el envío.

## Migration Plan

Una migración reversible:

- `users.password_digest` admite nulos;
- se crea `invitations`, con sus índices y claves foráneas, incluidos
  `email_domain` y `revocation_reason`;
- se crea `invitation_domain_periods`, con su índice único parcial (M434).

La primera reconciliación abre un período por cada dominio configurado, y
no revoca nada porque todavía no hay invitaciones.

Las cuentas existentes tienen contraseña y siguen activas. La reversión
exige que no queden cuentas invitadas.

## Open Questions

Ninguna. P-64 a P-73 están decididas (M432 y M433), y el punto de P-58 de
T1.3 sobre el reenvío y la corrección quedó decidido en M441 (R3), sin
cambiar los datos de T1.2. Falta la autorización para implementar (tarea
0.4).

## Registro

- **M431 (23/11/2026):** borrador creado.
  - **Alcance:** Pablo eligió que T1.2 trate cuentas de líderes y
    administradoras, y que la cuenta de la persona acompañada quede fuera
    (D4).
  - **Revisado:** autenticación, `User`, `Person`, specs, plan y borrador
    de T1.3.
  - **Verificado que no existe:** OAuth, mailers ni una configuración de
    dominio.
  - El resultado de `openspec validate --all --strict` está en el registro
    de M431. No se cambió código ni se corrieron pruebas.
- **M432 (23/11/2026):** Pablo decidió P-64 a P-69, P-71 y P-73.
  - **Pendientes:** P-70, que no se trató, y P-72, revisada sin conflictos
    y ampliada con las rutas de corrección de P-68.
  - **Deltas actualizados:**
    - rol al invitar;
    - confirmación;
    - dominios;
    - 72 horas;
    - sesión abierta;
    - corrección del correo;
    - destino al aceptar;
    - cuentas invitadas no asignables.
  - La validación está en el registro de M432. No se cambió código ni se
    corrieron pruebas.
- **M433 (24/11/2026):** decisiones de Pablo.
  - **Confirmado:** el rol de P-64.
  - **Aprobada con condiciones:** P-70. Un dominio que deja de estar
    permitido invalida sus invitaciones pendientes, y la revisión de los
    logs del proxy de Render es un bloqueo de producción (tarea 4.4).
  - **Aprobada:** P-72.
  - **Deltas actualizados:** «Dominios corporativos permitidos» y «Enlace
    inválido sin revelar la causa».
  - **Tareas:** la 0.3 queda completa; la 0.4 sigue sin autorización.
  - La validación está en el registro de M433. No se cambió código ni se
    corrieron pruebas.
- **M434 (24/11/2026):** Pablo decidió que retirar un dominio revoca para
  siempre sus invitaciones pendientes, y que al volver a permitirlo no
  reviven.
  - **Mecanismo:** P-67 documenta uno durable. La base recuerda los
    períodos de cada dominio, una reconciliación con bloqueo corre antes
    de cada operación, y el motivo de revocación queda registrado.
  - **Dependencia y pasos:** los retiros que la aplicación nunca vio
    dependen de una operación, documentada con sus pasos.
  - **Consecuencias:** P-67 también registra las consecuencias para otros
    dominios, incluida la revocación total si la lista queda vacía.
  - **P-70:** se reemplazó su consecuencia de M433.
  - **Deltas:** requisito nuevo «Revocación permanente al retirar un
    dominio»; se ajustaron «Dominios corporativos permitidos» y «Cuentas en
    la vista de administración».
  - La validación está en el registro de M434. No se cambió código ni se
    corrieron pruebas.
- **M435 (24/11/2026):** análisis de la lista vacía (alternativas A y B),
  sin edición de archivos. Se comprobó que el mecanismo de M434 no
  distingue un vaciado intencional de uno accidental.
- **M436 (24/11/2026):** Pablo eligió la alternativa B, con el valor
  explícito `ninguno`.
  - **Tres estados de la configuración en P-67:** lista válida, `ninguno`
    e inválida.
  - **Configuración inválida:** bloquea sin reconciliar ni revocar.
  - **`ninguno`:** revoca todo para siempre.
  - **Regla de M434:** se mantiene para cada dominio, y quedó explícito que
    un retiro accidental en una lista válida también revoca.
  - **Procedimiento en Render:** actualizado en P-67.
  - **Deltas actualizados:** «Dominios corporativos permitidos»,
    «Revocación permanente al retirar un dominio», «Enlace inválido sin
    revelar la causa» y «Cuentas en la vista de administración».
  - La validación está en el registro de M436. No se cambió código ni se
    corrieron pruebas.
- **M440 (28/11/2026):** dependencias de las decisiones de T1.3, sin
  cambiar P-64 a P-73 ni el resto del alcance.
  - **P-58 de T1.3:** quien invitó una cuenta no puede asignarla. El diseño
    ya preveía `invited_by_id`; se agregó el requisito «Atribución de cada
    invitación» (P-65).
  - **P-56 de T1.3:** el enlace «Administración» nace en T1.2 y lleva a
    «Cuentas». Delta nuevo de `people-browsing` (P-72).
  - Las tareas 1.7 y 2.5 son nuevas. La 0.3 sigue completa, y la 0.4 sin
    autorización.
  - La validación está en el registro de M440. No se cambió código ni se
    corrieron pruebas.
- **M441 (28/11/2026):** Pablo eligió R3 para la regla de quien invitó en
  T1.3. Los datos de T1.2 alcanzan; solo cambió la nota de P-65. La
  validación está en el registro de M441.
- **M442 (28/11/2026):** Pablo autorizó implementar T1.2 (tarea 0.4). Se
  implementó en local, con pruebas primero, sin commit, despliegue ni
  archivo.
  - **Pruebas primero:** las de los grupos 1.1 a 1.7 se vieron fallar
    antes de implementar.
    - Dos archivos no cargaban, porque `Invitation` e `InvitationDomains`
      no existían.
    - En los demás fallaron 59 de 121 ejemplos, por las rutas,
      `User.create_invited!`, el enlace y las listas declaradas, todos sin
      implementar.
    - Después de implementar quedaron en verde.
  - **Código:**
    - la migración `20261128140000_create_invitations`;
    - los modelos `Invitation`, `InvitationDomainPeriod` e
      `InvitationDomains`;
    - los formularios `AccountInvitationForm` y
      `AccountEmailCorrectionForm`;
    - los servicios `AccountInvitations` e `InvitationAcceptance`;
    - `AdministrationPolicy`;
    - los controladores `Administration::AccountsController`,
      `Administration::InvitationsController` e
      `InvitationAcceptancesController`;
    - `InvitationMailer`, sus vistas, el enlace «Administración» y los
      estilos con los tokens de GL-13.
  - **Detalles de diseño resueltos al implementar:**
    - **Desarrollo:** el correo queda en `tmp/mails/` (`:file`), que no se
      versiona; P-71 dejaba a definir entre `:test` y `:file`.
    - **Remitente:** `GROWTH_LOG_MAIL_FROM`, con un valor ficticio por
      defecto.
    - **Límite por IP:** 10 pedidos cada 3 minutos en los enlaces, con
      `LoginAttemptStore` (E4).
    - **Aceptación:** pide repetir la contraseña. Sin recuperación de
      contraseña, un error de tipeo dejaría la cuenta inutilizable.
    - **Log del correo:** el envío se registra con nivel `info`, así el
      cuerpo del correo, con el enlace, no llega al log.
  - **Bloqueo de producción:** `config.x.invitations.delivery_ready` es
    falso en producción. No se invita, no se reenvía ni se corrige hasta
    resolver ADR-8, configurar el remitente y el dominio de los enlaces, y
    revisar los logs del proxy de Render (tareas 4.3 y 4.4). No se eligió
    proveedor ni se tocó Render.
  - **Desvío en P-73:** la validación al crear una `Assignment` excluye a
    las cuentas **invitadas**, no a todas las que no están activas, como
    decía el diseño.
    - **Por qué:** una prueba vigente de GL-08
      (`development_sample_data_spec.rb`, «crea solo lo que falta») vuelve a
      crear la asignación de Delia, una cuenta desactivada, y la spec
      `development-sample-data` no admite reactivar.
    - **Lo que cubre:** el requisito obligatorio de «Cuenta invitada no
      asignable». Las cuentas desactivadas las rechaza la vista de T1.3
      (requisito «Asignación activa repetida»).
    - **Propuesta de ajuste:** si Pablo quiere excluir también las
      desactivadas en el modelo, la tarea de datos ficticios tiene que
      dejar de recrear esa asignación.
  - **Verificación:**
    - `bin/bundler-audit update` y `bin/ci` terminaron con código 1. Las
      dos causas son ajenas a T1.2 y no se corrigieron, porque están fuera
      de alcance:
      - la auditoría de gemas encontró dos avisos nuevos de puma 8.0.3
        (GHSA-4v6q-hvv7-49h9 y GHSA-rhww-p99c-hgj9);
      - las 54 pruebas de sistema fallan en
        `Capybara::Selenium::Driver::ChromeDriver#reset!` con
        «* is not a valid URL», desde que Chrome pasó a la 158 el
        22/11/2026.
    - Estilo y Brakeman en verde. RSpec sin las pruebas de sistema: 504
      ejemplos, 0 fallas.
    - `openspec validate --all --strict`: 23 de 23, código 0.
  - **Pendiente:**
    - `bin/ci` en código 0 (3.1);
    - las capturas y la conformidad visual de Pablo (3.2);
    - commit, push y CI remoto (4.1), cada uno con su autorización;
    - el archivo (4.2);
    - producción (4.3 y 4.4).
- **M443 (28/11/2026):** corrección del desvío de P-73 y de las dos fallas
  que impedían que `bin/ci` terminara en código 0.
  - **P-73:** `Assignment` exige al crear una cuenta **activa**: rechaza
    las invitadas («Esa cuenta todavía no aceptó su invitación.») y las
    desactivadas («Esa cuenta está desactivada.»). Desactivar sigue sin
    terminar ni cambiar las asignaciones existentes.
    - **GL-08:** la cuenta que el conjunto define desactivada se crea
      activa, recibe su asignación y se desactiva al final de la misma
      ejecución.
    - Si en una ejecución posterior existe desactivada y falta su
      asignación, la tarea termina con un conflicto sin escribir, porque no
      puede reactivarla ni asignarla.
    - Lo documenta el delta nuevo de `development-sample-data` en este
      cambio («Cuenta desactivada creada en su ciclo», 431 caracteres).
    - La prueba de GL-08 «crea solo lo que falta» ahora usa la asignación
      de una cuenta activa. Dos pruebas nuevas cubren el ciclo y el
      conflicto.
    - Las tres pruebas nuevas, incluida la del modelo, se vieron fallar
      antes del cambio.
  - **puma:** los avisos GHSA-4v6q-hvv7-49h9 (agotamiento de memoria con
    SSL) y GHSA-rhww-p99c-hgj9 (analizador HTTP de JRuby) se publicaron el
    16/11/2026.
    - La primera versión corregida de la rama 8.0 es 8.0.4.
    - El lockfile pasó de 8.0.3 a 8.0.4, sin cambiar el `Gemfile` ni otra
      gema. `bundle lock --update puma --patch` llevaba a 8.0.5, y ningún
      aviso la exige.
    - `bundler-audit`: «No vulnerabilities found».
  - **Chrome 158:** `Capybara::Selenium::Driver::ChromeDriver#reset!`, de
    Capybara 3.40.0, la última versión publicada, termina con
    `Storage.clearDataForOrigin` y `origin: '*'`.
    - Desde Chrome 158 (actualizado el 22/11/2026 a las 18:24), ese
      comando rechaza el comodín con «invalid argument: * is not a valid
      URL». Se reprodujo con Selenium solo: con un origen concreto, el
      comando funciona.
    - **Ajuste:** `spec/support/capybara_chrome_storage_clear.rb` traduce
      solo esa llamada:
      - las cookies, a `Network.clearBrowserCookies`;
      - el almacenamiento local, a `Storage.clearDataForOrigin` por cada
        origen visitado.
      - Se aplica solo con Capybara 3.40.0.
    - `spec/system/browser_reset_spec.rb` comprueba que la limpieza borra
      cookies y almacenamiento local. Se vio fallar antes del ajuste.
    - No se cambió ninguna prueba de GL-14, GL-15 ni GL-17: las 55
      pruebas de sistema pasan.
  - **Verificación:**
    - `bin/bundler-audit update` y `bin/ci` en código 0: estilo,
      auditorías, Brakeman y RSpec con 562 ejemplos y 0 fallas.
    - `openspec validate --all --strict`: 23 de 23, código 0.
  - **Tareas:** la 3.1 queda completa. Siguen pendientes la 3.2 (capturas
    y conformidad visual) y el grupo 4.
- **M444 (28/11/2026):** Pablo aprobó el comportamiento de GL-08 de M443.
  - **Ya existe desactivada y falta su asignación:** si Delia, la cuenta
    desactivada del conjunto, está en ese caso, la tarea informa un
    conflicto y no escribe nada. No la reactiva ni crea una asignación
    nueva. Es el requisito «Cuenta desactivada creada en su ciclo».
  - **Ya existe desactivada y su asignación también:** una ejecución
    normal conserva las dos sin cambios.
    - Lo cubre «Repetición sin duplicar, sobrescribir ni reactivar».
    - Lo prueba `development_sample_data_spec.rb` en «una segunda ejecución
      no crea, modifica ni borra nada» y en «conserva los cambios manuales y
      no reactiva cuentas ni asignaciones».
  - No se cambió código ni deltas.
- **M444, capturas (tarea 3.2, sin la conformidad de Pablo):**
  - **Cómo se generaron:** en el entorno de pruebas, con datos ficticios en
    example.test dentro de una transacción que se deshace al terminar. El
    correo quedó capturado en memoria y no se envió nada.
  - **Dónde están:** 12 capturas de página completa a 1280 y 375 px,
    copiadas en `~/Descargas/gl-04-t1-2-implementacion/capturas/`, fuera
    del repositorio, con `mediciones.md`. El guion que las genera está en la
    carpeta superior y no forma parte de la suite.
  - **Defectos de M442 que mostraron, corregidos con pruebas primero en
    `spec/system/account_invitations_spec.rb`:**
    1. **Turbo Drive no mostraba la confirmación previa:** la
       confirmación y «Corregir los datos» responden 200 a un envío, y
       Turbo solo muestra redirecciones o errores. Los cuatro formularios
       de invitar y de corregir el correo llevan `data-turbo="false"`.
    2. **Contraste de la acción principal:** el texto de la acción
       principal era oscuro sobre el terracota, porque
       `input[type="submit"]` tiene más especificidad que `.button-primary`.
       Ahora son elementos `<button>`, como en el resto de la aplicación.
    3. **Cabecera de una administradora a 375 px:** con
       «Administración», la cabecera ocupaba tres filas y el texto del
       enlace se superponía con la cuenta. Ahora, con dos destinos, usa
       tres columnas: arriba el nombre, «Personas» y «Administración»;
       abajo la cuenta y «Cerrar sesión». La cabecera de un líder no
       cambia.
  - **Verificación:** `bin/ci` en código 0, con 568 ejemplos y 0 fallas;
    `openspec validate --all --strict`, 23 de 23.
  - **Observaciones para la revisión de Pablo, sin cambiar:**
    - «Corregir correo», un enlace con la clase `button`, se ve en
      negrita, y «Reenviar invitación», hecho con `button_to`, no. Es la
      convención vigente de GL-15.
    - Aceptar y el enlace inválido, sin sesión, tienen el aspecto del
      inicio de sesión.
    - El correo usa la plantilla base de correo de Rails, sin estilos.
- **M445 (28/11/2026):** conformidad visual de Pablo sobre las 12 capturas
  de M444, a 1280 y 375 px.
  - **Lo que vio:** navegación y formularios claros, sin desbordes ni
    solapamientos en móvil, y acciones principales que se distinguen bien.
  - **Limitación aceptada:** el correo de invitación no tiene estilos
    propios, pero el texto y el enlace se entienden. Pablo la acepta y no
    la considera bloqueante.
  - **Tareas:** la 3.2 queda completa. Siguen pendientes la 4.1, la 4.2,
    la 4.3 y la 4.4, cada una con su autorización.
- **M446 a M453 (28 y 29/11/2026):** publicación de T1.2.
  - **M446:** el commit local se detuvo antes del stage, porque el plan,
    `prompts.md`, el ticket y el índice de GL-04 mezclaban T1.2 y T1.3.
  - **M447 (opción B):** commit local `d91cd05`, solo de T1.2, con
    versiones redactadas de esos cuatro documentos.
  - **M448 a M451:** auditoría de solo lectura, propuesta de amend, revisión
    del diff staged y amend con M447 y sus índices, que dejó el commit
    `5ff4380c51150e40126f7cceea0f2ff5db0efa7c`.
  - **M452:** push fast-forward con la cuenta `pablo-wpify`, y el CI
    [46270637774](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46270637774) en `success`, con 568 ejemplos y 0 fallas.
  - **M453:** registros y evidencia de la tarea 4.1.
  - **Pendiente:** 4.2 (archivo), y 4.3 y 4.4 (producción), cada uno con
    su autorización.
- **M454 (29/11/2026):** Pablo autorizó archivar el cambio en local.
  - **Archivo:** `openspec archive --yes` lo movió a
    `openspec/changes/archive/2026-11-29-gl-04-invitaciones-cuentas`.
  - **Specs principales:**
    - spec nueva `account-invitations`, con 14 requisitos;
    - deltas aplicados a `authentication`, `authorization`,
      `development-sample-data`, `people-browsing` y `user-accounts`.
  - **«Purpose»:** se reemplazó el provisorio de `account-invitations` y
    se actualizó el de `user-accounts`, que decía que las cuentas solo las
    crean procedimientos internos.
  - **Validación:** `openspec validate --all --strict`, 23 de 23.
  - **Tareas abiertas:** la 4.3 y la 4.4, de producción. El archivo no
    depende de ellas, y el plan y el ticket siguen su seguimiento.
  - **Pendiente de revisar:** el cambio de T1.3
    (`gl-04-administracion-personas-asignaciones`) todavía enlaza la ruta
    anterior de este cambio. No se modificó por estar fuera del alcance.
  - Sin commit ni push.
- **M455 a M457 (29/11/2026):** commit del archivo `4cad89382f3b5106b851e8b1d259a48019f98e9d`, solo de T1.2,
  publicado con push fast-forward con la cuenta `pablo-wpify`. CI [46278607769](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46278607769) en
  `success`: lint, scan_js, scan_ruby y test, con 568 ejemplos y 0 fallas.
  Siguen pendientes 4.3 y 4.4.
- **M458 a M461 (29 y 30/11/2026):** commit del registro de esa
  publicación, `d5e2f1d3b3b49b2a66f42b94e75df15299786dfe`, solo de T1.2 y
  armado con la opción B; publicado con push fast-forward con la cuenta
  `pablo-wpify`. CI [46327206154](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46327206154) en `success`: lint, scan_js, scan_ruby y
  test, con 568 ejemplos y 0 fallas. Siguen pendientes 4.3 y 4.4.
- **M462 a M476 (30/11/2026):**
  - **Registro de M458 a M461:** commit
    `98e271bebc3c515871af98af941ac92862bf7aa5`, solo de T1.2 y armado con
    la opción B, publicado con push fast-forward. El CI [46400665062](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46400665062) terminó
    en `failure` solo por scan_ruby: GHSA-pf93-24xc-xgxc, crítico, en
    `websocket-driver` 0.8.2, publicado en la base de avisos ese día. lint,
    scan_js y test pasaron, con 568 ejemplos y 0 fallas.
  - **Corrección, como cambio separado:** solo `Gemfile.lock`, con
    `websocket-driver` 0.8.2 → 0.9.1 y `websocket-extensions` 0.1.5 →
    0.2.0, el mínimo que exige la 0.9.1 (Pablo eligió 0.2.0 sobre la 0.3.0
    que propuso Bundler). Los checksums se verificaron contra rubygems.org.
  - **Local:** `bin/bundler-audit update` con la base de avisos en
    `c31890ba65ef0ee6d07c6606fba3ffe83a676cf3` (1414 avisos) y `bin/ci`
    en código 0: auditoría sin vulnerabilidades, Brakeman con 0
    advertencias y 568 ejemplos sin fallas.
  - **Remoto:** commit `68f0ac1b4a35bc71ea914480bbae851abae3e79d`,
    publicado con push fast-forward. CI [46404392451](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46404392451) en `success`: lint,
    scan_ruby, scan_js y test.
  - Siguen pendientes 4.3 y 4.4, bloqueadas por ADR-8 y por la revisión
    de los logs del proxy de Render.
- **M477 a M479 (30/11/2026):** commit del registro de M462 a M476,
  `83ec26bd15c70f0108478beccfac8ba7a04be467`, con padre `68f0ac1`, solo de
  T1.2 y armado con la opción B; publicado con push fast-forward con la
  cuenta `pablo-wpify`. CI [46412578112](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46412578112) en `success`: lint, scan_ruby,
  scan_js y test, con 568 ejemplos y 0 fallas. Siguen pendientes 4.3 y
  4.4, bloqueadas por ADR-8 y por la revisión de los logs del proxy de
  Render.
- **M480 a M484 (30/11/2026):** commit del registro de M477 a M479,
  `68f67166626e157256c6b706d81a54e6fcff6fd6`, con padre `83ec26b`, solo de
  T1.2 y armado con la opción B; publicado con push fast-forward con la
  cuenta `pablo-wpify` (M483). CI [46418350222](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46418350222) en `success`: lint,
  scan_ruby, scan_js y test, con 568 ejemplos y 0 fallas. M484 repitió el
  pedido de push y no se ejecutó, porque la rama ya estaba sincronizada.
  Siguen pendientes 4.3 y 4.4.
- **M485 a M490 (30/11/2026):** M485 pidió registrar el push de M483
  como M480 y se detuvo sin ediciones, porque rompía la numeración por
  posición; M486 registró M480 a M484. Commit del registro,
  `498f50c62212f2ece277bb368af8639918163759`, con padre `68f6716`, solo de
  T1.2 y armado con la opción B (M489); M488, con solo el mensaje de
  commit, no se ejecutó sin autorización explícita. Publicado con push
  fast-forward con la cuenta `pablo-wpify` (M490). CI [46488327322](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46488327322) en `success`: lint,
  scan_ruby, scan_js y test, con 568 ejemplos y 0 fallas. Siguen
  pendientes 4.3 y 4.4, bloqueadas por ADR-8 y por la revisión de los
  logs del proxy de Render.
- **M491 a M495 (30/11/2026):** registro de M485 a M490 (M491; M492
  repitió el pedido y no se rehízo). Commit
  `be1fad882b5e11f5af66aeed9f41b150e6576156`, con padre `498f50c`, solo de
  T1.2 y armado con la opción B (M493), publicado con push fast-forward con
  la cuenta `pablo-wpify` (M494). CI [46494435898](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46494435898): el intento 1 terminó en
  `failure` en test por `spec/system/account_invitations_spec.rb:47`
  («Node with given id does not belong to the document»), con un commit
  que solo cambia documentación. El intento 2 lo inició a las 19:25:53
  UTC el asistente de la conversación de acompañamiento (ChatGPT),
  mediante su integración de GitHub, con `pablo-wpify` como
  `triggering_actor`; no fue un comando de Claude Code. Terminó en
  `success`: lint, scan_ruby, scan_js y test, con 568 ejemplos y 0
  fallas. Después, con la opción 1 elegida (M495), Claude Code corrió
  `gh run rerun --failed`, que no lanzó otra ejecución porque el intento
  2 ya existía. Siguen pendientes 4.3 y 4.4, bloqueadas por ADR-8 y por
  la revisión de los logs del proxy de Render.
- **M496 a M502 (30/11/2026):** tres pedidos atribuían el intento 2 del
  CI 46494435898 a Claude Code o el `gh run rerun` al usuario, en contra
  de la transcripción y de la API de GitHub; se detuvieron sin ediciones
  (M496, M497 y M499). Candidato de M491 a M495 (M498), con la atribución
  al asistente de la conversación de acompañamiento (ChatGPT), mediante
  su integración de GitHub, elegida por Pablo (M500). Commit
  `e8b272eb12ab409ee15601d0fe34318653299496`, con padre `be1fad8`, solo de
  T1.2 y armado con la opción B (M501), publicado con push fast-forward
  con la cuenta `pablo-wpify` (M502). Antes del push, unas copias de
  referencia desactualizadas marcaron diferencias; se comprobó que eran
  la corrección de M500. CI [46532779595](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/46532779595) en `success` al primer
  intento: lint, scan_ruby, scan_js y test, con 568 ejemplos y 0 fallas.
  Siguen pendientes 4.3 y 4.4, bloqueadas por ADR-8 y por la revisión de
  los logs del proxy de Render.
