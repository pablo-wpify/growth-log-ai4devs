# Prompts: GL-22. Correo de invitaciones en producción

> Índice general: [prompts.md](../../../prompts.md), sección «Entrega
> final». Cada archivo separa los metadatos, el **texto original** del
> pedido y el **resultado registrado**, que no forma parte del pedido.

## Pedidos enviados a Claude Code

| Mensaje | Fecha y hora (UTC) | Tipo | Archivo |
|---|---|---|---|
| M717 | 2026-12-07 16:18:00 | fase documental e implementación (SDD) | [Preparación del correo de producción (GL-22)](M717-2026-12-07-configuracion-correo-produccion.md) |
| M719 | 2026-12-07 19:48:40 | cambio de diseño e implementación (SDD) | [Envío por la API de Gmail con OAuth (GL-22)](M719-2026-12-07-api-gmail-oauth.md) |
| M720 | 2026-12-07 19:57:33 | verificación local | [Verificación aislada de GL-22](M720-2026-12-07-verificacion-pruebas.md) |
| M721 | 2026-12-07 20:10:50 | registro de la verificación | [Registrar la verificación de GL-22 (tareas 1.5 y 3.1)](M721-2026-12-07-registro-verificacion.md) |
| M723 | 2026-12-07 21:30:40 | registro de prompts | [Registrar los pedidos de GL-22](M723-2026-12-07-registro-prompts.md) |
| M724 | 2026-12-07 21:33:24 | plan de la entrega final y registro de prompts | [Sumar GL-22 al plan de la entrega final (tarea 0.5)](M724-2026-12-07-plan-entrega-final.md) |
| M725 | 2026-12-07 21:36:55 | corrección del plan de la entrega final | [Estado de Render en el plan de la entrega final](M725-2026-12-07-estado-render.md) |
| M726 | 2026-12-07 21:39:35 | actualización de tareas y registro del diseño | [Estado de Render en las tareas y el diseño de GL-22](M726-2026-12-07-estado-render-tareas.md) |
| M727 | 2026-12-07 23:21:18 | cambio de diseño e implementación (SDD) | [Código de invitación fuera de la URL (GL-22)](M727-2026-12-07-codigo-fuera-de-url.md) |
| M728 | 2026-12-08 00:13:32 | registro de una decisión (actualización documental) | [Decisión sobre P-70 para GL-22: código manual por POST](M728-2026-12-08-decision-p70-codigo-post.md) |
| M729 | 2026-12-08 00:24:14 | ajuste del delta de OpenSpec y registro de prompts | [Delta de OpenSpec alineado con M728 y registro de M727 (GL-22)](M729-2026-12-08-delta-openspec-y-registro-m727.md) |
| M730 | 2026-12-08 00:28:13 | registro de prompts | [Registro de M729 (GL-22)](M730-2026-12-08-registro-m729.md) |
| M731 | 2026-12-08 00:33:06 | revisión de solo lectura | [Revisión de los cambios unstaged de GL-22 antes del stage](M731-2026-12-08-revision-antes-del-stage.md) |
| M732 | 2026-12-08 00:35:48 | stage | [Stage de los cambios revisados de GL-22](M732-2026-12-08-stage-cambios-revisados.md) |
| M733 | 2026-12-08 00:38:06 | registro de prompts y stage | [Registro de M730 a M732 y stage de sus archivos (GL-22)](M733-2026-12-08-registro-m730-a-m732.md) |
| M734 | 2026-12-08 01:28:51 | registro de prompts y stage | [Registro de M733 y stage de sus archivos (GL-22)](M734-2026-12-08-registro-m733.md) |

GL-22 prepara el envío de las invitaciones (T1.2 de GL-04) en producción
para la entrega del 09/12, sin habilitarlo. Su antecedente, sin registro
propio, es M716 (revisión de solo lectura de lo que bloqueaba las
invitaciones). M717 preparó el envío por SMTP de Google Workspace y se
detuvo por las credenciales, los dominios de P-67 y los logs de P-70;
M718, sin registro propio, es un reenvío idéntico. M719 reemplazó el SMTP
por la API de Gmail con OAuth 2.0 y solo `gmail.send`, porque la cuenta no
ofrece contraseñas de aplicación, y registró los dominios `wpify.app` y
`lidr.co` y el host de `RENDER_EXTERNAL_HOSTNAME`. M720 verificó en local:
20 ejemplos de GL-22 en verde, `zeitwerk:check` en verde y `bin/ci` en
código 0 con 724 ejemplos en la segunda corrida (la primera falló por una
prueba intermitente ajena). M721 registró esa verificación (tareas 1.5 y
3.1); M722, sin registro propio, preparó el stage; M723 pidió este
registro, y M724 sumó GL-22 al plan de la entrega final, fila 10 (tarea
0.5). M725 registró en el plan que, según Pablo, las variables de Render
están guardadas con «Save only», sin aplicar ni validar, y M726 lo
registró en las tareas 3.2 y 3.3, que siguen abiertas, y en el diseño.
M727 adaptó la aceptación para que el código de invitación no viaje en la
URL: enlace genérico y código manual por POST, con `bin/ci` en código 0 y
734 ejemplos; se registró después, porque Pablo pidió no registrarlo en
ese paso y lo autorizó en M729. En M728, Pablo aceptó ese flujo, solo para
GL-22, como alternativa a la revisión de los logs del proxy de P-70, sin
inspeccionarlos (tareas 3.4 y 3.8), y M729 alineó con eso el delta de
OpenSpec, con un requisito aparte, y registró M727 (M729 se registró en
M730). M731 revisó los cambios unstaged sin editar y M732 los stageó (52
archivos); M730 a M732 se registraron y stagearon en M733, M733 se
registró y stageó en M734, y M734 se registró en M735; el texto general de
P-70 no cambia. La dirección del remitente se omite en M717 y M719. Sin
commit, envío ni deploy; `delivery_ready` sigue en `false`.
