# M711. Purpose de sign-in-presentation

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-21` |
| Tipo | ajuste de la spec principal tras el archivo |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `7187256da1a82da5abe731d3427951dbc148e6a6acc3315668517d6c8ee772a9` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M711 | 2026-12-07 13:51:34 |

**Numeración:** M711, por posición en la transcripción, con el mismo
procedimiento que M688 a M710. M688 a M710 no cambian.

## Texto original

````text
Autorizo actualizar el Purpose de openspec/specs/sign-in-presentation/spec.md para que también describa el encabezado y el bloque alineado del inicio de sesión. Conservá el resto de la spec y el delta archivado sin cambios.

Registrá este pedido según las convenciones de GL-21, determinando su número por posición en la transcripción. Actualizá solo los registros e índices necesarios para ese pedido.

Verificá git diff --check y openspec validate --all --strict. Mostrame el diff y git status --short. No corras pruebas ni hagas stage, commit, push o deploy.
````

## Resultado registrado

- **`sign-in-presentation`:** el Purpose suma el encabezado con el nombre
  «Growth Log», un texto breve y el título, sin promesas de acceso, y el
  bloque alineado de 24 rem que comparten el encabezado, los avisos y el
  formulario (GL-21). El resto del Purpose, los requisitos y el delta
  archivado no cambiaron.
- **Validación:** `git diff --check` en código 0 y `openspec validate
  --all --strict` en 24 de 24, código 0.
- **Sin hacer:** pruebas, stage, commit, push ni deploy.
