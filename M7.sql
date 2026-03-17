-- ************ MODULO 7: CLASE 2 ************

DROP DATABASE IF EXISTS libreria_cf;
CREATE DATABASE IF NOT EXISTS libreria_cf;
USE libreria_cf;

CREATE TABLE IF NOT EXISTS autores(
	autor_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(25) NOT NULL,
    apellido VARCHAR(25) NOT NULL,
    seudonimo VARCHAR(50) UNIQUE,
    genero ENUM('M', 'F'),
    fecha_nacimiento DATE NOT NULL,
    pais_origen VARCHAR(40) NOT NULL,
    fecha_creacion DATETIME DEFAULT current_timestamp
);

CREATE TABLE libros(
	libro_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    autor_id INT UNSIGNED NOT NULL,
    titulo VARCHAR(50) NOT NULL,
    descripcion VARCHAR (250) NOT NULL DEFAULT '',
    paginas INT UNSIGNED NOT NULL DEFAULT 0,
    fecha_publicacion DATE NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (autor_id) REFERENCES autores(autor_id) ON DELETE CASCADE
);

INSERT INTO autores(nombre, apellido, seudonimo, fecha_nacimiento, genero, pais_origen) VALUES
	('Stephen Edwin', 'King', 'Richard Bachman', '1947-09-27', 'M', 'USA'),
	('Joanne', 'Rowling', 'J.K Rowling', '1947-09-27', 'F', 'Reino unido'),
	('Daniel', 'Brown',  NULL, '1964-06-22', 'M', 'USA'),
	('John', 'Katzenbach ', NULL,'1950-06-23', 'M', 'USA'),
	('John Ronald', 'Reuel Tolkien', NULL, '1892-01-03', 'M', 'Reino unido'),
	('Miguel', 'de Unamuno', NULL, '1892-01-03', 'M', 'USA'),
	('Arturo', 'Pérez Reverte', NULL, '1951-11-25', 'M', 'España'),
	('George Raymond', 'Richard Martin', NULL, '1948-09-20', 'M', 'USA');

INSERT INTO libros(autor_id, titulo, fecha_publicacion) VALUES 
	(1, 'Carrie','1974-01-01'),
      (1, 'El misterio de Salmes Lot','1975-01-01'),
      (1, 'El resplando','1977-01-01'),
      (1, 'Rabia','1977-01-01'),
      (1, 'El umbral de la noche','1978-01-01'),
      (1, 'La danza de la muerte','1978-01-01'),
      (1, 'La larga marcha','1979-01-01'),
      (1, 'La zona muerta','1979-01-01'),
      (1, 'Ojos de fuego','1980-01-01'),
      (1, 'Cujo','1981-01-01'),
      (1, 'La torre oscura 1 El pistolero','1982-01-01'),
      (1, 'La torre oscura 2 La invocación','1987-01-01'),
      (1, 'Apocalipsis','1990-01-01'),
      (1, 'La torre oscura 3 Las tierras baldías','1991-01-01'),
      (1, 'La torre oscura 4 Bola de cristal','1997-01-01'),
      (1, 'La torre oscura 5 Los de Calla','2003-01-01'),
      (1, 'La torre oscura 6 La torre oscura','2004-01-01'),
      (1, 'La torre oscura 7 Canción de Susannah','2004-01-01'),
      (1, 'La niebla','1981-01-01'),

      (2, 'Harry Potter y la Piedra Filosofal', '1997-06-30'),
      (2, 'Harry Potter y la Cámara Secreta', '1998-07-2'),
      (2, 'Harry Potter y el Prisionero de Azkaban','1999-07-8'),
      (2, 'Harry Potter y el Cáliz de Fuego','2000-03-20'),
      (2, 'Harry Potter y la Orden del Fénix','2003-06-21'),
      (2, 'Harry Potter y el Misterio del Príncipe','2005-06-16'),
      (2, 'Harry Potter y las Reliquias de la Muerte','2007-07-21'),

      (3, 'Origen', '2017-01-01'),
      (3, 'Inferno', '2013-01-01'),
      (3, 'El simbolo perdido', '2009-01-01'),
      (3, 'El código Da Vinci', '2006-01-01'),
      (3, 'La consipiración', '2003-01-01'),

      (4, 'Al calor del verano', '1982-01-01'),
      (4, 'Un asunto pendiente', '1987-01-01'),
      (4, 'Juicio Final', '1992-01-01'),
      (4, 'La sombra', '1995-01-01'),
      (4, 'Juego de ingenios', '1997-01-01'),
      (4, 'El psicoanalista', '2002-01-01'),
      (4, 'La historia del loco', '2004-01-01'),
      (4, 'El hombre equivocado', '2006-01-01'),
      (4, 'El estudiante', '2014-01-01'),

      (5, 'El hobbit','1937-01-01'),
      (5, 'Las dos torres','1954-01-01'),
      (5, 'El señor de los anillos','1954-01-01'),
      (5, 'La comunidad del anillo','1954-01-01'),
      (5, 'El retorno del rey','1955-01-01'),

      (6, 'La niebla','1914-01-01'),

      (7, 'Eva','2017-01-01'),
      (7, 'Falcó','2016-01-01'),
      (7, 'Hombre buenos','2015-01-01'),
      (7, 'Los barcos se pierden en tierra','2011-01-01'),

      (8, 'Juego de tronos','1996-08-01'),
      (8, 'Choque de reyes','1998-11-16'),
      (8, 'Tormenta de espadas','2005-10-17'),
      (8, 'Festin de cuervos','2011-07-12'),
      (8, 'Danza de dragones','2011-07-12');
      
