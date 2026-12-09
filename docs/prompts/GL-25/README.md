# Prompts: GL-25. Feed y filtros

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M817 | 2026-12-08 23:26:36 | fase documental e implementación (SDD) | [Feed y filtros (GL-25, I6, T6.1 y T6.2)](M817-2026-12-08-feed-y-filtros.md) |
| M818 | 2026-12-09 02:23:13 | consulta | [Ubicación de las capturas de GL-25](M818-2026-12-09-ubicacion-capturas.md) |
| M819 | 2026-12-09 02:25:51 | conformidad visual y registro de prompts | [Conformidad visual de GL-25 y registros pendientes](M819-2026-12-09-conformidad-visual.md) |

GL-25 implementa I6 del Anexo G: el feed «Feedback» con las entradas
visibles, más recientes primero y solo listas por defecto, con filtros
por estado, señal y dimensión sin recargar la página y 20 entradas por
página, y los filtros de la cronología de la ficha. M817 pidió
implementarlo con SDD; el asistente reunió en una sola consulta los
puntos que cambiaban el alcance, y Pablo eligió las opciones recomendadas
(P-95 a P-97). Implementado y verificado en local, con `bin/ci` en código
0 y 773 ejemplos, sin commit; capturas reales fuera del repositorio para
la revisión visual. M817 se registró en el mismo paso, a pedido. M818
preguntó dónde estaban las capturas, y en M819 Pablo dio su conformidad
visual a las dos, a 1280 px (tarea 3.2); el móvil no se revisó. M818 y
M819 se registraron en M819, junto con M814 y M815 en GL-24. Faltan
commit, push, CI remoto y archivo.
