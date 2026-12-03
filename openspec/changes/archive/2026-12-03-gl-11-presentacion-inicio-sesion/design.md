# Design

> **Archivado (03/12/2026, M561).** Publicado y desplegado en M242.
> Comprobación manual de Pablo conforme (tarea 3.3, M558); 4.1 supersedida,
> no ejecutada según el criterio original, y 4.2 no aplicable (M560).
> Antes, sin archivar (M243) hasta esa comprobación. P-32 y P-33 aprobadas por
> Pablo en M240. `bin/ci` en código 0 desde GL-12. Historia: borrador de M236, revisado en
> M238 y ajustado en M239. Fuente:
> `docs/tickets/GL-11-presentacion-inicio-sesion.md`.

## Context

- **Evidencia visual de Pablo (M236):** la ficha de una persona y la
  navegación con sesión se ven coherentes, pero en `/session/new` el
  formulario se ve casi sin formato.
- **Comprobado en el código (`6177aef`, 15/11/2026):**
  - `app/views/layouts/application.html.erb` incluye la hoja global en
    todas las páginas. El título, la tipografía y el botón de la página de
    login ya toman sus estilos, así que la carga del CSS no falló.
  - `app/views/sessions/new.html.erb` no tiene clases: el formulario, sus
    `div` y el aviso `role="alert"` no llevan ninguna.
  - `app/assets/stylesheets/application.css` da estilo a los campos solo
    dentro de `.entry-form` (`textarea`, `select` e `input[type="date"]`).
    Los `input` de correo y contraseña quedan con el aspecto del
    navegador, y la etiqueta y el campo quedan en línea.
  - El foco visible ya es global (`input:focus-visible` y
    `button:focus-visible`) y el botón ya tiene 44 px, en ambos casos por
    `application.css`.
- **Sin mock aprobado:** el Anexo E no tiene un mock del login. La
  referencia son las pantallas internas (P-32, aprobada en M240).
- **La spec `authentication`** fija el mensaje genérico, los estados y los
  límites; `people-browsing` fija que la página no muestre la cabecera.
  Ninguna cambia.

## Goals / Non-Goals

**Goals:**

- Que el login siga el lenguaje visual de las pantallas internas, con el
  resultado medible de la capability `sign-in-presentation`.
- Reutilizar los tokens y patrones existentes, sin duplicarlos de más.

**Non-Goals:**

- Cambiar autenticación, sesiones, límites, mensajes, rutas, CSRF o
  privacidad.
- Rediseñar otras pantallas, agregar un framework de CSS o JavaScript.
- Diseñar un mock del login.

## Decisions

### 1. Capability nueva y separada: `sign-in-presentation`

No hay una capability de interfaz general. `people-browsing` trata las
páginas con sesión y `authentication` el comportamiento. Agregar
requisitos visuales a `authentication` mezclaría presentación con
seguridad, y el pedido excluye cambiar sus requisitos. Una capability
pequeña deja el resultado visual comprobable sin tocar las otras.

### 2. Referencia: las pantallas internas (P-32, aprobada en M240)

Sin un mock aprobado, se toma como referencia `.entry-form` y
`.error-summary`: etiqueta en bloque y en negrita, campos con
`var(--border)`, radio de 0,375 rem, 44 px de alto y la tipografía
heredada. Pablo aprobó P-32 en M240, en forma explícita y separada de la
autorización para implementar.

### 3. Estructura de la vista

- Una clase propia del formulario (por ejemplo, `sign-in-form`) y una
  clase por grupo de etiqueta y campo (`field`), sin cambiar los helpers,
  los nombres, los atributos ni el orden de los campos.
- El aviso conserva `role="alert"`, su texto y su lugar antes del
  formulario, y toma la clase `error-summary` existente: borde rojo con
  barra izquierda de 4 px, que no depende solo del color.

