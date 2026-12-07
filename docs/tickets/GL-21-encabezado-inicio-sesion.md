# GL-21. Encabezado y jerarquía de la página de inicio de sesión

> Ticket de la entrega final de Growth Log. GL-21 es el siguiente ID libre
> después de GL-20: no aparece en el repositorio, los cambios de OpenSpec,
> las ramas ni el historial. Figura en la fila 9 del
> [plan de la entrega final](../plan-entrega-final.md) (tarea 0.5, M694).
> Cambio de OpenSpec, archivado:
> [`2026-12-07-gl-21-encabezado-inicio-sesion`](../../openspec/changes/archive/2026-12-07-gl-21-encabezado-inicio-sesion/proposal.md).
> **Estado (07/12/2026): publicado, con el CI remoto en verde, y
> archivado (tarea 4.2, M710).** Commit `0b6f1c5`; su CI [47826075894](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47826075894) falló solo en
> `scan_ruby` por avisos nuevos de `websocket-driver`, y el CI
> [47832866858](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47832866858) sobre `9b3515b`, que incluye GL-21 y la
> actualización a 0.9.2, terminó en `success`. Pedido por
> Pablo antes del deploy del 09/12, con documentación SDD e implementación
> sin esperar otra aprobación (como GL-12 en M241).

## Problema

La página de inicio de sesión (GL-11) cumple su spec, pero empieza
directamente con «Iniciar sesión» arriba a la izquierda de una columna de
48 rem: no dice a qué aplicación se entra ni para qué sirve, y el aviso de
error se estira más que el formulario de 24 rem. Pablo pidió que se sienta
intencional y completa, sin agregar funcionalidad.

## Decisiones de Pablo (07/12/2026)

- **Dentro de P-40.** El login conserva su fondo blanco, su tipografía del
  sistema y su botón común; no suma tarjeta, fondo ni tipografía nuevos.
- **Nombre de la aplicación y texto breve.** Arriba del título, primero
  «Growth Log» y después «Feedback privado para líderes.» (orden
  corregido por Pablo el 07/12/2026). El nombre va
  como texto, con la tipografía de la página, sin logo, imagen ni
  tipografía propia: es la precisión de «sin marca» de P-40 para este
  cambio.
- **Sin promesas.** El texto no menciona registro, invitaciones, Google ni
  otras formas de acceso: no están disponibles en producción.
- **Redacción del texto.** La primera propuesta, «Registro privado de
  feedback para líderes.», chocaba con la prueba vigente de
  `sessions_spec` que prohíbe «registr» en el login (sin registro ni
  recuperación). Se cambió por «Feedback privado para líderes.», con el
  mismo sentido; la prueba no se modificó.

## Alcance

- `app/views/sessions/new.html.erb`: el nombre de la aplicación, el texto
  breve y el título como encabezado del bloque; el aviso y el formulario
  dentro del mismo bloque.
- `app/assets/stylesheets/application.css`: reglas del bloque del login
  (ancho de 24 rem compartido, espaciado y aire superior), con los tokens
  existentes y sin el prefijo `body.app`.
- Pruebas de `spec/requests/sign_in_presentation_spec.rb` y
  `spec/system/sign_in_presentation_spec.rb`.

## Exclusiones

- La autenticación, los mensajes, los atributos de los campos, el título
  de la pestaña y las rutas (spec `authentication`).
- Otras pantallas, la cabecera con sesión y el lenguaje visual de
  `body.app`.
- Acceso con Google, registro o invitaciones.

## Criterios de aceptación

- **CA1.** El nombre «Growth Log», el texto breve y el título «Iniciar
  sesión» aparecen en ese orden, antes de los avisos y del formulario, sin
  cabecera de navegación ni imagen.
- **CA2.** El encabezado, los avisos y el formulario comparten el borde
  izquierdo y el ancho máximo de 24 rem; a 375 px ocupan el ancho
  disponible, sin desplazamiento horizontal.
- **CA3.** Los requisitos vigentes de `sign-in-presentation` siguen
  cumpliéndose: campos, botón común, foco, avisos genéricos y
  comportamiento sin cambios.
- **CA4.** `bin/ci` en código 0 y `openspec validate --all --strict` en
  verde.
- **CA5.** Capturas a 1280 × 900 y 375 × 812 con la página inicial, el
  aviso de fallo y el foco por teclado, en una base descartable, para la
  conformidad visual de Pablo.
