# M724. Sumar GL-22 al plan de la entrega final (tarea 0.5)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | plan de la entrega final y registro de prompts |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `73ff35417f4abbc44d7221785bd9643425b771a78eaadd2bf8002a75a0617bef` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M724 | 2026-12-07 21:33:24 |

**Numeración:** M724, por posición en la transcripción, el siguiente
después de M723.

## Texto original

````text
Autorizo completar únicamente la tarea 0.5 de GL-22 en docs/plan-entrega-final.md, actualizando su estado y ubicándolo en la secuencia e ID elegidos según corresponda. Reflej(a) que la versión OAuth está implementada y verificada en local, sin commit; registra correctamente las dos corridas de bin/ci y conserva delivery_ready = false. No incluyas secretos ni valores de correo personales. Revisá las dependencias contra los documentos actuales, sin corregir otros datos del plan.

Registrá este pedido como el siguiente mensaje de GL-22, con su texto literal y SHA-256 según la transcripción; actualizá el README de GL-22 y la fila correspondiente de prompts.md.

Conservá sin cambios lo que ya está en el stage y agregá solo los documentos de este paso. Verificá git diff --cached --check, openspec validate --all --strict y mostrame el diff staged y git status --short. No hagas commit, push ni deploy.
````

## Resultado registrado

- **Plan de la entrega final:** fila 10 de la sección 2, con el estado
  «implementado y verificado en local, sin commit», las dos corridas de
  `bin/ci` por separado y `delivery_ready` en `false`; nota de la
  introducción; GL-22 en «ID elegidos», como el siguiente libre después de
  GL-21; punto 13 de la sección 6, y GL-22 (M717 y M719) en el párrafo de
  autorizaciones. Sin secretos ni direcciones de correo.
- **Dependencias revisadas:** T1.2 de GL-04, publicada y archivada; en el
  Anexo G, GL-22 prepara T9.2, que depende de T1.2 y de T9.1. ADR-8 figura
  abierta en el Anexo D, de referencia histórica; el proveedor lo eligió
  Pablo para GL-22 en M719. Bloqueos para habilitar el envío: tareas 3.2 a
  3.5 (credenciales y Workspace, P-67, P-70 y envío controlado) y P-71.
- **Tarea 0.5:** marcada en `tasks.md`, y el encabezado del ticket pasó a
  «Figura en la fila 10» y a «implementado y verificado en local, sin
  commit».
- **Registro:** este archivo, el README de GL-22 y su fila en
  `prompts.md`.
- **Sin hacer:** otros datos del plan, código, commit, push ni deploy.
