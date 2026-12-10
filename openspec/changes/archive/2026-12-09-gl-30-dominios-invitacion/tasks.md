# Tasks

## 0. Fase documental

- [x] 0.1 Ticket, propuesta, diseño, delta de `account-invitations` y estas tareas. Evidencia: 09/12/2026
- [x] 0.2 `openspec validate --all --strict` en verde. Evidencia: 09/12/2026, 28 de 28 con el cambio activo
- [x] 0.3 Decisión de Pablo sobre P-114, que ajusta P-67. Evidencia: 09/12/2026, conflicto señalado por el asistente antes de editar (después de M875) y aprobado por Pablo en M876
- [x] 0.4 Aprobación para implementar. Evidencia: 09/12/2026, M876, «Implementá el ajuste de dominios de invitación aprobado como GL-30»
- [x] 0.5 Sumar GL-30 al plan de la entrega final. Evidencia: 09/12/2026, `docs/plan-entrega-final.md`: nota del encabezado, fila 17 de la secuencia, «ID elegidos», P-67 y sección 5.15, punto 20 del próximo paso y autorizaciones

## 1. Pruebas primero

- [x] 1.1 Modelo: `auntap.com` y `gmail.com` permitidos al estar nombrados; `otro.test`, `mail.gmail.com` y `gmail.co` rechazados. Evidencia: `spec/models/invitation_domains_spec.rb`, 1 ejemplo
- [x] 1.2 Peticiones: invitar a `auntap.com` y a `gmail.com` crea la cuenta y envía el correo; `otro.test`, `mail.gmail.com` y `gmail.co` responden 422 sin cuenta ni correo. Evidencia: `spec/requests/account_invitations_spec.rb`, 5 ejemplos
- [x] 1.3 Correr 1.1 y 1.2. Evidencia: 09/12/2026, pasaron desde la primera corrida (48 de 48 en los dos archivos), porque protegen comportamiento existente; no hay código que cambiar

## 2. Implementación

- [x] 2.1 Sin cambios de código: la lista sigue en `GROWTH_LOG_INVITATION_DOMAINS` (P-114, D1)
- [x] 2.2 Valor previsto para producción en `docs/desarrollo.md`, pendiente de aplicar. Evidencia: `docs/desarrollo.md`, sección 13

## 3. Verificación

- [x] 3.1 `bin/bundler-audit update` y `bin/ci` en código 0. Evidencia: 09/12/2026, `bin/bundler-audit update` en código 0; `bin/ci` en código 0, con 827 ejemplos, 0 fallos, sin infracciones de estilo y Brakeman sin advertencias
- [x] 3.2 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente. Evidencia: diseño, «Registro»

## 4. Publicación y cierre (cada paso con su autorización)

- [x] 4.1 Commit, push y CI remoto, con enlace y SHA. Evidencia: 09/12/2026: commit `6ceefd770a1fdbb030aa9a6d0297c4353f7d9df7` («test(gl-30): validar dominios públicos en invitaciones», M877), sobre `59e7b3a`, con 13 rutas de GL-30 y solo su fila de `prompts.md`; push fast-forward `59e7b3a..6ceefd7` a `growth-log-publico/feature/entrega-final-pp`, sin force y sin `origin`, con `pablo-wpify`. CI [48388980124](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48388980124) en `success` al primer intento: `scan_ruby`, `scan_js`, `lint` y `test` en success, con 827 ejemplos y 0 fallos, según el resultado informado por Pablo (M879) y observado en M878
- [ ] 4.2 Aplicar `wpify.app,lidr.co,auntap.com,gmail.com` en `GROWTH_LOG_INVITATION_DOMAINS` de Render, conservando `wpify.app` y `lidr.co`, desplegar y comprobar (a cargo de Pablo). Diferida al despliegue final conjunto (M879). **Despliegue hecho:** según Pablo, el deploy final de Render llegó a `66247bc` desde `feature/entrega-final-pp`, que incluye GL-30 (fecha del deploy no verificada). No se verificó si la variable de producción está aplicada ni se registró la comprobación; por eso la tarea sigue abierta
- [x] 4.3 Archivo del cambio con el delta aplicado y `openspec validate --all --strict`. Evidencia: 09/12/2026, M879: antes del archivo, 28 de 28; archivado en `openspec/changes/archive/2026-12-09-gl-30-dominios-invitacion/`, con el delta aplicado a `account-invitations` (1 renombrado y 1 modificado); después del archivo, 27 de 27, sin `Purpose` provisorio ni ajustes editoriales
