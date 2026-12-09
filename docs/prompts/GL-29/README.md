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
| M861 | 2026-12-09 18:06:41 | stage, commit, push y consulta de solo lectura | [Commits y publicación de GL-27 y GL-29](M861-2026-12-09-commits-gl-27-gl-29.md) |
| M863 | 2026-12-09 18:09:03 | consulta de solo lectura | [CI de GL-27 y GL-29](M863-2026-12-09-ci-643b6a1-4ecc443.md) |
| M865 | 2026-12-09 18:14:16 | registro documental | [Registro de la publicación de GL-27 y GL-29](M865-2026-12-09-registro-publicacion.md) |
| M866 | 2026-12-09 18:23:28 | consulta de solo lectura, archivo del cambio y registro documental | [CI de `75d7255` y archivo de GL-29](M866-2026-12-09-ci-75d7255-archivo.md) |
| M867 | 2026-12-09 18:28:52 | stage, commit y push | [Commit documental de GL-27, GL-28 y GL-29](M867-2026-12-09-commit-documental.md) |
| M868 | 2026-12-09 18:30:31 | consulta de solo lectura y registro documental | [CI de `b63cf04`](M868-2026-12-09-ci-b63cf04.md) |
| M870 | 2026-12-09 18:33:21 | consulta de solo lectura y registro documental | [Confirmar el CI de `b63cf04`](M870-2026-12-09-confirmar-ci-b63cf04.md) |
| M871 | 2026-12-09 18:35:21 | stage, commit y push | [Commit de M867, M868 y M870](M871-2026-12-09-commit-m867-m870.md) |
| M872 | 2026-12-09 18:37:44 | consulta de solo lectura y registro documental | [CI de `30324b6`](M872-2026-12-09-ci-30324b6.md) |
| M873 | 2026-12-09 18:39:42 | stage, commit y push | [Commit de M871 y M872](M873-2026-12-09-commit-m871-m872.md) |
| M874 | 2026-12-09 18:43:08 | consulta de solo lectura | [CI de `c48861e`](M874-2026-12-09-ci-c48861e.md) |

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
registraron en M860. M861 publicó GL-27 en `643b6a1` y GL-29 en `4ecc443`,
en dos commits separados; M862 es un reenvío idéntico, sin registro
propio. M863 (con M864, reenvío idéntico sin registro propio) siguió los
CI [48369908997](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369908997) y [48369969807](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369969807) hasta `success` al primer intento, con 818 y 821
ejemplos y 0 fallos. M865 registró esos resultados, informados por
Pablo, en el mismo paso. M866 consultó el CI de `75d7255`, el cierre de
GL-28, que terminó en `success` con 818 ejemplos ([48302832048](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48302832048), anotado en el
[ticket de GL-28](../../tickets/GL-28-revocacion-administrativa.md));
difirió el despliegue de GL-29 al despliegue final conjunto y archivó el
cambio. Se registró en el mismo paso. M867 publicó ese cierre documental
en `b63cf04`. M868 consultó su CI una vez: el run [48374399669](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48374399669) seguía en curso,
con `test` pendiente. M869, reenvío idéntico sin registro propio, lo
encontró en `success` al primer intento, con los cuatro jobs en success y
821 ejemplos y 0 fallos. M867 y M868 se registraron en M868, y M869 se
anotó en M868. M870 confirmó ese resultado terminal del intento 1 y se
registró en el mismo paso. M871 publicó M867, M868 y M870 en `30324b6`, y
M872 encontró su CI [48375721442](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48375721442) en `success` al primer intento, con los cuatro
jobs en success y 821 ejemplos y 0 fallos. M871 y M872 se registraron en
M872. M873 publicó M871 y M872 en `c48861e`, y M874 encontró su CI [48376579013](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48376579013) en
`success` al primer intento, con los cuatro jobs en success y 821
ejemplos y 0 fallos. M873 y M874 se registraron en M876, de
[GL-30](../GL-30/README.md), como pidió M874. Esos registros se publicaron
en `59e7b3a` (M877), con el CI [48388933963](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48388933963) en `success` al primer intento y 821
ejemplos (M878); M877 a M879 están en la etapa de GL-30.
