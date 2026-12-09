# M858. Corregir la verificación de la copia cifrada

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-29` |
| Tipo | corrección de un procedimiento, fuera del repositorio |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `b708e5beeb1dd7b52f033d0016ecc01eb66bc3425175b71d3612d690c417f737` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M858 | 2026-12-09 14:03:56 |

**Numeración:** M858, por posición en la transcripción, el siguiente
después de M857. Se registra en M860.

## Texto original

````text
Arreglemos la verificación de restauración de la copia cifrada que ya se generó.

La ejecución falló durante el restore local con:
pg_restore: ERROR: unrecognized parameter "pg_attver"

Trabajá solo en el script fuera del repo:
  /tmp/claude-1000/-home-pablo/04a64dec-05b5-4685-b5a8-1f31e32219c8/scratchpad/respaldo-render.sh

Primero inspeccioná el script, el resultado completo de la ejecución y el archivo cifrado que quedó en ~/Descargas. Confirmá que esté marcado como NO VERIFICADO. No muestres ni registres la URL de la base, contraseñas, frase GPG ni datos de filas.

Determiná con documentación o fuentes oficiales de PostgreSQL qué versión/build de servidor temporal admite restaurar el metadato pg_attver que trae el dump. No asumas que la etiqueta postgres:18.6 alcanza: comprobá la versión real del contenedor temporal. No elimines ni edites manualmente las sentencias pg_attver del dump para hacer pasar la prueba.

Actualizá únicamente la imagen/configuración del PostgreSQL descartable del script, si encontrás una versión compatible. Después, verificá offline el archivo cifrado existente: pedime la frase GPG solo en la terminal interactiva, descifralo en /dev/shm, restauralo en una base temporal nueva y repetí las comparaciones de estructura e inventario de filas. Conservá el archivo cifrado original y su SHA-256. Al terminar, limpiá todos los temporales, contenedores, redes y secretos, incluso ante error.

No vuelvas a conectarte a Render, no generes otro dump, no cambies el plan ni despliegues. No hagas cambios en el repo. Si no podés determinar una imagen compatible o la restauración vuelve a fallar, detenete y reportá el error exacto sin marcar la copia como verificada.
````

## Resultado registrado

- **Causa:** el servidor de Render guarda la opción interna `pg_attver`
  en las columnas (documentada en `pg_attribute` de PostgreSQL 18);
  `pg_dump` 18.6 la copia al dump y un servidor 18.6 la rechaza.
  Reproducido en local: una base 18.7 la acepta.
- **Ajuste:** solo la base descartable del script pasó a `postgres:18.7`;
  un verificador nuevo, también fuera del repositorio, restaura un archivo
  existente sin conectarse a Render. No se editó el dump.
- **Ensayo:** con datos ficticios, en 18.7 quedó verificada y en 18.6 se
  detuvo sin marcarla como verificada.
- **Verificación real:** la corrió Pablo en su terminal; el resultado,
  informado por Pablo en M859 y M860, está en el
  [ticket de GL-29](../../tickets/GL-29-respaldo-y-errores.md).
- **Sin hacer:** conexión a Render, otro dump, cambios de plan ni en el
  repositorio.
