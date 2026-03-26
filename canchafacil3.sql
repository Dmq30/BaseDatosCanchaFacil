-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 26-03-2026 a las 15:23:06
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
-- Base de datos: `canchafacil3`
--

DELIMITER $$
--
-- Procedimientos
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `actualizar_reserva` (IN `p_codigo` INT, IN `p_cancha` INT, IN `p_precio` INT, IN `p_usuario` INT, IN `p_estado` ENUM('Pendiente','Confirmada','Cancelada'), IN `p_fecha` DATETIME)   BEGIN
    UPDATE reservas
    SET
        copia_Cancha = p_cancha,
        copia_Precio = p_precio,
        copia_User   = p_usuario,
        estado_Reserva = p_estado,
        f_Reserva = p_fecha
    WHERE codigo_Reserva = p_codigo;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `consultar_reserva` ()   BEGIN

SELECT
    r.codigo_Reserva,
    u.Nombre,
    u.Apellido,
    u.Correo,
    c.nom_Cancha,
    e.direccion_Est AS establecimiento,
    r.f_Reserva,
    r.estado_Reserva AS estado
FROM reservas r
INNER JOIN datos_user u  ON r.copia_User   = u.id_User
INNER JOIN cancha c      ON r.copia_Cancha = c.codigo_Cancha
INNER JOIN establecimiento e ON c.copia_Est = e.codigo_Est
ORDER BY r.f_Reserva;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `crear_reserva` (IN `p_copia_cancha` INT, IN `p_fecha_reserva` DATETIME, IN `p_copia_precio` INT, IN `p_copia_user` INT, IN `p_estado_reserva` INT)   BEGIN

INSERT INTO reservas(
    copia_cancha,
    f_Reserva,
    copia_Precio,
    copia_User,
    estado_Reserva
)

VALUES(
    p_copia_cancha,
    p_fecha_reserva,
    p_copia_precio,
    p_copia_user,
    p_estado_reserva
);

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listar_canchas_disponibles` (IN `p_codigo_est` INT)   BEGIN
    SELECT
        c.codigo_Cancha,
        c.nom_Cancha,
        c.estado_Cancha,
        c.Capacidad
    FROM cancha c
    WHERE c.copia_Est = p_codigo_est
      AND c.estado_Cancha = 'Disponible'
    ORDER BY c.nom_Cancha;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listar_pagos` ()   BEGIN
    SELECT
        p.codigo_Pago,
        p.copia_Reserva,
        CONCAT(u.Nombre, ' ', u.Apellido) AS cliente,
        u.Correo,
        p.metodo_Pago,
        p.fh_Pago
    FROM pagos p
    INNER JOIN reservas r ON p.copia_Reserva = r.codigo_Reserva
    INNER JOIN datos_user u ON r.copia_User = u.id_User
    ORDER BY p.fh_Pago DESC;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auditoria`
--

CREATE TABLE `auditoria` (
  `id_auditoria` int(11) NOT NULL,
  `id_rol` int(11) DEFAULT NULL,
  `accion` varchar(250) DEFAULT NULL,
  `fecha` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `audi_horario`
--

CREATE TABLE `audi_horario` (
  `id_audi` int(11) NOT NULL,
  `accion` varchar(266) DEFAULT NULL,
  `fecha` datetime DEFAULT NULL,
  `id_horario` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `audi_horario`
--

INSERT INTO `audi_horario` (`id_audi`, `accion`, `fecha`, `id_horario`) VALUES
(1, 'UPDATE', '2026-03-26 07:14:11', NULL),
(2, 'UPDATE', '2026-03-26 07:14:11', NULL),
(3, 'UPDATE', '2026-03-26 07:14:11', NULL),
(4, 'UPDATE', '2026-03-26 07:14:11', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cancha`
--

