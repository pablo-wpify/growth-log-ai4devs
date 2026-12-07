# Tasks

## 0. Fase documental

- [x] 0.1 Ticket, propuesta, diseño, delta de `sign-in-presentation` y estas tareas. Evidencia: 07/12/2026
- [x] 0.2 `openspec validate --all --strict` en verde y registro en el diseño. Evidencia: 07/12/2026, 25 de 25, código 0 (diseño, «Registro»)
- [x] 0.3 Decisiones de Pablo: dentro de P-40, nombre de la aplicación y texto breve de privacidad, sin promesas. Evidencia: 07/12/2026, respuestas de Pablo a las preguntas de alcance
- [x] 0.4 Aprobación para implementar sin esperar otra revisión, como GL-12 (M241). Evidencia: 07/12/2026, respuesta de Pablo «SDD y sigo»
- [x] 0.5 Sumar GL-21 al plan de la entrega final, con su autorización. Evidencia: 07/12/2026, M694: `docs/plan-entrega-final.md`, fila 9 de la secuencia, punto 12 del próximo paso, nota en el encabezado, ID elegidos y la frase de autorizaciones

## 1. Pruebas primero

- [x] 1.1 Peticiones: orden y textos del encabezado, sin cabecera, imagen ni promesas de registro, invitaciones o Google; avisos y formulario dentro del bloque. Evidencia: tres ejemplos nuevos en `spec/requests/sign_in_presentation_spec.rb`
- [x] 1.2 Sistema a 1280 y 375 px: encabezado antes del aviso y del formulario, borde izquierdo y ancho compartidos, sin desplazamiento horizontal. Evidencia: dos ejemplos nuevos en `spec/system/sign_in_presentation_spec.rb`
- [x] 1.3 Ver fallar 1.1 y 1.2 por la razón esperada. Evidencia: 07/12/2026, 4 de los 5 nuevos fallaron porque no existían el bloque ni el encabezado; el de «sin promesas» ya pasaba, porque protege algo que se cumplía

## 2. Implementación

- [x] 2.1 Vista del login con el encabezado y el bloque. Evidencia: `app/views/sessions/new.html.erb`
- [x] 2.2 Reglas del bloque en la hoja de estilos, sin `body.app`. Evidencia: `app/assets/stylesheets/application.css`, con los tokens existentes

## 3. Verificación

- [x] 3.1 `bin/bundler-audit update` y `bin/ci` en código 0. Evidencia: 07/12/2026, `bin/ci` en código 0 con 704 ejemplos y 0 fallos, después de corregir el texto (diseño, «Registro»)
- [x] 3.2 Capturas a 1280 × 900 y 375 × 812 (inicial, aviso de fallo y foco) en una base descartable, y conformidad visual de Pablo. Evidencia: 07/12/2026, conforme con observaciones menores no bloqueantes, según las ocho capturas regeneradas y `mediciones.json` de `~/Descargas/gl-21-capturas/`, fuera del repositorio; foco visible en ambos tamaños y estados (diseño, «Conformidad visual»)
- [x] 3.3 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente. Evidencia: diseño, «Registro»

## 4. Publicación y cierre (cada paso con su autorización)

- [ ] 4.1 Commit, push y CI remoto, con enlace y SHA
- [ ] 4.2 Archivo del cambio con el delta aplicado y `openspec validate --all --strict`
