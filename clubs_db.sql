-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-01-2026 a las 14:36:02
-- Versión del servidor: 10.4.6-MariaDB
-- Versión de PHP: 7.3.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `clubs_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clubes`
--

CREATE TABLE `clubes` (
  `club_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `deporte` varchar(100) NOT NULL,
  `ubicacion` varchar(150) DEFAULT NULL,
  `fecha_fundacion` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `clubes`
--

INSERT INTO `clubes` (`club_id`, `nombre`, `deporte`, `ubicacion`, `fecha_fundacion`) VALUES
(1, 'Real Madrid', 'Fútbol', 'Madrid, España', '1902-03-06'),
(2, 'Los Angeles Lakers', 'Baloncesto', 'Los Ángeles, USA', '1947-01-01'),
(3, 'Scuderia Ferrari', 'Automovilismo', 'Maranello, Italia', '1929-11-16'),
(4, 'All Blacks', 'Rugby', 'Wellington, Nueva Zelanda', '1892-01-01'),
(5, 'New York Yankees', 'Béisbol', 'Nueva York, USA', '1901-01-01'),
(6, 'Club Alpinista', 'Escalada', 'Chamonix, Francia', '1950-05-20'),
(7, 'Tiburones del Caribe', 'Natación', 'Cancún, México', '1995-08-12'),
(8, 'Águilas de Oro', 'Voleibol', 'Bogotá, Colombia', '2005-03-15'),
(9, 'Dragones del Ring', 'Boxeo', 'Las Vegas, USA', '1988-10-10'),
(10, 'Velocidad Pura', 'Ciclismo', 'Medellín, Colombia', '2012-06-30');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `miembros`
--

CREATE TABLE `miembros` (
  `miembro_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `telefono` varchar(50) DEFAULT NULL,
  `club_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `miembros`
--

INSERT INTO `miembros` (`miembro_id`, `nombre`, `apellido`, `email`, `telefono`, `club_id`) VALUES
(1, 'Juan', 'Pérez', 'juan.perez@email.com', '555-0101', 1),
(2, 'María', 'García', 'm.garcia@email.com', '555-0102', 2),
(3, 'Carlos', 'Sainz', 'carlos.s@email.com', '555-0103', 3),
(4, 'Arancha', 'Sánchez', 'arancha.v@email.com', '555-0104', 4),
(5, 'Luis', 'Hernández', 'luis.h@email.com', '555-0105', 5),
(6, 'Sofía', 'Martínez', 'sofia.m@email.com', '555-0106', 6),
(7, 'Diego', 'Forlán', 'diego.f@email.com', '555-0107', 7),
(8, 'Elena', 'Rivas', 'elena.r@email.com', '555-0108', 8),
(9, 'Roberto', 'Durán', 'manodepiedra@email.com', '555-0109', 9),
(10, 'Mariana', 'Pajón', 'mariana.p@email.com', '555-0110', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `__efmigrationshistory`
--

CREATE TABLE `__efmigrationshistory` (
  `MigrationId` varchar(150) NOT NULL,
  `ProductVersion` varchar(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clubes`
--
ALTER TABLE `clubes`
  ADD PRIMARY KEY (`club_id`);

--
-- Indices de la tabla `miembros`
--
ALTER TABLE `miembros`
  ADD PRIMARY KEY (`miembro_id`),
  ADD KEY `club_id` (`club_id`);

--
-- Indices de la tabla `__efmigrationshistory`
--
ALTER TABLE `__efmigrationshistory`
  ADD PRIMARY KEY (`MigrationId`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clubes`
--
ALTER TABLE `clubes`
  MODIFY `club_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `miembros`
--
ALTER TABLE `miembros`
  MODIFY `miembro_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `miembros`
--
ALTER TABLE `miembros`
  ADD CONSTRAINT `miembros_ibfk_1` FOREIGN KEY (`club_id`) REFERENCES `clubes` (`club_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