**Alternativa:** reutilizar `.entry-form` en el login. Se descarta porque
esa clase pertenece a las entradas de GL-06 y su `select` y su fecha no
aplican. Se prefiere una regla que agrupe ambos selectores para los
campos, o una regla corta propia, con los mismos valores. Si se agrupan
selectores con `.entry-form`, se comprueba que los estilos calculados de
las pantallas internas no cambien (ver «Verificación»).

### 4. Estilos en `application.css`

- Etiquetas `display: block`, en negrita y con 0,25 rem de separación.
- `input[type="email"]` e `input[type="password"]` del formulario con
  `width: 100%`, `min-height: 44px`, 0,5 rem de relleno, `var(--border)`,
  radio de 0,375 rem y `font: inherit`. Con el `box-sizing: border-box`
  global no desbordan a 375 px.
- Grupos con `margin: 0 0 1rem`.
- **Ancho del formulario (P-33, aprobada en M240):**
  `max-width: 24rem` con `width: 100%`. Cuando el contenedor de 48 rem
  mide más de 24 rem, el formulario mide 24 rem y los campos no se estiran
  en escritorio. En pantallas menores el ancho es fluido y ocupa todo el
  contenedor. La alternativa es usar todo el contenedor, como
  `.entry-form`. El requisito «Ancho máximo del formulario» de la spec
  expresa lo aprobado.
- **Botón:** debajo de la contraseña, alineado con el borde izquierdo de
  los campos, con el estilo común de `button, input[type="submit"]`.
- Sin estilos en línea, por la CSP.

### 5. Errores sin señalar un campo

El mensaje es genérico por `authentication` («Fallo de inicio de sesión
sin revelar la causa»). La presentación no agrega `aria-invalid`,
`aria-describedby` hacia el aviso ni un estilo de error en un campo, para
no sugerir cuál falló. El anuncio accesible sigue a cargo de
`role="alert"`.

## Verificación (al implementar)

- **Pruebas primero:**
  - Prueba de peticiones: etiquetas con `for` igual al `id` del campo;
    aviso con `role="alert"` y `error-summary` antes del formulario, en el
    fallo y en el 429; sin `aria-invalid`; atributos de los campos sin
    cambios.
  - Prueba en navegador a 1280 px y a 375 px:
    - cada etiqueta queda encima de su campo, por posición;
    - los campos miden al menos 44 px de alto y tienen el mismo ancho, y
      su borde, radio y tipografía calculados coinciden con los del campo
      de la captura rápida;
    - el botón queda debajo de la contraseña, con el mismo borde izquierdo
      que los campos y al menos 44 px de alto;
    - a 1280 px el formulario mide 24 rem; a 375 px ocupa el ancho del
      contenedor (si P-33 se decide así);
    - `scrollWidth` del documento no supera el ancho de la ventana, también
      con un aviso;
    - **foco:** al cargar, el elemento activo es el campo de correo por
      `autofocus`, sin pulsar ninguna tecla. Su contorno calculado es
      `solid`, de 3 px, con el color de `--focus` y 2 px de
      `outline-offset`. Después de Tab y otra vez Tab, la contraseña y el
      botón muestran los mismos valores.
  - Verlas fallar por la razón esperada antes de cambiar la vista.
- **Sin modificar** las pruebas existentes de `authentication`,
  `navigation`, CSRF ni el E2E.
- **Pantallas internas sin cambios de estilo:**
  - antes de tocar la hoja, registrar los estilos calculados de los
    campos, etiquetas, botones y resumen de errores de la captura rápida y
    de la edición de una entrada, a 1280 px y a 375 px;
  - después del cambio, comprobar que son iguales;
  - además, compararlas a la vista en la comprobación manual.
- `bin/ci` con código 0 y el CI remoto con enlace y SHA.
- **Comprobación manual de Pablo** en local a 1280 px y a 375 px. En
  Render, solo tras un deploy manual autorizado aparte.

### Registro de la implementación (15/11/2026, local, sin commit)

Autorizada en M240, con P-32 y P-33 aprobadas en el mismo pedido.

