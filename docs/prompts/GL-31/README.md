# Prompts: GL-31. `addressable` 2.10.0 por avisos de seguridad

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M913 | 2026-12-10 00:28:46 | fase documental e implementación (SDD) | [Mantenimiento de seguridad de `addressable` (GL-31)](M913-2026-12-10-mantenimiento-addressable.md) |
| M914 | 2026-12-10 00:34:35 | stage, commit, push y consulta del CI | [Cierre local, commit y publicación de GL-31](M914-2026-12-10-commit-push-gl-31.md) |
| M918 | 2026-12-10 00:40:30 | registro de resultados y archivo del cambio | [Cierre documental y archivo de GL-31](M918-2026-12-10-cierre-archivo-gl-31.md) |
| M920 | 2026-12-10 00:47:42 | corrección del registro, stage, commit, push y consulta del CI | [Corrección de la numeración y publicación del cierre de GL-31](M920-2026-12-10-correccion-numeracion-gl-31.md) |
| M922 | 2026-12-10 00:53:14 | registro de resultados | [Registro del CI del cierre de GL-31](M922-2026-12-10-ci-cierre-gl-31.md) |
| M923 | 2026-12-10 00:55:00 | stage, commit, push y consulta del CI | [Commit documental del registro del CI de GL-31](M923-2026-12-10-commit-registro-ci-gl-31.md) |
| M928 | 2026-12-10 00:59:38 | registro de resultados | [Registro del CI del commit documental de GL-31](M928-2026-12-10-ci-commit-documental-gl-31.md) |
| M929 | 2026-12-10 01:01:31 | stage, commit, push y consulta del CI | [Commit documental del registro del CI de `9b2a72d`](M929-2026-12-10-commit-registro-ci-9b2a72d.md) |
| M932 | 2026-12-10 01:06:22 | registro de resultados | [Registro del CI de `541c3eb`](M932-2026-12-10-ci-541c3eb.md) |

M912 («termino el ci?», sin registro propio) encontró en `failure` los CI
[48436070402](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48436070402) de `0e6667c` y [48439244825](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48439244825) de `ac17049`, solo
en `scan_ruby`, por avisos contra `addressable` 2.9.2. M913 pidió el
mantenimiento como GL-31: ticket, cambio de OpenSpec y actualización a
2.10.0 solo en `Gemfile.lock`, con `bin/ci` en verde (827 ejemplos). El
ticket es [GL-31](../../tickets/GL-31-addressable-2-10-0.md). M914
publicó el commit `c63903d`. M915 a M917 («termino el ci?», sin registro
propio) preguntaron por su CI: en M915 estaba en curso, en M916 había
terminado en `success`
([48441144115](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48441144115), 827 ejemplos y 0 fallos), y M917 se
respondió sin consultar de nuevo. M918 registró ese resultado y archivó
el cambio. M913, M914 y M918 se registraron en M918. M920 corrigió su
numeración y publicó el commit de este cierre, `130c25e`; se registró en
el mismo paso. M921 («termino el ci?», sin registro propio) encontró su
CI [48443093314](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48443093314) en `success`, con 827 ejemplos y 0
fallos, y M922 registró ese resultado.
M923 publicó el commit de ese registro, `9b2a72d`; se registró en el
mismo paso. M924 a M927 («termino el ci?», sin registro propio)
consultaron su CI: seguía en curso hasta M927, que lo encontró en
`success` ([48444003144](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48444003144), 827 ejemplos y 0 fallos), y
M928 registró ese resultado. M929 publicó el commit de ese registro, `541c3eb`; se
registró en el mismo paso. M930 verificó que su mensaje no tiene
trailers, M931 («termino el ci?») encontró su CI [48444962493](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48444962493)
en `success`, con 827 ejemplos y 0 fallos, y M932 registró ese resultado.
M928 a M932 no son los números iguales de la numeración anterior,
corregida en M920.

**Numeración.** El número sale de la posición en la transcripción,
contada desde M879 (último registrado, 2026-12-09 19:46:36 UTC), con la
opción A decidida por Pablo en M366 y aplicada estrictamente por su
pedido de M920:

- no se numeran las respuestas breves: «ya la ingrese», «Listo, podes
  seguir», «si, intentalo de nuevo» y diez «Listo» o «listo»;
- no se numeran los mensajes encolados a mitad de un turno: «Julio no
  tiene nada que ver» (2026-12-09 23:38:35 UTC) y «no entiendo esto»
  (23:39:26 UTC);
- no se numeran los comandos (`/chrome`, dos veces, con su salida) ni las
  notificaciones de tareas;
- la imagen de 2026-12-09 21:49:50 UTC ocupa dos posiciones, M885 y M886,
  como M72 y M73;
- sí se numeran las preguntas breves que piden información, como
  «ahora?» (M882), «podes repetir el ultimo prompt?» (M899) y «termino el
  ci?» (M912 y M915 a M917).

Con esas reglas, M880 a M882 son los pedidos posteriores a M879
(autorización del commit de `66247bc`, consulta de su CI y «ahora?») y
M883 a M911, los pedidos de la demo y del README. M880 a M912, M915 a
M917, M919, M921, M924 a M927, M930 y M931 no tienen registro
propio. M919 autorizó el commit de este
cierre; se detuvo antes del commit porque la numeración aplicada en M918
contradecía la opción A.

**Corrección (M920).** M918 había numerado estos pedidos como M928, M929
y M933, con reglas que contradecían la opción A (numeraba las respuestas
breves y los mensajes encolados). M920 corrigió los números, los nombres
de archivo y las referencias; los textos, las horas y los SHA-256 no
cambiaron.

## Conversación de acompañamiento

**No aportada.** Según declaración de Pablo, los pedidos pegados se
prepararon con ChatGPT en una conversación de acompañamiento y después se
pegaron en Claude Code. Esa conversación no está aportada como archivo y
su modelo no está verificado.
