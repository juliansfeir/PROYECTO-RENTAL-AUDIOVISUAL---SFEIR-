-- 1) CREACIÓN DE LA BASE DE DATOS

CREATE DATABASE IF NOT EXISTS proyecto_rental_audiovisual;

USE proyecto_rental_audiovisual;

-- 1)a) PARA BORRAR Y EMPEZAR DE CERO EN CASOS PUNTUALES

-- DROP DATABASE IF EXISTS proyecto_rental_audiovisual;

-- 2) CREACIÓN DE LAS TABLAS

CREATE TABLE CLIENTES (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
	apellido VARCHAR(100) NOT NULL,
    dni VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100),
    direccion VARCHAR(255)
);

CREATE TABLE PERSONAL (
    id_personal INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
	apellido VARCHAR(100) NOT NULL,
    dni VARCHAR(20) UNIQUE NOT NULL,
    rol VARCHAR(50),
    turno VARCHAR(20)
);

CREATE TABLE EQUIPOS (
    id_equipo INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    modelo VARCHAR(100),
    numero_de_serie VARCHAR(50) UNIQUE,
    precio_por_jornada DECIMAL(10, 2) NOT NULL
);

-- DETALLE EQUIPOS

CREATE TABLE CAMARA (
    id_camara INT PRIMARY KEY AUTO_INCREMENT,
    id_equipo int NOT NULL,
    tipo VARCHAR(50),
    estado VARCHAR(20),
    CONSTRAINT fk_camara_equipo FOREIGN KEY (id_equipo) REFERENCES EQUIPOS(id_equipo)
);

CREATE TABLE SONIDO (
    id_sonido INT PRIMARY KEY AUTO_INCREMENT,
    id_equipo int NOT NULL,
    tipo VARCHAR(50),
    estado VARCHAR(20),
    CONSTRAINT fk_sonido_equipo FOREIGN KEY (id_equipo) REFERENCES EQUIPOS(id_equipo)
);

CREATE TABLE ILUMINACION (
    id_iluminacion INT PRIMARY KEY AUTO_INCREMENT,
    id_equipo int NOT NULL,
    tipo VARCHAR(50),
    estado VARCHAR(20),
    CONSTRAINT fk_luz_equipo FOREIGN KEY (id_equipo) REFERENCES EQUIPOS(id_equipo)
);

-- ALQUILER

CREATE TABLE ALQUILERES (
    id_alquiler INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    id_personal INT,
    fecha_salida DATE NOT NULL,
    fecha_devolucion DATE,
    monto_total DECIMAL(10, 2),
    CONSTRAINT fk_alquiler_cliente FOREIGN KEY (id_cliente) REFERENCES CLIENTES(id_cliente),
    CONSTRAINT fk_alquiler_personal FOREIGN KEY (id_personal) REFERENCES PERSONAL(id_personal)
);

CREATE TABLE DETALLE_ALQUILER (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    id_alquiler INT,
    id_equipo INT,
    CONSTRAINT fk_detalle_alquiler FOREIGN KEY (id_alquiler) REFERENCES ALQUILERES(id_alquiler),
    CONSTRAINT fk_detalle_equipo FOREIGN KEY (id_equipo) REFERENCES EQUIPOS(id_equipo)
);

-- 3) IMPORTACIÓN DE DATOS 

