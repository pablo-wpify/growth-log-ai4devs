# M431. Borrador SDD de GL-04 para T1.2: invitaciones y alta de cuentas

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | fase documental (SDD) |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `4648e6dac4be76a499882391a5029718bdd3a7b60b59de534c969fd07ae697d5` |
| Fecha y hora (UTC) | 2026-11-23 13:27:11 |

## Texto original

````text
Sigamos con GL-04: antes de cerrar la revisión de T1.3, prepará el SDD de T1.2 sobre invitaciones y vinculación de cuentas. Es trabajo de diseño documental; no implementes.

Primero inspeccioná el estado actual de Git y las convenciones del repo. Revisá la autenticación vigente, las entidades User y Person, las specs relacionadas, el plan y el borrador de GL-04. No asumas que Google OAuth ya existe ni que se puede habilitar sin cambios.

Compará estos flujos:

1. La persona inicia sesión o se registra con su cuenta corporativa; luego una administradora la vincula con su ficha y asigna un líder.
2. La administradora crea la ficha, asigna al líder y envía una invitación al correo corporativo; la persona acepta y vincula su cuenta.
3. Otras variantes que surjan de la autenticación y del modelo actuales.

Recomendá un flujo. Si la invitación es la opción más adecuada, distinguí entre crear una ficha/invitación y crear credenciales: la persona debe probar que controla su cuenta; la administradora no establece ni conoce su contraseña. Precisá cómo se verifica el correo corporativo y cómo se evita crear una segunda ficha o vincular una cuenta equivocada. Si algún requisito depende de Google Workspace, dominio permitido o configuración externa, dejalo como decisión o dependencia, no como hecho existente.

T1.2 tiene que definir el ciclo de invitación y la vinculación entre cuenta y ficha. Revisá también cómo afecta a T1.3: una asignación de líder necesita una identidad concreta. Proponé las dependencias y los estados necesarios, sin dar por aprobada ninguna decisión.

Dejá las decisiones como propuestas pendientes de mi revisión. No marques la tarea 0.3 completa, no autorices la 0.4 y no cambies decisiones ya aprobadas. No agregues acceso general de administradoras al feedback. Mantené fuera de alcance cualquier implementación y el resto de GL-04 que no sea necesario para definir T1.2.

Podés modificar únicamente la documentación de GL-04 y los índices/plan estrictamente necesarios para reflejar el nuevo SDD. No alteres M403, M427 ni las carpetas `.claude/`. No hagas stage, commit, push ni archive. No corras pruebas; si cambiás deltas, ejecutá `openspec validate --all --strict`.

Al finalizar, informá el flujo recomendado y sus alternativas, las decisiones pendientes, cómo se relaciona T1.2 con T1.3, qué archivos cambiaste, el resultado de la validación y el estado de rama, HEAD y stage.
````

## Resultado registrado

- **Bloqueo consultado antes de escribir:** el pedido describía una
  vinculación entre una cuenta y la ficha de la persona acompañada, pero la
  propuesta del MVP dice que esa persona no tiene cuenta, y D4 está
  abierta y fuera del MVP. Pablo eligió que T1.2 trate las cuentas de
  líderes y administradoras, según el Anexo G y AM-5, y que el vínculo con
  la ficha quede fuera.
- **Verificado en `dfb9c1e`:**
  - no hay OAuth ni Google, mailers, cola de trabajos ni configuración de
    dominio;
  - `users.password_digest` es `NOT NULL`, y `active?` solo mira
    `deactivated_at`;
  - el filtro de logs ya cubre `token`.
- **Cambio nuevo `gl-04-invitaciones-cuentas`:**
  - propuesta, diseño, tareas (0.1 y 0.2 marcadas; 0.3 y 0.4 abiertas) y
    deltas;
  - capability nueva `account-invitations`, con 7 requisitos;
  - deltas modificados: `user-accounts` (2 requisitos), `authentication`
    (2) y `authorization` (1).
- **Comparación de flujos:**
  - se recomienda la invitación al correo (P-64);
  - el alta propia se descarta;
  - Google como forma de aceptar queda sujeto a ADR-2.
- **Decisiones:** P-64 a P-73, propuestas. Tienen alternativas explícitas
  P-66, P-67, P-68, P-69, P-71 y P-73.
- **T1.3:** nota de dependencia en P-58 del diseño. Sin cambios en sus
  deltas ni en sus tareas.
- **Otros documentos:** el ticket de GL-04 (sección «T1.2») y el plan
  (encabezado, fila 6, sección 1.1, sección 5.6 y próximo paso 9).
- **Validación:** `openspec validate --all --strict`: 23 de 23, código 0.
- **Sin hacer:** sin código, sin pruebas, sin stage, commit, push ni
  archivo.
