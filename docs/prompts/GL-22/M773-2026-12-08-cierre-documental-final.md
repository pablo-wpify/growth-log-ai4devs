# M773. Cierre documental final de GL-22

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | registro de prompts, ajuste del Purpose de la spec principal y stage |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `c862ac27f504b0ea837c5fd0b773f92683aa18486670cd7db68335644eae025c` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M773 | 2026-12-08 18:41:46 |

**Numeración:** M773, por posición en la transcripción, el siguiente
después de M772. Se registra en M775.

## Texto original

````text
Haz el cierre documental final de GL-22. No cambies código, no hagas commit, push ni deploy.

Confirma la raíz con `pwd` y `git rev-parse --show-toplevel`, rama `feature/entrega-final-pp`, HEAD `a721699` y stage actual de 27 entradas con SHA-256 `6b04c9f6e9ddd70e1212e54a6019523220d9201f7fb1534a30cf0f13c802b13b`. Si no coincide, detente. Conserva el stage; no uses `git reset`.

1. Registra M768, M769 y M772 desde la transcripción, con los números y horas verificados por posición. No registres informes del asistente como mensajes fuente. Omite códigos, contraseñas, secretos y datos personales conforme a las reglas del repo. Actualiza `docs/prompts/GL-22/README.md` y `prompts.md`.

2. Conserva el registro de M771 como relato histórico: en ese momento el intento de archivo había fallado y el archivo se había revertido. Actualiza el resumen de los índices para dejar claro que M772 acortó los requisitos y archivó GL-22 con éxito.

3. Revisa la decisión de M711 y el estado de GL-21. Si confirma que el propósito de la spec principal debe describir un enlace genérico más un código manual de un solo uso, actualiza solo el `Purpose` de `openspec/specs/account-invitations/spec.md` para reflejarlo. No inventes la redacción de M711; conserva su significado.

4. Actualiza el stage con esas modificaciones y registros, agregando rutas por nombre explícito. Conserva las otras entradas staged sin alterarlas; deja `.claude/` afuera.

Valida `git diff --check`, `git diff --cached --check`, `openspec validate --all --strict` y los enlaces locales del registro. No corras pruebas de código. Si falta una fuente o falla una validación, detente y reporta el bloqueo sin descartar cambios ni limpiar el stage.

Al final informa los nuevos registros, los archivos modificados, el `git diff --cached --name-status`, número de entradas y SHA-256 del stage. No hagas commit, push ni deploy.
````

## Resultado registrado

- **Registro:** M768, M769 y M772, literales, con número, hora y SHA-256
  tomados de la transcripción. M770, una copia pegada del informe del
  asistente, sin pedido, quedó sin archivo propio.
- **Índices:** README de GL-22 y `prompts.md`. El registro de M771 se
  conserva como relato histórico (archivo revertido en ese paso), y el
  resumen agrega que M772 archivó GL-22 con éxito.
- **`account-invitations`:** con el criterio de M711 (GL-21), solo el
  Purpose cambia: la persona abre el enlace genérico del correo, escribe
  el código manual de un solo uso y elige su contraseña (GL-22). Los
  requisitos no cambiaron.
- **Verificación:** `git diff --check` y `git diff --cached --check` en
  código 0, `openspec validate --all --strict` en 24 de 24 y 138 enlaces
  locales sin roturas.
- **Stage:** 30 entradas, con SHA-256
  `b8e31743b32ad45fbc147a8d69abded55aa8d249e742aa0100ec95f048b2b05b`.
  Se publicó en el commit `f6577d73c6c0147cff66addd31825e31c922fe48`
  (M774).
- **Sin hacer:** pruebas, commit (en ese paso), push ni deploy.
