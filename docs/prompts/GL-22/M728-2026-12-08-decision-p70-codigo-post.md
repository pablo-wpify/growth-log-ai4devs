# M728. Decisión sobre P-70 para GL-22: código manual por POST

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | registro de una decisión (actualización documental) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `2fd7a926cd019c055b7c488935a6773001de9c6a3b9561de0c59cbf9c19624c3` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M728 | 2026-12-08 00:13:32 |

**Numeración:** M728, por posición en la transcripción. M727, el pedido
anterior, adaptó GL-22 para que el código de invitación no viaje en la URL.
Su registro quedó pendiente, porque Pablo pidió no registrarlo en ese
paso; se registró después, con la autorización de M729.

## Texto original

````text
Registrá en GL-22 la decisión de Pablo de aceptar el flujo con código manual por POST como alternativa para este cambio. Es una actualización documental; el código ya fue adaptado y verificado.

Hechos que deben quedar fieles:
- El correo tiene un enlace genérico y un código separado; el código se envía en el cuerpo de POST como `invitation_code`.
- Las pruebas comprueban que el código no aparece en la URL y que Rails lo filtra de sus logs.
- Según el informe, `bin/ci` pasó con 734 ejemplos y 0 fallos.
- Los logs del proxy de Render no se inspeccionaron. No afirmes que se revisaron ni que Render garantiza que nunca registra el cuerpo. La documentación de Render enumera método, estado y URL; cualquier conclusión sobre el cuerpo debe presentarse como inferencia.
- No se contrató Pro. `delivery_ready` sigue en false.

Antes de editar, verificá el estado de Git y que el stage siga teniendo el SHA de `git diff --cached` informado después de la adaptación: `d931aa020229b6c08f49ecdbed734575754d4beed3c7e8ade1247a4b425d5b19`. No limpies, reemplaces ni amplíes el stage.

Actualizá solo los registros de GL-22 necesarios:
1. En `tasks.md`, registrá y cerrá la tarea 3.8 con la decisión de Pablo. Para la 3.4, deja claro que los logs no se revisaron y registra la alternativa aceptada específicamente para GL-22; no cambies la política general de P-70.
2. En `design.md`, agrega la decisión y su alcance, la evidencia local y la limitación sobre los logs reales de Render.
3. Ajusta propuesta, ticket y las referencias del plan a GL-22 solo si quedan desactualizados. Conservá intacto el texto general aprobado de P-70.
4. Si la convención exige registrar esta autorización en `docs/prompts/GL-22/`, determina el número por posición en la transcripción y verifica texto, hora y hash con la fuente. No inventes metadatos.

Las tareas 3.2, 3.3 y 3.5 siguen abiertas. No marques como hechos el envío, la validación desde Render ni el despliegue. No cambies `delivery_ready`.

No cambies código ni pruebas. No envíes correos, no toques Render, no despliegues, y no hagas stage, commit ni push. Al final, muestra el diff de este paso, `git status --short`, confirma que el stage conserva el mismo SHA y ejecuta `git diff --check` y `openspec validate --all --strict`.
````

## Resultado registrado

- **Decisión:** Pablo acepta, solo para GL-22, el código manual por POST
  como alternativa al token en la consulta y a la revisión de los logs del
  proxy de Render antes del despliegue (diseño, D7).
- **Tareas:** 3.8 cerrada con la decisión, y 3.4 cerrada sin revisión. Los
  logs de Render no se inspeccionaron y no se contrató Pro. Siguen
  abiertas 3.2, 3.3 y 3.5.
- **Inferencia, no comprobación:** que el proxy no registre el cuerpo se
  deduce de los campos que lista la documentación de Render según Pablo
  (método, estado y URL).
- **Documentos:**
  - el diseño: D6, D7, una nota en D4, la pregunta abierta resuelta y su
    registro;
  - el ticket;
  - las referencias a GL-22 del plan (fila 10 y punto 13 de la sección
    6). El texto general de P-70 no cambia.
- **Registro:** este archivo, el README de GL-22 y su fila en
  `prompts.md`.
- **Sin hacer:** cambios de código o pruebas, `delivery_ready` (sigue en
  `false`), envío, cambios en Render, despliegue, stage, commit ni push.
