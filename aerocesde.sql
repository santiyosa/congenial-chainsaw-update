CREATE DATABASE aerocesde

USE aerocesde

CREATE TABLE puerta(
idPuerta INT PRIMARY KEY IDENTITY(1,1),
nombrePuerta VARCHAR(20)
);

ALTER TABLE
ADD CON 

CREATE TABLE destino(
idDestino INT PRIMARY KEY IDENTITY(1,1),
nombreDestino VARCHAR(70) NOT NULL,
);

CREATE TABLE pasajero(
idPasajero INT PRIMARY KEY IDENTITY(1,1),
documento VARCHAR(20) NOT NULL UNIQUE,
nombre VARCHAR(70) NOT NULL,
correo VARCHAR(70) NOT NULL,
);

CREATE TABLE vuelo(
idvuelo INT PRIMARY KEY IDENTITY(1,1),
nombreVuelo VARCHAR(20) NOT NULL UNIQUE,
tipoAvion VARCHAR(30) NOT NULL,
destino INT FOREIGN KEY REFERENCES destino(idDestino),
pasajero INT FOREIGN KEY REFERENCES pasajero(idPasajero),
puerta INT FOREIGN KEY REFERENCES puerta(idPuerta)
);

CREATE TABLE aeropuerto (
idAeropuerto INT PRIMARY KEY IDENTITY(1,1),
nombreAeropuerto VARCHAR(50) NOT NULL ,
vuelo INT FOREIGN KEY REFERENCES vuelo(idVuelo)
);

ALTER TABLE vuelo
ADD fecha DATE NOT NULL CHECK (fecha >= GETDATE());

ALTER TABLE vuelo
ADD CONSTRAINT fkpuerta FOREIGN KEY (puerta) REFERENCES puerta(idPuerta)

ALTER TABLE vuelo DROP CONSTRAINT CK__vuelo__fecha__5070F446

INSERT INTO puerta (nombrePuerta) VALUES
('A1'), ('A2'), ('A3'), ('A4'), ('A5'), ('B1'), ('B2'), ('B3'), ('B4'), ('B5'),
('C1'), ('C2'), ('C3'), ('C4'), ('C5'), ('D1'), ('D2'), ('D3'), ('D4'), ('D5');

INSERT INTO destino (nombreDestino) VALUES
('Bogotá'), ('Medellín'), ('Cali'), ('Cartagena'), ('Santa Marta'), ('Barranquilla'),
('Pereira'), ('Bucaramanga'), ('Cúcuta'), ('Leticia'), ('San Andrés'), ('Pasto'),
('Manizales'), ('Armenia'), ('Montería');



INSERT INTO pasajero (documento, nombre, correo) VALUES
('1023456789', 'Carlos Sanchez', 'carlos.sanchez@email.com'),
('1034567890', 'Lucia Gomez', 'lucia.gomez@email.com'),
('1045678901', 'Jorge Diaz', 'jorge.diaz@email.com'),
('1056789012', 'Maria Rodriguez', 'maria.rodriguez@email.com'),
('1067890123', 'Pedro Martinez', 'pedro.martinez@email.com'),
('1078901234', 'Ana Fernandez', 'ana.fernandez@email.com'),
('1089012345', 'Luis Perez', 'luis.perez@email.com'),
('1090123456', 'Sofia Hernandez', 'sofia.hernandez@email.com'),
('1101234567', 'Miguel Torres', 'miguel.torres@email.com'),
('1112345678', 'Elena Ramirez', 'elena.ramirez@email.com'),
('1123456789', 'Javier Gonzalez', 'javier.gonzalez@email.com'),
('1134567890', 'Laura Jimenez', 'laura.jimenez@email.com'),
('1145678901', 'David Moreno', 'david.moreno@email.com'),
('1156789012', 'Carmen Navarro', 'carmen.navarro@email.com'),
('1167890123', 'Sergio Ruiz', 'sergio.ruiz@email.com');

