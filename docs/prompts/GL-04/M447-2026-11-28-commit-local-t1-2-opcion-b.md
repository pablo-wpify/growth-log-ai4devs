# M447. Commit local de T1.2 de GL-04 con la opción B

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | publicación: elección de cómo separar el commit local (respuesta a M446) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | escrito directamente en Claude Code, sin texto pegado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente, incluida la falta de tilde |
| Omisiones | ninguna |
| SHA-256 del texto | `39ee02aa0978bd29804602dbb63e7cc59b1e84215ae2634476c1fae6ad1bae12` |
| Fecha y hora (UTC) | 2026-11-28 22:27:43 |

## Texto original

````text
Opcion B
````

Responde a la pregunta de M446: opción A (incluir la documentación de T1.3), B
(versiones solo de T1.2 de los documentos compartidos) o C (dejarlos fuera).

## Resultado registrado

- **Commit local:** «feat: invite accounts by email (GL-04 T1.2)», con
  autoría de Pablo (pablo-wpify), sin push ni despliegue.
  - Se creó primero como `d91cd05`, sin este registro.
  - Pablo lo auditó y lo corrigió después con un amend, que agrega este
    registro y su fila en los índices.
  - El SHA final queda en el historial de Git.
- **Incluye 83 archivos en `d91cd05`, y este registro en el amend:**
  - la implementación, la migración, el esquema y la configuración;
  - las pruebas, los datos de GL-08, `Gemfile.lock` con puma 8.0.4 y el
    ajuste de Capybara para Chrome 158;
  - `.env.example` y `docs/desarrollo.md`;
  - el cambio `gl-04-invitaciones-cuentas` completo;
  - los registros M431 a M436 y M442 a M446.
- **Opción B:** el plan, `prompts.md`, el ticket y el índice de GL-04 se
  pasaron al stage en versiones redactadas solo con T1.2, sin tocar el
  árbol de trabajo, que conserva las versiones completas con T1.3.
- **Fuera del commit:**
  - el cambio `gl-04-administracion-personas-asignaciones`;
  - los registros M429, M430 y M437 a M441;
  - la fila de M427 y su índice, la nota de M403 y M428, y `.claude/`;
  - las capturas, que están fuera del repositorio.
  - M440 y M441 quedaron fuera porque no se indicó incluirlos y mezclan
    T1.2 y T1.3.
- **Verificación previa al commit:** el diff en stage se revisó: sin
  secretos ni `.env`, y con correos solo en dominios reservados. No se
  corrieron pruebas ni validaciones: `bin/ci` y OpenSpec ya habían pasado
  sobre este contenido (M444 y M445).
- **Después del commit:** el stage quedó vacío. Se corrigió en el árbol la
  nota vencida «Sin aprobación para implementar» de la sección T1.2 del
  ticket; en el commit ya va corregida.
