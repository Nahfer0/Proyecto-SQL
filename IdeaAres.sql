-- Script de creación de la base de datos: Sistema de Biblioteca
-- Nombre del archivo: IdeaAres.sql
-- Autor: Nahuel Ares
-- Descripción: Este script crea las tablas, claves y relaciones para el sistema de biblioteca.

-- Crear base de datos y esquema
CREATE DATABASE IF NOT EXISTS biblioteca;
USE biblioteca;

-- ====================
-- Tabla: Usuarios
-- Campos: id_usuario, nombre, apellido, email, fecha_registro
-- Claves: PK(id_usuario)
-- ====================
CREATE TABLE Usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    fecha_registro DATE NOT NULL
);

-- ====================
-- Tabla: Libros
-- Campos: id_libro, titulo, autor, genero, año_publicacion
-- Claves: PK(id_libro)
-- ====================
CREATE TABLE Libros (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    genero VARCHAR(50),
    año_publicacion INT
);

-- ====================
-- Tabla: Prestamos
-- Campos: id_prestamo, id_usuario, id_libro, fecha_prestamo, fecha_devolucion
-- Claves: PK(id_prestamo), FK(id_usuario), FK(id_libro)
-- ====================
CREATE TABLE Prestamos (
    id_prestamo INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_libro INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE,
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario),
    FOREIGN KEY (id_libro) REFERENCES Libros(id_libro)
);

-- ====================
-- Tabla: Multas
-- Campos: id_multa, id_prestamo, id_usuario, monto, fecha_multa, pagada
-- Claves: PK(id_multa), FK(id_prestamo), FK(id_usuario)
-- ====================
CREATE TABLE Multas (
    id_multa INT AUTO_INCREMENT PRIMARY KEY,
    id_prestamo INT NOT NULL,
    id_usuario INT NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    fecha_multa DATE NOT NULL,
    pagada BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (id_prestamo) REFERENCES Prestamos(id_prestamo),
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario)
);

-- ====================
-- Datos de ejemplo
-- ====================

-- Insertar Usuarios
INSERT INTO Usuarios (nombre, apellido, email, fecha_registro) VALUES
('Juan', 'Pérez', 'juan.perez@email.com', '2023-01-15'),
('Ana', 'López', 'ana.lopez@email.com', '2023-02-20');

-- Insertar Libros
INSERT INTO Libros (titulo, autor, genero, año_publicacion) VALUES
('Cien Años de Soledad', 'Gabriel García Márquez', 'Novela', 1967),
('El Principito', 'Antoine de Saint-Exupéry', 'Fábula', 1943);

-- Insertar Préstamos
INSERT INTO Prestamos (id_usuario, id_libro, fecha_prestamo, fecha_devolucion) VALUES
(1, 1, '2023-03-01', '2023-03-15'),
(2, 2, '2023-03-05', NULL);

-- Insertar Multas
INSERT INTO Multas (id_prestamo, id_usuario, monto, fecha_multa, pagada) VALUES
(2, 2, 150.00, '2023-04-01', FALSE);
