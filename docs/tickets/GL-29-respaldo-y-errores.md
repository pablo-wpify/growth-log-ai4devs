# GL-29. Restauración probada y errores sin feedback (I9: T9.3 y T9.4)

> Ticket de la entrega final de Growth Log. GL-29 es el siguiente ID libre
> después de GL-28: no aparece en el repositorio, los cambios de OpenSpec,
> las ramas ni el historial (comprobado el 09/12/2026, M860). Cambio de
> OpenSpec: [`gl-29-respaldo-y-errores`](../../openspec/changes/archive/2026-12-09-gl-29-respaldo-y-errores/proposal.md),
> archivado (M866).
> **Estado (09/12/2026): publicado en `4ecc443`, con el CI remoto en verde
> según Pablo (tarea 4.1, M861 a M865), archivado y desplegado en
> `66247bc`, según Pablo.** El despliegue se hizo en el despliegue final
> conjunto, por decisión de Pablo (M866); la comprobación de GL-29 en
> Render no está registrada.
> Pedido por Pablo («Implementá el plan aprobado para I9 y GL-27», M860),
> a partir del análisis de I9 (M855) y del plan del asistente, aprobados
> con sus recomendaciones (P-110 a P-113). La restauración de T9.3 la hizo
> Pablo fuera del repositorio (M856 a M858).

## Problema

- **T9.3:** el MVP no tenía ninguna restauración probada de la base de
  producción. La base de Render es de la versión gratuita, sin backups
  automáticos, y ya tiene cuentas reales (GL-22).
- **T9.4:** cuando PostgreSQL rechaza una fila, el mensaje del error copia
  la fila completa («DETAIL: Failing row contains (…)»). Rails escribe ese
  mensaje, y el de sus causas, en el log del error 500: el texto de una
  entrada o el motivo de una revocación podían quedar en los logs.
  Comprobado en local con datos ficticios en el análisis de I9 (M855).

## Fuente

- **Anexo G, I9:** «la aplicación desplegada envía invitaciones reales y
  tiene backups con una restauración probada». Decisiones que lo
  bloqueaban: ADR-7 (despliegue y backups) y ADR-8 (proveedor de correo).
- **T9.3:** backups y restauración probada; sección 8, capa 3; depende de
  T9.1; aceptación: «una restauración completa en una base descartable».
- **T9.4:** seguimiento de errores sin contenido de feedback; sección 8,
  capa 8, y ADR-8; depende de T9.1; aceptación: «un error de prueba se
  registra sin el texto de la entrada».
- **Anexo B, capa 8:** «Seguimiento de errores sin contenido de feedback;
  logs con el feedback filtrado».
- **ADR-8 (Anexo D):** seguimiento de errores opcional, «servicio externo
  o solo logs»; criterio: «que ningún contenido de feedback salga de la
  aplicación».
- **RN-5:** el feedback no sale de la aplicación por servicios externos ni
  por los logs.

## Alcance

- **T9.3, documentada como cumplida con alcance acotado (P-113):** la
  restauración offline del respaldo manual informada por Pablo.
- **T9.4 (P-111 y P-112):** los errores de base de datos que llegan sin
  manejar a la pila de Rails se registran en los logs internos sin el
  mensaje ni la causa original. El log conserva la clase del error, el
  código de PostgreSQL (SQLSTATE), el `request_id` y el backtrace, y la
  respuesta sigue siendo 500. Los demás errores conservan su manejo
  actual.
- Pruebas que fuerzan un rechazo real de la base con texto ficticio en el
  contexto de una entrada y en el motivo de una revocación.

## Evidencia de T9.3 (informada por Pablo, 09/12/2026)

| Dato | Valor |
|---|---|
| Archivo | `growth-log-render-20261209-104615.pgc.gpg`, fuera del repositorio, en la carpeta de descargas de Pablo |
| Tamaño | 10.062 bytes |
| SHA-256 | `262f8aa1ae1bca6d1f3d5800138e4c857f28457b7d39e7c2ac8e820f34f0f686` |
| Cifrado | GPG simétrico, AES-256 |
| Origen | PostgreSQL 18.7 de Render, volcado con `pg_dump` 18.6 en formato personalizado |
| Contenido | 130 objetos; 13 tablas con datos |
| Restauración | sin errores, en un PostgreSQL 18.7 descartable, eliminado después |

