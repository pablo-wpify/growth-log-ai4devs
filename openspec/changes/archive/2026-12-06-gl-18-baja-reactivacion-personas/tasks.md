# Tasks

El trabajo tiene dos fases:

- **Fase documental (grupo 0):** ticket, propuesta, delta, diseño,
  validación y revisión de Pablo.
- **Implementación, verificación y publicación (grupos 1 a 4):** necesitan
  la aprobación explícita de Pablo (tarea 0.4), y la publicación y el
  archivo, una autorización para cada paso. Las pruebas se escriben primero
  y se ven fallar por la razón esperada.

## 0. Fase documental

- [x] 0.1 Crear este cambio con el ticket, la propuesta, el delta de `people-administration`, el diseño y estas tareas, con P-74 a P-78 propuestas. Evidencia: 06/12/2026, borrador sin stage ni commit
- [x] 0.2 Ejecutar `openspec validate --all --strict` y registrar el resultado en el diseño. Evidencia: 06/12/2026: `openspec validate --all --strict` en 24 de 24, código 0 (diseño, «Registro»)
- [x] 0.3 Decisión de Pablo sobre P-74 a P-78. Evidencia: 06/12/2026: P-74 A (conservar las asignaciones activas; al reactivar, los líderes recuperan la visibilidad), P-75 confirmación del navegador solo para «Dar de baja», P-76 A (sin filtro), P-77 A (sin registro ni migración) y P-78 con las rutas `PATCH` propuestas; sin delta de `people` ni migración
- [x] 0.4 Aprobación explícita de Pablo para implementar. Evidencia: 06/12/2026, autorización explícita de Pablo para implementar GL-18 (T7.1) según el ticket y este cambio, con P-74 a P-78, sin ampliar a T7.2–T7.4 ni I5 y sin desplegar
- [x] 0.5 Sumar GL-18 a la secuencia del plan de la entrega final, con su autorización. Evidencia: 06/12/2026, `docs/plan-entrega-final.md`: fila 7 de la secuencia (planificado, sin implementar), sección 5.7 con P-74 a P-78, punto 10 del próximo paso, nota en el encabezado, en lo diferido de I7 y en los ID elegidos

## 1. Pruebas primero

- [x] 1.1 Pruebas de peticiones de autorización: las rutas de baja y reactivación responden 404 a un líder sin rol de administrador, también si tiene asignada a la persona y por URL directa, y no cambian `active`; también a una cuenta invitada o desactivada. Evidencia: 06/12/2026, `spec/requests/people_status_spec.rb` (autorización) y las rutas nuevas en `authorization_coverage_spec.rb` y `route_protection_spec.rb`; vistas fallar primero (16 fallas por las rutas inexistentes: 404 o persona sin cambios) y después en verde. Una cuenta invitada no tiene sesión posible (sin contraseña), así que se cubre la administradora desactivada
- [x] 1.2 Pruebas de peticiones de comportamiento: dar de baja deja `active` en falso y conserva la persona, sus asignaciones activas sin fecha de fin y sus entradas; reactivar lo vuelve verdadero; repetir cualquiera de las dos no cambia nada y vuelve a la ficha; los avisos de P-78. Evidencia: 06/12/2026, `spec/requests/people_status_spec.rb` (comportamiento), con los avisos y la confirmación solo en «Dar de baja»; vistas fallar primero (16 fallas por las rutas inexistentes: 404 o persona sin cambios) y después en verde
- [x] 1.3 Pruebas de efecto con las reglas vigentes: después de la baja, la persona sale de «Personas» del líder y su ficha de líder responde 404; el autor conserva la lectura de su entrada y no puede crear ni editar; después de la reactivación, el líder con asignación activa vuelve a verla en «Personas», abre su ficha y puede crear entradas. Evidencia: 06/12/2026, `spec/requests/people_status_spec.rb` (efecto), incluido que una asignación terminada durante la baja no devuelve el acceso; vistas fallar primero (16 fallas por las rutas inexistentes: 404 o persona sin cambios) y después en verde
- [x] 1.4 Pruebas de que la administración no lee feedback: la ficha y el resultado de las dos acciones no muestran texto, conteos ni fechas de entradas. Evidencia: 06/12/2026, `spec/requests/people_status_spec.rb`: sin consultas a `feedback_entries` ni texto, conteos o fechas; vistas fallar primero (16 fallas por las rutas inexistentes: 404 o persona sin cambios) y después en verde
- [x] 1.5 Pruebas de sistema a 1280 y 375 px: dar de baja con la confirmación del navegador (también cancelándola, sin cambios) y reactivar sin confirmación desde la ficha, sin desplazamiento horizontal, botones de 44 px y foco visible por teclado. Evidencia: 06/12/2026, `spec/system/people_status_spec.rb` a 1280 y 375 px y foco por teclado; la confirmación se comprueba reemplazando `window.confirm` (desvío en el diseño); vistas fallar primero (16 fallas por las rutas inexistentes: 404 o persona sin cambios) y después en verde

