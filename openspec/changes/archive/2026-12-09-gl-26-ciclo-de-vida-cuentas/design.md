# Design

> Publicado y archivado, no desplegado (09/12/2026). Conformidad visual de
> Pablo a 1280 px (M829); sin revisión en móvil. Publicado en `71f9876`,
> con el CI remoto en verde según Pablo (4.1); no desplegado en
> producción por decisión de Pablo (4.2) y archivado (4.3, M834). Fuente:
> `docs/tickets/GL-26-ciclo-de-vida-cuentas.md`.

## Context

I7 del Anexo G, limitado a T7.2, T7.3 y T7.4 (T7.1 es GL-18). Ya existían
el rechazo de la sesión de una cuenta desactivada (`authentication`), un
alcance de entradas que no depende del estado del autor (GL-19) y la regla
de que desactivar no termina asignaciones (`assignments`). Faltaban las
acciones para desactivar y para cambiar el rol, y la protección de la
última administradora. El Anexo G marcaba como bloqueante cómo se quita
el rol; el asistente reunió en una sola consulta los puntos que cambiaban
el alcance, y Pablo eligió las opciones recomendadas (P-98 a P-101).

## Decisions

### D1. Servicio con el bloqueo de administradoras (AM-4)

`AccountAdministration.deactivate` y `.change_role` abren una transacción,
toman `InitialAdministrator.acquire_lock!` (el bloqueo consultivo que ya
serializa la creación del primer administrador), releen la cuenta con
`FOR UPDATE` y recién entonces comprueban:
1. la cuenta activa (P-101); si ya estaba en el estado pedido, no cambia
   nada y no hay aviso (como terminar una asignación, P-60);
2. que no sea la última administradora activa (1.12);
3. que no sea la propia cuenta (P-100).

Con el bloqueo, dos administradoras que se quitan el rol o se desactivan
entre sí a la vez se serializan: la segunda ve una sola administradora
activa y se rechaza. Una invitada con rol de administradora no cuenta
como activa.

### D2. Desactivar (T7.2, AM-2, P-99)

Fija `deactivated_at` y borra las sesiones de la cuenta en la misma
transacción. La autenticación ya rechazaba una sesión de cuenta
desactivada; borrar las sesiones lo hace explícito. Entradas y
asignaciones no cambian. Sin reactivación.

### D3. Cambiar el rol (P-98)

Entre «Líder» y «Administradora», solo en cuentas activas ajenas. El
parámetro `rol` admite «administradora» o «lider»; otro valor responde
422.

### D4. Interfaz

En el listado de cuentas, cada cuenta activa ajena muestra «Hacer
administradora» o «Quitar rol de administradora» y «Desactivar cuenta»,
cada una con `data-turbo-confirm` que nombra la cuenta y la consecuencia,
como la baja de personas (GL-18). Los rechazos vuelven al listado con 422
y el motivo en el resumen de errores existente; los cambios, con un aviso.

### D5. Specs

`account-lifecycle` (nueva): acciones del listado, desactivación,
entradas de una cuenta desactivada, cambio de rol, última administradora
y cuenta con las dos funciones. El requisito «Cuentas en la vista de
administración» de `account-invitations` no cambia: no prohíbe otras
acciones, y sumarle las nuevas lo llevaba a más de 500 caracteres.

## Risks / Trade-offs

- Una desactivación por error no se deshace desde la interfaz (P-99).
- El bloqueo consultivo es global para los cambios de administradoras;
  con el volumen de la demo no hay contención.

## Open Questions

Ninguna. La conformidad visual está registrada a 1280 px (tarea 3.2,
M829); no hubo revisión en móvil.

## Registro

### Implementación (09/12/2026, local, sin commit)

- **Decisiones:** antes de editar, una sola consulta con cuatro preguntas:
  cómo se quita el rol (la decisión bloqueante), reactivar, la cuenta
  propia y qué cuentas se desactivan. Pablo eligió las opciones
  recomendadas (P-98 a P-101).