-- PUNTO A: PERSONAS
INSERT INTO CLIENTES (nombre, apellido, dni, email, direccion) VALUES
('Juan Lucas', 'Rodriguez', '38297921', 'jlrodriguez@gmail.com', 'Alvear 453'),
('Sofia', 'Martinez', '40123456', 'smartinez@gmail.com', 'Belgrano 1230'),
('Mateo', 'Garcia', '42987654', 'mgarcia@outlook.com', 'Av. Rivadavia 1050'),
('Valentina', 'Lopez', '37654321', 'vlopez@yahoo.com', 'San Martin 88'),
('Lucas', 'Fernandez', '39876123', 'lfernandez@hotmail.com', 'Av. Corrientes 2450'),
('Martina', 'Gonzalez', '41234567', 'mgonzalez@gmail.com', 'Santa Fe 300'),
('Bautista', 'Perez', '43567890', 'bperez@gmail.com', 'Pueyrredon 950'),
('Catalina', 'Diaz', '38765432', 'cdiaz@icloud.com', 'Av. de Mayo 700'),
('Felipe', 'Sanchez', '40987654', 'fsanchez@live.com', 'Cordoba 2200'),
('Emilia', 'Romero', '42123456', 'eromero@gmail.com', 'Sarmiento 150'),
('Joaquin', 'Alvarez', '39234567', 'jalvarez@protonmail.com', 'Moreno 444'),
('Victoria', 'Torres', '41876543', 'vtorres@gmail.com', '9 de Julio 120'),
('Tomas', 'Ruiz', '37456789', 'truiz@yahoo.com.ar', 'Entre Rios 890'),
('Delfina', 'Ramirez', '43012345', 'dramirez@gmail.com', 'Callao 1100'),
('Santino', 'Flores', '38901234', 'sflores@outlook.com', 'Maipu 320'),
('Isabella', 'Benitez', '40567890', 'ibenitez@gmail.com', 'Laprida 1560'),
('Nicolas', 'Acosta', '42345678', 'nacosta@live.com', 'Viamonte 800'),
('Lola', 'Medina', '39678901', 'lmedina@gmail.com', 'Junin 450'),
('Federico', 'Herrera', '41456789', 'fherrera@gmail.com', 'Larrea 120'),
('Juana', 'Aguirre', '37901234', 'jaguirre@hotmail.com', 'Castelli 770'),
('Agustin', 'Pereyra', '43123456', 'apereyra@gmail.com', 'Gascon 1430'),
('Mia', 'Gomez', '38123456', 'mgomez@gmail.com', 'Medrano 900'),
('Benjamin', 'Castro', '40678901', 'bcastro@outlook.com', 'Av. La Plata 500'),
('Elena', 'Guzman', '42789012', 'eguzman@gmail.com', 'Boedo 120'),
('Franco', 'Silva', '39123456', 'fsilva@gmail.com', 'Thames 2100');

INSERT INTO PERSONAL (nombre, apellido, dni, rol, turno) VALUES
('Carlos', 'Blanco', '20123456', 'Jefe', 'Mañana'),
('Mariana', 'Paz', '35957654', 'Atención al Cliente', 'Mañana'),
('Lucas', 'Palavecino', '41234567', 'Atención al Cliente', 'Tarde'),
('Florencia', 'Herrera', '38765432', 'Atención al Cliente', 'Noche'),
('Sebastián', 'Ruiz', '40567810', 'Atención al Cliente', 'Noche'),
('Agustina', 'Colombo', '30293382', 'Contador', 'Mañana');

