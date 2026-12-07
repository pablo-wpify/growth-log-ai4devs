# M691. Foco en la captura inicial de escritorio

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-21` |
| Tipo | verificación visual: diagnóstico |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `5e5fe56f47de6fe7010d8c627f3cb209dac63e9cfa26eed2ddb84a2c686e3722` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M691 | 2026-12-07 11:15:06 |

**Numeración:** M691, por posición en la transcripción, con el mismo
procedimiento que las etapas anteriores (las notificaciones automáticas de
tareas y las respuestas a preguntas de opción no se numeran).

## Texto original

````text
En GL-21, investigá y corregí esta discrepancia: en la captura inicial de escritorio a 1280 × 900, el campo Correo tiene el cursor, pero no muestra el contorno de foco que sí se ve en las demás capturas.

Asegurá que el foco por teclado se vea también a 1280 px, sin cambiar el orden ni el contenido del login, la autenticación ni otras pantallas. No agregues un arreglo exclusivo para las capturas: verificá el comportamiento real en el navegador. Si la diferencia se debe a cómo se genera la captura y no a la interfaz, explicalo y ajustá la captura para representar correctamente el foco por teclado.

Volvé a mostrar las capturas iniciales de 1280 × 900 y 375 × 812, el diff y git status --short. No hagas stage, commit, push ni deploy.
````

## Resultado registrado

- **Diagnóstico:** el login no tenía defecto. Chrome sin interfaz no le
  da el foco a la ventana hasta una interacción (`document.hasFocus()` en
  `false`), y sin foco `:focus-visible` no aplica al `autofocus`; en una
  primera carga pasa también a 375 px. Con la ventana enfocada (foco
  emulado o después de un clic), el contorno aparece en la primera carga.
- **Ajuste:** solo en el script de capturas, fuera del repositorio:
  emulación de ventana enfocada (`Emulation.setFocusEmulationEnabled`) y
  registro de `document.hasFocus()` y `:focus-visible`. Las ocho capturas
  se regeneraron y todas muestran el foco.
- **Repositorio:** solo la nota del diseño; la aplicación y las pruebas
  no cambiaron. La prueba de sistema del foco inicial sigue en verde.
- **Sin hacer:** stage, commit, push ni deploy.
