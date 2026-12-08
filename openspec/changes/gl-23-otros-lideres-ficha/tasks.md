# Tasks

## 0. Fase documental

- [x] 0.1 Ticket, propuesta, diseño, deltas de `people-browsing` y `entry-sharing` y estas tareas. Evidencia: 08/12/2026
- [x] 0.2 `openspec validate --all --strict` en verde. Evidencia: 08/12/2026, 25 de 25 con el cambio activo
- [x] 0.3 Decisiones de Pablo sobre P-88 a P-91, propuestas por el asistente siguiendo 1.18 y PT-12. Evidencia: 08/12/2026, M781: Pablo las aprobó sin cambios
- [x] 0.4 Aprobación para implementar. Evidencia: 08/12/2026, pedido de Pablo «Implementemos I4 / T4.2 de Anexo G», con implementación en el mismo paso, como GL-21
- [x] 0.5 Sumar GL-23 al plan de la entrega final. Evidencia: 08/12/2026, `docs/plan-entrega-final.md`: fila 11 de la secuencia, I4 en «MVP diferido», sección 5.9, punto 14 del próximo paso e «ID elegidos»

## 1. Pruebas primero

- [x] 1.1 Peticiones de la ficha: PT-12 en los dos sentidos; sin correo, entradas privadas ni acciones; sin la cuenta propia, invitadas, desactivadas ni asignaciones terminadas, y orden por nombre; administradora asignada; sin otros líderes; líder sin asignación. Evidencia: `spec/requests/people_spec.rb`, bloque «otros líderes en la ficha»
- [x] 1.2 La prueba de P-85 en la compartición pasa a exigir los nombres sin formulario de compartir. Evidencia: `spec/requests/entry_sharing_visibility_spec.rb`
- [x] 1.3 Ver fallar 1.1 y 1.2 por la razón esperada. Evidencia: 08/12/2026, 5 fallos, todos porque no existía la línea de otros líderes

## 2. Implementación

- [x] 2.1 `PersonPage#other_leaders_of`, solo nombres. Evidencia: `app/controllers/concerns/person_page.rb`
- [x] 2.2 Línea «Otros líderes:» en la ficha y su estilo. Evidencia: `app/views/people/show.html.erb` y `app/assets/stylesheets/application.css`

## 3. Verificación

- [x] 3.1 `bin/bundler-audit update` y `bin/ci` en código 0. Evidencia: 08/12/2026, `bin/bundler-audit update` en código 0; `bin/ci`, primera corrida en código 1 solo por RuboCop (líneas en blanco de más en `spec/requests/people_spec.rb`), segunda en código 0 con 746 ejemplos, 0 fallos, sin infracciones de estilo y Brakeman sin advertencias
- [x] 3.2 Conformidad visual de Pablo. Evidencia: 08/12/2026, M781, sobre la captura real de Chrome sin interfaz guardada en `/home/pablo/Descargas/gl-23-otros-lideres-ficha.png`, fuera del repositorio (M780). La tomó una prueba de sistema fuera del repositorio, con datos ficticios en la base de pruebas: la ficha de «Ada Ejemplo» a 1280 px con «Otros líderes: Lara Líder y Zoe Líder» debajo del rol y el equipo, sin correos
- [x] 3.3 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente. Evidencia: diseño, «Registro»

## 4. Publicación y cierre (cada paso con su autorización)

- [ ] 4.1 Commit, push y CI remoto, con enlace y SHA
- [ ] 4.2 Despliegue en Render y comprobación, si Pablo lo decide
- [ ] 4.3 Archivo del cambio con los deltas aplicados y `openspec validate --all --strict`
