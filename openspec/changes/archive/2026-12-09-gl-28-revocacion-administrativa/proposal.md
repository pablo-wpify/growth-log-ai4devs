# Proposal

> **Publicado y archivado, no desplegado (09/12/2026).** Conformidad
> visual de Pablo a 1280 y 375 px y del motivo vacío (M850). Publicado en
> `a6cb857`, con el CI remoto en verde según Pablo (4.1); el despliegue se
> difiere al despliegue final conjunto (4.2, M854) y el cambio está
> archivado (4.3, M854). Fuente:
> `docs/tickets/GL-28-revocacion-administrativa.md`.

## Why

I8 del Anexo G pide que la administración consulte las comparticiones
vigentes con metadatos mínimos y revoque una con motivo, sin leer la
entrada (T8.1, 1.13, AM-3). Hoy solo revoca el autor: si queda
desactivado, sus comparticiones no tienen quién las corte (RN-9). El
riesgo principal es que la vista administrativa muestre contenido (RN-11).

## What Changes

- Sección «Comparticiones» en la administración, con las vigentes: persona,
  autor, destinatario y fecha y hora de la compartición, 20 por página
  (P-102 a P-104, P-108).
- Revocar una compartición con motivo obligatorio y confirmación; se
  guarda quién, cuándo y por qué, sin sobrescribir una revocación anterior
  (P-105, P-108).
- El motivo no se muestra en ninguna vista y se filtra en los logs; sin
  historial ni notificaciones (P-106, P-107).
- La sección no consulta `feedback_entries`: el autor sale de quién
  compartió y la persona, de la asignación del destinatario.
- Pruebas de PT-10 y de PT-1 de punta a punta, incluido el feed (P-109).

## Capabilities

### Modified Capabilities

- `entry-sharing`: consulta y revocación administrativa.
- `authorization`: la administración ve metadatos de comparticiones sin
  leer feedback.
- `people-administration`: la navegación interna suma «Comparticiones».

## Impact

- Migración con el motivo en `feedback_entry_shares`, el modelo, rutas,
  `app/controllers/administration/shares_controller.rb`, su vista, la
  navegación interna, el filtro de logs y la hoja de estilos.
- Pruebas de modelo, de peticiones, de sistema, de cobertura de
  autorización, de navegación y de filtrado de logs.
