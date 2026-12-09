# M856. Preparar el respaldo manual de la base de Render

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-29` |
| Tipo | preparación de un procedimiento, fuera del repositorio |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `11c459e9138155fa0013e4928105d774d95e660cf57e99146873e0c762e70325` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M856 | 2026-12-09 12:44:39 |

**Numeración:** M856, por posición en la transcripción, el siguiente
después de M855. Se registra en M860.

## Texto original

````text
Preparemos el respaldo manual de la base de Render, sin cambiar el plan.

Confirma la raíz del checkout y lee las instrucciones del repo. Revisa si están disponibles Docker, un cliente PostgreSQL compatible con la versión del servidor y GPG. No hagas cambios en el repo.

Ayúdame a comprobar en el panel de Render el plan y la fecha real de vencimiento; no abras ni copies secretos. Luego prepara un procedimiento interactivo para:
1. Pedirme la External Database URL sin eco, historial ni argumentos visibles. No la imprimas ni la escribas a archivos permanentes.
2. Crear el dump con una versión compatible de pg_dump, cifrarlo con GPG y guardarlo fuera del repo y fuera de Render, en una ruta local que yo pueda confirmar.
3. Restaurarlo en una base local nueva y descartable. Compara esquema, restricciones y conteos de filas; no imprimas contenido de tablas.
4. Borrar de forma segura los temporales en éxito o error: dump sin cifrar, credenciales temporales y base descartable.
5. Informar solo ruta y tamaño del archivo cifrado, versiones de herramientas y resultado de la restauración.

No guardes datos sin cifrar ni credenciales en el repo, Descargas sin cifrado, logs o esta conversación. Si no puedes proteger la URL, cifrar la copia o completar la restauración, detente y explica el bloqueo; no uses un plan pago ni Render Shell.

No ejecutes la operación contra producción hasta que yo pueda ingresar la URL y la contraseña directamente en mi terminal interactiva. No cambies nada en Render.
````

## Resultado registrado

- **Procedimiento:** un script interactivo fuera del repositorio, en el
  directorio temporal de la sesión, que pide la URL sin eco, vuelca con
  `pg_dump` 18.6 desde la imagen `postgres:18.6`, cifra con GPG (AES-256)
  y restaura en una base descartable para comparar estructura y cantidad
  de filas.
- **Ensayo:** solo en local, con los datos ficticios de desarrollo; sin
  conexión a Render.
- **Panel de Render:** el asistente indicó qué mirar; la revisión quedó a
  cargo de Pablo y no se registra aquí su resultado.
- **Sin hacer:** cambios en el repositorio, en Render ni en su plan.
