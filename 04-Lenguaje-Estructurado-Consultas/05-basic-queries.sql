/*================================================================================
Tema: Consultas Basicas con Select

Archivo: 05-basic-queries.sql

Descripcion: Desarrollar la capacidad para construir consultas basicas mediante SELECT

================================================================================*/

USE comercial_db;
GO

/*================================================================================

Uso del SELECT *

Sintaxis:

SELECT *
FROM nombre_tabla;

Nota: El * significa todas las columnas de una tabla (No es recomendable su uso)

1. Recupera informacion innecesaria
2. Reduce la claridad de la consulta
3. Puede aumentar el consumo de recursos

================================================================================*/

-- Seleccionar todos los regristros y campos de la tabla productos

SELECT * 
FROM productos;

--Proyeccion

SELECT
	codigo,
	nombre,
	precio
FROM productos;

-- ALIAS DE COLUMNA
-- Un alias de columna es un nombre temporal asignado a una columna 
-- dentro del resultado de una columna

-- SIN ALIAS

SELECT
	codigo,
	nombre,
	precio
FROM productos;


SELECT
	codigo AS codigo_producto,
	nombre AS nombre_producto,
	precio AS precio_producto
FROM productos;
GO

SELECT
	codigo AS [codigo_producto],
	nombre AS [nombre_producto],
	precio AS [precio_producto]
FROM productos;
GO


SELECT
	codigo AS 'codigo_producto',
	nombre AS 'nombre_producto',
	precio AS 'precio_producto'
FROM productos;
GO

SELECT
	codigo  'codigo_producto',
	nombre  'nombre_producto',
	precio  'precio_producto'
FROM productos;
GO

-- ALIAS TABLA
-- Tambien se puede asignar un alias temporal a una tabla

-- Sintaxis
/*
	SELECT alias_tabla.columna
	FROM nombre_tabla AS alias_tabla;
*/

SELECT 
	p.codigo,
	p.nombre,
	p.precio
FROM productos AS p;

SELECT
	c.id_categoria AS [#Categoria],
	c.nombre [Nombre Categoria],
	p.id_producto [#Producto],
	p.nombre AS [Nombre Producto],
	p.precio,
	p.existencia 
FROM categorias AS c
INNER JOIN productos AS p
ON c.id_categoria = p.id_categoria;
GO

-- CAMPOS CALCULADOS - CLOMUNAS CALCULADAS
-- Una columna calculada es el resultado de una expresion incluida en la 
-- lista seleccion
-- No existe fisicamente en la tabla


SELECT 
	p.codigo,
	p.nombre,
	p.precio,
	p.existencia * p.precio AS valor_inventario
FROM productos AS p;


-- SELECIONAR EL NOMBRE, APELLIDO PATERNO, SALARIO Y SIMULAR 
-- COMO QUEDARIA EL SALARIO DE CADA EMPLEADO SI RECIBIERA UN 
-- AUMENTO FIJO DE $1000, EL CAMPO SE DEBE LLAMAR salario_simulado

SELECT 
	e.nombre,
	e.apellido_paterno,
	CONCAT(e.nombre, ' ', e.apellido_paterno, ' ', e.apellido_materno) AS nombre_completo,
	YEAR(e.fecha_ingreso) AS año_ingreso,
	MONTH(e.fecha_ingreso) AS mes_ingreso,
	DAY(e.fecha_ingreso) AS dia_ingreso,
	e.fecha_ingreso,
	e.salario,
	(e.salario + 1000) AS salario_simulado
FROM empleados AS e;
GO

-- MOSTRAR CUAL ES SU NUMERO, CANTIDAD VENDIDA, PRECIO
-- DESCUENTO, importe_bruto (cantidad por el precio) Y ADEMAS EL 
-- importe_descuento (importe_bruto por el descuento dividido entre 100)

SELECT
	dv.id_detalle_venta AS numero_venta,
	dv.cantidad,
	dv.precio,
	dv.descuento,
	dv.cantidad * dv.precio AS importe_bruto,
	(dv.cantidad * dv.precio * dv.descuento / 100.0) AS impprte_descuento
FROM detalle_ventas AS DV


/*====================================

OPERADORES ARITMETICOS EN SQL SERVER

+ SUMA
- RESTA
* MULTIPLICACION
/ DIVICION
% MODULO - RESIDUO DE DIVISION

====================================*/

-- USO DE LA CLAUSULA DISTINCT
-- Elimina del resultado las filas que tengan valores repetidos en todas
-- las columnas seleccionadas

SELECT c.sexo
FROM clientes AS C;

SELECT COUNT (c.sexo) AS cantidad_sexo
FROM clientes AS C;

SELECT DISTINCT sexo
FROM clientes AS c;

SELECT COUNT (DISTINCT sexo) AS numeros_sexos
FROM clientes AS c;

-- SELECCIONAR LOS DISTINTOS DESCUENTOS QUE SE REALIZAN A LAS VENTAS
SELECT DISTINCT descuento
FROM detalle_ventas
ORDER BY descuento DESC;

SELECT DISTINCT descuento
FROM detalle_ventas
ORDER BY descuento DESC;

-- DISTINCT CON MAS DE UN CAMPO
-- CUANDO EL DISTINCT SE UTILIZA CON VARIAS CLOUNMAS SE EVALUA LA CONVINACION COMPLETA

SELECT 
	id_cliente,
	id_empleado
FROM ventas
ORDER BY 1 DESC, 2 DESC;
GO

SELECT DISTINCT
	id_cliente,
	id_empleado
FROM ventas
ORDER BY 1 DESC, 2 DESC;
GO

-- USO TOP
-- LIMITA LA CANTIDAD DE FILAS DEVUELTAS POR UNA CONSULTA

SELECT TOP (5)
	id_producto,
	codigo,
	nombre,
	precio
FROM productos;

SELECT TOP (5)
	id_producto,
	codigo,
	nombre,
	precio
FROM productos
ORDER BY precio DESC;

SELECT TOP (10)
	nombre
FROM clientes;

-- TOP CON EXCEPCIONES CALCULADAS

SELECT TOP (5)
	codigo,
	nombre,
	precio,
	existencia,
	(precio * existencia) AS valor_inventario
FROM productos;

-- TOP CON PORCENTAJE

--SQL SERVER PERMITE LIMITAR EL RESULTADO MEDIANTE UN PORCENTAJE

SELECT TOP (10) PERCENT
	codigo,
	nombre,
	precio,
	existencia,
	(precio * existencia) AS valor_inventario
FROM productos;

-- COMBINAR DISTINCT CON EL TOP

SELECT DISTINCT TOP (3)
	descuento
FROM detalle_ventas;