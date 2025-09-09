-- Pregunta 1: Escultura más cara vendida por galería en el último mes.
WITH
    esculturas AS (
        SELECT producto.*, empleado.galeria_id, venta.fecha_venta FROM venta
        INNER JOIN producto ON venta.producto_id = producto.id
        INNER JOIN vendedor ON venta.vendedor_id = vendedor.id
        INNER JOIN empleado ON vendedor.empleado_id = empleado.id
        INNER JOIN tipo ON tipo.nombre = 'Escultura' AND producto.tipo_id = tipo.id
        WHERE fecha_venta + interval '30 day' >= current_date AND fecha_venta <= current_date),
    maximos AS (
        SELECT galeria_id, MAX(precio) AS precio FROM esculturas
        GROUP BY galeria_id)
SELECT esculturas.galeria_id, esculturas.id, esculturas.nombre, esculturas.peso, esculturas.precio FROM esculturas
INNER JOIN maximos ON esculturas.galeria_id = maximos.galeria_id AND esculturas.precio = maximos.precio
ORDER BY esculturas.galeria_id;

-- Pregunta 2: Pintura más económica vendida el año pasado.
SELECT producto.* FROM venta
INNER JOIN producto ON venta.producto_id = producto.id
INNER JOIN tipo ON tipo.nombre = 'Pintura' AND producto.tipo_id = tipo.id
WHERE fecha_venta >= date_trunc('year', current_date) - interval '1 year' AND fecha_venta < date_trunc('year', current_date)
GROUP BY venta.id, producto.id
ORDER BY precio ASC
LIMIT 1;

-- Pregunta 3: Vendedor con más ventas por galería.
WITH ventasPorVendedor AS (SELECT
		e.nombre AS vendedor,
		ga.id AS galeria,
		COUNT(vt.*) AS ventas
	FROM vendedor vd
	INNER JOIN venta vt
	ON vt.vendedor_id = vd.id
	INNER JOIN empleado e
	ON vd.empleado_id = e.id
	INNER JOIN galeria ga
	ON e.galeria_id = ga.id
	GROUP BY e.nombre, ga.id
)

SELECT DISTINCT ON (b.galeria) b.maximo, b.galeria, c.vendedor
FROM
	(SELECT
	MAX(a.ventas) AS maximo,
	a.galeria AS galeria
	FROM ventasPorVendedor a
	GROUP BY a.galeria) b,
	ventasPorVendedor c
WHERE b.maximo = c.ventas
AND b.galeria = c.galeria
ORDER BY b.galeria;

-- Pregunta 4: Cliente que ha invertido más en arte por año.
WITH inversion as (
SELECT Venta.cliente_id, SUM(Producto.precio) as suma, EXTRACT(YEAR FROM fecha_venta) as year
FROM Venta
LEFT JOIN Producto ON Producto.id = Venta.producto_id
GROUP BY Venta.cliente_id,year
)
, inv_nombres as (
SELECT inversion.cliente_id, Cliente.nombre, inversion.suma, inversion.year
FROM inversion
JOIN Cliente ON inversion.cliente_id = Cliente.id
GROUP BY inversion.cliente_id, Cliente.nombre, year,suma
)
SELECT inv_nombres.cliente_id,inv_nombres.nombre, suma, inv_nombres.year
FROM inv_nombres
JOIN (
	SELECT MAX(suma) as max,year
	FROM inv_nombres
	GROUP BY year
) t ON t.max = inv_nombres.suma AND t.year = inv_nombres.year
GROUP BY suma, inv_nombres.year, inv_nombres.cliente_id, inv_nombres.nombre
ORDER BY inv_nombres.year;

-- Pregunta 5: Tipo de arte más vendido por año.
WITH ventasCadaAnho AS(
	SELECT t.nombre, EXTRACT(YEAR FROM v.fecha_venta) AS fecha, COUNT(v.id) AS ventas
	FROM tipo t,
	producto p,
	venta v
	WHERE p.tipo_id = t.id
	AND v.producto_id = p.id
	GROUP BY t.nombre, fecha
)
SELECT a.fecha, b.nombre, a.maximo
FROM (
	SELECT MAX(ventas) AS maximo, fecha
	FROM ventasCadaAnho
	GROUP BY fecha) a,
