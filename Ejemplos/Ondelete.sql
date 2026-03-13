
-- Primero eliminamos la restricción foránea existente

ALTER TABLE Producto DROP CONSTRAINT fk_categoria;


-- Volvemos a crearla pero ahora con las opciones en cascada

ALTER TABLE Producto 
ADD CONSTRAINT fk_categoria 
FOREIGN KEY (CodigoCategoria) 
REFERENCES Categoria(CodigoCategoria) 
ON DELETE CASCADE    -- Si se elimina una categoría, se eliminan sus productos
ON UPDATE CASCADE;   -- Si se actualiza el código de categoría, se actualiza en productos


-- Ejemplo de eliminación en cascada: se elimina la categoría 6 (Mariscos)

DELETE FROM Categoria WHERE CodigoCategoria = 6;

-- Verificación: ya no existe el producto con CodigoCategoria = 6
SELECT * FROM Producto;