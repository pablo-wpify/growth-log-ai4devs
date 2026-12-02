# Proposal

> **Borrador documental (M429, 22/11/2026; decisiones en M440 y M441).**
> Pablo decidió P-56 a P-63 (`docs/plan-entrega-final.md`, sección 5.5).
> Falta la autorización para implementar.

## Why

Hoy no hay forma de crear o editar personas, ni de asignarlas a un líder o
terminar esa asignación, sin procedimientos internos: las specs `people` y
`assignments` dicen «no hay interfaz». Ser administradora no habilita
ninguna función (relevamiento de M428). D1 y PP-8, aprobadas en la
entrega 1, ya definen qué hace la administración, y el Anexo G lo pone en
T1.3. Es la brecha que más acerca al hito «primer recorrido usable» (I1) y
no depende del envío de correos (ADR-8).

Fuente: `docs/tickets/GL-04-administracion-personas-asignaciones.md`.

## What Changes

1. Una vista de administración bajo `/administracion`, solo para cuentas
   administradoras activas (P-56):
   - listado de todas las personas, con nombre, rol, equipo, estado y
     líderes con asignación activa (P-57);
   - ficha de administración de cada persona, con sus datos y sus
     asignaciones activas y terminadas (P-57).
2. Crear y editar personas: nombre obligatorio, y rol y equipo como texto
   libre (P-62). Se vuelve a la ficha de administración con un aviso
   (P-63).
3. Asignar una persona activa a una cuenta activa (P-58 y P-59) y terminar
   una asignación activa, que conserva su historia (P-60). Una segunda
   asignación activa para el mismo par no se crea y se informa (P-61).
   - **P-58 (M440):**
     - una administradora no se asigna a sí misma ni asigna una cuenta
       cuya invitación original emitió ella o cuyo correo corrigió; haberla
       reenviado no la excluye (R3, M441);
     - cada asignación registra quién la creó.
     - Esto reduce la vía indirecta hacia la capacidad de líder, pero no
       evita que alguien use otra cuenta ni que dos personas actúen de
       común acuerdo.
   - **Personas inactivas (P-59 A):** no se les asigna un líder.
   - **Terminar dos veces (P-60 A):** no cambia la fecha y vuelve a la
     ficha sin error.
4. El enlace «Administración» en la cabecera, solo para administradoras.
   - En T1.2, que va antes, lleva a «Cuentas».
   - T1.3 suma «Personas» y una navegación interna entre las dos secciones
     (P-56, M440).
5. La administración no lee feedback. La lectura de entradas y el acceso a
   la ficha del líder siguen dependiendo solo de las asignaciones y la
   autoría.

Fuera: invitaciones y alta de cuentas (T1.2), desactivar o reactivar
cuentas o personas, otorgar o quitar el rol de administrador (I7), equipos
como entidad, y compartir o revocar (I4 e I8).

## Capabilities

### New Capabilities

- `people-administration`: la vista de administración de personas y
  asignaciones, con lo que muestra, sus formularios, asignar y terminar,
  quién creó cada asignación, la navegación interna y la presentación a
  375 px.

### Modified Capabilities

- `authorization`: se precisa «Acceso de un líder a una persona» (el rol no
  abre la ficha ni las entradas) y se agregan «Vista de administración solo
  para administradoras» y «La administración no lee feedback».
- `people`: «Persona acompañada» deja de decir que no hay interfaz.
- `assignments`: «Asignación entre un líder y una persona» deja de decir que
  no hay interfaz; terminar conserva la asignación, y la asignación creada
  desde la vista registra quién la creó.
- `people-browsing`: «Navegación con sesión» (el enlace «Administración»
  solo para administradoras) y «Solo lectura y sin funciones inexistentes»
  (la administración deja de ser una función inexistente, pero sigue fuera
  del listado y de la ficha).

`feedback-capture`, `feedback-summary`, `feedback-entries` y
`visual-language` no cambian.

## Impact

- **Código previsto (al implementar, con aprobación):**
  - rutas bajo `/administracion`;
  - un controlador de administración de personas y uno de asignaciones;
  - las vistas de administración de personas, con `AdministrationPolicy`
    de T1.2 sin cambios;
  - el enlace de la cabecera y estilos con los tokens vigentes.
  - `Person` normaliza sus textos (P-62).
  - **Una migración (P-58 C):** `assignments.assigned_by_id`.
  - `PersonPolicy` no cambia.
- **Dependencia de T1.2:**
  - `AdministrationPolicy`, que se reutiliza sin cambios;
  - la atribución de cada invitación, para la regla de quien invitó;
  - el enlace «Administración», que nace allí.
- **Pruebas previstas:**
  - de políticas, de peticiones y de sistema a 1280 y 375 px;
  - se actualizan `route_protection_spec.rb`, `authorization_coverage_spec.rb`
    y `navigation_spec.rb`.
- **Sin dependencias nuevas, servicios externos ni datos reales.** Las pruebas usan datos ficticios `@example.test`.
