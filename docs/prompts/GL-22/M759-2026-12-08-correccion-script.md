# M759. Corrección del script de creación del administrador

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | corrección de un script local |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `e24aa2e0dc0059f7f10d618037bf2db535c34a7a3983d12f74ebf0be4b214925` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M759 | 2026-12-08 13:23:41 |

**Numeración:** M759, por posición en la transcripción, el siguiente
después de M758. Se registra en M768.

## Texto original

````text
Corrige el script local:
`/tmp/claude-1000/-home-pablo/04a64dec-05b5-4685-b5a8-1f31e32219c8/scratchpad/gl22-crear-administrador.sh`

No te conectes a Render ni a la base, y no ejecutes el script.

En el script:
1. Añade `DATABASE_URL` a la función `cleanup`.
2. Antes de invocar `env ... bin/rails`, exporta `DATABASE_URL="$GL_DB_URL"`.
3. Quita `DATABASE_URL="$GL_DB_URL"` de los argumentos de `env`; Rails debe recibirla heredada del entorno.
4. Conserva los demás controles y la solicitud oculta de la URL y de la contraseña. No escribas credenciales en el archivo.
5. Asegura que `cleanup` se ejecute al salir, incluso si se recibe Ctrl+C o TERM.

Después ejecuta solo `bash -n` sobre el script y revisa el diff. Confirma que la URL ya no aparece entre los argumentos de `env`, que se limpia al terminar y que no modificaste ningún archivo del repositorio. No ejecutes la tarea, no crees cuentas y no hagas cambios en Render, Git ni la base de datos.
````

## Resultado registrado

- **Script del scratchpad:** `DATABASE_URL` se exporta antes de invocar
  `env … bin/rails` y ya no figura entre sus argumentos; `cleanup` la
  elimina; `cleanup` corre al salir, y Ctrl+C y TERM terminan el script.
  `bash -n` sin errores; no se ejecutó.
- **Copia de Descargas:** sin tocar; se preguntó si reemplazarla. Pablo
  respondió «si» en M760 y se reemplazó con la versión corregida.
- **Sin hacer:** cambios del repositorio, Render, Git ni la base.
