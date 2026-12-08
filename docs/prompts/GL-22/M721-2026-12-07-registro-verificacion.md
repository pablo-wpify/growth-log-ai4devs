# M721. Registrar la verificación de GL-22 (tareas 1.5 y 3.1)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | registro de la verificación |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `27e69502975e4b837e7bd0fe8980efa18b348450c06da78c3c5a9b6d5ec5c611` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M721 | 2026-12-07 20:10:50 |

**Numeración:** M721, por posición en la transcripción. M722, sin
registro propio, preparó el stage de GL-22 (15 archivos).

## Texto original

````text
Autorizo actualizar únicamente las tareas 1.5 y 3.1 y el registro del diseño de GL-22 con los resultados de verificación informados.

Registrá las dos corridas de bin/ci por separado: la primera terminó con código 1 y un fallo intermitente en spec/system/people_listing_spec.rb, ajeno a GL-22; la segunda terminó con código 0, 724 ejemplos y 0 fallos. Incluí también las 20 pruebas específicas de GL-22 en verde, zeitwerk:check en verde y bundler-audit update en código 0.

No cambies código ni otros registros. No hagas stage, commit, push ni deploy.
````

## Resultado registrado

- **Tareas 1.5 y 3.1:** marcadas con los resultados de M720, con las dos
  corridas de `bin/ci` por separado.
- **Diseño:** sección «Verificación local de la versión OAuth».
- **Sin hacer:** cambios de código u otros registros, stage, commit, push
  ni deploy.
