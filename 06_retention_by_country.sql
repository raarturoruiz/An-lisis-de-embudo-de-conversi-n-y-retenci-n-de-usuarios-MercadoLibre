-- Proyecto: Análisis de embudo de conversión y retención | MercadoLibre
-- Objetivo: contar usuarios activos desde determinados días posteriores al registro,
-- segmentando los resultados por país.
-- Nota: >= 7, >= 14, etc. no equivale necesariamente a actividad en el día exacto.

SELECT
    country,
    COUNT(DISTINCT CASE WHEN day_after_signup >= 7 AND active = 1 THEN user_id END) AS users_d7,
    COUNT(DISTINCT CASE WHEN day_after_signup >= 14 AND active = 1 THEN user_id END) AS users_d14,
    COUNT(DISTINCT CASE WHEN day_after_signup >= 21 AND active = 1 THEN user_id END) AS users_d21,
    COUNT(DISTINCT CASE WHEN day_after_signup >= 28 AND active = 1 THEN user_id END) AS users_d28
FROM mercadolibre_retention
WHERE activity_date BETWEEN '2025-01-01' AND '2025-08-31'
GROUP BY country
ORDER BY country;
