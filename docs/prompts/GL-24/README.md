# Prompts: GL-24. Autor sin asignación

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M797 | 2026-12-08 21:49:05 | fase documental e implementación (SDD) | [Autor sin asignación (GL-24, I5, T5.1)](M797-2026-12-08-autor-sin-asignacion.md) |
| M798 | 2026-12-08 22:03:42 | verificación visual: captura, y registro de prompts | [Captura de la sección y registro de M796](M798-2026-12-08-captura-y-registro-m796.md) |
| M799 | 2026-12-08 22:19:34 | conformidad visual y registro de prompts | [Conformidad visual de GL-24](M799-2026-12-08-conformidad-visual.md) |
| M800 | 2026-12-08 23:05:37 | stage parcial y commit local | [Stage y commit local de GL-24](M800-2026-12-08-stage-commit-355ed01.md) |
| M801 | 2026-12-08 23:07:59 | push y consulta de solo lectura | [Publicación de 355ed01](M801-2026-12-08-push-355ed01.md) |
| M802 | 2026-12-08 23:08:55 | consulta de solo lectura | [CI de 355ed01](M802-2026-12-08-ci-355ed01.md) |
| M806 | 2026-12-08 23:13:48 | registro de una decisión, archivo del cambio, registro de prompts, commit, push y consulta de solo lectura | [Cierre de GL-24 sin despliegue, archivo y publicación](M806-2026-12-08-cierre-sin-despliegue.md) |
| M807 | 2026-12-08 23:16:34 | consulta de solo lectura | [Estado del CI de 2944f8c](M807-2026-12-08-ci-2944f8c.md) |
| M808 | 2026-12-08 23:17:09 | consulta de solo lectura | [Seguimiento del CI de 2944f8c](M808-2026-12-08-seguimiento-ci.md) |
| M810 | 2026-12-08 23:19:06 | registro de prompts, commit, push y consulta de solo lectura | [Registro de M806 a M808 y publicación](M810-2026-12-08-registro-m806-m808.md) |
| M814 | 2026-12-08 23:23:36 | registro de prompts, commit, push y consulta de solo lectura | [Registro de M810 y publicación](M814-2026-12-08-registro-m810.md) |
| M815 | 2026-12-08 23:25:14 | consulta de solo lectura | [CI de e7f8e73](M815-2026-12-08-ci-e7f8e73.md) |

GL-24 implementa I5 del Anexo G (T5.1, PT-11): con la asignación
terminada, «Personas» lista las entradas propias sobre esa persona con los
datos mínimos de AM-1 y enlace solo al detalle. El detalle y la
revocación sin asignación ya existían (GL-06 y GL-19). M797 pidió
implementarlo con SDD; el asistente se detuvo ante la ambigüedad de
dónde y qué mostrar, y Pablo eligió las opciones recomendadas (P-92 a
P-94). Implementado y verificado en local, con `bin/ci` en código 0 y 753
ejemplos, sin commit. M797 se registró en el mismo paso, a pedido. M796,
el pedido anterior, es de la etapa «Estado de la entrega final» y se
registró allí en M798. M798 también generó la captura real de la
sección, y en M799 Pablo dio su conformidad visual sobre ella (tarea
3.2; sin revisión en móvil). M798 se registró en M799, y M799, en el
mismo paso. M800 creó el commit `355ed01` y M801 lo publicó
(`8f96413..355ed01`). M802 encontró el CI en ejecución; M803, M804 y M805
son reenvíos idénticos de M802, sin registro propio, y M805 lo encontró
en `success`, con 753 ejemplos y 0 fallos. En M806 Pablo decidió no
desplegar GL-24 para esta entrega (4.2), y el cambio se archivó (4.3).
M800 a M802 se registraron en M806, que publicó el cierre en `2944f8c`
(`355ed01..2944f8c`). M807 encontró su CI en ejecución, y M808, escrito
directamente en Claude Code, también; M809, un reenvío idéntico de M808
sin registro propio, lo encontró en `success`, con 753 ejemplos y 0
fallos. M806 a M808 se registraron en M810, que los publicó en `d42c0f4`
(`2944f8c..d42c0f4`). M811, M812 y M813 repitieron el texto de M808 y no
tienen registro propio: en las dos primeras `test` seguía en ejecución, y
en M813 el CI terminó en `success`, con 753 ejemplos y 0 fallos. M810 se
registró en M814, que lo publicó en `e7f8e73` (`d42c0f4..e7f8e73`). M815
(«tests?») encontró ese CI en ejecución, y M816, otra repetición de M808
sin registro propio, también. M814 y M815 se registraron en M819.
