DROP DATABASE IF EXISTS tienda_db;
CREATE DATABASE tienda_db;
USE tienda_db;

CREATE TABLE clientes(
	id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20)
);

CREATE TABLE productos(
	id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    precio DECIMAL(10,2) NOT NULL
);

CREATE TABLE pedidos(
	id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT,
    producto_id INT,
    cantidad INT DEFAULT 1,
    total_compra DECIMAL(10,2),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(cliente_id) REFERENCES clientes(id),
    FOREIGN KEY(producto_id) REFERENCES productos(id)
);

INSERT INTO clientes(nombre, email, telefono) VALUES
('Ana Pérez', 'ana@email.com', '987654321'),
('Carlos Gómez', 'carlos@email.com', '912345678'),
('Elena Ríos', 'elena@email.com', '956789123');

INSERT INTO productos(nombre, categoria, precio) VALUES
('Laptop', 'Tecnología', 1200.50),
('Mouse', 'Accesorios', 25.99),
('Teclado', 'Accesorios', 45.00),
('Monitor', 'Tecnología', 550.00),
('Impresora', 'Oficina', 300.00),
('Escritorio', 'Muebles', 180.00),
('Silla Ergonómica', 'Muebles', 220.50),
('Cargador USB-C', 'Accesorios', 15.99),
('Disco Duro Externo', 'Tecnología', 90.00),
('Audífonos Bluetooth', 'Accesorios', 150.00);

INSERT INTO pedidos(cliente_id, producto_id, cantidad, total_compra) VALUES
(1, 1, 1, 1200.50), -- Ana compró una Laptop
(2, 2, 2, 51.98), -- Carlos compró 2 Mouses
(3, 3, 1, 45.00), -- Elena compró un Teclado
(1, 4, 1, 550.00), -- Ana compró un Monitor
(2, 5, 1, 300.00), -- Carlos compró una Impresora
(3, 6, 1, 180.00), -- Elena compró un Escritorio
(1, 7, 2, 441.00), -- Ana compró 2 Sillas Ergonómicas
(2, 8, 1, 15.99), -- Carlos compró un Cargador USB-C
(3, 9, 3, 270.00), -- Elena compró 3 Discos Duros Externos
(1, 10, 1, 150.00); -- Ana compró un par de Audífonos Bluetooth

SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM pedidos;

SELECT * FROM productos
WHERE precio BETWEEN 100 AND 500
ORDER BY precio;
-- ORDER BY 4; -- Ordenar por la columna 4

-- Patrones
SELECT * FROM clientes
WHERE email LIKE '%gmail.com';

-- Nulos
INSERT INTO productos VALUES (11, 'prueba', null, 10);
INSERT INTO productos VALUES (12, 'prueba vacio', '', 10);

SELECT * FROM PRODUCTOS
WHERE categoria IS NULL;

SELECT * FROM PRODUCTOS
WHERE categoria = '';

SELECT * FROM PRODUCTOS
WHERE categoria IS NOT NULL;

-- IN
SELECT * FROM productos
WHERE nombre IN ('Teclado', 'Disco Duro Externo', 'prueba');

-- +++++++++++++++++++++++++++++++++++++++++++++++
-- RETO:
-- Escribe una consulta SQL para listar todos los productos  de la categoría 'Accesorios' cuyo precio sea menor a 100;

SELECT * FROM productos
WHERE categoría = 'Accesorios' AND precio < 100;
-- +++++++++++++++++++++++++++++++++++++++++++++++

-- ORDENAMIENTO DE DATOS

SELECT * FROM productos
ORDER BY precio;

-- Ordenar por varias columnas solo funciona con aquellas en donde el valor no es único

SELECT * FROM productos
ORDER BY categoria, precio DESC;

-- CONTAR Y ORGANIZAR DATOS CON GROUP BY

SELECT categoria, COUNT(*) AS Total
FROM productos
GROUP BY categoria;

SELECT categoria, SUM(precio) AS Total_precio
FROM productos
GROUP BY categoria;

SELECT 
	categoria,
	COUNT(*) AS Total,
	SUM(precio) AS Suma_precio,
	AVG(precio) AS Promedio_precio
FROM productos
GROUP BY categoria
-- ORDER BY SUM(precio);
ORDER BY Suma_precio; -- Se puede usar el alias para ordenar

-- +++++++++++++++++++++++++++++++++++++++++++++++
-- RETO:
-- Escribe una consulta SQL que muestre las categorias con más de dos productos, ordenadas de mayor a menor cantidad

SELECT categoria, COUNT(*) AS Total_categoria
FROM productos
GROUP BY categoria
HAVING Total_categoria > 2
ORDER BY Total_categoria DESC;

-- No se puede utilizar WHERE para filtros de agrupaciones, debe ser HAVING
-- +++++++++++++++++++++++++++++++++++++++++++++++

-- LIMIT

SELECT * FROM PRODUCTOS
LIMIT 5 OFFSET 5; -- OFFSET: empieza en el registro 5

-- SUBCONSULTAS

-- Estos son los id's que hay en la tabla pedidos
SELECT cliente_id FROM pedidos;

-- Obteniendo toda la información de los clientes que hayan hecho un pedido
SELECT * FROM clientes
WHERE id IN
	(SELECT cliente_id FROM pedidos);
    
SELECT * FROM clientes
WHERE id IN
	(SELECT cliente_id FROM pedidos WHERE total_compra > 500);

-- +++++++++++++++++++++++++++++++++++++++++++++++
-- RETO:
-- Encuentra los productos que nunca han sido comprados

SELECT * FROM productos
WHERE id NOT IN
	(SELECT producto_id FROM pedidos);
-- +++++++++++++++++++++++++++++++++++++++++++++++

-- +++++++++++++++++++++++++++++++++++++++++++++++
-- RETO:
-- Encuentra los clientes que han realizado más de 2 pedidos y muestra cuántas han hecho
SELECT * FROM clientes
WHERE id IN
	(SELECT 
		cliente_id
	FROM pedidos
	GROUP BY cliente_id
	HAVING COUNT(cliente_id) > 2
	);
-- +++++++++++++++++++++++++++++++++++++++++++++++