# M745. Activación del envío en producción, preparada en local

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | implementación local |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `41acc047f8f188d5a305b6fe6fddba99d0d3014a191acb245d3f0d5ad4e58e91` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M745 | 2026-12-08 04:27:30 |

**Numeración:** M745, por posición en la transcripción, el siguiente
después de M744. Se registra en M746.

## Texto original

````text
Prepará el cambio para activar el envío de invitaciones en producción.

Primero ubicáte en /home/pablo/code/ai4devs-entrega-1-pp y confirmá con pwd y git rev-parse --show-toplevel. Verificá rama feature/entrega-final-pp y HEAD d1206a4792586e77485685254bf4f94f0181287d. No toques .claude/.

Revisá config/environments/production.rb, sus pruebas y tasks.md/design.md de GL-22. Cambiá `config.x.invitations.delivery_ready` de false a true solo en producción. Actualizá las pruebas y documentación necesarias. Registrá que el OAuth local terminó en código 0 con solo gmail.send y que Render reporta d1206a4 como Live. No afirmes que se ejecutaron las tareas desde Render: el plan gratuito no tiene Shell. Dejá pendiente la evidencia del envío controlado hasta que se haga.

Corré las verificaciones pertinentes, incluido bin/ci y openspec validate --all --strict. No muestres ni guardes credenciales o tokens.

No hagas stage, commit, push, deploy ni envíes correos en este paso. Al final informá el diff y git status --short.
````

## Resultado registrado

- **Cambio:** `delivery_ready` en `true` solo en
  `config/environments/production.rb`; prueba de producción, comentarios,
  delta de OpenSpec («Habilitación autorizada del envío»), tareas,
  diseño, propuesta, ticket y `docs/desarrollo.md` actualizados.
- **Desvío:** la prueba se actualizó junto con la configuración; se
  comprobó después que falla con el `production.rb` de `d1206a4`.
- **Verificación local:** 127 ejemplos afectados en verde,
  `zeitwerk:check` en verde, `bin/bundler-audit update` en código 0,
  `openspec validate --all --strict` en 25 de 25 y `bin/ci` en código 0
  (734 ejemplos, 0 fallos).
- **Sin hacer:** stage, commit, push, despliegue ni envíos.
