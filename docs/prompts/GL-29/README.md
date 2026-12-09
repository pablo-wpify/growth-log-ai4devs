# Prompts: GL-29. Restauración probada y errores sin feedback

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M855 | 2026-12-09 12:35:32 | análisis de solo lectura | [Análisis de I9](M855-2026-12-09-analisis-i9.md) |
| M856 | 2026-12-09 12:44:39 | preparación de un procedimiento, fuera del repositorio | [Preparar el respaldo manual de la base de Render](M856-2026-12-09-preparar-respaldo.md) |
| M857 | 2026-12-09 13:13:02 | preparación de un procedimiento, fuera del repositorio | [Realizar el respaldo manual](M857-2026-12-09-realizar-respaldo.md) |
| M858 | 2026-12-09 14:03:56 | corrección de un procedimiento, fuera del repositorio | [Corregir la verificación de la copia cifrada](M858-2026-12-09-corregir-verificacion.md) |
| M859 | 2026-12-09 17:11:31 | análisis y plan, sin edición | [Plan de I9 (T9.3 y T9.4) y de GL-27](M859-2026-12-09-plan-i9-gl-27.md) |
| M860 | 2026-12-09 17:23:09 | fase documental e implementación (SDD) y mantenimiento de pruebas | [Implementar I9 (GL-29) y completar GL-27](M860-2026-12-09-implementar-gl-29-gl-27.md) |

M855 pidió analizar I9 antes de implementar, sin cambios; el asistente
comprobó en local que un error de PostgreSQL copiaba la fila rechazada en
el log. M856 a M858 prepararon y corrigieron, fuera del repositorio, el
respaldo manual de la base de Render: el asistente no se conectó a Render
ni vio la salida real; Pablo corrió el respaldo y su verificación offline
en su terminal y la informó en M859 y M860. M859 pidió el plan de I9 y de
GL-27; el asistente lo presentó con cuatro decisiones, que Pablo aprobó
en M860 (P-110 a P-113). M859 y M860 cubren también GL-27, del
[mantenimiento de pruebas](../mantenimiento-pruebas/README.md), y se
registran aquí. El ticket es
[GL-29](../../tickets/GL-29-respaldo-y-errores.md). M855 a M860 se
registraron en M860.
