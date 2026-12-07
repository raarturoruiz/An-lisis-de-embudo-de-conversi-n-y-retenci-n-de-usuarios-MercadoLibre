-- Proyecto: Análisis de embudo de conversión y retención | MercadoLibre
-- Objetivo: calcular los porcentajes de retención D7, D14, D21 y D28 por cohorte.
-- Nota: los umbrales >= 7, >= 14, etc. no representan necesariamente actividad
-- en el día exacto. Revisar también la elegibilidad temporal de cada cohorte.

WITH cohort AS (
    SELECT
        user_id,
        TO_CHAR(DATE_TRUNC('month', MIN(signup_date)), 'YYYY-MM') AS cohort
    FROM mercadolibre_retention
    GROUP BY user_id
),
activity AS (
    SELECT
        mr.user_id,
        c.cohort,
        mr.day_after_signup,
        mr.active
    FROM mercadolibre_retention mr
    LEFT JOIN cohort c
        ON mr.user_id = c.user_id
    WHERE activity_date BETWEEN '2025-01-01' AND '2025-08-31'
)
SELECT
    cohort,
    ROUND(
        COUNT(DISTINCT CASE WHEN day_after_signup >= 7 AND active = 1 THEN user_id END)
        * 100.0 / NULLIF(COUNT(DISTINCT user_id), 0), 1
    ) AS retention_d7_pct,
    ROUND(
        COUNT(DISTINCT CASE WHEN day_after_signup >= 14 AND active = 1 THEN user_id END)
        * 100.0 / NULLIF(COUNT(DISTINCT user_id), 0), 1
    ) AS retention_d14_pct,
    ROUND(
        COUNT(DISTINCT CASE WHEN day_after_signup >= 21 AND active = 1 THEN user_id END)
        * 100.0 / NULLIF(COUNT(DISTINCT user_id), 0), 1
    ) AS retention_d21_pct,
    ROUND(
        COUNT(DISTINCT CASE WHEN day_after_signup >= 28 AND active = 1 THEN user_id END)
        * 100.0 / NULLIF(COUNT(DISTINCT user_id), 0), 1
    ) AS retention_d28_pct
FROM activity
GROUP BY cohort
ORDER BY cohort;
