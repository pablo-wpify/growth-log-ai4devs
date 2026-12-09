# M857. Realizar el respaldo manual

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
| SHA-256 del texto | `02eeb3c36a030a933e5f33ed9c9f58c4daf4f524bd611455553cd3d3abd5532e` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M857 | 2026-12-09 13:13:02 |

**Numeración:** M857, por posición en la transcripción, el siguiente
después de M856. Se registra en M860.

## Texto original

````text
Prepara y realiza el backup manual de la base de Growth Log antes de que Pablo cambie el plan de Render.

La conexión será de producción y el dump contendrá cuentas y feedback reales. Trabaja en una terminal interactiva local. No uses ni muestres secretos en esta conversación.

- Confirma la raíz del checkout y verifica las versiones disponibles de Docker, GPG y las herramientas PostgreSQL. No edites archivos del repo; si necesitas un script temporal, guárdalo fuera del repo.
- Antes de conectar, pide la External Database URL con entrada oculta. No la pongas en argumentos, historial, logs ni archivos persistentes. Para pg_dump usa credenciales temporales con permisos restrictivos y elimínalas al salir, incluso si hay error.
- Crea un dump en formato custom y cifralo con GPG AES-256. Pide la clave de cifrado de forma interactiva; no la imprimas ni la guardes.
- Guarda solamente el archivo cifrado fuera del repo, en ~/Descargas. Verifica su SHA-256 y que se pueda descifrar a un temporal y listar con pg_restore.
- Restaura el dump en una base PostgreSQL local nueva y descartable, usando una versión compatible. La restauración debe terminar sin errores. Compara estructura, restricciones y cantidades de filas; no consultes ni muestres valores de las filas.
- Borra el dump sin cifrar, credenciales temporales, contenedor y base descartable al terminar. Conserva el archivo cifrado aunque falle la restauración, pero informa claramente que todavía no es una copia verificada.
- Si faltan herramientas o no puedes garantizar que secretos y datos queden protegidos, detente sin crear archivos en claro ni cambiar nada en Render.

No cambies el plan de Render ni sus variables. Después de una copia restaurada y verificada, informa la ruta y el tamaño del archivo cifrado, el SHA-256, versiones de herramientas y resultado de la restauración. No incluyas credenciales, contenido de feedback ni valores de filas.
````

## Resultado registrado

- **Procedimiento ajustado:** destino `~/Descargas` solo para el archivo
  cifrado, SHA-256, descifrado a un temporal en memoria, listado con
  `pg_restore`, restauración descartable con corte ante el primer error,
  comparación sin leer valores y limpieza también ante error; el archivo
  cifrado se conserva aunque falle la verificación, marcado como no
  verificado.
- **Ensayo:** solo en local, con datos ficticios; sin conexión a Render.
- **Ejecución real:** la hizo Pablo en su terminal; el asistente no vio la
  salida. Según Pablo (M858), la restauración falló con
  `unrecognized parameter "pg_attver"` y la copia quedó sin verificar.
- **Sin hacer:** cambios en el repositorio, en Render ni en su plan.
