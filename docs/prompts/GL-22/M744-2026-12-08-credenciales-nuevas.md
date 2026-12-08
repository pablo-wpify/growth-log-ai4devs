# M744. Validación local con las credenciales nuevas

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | validación local |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `de290312ec98829c79a4664819815482703a938e67f1779f87b2f8c650603321` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M744 | 2026-12-08 04:01:48 |

**Numeración:** M744, por posición en la transcripción, el siguiente
después de M743. Se registra en M746.

## Texto original

````text
En /home/pablo/code/ai4devs-entrega-1-pp, confirmá con pwd y git rev-parse --show-toplevel que estás en la raíz, en feature/entrega-final-pp y en HEAD d1206a4792586e77485685254bf4f94f0181287d.

Voy a probar las credenciales nuevas. Pedime interactivamente los valores de las variables necesarias, sin mostrarlos ni guardarlos en archivos, argumentos o logs. Ingresaré el secreto y el refresh token nuevos, no los anteriores.

Ejecutá:
1. bin/rails growth_log:correo:estado
2. Si termina en código 0 y no informa variables faltantes, bin/rails growth_log:correo:oauth

Al terminar, limpiá las variables de la sesión y reportá solo códigos de salida y errores sanitizados. No envíes correos, no cambies delivery_ready, no despliegues ni modifiques archivos o Git.
````

## Resultado registrado

- **Script:** se ajustó para correr `growth_log:correo:oauth` solo si
  `growth_log:correo:estado` termina en código 0 sin variables faltantes.
- **Resultado, según Pablo (informado en M745 y M746):** `estado` en
  código 0, con todas las variables presentes y el hostname cargado a
  mano para esa prueba, y `oauth` en código 0 con solo `gmail.send`. El
  asistente no vio esas salidas.
- **Sin hacer:** envíos, cambios en `delivery_ready`, despliegue ni
  cambios en el repositorio.
