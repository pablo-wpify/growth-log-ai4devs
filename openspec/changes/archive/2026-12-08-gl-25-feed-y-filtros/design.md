# Design

> Publicado y archivado, no desplegado (09/12/2026). Conformidad
> visual de Pablo a 1280 px (M819); el móvil no se revisó. Publicado en
> `5adb46f`, con el CI remoto en verde según Pablo (4.1); no desplegado en
> producción por decisión de Pablo para esta entrega (4.2) y archivado
> (4.3, M823). Fuente:
> `docs/tickets/GL-25-feed-y-filtros.md`.

## Context

I6 del Anexo G (T6.1 y T6.2), sin decisiones nuevas que lo bloqueen. El
alcance de entradas de GL-19 ya decide qué puede leer cada cuenta, y las
specs vigentes prohibían el feed, los filtros de entradas y el destino
«Feedback» porque no existían. El mock 4 y el diseño de GL-13 (7.6)
describen el feed; los filtros por origen y persona quedaban sin decidir.

## Decisions

### D1. Alcance del feed

`policy_scope(FeedbackEntry)`: propias y compartidas vigentes (con la
asignación ligada activa y la persona activa, P-79 y P-80). Eso cumple
4.11, 5.4, 5.5, 5.7 y 5.10 sin reglas nuevas: una revocada o una de
asignación terminada salen del alcance, y una reasignación no las
devuelve. Los filtros solo recortan ese alcance.

### D2. Filtros del feed en el servidor, sin recargar (P-95)

Estado («Listas», por defecto; «Borradores», solo propios; «Todas»),
señal y dimensión viajan en la consulta (`estado`, `senal`, `dimension`).
El formulario GET apunta a un Turbo Frame de resultados con
`turbo-action="advance"`: la lista se reemplaza sin recargar la página y
la URL refleja los filtros. Un controlador de Stimulus envía el formulario
en cada cambio y oculta «Filtrar»; sin JavaScript, «Filtrar» recarga.
«Limpiar» recorre toda la página con Turbo, también sin recargar el
documento, para que los selectores vuelvan a sus valores. Valores
desconocidos se ignoran. Sin filtros por origen ni persona.

### D3. Orden y paginación (5.1, 5.8, P-97)

Fecha del hecho descendente, luego creación e id. 20 por página con
`offset`, «Anterior», «Siguiente» y «Página N de M»; los enlaces conservan
los filtros, y una página fuera de rango se lleva a la más cercana.

### D4. Filas y enlaces (5.3, P-84)

Fecha, persona, estado con las etiquetas vigentes («Lista · compartida con
N» en una sola consulta), señal, dimensión y el contexto recortado a 80
caracteres, como la cronología. La fila enlaza al detalle; la persona, a
su ficha solo si está en el alcance de personas de la cuenta (asignación
activa y persona activa). Las dos navegan fuera del frame.

### D5. Filtros de la ficha en el navegador (P-96)

Estado («Todos» por defecto, para no cambiar lo que hoy muestra la ficha;
«Listas», «Borradores»), señal y dimensión sobre las filas que el servidor
ya mostró, como la búsqueda de «Personas» (GL-14): sin formulario, sin
URL, ocultos sin JavaScript, con «Limpiar filtros» solo si hay alguno
activo y «Ninguna entrada coincide con los filtros». El resumen no cambia.

### D6. Cabecera con «Feedback»

El destino se suma para toda cuenta identificada, marcado como actual en
el feed. A 375 px:
- **Líder (dos destinos):** arriba el nombre de la aplicación, «Personas»
  y «Feedback»; abajo la cuenta y «Cerrar sesión», que ocupa las dos
  columnas de la derecha para que el nombre no se parta. Los destinos
  tienen menos relleno, para dejar lugar a la barra de desplazamiento.
- **Administradora (tres destinos):** no entran junto al nombre. Arriba
  el nombre, la cuenta y «Cerrar sesión»; un salto de línea baja los tres
  destinos a la segunda fila. En esa cabecera el prefijo «Sesión iniciada
  como» se oculta a la vista y sigue disponible para lectores de pantalla.

Las dos siguen en dos filas como máximo (M265, M444).

### D7. Specs

- `feedback-feed` (nueva): alcance, orden y estado por defecto, filtros,
  paginación, filas y estados vacíos.
- `people-browsing`: «Navegación con sesión» suma «Feedback»; «Solo
  lectura y sin funciones inexistentes» admite los filtros de la ficha;
  requisito nuevo «Filtros de la cronología de la ficha».
- `visual-language`: «Cabecera superior» muestra «Feedback».

## Risks / Trade-offs

- `offset` con `count` por página: suficiente para el volumen de la demo.
- En la cabecera angosta de una administradora, «Cerrar sesión» y la
  cuenta quedan antes que los destinos en la vista, pero después en el
  orden de tabulación del documento.

## Open Questions

Ninguna. La conformidad visual está registrada a 1280 px (tarea 3.2,
M819); el móvil no se revisó.

## Registro

### Implementación (08/12/2026, local, sin commit)

- **Decisiones:** antes de editar, una sola consulta con tres preguntas:
  filtros por origen y persona, alcance de los filtros de la ficha y
  tamaño de página. Pablo eligió las opciones recomendadas (P-95 a P-97).
