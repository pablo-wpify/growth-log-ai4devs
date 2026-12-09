# M842. Estabilizar la prueba de sistema de invitaciones (GL-27)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | mantenimiento de pruebas |
| Tipo | mantenimiento de pruebas |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `e463fc27a42b797b1d99ef91c60dc933d92e1df98f7cb05cc2b7b201c70fc192` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M842 | 2026-12-09 11:08:22 |

**Numeración:** M842, por posición en la transcripción, el siguiente
después de M841. Se registra en el mismo paso porque el pedido lo indica.

## Texto original

````text
Estabilicemos la prueba intermitente de invitaciones como mantenimiento de tests.

Base informada: /home/pablo/code/ai4devs-entrega-1-pp, rama feature/entrega-final-pp, HEAD 234a357. Confirma la raíz con pwd y git rev-parse --show-toplevel; lee las instrucciones del repo y revisa status y diffs. Conserva todo lo existente y detente si el estado difiere inesperadamente. No toques .claude/.

El fallo observado fue en spec/system/account_invitations_spec.rb[1:2], a 375 px: Selenium lanzó “Node with given id does not belong to the document” mientras Capybara leía un elemento durante una navegación. El reintento del run 48282354432 pasó: 793 ejemplos, 0 fallos. GL-25 también quedó en verde. Trata el fallo como intermitencia probable, no como causa confirmada.

Revisa el flujo exacto de la prueba y estabiliza solo la sincronización de esa prueba. No cambies código de producción, no agregues sleeps ni reintentos automáticos, y no alteres las expectativas funcionales. Usa los patrones actuales de Capybara en el repo.

Registra los mensajes pendientes desde M834 y los resultados del CI inicial y del reintento solo después de verificar número, hora, texto y hash contra la transcripción. Documenta que el primer intento falló y el segundo pasó; no presentes el primero como fallo funcional confirmado. Sigue el patrón de mantenimiento de pruebas del repo y limita los cambios documentales a lo necesario.

Ejecuta la prueba afectada —incluidas ambas variantes de viewport—, repítela suficientes veces para comprobar estabilidad, corre bin/ci y openspec validate --all --strict. Informa los comandos y resultados.

No hagas stage, commit, push ni deploy; no toques Render. Al final enumera cualquier pendiente que siga fuera de este mantenimiento, en especial I8/I9 y la demo y el Typeform.
````

## Resultado registrado

- **Causa probable:** la carrera de GL-20 en los envíos sin Turbo de las
  invitaciones; reproducida en local con el mismo `UnknownError`.
- **Ajuste:** solo en el ejemplo afectado de
  `spec/system/account_invitations_spec.rb`, con el patrón de GL-20: una
  espera XPath con `visible: :all` del documento nuevo después de cada
  envío. Sin cambios de código, esperas fijas ni reintentos.
- **Evidencia local:** antes, 4 corridas con fallas de 80; después, 200 de
  200 en verde para `[1:1,1:2]`; el archivo completo, 9 de 10, porque otro
  ejemplo («Corregir los datos») tiene la misma carrera (1 falla en 40,
  aislado); `bin/ci` en código 0 con 793 ejemplos y 0 fallos;
  `openspec validate --all --strict` en 26 de 26.
- **Documentos:** ticket
  [GL-27](../../tickets/GL-27-estabilizar-prueba-invitaciones.md); M835 a
  M838 en GL-26 (M839 a M841, reenvíos de M838); README e índices. Sin
  OpenSpec ni plan, como GL-20.
- **Sin hacer:** stage, commit, push, deploy ni cambios en Render.
