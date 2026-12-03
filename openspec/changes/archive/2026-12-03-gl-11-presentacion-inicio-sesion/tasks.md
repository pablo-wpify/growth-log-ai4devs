# Tasks

El trabajo tiene dos fases:

- **Fase documental (grupo 0):** ticket, propuesta, spec, diseño,
  validación y revisión de Pablo. Pedida en M236.
- **Implementación y verificación (grupos 1 a 4):** autorizadas por Pablo
  en M240, sin commit, publicación ni deploy. Las pruebas se escriben primero y se
  ven fallar por la razón esperada.

## 0. Fase documental

- [x] 0.1 Proponer GL-11 en el plan (secciones 2, 3, 5, 6 y 9, única fuente) y preparar el ticket. Evidencia: 15/11/2026, M236
- [x] 0.2 Preparar la propuesta, el diseño, la capability nueva `sign-in-presentation` y estas tareas. Evidencia: 15/11/2026, M236
- [x] 0.3 Ejecutar `openspec validate --all --strict` y registrar el resultado. Evidencia: 15/11/2026, M236 (ver su registro)
- [x] 0.3b Ajustes de redacción H1 a H7 de la revisión de M238. Evidencia: 15/11/2026, M239
- [x] 0.4 Decisión explícita de Pablo sobre P-32 (referencia sin mock del login). Evidencia: aprobada en M240 (2026-11-15 14:37:22 UTC): las pantallas internas existentes, sin mock nuevo
- [x] 0.4b Decisión explícita de Pablo sobre P-33 (ancho del formulario). Evidencia: aprobada en M240: `max-width: 24rem` en escritorio y ancho fluido en pantallas más estrechas
- [x] 0.5 Aprobación explícita de Pablo para implementar. Evidencia: M240, autorización separada de P-32 y P-33 (ambas decididas en el mismo pedido), según el ticket, el diseño, la spec y las tareas revisadas; sin commit, publicación ni deploy

## 1. Pruebas primero

- [x] 1.1 Prueba de peticiones sobre la estructura (`spec/requests/sign_in_presentation_spec.rb`, 6 ejemplos):
  - etiquetas asociadas a sus campos;
  - aviso con `role="alert"` y `error-summary` antes del formulario, en el fallo y en el 429;
  - sin `aria-invalid`;
  - atributos de los campos sin cambios.
- [x] 1.2 Prueba en navegador a 1280 px y a 375 px (`spec/system/sign_in_presentation_spec.rb`, 9 ejemplos):
  - etiquetas encima de los campos;
  - campos de al menos 44 px, del mismo ancho y con el borde, radio y tipografía calculados del campo de la captura rápida;
  - botón «Iniciar sesión» debajo de la contraseña, alineado con el borde izquierdo de los campos y de al menos 44 px;
  - a 1280 px, formulario de 24 rem; a 375 px, del ancho del contenedor (según P-33);
  - sin desplazamiento horizontal, también con un aviso;
  - foco: al cargar, el correo es el elemento activo por `autofocus` y su contorno calculado es sólido, de 3 px, del color de `--focus` y con 2 px de separación; tras Tab y Tab, la contraseña y el botón muestran los mismos valores.
- [x] 1.3 Registrar, antes de cambiar la hoja, los estilos calculados de los campos, etiquetas, botones y resumen de errores de la captura rápida y de la edición de una entrada, a 1280 px y a 375 px, como referencia de las pantallas internas. Evidencia: 19 selectores, en 8 estados (las dos pantallas, con y sin errores, a 1280 y 375 px), con una herramienta no versionada en `tmp/gl11/`
- [x] 1.4 Ver fallar 1.1 y 1.2 por la razón esperada y registrarlo. Evidencia: 13 de 15 fallaron (sin `sign-in-form`, sin `.field` ni `error-summary`, etiquetas en línea y desbordamiento a 375 px). Las 2 que pasaban son de conservación (atributos; sin estilos en línea ni cabecera). El foco del correo y la contraseña ya cumplía por la regla global