-- PUNTO B: EQUIPOS
INSERT INTO EQUIPOS (marca, modelo, numero_de_serie, precio_por_jornada) VALUES
('Sony', 'FX3', 'SNY-FX3-01', 7000.00),
('Sony', 'FX6', 'SNY-FX6-02', 12000.00),
('RED', 'V-Raptor', 'RED-VRP-03', 35000.00),
('Canon', 'R5 C', 'CAN-R5C-04', 6000.00),
('Blackmagic', 'Ursa G2', 'BMD-UR-05', 9500.00),
('Sony', 'A7S III', 'SNY-A7S-06', 5500.00),
('Panasonic', 'GH6', 'PAN-GH6-07', 3000.00),
('Arri', 'Alexa 35', 'ARR-A35-08', 45000.00),
('Canon', 'C300 Mk III', 'CAN-C30-09', 11000.00),
('Sony', 'A7 IV', 'SNY-A74-10', 4500.00),
('Fujifilm', 'X-H2S', 'FUJ-XH2-11', 3500.00),
('Nikon', 'Z9', 'NIK-Z9-12', 8000.00),
('RED', 'Komodo', 'RED-KMD-13', 14000.00),
('Sony', 'Venice 2', 'SNY-VEN-14', 50000.00), 
('Blackmagic', 'Pocket 4K', 'BMD-P4K-15', 2500.00),
('Canon', 'R6 II', 'CAN-R62-16', 4000.00),
('Sony', 'FX9', 'SNY-FX9-17', 15000.00),
('Panasonic', 'S1H', 'PAN-S1H-18', 5000.00),
('Z-Cam', 'E2-F6', 'ZCM-F6-19', 4500.00),
('Sony', 'FS7 II', 'SNY-FS7-20', 8000.00),
('Canon', 'C70', 'CAN-C70-21', 9000.00),
('Arri', 'Amira', 'ARR-AMI-22', 28000.00),
('Blackmagic', 'Pocket 6K G2', 'BMD-P6G2-23', 4200.00),
('Sony', 'A1', 'SNY-A1-24', 9000.00),
('Sigma', 'fp L', 'SIG-FPL-25', 2800.00),
('Sennheiser', 'MKH 416', 'SEN-416-26', 1800.00),
('Rode', 'NTG5', 'ROD-NT5-27', 1200.00),
('Zoom', 'F8n Pro', 'ZOO-F8N-28', 2500.00),
('Sound Devices', 'MixPre-10', 'SDV-MP10-29', 4000.00),
('Sennheiser', 'G4 EW100', 'SEN-G4-30', 1500.00),
('Shure', 'SM7B', 'SHU-7B-31', 1000.00),
('Sony', 'UWP-D21', 'SNY-UWP-32', 1600.00),
('Tascam', 'DR-40X', 'TAS-40X-33', 800.00),
('Tentacle', 'Sync E', 'TEN-SY-34', 900.00),
('Deity', 'S-Mic 2', 'DEI-SM2-35', 1100.00),
('Rode', 'Wireless GO II', 'ROD-WGO-36', 1000.00),
('Schoeps', 'CMIT 5U', 'SCH-CM-37', 3500.00),
('Zoom', 'H6', 'ZOO-H6-38', 1100.00),
('Countryman', 'B6', 'COU-B6-39', 950.00),
('Sanken', 'COS-11D', 'SAN-11D-40', 1300.00),
('Rode', 'VideoMic Pro+', 'ROD-VMP-41', 600.00),
('Sennheiser', 'MKH 8060', 'SEN-80-42', 2200.00),
('Lectrosonics', 'SRc', 'LEC-SR-43', 4500.00),
('Zoom', 'F3', 'ZOO-F3-44', 900.00),
('Shure', 'VP88', 'SHU-VP-45', 1800.00),
('Aputure', 'LS 1200d', 'APU-1200-46', 6000.00),
('Aputure', 'LS 600x', 'APU-600X-47', 4500.00),
('Arri', 'SkyPanel S60-C', 'ARR-S60-48', 15000.00),
('Godox', 'SZ150R', 'GDX-150-49', 2200.00),
('Nanlite', 'PavoTube 30C', 'NAN-PT30-50', 1500.00),
('Aputure', 'Nova P300c', 'APU-N300-51', 5500.00),
('Aputure', 'Amaran 200d', 'APU-A200-52', 1800.00),
('Godox', 'VL300', 'GDX-VL300-53', 2000.00),
('Nanlite', 'Forza 500', 'NAN-F500-54', 3800.00),
('Litepanels', 'Astra 6X', 'LIT-A6X-55', 2500.00),
('Aputure', 'MC 4-Light Kit', 'APU-MCK-56', 2200.00),
('Arri', 'L7-C LED', 'ARR-L7C-57', 8000.00),
('Godox', 'QR-P90', 'GDX-SB-58', 500.00),
('Quasar', 'Rainbow 2', 'QUA-R2-59', 3200.00),
('Aputure', 'LS 60d', 'APU-60D-60', 1400.00);