## 2. Implementación

- [x] 2.1 Rutas de P-78 y acciones de baja y reactivación, con `authorize :administration, :manage?` y la persona buscada en el alcance de administración. Verificación: pruebas de la 1.1 y la 1.2 en verde. Evidencia: 06/12/2026: rutas `PATCH /administracion/personas/:id/baja` y `/reactivar` y acciones `deactivate` y `reactivate` en `Administration::PeopleController`, con la actualización condicionada al estado contrario
- [x] 2.2 Botones en la ficha de administración según el estado, con la confirmación de P-75 y los avisos de P-78. Verificación: pruebas de la 1.2, la 1.4 y la 1.5 en verde. Evidencia: 06/12/2026: «Dar de baja» con `data-turbo-confirm` y «Reactivar» sin confirmación en la ficha de administración; avisos de P-78; aviso de la ficha inactiva ampliado
- [x] 2.3 Comprobar que ninguna de las dos acciones toca asignaciones ni entradas (P-74) y que no hay migración (P-77). Verificación: pruebas de la 1.2 y la 1.3 en verde. Evidencia: 06/12/2026: las acciones solo cambian `people.active`; ninguna toca asignaciones ni entradas, y no hay migración

## 3. Verificación

- [x] 3.1 `bin/bundler-audit update` y `bin/ci` en código 0, y registro en el diseño. Evidencia: 06/12/2026: `bin/bundler-audit update` en código 0 y `bin/ci` en código 0, con 662 ejemplos y 0 fallas
- [x] 3.2 Conformidad visual de Pablo sobre capturas a 1280 y 375 px con datos ficticios. Evidencia: 06/12/2026, conforme con observaciones menores no bloqueantes, según el informe y las mediciones compartidas: cuatro capturas en `~/Descargas/gl-18-3-2/`, fuera del repositorio (ficha activa e inactiva a 1280 × 900 y 375 × 812), con la acción, el estado y el aviso correctos, botones de 44 px y sin desplazamiento horizontal; datos ficticios en una base descartable, ya eliminada (diseño, «Conformidad visual»)
- [x] 3.3 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente. Evidencia: 06/12/2026: registro en el diseño, «Registro de la implementación»

## 4. Publicación y cierre (cada paso con su autorización)

- [x] 4.1 Commit, push y CI remoto, con enlace y SHA. Evidencia: 06/12/2026: commit `935b5e945d8d715568855235f42505f6f6775474` («feat(gl-18): dar de baja y reactivar personas»), publicado con push fast-forward en `growth-log-publico/feature/entrega-final-pp` con la cuenta `pablo-wpify`; CI [47661073034](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47661073034) en `success` al primer intento, con `scan_ruby`, `scan_js`, `lint` y `test` en `success`
- [x] 4.2 Archivo del cambio con el delta aplicado a `people-administration` y `openspec validate --all --strict`. Evidencia: 06/12/2026, M619: `openspec archive gl-18-baja-reactivacion-personas -y` movió el cambio a `openspec/changes/archive/2026-12-06-gl-18-baja-reactivacion-personas/` y aplicó el delta a `openspec/specs/people-administration/spec.md`: tres requisitos agregados («Dar de baja una persona», «Reactivar una persona» y «Baja y reactivación repetidas y sin feedback»). `openspec validate --all --strict`: 23 de 23, código 0. Sin commit ni push
