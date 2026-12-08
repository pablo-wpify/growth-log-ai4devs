# M717. Preparación del correo de producción (GL-22)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | fase documental e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | no literal: el texto es el del mensaje fuente sin las etiquetas de texto pegado, salvo la dirección del remitente, reemplazada por «[omitido: dato personal]» |
| Omisiones | la dirección de correo del remitente (1 vez), por ser un dato personal |
| SHA-256 del texto | `8edf3ad0ca475c44404f3a1b7423a0c908cc9cee10de4aa29d3546369bc5b4c0` (del texto del mensaje fuente, sin omisiones); del texto registrado: `2447627a8bb3bf0382f10c1de34f0082861ecaac3c6d86393a797610807cd806` |

| Envío | Fecha y hora (UTC) |
|---|---|
| M717 | 2026-12-07 16:18:00 |

**Numeración:** M717, por posición en la transcripción, con el mismo
procedimiento que GL-21. M716 («Priorizá activar las invitaciones…») fue la
revisión de solo lectura que la precedió y no tiene registro propio. M718
es un reenvío idéntico de M717 (mismo SHA-256): no tiene registro propio ni
generó cambios.

## Texto original

````text
Avanzá con la preparación de invitaciones para la entrega usando la dirección remitente [omitido: dato personal] por Gmail/Google Workspace SMTP y el host público onrender.com que Render asigna al servicio. No cambies el DNS de wpify.app.

Seguí el proceso SDD del repositorio para la configuración de correo en producción. Guardá credenciales solo como variables secretas de Render; nunca en el repositorio ni en la salida de comandos.

Revisá cómo obtener el host real del servicio y reemplazar example.com. Si faltan credenciales, los dominios destinatarios permitidos de P-67 o la revisión de logs de P-70, informá exactamente qué falta y detenete en ese punto.

No pongas delivery_ready en true, no envíes invitaciones reales ni despliegues hasta verificar remitente, host, dominios permitidos, P-70 y un envío controlado. Al terminar, mostrame los cambios, validaciones y git status --short. No hagas stage, commit ni push.
````

## Resultado registrado

- **Ticket y cambio:** `docs/tickets/GL-22-correo-produccion.md` y
  `openspec/changes/gl-22-correo-produccion/` (propuesta, diseño, tareas y
  delta de `account-invitations` con cuatro requisitos `ADDED`).
- **Implementación, con pruebas primero:** SMTP de Google Workspace con
  STARTTLS, enlaces HTTPS con el host del servicio en lugar de
  `example.com` y la tarea `growth_log:correo:estado`, sin valores. 12
  ejemplos nuevos, vistos fallar por la razón esperada; `bin/ci` en código
  0 con 716 ejemplos.
- **Detención:** faltaban la contraseña de aplicación y las variables en
  Render, los dominios de P-67 y la revisión de logs de P-70.
- **Reemplazado por M719:** la cuenta no ofrece contraseñas de aplicación,
  así que el SMTP se cambió por la API de Gmail con OAuth.
- **Sin hacer:** cambios de DNS, `delivery_ready`, envíos, deploy, stage,
  commit ni push.
