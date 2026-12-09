# M876. Ajuste de dominios de invitación (GL-30)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-30` |
| Tipo | fase documental e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `eaaf4c5064795303ed14b64ff14aece878ae35018f5563a71accf17c4c13360b` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M876 | 2026-12-09 19:21:25 |

**Numeración:** M876, por posición en la transcripción, el siguiente
después de M875. Se registra en el mismo paso porque el pedido lo indica.

## Texto original

````text
Implementá el ajuste de dominios de invitación aprobado como GL-30.

## Base y límites

Trabajá en `/home/pablo/code/ai4devs-entrega-1-pp`. Confirmá la raíz con `pwd` y `git rev-parse --show-toplevel`, rama `feature/entrega-final-pp`, HEAD `c48861e`, estado y diffs. La base informada no tiene cambios fuera de `.claude/`; no toques `.claude/`. Si la base o el estado difieren, detenete.

No cambies Render: la variable de producción quedará documentada como valor previsto y pendiente de que Pablo la aplique:
`wpify.app,lidr.co,auntap.com,gmail.com`
Al documentarla, advertí que debe conservar `wpify.app` y `lidr.co`, porque perderlos puede revocar invitaciones pendientes. No marques la variable como aplicada ni comprobada.

## Decisiones aprobadas

- P-114 ajusta P-67: se permiten los dominios incluidos explícitamente en la configuración, incluso proveedores públicos como `gmail.com`. Esto permite invitar a cualquier cuenta Gmail, siempre mediante invitación de una administradora.
- Usá un GL-30 con delta OpenSpec para `account-invitations`: renombrá «Dominios corporativos permitidos» a «Dominios permitidos» y agregá el escenario del proveedor público explícitamente configurado.
- `auntap.com` y `gmail.com` ya pasan la validación de formato; no agregues reglas especiales de código. La lista sigue proviniendo de `GROWTH_LOG_INVITATION_DOMAINS`.

## Trabajo

1. Leé las instrucciones, P-67, el Anexo G y la spec actual de invitaciones. Revisá la implementación existente.
2. Creá primero pruebas que comprueben:
   - con `example.test,auntap.com,gmail.com`, se aceptan invitaciones a `auntap.com` y `gmail.com`;
   - se siguen rechazando `otro.test`, `mail.gmail.com` y `gmail.co`.
   Corrélas antes de documentar el comportamiento.
3. Seguí SDD: ticket GL-30, cambio OpenSpec y delta; registra P-114 y el valor de producción previsto en `docs/desarrollo.md`; actualizá solo las referencias necesarias del plan.
4. Registrá los mensajes pendientes M873–M875 y este pedido según la convención del repo. Verificá número, hora, texto y SHA-256 contra la transcripción; no inventes datos.
5. Corré las pruebas afectadas, `bin/ci`, `openspec validate --all --strict`, `git diff --check` y las verificaciones de enlaces del repo.

No implementes el reporte para 1:1 en este cambio. No hagas stage, commit, push, deploy ni ninguna operación en Render. Al final informa archivos, decisiones, resultados y lo que quede pendiente.
````

## Resultado registrado

- **Base:** raíz, rama `feature/entrega-final-pp` y HEAD `c48861e`
  confirmados, sin cambios fuera de `.claude/`; GL-30 libre.
- **P-114** registrada como ajuste de P-67, en el ticket
  [GL-30](../../tickets/GL-30-dominios-invitacion.md) y en el plan
  (sección 5.15 y nota en P-67).
- **OpenSpec:** cambio `gl-30-dominios-invitacion` con un delta de
  `account-invitations` que renombra «Dominios corporativos permitidos» a
  «Dominios permitidos», con el mismo texto y un escenario del proveedor
  público nombrado en la lista.
- **Pruebas:** 1 de modelo y 5 de peticiones para `auntap.com` y
  `gmail.com` y para el rechazo de `otro.test`, `mail.gmail.com` y
  `gmail.co`; pasaron desde la primera corrida, porque protegen
  comportamiento existente. Sin cambios de código.
- **Producción:** `wpify.app,lidr.co,auntap.com,gmail.com` documentado en
  `docs/desarrollo.md` como valor previsto, pendiente de que Pablo lo
  aplique en Render, con la advertencia de conservar `wpify.app` y
  `lidr.co`; no aplicado ni comprobado.
- **Registros:** M873 y M874 en la etapa de GL-29; M875 y M876 aquí.
- **Verificación:** `bin/bundler-audit update` en código 0; `bin/ci` en
  código 0, con 827 ejemplos y 0 fallos; `openspec validate --all
  --strict` en 28 de 28.
- **Sin hacer:** el reporte para 1:1, stage, commit, push, deploy ni
  operaciones en Render o `.claude/`.
