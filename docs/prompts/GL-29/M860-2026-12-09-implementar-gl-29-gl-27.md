# M860. Implementar I9 (GL-29) y completar GL-27

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-29` |
| Tipo | fase documental e implementación (SDD) y mantenimiento de pruebas |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `819e80289664bf44f6b6efe8ae3bd4a9d2f5dcbf701fa44d8d3a3bad39ab1ad4` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M860 | 2026-12-09 17:23:09 |

**Numeración:** M860, por posición en la transcripción, el siguiente
después de M859. Se registra en el mismo paso porque el pedido lo indica.

## Texto original

````text
Implementá el plan aprobado para I9 y GL-27.

## Antes de editar

Trabajá en `/home/pablo/code/ai4devs-entrega-1-pp`. Confirmá la raíz con `pwd` y `git rev-parse --show-toplevel`; revisá instrucciones del repo, rama, HEAD, stage, estado y diffs. La base informada es `feature/entrega-final-pp` en `75d7255`. Conservá todo lo existente y detenete si encontrás cambios inesperados.

## I9: GL-29 para T9.3 y T9.4

Leé el texto exacto del Anexo G, sus criterios y dependencias, ADR-8, RN-5 y el manejo actual de errores/logs.

- T9.3: documentá como cumplida con alcance acotado la restauración offline ya informada:
  - archivo `growth-log-render-20261209-104615.pgc.gpg`, 10.062 bytes;
  - SHA-256 `262f8aa1ae1bca6d1f3d5800138e4c857f28457b7d39e7c2ac8e820f34f0f686`;
  - dump de PostgreSQL 18.7 generado con `pg_dump` 18.6; 130 objetos y 13 tablas con datos;
  - restauración sin errores en PostgreSQL 18.7 descartable, luego eliminada.
- Aclaración obligatoria: la verificación comparó el inventario del dump con el restaurado; no comparó independientemente cada valor con producción. No copies el respaldo al repo ni registres URLs, credenciales o frase GPG.
- T9.4: registra errores solo en logs internos, sin servicio externo. Agregá primero una prueba que fuerce un rechazo real de base de datos con texto ficticio en contexto y motivo de revocación. Comprobá que ese texto no aparezca en el log ni en causas/backtrace, y que sí queden la clase del error, el código PostgreSQL, el `request_id` y el backtrace.
- Implementá la redacción mínima: sin mensaje ni causa original del error de base de datos; respuesta HTTP 500. Los demás errores conservan su manejo actual.
- Elegí GL-29 tras verificar que siga libre. Creá ticket y cambio OpenSpec, actualizá el plan solo en lo necesario y registrá las decisiones aprobadas: un GL-29 para ambas tareas; logs internos; metadatos permitidos indicados; T9.3 cumplida con alcance acotado. No incluyas respaldos periódicos, retención ni vencimiento dentro de T9.3.

## GL-27

- Revisá los pendientes de GL-27. Completá los registros M843, M844 y M848, el ticket, el README de mantenimiento y solo los índices correspondientes. Verificá texto fuente, número, hora y SHA-256 según la convención. M845 y M846 son duplicados de M844: no crees archivos propios para ellos.
- Estabilizá «Corregir los datos» y «corrige el correo de una cuenta invitada» en `spec/system/account_invitations_spec.rb`.
- Reproducí primero las intermitencias con corridas aisladas; aplicá el patrón de GL-20/GL-27 (`expect_new_document_with`) después de los envíos sin Turbo. Sin esperas fijas ni reintentos ciegos.
- Después del ajuste, corré 200 veces cada ejemplo y también el archivo completo. Actualizá el ticket y los índices de GL-27.

## Validación y límites

Corré las pruebas afectadas, `bin/ci` y `openspec validate --all --strict`. Informá resultados y cualquier fallo real o intermitencia restante.

No hagas stage, commit, push ni deploy. No te conectes a Render, no cambies su plan ni vuelvas a usar la URL de base expuesta en el chat. No toques `.claude/`. Si surge una ambigüedad material no cubierta por estas decisiones, reuní las preguntas en una sola consulta antes de cambiar el comportamiento.
````

## Resultado registrado

- **Base:** raíz, rama `feature/entrega-final-pp` y HEAD `75d7255`
  confirmados, sin nada en stage y con los pendientes de GL-27 conservados.
- **GL-29 (I9):** ID libre comprobado; ticket
  [GL-29](../../tickets/GL-29-respaldo-y-errores.md), cambio
  `gl-29-respaldo-y-errores` con la spec nueva `error-logging`, plan
  (fila 16 y sección 5.14) y P-110 a P-113.
  - **T9.3:** documentada como cumplida con alcance acotado con la
    evidencia informada por Pablo; inventario del dump comparado con la
    base restaurada, sin comparar cada valor con producción. Sin copiar
    el respaldo ni registrar secretos.
  - **T9.4:** prueba primero, vista fallar con el texto ficticio en el
    log; después, `lib/database_error_redaction.rb`, cargado desde
    `config/application.rb` debajo de `DebugExceptions`. El log conserva
    la clase, el SQLSTATE, el `request_id` y el backtrace, sin el mensaje
    ni la causa original; la respuesta sigue siendo 500.
- **GL-27:** M843, M844 y M848 verificados contra la transcripción
  (texto, SHA-256, hora y orden), sin archivos para M845 y M846.
  «Corregir los datos»: 2 corridas con fallas de 80 antes del ajuste;
  «corrige el correo»: sin fallas en 160 corridas antes (80 con la CPU
  cargada), con un ajuste preventivo. Después: 200 de 200 corridas de los
  dos ejemplos y 20 de 20 del archivo completo.
- **Verificación:** `bin/bundler-audit update` en código 0; `bin/ci` en
  código 0, con 821 ejemplos y 0 fallos; `openspec validate --all
  --strict` en 27 de 27.
- **Sin hacer:** stage, commit, push, deploy, conexión a Render ni
  cambios en `.claude/`.
