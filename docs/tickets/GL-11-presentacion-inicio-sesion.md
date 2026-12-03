# GL-11. Presentación de la página de inicio de sesión

> Ticket propuesto de la entrega 2 de Growth Log. Lugar en la secuencia:
> [plan de la entrega 2](../plan-entrega-2.md). Cambio de OpenSpec,
> archivado: [`2026-12-03-gl-11-presentacion-inicio-sesion`](../../openspec/changes/archive/2026-12-03-gl-11-presentacion-inicio-sesion/proposal.md).
> **Estado (03/12/2026, M572): cerrado. Publicado, desplegado y archivado;
> el cierre se publicó en `259e6bd` con el CI en verde.** Hasta entonces
> (M243): publicado y desplegado, sin archivar.
> - P-32 y P-33 aprobadas por Pablo en M240; implementación autorizada en
>   el mismo pedido.
> - Pruebas nuevas, 15 de 15. Estilos de las pantallas internas sin
>   cambios
>   ([registro](../../openspec/changes/archive/2026-12-03-gl-11-presentacion-inicio-sesion/design.md#registro-de-la-implementación-15112026-local-sin-commit)).
> - `bin/ci` con código 0 desde GL-12 (M242); antes lo bloqueaban avisos de
>   gemas ajenos a GL-11.
> - Publicado en `4e5c3ef`, directamente en `feature/entrega-2-pp` y sin PR
>   (M242). CI [43730010839](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43730010839)
>   sobre `cad6afe` en `success`.
> - Desplegado en Render con `cad6afe` y verificado en la demo a 1280 y
>   375 px (M242, tarea 4.3).
> - **No se archivó en M243 (estado histórico, ya superado):** en ese
>   momento faltaba la comprobación manual de Pablo (tarea 3.3), sin
>   evidencia ni decisión que la cerrara, y el archivo seguía pendiente.
>   La comprobación se cerró en M558 y el cambio se archivó en M561 (ver
>   «Cierre (03/12/2026)», más abajo).
> - Historia: borrador de M236, revisado en M238 y ajustado en M239.
> - **Entrega final (M540, 03/12/2026):** las dependencias de la tarea 3.3
>   están cumplidas para la comprobación local, GL-04 incluido (T1.2 y
>   T1.3, publicadas y archivadas en `feature/entrega-final-pp`; T1.2 sin
>   despliegue en producción por ADR-8). CA7 quedó aclarado y el entorno
>   local, preparado. Falta la comprobación de Pablo.
> - **Cierre (03/12/2026):** comprobación manual de Pablo conforme, con el
>   ancho del aviso aceptado (tarea 3.3, M558). La 4.1 quedó supersedida,
>   no ejecutada según el criterio original: el push directo de `4e5c3ef`
>   en M242 sigue registrado como no autorizado. La 4.2 no aplica, porque
>   no hubo PR ni merge (M560). Cambio archivado en
>   `openspec/changes/archive/2026-12-03-gl-11-presentacion-inicio-sesion/`, con la spec nueva
>   `sign-in-presentation` (M561).
> - **Publicación del cierre (03/12/2026, M572):** commit
>   `259e6bd7086f4718b440768cda00a65661c98f9d`, publicado con push
>   fast-forward en `growth-log-publico/feature/entrega-final-pp`, sin
>   force. CI [47123307431](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47123307431) (evento push) en
>   `success` al primer intento, con `scan_ruby`, `scan_js`, `lint` y `test`
>   en `success`.

## Problema

Según la evidencia visual de Pablo (M236), la ficha de una persona y la
navegación con sesión se ven coherentes, pero en `/session/new` el
formulario se ve casi sin formato: etiquetas y campos quedan mal alineados
y los inputs no siguen el aspecto del resto de la aplicación.

**Causa comprobada en el código (15/11/2026, `6177aef`):**

- La hoja global sí se carga en esa página: `app/views/layouts/application.html.erb`
  incluye `stylesheet_link_tag :app` para todas las páginas, con sesión o
  sin ella, y el título, la tipografía y el botón toman los estilos de
  `app/assets/stylesheets/application.css`.
- `app/views/sessions/new.html.erb` no tiene clases de presentación: el
  formulario, sus `div` y el aviso de error (`role="alert"`) no llevan
  ninguna.
- `application.css` no da estilo a `input[type="email"]` ni a
  `input[type="password"]`: los campos solo tienen estilo dentro de
  `.entry-form` (textos, listas y fechas de GL-06). Por eso la etiqueta y
  el campo quedan en la misma línea, con el aspecto por defecto del
  navegador.

No falló la carga global del CSS: falta la presentación de esa vista.

## Objetivo

Que `/session/new` siga el lenguaje visual de las pantallas internas, con
un resultado comprobable: etiquetas sobre los campos, alineación y
espaciado consistentes, campos legibles y utilizables, foco visible,
mensajes de error accesibles y adaptación móvil sin desbordamiento
horizontal.

## Referencia visual

- **No hay un mock aprobado del inicio de sesión.** El
  [Anexo E](../../anexos/anexo-e-mocks.md) tiene mocks de la ficha, la
  captura rápida, compartir y el feed, pero ninguno de esta página (P-32,
  aprobada en M240; plan sección 6).
- La referencia son las pantallas internas ya construidas: el formulario
  de captura rápida y el de edición (`.entry-form`), el resumen de errores
  (`.error-summary`) y las reglas comunes de `application.css` (colores,
  bordes, radio, foco y áreas táctiles de 44 px).

## Alcance

- La presentación de `app/views/sessions/new.html.erb` y las reglas de
  `application.css` que necesite, reutilizando los tokens y patrones
  existentes. Sin estilos en línea, por la CSP.
- Una capability pequeña y nueva, `sign-in-presentation`, que expresa el
  resultado visual.
- Pruebas primero: una prueba de peticiones sobre la estructura y una
  prueba en navegador a 1280 px y a 375 px.

## Exclusiones

- Autenticación, sesiones, límites de intentos, rutas, mensajes,
  privacidad y CSRF. La spec `authentication` no cambia.
- Otras páginas, la cabecera con sesión y la navegación.
- Rediseño, nueva paleta, framework de CSS o JavaScript.
- Un mock del login. Si Pablo lo quiere, es otro paso.
- Render: llevar el cambio a la demo es un deploy manual de Pablo con su
  propia autorización.

## Criterios de aceptación

- **CA1.** Cada etiqueta está encima de su campo y asociada a él.
- **CA2.** Los campos de correo y contraseña ocupan el ancho del
  formulario. Tienen la misma altura mínima (44 px), borde, radio y
  tipografía que los campos de las pantallas internas. El espaciado entre
  grupos es uniforme. El botón «Iniciar sesión» queda debajo de la
  contraseña, alineado con el borde izquierdo de los campos, con al menos
  44 px de alto y el estilo común de los botones.
- **CA2b.** El formulario tiene un ancho máximo de 24 rem en escritorio y
  un ancho fluido en pantallas menores (P-33, aprobada en M240).
- **CA3.** Al cargar, el correo tiene el foco por `autofocus` y muestra el
  contorno de foco de la aplicación (sólido, de 3 px, del color de foco y
  con 2 px de separación). Con Tab, la contraseña y el botón muestran el
  mismo contorno.
- **CA4.** El aviso de fallo y el de demasiados intentos aparecen antes
  del formulario. Conservan `role="alert"` y su texto, y se distinguen
  como el resumen de errores de las pantallas internas, también sin
  depender solo del color. No marcan un campo concreto, para no revelar
  qué dato falló.
- **CA5.** A 375 px de ancho no hay desplazamiento horizontal, y los
  campos y el botón entran completos.
- **CA6.** No cambian los nombres de los campos, `autocomplete`,
  `required`, `autofocus`, `maxlength` ni el correo repetido tras un
  fallo. Tampoco cambian el título ni las respuestas de `authentication`,
  ni la ausencia de cabecera sin sesión que define `people-browsing`. Las
  pruebas existentes siguen en verde sin modificarse.
- **CA7.** Los estilos de las pantallas internas (captura rápida y edición
  de una entrada) no cambian.
  - **Aclaración (M540, 03/12/2026):** GL-13 y GL-15 cambiaron esas
    pantallas a propósito después de GL-11. Para la comprobación manual
    (tarea 3.3), CA7 significa que GL-11 no introdujo regresiones
    respecto del diseño vigente aprobado en GL-13 y GL-15: el login
    comparte los estilos actuales de los campos, el foco y el botón común,
    y la captura rápida y la edición conservan su presentación aprobada.

## Dependencias

- GL-02 (la página y su comportamiento) y GL-05 y GL-06 (el lenguaje
  visual y la hoja de estilos).
- Ninguna decisión bloquea el borrador.
- P-32 (referencia visual) y P-33 (ancho del formulario): aprobadas por
  Pablo en M240, en forma explícita y separadas de la autorización para
  implementar, dada en el mismo pedido.

## Riesgos

- **Referencia sin mock:** el resultado se juzga contra las pantallas
  internas; si Pablo espera otro aspecto, hay que decidirlo antes.
- **Comprobar «visualmente» con pruebas:** se comprueban propiedades
  medibles (posición, desbordamiento y foco). El juicio estético queda en
  la comprobación manual.
- **Demo de Render:** hasta un deploy manual autorizado, la demo sigue
  mostrando la versión actual.

## Evidencia prevista

- La prueba de peticiones y la prueba en navegador, vistas fallar antes de
  implementar y después en verde.
- `bin/ci` con código 0 y el CI remoto con su enlace y SHA.
- La comprobación manual de Pablo en local a 1280 px y a 375 px.