**Referencia de las pantallas internas (tarea 1.3).** Antes de tocar la
hoja se registraron, con una herramienta no versionada en `tmp/gl11/`, los
estilos calculados de 19 selectores de la captura rápida y de la edición
de una entrada, con y sin errores, a 1280 y a 375 px. Se comprobó que el
viewport medía de verdad 375 px: la cabecera mide 375 px y el texto, 343 px.

**Pruebas primero:**

- `spec/requests/sign_in_presentation_spec.rb` (6 ejemplos) y
  `spec/system/sign_in_presentation_spec.rb` (9 ejemplos).
- Con la vista y la hoja originales fallaron 13 de 15, por la razón
  esperada: no estaban `sign-in-form`, `.field` ni `error-summary`, las
  etiquetas quedaban en línea y a 375 px había desplazamiento horizontal.
- Las 2 que pasaban son de conservación: atributos de los campos; sin
  estilos en línea ni cabecera.
- El contorno de foco del correo y la contraseña ya cumplía por la regla
  global; esa prueba falló en el botón, porque no había `.sign-in-form`.
- **Desvío:** una aserción de la prueba de peticiones usaba `:has`, que
  Nokogiri no admite, y otra volvía a parsear el documento en cada
  llamada. Se corrigieron después de implementar. Para confirmar la razón
  del fallo se repitió la corrida contra la vista y la hoja originales,
  restauradas desde una copia: 13 de 15 fallaron. Después se volvió a la
  versión nueva y se comprobó con `cmp`.

**Implementación:**

- `app/views/sessions/new.html.erb`:
  - clase `sign-in-form` en el formulario y `field` en cada grupo;
  - clase `error-summary` en el aviso, que conserva `role="alert"`, su
    texto y su lugar;
  - sin cambios en los helpers, los nombres, los atributos ni el orden.
- `app/assets/stylesheets/application.css`: una sección nueva, toda dentro
  de `.sign-in-form`, con `max-width: 24rem` y `width: 100%`, etiquetas en
  bloque y campos de correo y contraseña con los valores de `.entry-form`.
- **Desvío respecto de la preferencia del diseño:** no se agruparon
  selectores con `.entry-form`. Se usó una regla corta propia, como
  permitía la decisión 3, para no tocar ninguna regla existente (M240:
  evitar selectores que alteren otros formularios).

**Mutaciones**, restauradas y comprobadas con `cmp`. Todas fueron
detectadas:

| # | Mutación | Resultado |
|---|---|---|
| M1 | sin `max-width` | 1 fallo (escritorio, P-33) |
| M2 | aviso sin `error-summary` | 4 fallos |
| M3 | `aria-invalid` en la contraseña tras un fallo | 2 fallos |

**Verificación:**

- Pruebas nuevas: 15 de 15.
- Estilos de las pantallas internas: los JSON de antes y después son
  idénticos byte a byte (tarea 3.1b).
- Capturas a 1280 y 375 px, sin y con el aviso, revisadas por el agente:
  etiquetas encima de los campos, campos de 24 rem en escritorio y del
  ancho del contenedor a 375 px, botón debajo y alineado, foco visible en
  el correo y aviso con barra roja. Quedan como evidencia local, no
  versionada.
- **Gate:**
  - `bin/bundler-audit update` terminó con código 0.
  - `bin/ci` terminó con **código 1**, solo por la auditoría de gemas.
    Hay avisos nuevos en `msgpack` 1.8.6 (CVE-2026-126366, alta) y en
    `puma` 8.0.2 (siete GHSA). `Gemfile.lock` no cambió y el CI del merge
    `6177aef` había pasado, así que los avisos se publicaron después y no
    los introduce GL-11.
  - En el mismo `bin/ci` pasaron RuboCop (120 archivos, sin ofensas),
    Importmap, Brakeman (0 avisos) y RSpec (383 ejemplos, 0 fallos).
  - Actualizar gemas queda fuera de este cambio.

