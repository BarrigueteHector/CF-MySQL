-- ************ MODULO 3: CLASE 1 ************
CREATE DATABASE libreria_cf;

USE libreria_cf;

CREATE TABLE autores(
	autor_id INT,
	nombre VARCHAR(25),
	apellido VARCHAR(25),
    genero CHAR(1),
    fecha_nacimiento DATE,
    pais_origen VARCHAR(40)
);

-- ************ MODULO 3: CLASE 2 ************
-- Tipos de datos

-- Float/Double
-- En ambos casos nosotros debemos de especificar la cantidad de dígitos que almacenará la columna antes y después del punto (p,s)

-- precio FLOAT(3, 2)

-- La columna podrá almacenar hasta tres dígitos como enteros y dos después del punto decimal.

-- Ejemplo 999.99
-- Tiempo
-- Tipo	    Formato default
-- Date	    YYYY-MM-DD
-- Datetime	YYYY-MM-DD HH:MI:SS
-- Timestamp	YYYY-MM-DD HH:MI:SS
-- Time	    HHH:MI:SS

-- ************ MODULO 3: CLASE 3 ************
SHOW TABLES; -- Ver las tablas que existen en la DB
SELECT DATABASE (); -- Ver DB en la que se está trabajando

DROP TABLE autores;

-- ************ MODULO 3: CLASE 4 ************
SHOW COLUMNS FROM autores; -- Ver información de las columnas de una tabla
DESC autores; -- Otra forma de hacerlo

-- ************ MODULO 3: CLASE 5 ************
CREATE TABLE usuarios LIKE autores; -- Crear una tabla a partir de otra

-- ************ MODULO 3: CLASE 6 ************
INSERT INTO autores (autor_id, nombre, apellido, genero, fecha_nacimiento, pais_origen) VALUES (1, "Test nombre", "test apellido", "M", "2026-02-05", "México");

SELECT * FROM autores;

-- Actividad: Agregar 5 registros a la tabla autores

INSERT INTO autores VALUES (3, "Gisele", "Ramirez", "F", "2026-02-05", "Colombia");
INSERT INTO autores VALUES (4, "Carlos", "Pedraza", "M", "2026-02-05", "Venezuela");
INSERT INTO autores VALUES (5, "Lily", "Johnson", "F", "2026-02-05", "Estados Unidos");
INSERT INTO autores VALUES (6, "Jose", "Coello", "M", "2026-02-05", "México");
INSERT INTO autores VALUES (7, "Jose", "Llaca", "M", "2026-02-05", "México");

SELECT * FROM autores;

-- ************ MODULO 3: CLASE 7 ************

INSERT INTO autores (autor_id, nombre, genero, fecha_nacimiento, pais_origen) VALUES 
	(8, "Codi", "M", "2018-01-01", "México"),
    (9, "Codi", "M", "2018-01-01", "México"),
    (10, "Codi", "M", "2018-01-01", "México"),
    (11, "Codi", "M", "2018-01-01", "México"),
    (12, "Codi", "M", "2018-01-01", "México");

SELECT * FROM autores;

-- ************ MODULO 3: CLASE 8 ************

-- Comando para ejecutar un archivo .sql (sin iniciar sesión)
-- mysql -u root -p < sentencias.sql (en windows tiene que ser la ruta completa)

-- Comando para ejecutar un archivo .sql (se debe iniciar sesión)
-- SOURCE sentencias.sql; (en windows tiene que ser la ruta completa)

-- ************ MODULO 3: CLASE 9 ************

-- Archivo sentencias.sql

-- ************ MODULO 3: CLASE 10 ************

-- Archivo sentencias.sql
-- Se agrega la instrucción DROP y los IF EXISTS y IF NOT EXISTS

-- Ejecutar instrucciones (sin iniciar sesión)
-- mysql -u root -p libreria_cf -e "SELECT * FROM autores"