# M651. Purpose de feedback-summary y feedback-capture

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-19` |
| Tipo | ajuste de las specs principales tras el archivo |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `7161ead42c1f3995e03fa292af43fdbea91d94c2d54f6a0d1fcffa3c91686354` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M651 | 2026-12-06 17:21:42 |

**Numeración:** M651, por posición en la transcripción, con el mismo
procedimiento que M632 a M650. M632 a M650 no cambian.

## Texto original

````text
Autorizo actualizar únicamente los Purpose de las specs principales feedback-summary y feedback-capture para que reflejen GL-19:
- feedback-summary debe describir las entradas propias y las compartidas vigentes que la cuenta puede ver.
- feedback-capture debe describir el detalle de entradas propias y la lectura de solo lectura de entradas compartidas recibidas.

Conservá el resto de cada Purpose y no cambies requisitos ni otros archivos, salvo el registro de este pedido y los índices que correspondan según la convención. Determiná su número por posición en la transcripción; no lo supongas.

Ejecutá git diff --check y openspec validate --all --strict; revisá directamente los archivos sin seguimiento. No corras pruebas ni hagas stage, commit, push o archivo. Mostrame el diff y el estado de Git.
````

## Resultado registrado

- **`feedback-summary`:** el Purpose describe las lecturas agregadas de
  las entradas que la cuenta puede ver, las propias y las compartidas
  vigentes que recibió; el resto del texto no cambió.
- **`feedback-capture`:** el Purpose suma la lectura de solo lectura de
  una entrada compartida recibida junto al detalle de una entrada propia;
  el resto del texto no cambió.
- **Requisitos:** sin cambios.
- **Validación:** `git diff --check` en código 0 y `openspec validate
  --all --strict` en 24 de 24, código 0.
- **Sin hacer:** pruebas, stage, commit, push ni archivo.
