-- Ejemplo adaptado: agregación condicional, cohortes comparables, concentración.
WITH perfil AS (
    SELECT cliente_id,
        COUNT(DISTINCT CASE WHEN anio=2024 AND factor=1 THEN documento_id END) AS docs_base,
        COUNT(DISTINCT CASE WHEN anio=2025 AND factor=1 THEN documento_id END) AS docs_actual,
        SUM(CASE WHEN anio=2024 THEN ventas_netas ELSE 0 END) AS neto_base,
        SUM(CASE WHEN anio=2025 THEN ventas_netas ELSE 0 END) AS neto_actual
    FROM demo_fact_sales WHERE cliente_id>0 AND mes BETWEEN 1 AND 3 GROUP BY cliente_id
), segmentos AS (
    SELECT *, CASE WHEN docs_base>0 AND docs_actual>0 THEN 'Retenido'
                   WHEN docs_base>0 THEN 'No retenido'
                   WHEN docs_actual>0 THEN 'Incorporado observado'
                   ELSE 'Solo ajustes' END AS segmento
    FROM perfil
)
SELECT segmento, COUNT(*) AS clientes, SUM(neto_base) AS neto_base,
       SUM(neto_actual) AS neto_actual, SUM(neto_actual-neto_base) AS variacion
FROM segmentos GROUP BY segmento ORDER BY segmento;
