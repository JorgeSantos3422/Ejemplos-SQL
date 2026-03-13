
-- Insertar datos en la tabla Alumno

INSERT INTO Alumno VALUES
    ('CD121515', 'Cesar Deras'),
    ('GH121214', 'Gerardo Hierro'),
    ('GM119056', 'Gicelda Martinez'),
    ('HL130334', 'Helen Lara'),
    ('VN121415', 'Veronica Nuñez');


-- Insertar datos en la tabla Materia

INSERT INTO Materia VALUES
    ('BD01', 'Base de datos I', 4),
    ('IP01', 'Introduccion a la programacion', 4),
    ('AL01', 'Algebra Lineal', 3),
    ('RD02', 'Redes de area amplia', 5),
    ('GE01', 'Gestion Empresarial', 2),
    ('HM02', 'Humanistica II', 3);

-- Insertar datos en la tabla Inscripcion (variando el orden de campos)

INSERT INTO Inscripcion (Carnet, CodigoMateria, Ciclo) VALUES ('GH121214', 'BD01', 'C1-15');
INSERT INTO Inscripcion (CodigoMateria, Carnet, Ciclo) VALUES ('GE01', 'GH121214', 'C1-15');
INSERT INTO Inscripcion (Ciclo, Carnet, CodigoMateria) VALUES ('C1-15', 'GH121214', 'HM02');