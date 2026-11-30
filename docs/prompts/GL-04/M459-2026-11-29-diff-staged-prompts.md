# M459. Diff staged de prompts.md

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | revisión de solo lectura |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | escrito directamente en Claude Code, sin texto pegado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `53089e286d81970a9db611946236d6f19ce0fe5caee2f926479eab7ab726454e` |
| Fecha y hora (UTC) | 2026-11-29 16:26:26 |

## Texto original

````text
git diff --cached --no-ext-diff --unified=0 -- prompts.md
````

## Resultado registrado

- **Comando:** ejecutado con `git --no-optional-locks`, en solo lectura.
- **Diff:** `prompts.md` de `9605ae5` (HEAD) a `27b4101` (stage), una
  sola línea: la fila de T1.2 de GL-04, con el rango hasta M457 y las
  frases de M456 y M457.
- **Sin cambios:** stage, árbol de trabajo y HEAD quedaron igual. Se
  registró después, junto con M458, M460 y M461.
