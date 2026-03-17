-- 1. CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE IF NOT EXISTS PracticaJOINs;
USE PracticaJOINs;

-- 2. CREACIÓN DE LA TABLA DE DEPARTAMENTOS
CREATE TABLE IF NOT EXISTS Departamentos (
    id_departamento INT PRIMARY KEY,
    nombre_departamento VARCHAR(50) NOT NULL
);

-- 3. CREACIÓN DE LA TABLA DE EMPLEADOS
CREATE TABLE IF NOT EXISTS Empleados (
    id_empleado INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    id_departamento INT,
    salario DECIMAL(10, 2),
    -- La llave foránea apunta a la tabla Departamentos
    FOREIGN KEY (id_departamento) REFERENCES Departamentos(id_departamento)
);

-- 4. INSERCIÓN DE DATOS EN LA TABLA Departamentos
INSERT INTO Departamentos (id_departamento, nombre_departamento) VALUES
(1, 'Ventas'),
(2, 'Recursos Humanos'),
(3, 'Ingeniería'),
(4, 'Marketing');

SET FOREIGN_KEY_CHECKS = 0; -- Desactiva la verificación

-- 5. INSERCIÓN DE DATOS EN LA TABLA Empleados
-- Notar los casos especiales para practicar los JOINs:
-- - Elena (id_departamento 5): No existe en Departamentos.
-- - David (id_departamento NULL): No tiene departamento asignado.
INSERT INTO Empleados (id_empleado, nombre, id_departamento, salario) VALUES
(101, 'Ana', 1, 60000.00),
(102, 'Pedro', 2, 55000.00),
(103, 'Luisa', 1, 65000.00),
(104, 'Carlos', 3, 75000.00),
(105, 'Elena', 5, 50000.00), -- Este ID (5) no coincide con ningún departamento
(106, 'David', NULL, 45000.00), -- Este es NULL
(107, 'Sofía', 3, 78000.00);

SET FOREIGN_KEY_CHECKS = 1; -- Vuelve a activar la verificación

-- ¡Confirmamos la creación y carga!
-- SELECT 'Base de datos, tablas y datos cargados exitosamente.' AS Status;

-- ************ INNER JOIN ************ 
-- retorna solo las filas que tienen valores coincidentes en ambas tablas (donde la condición de la unión es verdadera).

-- Obtener el nombre del empleado y el nombre del departamento al que está asignado
SELECT e.nombre, d.nombre_departamento FROM Empleados e
INNER JOIN
    Departamentos d ON e.id_departamento = d.id_departamento;
    
-- ************ LEFT JOIN ************ 
-- retorna todas las filas de la tabla izquierda (Empleados) y las filas coincidentes de la tabla derecha (Departamentos). 
-- Si no hay coincidencia, retorna NULL para las columnas de la tabla derecha.

-- Obtener el nombre del empleado y el nombre del departamento al que está asignado, incluso si no está asignado a uno
SELECT e.nombre, d.nombre_departamento FROM Empleados e
LEFT JOIN
    Departamentos d ON e.id_departamento = d.id_departamento;
    
-- ************  RIGHT JOIN ************ 
-- retorna todas las filas de la tabla derecha (Departamentos) y las filas coincidentes de la tabla izquierda (Empleados). 
-- Si no hay coincidencia, retorna NULL para las columnas de la tabla izquierda.

-- Obtener el nombre del empleado y el nombre de su departamento, incluyendo a todos los departamentos, incluso si no tienen empleados asignados.
SELECT e.nombre, d.nombre_departamento FROM Empleados e
RIGHT JOIN
    Departamentos d ON e.id_departamento = d.id_departamento;
    
-- CROSS JOIN
-- retorna el producto cartesiano de las dos tablas. Esto significa que cada fila de la primera tabla se combina con cada fila de la segunda tabla.
SELECT
    e.nombre AS nombre_empleado,
    d.nombre_departamento
FROM
    Empleados e
CROSS JOIN
    Departamentos d;