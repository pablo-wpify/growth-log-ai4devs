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

- [ ] 4.1 Commit, push y CI remoto, con enlace y SHA
- [ ] 4.2 Despliegue en Render y comprobación, si Pablo lo decide
- [ ] 4.3 Archivo del cambio con los deltas aplicados y `openspec validate --all --strict`
