# Design

> Publicado y archivado, no desplegado (09/12/2026). Conformidad visual de
> Pablo (M850). Publicado en `a6cb857`, con el CI remoto en verde según
> Pablo (4.1); el despliegue se difiere al despliegue final conjunto, por
> decisión de Pablo (4.2, M854), y archivado (4.3, M854). Fuente:
> `docs/tickets/GL-28-revocacion-administrativa.md`.

## Context

I8 del Anexo G (T8.1). GL-19 ya dejó la compartición como una fila por
entrada y destinatario, ligada a la asignación del destinatario, con
`revoked_at` y `revoked_by_id`, y dejó el motivo de AM-3 para I8 (P-81).
La administración tiene su propio alcance (`AdministrationPolicy`) y una
regla vigente: no muestra ni consulta entradas. El Anexo G marcaba como
bloqueante qué metadatos ve el administrador; el asistente analizó I8 antes
de editar (M847) y Pablo aprobó sus recomendaciones (P-102 a P-109, M849).

## Goals / Non-Goals

**Goals:** consulta de las comparticiones vigentes con metadatos mínimos,
revocación con motivo obligatorio, PT-10 y PT-1 de punta a punta, incluido
el feed.

**Non-Goals:** mostrar el motivo o el historial de revocadas, notificar,
cambiar la revocación del autor (GL-19) o ampliar la autorización sobre
entradas.

## Decisions

### D1. Sin consultar `feedback_entries`

Los cuatro metadatos salen de la compartición sin unir la tabla de
entradas: el autor es `shared_by` (GL-19 solo deja compartir al autor), el
destinatario es `recipient`, la persona sale de `assignment.person` y la
fecha y hora, de `created_at`. Así se mantiene la regla de `authorization`
y se prueba igual que en T1.3: ninguna consulta de la sección ni de la
revocación, tampoco con error, lee `feedback_entries`.

### D2. Vigentes (P-104)

`FeedbackEntryShare.open_for_administration` es `open_for_author`: sin
revocar y con la asignación ligada activa. Incluye las de personas
inactivas, que vuelven al reactivarlas (P-80), y excluye las de
asignaciones terminadas, que no vuelven (P-79). Coincide con «Lista ·
compartida con N».

### D3. Revocación con motivo (P-105, P-106)

`revoke_by_administration(by:, reason:)` quita los espacios sobrantes y
rechaza un motivo vacío (`:reason_required`). Revoca con un solo `UPDATE`
condicionado a que siga vigente: si el autor la revocó antes o terminó la
asignación, no cambia nada (`:not_open`) y la revocación anterior se
conserva. Una restricción de la base exige que el motivo, si existe, no
esté vacío y acompañe a una revocación. Sin límite de largo, como el
contexto de una entrada: no hay precedente de límite para texto libre. La
revocación del autor (`revoke!`) no cambia y sigue sin motivo (P-81). El
motivo se filtra en los logs (`:revocation_reason`) y no se muestra en
ninguna vista.

### D4. Controlador y autorización

`Administration::SharesController` hereda de `BaseController`: toda acción
pasa por `AdministrationPolicy#manage?` y busca la compartición por el
alcance de administración. A un líder, también al autor o al destinatario,
le responde 404, como el resto de la administración. No se toca
`FeedbackEntryPolicy`: la administradora sigue sin compartir, editar ni
leer por su rol.

### D5. Interfaz (P-102, P-103, P-108)

Tercera sección de la navegación interna. Cada fila muestra la persona y
«Compartida por <autor> con <destinatario> · dd/mm/aaaa hh:mm», con un
campo «Motivo» y «Revocar compartición», que pide la confirmación del
navegador (`data-turbo-confirm`, como GL-26). Con el motivo vacío, la lista
vuelve con 422 y el error en la fila. 20 por página, con el mismo marcado
de paginación que el feed. Sin correos, por minimización de datos.

## Risks / Trade-offs

- **Contenido en la vista (RN-11):** mitigado por D1 y por pruebas que
  buscan el contexto, la evidencia, el impacto, la fecha del hecho y las
  etiquetas de señal y dimensión.
- **El motivo como canal de contenido:** no se muestra ni se registra en
  los logs; queda solo en la base.
- **Homónimos:** sin correos, dos cuentas con el mismo nombre se
  distinguen solo por la persona y la fecha y hora.

## Registro

- **Pruebas primero:** de las pruebas nuevas y ampliadas, 22 fallaron por
  la razón esperada antes de implementar (sin rutas, sin el método ni la
  columna); PT-1 y los 404 de líderes pasaron desde el inicio, porque
  protegen comportamiento existente.
- **Desvío:** el volcado de `db/schema.rb` reescribía tres restricciones
  ajenas por la versión local de PostgreSQL; se dejaron solo las líneas de
  GL-28.
- **Desvío:** el requisito de la navegación interna superaba los 500
  caracteres al sumar «Comparticiones»; se reformuló sin cambiar su
  sentido.
- **Ajuste visual:** el formulario de cada fila se veía como una tarjeta
  dentro de otra; se quitó ese marco.
- **Revisión visual (tarea 3.2, M850):** Pablo revisó las tres capturas
  reales con datos ficticios: la sección a 1280 px, la sección a 375 px y
  el estado de motivo vacío a 375 px, con el error en su fila. Resultado:
  conformidad, sin cambios pedidos. Alcance: solo esos tres casos; no se
  revisaron otros tamaños ni el motivo vacío a 1280 px.
- **Verificación local:** ver las tareas 3.1 a 3.3.
- **Publicación (4.1):** commit `a6cb857` (M851) y CI [48298996951](https://github.com/pablo-wpify/growth-log-ai4devs/actions/runs/48298996951) en
  `success` al primer intento, con 818 ejemplos y 0 fallos en `test`, según
  Pablo (M854).
- **Despliegue (4.2):** diferido al despliegue final conjunto, por
  decisión de Pablo (M854). GL-28 no está desplegado en producción.
- **Archivo (4.3, M854):** `openspec validate --all --strict` dio 27 de 27
  antes del archivo y 26 de 26 después, sin ajustes editoriales. Deltas
  aplicados: `authorization` (1 modificado), `entry-sharing` (2 agregados)
  y `people-administration` (1 modificado).
