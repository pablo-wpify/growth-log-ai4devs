# M865. Registro de la publicación de GL-27 y GL-29

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-29` |
| Tipo | registro documental |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `c5f85590f0a304d8784f6278289bcee0b55c4ae73d43120f4e012e44b276d4e3` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M865 | 2026-12-09 18:14:16 |

**Numeración:** M865, por posición en la transcripción, el siguiente
después de M864. Se registra en el mismo paso, como M848.

## Texto original

````text
Registrá M861 a M864 y los resultados de CI que informó Pablo para GL-27 y GL-29.

En el checkout de Growth Log, leé las instrucciones y revisá el estado y los diffs. Verificá cada mensaje contra la transcripción: número, hora, texto literal y SHA-256. No inventes texto ni horas; no incluyas secretos ni informes del asistente como mensajes del usuario.

Registrá los resultados informados:
- GL-27, commit 643b6a1, run 48369908997: success; scan_ruby, scan_js, lint y test en success; 818 ejemplos, 0 fallos.
- GL-29, commit 4ecc443, run 48369969807: success; los cuatro jobs en success; 821 ejemplos, 0 fallos.

Actualizá la tarea 4.1 del ticket GL-29, la documentación de GL-27 y solo los README/filas de prompts que correspondan. No repitas pruebas de código, no consultes GitHub, no hagas stage, commit, push ni deploy, y no toques Render ni .claude/. Al final informá archivos y verificaciones documentales.

Dejá para otro paso la consulta del CI de 75d7255, el archivo de GL-29 y el despliegue final conjunto de GL-23 a GL-29.
````

## Resultado registrado

- **Registros:** M861 (con M862, reenvío idéntico), M863 (con M864,
  reenvío idéntico) y M865, verificados contra la transcripción: número,
  hora, texto literal y SHA-256.
- **CI anotado como resultado informado por Pablo:** [48369908997](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369908997) de `643b6a1`
  (GL-27) y [48369969807](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369969807) de `4ecc443` (GL-29), en `success` en los cuatro jobs,
  con 818 y 821 ejemplos y 0 fallos.
- **Documentos:** tarea 4.1 y estado de GL-29 (ticket, propuesta, diseño,
  tareas y plan), ticket de GL-27, README de esta etapa y de
  mantenimiento de pruebas, y sus filas de `prompts.md`.
- **Sin hacer:** pruebas de código, consultas a GitHub, stage, commit,
  push, deploy ni cambios en Render o `.claude/`.
