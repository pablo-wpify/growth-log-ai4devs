# M743. Validación local de la configuración de correo

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | revisión de código y validación local |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `d071f0018c324b4a6cac8b338c9b3d986b8da347a306f8bae4892e9905f387bf` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M743 | 2026-12-08 03:53:31 |

**Numeración:** M743, por posición en la transcripción, el siguiente
después de M742. Se registra en M746.

## Texto original

````text
En el checkout /home/pablo/code/ai4devs-entrega-1-pp, confirmá con pwd y git rev-parse --show-toplevel que estás en la raíz. Verificá que la rama sea feature/entrega-final-pp y HEAD d1206a4792586e77485685254bf4f94f0181287d.

Inspeccioná growth_log:correo:estado y growth_log:correo:oauth para confirmar que la primera solo informa presencia/faltantes y que la segunda valida OAuth sin enviar correo ni modificar datos. No despliegues, no uses Render y no ejecutes otras tareas.

Si ambas cumplen eso, pedime que ingrese interactivamente los valores que guardé en Render, sin eco en pantalla. No incluyas esos valores en comandos, salida, archivos ni logs. Ejecutá localmente:
- bin/rails growth_log:correo:estado
- bin/rails growth_log:correo:oauth

Al terminar, eliminá esas variables del entorno de la sesión. Informá solo códigos de salida y mensajes sanitizados; nunca valores de variables, tokens ni respuestas completas de Google. No envíes correos, no cambies delivery_ready y no modifiques Git.
````

## Resultado registrado

- **Revisión:** `growth_log:correo:estado` solo informa presencia o falta
  de variables; `growth_log:correo:oauth` solo canjea el token y
  comprueba `gmail.send`, sin enviar ni escribir datos.
- **Ingreso de valores:** el asistente no puede pedirlos sin eco; preparó
  un script fuera del repositorio, con `read -s`, para que Pablo los
  ingrese y las variables se borren al salir.
- **Sin hacer:** el asistente no ejecutó las tareas ni vio ningún valor.
