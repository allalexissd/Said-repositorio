-- 1. Eliminar la tabla si ya existe para evitar errores de duplicación
IF OBJECT_ID('Personas', 'U') IS NOT NULL 
    DROP TABLE Personas;

-- 2. Creación de la tabla con tipos de datos estándar
CREATE TABLE Personas (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    edad INT,
    email VARCHAR(100),
    ciudad VARCHAR(50)
);

-- 3. Inserción masiva de los 10 registros
INSERT INTO Personas (nombre, apellido, edad, email, ciudad) VALUES
('Carlos', 'Gomez', 28, 'carlos.gomez@email.com', 'Madrid'),
('Maria', 'Rodriguez', 34, 'maria.rod@email.com', 'Barcelona'),
('Juan', 'Martinez', 22, 'juan.mar@email.com', 'Sevilla'),
('Ana', 'Fernandez', 41, 'ana.fer@email.com', 'Valencia'),
('Luis', 'Lopez', 31, 'luis.lopez@email.com', 'Bilbao'),
('Laura', 'Garcia', 25, 'laura.garcia@email.com', 'Malaga'),
('Diego', 'Perez', 29, 'diego.perez@email.com', 'Zaragoza'),
('Elena', 'Sanchez', 38, 'elena.san@email.com', 'Murcia'),
('Javier', 'Romero', 45, 'javier.rom@email.com', 'Palma'),
('Sofia', 'Alonso', 27, 'sofia.alonso@email.com', 'Alicante');

-- 4. Verificación de los datos introducidos
SELECT * FROM Personas;