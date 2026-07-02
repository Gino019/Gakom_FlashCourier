-- ================================================================
-- SCRIPT MYSQL - FLASH COURIER
-- Proyecto analizado: Spring Boot + JPA + MySQL
-- Base de datos configurada en application.yml: flash_courier_db
--
-- Este script crea la base de datos, crea las tablas compatibles
-- con las entidades JPA del proyecto y carga datos simulados a medida.
--
-- Datos clave para probar rastreo en la app:
-- URL local: http://localhost:8080/rastreo
-- Guia: FLASH-12345
-- Email: test@mail.com
-- ================================================================

SET NAMES utf8mb4;
SET time_zone = '+00:00';
SET FOREIGN_KEY_CHECKS = 0;

CREATE DATABASE IF NOT EXISTS flash_courier_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE flash_courier_db;

-- Limpieza para poder ejecutar el script varias veces sin duplicados
DROP TABLE IF EXISTS estados_envio;
DROP TABLE IF EXISTS envios;
DROP TABLE IF EXISTS vehiculos;
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS sucursales;

SET FOREIGN_KEY_CHECKS = 1;

-- ================================================================
-- 1. TABLAS PRINCIPALES
-- ================================================================

CREATE TABLE clientes (
  id BIGINT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL,
  telefono VARCHAR(255) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uk_clientes_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE sucursales (
  id BIGINT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(255) NOT NULL,
  ciudad VARCHAR(255) NOT NULL,
  direccion VARCHAR(255) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE usuarios (
  id BIGINT NOT NULL AUTO_INCREMENT,
  username VARCHAR(50) NOT NULL,
  password VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL,
  rol VARCHAR(255) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uk_usuarios_username (username),
  CONSTRAINT chk_usuarios_rol CHECK (rol IN ('ADMIN', 'OPERADOR', 'CLIENTE'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE vehiculos (
  id BIGINT NOT NULL AUTO_INCREMENT,
  placa VARCHAR(255) NOT NULL,
  modelo VARCHAR(255) NOT NULL,
  tipo VARCHAR(255) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uk_vehiculos_placa (placa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE envios (
  id BIGINT NOT NULL AUTO_INCREMENT,
  numero_guia VARCHAR(255) NOT NULL,
  peso DOUBLE NOT NULL,
  dimensiones VARCHAR(255) NOT NULL,
  tipo_paquete VARCHAR(255) NOT NULL,
  costo_envio DOUBLE NOT NULL,
  fecha_registro DATETIME(6) NOT NULL,
  cliente_id BIGINT NOT NULL,
  sucursal_origen_id BIGINT NOT NULL,
  sucursal_destino_id BIGINT NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uk_envios_numero_guia (numero_guia),
  KEY idx_envios_cliente_id (cliente_id),
  KEY idx_envios_sucursal_origen_id (sucursal_origen_id),
  KEY idx_envios_sucursal_destino_id (sucursal_destino_id),
  CONSTRAINT fk_envios_clientes
    FOREIGN KEY (cliente_id) REFERENCES clientes (id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_envios_sucursal_origen
    FOREIGN KEY (sucursal_origen_id) REFERENCES sucursales (id)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_envios_sucursal_destino
    FOREIGN KEY (sucursal_destino_id) REFERENCES sucursales (id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE estados_envio (
  id BIGINT NOT NULL AUTO_INCREMENT,
  estado VARCHAR(255) NOT NULL,
  fecha DATETIME(6) NOT NULL,
  descripcion VARCHAR(255) DEFAULT NULL,
  envio_id BIGINT NOT NULL,
  sucursal_id BIGINT DEFAULT NULL,
  PRIMARY KEY (id),
  KEY idx_estados_envio_envio_id (envio_id),
  KEY idx_estados_envio_sucursal_id (sucursal_id),
  KEY idx_estados_envio_fecha (fecha),
  CONSTRAINT chk_estados_envio_estado CHECK (estado IN ('REGISTRADO', 'EN_TRANSITO', 'EN_OFICINA_DESTINO', 'ENTREGADO')),
  CONSTRAINT fk_estados_envio_envios
    FOREIGN KEY (envio_id) REFERENCES envios (id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_estados_envio_sucursales
    FOREIGN KEY (sucursal_id) REFERENCES sucursales (id)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ================================================================
-- 2. DATOS BASE
-- ================================================================

INSERT INTO sucursales (id, nombre, ciudad, direccion) VALUES
(1,  'Sucursal Central Lima',       'Lima',       'Av. Javier Prado Este 4200, San Borja'),
(2,  'Sucursal Tacna Centro',       'Tacna',      'Av. Bolognesi 850, Cercado de Tacna'),
(3,  'Sucursal Arequipa Cercado',   'Arequipa',   'Calle Mercaderes 318, Cercado'),
(4,  'Sucursal Trujillo',           'Trujillo',   'Jr. Pizarro 830, Centro de Trujillo'),
(5,  'Sucursal Cusco Wanchaq',      'Cusco',      'Av. La Cultura 1204, Wanchaq'),
(6,  'Sucursal Piura Centro',       'Piura',      'Av. Grau 902, Piura'),
(7,  'Sucursal Chiclayo',           'Chiclayo',   'Av. Balta 650, Chiclayo'),
(8,  'Sucursal Ica',                'Ica',        'Av. San Martin 455, Ica'),
(9,  'Sucursal Huancayo',           'Huancayo',   'Jr. Real 1020, Huancayo'),
(10, 'Sucursal Puno',               'Puno',       'Jr. Lima 410, Puno');

INSERT INTO clientes (id, nombre, email, telefono) VALUES
(1,  'Juan Garcia Lopez',       'test@mail.com',              '+51 987 654 321'),
(2,  'Mariana Torres Salas',    'mariana.torres@mail.com',    '+51 955 120 487'),
(3,  'Luis Alberto Ramos',      'luis.ramos@mail.com',        '+51 944 778 215'),
(4,  'Camila Fernandez Rojas',  'camila.fernandez@mail.com',  '+51 963 441 902'),
(5,  'Diego Quispe Mamani',     'diego.quispe@mail.com',      '+51 976 500 118'),
(6,  'Valeria Medina Castro',   'valeria.medina@mail.com',    '+51 922 610 305'),
(7,  'Jorge Salazar Ponce',     'jorge.salazar@mail.com',     '+51 999 802 145'),
(8,  'Andrea Castillo Vega',    'andrea.castillo@mail.com',   '+51 931 778 634'),
(9,  'Renato Flores Chino',     'renato.flores@mail.com',     '+51 966 234 901'),
(10, 'Lucia Benavides Soto',    'lucia.benavides@mail.com',   '+51 988 341 670'),
(11, 'Empresa Soluciones Andinas SAC', 'contacto@solucionesandinas.pe', '+51 1 480 7711'),
(12, 'Comercial Sur Express EIRL',     'logistica@comercialsur.pe',    '+51 52 241 888'),
(13, 'Tecnologia Global Peru SAC',     'ventas@tecnologiaglobal.pe',   '+51 1 711 9200'),
(14, 'Distribuidora Norte Peru SAC',   'operaciones@dnorte.pe',        '+51 74 224 310'),
(15, 'Biofarma del Pacifico SAC',      'almacen@biofarmapacifico.pe',  '+51 1 612 4500');

-- Nota: estos usuarios quedan como datos referenciales del sistema.
-- El login actual del proyecto sigue usando admin/admin123 desde application.yml.
INSERT INTO usuarios (id, username, password, email, rol) VALUES
(1, 'admin',       '$2a$10$flashcourieradminsimulado000000000000000000000000000000000', 'admin@flashcourier.pe',       'ADMIN'),
(2, 'operador01',  '$2a$10$flashcourieroperador0100000000000000000000000000000000000', 'operador01@flashcourier.pe',  'OPERADOR'),
(3, 'operador02',  '$2a$10$flashcourieroperador0200000000000000000000000000000000000', 'operador02@flashcourier.pe',  'OPERADOR'),
(4, 'clienteweb',  '$2a$10$flashcourierclienteweb00000000000000000000000000000000000', 'clienteweb@flashcourier.pe',  'CLIENTE');

INSERT INTO vehiculos (id, placa, modelo, tipo) VALUES
(1, 'ABC-123', 'Hyundai H100',         'Camioneta de reparto'),
(2, 'FLC-201', 'Toyota Hiace',         'Van interprovincial'),
(3, 'FLC-302', 'Mercedes-Benz Sprinter','Furgoneta de carga'),
(4, 'FLC-410', 'Isuzu NPR',            'Camion mediano'),
(5, 'FLC-520', 'Honda CB190R',         'Moto courier'),
(6, 'FLC-630', 'Kia K2700',            'Camioneta urbana');

-- ================================================================
-- 3. ENVIOS SIMULADOS A MEDIDA
-- ================================================================

INSERT INTO envios
(id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES
(1,  'FLASH-12345', 3.50,  '30x25x20 cm',  'Caja de carton',        45.90,  '2026-06-09 08:00:00.000000', 1,  1, 4),
(2,  'FLASH-10002', 1.20,  '20x15x10 cm',  'Documento',             18.50,  '2026-06-18 09:30:00.000000', 2,  2, 1),
(3,  'FLASH-10003', 5.80,  '45x35x30 cm',  'Caja fragil',           72.00,  '2026-06-18 10:15:00.000000', 3,  1, 3),
(4,  'FLASH-10004', 0.80,  '25x18x2 cm',   'Sobre manila',          15.00,  '2026-06-19 11:20:00.000000', 4,  3, 2),
(5,  'FLASH-10005', 8.40,  '60x40x35 cm',  'Electrodomestico',     105.90,  '2026-06-20 08:45:00.000000', 5,  4, 5),
(6,  'FLASH-10006', 2.10,  '28x20x12 cm',  'Caja pequena',          32.50,  '2026-06-20 14:10:00.000000', 6,  5, 1),
(7,  'FLASH-10007', 12.00, '70x50x45 cm',  'Mercaderia comercial', 142.80,  '2026-06-21 07:50:00.000000', 7,  1, 6),
(8,  'FLASH-10008', 4.60,  '40x30x22 cm',  'Repuestos',             64.30,  '2026-06-21 16:35:00.000000', 8,  6, 7),
(9,  'FLASH-10009', 1.75,  '30x20x8 cm',   'Paquete personal',      28.90,  '2026-06-22 09:05:00.000000', 9,  7, 8),
(10, 'FLASH-10010', 6.30,  '50x35x28 cm',  'Caja mediana',          78.40,  '2026-06-22 13:25:00.000000', 10, 8, 9),
(11, 'FLASH-10011', 18.50, '90x60x55 cm',  'Equipos de oficina',   198.70,  '2026-06-23 08:10:00.000000', 11, 1, 2),
(12, 'FLASH-10012', 9.25,  '65x40x30 cm',  'Insumos comerciales',  116.20,  '2026-06-23 10:40:00.000000', 12, 2, 3),
(13, 'FLASH-10013', 0.50,  '22x15x2 cm',   'Contrato firmado',      12.00,  '2026-06-24 15:00:00.000000', 13, 1, 8),
(14, 'FLASH-10014', 14.75, '80x50x40 cm',  'Lote de productos',    168.90,  '2026-06-25 08:30:00.000000', 14, 7, 1),
(15, 'FLASH-10015', 3.00,  '35x25x18 cm',  'Medicamentos sellados', 55.50,  '2026-06-25 12:10:00.000000', 15, 1, 10),
(16, 'FLASH-10016', 2.80,  '35x24x16 cm',  'Accesorios tecnologicos',49.90, '2026-06-26 09:20:00.000000', 2,  3, 1),
(17, 'FLASH-10017', 7.60,  '55x42x32 cm',  'Herramientas',          91.70,  '2026-06-26 17:15:00.000000', 5,  2, 6),
(18, 'FLASH-10018', 1.10,  '24x18x6 cm',   'Libro',                 21.90,  '2026-06-27 10:05:00.000000', 6,  5, 4),
(19, 'FLASH-10019', 10.40, '75x45x35 cm',  'Paquete voluminoso',   129.80,  '2026-06-28 08:55:00.000000', 8,  9, 2),
(20, 'FLASH-10020', 0.95,  '25x18x5 cm',   'Documento urgente',     24.50,  '2026-06-29 11:45:00.000000', 10, 1, 2);

-- ================================================================
-- 4. HISTORIAL DE ESTADOS PARA RASTREO
-- Estados permitidos por el enum Java:
-- REGISTRADO, EN_TRANSITO, EN_OFICINA_DESTINO, ENTREGADO
-- ================================================================

INSERT INTO estados_envio
(id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES
-- Envio 1: guia principal de prueba, pendiente de entrega
(1, 'REGISTRADO',          '2026-06-09 08:00:00.000000', 'Paquete recibido y registrado en sucursal de origen.',                      1, 1),
(2, 'EN_TRANSITO',         '2026-06-10 07:30:00.000000', 'Paquete en transito hacia la ciudad destino. Vehiculo: Placa ABC-123.',     1, NULL),
(3, 'EN_OFICINA_DESTINO',  '2026-06-11 11:15:00.000000', 'Paquete llego a la sucursal de destino. Listo para entrega final.',         1, 4),

-- Envio 2: entregado Tacna -> Lima
(4, 'REGISTRADO',          '2026-06-18 09:30:00.000000', 'Documento registrado en ventanilla de origen.',                             2, 2),
(5, 'EN_TRANSITO',         '2026-06-18 20:45:00.000000', 'Documento despachado en ruta terrestre hacia Lima.',                         2, NULL),
(6, 'EN_OFICINA_DESTINO',  '2026-06-19 09:10:00.000000', 'Documento recibido en oficina de destino.',                                  2, 1),
(7, 'ENTREGADO',           '2026-06-19 13:25:00.000000', 'Entrega realizada al destinatario con conformidad.',                         2, 1),

-- Envio 3: entregado Lima -> Arequipa
(8,  'REGISTRADO',         '2026-06-18 10:15:00.000000', 'Caja fragil embalada y registrada con etiqueta de cuidado.',                3, 1),
(9,  'EN_TRANSITO',        '2026-06-19 06:50:00.000000', 'Carga trasladada a ruta interprovincial. Vehiculo: FLC-201.',               3, NULL),
(10, 'EN_OFICINA_DESTINO', '2026-06-20 08:20:00.000000', 'Carga recibida en sucursal Arequipa Cercado.',                              3, 3),
(11, 'ENTREGADO',          '2026-06-20 12:05:00.000000', 'Entrega completada sin observaciones.',                                      3, 3),

-- Envio 4: entregado Arequipa -> Tacna
(12, 'REGISTRADO',         '2026-06-19 11:20:00.000000', 'Sobre manila validado para envio express.',                                  4, 3),
(13, 'EN_TRANSITO',        '2026-06-19 18:30:00.000000', 'Sobre en ruta hacia Tacna.',                                                  4, NULL),
(14, 'ENTREGADO',          '2026-06-20 09:40:00.000000', 'Entrega express realizada en oficina destino.',                              4, 2),

-- Envio 5: en oficina destino
(15, 'REGISTRADO',         '2026-06-20 08:45:00.000000', 'Electrodomestico registrado con seguro de transporte.',                     5, 4),
(16, 'EN_TRANSITO',        '2026-06-21 07:20:00.000000', 'Carga pesada en traslado hacia Cusco.',                                      5, NULL),
(17, 'EN_OFICINA_DESTINO', '2026-06-22 10:35:00.000000', 'Producto almacenado temporalmente para reparto final.',                      5, 5),

-- Envio 6: entregado Cusco -> Lima
(18, 'REGISTRADO',         '2026-06-20 14:10:00.000000', 'Caja pequena registrada en sucursal Wanchaq.',                               6, 5),
(19, 'EN_TRANSITO',        '2026-06-21 08:00:00.000000', 'Paquete en ruta a centro de distribucion Lima.',                             6, NULL),
(20, 'EN_OFICINA_DESTINO', '2026-06-22 07:55:00.000000', 'Paquete recibido en Sucursal Central Lima.',                                 6, 1),
(21, 'ENTREGADO',          '2026-06-22 16:15:00.000000', 'Cliente recibio el paquete correctamente.',                                   6, 1),

-- Envio 7: en transito Lima -> Piura
(22, 'REGISTRADO',         '2026-06-21 07:50:00.000000', 'Mercaderia comercial inventariada y sellada.',                               7, 1),
(23, 'EN_TRANSITO',        '2026-06-21 22:10:00.000000', 'Mercaderia despachada hacia Piura. Vehiculo: FLC-302.',                      7, NULL),

-- Envio 8: entregado Piura -> Chiclayo
(24, 'REGISTRADO',         '2026-06-21 16:35:00.000000', 'Repuestos recibidos para despacho regional.',                                8, 6),
(25, 'EN_TRANSITO',        '2026-06-22 08:15:00.000000', 'Repuestos en ruta Piura - Chiclayo.',                                        8, NULL),
(26, 'EN_OFICINA_DESTINO', '2026-06-22 14:30:00.000000', 'Repuestos recibidos en sucursal Chiclayo.',                                  8, 7),
(27, 'ENTREGADO',          '2026-06-22 18:20:00.000000', 'Entrega realizada al encargado de almacen.',                                 8, 7),

-- Envio 9: registrado, todavia sin despacho
(28, 'REGISTRADO',         '2026-06-22 09:05:00.000000', 'Paquete personal registrado y pendiente de clasificacion.',                  9, 7),

-- Envio 10: en oficina destino Ica -> Huancayo
(29, 'REGISTRADO',         '2026-06-22 13:25:00.000000', 'Caja mediana registrada con verificacion de peso.',                         10, 8),
(30, 'EN_TRANSITO',        '2026-06-23 07:35:00.000000', 'Caja en traslado hacia Huancayo.',                                           10, NULL),
(31, 'EN_OFICINA_DESTINO', '2026-06-24 10:10:00.000000', 'Caja recibida en sucursal Huancayo.',                                        10, 9),

-- Envio 11: entregado Lima -> Tacna
(32, 'REGISTRADO',         '2026-06-23 08:10:00.000000', 'Equipos de oficina registrados como carga corporativa.',                     11, 1),
(33, 'EN_TRANSITO',        '2026-06-24 06:45:00.000000', 'Carga corporativa en ruta sur. Vehiculo: FLC-410.',                          11, NULL),
(34, 'EN_OFICINA_DESTINO', '2026-06-25 09:25:00.000000', 'Carga recibida en Tacna Centro.',                                            11, 2),
(35, 'ENTREGADO',          '2026-06-25 15:50:00.000000', 'Entrega realizada a representante autorizado.',                              11, 2),

-- Envio 12: en transito Tacna -> Arequipa
(36, 'REGISTRADO',         '2026-06-23 10:40:00.000000', 'Insumos comerciales registrados para despacho.',                            12, 2),
(37, 'EN_TRANSITO',        '2026-06-24 08:00:00.000000', 'Insumos en ruta Tacna - Arequipa.',                                          12, NULL),

-- Envio 13: entregado Lima -> Ica
(38, 'REGISTRADO',         '2026-06-24 15:00:00.000000', 'Contrato firmado registrado como documento importante.',                     13, 1),
(39, 'EN_TRANSITO',        '2026-06-24 19:30:00.000000', 'Documento urgente despachado hacia Ica.',                                    13, NULL),
(40, 'ENTREGADO',          '2026-06-25 10:25:00.000000', 'Documento entregado bajo cargo de recepcion.',                               13, 8),

-- Envio 14: en oficina destino Chiclayo -> Lima
(41, 'REGISTRADO',         '2026-06-25 08:30:00.000000', 'Lote de productos registrado para transporte consolidado.',                  14, 7),
(42, 'EN_TRANSITO',        '2026-06-25 22:15:00.000000', 'Lote despachado hacia Lima en unidad de carga.',                             14, NULL),
(43, 'EN_OFICINA_DESTINO', '2026-06-27 07:40:00.000000', 'Lote recibido en almacen principal de Lima.',                                14, 1),

-- Envio 15: en transito Lima -> Puno
(44, 'REGISTRADO',         '2026-06-25 12:10:00.000000', 'Medicamentos sellados registrados con manejo cuidadoso.',                    15, 1),
(45, 'EN_TRANSITO',        '2026-06-26 06:25:00.000000', 'Paquete en ruta hacia Puno con prioridad alta.',                             15, NULL),

-- Envio 16: entregado Arequipa -> Lima
(46, 'REGISTRADO',         '2026-06-26 09:20:00.000000', 'Accesorios tecnologicos registrados y embalados.',                          16, 3),
(47, 'EN_TRANSITO',        '2026-06-26 18:10:00.000000', 'Paquete despachado hacia Lima.',                                             16, NULL),
(48, 'EN_OFICINA_DESTINO', '2026-06-27 08:30:00.000000', 'Paquete recibido en Sucursal Central Lima.',                                 16, 1),
(49, 'ENTREGADO',          '2026-06-27 13:55:00.000000', 'Entrega completada al cliente final.',                                       16, 1),

-- Envio 17: registrado Tacna -> Piura
(50, 'REGISTRADO',         '2026-06-26 17:15:00.000000', 'Herramientas registradas y pendientes de despacho.',                         17, 2),

-- Envio 18: en oficina destino Cusco -> Trujillo
(51, 'REGISTRADO',         '2026-06-27 10:05:00.000000', 'Libro registrado como paquete liviano.',                                     18, 5),
(52, 'EN_TRANSITO',        '2026-06-27 19:45:00.000000', 'Libro en ruta hacia Trujillo.',                                              18, NULL),
(53, 'EN_OFICINA_DESTINO', '2026-06-28 12:20:00.000000', 'Libro recibido en sucursal Trujillo.',                                       18, 4),

-- Envio 19: en transito Huancayo -> Tacna
(54, 'REGISTRADO',         '2026-06-28 08:55:00.000000', 'Paquete voluminoso registrado con control de dimensiones.',                  19, 9),
(55, 'EN_TRANSITO',        '2026-06-29 06:35:00.000000', 'Paquete voluminoso en ruta hacia Tacna.',                                    19, NULL),

-- Envio 20: registrado Lima -> Tacna
(56, 'REGISTRADO',         '2026-06-29 11:45:00.000000', 'Documento urgente registrado para salida en el siguiente despacho.',          20, 1);

-- ================================================================
-- 5. AJUSTE DE AUTO_INCREMENT
-- ================================================================

ALTER TABLE sucursales AUTO_INCREMENT = 11;
ALTER TABLE clientes AUTO_INCREMENT = 16;
ALTER TABLE usuarios AUTO_INCREMENT = 5;
ALTER TABLE vehiculos AUTO_INCREMENT = 7;
ALTER TABLE envios AUTO_INCREMENT = 21;
ALTER TABLE estados_envio AUTO_INCREMENT = 57;

-- ================================================================
-- 6. CONSULTAS RAPIDAS PARA VERIFICAR LA CARGA
-- ================================================================

SELECT 'CLIENTES' AS tabla, COUNT(*) AS total FROM clientes
UNION ALL
SELECT 'SUCURSALES', COUNT(*) FROM sucursales
UNION ALL
SELECT 'USUARIOS', COUNT(*) FROM usuarios
UNION ALL
SELECT 'VEHICULOS', COUNT(*) FROM vehiculos
UNION ALL
SELECT 'ENVIOS', COUNT(*) FROM envios
UNION ALL
SELECT 'ESTADOS_ENVIO', COUNT(*) FROM estados_envio;

SELECT
  e.numero_guia,
  c.email AS email_cliente,
  c.nombre AS cliente,
  so.ciudad AS origen,
  sd.ciudad AS destino,
  ultimo.estado AS ultimo_estado,
  ultimo.fecha AS fecha_ultimo_estado
FROM envios e
INNER JOIN clientes c ON c.id = e.cliente_id
INNER JOIN sucursales so ON so.id = e.sucursal_origen_id
INNER JOIN sucursales sd ON sd.id = e.sucursal_destino_id
INNER JOIN estados_envio ultimo ON ultimo.envio_id = e.id
WHERE ultimo.fecha = (
  SELECT MAX(ee.fecha)
  FROM estados_envio ee
  WHERE ee.envio_id = e.id
)
ORDER BY e.id;

-- Guia principal recomendada para prueba publica:
-- numero_guia = FLASH-12345
-- email_cliente = test@mail.com
