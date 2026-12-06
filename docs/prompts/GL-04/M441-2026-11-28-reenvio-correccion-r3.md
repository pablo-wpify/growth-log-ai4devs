# M441. Reenvío y corrección del correo en la regla de quien invitó (R3)

## Metadatos (no forman parte del pedido)

| Campo | Valor |
|---|---|
| Etapa | GL-04. Administración de personas y asignaciones (T1.2 y T1.3) |
| Tipo | fase documental (SDD): decisión |
| Destino | Claude Code (CLI) |
| Ejecución | Claude Code con `claude-opus-5-5`, según el campo de modelo de las respuestas en la transcripción |
| Preparación | escrito directamente en Claude Code, sin texto pegado |
| Fuente | transcripción local de la sesión de Claude Code (no publicada) |
| Fidelidad | literal: el texto es idéntico al del mensaje fuente |
| Omisiones | ninguna |
| SHA-256 del texto | `021bbd75cf6530bd40f4ab8b131600e0188f4a8c51c9ebe112daef408a498e56` |
| Fecha y hora (UTC) | 2026-11-28 13:41:52 |

## Texto original

````text
R3
````

Responde a la pregunta del informe de M440: qué administradoras cuentan
como «quien invitó» cuando hubo reenvío o corrección del correo, entre R1,
R2 y R3.

## Resultado registrado

- **Decisión:** R3. No puede asignar una cuenta quien emitió su invitación
  original ni quien corrigió su correo, aunque después otra administradora
  la haya reenviado o corregido. Quien solo reenvió la invitación sí puede
  asignarla.
- **Delta `people-administration`:**
  - «Asignar un líder» ajustado (489 caracteres);
  - escenarios nuevos «Cuenta cuyo correo corrigió» y «Cuenta que solo
    reenvió»;
  - «Cuenta que invitó ella» cubre también un reenvío posterior de otra.
- **Diseño de T1.3:** P-58 incorpora R3.
  - Quien corrigió se deduce de los datos de T1.2, sin columnas nuevas: es
    la emisora de la invitación siguiente a una revocada con
    `correo_corregido`.
  - «Open Questions» queda sin puntos abiertos.
- **T1.2:** solo cambió la nota de P-65 en el diseño; los datos ya
  alcanzaban.
- **Otros documentos:** la propuesta y las tareas de T1.3 (1.7 y 2.6), el
  ticket y el plan (sección 5.5 y paso 8).
- **Validación:** `openspec validate --all --strict`: 23 de 23, código 0.
  Todos los requisitos de los deltas de GL-04 miden menos de 500
  caracteres.
- **Tareas:** la 0.3 de T1.3 queda completa, con la evidencia de M440 y
  M441. La 0.4 de T1.2 y de T1.3 sigue sin autorización.
- **Sin hacer:** sin código, sin pruebas, sin stage, commit, push ni
  archivo.
