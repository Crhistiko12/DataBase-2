-- Base de datos: triggers
-- Tabla de usuarios con validaciones automáticas

CREATE DATABASE triggers-1;

\c triggers

-- Crear la tabla usuarios
CREATE TABLE usuarios (
    ci VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    edad INTEGER,
    fecha_nacimiento DATE,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =============================================
-- FUNCIONES PARA TRIGGERS
-- =============================================

-- Función para convertir password a minúsculas
CREATE OR REPLACE FUNCTION convertir_password_minusculas()
RETURNS TRIGGER AS $$
BEGIN
    NEW.password = LOWER(NEW.password);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Función para calcular edad desde fecha_nacimiento
CREATE OR REPLACE FUNCTION calcular_edad_desde_nacimiento()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.fecha_nacimiento IS NOT NULL THEN
        NEW.edad = EXTRACT(YEAR FROM AGE(CURRENT_DATE, NEW.fecha_nacimiento));
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Función para formatear nombre (Primera letra mayúscula)
CREATE OR REPLACE FUNCTION formatear_nombre_mayusculas()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.nombre IS NOT NULL THEN
        NEW.nombre = INITCAP(LOWER(TRIM(NEW.nombre)));
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Función para actualizar timestamp
CREATE OR REPLACE FUNCTION actualizar_timestamp()
RETURNS TRIGGER AS $$
BEGIN
    NEW.fecha_actualizacion = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- =============================================
-- TRIGGERS
-- =============================================

-- Trigger para password en minúsculas
CREATE TRIGGER trigger_password_minusculas
    BEFORE INSERT OR UPDATE ON usuarios
    FOR EACH ROW
    EXECUTE FUNCTION convertir_password_minusculas();

-- Trigger para edad automática
CREATE TRIGGER trigger_edad_automatica
    BEFORE INSERT OR UPDATE ON usuarios
    FOR EACH ROW
    EXECUTE FUNCTION calcular_edad_desde_nacimiento();

-- Trigger para formatear nombre
CREATE TRIGGER trigger_formatear_nombre
    BEFORE INSERT OR UPDATE ON usuarios
    FOR EACH ROW
    EXECUTE FUNCTION formatear_nombre_mayusculas();

-- Trigger para actualizar timestamp
CREATE TRIGGER trigger_actualizar_timestamp
    BEFORE UPDATE ON usuarios
    FOR EACH ROW
    EXECUTE FUNCTION actualizar_timestamp();