## 2. Implementación

- [x] 2.1 Clases en `app/views/sessions/new.html.erb`, sin cambiar helpers, nombres, atributos ni el orden de los campos.
- [x] 2.2 Reglas en `app/assets/stylesheets/application.css` con los tokens existentes, sin estilos en línea. Todas dentro de `.sign-in-form`; la regla de `.entry-form` no se tocó

## 3. Verificación

- [x] 3.1 Pruebas nuevas en verde; las existentes de `authentication`, navegación, CSRF y el E2E en verde sin modificarlas. Evidencia: 15 de 15; `bin/ci` corrió las 383 pruebas, con 0 fallos
- [x] 3.1b Estilos de las pantallas internas sin cambios: los estilos calculados registrados en 1.3 son iguales después del cambio. Evidencia: los JSON de antes y después son idénticos byte a byte
- [x] 3.2 `bin/bundler-audit update` y `bin/ci` con código 0. Evidencia: 15/11/2026 15:26 UTC (M242), con GL-12 en el árbol: `bin/ci` con código 0, auditoría sin vulnerabilidades y 383 ejemplos sin fallos. **Antes, bloqueada (M240):** `bin/ci` terminó con código 1 solo por la auditoría de gemas. Hay avisos nuevos en `msgpack` 1.8.6 (CVE-2026-126366) y en `puma` 8.0.2 (siete GHSA), ajenos a GL-11: `Gemfile.lock` no cambió. Pasaron estilo (sin ofensas), Importmap, Brakeman (0 avisos) y RSpec (383 ejemplos, 0 fallos). Actualizar gemas queda fuera de este cambio y lo decide Pablo
- [x] 3.3 Comprobación manual de Pablo en local a 1280 px y a 375 px, con un aviso de error, incluida una mirada a la captura rápida y a la edición de una entrada para confirmar que no cambiaron.
  - **Revisión de la evidencia (M244, 15/11/2026): sin cubrir.**
    - M236 describe el formulario anterior a GL-11, es decir, el problema.
    - Las capturas de M237 son de GL-10, de antes del deploy de GL-11.
    - Después de M240, Pablo no aportó capturas ni declaró ninguna comprobación.
    - Lo de M242 (tarea 4.3) es una verificación del agente en la demo: sin aviso de error en Render y sin mirada a las pantallas internas.
  - **Falta:** que Pablo mire `/session/new` a 1280 y 375 px, también con el aviso de un intento fallido, y que revise la captura rápida y la edición de una entrada para confirmar que no cambiaron. Si la comprobación se hace en la demo en lugar de en local, hay que ajustar el texto de esta tarea.
  - **Diferida (M245, 15/11/2026):** por decisión de Pablo, la revisión manual se hace al cierre de la entrega final, cuando la interfaz sea definitiva. La tarea sigue sin marcar y GL-11 sigue sin archivar hasta entonces.
  - **Aclaración (M540, 03/12/2026):** GL-13 cambió a propósito, después de GL-11, el borde de los campos, el foco y el botón común de la captura rápida y de la edición de una entrada, y GL-15 sumó su formulario. Por eso «confirmar que no cambiaron» significa que GL-11 no introdujo regresiones respecto del diseño vigente aprobado en GL-13 y GL-15: el login comparte los estilos actuales de los campos, el foco y el botón común, y la captura rápida y la edición conservan su presentación aprobada. Lo que registró M244 no cambia.
  - **Dependencias (M540):** cumplidas para la comprobación local. GL-13, GL-15, GL-14 y GL-17 están archivados, y GL-04 está implementado, publicado y archivado en esta rama (T1.2 y T1.3). T1.2 sigue sin despliegue en producción por ADR-8. Entorno local preparado con datos ficticios; falta la comprobación y el veredicto de Pablo.
  - **Evidencia (M558, 03/12/2026): conforme, por veredicto de Pablo.** Comprobación local en HEAD `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3`, con Chrome 158.0.8127.36 y datos ficticios.
    - Login sin aviso, a 1280 × 900 y 375 × 812: foco inicial visible en Correo; a 1280, Tab pasa a Contraseña y después al botón, siempre con contorno terracota de 3 px y separación de 2 px.
    - Un intento fallido con datos ficticios: alerta genérica con `role="alert"`, correo conservado, contraseña vacía, ningún campo marcado y sin desplazamiento horizontal. El aviso mide 736 × 50 px a 1280 y 343 × 50 px a 375; el formulario, 384 × 220 px y 343 × 220 px. Pablo acepta ese ancho.
    - Captura rápida y edición de una entrada en los dos tamaños: sin desplazamiento horizontal ni regresiones visuales atribuibles a GL-11, con los campos y el botón común en los estilos vigentes de GL-13 y GL-15. Revisión sin guardar ni enviar formularios internos.
    - El paso opcional de «demasiados intentos» no se hizo. Capturas `manual-01` a `manual-14` en `~/Descargas/gl-11-3-3/manual/`, fuera del repositorio; detalle y salvedades en el registro del diseño.
