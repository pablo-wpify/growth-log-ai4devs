# M723. Registrar los pedidos de GL-22

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | registro de prompts |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Escrito directamente en Claude Code. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `1a65a148fc3954c176ef280627615e4be91cff3ad2539d8008a45af75333b54d` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M723 | 2026-12-07 21:30:40 |

**Numeración:** M723, por posición en la transcripción.

## Texto original

````text
Autorizo registrar en docs/prompts/GL-22/ y en prompts.md los prompts de GL-22 que correspondan a esta implementación y sus verificaciones. Calculá y verificá los hashes contra la transcripción. No cambies el código ni otros registros. Conservá el stage actual y agregá al stage solo esos registros nuevos o modificados. Verificá git diff --cached --check y mostrame el diff staged y git status --short. No hagas commit, push ni deploy.
````

## Resultado registrado

- **Registro:** M717, M719, M720, M721 y este pedido en
  `docs/prompts/GL-22/`, con su README y la fila de GL-22 en `prompts.md`.
  Hashes calculados sobre los mensajes fuente de la transcripción y
  verificados. En M717 y M719 se omitió la dirección del remitente.
- **Stage:** se conservó el de M722 y se agregaron solo estos registros.
- **Sin hacer:** cambios de código u otros registros, commit, push ni
  deploy.
