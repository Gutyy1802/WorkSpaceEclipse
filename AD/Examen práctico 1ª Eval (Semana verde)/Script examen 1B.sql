-- Crear base de datos
CREATE DATABASE `exam09-ad`;
USE `exam09-ad`;

-- Crear usuario
CREATE USER 'exam09-ad'@'%' IDENTIFIED BY 'exam09-ad';
GRANT ALL PRIVILEGES ON `exam09-ad`.* TO 'exam09-ad'@'%';
FLUSH PRIVILEGES;

-- Tablas
CREATE TABLE conductor (
    id_conductor BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    licencia VARCHAR(50) NOT NULL,
    antiguedad INT NOT NULL
);

CREATE TABLE taxi (
    id_taxi BIGINT AUTO_INCREMENT PRIMARY KEY,
    matricula VARCHAR(10) NOT NULL,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50),
	viajando BOOLEAN NOT NULL,
    id_conductor BIGINT UNIQUE NOT NULL,
    FOREIGN KEY (id_conductor) REFERENCES conductor(id_conductor)
);

CREATE TABLE cliente (
    dni VARCHAR(9) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20)
);

CREATE TABLE destino (
    id_destino BIGINT AUTO_INCREMENT PRIMARY KEY,
    direccion VARCHAR(200) NOT NULL,
    ciudad VARCHAR(100),
    codigo_postal VARCHAR(10) NOT NULL
);

CREATE TABLE viaje (
    uuid_viaje VARCHAR(50) PRIMARY KEY,
    fecha DATETIME NOT NULL,
    terminado BOOLEAN NOT NULL,
    id_taxi BIGINT,
    dni_cliente VARCHAR(9) NOT NULL,
    id_destino BIGINT NOT NULL,
    FOREIGN KEY (id_taxi) REFERENCES taxi(id_taxi),
    FOREIGN KEY (dni_cliente) REFERENCES cliente(dni),
    FOREIGN KEY (id_destino) REFERENCES destino(id_destino)
);

-- ===== TAXISTAS =====
INSERT INTO conductor (nombre, licencia, antiguedad) VALUES
('Carlos López', 'LIC12345', 5),
('Lucía Pérez', 'LIC54321', 10),
('Miguel Torres', 'LIC11122', 3),
('Ana Gómez', 'LIC33344', 7),
('Javier Sánchez', 'LIC55566', 15);

-- ===== TAXIS =====
INSERT INTO taxi (matricula, marca, modelo, viajando, id_conductor) VALUES
('1234ABC', 'Toyota', 'Corolla', FALSE, 1),
('5678DEF', 'Seat', 'Ibiza', FALSE, 2),
('9012GHI', 'Ford', 'Focus', FALSE, 3),
('3456JKL', 'Renault', 'Clio', FALSE, 4),
('7890MNO', 'Volkswagen', 'Golf', FALSE, 5);

COMMIT;

