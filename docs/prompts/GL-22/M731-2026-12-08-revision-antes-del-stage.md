# M731. Revisión de los cambios unstaged de GL-22 antes del stage

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-22` |
| Tipo | revisión de solo lectura |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `c59b6fa87ad2058ad1c478bad9d72dc10025653efa9825495ae97e0ada947b7f` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M731 | 2026-12-08 00:33:06 |

**Numeración:** M731, por posición en la transcripción, el siguiente después de M730. El texto termina con tres comillas
invertidas pegadas al final; son parte del mensaje fuente y se conservan.
Se registra en M733, que lo pidió.

## Texto original

````text
Revisá los cambios unstaged de GL-22 y reportá si están listos para stage. No edites nada.

Precondiciones:
- Confirmá rama y estado de Git.
- El stage debe conservar el SHA `d931aa020229b6c08f49ecdbed734575754d4beed3c7e8ade1247a4b425d5b19`. Si no coincide, no restaures ni modifiques nada: informa la diferencia.
- Revisá el diff unstaged y los archivos nuevos por separado del contenido ya staged.

Verificá:
- Que el delta de OpenSpec y las tareas reflejen la alternativa aprobada en M728 solo para GL-22; que indiquen claramente que los logs de Render no se inspeccionaron y que el texto general de P-70 no cambió.
- Que 3.4 figure cerrada por esa alternativa, sin afirmar que se revisaron los logs; que 3.2, 3.3 y 3.5 sigan abiertas; y que `delivery_ready` continúe en `false`.
- Que M727, M728 y M729 estén enlazados correctamente en el README de GL-22 y en `prompts.md`, sin metadatos inventados ni enlaces rotos.
- Que no haya cambios ajenos ni valores sensibles.

Ejecutá `git diff --check` y `openspec validate --all --strict`. Mostrá `git status --short`, el SHA del stage antes y después, y un resumen del diff unstaged.

No hagas stage, commit, push, deploy, ni ejecutes pruebas.```
````

## Resultado registrado

- **Resultado:** listos para stage. El SHA del stage,
  `d931aa02…5b19`, quedó igual antes y después.
- **Comprobado:**
  - el delta y las tareas reflejan la alternativa de M728 solo para GL-22,
    con los logs de Render sin inspeccionar y el texto general de P-70 sin
    cambios;
  - la tarea 3.4 está cerrada solo por esa alternativa; las tareas 3.2,
    3.3 y 3.5 siguen abiertas y `delivery_ready` sigue en `false`;
  - M727 a M729 coinciden con la transcripción y no hay enlaces rotos;
  - no hay cambios ajenos ni valores sensibles;
  - `git diff --check` sin problemas y `openspec validate --all --strict`
    en 25 de 25.
- **Observaciones menores:** el pendiente histórico de 3.8 en el registro
  de M727 del diseño, y tres comentarios ajenos que mencionan «el enlace
  anterior».
- **Sin hacer:** ediciones, pruebas, stage, commit, push ni deploy.
