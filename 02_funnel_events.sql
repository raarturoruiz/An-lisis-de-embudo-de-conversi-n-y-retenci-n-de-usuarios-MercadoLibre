-- Proyecto: Análisis de embudo de conversión y retención | MercadoLibre
-- Objetivo: identificar los eventos únicos registrados en el embudo.

SELECT
    DISTINCT event_name
FROM mercadolibre_funnel
ORDER BY event_name;
