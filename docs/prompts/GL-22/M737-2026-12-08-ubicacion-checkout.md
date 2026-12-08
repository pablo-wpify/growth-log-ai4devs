# M737. Ubicación en el checkout real de Growth Log

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | verificación de solo lectura |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Escrito directamente en Claude Code. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `2293c38a526671037609abb84dcb64ec5abd8b53e40bcad19cf5a629571fd1b7` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M737 | 2026-12-08 03:26:38 |

**Numeración:** M737, por posición en la transcripción. Abre una sesión
nueva de Claude Code; antes está M736, un mensaje de un solo punto, sin
pedido y sin registro propio. Se registra en M746.

## Texto original

````text
Antes de empezar, ubicate en la raíz del checkout de Growth Log: la carpeta que contiene `.git`, `Gemfile`, `app/` y `openspec/`. Si la sesión está en un scratchpad, cambia a la ruta real del repositorio; no crees ni clones otra copia. Confirma con `pwd` y `git rev-parse --show-toplevel` que estás en el checkout correcto.
````

## Resultado registrado

- **Checkout:** `/home/pablo/code/ai4devs-entrega-1-pp`, confirmado con
  `pwd` y `git rev-parse --show-toplevel`; remoto `growth-log-publico`
  (`pablo-wpify/growth-log-ai4devs`), rama `feature/entrega-final-pp`.
- **Otras carpetas:** `ai4devs-entrega-1-pp-prompts` y
  `ai4devs-entrega-1-pp-gl01b` son worktrees del mismo `.git`, no copias.
- **Sin hacer:** no se creó ni clonó otra copia, y no se tocó el stage.