-- DETALLES DE EQUIPOS
INSERT INTO CAMARA (id_equipo, tipo, estado) VALUES
(1, 'Camara', 'Disponible'),
(2, 'Camara Cine', 'Alquilado'),
(3, 'Camara Cine', 'Disponible'),
(4, 'Camara', 'Disponible'),
(5, 'Camara Cine', 'En Service'),
(6, 'Camara', 'Disponible'),
(7, 'Camara', 'Disponible'),
(8, 'Camara Cine', 'Alquilado'),
(9, 'Camara Cine', 'Disponible'),
(10, 'Camara', 'Disponible'),
(11, 'Camara', 'Alquilado'),
(12, 'Camara', 'Disponible'),
(13, 'Camara Cine', 'Disponible'),
(14, 'Camara Cine', 'Disponible'),
(15, 'Especial Pocket', 'Alquilado'),
(16, 'Camara', 'Disponible'),
(17, 'Camara Cine', 'Disponible'),
(18, 'Camara', 'Disponible'),
(19, 'Camara Cine', 'Disponible'),
(20, 'Camara Cine', 'Alquilado'),
(21, 'Camara Cine', 'Disponible'),
(22, 'Camara Cine', 'Disponible'),
(23, 'Especial Pocket', 'Disponible'),
(24, 'Camara', 'Alquilado'),
(25, 'Camara', 'Disponible');

INSERT INTO SONIDO (id_equipo, tipo, estado) VALUES
(26, 'Shotgun', 'Disponible'), 
(27, 'Shotgun', 'Disponible'),
(28, 'Grabadora', 'Disponible'),
(29, 'Grabadora', 'Alquilado'), 
(30, 'Wireless', 'Disponible'),
(31, 'Estudio', 'Disponible'),
(32, 'Wireless', 'Disponible'),
(33, 'Grabadora', 'Disponible'),
(34, 'Claqueta', 'Disponible'),
(35, 'Shotgun', 'Alquilado'),
(36, 'Wireless Compacto', 'Disponible'),
(37, 'Shotgun High-End', 'Disponible'),
(38, 'Grabadora', 'Disponible'),
(39, 'Lavalier', 'Disponible'),
(40, 'Lavalier', 'Alquilado'),
(41, 'On-Camera', 'Disponible'),
(42, 'Shotgun', 'Disponible'),
(43, 'Microfono', 'Disponible'), 
(44, 'Grabadora', 'Disponible'),
(45, 'Estéreo', 'Alquilado');

INSERT INTO ILUMINACION (id_equipo, tipo, estado) VALUES
(46, 'Puntual Led', 'Disponible'),
(47, 'Puntual Led', 'Alquilado'),
(48, 'Panel LED RGB', 'Disponible'),
(49, 'Puntual RGB', 'Disponible'), 
(50, 'Tubo LED', 'Disponible'),
(51, 'Panel LED RGB', 'Disponible'),
(52, 'Puntual Led', 'Disponible'),
(53, 'Puntual Led', 'Alquilado'),
(54, 'Puntual Led', 'Disponible'),
(55, 'Panel LED', 'Disponible'),
(56, 'Kit LED Mini', 'Alquilado'), 
(57, 'Fresnel LED', 'Disponible'),
(58, 'Softbox', 'Disponible'),
(59, 'Tubo LED RGB', 'Disponible'),
(60, 'Puntual Led', 'Alquilado');

