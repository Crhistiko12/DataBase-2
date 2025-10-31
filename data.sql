-- Datos de prueba para la base de datos triggers
\c triggers

-- Insertar datos de prueba para verificar los triggers
INSERT INTO usuarios (ci, nombre, fecha_nacimiento, email, password) VALUES
('1234567', 'juan perez', '1990-05-15', 'juan@email.com', 'MIcontrasena123'),
('7654321', 'MARIA GARCIA', '1985-10-20', 'maria@email.com', 'OTRApassword456'),
('8912345', 'carlos lopez', '1995-03-08', 'carlos@email.com', 'Password789'),
('1122334', 'ANA MARIA', '2000-12-25', 'ana@email.com', 'AnaPassword123'),
('4455667', 'luis fernandez', '1988-07-30', 'luis@email.com', 'LuisPass789');

-- Verificar que los triggers funcionaron correctamente
-- Los nombres deberían estar formateados, passwords en minúsculas y edades calculadas