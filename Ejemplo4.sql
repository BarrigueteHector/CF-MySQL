USE tienda_db;

SELECT * FROM productos;

ALTER TABLE productos ADD COLUMN descripcion_varchar VARCHAR(100);

ALTER TABLE productos ADD COLUMN descripcion_text TEXT;

INSERT INTO productos (nombre, descripcion_varchar, descripcion_text) VALUES ('Celular', 'Texto corto', 'Texto mucho más largo');

SELECT CHAR_LENGTH(descripcion_varchar) as largo_varchar, CHAR_LENGTH(descripcion_text) as largo_text FROM productos
ORDER BY 1 DESC;

ALTER TABLE productos
ADD COLUMN precio_descuento DECIMAL(10,2);

SET SQL_SAFE_UPDATES = 0; 

UPDATE productos SET precio_descuento = precio * 0.90;

SELECT nombre, precio, precio_descuento FROM productos;

-- DATETIME vs TIMESTAMP

-- DATETIME: no cambia con la zona horaria
-- TIMESTAMP: se ajusta automáticamente según la zona horaria del servidor

-- Transformar datos

-- Convertir valores numéricos a texto: cast
-- Redondear valores decimales: round

SELECT 
	nombre,
	CAST(precio AS CHAR) AS precio_texto,
	ROUND(precio, 1) AS precio_redondeado -- redondea una decimal
FROM productos;

-- Concatenar

SELECT
	nombre,
	CONCAT('Precio: ', precio) AS precio_texto,
	ROUND(precio, 1) AS precio_redondeado
FROM productos;

-- Constraints
-- NOT NULL: evita valores nulos
-- DEFAULT: asigna un valor por defecto
-- CHECK: restringe valores posibles en una columna
-- UNIQUE: garantiza que los valores sean únicos

ALTER TABLE clientes MODIFY COLUMN email VARCHAR(100) NOT NULL;

SELECT * FROM clientes;

INSERT INTO clientes (nombre, celular) VALUES ('Keyla', '9887987');
-- Manda error porque no se está agregando el email

INSERT INTO clientes (nombre, celular, email) VALUES ('Keyla', '9887987', 'keyla@gmail.com');

ALTER TABLE productos MODIFY COLUMN stock INT NOT NULL;
-- Si había valores nulos antes, no se podrá ejecutar

UPDATE productos SET stock = 10;

INSERT INTO productos(nombre, categoria) VALUES('Cámara', 'Tecnologia');


-- UPDATE productos SET precio = rand() * 20;

SELECT * FROM productos;

ALTER TABLE productos ADD CONSTRAINT chk_precio CHECK(precio > 0);

UPDATE productos SET precio = -10.5 
WHERE id = 12;
-- No se podrá ejecutar porque no cumple el CONSTRAINT chk_precio


ALTER TABLE productos ADD CONSTRAINT unq_nombre UNIQUE(nombre);

INSERT INTO productos(nombre, stock) VALUES('Laptop', 30);
INSERT INTO productos(nombre, stock) VALUES('Laptop', 30);
-- En la segunda ejecución no funcionará

-- Muestra el script para la creación de una tabla
SHOW CREATE TABLE clientes;

ALTER TABLE clientes ADD CONSTRAINT unq_nombre UNIQUE (nombre);

INSERT INTO clientes(nombre, email) VALUES('Felipe', 'felipe222@gmail.com');
-- No se ejecutará porque ya existe un registro con ese  correo

SELECT * FROM clientes;

-- Eliminar constraint
ALTER TABLE  clientes DROP CONSTRAINT unq_nombre; 

-- +++++++++++++++++++++++++++++++++++++++++++++++
-- RETO: 
-- Hacer que email sea obligatorio y único en clientes


-- evitar precios negativos en productos


-- asegurar que pedidos.cantidad sea al menos 1


-- crear estado_pedido con alores válidos


-- evitar stock negativo


-- +++++++++++++++++++++++++++++++++++++++++++++++
