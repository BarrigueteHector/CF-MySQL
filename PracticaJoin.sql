-- Cambiamos a una nueva base de datos para este ejercicio.
CREATE DATABASE IF NOT EXISTS PracticaJOIN;
USE PracticaJOIN;

-- TABLA 1: Localidades (Localización geográfica)
CREATE TABLE IF NOT EXISTS Localidades (
    id_localidad INT PRIMARY KEY,
    ciudad VARCHAR(50) NOT NULL,
    pais VARCHAR(50) NOT NULL
);

-- TABLA 2: Empleados (Recursos humanos)
CREATE TABLE IF NOT EXISTS Empleados (
    id_empleado INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    cargo VARCHAR(50),
    id_localidad INT,
    salario DECIMAL(10, 2),
    FOREIGN KEY (id_localidad) REFERENCES Localidades(id_localidad)
);

-- TABLA 3: Proyectos (Trabajos en curso)
CREATE TABLE IF NOT EXISTS Proyectos (
    id_proyecto INT PRIMARY KEY,
    nombre_proyecto VARCHAR(50) NOT NULL,
    fecha_inicio DATE
);

-- TABLA 4: Asignaciones (Tabla de unión, muchos a muchos)
CREATE TABLE IF NOT EXISTS Asignaciones (
    id_asignacion INT PRIMARY KEY AUTO_INCREMENT,
    id_empleado INT,
    id_proyecto INT,
    horas_trabajadas INT,
    FOREIGN KEY (id_empleado) REFERENCES Empleados(id_empleado),
    FOREIGN KEY (id_proyecto) REFERENCES Proyectos(id_proyecto)
);

SET FOREIGN_KEY_CHECKS = 0; -- Desactiva la verificación

-- A. DATOS DE LOCALIDADES
INSERT INTO Localidades (id_localidad, ciudad, pais) VALUES
(10, 'Madrid', 'España'),
(20, 'Bogotá', 'Colombia'),
(30, 'México', 'México');

-- B. DATOS DE EMPLEADOS
-- Nota: 'Martín' (ID 4) tiene id_localidad 40, que NO EXISTE.
-- Nota: 'Lucía' (ID 5) tiene id_localidad NULL.
INSERT INTO Empleados (id_empleado, nombre, cargo, id_localidad, salario) VALUES
(1, 'Javier', 'Analista', 10, 55000.00),
(2, 'Paula', 'Desarrollador Senior', 20, 80000.00),
(3, 'Ricardo', 'Gerente', 10, 95000.00),
(4, 'Martín', 'Diseñador', 40, 60000.00),
(5, 'Lucía', 'Becaria', NULL, 30000.00);

-- C. DATOS DE PROYECTOS
-- Nota: 'Proyecto Gamma' (ID 3) no tiene asignaciones.
INSERT INTO Proyectos (id_proyecto, nombre_proyecto, fecha_inicio) VALUES
(1, 'Proyecto Alfa', '2025-01-15'),
(2, 'Proyecto Beta', '2024-11-01'),
(3, 'Proyecto Gamma', '2025-05-20');

-- D. DATOS DE ASIGNACIONES (Conexión Empleado-Proyecto)
INSERT INTO Asignaciones (id_empleado, id_proyecto, horas_trabajadas) VALUES
-- Javier está en Alfa y Beta
(1, 1, 120),
(1, 2, 80),
-- Paula está en Alfa
(2, 1, 150),
-- Ricardo no tiene asignaciones, pero existe.
-- Martín está en Beta
(4, 2, 200);

SET FOREIGN_KEY_CHECKS = 1; -- Activa la verificación

SELECT * FROM Localidades;
SELECT * FROM Empleados;
SELECT * FROM Proyectos;
SELECT * FROM Asignaciones;

-- ******************************************************************************

-- Desafío: Utilizando INNER JOIN, combina las tres tablas (Empleados, Asignaciones y Proyectos) para mostrar el nombre del empleado, 
-- el nombre del proyecto y las horas trabajadas.

SELECT e.nombre, p.nombre_proyecto, a.horas_trabajadas FROM Empleados e
INNER JOIN
	Asignaciones a ON e.id_empleado = a.id_empleado
INNER JOIN
    Proyectos p ON a.id_proyecto = p.id_proyecto;

-- ******************************************************************************

-- Desafío 2: Muestra el nombre de todos los empleados (incluyendo Ricardo y Lucía) y el nombre del proyecto en el que están asignados. 
-- Si no tienen asignaciones, debe aparecer NULL en la columna del proyecto.

SELECT e.nombre, p.nombre_proyecto FROM Empleados e
LEFT JOIN
	Asignaciones a ON e.id_empleado = a.id_empleado
LEFT JOIN
	Proyectos p ON a.id_proyecto = p.id_proyecto;
    
-- ******************************************************************************

-- Desafío 3: Muestra el nombre de todos los proyectos (incluyendo 'Proyecto Gamma', que no tiene empleados) y el nombre del empleado que está asignado.
-- Si el proyecto no tiene empleados, el nombre del empleado debe aparecer como NULL.

SELECT p.nombre_proyecto, e.nombre FROM Empleados e
RIGHT JOIN
	Asignaciones a ON a.id_empleado = e.id_empleado
RIGHT JOIN
	Proyectos p ON a.id_proyecto = p.id_proyecto;

-- ******************************************************************************

-- Desafío 4: Utiliza un LEFT JOIN entre Empleados y Localidades para encontrar el nombre y cargo de todos los empleados que NO tienen una localidad válida asignada.

SELECT e.nombre, e.cargo FROM Empleados e
LEFT JOIN
	Localidades l ON e.id_localidad = l.id_localidad
WHERE l.id_localidad IS NULL;