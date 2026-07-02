CREATE DATABASE IF NOT EXISTS dbexamenpj3 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE dbexamenpj3;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS estados_envio;
DROP TABLE IF EXISTS envios;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS vehiculos;
DROP TABLE IF EXISTS sucursales;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE sucursales (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    ciudad VARCHAR(255) NOT NULL,
    direccion VARCHAR(255) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE vehiculos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(255) NOT NULL UNIQUE,
    modelo VARCHAR(255) NOT NULL,
    tipo VARCHAR(255) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE usuarios (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    rol VARCHAR(255) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE clientes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    telefono VARCHAR(255) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE envios (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    numero_guia VARCHAR(255) NOT NULL UNIQUE,
    peso DOUBLE NOT NULL,
    dimensiones VARCHAR(255) NOT NULL,
    tipo_paquete VARCHAR(255) NOT NULL,
    costo_envio DOUBLE NOT NULL,
    fecha_registro DATETIME NOT NULL,
    cliente_id BIGINT NOT NULL,
    sucursal_origen_id BIGINT NOT NULL,
    sucursal_destino_id BIGINT NOT NULL,
    CONSTRAINT fk_envio_cliente FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    CONSTRAINT fk_envio_sucursal_origen FOREIGN KEY (sucursal_origen_id) REFERENCES sucursales(id),
    CONSTRAINT fk_envio_sucursal_destino FOREIGN KEY (sucursal_destino_id) REFERENCES sucursales(id)
) ENGINE=InnoDB;
CREATE TABLE estados_envio (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    estado VARCHAR(255) NOT NULL,
    fecha DATETIME NOT NULL,
    descripcion VARCHAR(255),
    envio_id BIGINT NOT NULL,
    sucursal_id BIGINT,
    CONSTRAINT fk_estado_envio FOREIGN KEY (envio_id) REFERENCES envios(id),
    CONSTRAINT fk_estado_sucursal FOREIGN KEY (sucursal_id) REFERENCES sucursales(id)
) ENGINE=InnoDB;

-- ─────────────────────────────────────────
-- 1. SUCURSALES
-- ─────────────────────────────────────────
INSERT INTO sucursales (id, nombre, ciudad, direccion) VALUES (1, 'Sucursal Central Lima', 'Lima', 'Av. Javier Prado Este 4200, San Borja');
INSERT INTO sucursales (id, nombre, ciudad, direccion) VALUES (2, 'Sucursal Tacna Centro', 'Tacna', 'Av. San Martín 625, Cercado de Tacna');
INSERT INTO sucursales (id, nombre, ciudad, direccion) VALUES (3, 'Sucursal Arequipa', 'Arequipa', 'Av. Ejército 710, Yanahuara');
INSERT INTO sucursales (id, nombre, ciudad, direccion) VALUES (4, 'Sucursal Trujillo', 'Trujillo', 'Jr. Pizarro 830, Centro Histórico');
INSERT INTO sucursales (id, nombre, ciudad, direccion) VALUES (5, 'Sucursal Cusco', 'Cusco', 'Av. El Sol 540, Cusco');
INSERT INTO sucursales (id, nombre, ciudad, direccion) VALUES (6, 'Sucursal Puno', 'Puno', 'Jr. Lima 320, Puno');
INSERT INTO sucursales (id, nombre, ciudad, direccion) VALUES (7, 'Sucursal Moquegua', 'Moquegua', 'Calle Ancash 215, Moquegua');
INSERT INTO sucursales (id, nombre, ciudad, direccion) VALUES (8, 'Sucursal Ica', 'Ica', 'Av. Municipalidad 102, Ica');

-- ─────────────────────────────────────────
-- 2. VEHÍCULOS
-- ─────────────────────────────────────────
INSERT INTO vehiculos (id, placa, modelo, tipo) VALUES (1, 'ABC-123', 'Hyundai H100', 'Camioneta');
INSERT INTO vehiculos (id, placa, modelo, tipo) VALUES (2, 'FCR-204', 'Toyota Hiace', 'Van de reparto');
INSERT INTO vehiculos (id, placa, modelo, tipo) VALUES (3, 'TAC-512', 'Nissan Urvan', 'Van urbana');
INSERT INTO vehiculos (id, placa, modelo, tipo) VALUES (4, 'LIM-870', 'Isuzu NPR', 'Camión ligero');
INSERT INTO vehiculos (id, placa, modelo, tipo) VALUES (5, 'AQP-330', 'Kia K2700', 'Camión pequeño');
INSERT INTO vehiculos (id, placa, modelo, tipo) VALUES (6, 'CUS-712', 'Renault Kangoo', 'Furgón');
INSERT INTO vehiculos (id, placa, modelo, tipo) VALUES (7, 'MOQ-118', 'Chevrolet N300', 'Reparto local');
INSERT INTO vehiculos (id, placa, modelo, tipo) VALUES (8, 'ICA-450', 'Mercedes Sprinter', 'Van interprovincial');

-- ─────────────────────────────────────────
-- 3. USUARIOS
-- ─────────────────────────────────────────
INSERT INTO usuarios (id, username, password, email, rol) VALUES (1, 'admin.flash', 'admin123', 'admin@flashcourier.demo', 'ADMIN');
INSERT INTO usuarios (id, username, password, email, rol) VALUES (2, 'operador.lima', 'lima123', 'operador.lima@flashcourier.demo', 'OPERADOR');
INSERT INTO usuarios (id, username, password, email, rol) VALUES (3, 'operador.tacna', 'tacna123', 'operador.tacna@flashcourier.demo', 'OPERADOR');
INSERT INTO usuarios (id, username, password, email, rol) VALUES (4, 'operador.arequipa', 'arequipa123', 'operador.arequipa@flashcourier.demo', 'OPERADOR');
INSERT INTO usuarios (id, username, password, email, rol) VALUES (5, 'cliente.demo', 'cliente123', 'cliente.demo@flashcourier.demo', 'CLIENTE');
INSERT INTO usuarios (id, username, password, email, rol) VALUES (6, 'soporte.flash', 'soporte123', 'soporte@flashcourier.demo', 'OPERADOR');

-- ─────────────────────────────────────────
-- 4. CLIENTES
-- ─────────────────────────────────────────
INSERT INTO clientes (id, nombre, email, telefono) VALUES (1, 'Juan García López', 'juan.garcia@demo.com', '+51 987 654 321');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (2, 'María Torres Salazar', 'maria.torres@demo.com', '+51 956 112 340');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (3, 'Carlos Mamani Quispe', 'carlos.mamani@demo.com', '+51 945 220 118');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (4, 'Lucía Vargas Rojas', 'lucia.vargas@demo.com', '+51 998 430 221');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (5, 'Diego Flores Chino', 'diego.flores@demo.com', '+51 974 510 602');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (6, 'Andrea Ramos Paredes', 'andrea.ramos@demo.com', '+51 963 741 852');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (7, 'José Mendoza Castro', 'jose.mendoza@demo.com', '+51 912 345 678');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (8, 'Ana Benitez Ortiz', 'ana.benitez@demo.com', '+51 923 456 789');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (9, 'Pedro Rojas Chavez', 'pedro.rojas@demo.com', '+51 934 567 890');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (10, 'Rosa Diaz Espinoza', 'rosa.diaz@demo.com', '+51 945 678 901');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (11, 'Luis Silva Gutierrez', 'luis.silva@demo.com', '+51 956 789 012');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (12, 'Carmen Ruiz Nuñez', 'carmen.ruiz@demo.com', '+51 967 890 123');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (13, 'Jorge Morales Flores', 'jorge.morales@demo.com', '+51 978 901 234');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (14, 'Sofia Herrera Perez', 'sofia.herrera@demo.com', '+51 989 012 345');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (15, 'Miguel Caceres Luna', 'miguel.caceres@demo.com', '+51 990 123 456');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (16, 'Elena Gomez Salazar', 'elena.gomez@demo.com', '+51 911 223 344');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (17, 'Raul Quispe Choque', 'raul.quispe@demo.com', '+51 922 334 455');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (18, 'Juana Condori Mamani', 'juana.condori@demo.com', '+51 933 445 566');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (19, 'Victor Medina Chavez', 'victor.medina@demo.com', '+51 944 556 677');
INSERT INTO clientes (id, nombre, email, telefono) VALUES (20, 'Gabriela Villanueva Rios', 'gabriela.villanueva@demo.com', '+51 955 667 788');

-- ─────────────────────────────────────────
-- 5. ENVÍOS Y HISTORIAL DE ESTADOS
-- ─────────────────────────────────────────
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (1, 'FLASH-20260622-0001', 1.45, '25x20x15 cm', 'Caja pequeña', 77.55, '2026-06-22 16:05:00', 4, 1, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (1, 'REGISTRADO', '2026-06-22 16:05:00', 'Paquete recibido y registrado en sucursal de origen.', 1, 1);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (2, 'FLASH-20260620-0002', 0.26, '30x20x2 cm', 'Sobre documentario', 35.92, '2026-06-20 08:35:00', 19, 7, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (2, 'REGISTRADO', '2026-06-20 08:35:00', 'Paquete recibido y registrado en sucursal de origen.', 2, 7);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (3, 'FLASH-20260601-0003', 15.07, '60x45x40 cm', 'Caja grande', 144.09, '2026-06-01 10:44:00', 7, 7, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (3, 'REGISTRADO', '2026-06-01 10:44:00', 'Paquete recibido y registrado en sucursal de origen.', 3, 7);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (4, 'FLASH-20260604-0004', 1.43, '25x20x15 cm', 'Caja pequeña', 79.41, '2026-06-04 09:24:00', 14, 6, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (4, 'REGISTRADO', '2026-06-04 09:24:00', 'Paquete recibido y registrado en sucursal de origen.', 4, 6);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (5, 'FLASH-20260613-0005', 0.64, '30x20x2 cm', 'Sobre documentario', 59.49, '2026-06-13 09:35:00', 4, 6, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (5, 'REGISTRADO', '2026-06-13 09:35:00', 'Paquete recibido y registrado en sucursal de origen.', 5, 6);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (6, 'FLASH-20260625-0006', 2.9, '45x35x25 cm', 'Repuestos', 78.66, '2026-06-25 12:05:00', 10, 6, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (6, 'REGISTRADO', '2026-06-25 12:05:00', 'Paquete recibido y registrado en sucursal de origen.', 6, 6);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (7, 'EN_TRANSITO', '2026-06-25 16:04:00', 'Paquete en tránsito. Transportado en vehículo con placa FCR-204.', 6, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (7, 'FLASH-20260612-0007', 12.84, '45x35x25 cm', 'Repuestos', 87.49, '2026-06-12 11:42:00', 13, 5, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (8, 'REGISTRADO', '2026-06-12 11:42:00', 'Paquete recibido y registrado en sucursal de origen.', 7, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (9, 'EN_TRANSITO', '2026-06-12 15:58:00', 'Paquete en tránsito. Transportado en vehículo con placa FCR-204.', 7, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (8, 'FLASH-20260621-0008', 1.92, '25x20x15 cm', 'Caja pequeña', 46.08, '2026-06-21 16:14:00', 20, 3, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (10, 'REGISTRADO', '2026-06-21 16:14:00', 'Paquete recibido y registrado en sucursal de origen.', 8, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (11, 'EN_TRANSITO', '2026-06-21 21:00:00', 'Paquete en tránsito. Transportado en vehículo con placa ABC-123.', 8, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (9, 'FLASH-20260619-0009', 11.21, '60x45x40 cm', 'Caja grande', 83.64, '2026-06-19 13:13:00', 8, 1, 6);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (12, 'REGISTRADO', '2026-06-19 13:13:00', 'Paquete recibido y registrado en sucursal de origen.', 9, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (13, 'EN_TRANSITO', '2026-06-19 19:28:00', 'Paquete en tránsito. Transportado en vehículo con placa MOQ-118.', 9, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (10, 'FLASH-20260609-0010', 1.49, '25x20x15 cm', 'Caja pequeña', 65.12, '2026-06-09 17:27:00', 15, 3, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (14, 'REGISTRADO', '2026-06-09 17:27:00', 'Paquete recibido y registrado en sucursal de origen.', 10, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (15, 'EN_TRANSITO', '2026-06-10 00:25:00', 'Paquete en tránsito. Transportado en vehículo con placa MOQ-118.', 10, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (11, 'FLASH-20260604-0011', 5.44, '35x30x20 cm', 'Paquete frágil', 96.9, '2026-06-04 10:40:00', 12, 4, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (16, 'REGISTRADO', '2026-06-04 10:40:00', 'Paquete recibido y registrado en sucursal de origen.', 11, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (17, 'EN_TRANSITO', '2026-06-04 14:01:00', 'Paquete en tránsito. Transportado en vehículo con placa MOQ-118.', 11, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (12, 'FLASH-20260609-0012', 15.15, '60x45x40 cm', 'Caja grande', 119.87, '2026-06-09 16:55:00', 20, 2, 7);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (18, 'REGISTRADO', '2026-06-09 16:55:00', 'Paquete recibido y registrado en sucursal de origen.', 12, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (19, 'EN_TRANSITO', '2026-06-09 19:00:00', 'Paquete en tránsito. Transportado en vehículo con placa FCR-204.', 12, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (13, 'FLASH-20260601-0013', 0.38, '30x20x2 cm', 'Sobre documentario', 31.1, '2026-06-01 12:32:00', 18, 5, 6);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (20, 'REGISTRADO', '2026-06-01 12:32:00', 'Paquete recibido y registrado en sucursal de origen.', 13, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (21, 'EN_TRANSITO', '2026-06-01 16:03:00', 'Paquete en tránsito. Transportado en vehículo con placa FCR-204.', 13, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (14, 'FLASH-20260625-0014', 6.81, '40x30x25 cm', 'Caja mediana', 87.48, '2026-06-25 16:58:00', 10, 4, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (22, 'REGISTRADO', '2026-06-25 16:58:00', 'Paquete recibido y registrado en sucursal de origen.', 14, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (23, 'EN_TRANSITO', '2026-06-25 18:58:00', 'Paquete en tránsito. Transportado en vehículo con placa CUS-712.', 14, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (15, 'FLASH-20260610-0015', 7.39, '40x30x25 cm', 'Caja mediana', 111.13, '2026-06-10 11:03:00', 16, 1, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (24, 'REGISTRADO', '2026-06-10 11:03:00', 'Paquete recibido y registrado en sucursal de origen.', 15, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (25, 'EN_TRANSITO', '2026-06-10 15:06:00', 'Paquete en tránsito. Transportado en vehículo con placa FCR-204.', 15, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (16, 'FLASH-20260616-0016', 7.89, '35x30x20 cm', 'Paquete frágil', 62.75, '2026-06-16 16:10:00', 3, 8, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (26, 'REGISTRADO', '2026-06-16 16:10:00', 'Paquete recibido y registrado en sucursal de origen.', 16, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (27, 'EN_TRANSITO', '2026-06-16 20:25:00', 'Paquete en tránsito. Transportado en vehículo con placa MOQ-118.', 16, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (17, 'FLASH-20260615-0017', 19.94, '60x45x40 cm', 'Caja grande', 154.52, '2026-06-15 16:28:00', 7, 4, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (28, 'REGISTRADO', '2026-06-15 16:28:00', 'Paquete recibido y registrado en sucursal de origen.', 17, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (29, 'EN_TRANSITO', '2026-06-15 19:29:00', 'Paquete en tránsito. Transportado en vehículo con placa LIM-870.', 17, NULL);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (18, 'FLASH-20260608-0018', 0.55, '30x20x2 cm', 'Sobre documentario', 37.04, '2026-06-08 08:04:00', 8, 2, 6);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (30, 'REGISTRADO', '2026-06-08 08:04:00', 'Paquete recibido y registrado en sucursal de origen.', 18, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (31, 'EN_TRANSITO', '2026-06-08 10:34:00', 'Paquete en tránsito. Transportado en vehículo con placa LIM-870.', 18, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (32, 'EN_OFICINA_DESTINO', '2026-06-09 12:52:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 18, 6);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (19, 'FLASH-20260607-0019', 3.14, '35x30x20 cm', 'Paquete frágil', 80.3, '2026-06-07 16:08:00', 2, 6, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (33, 'REGISTRADO', '2026-06-07 16:08:00', 'Paquete recibido y registrado en sucursal de origen.', 19, 6);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (34, 'EN_TRANSITO', '2026-06-07 23:00:00', 'Paquete en tránsito. Transportado en vehículo con placa ICA-450.', 19, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (35, 'EN_OFICINA_DESTINO', '2026-06-09 07:17:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 19, 2);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (20, 'FLASH-20260614-0020', 0.26, '30x20x2 cm', 'Sobre documentario', 50.21, '2026-06-14 14:29:00', 16, 7, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (36, 'REGISTRADO', '2026-06-14 14:29:00', 'Paquete recibido y registrado en sucursal de origen.', 20, 7);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (37, 'EN_TRANSITO', '2026-06-14 16:56:00', 'Paquete en tránsito. Transportado en vehículo con placa FCR-204.', 20, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (38, 'EN_OFICINA_DESTINO', '2026-06-15 19:00:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 20, 4);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (21, 'FLASH-20260605-0021', 1.38, '25x20x15 cm', 'Caja pequeña', 62.82, '2026-06-05 14:11:00', 13, 6, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (39, 'REGISTRADO', '2026-06-05 14:11:00', 'Paquete recibido y registrado en sucursal de origen.', 21, 6);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (40, 'EN_TRANSITO', '2026-06-05 18:33:00', 'Paquete en tránsito. Transportado en vehículo con placa ICA-450.', 21, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (41, 'EN_OFICINA_DESTINO', '2026-06-07 03:04:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 21, 2);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (22, 'FLASH-20260601-0022', 0.59, '30x20x2 cm', 'Sobre documentario', 59.58, '2026-06-01 09:59:00', 3, 8, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (42, 'REGISTRADO', '2026-06-01 09:59:00', 'Paquete recibido y registrado en sucursal de origen.', 22, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (43, 'EN_TRANSITO', '2026-06-01 14:00:00', 'Paquete en tránsito. Transportado en vehículo con placa TAC-512.', 22, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (44, 'EN_OFICINA_DESTINO', '2026-06-03 03:52:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 22, 2);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (23, 'FLASH-20260601-0023', 18.83, '60x45x40 cm', 'Caja grande', 114.59, '2026-06-01 14:16:00', 16, 8, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (45, 'REGISTRADO', '2026-06-01 14:16:00', 'Paquete recibido y registrado en sucursal de origen.', 23, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (46, 'EN_TRANSITO', '2026-06-01 20:08:00', 'Paquete en tránsito. Transportado en vehículo con placa AQP-330.', 23, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (47, 'EN_OFICINA_DESTINO', '2026-06-03 10:34:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 23, 4);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (24, 'FLASH-20260619-0024', 1.59, '25x20x15 cm', 'Caja pequeña', 94.9, '2026-06-19 16:03:00', 18, 8, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (48, 'REGISTRADO', '2026-06-19 16:03:00', 'Paquete recibido y registrado en sucursal de origen.', 24, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (49, 'EN_TRANSITO', '2026-06-19 20:43:00', 'Paquete en tránsito. Transportado en vehículo con placa ABC-123.', 24, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (50, 'EN_OFICINA_DESTINO', '2026-06-20 22:25:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 24, 3);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (25, 'FLASH-20260606-0025', 0.78, '30x20x2 cm', 'Sobre documentario', 27.28, '2026-06-06 09:38:00', 19, 8, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (51, 'REGISTRADO', '2026-06-06 09:38:00', 'Paquete recibido y registrado en sucursal de origen.', 25, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (52, 'EN_TRANSITO', '2026-06-06 12:12:00', 'Paquete en tránsito. Transportado en vehículo con placa LIM-870.', 25, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (53, 'EN_OFICINA_DESTINO', '2026-06-08 01:58:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 25, 3);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (26, 'FLASH-20260619-0026', 1.74, '35x30x20 cm', 'Paquete frágil', 73.16, '2026-06-19 16:20:00', 4, 4, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (54, 'REGISTRADO', '2026-06-19 16:20:00', 'Paquete recibido y registrado en sucursal de origen.', 26, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (55, 'EN_TRANSITO', '2026-06-19 20:33:00', 'Paquete en tránsito. Transportado en vehículo con placa LIM-870.', 26, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (56, 'EN_OFICINA_DESTINO', '2026-06-21 19:24:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 26, 1);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (27, 'FLASH-20260615-0027', 9.57, '60x45x40 cm', 'Caja grande', 107.54, '2026-06-15 13:59:00', 11, 4, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (57, 'REGISTRADO', '2026-06-15 13:59:00', 'Paquete recibido y registrado en sucursal de origen.', 27, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (58, 'EN_TRANSITO', '2026-06-15 16:36:00', 'Paquete en tránsito. Transportado en vehículo con placa ABC-123.', 27, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (59, 'EN_OFICINA_DESTINO', '2026-06-17 08:14:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 27, 5);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (28, 'FLASH-20260603-0028', 3.39, '35x30x20 cm', 'Paquete frágil', 100.45, '2026-06-03 11:23:00', 20, 2, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (60, 'REGISTRADO', '2026-06-03 11:23:00', 'Paquete recibido y registrado en sucursal de origen.', 28, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (61, 'EN_TRANSITO', '2026-06-03 15:48:00', 'Paquete en tránsito. Transportado en vehículo con placa TAC-512.', 28, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (62, 'EN_OFICINA_DESTINO', '2026-06-05 06:45:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 28, 4);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (29, 'FLASH-20260622-0029', 12.62, '45x35x25 cm', 'Repuestos', 96.35, '2026-06-22 09:56:00', 18, 5, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (63, 'REGISTRADO', '2026-06-22 09:56:00', 'Paquete recibido y registrado en sucursal de origen.', 29, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (64, 'EN_TRANSITO', '2026-06-22 13:04:00', 'Paquete en tránsito. Transportado en vehículo con placa AQP-330.', 29, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (65, 'EN_OFICINA_DESTINO', '2026-06-23 17:00:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 29, 1);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (30, 'FLASH-20260607-0030', 6.02, '40x30x25 cm', 'Caja mediana', 96.76, '2026-06-07 12:32:00', 4, 3, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (66, 'REGISTRADO', '2026-06-07 12:32:00', 'Paquete recibido y registrado en sucursal de origen.', 30, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (67, 'EN_TRANSITO', '2026-06-07 18:42:00', 'Paquete en tránsito. Transportado en vehículo con placa AQP-330.', 30, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (68, 'EN_OFICINA_DESTINO', '2026-06-08 20:26:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 30, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (69, 'ENTREGADO', '2026-06-09 00:00:00', 'Paquete entregado correctamente al destinatario.', 30, 5);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (31, 'FLASH-20260609-0031', 0.4, '30x20x2 cm', 'Sobre documentario', 29.22, '2026-06-09 10:47:00', 14, 5, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (70, 'REGISTRADO', '2026-06-09 10:47:00', 'Paquete recibido y registrado en sucursal de origen.', 31, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (71, 'EN_TRANSITO', '2026-06-09 16:33:00', 'Paquete en tránsito. Transportado en vehículo con placa MOQ-118.', 31, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (72, 'EN_OFICINA_DESTINO', '2026-06-11 11:41:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 31, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (73, 'ENTREGADO', '2026-06-11 13:50:00', 'Paquete entregado correctamente al destinatario.', 31, 1);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (32, 'FLASH-20260618-0032', 1.32, '35x30x20 cm', 'Paquete frágil', 50.52, '2026-06-18 10:27:00', 4, 2, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (74, 'REGISTRADO', '2026-06-18 10:27:00', 'Paquete recibido y registrado en sucursal de origen.', 32, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (75, 'EN_TRANSITO', '2026-06-18 13:32:00', 'Paquete en tránsito. Transportado en vehículo con placa ABC-123.', 32, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (76, 'EN_OFICINA_DESTINO', '2026-06-20 00:03:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 32, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (77, 'ENTREGADO', '2026-06-20 08:16:00', 'Paquete entregado correctamente al destinatario.', 32, 3);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (33, 'FLASH-20260625-0033', 5.24, '45x35x25 cm', 'Repuestos', 48.98, '2026-06-25 16:56:00', 2, 6, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (78, 'REGISTRADO', '2026-06-25 16:56:00', 'Paquete recibido y registrado en sucursal de origen.', 33, 6);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (79, 'EN_TRANSITO', '2026-06-25 22:24:00', 'Paquete en tránsito. Transportado en vehículo con placa TAC-512.', 33, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (80, 'EN_OFICINA_DESTINO', '2026-06-27 06:28:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 33, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (81, 'ENTREGADO', '2026-06-27 11:14:00', 'Paquete entregado correctamente al destinatario.', 33, 4);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (34, 'FLASH-20260614-0034', 2.47, '25x20x15 cm', 'Caja pequeña', 53.03, '2026-06-14 11:17:00', 6, 7, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (82, 'REGISTRADO', '2026-06-14 11:17:00', 'Paquete recibido y registrado en sucursal de origen.', 34, 7);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (83, 'EN_TRANSITO', '2026-06-14 14:38:00', 'Paquete en tránsito. Transportado en vehículo con placa FCR-204.', 34, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (84, 'EN_OFICINA_DESTINO', '2026-06-16 03:41:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 34, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (85, 'ENTREGADO', '2026-06-16 06:20:00', 'Paquete entregado correctamente al destinatario.', 34, 1);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (35, 'FLASH-20260608-0035', 4.53, '40x30x25 cm', 'Caja mediana', 95.65, '2026-06-08 11:01:00', 16, 4, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (86, 'REGISTRADO', '2026-06-08 11:01:00', 'Paquete recibido y registrado en sucursal de origen.', 35, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (87, 'EN_TRANSITO', '2026-06-08 14:39:00', 'Paquete en tránsito. Transportado en vehículo con placa MOQ-118.', 35, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (88, 'EN_OFICINA_DESTINO', '2026-06-10 01:51:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 35, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (89, 'ENTREGADO', '2026-06-10 08:36:00', 'Paquete entregado correctamente al destinatario.', 35, 8);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (36, 'FLASH-20260618-0036', 8.62, '45x35x25 cm', 'Repuestos', 105.72, '2026-06-18 13:01:00', 3, 5, 6);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (90, 'REGISTRADO', '2026-06-18 13:01:00', 'Paquete recibido y registrado en sucursal de origen.', 36, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (91, 'EN_TRANSITO', '2026-06-18 16:00:00', 'Paquete en tránsito. Transportado en vehículo con placa AQP-330.', 36, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (92, 'EN_OFICINA_DESTINO', '2026-06-19 22:05:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 36, 6);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (93, 'ENTREGADO', '2026-06-20 09:59:00', 'Paquete entregado correctamente al destinatario.', 36, 6);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (37, 'FLASH-20260611-0037', 4.91, '35x30x20 cm', 'Paquete frágil', 92.55, '2026-06-11 14:38:00', 9, 1, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (94, 'REGISTRADO', '2026-06-11 14:38:00', 'Paquete recibido y registrado en sucursal de origen.', 37, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (95, 'EN_TRANSITO', '2026-06-11 20:59:00', 'Paquete en tránsito. Transportado en vehículo con placa FCR-204.', 37, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (96, 'EN_OFICINA_DESTINO', '2026-06-13 10:07:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 37, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (97, 'ENTREGADO', '2026-06-13 21:57:00', 'Paquete entregado correctamente al destinatario.', 37, 2);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (38, 'FLASH-20260618-0038', 7.67, '45x35x25 cm', 'Repuestos', 89.95, '2026-06-18 11:23:00', 7, 5, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (98, 'REGISTRADO', '2026-06-18 11:23:00', 'Paquete recibido y registrado en sucursal de origen.', 38, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (99, 'EN_TRANSITO', '2026-06-18 17:03:00', 'Paquete en tránsito. Transportado en vehículo con placa FCR-204.', 38, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (100, 'EN_OFICINA_DESTINO', '2026-06-20 15:43:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 38, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (101, 'ENTREGADO', '2026-06-20 23:21:00', 'Paquete entregado correctamente al destinatario.', 38, 1);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (39, 'FLASH-20260622-0039', 13.7, '45x35x25 cm', 'Repuestos', 116.16, '2026-06-22 14:20:00', 20, 6, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (102, 'REGISTRADO', '2026-06-22 14:20:00', 'Paquete recibido y registrado en sucursal de origen.', 39, 6);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (103, 'EN_TRANSITO', '2026-06-22 19:46:00', 'Paquete en tránsito. Transportado en vehículo con placa AQP-330.', 39, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (104, 'EN_OFICINA_DESTINO', '2026-06-24 14:41:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 39, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (105, 'ENTREGADO', '2026-06-24 18:51:00', 'Paquete entregado correctamente al destinatario.', 39, 2);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (40, 'FLASH-20260601-0040', 6.12, '35x30x20 cm', 'Paquete frágil', 74.78, '2026-06-01 12:18:00', 7, 7, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (106, 'REGISTRADO', '2026-06-01 12:18:00', 'Paquete recibido y registrado en sucursal de origen.', 40, 7);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (107, 'EN_TRANSITO', '2026-06-01 16:05:00', 'Paquete en tránsito. Transportado en vehículo con placa MOQ-118.', 40, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (108, 'EN_OFICINA_DESTINO', '2026-06-03 11:52:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 40, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (109, 'ENTREGADO', '2026-06-03 19:21:00', 'Paquete entregado correctamente al destinatario.', 40, 3);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (41, 'FLASH-20260624-0041', 5.26, '35x30x20 cm', 'Paquete frágil', 106.56, '2026-06-24 10:42:00', 15, 8, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (110, 'REGISTRADO', '2026-06-24 10:42:00', 'Paquete recibido y registrado en sucursal de origen.', 41, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (111, 'EN_TRANSITO', '2026-06-24 13:25:00', 'Paquete en tránsito. Transportado en vehículo con placa AQP-330.', 41, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (112, 'EN_OFICINA_DESTINO', '2026-06-26 07:00:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 41, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (113, 'ENTREGADO', '2026-06-26 14:43:00', 'Paquete entregado correctamente al destinatario.', 41, 4);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (42, 'FLASH-20260602-0042', 2.61, '25x20x15 cm', 'Caja pequeña', 40.35, '2026-06-02 11:30:00', 3, 4, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (114, 'REGISTRADO', '2026-06-02 11:30:00', 'Paquete recibido y registrado en sucursal de origen.', 42, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (115, 'EN_TRANSITO', '2026-06-02 14:07:00', 'Paquete en tránsito. Transportado en vehículo con placa ICA-450.', 42, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (116, 'EN_OFICINA_DESTINO', '2026-06-04 04:15:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 42, 5);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (117, 'ENTREGADO', '2026-06-04 16:04:00', 'Paquete entregado correctamente al destinatario.', 42, 5);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (43, 'FLASH-20260601-0043', 10.93, '60x45x40 cm', 'Caja grande', 114.42, '2026-06-01 09:49:00', 7, 7, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (118, 'REGISTRADO', '2026-06-01 09:49:00', 'Paquete recibido y registrado en sucursal de origen.', 43, 7);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (119, 'EN_TRANSITO', '2026-06-01 15:26:00', 'Paquete en tránsito. Transportado en vehículo con placa LIM-870.', 43, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (120, 'EN_OFICINA_DESTINO', '2026-06-02 21:26:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 43, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (121, 'ENTREGADO', '2026-06-03 08:16:00', 'Paquete entregado correctamente al destinatario.', 43, 8);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (44, 'FLASH-20260622-0044', 0.47, '30x20x2 cm', 'Sobre documentario', 77.82, '2026-06-22 16:35:00', 15, 1, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (122, 'REGISTRADO', '2026-06-22 16:35:00', 'Paquete recibido y registrado en sucursal de origen.', 44, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (123, 'EN_TRANSITO', '2026-06-22 21:17:00', 'Paquete en tránsito. Transportado en vehículo con placa ICA-450.', 44, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (124, 'EN_OFICINA_DESTINO', '2026-06-24 18:11:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 44, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (125, 'ENTREGADO', '2026-06-25 04:47:00', 'Paquete entregado correctamente al destinatario.', 44, 4);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (45, 'FLASH-20260625-0045', 13.2, '45x35x25 cm', 'Repuestos', 109.81, '2026-06-25 11:53:00', 14, 8, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (126, 'REGISTRADO', '2026-06-25 11:53:00', 'Paquete recibido y registrado en sucursal de origen.', 45, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (127, 'EN_TRANSITO', '2026-06-25 16:14:00', 'Paquete en tránsito. Transportado en vehículo con placa ICA-450.', 45, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (128, 'EN_OFICINA_DESTINO', '2026-06-27 13:37:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 45, 3);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (129, 'ENTREGADO', '2026-06-27 19:41:00', 'Paquete entregado correctamente al destinatario.', 45, 3);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (46, 'FLASH-20260611-0046', 5.71, '45x35x25 cm', 'Repuestos', 63.26, '2026-06-11 16:05:00', 9, 8, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (130, 'REGISTRADO', '2026-06-11 16:05:00', 'Paquete recibido y registrado en sucursal de origen.', 46, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (131, 'EN_TRANSITO', '2026-06-11 19:15:00', 'Paquete en tránsito. Transportado en vehículo con placa TAC-512.', 46, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (132, 'EN_OFICINA_DESTINO', '2026-06-13 03:08:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 46, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (133, 'ENTREGADO', '2026-06-13 11:40:00', 'Paquete entregado correctamente al destinatario.', 46, 2);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (47, 'FLASH-20260614-0047', 12.89, '60x45x40 cm', 'Caja grande', 115.07, '2026-06-14 08:13:00', 5, 4, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (134, 'REGISTRADO', '2026-06-14 08:13:00', 'Paquete recibido y registrado en sucursal de origen.', 47, 4);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (135, 'EN_TRANSITO', '2026-06-14 13:48:00', 'Paquete en tránsito. Transportado en vehículo con placa MOQ-118.', 47, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (136, 'EN_OFICINA_DESTINO', '2026-06-16 09:44:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 47, 2);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (137, 'ENTREGADO', '2026-06-16 12:04:00', 'Paquete entregado correctamente al destinatario.', 47, 2);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (48, 'FLASH-20260613-0048', 0.77, '30x20x2 cm', 'Sobre documentario', 42.97, '2026-06-13 14:34:00', 19, 7, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (138, 'REGISTRADO', '2026-06-13 14:34:00', 'Paquete recibido y registrado en sucursal de origen.', 48, 7);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (139, 'EN_TRANSITO', '2026-06-13 21:13:00', 'Paquete en tránsito. Transportado en vehículo con placa LIM-870.', 48, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (140, 'EN_OFICINA_DESTINO', '2026-06-15 13:52:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 48, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (141, 'ENTREGADO', '2026-06-15 19:36:00', 'Paquete entregado correctamente al destinatario.', 48, 8);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (49, 'FLASH-20260613-0049', 0.43, '30x20x2 cm', 'Sobre documentario', 68.09, '2026-06-13 10:53:00', 9, 7, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (142, 'REGISTRADO', '2026-06-13 10:53:00', 'Paquete recibido y registrado en sucursal de origen.', 49, 7);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (143, 'EN_TRANSITO', '2026-06-13 16:52:00', 'Paquete en tránsito. Transportado en vehículo con placa TAC-512.', 49, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (144, 'EN_OFICINA_DESTINO', '2026-06-15 14:06:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 49, 8);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (145, 'ENTREGADO', '2026-06-16 01:12:00', 'Paquete entregado correctamente al destinatario.', 49, 8);
INSERT INTO envios (id, numero_guia, peso, dimensiones, tipo_paquete, costo_envio, fecha_registro, cliente_id, sucursal_origen_id, sucursal_destino_id) VALUES (50, 'FLASH-20260615-0050', 0.59, '30x20x2 cm', 'Sobre documentario', 30.43, '2026-06-15 10:03:00', 1, 7, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (146, 'REGISTRADO', '2026-06-15 10:03:00', 'Paquete recibido y registrado en sucursal de origen.', 50, 7);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (147, 'EN_TRANSITO', '2026-06-15 14:16:00', 'Paquete en tránsito. Transportado en vehículo con placa MOQ-118.', 50, NULL);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (148, 'EN_OFICINA_DESTINO', '2026-06-17 01:26:00', 'Paquete llegó a la sucursal de destino. Disponible para entrega final.', 50, 1);
INSERT INTO estados_envio (id, estado, fecha, descripcion, envio_id, sucursal_id) VALUES (149, 'ENTREGADO', '2026-06-17 07:02:00', 'Paquete entregado correctamente al destinatario.', 50, 1);