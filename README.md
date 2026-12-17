# EVAL Analytics

### End-to-End Data Analytics & Business Intelligence | Caso de distribución mayorista

Proyecto aplicado a una operación comercial real, desde la extracción de datos de un ERP hasta un modelo semántico en Power BI. El objetivo fue convertir registros operacionales en información confiable para explicar cambios en ventas, actividad de clientes, composición del catálogo y rentabilidad comercial estimada, y traducir el diagnóstico en prioridades de gestión.

**Bastián Seura · Analista de Datos / Business Intelligence**

![Python](https://img.shields.io/badge/Python-Pandas%20%7C%20Selenium-3776AB) ![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL-4169E1) ![Power BI](https://img.shields.io/badge/Power%20BI-DAX%20%7C%20Power%20Query-F2C811) ![Git](https://img.shields.io/badge/Git-Versionamiento-F05032)

[Arquitectura](#arquitectura) · [Analítica de negocio](#análisis-empresarial) · [Dashboards](#dashboards-power-bi) · [Código y demo](#demostración-técnica) · [Validación](#validación-y-rendimiento)

> Versión de portafolio independiente. Los cinco dashboards se presentan con datos ficticios y etiquetas genéricas, preservando el diseño y enfoque analítico del informe original. La demostración SQL también utiliza datos ficticios y constituye un ejemplo independiente. No se incluyen PBIX, bases de datos ni resultados comerciales privados. El desarrollo original permanece en un repositorio privado.

## Alcance y resultados técnicos

| Componente | Resultado del proyecto original |
|---|---:|
| Cobertura histórica | 23 meses |
| Líneas comerciales conciliadas | Más de 180.000 |
| Scripts de investigación SQL | 20 |
| Registros y hallazgos analíticos documentados | 132 |
| Vistas de Data Marts | 24 (14 de consumo y 10 auxiliares) |
| Controles de aceptación de Data Marts | 106/106 |
| Modelo Power BI | 18 tablas, 11 relaciones activas |
| Medidas DAX | 136 |
| Páginas analíticas | 5 |

Estos indicadores describen el alcance técnico del proyecto real, no el volumen de la pequeña demo pública. La solución local está implementada y validada para el corte histórico; no se afirma un despliegue productivo ni un impacto económico logrado tras aplicar recomendaciones.

## Problema de negocio

Disponer de ventas documentadas no basta para entender el desempeño comercial. Cabeceras y líneas de venta pueden no conciliar; los tipos documentales, costos vigentes y unidades de comercialización requieren reglas consistentes. Además, una variación global puede ocultar diferencias por comprador, familia, período y unidad emisora.

El proyecto abordó tres preguntas: **¿qué cambió?, ¿qué componentes explican aritméticamente el cambio? y ¿dónde focalizar la gestión?** La investigación SQL antecedió al diseño del informe, evitando construir visualizaciones sin métricas ni poblaciones definidas.

## Arquitectura

![Arquitectura integral](assets/diagrams/01_arquitectura.png)

| Fase | Implementación |
|---|---|
| I — Data Engineering | Extracción automatizada con Python/Selenium, consolidación con Pandas, ingestión PostgreSQL, calidad, STAGING y DW dimensional. |
| II — Data Analytics | Definición de KPI, investigaciones SQL, diagnóstico, reglas y vistas analíticas de consumo. |
| III — Business Intelligence | Power Query, modelo Import, DAX, inteligencia temporal, diseño del informe, interacciones y auditoría VertiPaq. |

PostgreSQL centraliza las reglas de negocio; DAX resuelve métricas dependientes del contexto de filtro. Se separan hechos transaccionales y perfiles de períodos fijos para evitar dobles conteos. [Detalles de ingeniería y modelado](docs/arquitectura_y_calidad.md).

### Modelo semántico

![Modelo semántico](assets/diagrams/04_modelo_semantico.png)

Se consumieron doce vistas centrales y especializadas, con seis tablas adicionales de medidas y soporte. La dimensión comercial tiene dos roles distintos: emisión documental y cartera atribuida. Las relaciones finales propagan filtros desde las dimensiones; las tablas desconectadas permiten seleccionar componentes e indicadores sin crear relaciones artificiales.

## Análisis empresarial

| Dominio | Técnicas | Aplicación a decisiones |
|---|---|---|
| Ventas | YoY, MoM, YTD, TTM, tendencia móvil, estacionalidad | Distinguir evolución mensual, acumulada y contribución por unidad. |
| Clientes | RFM, ciclos de compra, cohortes, retención, concentración | Priorizar seguimiento comercial y gestionar dependencia de compradores relevantes. |
| Productos | ABC, Pareto, HHI, cobertura de costos, precio-cantidad | Evaluar relevancia del catálogo, márgenes estimados y cambios de composición. |
| Analítica avanzada | Percentiles, Z-score, IQR, MAD, Pearson, Spearman, cesta de compra | Detectar anomalías y asociaciones; plantear hipótesis sin confundir correlación con causalidad. |
| Recuperación | Comparación cliente-familia, frecuencia, intensidad y notas de crédito | Clasificar oportunidades de consumo, categoría y reactivación empresarial. |

La investigación original incluye reconciliación de la variación neta, estudio de pérdida de recurrencia, segmentación comercial y un caso de recuperación por familia. El portafolio conserva los métodos, no publica la situación comercial de la empresa. [Metodología, indicadores y caso de recuperación](docs/analisis_empresarial.md).

## Dashboards Power BI

Las imágenes presentan **versiones demostrativas de los cinco dashboards con datos ficticios**, basadas en el diseño y las visualizaciones del proyecto original. Los importes, porcentajes, conteos, identificadores y etiquetas comerciales ilustran el análisis; no representan resultados reales de la empresa. Son imágenes estáticas, no un informe interactivo público. Sus cifras no corresponden necesariamente a la demostración SQL independiente de este repositorio.

### 01 · Resumen ejecutivo

![Resumen](assets/dashboards/01_resumen.png)

Vista corporativa de ventas netas, utilidad y margen estimados, clientes activos, comparación mensual, principales familias y contribución de notas de crédito.

### 02 · Ventas

![Ventas](assets/dashboards/02_ventas.png)

Variaciones interanuales, brecha acumulada YTD, TTM, contribución de unidades emisoras y matriz mensual con tendencia, crecimiento e incidencia documental.

### 03 · Clientes

![Clientes](assets/dashboards/03_clientes.png)

Segmentación RFM, retención, concentración top 20 %, ciclos de compra, alertas comerciales y renovación de compradores. Se conserva una ventana comparable para cada población.

### 04 · Productos y rentabilidad

![Productos](assets/dashboards/04_productos.png)

Desempeño por familia, clasificación ABC, dispersión entre ventas y margen y detalle del catálogo. Se aplican criterios de cobertura de costos para evitar comparar productos no evaluables.

### 05 · Recuperación comercial

![Recuperación](assets/dashboards/05_recuperacion.png)

Diagnóstico de una familia comercial, composición de brecha, descomposición frecuencia-intensidad-NC y clasificación de compradores para acciones de recuperación. No equivale a una predicción de ingresos recuperables.

## Demostración técnica

El repositorio ofrece dos formas de revisar la lógica: una muestra real de medidas DAX extraídas del modelo y una demo SQL independiente con datos ficticios. La demo ilustra métodos aplicados en el proyecto, pero no es una copia literal del pipeline ni reproduce las cinco páginas de Power BI.

| Evidencia | Contenido |
|---|---|
| [SQL de demostración](sql/) | Datos de prueba, KPI interanual, retención, ABC y recuperación, con resultados de ejecución. |
| [DAX — KPI](dax/01_kpi_comerciales.dax) | Contextos, conteos distintos, denominadores y cobertura. |
| [DAX — inteligencia temporal](dax/02_inteligencia_temporal.dax) | Fechas cubiertas, TREATAS, YTD, TTM y media móvil. |
| [DAX — clientes](dax/03_clientes.dax) | Iteradores, TOPN, concentración y retención. |
| [DAX — recuperación](dax/04_recuperacion.dax) | Descomposición por comprador y control de reconciliación. |

![Ejemplo analítico sintético](assets/demo_recuperacion.png)

**Ejemplo ficticio:** la pérdida de una cuenta retenida se descompone en una disminución de frecuencia de 100 unidades monetarias, una disminución de intensidad de 40 y un efecto favorable de notas de crédito de 10. La suma es -130, exactamente la variación neta de esa cuenta. El ejemplo ilustra un control aritmético, no una inferencia causal.

Consulta [cómo ejecutar la demo](sql/README.md), [resultados de prueba](sql/resultados_demo.json) y [notas sobre las medidas](dax/README.md).

## Validación y rendimiento

- Conciliación monetaria por documento e integridad referencial del DW; tratamiento explícito de excepciones.
- 106/106 controles de aceptación de Data Marts aprobados para el corte histórico.
- Validación de indicadores entre SQL y DAX, filtros e interacciones de las cinco páginas.
- Auditoría del modelo mediante DAX Studio y VertiPaq Analyzer; revisión de cardinalidad, almacenamiento y relaciones. Se corrigieron dos relaciones bidireccionales hacia perfiles de recuperación.
- Performance Analyzer: actualizaciones visuales observadas por debajo de un segundo en las pruebas locales de referencia. No constituyen una garantía de latencia ni una mejora causal demostrada.

[Metodología de validación y límites](docs/validacion_y_rendimiento.md).

## Competencias aplicadas

**SQL:** CTE, JOIN, funciones de ventana, agregaciones condicionales, ranking, estadística descriptiva, reconciliación, vistas y transacciones.

**BI:** Power Query M, modelado estrella, roles dimensionales, relaciones, DAX, contextos, inteligencia temporal, diseño de KPI, segmentadores e interacciones, análisis de rendimiento.

**Análisis de negocio:** definición de poblaciones y denominadores, investigación multidimensional, RFM/ABC, descomposición de variaciones, detección de oportunidades y comunicación ejecutiva.

**Ingeniería:** Python, Pandas, Selenium, ingestión, calidad de datos, PostgreSQL, modelado Kimball y Git.

## Alcance y limitaciones

La rentabilidad se estima utilizando costos vigentes homologados, no costos históricos efectivos ni utilidad contable. Los ingresos documentados no son flujos de caja. Las ventanas observadas no prueban abandono permanente; las descomposiciones son aritméticas y las asociaciones no demuestran causalidad. No se implementaron recaudación, RLS, despliegue productivo ni automatización integral de cargas. La demo pública es independiente y el informe privado requiere las fuentes autorizadas.

## Autor

**Bastián Seura** — Analista de Datos / Business Intelligence  
[GitHub](https://github.com/bastianseura)

Proyecto original cerrado en diciembre de 2026. Portafolio técnico de alcance demostrativo.
