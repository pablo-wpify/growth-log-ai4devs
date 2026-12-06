# Prompts: GL-19. Compartir y revocar una entrada lista

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M632 | 2026-12-06 15:39:41 | fase documental (SDD) | [Propuesta revisable de I4 (GL-19)](M632-2026-12-06-propuesta-i4.md) |
| M633 | 2026-12-06 15:48:04 | fase documental (SDD): decisiones | [Decisiones P-79 a P-87 de GL-19](M633-2026-12-06-decisiones-p79-p87.md) |
| M634 | 2026-12-06 15:56:12 | fase documental (SDD): deltas de coherencia | [Deltas de coherencia de GL-19 (tarea 0.6)](M634-2026-12-06-tarea-0-6.md) |
| M635 | 2026-12-06 16:00:23 | corrección documental | [Entradas visibles y entradas propias en GL-19](M635-2026-12-06-entradas-visibles-propias.md) |
| M636 | 2026-12-06 16:02:34 | plan de la entrega final | [Incorporar GL-19 al plan (tarea 0.5)](M636-2026-12-06-plan-gl-19.md) |
| M637 | 2026-12-06 16:04:13 | corrección documental | [Estados desactualizados de GL-19](M637-2026-12-06-estados-desactualizados.md) |
| M638 | 2026-12-06 16:07:02 | implementación (SDD) | [Implementación de GL-19](M638-2026-12-06-implementacion.md) |
| M639 | 2026-12-06 16:31:14 | verificación visual | [Evidencia visual de GL-19 (tarea 3.2)](M639-2026-12-06-evidencia-visual.md) |
| M640 | 2026-12-06 16:36:40 | conformidad visual | [Conformidad visual de GL-19 (tarea 3.2)](M640-2026-12-06-conformidad-visual.md) |
| M641 | 2026-12-06 16:46:36 | corrección documental: estados vigentes | [Estados vigentes de GL-19 tras la implementación](M641-2026-12-06-estados-vigentes.md) |
| M642 | 2026-12-06 16:48:21 | corrección documental | [Dos menciones de estado de GL-19](M642-2026-12-06-menciones-estado.md) |
| M643 | 2026-12-06 16:53:54 | registro de prompts | [Registro de los pedidos de GL-19](M643-2026-12-06-registro-pedidos.md) |
| M649 | 2026-12-06 17:15:50 | publicación registrada | [Registrar la tarea 4.1 de GL-19](M649-2026-12-06-registro-4-1.md) |
| M650 | 2026-12-06 17:18:34 | archivo del cambio | [Cerrar la tarea 4.2 y archivar GL-19](M650-2026-12-06-cierre-4-2.md) |
| M651 | 2026-12-06 17:21:42 | ajuste de las specs principales tras el archivo | [Purpose de feedback-summary y feedback-capture](M651-2026-12-06-purpose-feedback.md) |
| M660 | 2026-12-06 17:36:03 | seguimiento documental posterior al archivo | [Seguimiento del CI del cierre de GL-19](M660-2026-12-06-seguimiento-ci-cierre.md) |
| M665 | 2026-12-06 21:54:45 | seguimiento documental posterior al archivo | [Resultado del CI del seguimiento de GL-19](M665-2026-12-06-ci-seguimiento.md) |

GL-19 es el primer incremento de I4 del Anexo G: compartir y revocar una
entrada lista entre líderes que acompañan a la misma persona. M632 creó el
borrador, M633 cerró P-79 a P-87, M634 y M635 completaron los deltas de
coherencia y la diferencia entre entradas visibles y propias, M636 y M637
lo sumaron al plan y alinearon sus estados, M638 lo implementó con
`bin/ci` en verde (699 ejemplos, 0 fallos), M639 y M640 cubrieron la
conformidad visual, M641 y M642 actualizaron los estados vigentes y M643
pidió el registro de M632 a M643. M644 a M648, sin registro propio,
corrigieron «Open Questions» del diseño, prepararon el stage, crearon el
commit `46e0ff4`, lo publicaron y leyeron el CI
[47676809546](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47676809546), en verde al primer intento. M649 registró
la tarea 4.1 y M650 archivó el cambio en
`openspec/changes/archive/2026-12-06-gl-19-compartir-revocar-entradas/`,
con los deltas aplicados (tarea 4.2): GL-19 quedó publicado y archivado.
M651 ajustó los `Purpose` de las specs principales `feedback-summary` y
`feedback-capture` a las entradas compartidas recibidas. M652 a M659, sin
registro individual, prepararon el stage, crearon y publicaron el commit
del cierre `88aecf7` y siguieron su CI
[47679090270](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47679090270): el intento 1 falló solo en `test`, por una falla
intermitente de Selenium en una prueba de T1.3, y el intento 2, que
reintentó solo ese job, pasó. M660 registró ese seguimiento. M661 a M664,
sin registro individual, crearon y publicaron el commit del seguimiento
`bf109b0` y leyeron su CI [47706478202](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47706478202), en verde al
primer intento. M665 registró ese resultado.

La numeración es por posición en la transcripción, como en las demás
etapas de la entrega final. M643 pedía registrar «desde M633», número que
se había informado antes en la conversación para la propuesta; por
posición, la propuesta es M632 y se registra aquí. M628 a M631 son
pedidos posteriores al cierre de GL-18 (stage, commit, push y lectura del
CI de `679c3de`), no pertenecen a GL-19 y no se registran en esta etapa.

## Conversación de acompañamiento

**No aportada.** Según declaración de Pablo, los pedidos pegados se
prepararon con ChatGPT en una conversación de acompañamiento y después se
pegaron en Claude Code. Esa conversación no está aportada como archivo y
su modelo no está verificado. No se reconstruye. Los pedidos escritos sin
etiquetas de texto pegado (M636, M638 y M641) no tienen autoría
verificada.
