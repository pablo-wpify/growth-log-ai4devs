# Prompts: Mantenimiento de seguridad de dependencias

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M587 | 2026-12-05 17:50:17 | registro de un mantenimiento publicado | [Mantenimiento de seguridad de Rack (3.2.9)](M587-2026-12-05-mantenimiento-rack-3-2-9.md) |
| M703 | 2026-12-07 13:25:11 | registro de un mantenimiento verificado en local, sin publicar | [Mantenimiento de seguridad de `websocket-driver` (0.9.2)](M703-2026-12-07-mantenimiento-websocket-driver-0-9-2.md) |

Actualizaciones de dependencias por avisos de seguridad publicados
después de un cambio, que no pertenecen a ningún ticket. Rack 3.2.8 hizo
fallar `scan_ruby` en el CI [47545734639](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47545734639) sobre `0b4f40d`. M582 a M586, sin
registro propio, leyeron ese CI, actualizaron solo `Gemfile.lock` a Rack
3.2.9 con `bin/ci` en verde en local (642 ejemplos), crearon el commit
`f49a166` y lo publicaron, con el CI [47549586129](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47549586129) en verde. M587 registró ese
mantenimiento.

`websocket-driver` 0.9.1 hizo fallar `scan_ruby` en el CI
[47826075894](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47826075894) sobre `0b6f1c5`, de GL-21, por dos avisos de criticidad alta.
M700 a M702, sin registro propio, leyeron ese registro, actualizaron solo
`Gemfile.lock` a `websocket-driver` 0.9.2, con el checksum igual al de
RubyGems, y verificaron `bin/bundler-audit` sin vulnerabilidades y
`bin/ci` en verde en local (704 ejemplos). M703 registró ese
mantenimiento. M704 a M708, sin registro propio, prepararon el stage,
crearon el commit `9b3515b`, lo publicaron y leyeron su CI
[47832866858](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/47832866858), en verde al primer intento; M709, registrado
en GL-21, actualizó este estado y cerró la tarea 4.1 de GL-21.

La numeración es por posición en la transcripción, como en las demás
etapas de la entrega final.

## Conversación de acompañamiento

**No aportada.** Según declaración de Pablo, los pedidos pegados se
prepararon con ChatGPT en una conversación de acompañamiento y después se
pegaron en Claude Code. Esa conversación no está aportada como archivo y
su modelo no está verificado. No se reconstruye.
