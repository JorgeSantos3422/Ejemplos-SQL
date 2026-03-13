
-- Primero se crea la tabla destino 'Producto CategoriaVegetales' con su estructura

CREATE TABLE [Producto CategoriaVegetales] (
    CodigoProducto int NOT NULL,
    NombreProducto varchar(50),
    PrecioUnitario decimal(18,2),
    CodigoCategoria int,
    CONSTRAINT pk_producto1 PRIMARY KEY (CodigoProducto),
    CONSTRAINT fk_categoria1 FOREIGN KEY (CodigoCategoria)
        REFERENCES Categoria(CodigoCategoria)
);

-- Luego se insertan en ella los productos de la categoría 4 (Vegetales)

INSERT INTO [Producto CategoriaVegetales]
SELECT CodigoProducto, NombreProducto, PrecioUnitario, CodigoCategoria
FROM Producto
WHERE CodigoCategoria = 4;