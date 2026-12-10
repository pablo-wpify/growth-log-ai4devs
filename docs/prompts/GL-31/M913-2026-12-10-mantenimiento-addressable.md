# M913. Mantenimiento de seguridad de `addressable` (GL-31)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-31` |
| Tipo | fase documental e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `c4719b16713db39e4f190f92b3d848b84f5b8c8c57fbf1668a37f5a4e0e5399d` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M913 | 2026-12-10 00:28:46 |

**Numeración:** M913, por posición en la transcripción, el siguiente después de M912. Ver el
[README de GL-31](README.md). Se registró en M918 y su número se
corrigió en M920, con la opción A de M366.

## Texto original

````text
Atendé el fallo de seguridad de `addressable` como un mantenimiento separado.

Repositorio: `/home/pablo/code/ai4devs-entrega-1-pp`
Rama esperada: `feature/entrega-final-pp`
HEAD esperado: `ac17049`

Al empezar, verifica directorio raíz, rama, HEAD, estado de Git y stage. Lee `CLAUDE.md` y revisa `Gemfile.lock`, `Gemfile` y las instrucciones de OpenSpec. Conserva todos los cambios existentes; si encontrás cambios ajenos o una base inesperada, detenete y explícame qué encontraste.

Contexto del problema:
- Los CI de `0e6667c` (run `48436070402`) y `ac17049` (run `48439244825`) fallaron solo en `scan_ruby`.
- `bundler-audit` informó avisos nuevos para `addressable 2.9.2`.
- El CI de `66247bc` había pasado antes de que se actualizara la base de avisos.
- El informe recibido propone `addressable >= 2.10.0`, pero verifica la base y las versiones disponibles antes de elegir una versión.

Trabajo:
1. Confirma los avisos y la versión mínima que los resuelve con las herramientas del proyecto. Revisa también las restricciones de dependencias.
2. Comprueba que GL-31 esté libre en archivos e historial.
3. Prepara un ticket y el cambio SDD/OpenSpec que exijan las instrucciones del repo para este mantenimiento.
4. Actualiza solo `addressable` y las dependencias que sean estrictamente necesarias. No aproveches para actualizar otras gemas ni cambies funcionalidad de producto.
5. Corre las verificaciones pertinentes, incluida `bin/ci` y `openspec validate --all --strict`, y reporta sus resultados.
6. Revisa `git diff --check`, los enlaces locales de los documentos nuevos y el diff completo.

No hagas stage, commit, push, deploy ni cambios en Render. Al final, resume los archivos modificados, la versión elegida y por qué, los resultados de las verificaciones y cualquier riesgo o bloqueo.
````

## Resultado registrado

- **Base:** rama `feature/entrega-final-pp` y HEAD `ac17049`, con el
  stage vacío y solo `.claude/` sin seguimiento.
- **Avisos:** `bin/bundler-audit`, con la base actualizada, terminó en
  código 1 con 14 avisos contra `addressable` 2.9.2 (6 de severidad media
  y 8 baja), todos con la solución `>= 2.10.0`.
- **Versión:** 2.10.0 es la única posterior a 2.9.2 en RubyGems y pide el
  mismo `public_suffix`. La requiere solo `capybara`, del grupo `:test`.
- **GL-31:** libre en archivos, cambios de OpenSpec, ramas e historial.
  Ticket, cambio `gl-31-addressable-2-10-0` con `skip_specs: true`, como
  GL-12, y entrada en el plan.
- **Actualización:** `bundle update addressable --conservative`. Solo
  cambiaron la versión y el checksum de `addressable` en `Gemfile.lock`;
  el checksum coincide con el de RubyGems.
- **Verificación local:** `bin/bundler-audit` sin vulnerabilidades;
  `bin/ci` en código 0 con 827 ejemplos y 0 fallos;
  `openspec validate --all --strict` en 28 de 28; `git diff --check` y
  enlaces locales sin errores.
- **Sin hacer:** stage, commit, push, deploy ni cambios en Render.