- **Cómo se verificó:** con un script fuera del repositorio, ejecutado por
  Pablo en su terminal. Descifró en memoria, restauró con
  `--exit-on-error` y comparó el inventario del dump (tablas,
  restricciones, índices y cantidad de filas por tabla) con la base
  restaurada. Comprobó el SHA-256 antes y después.
- **Por qué 18.7:** el dump traía la opción interna `pg_attver`, que
  PostgreSQL 18.7 guarda en las columnas y un servidor 18.6 rechaza. El
  primer intento, en 18.6, falló por eso y no dio la copia por verificada
  (M857 y M858). No se editó el dump.
- **Alcance de la evidencia:** la restauración offline salió bien y el
  inventario restaurado coincide con el del dump. **No** se comparó cada
  valor, de forma independiente, con la base de producción.
- **Privacidad:** el respaldo no se copia al repositorio. No se registran
  la URL de la base, credenciales, la frase GPG ni valores de filas.
- **Lo que el asistente no vio:** la salida de la verificación real. Los
  datos de la tabla son los que informó Pablo; el asistente solo ensayó el
  script con datos ficticios.

## Decisiones (P-110 a P-113)

| # | Decisión |
|---|---|
| P-110 | Un solo ticket, GL-29, para T9.3 y T9.4. T9.2 quedó cubierta por GL-22, y T9.1 sigue aparte |
| P-111 | T9.4 registra los errores solo en los logs internos de la aplicación, sin servicio externo de seguimiento de errores (ADR-8, RN-5) |
| P-112 | Un error de base de datos sin manejar se registra con la clase del error, el código de PostgreSQL, el `request_id` y el backtrace, sin el mensaje ni la causa original; la respuesta es 500. Los demás errores conservan su manejo actual |
| P-113 | T9.3 se da por cumplida con alcance acotado: una restauración completa de una copia manual en una base descartable. Los respaldos periódicos, la retención de las copias y el vencimiento de la base gratuita de Render quedan fuera de T9.3 |

## Fuera de alcance

- T9.1 (que un CI en rojo no despliegue).
- Respaldos periódicos, retención de las copias y vencimiento o cambio de
  plan de la base de Render.
- Scripts de respaldo en el repositorio.
- Los logs propios del PostgreSQL de Render, que la aplicación no
  controla.
- Servicios externos de seguimiento de errores.
- Despliegue: lo decide Pablo después de publicar.

## Publicación (09/12/2026)

- **Commit (M861):** `4ecc443c2555103f5ec385d59438c3f66f7e6af4`
  («feat(gl-29): registrar errores de base sin contenido y documentar la
  restauración probada»), sobre `643b6a1` (GL-27), con 17 rutas de GL-29
  y solo su fila de `prompts.md`.
- **Publicación (M861):** push fast-forward `643b6a1..4ecc443` en
  `growth-log-publico/feature/entrega-final-pp`, sin force y sin `origin`,
  con la cuenta `pablo-wpify`; después se restauró `ppeuscovich-collab`.
- **CI [48369969807](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369969807) (M863 y M864):** `success` al primer intento, con
  `scan_ruby`, `scan_js`, `lint` y `test` en success y 821 ejemplos y 0
  fallos, según el resultado informado por Pablo (M865).

- **Despliegue:** diferido al despliegue final conjunto, por decisión de
  Pablo (M866). Según Pablo, el deploy final de Render llegó a `66247bc` desde `feature/entrega-final-pp`, que lo incluye (fecha del deploy no verificada).
- **Archivo (M866):** cambio archivado en
  [`openspec/changes/archive/2026-12-09-gl-29-respaldo-y-errores`](../../openspec/changes/archive/2026-12-09-gl-29-respaldo-y-errores/),
  con la spec nueva `error-logging`.

## Pendiente

- Comprobar GL-29 en Render: ya está desplegado en `66247bc`, pero la
  comprobación no está registrada.
