# Investigación empresarial y decisiones

[Volver al README](../README.md)

## Contratos de indicadores

| Indicador | Definición |
|---|---|
| Ventas netas | Ventas antes de NC + NC con signo |
| Ticket promedio | Ventas antes de NC / documentos de venta distintos |
| Incidencia NC | Magnitud de NC / ventas antes de NC |
| Compradores activos | Claves de cliente identificadas con documentos de venta |
| Margen estimado | Utilidad estimada / ventas comparables con costo estimable |
| Cobertura | Ventas comparables / ventas antes de NC |
| Retención | Compradores retenidos / compradores del período base |
| Concentración top 20 % | Neto de compradores de mayor valor / neto de compradores activos identificados |

Los cocientes se recalculan en el contexto correspondiente. Los períodos interanuales se comparan con ventanas cubiertas equivalentes; los meses fuera de cobertura no se imputan como cero.

## De la pregunta al análisis

**Ventas.** Separar la variación neta en cambio de ventas antes de NC y cambio de ajustes documentales. Investigar tendencias y contribuciones por unidad emisora; no atribuir causalidad ni desempeño individual únicamente por emisión.

**Clientes.** Construir RFM con recencia, frecuencia y valor monetario, incorporar ciclos de compra y reglas de elegibilidad para alertas, contrastar retención y renovación con períodos equivalentes. La ausencia de compras observadas no prueba abandono definitivo. Las alertas priorizan seguimiento, no estiman probabilidades de fuga.

**Productos.** Analizar ABC y Pareto, concentración, cobertura y rentabilidad estimada, y descomposición precio-cantidad. Evaluar asociaciones de cesta con soporte, confianza y lift; usar anomalías y correlaciones como insumos exploratorios, no inferencias causales.

## Caso de recuperación por familia

Se comparan compradores de una categoría en dos ventanas equivalentes. Se distinguen los retenidos con crecimiento o contracción, los no retenidos y los incorporados. Los no retenidos se contrastan contra actividad en toda la empresa para distinguir pérdida de categoría de inactividad empresarial observada.

| Estrategia | Criterio | Acción propuesta |
|---|---|---|
| Recuperación de consumo | Retenido con contracción | Revisar frecuencia de compra, intensidad y ajustes. |
| Recuperación de categoría | Sin compras en la familia, con actividad en otras | Investigar surtido y necesidades de la cuenta. |
| Reactivación empresarial | Sin compras observadas en la empresa | Verificar vigencia y priorizar contacto. |

Para un cliente evaluable, sea F el número de días con compra e I la venta antes de NC por día activo. Con 0 y 1 como períodos base y actual:

- Efecto frecuencia = `(F1 - F0) * I0`.
- Efecto intensidad = `F1 * (I1 - I0)`.
- Efecto NC = `NC1 - NC0` (notas de crédito con signo).
- Control = suma de efectos menos variación neta; debe ser cero dentro de la precisión de cálculo.

Se calcula a nivel individual y luego se suma, evitando sustituir las intensidades individuales por un promedio agregado. La contracción histórica es referencia de priorización, no ingresos futuros garantizados. Las oportunidades de distintas dimensiones pueden superponerse.

[Ejemplo SQL con datos ficticios](../sql/05_recuperacion.sql) · [Medidas originales DAX](../dax/04_recuperacion.dax).