ventasCadaAnho b
WHERE b.fecha = a.fecha
AND b.ventas = a.maximo
ORDER BY a.fecha DESC;

-- Pregunta 6: Lista de regiones y sus galerías por comuna.
SELECT r.nombre AS region,
       c.nombre AS comuna,
       STRING_AGG(g.nombre, ', ' ORDER BY g.nombre) AS galerias
FROM Region r
JOIN Comuna c ON r.id = c.region_id
JOIN Galeria g ON c.id = g.comuna_id
GROUP BY r.nombre, c.nombre
ORDER BY r.nombre, c.nombre;

-- Pregunta 7: Venta más cara por mes, por galería en el 2019.
WITH valores_mes AS (
	SELECT Venta.id venta , precio, vendedor_id AS vendedor,
	EXTRACT (MONTH FROM fecha_venta) mes
	FROM Venta
	JOIN Producto ON producto_id = Producto.id
	WHERE EXTRACT(YEAR from fecha_venta) = '2019'
)
, vendedor_galeria AS
(
	SELECT vendedor.id AS vendedor, Empleado.galeria_id AS galeria
	FROM Vendedor
	JOIN Empleado ON empleado_id=Empleado.id
)
, galeria_precio AS
(SELECT galeria,mes,venta,valores_mes.precio precio
FROM valores_mes
JOIN vendedor_galeria ON valores_mes.vendedor = vendedor_galeria.vendedor
)

-- SELECT * FROM galeria_precio
-- ORDER BY galeria,mes
-- Pueden haber precios mÃ¡ximos repetidos.
SELECT t1.galeria, t1.mes, venta,t1.precio precio_max
FROM (
	SELECT galeria, mes, MAX(precio) precio
	FROM galeria_precio
	GROUP BY galeria,mes
	--ORDER BY galeria,mes
	) t1
JOIN galeria_precio ON t1.precio=galeria_precio.precio
ORDER BY galeria,mes;

-- Pregunta 8: Cliente que ha comprado más pinturas entre 2019 y 2021.
WITH compras AS (
    SELECT c.id,
           c.nombre,
           COUNT(v.id) AS cantidad_pinturas
    FROM Venta v
    JOIN Cliente c   ON v.cliente_id = c.id
    JOIN Producto p  ON v.producto_id = p.id
    JOIN Tipo t      ON p.tipo_id = t.id
    WHERE t.nombre = 'Pintura'
      AND v.fecha_venta BETWEEN '2019-01-01' AND '2021-12-31'
    GROUP BY c.id, c.nombre
)
SELECT *
FROM compras
WHERE cantidad_pinturas = (SELECT MAX(cantidad_pinturas) FROM compras);

-- Pregunta 9: Promedio de sueldos de hombres y mujeres mensual por galería, en los últimos 12 meses. Debe indicar cantidad de hombres, de mujeres, y promedio de sueldos por género.
SELECT g.id,
       g.nombre,
       COUNT(*) FILTER (WHERE e.genero = 'M') AS cantidad_hombres,
       AVG(e.sueldo) FILTER (WHERE e.genero = 'M') AS sueldo_promedio_hombres,
       COUNT(*) FILTER (WHERE e.genero = 'F') AS cantidad_mujeres,
       AVG(e.sueldo) FILTER (WHERE e.genero = 'F') AS sueldo_promedio_mujeres
FROM Empleado e
JOIN Galeria g ON e.galeria_id = g.id
GROUP BY g.id, g.nombre
ORDER BY g.id;

-- Pregunta 10: Venta más pesada en kilogramos por mes en los últimos 12 meses.
SELECT DISTINCT ON (TO_CHAR(v.fecha_venta, 'YYYY-MM'))
       TO_CHAR(v.fecha_venta, 'YYYY-MM') AS mes,
       v.id AS venta_id,
       p.id AS producto_id,
       p.nombre AS producto,
       p.peso
FROM Venta v
JOIN Producto p ON v.producto_id = p.id
WHERE v.fecha_venta >= CURRENT_DATE - INTERVAL '12 months'
ORDER BY mes, p.peso DESC;
