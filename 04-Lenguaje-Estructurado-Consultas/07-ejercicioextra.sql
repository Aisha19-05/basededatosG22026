--Seleccionar la base de datos 
USE NORTHWND;

--Mostrar los clientes de Mexico o de Alemania y ademas que sean  de Stuttgart
SELECT 
c.CustomerID,
c.CompanyName,
c.Region,
c.City,
c.Country
FROM Customers AS c
WHERE c.Country='Mexico'
OR 
(c.Country='Germany'
AND
c.City='Stuttgart');

SELECT 
c.CustomerID,
c.CompanyName,
c.Region,
c.City,
c.Country
FROM Customers AS c
WHERE c.Country IN ('Mexico', 'Germany') ;

--Mostrar las ventas realizadas en Francia, Brazil y belgica
-- de 10 de julio de 1996 al 31 de diciembre de 1998, que tengan Region de envio,
-- para los clientes VICTE, HANAR  Y SUPRD , y ordenados por fexha de pedidio de la 
--celcana ala mas antigua


SELECT 
	o.OrderID AS [Numero_de_orden ],
	o.CustomerID AS [Cliente],
	o.ShipCountry AS [Pais_envio],
	o.OrderDate AS [fecha_pedidio],
	UPPER(FORMAT(o.OrderDate, 'MMMM', 'es-ES')) AS [mes_pedido],
	UPPER(FORMAT(o.OrderDate, 'dddd', 'es-ES')) AS [dia_pedido],
	DATEPART(YEAR,o.OrderDate) AS [año_pedido]
FROM Orders AS o
WHERE o.ShipCountry IN('France','Brazil', 'Belgium')
AND 
o.OrderDate BETWEEN '1996-07-10' AND '1998-12-31'
AND o.ShipRegion IS NOT NULL 
AND 
o.CustomerID IN ('VICTE', 'HANAR ' ,'SUPRD')
ORDER BY O.OrderDate DESC;