SELECT * FROM autores;

-- Concatenacion
SELECT CONCAT(nombre, " ", apellido) AS Nombre_completo FROM autores;

-- Tamaño
SELECT LENGTH("Hola mundo");

SELECT * FROM autores
WHERE LENGTH(nombre) > 7;
      
-- Mayusculas y minusculas
SELECT UPPER(nombre), LOWER(nombre) FROM autores;

-- Eliminar prefijos y sufijos, como espacios
SELECT TRIM("       cadena con espacios al inicio y al final         ");

-- Obtener substring, retorna los primos N caracteres del string
SELECT LEFT("Esta es una cadena de caracteres", 5) AS substring_izq,
		RIGHT("Esta es una cadena de caracteres", 10) AS substring_der;

-- Obtener libros que inicien con un substring
SELECT * FROM libros 
WHERE LEFT(titulo, 12) = "Harry Potter";

-- Obtener libros que terminen con un substring
SELECT * FROM libros
WHERE RIGHT(titulo, 6) = "anillo";

-- ************ MODULO 7: CLASE 3 ************

-- RAND, obtener un numero (flotante) random
SELECT RAND();

-- RAND, obtener un numero (entero) random
SELECT ROUND(RAND() * 100);

-- Truncar un valor decimal
SELECT TRUNCATE(1.123456789, 3); -- Primeros 3 decimales
SELECT TRUNCATE(1.123456789, 5); -- Primeros 5 decimales

-- Elevar un número a una potencia
SELECT POW(2, 16);

-- ************ MODULO 7: CLASE 4 ************

-- Obtener la fecha y hora actual
SELECT now();

-- Guardando la fecha y hora en una variable
SET @now = NOW();

-- Obteniendo los datos de la variable
SELECT SECOND(@now), MINUTE(@now), HOUR(@now), MONTH(@now), YEAR(@now);

SELECT DAYOFWEEK(@now), DAYOFMONTH(@now), DAYOFYEAR(@now);

-- Se puede obtener solo la fecha
SELECT DATE(@now);

SELECT * FROM libros
WHERE DATE(fecha_creacion) = CURDATE(); -- Obteniendo todos los libros que se agregaron en la fecha actual

SELECT CURDATE();

SELECT @now + INTERVAL 30 DAY; -- La fecha de hoy más 30 días

-- ************ MODULO 7: CLASE 5 ************

-- IF
SELECT IF (10 > 9, "El número es mayor", "El número no es mayor");
SELECT IF (1 > 9, "El número es mayor", "El número no es mayor");

SELECT IF(pagina = 0, "El libro no posee páginas", paginas) FROM libros;

UPDATE libros SET paginas = 10 
WHERE libro_id > 20;

SELECT IF(pagina = 0, "El libro no posee páginas", paginas) FROM libros;

SELECT IFNULL(seudonimo, "El autor no cuenta con un seudonimo") FROM autores;

-- ************ MODULO 7: CLASE 6 ************
-- PROBAR EN CONSOLA 

-- El DELIMITER evita que haya errores por el ;
DELIMITER //

CREATE FUNCTION agregar_dias(fecha DATE, dias INT)
RETURNS DATE
BEGIN
	RETURN fecha + INTERVAL dias DAY;
END//

DELIMITER ;

SET @now = CURDATE();

SELECT agregar_dias(@now, 60);

-- ************ MODULO 7: CLASE 7 ************
-- PROBAR EN CONSOLA 

-- Listas funciones
SELECT ROUTINE_NAME FROM INFORMATION_SCHEMA.ROUTINES 
WHERE ROUTINE_SCHEMA = DATABASE()  AND ROUTINE_TYPE = 'FUNCTION';

DROP FUNCTION agregar_dias;

-- ************ MODULO 7: CLASE 8 ************
-- PROBAR EN CONSOLA 

DELIMITER //

CREATE FUNCTION obtener_paginas()
RETURNS INT
BEGIN
	SET @paginas = (SELECT (ROUND( RAND() * 100) * 4));
    RETURN @paginas;
END//

DELIMITER ;

SET SQL_SAFE_UPDATES = 0; 

UPDATE libros SET paginas = obtener_paginas;

SET SQL_SAFE_UPDATES = 1; 