# M779. Nombres de los otros líderes en la ficha (GL-23, T4.2)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-23` |
| Tipo | fase documental e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Escrito directamente en Claude Code. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `9fa6be57488c0faf4c8eff634da97931423552124c04105f252fb47ebf7ccd5a` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M779 | 2026-12-08 20:20:42 |

**Numeración:** M779, por posición en la transcripción, el siguiente
después de M778. Se registra en M781.

## Texto original

````text
Implementemos I4 / T4.2 de Anexo G. Primero ubicáte en la raíz del checkout existente y leé las instrucciones del repo. Revisá el texto exacto de T4.2, el comportamiento actual y los cambios locales antes de editar. Implementá solo ese alcance, con pruebas y actualización de la documentación correspondiente. Conservá cualquier cambio ajeno que ya exista. Corré las verificaciones pertinentes y reportá archivos, resultados y pendientes. No hagas stage, commit, push ni deploy.
````

## Resultado registrado

- **Fuente revisada:** T4.2 del Anexo G (1.18, PT-12) y P-85 de GL-19, que
  las specs `people-browsing` y `entry-sharing` tenían como prohibición.
- **SDD:** ID GL-23 verificado como libre; ticket, cambio
  `gl-23-otros-lideres-ficha` con deltas de `people-browsing` («Ficha con
  datos mínimos») y `entry-sharing` («Destinatarios elegibles»), diseño y
  tareas; P-88 a P-91 propuestas por el asistente; GL-23 en el plan
  (fila 11, I4, sección 5.9 y punto 14).
- **Pruebas primero:** 6 ejemplos nuevos en `spec/requests/people_spec.rb`
  y uno ajustado en `spec/requests/entry_sharing_visibility_spec.rb`; 5
  fallaron antes de implementar porque la línea no existía.
- **Código:** `PersonPage#other_leaders_of` (solo nombres), la línea
  «Otros líderes: …» en la ficha y su estilo.
- **Verificación local:** 87 ejemplos afectados en verde;
  `bin/bundler-audit update` en código 0; `bin/ci` en código 1 en la
  primera corrida solo por RuboCop y en código 0 en la segunda, con 746
  ejemplos y 0 fallos; `openspec validate --all --strict` en 25 de 25.
- **Sin hacer:** stage, commit, push ni deploy.
