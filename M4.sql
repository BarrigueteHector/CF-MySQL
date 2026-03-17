-- ************ MODULO 3: CLASE 2 ************
DROP DATABASE IF EXISTS libreria_cf;
CREATE DATABASE IF NOT EXISTS libreria_cf;
USE libreria_Cf;

CREATE TABLE IF NOT EXISTS autores(
	autor_id INT,
    nombre VARCHAR(25),
    apellido VARCHAR(25),
    genero CHAR(1),
    fecha_nacimiento DATE,
    pais_origen VARCHAR(40)
);

INSERT INTO autores(autor_id, nombre, apellido, genero, fecha_nacimiento, pais_origen) VALUES
	(1, "Codi", "M", "2018-01-01", "México"),
    (2, "Codi", "M", "2018-01-01", "México"),
    (3, "Codi", "M", "2018-01-01", "México"),
    (4, "Codi", "M", "2018-01-01", "México"),
    (5, "Codi", "M", "2018-01-01", "México");
    
SELECT * FROM autores;

DROP TABLE IF EXISTS autores;
CREATE TABLE IF NOT EXISTS autores(
	autor_id INT NOT NULL,
    nombre VARCHAR(25) NOT NULL,
    apellido VARCHAR(25) NOT NULL,
    seudonimo VARCHAR(50) UNIQUE,
    genero CHAR(1) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    pais_origen VARCHAR(40) NOT NULL
);

INSERT INTO autores(autor_id, nombre, apellido, seudonimo, fecha_nacimiento, pais_origen) VALUES
	(10, 'Stephen Edwin', 'King', 'Richard Bachman', '1947-09-27', 'M', 'USA');
    
SELECT * FROM autores;

-- ************ MODULO 3: CLASE 3, 4, 5 ************

DROP TABLE IF EXISTS autores;

CREATE TABLE IF NOT EXISTS autores(
	autor_id INT UNSIGNED NOT NULL, -- Se previene la inserción de números negativs
    nombre VARCHAR(25) NOT NULL,
    apellido VARCHAR(25) NOT NULL,
    seudonimo VARCHAR(50) UNIQUE,
    genero ENUM('M', 'F'), -- Solo permite los caracteres seleccionados
    fecha_nacimiento DATE NOT NULL,
    pais_origen VARCHAR(40) NOT NULL,
    fecha_creacion DATETIME DEFAULT current_timestamp -- Fecha y hora de creación, almacena la fecha actual en caso de que sea nulo
);

INSERT INTO autores(autor_id, nombre, apellido, seudonimo, fecha_nacimiento, pais_origen) VALUES
	(10, 'Stephen Edwin', 'King', 'Richard Bachman', '1947-09-27', 'M', 'USA');

SELECT * FROM autores;

-- autor_id no puede ser negativo
INSERT INTO autores(autor_id, nombre, apellido, seudonimo, fecha_nacimiento, pais_origen) VALUES
	(-10, 'Stephen Edwin', 'King', 'Richard Bachman', '1947-09-27', 'M', 'USA');

-- genero solo puede ser M o F
INSERT INTO autores(autor_id, nombre, apellido, seudonimo, fecha_nacimiento, pais_origen) VALUES
	(10, 'Stephen Edwin', 'King', 'Richard Bachman', '1947-09-27', 'J', 'USA');

-- ************ MODULO 3: CLASE 6 ************

DROP TABLE IF EXISTS autores;

CREATE TABLE IF NOT EXISTS autores(
	autor_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT, -- La tabla se almacenará y ordenará a partir de esta columna, incremente de manera automática
    nombre VARCHAR(25) NOT NULL,
    apellido VARCHAR(25) NOT NULL,
    seudonimo VARCHAR(50) UNIQUE,
    genero ENUM('M', 'F'),
    fecha_nacimiento DATE NOT NULL,
    pais_origen VARCHAR(40) NOT NULL,
    fecha_creacion DATETIME DEFAULT current_timestamp
);

-- Se omite el campo autor_id del INSERT
INSERT INTO autores(nombre, apellido, seudonimo, fecha_nacimiento, pais_origen) VALUES
	('Stephen Edwin', 'King', 'Richard Bachman', '1947-09-27', 'M', 'USA'),
    ('Joanne', 'Rowling', 'J.K Rowling', '1947-09-27', 'F', 'UK');
    
SELECT * FROM autores;

-- ************ MODULO 3: CLASE 7 ************

CREATE TABLE libros(
	libro_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    autor_id INT UNSIGNED NOT NULL,
    titulo VARCHAR(50) NOT NULL,
    descripcion VARCHAR (250),
    paginas INT UNSIGNED,
    fecha_publicacion DATE NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    
	-- 			campo de la tabla		tabla foranea y campo de dicha tabla
    FOREIGN KEY (autor_id) REFERENCES autores(autor_id)
);

INSERT INTO libros(autor_id, titulo, fecha_publicacion) values
	(1, 'Carrie','1974-01-01'),
	(1, 'El misterio de Salmes Lot','1975-01-01'),
	(1, 'El resplandor','1977-01-01'),
	(2, 'Harry Potter y la Piedra Filosofal', '1997-06-30'),
	(2, 'Harry Potter y la Cámara Secreta', '1998-07-2'),
	(2, 'Harry Potter y el Prisionero de Azkaban','1999-07-8'),
	(2, 'Harry Potter y el Cáliz de Fuego','2000-03-20'),
	(2, 'Harry Potter y la Orden del Fénix','2003-06-21'),
	(2, 'Harry Potter y el Misterio del Príncipe','2005-06-16'),
	(2, 'Harry Potter y las Reliquias de la Muerte','2007-07-21');
    
SELECT * FROM libros;

-- No se puede insertar un libro de un autor que no ha sido registrado
INSERT INTO libros(autor_id, titulo, fecha_publicacion) values
	(3, 'Carrie','1974-01-01');
