# Prompts: GL-30. Dominios de invitación explícitos

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M875 | 2026-12-09 19:13:52 | consulta antes de editar | [Agregar `auntap.com` y `gmail.com` a los dominios de invitación](M875-2026-12-09-dominios-invitacion.md) |
| M876 | 2026-12-09 19:21:25 | fase documental e implementación (SDD) | [Ajuste de dominios de invitación (GL-30)](M876-2026-12-09-implementar-gl-30.md) |

M875 pidió sumar `auntap.com` y `gmail.com` a los dominios de invitación.
El asistente comprobó que la lista es configuración
(`GROWTH_LOG_INVITATION_DOMAINS`) y que `gmail.com` contradecía P-67, y
preguntó antes de editar. M876 aprobó P-114, que ajusta P-67, y pidió
GL-30 con su delta de OpenSpec, pruebas y el valor previsto para
producción, pendiente de que Pablo lo aplique en Render. El ticket es
[GL-30](../../tickets/GL-30-dominios-invitacion.md). M875 y M876 se
registraron en M876.
