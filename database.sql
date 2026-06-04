-- ============================================================
-- BASE DE DATOS: papeleria_db  (versión completa v2)
-- Papelería Online - UPS  Programación y Plataformas Web
-- ============================================================

CREATE DATABASE papeleria_db;

-- ===================== CATÁLOGOS =====================

CREATE TABLE IF NOT EXISTS tb_perfil (
    id_per  SERIAL PRIMARY KEY,
    descripcion_per TEXT NOT NULL
);
INSERT INTO tb_perfil (descripcion_per) VALUES ('ADMINISTRADOR'),('CLIENTE'),('VENDEDOR');

CREATE TABLE IF NOT EXISTS tb_estadocivil (
    id_est  SERIAL PRIMARY KEY,
    descripcion_est TEXT NOT NULL
);
INSERT INTO tb_estadocivil (descripcion_est) VALUES ('Soltero'),('Casado'),('Divorciado'),('Viudo');

-- ===================== USUARIOS =====================

CREATE TABLE IF NOT EXISTS tb_usuario (
    id_us       SERIAL PRIMARY KEY,
    id_per      INTEGER REFERENCES tb_perfil(id_per),
    id_est      INTEGER REFERENCES tb_estadocivil(id_est),
    nombre_us   TEXT,
    cedula_us   TEXT,
    correo_us   TEXT UNIQUE,
    clave_us    TEXT,
    activo_us   BOOLEAN DEFAULT TRUE
);

-- Admin por defecto
INSERT INTO tb_usuario (id_per,id_est,nombre_us,cedula_us,correo_us,clave_us)
VALUES (1,1,'Administrador','0000000000','admin@papeleria.com','admin123');

-- Vendedor de prueba
INSERT INTO tb_usuario (id_per,id_est,nombre_us,cedula_us,correo_us,clave_us)
VALUES (3,1,'Vendedor Demo','1700000001','vendedor@papeleria.com','vend123');

-- Cliente de prueba
INSERT INTO tb_usuario (id_per,id_est,nombre_us,cedula_us,correo_us,clave_us)
VALUES (2,1,'Cliente Demo','1700000002','cliente@papeleria.com','cli123');

-- ===================== PRODUCTOS =====================

CREATE TABLE IF NOT EXISTS tb_categoria (
    id_cat  SERIAL PRIMARY KEY,
    nombre_cat TEXT NOT NULL
);
INSERT INTO tb_categoria (nombre_cat)
VALUES ('Escritura'),('Cuadernos'),('Geometría'),('Arte'),('Mochilas'),('Impresión'),('Oficina');

CREATE TABLE IF NOT EXISTS tb_producto (
    id_pro      SERIAL PRIMARY KEY,
    id_cat      INTEGER REFERENCES tb_categoria(id_cat),
    nombre_pro  TEXT NOT NULL,
    precio_pro  NUMERIC(10,2) NOT NULL,
    stock_pro   INTEGER DEFAULT 0,
    descuento_pro NUMERIC(5,2) DEFAULT 0,  -- porcentaje 0-100
    sketchfab_id TEXT,                      -- ID del modelo 3D
    activo_pro  BOOLEAN DEFAULT TRUE
);

INSERT INTO tb_producto (id_cat,nombre_pro,precio_pro,stock_pro,sketchfab_id) VALUES
(1,'Lápiz HB Mirado',       1.50, 200, 'd9caf2b0618f4c82aaef0ef35c40dc5e'),
(2,'Cuaderno 100 Hojas',    2.80, 150, '3fb94b8f5adf4e2cba4dfdf0eb32c5d0'),
(1,'Esfero BIC Azul',       0.75, 300, 'f62c498e51c44a7db7cb4ae19d573fcb'),
(7,'Tijera Escolar',        1.90,  80, 'b3a86e4b93e646f49f9f2c85f01e59f1'),
(3,'Regla 30 cm',           0.90, 120, 'a4fa1e29b50e4dfcb7e65b7e7d8ea9f5'),
(5,'Mochila Escolar',      18.00,  40, '02a8cf7f0c894abab4b7f10b89e41d11'),
(4,'Crayones x24',          5.00,  90, 'eba41346e88b414ea3e6afd43d826ceb'),
(6,'Papel A4 x500',         6.50,  60, '5c5d30a6a3d44dbc967e2e1e5a0f1234'),
(4,'Colores Faber x12',     4.20, 110, 'e2a0dc2f24c44b7c94b9b5d7f2e3c456'),
(7,'Grapadora Estándar',    3.80,  55, 'd9caf2b0618f4c82aaef0ef35c40dc5e'),
(2,'Agenda 2026',           4.50,  70, '3fb94b8f5adf4e2cba4dfdf0eb32c5d0'),
(1,'Borrador Pelikan',      0.50, 250, 'f62c498e51c44a7db7cb4ae19d573fcb');

-- ===================== CARRITO =====================

CREATE TABLE IF NOT EXISTS tb_carrito (
    id_car      SERIAL PRIMARY KEY,
    id_us       INTEGER REFERENCES tb_usuario(id_us),
    id_pro      INTEGER REFERENCES tb_producto(id_pro),
    cantidad    INTEGER DEFAULT 1,
    fecha_car   TIMESTAMP DEFAULT NOW()
);

-- ===================== PEDIDOS =====================

CREATE TABLE IF NOT EXISTS tb_pedido (
    id_ped      SERIAL PRIMARY KEY,
    id_us       INTEGER REFERENCES tb_usuario(id_us),
    total_ped   NUMERIC(10,2),
    fecha_ped   TIMESTAMP DEFAULT NOW(),
    estado_ped  TEXT DEFAULT 'PENDIENTE'   -- PENDIENTE / ENTREGADO / CANCELADO
);

CREATE TABLE IF NOT EXISTS tb_detalle_pedido (
    id_det      SERIAL PRIMARY KEY,
    id_ped      INTEGER REFERENCES tb_pedido(id_ped),
    id_pro      INTEGER REFERENCES tb_producto(id_pro),
    cantidad    INTEGER,
    precio_unit NUMERIC(10,2),
    descuento   NUMERIC(5,2) DEFAULT 0
);

-- ===================== VISTAS ÚTILES =====================

CREATE OR REPLACE VIEW v_pedidos_detalle AS
SELECT p.id_ped, u.nombre_us, u.correo_us,
       pr.nombre_pro, d.cantidad, d.precio_unit, d.descuento,
       (d.cantidad * d.precio_unit * (1 - d.descuento/100)) AS subtotal,
       p.total_ped, p.fecha_ped, p.estado_ped
FROM tb_pedido p
JOIN tb_usuario u   ON p.id_us  = u.id_us
JOIN tb_detalle_pedido d ON d.id_ped = p.id_ped
JOIN tb_producto pr ON d.id_pro = pr.id_pro;
