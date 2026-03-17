-- ************ MODULO 8: CLASE 1 ************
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
      
-- Buscar substring al principio
SELECT * FROM libros
WHERE titulo LIKE 'Harry potter%';

-- Buscar substring al final
SELECT * FROM libros
WHERE titulo LIKE '%anillo';

-- Buscar substring que no sabemos en donde está
SELECT * FROM libros 
WHERE titulo LIKE '%la%';

-- Libros con titulo de 5 caracteres y la tercer letra sea 'b'
SELECT * FROM libros
WHERE titulo LIKE '__b__';

-- Libros en donde la segunda letra del titulo sea 'a'
SELECT * FROM libros
WHERE titulo LIKE '_a%';

-- Libros en donde la segunda letra del titulo sea 'a' y la quinta sea 'o'
SELECT * FROM libros
WHERE titulo LIKE '_a__o%';

-- ************ MODULO 8: CLASE 2 ************
-- Libros que empiecen con la letra 'H' o 'L'
SELECT autor_id, titulo FROM libros
WHERE titulo LIKE 'H%' OR titulo LIKE 'L%';

SELECT autor_id, titulo FROM libros
WHERE LEFT(titulo, 1) = 'H' OR LEFT(titulo, 1) = 'L';

-- Libros que empiecen con la letra 'H' o 'L' (Expresiones regulares)
SELECT autor_id, titulo FROM libros
WHERE titulo REGEXP '^[HL]';

-- Se pueden agregar más condiciones 
SELECT autor_id, titulo FROM libros
WHERE titulo REGEXP '^[HLAVTZ]';

-- ************ MODULO 8: CLASE 3 ************

-- Ordenamiento ascendente
SELECT titulo FROM libros 
ORDER BY titulo;

-- Ordenamiento descendente
SELECT titulo FROM libros 
ORDER BY titulo DESC;

SELECT libro_id, titulo FROM libros
ORDER BY libro_id DESC;

SELECT libro_id, titulo FROM libros
ORDER BY libro_id AND titulo DESC;

-- ************ MODULO 8: CLASE 4 ************

-- Obtenemos los primeros 10 registros de la tabla
SELECT titulo FROM libros LIMIT 10;

SELECT titulo FROM libros
WHERE autor_id = 2 LIMIT 5;

-- Si se coloca un LIMIT más grande que los registros que se devuelven, solo se devuelven los registros que cumplan la condición
SELECT titulo FROM libros
WHERE autor_id = 2 LIMIT 50;

-- Empieza desde el registro 0 y se recupera 5 registros
SELECT libro_id, titulo FROM libros
LIMIT 0, 5;

-- Empieza desde el registro 10 y recupera 12 registros
SELECT libro_id, titulo FROM libros
LIMIT 10, 12;

-- ************ MODULO 8: CLASE 6 ************

-- Funciones de agregacion

-- Contar
SELECT COUNT(*) AS Total FROM autores;

SELECT COUNT(*) AS Total FROM autores
WHERE seudonimo IS NOT NULL;

SELECT COUNT(seudonimo) AS Total FROM autores;

-- Sumar
DELIMITER //

CREATE FUNCTION obtener_paginas()
RETURNS INT
BEGIN
	SET @paginas = (SELECT (ROUND (RAND() * 100) * 4));
    RETURN @paginas;
END//

CREATE FUNCTION obtener_ventas()
RETURNS INT
BEGIN
	SET @paginas = (SELECT(ROUND (RAND() * 100) * 6));
    RETURN @paginas;
END//

DELIMITER ;

UPDATE libros SET paginas = obtener_paginas();
UPDATE libros SET ventas = obtener_ventas();

SELECT SUM(ventas) FROM libros;

-- MAX, valor máximo de la columna
SELECT MAX(ventas) FROM libros;

-- MIN, valor mínimo de la columna
SELECT MIN(ventas) FROM libros;

-- AVG, promedio
SELECT AVG(ventas) FROM libros;

-- ************ MODULO 8: CLASE 7 ************

-- Que autor vendio más libros
SELECT autor_id, SUM(ventas) FROM libros
GROUP BY autor_id;

-- Que autor vendio más libros, se ordena de forma descendente y se limita a un registro (el más vendido)
SELECT autor_id, SUM(ventas) AS Total FROM libros
GROUP BY autor_id ORDER BY Total DESC LIMIT 1;

-- ************ MODULO 8: CLASE 8 ************

-- Condiciones con funciones de agregacion

