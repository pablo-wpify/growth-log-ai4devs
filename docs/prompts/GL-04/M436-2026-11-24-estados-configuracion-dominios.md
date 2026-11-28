# M436. Estados de la configuración de dominios en T1.2 de GL-04 (alternativa B)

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
| SHA-256 del texto | `85936b5e568579e08104840a6eb58c7262cf12c5bd2e34649ff61bedd0903747` |
| Fecha y hora (UTC) | 2026-11-24 22:18:07 |

## Texto original

````text
Confirmo la alternativa B para T1.2, con el valor explícito `ninguno` para retirar todos los dominios intencionalmente. Actualizá la documentación del SDD y sus referencias; no implementes.

Semántica de configuración:

1. Una lista no vacía de dominios válidos permite operar normalmente.
2. El valor único `ninguno`, sin otros dominios, significa retiro intencional de todos: reconciliar, cerrar todos los períodos y revocar permanentemente todas las invitaciones pendientes. Si luego se configura una lista válida, se abren períodos nuevos; las invitaciones revocadas no reviven.
3. Variable ausente, vacía, con solo espacios, con dominios inválidos o con `ninguno` mezclado con dominios significa configuración inválida. Bloquea invitar, reenviar, corregir correo y aceptar enlaces; los enlaces responden con el 404 genérico de P-70 y el listado de cuentas muestra el aviso de configuración inválida. No reconciliar, cerrar períodos ni revocar invitaciones. Al corregir la configuración, las invitaciones no revocadas y no vencidas vuelven a funcionar.

Mantené la regla de M434 para retirar dominios individuales: cuando la aplicación observa el retiro mediante la reconciliación, revoca permanentemente las invitaciones pendientes de ese dominio. Dejá claro que quitar por error un dominio de una lista que sigue siendo válida también lo revoca; el control operativo debe revisar la variable antes de desplegar.

Actualizá P-67 y P-70, los requisitos y escenarios de `account-invitations`, el diseño, las tareas, el ticket, el plan y los índices que correspondan. En el procedimiento de Render, indicá que para retirar todos se usa `ninguno` como valor único, luego “Save and deploy”, se abre Administración › Cuentas y se verifica la revocación. Nunca usar una variable vacía para ese propósito.

Registrá esta decisión como M435 con el texto y la suma SHA-256 según la convención del repositorio. La tarea 0.3 de T1.2 puede seguir completa con M435 agregado como evidencia, una vez actualizados y validados los documentos. La 0.4 sigue sin autorizarse y la 0.3 de T1.3 sigue abierta.

No cambies código, no corras pruebas, no hagas stage, commit, push ni archive. Si modificás deltas, ejecutá `openspec validate --all --strict` y comprobá que cada requisito siga bajo 500 caracteres. Conservá intactos M403, M427 y las carpetas `.claude/`. Informá los archivos modificados, validación y estado de rama, HEAD y stage.
````

## Resultado registrado

- **Numeración:** el pedido decía «M435». Consultado, Pablo eligió numerar
  por posición: el análisis anterior es M435 y esta decisión, M436.
- **P-67:** tres estados de la configuración.
  - **Lista válida:** opera normalmente.
  - **`ninguno` como valor único:** retiro intencional de todos; revoca
    todo para siempre, y una lista válida posterior abre períodos nuevos
    sin revivir nada.
  - **Inválida** (ausente, vacía, solo espacios, entradas inválidas o
    `ninguno` mezclado): bloquea sin reconciliar, cerrar períodos ni
    revocar; al corregirla, vuelven a funcionar las invitaciones no
    revocadas ni vencidas.
  - Quedó explícito que quitar por error un dominio de una lista válida
    también lo revoca.
- **Procedimiento en Render:** revisar la variable antes de «Save and
  deploy»; para retirar todos, `ninguno` como valor único, «Save and
  deploy», abrir Administración › Cuentas y verificar; nunca una variable
  vacía.
- **P-70:** configuración inválida con el mismo 404, sin revocar.
- **Deltas de `account-invitations`:**
  - requisito nuevo «Configuración de dominios inválida» (388 caracteres);
  - reescritos «Dominios corporativos permitidos» (477) y «Revocación
    permanente al retirar un dominio» (431);
  - ajustados «Enlace inválido sin revelar la causa» (422) y «Cuentas en
    la vista de administración» (464).
  - Todos miden menos de 500 caracteres.
- **Otros documentos:** el diseño, la propuesta, las tareas (1.6 y 4.3, y
  la 0.3 con la evidencia de M436), el ticket y el plan (sección 5.6).
- **Tareas:** la 0.3 de T1.2 sigue completa. La 0.4 sigue sin
  autorización, y la 0.3 de T1.3 sigue abierta.
- **Validación:** `openspec validate --all --strict`: 23 de 23, código 0.
- **Sin hacer:** sin código, sin pruebas, sin stage, commit, push ni
  archivo.
