CREATE DATABASE ReservaDeEventos;
USE ReservaDeEventos;

CREATE TABLE Usuarios (
  id_usuario INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  correo VARCHAR(120) NOT NULL,
  contrasena VARCHAR(255) NOT NULL,
  rol ENUM('USER','ADMIN') NOT NULL DEFAULT 'USER',
  UNIQUE (correo)
);

INSERT INTO Usuarios (nombre, correo, contrasena, rol)
VALUES ("Administrador", "admin@gmail.com", "1234", "ADMIN");

CREATE TABLE Eventos (
  id_evento INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(150) NOT NULL,
  descripcion TEXT NOT NULL,
  fecha DATETIME NOT NULL,
  foto VARCHAR(255),
  ubicacion VARCHAR(150),
  entradas_totales INT NOT NULL,
  entradas_disponibles INT NOT NULL,
  precio DECIMAL(10,2) NOT NULL
);

INSERT INTO Eventos (nombre, descripcion, fecha, foto, ubicacion, entradas_totales, entradas_disponibles, precio)
VALUES ("Juan Luis Guerra", "Concierto de Juan Luis Guerra", "2026-02-28 19:00:00", "https://st1.uvnimg.com/f0/78/ca4e68eb4ec39b73322dfe5cc9f7/JUANLUISGUERRA4.jpg", "Estadio Nacional de Costa Rica", 300, 300, 100000);
SELECT * FROM Eventos;

CREATE TABLE Reservas (
  id_reserva INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT NOT NULL,
  id_evento INT NOT NULL,
  cantidad INT NOT NULL,
  fecha_reserva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  codigo_confirmacion VARCHAR(60) NOT NULL UNIQUE,

  CONSTRAINT fk_reserva_usuario
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
    ON DELETE RESTRICT,

  CONSTRAINT fk_reserva_evento
    FOREIGN KEY (id_evento) REFERENCES Eventos(id_evento)
    ON DELETE RESTRICT
);