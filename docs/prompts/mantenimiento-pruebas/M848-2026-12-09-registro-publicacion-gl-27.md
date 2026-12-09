# M848. Registro de la publicación de GL-27

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | mantenimiento de pruebas |
| Tipo | registro documental |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `cad72a7f0f4250480bee4ef55f30e70edf6067f5473532049a453902d69c2ab0` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M848 | 2026-12-09 11:46:30 |

**Numeración:** M848, por posición en la transcripción, el siguiente
después de M847. M847 (11:40:58), el análisis de I8 y T8.1, no pertenece a esta etapa
y queda sin registrar hasta que exista la etapa de I8. Se registra en el mismo paso porque el pedido lo indica.

## Texto original

````text
Actualiza el registro documental de GL-27 con su publicación y el resultado del CI.

Confirma la raíz del checkout, rama, HEAD, status y diffs; conserva cualquier cambio existente. Verifica en la transcripción los mensajes pendientes desde M843: número, hora, texto y hash. Registra solo mensajes fuente del usuario, no informes del asistente. Anota el CI del commit 65d59e5 como resultado informado por Pablo: run 48293159307, success en scan_ruby, scan_js, lint y test, con 793 ejemplos y 0 fallos. Aclara que es la primera corrida remota con el ajuste; la evidencia de estabilidad adicional es local, 200/200.

Actualiza el ticket de GL-27 y los índices de prompts que correspondan. No cambies código ni amplíes el alcance a los otros dos ejemplos. Ejecuta git diff --check, valida enlaces y OpenSpec aplicable. No hagas stage, commit, push, deploy ni cambios en Render o .claude/.

Al final informa los archivos y el estado de Git. Después retomamos el análisis de I8.
````

## Resultado registrado

- **Registros:** M843, M844 (con M845 y M846, reenvíos idénticos) y M848.
- **CI:** el run [48293159307](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48293159307) de `65d59e5`, en `success` en los
  cuatro jobs, con 793 ejemplos y 0 fallos, anotado como resultado
  informado por Pablo; primera corrida remota con el ajuste.
- **Documentos:** ticket de
  [GL-27](../../tickets/GL-27-estabilizar-prueba-invitaciones.md),
  README de esta etapa y fila de `prompts.md`.
- **Sin hacer:** código, los otros dos ejemplos del archivo, stage,
  commit, push, deploy ni cambios en Render.
