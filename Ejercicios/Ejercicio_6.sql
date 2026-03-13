
-- Eliminar el alumno con carnet GH111214 (se eliminarán también sus inscripciones)

DELETE FROM Alumno
WHERE Carnet = 'GH111214';

-- Verificar que ya no existe en ninguna tabla
SELECT * FROM Alumno;
SELECT * FROM Inscripcion;