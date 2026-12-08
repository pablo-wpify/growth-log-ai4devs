# Prompts: GL-23. Nombres de los otros líderes en la ficha

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M779 | 2026-12-08 20:20:42 | fase documental e implementación (SDD) | [Nombres de los otros líderes en la ficha (GL-23, T4.2)](M779-2026-12-08-implementacion-t4-2.md) |
| M780 | 2026-12-08 20:35:01 | verificación visual: captura | [Captura de la ficha con «Otros líderes»](M780-2026-12-08-captura-ficha.md) |
| M781 | 2026-12-08 20:38:41 | registro de decisiones, conformidad visual y registro de prompts | [Decisiones y conformidad visual de GL-23](M781-2026-12-08-decisiones-y-conformidad.md) |
| M782 | 2026-12-08 20:46:52 | stage (detenido) | [Stage de GL-23 (detenido)](M782-2026-12-08-stage-detenido.md) |
| M785 | 2026-12-08 20:57:42 | stage | [Stage separado de GL-23](M785-2026-12-08-stage-gl-23.md) |
| M786 | 2026-12-08 20:59:40 | commit local | [Commit local de GL-23](M786-2026-12-08-commit-6898279.md) |
| M787 | 2026-12-08 21:05:35 | push y consulta de solo lectura | [Publicación de 1a77aab y 6898279](M787-2026-12-08-push-6898279.md) |
| M788 | 2026-12-08 21:13:12 | consulta de solo lectura | [CI de 6898279](M788-2026-12-08-ci-6898279.md) |
| M789 | 2026-12-08 21:15:34 | registro de la publicación y registro de prompts | [Registro de la tarea 4.1 de GL-23 y de los pedidos desde M774](M789-2026-12-08-registro-4-1.md) |
| M790 | 2026-12-08 21:23:03 | registro de una decisión, archivo del cambio y registro de prompts | [Cierre de GL-23 sin despliegue y archivo](M790-2026-12-08-cierre-sin-despliegue.md) |
| M791 | 2026-12-08 21:29:30 | stage parcial, commit, push y consulta de solo lectura | [Cierre documental de GL-23: commit y publicación](M791-2026-12-08-publicacion-d695c3f.md) |
| M792 | 2026-12-08 21:34:22 | consulta de solo lectura | [CI de d695c3f](M792-2026-12-08-ci-d695c3f.md) |

GL-23 implementa T4.2 del Anexo G: la ficha del líder nombra a los demás
líderes activos asignados a la persona (1.18, PT-12), y reemplaza la
primera parte de P-85 de GL-19. M779, escrito directamente en Claude
Code, pidió implementarla con pruebas y documentación. Se hizo en el
mismo paso, como GL-21: ticket, cambio `gl-23-otros-lideres-ficha`,
pruebas que fallaron antes de implementar, código y `bin/ci` en código 0
con 746 ejemplos. M780 tomó una captura real de la ficha en Chrome sin
interfaz, con datos ficticios, y la guardó fuera del repositorio. En
M781, Pablo aprobó P-88 a P-91 y dio su conformidad visual sobre esa
captura (tareas 0.3 y 3.2). M781 se registró en el mismo paso, a pedido.
M782 se detuvo antes de stagear porque el plan mezclaba cambios de M778
con los de GL-23. M783 y M784, registrados en la etapa «Estado de la
entrega final», separaron y commitearon la parte de M778 (`1a77aab`).
M785 stageó las 17 rutas de GL-23, M786 creó el commit `6898279` y M787
publicó los dos commits (`278f000..6898279`); su única consulta del CI no
encontró el run. M788 lo encontró en `success`, con 746 ejemplos y 0
fallos, y M789 cerró la tarea 4.1 con ese resultado, informado por Pablo,
y registró los pedidos desde M774 (M789, en el mismo paso, a pedido).
En M790, Pablo decidió no desplegar GL-23 para esta entrega, porque no
es un requisito para presentarla: está publicado y con el CI en verde,
pero no desplegado en producción (4.2, cerrada como decisión de alcance).
El cambio se archivó en
`openspec/changes/archive/2026-12-08-gl-23-otros-lideres-ficha/` (4.3).
M790 se registró en el mismo paso, a pedido. M791 publicó el cierre
documental en `d695c3f` (`6898279..d695c3f`), y M792 encontró su CI en
`success`, con 746 ejemplos y 0 fallos. M791 y M792 se registraron en
M793, que no se registra en ese paso.
