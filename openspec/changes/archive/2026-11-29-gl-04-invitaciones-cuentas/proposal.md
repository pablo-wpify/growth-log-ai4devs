# Proposal

> **Borrador documental (M431, actualizado en M432 a M436 y en M440).**
> Pablo decidió P-64 a P-73 (`docs/plan-entrega-final.md`, sección 5.6).
> En M440 se sumaron dos dependencias de decisiones de T1.3: la
> atribución de cada invitación y el enlace «Administración». Implementado
> en local en M442, publicado en `5ff4380` (M452) y archivado el
> 29/11/2026 (M454), sin despliegue (diseño, «Registro»). Es la tarea T1.2
> del Anexo G dentro de GL-04; T1.3 tiene su propio cambio,
> `gl-04-administracion-personas-asignaciones`.

## Why

Hoy las cuentas solo las crean procedimientos internos: la cuenta
administradora inicial (GL-02), los datos ficticios (GL-08) y la demo
(GL-10). La spec `user-accounts` lo dice: «nunca un registro público».

Una asignación de T1.3 vincula una persona con una **cuenta** líder. Sin una
forma de dar de alta cuentas, la administración de T1.3 solo puede asignar
cuentas que ya existen.

AM-5, aprobada en la entrega 1, define el acceso inicial:

- la administradora invita con un enlace de un solo uso y con vencimiento;
- la cuenta establece su propia contraseña;
- no hay contraseñas fijas ni se envían.

Los criterios 1.1 a 1.3 y los casos PT-7 y PT-8 lo hacen verificable, y el
Anexo G lo pone en T1.2.

Fuente: `docs/tickets/GL-04-administracion-personas-asignaciones.md`,
sección «T1.2».

## What Changes

1. **Invitar (P-64 y P-65, decididas).** Desde la vista de administración,
   una administradora indica nombre, correo y rol, «Líder» o
   «Administradora»:
   - la cuenta se crea en estado **invitada**, sin contraseña, **antes** de
     enviar el enlace;
   - no hay autorregistro ni cuentas de personas acompañadas.
2. **Confirmar y corregir (P-68, decidida).**
   - Antes de enviar se confirma el nombre, el rol y el correo normalizado.
   - El correo de una cuenta invitada se puede corregir: el enlace anterior
     deja de servir y se emite uno nuevo.
   - Un correo que ya tiene cuenta no crea otra.
3. **Dominios (P-67, decidida).**
   - Solo se invitan correos de dominios corporativos incluidos en la
     configuración de la instalación.
   - Sin dominios configurados, no se envían invitaciones.
   - No se exige Google Workspace.
   - Retirar un dominio revoca para siempre sus invitaciones pendientes,
     que no reviven si el dominio vuelve (M434).
   - La base recuerda los períodos de cada dominio y se reconcilia antes
     de cada operación. Un retiro que la aplicación nunca vio depende de un
     paso operativo, documentado en el diseño.
   - **Estados de la configuración (M436):**
     - una lista válida opera normalmente;
     - el valor único `ninguno` retira todos los dominios a propósito y
       revoca todo para siempre;
     - una configuración ausente, vacía o inválida bloquea las operaciones
       sin revocar nada.
     - Quitar por error un dominio de una lista válida también lo revoca.
4. **Token (P-66, decidida).**
   - La base guarda solo el resumen del token.
   - El enlace vence a las 72 horas y deja de servir al usarse, al
     reenviarse o al corregir el correo.
5. **Aceptar (P-68 y P-69, decididas).**
   - Sin sesión, quien abre el enlace ve su nombre y su correo y establece
     su contraseña.
   - Después vuelve al inicio de sesión, sin una sesión iniciada.
   - Si hay una sesión de otra cuenta, se le pide cerrarla.
6. **Enlace inválido (P-70, decidida en M433).**
   - Un enlace inexistente, usado, vencido o reemplazado responde con el
     mismo 404 y el mismo mensaje, igual que uno de un dominio que dejó de
     estar permitido.
   - Se mantienen el límite por IP, el token en la consulta filtrada,
     `no-referrer` y `no-store`.
   - Los logs del proxy de Render se revisan antes del despliegue.
