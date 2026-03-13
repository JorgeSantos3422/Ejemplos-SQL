
-- Actualizar el nombre del alumno con carnet GH121214

UPDATE Alumno
SET NombreCompleto = 'Gerardo Hernández'
WHERE Carnet = 'GH121214';

-- Actualizar el carnet del mismo alumno (probando ON UPDATE CASCADE)

-- Ver datos antes
SELECT * FROM Alumno;
SELECT * FROM Inscripcion;

UPDATE Alumno
SET Carnet = 'GH111214'
WHERE NombreCompleto = 'Gerardo Hernández';

-- Verificar que también se actualizó en Inscripcion
SELECT * FROM Alumno;
SELECT * FROM Inscripcion;