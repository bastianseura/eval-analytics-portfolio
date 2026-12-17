# Demo SQL reproducible

Datos 100 % ficticios: 17 líneas, dos períodos enero–marzo de 2024 y 2025, cinco compradores identificados, una clave genérica y tres productos. Se diseñó para mostrar conceptos, no para reproducir las cifras ni todas las reglas del sistema privado.

## Ejecución

En una base PostgreSQL **de prueba vacía**, ejecuta `01_datos_sinteticos.sql` una sola vez; después, las consultas `02` a `05` en orden. Utilizan un subconjunto SQL común. No ejecutar en la base del proyecto original. La prueba realizada para esta entrega usa SQLite en memoria, no una instancia PostgreSQL.

También puedes probar todo sin servidor con Python 3 (biblioteca estándar):

```bash
python3 sql/verificar_demo.py
```

| Script | Técnica |
|---|---|
| 01 | Tabla de hechos simplificada, restricciones y vista de consumo |
| 02 | Agregación, COUNT DISTINCT, CTE, LAG y denominadores |
| 03 | Perfil por comprador, agregación condicional y segmentos interanuales |
| 04 | ABC, ventanas acumuladas y desempate determinista |
| 05 | Descomposición frecuencia-intensidad-NC y estrategia de recuperación |

Los resultados esperados se encuentran en [resultados_demo.json](resultados_demo.json). La tasa de retención de la población de ejemplo es 3/4 = 75 %. El ABC de la demo clasifica por acumulado previo a incorporar cada producto; no se afirma que sea una copia literal del script original. No se incluye la construcción integral de RFM, cohortes o ETL.
