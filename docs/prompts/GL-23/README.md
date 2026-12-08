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
Faltan commit, push, CI remoto y archivo. Los pedidos anteriores de esta
sesión, de M774 a M778, son de GL-22 y del plan, y siguen pendientes de
registro.
