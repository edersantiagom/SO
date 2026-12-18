CREATE DATABASE IF NOT EXISTS reserva;
USE reserva;

CREATE TABLE IF NOT EXISTS reservas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente VARCHAR(100) NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    asiento VARCHAR(10) NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'Confirmada',
    UNIQUE KEY unique_reserva (titulo, asiento)
);
