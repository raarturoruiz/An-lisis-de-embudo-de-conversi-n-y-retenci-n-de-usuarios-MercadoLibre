# Análisis de embudo de conversión y retención de usuarios | MercadoLibre
### Conversion Funnel & Customer Retention Analysis

## Descripción del proyecto | Project Overview

Este proyecto consiste en analizar el comportamiento de los usuarios dentro de una plataforma de comercio electrónico, utilizando SQL para estudiar su recorrido desde la primera visita hasta la compra, así como su permanencia a lo largo del tiempo.

El análisis se enfoca en identificar oportunidades de mejora en el proceso de conversión, comparar el comportamiento de los usuarios entre distintos países y evaluar la retención mediante el análisis de cohortes.

Proyecto desarrollado como parte de mi formación en **TripleTen – Analista de Datos**.

## Objetivos de negocio | Business Objectives

- Analizar el recorrido de los usuarios a través de las diferentes etapas del embudo de conversión.
- Identificar las etapas con mayor pérdida de usuarios.
- Comparar las tasas de conversión entre países.
- Evaluar la retención de usuarios en los días D7, D14, D21 y D28.
- Analizar el comportamiento de distintas cohortes según su mes de registro.

## Herramientas y tecnologías | Tools & Technologies

- **SQL:** consultas y análisis de datos.
- **CTEs:** organización de consultas mediante expresiones comunes de tabla.
- **JOINs:** integración de información entre conjuntos de datos.
- **Funciones de agregación:** COUNT, DISTINCT, MIN y ROUND.
- **Funciones condicionales:** CASE WHEN.
- **Funciones de fecha:** DATE_TRUNC y TO_CHAR.

## Desarrollo del análisis | Analysis Process

### 1. Exploración de datos | Data Exploration

Se realizó una exploración inicial de las tablas `mercadolibre_funnel` y `mercadolibre_retention` para conocer su estructura e identificar los eventos disponibles para el análisis.

Se identificaron los distintos eventos que conforman el recorrido del usuario dentro de la plataforma.

### 2. Embudo de conversión | Conversion Funnel

Se analizaron las siguientes etapas:

1. `first_visit`
2. `select_item` / `select_promotion`
3. `add_to_cart`
4. `begin_checkout`
5. `add_shipping_info`
6. `add_payment_info`
7. `purchase`

Se calcularon los usuarios únicos presentes en cada etapa y sus tasas de conversión respecto al total de usuarios con `first_visit`.

### 3. Conversión por país | Conversion by Country

Se replicó el análisis del embudo segmentando los resultados por país.

Esto permitió comparar el comportamiento de los usuarios entre mercados e identificar diferencias en las tasas de conversión hasta la compra.

### 4. Retención de usuarios | Customer Retention

Se analizaron los usuarios activos en distintos periodos posteriores al registro:

- D7
- D14
- D21
- D28

El análisis se segmentó por país para comparar el comportamiento de retención entre mercados.

### 5. Análisis de cohortes | Cohort Analysis

Se asignó a cada usuario una cohorte según su mes de registro, utilizando funciones de fecha y agregación en SQL.

Posteriormente, se relacionaron las cohortes con los registros de actividad para calcular y comparar sus porcentajes de retención.

## Hallazgos principales | Key Findings

A partir de los resultados obtenidos:

- **Embudo de conversión:** `select_item` presentó una conversión de 76.90% y `add_to_cart` de 11.01%, ambas calculadas respecto a los usuarios de `first_visit`.
- **Retención por país:** México destacó con una retención de 55.8% en D14 y 25.5% en D21.
- **Retención D28:** Perú registró 3.2%, mientras que México presentó 3.1%.
- **Cohortes:** la cohorte de agosto de 2025 mostró una retención considerablemente menor en los periodos evaluados frente a cohortes anteriores.

Estos resultados permiten identificar diferencias en el comportamiento de los usuarios y oportunidades para profundizar en el análisis de conversión y retención.

## Estructura del repositorio | Repository Structure

```text
mercadolibre-funnel-retention-analysis/
│
├── README.md
│
├── sql/
│   ├── 01_data_exploration.sql
│   ├── 02_funnel_events.sql
│   ├── 03_funnel_conversion.sql
│   ├── 04_conversion_by_country.sql
│   ├── 05_retention_by_country.sql
│   ├── 06_cohort_assignment.sql
│   └── 07_cohort_retention.sql
│
├── results/
│   ├── funnel_analysis
│   ├── retention_analysis
│   └── cohort_analysis
│
└── images/
```

## Consideraciones metodológicas | Methodological Considerations

- Las tasas del embudo representan conversiones acumuladas respecto a `first_visit`; no necesariamente conversiones entre etapas consecutivas.
- La consulta del embudo identifica usuarios presentes en diferentes eventos, pero no verifica que estos hayan ocurrido en un orden cronológico específico.
- Las consultas de retención utilizan condiciones de actividad desde determinados días posteriores al registro (`>= 7`, `>= 14`, etc.). Por ello, los resultados no deben interpretarse como actividad exclusivamente en el día exacto.
- Los resultados de retención deben interpretarse considerando el periodo de observación y la disponibilidad de datos para cada cohorte.

## Conclusiones | Conclusion

Este proyecto permitió aplicar SQL al análisis de comportamiento de usuarios en un entorno de comercio electrónico, integrando métricas de conversión, segmentación geográfica y retención por cohortes.

Más allá del cálculo de indicadores, el análisis permitió explorar cómo se comportan los usuarios durante su recorrido de compra y cómo evoluciona su actividad a lo largo del tiempo.

**El objetivo es transformar datos en información útil para identificar oportunidades y apoyar la toma de decisiones de negocio.**

---

*Proyecto académico desarrollado con fines de aprendizaje y análisis de datos.*
