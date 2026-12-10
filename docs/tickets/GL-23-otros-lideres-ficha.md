# GL-23. Nombres de los otros líderes en la ficha (T4.2)

> Ticket de la entrega final de Growth Log. GL-23 es el siguiente ID libre
> después de GL-22: no aparece en el repositorio, los cambios de OpenSpec,
> las ramas ni el historial. Cambio de OpenSpec:
> [`gl-23-otros-lideres-ficha`](../../openspec/changes/archive/2026-12-08-gl-23-otros-lideres-ficha/proposal.md),
> archivado (M790).
> **Estado (08/12/2026): publicado en `6898279`, con el CI remoto en verde
> según Pablo ([48161293091](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48161293091), 746 ejemplos y 0 fallos; tarea 4.1).**
> Pedido por Pablo («Implementemos I4 / T4.2 de Anexo G»), con
> documentación SDD e implementación en el mismo paso, como GL-21. Pablo
> aprobó P-88 a P-91 y dio su conformidad visual sobre la captura real de
> la ficha (M781). Pablo había decidido no desplegarlo para esta entrega,
> porque no es un requisito para presentarla (M790). **Después, según
> Pablo, el deploy final de Render llegó a `66247bc`, que lo incluye**
> (fecha del deploy no verificada); la comprobación en Render no está
> registrada. El cambio está archivado.

## Problema

En la ficha de una persona, un líder no sabe quién más la acompaña. El
criterio 1.18 del Anexo A lo pide, y T4.2 del Anexo G lo implementa. GL-19
lo dejó fuera a propósito (P-85: «Sin T4.2: la ficha no muestra a los
otros líderes»), y las specs vigentes lo prohíben de forma explícita.

## Fuente

- **Anexo G, T4.2:** «nombres de los otros líderes en la ficha»; procede de
  MVP-BE-1, criterio 1.18, depende de T1.4; aceptación: «pasa PT-12».
- **Criterio 1.18:** «**Entonces** veo los nombres de los demás líderes
  activos asignados a esa persona, sin sus entradas privadas ni sus datos
  de contacto. *(PP-2)*».
- **PT-12:** con dos líderes activos asignados a la misma persona, uno abre
  la ficha y ve el nombre del otro, no sus entradas privadas ni sus datos
  de contacto; un líder sin asignación no los ve.

## Decisiones de Pablo (aprobadas el 08/12/2026, M781)

- **P-88. Ubicación y texto.** Una línea en el encabezado de la ficha,
  debajo del rol y el equipo: «Otros líderes: Lara Líder y Leo Líder».
- **P-89. Quiénes.** Solo líderes con cuenta y asignación activas con la
  persona (ni invitadas ni desactivadas), sin la cuenta que mira,
  ordenados por nombre. Incluye a una administradora asignada, que para esa persona es
  líder (1.21).
- **P-90. Sin otros líderes.** La línea no se muestra.
- **P-91. Solo nombres.** Sin correos, función de la cuenta, fechas,
  enlaces ni acciones. La ficha no ofrece compartir: el selector sigue en
  el detalle de la entrada (P-83).

P-85 queda reemplazada en su primera parte (la ficha ahora muestra los
nombres); su segunda parte, el selector del detalle con solo los
destinatarios elegibles, no cambia.

## Alcance

- La ficha del líder (`PeopleController#show` y la ficha que vuelve a
  mostrarse con errores del formulario completo).
- Specs `people-browsing` («Ficha con datos mínimos») y `entry-sharing`
  («Destinatarios elegibles»).

## Exclusiones

- La vista de administración de la persona, que ya muestra sus
  asignaciones, no cambia.
- Sin cambios en el alcance de entradas, la compartición, el listado ni la
  autorización.
- El resto de I4 que queda (la rama del feed) depende de I6.

## Criterios de aceptación

- **CA1.** Con dos líderes activos asignados a la misma persona, cada uno
  ve en la ficha el nombre del otro (PT-12).
- **CA2.** La ficha no muestra las entradas privadas de los otros líderes
  ni su correo u otro dato de contacto.
- **CA3.** No aparecen la cuenta que mira, cuentas invitadas o
  desactivadas, ni líderes con la asignación terminada.
- **CA4.** Un líder sin asignación con la persona no ve la ficha (404) ni,
  por lo tanto, esos nombres.
- **CA5.** Sin otros líderes, la línea no aparece.
- **CA6.** `bin/ci` en código 0 y `openspec validate --all --strict` en
  verde.
