# Validación y rendimiento

[Volver al README](../README.md)

## Evidencia del proyecto original

| Bloque | Control |
|---|---|
| RAW y STAGING | Conservación, cobertura histórica, correspondencias, tipos, signos y conciliación. |
| DW | Grano, unicidad de claves, integridad referencial, importes conciliados. |
| MART | 106 controles de aceptación, sin errores para el corte evaluado. |
| Modelo BI | Relaciones activas, poblaciones fijas, contexto temporal, coherencia SQL/DAX. |
| Informe | Cinco páginas, segmentadores, interacciones, valores de control y navegación. |

La auditoría VertiPaq identificó 18 tablas, 136 medidas y 11 relaciones activas. El almacenamiento interno medido fue aproximadamente 9,40 MiB, distinto del tamaño del PBIX y de la memoria total del proceso. Se examinaron cardinalidades y columnas de mayor consumo; no se eliminaron columnas sin una necesidad demostrada. Se corrigieron dos relaciones bidireccionales de recuperación para mantener la propagación desde la dimensión de clientes.

En Performance Analyzer se registraron cinco páginas y controles posteriores en Resumen y Recuperación. Las actualizaciones observadas fueron inferiores a un segundo en el entorno local. Se trata de ejecuciones puntuales sin control sistemático de caché, no un benchmark de producción ni prueba de aceleración atribuible a la corrección. No mide el tiempo de carga desde PostgreSQL.

## Alcance de esta publicación

No se publica información transaccional, VPAX, PBIX ni trazas de consultas. Las medidas DAX seleccionadas proceden del modelo auditado, pero no se ejecutan sin el modelo semántico original. Las consultas SQL de demostración se adaptaron a un esquema ficticio y se comprobaron con SQLite en memoria usando el subconjunto SQL común; no se ha verificado su ejecución en una instancia PostgreSQL durante la preparación de este portafolio.

No se implementaron RLS, Power BI Service, actualización incremental ni despliegue productivo. La solución original es local y el portafolio no es una reconstrucción integral del pipeline.
