# Prompts: GL-26. Ciclo de vida de cuentas

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M828 | 2026-12-09 02:59:00 | fase documental e implementación (SDD) | [Ciclo de vida de cuentas (GL-26, I7: T7.2 a T7.4)](M828-2026-12-09-ciclo-de-vida-cuentas.md) |
| M829 | 2026-12-09 10:20:28 | conformidad visual y registro de prompts | [Conformidad visual de GL-26](M829-2026-12-09-conformidad-visual.md) |
| M830 | 2026-12-09 10:23:37 | stage, commit, push y consulta de solo lectura | [Commit y publicación de GL-26](M830-2026-12-09-commit-push-71f9876.md) |
| M831 | 2026-12-09 10:25:56 | consulta de solo lectura | [CI de 71f9876](M831-2026-12-09-ci-71f9876.md) |
| M834 | 2026-12-09 10:30:58 | registro de una decisión, archivo del cambio, registro de prompts, commits y push | [Cierre de GL-26 sin despliegue y registros de GL-25](M834-2026-12-09-cierre-sin-despliegue.md) |

GL-26 implementa T7.2 a T7.4 del Anexo G (T7.1 es GL-18): desactivar
cuentas activas e invalidar sus sesiones, cambiar el rol entre «Líder» y
«Administradora», proteger a la última administradora activa también con
operaciones simultáneas, y la prueba combinada de la cuenta con las dos
funciones. M828 pidió implementarlo con SDD; el asistente reunió en una
sola consulta los puntos que cambiaban el alcance, incluida la decisión
bloqueante del Anexo G sobre el rol, y Pablo eligió las opciones
recomendadas (P-98 a P-101). Implementado y verificado en local, con
`bin/ci` en código 0 y 793 ejemplos, sin commit; captura real fuera del
repositorio para la revisión visual. M828 se registró en el mismo paso, a
pedido. En M829 Pablo dio su conformidad visual a la captura, a 1280 px y
sin revisión en móvil (tarea 3.2); M829 se registró en el mismo paso.
M830 creó el commit `71f9876` y lo publicó (`b1b2e6a..71f9876`); M831
encontró el CI en ejecución, y M832, un reenvío idéntico sin registro
propio, lo encontró en `success`, con 793 ejemplos y 0 fallos. En M834
Pablo decidió no desplegar GL-26 en esta entrega (4.2), y el cambio se
archivó (4.3). M830, M831 y M834 se registraron en M834, a pedido.
