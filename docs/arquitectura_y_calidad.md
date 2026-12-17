# Arquitectura, calidad y modelado

[Volver al README](../README.md)

## Ingestión y trazabilidad

La fuente operacional combina cabeceras de documentos, líneas comerciales y maestros. Se implementó extracción y consolidación en Python (Selenium, Pandas), seguida de carga PostgreSQL. RAW conserva las entradas; STAGING tipa, normaliza y concilia; AUDIT concentra excepciones. Se validó primero un piloto y posteriormente una ampliación histórica en una base independiente mediante respaldo/restauración.

![STAGING](../assets/diagrams/02_staging.png)

| Problema | Tratamiento aplicado |
|---|---|
| Diferencia cabecera-detalle | Distribución proporcional de ajustes y asignación determinista de residuos; la cabecera es referencia. |
| Notas de crédito con signo positivo | Factor documental negativo; guías excluidas del hecho comercial. |
| Identidad ambigua o no resuelta | Correspondencia segura y miembros especiales; sin atribuciones arbitrarias. |
| Cambios históricos de unidad | Homologación por producto y presentación cuando existe evidencia suficiente. |
| Ausencia de costo histórico | Estimación a costo vigente homologado, con cobertura explícita y exclusión del universo de rentabilidad cuando no es estimable. |
| Documentos sin detalle | Conservar y documentar excepción; no fabricar líneas de venta. |

## Data Warehouse

![Data Warehouse](../assets/diagrams/03_data_warehouse.png)

La granularidad de la tabla de hechos es una línea de documento comercial. El modelo aplica claves sustitutas y dimensiones conformadas. El calendario conserva atributos temporales (SCD0); los maestros de negocio se gestionan como SCD1 por ausencia de versiones históricas completas. El rol emisor y el rol cartera permiten analizar una misma operación sin duplicarla.

## Data Marts y Power BI

Las vistas ordinarias de PostgreSQL no duplican almacenamiento físico. Los perfiles anuales se recalculan sobre DW y no son snapshots inmutables.

| Contratos | Grano / uso |
|---|---|
| `fact_sales` | Línea comercial; indicadores dependientes del filtro |
| `dim_fecha`, `dim_cliente`, `dim_producto` | Día, cliente, producto |
| `dim_unidad_emisora`, `dim_cartera_cliente` | Roles comerciales independientes |
| `sales_monthly`, `financial_monthly` | Control mensual en SQL; no forman parte de las doce vistas importadas |
| `customer_year`, `customer_rfm`, `customer_retention` | Cliente-año / perfil de comprador / retención |
| `product_year` | Producto-año, universo ABC fijo |
| `customer_family_recovery`, `customer_family_inactive` | Cliente dentro del caso de una familia |

Las diez vistas auxiliares soportan perfiles y cálculos. Las doce vistas importadas se complementan con una tabla de medidas y cinco tablas desconectadas. Power Query parametriza la conexión y aplica transformaciones ligeras; la lógica financiera se mantiene en PostgreSQL. No se suman perfiles a la tabla transaccional. Los perfiles de período fijo no se interpretan como métricas temporales dinámicas.
