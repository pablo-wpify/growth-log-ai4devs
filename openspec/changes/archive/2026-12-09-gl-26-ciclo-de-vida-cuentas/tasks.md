# Tasks

## 0. Fase documental

- [x] 0.1 Ticket, propuesta, diseño, delta de `account-lifecycle` y estas tareas. Evidencia: 09/12/2026
- [x] 0.2 `openspec validate --all --strict` en verde. Evidencia: 09/12/2026, 26 de 26 con el cambio activo
- [x] 0.3 Decisiones de Pablo sobre P-98 a P-101, incluida la decisión bloqueante del Anexo G sobre el rol. Evidencia: 09/12/2026, respuestas de Pablo a una sola consulta del asistente durante el pedido de I7
- [x] 0.4 Aprobación para implementar. Evidencia: 09/12/2026, pedido de Pablo «Implementemos I7 del Anexo G: únicamente T7.2, T7.3 y T7.4», con implementación en el mismo paso
- [x] 0.5 Sumar GL-26 al plan de la entrega final. Evidencia: 09/12/2026, `docs/plan-entrega-final.md`: fila 14 de la secuencia, I7 en «MVP diferido», sección 5.12, punto 17 del próximo paso e «ID elegidos»

## 1. Pruebas primero

- [x] 1.1 Peticiones: PT-5, PT-6, PT-9, rol, acciones del listado y 1.21. Evidencia: `spec/requests/account_lifecycle_spec.rb`, 11 ejemplos
- [x] 1.2 PT-9 concurrente. Evidencia: `spec/services/account_administration_concurrency_spec.rb`, 3 ejemplos
- [x] 1.3 Ver fallar 1.1 y 1.2 por la razón esperada. Evidencia: 09/12/2026, 11 de 14 fallaron porque no existían el servicio ni las rutas; los otros 3 protegen comportamiento existente
- [x] 1.4 Sistema y cobertura de rutas. Evidencia: `spec/system/account_lifecycle_spec.rb` (2 ejemplos), `spec/requests/route_protection_spec.rb` y `spec/requests/authorization_coverage_spec.rb`

## 2. Implementación

- [x] 2.1 Servicio con el bloqueo de administradoras. Evidencia: `app/services/account_administration.rb`
- [x] 2.2 Rutas y acciones. Evidencia: `config/routes.rb` y `app/controllers/administration/accounts_controller.rb`
- [x] 2.3 Acciones con confirmación en el listado. Evidencia: `app/views/administration/accounts/index.html.erb`

## 3. Verificación

- [x] 3.1 `bin/bundler-audit update` y `bin/ci` en código 0. Evidencia: 09/12/2026, `bin/bundler-audit update` en código 0; `bin/ci` en código 0 a la primera, con 793 ejemplos, 0 fallos, sin infracciones de estilo y Brakeman sin advertencias
- [x] 3.2 Conformidad visual de Pablo. Evidencia: 09/12/2026, M829, sobre la captura real de Chrome sin interfaz a 1280 px del listado de cuentas, guardada en `/home/pablo/Descargas/gl-26-cuentas.png`, fuera del repositorio. Alcance: solo escritorio a 1280 px; no hubo revisión en móvil
- [x] 3.3 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente. Evidencia: diseño, «Registro»

## 4. Publicación y cierre (cada paso con su autorización)

- [x] 4.1 Commit, push y CI remoto, con enlace y SHA. Evidencia: 09/12/2026: commit `71f9876a8f0de10462322119473cf88b7131a769` («feat(gl-26): desactivar cuentas y proteger la última administradora», M830), publicado con push fast-forward de `b1b2e6a` a `71f9876` en `growth-log-publico/feature/entrega-final-pp` con la cuenta `pablo-wpify`. Según informó Pablo (M834), el CI [48280727127](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48280727127) terminó en `success`: `scan_ruby`, `scan_js`, `lint` y `test` en success, con 793 ejemplos y 0 fallos
- [ ] 4.2 Despliegue en Render y comprobación, si Pablo lo decide. Se había cerrado como decisión de alcance, sin despliegue: el 09/12/2026 (M834) Pablo decidió no desplegar GL-26 en esta entrega. Está publicado en `71f9876` y con el CI remoto en verde, y en ese momento **no estaba desplegado en producción**. **Actualización:** según Pablo, el deploy final de Render llegó después a `66247bc` desde `feature/entrega-final-pp`, que incluye GL-26 (fecha del deploy no verificada). La comprobación de la funcionalidad en Render no está registrada; por eso la tarea se reabre
- [x] 4.3 Archivo del cambio con los deltas aplicados y `openspec validate --all --strict`. Evidencia: 09/12/2026, M834: antes del archivo, `openspec validate --all --strict` dio 26 de 26 (todos los requisitos por debajo de 500 caracteres). `openspec archive gl-26-ciclo-de-vida-cuentas -y` movió el cambio a `openspec/changes/archive/2026-12-09-gl-26-ciclo-de-vida-cuentas/` y creó `openspec/specs/account-lifecycle/spec.md` con 6 requisitos. La validación estricta dio entonces 25 de 26, porque el Purpose de la spec nueva era el texto provisorio del archivo; se escribió un Purpose con lo que define la propuesta, sin cambiar requisitos, y dio 26 de 26 (26 specs y ningún cambio activo)
