# Tasks

El trabajo tiene dos fases:

- **Fase documental (grupo 0):** ticket, propuesta, deltas, diseño,
  validación y revisión de Pablo.
- **Implementación, verificación y publicación (grupos 1 a 4):** necesitan
  la aprobación explícita de Pablo (tarea 0.4), y la publicación y el
  archivo, una autorización para cada paso. Las pruebas se escriben primero
  y se ven fallar por la razón esperada.

## 0. Fase documental

- [x] 0.1 Crear este cambio con el ticket, la propuesta, los deltas de `entry-sharing` y `authorization`, el diseño y estas tareas, con P-79 a P-86 propuestas. Evidencia: 06/12/2026, borrador sin stage ni commit
- [x] 0.2 Ejecutar `openspec validate --all --strict` y registrar el resultado en el diseño. Evidencia: 06/12/2026: 24 de 24, código 0, con los deltas de `entry-sharing`, `authorization`, `visual-language`, `feedback-summary`, `feedback-capture` y `people-browsing` (diseño, «Registro»)
- [x] 0.3 Decisión de Pablo sobre P-79 a P-87. Evidencia: 06/12/2026: P-79 A (compartición ligada a la asignación del destinatario), P-80 A (persona inactiva), P-81 A (el autor revoca sin motivo), P-82 A (versión vigente), P-83 (selector de un destinatario por acción y confirmación al revocar), P-84 (etiquetas propuestas), P-85 A (sin T4.2), P-86 A (revocar desde el detalle) y P-87 (varias comparticiones independientes); deltas de `entry-sharing`, `authorization` y `visual-language` actualizados
- [x] 0.4 Aprobación explícita de Pablo para implementar. Evidencia: 06/12/2026, autorización explícita de Pablo para implementar GL-19 según el alcance aprobado en el ticket y este cambio, con pruebas primero
- [x] 0.5 Sumar GL-19 a la secuencia del plan de la entrega final, con su autorización. Evidencia: 06/12/2026, `docs/plan-entrega-final.md`: fila 8 de la secuencia (planificado, sin implementar, primer incremento de I4, con I6, I5, I8 y T4.2 fuera), sección 5.8 con P-79 a P-87, punto 11 del próximo paso, nota en el encabezado, en lo diferido y en los ID elegidos
- [x] 0.6 Sumar los deltas de `feedback-summary` («Solo entradas propias»), `feedback-capture` (detalle y textos «solo vos») y `people-browsing` (conteos), según P-84 y P-85. Evidencia: 06/12/2026: deltas de `feedback-summary` (cinco requisitos, dos renombrados), `feedback-capture` (tres) y `people-browsing` (cuatro); las compartidas cuentan y aparecen solo mientras la compartición, la asignación ligada y la persona están vigentes; el destinatario las ve en solo lectura; los textos separan lo propio de lo recibido (diseño, «Registro»)

## 1. Pruebas primero

