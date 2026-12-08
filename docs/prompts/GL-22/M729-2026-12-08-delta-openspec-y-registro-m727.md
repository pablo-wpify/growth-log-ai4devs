# M729. Delta de OpenSpec alineado con M728 y registro de M727 (GL-22)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | ajuste del delta de OpenSpec y registro de prompts |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `f941ae393dd6935956551daf52ccb72b3e15c4b6dd4510158882d30c0e93a52e` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M729 | 2026-12-08 00:24:14 |

**Numeración:** M729, por posición en la transcripción, el siguiente
después de M728. Se registra en M730, que lo pidió.

## Texto original

````text
Antes del stage, alineá el delta de OpenSpec de GL-22 con la decisión M728: para este cambio se acepta el código enviado por POST como alternativa a revisar los logs del proxy. Aclará que los logs no se inspeccionaron y no cambies la política general de P-70.

Registrá también M727 con la numeración y los metadatos verificados desde la transcripción. No inventes hora ni hash. Conservá 3.4 como cerrada solo por la alternativa aprobada; no afirmes que se revisaron los logs. 3.2, 3.3 y 3.5 siguen abiertas y `delivery_ready=false`.

No cambies código ni pruebas. Conservá intacto el stage, no hagas stage, commit, push ni deploy. Al terminar, muestra el diff, confirma que el SHA del stage sigue igual y ejecuta `git diff --check` y `openspec validate --all --strict`.
````

## Resultado registrado

- **Delta de OpenSpec:**
  - «Envío bloqueado hasta verificar» remite, para este cambio, a un
    requisito nuevo: «Alternativa a la revisión de los logs del proxy».
  - El requisito nuevo da la condición por cubierta con el código por POST
    aceptado en M728, aclara que los logs del proxy de Render no se
    inspeccionaron, impide presentarlo como su revisión y deja la política
    general de P-70 sin cambios.
  - Se separó en un requisito aparte porque la validación estricta
    rechazaba el texto largo.
- **Registro de M727:** con el texto, la hora y el SHA-256 tomados de la
  transcripción. Se actualizaron el README de GL-22, la fila de
  `prompts.md` y la nota de M728 sobre M727.
- **Sin cambios:** la tarea 3.4 sigue cerrada solo por la alternativa; las
  tareas 3.2, 3.3 y 3.5 siguen abiertas y `delivery_ready` sigue en
  `false`. No se tocaron el código ni las pruebas.
- **Verificación:**
  - el SHA del stage, `d931aa02…5b19`, quedó igual;
  - `git diff --check` sin problemas;
  - `openspec validate --all --strict`: 25 de 25.
- **Sin hacer:** stage, commit, push ni deploy.
