
-- Ejemplo 1: Insertar sin especificar columnas
-- (se deben proporcionar valores para todas las columnas NOT NULL en el orden de la tabla)

INSERT INTO Categoria VALUES 
(1, 'Bebidas');


-- Ejemplo 2: Insertar especificando columnas (el orden de los valores puede variar)

INSERT INTO Categoria (CodigoCategoria, NombreCategoria) VALUES 
(2, 'Carnes rojas');
INSERT INTO Categoria (NombreCategoria, CodigoCategoria) VALUES
('Harinas', 3);


-- Ejemplo 3: Insertar múltiples registros en una sola instrucción

INSERT INTO Categoria VALUES 
    (4, 'Vegetales'),
    (5, 'Frutas'),
    (6, 'Mariscos');


-- Ejemplo 4: Insertar productos (con clave foránea a Categoria)

INSERT INTO Producto VALUES 
    (1, 'Soda Coca Cola', 1.25, 1),   
    (2, 'Carne bistec', 3.50, 2),     
    (3, 'Camarones pequeños', 1.15, 6), 
    (4, 'Harina blanca', 0.75, 3),    
    (5, 'Te verde', 1.0, 1),        
    (6, 'Lomo de aguja', 4.50, 2),   
    (7, 'Soda de naranja', 1.25, 1),  
    (8, 'Chiles verdes', 0.25, 4),    
    (9, 'Tomates', 0.2, 4),         
    (10, 'Manzana verde', 0.25, 5);   