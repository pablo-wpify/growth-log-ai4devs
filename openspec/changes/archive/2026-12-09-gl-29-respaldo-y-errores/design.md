# Design

> Publicado y archivado, no desplegado (09/12/2026). Publicado en
> `4ecc443`, con el CI remoto en verde según Pablo (4.1); el despliegue se
> difiere al despliegue final conjunto, por decisión de Pablo (4.2, M866),
> y archivado (4.3, M866). Fuente:
> `docs/tickets/GL-29-respaldo-y-errores.md`.

## Context

I9 del Anexo G (T9.3 y T9.4). GL-22 cubrió T9.2; T9.1 sigue aparte. Los
parámetros con texto de feedback ya se filtran en los logs (GL-06, F12) y
las consultas a la base no muestran sus valores, pero el análisis de I9
(M855) comprobó en local que un error de PostgreSQL por una fila rechazada
copia la fila completa en su mensaje, y que Rails escribe ese mensaje y el
de sus causas en el log del error 500. No hay servicio externo de errores.
Pablo aprobó las recomendaciones del plan (P-110 a P-113, M860).

## Goals / Non-Goals

**Goals:** registrar como evidencia la restauración probada de T9.3, con su
alcance; que un error de base de datos se registre sin el texto de la
entrada ni el motivo de una revocación (T9.4).

**Non-Goals:** T9.1, respaldos periódicos, retención, el plan de la base de
Render, scripts de respaldo en el repositorio, servicios externos de
errores y los logs del PostgreSQL de Render.

## Decisions

### D1. Redacción en un middleware (P-112)

`DatabaseErrorRedaction` va justo debajo de
`ActionDispatch::DebugExceptions`, que es quien escribe el log del error.
Atrapa `ActiveRecord::StatementInvalid` (incluye las violaciones de
restricciones y de nulos) y lanza `RedactedDatabaseError`, con un mensaje
que solo nombra la clase original, el SQLSTATE y el `request_id`, y con el
backtrace original. Lo lanza con `cause: nil`: si no, Ruby encadena el
error original y Rails lo escribe en «Causes:». Como el error nuevo no
tiene una respuesta asignada, `DebugExceptions` y `ShowExceptions`
responden 500, como antes. Rails arma el backtrace del log con
`backtrace_locations`; el error de Active Record no las trae y su causa de
PG sí, así que el error redactado toma las de la causa, sin su mensaje.
El reporte de errores de Rails (`Rails.error`) no recibe estos errores:
`ShowExceptions` los convierte en la respuesta 500 antes de que lleguen
al ejecutor, y no hay suscriptores.

Alternativas descartadas: un `rescue_from` en `ApplicationController`
(no cubre errores fuera de los controladores ni cambia lo que registra
`DebugExceptions` sin reemplazar el error) y filtrar líneas del log
(depende del formato del mensaje de PostgreSQL; denegar por defecto es
más simple).

### D2. Alcance (P-111, P-112)

Solo errores de base de datos sin manejar. Los que ya se atajan en los
controladores (`RecordNotUnique` al compartir o asignar) y los demás
errores (por ejemplo, el 404 de `RecordNotFound`) no cambian. La app no
tiene jobs propios, así que no hay otro camino de errores que cubrir.

### D3. Carga explícita

Como `GmailApiDelivery` en GL-22, el archivo vive en `lib/`, Zeitwerk lo
ignora y `config/application.rb` lo requiere antes de armar la pila de
middlewares, para que la clase no sea recargable.

### D4. Prueba con un rechazo real

La prueba agrega una restricción dentro de la transacción del ejemplo
(PostgreSQL deshace también el `ALTER TABLE`) que rechaza un texto ficticio
conocido, y activa `show_exceptions: :all`, como en producción. Así el
error sale de la base real, sin simularlo, y no cambia el comportamiento
normal.

### D5. T9.3 sin código (P-113)

La restauración la hizo Pablo con un script fuera del repositorio. Se
registra como evidencia en el ticket, con su alcance: inventario del dump
comparado con la base restaurada, sin comparar cada valor con
producción. No se agregan scripts ni requisitos de respaldo.

## Risks / Trade-offs

- **Menos detalle para diagnosticar:** sin el mensaje de la base, no se ve
  qué restricción falló. El SQLSTATE, la clase y el backtrace de la app
  alcanzan para ubicarlo y reproducirlo con datos ficticios.
- **Logs de PostgreSQL en Render:** el servidor también registra el
  error con la fila; la aplicación no lo controla.
- **Evidencia de T9.3 informada:** el asistente no vio la salida real de
  la verificación.

## Registro

- **Pruebas primero:** sin el middleware, los dos ejemplos de rechazo
  fallaron por la razón esperada: el log no tenía el código de PostgreSQL,
  y en una copia con el orden de las aserciones invertido se comprobó que
  el log sí contenía el texto ficticio. El ejemplo del 404 pasó desde el
  inicio, porque protege comportamiento existente.
- **Desvío:** la primera versión copiaba `backtrace` y el log quedaba sin
  líneas de la aplicación, porque Rails usa `backtrace_locations`, que el
  error de Active Record no trae. Se toman las de la causa de PG (D1).
- **Desvío:** la prueba incluía un suscriptor de `Rails.error` que no
  recibió ningún reporte, porque `ShowExceptions` responde antes de que el
  error llegue al ejecutor. Se quitó en lugar de dejar una aserción que no
  prueba nada, y la spec no lo menciona.
- **T9.3:** evidencia informada por Pablo, registrada en el ticket; el
  asistente no vio la salida real de la verificación.
- **Verificación local:** ver la tarea 3.1.
- **Publicación (4.1):** commit `4ecc443` (M861) y CI [48369969807](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48369969807) en `success`
  al primer intento, con 821 ejemplos y 0 fallos en `test`, según Pablo
  (M865).
- **Despliegue (4.2):** diferido al despliegue final conjunto, por
  decisión de Pablo (M866). GL-29 no está desplegado en producción.
- **Archivo (4.3, M866):** `openspec validate --all --strict` dio 27 de 27
  antes del archivo. Después, 26 de 27, porque la spec nueva
  `error-logging` quedó con el `Purpose` provisorio que escribe
  `openspec archive`; con el `Purpose` escrito, como en GL-19 (M651), 27
  de 27, sin cambiar requisitos. Delta aplicado: `error-logging` (2
  agregados, spec nueva).
- **Pendiente:** el despliegue final conjunto; T9.1 y, fuera de T9.3, los respaldos periódicos, la
  retención y el vencimiento de la base gratuita.
