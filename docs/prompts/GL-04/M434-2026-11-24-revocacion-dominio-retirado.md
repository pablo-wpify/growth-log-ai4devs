# M434. Revocación permanente de invitaciones al retirar un dominio (T1.2 de GL-04)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | fase documental (SDD): decisión de Pablo |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `7d8cb8d4105fbb7b5a02996e134fbf5f0e8d5fa4946d524598386f3fc2947cbe` |
| Fecha y hora (UTC) | 2026-11-24 22:09:17 |

## Texto original

````text
Confirmo esta regla para T1.2: cuando un dominio sale de la lista permitida, las invitaciones pendientes asociadas a ese dominio quedan revocadas permanentemente. Si el dominio vuelve a permitirse, los enlaces anteriores no reviven; la administradora debe enviar una invitación nueva, con un token nuevo.

Actualizá el SDD de T1.2 y los documentos relacionados para reflejar esa decisión en P-67/P-70 y en los requisitos y escenarios de `account-invitations`.

Antes de editar, revisá cómo puede garantizarse. La lista de dominios es configuración externa: comprobar solo la lista vigente al abrir o aceptar el enlace no alcanza, porque permitiría que un enlace reviva si el dominio se vuelve a agregar. No afirmes que la revocación ocurre automáticamente si el sistema no detecta el cambio. Documentá un mecanismo durable para detectar y recordar la revocación —o, si depende de una operación/versionado de configuración, dejá explícita esa dependencia y sus pasos— y señalá cualquier consecuencia para las invitaciones pendientes de otros dominios.

Mantené el alcance documental. No implementes código ni corras pruebas. Si cambian los deltas, ejecutá `openspec validate --all --strict`. Registrá esta decisión como M434 según la convención del repositorio y actualizá los índices necesarios.

La tarea 0.3 de T1.2 puede seguir completa si la regla y el mecanismo quedan documentados y validados. La 0.4 continúa sin autorización; la 0.3 de T1.3 sigue abierta. No hagas stage, commit, push ni archive; conservá intactos M403, M427 y las carpetas `.claude/`. Al terminar, informá los cambios, la validación y el estado de rama, HEAD y stage.
````

## Resultado registrado

- **Regla de Pablo:** retirar un dominio revoca para siempre sus
  invitaciones pendientes, y al volver a permitirlo los enlaces anteriores
  no reviven. Quedó registrada en P-67 y P-70, en el plan, en el ticket y
  en la propuesta. Reemplaza la consecuencia que el diseño había anotado en
  M433.
- **Por qué no alcanza comprobar la lista vigente:**
  - la lista es configuración externa, sin aviso de cambio;
  - Render permite guardar una variable sin reiniciar;
  - Render Free no tiene pre-deploy ni shell.
- **Mecanismo documentado en P-67:**
  - `invitations.email_domain` y `revocation_reason`;
  - la tabla `invitation_domain_periods`, con un período abierto por
    dominio;
  - una reconciliación con `pg_advisory_xact_lock` antes de cada operación
    de invitación y al abrir el listado de cuentas;
  - un doble resguardo al aceptar: `revoked_at` nulo y emisión posterior
    al período abierto;
  - los dominios retirados, visibles en el listado.
- **Dependencia operativa explícita:** un retiro que ningún proceso
  observó no se detecta. Los pasos para retirar un dominio son quitarlo,
  desplegar o reiniciar, abrir Administración › Cuentas, verificar el
  retiro y recién después volver a agregarlo. También hay una tarea de
  consola opcional. Se descartó la lista en la base porque exige una
  pantalla fuera de alcance y no hay consola en Render Free.
- **Consecuencias para otros dominios:**
  - solo se revocan las invitaciones del dominio retirado, sin
    subdominios;
  - una lista vacía o ausente revoca todas las invitaciones pendientes;
  - una entrada inválida falla de forma cerrada, sin revocar nada (detalle
    de diseño);
  - las cuentas ya aceptadas no se tocan.
- **Deltas de `account-invitations`:**
  - requisito nuevo «Revocación permanente al retirar un dominio» (400
    caracteres), con cinco escenarios;
  - ajustados «Dominios corporativos permitidos» (459) y «Cuentas en la
    vista de administración» (407).
- **Tareas:** la 1.6 es nueva; también se ajustaron la 2.1 y la 4.3. La
  0.3 de T1.2 sigue completa, con M434 agregada a su evidencia. La 0.4
  sigue sin autorización, y la 0.3 de T1.3 sigue abierta.
- **Validación:** `openspec validate --all --strict`: 23 de 23, código 0.
- **Sin hacer:** sin código, sin pruebas, sin stage, commit, push ni
  archivo.
