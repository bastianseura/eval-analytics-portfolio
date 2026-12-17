# Selección de medidas DAX originales

Se extrajeron 36 definiciones del modelo auditado (VPAX), agrupadas por finalidad, sin exportar el conjunto completo ni sus metadatos. Las expresiones mantienen sus nombres y ventanas temporales originales. Solo se ajustaron espacios de presentación y se añadieron comentarios de archivo.

Son **definiciones individuales de medidas**, no consultas que se deban ejecutar en conjunto en la vista de consultas DAX. Requieren las tablas, columnas, relaciones y dependencias del modelo privado; no corresponden al esquema de la demo SQL. Las fechas de corte son parámetros fijos del proyecto original. No se han vuelto a ejecutar en Power BI durante la preparación del portafolio.

- `01_kpi_comerciales.dax`: medidas base, conteos distintos, margen y cobertura.
- `02_inteligencia_temporal.dax`: fechas comparables, `TREATAS`, YTD, TTM y media móvil.
- `03_clientes.dax`: concentración `TOPN`, `SUMX` y retención.
- `04_recuperacion.dax`: descomposición individual y reconciliación.

[Volver al README](../README.md)