-- PUNTO C: ALQUILERES
INSERT INTO ALQUILERES (id_cliente, id_personal, fecha_salida, fecha_devolucion, monto_total) VALUES
(1, 1, '2026-03-01', '2026-03-03', 14000.00),
(2, 2, '2026-03-02', '2026-03-03', 35000.00),
(3, 3, '2026-03-05', '2026-03-07', 24000.00),
(4, 4, '2026-03-08', '2026-03-10', 30000.00),
(5, 5, '2026-03-10', '2026-03-11', 1800.00),
(6, 1, '2026-03-12', '2026-03-15', 13500.00),
(7, 2, '2026-03-15', '2026-03-16', 55000.00),
(8, 3, '2026-03-18', '2026-03-20', 17000.00),
(9, 4, '2026-03-20', '2026-03-21', 4000.00),
(10, 5, '2026-03-22', '2026-03-25', 16500.00),
(5, 3, '2026-02-01', '2026-02-03', 12000.00),
(12, 1, '2026-02-02', '2026-02-04', 8500.00),
(1, 5, '2026-02-03', '2026-02-03', 4500.00),
(20, 2, '2026-02-04', '2026-02-07', 30000.00),
(8, 4, '2026-02-05', '2026-02-06', 15000.00),
(15, 3, '2026-02-06', '2026-02-08', 22000.00),
(3, 1, '2026-02-07', '2026-02-10', 45000.00),
(25, 2, '2026-02-08', '2026-02-09', 7000.00),
(10, 5, '2026-02-10', '2026-02-12', 11000.00),
(18, 4, '2026-02-11', '2026-02-11', 3500.00),
(7, 3, '2026-02-12', '2026-02-15', 55000.00),
(22, 1, '2026-02-13', '2026-02-14', 9000.00),
(2, 2, '2026-02-14', '2026-02-16', 18000.00),
(14, 4, '2026-02-15', '2026-02-17', 25000.00),
(6, 5, '2026-02-16', '2026-02-18', 13000.00),
(21, 3, '2026-02-17', '2026-02-19', 4200.00),
(9, 1, '2026-02-18', '2026-02-20', 16000.00),
(24, 2, '2026-02-20', '2026-02-21', 5000.00),
(11, 4, '2026-02-21', '2026-02-23', 21000.00),
(4, 5, '2026-02-22', '2026-02-25', 33000.00),
(23, 3, '2026-02-24', '2026-02-24', 2800.00),
(13, 1, '2026-02-25', '2026-02-27', 15500.00),
(17, 2, '2026-02-26', '2026-02-28', 9500.00),
(19, 4, '2026-02-27', '2026-02-28', 12000.00),
(16, 5, '2026-02-28', '2026-03-02', 20000.00);

INSERT INTO DETALLE_ALQUILER (id_alquiler, id_equipo) VALUES
(1, 1),
(2, 3),
(3, 2),
(4, 48),
(5, 26),
(6, 7),
(7, 8),
(8, 21),
(9, 29),
(10, 6),
(11, 2),
(12, 10),
(13, 25),
(14, 8),
(15, 46),
(16, 17),
(17, 14),
(18, 55),
(19, 30),
(20, 22),
(21, 3),
(22, 19),
(23, 47),
(24, 5),
(25, 29),
(26, 38),
(27, 21),
(28, 50),
(29, 1),
(30, 48),
(31, 26),
(32, 11),
(33, 35),
(34, 4),
(35, 52);

-- 3)a) CONSULTAS BÁSICAS PARA PONER A PRUEBA LA IMPORTACIÓN DE DATOS

-- SELECT * FROM CLIENTES;

-- SELECT * FROM PERSONAL;

-- SELECT * FROM EQUIPOS;

-- SELECT * FROM ALQUILERES;

-- SELECT nombre, apellido, dni, email
-- FROM CLIENTES
-- WHERE id_cliente = (
--    SELECT id_cliente 
--    FROM ALQUILERES 
--    WHERE id_alquiler = 7
-- );

-- SELECT nombre, apellido, rol
-- FROM PERSONAL
-- WHERE id_personal = (
--    SELECT id_personal 
--    FROM ALQUILERES 
--    WHERE id_alquiler = 9
-- );

-- SELECT 
--    E.id_equipo,
--    I.tipo, 
--    I.estado, 
--    E.precio_por_jornada
-- FROM EQUIPOS E
-- JOIN ILUMINACION I ON E.id_equipo = I.id_equipo;

-- 4) CREACIÓN DE VISTAS

-- VISTA 0: PRUEBA
CREATE OR REPLACE VIEW v_sonido AS
SELECT id_sonido, tipo FROM sonido;

SELECT * FROM v_sonido;

