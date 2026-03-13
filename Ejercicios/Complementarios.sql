-----------------------------------------------------------------------------------------
-- A) Insertar cinco alumnos adicionales

INSERT INTO Alumno VALUES
    ('MC129854', 'Mauricio Campos'),
    ('IP110943', 'Ignacio Pérez'),
    ('MU127895', 'Mikel Urrutia'),
    ('CH132390', 'Carlos Hernández'),
    ('HL139032', 'Herson López')

    SELECT *FROM Alumno
-------------------------------------------------------------------------------------------    
--  B) Insertar múltiples inscripciones

INSERT INTO Inscripcion  VALUES
    ('CD121515', 'AL01', 'C1-14'),
    ('CD121515', 'GE01', 'C1-14'),
    ('CD121515', 'HM02', 'C1-15'),
    ('GM119056', 'IP01', 'C2-14'),
    ('GM119056', 'RD02', 'C2-14'),
    ('HL130334', 'BD01', 'C1-15'),
    ('VN121415', 'BD01', 'C1-15'),
    ('VN121415', 'RD02', 'C1-15'),
    ('MC129854', 'AL01', 'C1-14'),
    ('MC129854', 'GE01', 'C1-14'),
    ('IP110943', 'GE01', 'C1-15'),
    ('IP110943', 'HM02', 'C1-15');

------------------------------------------------------------------------------------------    
-- C) Crea una nueva tabla 'MateriaUV' con las materias que tienen 4 o más unidades valorativas

SELECT * INTO MateriaUV
FROM Materia
WHERE UV >= 4;

-------------------------------------------------------------------------------------------
-- D) Primero creamos la tabla vacía con la misma estructura (sin restricciones)

CREATE TABLE Alumno2012 (
    Carnet char(8) NOT NULL,
    NombreCompleto varchar(50)
);


-- Insertamos los alumnos cuyo carnet contiene "12" (asumiendo que indica año 2012)
    
INSERT INTO Alumno2012
SELECT Carnet, NombreCompleto
FROM Alumno
WHERE Carnet LIKE '2012%';   -- Busca cualquier carnet que tenga "12" en alguna posición


-----------------------------------------------------------------------------------
--E)
-- i) Modificar el apellido del alumno con carnet GM119056 a Márquez

UPDATE Alumno
SET NombreCompleto = 'Gicelda Márquez'
WHERE Carnet = 'GM119056';

-- ii) Cambiar el carnet de Gicelda Márquez a GM119156

UPDATE Alumno
SET Carnet = 'GM119156'
WHERE NombreCompleto = 'Gicelda Márquez';

-- iii) Modificar el ciclo de todas las inscripciones de C1-14 a C2-15

UPDATE Inscripcion
SET Ciclo = 'C2-15'
WHERE Ciclo = 'C1-14';
 
-- iv) Modificar el código de la materia HM02 a HM01 y su nombre a Humanística I

UPDATE Materia
SET Codigo = 'HM01', Nombre = 'Humanística I'
WHERE Codigo = 'HM02';


-- v) Modificar el apellido del alumno con carnet IP110943 a Pereira

UPDATE Alumno
SET NombreCompleto = 'Ignacio Pereira'
WHERE Carnet = 'IP110943';



---------------------------------------------------------------------------------------------

--F)
-- I) Eliminar el alumno con carnet IP110943 (junto con sus inscripciones por cascada)

DELETE FROM Alumno
WHERE Carnet = 'IP110943';

-- II) Eliminar los alumnos cuyo carnet comience con la letra 'M'

DELETE FROM Alumno
WHERE Carnet LIKE 'M%';   -- '%' significa cualquier cadena después de M


-- III) Eliminar la materia "Introducción a la Programación"

DELETE FROM Materia
WHERE Nombre = 'Introduccion a la programacion';


-- IV) Eliminar al alumno Oscar Hernández (si existiera)

DELETE FROM Alumno
WHERE NombreCompleto LIKE '%Oscar Hernández%';   -- Búsqueda flexible por nombre

-- V) Eliminar la inscripción donde el código de materia es RD02 y el ciclo es C1-15

DELETE FROM Inscripcion
WHERE CodigoMateria = 'RD02' AND Ciclo = 'C1-15';