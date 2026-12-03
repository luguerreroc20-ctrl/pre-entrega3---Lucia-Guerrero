USE Ventas_Tech_DB;
GO

SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);
-- ==========================================
-- CONSULTA 2: TOP 5 PRODUCTOS
-- ==========================================

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;
-- ==========================================
-- CONSULTA 3: CLIENTES RECURRENTES
-- ==========================================

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;
-- ==========================================
-- CONSULTA 3: CLIENTES RECURRENTES
-- ==========================================

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;
-- ==========================================
-- CONSULTA 4: PRODUCTOS VS PROMEDIO
-- ==========================================

WITH ventas_por_producto AS
(
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)

SELECT
    id_producto,
    total_facturado,

    CASE
        WHEN total_facturado >
            (
                SELECT AVG(total_facturado)
                FROM ventas_por_producto
            )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio

FROM ventas_por_producto
ORDER BY total_facturado DESC;
-- ==========================================
-- HALLAZGOS DE NEGOCIO
-- ==========================================

-- 1. El producto 1 es el líder en facturación,
--    con ingresos por $3600, representando
--    aproximadamente el 56% del total vendido.

-- 2. El producto 2 es el más vendido en cantidad
--    de unidades (13), pero no es el que genera
--    mayor facturación.

-- 3. Solo los productos 1 y 3 se encuentran
--    por encima del promedio de facturación
--    por producto.