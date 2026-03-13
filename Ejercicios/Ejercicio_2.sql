
-- Tabla Alumno

CREATE TABLE Alumno (
    Carnet char(8) NOT NULL,                 -- Carnet del alumno (clave primaria)
    NombreCompleto varchar(50),               -- Nombre completo del alumno
    CONSTRAINT pk_alumno PRIMARY KEY (Carnet)
);


-- Tabla Materia

CREATE TABLE Materia (
    Codigo char(5) NOT NULL,                  -- Código de la materia (clave primaria)
    Nombre varchar(30),                        -- Nombre de la materia (único)
    UV int,                                     -- Unidades valorativas (entre 2 y 5)
    CONSTRAINT pk_materia PRIMARY KEY (Codigo),
    CONSTRAINT u_nombre UNIQUE (Nombre),        -- No pueden haber dos materias con el mismo nombre
    CONSTRAINT ck_uv CHECK (UV >= 2 AND UV <= 5) -- Restricción de rango para UV
);


-- Tabla Inscripcion (clave primaria compuesta)

CREATE TABLE Inscripcion (
    Carnet char(8),                             -- Carnet del alumno
    CodigoMateria char(5),                       -- Código de la materia
    Ciclo char(5),                               -- Ciclo de inscripción
    CONSTRAINT pk_inscripcion PRIMARY KEY (Carnet, CodigoMateria, Ciclo)
    -- Un alumno no puede inscribir la misma materia más de una vez en el mismo ciclo
);


-- Relaciones con claves foráneas y opciones en cascada

ALTER TABLE Inscripcion
ADD CONSTRAINT fk_alumno_ins
FOREIGN KEY (Carnet) REFERENCES Alumno(Carnet)
ON UPDATE CASCADE      -- Si cambia el carnet en Alumno, se actualiza en Inscripcion
ON DELETE CASCADE;     -- Si se elimina un alumno, se eliminan sus inscripciones

ALTER TABLE Inscripcion
ADD CONSTRAINT fk_materia_ins
FOREIGN KEY (CodigoMateria) REFERENCES Materia(Codigo)
ON UPDATE CASCADE      -- Si cambia el código de materia, se actualiza en Inscripcion
ON DELETE CASCADE;     -- Si se elimina una materia, se eliminan sus inscripcionesm  