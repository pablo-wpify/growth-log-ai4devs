# Tasks

## 0. Fase documental

- [x] 0.1 Ticket, propuesta, diseño, deltas de `entry-sharing`, `authorization` y `people-administration` y estas tareas. Evidencia: 09/12/2026
- [x] 0.2 `openspec validate --all --strict` en verde. Evidencia: 09/12/2026, 27 de 27 con el cambio activo
- [x] 0.3 Decisiones de Pablo sobre P-102 a P-109, incluida la decisión bloqueante del Anexo G sobre los metadatos. Evidencia: 09/12/2026, análisis previo del asistente (M847) aprobado por Pablo en M849
- [x] 0.4 Aprobación para implementar. Evidencia: 09/12/2026, M849, «Implementemos I8 / T8.1 como GL-28», con implementación en el mismo paso
- [x] 0.5 Sumar GL-28 al plan de la entrega final. Evidencia: 09/12/2026, `docs/plan-entrega-final.md`: nota del encabezado, fila 15 de la secuencia, I8 en «MVP diferido», «ID elegidos», sección 5.13, punto 18 del próximo paso y autorizaciones

## 1. Pruebas primero

- [x] 1.1 Modelo: motivo obligatorio, registro, sin sobrescribir, vigentes y restricción de la base. Evidencia: `spec/models/feedback_entry_share_spec.rb`, 8 ejemplos nuevos
- [x] 1.2 Peticiones: consulta, paginación, PT-10, motivo vacío, revocada antes, 404 de líderes, sin consultas a `feedback_entries` y PT-1 con el feed. Evidencia: `spec/requests/share_administration_spec.rb`, 10 ejemplos
- [x] 1.3 Cobertura: rutas en `authorization_coverage_spec.rb` y `route_protection_spec.rb`, navegación interna en `navigation_spec.rb` y motivo filtrado en `parameter_filtering_spec.rb`
- [x] 1.4 Sistema a 1280 y 375 px, con la confirmación. Evidencia: `spec/system/share_administration_spec.rb`, 2 ejemplos
- [x] 1.5 Ver fallar 1.1 a 1.4 por la razón esperada. Evidencia: 09/12/2026, 22 de 114 fallaron porque no existían las rutas, el método ni la columna; PT-1 y los 404 de líderes pasaron, porque protegen comportamiento existente

## 2. Implementación

- [x] 2.1 Migración con el motivo y su restricción. Evidencia: `db/migrate/20261209120000_add_revocation_reason_to_feedback_entry_shares.rb` y `db/schema.rb`
- [x] 2.2 Modelo: `open_for_administration` y `revoke_by_administration`. Evidencia: `app/models/feedback_entry_share.rb`
- [x] 2.3 Rutas, controlador, alcance de administración y filtro de logs. Evidencia: `config/routes.rb`, `app/controllers/administration/shares_controller.rb`, `app/controllers/administration/base_controller.rb` y `config/initializers/filter_parameter_logging.rb`
- [x] 2.4 Vista, navegación interna, fecha y hora y estilos. Evidencia: `app/views/administration/shares/index.html.erb`, `app/views/administration/_section_nav.html.erb`, `app/helpers/administration_helper.rb` y `app/assets/stylesheets/application.css`

## 3. Verificación

- [x] 3.1 `bin/bundler-audit update` y `bin/ci` en código 0. Evidencia: 09/12/2026, `bin/bundler-audit update` en código 0; `bin/ci` en código 0, con 818 ejemplos, 0 fallos, sin infracciones de estilo y Brakeman sin advertencias; la prueba de sistema nueva, 5 de 5 corridas en verde
- [x] 3.2 Conformidad visual de Pablo. Evidencia: 09/12/2026, M850, revisión visual de Pablo de las tres capturas reales de Chrome sin interfaz, con datos ficticios, compartidas en la conversación y guardadas fuera del repositorio: escritorio a 1280 px (`/home/pablo/Descargas/gl-28-comparticiones-1280.png`), móvil a 375 px (`gl-28-comparticiones-375.png`) y el estado de motivo vacío a 375 px (`gl-28-comparticiones-375-error.png`). No se revisaron otros tamaños ni el motivo vacío a 1280 px
- [x] 3.3 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente. Evidencia: diseño, «Registro»

## 4. Publicación y cierre (cada paso con su autorización)

- [x] 4.1 Commit, push y CI remoto, con enlace y SHA. Evidencia: 09/12/2026: commit `a6cb8579e129fcc8ece2ff6cb9cd65b7171526e3` («feat(gl-28): revocar comparticiones desde la administración», M851), sobre `65d59e5`, con 31 archivos de GL-28 y solo su fila de `prompts.md`; push fast-forward `65d59e5..a6cb857` a `growth-log-publico/feature/entrega-final-pp`, sin force y sin `origin`, con `pablo-wpify`. CI [48298996951](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48298996951) en `success` al primer intento: `scan_ruby`, `scan_js` y `lint` en success, y `test` con 818 ejemplos y 0 fallos, según el resultado informado por Pablo (M854) y observado en M853
- [ ] 4.2 Despliegue en Render y comprobación. Diferida: el 09/12/2026 (M854) Pablo decidió desplegar GL-28 junto con el resto en el despliegue final conjunto. **Despliegue hecho:** según Pablo, el deploy final de Render llegó a `66247bc` desde `feature/entrega-final-pp`, que incluye GL-28 (fecha del deploy no verificada). La comprobación en Render no está registrada; por eso la tarea sigue abierta
- [x] 4.3 Archivo del cambio con los deltas aplicados y `openspec validate --all --strict`. Evidencia: 09/12/2026, M854: antes del archivo, 27 de 27; archivado en `openspec/changes/archive/2026-12-09-gl-28-revocacion-administrativa/`; con los deltas aplicados a `authorization` (1 modificado), `entry-sharing` (2 agregados) y `people-administration` (1 modificado); después del archivo, 26 de 26, sin ajustes editoriales
