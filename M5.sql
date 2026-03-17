DROP DATABASE IF EXISTS libreria_cf;
CREATE DATABASE IF NOT EXISTS libreria_cf;
USE libreria_Cf;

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
    descripcion VARCHAR (250),
    paginas INT UNSIGNED,
    fecha_publicacion DATE NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (autor_id) REFERENCES autores(autor_id)
);

INSERT INTO autores(nombre, apellido, seudonimo, fecha_nacimiento, genero, pais_origen) VALUES
	('Stephen Edwin', 'King', 'Richard Bachman', '1947-09-27', 'M', 'USA'),
    ('Joanne', 'Rowling', 'J.K Rowling', '1947-09-27', 'F', 'UK');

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

ALTER TABLE libros ADD ventas INT UNSIGNED NOT NULL;

DESC libros; 

SELECT * FROM libros;

ALTER TABLE libros ADD stock INT UNSIGNED NOT NULL DEFAULT 10;

DESC libros;

SELECT * FROM libros;

ALTER TABLE libros DROP COLUMN stock;

DESC libros;

CREATE TABLE ejemplo(
	numero INT
);

ALTER TABLE ejemplo RENAME tablaEjemplo;

ALTER TABLE tablaEjemplo ADD texto VARCHAR(50);

ALTER TABLE tablaEjemplo ADD columna3 VARCHAR(50) NOT NULL DEFAULT '';

ALTER TABLE tablaEjemplo ADD columna4 INT UNSIGNED UNIQUE;

ALTER TABLE tablaEjemplo MODIFY numero VARCHAR(3);

ALTER TABLE tablaEjemplo ADD id INT UNSIGNED NOT NULL AUTO_INCREMENT, ADD PRIMARY KEY (id);

ALTER TABLE tablaEjemplo ADD FOREIGN KEY (columna4) REFERENCES libros(libro_id);

SHOW CREATE TABLE tablaEjemplo; -- Se busca el nombre del constraint
ALTER TABLE tablaEjemplo DROP FOREIGN KEY tablaejemplo_ibfk_1;

-- Le damos un nombre al constraint cuando se crea para evitar buscarlo
ALTER TABLE tablaEjemplo ADD CONSTRAINT fk_ejemplo_libros FOREIGN KEY (columna4) REFERENCES libros(libro_id);
ALTER TABLE tablaEjemplo DROP FOREIGN KEY fk_ejemplo_libros;