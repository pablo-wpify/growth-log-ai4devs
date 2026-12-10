# Prompts de referencia

Esta guía reúne ejemplos breves de cómo se usó el desarrollo guiado por
especificaciones en Growth Log. **Son síntesis representativas, no citas
literales**. El registro cronológico y la evidencia de los pedidos están en
[`prompts.md`](prompts.md).

## 1. Delimitar un incremento antes de implementarlo

> Analizá el objetivo y el estado del repositorio. Proponé un ticket y un
> cambio OpenSpec con criterios verificables, riesgos y decisiones que
> necesiten aprobación. No implementes hasta que apruebe la propuesta.

Aplicación: separar requisitos, decisiones, diseño, tareas y evidencia antes
de tocar código.

## 2. Comprobar una frontera de privacidad

> Agregá pruebas para el actor autorizado y para quien no debe acceder,
> incluida la URL directa. Usá datos ficticios y verificá que una persona
> no pueda leer feedback ajeno. Implementá solo después de ver fallar las
> pruebas por la razón esperada.

Aplicación: privacidad por defecto, alcance por asignación y respuestas 404
cuando corresponde.

## 3. Estabilizar una prueba de sistema intermitente

> Reproducí la falla en el ejemplo aislado y en los anchos afectados. Después
> de cada envío que navega a un documento nuevo, esperá una señal exclusiva
> de la página nueva. No agregues pausas fijas ni reintentos. Repetí las
> corridas para comparar antes y después.

Aplicación: sincronización con la navegación real del formulario de
invitaciones, con evidencia de estabilidad en corridas repetidas.

## 4. Evitar que un error de base registre feedback

> Forzá un rechazo real de la base con una cadena ficticia identificable.
> Verificá que el log conserve clase del error, código y request ID, pero
> que no incluya la cadena en mensaje, causas ni backtrace. Confirmá que la
> respuesta siga siendo 500.

Aplicación: redactar errores de base sin registrar contenido de entradas ni
motivos de revocación.

## Incrementos relacionados

- [GL-27: estabilidad de pruebas de invitaciones](docs/tickets/GL-27-estabilizar-prueba-invitaciones.md)
- [GL-28: revocación administrativa de comparticiones](docs/tickets/GL-28-revocacion-administrativa.md)
- [GL-29: respaldo y registro seguro de errores](docs/tickets/GL-29-respaldo-y-errores.md)
