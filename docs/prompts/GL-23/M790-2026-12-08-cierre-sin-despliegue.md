# M790. Cierre de GL-23 sin despliegue y archivo

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-23` |
| Tipo | registro de una decisión, archivo del cambio y registro de prompts |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `10939ebdd29a04453e572a7af37bda2e02fb1932ce2452d07f2dd438438c346b` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M790 | 2026-12-08 21:23:03 |

**Numeración:** M790, por posición en la transcripción, el siguiente
después de M789. Se registra en el mismo paso porque el pedido lo indica.

## Texto original

````text
Cerrá GL-23 sin desplegarlo: registrá la decisión, archivá el cambio OpenSpec y alineá la documentación.

Confirmá primero que estás en /home/pablo/code/ai4devs-entrega-1-pp, rama feature/entrega-final-pp, con HEAD 68982790268199631ebe529d8198b8f9f81d7d88. Revisá el estado y los diffs; conservá cualquier cambio existente y detenete si hay contenido inesperado.

Registrá la decisión de Pablo: GL-23 no se despliega para esta entrega porque no es un requisito para presentarla. Dejá explícito que el cambio está implementado, publicado y con CI exitoso, pero no desplegado en producción. En tasks.md, cerrá 4.2 como decisión de alcance, sin presentarla como un despliegue realizado. Cerrá 4.3 con la evidencia del archivo.

Actualizá el diseño, la propuesta, el ticket y las referencias a GL-23 del plan si hace falta para que indiquen el estado correcto y enlacen a la ruta archivada. No modifiques código ni otros incrementos.

Registrá este pedido en docs/prompts/GL-23/ siguiendo la convención del repo: determiná número y hora por posición en la transcripción, verificá texto y hash contra la fuente y actualizá los índices. No uses informes del asistente como texto fuente ni inventes datos.

Archivá gl-23-otros-lideres-ficha con el comando OpenSpec habitual y validá el resultado con openspec validate --all --strict, git diff --check y la verificación de enlaces del repo. No repitas las pruebas de código ya pasadas.

No despliegues, no hagas stage, commit ni push, y no toques Render. Al terminar, informá qué tareas quedaron cerradas, el estado de GL-23 y los cambios que siguen sin stage.
````

## Resultado registrado

- **Decisión de Pablo:** GL-23 no se despliega para esta entrega, porque
  no es un requisito para presentarla. Está implementado, publicado en
  `6898279` y con el CI remoto en verde, pero no desplegado en
  producción. La tarea 4.2 se cerró como decisión de alcance.
- **Archivo (4.3):** el cuerpo de «Ficha con datos mínimos» del delta
  bajó de 510 a 497 caracteres al pasar la referencia «(1.18, T4.2)» al
  escenario de PT-12, sin cambiar la regla; `openspec validate --all
  --strict` dio 25 de 25. `openspec archive gl-23-otros-lideres-ficha -y`
  movió el cambio a
  `openspec/changes/archive/2026-12-08-gl-23-otros-lideres-ficha/` y
  aplicó un requisito modificado a `people-browsing` y otro a
  `entry-sharing`; después, 24 de 24.
- **Documentos:** tareas, diseño (registro «Cierre sin despliegue y
  archivo») y propuesta archivados; ticket con el enlace a la ruta
  archivada; fila 11, renglón de I4, punto 14 y nota del encabezado del
  plan.
- **Verificación:** `git diff --check` en código 0 y enlaces locales sin
  roturas.
- **Sin hacer:** pruebas de código, despliegue, cambios en Render, stage,
  commit ni push.