- [x] 3.4 Registrar en el diseño lo ejecutado, los desvíos y lo pendiente.

## 4. Publicación y cierre (cada paso con su autorización)

- [x] 4.1 Commit, push y PR contra `feature/entrega-2-pp`; CI remoto con enlace y SHA. **Parcial (M242):** commit `4e5c3ef` pusheado directo a `feature/entrega-2-pp` (sin PR, no autorizado); CI [43730010839](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43730010839) sobre `cad6afe` en `success`
  - **Resolución (M560, 03/12/2026): supersedida; no ejecutada según el criterio original.** La marca indica que la tarea quedó cerrada administrativamente, no que se hayan hecho el PR ni el merge. En M242 se pusheó `4e5c3ef` directamente a `feature/entrega-2-pp`, sin PR y sin autorización. Esa rama está cerrada y un PR ya no tiene destino útil. El CI [43730010839](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/43730010839) sobre `cad6afe` se conserva como evidencia citada por M242, sin volver a consultarlo. Esta resolución no acepta ni autoriza retroactivamente ese push: sigue registrado como no autorizado.
- [x] 4.2 Merge.
  - **Resolución (M560, 03/12/2026): no aplica.** No hubo PR ni merge. La marca indica que la tarea quedó cerrada, no que se haya hecho un merge.
- [x] 4.3 Deploy manual en Render, si Pablo lo decide, y comprobación en la demo. Evidencia (M242): deploy manual en Render de `cad6afe` (15/11/2026, Live). En `/session/new`, medido a 1280 y 375 px en iframes del mismo origen:
  - formulario de 384 px (24 rem) a 1280 px y de 339 px (el ancho del contenedor) a 375 px;
  - etiquetas encima de los campos y alineadas con ellos;
  - campos de 44 px;
  - botón debajo de la contraseña, alineado, de 44 px;
  - foco sólido de 3 px `rgb(10, 88, 202)`, con 2 px de separación, en el correo (`autofocus`), la contraseña y el botón;
  - sin desplazamiento horizontal y sin cabecera.
  Sin iniciar sesión. La comprobación manual de Pablo (3.3) sigue pendiente
- [x] 4.4 Archivo del cambio.
  - **Evidencia (M561, 03/12/2026):** `openspec archive gl-11-presentacion-inicio-sesion -y` movió el cambio a `openspec/changes/archive/2026-12-03-gl-11-presentacion-inicio-sesion/` y aplicó el delta: spec nueva `openspec/specs/sign-in-presentation/spec.md`, con sus 8 requisitos. El Purpose provisorio se reemplazó por el definitivo. `openspec validate --all --strict`: 23 de 23, código 0. Sin commit ni push.
