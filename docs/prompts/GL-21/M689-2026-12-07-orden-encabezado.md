# M689. Orden del encabezado del login

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-21` |
| Tipo | corrección de la implementación |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `8f7c0794fe87d78f380721cb753e38cca3d4423d07c9e7e168d57ba0bd2e3544` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M689 | 2026-12-07 03:21:56 |

**Numeración:** M689, por posición en la transcripción, con el mismo
procedimiento que las etapas anteriores (las notificaciones automáticas de
tareas y las respuestas a preguntas de opción no se numeran).

## Texto original

````text
Corregí el orden del encabezado del login para que sea:
Growth Log
Feedback privado para líderes.
Iniciar sesión

Usá exactamente «Feedback privado para líderes.»: evita la ambigüedad de
«registro» y cumple la prueba vigente que prohíbe sugerir creación de cuentas.
Ajustá la prueba de presentación para comprobar este orden.

Regenerá las capturas actuales a 1280 × 900 y 375 × 812, con el estado inicial,
el foco por teclado y el aviso de error. Después corré bin/ci y git diff --check.
Mostrame las capturas, el diff y git status --short. No hagas stage, commit,
push ni deploy.
````

## Resultado registrado

- **Orden:** «Growth Log», «Feedback privado para líderes.» e «Iniciar
  sesión»; las pruebas de peticiones y de sistema comprueban ese orden.
- **Documentos:** ticket, propuesta, diseño y delta con el orden nuevo.
- **Capturas:** regeneradas en la base descartable, ya eliminada.
- **`bin/ci`:** una corrida terminó en código 1 tras 446 minutos, con 39
  fallas, todas `InvalidSessionIdError` (Chrome cerró la conexión), sin
  aserciones fallidas; la siguiente, sin cambios, en código 0 con 704
  ejemplos y 0 fallos.
- **Sin hacer:** stage, commit, push ni deploy.
