# M635. Entradas visibles y entradas propias en GL-19

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | `GL-19` |
| Tipo | corrección documental |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | Texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado. |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `89b5b89da72ecca0cbfe21f2426259381415d00effca74be9fd207e756089186` (del texto del mensaje fuente) |

| Envío | Fecha y hora (UTC) |
|---|---|
| M635 | 2026-12-06 16:00:23 |

**Numeración:** M635, por posición en la transcripción, con el mismo
procedimiento que M603 a M627 (las notificaciones automáticas de tareas no
se numeran).

## Texto original

````text
Aclarar en GL-19 la diferencia entre entradas visibles y entradas propias. Una entrada recibida y de solo lectura debe poder aparecer en la cronología, resúmenes y conteos definidos, pero no debe impedir que el destinatario registre su propia primera entrada para esa persona. «Registrar la primera» debe depender de si la cuenta tiene una entrada propia, según las reglas vigentes.

Actualizá los requisitos de people-browsing y las tareas o diseño necesarios para dejarlo inequívoco, con un escenario donde una entrada recibida no oculta «Registrar la primera». No cambies el alcance acordado de resúmenes y conteos, ni implementes código, toques el plan o los registros históricos, ni hagas stage, commit o push. Mostrá el diff y git status --short; ejecutá git diff --check y openspec validate --all --strict, sin correr pruebas.
````

## Resultado registrado

- **`people-browsing`:** requisito nuevo «Entradas visibles y entradas
  propias en el listado», con el escenario «Una entrada recibida no oculta
  "Registrar la primera"».
- **`feedback-capture`:** `MODIFIED` de «Registrar la primera desde el
  listado» y «"Registrar la primera" decidido con el alcance de la
  cuenta», para que no contradigan el requisito nuevo.
- **Diseño y tareas:** precisión registrada; el alcance de resúmenes y
  conteos no cambió.
- **Validación:** `git diff --check` en código 0 y `openspec validate
  --all --strict` en 24 de 24.
