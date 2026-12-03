# M558. Registrar el cierre de la comprobación manual de GL-11 (tarea 3.3)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-11` |
| Tipo | registro documental del veredicto de Pablo |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `6b212702355aded4da948b00ef64dc29842d143abe61704ffd3e58a65b250277` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M558 | 2026-12-03 11:14:15 |

**Numeración:** M558, por posición en la transcripción, con el mismo
procedimiento que M540 (una notificación automática de tarea no se
numera). M541 a M557 son los pedidos de la comprobación manual: el
acompañamiento con Selenium y su detención (M541 y M542), la revisión en
modo manual y la declaración de Pablo sobre el paso a 1280 px (M543 a
M545), las capturas del login (M546 y M547), el envío fallido único y su
reenvío idéntico, que no se repitió (M548 y M549), la captura rápida y la
edición con la sesión que inició Pablo (M550 a M554) y el foco del login
en una ventana activa (M555 a M557). No tienen registro propio; su
resultado está resumido en el registro del diseño de GL-11.

## Texto original

````text
Registrá el cierre manual de GL-11, tarea 3.3, con el veredicto de Pablo: CONFORME.

Antes de editar, verificá que estás en feature/entrega-final-pp y que HEAD sigue en 4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3. Revisá el estado y los diffs actuales. Conservá todo el trabajo previo y ajeno a este registro. Si la rama o HEAD no coinciden, o si la tarea ya está marcada, detenete y reportalo.

Actualizá solo:
- openspec/changes/gl-11-presentacion-inicio-sesion/tasks.md: marcá 3.3 completa y agregá evidencia breve del resultado;
- el «Registro» de openspec/changes/gl-11-presentacion-inicio-sesion/design.md: agregá una entrada fechada con el contexto, resultados y evidencia;
- el nuevo registro del prompt en docs/prompts/GL-11/, usando el próximo identificador disponible según README.md;
- docs/prompts/GL-11/README.md y prompts.md, con la referencia en la sección correcta.

Incluí en la evidencia:
- comprobación local en HEAD 4fb3dfe…, Chrome 158.0.8127.36;
- login sin aviso a 1280 × 900 y 375 × 812: foco inicial visible en Correo; a 1280, Tab pasa a Contraseña y luego al botón con contorno terracota de 3 px y separación de 2 px;
- un intento fallido con datos ficticios: alerta genérica con role="alert", correo conservado, contraseña vacía, ningún campo marcado y sin desplazamiento horizontal;
- ancho del aviso: 736 × 50 px a 1280, 343 × 50 px a 375; formulario: 384 × 220 px y 343 × 220 px. Pablo acepta ese ancho;
- captura rápida y edición en ambos viewports: sin desbordamiento horizontal ni regresiones visuales atribuibles a GL-11; campos y botones comunes con los estilos actuales de GL-13/GL-15;
- revisión sin guardar ni enviar formularios internos; el registro del servidor no muestra POST, PATCH ni DELETE durante esa revisión;
- el paso opcional de «demasiados intentos» no se hizo;
- rutas y nombres de las capturas `manual-01` a `manual-14` en ~/Descargas/gl-11-3-3/manual/.

No afirmes comparación píxel a píxel con GL-13/GL-15. En la edición, anotá la barra vertical de 15 px como observación normal, sin desbordamiento horizontal.

Hay una discrepancia en mediciones-captura-edicion.json: para las capturas de foco en campo de la captura rápida, el JSON dice `activo: commit`, mientras que las imágenes muestran el campo enfocado. No presentes ese dato del JSON como evidencia del foco; registrá la discrepancia con transparencia y usá las capturas como evidencia visual.

Después ejecutá solo `git diff --check` y `openspec validate --all --strict`. No corras pruebas ni CI. No hagas stage, commit, push, archive, reset, checkout ni stash. No edites otros archivos. Al terminar, informá los archivos modificados, el diff y los resultados de ambas comprobaciones.
````

## Resultado registrado

- **Estado inicial:** rama `feature/entrega-final-pp`, HEAD
  `4fb3dfe7d4d1fcf385c7ad7d549b97e737cf62c3`, tarea 3.3 sin marcar, stage
  vacío y los cambios previos sin commit (M540 y otros) conservados.
- **Tareas:** 3.3 marcada completa, con una evidencia breve del veredicto
  de Pablo (conforme).
- **Diseño:** entrada nueva «Registro de la comprobación manual
  (03/12/2026, M541 a M558)», con el contexto, los resultados del login,
  del aviso de error y de las pantallas internas, la barra vertical de la
  edición como observación normal, la discrepancia de
  `mediciones-captura-edicion.json` (el foco en el campo de la captura
  rápida se acredita con las capturas, no con el JSON) y las rutas de las
  capturas `manual-01` a `manual-14` en `~/Descargas/gl-11-3-3/manual/`,
  fuera del repositorio. Sin comparación píxel a píxel con GL-13 ni GL-15.
- **Validación:** `git diff --check` y `openspec validate --all --strict`.
- **Sin hacer:** pruebas, CI, stage, commit, push ni archivo.
- **Pendiente:** decidir qué hacer con las tareas 4.1 y 4.2, que remiten a
  `feature/entrega-2-pp`, y el archivo (4.4), cada paso con su
  autorización.
