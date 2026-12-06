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

GL-19 es el primer incremento de I4 del Anexo G: compartir y revocar una
entrada lista entre líderes que acompañan a la misma persona. M632 creó el
borrador, M633 cerró P-79 a P-87, M634 y M635 completaron los deltas de
coherencia y la diferencia entre entradas visibles y propias, M636 y M637
lo sumaron al plan y alinearon sus estados, M638 lo implementó con
`bin/ci` en verde (699 ejemplos, 0 fallos), M639 y M640 cubrieron la
conformidad visual, M641 y M642 actualizaron los estados vigentes y M643
pidió este registro. Sin commit, push ni archivo: siguen pendientes la
publicación (tarea 4.1) y el archivo (tarea 4.2).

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
