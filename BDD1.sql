CREATE DATABASE IF NOT EXISTS taller_bdd;
USE taller_bdd;

DROP TABLE IF EXISTS estudiantes;

CREATE TABLE estudiantes (
    id_estudiante INT PRIMARY KEY,
    nombres VARCHAR(50),
    apellidos VARCHAR(50),
    edad INT,
    curso VARCHAR(50),
    fecha_registro VARCHAR(10)
);

INSERT INTO estudiantes VALUES (1, 'Juan', 'Perez', 20, 'Programacion', '2026-01-10');
INSERT INTO estudiantes VALUES (2, 'Maria', 'Lopez', 22, 'Base de Datos', '2026-02-15');
INSERT INTO estudiantes VALUES (3, 'Carlos', 'Mendoza', 17, 'Programacion', '2026-03-20');
INSERT INTO estudiantes VALUES (4, 'Ana', 'Gomez', 25, 'Inteligencia Artificial', '2026-04-05');
INSERT INTO estudiantes VALUES (5, 'Luis', 'Torres', 19, 'Base de Datos', '2026-01-25');
INSERT INTO estudiantes VALUES (6, 'Elena', 'Castillo', 24, 'Programacion', '2026-03-15');
INSERT INTO estudiantes VALUES (7, 'Juan', 'Perez', 20, 'Base de Datos', '2026-05-02');
INSERT INTO estudiantes VALUES (8, 'Sofia', 'Ruiz', 18, 'Desarrollo Web', '2026-04-12');
INSERT INTO estudiantes VALUES (9, 'Diego', 'Herrera', 26, 'Inteligencia Artificial', '2026-02-28');
INSERT INTO estudiantes VALUES (10, 'Laura', 'Castro', 21, 'Programacion', '2026-03-10');
INSERT INTO estudiantes VALUES (11, 'Pedro', 'Sanchez', 23, 'Base de Datos', '2026-01-15');
INSERT INTO estudiantes VALUES (12, 'Maria', 'Lopez', 22, 'Diseño Interfaces', '2026-04-22');
INSERT INTO estudiantes VALUES (13, 'Jorge', 'Diaz', 19, 'Programacion', '2026-05-11');
INSERT INTO estudiantes VALUES (14, 'Lucia', 'Silva', 27, 'Base de Datos', '2026-03-05');
INSERT INTO estudiantes VALUES (15, 'Andres', 'Morales', 18, 'Estructura de Datos', '2026-02-10');

SELECT * FROM estudiantes;
SELECT nombres, curso FROM estudiantes;
SELECT * FROM estudiantes WHERE edad > 18;
SELECT * FROM estudiantes WHERE edad BETWEEN 18 AND 25;
SELECT * FROM estudiantes WHERE curso = 'Base de Datos';
SELECT * FROM estudiantes WHERE fecha_registro > '2026-03-01';
SELECT * FROM estudiantes WHERE fecha_registro BETWEEN '2026-01-01' AND '2026-04-30';

UPDATE estudiantes SET curso = 'Inteligencia Artificial' WHERE id_estudiante = 1;
UPDATE estudiantes SET edad = 21 WHERE id_estudiante = 3;
UPDATE estudiantes SET fecha_registro = '2026-02-20' WHERE id_estudiante = 5;
UPDATE estudiantes SET curso = 'Base de Datos Advanced', edad = 23 WHERE id_estudiante = 11;
UPDATE estudiantes SET fecha_registro = '2026-05-01' WHERE id_estudiante = 15;

DELETE FROM estudiantes WHERE id_estudiante = 14;
DELETE FROM estudiantes WHERE curso = 'Estructura de Datos';
DELETE FROM estudiantes WHERE edad = 26;
DELETE FROM estudiantes WHERE id_estudiante = 9;
DELETE FROM estudiantes WHERE curso = 'Diseño Interfaces';

ALTER TABLE estudiantes ADD COLUMN correo VARCHAR(100);

TRUNCATE TABLE estudiantes;

INSERT INTO estudiantes VALUES (1, 'Juan', 'Perez', 20, 'Programacion', '2026-01-10', 'juan@gmail.com');
INSERT INTO estudiantes VALUES (2, 'Maria', 'Lopez', 22, 'Base de Datos', '2026-02-15', 'maria@gmail.com');
INSERT INTO estudiantes VALUES (3, 'Carlos', 'Mendoza', 21, 'Programacion', '2026-03-20', 'carlos@gmail.com');
INSERT INTO estudiantes VALUES (4, 'Ana', 'Gomez', 25, 'Inteligencia Artificial', '2026-04-05', 'ana@gmail.com');
INSERT INTO estudiantes VALUES (5, 'Luis', 'Torres', 19, 'Base de Datos', '2026-02-20', 'luis@gmail.com');
INSERT INTO estudiantes VALUES (6, 'Elena', 'Castillo', 24, 'Programacion', '2026-03-15', 'elena@gmail.com');
INSERT INTO estudiantes VALUES (7, 'Juan', 'Perez', 20, 'Base de Datos', '2026-05-02', 'juan.perez2@gmail.com');
INSERT INTO estudiantes VALUES (8, 'Sofia', 'Ruiz', 18, 'Desarrollo Web', '2026-04-12', 'sofia@gmail.com');
INSERT INTO estudiantes VALUES (10, 'Laura', 'Castro', 21, 'Programacion', '2026-03-10', 'laura@gmail.com');
INSERT INTO estudiantes VALUES (11, 'Pedro', 'Sanchez', 23, 'Base de Datos Advanced', '2026-01-15', 'pedro@gmail.com');
INSERT INTO estudiantes VALUES (12, 'Maria', 'Lopez', 22, 'Diseño Interfaces', '2026-04-22', 'maria.lopez2@gmail.com');
INSERT INTO estudiantes VALUES (13, 'Jorge', 'Diaz', 19, 'Programacion', '2026-05-11', 'jorge@gmail.com');
INSERT INTO estudiantes VALUES (15, 'Andres', 'Morales', 18, 'Estructura de Datos', '2026-05-01', 'andres@gmail.com');

UPDATE estudiantes SET correo = 'juan.nuevo@gmail.com' WHERE id_estudiante = 1;
SELECT nombres, curso, correo FROM estudiantes;

SELECT * FROM estudiantes WHERE fecha_registro > '2026-02-01';
SELECT * FROM estudiantes WHERE fecha_registro < '2026-05-01';
SELECT * FROM estudiantes WHERE fecha_registro BETWEEN '2026-02-01' AND '2026-04-01';
SELECT * FROM estudiantes WHERE fecha_registro = '2026-03-15';
SELECT * FROM estudiantes WHERE curso = 'Programacion' AND fecha_registro > '2026-01-01';