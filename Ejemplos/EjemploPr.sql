
--Crea una nueva base de datos desde 0 para asi guardar la practica
CREATE DATABASE Practica_2;
GO
--Aca esto sirve para que el ejecutable lea que base de Datos queremos usar 
USE Practica_2;
GO


-- Creación de la tabla Categoria

CREATE TABLE Categoria (
    CodigoCategoria int NOT NULL,                -- Código único de la categoría
    NombreCategoria varchar(50),                  -- Nombre de la categoría
    CONSTRAINT pk_categoria PRIMARY KEY (CodigoCategoria)  -- Clave primaria
);

-- Creación de la tabla Producto

CREATE TABLE Producto (
    CodigoProducto int NOT NULL,                  -- Código único del producto
    NombreProducto varchar(50),                    -- Nombre del producto
    PrecioUnitario decimal(18,2),                 
    CodigoCategoria int,                            
    CONSTRAINT pk_producto PRIMARY KEY (CodigoProducto),  -- Clave primaria
    CONSTRAINT fk_categoria FOREIGN KEY (CodigoCategoria)  -- Clave foránea
        REFERENCES Categoria(CodigoCategoria)
);
