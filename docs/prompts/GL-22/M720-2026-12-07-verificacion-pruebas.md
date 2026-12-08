# M720. Verificación aislada de GL-22

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | verificación local |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Escrito directamente en Claude Code. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `b4c209af316883a903592fcd69ee5f3fa939c77a82c8459fdd65b5492c8e83d6` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M720 | 2026-12-07 19:57:33 |

**Numeración:** M720, por posición en la transcripción.

## Texto original

````text
Autorizo revisar que las pruebas de GL-22 no envíen correos ni contacten Gmail real y, si son aisladas, ejecutar las pruebas afectadas, zeitwerk:check y bin/ci. No cargues credenciales, no envíes correos, no cambies delivery_ready, no despliegues ni hagas stage, commit o push. Al final mostrame resultados y git status --short.
````

## Resultado registrado

- **Aislamiento:** ninguna prueba de GL-22 envía correos ni contacta
  Gmail; la red de `GmailApiDelivery` se reemplaza en cada caso.
- **Resultados:** 20 ejemplos de GL-22 y 0 fallos; `zeitwerk:check` en
  verde; `bin/bundler-audit update` en código 0. `bin/ci`: primera corrida
  en código 1 (724 ejemplos, 1 fallo intermitente en
  `spec/system/people_listing_spec.rb[1:1:6]`, ajeno a GL-22, que pasó 10
  de 10 veces aislado); segunda corrida en código 0 (724 ejemplos, 0
  fallos).
- **Sin hacer:** credenciales, envíos, `delivery_ready`, deploy, stage,
  commit ni push.
