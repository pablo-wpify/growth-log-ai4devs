# M767. Cierre de la documentación con el deploy y la prueba en producción

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | actualización documental |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `0dbdabd14174cb13524e12ce5c1120df963da4536e3c0e15c312875dd7889cbf` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M767 | 2026-12-08 16:47:26 |

**Numeración:** M767, por posición en la transcripción, el siguiente
después de M766. Se registra en M768.

## Texto original

````text
Cerrá la documentación de GL-22 con el resultado de la prueba controlada y del deploy. No hagas cambios de código.

Primero ubicate en la raíz del checkout existente de Growth Log y confirma con `pwd` y `git rev-parse --show-toplevel`. Revisa rama, HEAD y `git status --short`; conserva todos los cambios preexistentes.

Hechos confirmados por Pablo:
- El commit `a721699c601b8c1a747cc4162a3a55e2fb8d7472` pasó CI: 741 ejemplos, 0 fallos; todos los jobs terminaron en success.
- El primer deploy de ese commit falló en `bin/render-build.sh`: la tarea demo encontró dos cuentas fuera del conjunto demo y no creó ni modificó registros.
- Pablo quitó `GROWTH_LOG_DEMO_INSTANCE` de Render y el deploy posterior terminó con éxito.
- Después del deploy, la persona invitada ingresó el código, eligió contraseña, activó la cuenta e inició sesión en Personas. La página mostró que todavía no tenía personas asignadas.
- La invitación usada ya fue consumida. No incluir su código, contraseñas ni otros secretos en documentos.
- Esta evidencia confirma el flujo de envío y aceptación en producción. No afirmar que se ejecutaron `growth_log:correo:estado` o `growth_log:correo:oauth` desde Render: no hay Shell en el plan.

Actualiza los documentos pertinentes de GL-22 y el plan para reflejar estos hechos. Marca como completadas solo las tareas cuyos criterios estén respaldados por esta evidencia; conserva abiertas las que exijan comprobaciones distintas. Registra el resultado del deploy fallido, la eliminación de la variable y el deploy exitoso con precisión, sin inventar fechas, IDs ni números de mensaje. Si registras mensajes en `docs/prompts/`, determina su número y hora desde la transcripción disponible; no los adivines.

Luego ejecuta `git diff --check` y `openspec validate --all --strict`. No corras pruebas de nuevo. No hagas stage, commit, push ni deploy, y no envíes invitaciones. Al final informa qué documentos cambiaste, qué tareas quedaron abiertas o cerradas, verificaciones y estado de Git.
````

## Resultado registrado

- **Tareas cerradas:** 3.5, 3.6, 4.1 y 4.2, con lo informado por Pablo:
  primer deploy de `a721699` fallido por la tarea demo, que se negó sin
  crear ni modificar registros; `GROWTH_LOG_DEMO_INSTANCE` quitada de
  Render; deploy siguiente exitoso; invitación aceptada y sesión
  iniciada en producción.
- **Abiertas:** 3.2 y 3.3, porque las tareas de correo no se ejecutaron
  desde Render, y 4.3 (archivo).
- **Documentos:** tareas, diseño, ticket, `docs/desarrollo.md` y plan de
  la entrega final. `git diff --check` en código 0 (tras quitar una línea
  en blanco final del diseño) y `openspec validate --all --strict` en 25
  de 25.
- **Sin hacer:** pruebas, cambios de código, stage, commit, push, deploy ni envíos.
