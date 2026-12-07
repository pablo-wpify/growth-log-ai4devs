# Design

> **En implementación local (07/12/2026), sin commit.** Fuente:
> `docs/tickets/GL-21-encabezado-inicio-sesion.md`.

## Context

| Fuente | Qué aporta |
|---|---|
| Spec `sign-in-presentation` (GL-11) | etiquetas encima, campos y botón común, 24 rem, foco, avisos genéricos y comportamiento sin cambios |
| P-40 (plan, sección 5.1; M261, M264 y M266) | el login no suma tarjeta, marca, fondo ni tipografía nuevos; «Iniciar sesión» es un botón común |
| Spec `people-browsing` | sin sesión no hay cabecera de navegación |
| Pedido de Pablo (07/12/2026) | jerarquía, espaciado, texto breve y adaptación móvil; sin Google ni promesas de registro o invitaciones |

## Decisions

### D1. Dentro de P-40

El encabezado usa la tipografía, el fondo y el color del login. El nombre
«Growth Log» es un párrafo de texto, sin logo ni imagen: Pablo lo eligió
como precisión de «sin marca» (07/12/2026). El texto breve y el nombre
usan el token existente `--muted` (contraste de 6,5:1 sobre blanco).

### D2. Un bloque de 24 rem

El encabezado, los avisos y el formulario van en `div.sign-in`, de ancho
máximo 24 rem: comparten el borde izquierdo y el aviso ya no es más ancho
que el formulario. El formulario conserva su ancho (P-33).

### D3. Centrado y aire arriba solo en pantallas anchas

`main` recibe la clase `sign-in-page` por `content_for :main_class`. Desde
40 rem, el bloque se centra en la columna de 48 rem y baja 2,5 rem más; en
la primera captura quedaba pegado arriba a la izquierda. A 375 px conserva
el margen del contenedor para que el formulario quede a la vista. Dentro
del bloque, todo sigue alineado a la izquierda (P-33 y «Botón»).

### D4. Orden y semántica

Nombre (`p.sign-in-product`), texto (`p.sign-in-intro`), `h1` «Iniciar
sesión», aviso si lo hay, formulario. El nombre y el texto presentan la
aplicación y el título nombra la tarea de la página (orden corregido por
Pablo el 07/12/2026). No es un `header`: sin
sesión no hay cabecera (`people-browsing`), y el título de la pestaña no
cambia.

## Risks / Trade-offs

- El nombre arriba del título suma una línea en móvil; a 375 × 812 el
  botón sigue a la vista (capturas de la tarea 3.2).

## Open Questions

Ninguna.

## Registro

### Registro de la implementación (07/12/2026, local, sin commit)

- **Documentos:** ticket, propuesta, diseño, tareas y delta de
  `sign-in-presentation` (dos requisitos `ADDED` y un `MODIFIED`).
  `openspec validate --all --strict`: 25 de 25.
- **Pruebas primero:** cinco ejemplos nuevos (tres de peticiones y dos de
  sistema). Cuatro fallaron por la razón esperada (sin bloque ni
  encabezado); el de «sin promesas» ya pasaba.
- **Implementación:** vista con el bloque `div.sign-in`, el nombre, el
  texto y el título; `main` con `sign-in-page`; reglas del bloque con los
  tokens existentes, sin `body.app`.
- **Desvíos:**
  - **Texto breve.** «Registro privado de feedback para líderes.» hizo
    fallar en `bin/ci` la prueba vigente de `sessions_spec` que prohíbe
    «registr» en el login. La prueba no se tocó; el texto pasó a
    «Feedback privado para líderes.», con el mismo sentido.
  - **Centrado desde 40 rem** (D3), después de ver la primera captura.
  - **Orden del encabezado.** Pablo lo corrigió el 07/12/2026: nombre,
    texto y título; las pruebas comprueban ese orden.
- **Gate:** `bin/bundler-audit update` en código 0 y `bin/ci` en código 0,
  con 704 ejemplos y 0 fallos. Con el orden corregido, una corrida terminó
  en código 1 tras 446 minutos: sus 39 fallas eran todas
  `InvalidSessionIdError` (Chrome cerró la conexión a mitad de la suite),
  sin aserciones fallidas; la corrida siguiente, sin cambios, terminó en
  código 0 con 704 ejemplos y 0 fallos.
- **Capturas (tarea 3.2):** ocho, en `~/Descargas/gl-21-capturas/`, fuera
  del repositorio, con `mediciones.json`: página inicial, foco en la
  contraseña, foco en el botón y aviso de fallo, a 1280 × 900 y 375 × 812,
  regeneradas con el orden corregido.
  Base descartable `growth_log_gl21_capturas` sin cuentas (los fallos usan
  correos ficticios), servidor aparte en el puerto 3021 y Chrome
  158.0.8127.36 sin interfaz; la base, el perfil y el servidor se
  eliminaron.
- **Foco inicial en las capturas (07/12/2026).** En la primera captura a
  1280 px el correo tenía el cursor, pero no el contorno. No era la
  interfaz ni el ancho: Chrome sin interfaz no le da el foco a la ventana
  hasta una interacción (`document.hasFocus()` en `false`), y sin foco
  `:focus-visible` no aplica al `autofocus`; en una primera carga pasa igual
  a 375 px, que se veía bien solo porque llegaba después de clics. Con la
  ventana enfocada (foco emulado de Chrome, o después de una interacción),
  el contorno aparece en la primera carga. El script de capturas emula una
  ventana enfocada (`Emulation.setFocusEmulationEnabled`), sin cambiar la
  página, y registra `document.hasFocus()` y `:focus-visible` en
  `mediciones.json`; las ocho capturas se regeneraron y todas muestran el
  contorno. La prueba de sistema del foco inicial sigue en verde.
- **Pendiente:** la publicación y el archivo (grupo 4), cada paso con su
  autorización. GL-21 ya figura en el plan (0.5) y sus pedidos están
  registrados (M694).

### Conformidad visual (07/12/2026, tarea 3.2)

- **Veredicto de Pablo:** conforme, con observaciones menores no
  bloqueantes.
- **Observación menor, no bloqueante:** en escritorio queda bastante
  espacio en blanco; la composición se ve ordenada. Sin cambios.
- **Alcance de la revisión:** las ocho capturas regeneradas y
  `mediciones.json`, en `~/Descargas/gl-21-capturas/`, fuera del
  repositorio: página inicial, foco en la contraseña, foco en el botón y
  aviso de fallo, a 1280 × 900 y 375 × 812.
- **Foco:** todas muestran el foco visible, en los dos tamaños y en todos
  los estados. La captura usa la emulación de ventana enfocada de Chrome
  sin interfaz (`Emulation.setFocusEmulationEnabled`); no hubo cambios en
  la página ni en sus estilos, y la aplicación y las pruebas quedaron sin
  cambios.
- **Se conservan:** la prueba de sistema del foco inicial sigue en verde, y
  la evidencia de `bin/ci` en código 0, con 704 ejemplos y 0 fallos
  (tarea 3.1).
