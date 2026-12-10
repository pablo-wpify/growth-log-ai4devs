# Tasks

## 0. Fase documental

- [x] 0.1 Ticket, propuesta, diseño, la spec nueva `error-logging` y estas tareas. Evidencia: 09/12/2026
- [x] 0.2 `openspec validate --all --strict` en verde. Evidencia: 09/12/2026, 27 de 27 con el cambio activo
- [x] 0.3 Decisiones de Pablo sobre P-110 a P-113. Evidencia: 09/12/2026, análisis de I9 (M855) y plan del asistente (M859), aprobados por Pablo en M860
- [x] 0.4 Aprobación para implementar. Evidencia: 09/12/2026, M860, «Implementá el plan aprobado para I9 y GL-27»
- [x] 0.5 Sumar GL-29 al plan de la entrega final. Evidencia: 09/12/2026, `docs/plan-entrega-final.md`: nota del encabezado, fila 16 de la secuencia, I9 en «MVP diferido», «ID elegidos», sección 5.14, punto 19 del próximo paso y autorizaciones

## 1. Pruebas primero

- [x] 1.1 Peticiones: captura y revocación administrativa rechazadas por la base con texto ficticio, y un 404 que no cambia. Evidencia: `spec/requests/error_logging_spec.rb`, 3 ejemplos
- [x] 1.2 Ver fallar 1.1 por la razón esperada. Evidencia: 09/12/2026, los 2 ejemplos de rechazo fallaron sin el middleware porque el log no tenía el código de PostgreSQL, y con las aserciones reordenadas, porque el log contenía el texto ficticio; el del 404 pasó, porque protege comportamiento existente

## 2. Implementación

- [x] 2.1 Middleware de redacción y su carga. Evidencia: `lib/database_error_redaction.rb` y `config/application.rb`

## 3. Verificación

- [x] 3.1 `bin/bundler-audit update` y `bin/ci` en código 0. Evidencia: 09/12/2026, `bin/bundler-audit update` en código 0; `bin/ci` en código 0, con 821 ejemplos, 0 fallos, sin infracciones de estilo y Brakeman sin advertencias
- [x] 3.2 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente, y la evidencia de T9.3 en el ticket. Evidencia: diseño, «Registro», y ticket, «Evidencia de T9.3»

## 4. Publicación y cierre (cada paso con su autorización)

- [x] 4.1 Commit, push y CI remoto, con enlace y SHA. Evidencia: 09/12/2026: commit `4ecc443c2555103f5ec385d59438c3f66f7e6af4` («feat(gl-29): registrar errores de base sin contenido y documentar la restauración probada», M861), sobre `643b6a1`, con 17 rutas de GL-29 y solo su fila de `prompts.md`; push fast-forward `643b6a1..4ecc443` a `growth-log-publico/feature/entrega-final-pp`, sin force y sin `origin`, con `pablo-wpify`. CI [48369969807](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369969807) en `success` al primer intento: `scan_ruby`, `scan_js`, `lint` y `test` en success, con 821 ejemplos y 0 fallos, según el resultado informado por Pablo (M865) y observado en M864
- [ ] 4.2 Despliegue en Render y comprobación. Diferida: el 09/12/2026 (M866) Pablo decidió desplegar GL-29 junto con el resto en el despliegue final conjunto. **Despliegue hecho:** según Pablo, el deploy final de Render llegó a `66247bc` desde `feature/entrega-final-pp`, que incluye GL-29 (fecha del deploy no verificada). La comprobación en Render no está registrada; por eso la tarea sigue abierta
- [x] 4.3 Archivo del cambio con la spec aplicada y `openspec validate --all --strict`. Evidencia: 09/12/2026, M866: antes del archivo, 27 de 27; archivado en `openspec/changes/archive/2026-12-09-gl-29-respaldo-y-errores/`, con la spec nueva `error-logging` (2 agregados); después del archivo, 26 de 27 por el `Purpose` provisorio de la spec nueva, y 27 de 27 con el `Purpose` escrito, sin cambiar requisitos