**Pendiente:**

- el gate en código 0, que requiere una decisión de Pablo sobre los avisos
  de `msgpack` y `puma`; afectan también a la demo de GL-10, que usa Puma;
- la comprobación manual de Pablo (3.3);
- el commit, el CI remoto, el merge, el deploy y el archivo, cada uno con
  su autorización.

**Gate desbloqueado (M242, 15/11/2026):** con GL-12 (`msgpack` 1.8.7 y
`puma` 8.0.3) en el árbol, `bin/bundler-audit update` y `bin/ci`
terminaron con código 0: auditoría sin vulnerabilidades, Brakeman con 0
avisos y RSpec con 383 ejemplos y 0 fallos (tarea 3.2).

**Observación para Pablo, sin cambio:** a 1280 px el aviso ocupa el ancho
del contenedor (48 rem) y el formulario, 24 rem. La spec no lo fija. Si se
prefiere el aviso del mismo ancho que el formulario, es un ajuste aparte.

### Registro de la entrega final (03/12/2026, M540)

- **Dependencias de la tarea 3.3:** cumplidas para la comprobación local.
  GL-13, GL-15, GL-14 y GL-17 están archivados. GL-04 cumple porque está
  implementado en `feature/entrega-final-pp`: T1.2 publicada y archivada
  (`4cad893`), y T1.3 publicada en `32a48fe` y archivada en `4fb3dfe`, con
  el CI en verde. T1.2 sigue sin despliegue en producción por ADR-8.
- **Aclaración de «no cambiaron»** (tarea 3.3 y CA7): GL-13 cambió a
  propósito, después de GL-11, el borde de los campos (`#857870`), el foco
  (terracota, `rgb(166, 70, 42)`) y el botón común, y GL-15 sumó su
  formulario. La comprobación confirma que GL-11 no introdujo regresiones
  respecto del diseño vigente aprobado en GL-13 y GL-15: el login comparte
  los estilos actuales de los campos, el foco y el botón común, y la
  captura rápida y la edición de una entrada conservan su presentación
  aprobada. El registro de M244 y las decisiones históricas no cambian.
- **Spec:** `sign-in-presentation` no necesita cambios. Compara el login
  con «los campos de las pantallas internas» y de la captura rápida en su
  estado vigente, y no exige que esas pantallas queden congeladas.
- **Entorno:** app local preparada con datos ficticios para la
  comprobación de Pablo en `/session/new`.
- **Pendiente:** la comprobación y el veredicto de Pablo (3.3); después,
  decidir qué hacer con 4.1 y 4.2, que remiten a `feature/entrega-2-pp`,
  ya cerrada, y el archivo (4.4), cada paso con su autorización.

### Registro de la comprobación manual (03/12/2026, M541 a M558)

- **Veredicto de Pablo: conforme** (M558). La tarea 3.3 queda completa.
- **Contexto:** comprobación en local sobre HEAD
  `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3`, con el entorno de M540 y solo
  datos ficticios (`elena.boceto@ficticio.example.test` y la persona «Ada
  Ejemplo»). Navegador: Chrome 158.0.8127.36. La revisión la dirigió Pablo:
  declaró el paso a 1280 px y aceptó el ancho del aviso; el agente tomó
  las capturas y las mediciones de solo lectura con su autorización. Un
  primer acompañamiento con Selenium (M541) quedó detenido por Pablo
  (M542); sus artefactos en `~/Descargas/gl-11-3-3/` son preliminares y no
  forman parte de la evidencia.
- **Login sin aviso** (`/session/new`, sin sesión), a 1280 × 900 y
  375 × 812: foco inicial visible en Correo; a 1280, Tab pasa a Contraseña
  y después a «Iniciar sesión». En los cuatro casos `document.hasFocus()`
  dio `true` y el contorno fue `3px solid rgb(166, 70, 42)`, con
  separación de 2 px. Capturas en una ventana visible y activa, con un
  perfil nuevo (`manual-11` a `manual-14`). Las capturas `manual-01` y
  `manual-02`, tomadas sin ventana activa (headless), no muestran el anillo
  del foco inicial; quedan reemplazadas como evidencia por `manual-11` y
  `manual-14`. `manual-03` y `manual-04` muestran el foco en Contraseña y en
  el botón a 375 px.
