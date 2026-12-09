# M828. Ciclo de vida de cuentas (GL-26, I7: T7.2 a T7.4)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-26` |
| Tipo | fase documental e implementación (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `f88d550a82fd84e16a0e87907bef44dc159078da8fefe0752117ee118e8d6bbc` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M828 | 2026-12-09 02:59:00 |

**Numeración:** M828, por posición en la transcripción, el siguiente
después de M827. Las respuestas de Pablo a la consulta del asistente son
resultados de una herramienta, no mensajes, y no se numeran. Se registra
en el mismo paso porque el pedido lo indica.

## Texto original

````text
Implementemos I7 del Anexo G: únicamente T7.2, T7.3 y T7.4. T7.1 ya está cubierto por GL-18.

Antes de empezar:
- Ubicate en /home/pablo/code/ai4devs-entrega-1-pp y confirma la raíz con pwd y git rev-parse --show-toplevel.
- Lee las instrucciones del repo y revisa rama, HEAD, git status y diffs. La base esperada es feature/entrega-final-pp en b1b2e6a; confirma el estado real y conserva todos los cambios existentes.
- Hay un resultado de CI de b1b2e6a pendiente de consulta y de registro M826. No lo confundas con I7 ni borres o alteres documentación pendiente.
- No toques .claude/.

Lee el texto exacto de I7 y T7.2–T7.4 en anexos/anexo-g-plan-incremental.md, sus criterios de aceptación, dependencias y decisiones previas. Revisa el comportamiento y las specs actuales, además de los cambios relacionados.

Implementa solo esos tres tickets. No avances I8 ni I9, ni marques T7.1 como nuevo trabajo. Elige un ID GL libre después de revisar archivos e historial. Sigue el flujo SDD: cambio OpenSpec, ticket, implementación con pruebas, y actualizaciones mínimas del plan. Registra este pedido según la convención, verificando texto fuente, número, hora y hash; no registres informes del asistente ni inventes datos.

Para evitar vueltas, resuelve con precedentes las decisiones ya cubiertas. Si queda alguna ambigüedad que cambie materialmente el comportamiento o el alcance, reúne todas las preguntas en una sola consulta antes de editar.

Ejecuta las pruebas afectadas, bin/ci y openspec validate --all --strict. Si hay interfaz, genera una captura real con datos ficticios y guárdala en ~/Descargas; no la copies al repo ni marques conformidad visual antes de mi revisión.

No hagas stage, commit, push, deploy ni cambios en Render. Al final informa el alcance, decisiones tomadas, archivos, verificaciones y pendientes.
````

## Resultado registrado

- **Fuente revisada:** I7, T7.2 a T7.4 del Anexo G, criterios 1.11, 1.12,
  1.21 y 5.11, PT-5, PT-6 y PT-9, y AM-2 y AM-4 del Anexo C. El Anexo G
  marcaba como bloqueante cómo se quita el rol de administrador.
- **Una sola consulta antes de editar:** cómo se quita el rol, reactivar,
  la cuenta propia y qué cuentas se desactivan. Pablo eligió las opciones
  recomendadas (P-98 a P-101).
- **SDD:** ID GL-26 verificado como libre; ticket; cambio
  `gl-26-ciclo-de-vida-cuentas`, con la capability nueva
  `account-lifecycle`; diseño y tareas; GL-26 en el plan (fila 14, I7,
  sección 5.12, punto 17, «ID elegidos», autorizaciones y nota).
- **Pruebas primero:** 11 ejemplos de peticiones y 3 de concurrencia;
  fallaron 11 de 14 antes de implementar, porque no existían el servicio
  ni las rutas. Sistema a 1280 y 375 px, y cobertura de rutas y
  autorización.
- **Código:** `AccountAdministration`, con el bloqueo consultivo de la
  creación del primer administrador; acciones `deactivate` y
  `change_role`; botones con confirmación en el listado de cuentas.
- **Verificación local:** `bin/ci` en código 0 a la primera, con 793
  ejemplos y 0 fallos; `openspec validate --all --strict` en 26 de 26.
- **Captura real:** `/home/pablo/Descargas/gl-26-cuentas.png`, con datos
  ficticios y fuera del repositorio.
- **Sin hacer:** conformidad visual, stage, commit, push, deploy ni
  cambios en Render. M826 (cierre documental de GL-25) y M827 (consulta
  del CI de `b1b2e6a`) siguen pendientes de registro, junto con el
  resultado de ese CI.