- **Pruebas primero:** `spec/requests/account_lifecycle_spec.rb` (11
  ejemplos: PT-5, pedido repetido, cuenta propia e invitada, líder sin
  permisos, PT-6, dar y quitar el rol, rechazos de rol, PT-9 con una sola
  administradora, invitada que no cuenta, acciones del listado y la prueba
  combinada de 1.21) y `spec/services/account_administration_concurrency_spec.rb`
  (3 ejemplos de PT-9 concurrente, sin transacción de prueba, con hilos
  que arrancan juntos). Antes de implementar fallaron 11 de 14 porque no
  existían el servicio ni las rutas; pasaban el 404 del líder, el pedido
  repetido y la prueba combinada de 1.21, que protegen comportamiento
  existente.
- **Desvíos en las pruebas:** «pedirlo otra vez» no seguía la primera
  redirección y veía su aviso; PT-5 compara estado y URL de la
  redirección en la sesión paralela.
- **Sistema:** `spec/system/account_lifecycle_spec.rb`, a 1280 y 375 px:
  confirmación con el nombre de la cuenta, cancelar sin cambios, dar el
  rol y desactivar, sin desplazamiento horizontal.
- **Cobertura:** las dos rutas nuevas en `route_protection_spec.rb` y
  `authorization_coverage_spec.rb`.
- **Verificación local:** 117 ejemplos afectados en verde (con las rutas,
  la autorización y las invitaciones); `bin/bundler-audit update` en
  código 0; `bin/ci` en código 0 a la primera, con 793 ejemplos, 0 fallos,
  sin infracciones y Brakeman sin advertencias; `openspec validate --all
  --strict` en 26 de 26.
- **Pendiente:** conformidad visual (3.2), commit, push y CI remoto (4.1),
  despliegue si Pablo lo decide (4.2) y archivo (4.3).

### Captura y conformidad visual (09/12/2026, tarea 3.2, M828 y M829)

- **Captura (M828):** una prueba de sistema fuera del repositorio, con
  Chrome sin interfaz y datos ficticios en la base de pruebas, guardó el
  listado de cuentas a 1280 × 757 px en `/home/pablo/Descargas/gl-26-cuentas.png`: la cuenta propia
  sin acciones, otra administradora con «Quitar rol de administradora» y
  «Desactivar cuenta», una invitada con su flujo de siempre y un líder con
  «Hacer administradora» y «Desactivar cuenta». La fila de la cuenta
  desactivada queda debajo del borde. La imagen no se copió al
  repositorio.
- **Conformidad (M829):** Pablo dio su conformidad visual a esa captura,
  a 1280 px.
- **Alcance:** solo escritorio a 1280 px; no hubo revisión en móvil. A 375
  px solo está la prueba de sistema automática (confirmación y sin
  desplazamiento horizontal).
- **Pendiente, cada paso con su autorización:** commit, push y CI remoto
  (4.1), despliegue si Pablo lo decide (4.2) y archivo (4.3).

### Publicación y cierre sin despliegue (09/12/2026, tareas 4.1 y 4.2, M830 a M834)

- **Commit y push (M830):** 19 rutas de GL-26, commit `71f9876`
  («feat(gl-26): desactivar cuentas y proteger la última administradora»),
  push `b1b2e6a..71f9876` en `growth-log-publico/feature/entrega-final-pp`,
  sin force, con la cuenta `pablo-wpify`.
- **CI remoto, según informó Pablo (M834):**
  [48280727127](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48280727127),
  en `success`: `scan_ruby`, `scan_js`, `lint` y `test` en success, con
  793 ejemplos y 0 fallos.
- **Decisión de Pablo (M834):** GL-26 no se despliega en esta entrega. La
  tarea 4.2 se cierra como decisión de alcance: está publicado y con el CI
  en verde, pero **no está desplegado en producción**.
- **Archivo (4.3, M834):** `openspec archive gl-26-ciclo-de-vida-cuentas
  -y` creó la spec `account-lifecycle` con 6 requisitos. Su Purpose quedó
  con el texto provisorio y la validación estricta lo rechazó; se escribió
  a partir de la propuesta, sin cambiar requisitos, y dio 26 de 26.