-- VISTA 1: PERSONAL EN MARZO
CREATE OR REPLACE VIEW vista_rendimiento_personal_marzo_primera_quincena AS
SELECT 
    p.id_personal,
    p.nombre,
    p.apellido,
    p.rol,
    COUNT(a.id_alquiler) AS cantidad_atenciones,
    SUM(a.monto_total) AS total_facturado
FROM PERSONAL p
INNER JOIN ALQUILERES a ON p.id_personal = a.id_personal
WHERE a.fecha_salida BETWEEN '2026-03-01' AND '2026-03-15'
GROUP BY p.id_personal, p.nombre, p.apellido, p.rol
ORDER BY cantidad_atenciones DESC;

SELECT * FROM vista_rendimiento_personal_marzo_primera_quincena;

-- VISTA 2: RECAUDACIÓN A FIN DE MES
CREATE OR REPLACE VIEW vista_recaudacion_semanal_febrero AS
SELECT 
    COALESCE(CAST(fecha_salida AS CHAR), 'TOTAL') AS fecha,
    COUNT(id_alquiler) AS cantidad_alquileres,
    CONCAT('$ ', FORMAT(SUM(monto_total), 2)) AS recaudacion_diaria
FROM ALQUILERES
WHERE fecha_salida BETWEEN '2026-02-23' AND '2026-03-01'
GROUP BY fecha_salida WITH ROLLUP;

SELECT * FROM vista_recaudacion_semanal_febrero;

-- VISTA 3: ÁREA MÁS ALQUILADA
CREATE OR REPLACE VIEW vista_popularidad_variantes AS
SELECT 
    CASE 
        WHEN cam.id_equipo IS NOT NULL THEN 'Cámara'
        WHEN son.id_equipo IS NOT NULL THEN 'Sonido'
        WHEN ilu.id_equipo IS NOT NULL THEN 'Iluminación'
    END AS variante,
    COUNT(da.id_equipo) AS cantidad_alquileres,
    CONCAT('$ ', FORMAT(SUM(a.monto_total), 2)) AS total_monto
FROM DETALLE_ALQUILER da
JOIN ALQUILERES a ON da.id_alquiler = a.id_alquiler
JOIN EQUIPOS e ON da.id_equipo = e.id_equipo
LEFT JOIN CAMARA cam ON e.id_equipo = cam.id_equipo
LEFT JOIN SONIDO son ON e.id_equipo = son.id_equipo
LEFT JOIN ILUMINACION ilu ON e.id_equipo = ilu.id_equipo
GROUP BY variante
ORDER BY cantidad_alquileres DESC;

SELECT * FROM vista_popularidad_variantes;

-- 5) CREACIÓN DE FUNCIONES

-- FUNCIÓN 1: TRES RODAJES EN SIMULTÁNEO
DELIMITER //

CREATE FUNCTION stock_necesario_rodajes(cantidad_rodajes INT, tipo_equipo VARCHAR(50)) 
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total_unidades INT;
    CASE tipo_equipo
        WHEN 'Camara' THEN SET total_unidades = cantidad_rodajes * 1;
        WHEN 'Grabadora' THEN SET total_unidades = cantidad_rodajes * 1;
        WHEN 'Microfono' THEN SET total_unidades = cantidad_rodajes * 1;
        WHEN 'Luz' THEN SET total_unidades = cantidad_rodajes * 4;
        ELSE SET total_unidades = 0;
    END CASE;

    RETURN total_unidades;
END //

DELIMITER ;

SELECT 
    '3 Rodajes Simultáneos' AS Objetivo,
    stock_necesario_rodajes(3, 'Camara') AS total_camaras,
    stock_necesario_rodajes(3, 'Grabadora') AS total_grabadoras,
    stock_necesario_rodajes(3, 'Microfono') AS total_mics,
    stock_necesario_rodajes(3, 'Luz') AS total_luces;
    
-- FUNCIÓN 2: GASTOS BÁSICOS
DELIMITER //

