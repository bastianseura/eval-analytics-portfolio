-- Ejemplo adaptado: frecuencia, intensidad, notas de crédito y priorización.
WITH perfil AS (
    SELECT cliente_id,
      COUNT(DISTINCT CASE WHEN anio=2024 AND factor=1 THEN fecha END) AS f0,
      COUNT(DISTINCT CASE WHEN anio=2025 AND factor=1 THEN fecha END) AS f1,
      SUM(CASE WHEN anio=2024 THEN venta_antes_nc ELSE 0 END) AS v0,
      SUM(CASE WHEN anio=2025 THEN venta_antes_nc ELSE 0 END) AS v1,
      SUM(CASE WHEN anio=2024 THEN nc ELSE 0 END) AS nc0,
      SUM(CASE WHEN anio=2025 THEN nc ELSE 0 END) AS nc1
    FROM demo_fact_sales WHERE familia='Familia A' AND cliente_id>0 AND mes BETWEEN 1 AND 3 GROUP BY cliente_id
), empresa AS (
    SELECT cliente_id, COUNT(DISTINCT documento_id) AS docs_empresa
    FROM demo_fact_sales WHERE anio=2025 AND mes BETWEEN 1 AND 3 AND factor=1 GROUP BY cliente_id
), calculo AS (
    SELECT p.*, v1+nc1-v0-nc0 AS delta,
           CASE WHEN f0>0 AND f1>0 THEN (f1-f0)*1.0*v0/NULLIF(f0,0) END AS efecto_f,
           CASE WHEN f0>0 AND f1>0 THEN f1*(1.0*v1/NULLIF(f1,0)-1.0*v0/NULLIF(f0,0)) END AS efecto_i,
           CASE WHEN f0>0 AND f1>0 THEN nc1-nc0 END AS efecto_nc,
           CASE WHEN f0>0 AND f1>0 AND v1+nc1<v0+nc0 THEN 'Recuperacion de consumo'
                WHEN f0>0 AND f1=0 AND COALESCE(e.docs_empresa,0)>0 THEN 'Recuperacion de categoria'
                WHEN f0>0 AND f1=0 THEN 'Reactivacion empresarial'
                ELSE 'Sin prioridad' END AS estrategia
    FROM perfil p LEFT JOIN empresa e ON p.cliente_id=e.cliente_id
)
SELECT cliente_id, estrategia, delta, ROUND(efecto_f,2) AS frecuencia,
       ROUND(efecto_i,2) AS intensidad, efecto_nc,
       ROUND(efecto_f+efecto_i+efecto_nc-delta,2) AS control
FROM calculo WHERE estrategia<>'Sin prioridad' ORDER BY delta,cliente_id;
