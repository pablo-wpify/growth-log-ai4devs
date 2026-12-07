# Prompts: GL-21. Encabezado y jerarquía del inicio de sesión

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M688 | 2026-12-07 03:04:37 | fase documental e implementación (SDD) | [Encabezado y jerarquía del inicio de sesión (GL-21)](M688-2026-12-07-encabezado-inicio-sesion.md) |
| M689 | 2026-12-07 03:21:56 | corrección de la implementación | [Orden del encabezado del login](M689-2026-12-07-orden-encabezado.md) |
| M691 | 2026-12-07 11:15:06 | verificación visual: diagnóstico | [Foco en la captura inicial de escritorio](M691-2026-12-07-foco-captura-inicial.md) |
| M692 | 2026-12-07 11:56:14 | conformidad visual | [Conformidad visual de GL-21 (tarea 3.2)](M692-2026-12-07-conformidad-visual.md) |
| M693 | 2026-12-07 12:04:41 | corrección documental | [Observación y pendientes del diseño de GL-21](M693-2026-12-07-correcciones-diseno.md) |
| M694 | 2026-12-07 12:05:47 | plan de la entrega final y registro de prompts | [Incorporar GL-21 al plan y registrar sus pedidos](M694-2026-12-07-plan-y-registro.md) |
| M709 | 2026-12-07 13:43:25 | publicación registrada | [Registrar la tarea 4.1 de GL-21 y el estado del mantenimiento](M709-2026-12-07-registro-4-1.md) |
| M710 | 2026-12-07 13:49:08 | archivo del cambio | [Archivar GL-21 (tarea 4.2)](M710-2026-12-07-archivo-4-2.md) |
| M711 | 2026-12-07 13:51:34 | ajuste de la spec principal tras el archivo | [Purpose de sign-in-presentation](M711-2026-12-07-purpose-sign-in-presentation.md) |

GL-21 mejora la presentación del login antes del deploy del 09/12, dentro
de P-40: el nombre «Growth Log», el texto «Feedback privado para líderes.»
y el título, en un bloque de 24 rem. Su antecedente, sin registro propio,
es M687 (revisión de solo lectura del plan y de GL-11). M688 detectó el
límite de P-40, recibió las decisiones de Pablo como respuestas a
preguntas de opción (no numeradas) e implementó con pruebas primero; M689
corrigió el orden del encabezado; M690, sin registro propio, preguntó dónde
ver las capturas; M691 explicó que la captura inicial sin foco venía de
Chrome sin interfaz y ajustó solo el script de capturas; M692 y M693
registraron la conformidad visual; M694 sumó GL-21 al plan y pidió este
registro. M695 a M700, sin registro propio, corrigieron la frase de
autorizaciones del plan, crearon y publicaron el commit `0b6f1c5` y
leyeron su CI, que falló solo en `scan_ruby` por avisos nuevos de
`websocket-driver`; el mantenimiento que lo resolvió (M701 a M708) está en
la [etapa de dependencias](../mantenimiento-dependencias/README.md). M709
registró la tarea 4.1 con el CI [47832866858](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47832866858) sobre `9b3515b`, en verde. Sin
deploy. M710 archivó el cambio en
`openspec/changes/archive/2026-12-07-gl-21-encabezado-inicio-sesion/`, con
el delta aplicado a `sign-in-presentation` (tarea 4.2): GL-21 quedó
publicado y archivado. M711 ajustó el `Purpose` de la spec principal
`sign-in-presentation` al encabezado y al bloque alineado.

La numeración es por posición en la transcripción, como en las demás
etapas de la entrega final. M682 a M686 son el seguimiento de la
publicación de GL-20, que no se registra por decisión de Pablo.

## Conversación de acompañamiento

**No aportada.** Según declaración de Pablo, los pedidos pegados se
prepararon con ChatGPT en una conversación de acompañamiento y después se
pegaron en Claude Code. Esa conversación no está aportada como archivo y
su modelo no está verificado. No se reconstruye.
