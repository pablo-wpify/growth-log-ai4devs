# M609. Evidencia visual de GL-18 (tarea 3.2)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-18` |
| Tipo | verificación visual |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `1d5c1f80663d932c83a9598bffbb3e92e433bf8bc4197fdc263a8f8dcc7a9d43` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M609 | 2026-12-06 13:37:53 |

**Numeración:** M609, por posición en la transcripción, con el mismo
procedimiento que M540 a M587 (las notificaciones automáticas de tareas no
se numeran).

## Texto original

````text
Prepará evidencia visual de GL-18 para que Pablo revise la tarea 3.2. Usá solo la app local y datos ficticios, nunca Render ni datos reales.

Capturá la ficha de administración de una persona activa y de una inactiva, ambas con su aviso correspondiente, en 1280 × 900 y 375 × 812: cuatro capturas en total. Comprobá que se vean la acción correcta («Dar de baja» o «Reactivar»), el estado y el aviso, y que no haya desplazamiento horizontal.

Para generar los avisos, usá datos locales descartables o un entorno aislado; no alteres datos compartidos. Si no podés hacerlo de forma segura, detenete y explicá qué falta. No hagas stage, commit ni push; no despliegues ni corras pruebas.

Guardá las capturas en una carpeta nueva dentro de ~/Descargas/ y reportá sus nombres, viewports y cualquier observación visual. No modifiques archivos del repositorio.
````

## Resultado registrado

- **Capturas:** cuatro en `~/Descargas/gl-18-3-2/`, fuera del
  repositorio: ficha activa e inactiva a 1280 × 900 y 375 × 812, con
  `mediciones.json`.
- **Entorno:** base descartable `growth_log_gl18_capturas` (verificada
  antes de escribir), servidor local aparte, solo datos ficticios y Chrome
  158.0.8127.36 sin interfaz. La base se eliminó al terminar; la base de
  desarrollo no se tocó.
- **Resultado:** acción, estado y aviso correctos; botones de 44 px; sin
  desplazamiento horizontal. Observaciones menores informadas a Pablo.
- **Sin cambios en el repositorio.**
