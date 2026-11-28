# M442. Autorización e implementación de T1.2 de GL-04 (invitaciones de cuentas)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | implementación (SDD): autorización de la tarea 0.4 de T1.2 |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `735878c497d5d2f9743a95ee47efdbb59926a7463dbbda49293c2590fe711db5` |
| Fecha y hora (UTC) | 2026-11-28 13:55:45 |

## Texto original

````text
Autorizo la implementación de GL-04 T1.2 (invitaciones de cuentas), según el SDD aprobado en openspec/changes/gl-04-invitaciones-cuentas/.

Antes de empezar:
- Revisá el estado de Git, la rama, HEAD y el stage.
- Leé la propuesta, el diseño, las tareas y todos los deltas vigentes de T1.2.
- Conservá intactos los cambios previos que no sean de esta tarea. No incluyas M403, M427 ni .claude/.
- Registrá esta autorización siguiendo la convención de numeración por posición y actualizá los índices correspondientes. Verificá el texto literal y el SHA-256 del registro.

Implementá T1.2 siguiendo sus tareas en orden y con pruebas primero. Respetá las decisiones aprobadas, incluida R3 y la atribución de quién invitó, reenvíó o corrigió el correo. No cambies D4, ADR-2 ni el alcance aprobado.

ADR-8 y la revisión de los logs del proxy de Render siguen siendo bloqueos para producción. No elijas un proveedor de correo, no cambies configuración de Render y no despliegues. Implementá lo que permita el SDD y dejá claramente bloqueada cualquier operación que dependa de configuración pendiente.

T1.3 sigue sin autorización: no la implementes ni marques su tarea 0.4 como completa. No archives el cambio.

Al terminar:
- Corré las pruebas pertinentes y las validaciones OpenSpec.
- Revisá el diff y confirmá que ningún cambio previo ajeno a T1.2 se haya alterado o incorporado.
- Actualizá las tareas solo según el trabajo realmente terminado.
- Informá archivos modificados, pruebas y validaciones, decisiones o bloqueos pendientes, y estado de Git.
- No hagas stage, commit ni push.
````

## Resultado registrado

- **Registro:** este pedido es M442 por posición. El texto se verificó
  contra la transcripción; el SHA-256 se recalculó desde el archivo y
  coincide.
- **Antes de empezar:** rama `feature/entrega-final-pp`, HEAD `dfb9c1e`,
  stage vacío. Se leyeron la propuesta, el diseño, las tareas y los seis
  deltas de T1.2.
- **Implementación en local, con pruebas primero:**
  - Las pruebas de los grupos 1.1 a 1.7 se vieron fallar antes de
    implementar:
    - dos archivos no cargaban, porque `Invitation` e `InvitationDomains`
      no existían;
    - en los demás fallaron 59 de 121 ejemplos.
  - Después quedaron en verde.
  - Una prueba de reenviar y corregir con la configuración inválida se
    agregó después de implementar y pasó en la primera corrida.
- **Código:**
  - la migración de cuentas invitadas, invitaciones y períodos de dominio;
  - los modelos, los formularios y los servicios de invitar, reenviar,
    corregir y aceptar;
  - `AdministrationPolicy`, los controladores, las vistas y el correo;
  - el enlace «Administración» hacia «Cuentas».
- **Decisiones respetadas:**
  - la atribución de quién invitó, reenvió o corrigió el correo (M440),
    que deja los datos para R3 (M441);
  - los estados de dominio de M436 y la revocación permanente de M434;
  - P-70 y P-71.
  - No cambiaron D4, ADR-2 ni el alcance.
- **Bloqueos de producción:** `config.x.invitations.delivery_ready` es
  falso en producción.
  - No se eligió proveedor de correo, no se tocó Render y no se desplegó.
  - Siguen las tareas 4.3 (ADR-8) y 4.4 (proxy de Render).
- **Desvío:** la validación de P-73 en `Assignment` excluye a las cuentas
  invitadas, no a las desactivadas, para no romper la prueba vigente de
  GL-08 que recrea la asignación de Delia. El ajuste propuesto está en el
  diseño de T1.2, «Registro».
- **Verificación:**
  - `bin/ci` terminó con código 1, por dos causas ajenas a T1.2:
    - dos avisos de puma 8.0.3;
    - las 54 pruebas de sistema, que fallan en
      `Capybara::Selenium::Driver::ChromeDriver#reset!` con Chrome 158,
      actualizado el 22/11/2026.
  - Estilo y Brakeman en verde. RSpec sin las pruebas de sistema: 504
    ejemplos, 0 fallas.
  - La migración se revirtió en una base descartable.
  - `openspec validate --all --strict`: 23 de 23, código 0.
- **Tareas de T1.2:**
  - completas: la 0.4, las 1.1 a 1.7, las 2.1 a 2.5 y la 3.3;
  - pendientes: la 3.1 (`bin/ci`), la 3.2 (capturas y conformidad visual)
    y el grupo 4.
  - T1.3 no se implementó y su 0.4 sigue abierta.
- **Sin hacer:** sin stage, commit, push ni archivo. M403, M427 y
  `.claude/` no se tocaron.
