# Análisis de embudo de conversión y retención | MercadoLibre
**Conversion Funnel & User Retention Analysis**

## Descripción del proyecto | Project Overview

Análisis de comportamiento de usuarios de MercadoLibre mediante SQL, enfocado en identificar patrones de conversión, retención y diferencias entre países.

## Herramientas | Tools
- SQL
- PostgreSQL
- CTEs y funciones de agregación
- Análisis de cohortes

## Análisis realizado | Analysis

- Exploración y comprensión de los datos.
- Construcción del embudo de conversión.
- Comparación de conversiones por país.
- Análisis de retención de usuarios.
- Segmentación por cohortes de registro.

## Hallazgos principales | Key Findings

- La conversión a `select_item` fue de 76.90%, tomando `first_visit` como referencia.
- La conversión a `add_to_cart` fue de 11.01%.
- México presentó una retención D14 de 55.8%.
- Se observaron diferencias de retención entre países y cohortes.

## Consultas SQL | SQL Queries

| Archivo | Análisis |
|---|---|
| `01_data_exploration.sql` | Exploración de datos |
| `02_funnel_events.sql` | Identificación de eventos |
| `03_funnel_user_counts.sql` | Usuarios por etapa |
| `04_funnel_conversion.sql` | Conversión general |
| `05_conversion_by_country.sql` | Conversión por país |
| `06_retention_by_country.sql` | Retención por país |
| `07_cohort_assignment.sql` | Asignación de cohortes |
| `08_cohort_retention.sql` | Retención por cohortes |

## Conclusión | Conclusion

El análisis permitió examinar el recorrido de los usuarios, identificar diferencias de conversión y explorar patrones de retención. El proyecto demuestra el uso de SQL para transformar datos de comportamiento en información útil para el análisis de negocio.
