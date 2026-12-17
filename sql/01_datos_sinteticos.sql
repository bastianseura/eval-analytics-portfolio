-- DEMOSTRACIÓN INDEPENDIENTE: datos completamente ficticios.
-- Ejecutar en una base de prueba vacía. No contiene datos de EVAL.
CREATE TABLE demo_ventas (
    linea_id INTEGER PRIMARY KEY,
    documento_id INTEGER NOT NULL,
    fecha DATE NOT NULL,
    anio INTEGER NOT NULL,
    mes INTEGER NOT NULL CHECK (mes BETWEEN 1 AND 12),
    cliente_id INTEGER NOT NULL,
    producto_id INTEGER NOT NULL,
    familia VARCHAR(30) NOT NULL,
    factor INTEGER NOT NULL CHECK (factor IN (-1,1)),
    venta_antes_nc NUMERIC(12,2) NOT NULL CHECK (venta_antes_nc >= 0),
    nc NUMERIC(12,2) NOT NULL CHECK (nc <= 0),
    costo_estimado NUMERIC(12,2),
    CHECK ((factor = 1 AND nc = 0) OR (factor = -1 AND venta_antes_nc = 0))
);
INSERT INTO demo_ventas VALUES
(1,101,'2024-01-10',2024,1,1,1,'Familia A',1,120,0,70),
(2,101,'2024-01-10',2024,1,1,2,'Familia B',1,50,0,25),
(3,102,'2024-02-10',2024,2,1,1,'Familia A',1,100,0,60),
(4,103,'2024-03-10',2024,3,1,1,'Familia A',1,80,0,45),
(5,104,'2024-01-12',2024,1,2,1,'Familia A',1,180,0,100),
(6,105,'2024-02-12',2024,2,2,1,'Familia A',1,120,0,75),
(7,106,'2024-03-12',2024,3,3,1,'Familia A',1,200,0,110),
(8,107,'2024-03-20',2024,3,1,1,'Familia A',-1,0,-20,NULL),
(9,108,'2024-02-17',2024,2,4,2,'Familia B',1,90,0,45),
(10,201,'2025-01-10',2025,1,1,1,'Familia A',1,90,0,52),
(11,202,'2025-03-10',2025,3,1,1,'Familia A',1,70,0,40),
(12,203,'2025-03-20',2025,3,1,1,'Familia A',-1,0,-10,NULL),
(13,204,'2025-02-12',2025,2,2,2,'Familia B',1,220,0,130),
(14,205,'2025-01-15',2025,1,5,1,'Familia A',1,150,0,85),
(15,206,'2025-03-17',2025,3,4,2,'Familia B',1,130,0,NULL),
(16,207,'2025-03-20',2025,3,5,3,'Familia C',1,60,0,32),
(17,208,'2025-02-21',2025,2,0,2,'Familia B',1,30,0,15);
CREATE VIEW demo_fact_sales AS
SELECT *, venta_antes_nc + nc AS ventas_netas,
       CASE WHEN factor = 1 AND costo_estimado IS NOT NULL THEN venta_antes_nc ELSE 0 END AS ventas_comparables,
       CASE WHEN factor = 1 AND costo_estimado IS NOT NULL THEN venta_antes_nc - costo_estimado ELSE 0 END AS utilidad_estimada
FROM demo_ventas;
