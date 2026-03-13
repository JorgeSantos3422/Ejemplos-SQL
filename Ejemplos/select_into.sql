
-- Crea una nueva tabla 'Producto CategoriaBebidas' con los productos de la categoría 1
-- La tabla se crea automáticamente con la misma estructura y datos de la consulta

SELECT * INTO [Producto CategoriaBebidas] 
FROM Producto 
WHERE CodigoCategoria = 1;