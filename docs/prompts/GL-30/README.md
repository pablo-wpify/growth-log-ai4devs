# Prompts: GL-30. Dominios de invitación explícitos

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M875 | 2026-12-09 19:13:52 | consulta antes de editar | [Agregar `auntap.com` y `gmail.com` a los dominios de invitación](M875-2026-12-09-dominios-invitacion.md) |
| M876 | 2026-12-09 19:21:25 | fase documental e implementación (SDD) | [Ajuste de dominios de invitación (GL-30)](M876-2026-12-09-implementar-gl-30.md) |
| M877 | 2026-12-09 19:41:24 | stage, commit, push | [Commits de GL-29 y GL-30](M877-2026-12-09-commits-gl-29-gl-30.md) |
| M878 | 2026-12-09 19:44:36 | consulta de solo lectura | [CI de `59e7b3a` y `6ceefd7`](M878-2026-12-09-ci-59e7b3a-6ceefd7.md) |
| M879 | 2026-12-09 19:46:36 | registro de resultados y archivo del cambio | [Cierre documental y archivo de GL-30](M879-2026-12-09-cierre-archivo-gl-30.md) |

M875 pidió sumar `auntap.com` y `gmail.com` a los dominios de invitación.
El asistente comprobó que la lista es configuración
(`GROWTH_LOG_INVITATION_DOMAINS`) y que `gmail.com` contradecía P-67, y
preguntó antes de editar. M876 aprobó P-114, que ajusta P-67, y pidió
GL-30 con su delta de OpenSpec, pruebas y el valor previsto para
producción, pendiente de que Pablo lo aplique en Render. El ticket es
[GL-30](../../tickets/GL-30-dominios-invitacion.md). M875 y M876 se
registraron en M876. M877 publicó dos commits separados: los registros de
GL-29 en `59e7b3a` y GL-30 en `6ceefd7`. M878 encontró sus CI [48388933963](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48388933963) y
[48388980124](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48388980124) en `success` al primer intento, con 821 y 827 ejemplos y 0 fallos.
M879 registró esos resultados, informados por Pablo, difirió el
despliegue al despliegue final conjunto, sin la variable de producción
aplicada, y archivó el cambio. M877 a M879 se registraron en M879.
