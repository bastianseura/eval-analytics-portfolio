-- Ejemplo adaptado: ABC por contribución neta, acumulado y desempate estable.
-- Se clasifica según participación acumulada ANTES de incorporar el producto.
WITH perfil AS (
    SELECT producto_id, SUM(ventas_netas) AS neto
    FROM demo_fact_sales WHERE anio=2025 AND mes BETWEEN 1 AND 3
    GROUP BY producto_id
    HAVING SUM(CASE WHEN factor=1 THEN 1 ELSE 0 END)>0 AND SUM(ventas_netas)>0
), ranking AS (
    SELECT *, SUM(neto) OVER () AS total,
        SUM(neto) OVER (ORDER BY neto DESC, producto_id ROWS UNBOUNDED PRECEDING) AS acumulado
    FROM perfil
)
SELECT producto_id, neto, ROUND(100.0*neto/NULLIF(total,0),2) AS participacion_pct,
       ROUND(100.0*acumulado/NULLIF(total,0),2) AS acumulado_pct,
       CASE WHEN 1.0*(acumulado-neto)/NULLIF(total,0)<0.80 THEN 'A'
            WHEN 1.0*(acumulado-neto)/NULLIF(total,0)<0.95 THEN 'B' ELSE 'C' END AS clase
FROM ranking ORDER BY neto DESC, producto_id;