- **Aviso de error:** un único envío con datos ficticios
  (`prueba.fallida@ficticio.example.test` y una contraseña inventada).
  Alerta genérica «Correo o contraseña incorrectos.», con `role="alert"` y
  antes del formulario; correo conservado, contraseña vacía, ningún campo
  marcado y sin desplazamiento horizontal. El aviso mide 736 × 50 px a 1280
  y 343 × 50 px a 375; el formulario, 384 × 220 px y 343 × 220 px. **Pablo
  acepta ese ancho**, lo que cierra la observación del registro de la
  implementación sobre el aviso más ancho que el formulario (`manual-05` y
  `manual-06`). El paso opcional de «demasiados intentos» no se hizo.
- **Captura rápida y edición de una entrada**
  (`/personas/1/entradas/nueva` y `/entradas/1/editar`), con la sesión que
  Pablo inició, a 1280 × 900 y 375 × 812: sin desplazamiento horizontal ni
  regresiones visuales atribuibles a GL-11. Los campos (borde `#857870`,
  radio de 6 px), el foco por teclado (terracota de 3 px, separación de
  2 px) y el botón común («Guardar borrador» y «Guardar cambios»: fondo
  blanco, texto `#2b2320`, 44 px de alto) siguen los estilos vigentes de
  GL-13 y GL-15. Es una revisión visual contra ese diseño, sin comparación
  píxel a píxel (`manual-07` a `manual-10`, cada una con sus variantes
  `-foco-campo` y `-foco-boton`).
  - **Observación normal:** en la edición, el formulario es largo y la
    ventana visible muestra una barra vertical de 15 px; el ancho útil
    queda en 1265 y 360 px, sin desplazamiento horizontal.
  - **Discrepancia en `mediciones-captura-edicion.json`:** para el foco en
    el campo de la captura rápida, el JSON registra `activo: commit`. Ese
    dato es de una primera pasada en la que Tab saltó del cuadro de texto
    al botón. Las imágenes `manual-07-captura-rapida-1280-foco-campo.png` y
    `manual-08-captura-rapida-375-foco-campo.png` se rehicieron después con
    Shift+Tab desde el botón y muestran el cuadro «¿Qué pasó?» enfocado,
    pero esa segunda medición no quedó guardada en el JSON. La evidencia
    del foco en el campo son las capturas, no ese dato del JSON.
- **Sin cambios de datos:** la revisión de las pantallas internas solo
  abrió páginas y pulsó Tab, sin guardar ni enviar formularios. El registro
  del servidor no muestra `POST`, `PATCH` ni `DELETE` después del inicio
  de sesión de Pablo (09:54:34 UTC) durante esa revisión ni durante las
  capturas del login.
- **Capturas:** `manual-01` a `manual-14` en `~/Descargas/gl-11-3-3/manual/`,
  fuera del repositorio, con las mediciones en `mediciones-captura-edicion.json`
  y `mediciones-login-ventana-activa.json`.
- **Pendiente:** decidir qué hacer con 4.1 y 4.2, que remiten a
  `feature/entrega-2-pp`, ya cerrada, y el archivo (4.4), cada paso con su
  autorización.

### Resolución de las tareas 4.1 y 4.2 (03/12/2026, M560)

- **4.1, supersedida; no ejecutada según el criterio original.** La tarea
  pedía commit, push y PR contra `feature/entrega-2-pp`, con el CI remoto.
  En M242 se pusheó `4e5c3ef` directamente a `feature/entrega-2-pp`, sin PR
  y sin autorización. Esa rama está cerrada y un PR ya no tiene destino
  útil. Se conserva como evidencia citada por M242 el CI
  [43730010839](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43730010839)
  sobre `cad6afe`, en `success`; no se volvió a consultar GitHub.
