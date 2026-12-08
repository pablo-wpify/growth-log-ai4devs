# M749. Stage del candidato de activación de GL-22 (detenido)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | stage (detenido) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `aa801dc388bfe64a12ed379890ba438d67e173ca12b46fa50e70da426d8aa2b3` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M749 | 2026-12-08 12:16:53 |

**Numeración:** M749, por posición en la transcripción, el siguiente
después de M748. Se registra en M751.

## Texto original

````text
Stageá el candidato de activación de GL-22, sin commit ni push.

Ubícate en /home/pablo/code/ai4devs-entrega-1-pp y confirma con pwd y git rev-parse --show-toplevel. Verifica rama feature/entrega-final-pp, HEAD d1206a4792586e77485685254bf4f94f0181287d y que el stage esté vacío.

Comprobá que los únicos cambios sean los 15 archivos modificados y estos 12 registros nuevos:
- docs/prompts/GL-22/M735-2026-12-08-registro-m734.md
- docs/prompts/GL-22/M737-2026-12-08-ubicacion-checkout.md
- docs/prompts/GL-22/M738-2026-12-08-commit-local.md
- docs/prompts/GL-22/M739-2026-12-08-push-d1206a4.md
- docs/prompts/GL-22/M740-2026-12-08-consulta-ci.md
- docs/prompts/GL-22/M741-2026-12-08-seguimiento-ci.md
- docs/prompts/GL-22/M742-2026-12-08-render-validacion.md
- docs/prompts/GL-22/M743-2026-12-08-validacion-local.md
- docs/prompts/GL-22/M744-2026-12-08-credenciales-nuevas.md
- docs/prompts/GL-22/M745-2026-12-08-activacion-envio.md
- docs/prompts/GL-22/M746-2026-12-08-plan-y-registro-m735-m745.md
- docs/prompts/GL-22/M747-2026-12-08-estado-local-en-diseno-y-tareas.md

Las 15 modificaciones esperadas son:
app/mailers/application_mailer.rb
app/services/account_invitations.rb
config/environments/production.rb
docs/desarrollo.md
docs/plan-entrega-final.md
docs/prompts/GL-22/README.md
docs/tickets/GL-22-correo-produccion.md
lib/production_mail_settings.rb
openspec/changes/gl-22-correo-produccion/design.md
openspec/changes/gl-22-correo-produccion/proposal.md
openspec/changes/gl-22-correo-produccion/specs/account-invitations/spec.md
openspec/changes/gl-22-correo-produccion/tasks.md
prompts.md
spec/config/production_mail_spec.rb

Si el stage no está vacío o aparece cualquier ruta inesperada, detenete sin cambiarlo e informá la diferencia. Excluí .claude/agents/ y .claude/skills/impeccable/.

Agregá solo esas rutas explícitas. Luego verificá git diff --cached --check, openspec validate --all --strict, que no queden cambios tracked unstaged y que .claude/ no esté en el stage. Informá nombre-estado, cantidad de archivos y SHA-256 del diff staged.

No corras pruebas, no hagas commit, push ni deploy y no envíes correos.
````

## Resultado registrado

- **Verificación previa:** raíz, rama, HEAD `d1206a4` y stage vacío
  coincidían. El árbol tenía exactamente las 14 rutas modificadas
  listadas y los 12 registros nuevos, sin rutas inesperadas fuera de
  `.claude/`.
- **Detenido sin cambiar el stage:** el pedido hablaba de «15 archivos
  modificados», pero su lista y el árbol tenían 14. Se pidió confirmar el
  número.
- **Siguiente paso:** M750 confirmó las 14 rutas y stageó las 26.
- **Sin hacer:** stage, pruebas, commit, push, deploy ni envíos.