INSERT INTO aeropuerto (nombreAeropuerto, vuelo) VALUES
('Aeropuerto El Dorado', 1),
('Aeropuerto José María Córdova', 2),
('Aeropuerto Alfonso Bonilla Aragón', 3),
('Aeropuerto Rafael Núñez', 4),
('Aeropuerto El Dorado', 5),
('Aeropuerto Simón Bolívar', 6),
('Aeropuerto José María Córdova', 7),
('Aeropuerto Matecaña', 8),
('Aeropuerto Palonegro', 9),
('Aeropuerto El Dorado', 10),
('Aeropuerto Camilo Daza', 11),
('Aeropuerto Alfredo Vásquez Cobo', 12),
('Aeropuerto Gustavo Rojas Pinilla', 13),
('Aeropuerto Antonio Nariño', 14),
('Aeropuerto La Nubia', 15),
('Aeropuerto El Edén', 16),
('Aeropuerto Los Garzones', 17),
('Aeropuerto Alfonso Bonilla Aragón', 18),
('Aeropuerto El Dorado', 19),
('Aeropuerto José María Córdova', 20);

INSERT INTO vuelo (nombreVuelo, tipoAvion, destino, pasajero, puerta, fecha) VALUES
('AV8429', 'Airbus A320', 3, 1, 1, '2025-09-16'),
('LA4090', 'Airbus A319', 1, 2, 2, '2025-09-17'),
('VH5678', 'Airbus A320neo', 2, 3, 3, '2025-09-18'),
('AV9456', 'Boeing 787', 4, 4, 4, '2025-09-19'),
('LA4088', 'Airbus A320', 3, 5, 5, '2025-09-16'),
('VH5543', 'Airbus A320neo', 5, 6, 6, '2025-09-20'),
('AV8433', 'Airbus A320', 6, 7, 7, '2025-09-21'),
('LA4050', 'Airbus A319', 7, 8, 8, '2025-09-22'),
('VH5690', 'Airbus A320neo', 8, 9, 9, '2025-09-23'),
('AV9780', 'Boeing 787', 9, 10, 10, '2025-09-24'),
('LA4100', 'Airbus A320', 10, 11, 11, '2025-09-25'),
('VH5512', 'Airbus A320neo', 11, 12, 12, '2025-09-26'),
('AV8567', 'Airbus A320', 12, 13, 13, '2025-09-27'),
('LA4076', 'Airbus A319', 13, 14, 14, '2025-09-28'),
('VH5634', 'Airbus A320neo', 14, 15, 15, '2025-09-29'),
('AV9432', 'Boeing 787', 15, 1, 1, '2025-09-30'),
('LA4098', 'Airbus A320', 1, 2, 2, '2025-10-01'),
('VH5588', 'Airbus A320neo', 2, 3, 3, '2025-10-02'),
('AV8445', 'Airbus A320', 3, 4, 4, '2025-09-16'),
('LA4112', 'Airbus A319', 4, 5, 5, '2025-10-03'),
('VH5601', 'Airbus A320neo', 5, 6, 6, '2025-10-04'),
('AV9765', 'Boeing 787', 6, 7, 7, '2025-10-05'),
('LA4065', 'Airbus A320', 7, 8, 8, '2025-10-06'),
('VH5523', 'Airbus A320neo', 8, 9, 9, '2025-10-07'),
('AV8599', 'Airbus A320', 9, 10, 10, '2025-10-08'),
('LA4081', 'Airbus A319', 10, 11, 11, '2025-10-09'),
('VH5667', 'Airbus A320neo', 11, 12, 12, '2025-10-10'),
('AV9421', 'Boeing 787', 12, 13, 13, '2025-10-11'),
('LA4105', 'Airbus A320', 13, 14, 14, '2025-10-12'),
('VH5539', 'Airbus A320neo', 14, 15, 15, '2025-10-13');


SELECT *
FROM vuelo
WHERE fecha = '2025-09-16' AND puerta=1

SELECT *
FROM puerta
WHERE nombrePuerta = 'A1'


SELECT v.nombreVuelo,v.fecha, p.nombrePuerta
FROM vuelo v
INNER JOIN puerta p
ON v.puerta = p.idPuerta
WHERE   puerta=10

UPDATE vuelo
SET puerta = 10
WHERE fecha = '2025-09-16' AND puerta=1


DELETE vuelo
WHERE destino=3

SELECT *
FROM VUELO
WHERE destino=3

SELECT v.nombreVuelo, d.nombreDestino
FROM vuelo v
INNER JOIN destino d
ON v.destino = d.idDestino
WHERE destino=3

SELECT * 
FROM destino


