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
| M820 | 2026-12-09 02:28:38 | stage parcial y commit local | [Stage y commit local de GL-25](M820-2026-12-09-stage-commit-5adb46f.md) |
| M821 | 2026-12-09 02:30:36 | push y consulta de solo lectura | [Publicación de 5adb46f](M821-2026-12-09-push-5adb46f.md) |
| M822 | 2026-12-09 02:32:53 | consulta de solo lectura | [CI de 5adb46f](M822-2026-12-09-ci-5adb46f.md) |
| M823 | 2026-12-09 02:37:59 | registro de una decisión, archivo del cambio, registro de prompts, commit, push y consulta de solo lectura | [Cierre de GL-25 sin despliegue, archivo y publicación](M823-2026-12-09-cierre-sin-despliegue.md) |
| M825 | 2026-12-09 02:44:20 | registro de prompts | [Registro de M823 y del CI de 9218668](M825-2026-12-09-registro-m823.md) |
| M826 | 2026-12-09 02:55:21 | registro de prompts, commit, push y consulta de solo lectura | [Registro de M825 y publicación de b1b2e6a](M826-2026-12-09-registro-m825.md) |
| M827 | 2026-12-09 02:57:31 | consulta de solo lectura | [Estado del CI de b1b2e6a](M827-2026-12-09-ci-b1b2e6a.md) |
| M833 | 2026-12-09 10:27:30 | consulta de solo lectura | [Resultado del CI de b1b2e6a](M833-2026-12-09-ci-b1b2e6a-resultado.md) |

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
M819 se registraron en M819, junto con M814 y M815 en GL-24. M820 creó
el commit `5adb46f`, M821 lo publicó (`e7f8e73..5adb46f`) y M822, escrito
directamente en Claude Code, encontró el CI en `success`, con 773
ejemplos y 0 fallos. En M823 Pablo decidió no desplegar GL-25 para esta
entrega (puede reconsiderarse después), y el cambio se archivó. M820 a
M822 se registraron en M823, que publicó el cierre en `9218668`
(`5adb46f..9218668`). M824 repitió el texto de M822, sin registro propio;
según informó Pablo, el CI de `9218668` terminó en `success`, con 773
ejemplos y 0 fallos. M823 se registró en M825, y M825, en M826, que los
publicó en `b1b2e6a` (`9218668..b1b2e6a`). M827, escrito directamente en
Claude Code, encontró ese CI en ejecución, y M833, también escrito
directamente, lo encontró en `success`, con 773 ejemplos y 0 fallos,
según informó Pablo en M834. M826, M827 y M833 se registraron en M834.
