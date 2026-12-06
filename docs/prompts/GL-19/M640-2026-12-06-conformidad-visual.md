# M640. Conformidad visual de GL-19 (tarea 3.2)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-19` |
| Tipo | conformidad visual |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `47c215fb734edcbbf6f37f868ee43e8b406b84aad0ad92b52dc46c96e02e88c2` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M640 | 2026-12-06 16:36:40 |

**Numeración:** M640, por posición en la transcripción, con el mismo
procedimiento que M603 a M627 (las notificaciones automáticas de tareas no
se numeran).

## Texto original

````text
Registrá en GL-19 mi veredicto de conformidad visual para la tarea 3.2.

Mi veredicto: conforme, con observaciones menores no bloqueantes. Basé la revisión en las 14 capturas y mediciones compartidas de ~/Descargas/gl-19-3-2/: siete escenarios a 1280 × 900 y 375 × 812. Cubren el detalle del autor antes y después de compartir y revocar, el detalle y la ficha de la destinataria, y los listados antes y después de revocar. La evidencia muestra los estados y permisos esperados, sin desplazamiento horizontal de la página; los controles medidos tienen al menos 44 px y el foco por teclado es visible en ambos tamaños.

Dejá asentadas estas observaciones, sin tratarlas como bloqueantes:
- A 375 px, la tabla del resumen requiere desplazamiento horizontal dentro de su contenedor; la página no se desplaza horizontalmente. Ya ocurría antes de GL-19.
- La leyenda del selector ocupa dos líneas sobre el borde del fieldset a 375 px.
- La barra vertical y la tipografía del cuerpo corresponden a Chrome headless con un perfil nuevo.

Marcá únicamente la tarea 3.2 como completada en tasks.md y registrá el veredicto, el alcance de la revisión, la ubicación de las capturas y las observaciones en la sección de conformidad visual de design.md. No agregues las capturas al repositorio ni cambies código, otras tareas, el plan o registros históricos.

Después verificá git diff --check y openspec validate --all --strict. No corras pruebas, no hagas stage, commit, push ni archivo. Mostrame el diff y el estado de Git.
````

## Resultado registrado

- **Tareas:** 3.2 completa: conforme con observaciones menores no
  bloqueantes, según las capturas y las mediciones compartidas.
- **Diseño:** sección «Conformidad visual» con el veredicto, el alcance,
  la ubicación de las capturas, el entorno descartable ya eliminado y las
  tres observaciones (tabla del resumen a 375 px, leyenda del selector en
  dos líneas, y barra y tipografía de Chrome sin interfaz).
- **Validación:** `git diff --check` en código 0, revisión directa de
  espacios en `tasks.md` y `design.md` (se quitó una línea en blanco
  final agregada al editar) y `openspec validate --all --strict` en
  código 0.
