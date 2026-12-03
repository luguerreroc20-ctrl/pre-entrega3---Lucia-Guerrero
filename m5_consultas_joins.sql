USE Ventas_Tech_DB;
GO

/*=========================================================
CONSULTA 1: VISTA BASE DEL PROYECTO (INNER JOIN)
Propósito:
Integrar ventas, clientes, productos y categorías en una
única vista para análisis y futura conexión con Power BI.
=========================================================*/

SELECT
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS cliente,
    c.email,
    p.nombre_producto,
    cat.nombre_categoria,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta
FROM ventas v
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos p
    ON v.id_producto = p.id_producto
INNER JOIN categorias cat
    ON p.id_categoria = cat.id_categoria;

-- Hallazgo:
-- La consulta consolida toda la información relevante
-- de ventas en una sola vista lista para Power BI.
/*=========================================================
CONSULTA 2: CLIENTES SIN VENTAS (LEFT JOIN)
Propósito:
Detectar clientes registrados que nunca compraron para
acciones de seguimiento del área de CRM.
=========================================================*/

SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes c
LEFT JOIN ventas v
    ON c.id_cliente = v.id_cliente
WHERE v.id_cliente IS NULL;

-- Hallazgo:
-- Con los datos actuales se obtienen 0 registros.
-- Todos los clientes registrados realizaron al menos una compra.
/*=========================================================
CONSULTA 3: PRODUCTOS SIN VENTAS (LEFT JOIN)
Propósito:
Detectar productos publicados en el catálogo que aún
no registran ventas.
=========================================================*/

SELECT
    p.nombre_producto,
    cat.nombre_categoria,
    p.precio
FROM productos p
LEFT JOIN ventas v
    ON p.id_producto = v.id_producto
INNER JOIN categorias cat
    ON p.id_categoria = cat.id_categoria
WHERE v.id_producto IS NULL;

-- Hallazgo:
-- Con los datos actuales se obtienen 0 registros.
-- Todos los productos del catálogo tienen al menos una venta registrada.
/*=========================================================
CONSULTA 4: CONSOLIDADO POR CANAL (UNION ALL)
Propósito:
Comparar la facturación de dos canales simulados.
=========================================================*/

SELECT
    canal,
    SUM(total) AS total_canal
FROM
(
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Online' AS canal
    FROM ventas
    WHERE id_cliente <= 3

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Presencial' AS canal
    FROM ventas
    WHERE id_cliente > 3

) AS consolidado

GROUP BY canal;

-- Hallazgo:
-- La facturación se distribuye entre dos canales simulados.
-- El resultado permite comparar rápidamente cuál genera más ingresos.