# M780. Captura de la ficha con «Otros líderes»

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-23` |
| Tipo | verificación visual: captura |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `3f72f70f823d3991c52a69404e370e409d4bff27a5126a7dd549df95360b905c` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M780 | 2026-12-08 20:35:01 |

**Numeración:** M780, por posición en la transcripción, el siguiente
después de M779. Se registra en M781.

## Texto original

````text
Generá una captura para revisar visualmente GL-23 / T4.2 y guardala en ~/Descargas/gl-23-otros-lideres-ficha.png.

Primero confirmá que estás en el checkout correcto de Growth Log. Usá la aplicación local y datos ficticios: la ficha debe mostrar «Otros líderes: …» debajo del rol y el equipo. La captura tiene que ser de la pantalla realmente renderizada, no una imagen recreada o una maqueta. Enmarcá la ficha de forma que se lean el encabezado y la nueva línea; evitá mostrar correos, contraseñas, códigos de invitación u otros datos personales.

No uses producción ni cambies datos reales. No edites código o documentación, no hagas stage, commit, push ni deploy. Si necesitás preparar datos, hacelo solo en un entorno local descartable. Si no podés obtener una captura real y segura, explicá qué te lo impidió y no fabriques una.

Al terminar, verificá que el archivo exista en Descargas y reportá la ruta y el tamaño de la imagen.
````

## Resultado registrado

- **Captura real:** una prueba de sistema fuera del repositorio, con
  Chrome sin interfaz y datos ficticios en la base de pruebas, abrió la
  ficha de «Ada Ejemplo» y guardó la pantalla renderizada en
  `/home/pablo/Descargas/gl-23-otros-lideres-ficha.png` (1280 × 757 px,
  73 300 bytes). Se ve «Otros líderes: Lara Líder y Zoe Líder» debajo del
  rol y el equipo; la prueba comprobó que no había correos en la página.
- **Sin hacer:** cambios de código o documentación, uso de producción,
  stage, commit, push ni deploy.
