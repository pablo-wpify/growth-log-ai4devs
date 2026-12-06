# M620. Purpose de people-administration

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-18` |
| Tipo | ajuste de la spec principal tras el archivo |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `a8279a980022ba0dd83e28194750d1e893360e9406a941e2369dd732d0055c34` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M620 | 2026-12-06 14:36:12 |

**Numeración:** M620, por posición en la transcripción, con el mismo
procedimiento que M603 a M619. Se registró en M621.

## Texto original

````text
Actualizá exclusivamente el Purpose de openspec/specs/people-administration/spec.md para incluir dar de baja y reactivar personas. Conservá el alcance y la redacción existentes, y dejá claro que esas acciones no eliminan a la persona, sus asignaciones ni sus entradas. No cambies requisitos, registros históricos ni otros archivos.

Verificá rama feature/entrega-final-pp, HEAD 935b5e945d8d715568855235f42505f6f6775474 y stage vacío. Si algo no coincide, detenete. No hagas stage, commit, push ni archive.

Mostrame el diff y git status --short; ejecutá git diff --check y openspec validate --all --strict. No corras pruebas.
````

## Resultado registrado

- **Estado inicial:** rama `feature/entrega-final-pp`, HEAD
  `935b5e945d8d715568855235f42505f6f6775474`, stage vacío y el cierre de
  M619 sin commit.
- **Spec principal `people-administration`:** solo cambió el `Purpose`,
  que ahora incluye dar de baja y reactivar personas, sin eliminar a la
  persona, sus asignaciones ni sus entradas. La redacción y el alcance
  anteriores se conservan; los requisitos no cambiaron.
- **Validación:** `git diff --check` en código 0 y `openspec validate
  --all --strict` en 23 de 23, código 0.
- **Sin hacer:** pruebas, stage, commit, push ni archivo.
