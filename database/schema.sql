
-- =====================================================
-- BASE DE DATOS: GESTION
-- =====================================================

DROP DATABASE IF EXISTS gestion;

CREATE DATABASE gestion
DEFAULT CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;

USE gestion;


-- =====================================================
-- TABLA: USUARIOS
-- =====================================================

CREATE TABLE usuarios (
    id_usuario INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    rol VARCHAR(30) NOT NULL DEFAULT 'usuario',
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_alta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id_usuario),
    UNIQUE (email)

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


-- =====================================================
-- TABLA: CLIENTES
-- =====================================================

CREATE TABLE clientes (
    id_cliente INT UNSIGNED AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(30) NOT NULL,
    email VARCHAR(150) NULL,
    fecha_alta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_usuario INT UNSIGNED NOT NULL,

    PRIMARY KEY (id_cliente),

    CONSTRAINT fk_clientes_usuarios
        FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario)

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


-- =====================================================
-- TABLA: DIRECCIONES
-- =====================================================

CREATE TABLE direcciones (
    id_direccion INT UNSIGNED AUTO_INCREMENT,
    id_cliente INT UNSIGNED NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    calle VARCHAR(150) NOT NULL,
    altura VARCHAR(10) NOT NULL,
    torre VARCHAR(20) NULL,
    piso VARCHAR(10) NULL,
    departamento VARCHAR(10) NULL,
    localidad VARCHAR(100) NOT NULL,
    provincia VARCHAR(100) NOT NULL,
    codigo_postal VARCHAR(15) NULL,
    referencia VARCHAR(255) NULL,
    principal BOOLEAN NOT NULL DEFAULT FALSE,
    fecha_alta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_usuario INT UNSIGNED NOT NULL,

    PRIMARY KEY (id_direccion),

    CONSTRAINT fk_direcciones_clientes
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),

    CONSTRAINT fk_direcciones_usuarios
        FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario)

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


-- =====================================================
-- TABLA: TRABAJOS
-- =====================================================

CREATE TABLE trabajos (
    id_trabajo INT UNSIGNED AUTO_INCREMENT,
    id_direccion INT UNSIGNED NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descripcion TEXT NULL,
    tipo_trabajo VARCHAR(100) NOT NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'Pendiente de inicio',
    fecha_alta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_inicio DATETIME NULL,
    fecha_finalizacion DATETIME NULL,
    tiene_garantia BOOLEAN NOT NULL DEFAULT FALSE,
    id_usuario INT UNSIGNED NOT NULL,

    PRIMARY KEY (id_trabajo),

    CONSTRAINT fk_trabajos_direcciones
        FOREIGN KEY (id_direccion)
        REFERENCES direcciones(id_direccion),

    CONSTRAINT fk_trabajos_usuarios
        FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario)

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


-- =====================================================
-- TABLA: PRESUPUESTOS
-- =====================================================

CREATE TABLE presupuestos (
    id_presupuesto INT UNSIGNED AUTO_INCREMENT,
    id_trabajo INT UNSIGNED NOT NULL,
    numero_version INT UNSIGNED NOT NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'Pendiente de aceptación',
    fecha_emision DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_vencimiento DATETIME NOT NULL,
    observaciones TEXT NULL,
    total DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    id_usuario INT UNSIGNED NOT NULL,

    PRIMARY KEY (id_presupuesto),

    CONSTRAINT fk_presupuestos_trabajos
        FOREIGN KEY (id_trabajo)
        REFERENCES trabajos(id_trabajo),

    CONSTRAINT fk_presupuestos_usuarios
        FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario),

    CONSTRAINT uq_presupuesto_version
        UNIQUE (id_trabajo, numero_version)

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


-- =====================================================
-- TABLA: PRESUPUESTO_DETALLES
-- =====================================================

CREATE TABLE presupuesto_detalles (
    id_detalle INT UNSIGNED AUTO_INCREMENT,
    id_presupuesto INT UNSIGNED NOT NULL,
    tipo_concepto VARCHAR(30) NOT NULL DEFAULT 'Otro',
    concepto VARCHAR(150) NOT NULL,
    descripcion TEXT NULL,
    cantidad DECIMAL(10,2) NOT NULL DEFAULT 1.00,
    unidad_medida VARCHAR(30) NULL,
    precio_unitario DECIMAL(12,2) NOT NULL,
    subtotal DECIMAL(14,2)
        GENERATED ALWAYS AS (cantidad * precio_unitario) STORED,
    orden INT UNSIGNED NOT NULL DEFAULT 1,

    PRIMARY KEY (id_detalle),

    CONSTRAINT fk_detalles_presupuestos
        FOREIGN KEY (id_presupuesto)
        REFERENCES presupuestos(id_presupuesto)

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;


-- =====================================================
-- FIN DEL ESQUEMA
-- =====================================================
