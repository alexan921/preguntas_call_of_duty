-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 08-11-2025 a las 04:57:56
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `call_of_duty`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `armas`
--

CREATE TABLE `armas` (
  `id_arma` int(11) NOT NULL,
  `id_tipo` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `dano` int(11) NOT NULL,
  `municion_max` int(11) DEFAULT 0,
  `municion_total` int(11) DEFAULT 0,
  `cadencia` int(11) DEFAULT 0,
  `descripcion` text DEFAULT NULL,
  `precision_porcentaje` int(11) NOT NULL DEFAULT 0,
  `imagen` varchar(400) NOT NULL,
  `nivel_requerido` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `armas`
--

INSERT INTO `armas` (`id_arma`, `id_tipo`, `nombre`, `dano`, `municion_max`, `municion_total`, `cadencia`, `descripcion`, `precision_porcentaje`, `imagen`, `nivel_requerido`) VALUES
(1, 1, 'Puños Reforzados', 12, 0, 0, 120, 'Guantes acolchados que aumentan el daño cuerpo a cuerpo.', 92, 'assets/img/armas/puño/puño_reforzados.png', 1),
(2, 1, 'Puño Clásico', 10, 0, 0, 100, 'Puño básico de combate estándar.', 90, 'assets/img/armas/puño/Puño_clasico.png', 1),
(3, 1, 'Puño Metálico', 15, 0, 0, 90, 'Puño con refuerzos metálicos que inflige más daño.', 88, 'assets/img/armas/puño/Puño_Metalico.png', 1),
(4, 2, 'Desert Eagle', 45, 7, 35, 250, 'Pistola potente de alto retroceso y gran daño.', 80, 'assets/img/armas/pistola/desert_eagle.png', 2),
(5, 2, 'Glock 18', 20, 17, 85, 400, 'Pistola automática de alta cadencia y precisión media.', 70, 'assets/img/armas/pistola/Glock_18.png', 2),
(6, 2, 'M1911', 30, 8, 40, 280, 'Pistola clásica, confiable y equilibrada.', 75, 'assets/img/armas/pistola/M1911.png', 2),
(7, 3, 'AX-50', 90, 5, 20, 60, 'Rifle de francotirador de cerrojo con alta precisión.', 98, 'assets/img/armas/francotirador/AX_50.png', 4),
(8, 3, 'Barrett .50', 100, 5, 15, 40, 'Francotirador semiautomático de gran calibre.', 97, 'assets/img/armas/francotirador/Barrett_50.png', 4),
(9, 3, 'Dragunov', 85, 10, 30, 80, 'Rifle semiautomático con buena velocidad de disparo.', 94, 'assets/img/armas/francotirador/Dragunov.webp', 3),
(10, 4, 'M249 SAW', 45, 100, 300, 850, 'Ametralladora ligera con alta cadencia y buen control.', 65, 'assets/img/armas/ametralladora/M249_SAW.webp', 5),
(11, 4, 'PKM', 50, 100, 300, 800, 'Ametralladora pesada, daño alto y precisión media.', 60, 'assets/img/armas/ametralladora/PKM.webp', 5),
(12, 4, 'RPD', 40, 100, 300, 820, 'Ametralladora equilibrada con buen control y daño medio.', 62, 'assets/img/armas/ametralladora/RPD.webp', 5),
(13, 1, 'Puño de Kong', 10, 0, 0, 85, 'Es el puño de King Kong', 100, 'assets/img/armas/otros/Pu__o_de_Kong_1762056856.webp', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `avatar`
--

CREATE TABLE `avatar` (
  `id_avatar` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `url_imagen` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `avatar`
--

INSERT INTO `avatar` (`id_avatar`, `nombre`, `url_imagen`) VALUES
(1, 'Avatar 1', 'assets/img/avatar/avatar.jpg'),
(2, 'Avatar 2', 'assets/img/avatar/avatar2.png'),
(3, 'Avatar 3', 'assets/img/avatar/avatar3.png'),
(4, 'Avatar 4', 'assets/img/avatar/Avatar_4.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `desbloqueos`
--

CREATE TABLE `desbloqueos` (
  `id_desbloqueo` int(11) NOT NULL,
  `tipo_objeto` enum('arma','personaje','mapa') NOT NULL,
  `id_objeto` int(11) NOT NULL,
  `nivel_requerido` int(11) DEFAULT 0,
  `rango_requerido` int(11) DEFAULT NULL,
  `puntos_requeridos` int(11) DEFAULT 0,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estados_usuario`
--

CREATE TABLE `estados_usuario` (
  `id_estado` int(11) NOT NULL,
  `nombre_estado` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estados_usuario`
--

INSERT INTO `estados_usuario` (`id_estado`, `nombre_estado`) VALUES
(1, 'activo'),
(2, 'inactivo'),
(3, 'bloqueado'),
(4, 'baneado'),
(5, 'pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_acciones`
--

CREATE TABLE `historial_acciones` (
  `id_accion` int(11) NOT NULL,
  `id_admin` int(11) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `accion` varchar(100) DEFAULT NULL,
  `motivo` text DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `historial_acciones`
--

INSERT INTO `historial_acciones` (`id_accion`, `id_admin`, `id_usuario`, `accion`, `motivo`, `fecha`) VALUES
(22, 18, 19, 'inactivar', 'Inactivar al usuario', '2025-11-02 04:31:08'),
(23, 18, 19, 'activar', 'Activar al usuario', '2025-11-02 04:31:44'),
(24, 18, 22, 'inactivar', 'Inactivar al usuario', '2025-11-03 01:02:01'),
(25, 18, 22, 'activar', 'Activar al usuario', '2025-11-03 01:05:07');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_dano`
--

CREATE TABLE `historial_dano` (
  `id_dano` int(11) NOT NULL,
  `id_partida` int(11) DEFAULT NULL,
  `id_atacante` int(11) DEFAULT NULL,
  `id_victima` int(11) DEFAULT NULL,
  `id_arma` int(11) DEFAULT NULL,
  `id_zona` int(11) DEFAULT NULL,
  `dano_aplicado` int(11) DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `historial_dano`
--

INSERT INTO `historial_dano` (`id_dano`, `id_partida`, `id_atacante`, `id_victima`, `id_arma`, `id_zona`, `dano_aplicado`, `fecha`) VALUES
(224, 1, 20, 22, 1, 1, 18, '2025-11-02 04:25:47'),
(225, 1, 22, 20, 1, 1, 18, '2025-11-02 04:25:54'),
(226, 1, 19, 20, 1, 1, 18, '2025-11-02 04:26:00'),
(227, 1, 22, 20, 1, 1, 18, '2025-11-02 04:26:12'),
(228, 1, 22, 19, 1, 1, 18, '2025-11-02 04:26:15'),
(229, 1, 22, 20, 1, 1, 18, '2025-11-02 04:26:18'),
(230, 1, 22, 20, 1, 1, 18, '2025-11-02 04:26:23'),
(231, 1, 22, 20, 1, 1, 18, '2025-11-02 04:26:27'),
(232, 1, 22, 19, 1, 1, 18, '2025-11-02 04:26:31'),
(233, 1, 22, 19, 1, 1, 18, '2025-11-02 04:26:35'),
(234, 1, 22, 19, 1, 1, 18, '2025-11-02 04:26:38'),
(235, 1, 22, 19, 1, 1, 18, '2025-11-02 04:26:44'),
(236, 1, 22, 19, 1, 1, 18, '2025-11-02 04:26:47'),
(237, 1, 19, 20, 1, 1, 18, '2025-11-02 04:26:55'),
(238, 1, 20, 22, 1, 1, 18, '2025-11-02 04:27:01'),
(239, 1, 19, 22, 1, 1, 18, '2025-11-02 18:13:02'),
(240, 1, 19, 22, 1, 1, 18, '2025-11-02 18:13:08'),
(241, 1, 19, 22, 1, 1, 18, '2025-11-02 18:13:12'),
(242, 1, 19, 22, 1, 1, 18, '2025-11-02 18:13:20'),
(243, 1, 19, 22, 1, 1, 18, '2025-11-02 18:13:25'),
(244, 1, 19, 22, 1, 1, 18, '2025-11-02 18:13:31'),
(245, 1, 22, 19, 1, 1, 18, '2025-11-02 18:13:51'),
(246, 1, 19, 22, 1, 1, 18, '2025-11-02 18:42:58'),
(247, 1, 19, 22, 1, 1, 18, '2025-11-02 18:43:04'),
(248, 1, 19, 22, 1, 1, 18, '2025-11-02 18:43:11'),
(249, 1, 19, 22, 1, 1, 18, '2025-11-02 18:44:29'),
(250, 1, 19, 22, 1, 1, 18, '2025-11-02 18:44:40'),
(251, 1, 22, 19, 1, 1, 18, '2025-11-02 19:18:58'),
(252, 1, 19, 22, 1, 1, 18, '2025-11-02 19:19:12'),
(253, 1, 22, 19, 9, 1, 128, '2025-11-02 19:19:27'),
(254, 1, 22, 19, 1, 1, 18, '2025-11-02 19:19:36'),
(255, 1, 22, 19, 1, 1, 18, '2025-11-02 19:19:48'),
(256, 1, 22, 19, 1, 1, 18, '2025-11-02 19:21:54'),
(257, 1, 22, 19, 1, 1, 18, '2025-11-02 19:23:54'),
(258, 1, 22, 19, 1, 1, 18, '2025-11-02 19:24:00'),
(259, 1, 22, 19, 1, 1, 18, '2025-11-02 19:24:07'),
(260, 1, 22, 19, 13, 1, 15, '2025-11-02 19:24:15'),
(261, 1, 22, 19, 9, 1, 128, '2025-11-02 19:24:25'),
(262, 1, 19, 22, 1, 1, 18, '2025-11-02 19:24:38'),
(263, 1, 22, 19, 8, 1, 150, '2025-11-03 00:58:30'),
(264, 1, 19, 22, 8, 1, 150, '2025-11-03 00:58:52'),
(265, 1, 19, 22, 1, 1, 18, '2025-11-03 00:59:05'),
(266, 1, 19, 22, 1, 1, 18, '2025-11-03 00:59:17'),
(267, 16, 19, 22, 1, 1, 18, '2025-11-03 17:28:43'),
(268, 16, 22, 19, 1, 1, 18, '2025-11-03 17:28:49'),
(269, 16, 22, 19, 1, 1, 18, '2025-11-03 17:28:53'),
(270, 16, 22, 19, 1, 1, 18, '2025-11-03 17:29:06'),
(271, 16, 22, 19, 1, 1, 18, '2025-11-03 17:29:12'),
(272, 16, 22, 19, 1, 1, 18, '2025-11-03 17:29:17'),
(273, 16, 22, 19, 1, 1, 18, '2025-11-03 17:29:21'),
(274, 16, 19, 22, 1, 1, 18, '2025-11-03 17:29:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mapas`
--

CREATE TABLE `mapas` (
  `id_mapa` int(11) NOT NULL,
  `nombre_mapa` varchar(50) NOT NULL,
  `modo_juego` enum('BR','DE') NOT NULL,
  `imagen_preview` varchar(400) NOT NULL,
  `descripcion` text NOT NULL,
  `nivel_minimo` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mapas`
--

INSERT INTO `mapas` (`id_mapa`, `nombre_mapa`, `modo_juego`, `imagen_preview`, `descripcion`, `nivel_minimo`) VALUES
(1, 'Isolated', 'BR', 'assets/img/mapa_br/isolated.png', 'es un mapa de Battle Royale para el modo de juego de Call of Duty: Mobile, conocido por ser un mapa original del juego que combina áreas de otros mapas de la saga con localizaciones únicas y exclusivas', 1),
(2, 'Blackout', 'BR', 'assets/img/mapa_br/blackout.png', 'modo de juego de Battle Royale incluido en Call of Duty: Black Ops 4 y en Call of Duty: Mobile, que combina el combate característico de Black Ops con el mapa más grande de la historia de Call of Duty hasta la fecha', 2),
(3, 'Alcatraz', 'BR', 'assets/img/mapa_br/alcatraz.png', 'el mapa para el modo Blackout en Call of Duty: Black Ops 4 y el modo de juego de reaparición rápida en Call of Duty: Mobile', 3),
(4, 'Nuketown', 'DE', 'assets/img/mapa_de/nuketown.png', 'es un mapa de multijugador icónico y pequeño de la serie Call of Duty, ambientado en una ciudad de pruebas nucleares de los años 50 en el desierto de Nevada', 1),
(5, 'Crossfire', 'DE', 'assets/img/mapa_de/crossfire.png', 'el mapa multijugador de Call of Duty y el juego de disparos en primera persona (FPS) Crossfire.', 2),
(6, 'Firing Range', 'DE', 'assets/img/mapa_de/firing_range.png', 'es un mapa clásico de Call of Duty ambientado en un campo de entrenamiento militar, reconocido por su diseño equilibrado con tres carriles principales y numerosos puntos de cobertura.', 3),
(12, 'Raid', 'DE', 'assets/img/mapa_de/Raid_1762055498.jpg', 'es un paraíso para los francotiradores y perfecto para las armas de largo alcance.', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `niveles`
--

CREATE TABLE `niveles` (
  `id_nivel` int(11) NOT NULL,
  `nombre_nivel` varchar(100) NOT NULL,
  `puntos_requeridos` int(11) NOT NULL DEFAULT 0,
  `img_nivel` varchar(400) NOT NULL,
  `id_rango` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `niveles`
--

INSERT INTO `niveles` (`id_nivel`, `nombre_nivel`, `puntos_requeridos`, `img_nivel`, `id_rango`) VALUES
(1, 'Principiante Oro-1', 0, 'assets/img/niveles/oro1.png', NULL),
(2, 'Principiante Platino-2', 250, 'assets/img/niveles/platino2.png', NULL),
(3, 'Intermedio Diamante-1', 500, 'assets/img/niveles/diamante1.png', NULL),
(4, 'Intermedio Heroico-2', 750, 'assets/img/niveles/heroico2.png', NULL),
(5, 'Avanzado Maestro-3', 1000, 'assets/img/niveles/maestro3.png', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `partidas`
--

CREATE TABLE `partidas` (
  `id_partida` int(11) NOT NULL,
  `id_mapa` int(11) NOT NULL,
  `modo_juego` enum('BR','DE') NOT NULL,
  `estado` enum('esperando','en_curso','finalizada') DEFAULT 'esperando',
  `jugadores_max` int(11) NOT NULL,
  `nivel_minimo` int(11) NOT NULL,
  `nivel_maximo` int(11) NOT NULL,
  `rango_minimo` int(11) NOT NULL,
  `rango_maximo` int(11) NOT NULL,
  `fecha_inicio` datetime DEFAULT NULL,
  `fecha_fin` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `partidas`
--

INSERT INTO `partidas` (`id_partida`, `id_mapa`, `modo_juego`, `estado`, `jugadores_max`, `nivel_minimo`, `nivel_maximo`, `rango_minimo`, `rango_maximo`, `fecha_inicio`, `fecha_fin`) VALUES
(1, 1, 'BR', 'esperando', 5, 0, 0, 0, 0, NULL, NULL),
(2, 1, 'BR', 'esperando', 5, 0, 0, 0, 0, '2025-11-01 20:50:51', NULL),
(3, 1, 'BR', 'esperando', 5, 0, 0, 0, 0, '2025-11-01 20:50:51', NULL),
(4, 1, 'BR', 'esperando', 5, 0, 0, 0, 0, '2025-11-01 20:50:51', NULL),
(5, 1, 'BR', 'esperando', 5, 0, 0, 0, 0, '2025-11-01 20:50:51', NULL),
(6, 2, 'BR', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(7, 2, 'BR', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(8, 2, 'BR', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(9, 2, 'BR', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(10, 2, 'BR', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(11, 3, 'BR', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(12, 3, 'BR', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(13, 3, 'BR', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(14, 3, 'BR', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(15, 3, 'BR', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(16, 4, 'DE', 'esperando', 5, 0, 0, 0, 0, NULL, NULL),
(17, 4, 'DE', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(18, 4, 'DE', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(19, 4, 'DE', 'esperando', 5, 0, 0, 0, 0, '2025-11-01 20:50:51', NULL),
(20, 4, 'DE', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(21, 5, 'DE', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(22, 5, 'DE', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(23, 5, 'DE', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(24, 5, 'DE', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(25, 5, 'DE', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(26, 6, 'BR', 'esperando', 5, 1, 5, 1, 3, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(27, 6, 'DE', 'esperando', 5, 0, 0, 0, 0, '2025-11-01 20:50:51', NULL),
(28, 6, 'DE', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(29, 6, 'DE', 'esperando', 5, 0, 0, 0, 0, '2025-11-01 20:50:51', NULL),
(30, 6, 'DE', 'esperando', 5, 1, 5, 1, 3, '2025-11-01 20:50:51', NULL),
(148, 12, 'DE', 'esperando', 5, 0, 0, 0, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `partida_jugadores`
--

CREATE TABLE `partida_jugadores` (
  `id_partida_jugadores` int(11) NOT NULL,
  `id_partida` int(11) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `id_personaje` int(11) NOT NULL,
  `id_arma` int(11) NOT NULL,
  `salud_actual` int(11) DEFAULT 100,
  `estado` enum('vivo','eliminado','desconectado') NOT NULL,
  `kills` int(11) DEFAULT 0,
  `puntos` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `partida_jugadores`
--

INSERT INTO `partida_jugadores` (`id_partida_jugadores`, `id_partida`, `id_usuario`, `id_personaje`, `id_arma`, `salud_actual`, `estado`, `kills`, `puntos`) VALUES
(233, 1, 22, 1, 1, 100, 'vivo', 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_logs`
--

CREATE TABLE `password_reset_logs` (
  `id` int(11) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `ubicacion` varchar(255) DEFAULT 'Desconocida',
  `success` tinyint(1) DEFAULT NULL,
  `fecha` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `password_reset_logs`
--

INSERT INTO `password_reset_logs` (`id`, `email`, `id_usuario`, `ip`, `user_agent`, `ubicacion`, `success`, `fecha`) VALUES
(6, 'juanestebank7@gmail.com', 19, '::1', NULL, 'Desconocida', 1, '2025-10-25 12:10:20'),
(7, 'juanestebank7@gmail.com', 19, '::1', NULL, 'Desconocida', 1, '2025-10-25 12:12:23'),
(8, 'juanestebank7@gmail.com', 19, '::1', NULL, 'Desconocida', 1, '2025-10-25 23:01:00'),
(9, 'juanestebank7@gmail.com', 19, '::1', NULL, 'Desconocida', 1, '2025-10-25 23:01:41'),
(10, 'alex@gmail.com', 21, '::1', NULL, 'Desconocida', 1, '2025-10-27 09:55:33'),
(11, 'juanestebank7@gmail.com', 19, '::1', NULL, 'Desconocida', 1, '2025-11-01 23:22:37'),
(12, 'juanestebank7@gmail.com', 19, '::1', NULL, 'Desconocida', 1, '2025-11-01 23:23:35'),
(13, 'juanestebank7@gmail.com', 19, '::1', NULL, 'Desconocida', 1, '2025-11-02 20:03:42'),
(14, 'juanestebank7@gmail.com', 19, '::1', NULL, 'Desconocida', 1, '2025-11-02 20:04:36'),
(15, 'juanestebank7@gmail.com', 19, '::1', NULL, 'Desconocida', 1, '2025-11-04 18:27:49');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `expires_at` datetime NOT NULL,
  `used` tinyint(1) DEFAULT 0,
  `ip_request` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`id`, `id_usuario`, `token_hash`, `created_at`, `expires_at`, `used`, `ip_request`, `user_agent`) VALUES
(5, 19, '7360aae348f8afcc1264231317cc0ecdfa4c3d1791b399112bfceb0dd35d5283', '2025-10-25 19:10:20', '2025-10-25 20:10:20', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 OPR/122.0.0.0'),
(6, 19, '8b573bcb3b8cdf60f4cf8ddd947e461d6ad9ae57931ea9088203f376dbc8b6d7', '2025-10-26 05:01:00', '2025-10-26 06:01:00', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 OPR/122.0.0.0'),
(7, 21, 'c0cbb585ac07fb2c112a0289efe32ba28c4c35c238de7f6a267f0dc880929dc5', '2025-10-27 15:55:33', '2025-10-27 16:55:33', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36'),
(8, 19, '58cb3b0d532df3e83864dd4dd9b430224e90edadafd72107f13fa7db6d5b6185', '2025-11-02 05:22:37', '2025-11-02 06:22:37', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 OPR/122.0.0.0'),
(9, 19, '7af794b1c01519c95484e16e058db8decce8705713fedfb19835b9bcce81c20c', '2025-11-03 02:03:42', '2025-11-03 03:03:42', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0'),
(10, 19, 'f361d2ed42211ffe4d2d6bafa1d458db19413e2b1a4eb92c174cb39ed529c384', '2025-11-05 00:27:49', '2025-11-05 01:27:49', 0, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 OPR/122.0.0.0');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personajes`
--

CREATE TABLE `personajes` (
  `id_personaje` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text NOT NULL,
  `imagen` varchar(400) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `personajes`
--

INSERT INTO `personajes` (`id_personaje`, `nombre`, `descripcion`, `imagen`) VALUES
(1, 'Ghost', 'Soldado británico de élite, famoso por su máscara de calavera y sigilo', 'assets/img/pj/ghost.webp'),
(2, 'Hidora Kai', 'Villano japonés, líder criminal ambicioso y despiadado', 'assets/img/pj/hidora_kai.webp'),
(3, 'Outrider', 'Francotiradora cubana experta en rastreo y combate con arco', 'assets/img/pj/outrider.webp');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `preguntas_login`
--

CREATE TABLE `preguntas_login` (
  `id_pregunta` int(11) NOT NULL,
  `pregunta` text NOT NULL,
  `opcion1` varchar(255) NOT NULL,
  `opcion2` varchar(255) NOT NULL,
  `opcion3` varchar(255) NOT NULL,
  `respuesta_correcta` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `preguntas_login`
--

INSERT INTO `preguntas_login` (`id_pregunta`, `pregunta`, `opcion1`, `opcion2`, `opcion3`, `respuesta_correcta`) VALUES
(1, '¿Qué es React?', 'Una librería de JavaScript para construir interfaces', 'Una base de datos NoSQL', 'Un servidor web', 1),
(2, '¿Qué hook se usa para manejar el estado en componentes funcionales?', 'useState', 'setInterval', 'useVar', 1),
(3, '¿Qué es JSX?', 'Una extensión de HTML', 'Una extensión de JavaScript que permite mezclar HTML con JS', 'Un archivo XML', 2),
(4, '¿Cómo se crea un componente funcional?', 'function MiComponente() {}', 'new Component()', 'HTML.createComponent()', 1),
(5, '¿Qué hook se utiliza para manejar efectos secundarios en componentes?', 'useEffect', 'useQuery', 'useFetch', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `puntos`
--

CREATE TABLE `puntos` (
  `id_punto` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `tipo_evento` enum('kill','victoria','headshot') NOT NULL DEFAULT 'kill',
  `cantidad` int(11) NOT NULL DEFAULT 0,
  `fecha_puntos_obtenidos` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `puntos_partida`
--

CREATE TABLE `puntos_partida` (
  `id_puntos_partida` int(11) NOT NULL,
  `id_partida` int(11) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `puntos_dano` int(11) DEFAULT 0,
  `puntos_kills` int(11) DEFAULT 0,
  `puntos_victoria` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rangos`
--

CREATE TABLE `rangos` (
  `id_rango` int(11) NOT NULL,
  `nombre_rango` varchar(50) NOT NULL,
  `nivel_minimo` int(11) NOT NULL,
  `nivel_maximo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rangos`
--

INSERT INTO `rangos` (`id_rango`, `nombre_rango`, `nivel_minimo`, `nivel_maximo`) VALUES
(1, 'Principiante', 1, 2),
(2, 'Intermedio', 3, 4),
(3, 'Avanzado', 5, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reporte_partidas`
--

CREATE TABLE `reporte_partidas` (
  `id_reporte` int(11) NOT NULL,
  `id_partida` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_mapa` int(11) NOT NULL,
  `modo_juego` enum('BR','DE') DEFAULT 'BR',
  `resultado` enum('victoria','derrota','empate','abandono') DEFAULT 'derrota',
  `kills` int(11) DEFAULT 0,
  `dano_causado` int(11) DEFAULT 0,
  `dano_recibido` int(11) DEFAULT 0,
  `tiros_cabeza` int(11) DEFAULT 0,
  `puntos_obtenidos` int(11) DEFAULT 0,
  `nivel_al_jugar` int(11) DEFAULT NULL,
  `duracion_segundos` int(11) DEFAULT 0,
  `fecha_partida` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reporte_partidas`
--

INSERT INTO `reporte_partidas` (`id_reporte`, `id_partida`, `id_usuario`, `id_mapa`, `modo_juego`, `resultado`, `kills`, `dano_causado`, `dano_recibido`, `tiros_cabeza`, `puntos_obtenidos`, `nivel_al_jugar`, `duracion_segundos`, `fecha_partida`) VALUES
(50, 1, 22, 1, 'BR', 'victoria', 2, 198, 18, 0, 141, 1, 60, '2025-11-01 23:26:47'),
(51, 1, 19, 1, 'BR', 'derrota', 1, 36, 108, 0, 70, 1, 60, '2025-11-01 23:26:55'),
(52, 1, 20, 1, 'BR', 'derrota', 0, 36, 126, 0, 50, 1, 60, '2025-11-01 23:27:01'),
(53, 1, 19, 1, 'BR', 'victoria', 1, 144, 108, 0, 121, 1, 60, '2025-11-02 13:13:31'),
(54, 1, 22, 1, 'BR', 'derrota', 0, 216, 144, 0, 52, 1, 60, '2025-11-02 13:13:51'),
(55, 1, 19, 1, 'BR', 'victoria', 1, 252, 144, 0, 122, 1, 60, '2025-11-02 14:19:13'),
(56, 1, 22, 1, 'BR', 'victoria', 1, 613, 252, 0, 125, 1, 60, '2025-11-02 14:24:25'),
(57, 1, 19, 1, 'BR', 'derrota', 0, 270, 523, 0, 49, 1, 60, '2025-11-02 14:24:38'),
(58, 1, 22, 1, 'BR', 'victoria', 1, 763, 270, 0, 126, 1, 60, '2025-11-02 19:58:30'),
(59, 16, 22, 4, 'DE', 'victoria', 1, 108, 18, 0, 121, 1, 60, '2025-11-03 12:29:21'),
(60, 16, 19, 4, 'DE', 'derrota', 0, 36, 108, 0, 50, 1, 60, '2025-11-03 12:29:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id_rol` int(11) NOT NULL,
  `nombre_rol` varchar(50) DEFAULT NULL,
  `descripcion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre_rol`, `descripcion`) VALUES
(1, 'admin', 'El Administrador (Admin) es el usuario con máximos privilegios dentro del sistema del videojuego. Su función principal es gestionar, supervisar y mantener el correcto funcionamiento del entorno del juego, tanto a nivel técnico como comunitario. Este rol garantiza la estabilidad, seguridad y equidad del sistema, además de coordinar la gestión de usuarios, contenido y datos internos del proyecto.'),
(2, 'player', 'El Usuario es el núcleo del videojuego: la persona que interactúa directamente con la experiencia creada por el equipo de desarrollo. Su función principal es participar activamente en el entorno del juego, explorando, compitiendo o colaborando según las mecánicas establecidas. Cada usuario contribuye al crecimiento de la comunidad y al dinamismo del proyecto.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipos_arma`
--

CREATE TABLE `tipos_arma` (
  `id_tipo` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipos_arma`
--

INSERT INTO `tipos_arma` (`id_tipo`, `nombre`) VALUES
(1, 'Puño'),
(2, 'Pistola'),
(3, 'Francotirador'),
(4, 'Ametralladora');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre_usuario` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `id_avatar` int(11) DEFAULT NULL,
  `puntos_totales` int(11) NOT NULL DEFAULT 0,
  `id_nivel` int(11) NOT NULL DEFAULT 1,
  `id_rango` int(11) NOT NULL DEFAULT 1,
  `id_rol` int(11) DEFAULT 2,
  `ultimo_inicio_sesion` datetime DEFAULT NULL,
  `id_personaje` int(11) DEFAULT NULL,
  `id_arma` int(11) DEFAULT NULL,
  `id_estado` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre_usuario`, `email`, `contrasena`, `id_avatar`, `puntos_totales`, `id_nivel`, `id_rango`, `id_rol`, `ultimo_inicio_sesion`, `id_personaje`, `id_arma`, `id_estado`) VALUES
(18, 'Alejandro', 'jose@gmail.com', '$2y$10$C8hmKlWXvjRUE31uk0HfWOiPMBcI2aiD2bmreX6enrXe23B1pGRx6', NULL, 0, 1, 1, 1, '2025-11-02 20:01:35', NULL, NULL, 1),
(19, 'Mono', 'juanestebank7@gmail.com', '$2y$10$ZGWN.JMp9fRHXvhZKWj2suNLFfaP.4.tPQYWws8uwbquEJbAhPgEa', 4, 966, 4, 2, 2, '2025-11-04 18:21:21', 2, 2, 1),
(20, 'Miguel', 'Miguel@gmail.com', '$2y$10$7OwlFyWfSxnoA3HRGUYNhe.kOX9TB.0U9Tpm89B6NQEOQvGr/4WW.', 2, 413, 2, 1, 2, '2025-11-01 22:36:46', 1, 13, 1),
(22, 'alex921', 'alex@gmail.com', '$2y$10$aG6apdRSuz521.XC61Drne1zzv0Aj9r9PEHcfZlN5aEu0tsLc2cg6', 1, 1054, 5, 3, 2, '2025-11-07 22:55:27', 1, 3, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `zonas_dano`
--

CREATE TABLE `zonas_dano` (
  `id_zona` int(11) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `multiplicador` decimal(3,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `zonas_dano`
--

INSERT INTO `zonas_dano` (`id_zona`, `nombre`, `multiplicador`) VALUES
(1, 'Cabeza', 1.50),
(2, 'Torso', 1.00),
(3, 'Piernas', 0.80);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `armas`
--
ALTER TABLE `armas`
  ADD PRIMARY KEY (`id_arma`),
  ADD KEY `armas_ibfk_1` (`id_tipo`);

--
-- Indices de la tabla `avatar`
--
ALTER TABLE `avatar`
  ADD PRIMARY KEY (`id_avatar`);

--
-- Indices de la tabla `desbloqueos`
--
ALTER TABLE `desbloqueos`
  ADD PRIMARY KEY (`id_desbloqueo`),
  ADD KEY `desbloqueos_ibfk_1` (`id_objeto`),
  ADD KEY `nivel_requerido` (`nivel_requerido`),
  ADD KEY `rango_requerido` (`rango_requerido`);

--
-- Indices de la tabla `estados_usuario`
--
ALTER TABLE `estados_usuario`
  ADD PRIMARY KEY (`id_estado`);

--
-- Indices de la tabla `historial_acciones`
--
ALTER TABLE `historial_acciones`
  ADD PRIMARY KEY (`id_accion`),
  ADD KEY `historial_acciones_ibfk_1` (`id_admin`),
  ADD KEY `historial_acciones_ibfk_2` (`id_usuario`);

--
-- Indices de la tabla `historial_dano`
--
ALTER TABLE `historial_dano`
  ADD PRIMARY KEY (`id_dano`),
  ADD KEY `id_partida` (`id_partida`),
  ADD KEY `id_arma` (`id_arma`),
  ADD KEY `id_zona` (`id_zona`),
  ADD KEY `id_atacante` (`id_atacante`),
  ADD KEY `id_victima` (`id_victima`);

--
-- Indices de la tabla `mapas`
--
ALTER TABLE `mapas`
  ADD PRIMARY KEY (`id_mapa`);

--
-- Indices de la tabla `niveles`
--
ALTER TABLE `niveles`
  ADD PRIMARY KEY (`id_nivel`),
  ADD KEY `fk_niveles_rangos` (`id_rango`);

--
-- Indices de la tabla `partidas`
--
ALTER TABLE `partidas`
  ADD PRIMARY KEY (`id_partida`),
  ADD KEY `id_mapa` (`id_mapa`);

--
-- Indices de la tabla `partida_jugadores`
--
ALTER TABLE `partida_jugadores`
  ADD PRIMARY KEY (`id_partida_jugadores`),
  ADD KEY `id_partida` (`id_partida`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_personaje` (`id_personaje`),
  ADD KEY `id_arma` (`id_arma`);

--
-- Indices de la tabla `password_reset_logs`
--
ALTER TABLE `password_reset_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `personajes`
--
ALTER TABLE `personajes`
  ADD PRIMARY KEY (`id_personaje`);

--
-- Indices de la tabla `preguntas_login`
--
ALTER TABLE `preguntas_login`
  ADD PRIMARY KEY (`id_pregunta`);

--
-- Indices de la tabla `puntos`
--
ALTER TABLE `puntos`
  ADD PRIMARY KEY (`id_punto`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `puntos_partida`
--
ALTER TABLE `puntos_partida`
  ADD PRIMARY KEY (`id_puntos_partida`),
  ADD UNIQUE KEY `unique_partida_usuario` (`id_partida`,`id_usuario`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `rangos`
--
ALTER TABLE `rangos`
  ADD PRIMARY KEY (`id_rango`);

--
-- Indices de la tabla `reporte_partidas`
--
ALTER TABLE `reporte_partidas`
  ADD PRIMARY KEY (`id_reporte`),
  ADD KEY `id_partida` (`id_partida`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_mapa` (`id_mapa`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `tipos_arma`
--
ALTER TABLE `tipos_arma`
  ADD PRIMARY KEY (`id_tipo`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `nombre_usuario` (`nombre_usuario`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `id_estado` (`id_estado`),
  ADD KEY `id_nivel` (`id_nivel`),
  ADD KEY `id_rango` (`id_rango`),
  ADD KEY `id_personaje` (`id_personaje`),
  ADD KEY `id_armas` (`id_arma`),
  ADD KEY `fk_usuarios_avatar` (`id_avatar`),
  ADD KEY `idx_nombre_usuario` (`nombre_usuario`),
  ADD KEY `idx_id_rol` (`id_rol`);

--
-- Indices de la tabla `zonas_dano`
--
ALTER TABLE `zonas_dano`
  ADD PRIMARY KEY (`id_zona`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `armas`
--
ALTER TABLE `armas`
  MODIFY `id_arma` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `avatar`
--
ALTER TABLE `avatar`
  MODIFY `id_avatar` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `desbloqueos`
--
ALTER TABLE `desbloqueos`
  MODIFY `id_desbloqueo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `estados_usuario`
--
ALTER TABLE `estados_usuario`
  MODIFY `id_estado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `historial_acciones`
--
ALTER TABLE `historial_acciones`
  MODIFY `id_accion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `historial_dano`
--
ALTER TABLE `historial_dano`
  MODIFY `id_dano` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=275;

--
-- AUTO_INCREMENT de la tabla `mapas`
--
ALTER TABLE `mapas`
  MODIFY `id_mapa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `niveles`
--
ALTER TABLE `niveles`
  MODIFY `id_nivel` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `partidas`
--
ALTER TABLE `partidas`
  MODIFY `id_partida` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=149;

--
-- AUTO_INCREMENT de la tabla `partida_jugadores`
--
ALTER TABLE `partida_jugadores`
  MODIFY `id_partida_jugadores` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=234;

--
-- AUTO_INCREMENT de la tabla `password_reset_logs`
--
ALTER TABLE `password_reset_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `personajes`
--
ALTER TABLE `personajes`
  MODIFY `id_personaje` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `preguntas_login`
--
ALTER TABLE `preguntas_login`
  MODIFY `id_pregunta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `puntos`
--
ALTER TABLE `puntos`
  MODIFY `id_punto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `puntos_partida`
--
ALTER TABLE `puntos_partida`
  MODIFY `id_puntos_partida` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rangos`
--
ALTER TABLE `rangos`
  MODIFY `id_rango` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `reporte_partidas`
--
ALTER TABLE `reporte_partidas`
  MODIFY `id_reporte` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `tipos_arma`
--
ALTER TABLE `tipos_arma`
  MODIFY `id_tipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `zonas_dano`
--
ALTER TABLE `zonas_dano`
  MODIFY `id_zona` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `armas`
--
ALTER TABLE `armas`
  ADD CONSTRAINT `armas_ibfk_1` FOREIGN KEY (`id_tipo`) REFERENCES `tipos_arma` (`id_tipo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `desbloqueos`
--
ALTER TABLE `desbloqueos`
  ADD CONSTRAINT `desbloqueos_ibfk_1` FOREIGN KEY (`id_objeto`) REFERENCES `armas` (`id_arma`) ON DELETE CASCADE,
  ADD CONSTRAINT `desbloqueos_ibfk_2` FOREIGN KEY (`nivel_requerido`) REFERENCES `niveles` (`id_nivel`),
  ADD CONSTRAINT `desbloqueos_ibfk_3` FOREIGN KEY (`rango_requerido`) REFERENCES `rangos` (`id_rango`);

--
-- Filtros para la tabla `historial_acciones`
--
ALTER TABLE `historial_acciones`
  ADD CONSTRAINT `historial_acciones_ibfk_1` FOREIGN KEY (`id_admin`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE,
  ADD CONSTRAINT `historial_acciones_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `historial_dano`
--
ALTER TABLE `historial_dano`
  ADD CONSTRAINT `historial_dano_ibfk_1` FOREIGN KEY (`id_partida`) REFERENCES `partidas` (`id_partida`),
  ADD CONSTRAINT `historial_dano_ibfk_2` FOREIGN KEY (`id_arma`) REFERENCES `armas` (`id_arma`),
  ADD CONSTRAINT `historial_dano_ibfk_3` FOREIGN KEY (`id_zona`) REFERENCES `zonas_dano` (`id_zona`),
  ADD CONSTRAINT `historial_dano_ibfk_4` FOREIGN KEY (`id_atacante`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `historial_dano_ibfk_5` FOREIGN KEY (`id_victima`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `niveles`
--
ALTER TABLE `niveles`
  ADD CONSTRAINT `fk_niveles_rangos` FOREIGN KEY (`id_rango`) REFERENCES `rangos` (`id_rango`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `partidas`
--
ALTER TABLE `partidas`
  ADD CONSTRAINT `partidas_ibfk_1` FOREIGN KEY (`id_mapa`) REFERENCES `mapas` (`id_mapa`);

--
-- Filtros para la tabla `partida_jugadores`
--
ALTER TABLE `partida_jugadores`
  ADD CONSTRAINT `partida_jugadores_ibfk_1` FOREIGN KEY (`id_partida`) REFERENCES `partidas` (`id_partida`),
  ADD CONSTRAINT `partida_jugadores_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `partida_jugadores_ibfk_3` FOREIGN KEY (`id_personaje`) REFERENCES `personajes` (`id_personaje`),
  ADD CONSTRAINT `partida_jugadores_ibfk_4` FOREIGN KEY (`id_arma`) REFERENCES `armas` (`id_arma`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
