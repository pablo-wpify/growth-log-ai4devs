# Tasks

## 0. Fase documental

- [x] 0.1 Ticket, propuesta, diseño, deltas de `people-browsing` y `feedback-capture` y estas tareas. Evidencia: 08/12/2026
- [x] 0.2 `openspec validate --all --strict` en verde. Evidencia: 08/12/2026, 25 de 25 con el cambio activo
- [x] 0.3 Decisiones de Pablo sobre P-92 a P-94. Evidencia: 08/12/2026, respuestas de Pablo a las preguntas del asistente durante M797 (ubicación en «Personas», solo asignación terminada y contexto recortado)
- [x] 0.4 Aprobación para implementar. Evidencia: 08/12/2026, M797, «Implementemos I5 / T5.1 del Anexo G», con implementación en el mismo paso
- [x] 0.5 Sumar GL-24 al plan de la entrega final. Evidencia: 08/12/2026, `docs/plan-entrega-final.md`: fila 12 de la secuencia, I5 en «MVP diferido», sección 5.10, punto 15 del próximo paso e «ID elegidos»

## 1. Pruebas primero

- [x] 1.1 Peticiones de «Personas» y recorrido PT-11. Evidencia: `spec/requests/people_unassigned_entries_spec.rb`, 7 ejemplos; además, dos aserciones existentes ajustadas al listado de asignadas en `spec/requests/people_administration_spec.rb` y `spec/requests/people_status_spec.rb`
- [x] 1.2 Ver fallar 1.1 por la razón esperada. Evidencia: 08/12/2026, 4 fallos, todos porque la sección no existía; los 3 negativos ya pasaban

## 2. Implementación

- [x] 2.1 Entradas sin asignación desde el alcance de entradas, sin consultar entradas si no hay asignaciones terminadas. Evidencia: `app/controllers/people_controller.rb`
- [x] 2.2 Sección en «Personas» y su estilo. Evidencia: `app/views/people/index.html.erb` y `app/assets/stylesheets/application.css`

## 3. Verificación

- [x] 3.1 `bin/bundler-audit update` y `bin/ci` en código 0. Evidencia: 08/12/2026, `bin/bundler-audit update` en código 0; `bin/ci`, primera corrida en código 1 por 2 pruebas existentes que exigían que «Personas» no contuviera el nombre de la persona tras terminar la asignación (ajustadas al listado de asignadas, ver diseño); segunda en código 0 con 753 ejemplos, 0 fallos, sin infracciones de estilo y Brakeman sin advertencias
- [x] 3.2 Conformidad visual de Pablo. Evidencia: 08/12/2026, M799, sobre la captura real de Chrome sin interfaz a 1280 px generada en M798 y guardada en `/home/pablo/Descargas/gl-24-entradas-sin-asignacion.png`, fuera del repositorio: la sección se distingue, las filas se leen y el borrador tiene un tratamiento visual diferente. No se revisó en móvil
- [x] 3.3 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente. Evidencia: diseño, «Registro»

## 4. Publicación y cierre (cada paso con su autorización)

- [x] 4.1 Commit, push y CI remoto, con enlace y SHA. Evidencia: 08/12/2026: commit `355ed0150e28848233e78cb6ba751a5b0d6cb6e7` («feat(gl-24): listar entradas propias sin asignación», M800), publicado con push fast-forward de `8f96413` a `355ed01` en `growth-log-publico/feature/entrega-final-pp` con la cuenta `pablo-wpify` (M801). Según informó Pablo (M806), el CI [48183648148](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48183648148) terminó en `success`: `scan_ruby`, `scan_js` y `lint` en success, y `test` en success con 753 ejemplos y 0 fallos
- [ ] 4.2 Despliegue en Render y comprobación, si Pablo lo decide. Se había cerrado como decisión de alcance, sin despliegue: el 08/12/2026 (M806) Pablo decidió no desplegar GL-24 para esta entrega. GL-24 está publicado en `355ed01` y con el CI remoto en verde, y en ese momento **no estaba desplegado en producción**. **Actualización:** según Pablo, el deploy final de Render llegó después a `66247bc` desde `feature/entrega-final-pp`, que incluye GL-24 (fecha del deploy no verificada). La comprobación de la funcionalidad en Render no está registrada; por eso la tarea se reabre
- [x] 4.3 Archivo del cambio con los deltas aplicados y `openspec validate --all --strict`. Evidencia: 08/12/2026, M806: `openspec validate --all --strict` dio 25 de 25, sin ajustes editoriales (los dos requisitos del delta tienen 485 caracteres). `openspec archive gl-24-autor-sin-asignacion -y` movió el cambio a `openspec/changes/archive/2026-12-08-gl-24-autor-sin-asignacion/` y aplicó un requisito agregado en `openspec/specs/people-browsing/spec.md` («Entradas sobre personas que ya no acompaña») y uno modificado en `openspec/specs/feedback-capture/spec.md` («Detalle sin acceso a la ficha»). Después, `openspec validate --all --strict` dio 24 de 24 (24 specs y ningún cambio activo). Sin commit ni push en ese paso
