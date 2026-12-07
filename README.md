# Análisis de embudo de conversión y retención | MercadoLibre

Este repositorio reúne las consultas SQL recuperadas del proyecto académico desarrollado en TripleTen.

## Contenido

- `sql/01_data_exploration.sql`: exploración inicial de la tabla de retención.
- `sql/02_funnel_events.sql`: identificación de eventos del embudo.
- `sql/03_funnel_user_counts.sql`: conteo de usuarios por etapa.
- `sql/04_funnel_conversion.sql`: conversión acumulada respecto a `first_visit`.
- `sql/05_conversion_by_country.sql`: conversión acumulada segmentada por país.
- `sql/06_retention_by_country.sql`: conteo de usuarios activos por país y umbral de días.
- `sql/07_cohort_assignment.sql`: asignación de cohortes mensuales.
- `sql/08_cohort_retention.sql`: cálculo de retención por cohorte.

## Herramientas

SQL, CTEs, LEFT JOIN, GROUP BY, CASE WHEN, COUNT DISTINCT, MIN, DATE_TRUNC, TO_CHAR, NULLIF y ROUND.

## Consideraciones metodológicas

- Las tasas del embudo usan `first_visit` como denominador; no son tasas entre etapas consecutivas.
- Las consultas del embudo identifican presencia de usuarios en eventos, pero no verifican el orden cronológico de esos eventos.
- Las condiciones `day_after_signup >= 7`, `>= 14`, etc. identifican actividad desde esos umbrales en adelante; no necesariamente actividad en el día exacto.
- Antes de interpretar porcentajes de cohortes, conviene validar que el denominador incluya a todos los usuarios elegibles y que cada cohorte haya tenido suficiente tiempo de observación.

## Nota sobre los datos

Los archivos contienen consultas SQL, no los datos originales. Para ejecutarlas se requiere acceso a las tablas `mercadolibre_funnel` y `mercadolibre_retention` en el entorno correspondiente.
