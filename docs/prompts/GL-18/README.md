# Prompts: GL-18. Baja y reactivación de personas

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M603 | 2026-12-06 12:35:26 | fase documental (SDD) | [Propuesta revisable de T7.1 (GL-18)](M603-2026-12-06-propuesta-t7-1.md) |
| M604 | 2026-12-06 12:43:50 | fase documental (SDD): decisiones | [Decisiones P-74 a P-78 de GL-18](M604-2026-12-06-decisiones-p74-p78.md) |
| M605 | 2026-12-06 12:57:02 | plan de la entrega final | [Incorporar GL-18 al plan (tarea 0.5)](M605-2026-12-06-plan-gl-18.md) |
| M606 | 2026-12-06 13:05:42 | corrección documental | [Textos desactualizados y dependencias de GL-18](M606-2026-12-06-textos-desactualizados.md) |
| M607 | 2026-12-06 13:08:02 | corrección documental | [Dependencias del ticket de GL-18](M607-2026-12-06-dependencias-ticket.md) |
| M608 | 2026-12-06 13:09:24 | implementación (SDD) | [Implementación de GL-18 (T7.1)](M608-2026-12-06-implementacion.md) |
| M609 | 2026-12-06 13:37:53 | verificación visual | [Evidencia visual de GL-18 (tarea 3.2)](M609-2026-12-06-evidencia-visual.md) |
| M610 | 2026-12-06 13:46:09 | conformidad visual | [Conformidad visual de GL-18 (tarea 3.2)](M610-2026-12-06-conformidad-visual.md) |
| M611 | 2026-12-06 13:53:07 | validación | [Validación de GL-18 (tarea 0.2)](M611-2026-12-06-validacion-0-2.md) |
| M612 | 2026-12-06 14:02:04 | publicación: preparación del stage | [Candidato de commit de GL-18](M612-2026-12-06-candidato-commit.md) |
| M619 | 2026-12-06 14:33:27 | publicación registrada y archivo del cambio | [Cerrar las tareas 4.1 y 4.2 de GL-18](M619-2026-12-06-cierre-4-1-4-2.md) |
| M620 | 2026-12-06 14:36:12 | ajuste de la spec principal tras el archivo | [Purpose de people-administration](M620-2026-12-06-purpose-people-administration.md) |
| M627 | 2026-12-06 15:24:45 | seguimiento documental posterior al archivo | [Seguimiento del CI del cierre de GL-18](M627-2026-12-06-seguimiento-ci-cierre.md) |

GL-18 es la tarea T7.1 del Anexo G (I7): baja y reactivación de personas
desde la ficha de administración. Sus antecedentes, de solo lectura y sin
registro propio, son M601 (revisión de ADR-8, P-70 y P-71) y M602
(inventario de la funcionalidad faltante, que recomendó T7.1). M603 creó
el borrador, M604 cerró P-74 a P-78, M605 a M607 lo sumaron al plan y
alinearon sus dependencias, M608 lo implementó con `bin/ci` en verde,
M609 y M610 cubrieron la conformidad visual, M611 registró la validación
y M612 preparó el candidato de commit, sin commit ni push. M613 a M618,
sin registro propio, corrigieron los estados vigentes, crearon el commit
`935b5e9`, lo publicaron y leyeron el CI
[47661073034](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47661073034), en verde; M616 solo
reenviaba un informe. M619 cerró las tareas 4.1 y 4.2: GL-18 quedó
publicado y archivado. M620 ajustó el `Purpose` de la spec principal
`people-administration` para incluir la baja y la reactivación; se
registró en M621. M622 a M626, sin registro individual, crearon y
publicaron el commit del cierre `2434dcc` y siguieron su CI
[47663926737](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47663926737): el intento 1 falló solo en `test`, por una falla
intermitente de Selenium en una prueba de T1.3, y el intento 2, que
reintentó solo ese job, pasó. M627 registró ese seguimiento.

La numeración es por posición en la transcripción, como en las demás
etapas de la entrega final.

## Conversación de acompañamiento

**No aportada.** Según declaración de Pablo, los pedidos pegados se
prepararon con ChatGPT en una conversación de acompañamiento y después se
pegaron en Claude Code. Esa conversación no está aportada como archivo y
su modelo no está verificado. No se reconstruye.