7. **Correo y publicación (P-71, decidida).**
   - Action Mailer, con el correo capturado en desarrollo y en pruebas.
   - T1.2 no se despliega en producción hasta que ADR-8 esté resuelta y el
     envío esté configurado y verificado.
   - Tampoco hasta revisar los logs del proxy de Render (P-70).
8. **Rutas (P-72, decidida en M433).** Las de M431 más las de corregir el
   correo, revisadas sin conflictos.
9. **Relación con T1.3 (P-73, decidida).**
   - Solo se asignan cuentas que aceptaron su invitación.
   - T1.2 se implementa antes que T1.3.
   - **Dependencias de T1.3 (M440):**
     - cada invitación registra la administradora que la emitió, al
       invitar, reenviar o corregir, y no se borra, para la regla de P-58
       de T1.3: quien invitó una cuenta no la asigna;
     - el enlace «Administración» de la cabecera, solo para
       administradoras, lleva a «Cuentas» (P-56 de T1.3).

**Fuera:**

- cuentas de las personas acompañadas y su vínculo con la ficha
  (`propuesta-mvp.md`, actores, y D4: abierta y fuera del MVP);
- inicio de sesión con Google u otro proveedor externo (ADR-2 abierta);
- recuperación de contraseña;
- cambiar el rol de una cuenta existente y proteger al último administrador
  (I7, AM-4);
- desactivar o reactivar cuentas (I7);
- editar cuentas activas;
- el resto de T1.3.

## Capabilities

### New Capabilities

- `account-invitations`:
  - invitar cuentas con rol, con confirmación previa y con dominios
    permitidos;
  - el ciclo de vida de la invitación y la corrección del correo;
  - la atribución de cada invitación a quien la emitió;
  - aceptarla estableciendo la contraseña;
  - el correo de invitación;
  - que una cuenta invitada no se puede asignar.

### Modified Capabilities

- `user-accounts`:
  - «Estado activo de la cuenta»: una cuenta invitada no está activa;
  - «Sin registro público»: las cuentas se crean por procedimientos
    internos o por invitación, y aceptar solo establece la contraseña.
- `authentication`:
  - «Fallo de inicio de sesión sin revelar la causa»: incluye la cuenta
    invitada;
  - «Rutas del producto protegidas por defecto»: la aceptación de una
    invitación pasa a ser una excepción declarada.
- `authorization`: «Excepciones declaradas por acción» incluye las dos
  acciones de aceptación.
- `development-sample-data` (M443): requisito nuevo «Cuenta desactivada
  creada en su ciclo». La cuenta desactivada del conjunto recibe su
  asignación mientras está activa (P-73).
- `people-browsing` (M440):
  - «Navegación con sesión»: el enlace «Administración», solo para
    administradoras, lleva a «Cuentas»;
  - «Solo lectura y sin funciones inexistentes»: la administración deja de
    figurar como función inexistente.

## Impact

- **Base de datos (P-65 y M434):** `users.password_digest` pasa a admitir
  nulos, y se agregan las tablas `invitations` e
  `invitation_domain_periods`. Es la primera
  migración de GL-04. T1.3 suma después `assignments.assigned_by_id`
  (P-58 de T1.3, M440).
- **Código previsto:**
  - modelos `User` e `Invitation`;
  - `InvitationMailer`;
  - un controlador público de aceptación y `Administration::AccountsController`;
  - la validación de líder activo al crear una `Assignment`;
  - el alcance `User.active`, el inicio de sesión, la lista de excepciones
    y `route_protection_spec.rb`.
- **T1.3:** se implementa después de T1.2 (P-73).
  - Su selector de líderes usa la definición de cuenta activa de T1.2 y no
    ofrece cuentas invitadas.
  - `AdministrationPolicy` la crea T1.2.
  - Su alcance no cambia.
- **Configuración externa:**
  - la lista de dominios permitidos;
  - para producción, el proveedor de correo de ADR-8, el remitente y el
    dominio de los enlaces.
- **Sin cambios:** la lectura de feedback, `PersonPolicy`,
  `FeedbackEntryPolicy` y las personas acompañadas.