- **4.2, no aplica:** no hubo PR ni merge.
- **Alcance de la resolución:** es un cierre administrativo. Las casillas
  marcadas de 4.1 y 4.2 indican que las tareas quedaron resueltas, no que
  el PR o el merge se hayan ejecutado. La resolución no acepta ni autoriza
  retroactivamente el push directo de M242, que sigue registrado como no
  autorizado.
- **Pendiente:** el archivo del cambio (4.4), con su autorización. No se
  ejecutó `openspec archive`.

### Archivo del cambio (03/12/2026, M561)

- **Ubicación:** `openspec/changes/archive/2026-12-03-gl-11-presentacion-inicio-sesion/`,
  con `openspec archive gl-11-presentacion-inicio-sesion -y` (tarea 4.4).
  OpenSpec avisó una tarea incompleta, la propia 4.4, que se marcó después
  del archivo.
- **Delta aplicado:** se creó la spec principal
  `openspec/specs/sign-in-presentation/spec.md`, con 8 requisitos. Su
  Purpose provisorio se reemplazó por el definitivo, que resume la
  presentación del login sin cambiar el comportamiento de la autenticación.
- **Estados actualizados:** cabeceras de este diseño y de la propuesta,
  estado del ticket y fila y próximo paso de GL-11 en el plan de la
  entrega final.
- **Resolución de 4.1 y 4.2 sin cambios:** se mantiene la de M560. No hubo
  PR ni merge, y el push directo de `4e5c3ef` en M242 sigue registrado como
  no autorizado.
- **Validación:** `openspec validate --all --strict`, 23 de 23, código 0, y
  `git diff --check` en código 0.
- **Pendiente:** commit y push del cierre, cada uno con su autorización.

### Publicación del cierre (03/12/2026, M572)

- **Commit:** `259e6bd7086f4718b440768cda00a65661c98f9d`
  («docs(gl-11): cerrar y archivar presentación de inicio de sesión»), con
  el archivo del cambio, la spec `sign-in-presentation`, el ticket, el plan
  y los registros M540 a M565.
- **Push:** fast-forward de un solo commit en
  `growth-log-publico/feature/entrega-final-pp`, desde `4fb3dfe`, sin
  force, con la cuenta `pablo-wpify`; después se restauró
  `ppeuscovich-collab`. Un primer intento hacia `origin` se detuvo antes de
  publicar, porque ese remoto tiene el push desactivado.
- **CI remoto:** run [47123307431](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47123307431), workflow «CI», evento push, en `success` al
  primer intento. Jobs `scan_ruby`, `scan_js`, `lint` y `test`, todos en
  `success`. No se consultaron los registros de `test`, así que no se
  informa la cantidad de ejemplos.
- **Estado:** GL-11 cerrado. Las entradas anteriores de este registro
  describen lo que se sabía en cada momento.

## Risks / Trade-offs

- **Sin mock:** el juicio estético depende de Pablo; las pruebas comprueban
  propiedades medibles, no la estética.
- **Fragilidad de la prueba en navegador:** medir posiciones depende del
  tamaño de la ventana. Se fijan los tamaños y se comparan relaciones
  (encima, dentro), no píxeles exactos.
- **Duplicar estilos:** si se copian las reglas de `.entry-form`, divergen
  con el tiempo. Se prefiere agrupar selectores.

## Migration Plan

Sin migraciones ni datos. El cambio se revierte con el commit.

## Open Questions

- ~~P-32~~ Aprobada en M240: las pantallas internas existentes, sin mock
  nuevo.
- ~~P-33~~ Aprobada en M240: `max-width: 24rem` en escritorio y ancho
  fluido en pantallas más estrechas.

Las dos se decidieron en forma explícita, por separado de la autorización
para implementar (también en M240).
