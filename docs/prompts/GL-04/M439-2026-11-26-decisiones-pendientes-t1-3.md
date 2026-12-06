# M439. Decisiones pendientes de T1.3 de GL-04, en formato breve

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | fase documental (SDD): presentación sin ediciones |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | texto pegado. Según declaración de Pablo, los pedidos pegados se preparan con ChatGPT en una conversación de acompañamiento que no está aportada; modelo no verificado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente; solo se quitaron las etiquetas de texto pegado que agrega Claude Code |
| Omisiones | ninguna |
| SHA-256 del texto | `b7c5b98c1b2ed4ddb8c25fd8dd7102b49c4ac90fafae4bbd87b41d5a00fae76b` |
| Fecha y hora (UTC) | 2026-11-26 18:00:51 |

## Texto original

````text
Retomemos GL-04, T1.3. Leé el estado actual del repo y el dictamen sobre P-56 a P-63 antes de actuar. Verificá también rama, HEAD y stage.

Quiero decidir las propuestas, no implementar todavía. Presentame las decisiones pendientes de forma breve y con sus consecuencias:

- P-56: enlace de Administración a Cuentas en T1.2 y sección Personas en T1.3.
- P-57: datos administrativos sin feedback, conteos ni resúmenes.
- P-58: analizá B+C frente a E. B+C impide la autoasignación y registra quién asigna, pero otra administradora todavía podría asignar a una administradora. No lo describas como un bloqueo completo de esa vía indirecta. E impediría asignar cuentas administradoras desde la pantalla, con el costo operativo que eso implica.
- P-59: recomendación A, rechazar asignaciones a personas inactivas.
- P-60: recomendación A, terminar dos veces no cambia la fecha y vuelve a la ficha.
- P-61 a P-63: recomendación de aprobar.

No cambies archivos, no marques tareas, no corras pruebas ni validaciones, y no hagas stage, commit, push ni archive. Esperá mi decisión antes de editar.
````

## Resultado registrado

- **Sin ediciones:** el pedido prohibía cambiar archivos. Se registra
  recién en M440.
- **Presentación breve:** P-56 a P-63, con sus consecuencias.
- **P-58:** B+C frente a E.
  - B+C no cierra la vía indirecta: otra administradora puede asignar a
    una administradora, y solo queda registrado.
  - E cierra la vía desde la interfaz, con un costo operativo alto:
    Render Free no tiene consola.
  - Límite común a las dos: una cuenta de líder invitada a otro correo de
    la misma persona. Se mencionó una regla de producto posible, que quien
    invita no asigne.
- **Sin hacer:** sin pruebas ni validaciones, sin stage, commit, push ni
  archivo. Rama `feature/entrega-final-pp`, HEAD `dfb9c1e`, stage vacío.
