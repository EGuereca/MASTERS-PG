-- ============================================
-- Script de inicialización del esquema
-- Se ejecuta automáticamente al crear el contenedor
-- ============================================

CREATE DATABASE prueba_master;

-- Otorgar permisos al usuario de replicación
GRANT ALL PRIVILEGES ON DATABASE prueba_master TO replicador;


CREATE TABLE IF NOT EXISTS mensajes (
    id SERIAL PRIMARY KEY,
    origen VARCHAR(50),
    mensaje VARCHAR(100),
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