- [x] 1.1 Pruebas de modelo de la compartición: unicidad sin revocar por entrada y destinatario, varios destinatarios por entrada (P-87), misma persona, destinatario distinto del autor y la referencia a la asignación activa del destinatario (T4.1, P-79). Evidencia: `spec/models/feedback_entry_share_spec.rb` (6 ejemplos); 06/12/2026; vistas fallar primero (la prueba de modelo no cargaba por la clase inexistente y 31 ejemplos de peticiones y sistema fallaron por las rutas, el modelo y la interfaz inexistentes) y después en verde
- [x] 1.2 Pruebas de política y de peticiones: solo el autor con asignación activa comparte una entrada lista; un borrador, una cuenta ajena, una administradora o un destinatario no elegible no comparten; el destinatario no edita, no marca ni reenvía, también por URL directa (PT-2). Evidencia: `spec/requests/entry_sharing_spec.rb` (compartir, quién no comparte) y las rutas nuevas en `authorization_coverage_spec.rb` y `route_protection_spec.rb`; 06/12/2026; vistas fallar primero (la prueba de modelo no cargaba por la clase inexistente y 31 ejemplos de peticiones y sistema fallaron por las rutas, el modelo y la interfaz inexistentes) y después en verde
- [x] 1.3 Pruebas de revocación: el autor revoca, también sin asignación; se registran cuándo y quién, sin motivo (P-81); la revocación pide confirmación y cancelarla no envía nada (P-83); el destinatario recibe 404 desde la siguiente consulta en el detalle, la cronología y el resumen (PT-3, sin el feed). Evidencia: `spec/requests/entry_sharing_spec.rb` (revocar, también sin asignación y dos veces); 06/12/2026; vistas fallar primero (la prueba de modelo no cargaba por la clase inexistente y 31 ejemplos de peticiones y sistema fallaron por las rutas, el modelo y la interfaz inexistentes) y después en verde
- [x] 1.4 Pruebas de fin de asignación y reasignación: el destinatario pierde la lectura al terminar su asignación y no la recupera al reasignarlo hasta una compartición nueva (PT-4, sin el feed); con la persona inactiva no se lee ni se comparte, y al reactivarla la lectura vuelve solo con la compartición y la asignación vigentes (P-80). Evidencia: `spec/requests/entry_sharing_spec.rb` (fin de asignación y reasignación; persona inactiva); 06/12/2026; vistas fallar primero (la prueba de modelo no cargaba por la clase inexistente y 31 ejemplos de peticiones y sistema fallaron por las rutas, el modelo y la interfaz inexistentes) y después en verde
- [x] 1.5 Pruebas de lectura por compartición: el destinatario ve autor, fecha y campos de la versión vigente (P-82), con «Compartida por <Autor> · solo lectura», y el autor, «Lista · compartida con N» (P-84); resumen, cronología, conteos y «Último hecho» incluyen solo lo propio y lo compartido vigente; los borradores y «Registrar la primera» dependen solo de lo propio, y una entrada recibida no oculta «Registrar la primera»; dos líderes ven resúmenes distintos (4.2, 4.3, 4.12, 4.13, 1.15). Evidencia: `spec/requests/entry_sharing_visibility_spec.rb` (resumen, cronología, conteos, «Último hecho» y «Registrar la primera») y la lectura del destinatario en `entry_sharing_spec.rb`; 06/12/2026; vistas fallar primero (la prueba de modelo no cargaba por la clase inexistente y 31 ejemplos de peticiones y sistema fallaron por las rutas, el modelo y la interfaz inexistentes) y después en verde
- [x] 1.6 Pruebas de sistema a 1280 y 375 px del selector de un destinatario y de «Dejar de compartir» con confirmación (P-83), sin desplazamiento horizontal y con foco visible. Evidencia: `spec/system/entry_sharing_spec.rb` a 1280 y 375 px y foco por teclado, con `window.confirm` reemplazado como en GL-18; 06/12/2026; vistas fallar primero (la prueba de modelo no cargaba por la clase inexistente y 31 ejemplos de peticiones y sistema fallaron por las rutas, el modelo y la interfaz inexistentes) y después en verde

## 2. Implementación

- [x] 2.1 Migración y modelo de comparticiones ligadas a la asignación del destinatario, sin motivo (P-79, P-81, P-87). Evidencia: 06/12/2026: migración `CreateFeedbackEntryShares` (reversión probada en la base de pruebas) y modelo `FeedbackEntryShare`, con la asignación del destinatario, sin motivo; índice único parcial por entrada y asignación sin revocar (desvío en el diseño)
- [x] 2.2 Alcance de lectura y `FeedbackEntryPolicy` con la lectura por compartición, la asignación ligada y la persona activa (P-79, P-80). Evidencia: 06/12/2026: `FeedbackEntryPolicy::Scope` con lo propio y lo compartido vigente (`FeedbackEntryShare.vigente`: sin revocar, asignación ligada activa y persona activa); `show?`, `share?` y `revoke_share?`
- [x] 2.3 Compartir y revocar en el detalle, también sin asignación para revocar (P-83, P-86). Evidencia: 06/12/2026: `FeedbackEntrySharesController` (`create` y `revoke`), rutas `POST /entradas/:id/comparticiones` y `PATCH /comparticiones/:id/revocar`, y la sección «Compartir» del detalle con selector de un destinatario, «Compartida con» y «Dejar de compartir» con confirmación, también sin asignación
- [x] 2.4 Resumen, cronología, conteos y etiquetas de P-84. Evidencia: 06/12/2026: cronología y resumen con las recibidas vigentes, conteos y «Último hecho» con las visibles, «Registrar la primera» solo con las propias, y etiquetas de P-84

## 3. Verificación

- [x] 3.1 `bin/bundler-audit update` y `bin/ci` en código 0, y registro en el diseño. Evidencia: 06/12/2026: `bin/bundler-audit update` en código 0 y `bin/ci` en código 0, con 699 ejemplos y 0 fallas; suite de sistema en orden aleatorio, 74 de 74
- [x] 3.2 Conformidad visual de Pablo sobre capturas a 1280 y 375 px con datos ficticios. Evidencia: 06/12/2026, conforme con observaciones menores no bloqueantes, según las 14 capturas y las mediciones de `~/Descargas/gl-19-3-2/`, fuera del repositorio (siete escenarios a 1280 × 900 y 375 × 812); estados y permisos esperados, sin desplazamiento horizontal de la página, controles de al menos 44 px y foco visible; base descartable ya eliminada (diseño, «Conformidad visual»)
- [x] 3.3 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente. Evidencia: 06/12/2026: registro en el diseño, «Registro de la implementación»

## 4. Publicación y cierre (cada paso con su autorización)

- [ ] 4.1 Commit, push y CI remoto, con enlace y SHA
- [ ] 4.2 Archivo del cambio con los deltas aplicados y `openspec validate --all --strict`
