-- Ejemplo adaptado: KPIs, COUNT DISTINCT, CTE, comparación interanual.
-- Ventana equivalente enero-marzo en ambos años de la demo.
WITH anual AS (
    SELECT anio, SUM(venta_antes_nc) AS ventas_brutas,
           SUM(nc) AS nc, SUM(ventas_netas) AS neto,
           COUNT(DISTINCT CASE WHEN factor=1 THEN documento_id END) AS documentos,
           COUNT(DISTINCT CASE WHEN factor=1 AND cliente_id>0 THEN cliente_id END) AS clientes,
           SUM(ventas_comparables) AS comparable, SUM(utilidad_estimada) AS utilidad
    FROM demo_fact_sales WHERE mes BETWEEN 1 AND 3 GROUP BY anio
), comparacion AS (
    SELECT *, LAG(neto) OVER (ORDER BY anio) AS neto_aa
    FROM anual
)
SELECT anio, ventas_brutas, nc, neto, documentos, clientes,
       ROUND(100.0*(-nc)/NULLIF(ventas_brutas,0),2) AS incidencia_nc_pct,
       ROUND(100.0*utilidad/NULLIF(comparable,0),2) AS margen_estimado_pct,
       ROUND(100.0*comparable/NULLIF(ventas_brutas,0),2) AS cobertura_costos_pct,
       neto-neto_aa AS brecha,
       ROUND(100.0*(neto-neto_aa)/NULLIF(neto_aa,0),2) AS yoy_pct
FROM comparacion ORDER BY anio;
