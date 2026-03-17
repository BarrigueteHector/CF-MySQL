USE tienda_db;

SELECT * FROM clientes;

ALTER TABLE clientes ADD COLUMN celular VARCHAR(20);

SELECT * FROM productos;

ALTER TABLE productos MODIFY COLUMN precio DECIMAL(12,2);

CREATE TABLE clientes_prueba(
	id INT PRIMARY KEY,
	nombre VARCHAR(100)
);

INSERT INTO clientes_prueba VALUES(1, "Este es un nombre muy largo que supera los 20 caracteres"); -- El texto tiene 56 caracteres

SELECT * FROM clientes_prueba;

SELECT nombre, CHAR_LENGTH(nombre) AS Cantidad_caracteres
FROM clientes_prueba;

ALTER TABLE clientes_prueba MODIFY COLUMN nombre VARCHAR(20); -- No es posible hacer el cambio

-- Desactivar STRICT_TRANS_TABLES en la sesión actual
SET SESSION sql_mode = REPLACE(@@sql_mode, "STRICT_TRANS_TABLE", "");

ALTER TABLE clientes_prueba MODIFY COLUMN nombre VARCHAR(20); -- Ya se puede hacer el cambio

SELECT * FROM clientes_prueba;

SELECT nombre, CHAR_LENGTH(nombre) AS Cantidad_caracteres
FROM clientes_prueba;

SELECT * FROM pedidos;

ALTER TABLE pedidos DROP COLUMN fecha;

CREATE TABLE prueba_eliminar(
	id INT PRIMARY KEY,
	nombre VARCHAR(50)
);

INSERT INTO prueba_eliminar VALUES(1, 'Ejemplo');

SELECT * FROM prueba_eliminar;

DROP TABLE prueba_eliminar;

CREATE TABLE prueba_truncate(
	id INT PRIMARY KEY,
	nombre VARCHAR(50)
);

INSERT INTO prueba_truncate VALUES 
	(1, 'Ejemplo1'),
	(2, 'Ejemplo2');

SELECT * FROM prueba_truncate;

-- Ejecutar sentencias UPDATE/DELETE sin clausula WHERE
SET SQL_SAFE_UPDATES = 0; 

TRUNCATE TABLE prueba_truncate;

INSERT INTO prueba_truncate VALUES 
	(1, 'Ejemplo1'),
	(2, 'Ejemplo2');

-- ROLLBACK
START TRANSACTION;

	DELETE FROM prueba_truncate;

	SELECT * FROM prueba_truncate;

ROLLBACK;
COMMIT;

SELECT * FROM prueba_truncate;

START TRANSACTION;
	TRUNCATE TABLE prueba_truncate;
	SELECT * FROM prueba_truncate;

ROLLBACK;

SELECT * FROM prueba_truncate;

-- El rollback solo funciona con instrucciones que dejen .log

-- Archivos de logs de BBDD

-- En SQL Server
-- .mdf -> Contiene datos de la BD
-- .ldf -> Contiene logs de transacciones

-- En MySQL
-- .ibd -> Contiene datos de la BD
-- .log -> Contiene logs de transacciones

-- =========================================
-- Agregar fecha_registro a clientes con valor por defecto

SELECT * FROM clientes;

-- Agregando una columna con un valor por defecto
ALTER TABLE clientes ADD COLUMN fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Otra forma de hacerlo
ALTER TABLE clientes ADD COLUMN fecha_registro2 DATETIME DEFAULT (now());

-- Otra forma de hacerlo (no incluye la hora)
ALTER TABLE clientes ADD COLUMN fecha_registro4 DATE DEFAULT (now());
-- =========================================

-- =========================================
-- Modificar stock en productos para que tenga un valor por defecto de 10

SELECT * FROM productos;

ALTER TABLE productos ADD COLUMN stock INT DEFAULT(10);

SELECT * FROM productos;
-- =========================================

-- =========================================
-- Eliminar la columna nota de pedidos
ALTER TABLE productos ADD COLUMN nota VARCHAR(100);

SELECT * FROM productos;

ALTER TABLE productos DROP COLUMN nota;

SELECT * FROM productos;
-- =========================================

-- Backup
CREATE TABLE backup_clientes AS
SELECT * FROM clientes;

SELECT * FROM backup_clientes;