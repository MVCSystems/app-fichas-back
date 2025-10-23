-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 16-07-2025 a las 14:49:27
-- Versión del servidor: 10.4.24-MariaDB
-- Versión de PHP: 8.1.5

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `munijlo_sysfichas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_area`
--

CREATE TABLE `tb_area` (
  `idArea` int(11) NOT NULL,
  `nombreArea` varchar(255) NOT NULL,
  `siglas` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tb_area`
--

INSERT INTO `tb_area` (`idArea`, `nombreArea`, `siglas`) VALUES
(1, 'ALCALDÍA', 'AL'),
(2, 'ÓRGANO DE CONTROL INSTITUCIONAL ', 'OCI'),
(3, 'PROCURADURÍA PÚBLICA MUNICIPAL', 'PPM'),
(4, 'SECRETARÍA GENERAL', 'SC'),
(5, 'MESA DE PARTES INSTITUCIONAL', 'MPV'),
(6, 'ARCHIVO Y ACCESO DOCUMENTARIO', 'SGDOC'),
(7, 'IMAGEN INSTITUCIONAL Y ACCESO A LA INFORMACIÓN PÚBLICA', 'IIAI'),
(8, 'GERENCIA MUNICIPAL', 'GM'),
(9, 'CENTRO DE DEFENSA CIVIL Y GESTIÓN DEL RIESGO DE DESASTRES', 'CDCGRD'),
(10, 'REGISTRO CIVIL', 'RC'),
(11, 'GERENCIA DE ASESORÍA JURÍDICA', 'GAJ'),
(12, 'GERENCIA DE PLANEAMIENTO Y PRESUPUESTO', 'GPP'),
(13, 'SUBGERENCIA DE PLANEAMIENTO ESTRATÉGICO Y RACIONALIZACIÓN', 'SGPER'),
(14, 'ESTADÍSTICA', ''),
(15, 'SUBGERENCIA DE PROGRAMACIÓN MULTIANUAL DE INVERSIONES Y COOPERACIÓN TÉCNICA', ''),
(16, 'SUBGERENCIA DE PRESUPUESTO', ''),
(17, 'GERENCIA DE ADMINISTRACIÓN Y FINANZAS', ''),
(18, 'SUBGERENCIA DE LOGÍSTICA', ''),
(19, 'ALMACÉN GENERAL', ''),
(20, 'UNIDAD DE CONTROL PATRIMONIAL', ''),
(21, 'SUBGERENCIA DE TESORERÍA', ''),
(22, 'SUBGERENCIA DE CONTABILIDAD Y COSTOS', ''),
(23, 'SUBGERENCIA DE TECNOLOGÍA DE LA INFORMACIÓN Y PROCESOS INFORMÁTICOS', 'SGTI'),
(24, 'PORTAL DE TRANSPARENCIA', ''),
(25, 'GERENCIA DE GESTION DE RECURSOS HUMANOS', 'RRHH'),
(26, 'SECRETARÍA TÉCNICA DE PROCEDIMIENTOS ADMINISTRATIVOS DISCIPLINARIOS', 'PAD'),
(28, 'GERENCIA DE DESARROLLO ECONÓMICO, SOCIAL, EDUCACIÓN Y SALUD', ''),
(29, 'SUBGERENCIA DE PROGRAMAS SOCIALES Y PARTICIPACIÓN VECINAL', ''),
(30, 'DEFENSORÍA MUNICIPAL DEL NIÑO Y ADOLESCENTE', 'DEMUNA'),
(31, 'ATENCIÓN A LA PERSONA CON DISCAPACIDAD', ''),
(32, 'UNIDAD LOCAL DE EMPADRONAMIENTO', 'ULE'),
(33, 'CENTRO INTEGRAL DE ATENCIÓN AL ADULTO MAYOR', 'CIAM'),
(34, 'SUBGERENCIA DE EDUCACIÓN, CULTURA, DEPORTE Y RECREACIÓN', 'EDUCACION'),
(35, 'SUBGERENCIA DE PROMOCIÓN Y FORMALIZACIÓN EMPRESARIAL', 'PYME'),
(36, 'OFICINA DE LICENCIAS Y AUTORIZACIONES', ''),
(38, 'EMPLEO', ''),
(39, 'SUBGERENCIA DE PROMOCIÓN DE LA SALUD Y SANIDAD', ''),
(40, 'LABORATORIO MUNICIPAL', ''),
(41, 'GERENCIA DE INFRAESTRUCTURA Y DESARROLLO URBANO', 'GIDU'),
(42, 'SUBGERENCIA DE OBRAS PÚBLICAS', ''),
(43, 'UNIDAD FORMULADORA', 'UF'),
(44, 'SUBGERENCIA DE HABILITACIONES URBANAS Y EDIFICACIONES PRIVADAS', ''),
(45, 'SUBGERENCIA DE PLANEAMIENTO URBANO Y CATASTRO', 'CATASTRO'),
(46, 'GERENCIA DE GESTIÓN AMBIENTAL', ''),
(47, 'SUBGERENCIA DE GESTIÓN DE LA CALIDAD AMBIENTAL', ''),
(48, 'SUBGERENCIA DE GESTIÓN DE RESIDUOS SÓLIDOS', ''),
(49, 'GERENCIA DE SEGURIDAD CIUDADANA, FISCALIZACIÓN Y TRANSPORTE', ''),
(50, 'SUBGERENCIA DE SERENAZGO Y POLICÍA MUNICIPAL', ''),
(51, 'SUBGERENCIA DE FISCALIZACIÓN', ''),
(52, 'MULTAS Y SANCIONES', ''),
(53, 'SUBGERENCIA DE TRANSPORTE,TRÁNSITO Y VIALIDAD', ''),
(54, 'SUBGERENCIA DE ADMINISTRACIÓN DE MERCADOS Y GESTIÓN DE LA CALIDAD E INOCUIDAD ALIMENTARIA', 'MERCADO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_detalle_trabajador_acta`
--

CREATE TABLE `tb_detalle_trabajador_acta` (
  `id` int(11) NOT NULL,
  `trabajador_id` int(11) NOT NULL,
  `acta_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_entrega_recepcion`
--

CREATE TABLE `tb_entrega_recepcion` (
  `id` int(11) NOT NULL,
  `trabajador_id` int(11) DEFAULT NULL,
  `recibe_nombre` varchar(100) DEFAULT NULL,
  `entrega_nombre` varchar(100) DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  `acta_entregada` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tb_entrega_recepcion`
--

INSERT INTO `tb_entrega_recepcion` (`id`, `trabajador_id`, `recibe_nombre`, `entrega_nombre`, `fecha_registro`, `acta_entregada`) VALUES
(2, 2, 'JUAN DIAZ PEREZ 2', 'SGTIPI', '2024-11-27 02:04:07', 0),
(3, 3, 'IRVIN CORDOVA', 'SGTIPI', '2024-11-27 05:43:16', 0),
(4, 4, 'IRVIN CORDOVA DIAZ', 'SGTIPI', '2024-11-27 05:49:48', 0),
(5, 5, 'IRVIN CORDOVA DE RUIZ', 'SGTIPI', '2024-11-27 06:27:59', 0),
(6, 6, 'DAVID CORDOVA CHAVEZ', 'SGTIPI', '2024-11-27 08:51:07', 0),
(7, 7, 'PTE-MDJLO 2', 'SGTIPI', '2024-11-28 04:02:27', 0),
(8, 8, 'PTE-MDJLO 2', 'SGTIPI', '2024-11-28 04:25:28', 1),
(9, 9, 'PTE-MDJLO', 'SGTIPI', '2024-11-28 07:40:37', 1),
(10, 10, 'ANA VANESA LANCHO ALVAREZ ', 'SGTIPI', '2024-11-28 09:18:53', 1),
(11, 11, 'JORGE WILLY ROBBERT HUAMAN SAN', 'SGTIPI', '2024-11-28 09:34:08', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_hardware_cpu`
--

CREATE TABLE `tb_hardware_cpu` (
  `id` int(11) NOT NULL,
  `trabajador_id` int(11) DEFAULT NULL,
  `serie` varchar(50) DEFAULT NULL,
  `modelo` varchar(50) DEFAULT NULL,
  `procesador` varchar(50) DEFAULT NULL,
  `ram` varchar(50) DEFAULT NULL,
  `disco` varchar(50) DEFAULT NULL,
  `marca` varchar(50) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tb_hardware_cpu`
--

INSERT INTO `tb_hardware_cpu` (`id`, `trabajador_id`, `serie`, `modelo`, `procesador`, `ram`, `disco`, `marca`, `color`) VALUES
(2, 2, 'fsfdsfdfdsfdsf', 'fdsdfdsfsdf', 'i7', '4GB', '120GB', 'dsfsdfdsf', 'fdsfdfsd'),
(3, 3, '12345678', 'LCD', 'i9', '8GB', '256GB', 'HP', 'NEGRO'),
(4, 4, '12345678', 'LCD', 'i3', '16GB', '512GB', 'HP', 'NEGRO'),
(5, 5, '12345678', 'LCD', 'i3', '32GB', '256GB', 'HP', 'NEGRO'),
(6, 6, '12345678', 'LCD', 'i7', '4GB', '256GB', 'HP', 'NEGRO'),
(7, 7, '12345678', 'LCD', 'i5', '4GB', '120GB', 'HP', 'NEGRO'),
(8, 8, '12345678', 'LCD', 'i5', '16GB', '256GB', 'HP', 'NEGRO'),
(9, 9, '12345678', 'LCD', 'i7', '4GB', '256GB', 'HP', 'NEGRO'),
(10, 10, '12345678', 'LCD', 'i7', '4GB', '256GB', 'HP', 'NEGRO'),
(11, 11, '12345678', 'LCD', 'i7', '32GB', '512GB', 'HP', 'NEGRO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_hardware_monitor`
--

CREATE TABLE `tb_hardware_monitor` (
  `id` int(11) NOT NULL,
  `trabajador_id` int(11) DEFAULT NULL,
  `serie` varchar(50) DEFAULT NULL,
  `modelo` varchar(50) DEFAULT NULL,
  `marca` varchar(50) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tb_hardware_monitor`
--

INSERT INTO `tb_hardware_monitor` (`id`, `trabajador_id`, `serie`, `modelo`, `marca`, `color`) VALUES
(2, 2, 'dfsdfsfs', 'fdsfdfsd', 'dfsfsdfsdf', 'fsdfsdfs'),
(3, 3, 'HP', 'HP-SDG', 'HP', 'NEGRO'),
(4, 4, 'HP', 'HP-SDG', 'HP', 'NEGRO'),
(5, 5, 'HP', 'HP-SDG', 'HP', 'NEGRO'),
(6, 6, 'HP', 'HP-SDG', 'HP', 'NEGRO'),
(7, 7, 'HP', 'HP-SDG', 'HP', 'NEGRO'),
(8, 8, 'HP', 'HP-SDG', 'HP', 'NEGRO'),
(9, 9, 'HP', 'HP-SDG', 'HP', 'NEGRO'),
(10, 10, 'HP', 'HP-SDG', 'HP', 'NEGRO'),
(11, 11, 'HP', 'HP-SDG', 'HP', 'NEGRO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_hardware_teclado_mouse`
--

CREATE TABLE `tb_hardware_teclado_mouse` (
  `id` int(11) NOT NULL,
  `trabajador_id` int(11) DEFAULT NULL,
  `teclado_serie` varchar(50) DEFAULT NULL,
  `teclado_modelo` varchar(50) DEFAULT NULL,
  `teclado_marca` varchar(50) DEFAULT NULL,
  `teclado_color` varchar(50) DEFAULT NULL,
  `mouse_serie` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tb_hardware_teclado_mouse`
--

INSERT INTO `tb_hardware_teclado_mouse` (`id`, `trabajador_id`, `teclado_serie`, `teclado_modelo`, `teclado_marca`, `teclado_color`, `mouse_serie`) VALUES
(2, 2, 'dsfsdf', 'fsdfsd', 'sdfdsfdsf', 'sfsdf', 'fsdfsdf'),
(3, 3, '1222323HP', 'HP-4545', 'HP4545', 'NEGRO', '121545FD'),
(4, 4, '1222323HP', 'HP-4545', 'HP4545', 'NEGRO', '121545FD'),
(5, 5, '1222323HP', 'HP-4545', 'HP4545', 'NEGRO', '121545FD'),
(6, 6, '1222323HP', 'HP-4545', 'HP4545', 'NEGRO', '121545FD'),
(7, 7, '1222323HP', 'HP-4545', 'HP4545', 'NEGRO', '121545FD'),
(8, 8, '1222323HP', 'HP-4545', 'HP4545', 'NEGRO', '121545FD'),
(9, 9, '1222323HP', 'HP-4545', 'HP4545', 'NEGRO', '121545FD'),
(10, 10, '1222323HP', 'HP-4545', 'HP4545', 'NEGRO', '121545FD'),
(11, 11, '1222323HP', 'HP-4545', 'HP4545', 'NEGRO', '121545FD');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_observaciones`
--

CREATE TABLE `tb_observaciones` (
  `id` int(11) NOT NULL,
  `trabajador_id` int(11) DEFAULT NULL,
  `observaciones` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tb_observaciones`
--

INSERT INTO `tb_observaciones` (`id`, `trabajador_id`, `observaciones`) VALUES
(2, 2, 'Certifico que el equipo y sus especificaciones detalladas en el presente documento me han sido entregados para el cuidado y custodia, con el propósito de cumplir con el trabajo asignado propio de mi cargo en la entidad Municipal'),
(3, 3, 'Certifico que el equipo y sus especificaciones detallados en el presente documento, me han sido entregados para el cuidado y custodia; con el propósito de cumplir con el trabajo asignado.'),
(4, 4, 'Certifico que el equipo y sus especificaciones detallados en el presente documento, me han sido entregados para el cuidado y custodia; con el propósito de cumplir con el trabajo asignado propio de mi cargo en la entidad Municipal, siendo estos de mi única y exclusiva responsabilidad.'),
(5, 5, 'Certifico que el equipo y sus especificaciones detallados en el presente documento, me han sido entregados para el cuidado y custodia; con el propósito de cumplir con el trabajo asignado propio de mi cargo en la entidad Municipal, siendo estos de mi única y exclusiva responsabilidad.'),
(6, 6, 'Me comprometo a usar correctamente los recursos informáticos y solo para los fines establecidos, y no instalar ni permitir la instalación de software de terceros por personal ajeno al grupo de trabajo de soporte de está subgerencia.'),
(7, 7, 'Se compromete a usar correctamente los recursos informáticos y solo para los fines establecidos, y no instalar ni permitir la instalación de software de terceros'),
(8, 8, 'Certifico que el equipo y sus especificaciones detallados en el presente documento, me han sido entregados para el cuidado y custodia; con el propósito de cumplir con el trabajo asignado propio de mi cargo en la entidad Municipal.'),
(9, 9, 'Certifico que el equipo y sus especificaciones detallados en el presente documento, me han sido entregados para el cuidado y custodia; con el propósito de cumplir con el trabajo asignado propio de mi cargo en la entidad Municipal, siendo estos de mi única y exclusiva responsabilidad.'),
(10, 10, 'Certifico que el equipo y sus especificaciones detallados en el presente documento, me han sido entregados para el cuidado y custodia; con el propósito de cumplir con el trabajo asignado propio de mi cargo en la entidad Municipal, '),
(11, 11, 'Certifico que el equipo y sus especificaciones detallados en el presente documento, me han sido entregados para el cuidado y custodia; con el propósito de cumplir con el trabajo asignado propio de mi cargo en la entidad Municipal, siendo estos de mi única y exclusiva responsabilidad.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_software`
--

CREATE TABLE `tb_software` (
  `id` int(11) NOT NULL,
  `trabajador_id` int(11) DEFAULT NULL,
  `software_estandar` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`software_estandar`)),
  `aplicativos_entidad` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`aplicativos_entidad`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tb_software`
--

INSERT INTO `tb_software` (`id`, `trabajador_id`, `software_estandar`, `aplicativos_entidad`) VALUES
(2, 2, '[\"Microsoft Office\",\"Antivirus\",\"Adobe Reader\"]', '[\"SIGA\",\"SIAF\"]'),
(3, 3, '[\"Antivirus\",\"Windows 11\"]', '[\"SIGA\"]'),
(4, 4, '[\"Microsoft Office\",\"Antivirus\",\"Adobe Reader\"]', '[\"SIGA\",\"SIAF\",\"SISGEDO\"]'),
(5, 5, '[\"Microsoft Office\",\"Antivirus\",\"Adobe Reader\"]', '[\"SIGA\",\"SIAF\",\"SISGEDO\"]'),
(6, 6, '[\"Microsoft Office\",\"Antivirus\",\"Adobe Reader\"]', '[\"SIAF\"]'),
(7, 7, '[\"Microsoft Office\",\"Antivirus\",\"Windows 11\"]', '[\"SIGA\",\"SIAF\"]'),
(8, 8, '[\"Antivirus\",\"Adobe Reader\",\"Windows 11\"]', '[\"SIAF\",\"SISGEDO\"]'),
(9, 9, '[\"Microsoft Office\",\"Antivirus\",\"Adobe Reader\"]', '[\"SIGA\",\"SIAF\"]'),
(10, 10, '[\"Microsoft Office\",\"Antivirus\"]', '[\"SIGA\",\"SIAF\"]'),
(11, 11, '[\"Microsoft Office\",\"Antivirus\"]', '[\"SIAF\",\"SISGEDO\"]');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_trabajadores`
--

CREATE TABLE `tb_trabajadores` (
  `id` int(11) NOT NULL,
  `dni` varchar(20) DEFAULT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `cargo` varchar(100) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `celular` varchar(20) DEFAULT NULL,
  `area` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Volcado de datos para la tabla `tb_trabajadores`
--

INSERT INTO `tb_trabajadores` (`id`, `dni`, `nombre`, `cargo`, `correo`, `celular`, `area`) VALUES
(2, '12345678 ', 'JUAN DIAZ PEREZ 2', 'JEFE', 'as@gmail.com', '121345678', 'ÓRGANO DE CONTROL INSTITUCIONAL '),
(3, '12345679 ', 'IRVIN CORDOVA', 'JEFE', 'as@gmail.com', '321456987', 'CENTRO DE DEFENSA CIVIL Y GESTIÓN DEL RIESGO DE DESASTRES'),
(4, '12345670 ', 'IRVIN CORDOVA DIAZ', 'SUBGERENTE', 'as@gmail.com', '123456987', 'SUBGERENCIA DE LOGÍSTICA'),
(5, '12347859   ', 'IRVIN CORDOVA DE RUIZ', 'SUBGERENTE', 'as@gmail.com', '102030405', 'GERENCIA DE ADMINISTRACIÓN Y FINANZAS'),
(6, '45678912  ', 'DAVID CORDOVA CHAVEZ', 'SUBGERENTE', 'as@gmail.com', '1213456789', 'ARCHIVO Y ACCESO DOCUMENTARIO'),
(7, '45678912', 'PTE-MDJLO 2', 'SUBGERENTE 2', 'as@gmail.com', '1213456789', 'GERENCIA DE ADMINISTRACIÓN Y FINANZAS'),
(8, '45678910', 'PTE-MDJLO 2', 'SUBGERENTE', 'as@gmail.com', '123456789', 'SUBGERENCIA DE PLANEAMIENTO ESTRATÉGICO Y RACIONALIZACIÓN'),
(9, '12345672', 'PTE-MDJLO', 'SUBGERENTE', 'as@gmail.com', '1213456789', 'ARCHIVO Y ACCESO DOCUMENTARIO'),
(10, '45678912', 'ANA VANESA LANCHO ALVAREZ ', 'SUBGERENTE', 'as@gmail.com', '1213456789', 'CENTRO DE DEFENSA CIVIL Y GESTIÓN DEL RIESGO DE DESASTRES'),
(11, '12345670', 'JORGE WILLY ROBBERT HUAMAN SAN', 'SUBGERENTE', 'as@gmail.com', '1213456789', 'CENTRO DE DEFENSA CIVIL Y GESTIÓN DEL RIESGO DE DESASTRES');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tb_usuarios`
--

CREATE TABLE `tb_usuarios` (
  `id` int(11) NOT NULL,
  `nombres` varchar(255) COLLATE utf8_spanish_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8_spanish_ci DEFAULT NULL,
  `email_verificado` varchar(255) COLLATE utf8_spanish_ci DEFAULT NULL,
  `password_user` varchar(255) COLLATE utf8_spanish_ci DEFAULT NULL,
  `token` varchar(255) COLLATE utf8_spanish_ci DEFAULT NULL,
  `fyh_creacion` datetime DEFAULT NULL,
  `fyh_actualizacion` datetime DEFAULT NULL,
  `fyh_eliminacion` datetime DEFAULT NULL,
  `estado` varchar(10) COLLATE utf8_spanish_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `tb_usuarios`
--

INSERT INTO `tb_usuarios` (`id`, `nombres`, `email`, `email_verificado`, `password_user`, `token`, `fyh_creacion`, `fyh_actualizacion`, `fyh_eliminacion`, `estado`) VALUES
(1, 'irving cordova', 'admin@gmail.com', 'si', '$2y$10$DAH145LibVJJxfnRm4hSCuxHlnfcKlZ2bjmWLQgF.LeTrNUcFMvIq', NULL, '2024-11-27 03:38:31', '2024-11-27 04:38:47', '2024-11-14 03:59:49', '1'),
(2, 'william david', 'williamc@gmail.com', NULL, '12345', NULL, '2024-11-14 03:40:32', '2024-11-14 03:59:46', '2024-11-15 11:38:19', '0'),
(3, 'pelao', 'carlos2@gmail.com', NULL, '12345', NULL, '2024-11-14 03:49:43', '2024-11-20 11:09:58', '2024-11-25 02:54:28', '0'),
(4, 'paco', 'paco1@gmail.com', NULL, '12345', NULL, '2024-11-14 03:52:05', NULL, '2024-11-26 20:05:03', '0'),
(6, 'juan', 'juanp@gmail.com', NULL, '12345', NULL, '2024-11-14 03:52:46', NULL, '2024-11-15 08:58:07', '0'),
(7, 'pepe', 'pepe@gmail.com', NULL, '12345', NULL, '2024-11-14 03:53:27', NULL, '2024-11-15 09:08:51', '0'),
(8, 'david', 'david@gmail.com', NULL, '12345', NULL, '2024-11-14 03:54:01', NULL, '2024-11-26 20:05:01', '0'),
(9, 'yeferson', 'yeferson1@gmail.com', NULL, '12345', NULL, '2024-11-14 04:10:27', NULL, '2024-11-19 01:16:08', '0'),
(10, 'atsuchi ', 'atsuchi1@gmail.com', NULL, '12345', NULL, '2024-11-15 09:11:07', NULL, '2024-11-26 20:04:59', '0'),
(11, 'yeferson flores', 'def@gmail.com', NULL, '160600', NULL, '2024-11-15 11:39:32', NULL, '2024-11-19 01:15:51', '0'),
(12, 'yaco', 'yaco1@gmail.com', NULL, '123456', NULL, '2024-11-20 11:32:30', NULL, '2024-11-22 11:34:02', '0'),
(13, 'junior', 'junior1@gmail.com', NULL, '12345', NULL, '2024-11-25 02:57:24', NULL, '2024-11-26 06:14:27', '0'),
(14, 'admin2', 'admin2@gmail.com', NULL, '12345678', NULL, '2024-11-26 06:10:25', '2024-11-26 18:16:37', '2024-11-26 20:04:54', '0'),
(15, 'admin20', 'a@a.com', NULL, '12345678', NULL, '2024-11-26 18:18:17', '2024-11-26 18:18:23', '2024-11-26 20:04:57', '0'),
(16, 'admin2', 'a@a.com', NULL, '12345', NULL, '2024-11-26 20:22:33', NULL, NULL, '1'),
(17, 'admin20', 'a@a.com', NULL, '12345', NULL, '2024-11-26 20:24:37', NULL, NULL, '1'),
(18, 'admin200', 'a@a.com', NULL, '123456', NULL, '2024-11-26 20:45:51', NULL, NULL, '1'),
(19, 'admin2000', 'a@a.com', NULL, '1', NULL, '2024-11-27 02:25:45', '2024-11-27 02:25:58', '2024-11-27 02:26:05', '0'),
(20, 'gfhgfh', 'a@a.com', NULL, '12345', NULL, '2024-11-27 03:06:24', NULL, '2024-11-27 03:06:30', '0'),
(21, 'admin20000000', 'a@a.com', NULL, '$2y$10$BvP2nzADBPthzlNQvHmiNueY1bzW7qsax2wNDqJoszaoy5sACLGjq', NULL, '2024-11-27 03:28:00', '2024-11-27 03:32:37', '2024-11-27 03:34:32', '0'),
(22, 'DCORDOVA', 'DCORDOVA@GMAIL.COM', NULL, '$2y$10$AGB2yLftxiqo420Br8tI3efAwTvj4KSWaXtWNTljXg/HPjJz8m6Fi', NULL, '2024-11-27 03:36:33', '2024-11-27 23:02:41', NULL, '1'),
(23, 'admin20', 'admin2@ejemplo.com', NULL, '$2y$10$Vu2tV/8VWhkwd881SOZg3eZgExLi9sxVB.F/jwJT6Do6uojkj8GAi', NULL, '2024-11-27 03:51:32', '2024-11-27 04:23:11', NULL, '1'),
(24, 'fdsf', 'admin2@ejemplo.com', NULL, '$2y$10$3r7ajgXoiY82OjBWZoYeX.xCpbQN6uFxlnbUNIUBlfUmLQoJGHX6K', NULL, '2024-11-27 03:54:48', NULL, '2024-11-27 04:01:00', '0'),
(25, 'admin30', 'admin2@ejemplo.com', NULL, '$2y$10$Od4xzNZX0bPUnqiY6tcyd.7VsdmuDkMSi8DoZaCzjAD3Y6czmujTi', NULL, '2024-11-27 23:03:39', NULL, NULL, '1');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `tb_area`
--
ALTER TABLE `tb_area`
  ADD PRIMARY KEY (`idArea`);

--
-- Indices de la tabla `tb_detalle_trabajador_acta`
--
ALTER TABLE `tb_detalle_trabajador_acta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trabajador_id` (`trabajador_id`),
  ADD KEY `acta_id` (`acta_id`);

--
-- Indices de la tabla `tb_entrega_recepcion`
--
ALTER TABLE `tb_entrega_recepcion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trabajador_id` (`trabajador_id`);

--
-- Indices de la tabla `tb_hardware_cpu`
--
ALTER TABLE `tb_hardware_cpu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trabajador_id` (`trabajador_id`);

--
-- Indices de la tabla `tb_hardware_monitor`
--
ALTER TABLE `tb_hardware_monitor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trabajador_id` (`trabajador_id`);

--
-- Indices de la tabla `tb_hardware_teclado_mouse`
--
ALTER TABLE `tb_hardware_teclado_mouse`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trabajador_id` (`trabajador_id`);

--
-- Indices de la tabla `tb_observaciones`
--
ALTER TABLE `tb_observaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trabajador_id` (`trabajador_id`);

--
-- Indices de la tabla `tb_software`
--
ALTER TABLE `tb_software`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trabajador_id` (`trabajador_id`);

--
-- Indices de la tabla `tb_trabajadores`
--
ALTER TABLE `tb_trabajadores`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `tb_usuarios`
--
ALTER TABLE `tb_usuarios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `tb_area`
--
ALTER TABLE `tb_area`
  MODIFY `idArea` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT de la tabla `tb_detalle_trabajador_acta`
--
ALTER TABLE `tb_detalle_trabajador_acta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `tb_entrega_recepcion`
--
ALTER TABLE `tb_entrega_recepcion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `tb_hardware_cpu`
--
ALTER TABLE `tb_hardware_cpu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `tb_hardware_monitor`
--
ALTER TABLE `tb_hardware_monitor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `tb_hardware_teclado_mouse`
--
ALTER TABLE `tb_hardware_teclado_mouse`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `tb_observaciones`
--
ALTER TABLE `tb_observaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `tb_software`
--
ALTER TABLE `tb_software`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `tb_trabajadores`
--
ALTER TABLE `tb_trabajadores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `tb_usuarios`
--
ALTER TABLE `tb_usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `tb_detalle_trabajador_acta`
--
ALTER TABLE `tb_detalle_trabajador_acta`
  ADD CONSTRAINT `tb_detalle_trabajador_acta_ibfk_1` FOREIGN KEY (`trabajador_id`) REFERENCES `tb_trabajadores` (`id`),
  ADD CONSTRAINT `tb_detalle_trabajador_acta_ibfk_2` FOREIGN KEY (`acta_id`) REFERENCES `tb_entrega_recepcion` (`id`);

--
-- Filtros para la tabla `tb_entrega_recepcion`
--
ALTER TABLE `tb_entrega_recepcion`
  ADD CONSTRAINT `tb_entrega_recepcion_ibfk_1` FOREIGN KEY (`trabajador_id`) REFERENCES `tb_trabajadores` (`id`);

--
-- Filtros para la tabla `tb_hardware_cpu`
--
ALTER TABLE `tb_hardware_cpu`
  ADD CONSTRAINT `tb_hardware_cpu_ibfk_1` FOREIGN KEY (`trabajador_id`) REFERENCES `tb_trabajadores` (`id`);

--
-- Filtros para la tabla `tb_hardware_monitor`
--
ALTER TABLE `tb_hardware_monitor`
  ADD CONSTRAINT `tb_hardware_monitor_ibfk_1` FOREIGN KEY (`trabajador_id`) REFERENCES `tb_trabajadores` (`id`);

--
-- Filtros para la tabla `tb_hardware_teclado_mouse`
--
ALTER TABLE `tb_hardware_teclado_mouse`
  ADD CONSTRAINT `tb_hardware_teclado_mouse_ibfk_1` FOREIGN KEY (`trabajador_id`) REFERENCES `tb_trabajadores` (`id`);

--
-- Filtros para la tabla `tb_observaciones`
--
ALTER TABLE `tb_observaciones`
  ADD CONSTRAINT `tb_observaciones_ibfk_1` FOREIGN KEY (`trabajador_id`) REFERENCES `tb_trabajadores` (`id`);

--
-- Filtros para la tabla `tb_software`
--
ALTER TABLE `tb_software`
  ADD CONSTRAINT `tb_software_ibfk_1` FOREIGN KEY (`trabajador_id`) REFERENCES `tb_trabajadores` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
