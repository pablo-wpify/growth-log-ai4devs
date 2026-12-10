# GL-26. Ciclo de vida de cuentas (I7: T7.2, T7.3 y T7.4)

> Ticket de la entrega final de Growth Log. GL-26 es el siguiente ID libre
> después de GL-25: no aparece en el repositorio, los cambios de OpenSpec,
> las ramas ni el historial. Cambio de OpenSpec:
> [`gl-26-ciclo-de-vida-cuentas`](../../openspec/changes/archive/2026-12-09-gl-26-ciclo-de-vida-cuentas/proposal.md),
> archivado (M834).
> **Estado (09/12/2026): publicado en `71f9876`, con el CI remoto en verde
> según Pablo ([48280727127](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48280727127), 793 ejemplos y 0
> fallos; tarea 4.1), y archivado. Desplegado después en `66247bc`,
> según Pablo.**
> Pedido por Pablo («Implementemos I7 del Anexo G: únicamente T7.2, T7.3 y
> T7.4»), con documentación SDD e implementación en el mismo paso. P-98 a
> P-101 son respuestas de Pablo a una sola consulta del asistente.
> Conformidad visual de Pablo a 1280 px sobre la captura del listado de
> cuentas (M829); sin revisión en móvil. Pablo había decidido no
> desplegarlo en esta entrega (M834); **después, según Pablo, el deploy
> final de Render llegó a `66247bc`, que lo incluye** (fecha del deploy no
> verificada). La comprobación en Render no está registrada. El cambio
> está archivado. T7.1 ya estaba cubierta por GL-18.

## Problema

La administración no puede desactivar cuentas ni cambiar el rol de una
cuenta: el rol solo se fija al invitar. Sin eso no se cumplen 1.11 ni 1.12,
y nada garantiza que siempre quede una administradora activa.

## Fuente

- **Anexo G, I7:** «el administrador da de baja y reactiva personas y
  desactiva cuentas. Las sesiones abiertas dejan de valer y siempre queda
  un administrador activo». Decisión que lo bloqueaba: cómo se otorga o se
  quita el rol de administrador (1.12 lo menciona, ningún criterio lo
  define); la resolvió Pablo con P-98.
- **T7.2:** desactivar cuentas e invalidar sus sesiones; criterios 1.11 y
  5.11; depende de E2 y T4.6; aceptación: pasan PT-5 y PT-6.
- **T7.3:** proteger al último administrador; criterio 1.12; depende de
  T7.2; aceptación: pasa PT-9, incluida la prueba concurrente.
- **T7.4:** cuenta con las dos funciones; criterio 1.21; depende de T7.2 y
  T6.1; aceptación: un test combinado de la vista de administración y de
  las vistas del líder.
- **Anexo C:** AM-2 (la desactivación impide nuevos inicios de sesión,
  invalida las sesiones y no cambia entradas ni autoría) y AM-4 (último
  administrador, con una transacción que bloquee las cuentas
  administradoras activas).

## Ya cubierto antes de GL-26

- Una sesión de una cuenta desactivada se rechaza y se elimina en la
  siguiente petición (spec `authentication`).
- El alcance de entradas no depende del estado del autor: el destinatario
  de una compartición vigente sigue leyéndola (5.11) y nadie lee las
  privadas de otro (GL-19, PP-8).
- Desactivar no termina asignaciones (spec `assignments`), y una cuenta
  desactivada no aparece entre los otros líderes (GL-23) ni recibe
  asignaciones nuevas (GL-04).

## Decisiones de Pablo (09/12/2026, respuestas a la consulta del asistente)

- **P-98. Rol.** Se cambia en la cuenta activa, desde el listado de
  cuentas, entre «Líder» y «Administradora», con confirmación. La última
  administradora activa no puede perderlo.
- **P-99. Solo desactivar.** Sin reactivar cuentas en este incremento.
- **P-100. No sobre la propia cuenta.** Ninguna administradora desactiva
  su cuenta ni se quita el rol; lo hace otra.
- **P-101. Solo cuentas activas.** Las invitadas siguen con su flujo
  (reenviar, corregir el correo), sin desactivar ni cambiar el rol.

## Alcance

- Acciones «Desactivar» y cambio de rol en el listado de cuentas.
- Servicio que aplica los cambios con el bloqueo de administradoras y
  elimina las sesiones de la cuenta desactivada.
- Pruebas de PT-5, PT-6, PT-9 (también concurrente) y la prueba combinada
  de 1.21.
- Spec nueva `account-lifecycle`.

## Exclusiones

- T7.1 (GL-18), I8 e I9.
- Reactivar cuentas (P-99) y desactivar invitadas (P-101).

## Criterios de aceptación

- **CA1.** Una cuenta desactivada no inicia sesión, su sesión abierta se
  rechaza en la siguiente petición y sus entradas conservan la autoría
  (PT-5).
- **CA2.** El destinatario sigue viendo la compartida del autor
  desactivado con su autoría; nadie ve sus privadas; al terminar la
  asignación del destinatario deja de verla (PT-6).
- **CA3.** La última administradora activa no se desactiva ni pierde el
  rol, tampoco con operaciones simultáneas (PT-9).
- **CA4.** Una administradora asignada ve como líder solo lo suyo y en la
  administración gestiona todo sin ver entradas (1.21).
- **CA5.** `bin/ci` en código 0 y `openspec validate --all --strict` en
  verde.