CREATE TABLE `cancha` (
  `codigo_Cancha` int(11) NOT NULL,
  `nom_Cancha` varchar(50) NOT NULL,
  `Capacidad` enum('Futbol 5','Futbol 7','Futbol 9') DEFAULT NULL,
  `copia_Est` int(11) NOT NULL,
  `estado_Cancha` enum('Disponible','No disponible') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cancha`
--

INSERT INTO `cancha` (`codigo_Cancha`, `nom_Cancha`, `Capacidad`, `copia_Est`, `estado_Cancha`) VALUES
(2, 'Cancha A', 'Futbol 9', 2, 'Disponible'),
(3, 'Cancha B', 'Futbol 5', 2, 'Disponible'),
(4, 'Fenix', 'Futbol 9', 4, 'Disponible'),
(5, 'Verdolaga', 'Futbol 7', 1, 'No disponible'),
(6, 'La tribuna', 'Futbol 9', 7, 'Disponible'),
(7, 'Primer Piso', 'Futbol 5', 3, 'Disponible'),
(8, 'Segundo Piso', 'Futbol 5', 3, 'No disponible');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `datos_user`
--

CREATE TABLE `datos_user` (
  `id_User` int(11) NOT NULL,
  `copia_Rol` int(11) NOT NULL,
  `Nombre` varchar(25) NOT NULL,
  `Apellido` varchar(25) NOT NULL,
  `n_Documento` int(10) NOT NULL,
  `Correo` varchar(100) NOT NULL,
  `Telefono` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `datos_user`
--

INSERT INTO `datos_user` (`id_User`, `copia_Rol`, `Nombre`, `Apellido`, `n_Documento`, `Correo`, `Telefono`) VALUES
(1, 1, 'Yojan', 'Castañeda', 101234151, 'yojan@gmail.com', 2147483647),
(2, 1, 'Daniel', 'Mierdina', 1055628894, 'dani@gmail.com', 2147483647),
(3, 2, 'Miguel', 'Sosa', 115539151, 'sosa09@gmail.com', 2147483647),
(4, 2, 'Danna', 'Rios', 102456351, 'danna@gmail.com', 2147483647),
(5, 2, 'Eddier', 'Paz', 101234151, 'Eddier@gmail.com', 2147483647),
(6, 2, 'Fabian', 'Paguana', 101234151, 'fabiannn@gmail.com', 2147483647),
(7, 2, 'Samuel', 'Linares', 101234151, 'samuel@gmail.com', 2147483647);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `establecimiento`
--

CREATE TABLE `establecimiento` (
  `codigo_Est` int(11) NOT NULL,
  `direccion_Est` varchar(100) NOT NULL,
  `nombre_Cancha` varchar(50) NOT NULL,
  `copia_User` int(11) NOT NULL,
  `copia_Ubi` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `establecimiento`
--

INSERT INTO `establecimiento` (`codigo_Est`, `direccion_Est`, `nombre_Cancha`, `copia_User`, `copia_Ubi`) VALUES
(1, 'Calle 70 sur #48-91', 'La Esperanza FC', 1, 1),
(2, 'Calle 78 sur #55-19', 'Leon de Juda', 1, 2),
(3, 'Diagonal 34 #91', 'La Canchita', 2, 4),
(4, 'Carrera 65 #8-9', 'Fuego FC', 1, 5),
(5, 'Calle 99 sur #4-21', 'Club Dep Tapitas', 1, 7),
(6, 'Calle 170 sur #68-4', 'El pueblito', 1, 6),
(7, 'Calle 100 sur #52-1', 'Deportivo Comunal', 1, 3);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `facturas`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `facturas` (
`codigo_Pago` int(11)
,`metodo_Pago` varchar(20)
,`documento_Cliente` int(10)
,`nombre_Cliente` varchar(51)
,`nombre_Establecimiento` varchar(50)
,`direccion_Establecimiento` varchar(100)
,`fecha_Reserva` datetime
,`valor_Pago` int(11)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horario`
--

CREATE TABLE `horario` (
  `id_Horario` int(11) NOT NULL,
  `h_Inicio` time DEFAULT NULL,
  `h_Fin` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `horario`
--

INSERT INTO `horario` (`id_Horario`, `h_Inicio`, `h_Fin`) VALUES
(1, '07:15:00', '11:00:00'),
(2, '07:15:00', '05:00:00'),
(3, '07:15:00', '23:00:00'),
(4, '07:15:00', '23:00:00');

--
-- Disparadores `horario`
--
DELIMITER $$
CREATE TRIGGER `upt_horario_trigg` AFTER UPDATE ON `horario` FOR EACH ROW BEGIN
    INSERT INTO audi_horario (accion, fecha)
    VALUES ('UPDATE', NOW());
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `ingresos_establecimientos`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `ingresos_establecimientos` (
`codigo_Est` int(11)
,`nombre_Establecimiento` varchar(50)
,`direccion_Establecimiento` varchar(100)
,`total_Reservas_Pagadas` bigint(21)
,`total_Ingresos` decimal(32,0)
,`metodo_Pago_Frecuente` varchar(20)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `codigo_Pago` int(11) NOT NULL,
  `copia_Reserva` int(11) DEFAULT NULL,
  `fh_Pago` datetime DEFAULT NULL,
  `metodo_Pago` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pagos`
--

INSERT INTO `pagos` (`codigo_Pago`, `copia_Reserva`, `fh_Pago`, `metodo_Pago`) VALUES
(1, 10, '2025-06-01 07:45:00', 'Tarjeta Credito'),
(2, 18, '2025-06-01 13:30:00', 'Efectivo'),
(3, 11, '2025-06-02 18:50:00', 'Transferencia'),
(4, 12, '2025-06-03 15:45:00', 'Tarjeta Debito'),
(5, 13, '2025-06-05 19:30:00', 'Tarjeta Credito'),
(6, 14, '2025-06-03 15:00:00', 'PSE'),
(7, 15, '2025-06-01 13:50:00', 'Efectivo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `precios`
--

CREATE TABLE `precios` (
  `codigo_Precio` int(11) NOT NULL,
  `p_Mañana` int(11) DEFAULT NULL,
  `p_Tarde` int(11) DEFAULT NULL,
  `p_Noche` int(11) DEFAULT NULL,
  `p_FinDE` int(11) DEFAULT NULL,
  `copia_Horario` int(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `precios`
--

INSERT INTO `precios` (`codigo_Precio`, `p_Mañana`, `p_Tarde`, `p_Noche`, `p_FinDE`, `copia_Horario`) VALUES
(1, 70000, 0, 0, 0, 1),
(2, 0, 90000, 0, 0, 2),
(3, 0, 0, 105000, 0, 3),
(4, 0, 0, 0, 95000, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservas`
--

CREATE TABLE `reservas` (
  `codigo_Reserva` int(11) NOT NULL,
  `copia_Cancha` int(11) DEFAULT NULL,
  `f_Reserva` datetime DEFAULT NULL,
  `estado_Reserva` enum('Confirmada','Cancelada','Pendiente') DEFAULT NULL,
  `copia_Precio` int(11) DEFAULT NULL,
  `copia_User` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reservas`
--

INSERT INTO `reservas` (`codigo_Reserva`, `copia_Cancha`, `f_Reserva`, `estado_Reserva`, `copia_Precio`, `copia_User`) VALUES
(10, 2, '2025-06-01 08:00:00', 'Confirmada', 1, 3),
(11, 2, '2025-06-01 14:00:00', 'Pendiente', 3, 4),
(12, 8, '2025-06-02 10:00:00', 'Cancelada', 3, 6),
(13, 5, '2025-06-02 19:00:00', 'Confirmada', 4, 6),
(14, 6, '2025-06-03 09:00:00', 'Confirmada', 4, 7),
(15, 7, '2025-06-03 16:00:00', 'Confirmada', 1, 3),
(16, 8, '2025-06-04 11:00:00', 'Cancelada', 2, 5),
(17, 3, '2025-06-05 20:00:00', 'Cancelada', 1, 5),
(18, 4, '2025-06-06 08:00:00', 'Confirmada', 2, 6),
(19, 2, '2026-04-12 17:00:00', 'Confirmada', 1, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `codigo_Rol` int(11) NOT NULL,
  `nombre_Rol` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`codigo_Rol`, `nombre_Rol`) VALUES
(1, 'Administrador'),
(2, 'Cliente');

--
-- Disparadores `roles`
--
DELIMITER $$
CREATE TRIGGER `eliminar_rol` AFTER DELETE ON `roles` FOR EACH ROW BEGIN
  INSERT INTO auditoria (id_rol, accion, fecha)
  VALUES (OLD.codigo_Rol, 'delete', NOW());
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trggr_insert_roles` AFTER INSERT ON `roles` FOR EACH ROW BEGIN
  INSERT INTO roles_audi (id_rol, fecha, accion)
  VALUES (NEW.codigo_Rol, NOW(), 'INSERT');
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ubicacion`
--

CREATE TABLE `ubicacion` (
  `id_Ubi` int(11) NOT NULL,
  `Localidad` varchar(50) NOT NULL,
  `Barrio` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ubicacion`
--

INSERT INTO `ubicacion` (`id_Ubi`, `Localidad`, `Barrio`) VALUES
(1, 'Bosa', 'La Esperanza'),
(2, 'Bosa', 'Carbonell'),
(3, 'Chapinero', 'Barrios Unidos'),
(4, 'Usme', 'Alfoso Lopez'),
(5, 'Suba', 'Lisboa'),
(6, 'Ciudad Bolivar', 'Ensueño'),
(7, 'Engativa', 'Villas de Granada');

-- --------------------------------------------------------

--
-- Estructura para la vista `facturas`
--
DROP TABLE IF EXISTS `facturas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `facturas`  AS SELECT `p`.`codigo_Pago` AS `codigo_Pago`, `p`.`metodo_Pago` AS `metodo_Pago`, `du`.`n_Documento` AS `documento_Cliente`, concat(`du`.`Nombre`,' ',`du`.`Apellido`) AS `nombre_Cliente`, `e`.`nombre_Cancha` AS `nombre_Establecimiento`, `e`.`direccion_Est` AS `direccion_Establecimiento`, `r`.`f_Reserva` AS `fecha_Reserva`, CASE WHEN `pr`.`p_Mañana` > 0 THEN `pr`.`p_Mañana` WHEN `pr`.`p_Tarde` > 0 THEN `pr`.`p_Tarde` WHEN `pr`.`p_Noche` > 0 THEN `pr`.`p_Noche` WHEN `pr`.`p_FinDE` > 0 THEN `pr`.`p_FinDE` ELSE 0 END AS `valor_Pago` FROM (((((`reservas` `r` join `datos_user` `du` on(`r`.`copia_User` = `du`.`id_User`)) join `cancha` `c` on(`r`.`copia_Cancha` = `c`.`codigo_Cancha`)) join `establecimiento` `e` on(`c`.`copia_Est` = `e`.`codigo_Est`)) join `precios` `pr` on(`r`.`copia_Precio` = `pr`.`codigo_Precio`)) join `pagos` `p` on(`p`.`copia_Reserva` = `r`.`codigo_Reserva`)) WHERE `r`.`estado_Reserva` = 'Confirmada' ;

-- --------------------------------------------------------

--
-- Estructura para la vista `ingresos_establecimientos`
--
DROP TABLE IF EXISTS `ingresos_establecimientos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `ingresos_establecimientos`  AS SELECT `e`.`codigo_Est` AS `codigo_Est`, `e`.`nombre_Cancha` AS `nombre_Establecimiento`, `e`.`direccion_Est` AS `direccion_Establecimiento`, count(`p`.`codigo_Pago`) AS `total_Reservas_Pagadas`, sum(case when `pr`.`p_Mañana` > 0 then `pr`.`p_Mañana` when `pr`.`p_Tarde` > 0 then `pr`.`p_Tarde` when `pr`.`p_Noche` > 0 then `pr`.`p_Noche` when `pr`.`p_FinDE` > 0 then `pr`.`p_FinDE` else 0 end) AS `total_Ingresos`, `p`.`metodo_Pago` AS `metodo_Pago_Frecuente` FROM ((((`establecimiento` `e` join `cancha` `c` on(`c`.`copia_Est` = `e`.`codigo_Est`)) join `reservas` `r` on(`r`.`copia_Cancha` = `c`.`codigo_Cancha`)) join `precios` `pr` on(`r`.`copia_Precio` = `pr`.`codigo_Precio`)) join `pagos` `p` on(`p`.`copia_Reserva` = `r`.`codigo_Reserva`)) WHERE `r`.`estado_Reserva` = 'Confirmada' GROUP BY `e`.`codigo_Est`, `e`.`nombre_Cancha`, `e`.`direccion_Est`, `p`.`metodo_Pago` ORDER BY sum(case when `pr`.`p_Mañana` > 0 then `pr`.`p_Mañana` when `pr`.`p_Tarde` > 0 then `pr`.`p_Tarde` when `pr`.`p_Noche` > 0 then `pr`.`p_Noche` when `pr`.`p_FinDE` > 0 then `pr`.`p_FinDE` else 0 end) DESC ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auditoria`
--
ALTER TABLE `auditoria`
  ADD PRIMARY KEY (`id_auditoria`);

--
-- Indices de la tabla `audi_horario`
--
ALTER TABLE `audi_horario`
  ADD PRIMARY KEY (`id_audi`);

--
-- Indices de la tabla `cancha`
--
ALTER TABLE `cancha`
  ADD PRIMARY KEY (`codigo_Cancha`),
  ADD KEY `copia_Est` (`copia_Est`);

--
-- Indices de la tabla `datos_user`
--
ALTER TABLE `datos_user`
  ADD PRIMARY KEY (`id_User`),
  ADD KEY `copia_Rol` (`copia_Rol`);

--
-- Indices de la tabla `establecimiento`
--
ALTER TABLE `establecimiento`
  ADD PRIMARY KEY (`codigo_Est`),
  ADD KEY `copia_Ubi` (`copia_Ubi`),
  ADD KEY `index_esta` (`copia_User`);

--
-- Indices de la tabla `horario`
--
ALTER TABLE `horario`
  ADD PRIMARY KEY (`id_Horario`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`codigo_Pago`),
  ADD KEY `index_pagos` (`copia_Reserva`);

--
-- Indices de la tabla `precios`
--
ALTER TABLE `precios`
  ADD PRIMARY KEY (`codigo_Precio`),
  ADD KEY `copia_Horario` (`copia_Horario`);

--
-- Indices de la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD PRIMARY KEY (`codigo_Reserva`),
  ADD KEY `copia_Cancha` (`copia_Cancha`),
  ADD KEY `copia_Precio` (`copia_Precio`),
  ADD KEY `copia_User` (`copia_User`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`codigo_Rol`);

--
-- Indices de la tabla `ubicacion`
--
ALTER TABLE `ubicacion`
  ADD PRIMARY KEY (`id_Ubi`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auditoria`
--
ALTER TABLE `auditoria`
  MODIFY `id_auditoria` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `audi_horario`
--
ALTER TABLE `audi_horario`
  MODIFY `id_audi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `cancha`
--
ALTER TABLE `cancha`
  MODIFY `codigo_Cancha` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `datos_user`
--
ALTER TABLE `datos_user`
  MODIFY `id_User` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `establecimiento`
--
ALTER TABLE `establecimiento`
  MODIFY `codigo_Est` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `horario`
--
ALTER TABLE `horario`
  MODIFY `id_Horario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `codigo_Pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `precios`
--
ALTER TABLE `precios`
  MODIFY `codigo_Precio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `reservas`
--
ALTER TABLE `reservas`
  MODIFY `codigo_Reserva` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `codigo_Rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `ubicacion`
--
ALTER TABLE `ubicacion`
  MODIFY `id_Ubi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cancha`
--
ALTER TABLE `cancha`
  ADD CONSTRAINT `cancha_ibfk_1` FOREIGN KEY (`copia_Est`) REFERENCES `establecimiento` (`codigo_Est`);

--
-- Filtros para la tabla `datos_user`
--
ALTER TABLE `datos_user`
  ADD CONSTRAINT `datos_user_ibfk_1` FOREIGN KEY (`copia_Rol`) REFERENCES `roles` (`codigo_Rol`);

--
-- Filtros para la tabla `establecimiento`
--
ALTER TABLE `establecimiento`
  ADD CONSTRAINT `establecimiento_ibfk_1` FOREIGN KEY (`copia_User`) REFERENCES `datos_user` (`id_User`),
  ADD CONSTRAINT `establecimiento_ibfk_2` FOREIGN KEY (`copia_Ubi`) REFERENCES `ubicacion` (`id_Ubi`);

--
-- Filtros para la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD CONSTRAINT `pagos_ibfk_1` FOREIGN KEY (`copia_Reserva`) REFERENCES `reservas` (`codigo_Reserva`);

--
-- Filtros para la tabla `precios`
--
ALTER TABLE `precios`
  ADD CONSTRAINT `precios_ibfk_1` FOREIGN KEY (`copia_Horario`) REFERENCES `horario` (`id_Horario`);

--
-- Filtros para la tabla `reservas`
--
ALTER TABLE `reservas`
  ADD CONSTRAINT `reservas_ibfk_1` FOREIGN KEY (`copia_Cancha`) REFERENCES `cancha` (`codigo_Cancha`),
  ADD CONSTRAINT `reservas_ibfk_2` FOREIGN KEY (`copia_Precio`) REFERENCES `precios` (`codigo_Precio`),
  ADD CONSTRAINT `reservas_ibfk_3` FOREIGN KEY (`copia_User`) REFERENCES `datos_user` (`id_User`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
