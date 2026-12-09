# Prompts: Mantenimiento de pruebas

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M672 | 2026-12-06 22:09:06 | mantenimiento de pruebas | [Estabilizar la prueba de sistema de T1.3](M672-2026-12-06-estabilizar-prueba-t1-3.md) |
| M675 | 2026-12-06 23:08:33 | registro de un mantenimiento | [Documentar la estabilización como GL-20](M675-2026-12-06-documentar-gl-20.md) |
| M681 | 2026-12-06 23:23:34 | seguimiento de la publicación | [Publicación de GL-20](M681-2026-12-06-publicacion-gl-20.md) |
| M842 | 2026-12-09 11:08:22 | mantenimiento de pruebas | [Estabilizar la prueba de sistema de invitaciones (GL-27)](M842-2026-12-09-estabilizar-prueba-invitaciones.md) |

Mantenimiento de pruebas que no pertenece al ticket en curso, separado de
la [etapa de seguridad de dependencias](../mantenimiento-dependencias/README.md).
M672 estabilizó `spec/system/people_administration_spec.rb[1:4]`, de T1.3
de GL-04, que fallaba de forma intermitente en el CI por una carrera de
Selenium durante navegaciones completas por formularios con Turbo
desactivado; el ajuste toca solo el spec. M673, sin registro propio,
completó la verificación; M674, también sin registro propio, pidió
corregir una frase del comentario que no estaba duplicada en el archivo,
y no hubo cambios. M675 lo documentó como
[GL-20](../../tickets/GL-20-estabilizar-prueba-sistema-t1-3.md). M676 a
M680, sin registro propio, prepararon el stage, crearon el commit
`5b7f40e`, lo publicaron y leyeron su CI [47715080380](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47715080380), en
verde al primer intento; M680 repitió el texto de M679. M681 registró la
publicación: es la primera corrida remota con el ajuste, y la evidencia de
estabilidad sigue siendo la local (180 de 180 a 375 px).

La numeración es por posición en la transcripción, como en las demás
etapas de la entrega final. M670 (borrar un archivo local con una
contraseña) y M671 (detener el servidor de desarrollo) fueron tareas
locales sin cambios en el repositorio y no se registran. La pregunta
«que paso?», enviada mientras corría M672, llegó dentro de ese turno y no
ocupa una posición propia en la transcripción.

## Conversación de acompañamiento

**No aportada.** Según declaración de Pablo, los pedidos pegados se
prepararon con ChatGPT en una conversación de acompañamiento y después se
pegaron en Claude Code. Esa conversación no está aportada como archivo y
su modelo no está verificado. No se reconstruye.

M842 estabilizó el ejemplo «muestra la confirmación, invita y vuelve al
listado» de `spec/system/account_invitations_spec.rb` (`[1:1]` y `[1:2]`),
de T1.2 de GL-04, con el mismo patrón de GL-20: falló en el intento 1 del
CI del cierre de GL-26 y pasó al reintentar solo `test`. Se documentó como
[GL-27](../../tickets/GL-27-estabilizar-prueba-invitaciones.md), sin
OpenSpec ni plan. En local: 4 corridas con fallas de 80 antes y 200 de 200
después. Otro ejemplo del archivo, «Corregir los datos», tiene la misma
carrera y queda pendiente. M842 se registró en el mismo paso, a pedido.