-- Autores que hayan superado los 100 ventas
SELECT autor_id, SUM(ventas) AS Total FROM libros
GROUP BY autor_id HAVING SUM(ventas) > 100;

-- Autores que hayan superado los 500 ventas
SELECT autor_id, SUM(ventas) AS Total FROM libros
GROUP BY autor_id HAVING SUM(ventas) > 500;

-- ************ MODULO 8: CLASE 9 ************

-- Operador UNION
CREATE TABLE usuarios(
	usuario_id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(25) NOT NULL,
    apellidos VARCHAR(25),
    username VARCHAR(25) NOT NULL,
    email VARCHAR(50) NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO usuarios(nombre, apellidos, username, email) VALUES
	('Eduardo', 'Garcia', 'eduardogpg', 'eduardo@codigofacilito.com'),
    ('Codi', 'Facilito', 'codigofacilito', 'ayuda@codigofacilito.com');

SELECT CONCAT(nombre, " ", apellido) AS Nombre_completo FROM autores;
SELECT CONCAT(nombre, " ", apellidos) AS Nombre_completo FROM usuario;

-- Podemos unir ambos resultados (debe retornar el mismo numero de columnas)
SELECT CONCAT(nombre, " ", apellido) AS Nombre_completo, "" AS Email, pais_origen FROM autores
UNION
SELECT CONCAT(nombre, " ", apellidos) AS Nombre_completo, email, "" FROM usuarios;

-- ************ MODULO 8: CLASE 10 ************
-- Subconsultas

-- Nombre de todos los autores que hayan superado el promedio
SET @promedio = (SELECT AVG(ventas) FROM libros); -- 320.1818

SELECT autor_id FROM libros
GROUP BY autor_id HAVING SUM(ventas) > @promedio;

-- Aunque lo anterior es correcto, para hacerlo en formato de subconsultas
SELECT autor_id FROM libros
GROUP BY autor_id 
HAVING SUM(ventas) >
	(SELECT AVG(ventas) FROM libros);
    
-- Aunque ya tenemos la subconsulta, falta mostrar el nombre de los autores
SELECT CONCAT(nombre, " ", apellido) AS Nombre FROM autores
WHERE autor_id IN(
	SELECT autor_id FROM libros
	GROUP BY autor_id
    HAVING SUM(ventas) >
		(SELECT AVG(ventas) FROM libros)
);

-- ************ MODULO 8: CLASE 11 ************

-- Existe o no existe
-- Obtener un mensaje predeterminado si un libro se encuentra o no
SELECT IF(
	EXISTS(SELECT libro_id FROM libros WHERE titulo = 'El hobbit'), -- De preferencia la PK
	'Disponible', -- True
    'No disponible' -- False
) AS Mensaje;

-- ************ MODULO 8: CLASE 12 ************

-- ***** Libros *****
-- Obtener todos los libros escritos por autores que cuenten con un seudónimo.
SELECT titulo FROM libros
WHERE autor_id IN (
	SELECT autor_id FROM autores
	WHERE seudonimo IS NOT NULL
);

-- Obtener el título de todos los libros publicados en el año actual cuyos autores poseen un pseudónimo.
SELECT titulo FROM libros
WHERE YEAR(fecha_publicacion) = YEAR(CURDATE()) AND 
	autor_id IN (
	SELECT autor_id FROM autores
	WHERE seudonimo IS NOT NULL
);

-- Obtener todos los libros escritos por autores que cuenten con un seudónimo y que hayan nacido ante de 1965.
SELECT titulo FROM libros
WHERE autor_id IN (
	SELECT autor_id FROM autores
	WHERE seudonimo IS NOT NULL AND
    YEAR(fecha_nacimiento) < 1965
);

-- Colocar el mensaje no disponible a la columna descripción, en todos los libros publicados antes del año 2000.
SET SQL_SAFE_UPDATES = 0; 

UPDATE libros SET descripcion = 'No disponible'
WHERE YEAR(fecha_publicacion) < 2000;

SELECT titulo, descripcion FROM libros;

SET SQL_SAFE_UPDATES = 1; 

-- Obtener la llave primaria de todos los libros cuya descripción sea diferente de no disponible.
SELECT libro_id FROM libros
WHERE descripcion != "No disponible";

-- Obtener el título de los últimos 3 libros escritos por el autor con id 2.
SELECT titulo FROM libros
WHERE autor_id = 2
ORDER BY fecha_publicacion DESC
LIMIT 3;

-- Obtener en un mismo resultado la cantidad de libros escritos por autores con seudónimo y sin seudónimo.
SELECT 'Con seudonimo' AS tipo, COUNT(*) AS Total FROM libros
WHERE autor_id IN (
	SELECT autor_id FROM autores
	WHERE seudonimo IS NOT NULL
)
UNION
SELECT 'Sin seudonimo' AS tipo, COUNT(*) AS Total FROM libros
WHERE autor_id IN (
	SELECT autor_id FROM autores
    WHERE seudonimo IS NULL
);

-- Obtener la cantidad de libros publicados entre enero del año 2000 y enero del año 2005.
SELECT COUNT(*) FROM libros
WHERE fecha_publicacion BETWEEN "2000-01-01" AND "2005-01-31"; 

-- Obtener el título y el número de ventas de los cinco libros más vendidos.
SELECT titulo, ventas FROM libros
ORDER BY ventas DESC
LIMIT 5;

-- Obtener el título y el número de ventas de los cinco libros más vendidos de la última década.
SELECT titulo, ventas FROM libros
WHERE fecha_publicacion >= DATE_SUB(CURDATE(), INTERVAL 10 YEAR)
ORDER BY ventas DESC
LIMIT 5;

-- Obtener la cantidad de libros vendidos por los autores con id 1, 2 y 3.
SELECT autor_id, SUM(ventas) FROM libros
WHERE autor_id IN (1, 2, 3)
GROUP BY autor_id;

-- Obtener el título del libro con más páginas.
SELECT titulo FROM libros
ORDER BY paginas DESC
LIMIT 1; 

-- Obtener todos los libros cuyo título comience con la palabra “La”.
SELECT * FROM libros 
WHERE titulo LIKE 'La %';

-- Obtener todos los libros cuyo título comience con la palabra “La” y termine con la letra “a”.
SELECT * FROM libros
WHERE titutlo LIKE 'La %' AND
titulo LIKE '%a';

-- Establecer el stock en cero a todos los libros publicados antes del año de 1995
ALTER TABLE libros ADD stock INT;
UPDATE libros SET stock = 0 WHERE YEAR(fecha_publicacion) < 1995;

-- Mostrar el mensaje Disponible si el libro con id 1 posee más de 5 ejemplares en stock, en caso contrario mostrar el mensaje No disponible.
SELECT 
    titulo, 
    IF(stock > 5, 'Disponible', 'No disponible') AS Mensaje
FROM libros
WHERE libro_id = 1;

-- Obtener el título los libros ordenador por fecha de publicación del más reciente al más viejo.
SELECT titulo FROM libros
ORDER BY fecha_publicacion DESC;

-- ***** Autores *****
-- Obtener el nombre de los autores cuya fecha de nacimiento sea posterior a 1950
SELECT nombre FROM autores
WHERE YEAR(fecha_nacimiento) > 1950;

-- Obtener la el nombre completo y la edad de todos los autores.
SELECT CONCAT(nombre, " ", apellido) AS Nombre_completo, TIMESTAMPDIFF(YEAR, fecha_nacimiento, CURDATE()) AS Edad FROM autores;

-- Obtener el nombre completo de todos los autores cuyo último libro publicado sea posterior al 2005
SELECT CONCAT(nombre, ' ', apellido) AS Nombre_completo FROM autores
WHERE autor_id IN (
	SELECT autor_id FROM libros
	GROUP BY autor_id
    HAVING YEAR(MAX(fecha_publicacion)) > 2005
);

-- Obtener el id de todos los escritores cuyas ventas en sus libros superen el promedio.
SELECT DISTINCT autor_id FROM libros
WHERE ventas > (
	SELECT AVG(ventas) FROM libros
);

-- Obtener el id de todos los escritores cuyas ventas en sus libros sean mayores a cien mil ejemplares.
SELECT autor_id FROM libros
GROUP BY autor_id
HAVING SUM(ventas) > 100000;

-- ***** Funciones *****
-- Crear una función la cual nos permita saber si un libro es candidato a préstamo o no. 
-- Retornar “Disponible” si el libro posee por lo menos un ejemplar en stock, en caso contrario retornar “No disponible.”
DELIMITER //

CREATE FUNCTION verificar_disponibilidad(id_libro INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE mensaje VARCHAR(20);
    DECLARE cantidad INT;

    -- Obtenemos el stock del libro específico
    SELECT stock INTO cantidad FROM libros 
    WHERE libro_id = id_libro;

    -- Evaluamos la condición
    IF cantidad >= 1 THEN
        SET mensaje = 'Disponible';
    ELSE
        SET mensaje = 'No disponible';
    END IF;

    RETURN mensaje;
END//

DELIMITER ;