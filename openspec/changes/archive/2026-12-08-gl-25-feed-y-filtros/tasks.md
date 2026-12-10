# Tasks

## 0. Fase documental

- [x] 0.1 Ticket, propuesta, diseño, deltas de `feedback-feed`, `people-browsing` y `visual-language` y estas tareas. Evidencia: 08/12/2026
- [x] 0.2 `openspec validate --all --strict` en verde. Evidencia: 08/12/2026, 25 de 25 con el cambio activo
- [x] 0.3 Decisiones de Pablo sobre P-95 a P-97. Evidencia: 08/12/2026, respuestas de Pablo a una sola consulta del asistente durante el pedido de I6 (filtros solo por estado, señal y dimensión; filtros de la ficha solo sobre la cronología; 20 por página)
- [x] 0.4 Aprobación para implementar. Evidencia: 08/12/2026, pedido de Pablo «Implementemos I6 del Anexo G: T6.1 (feed) y T6.2 (filtros)», con implementación en el mismo paso
- [x] 0.5 Sumar GL-25 al plan de la entrega final. Evidencia: 08/12/2026, `docs/plan-entrega-final.md`: fila 13 de la secuencia, I6 en «MVP diferido», sección 5.11, punto 16 del próximo paso e «ID elegidos»

## 1. Pruebas primero

- [x] 1.1 Peticiones del feed. Evidencia: `spec/requests/feed_spec.rb`, 16 ejemplos
- [x] 1.2 Sistema: feed sin recargar y filtros de la ficha. Evidencia: `spec/system/feed_and_filters_spec.rb`, 2 ejemplos
- [x] 1.3 Cobertura de rutas y autorización con `/feedback`. Evidencia: `spec/requests/route_protection_spec.rb` y `spec/requests/authorization_coverage_spec.rb`
- [x] 1.4 Ver fallar 1.1 y 1.2 por la razón esperada. Evidencia: 08/12/2026, 18 de 18 fallaron porque la ruta no existía

## 2. Implementación

- [x] 2.1 Ruta, política y controlador del feed. Evidencia: `config/routes.rb`, `app/policies/feedback_entry_policy.rb` y `app/controllers/feed_controller.rb`
- [x] 2.2 Vista del feed, envío automático de filtros y destino «Feedback». Evidencia: `app/views/feed/index.html.erb`, `app/javascript/controllers/auto_submit_controller.js` y `app/views/layouts/application.html.erb`
- [x] 2.3 Filtros de la cronología de la ficha. Evidencia: `app/views/people/show.html.erb` y `app/javascript/controllers/timeline_filter_controller.js`
- [x] 2.4 Estilos de filtros, filas, paginación y cabecera angosta. Evidencia: `app/assets/stylesheets/application.css`

## 3. Verificación

- [x] 3.1 `bin/bundler-audit update` y `bin/ci` en código 0. Evidencia: 08/12/2026, `bin/bundler-audit update` en código 0; la primera corrida de `bin/ci` terminó en código 1 por 6 pruebas existentes (cabecera sin «Feedback», cabecera angosta y recorrido con Tab), ajustadas o resueltas como registra el diseño; la corrida final terminó en código 0 con 773 ejemplos, 0 fallos, sin infracciones de estilo y Brakeman sin advertencias. Una corrida intermedia de las pruebas de sistema falló en `spec/system/account_invitations_spec.rb[1:1]`, la prueba intermitente ya registrada en GL-22, que pasó 3 de 3 veces aislada
- [x] 3.2 Conformidad visual de Pablo. Evidencia: 08/12/2026, M819, sobre las capturas reales de Chrome sin interfaz a 1280 px, guardadas fuera del repositorio: el feed (`/home/pablo/Descargas/gl-25-feed.png`) y la ficha con los filtros de la cronología (`/home/pablo/Descargas/gl-25-ficha-filtros.png`). Alcance: solo escritorio a 1280 px; no se revisó en móvil ni se dio conformidad a 375 px
- [x] 3.3 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente. Evidencia: diseño, «Registro»

## 4. Publicación y cierre (cada paso con su autorización)

- [x] 4.1 Commit, push y CI remoto, con enlace y SHA. Evidencia: 09/12/2026: commit `5adb46ff15bf90a352244b528660eeae9bbcb824` («feat(gl-25): agregar feed y filtros de feedback», M820), publicado con push fast-forward de `e7f8e73` a `5adb46f` en `growth-log-publico/feature/entrega-final-pp` con la cuenta `pablo-wpify` (M821). Según informó Pablo (M823), el CI [48213696649](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48213696649) terminó en `success`: `scan_ruby`, `scan_js`, `lint` y `test` en success, con 773 ejemplos y 0 fallos
- [ ] 4.2 Despliegue en Render y comprobación, si Pablo lo decide. Se había cerrado para esta entrega como decisión de alcance, sin despliegue: el 09/12/2026 (M823) Pablo decidió no desplegar GL-25 ahora; el despliegue puede reconsiderarse después. GL-25 está publicado en `5adb46f` y con el CI remoto en verde, y en ese momento **no estaba en producción**. **Actualización:** según Pablo, el deploy final de Render llegó después a `66247bc` desde `feature/entrega-final-pp`, que incluye GL-25 (fecha del deploy no verificada). La comprobación de la funcionalidad en Render no está registrada; por eso la tarea se reabre
- [x] 4.3 Archivo del cambio con los deltas aplicados y `openspec validate --all --strict`. Evidencia: 09/12/2026, M823: `openspec validate --all --strict` dio 25 de 25 con el cambio activo (todos los requisitos por debajo de 500 caracteres). `openspec archive gl-25-feed-y-filtros -y` movió el cambio a `openspec/changes/archive/2026-12-08-gl-25-feed-y-filtros/` y aplicó 7 requisitos agregados y 3 modificados: la spec nueva `openspec/specs/feedback-feed/spec.md` (6 agregados), `openspec/specs/people-browsing/spec.md` (1 agregado y 2 modificados) y `openspec/specs/visual-language/spec.md` (1 modificado). La validación estricta dio entonces 24 de 25, porque el Purpose de `feedback-feed` era el texto provisorio del archivo; se escribió un Purpose con lo que define la propuesta, sin cambiar requisitos, y dio 25 de 25 (25 specs y ningún cambio activo). Sin commit ni push en ese paso