CREATE FUNCTION punto_equilibrio_gastos(p_id_referencia INT) 
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_monto_kit DECIMAL(10,2);
    DECLARE v_gastos_fijos DECIMAL(10,2) DEFAULT 670000.00;
    DECLARE v_necesarios INT;
    SELECT monto_total INTO v_monto_kit 
    FROM ALQUILERES 
    WHERE id_alquiler = p_id_referencia;
    IF v_monto_kit > 0 THEN
        SET v_necesarios = CEIL(v_gastos_fijos / v_monto_kit);
    ELSE
        SET v_necesarios = 0;
    END IF;

    RETURN v_necesarios;
END //

DELIMITER ;

SELECT 
    id_alquiler,
    fecha_salida,
    monto_total,
    punto_equilibrio_gastos(7) AS cuantos_como_este_necesito
FROM ALQUILERES
WHERE id_alquiler = 7;

-- 6) CREACIÓN DE PROCEDIMIENTOS

-- PROCEDIMIENTO 1: SOLO ALQUILADO EN ILUMINACIÓN
DELIMITER //
CREATE PROCEDURE equipos_alquilados()
BEGIN
    SELECT 
        id_equipo, 
        tipo,
        estado
    FROM ILUMINACION
    WHERE estado = 'Alquilado';
END //

DELIMITER ;

CALL equipos_alquilados();

-- PROCEDIMIENTO 2: INFLACIÓN
DELIMITER //

CREATE PROCEDURE actualizar_precios_inflacion()
BEGIN
    UPDATE EQUIPOS 
    SET precio_por_jornada = precio_por_jornada * 1.30
    WHERE id_equipo IN (SELECT id_equipo FROM CAMARA);

    UPDATE EQUIPOS 
    SET precio_por_jornada = precio_por_jornada * 1.20
    WHERE id_equipo IN (SELECT id_equipo FROM SONIDO);

    UPDATE EQUIPOS 
    SET precio_por_jornada = precio_por_jornada * 1.25
    WHERE id_equipo IN (SELECT id_equipo FROM ILUMINACION);
END //

DELIMITER ;

CALL actualizar_precios_inflacion();
SELECT * FROM EQUIPOS -- Sirve para ver el listado completo de equipos con los precios actualizados

-- 7) CREACIÓN DE TRIGGERS

-- TRIGGER 1: CAMBIO DE DIRECCIÓN
DELIMITER //

CREATE TRIGGER actualizar_direccion_cliente
BEFORE UPDATE ON CLIENTES
FOR EACH ROW
BEGIN
    IF OLD.direccion <> NEW.direccion THEN
        SET NEW.direccion = UPPER(NEW.direccion);        
    END IF;
END //

DELIMITER ;

UPDATE CLIENTES 
SET direccion = 'Carlos Pellegrini 143' 
WHERE id_cliente = 4;

SELECT id_cliente, nombre, apellido, direccion FROM CLIENTES WHERE id_cliente = 4;

-- TRIGGER 2: TRIPODE NUEVO
DELIMITER //

CREATE TRIGGER registrar_tripode
AFTER INSERT ON EQUIPOS
FOR EACH ROW
BEGIN
    IF NEW.modelo = 'Trípode Neewer' THEN
        INSERT INTO CAMARA (id_equipo, tipo, estado)
        VALUES (NEW.id_equipo, 'Tripode', 'Disponible');
    END IF;
END //

DELIMITER ;

INSERT INTO EQUIPOS (marca, modelo, numero_de_serie, precio_por_jornada) 
VALUES ('Neewer', 'Trípode Neewer', 'NEE-TRIP-99', 1750.00);

SELECT * FROM CAMARA WHERE tipo = 'Tripode';

-- 8) CREACIÓN DE TRANSACCIÓN 

-- TRANSACCIÓN 1: CLIENTE NUEVO POR ERROR
START TRANSACTION;

INSERT INTO CLIENTES (nombre, apellido, dni, email, direccion) 
VALUES ('Pedro', 'Escurra', '35674342', 'pescurra10@gmail.com', 'Colon 153');

SELECT * FROM CLIENTES WHERE dni = '35674342';

ROLLBACK;

SELECT * FROM CLIENTES WHERE dni = '35674342';