- **Pruebas primero:** `spec/requests/feed_spec.rb` (16 ejemplos: alcance,
  estado por defecto, borradores propios, etiquetas, revocada, asignación
  terminada y reasignación, administradora, filtros, valores
  desconocidos, controles, sin resultados, vacío, paginación con filtros,
  página fuera de rango, enlaces y cabecera) y
  `spec/system/feed_and_filters_spec.rb` (2 ejemplos: el feed filtra sin
  recargar, con una marca en `window`, actualiza la URL y se limpia; la
  ficha filtra la cronología sin tocar el resumen). Antes de implementar
  fallaron las 18, porque no existía la ruta.
- **Cobertura:** `/feedback` en `route_protection_spec.rb` y en
  `authorization_coverage_spec.rb`, con el autor y otro líder asignado a
  la misma persona (4.11).
- **Pruebas existentes ajustadas:**
  - `navigation_spec.rb`, `visual_language_spec.rb` (peticiones y
    sistema): exigían que no hubiera «Feedback»;
  - `sessions_spec.rb`: buscaba «Sesión iniciada como …» en el HTML, que
    ahora tiene el prefijo en su propio elemento; compara el texto;
  - `people_administration_spec.rb`: el recorrido con Tab suma un paso
    por el destino nuevo.
- **Desvíos corregidos durante la implementación:**
  - «Limpiar» dentro del frame dejaba los selectores con sus valores
    viejos; pasó a recorrer toda la página con Turbo;
  - la clase `.button` le ganaba al atributo `hidden`; se agregó una regla
    para los botones de los filtros;
  - la cabecera de una administradora a 375 px desbordaba con tres
    destinos, y la de un líder partía el nombre; se resolvió como en D6,
    midiendo en el navegador con una prueba fuera del repositorio.
- **Verificación local:** pruebas afectadas en verde; `bin/bundler-audit
  update` en código 0; `bin/ci` final en código 0, con 773 ejemplos, 0
  fallos, sin infracciones y Brakeman sin advertencias; `openspec validate
  --all --strict` en 25 de 25. Una corrida intermedia falló en
  `spec/system/account_invitations_spec.rb[1:1]`, la prueba intermitente
  ya registrada en GL-22, que pasó 3 de 3 veces aislada.
- **Pendiente:** conformidad visual (3.2), commit, push y CI remoto (4.1),
  despliegue si Pablo lo decide (4.2) y archivo (4.3).

### Capturas y conformidad visual (tarea 3.2, M817 y M819)

- **Capturas (M817):** una prueba de sistema fuera del repositorio, con
  Chrome sin interfaz y datos ficticios en la base de pruebas, guardó a
  1280 × 757 px el feed con cuatro entradas, una recibida
  (`/home/pablo/Descargas/gl-25-feed.png`), y la ficha de «Ada Ejemplo» con «Listas» y «Positivo»
  aplicados a la cronología y el resumen sin cambios
  (`/home/pablo/Descargas/gl-25-ficha-filtros.png`). La primera versión mostraba los selectores con el
  estilo nativo; se les dio el campo de 44 px de «Personas» y se
  regeneraron. Las imágenes no se copiaron al repositorio.
- **Conformidad (M819):** Pablo dio su conformidad visual a las dos
  capturas de escritorio, a 1280 px.
- **Alcance:** solo escritorio a 1280 px. No se revisó en móvil, y no hay
  conformidad visual a 375 px; a ese ancho solo están las comprobaciones
  automáticas de la cabecera y del desplazamiento horizontal.
- **Pendiente, cada paso con su autorización:** commit, push y CI remoto
  (4.1), despliegue si Pablo lo decide (4.2) y archivo (4.3).

### Publicación y cierre sin despliegue (09/12/2026, tareas 4.1 y 4.2, M820 a M823)

- **Stage y commit (M820):** 31 rutas de GL-25; en `prompts.md`, solo su
  fila, separada con un parche aplicado con `git apply --cached`. Commit
  `5adb46f` («feat(gl-25): agregar feed y filtros de feedback»).
- **Push (M821):** `e7f8e73..5adb46f` en
  `growth-log-publico/feature/entrega-final-pp`, sin force, con la cuenta
  `pablo-wpify`.
- **CI remoto, según informó Pablo (M823):**
  [48213696649](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48213696649),
  en `success`: `scan_ruby`, `scan_js`, `lint` y `test` en success, con
  773 ejemplos y 0 fallos.
- **Decisión de Pablo (M823):** GL-25 no se despliega ahora. La tarea 4.2
  se cierra para esta entrega como decisión de alcance; el despliegue
  puede reconsiderarse después. Está publicado y con el CI en verde, pero
  **no está en producción**.
- **Archivo (4.3, M823):** `openspec archive gl-25-feed-y-filtros -y`
  creó la spec `feedback-feed` y aplicó los cambios a `people-browsing` y
  `visual-language` (7 agregados y 3 modificados). El Purpose de la spec
  nueva quedó con el texto provisorio y la validación estricta lo
  rechazó; se escribió el Purpose a partir de la propuesta, sin cambiar
  requisitos, y dio 25 de 25.
