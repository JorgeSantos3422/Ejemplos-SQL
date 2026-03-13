-- Actualiza el precio de TODOS los productos de la tabla 'Producto CategoriaBebidas' a 1.50

UPDATE [Producto CategoriaBebidas] SET PrecioUnitario = 1.50;


-- Actualiza el precio del producto con CodigoProducto = 1 a 1.25

UPDATE [Producto CategoriaBebidas] 
SET PrecioUnitario = 1.25 
WHERE CodigoProducto = 1;


-- Actualiza el precio del producto que cumple dos condiciones: CodigoProducto = 1 Y CodigoCategoria = 1
	
UPDATE [Producto CategoriaBebidas] 
SET PrecioUnitario = 1.75 
WHERE CodigoProducto = 1 AND CodigoCategoria = 1;