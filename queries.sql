-- Consultas de prueba para verificar el funcionamiento de los triggers
\c triggers

-- =============================================
-- CONSULTAS DE VERIFICACIÓN
-- =============================================

-- 1. Ver todos los usuarios con sus datos formateados
SELECT 
    ci,
    nombre,
    edad,
    fecha_nacimiento,
    email,
    password,
    fecha_creacion,
    fecha_actualizacion
FROM usuarios 
ORDER BY fecha_creacion;

-- 2. Verificar que los nombres están formateados correctamente
SELECT ci, nombre FROM usuarios;

-- 3. Verificar que los passwords están en minúsculas
SELECT ci, password FROM usuarios;

-- 4. Verificar que las edades se calcularon correctamente
SELECT 
    nombre,
    edad,
    fecha_nacimiento,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, fecha_nacimiento)) as edad_calculada
FROM usuarios;

-- 5. Probar actualizaciones para verificar triggers
UPDATE usuarios 
SET nombre = 'pedro gonzalez', password = 'NUEVOpassword123' 
WHERE ci = '1234567';

-- 6. Ver cambios después de actualización
SELECT ci, nombre, password, fecha_actualizacion 
FROM usuarios 
WHERE ci = '1234567';

-- 7. Probar validación de CI único (debería fallar)
-- INSERT INTO usuarios (ci, nombre, email, password) 
-- VALUES ('1234567', 'usuario duplicado', 'duplicado@email.com', 'password');

-- 8. Probar validación de email único (debería fallar)
-- INSERT INTO usuarios (ci, nombre, email, password) 
-- VALUES ('9999999', 'usuario nuevo', 'juan@email.com', 'password');

-- 9. Insertar nuevo usuario para ver triggers en acción
INSERT INTO usuarios (ci, nombre, fecha_nacimiento, email, password) 
VALUES ('9876543', 'SOFIA rodriguez', '1992-08-14', 'sofia@email.com', 'SofiaPassword456');

-- 10. Ver el nuevo usuario insertado
SELECT ci, nombre, edad, fecha_nacimiento, password 
FROM usuarios 
WHERE ci = '9876543';

-- 11. Consulta para ver el funcionamiento de todos los triggers
SELECT 
    'Nombres formateados' as prueba,
    COUNT(*) as correctos
FROM usuarios 
WHERE nombre ~ '^[A-Z][a-z]+(\s[A-Z][a-z]+)*$'

UNION ALL

SELECT 
    'Passwords en minúsculas' as prueba,
    COUNT(*) as correctos
FROM usuarios 
WHERE password = LOWER(password)

UNION ALL

SELECT 
    'Edades calculadas' as prueba,
    COUNT(*) as correctos
FROM usuarios 
WHERE edad = EXTRACT(YEAR FROM AGE(CURRENT_DATE, fecha_nacimiento));