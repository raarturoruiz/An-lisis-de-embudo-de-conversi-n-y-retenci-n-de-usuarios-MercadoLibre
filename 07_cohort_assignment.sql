-- Proyecto: Análisis de embudo de conversión y retención | MercadoLibre
-- Objetivo: asignar a cada usuario su cohorte de registro en formato YYYY-MM.

SELECT
    user_id,
    MIN(signup_date) AS signup_date,
    TO_CHAR(DATE_TRUNC('month', MIN(signup_date::date)), 'YYYY-MM') AS cohort
FROM mercadolibre_retention
GROUP BY user_id
LIMIT 5;
