CREATE DATABASE clase7_db;

USE clase7_db;

CREATE TABLE clientes(
	id INT PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	email VARCHAR(100) UNIQUE
);

INSERT INTO clientes(id, nombre, email) VALUES (1, "Ana Pérez", 'ana@email.com');
INSERT INTO clientes(id, nombre, email) VALUES (2, 'Carlos Gómez', 'carlos@email.com');

SELECT * FROM clientes;

CREATE TABLE inscripciones(
	estudiante_id INT,
	curso_id INT,
	fecha DATE,
	PRIMARY KEY(estudiante_id, curso_id)
);

INSERT INTO inscripciones(estudiante_id, curso_id, fecha) VALUES (1, 101, '2024-02-20');
INSERT INTO inscripciones(estudiante_id, curso_id, fecha) VALUES (1, 102, '2024-02-21');

-- Manda error
INSERT INTO inscripciones(estudiante_id, curso_id, fecha) VALUES (1, 102, '2024-02-22');

CREATE TABLE pedidos(
	id INT PRIMARY KEY,
	cliente_id INT,
	FOREIGN KEY(cliente_id) REFERENCES clientes(id) ON DELETE CASCADE
);

INSERT INTO pedidos() VALUES();

-- ON DELETE CASCADE -> Borra automáticamente los registros relacionados
CREATE TABLE pedidos_cascade(
	id INT PRIMARY KEY,
	cliente_id INT,
	FOREIGN KEY(cliente_id) REFERENCES clientes(id) ON DELETE CASCADE
);

INSERT INTO clientes(id, nombre, email) VALUES(2, 'Carlos Gómez', 'carlitos@email.com');
INSERT INTO pedidos_cascade(id, cliente_id) VALUES (1, 1), (2, 2);

SELECT * FROM pedidos_cascade;

DELETE FROM clientes
WHERE id = 1;

SELECT * FROM clientes;

SELECT * FROM pedidos_cascade;

-- ON DELETE SET NULL -> Deja los valores como NULL
CREATE TABLE pedidos_setnull(
	id INT PRIMARY KEY,
	cliente_id INT,
	FOREIGN KEY(cliente_id) REFERENCES clientes(id) ON DELETE SET NULL
);

SELECT * FROM clientes;

INSERT INTO clientes(id, nombre, email) VALUES (1, "Ana Pérez", 'ana@email.com');

INSERT INTO pedidos_setnull(id, cliente_id) VALUES (1, 1), (2, 2);

SELECT * FROM pedidos_setnull;

DELETE FROM clientes
WHERE id = 2;

SELECT * FROM clientes;
SELECT * FROM pedidos_setnull;

-- ON DELETE RESTRICT -> Evita la eliminación si hay dependencias
CREATE TABLE pedidos_restrict(
	id INT PRIMARY KEY,
	cliente_id INT,
	FOREIGN KEY(cliente_id) REFERENCES clientes(id) ON DELETE RESTRICT
);

INSERT INTO clientes(id, nombre, email) VALUES(2, 'Carlos Gómez', 'carlitos@email.com');

INSERT INTO pedidos_setnull(id, cliente_id) VALUES (1, 1), (2, 2);

SELECT * FROM pedidos_restrict;

DELETE FROM clientes
WHERE id = 1;
-- Manda error porque se colocó el ON DELETE RESTRICT que evita su eliminación

CREATE TABLE pedidos_error(
	id INT PRIMARY KEY,
	cliente_id INT,
	FOREIGN KEY(cliente_id) REFERENCES clientes(id)
);

INSERT INTO pedidos_error(id, cliente_id) VALUES (1, 1), (2, 2);

SELECT * FROM pedidos_error;

-- Manda error por el constraint
DELETE FROM clientes
WHERE id = 1;

-- Aseguramos que no estamos en una transacción segura
SET AUTOCOMMIT = 0;

STAR TRANSACTION;

INSERT INTO clientes(id, nombre) VALUES(10, 'Cliente temporal');

INSERT INTO pedidos(id, cliente_id) VALUES(100, 10);

SELECT * FROM clientes WHERE id = 10;

SELECT * FROM pedidos WHERE cliente_id = 10;

COMMIT;

START TRANSACTION;

INSERT INTO clientes(id, nombre) VALUES(11, 'Cliente valido');

INSERT INTO pedidos(id, cliente_id) VALUES(101, 9999); -- ERROR

ROLLBACK;

START TRANSACTION;

INSERT INTO clientes(id, nombre) VALUES(12, 'Cliente parcial');

SAVEPOINT antes_del_pedido;

INSERT INTO pedidos(id, cliente_id) VALUES(102, 12);

SELECT * FROM clientes WHERE id = 12;
SELECT * FROM pedidos WHERE cliente_id = 12;

ROLLBACK TO antes_del_pedido;

COMMIT;

-- ======================================================================
-- Diseñar una BD para gestionar préstamos de biblioteca

-- TABLAS
-- usuarios(id, nombre, email)
-- libros(id, titulo, autor, anio_publicacion)
-- prestamos(id, usuario_id, libro_id, fecha_prestamos, fecha_devolucion)

-- Relacionar correctamente prestamos con usuarios y libros usando FK
-- Definir ON DELETE CASCADE en usuario_id 
-- ======================================================================