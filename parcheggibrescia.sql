-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Creato il: Lug 27, 2025 alle 11:01
-- Versione del server: 5.7.24
-- Versione PHP: 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `parcheggibrescia`
--
CREATE DATABASE IF NOT EXISTS `parcheggibrescia` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `parcheggibrescia`;

-- --------------------------------------------------------

--
-- Struttura della tabella `parcheggi`
--

DROP TABLE IF EXISTS `parcheggi`;
CREATE TABLE `parcheggi` (
  `nome_parcheggio` varchar(500) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `capacita` int(3) NOT NULL,
  `latitudine` double(7,5) NOT NULL,
  `longitudine` double(7,5) NOT NULL,
  `orario_apertura` time NOT NULL,
  `orario_chiusura` time NOT NULL,
  `orario_inizio_pagamento` time DEFAULT NULL,
  `orario_fine_pagamento` time DEFAULT NULL,
  `posti_elettrico` int(3) NOT NULL,
  `costo_orario_massimo` decimal(3,2) NOT NULL,
  `pagamento_minimo` decimal(3,2) NOT NULL,
  `pagamento_massimo` decimal(3,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dump dei dati per la tabella `parcheggi`
--

INSERT INTO `parcheggi` VALUES('Apollonio', 115, 45.54662, 10.22388, '00:00:00', '23:59:59', '09:00:00', '19:00:00', 10, '1.20', '0.40', '5.00');
INSERT INTO `parcheggi` VALUES('Benedetto Croce', 72, 45.53459, 10.21959, '00:00:00', '23:59:59', '00:00:00', '23:59:59', 0, '1.80', '0.00', NULL);
INSERT INTO `parcheggi` VALUES('BresciaDue', 125, 45.52655, 10.21163, '00:00:00', '23:59:59', NULL, NULL, 0, '0.00', '0.00', '0.00');
INSERT INTO `parcheggi` VALUES('Goito', 215, 45.53475, 10.23046, '06:00:00', '01:00:00', '09:00:00', '22:00:00', 0, '1.50', '0.70', '4.50');
INSERT INTO `parcheggi` VALUES('Ospedale Nord', 1410, 45.56015, 10.23258, '00:00:00', '23:59:59', '00:00:00', '23:59:59', 20, '1.70', '0.00', NULL);
INSERT INTO `parcheggi` VALUES('Poliambulanza', 574, 45.51692, 10.23596, '00:00:00', '23:59:59', NULL, NULL, 0, '0.00', '0.00', '0.00');

-- --------------------------------------------------------

--
-- Struttura stand-in per le viste `parcheggi_disponibilita`
-- (Vedi sotto per la vista effettiva)
--
DROP VIEW IF EXISTS `parcheggi_disponibilita`;
CREATE TABLE `parcheggi_disponibilita` (
`nome_parcheggio` varchar(500)
,`latitudine` double(7,5)
,`longitudine` double(7,5)
,`capacita` int(3)
,`orario_apertura` time
,`orario_chiusura` time
,`orario_inizio_pagamento` time
,`orario_fine_pagamento` time
,`posti_elettrico` int(3)
,`costo_orario_massimo` decimal(3,2)
,`pagamento_minimo` decimal(3,2)
,`pagamento_massimo` decimal(3,2)
,`disponibilita_attuale` bigint(22)
);

-- --------------------------------------------------------

--
-- Struttura della tabella `soste`
--

DROP TABLE IF EXISTS `soste`;
CREATE TABLE `soste` (
  `id` int(11) NOT NULL,
  `nome_parcheggio` varchar(500) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `orario_inizio_sosta` datetime NOT NULL,
  `orario_fine_sosta` datetime NOT NULL,
  `elettrico` text CHARACTER SET utf16 COLLATE utf16_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dump dei dati per la tabella `soste`
--

INSERT INTO `soste` VALUES(5, 'BresciaDue', '2025-07-28 11:30:08', '2025-07-28 19:45:11', NULL);
INSERT INTO `soste` VALUES(13, 'Brescia Due', '2025-07-28 06:48:00', '2025-07-28 11:47:26', 'no');
INSERT INTO `soste` VALUES(14, 'Brescia Due', '2025-07-28 09:48:15', '2025-07-28 12:49:44', 'no');
INSERT INTO `soste` VALUES(17, 'Brescia Due', '2025-07-28 14:32:15', '2025-07-28 17:59:16', 'no');
INSERT INTO `soste` VALUES(18, 'Brescia Due', '2025-07-28 16:14:59', '2025-07-28 19:48:49', 'no');
INSERT INTO `soste` VALUES(19, 'Brescia Due', '2025-07-28 08:16:47', '2025-07-28 16:30:59', 'no');
INSERT INTO `soste` VALUES(20, 'Brescia Due', '2025-07-28 08:22:16', '2025-07-28 17:05:46', 'no');
INSERT INTO `soste` VALUES(21, 'Brescia Due', '2025-07-28 07:48:52', '2025-07-28 17:25:48', 'no');
INSERT INTO `soste` VALUES(22, 'Brescia Due', '2025-07-28 08:45:12', '2025-07-28 18:23:15', 'no');
INSERT INTO `soste` VALUES(23, 'Brescia Due', '2025-07-28 08:46:48', '2025-07-28 20:01:20', 'no');
INSERT INTO `soste` VALUES(24, 'Brescia Due', '2025-07-28 07:26:03', '2025-07-28 17:16:02', 'no');
INSERT INTO `soste` VALUES(25, 'Brescia Due', '2025-07-28 06:37:15', '2025-07-28 16:05:49', 'no');
INSERT INTO `soste` VALUES(26, 'Brescia Due', '2025-07-28 08:01:14', '2025-07-28 13:06:54', 'no');
INSERT INTO `soste` VALUES(27, 'Brescia Due', '2025-07-28 09:45:06', '2025-07-28 15:04:19', 'no');
INSERT INTO `soste` VALUES(28, 'Brescia Due', '2025-07-28 06:49:05', '2025-07-28 19:20:15', 'no');
INSERT INTO `soste` VALUES(29, 'Brescia Due', '2025-07-28 05:03:19', '2025-07-28 17:48:16', 'no');
INSERT INTO `soste` VALUES(30, 'Brescia Due', '2025-07-28 07:56:15', '2025-07-28 15:47:02', 'no');
INSERT INTO `soste` VALUES(31, 'Brescia Due', '2025-07-28 08:17:19', '2025-07-28 15:00:00', NULL);
INSERT INTO `soste` VALUES(32, 'Brescia Due', '2025-07-28 07:57:01', '2025-07-28 19:42:15', 'no');
INSERT INTO `soste` VALUES(33, 'Brescia Due', '2025-07-28 08:51:02', '2025-07-28 17:06:04', 'no');
INSERT INTO `soste` VALUES(34, 'Brescia Due', '2025-07-28 08:59:06', '2025-07-28 14:08:59', 'no');
INSERT INTO `soste` VALUES(35, 'Brescia Due', '2025-07-28 11:48:57', '2025-07-28 14:01:50', 'no');
INSERT INTO `soste` VALUES(36, 'Ospedale Nord', '2025-07-28 06:15:09', '2025-07-28 14:18:19', 'sì');
INSERT INTO `soste` VALUES(37, 'Ospedale Nord', '2025-07-28 06:29:48', '2025-07-28 14:08:49', 'no');
INSERT INTO `soste` VALUES(38, 'Ospedale Nord', '2025-07-28 06:48:06', '2025-07-28 14:48:59', 'no');
INSERT INTO `soste` VALUES(39, 'Ospedale Nord', '2025-07-28 06:06:14', '2025-07-28 15:19:06', 'no');
INSERT INTO `soste` VALUES(40, 'Ospedale Nord', '2025-07-28 05:59:48', '2025-07-28 14:08:49', 'sì');
INSERT INTO `soste` VALUES(41, 'Ospedale Nord', '2025-07-28 06:01:19', '2025-07-28 14:08:02', 'sì');
INSERT INTO `soste` VALUES(42, 'Ospedale Nord', '2025-07-28 06:03:15', '2025-07-28 14:07:59', 'no');
INSERT INTO `soste` VALUES(43, 'Ospedale Nord', '2025-07-28 06:58:18', '2025-07-28 14:36:48', 'sì');
INSERT INTO `soste` VALUES(44, 'Ospedale Nord', '2025-07-28 06:38:58', '2025-07-28 14:46:57', 'no');
INSERT INTO `soste` VALUES(45, 'Ospedale Nord', '2025-07-28 06:42:06', '2025-07-28 14:10:09', 'sì');
INSERT INTO `soste` VALUES(46, 'Ospedale Nord', '2025-07-28 13:30:48', '2025-07-28 22:35:09', 'sì');
INSERT INTO `soste` VALUES(47, 'Ospedale Nord', '2025-07-28 13:48:16', '2025-07-28 22:45:06', 'no');
INSERT INTO `soste` VALUES(48, 'Ospedale Nord', '2025-07-28 13:37:19', '2025-07-28 23:48:49', 'no');
INSERT INTO `soste` VALUES(49, 'Ospedale Nord', '2025-07-28 13:15:48', '2025-07-28 22:48:46', 'sì');
INSERT INTO `soste` VALUES(50, 'Ospedale Nord', '2025-07-28 13:10:46', '2025-07-28 22:49:16', 'no');
INSERT INTO `soste` VALUES(51, 'Ospedale Nord', '2025-07-28 13:09:48', '2025-07-28 22:58:16', 'no');
INSERT INTO `soste` VALUES(52, 'Ospedale Nord', '2025-07-28 13:14:00', '2025-07-28 23:02:45', 'sì');
INSERT INTO `soste` VALUES(53, 'Ospedale Nord', '2025-07-28 13:06:37', '2025-07-28 22:59:59', 'no');
INSERT INTO `soste` VALUES(54, 'Ospedale Nord', '2025-07-28 13:26:47', '2025-07-28 23:06:57', 'no');
INSERT INTO `soste` VALUES(55, 'Ospedale Nord', '2025-07-28 13:22:28', '2025-07-28 23:37:56', 'no');
INSERT INTO `soste` VALUES(96, 'Ospedale Nord', '2025-07-28 21:00:56', '2025-07-28 07:45:59', 'sì');
INSERT INTO `soste` VALUES(97, 'Ospedale Nord', '2025-07-28 21:15:44', '2025-07-28 07:48:56', 'sì');
INSERT INTO `soste` VALUES(98, 'Ospedale Nord', '2025-07-28 21:16:36', '2025-07-28 07:22:25', 'no');
INSERT INTO `soste` VALUES(99, 'Ospedale Nord', '2025-07-28 21:07:42', '2025-07-28 07:42:09', 'sì');
INSERT INTO `soste` VALUES(100, 'Ospedale Nord', '2025-07-28 21:28:19', '2025-07-28 08:09:06', 'no');
INSERT INTO `soste` VALUES(101, 'Ospedale Nord', '2025-07-28 21:19:06', '2025-07-28 08:30:41', 'no');
INSERT INTO `soste` VALUES(102, 'Ospedale Nord', '2025-07-28 20:59:15', '2025-07-28 09:00:26', 'sì');
INSERT INTO `soste` VALUES(103, 'Ospedale Nord', '2025-07-28 21:28:03', '2025-07-28 07:59:04', 'sì');
INSERT INTO `soste` VALUES(104, 'Ospedale Nord', '2025-07-28 21:19:45', '2025-07-28 07:49:58', 'no');
INSERT INTO `soste` VALUES(105, 'Ospedale Nord', '2025-07-28 21:21:00', '2025-07-28 07:38:19', 'sì');
INSERT INTO `soste` VALUES(106, 'Ospedale Nord', '2025-07-28 07:59:26', '2025-07-28 17:40:18', 'sì');
INSERT INTO `soste` VALUES(107, 'Ospedale Nord', '2025-07-28 08:26:19', '2025-07-28 17:48:26', 'no');
INSERT INTO `soste` VALUES(108, 'Ospedale Nord', '2025-07-28 08:15:08', '2025-07-28 18:05:16', 'no');
INSERT INTO `soste` VALUES(109, 'Ospedale Nord', '2025-07-28 08:08:17', '2025-07-28 17:58:56', 'no');
INSERT INTO `soste` VALUES(110, 'Ospedale Nord', '2025-07-28 08:01:06', '2025-07-28 17:50:00', 'no');
INSERT INTO `soste` VALUES(113, 'Ospedale Nord', '2025-07-28 08:57:16', '2025-07-28 20:15:00', 'no');
INSERT INTO `soste` VALUES(114, 'Ospedale Nord', '2025-07-28 09:02:26', '2025-07-28 20:37:34', 'sì');
INSERT INTO `soste` VALUES(115, 'Ospedale Nord', '2025-07-28 19:06:18', '2025-07-28 08:26:48', 'sì');
INSERT INTO `soste` VALUES(116, 'Ospedale Nord', '2025-07-28 19:35:47', '2025-07-28 08:49:26', 'no');
INSERT INTO `soste` VALUES(117, 'Ospedale Nord', '2025-07-28 19:34:35', '2025-07-28 08:22:08', 'sì');
INSERT INTO `soste` VALUES(118, 'Ospedale Nord', '2025-07-28 12:29:48', '2025-07-28 14:16:48', 'no');
INSERT INTO `soste` VALUES(119, 'Ospedale Nord', '2025-07-28 12:49:48', '2025-07-28 14:30:48', 'no');
INSERT INTO `soste` VALUES(120, 'Ospedale Nord', '2025-07-28 12:58:16', '2025-07-28 14:11:00', 'no');
INSERT INTO `soste` VALUES(121, 'Ospedale Nord', '2025-07-28 12:50:16', '2025-07-28 14:01:06', 'sì');
INSERT INTO `soste` VALUES(122, 'Ospedale Nord', '2025-07-28 12:18:16', '2025-07-28 14:01:59', 'no');
INSERT INTO `soste` VALUES(123, 'Ospedale Nord', '2025-07-28 13:00:19', '2025-07-28 14:15:00', 'sì');
INSERT INTO `soste` VALUES(124, 'Ospedale Nord', '2025-07-28 12:37:18', '2025-07-28 14:39:18', 'no');
INSERT INTO `soste` VALUES(125, 'Ospedale Nord', '2025-07-28 12:57:19', '2025-07-28 14:18:19', 'no');
INSERT INTO `soste` VALUES(126, 'Ospedale Nord', '2025-07-28 12:36:02', '2025-07-28 14:39:58', 'sì');
INSERT INTO `soste` VALUES(127, 'Ospedale Nord', '2025-07-28 12:28:08', '2025-07-28 14:56:08', 'sì');
INSERT INTO `soste` VALUES(128, 'Ospedale Nord', '2025-07-28 06:18:49', '2025-07-28 07:18:17', 'no');
INSERT INTO `soste` VALUES(129, 'Ospedale Nord', '2025-07-28 06:48:49', '2025-07-28 07:53:19', 'sì');
INSERT INTO `soste` VALUES(130, 'Ospedale Nord', '2025-07-28 07:02:19', '2025-07-28 07:59:48', 'no');
INSERT INTO `soste` VALUES(131, 'Ospedale Nord', '2025-07-28 06:32:22', '2025-07-28 07:58:02', 'sì');
INSERT INTO `soste` VALUES(132, 'Ospedale Nord', '2025-07-28 06:42:08', '2025-07-28 07:45:15', 'no');
INSERT INTO `soste` VALUES(133, 'Ospedale Nord', '2025-07-28 12:00:48', '2025-07-28 15:47:05', 'sì');
INSERT INTO `soste` VALUES(134, 'Ospedale Nord', '2025-07-28 11:17:08', '2025-07-28 13:17:08', 'no');
INSERT INTO `soste` VALUES(135, 'Ospedale Nord', '2025-07-28 15:08:37', '2025-07-28 17:00:28', 'sì');
INSERT INTO `soste` VALUES(136, 'Ospedale Nord', '2025-07-28 14:17:37', '2025-07-28 15:36:04', 'no');
INSERT INTO `soste` VALUES(137, 'Ospedale Nord', '2025-07-28 12:06:08', '2025-07-28 13:48:08', 'no');
INSERT INTO `soste` VALUES(138, 'Goito', '2025-07-28 07:48:06', '2025-07-28 15:08:37', 'no');
INSERT INTO `soste` VALUES(139, 'Goito', '2025-07-28 07:38:08', '2025-07-28 13:30:28', 'sì');
INSERT INTO `soste` VALUES(140, 'Goito', '2025-07-28 09:28:06', '2025-07-28 11:37:48', 'no');
INSERT INTO `soste` VALUES(141, 'Goito', '2025-07-28 10:48:28', '2025-07-28 14:35:42', 'no');
INSERT INTO `soste` VALUES(142, 'Goito', '2025-07-28 11:58:59', '2025-07-28 15:18:37', 'no');
INSERT INTO `soste` VALUES(143, 'Goito', '2025-07-28 12:37:04', '2025-07-28 17:28:06', 'no');
INSERT INTO `soste` VALUES(144, 'Goito', '2025-07-28 14:37:06', '2025-07-28 19:06:38', 'no');
INSERT INTO `soste` VALUES(145, 'Goito', '2025-07-28 21:06:46', '2025-07-28 01:09:37', 'no');
INSERT INTO `soste` VALUES(146, 'Goito', '2025-07-28 21:48:59', '2025-07-28 00:48:16', 'no');
INSERT INTO `soste` VALUES(147, 'Goito', '2025-07-28 15:32:48', '2025-07-28 18:09:54', 'no');
INSERT INTO `soste` VALUES(148, 'Poliambulanza', '2025-07-28 07:48:06', '2025-07-28 12:38:27', 'no');
INSERT INTO `soste` VALUES(149, 'Poliambulanza', '2025-07-28 08:09:37', '2025-07-28 11:42:07', 'no');
INSERT INTO `soste` VALUES(150, 'Poliambulanza', '2025-07-28 10:59:00', '2025-07-28 14:06:38', 'no');
INSERT INTO `soste` VALUES(151, 'Poliambulanza', '2025-07-28 12:08:45', '2025-07-28 15:22:28', 'no');
INSERT INTO `soste` VALUES(152, 'Poliambulanza', '2025-07-28 13:41:18', '2025-07-28 16:47:09', 'no');
INSERT INTO `soste` VALUES(153, 'Poliambulanza', '2025-07-28 15:01:46', '2025-07-28 18:19:05', 'no');
INSERT INTO `soste` VALUES(154, 'Poliambulanza', '2025-07-28 17:08:56', '2025-07-28 20:49:58', 'no');
INSERT INTO `soste` VALUES(155, 'Poliambulanza', '2025-07-28 18:03:04', '2025-07-28 21:10:08', 'no');
INSERT INTO `soste` VALUES(156, 'Poliambulanza', '2025-07-28 08:14:08', '2025-07-28 19:05:22', 'no');
INSERT INTO `soste` VALUES(157, 'Poliambulanza', '2025-07-28 20:58:22', '2025-08-01 00:38:47', 'no');
INSERT INTO `soste` VALUES(158, 'Apollonio', '2025-07-28 07:32:47', '2025-07-28 17:18:47', 'no');
INSERT INTO `soste` VALUES(159, 'Apollonio', '2025-07-28 07:17:08', '2025-07-28 17:08:08', 'no');
INSERT INTO `soste` VALUES(160, 'Apollonio', '2025-07-28 07:56:27', '2025-07-28 18:30:47', 'no');
INSERT INTO `soste` VALUES(161, 'Apollonio', '2025-07-28 09:01:26', '2025-07-28 18:47:54', 'no');
INSERT INTO `soste` VALUES(162, 'Apollonio', '2025-07-28 07:31:22', '2025-07-28 18:25:47', 'no');
INSERT INTO `soste` VALUES(163, 'Apollonio', '2025-07-28 07:58:35', '2025-07-28 18:16:37', 'no');
INSERT INTO `soste` VALUES(164, 'Apollonio', '2025-07-28 08:15:00', '2025-07-28 18:58:04', 'no');
INSERT INTO `soste` VALUES(165, 'Apollonio', '2025-07-28 08:22:17', '2025-07-28 19:07:55', 'sì');
INSERT INTO `soste` VALUES(166, 'Apollonio', '2025-07-28 07:45:02', '2025-07-28 17:37:07', 'no');
INSERT INTO `soste` VALUES(167, 'Apollonio', '2025-07-28 08:07:44', '2025-07-28 18:41:00', 'no');
INSERT INTO `soste` VALUES(168, 'Benedetto Croce', '2025-07-28 08:22:07', '2025-07-28 16:47:56', 'no');
INSERT INTO `soste` VALUES(169, 'Benedetto Croce', '2025-07-28 08:30:08', '2025-07-28 18:01:26', 'no');
INSERT INTO `soste` VALUES(170, 'Benedetto Croce', '2025-07-28 07:49:57', '2025-07-28 17:19:22', 'no');
INSERT INTO `soste` VALUES(171, 'Benedetto Croce', '2025-07-28 08:14:55', '2025-07-28 16:50:06', 'no');
INSERT INTO `soste` VALUES(172, 'Benedetto Croce', '2025-07-28 16:48:07', '2025-07-28 20:55:07', 'no');
INSERT INTO `soste` VALUES(173, 'Benedetto Croce', '2025-07-28 18:47:06', '2025-07-28 22:58:06', 'no');
INSERT INTO `soste` VALUES(174, 'Benedetto Croce', '2025-07-28 20:19:00', '2025-07-28 23:47:07', 'no');
INSERT INTO `soste` VALUES(175, 'Benedetto Croce', '2025-07-28 20:24:47', '2025-08-01 00:20:17', 'no');
INSERT INTO `soste` VALUES(176, 'Benedetto Croce', '2025-07-28 20:27:00', '2025-08-01 00:01:59', 'no');
INSERT INTO `soste` VALUES(177, 'Benedetto Croce', '2025-07-28 20:14:47', '2025-08-01 01:18:48', 'sì');
INSERT INTO `soste` VALUES(178, 'Ospedale Nord', '2025-07-28 13:28:09', '2025-07-28 20:17:19', 'sì');
INSERT INTO `soste` VALUES(179, 'Ospedale Nord', '2025-07-28 06:18:37', '2025-07-28 09:07:46', 'no');
INSERT INTO `soste` VALUES(180, 'Ospedale Nord', '2025-07-28 15:47:00', '2025-07-28 19:06:59', 'no');
INSERT INTO `soste` VALUES(181, 'Apollonio', '2025-08-01 07:47:20', '2025-08-01 10:21:36', 'no');
INSERT INTO `soste` VALUES(182, 'Apollonio', '2025-08-01 10:47:07', '2025-08-01 20:19:07', 'sì');
INSERT INTO `soste` VALUES(183, 'Apollonio', '2025-08-01 07:40:20', '2025-08-05 05:46:07', 'sì');
INSERT INTO `soste` VALUES(184, 'Apollonio', '2025-08-01 21:19:07', '2025-08-02 04:15:07', 'sì');
INSERT INTO `soste` VALUES(185, 'Apollonio', '2025-08-01 11:21:07', '2025-08-01 17:04:07', 'no');
INSERT INTO `soste` VALUES(186, 'Apollonio', '2025-08-01 02:00:15', '2025-08-03 20:20:07', 'no');
INSERT INTO `soste` VALUES(187, 'Apollonio', '2025-08-01 08:40:07', '2025-08-01 13:04:07', 'sì');
INSERT INTO `soste` VALUES(188, 'Apollonio', '2025-08-01 14:12:07', '2025-08-01 15:32:07', 'sì');
INSERT INTO `soste` VALUES(189, 'Apollonio', '2025-08-01 05:27:07', '2025-08-02 17:24:07', 'sì');
INSERT INTO `soste` VALUES(190, 'Apollonio', '2025-08-01 08:44:16', '2025-08-01 11:43:07', 'no');
INSERT INTO `soste` VALUES(191, 'Apollonio', '2025-08-05 12:50:29', '2025-08-05 18:20:47', 'no');
INSERT INTO `soste` VALUES(192, 'Apollonio', '2025-08-05 17:05:29', '2025-07-23 19:23:29', 'sì');
INSERT INTO `soste` VALUES(193, 'Apollonio', '2025-08-05 07:41:29', '2025-08-05 14:03:40', 'no');
INSERT INTO `soste` VALUES(194, 'Apollonio', '2025-08-05 05:38:29', '2025-08-05 14:16:31', 'sì');
INSERT INTO `soste` VALUES(195, 'Apollonio', '2025-08-05 06:14:29', '2025-08-09 20:44:14', 'sì');
INSERT INTO `soste` VALUES(196, 'Apollonio', '2025-08-05 05:24:29', '2025-08-05 15:15:29', 'no');
INSERT INTO `soste` VALUES(197, 'Apollonio', '2025-08-05 08:50:29', '2025-08-05 11:43:29', 'no');
INSERT INTO `soste` VALUES(198, 'Apollonio', '2025-08-05 12:18:50', '2025-08-05 18:30:00', 'no');
INSERT INTO `soste` VALUES(199, 'Apollonio', '2025-08-05 05:44:29', '2025-08-05 14:41:29', 'sì');
INSERT INTO `soste` VALUES(200, 'Apollonio', '2025-08-05 05:45:29', '2025-08-05 14:43:29', 'sì');
INSERT INTO `soste` VALUES(201, 'Apollonio', '2025-08-07 07:44:09', '2025-08-07 17:35:58', 'no');
INSERT INTO `soste` VALUES(202, 'Apollonio', '2025-08-07 09:44:09', '2025-08-07 19:05:52', 'no');
INSERT INTO `soste` VALUES(203, 'Apollonio', '2025-08-07 13:12:26', '2025-08-07 18:21:38', 'no');
INSERT INTO `soste` VALUES(204, 'Apollonio', '2025-08-07 11:19:38', '2025-07-24 14:21:09', 'no');
INSERT INTO `soste` VALUES(205, 'Apollonio', '2025-08-07 06:30:21', '2025-07-24 12:07:47', 'sì');
INSERT INTO `soste` VALUES(206, 'Apollonio', '2025-08-07 08:35:48', '2025-08-07 11:15:33', 'no');
INSERT INTO `soste` VALUES(207, 'Apollonio', '2025-08-07 09:15:09', '2025-08-07 17:24:09', 'no');
INSERT INTO `soste` VALUES(208, 'Apollonio', '2025-07-24 06:34:21', '2025-07-24 15:11:22', 'sì');
INSERT INTO `soste` VALUES(209, 'Apollonio', '2025-08-07 06:46:37', '2025-08-07 14:23:37', 'sì');
INSERT INTO `soste` VALUES(210, 'Apollonio', '2025-08-07 13:48:09', '2025-08-07 20:15:39', 'sì');
INSERT INTO `soste` VALUES(211, 'Apollonio', '2025-08-08 10:01:10', '2025-08-08 14:18:29', 'no');
INSERT INTO `soste` VALUES(212, 'Apollonio', '2025-08-08 06:47:24', '2025-08-08 23:37:10', 'no');
INSERT INTO `soste` VALUES(213, 'Apollonio', '2025-08-08 09:01:29', '2025-08-10 17:12:24', 'no');
INSERT INTO `soste` VALUES(214, 'Apollonio', '2025-08-08 10:01:10', '2025-08-09 17:14:10', 'sì');
INSERT INTO `soste` VALUES(215, 'Apollonio', '2025-08-08 07:39:10', '2025-08-08 18:11:10', 'sì');
INSERT INTO `soste` VALUES(216, 'Apollonio', '2025-08-08 07:52:18', '2025-08-08 18:22:40', 'sì');
INSERT INTO `soste` VALUES(217, 'Apollonio', '2025-08-08 08:10:41', '2025-08-08 17:17:40', 'no');
INSERT INTO `soste` VALUES(218, 'Apollonio', '2025-08-08 08:38:32', '2025-08-08 13:40:16', 'sì');
INSERT INTO `soste` VALUES(219, 'Apollonio', '2025-08-08 08:42:33', '2025-08-08 15:42:29', 'sì');
INSERT INTO `soste` VALUES(220, 'Apollonio', '2025-08-08 08:22:35', '2025-08-08 12:16:44', 'sì');
INSERT INTO `soste` VALUES(221, 'Apollonio', '2025-08-09 18:50:04', '2025-08-09 23:17:27', 'sì');
INSERT INTO `soste` VALUES(222, 'Apollonio', '2025-08-09 18:09:27', '2025-08-09 20:28:27', 'sì');
INSERT INTO `soste` VALUES(223, 'Apollonio', '2025-08-09 11:38:50', '2025-08-09 14:41:27', 'no');
INSERT INTO `soste` VALUES(224, 'Apollonio', '2025-08-09 15:49:27', '2025-08-09 19:40:06', 'sì');
INSERT INTO `soste` VALUES(225, 'Apollonio', '2025-08-09 10:41:27', '2025-08-09 19:09:27', 'no');
INSERT INTO `soste` VALUES(226, 'Apollonio', '2025-08-09 14:14:27', '2025-07-24 18:06:41', 'sì');
INSERT INTO `soste` VALUES(227, 'Apollonio', '2025-08-09 10:05:39', '2025-08-09 15:17:27', 'no');
INSERT INTO `soste` VALUES(228, 'Apollonio', '2025-08-09 09:38:18', '2025-08-09 12:20:27', 'no');
INSERT INTO `soste` VALUES(229, 'Apollonio', '2025-08-09 11:16:27', '2025-08-09 13:41:27', 'no');
INSERT INTO `soste` VALUES(230, 'Apollonio', '2025-08-09 08:28:42', '2025-08-09 11:19:27', 'no');
INSERT INTO `soste` VALUES(231, 'Apollonio', '2025-08-10 11:01:10', '2025-08-10 14:11:10', 'no');
INSERT INTO `soste` VALUES(232, 'Apollonio', '2025-08-10 15:18:10', '2025-08-10 18:16:42', 'no');
INSERT INTO `soste` VALUES(233, 'Apollonio', '2025-08-10 10:12:40', '2025-08-10 13:01:10', 'no');
INSERT INTO `soste` VALUES(234, 'Apollonio', '2025-08-10 10:45:30', '2025-08-10 12:33:10', 'no');
INSERT INTO `soste` VALUES(235, 'Apollonio', '2025-08-10 09:38:10', '2025-08-10 11:01:10', 'sì');
INSERT INTO `soste` VALUES(236, 'Apollonio', '2025-08-17 09:47:35', '2025-08-17 12:48:34', 'sì');
INSERT INTO `soste` VALUES(237, 'Apollonio', '2025-08-17 11:43:37', '2025-08-17 17:38:40', 'sì');
INSERT INTO `soste` VALUES(238, 'Apollonio', '2025-08-17 12:23:40', '2025-08-17 15:30:40', 'sì');
INSERT INTO `soste` VALUES(239, 'Apollonio', '2025-08-17 17:26:48', '2025-08-17 19:37:40', 'sì');
INSERT INTO `soste` VALUES(240, 'Apollonio', '2025-08-17 14:29:25', '2025-08-17 17:26:55', 'no');
INSERT INTO `soste` VALUES(241, 'Apollonio', '2025-08-13 08:12:37', '2025-08-13 12:32:37', 'no');
INSERT INTO `soste` VALUES(242, 'Apollonio', '2025-08-13 07:26:37', '2025-08-13 13:32:37', 'no');
INSERT INTO `soste` VALUES(243, 'Apollonio', '2025-08-13 08:41:23', '2025-08-13 15:20:37', 'sì');
INSERT INTO `soste` VALUES(244, 'Apollonio', '2025-08-13 08:47:37', '2025-08-13 16:32:37', 'no');
INSERT INTO `soste` VALUES(245, 'Apollonio', '2025-08-13 05:40:47', '2025-08-13 14:19:37', 'no');
INSERT INTO `soste` VALUES(246, 'Apollonio', '2025-08-13 07:11:44', '2025-08-13 17:20:27', 'no');
INSERT INTO `soste` VALUES(247, 'Apollonio', '2025-08-13 12:16:20', '2025-08-13 18:15:17', 'sì');
INSERT INTO `soste` VALUES(248, 'Apollonio', '2025-08-13 11:32:37', '2025-08-13 15:15:15', 'no');
INSERT INTO `soste` VALUES(249, 'Apollonio', '2025-08-13 05:19:09', '2025-08-15 12:32:15', 'sì');
INSERT INTO `soste` VALUES(250, 'Apollonio', '2025-08-13 12:32:37', '2025-08-16 17:47:08', 'sì');
INSERT INTO `soste` VALUES(251, 'Apollonio', '2025-08-21 07:36:18', '2025-08-21 13:12:17', 'no');
INSERT INTO `soste` VALUES(252, 'Apollonio', '2025-08-21 15:23:24', '2025-08-21 20:23:19', 'no');
INSERT INTO `soste` VALUES(253, 'Apollonio', '2025-08-21 04:26:39', '2025-08-24 16:25:20', 'sì');
INSERT INTO `soste` VALUES(254, 'Apollonio', '2025-08-21 07:35:16', '2025-08-21 14:08:22', 'no');
INSERT INTO `soste` VALUES(255, 'Apollonio', '2025-08-21 07:13:48', '2025-08-21 12:50:39', 'no');
INSERT INTO `soste` VALUES(256, 'Apollonio', '2025-08-21 07:36:05', '2025-08-21 13:19:27', 'sì');
INSERT INTO `soste` VALUES(257, 'Apollonio', '2025-08-21 08:40:28', '2025-08-21 16:23:17', 'sì');
INSERT INTO `soste` VALUES(258, 'Apollonio', '2025-08-21 07:26:06', '2025-08-21 12:16:29', 'no');
INSERT INTO `soste` VALUES(259, 'Apollonio', '2025-08-21 07:19:10', '2025-08-21 18:19:39', 'no');
INSERT INTO `soste` VALUES(260, 'Apollonio', '2025-08-21 18:18:39', '2025-07-24 21:49:39', 'no');
INSERT INTO `soste` VALUES(261, 'Apollonio', '2025-08-29 07:40:53', '2025-08-29 11:45:30', 'no');
INSERT INTO `soste` VALUES(262, 'Apollonio', '2025-08-29 08:26:53', '2025-08-29 15:41:53', 'no');
INSERT INTO `soste` VALUES(263, 'Apollonio', '2025-08-29 08:12:53', '2025-08-29 18:23:25', 'no');
INSERT INTO `soste` VALUES(264, 'Apollonio', '2025-08-29 09:06:09', '2025-08-29 15:26:53', 'sì');
INSERT INTO `soste` VALUES(265, 'Apollonio', '2025-08-29 09:13:32', '2025-08-31 20:26:26', 'sì');
INSERT INTO `soste` VALUES(266, 'Apollonio', '2025-08-29 11:47:26', '2025-08-30 22:49:20', 'sì');
INSERT INTO `soste` VALUES(267, 'Apollonio', '2025-08-30 04:35:22', '2025-09-01 00:27:53', 'sì');
INSERT INTO `soste` VALUES(268, 'Apollonio', '2025-08-29 11:15:53', '2025-08-29 15:12:53', 'sì');
INSERT INTO `soste` VALUES(269, 'Apollonio', '2025-08-29 21:40:08', '2025-08-30 04:17:29', 'sì');
INSERT INTO `soste` VALUES(270, 'Apollonio', '2025-08-29 18:12:10', '2025-08-29 21:40:53', 'no');
INSERT INTO `soste` VALUES(271, 'Benedetto Croce', '2025-08-02 09:21:06', '2025-08-02 11:10:17', 'sì');
INSERT INTO `soste` VALUES(272, 'Benedetto Croce', '2025-08-02 06:45:21', '2025-08-02 10:09:16', 'sì');
INSERT INTO `soste` VALUES(273, 'Benedetto Croce', '2025-08-02 04:41:18', '2025-08-03 21:38:46', 'no');
INSERT INTO `soste` VALUES(274, 'Benedetto Croce', '2025-08-02 00:10:03', '2025-08-02 05:26:16', 'no');
INSERT INTO `soste` VALUES(275, 'Benedetto Croce', '2025-08-02 19:42:17', '2025-08-03 00:13:27', 'no');
INSERT INTO `soste` VALUES(276, 'Benedetto Croce', '2025-08-02 18:00:32', '2025-08-02 23:32:19', 'no');
INSERT INTO `soste` VALUES(277, 'Benedetto Croce', '2025-08-02 07:20:18', '2025-08-02 12:38:13', 'no');
INSERT INTO `soste` VALUES(278, 'Benedetto Croce', '2025-08-02 11:26:07', '2025-07-24 13:18:46', 'no');
INSERT INTO `soste` VALUES(279, 'Benedetto Croce', '2025-08-02 15:18:38', '2025-08-02 17:14:46', 'no');
INSERT INTO `soste` VALUES(280, 'Benedetto Croce', '2025-08-02 21:29:46', '2025-08-03 02:00:46', 'sì');
INSERT INTO `soste` VALUES(281, 'Benedetto Croce', '2025-08-05 07:35:40', '2025-08-05 15:36:56', 'no');
INSERT INTO `soste` VALUES(282, 'Benedetto Croce', '2025-08-05 06:11:56', '2025-08-05 16:11:56', 'no');
INSERT INTO `soste` VALUES(283, 'Benedetto Croce', '2025-08-05 06:43:56', '2025-08-05 17:22:25', 'no');
INSERT INTO `soste` VALUES(284, 'Benedetto Croce', '2025-08-05 08:34:29', '2025-08-05 18:48:56', 'no');
INSERT INTO `soste` VALUES(285, 'Benedetto Croce', '2025-08-05 09:00:09', '2025-08-05 15:33:18', 'no');
INSERT INTO `soste` VALUES(286, 'Benedetto Croce', '2025-08-05 07:43:56', '2025-08-05 18:36:56', 'no');
INSERT INTO `soste` VALUES(287, 'Benedetto Croce', '2025-08-05 08:42:17', '2025-08-05 18:11:56', 'no');
INSERT INTO `soste` VALUES(288, 'Benedetto Croce', '2025-08-05 12:39:56', '2025-08-05 16:34:56', 'no');
INSERT INTO `soste` VALUES(289, 'Benedetto Croce', '2025-08-05 18:20:39', '2025-08-05 22:38:19', 'no');
INSERT INTO `soste` VALUES(290, 'Benedetto Croce', '2025-08-05 07:39:16', '2025-08-05 16:11:56', 'no');
INSERT INTO `soste` VALUES(291, 'Benedetto Croce', '2025-08-11 06:39:22', '2025-08-15 12:40:26', 'sì');
INSERT INTO `soste` VALUES(292, 'Benedetto Croce', '2025-08-11 07:15:20', '2025-08-11 17:36:22', 'no');
INSERT INTO `soste` VALUES(293, 'Benedetto Croce', '2025-08-11 07:15:24', '2025-08-11 14:49:20', 'no');
INSERT INTO `soste` VALUES(294, 'Benedetto Croce', '2025-08-11 06:17:15', '2025-08-12 16:46:21', 'sì');
INSERT INTO `soste` VALUES(295, 'Benedetto Croce', '2025-08-11 07:34:14', '2025-08-11 18:37:19', 'sì');
INSERT INTO `soste` VALUES(296, 'Benedetto Croce', '2025-08-11 16:21:24', '2025-08-11 20:38:23', 'no');
INSERT INTO `soste` VALUES(297, 'Benedetto Croce', '2025-08-11 07:46:27', '2025-08-11 18:40:33', 'no');
INSERT INTO `soste` VALUES(298, 'Benedetto Croce', '2025-08-11 07:38:12', '2025-08-11 16:27:48', 'no');
INSERT INTO `soste` VALUES(299, 'Benedetto Croce', '2025-08-11 08:43:23', '2025-08-11 11:42:27', 'no');
INSERT INTO `soste` VALUES(300, 'Benedetto Croce', '2025-08-11 09:09:48', '2025-08-11 13:27:48', 'sì');
INSERT INTO `soste` VALUES(301, 'Benedetto Croce', '2025-08-14 07:23:32', '2025-08-14 16:44:08', 'no');
INSERT INTO `soste` VALUES(302, 'Benedetto Croce', '2025-08-14 07:27:30', '2025-08-14 15:44:08', 'sì');
INSERT INTO `soste` VALUES(303, 'Benedetto Croce', '2025-08-14 13:21:32', '2025-08-17 16:22:08', 'no');
INSERT INTO `soste` VALUES(304, 'Benedetto Croce', '2025-08-15 07:08:39', '2025-08-16 18:47:08', 'no');
INSERT INTO `soste` VALUES(305, 'Benedetto Croce', '2025-08-14 07:33:08', '2025-08-15 22:32:08', 'sì');
INSERT INTO `soste` VALUES(306, 'Benedetto Croce', '2025-08-15 06:29:44', '2025-07-24 22:44:08', 'sì');
INSERT INTO `soste` VALUES(307, 'Benedetto Croce', '2025-08-14 07:44:08', '2025-08-14 16:34:08', 'sì');
INSERT INTO `soste` VALUES(308, 'Benedetto Croce', '2025-08-14 08:44:08', '2025-08-14 18:29:43', 'sì');
INSERT INTO `soste` VALUES(309, 'Benedetto Croce', '2025-08-14 09:44:08', '2025-08-15 19:24:46', 'no');
INSERT INTO `soste` VALUES(310, 'Benedetto Croce', '2025-08-14 08:34:08', '2025-08-14 18:34:40', 'no');
INSERT INTO `soste` VALUES(311, 'Benedetto Croce', '2025-08-17 10:47:43', '2025-08-17 13:19:50', 'sì');
INSERT INTO `soste` VALUES(312, 'Benedetto Croce', '2025-08-17 11:47:35', '2025-08-17 17:01:12', 'no');
INSERT INTO `soste` VALUES(313, 'Benedetto Croce', '2025-08-17 09:46:25', '2025-08-17 12:20:46', 'no');
INSERT INTO `soste` VALUES(314, 'Benedetto Croce', '2025-08-17 20:28:40', '2025-08-17 22:50:35', 'sì');
INSERT INTO `soste` VALUES(315, 'Benedetto Croce', '2025-08-17 18:29:41', '2025-08-17 21:39:40', 'no');
INSERT INTO `soste` VALUES(316, 'Benedetto Croce', '2025-08-24 08:45:26', '2025-08-24 13:40:31', 'sì');
INSERT INTO `soste` VALUES(317, 'Benedetto Croce', '2025-08-24 12:26:41', '2025-08-24 15:31:37', 'sì');
INSERT INTO `soste` VALUES(318, 'Benedetto Croce', '2025-08-24 11:43:30', '2025-08-24 14:01:12', 'no');
INSERT INTO `soste` VALUES(319, 'Benedetto Croce', '2025-08-24 17:36:30', '2025-08-24 20:43:36', 'no');
INSERT INTO `soste` VALUES(320, 'Benedetto Croce', '2025-08-24 15:30:52', '2025-08-24 20:43:48', 'no');
INSERT INTO `soste` VALUES(321, 'Benedetto Croce', '2025-08-20 07:36:24', '2025-08-20 18:07:59', 'no');
INSERT INTO `soste` VALUES(322, 'Benedetto Croce', '2025-08-20 07:46:30', '2025-08-20 19:17:39', 'no');
INSERT INTO `soste` VALUES(323, 'Benedetto Croce', '2025-08-20 07:42:50', '2025-08-20 16:39:29', 'no');
INSERT INTO `soste` VALUES(324, 'Benedetto Croce', '2025-08-20 08:34:12', '2025-08-20 18:15:15', 'sì');
INSERT INTO `soste` VALUES(325, 'Benedetto Croce', '2025-08-20 08:51:38', '2025-08-20 17:36:59', 'sì');
INSERT INTO `soste` VALUES(326, 'Benedetto Croce', '2025-08-20 08:08:34', '2025-08-20 18:30:19', 'no');
INSERT INTO `soste` VALUES(327, 'Benedetto Croce', '2025-08-20 10:13:43', '2025-08-20 15:17:32', 'no');
INSERT INTO `soste` VALUES(328, 'Benedetto Croce', '2025-08-20 11:46:22', '2025-08-20 13:25:24', 'sì');
INSERT INTO `soste` VALUES(329, 'Benedetto Croce', '2025-08-20 17:44:25', '2025-07-24 21:33:26', 'sì');
INSERT INTO `soste` VALUES(330, 'Benedetto Croce', '2025-08-20 19:30:40', '2025-08-21 00:29:26', 'sì');
INSERT INTO `soste` VALUES(331, 'Benedetto Croce', '2025-08-26 06:03:22', '2025-08-26 10:27:19', 'sì');
INSERT INTO `soste` VALUES(332, 'Benedetto Croce', '2025-07-24 08:45:17', '2025-08-26 10:42:19', 'sì');
INSERT INTO `soste` VALUES(333, 'Benedetto Croce', '2025-08-26 11:41:17', '2025-08-26 17:24:20', 'no');
INSERT INTO `soste` VALUES(334, 'Benedetto Croce', '2025-08-26 12:23:26', '2025-08-26 16:24:13', 'sì');
INSERT INTO `soste` VALUES(335, 'Benedetto Croce', '2025-08-26 07:42:15', '2025-08-26 17:25:15', 'sì');
INSERT INTO `soste` VALUES(336, 'Benedetto Croce', '2025-08-26 07:38:19', '2025-08-26 13:45:18', 'no');
INSERT INTO `soste` VALUES(337, 'Benedetto Croce', '2025-08-26 08:42:14', '2025-08-26 12:45:23', 'no');
INSERT INTO `soste` VALUES(338, 'Benedetto Croce', '2025-08-26 12:21:12', '2025-08-26 20:32:15', 'no');
INSERT INTO `soste` VALUES(339, 'Benedetto Croce', '2025-08-26 07:53:21', '2025-08-26 13:26:20', 'no');
INSERT INTO `soste` VALUES(340, 'Benedetto Croce', '2025-08-26 13:27:19', '2025-08-26 22:01:37', 'no');
INSERT INTO `soste` VALUES(341, 'Benedetto Croce', '2025-08-29 08:29:30', '2025-08-29 17:34:39', 'sì');
INSERT INTO `soste` VALUES(342, 'Benedetto Croce', '2025-08-29 08:39:27', '2025-08-29 15:30:50', 'sì');
INSERT INTO `soste` VALUES(343, 'Benedetto Croce', '2025-08-29 08:52:22', '2025-08-29 14:33:47', 'sì');
INSERT INTO `soste` VALUES(344, 'Benedetto Croce', '2025-08-29 12:49:34', '2025-08-29 20:36:43', 'no');
INSERT INTO `soste` VALUES(345, 'Benedetto Croce', '2025-08-29 08:42:33', '2025-08-29 16:51:07', 'sì');
INSERT INTO `soste` VALUES(346, 'Benedetto Croce', '2025-08-29 05:37:32', '2025-08-31 22:37:33', 'no');
INSERT INTO `soste` VALUES(347, 'Benedetto Croce', '2025-08-29 11:48:38', '2025-08-29 18:47:38', 'sì');
INSERT INTO `soste` VALUES(348, 'Benedetto Croce', '2025-08-29 16:24:45', '2025-08-29 18:46:32', 'sì');
INSERT INTO `soste` VALUES(349, 'Benedetto Croce', '2025-08-29 06:50:37', '2025-08-30 17:45:07', 'sì');
INSERT INTO `soste` VALUES(350, 'Benedetto Croce', '2025-08-29 17:40:07', '2025-08-30 02:45:26', 'sì');
INSERT INTO `soste` VALUES(351, 'Benedetto Croce', '2025-08-31 06:55:33', '2025-08-31 12:12:15', 'no');
INSERT INTO `soste` VALUES(352, 'Benedetto Croce', '2025-08-31 06:49:27', '2025-08-31 19:41:28', 'no');
INSERT INTO `soste` VALUES(353, 'Benedetto Croce', '2025-08-31 08:08:40', '2025-08-31 11:41:37', 'no');
INSERT INTO `soste` VALUES(354, 'Benedetto Croce', '2025-08-31 14:18:39', '2025-08-31 14:44:33', 'no');
INSERT INTO `soste` VALUES(355, 'Benedetto Croce', '2025-08-31 11:41:36', '2025-08-31 18:42:15', 'no');
INSERT INTO `soste` VALUES(356, 'Benedetto Croce', '2025-08-31 09:31:15', '2025-08-31 12:00:15', 'no');
INSERT INTO `soste` VALUES(357, 'Benedetto Croce', '2025-08-31 10:18:15', '2025-08-31 13:46:36', 'no');
INSERT INTO `soste` VALUES(358, 'Benedetto Croce', '2025-08-31 14:49:40', '2025-08-31 17:43:25', 'sì');
INSERT INTO `soste` VALUES(359, 'Benedetto Croce', '2025-08-31 12:43:40', '2025-08-31 18:43:15', 'sì');
INSERT INTO `soste` VALUES(360, 'Benedetto Croce', '2025-08-31 14:32:41', '2025-08-31 19:47:15', 'no');
INSERT INTO `soste` VALUES(361, 'BresciaDue', '2025-08-01 19:35:34', '2025-08-02 00:46:34', 'no');
INSERT INTO `soste` VALUES(362, 'BresciaDue', '2025-08-01 19:10:44', '2025-08-02 01:47:34', 'no');
INSERT INTO `soste` VALUES(363, 'BresciaDue', '2025-08-01 05:36:39', '2025-08-03 22:31:13', 'no');
INSERT INTO `soste` VALUES(364, 'BresciaDue', '2025-08-01 21:50:35', '2025-08-02 05:11:13', 'no');
INSERT INTO `soste` VALUES(365, 'BresciaDue', '2025-08-01 10:21:34', '2025-08-01 18:46:13', 'no');
INSERT INTO `soste` VALUES(366, 'BresciaDue', '2025-08-01 08:45:36', '2025-08-01 12:00:13', 'no');
INSERT INTO `soste` VALUES(367, 'BresciaDue', '2025-08-01 14:14:13', '2025-08-01 16:31:13', 'no');
INSERT INTO `soste` VALUES(368, 'BresciaDue', '2025-08-01 14:00:13', '2025-08-01 18:41:13', 'no');
INSERT INTO `soste` VALUES(369, 'BresciaDue', '2025-08-01 05:06:13', '2025-08-02 23:52:13', 'no');
INSERT INTO `soste` VALUES(370, 'BresciaDue', '2025-08-01 11:09:13', '2025-08-01 15:31:13', 'no');
INSERT INTO `soste` VALUES(371, 'BresciaDue', '2025-08-01 17:22:13', '2025-08-01 22:31:13', 'no');
INSERT INTO `soste` VALUES(372, 'BresciaDue', '2025-08-01 10:31:13', '2025-08-01 17:31:13', 'no');
INSERT INTO `soste` VALUES(373, 'BresciaDue', '2025-08-03 09:47:29', '2025-08-03 12:18:18', 'no');
INSERT INTO `soste` VALUES(374, 'BresciaDue', '2025-08-03 16:52:29', '2025-08-03 21:31:29', 'sì');
INSERT INTO `soste` VALUES(375, 'BresciaDue', '2025-08-03 13:14:29', '2025-08-03 14:28:42', 'no');
INSERT INTO `soste` VALUES(376, 'BresciaDue', '2025-08-03 05:37:51', '2025-08-03 21:43:19', 'no');
INSERT INTO `soste` VALUES(377, 'BresciaDue', '2025-08-03 09:10:48', '2025-08-04 00:12:29', 'no');
INSERT INTO `soste` VALUES(378, 'BresciaDue', '2025-08-03 14:47:35', '2025-08-03 18:52:45', 'no');
INSERT INTO `soste` VALUES(379, 'BresciaDue', '2025-08-03 08:10:29', '2025-08-03 14:24:29', 'no');
INSERT INTO `soste` VALUES(380, 'BresciaDue', '2025-07-25 08:47:29', '2025-08-03 11:17:47', 'no');
INSERT INTO `soste` VALUES(381, 'BresciaDue', '2025-08-03 15:50:41', '2025-08-03 18:47:17', 'no');
INSERT INTO `soste` VALUES(382, 'BresciaDue', '2025-08-03 17:29:43', '2025-08-03 20:17:29', 'no');
INSERT INTO `soste` VALUES(383, 'BresciaDue', '2025-08-03 07:32:47', '2025-08-03 19:21:43', 'no');
INSERT INTO `soste` VALUES(384, 'BresciaDue', '2025-08-03 07:47:29', '2025-08-03 15:14:56', 'no');
INSERT INTO `soste` VALUES(385, 'BresciaDue', '2025-08-06 06:46:36', '2025-08-06 15:27:31', 'no');
INSERT INTO `soste` VALUES(386, 'BresciaDue', '2025-08-06 08:43:33', '2025-08-06 14:48:05', 'no');
INSERT INTO `soste` VALUES(387, 'BresciaDue', '2025-08-06 09:48:40', '2025-08-06 13:08:05', 'no');
INSERT INTO `soste` VALUES(388, 'BresciaDue', '2025-08-06 12:03:29', '2025-08-06 13:51:05', 'sì');
INSERT INTO `soste` VALUES(389, 'BresciaDue', '2025-08-06 07:51:36', '2025-08-06 15:10:34', 'no');
INSERT INTO `soste` VALUES(390, 'BresciaDue', '2025-08-06 12:09:05', '2025-07-25 14:50:17', 'no');
INSERT INTO `soste` VALUES(391, 'BresciaDue', '2025-08-06 19:13:27', '2025-08-06 21:49:21', 'no');
INSERT INTO `soste` VALUES(392, 'BresciaDue', '2025-08-06 08:46:31', '2025-08-06 10:17:05', 'sì');
INSERT INTO `soste` VALUES(393, 'BresciaDue', '2025-08-06 10:40:05', '2025-07-25 15:17:21', 'sì');
INSERT INTO `soste` VALUES(394, 'BresciaDue', '2025-08-06 19:34:43', '2025-08-06 22:34:47', 'no');
INSERT INTO `soste` VALUES(395, 'BresciaDue', '2025-08-06 13:32:25', '2025-08-06 20:26:05', 'no');
INSERT INTO `soste` VALUES(396, 'BresciaDue', '2025-08-06 09:35:35', '2025-08-06 16:34:43', 'no');
INSERT INTO `soste` VALUES(397, 'BresciaDue', '2025-08-08 07:36:19', '2025-07-25 15:05:27', 'no');
INSERT INTO `soste` VALUES(398, 'BresciaDue', '2025-08-08 07:38:13', '2025-08-08 12:05:33', 'no');
INSERT INTO `soste` VALUES(399, 'BresciaDue', '2025-08-08 14:16:26', '2025-07-25 20:09:50', 'no');
INSERT INTO `soste` VALUES(400, 'BresciaDue', '2025-08-08 10:29:50', '2025-08-08 16:44:13', 'no');
INSERT INTO `soste` VALUES(401, 'BresciaDue', '2025-08-08 17:29:50', '2025-08-08 23:22:33', 'no');
INSERT INTO `soste` VALUES(402, 'BresciaDue', '2025-08-08 08:29:50', '2025-08-08 17:29:50', 'no');
INSERT INTO `soste` VALUES(403, 'BresciaDue', '2025-08-08 11:11:39', '2025-08-08 15:39:20', 'sì');
INSERT INTO `soste` VALUES(404, 'BresciaDue', '2025-08-08 08:43:19', '2025-08-08 17:29:50', 'sì');
INSERT INTO `soste` VALUES(405, 'BresciaDue', '2025-08-08 21:29:50', '2025-08-09 02:14:35', 'sì');
INSERT INTO `soste` VALUES(406, 'BresciaDue', '2025-08-08 10:29:50', '2025-08-08 13:12:50', 'no');
INSERT INTO `soste` VALUES(407, 'BresciaDue', '2025-08-08 21:46:18', '2025-08-09 00:29:19', 'no');
INSERT INTO `soste` VALUES(408, 'BresciaDue', '2025-08-08 11:29:50', '2025-08-08 18:41:23', 'no');
INSERT INTO `soste` VALUES(409, 'BresciaDue', '2025-08-11 07:16:29', '2025-08-11 15:45:42', NULL);
INSERT INTO `soste` VALUES(410, 'BresciaDue', '2025-08-11 08:13:42', '2025-08-11 17:45:42', 'no');
INSERT INTO `soste` VALUES(411, 'BresciaDue', '2025-08-11 12:22:42', '2025-08-11 19:12:19', 'no');
INSERT INTO `soste` VALUES(412, 'BresciaDue', '2025-08-11 10:16:42', '2025-08-11 17:26:25', 'no');
INSERT INTO `soste` VALUES(413, 'BresciaDue', '2025-08-11 07:30:23', '2025-08-11 17:14:25', 'sì');
INSERT INTO `soste` VALUES(414, 'BresciaDue', '2025-08-11 08:12:30', '2025-08-11 17:33:17', 'sì');
INSERT INTO `soste` VALUES(415, 'BresciaDue', '2025-08-11 07:17:32', '2025-08-11 17:20:22', 'no');
INSERT INTO `soste` VALUES(416, 'BresciaDue', '2025-08-11 11:22:27', '2025-08-11 13:23:13', 'no');
INSERT INTO `soste` VALUES(417, 'BresciaDue', '2025-08-11 15:19:24', '2025-08-11 17:10:26', 'sì');
INSERT INTO `soste` VALUES(418, 'BresciaDue', '2025-08-11 08:34:55', '2025-08-11 18:23:26', 'sì');
INSERT INTO `soste` VALUES(419, 'BresciaDue', '2025-08-11 16:16:42', '2025-08-11 19:28:31', 'no');
INSERT INTO `soste` VALUES(420, 'BresciaDue', '2025-08-11 14:22:42', '2025-08-11 19:26:24', 'no');
INSERT INTO `soste` VALUES(421, 'BresciaDue', '2025-08-14 08:32:37', '2025-08-14 14:28:48', 'sì');
INSERT INTO `soste` VALUES(422, 'BresciaDue', '2025-08-14 08:41:45', '2025-08-16 19:43:40', 'no');
INSERT INTO `soste` VALUES(423, 'BresciaDue', '2025-08-14 07:40:40', '2025-08-14 16:27:44', 'no');
INSERT INTO `soste` VALUES(424, 'BresciaDue', '2025-08-14 12:26:23', '2025-08-14 15:15:41', 'no');
INSERT INTO `soste` VALUES(425, 'BresciaDue', '2025-08-14 18:35:43', '2025-08-16 00:27:48', 'no');
INSERT INTO `soste` VALUES(426, 'BresciaDue', '2025-08-14 08:39:41', '2025-08-17 12:46:39', 'no');
INSERT INTO `soste` VALUES(427, 'BresciaDue', '2025-08-14 08:41:23', '2025-08-15 18:42:33', 'no');
INSERT INTO `soste` VALUES(428, 'BresciaDue', '2025-08-15 09:36:55', '2025-08-15 21:40:40', 'no');
INSERT INTO `soste` VALUES(429, 'BresciaDue', '2025-08-14 11:37:38', '2025-08-14 17:29:45', 'no');
INSERT INTO `soste` VALUES(430, 'BresciaDue', '2025-08-14 09:41:23', '2025-08-15 16:40:37', 'sì');
INSERT INTO `soste` VALUES(431, 'BresciaDue', '2025-08-14 08:39:50', '2025-08-14 17:48:32', 'sì');
INSERT INTO `soste` VALUES(432, 'BresciaDue', '2025-08-14 16:20:40', '2025-08-14 22:50:23', 'no');
INSERT INTO `soste` VALUES(433, 'BresciaDue', '2025-08-19 08:05:07', '2025-08-19 15:28:44', 'sì');
INSERT INTO `soste` VALUES(434, 'BresciaDue', '2025-08-19 11:36:31', '2025-08-19 17:37:48', 'no');
INSERT INTO `soste` VALUES(435, 'BresciaDue', '2025-08-19 12:43:50', '2025-08-19 15:41:16', 'no');
INSERT INTO `soste` VALUES(436, 'BresciaDue', '2025-08-19 07:40:18', '2025-08-19 16:31:16', 'sì');
INSERT INTO `soste` VALUES(437, 'BresciaDue', '2025-08-19 12:21:50', '2025-08-19 14:34:19', 'sì');
INSERT INTO `soste` VALUES(438, 'BresciaDue', '2025-08-19 08:41:50', '2025-08-19 17:43:29', 'no');
INSERT INTO `soste` VALUES(439, 'BresciaDue', '2025-08-19 14:43:22', '2025-08-19 15:08:22', 'no');
INSERT INTO `soste` VALUES(440, 'BresciaDue', '2025-08-19 12:49:15', '2025-08-19 13:08:50', 'no');
INSERT INTO `soste` VALUES(441, 'BresciaDue', '2025-08-19 07:50:28', '2025-08-19 16:41:27', 'no');
INSERT INTO `soste` VALUES(442, 'BresciaDue', '2025-08-19 08:47:29', '2025-08-19 18:12:40', 'sì');
INSERT INTO `soste` VALUES(443, 'BresciaDue', '2025-08-19 08:53:26', '2025-07-25 16:39:12', 'no');
INSERT INTO `soste` VALUES(444, 'BresciaDue', '2025-08-19 17:32:24', '2025-08-19 21:49:29', 'no');
INSERT INTO `soste` VALUES(445, 'BresciaDue', '2025-08-24 09:11:47', '2025-08-24 10:50:39', 'sì');
INSERT INTO `soste` VALUES(446, 'BresciaDue', '2025-08-24 11:20:51', '2025-08-24 13:42:31', 'no');
INSERT INTO `soste` VALUES(447, 'BresciaDue', '2025-08-24 08:48:33', '2025-08-24 12:03:13', 'sì');
INSERT INTO `soste` VALUES(448, 'BresciaDue', '2025-08-24 12:15:13', '2025-08-24 14:53:24', 'no');
INSERT INTO `soste` VALUES(449, 'BresciaDue', '2025-08-24 17:21:50', '2025-08-24 19:20:43', 'no');
INSERT INTO `soste` VALUES(450, 'BresciaDue', '2025-08-24 18:14:38', '2025-08-24 20:43:39', 'no');
INSERT INTO `soste` VALUES(451, 'BresciaDue', '2025-08-27 08:17:15', '2025-08-27 15:29:39', 'no');
INSERT INTO `soste` VALUES(452, 'BresciaDue', '2025-08-27 08:10:29', '2025-08-27 16:35:29', 'no');
INSERT INTO `soste` VALUES(453, 'BresciaDue', '2025-08-27 08:53:29', '2025-08-27 19:44:29', 'sì');
INSERT INTO `soste` VALUES(454, 'BresciaDue', '2025-08-27 09:00:29', '2025-08-27 18:50:29', 'sì');
INSERT INTO `soste` VALUES(455, 'BresciaDue', '2025-08-27 12:50:13', '2025-08-27 20:18:36', 'no');
INSERT INTO `soste` VALUES(456, 'BresciaDue', '2025-08-27 12:22:29', '2025-08-27 20:31:29', 'sì');
INSERT INTO `soste` VALUES(457, 'BresciaDue', '2025-08-27 08:47:29', '2025-08-27 17:26:29', 'no');
INSERT INTO `soste` VALUES(458, 'BresciaDue', '2025-08-27 07:40:29', '2025-08-27 17:43:29', 'sì');
INSERT INTO `soste` VALUES(459, 'BresciaDue', '2025-08-27 07:27:12', '2025-08-27 18:26:29', 'sì');
INSERT INTO `soste` VALUES(460, 'BresciaDue', '2025-08-27 07:44:17', '2025-08-27 16:10:29', 'no');
INSERT INTO `soste` VALUES(461, 'BresciaDue', '2025-08-27 07:43:44', '2025-08-27 15:10:29', 'no');
INSERT INTO `soste` VALUES(462, 'BresciaDue', '2025-08-27 08:39:29', '2025-08-27 18:10:29', 'no');
INSERT INTO `soste` VALUES(463, 'BresciaDue', '2025-08-30 10:50:38', '2025-08-30 15:50:21', 'no');
INSERT INTO `soste` VALUES(464, 'BresciaDue', '2025-08-30 11:50:21', '2025-08-30 14:25:40', 'no');
INSERT INTO `soste` VALUES(465, 'BresciaDue', '2025-08-30 13:19:40', '2025-08-30 17:17:37', 'no');
INSERT INTO `soste` VALUES(466, 'BresciaDue', '2025-08-30 10:08:42', '2025-08-30 15:50:21', 'sì');
INSERT INTO `soste` VALUES(467, 'BresciaDue', '2025-08-30 15:43:41', '2025-08-30 18:52:21', 'no');
INSERT INTO `soste` VALUES(468, 'BresciaDue', '2025-08-30 16:10:41', '2025-08-30 19:20:21', 'no');
INSERT INTO `soste` VALUES(469, 'BresciaDue', '2025-08-30 19:16:45', '2025-08-30 23:42:41', 'sì');
INSERT INTO `soste` VALUES(470, 'BresciaDue', '2025-08-30 21:40:36', '2025-08-31 02:07:42', 'no');
INSERT INTO `soste` VALUES(471, 'BresciaDue', '2025-08-30 20:57:38', '2025-08-31 00:24:21', 'no');
INSERT INTO `soste` VALUES(472, 'BresciaDue', '2025-08-30 18:33:39', '2025-08-30 23:46:42', 'sì');
INSERT INTO `soste` VALUES(473, 'BresciaDue', '2025-08-30 13:11:21', '2025-08-30 17:24:41', 'no');
INSERT INTO `soste` VALUES(474, 'BresciaDue', '2025-08-30 19:08:29', '2025-08-30 23:26:43', 'no');
INSERT INTO `soste` VALUES(475, 'Goito', '2025-08-02 10:16:46', '2025-08-02 12:43:40', 'no ');
INSERT INTO `soste` VALUES(476, 'Goito', '2025-08-02 10:39:40', '2025-08-02 14:22:28', 'no');
INSERT INTO `soste` VALUES(477, 'Goito', '2025-08-02 14:22:50', '2025-08-02 17:46:15', 'sì');
INSERT INTO `soste` VALUES(478, 'Goito', '2025-08-02 15:45:49', '2025-08-02 19:09:14', 'sì');
INSERT INTO `soste` VALUES(479, 'Goito', '2025-08-02 03:19:47', '2025-08-03 19:44:54', 'sì');
INSERT INTO `soste` VALUES(480, 'Goito', '2025-08-02 15:29:46', '2025-08-02 20:28:28', 'no');
INSERT INTO `soste` VALUES(481, 'Goito', '2025-08-02 19:14:45', '2025-08-03 00:07:45', 'no');
INSERT INTO `soste` VALUES(482, 'Goito', '2025-08-02 18:44:11', '2025-08-02 23:22:28', 'sì');
INSERT INTO `soste` VALUES(483, 'Goito', '2025-08-02 22:04:40', '2025-08-03 03:26:46', 'no');
INSERT INTO `soste` VALUES(484, 'Goito', '2025-08-02 10:10:45', '2025-08-02 14:44:10', 'no');
INSERT INTO `soste` VALUES(485, 'Goito', '2025-08-02 09:14:44', '2025-08-02 11:39:38', 'sì');
INSERT INTO `soste` VALUES(486, 'Goito', '2025-08-02 11:52:43', '2025-08-02 14:17:01', 'sì');
INSERT INTO `soste` VALUES(487, 'Goito', '2025-08-06 07:22:40', '2025-08-06 17:43:15', 'no');
INSERT INTO `soste` VALUES(488, 'Goito', '2025-08-06 08:12:44', '2025-08-06 12:11:15', 'no');
INSERT INTO `soste` VALUES(489, 'Goito', '2025-08-06 07:44:29', '2025-08-06 15:08:40', 'no');
INSERT INTO `soste` VALUES(490, 'Goito', '2025-08-06 07:53:25', '2025-08-06 12:09:39', 'no');
INSERT INTO `soste` VALUES(491, 'Goito', '2025-08-06 06:48:34', '2025-08-06 12:05:41', 'no');
INSERT INTO `soste` VALUES(492, 'Goito', '2025-08-06 08:12:36', '2025-08-06 15:36:46', 'no');
INSERT INTO `soste` VALUES(493, 'Goito', '2025-08-06 07:46:36', '2025-08-06 17:47:15', 'no');
INSERT INTO `soste` VALUES(494, 'Goito', '2025-08-06 07:47:36', '2025-08-06 16:45:15', 'no');
INSERT INTO `soste` VALUES(495, 'Goito', '2025-08-06 07:51:15', '2025-08-06 14:54:15', 'no');
INSERT INTO `soste` VALUES(496, 'Goito', '2025-08-06 18:29:15', '2025-08-06 20:29:51', 'no');
INSERT INTO `soste` VALUES(497, 'Goito', '2025-08-06 19:19:39', '2025-08-06 23:38:36', 'no');
INSERT INTO `soste` VALUES(498, 'Goito', '2025-08-06 12:47:39', '2025-08-06 18:10:36', 'no');
INSERT INTO `soste` VALUES(499, 'Goito', '2025-08-10 09:21:46', '2025-08-10 12:15:43', 'sì');
INSERT INTO `soste` VALUES(500, 'Goito', '2025-08-10 10:49:33', '2025-07-26 13:05:37', 'no');
INSERT INTO `soste` VALUES(501, 'Goito', '2025-08-10 14:11:43', '2025-08-10 17:02:48', 'no');
INSERT INTO `soste` VALUES(502, 'Goito', '2025-08-10 10:21:45', '2025-08-10 18:38:18', 'no');
INSERT INTO `soste` VALUES(503, 'Goito', '2025-08-10 15:51:40', '2025-08-10 19:15:48', 'sì');
INSERT INTO `soste` VALUES(504, 'Goito', '2025-08-10 16:08:40', '2025-08-10 19:49:39', 'sì');
INSERT INTO `soste` VALUES(505, 'Goito', '2025-08-31 10:52:18', '2025-08-31 20:38:47', 'no');
INSERT INTO `soste` VALUES(506, 'Goito', '2025-08-31 08:11:50', '2025-07-26 13:17:47', 'no');
INSERT INTO `soste` VALUES(507, 'Goito', '2025-08-31 15:13:39', '2025-08-31 17:51:42', 'no');
INSERT INTO `soste` VALUES(508, 'Goito', '2025-08-31 09:38:47', '2025-08-31 12:00:37', 'no');
INSERT INTO `soste` VALUES(509, 'Goito', '2025-08-31 11:16:44', '2025-07-26 14:21:42', 'no');
INSERT INTO `soste` VALUES(510, 'Goito', '2025-08-31 17:38:18', '2025-08-31 20:12:50', 'no');
INSERT INTO `soste` VALUES(511, 'Goito', '2025-08-15 06:40:23', '2025-08-15 20:38:11', 'no');
INSERT INTO `soste` VALUES(512, 'Goito', '2025-08-15 21:41:16', '2025-08-16 03:13:45', 'sì');
INSERT INTO `soste` VALUES(513, 'Goito', '2025-08-15 19:19:34', '2025-07-26 22:40:34', 'no');
INSERT INTO `soste` VALUES(514, 'Goito', '2025-08-15 20:45:34', '2025-08-16 00:19:34', 'no');
INSERT INTO `soste` VALUES(515, 'Goito', '2025-08-15 09:41:34', '2025-08-15 13:19:34', 'no');
INSERT INTO `soste` VALUES(516, 'Goito', '2025-08-15 16:38:10', '2025-08-15 20:36:12', 'sì');
INSERT INTO `soste` VALUES(517, 'Goito', '2025-08-15 17:24:13', '2025-08-15 21:45:15', 'sì');
INSERT INTO `soste` VALUES(518, 'Goito', '2025-08-15 11:19:34', '2025-07-26 15:37:26', 'sì');
INSERT INTO `soste` VALUES(519, 'Goito', '2025-08-18 07:28:20', '2025-08-18 17:41:19', 'no');
INSERT INTO `soste` VALUES(520, 'Goito', '2025-08-18 07:42:20', '2025-08-18 15:43:30', 'no');
INSERT INTO `soste` VALUES(521, 'Goito', '2025-08-18 07:37:39', '2025-08-18 16:39:22', 'sì');
INSERT INTO `soste` VALUES(522, 'Goito', '2025-08-18 08:22:46', '2025-08-18 17:32:12', 'sì');
INSERT INTO `soste` VALUES(523, 'Goito', '2025-08-18 08:15:12', '2025-08-18 17:50:12', 'no');
INSERT INTO `soste` VALUES(524, 'Goito', '2025-08-18 08:49:23', '2025-07-26 18:37:46', 'no');
INSERT INTO `soste` VALUES(525, 'Goito', '2025-08-18 08:54:15', '2025-08-18 14:12:25', 'no');
INSERT INTO `soste` VALUES(526, 'Goito', '2025-08-18 10:04:16', '2025-08-18 12:36:20', 'no');
INSERT INTO `soste` VALUES(527, 'Goito', '2025-08-18 12:09:13', '2025-08-18 16:45:16', 'no');
INSERT INTO `soste` VALUES(528, 'Goito', '2025-08-18 13:08:19', '2025-08-18 19:15:19', 'no');
INSERT INTO `soste` VALUES(529, 'Goito', '2025-08-18 07:34:20', '2025-08-18 15:24:46', 'no');
INSERT INTO `soste` VALUES(530, 'Goito', '2025-08-18 08:32:22', '2025-08-18 18:37:24', 'no');
INSERT INTO `soste` VALUES(531, 'Goito', '2025-08-22 07:50:34', '2025-08-22 15:36:09', 'no');
INSERT INTO `soste` VALUES(532, 'Goito', '2025-08-22 08:50:38', '2025-08-22 15:24:33', 'no');
INSERT INTO `soste` VALUES(533, 'Goito', '2025-08-22 10:45:33', '2025-08-22 17:19:41', 'no');
INSERT INTO `soste` VALUES(534, 'Goito', '2025-08-22 09:18:32', '2025-08-22 19:19:43', 'no');
INSERT INTO `soste` VALUES(535, 'Goito', '2025-08-22 13:13:29', '2025-08-22 20:20:36', 'no');
INSERT INTO `soste` VALUES(536, 'Goito', '2025-08-22 13:55:41', '2025-07-26 17:29:33', 'no');
INSERT INTO `soste` VALUES(537, 'Goito', '2025-08-22 10:09:47', '2025-07-26 15:36:34', 'no');
INSERT INTO `soste` VALUES(538, 'Goito', '2025-08-22 20:48:36', '2025-08-23 02:44:32', 'no');
INSERT INTO `soste` VALUES(539, 'Goito', '2025-08-22 21:07:24', '2025-08-23 00:14:30', 'no');
INSERT INTO `soste` VALUES(540, 'Goito', '2025-08-22 15:36:09', '2025-08-22 18:19:46', 'no');
INSERT INTO `soste` VALUES(541, 'Goito', '2025-08-22 09:45:31', '2025-08-22 17:18:35', 'no');
INSERT INTO `soste` VALUES(542, 'Goito', '2025-08-22 10:40:38', '2025-08-22 14:45:36', 'no');
INSERT INTO `soste` VALUES(543, 'Goito', '2025-08-26 07:43:31', '2025-08-26 18:13:42', 'sì');
INSERT INTO `soste` VALUES(544, 'Goito', '2025-08-26 08:10:31', '2025-08-26 15:20:43', 'no');
INSERT INTO `soste` VALUES(545, 'Goito', '2025-08-26 08:22:46', '2025-08-26 16:22:44', 'sì');
INSERT INTO `soste` VALUES(546, 'Goito', '2025-08-26 08:24:39', '2025-08-26 19:32:37', 'no');
INSERT INTO `soste` VALUES(547, 'Goito', '2025-08-26 09:22:42', '2025-08-26 12:05:43', 'no');
INSERT INTO `soste` VALUES(548, 'Goito', '2025-08-26 08:19:47', '2025-08-26 10:43:31', 'sì');
INSERT INTO `soste` VALUES(549, 'Goito', '2025-08-26 07:43:17', '2025-08-26 14:14:31', 'sì');
INSERT INTO `soste` VALUES(550, 'Goito', '2025-08-26 11:47:44', '2025-08-26 13:12:51', 'sì');
INSERT INTO `soste` VALUES(551, 'Goito', '2025-08-26 08:24:54', '2025-08-26 13:16:50', 'no');
INSERT INTO `soste` VALUES(552, 'Goito', '2025-08-26 08:26:52', '2025-08-26 10:43:31', 'no');
INSERT INTO `soste` VALUES(553, 'Goito', '2025-08-26 09:08:53', '2025-08-26 15:16:56', 'no');
INSERT INTO `soste` VALUES(554, 'Goito', '2025-08-26 08:10:47', '2025-08-26 16:15:40', 'no');
INSERT INTO `soste` VALUES(555, 'Goito', '2025-08-30 11:50:19', '2025-08-30 14:43:08', 'no');
INSERT INTO `soste` VALUES(556, 'Goito', '2025-08-30 10:16:22', '2025-08-30 12:03:36', 'no');
INSERT INTO `soste` VALUES(557, 'Goito', '2025-08-30 12:40:12', '2025-08-30 15:24:12', 'no');
INSERT INTO `soste` VALUES(558, 'Goito', '2025-08-30 11:23:36', '2025-07-27 13:45:13', 'no');
INSERT INTO `soste` VALUES(559, 'Goito', '2025-08-30 15:22:09', '2025-08-30 17:35:12', 'no');
INSERT INTO `soste` VALUES(560, 'Goito', '2025-08-30 16:28:36', '2025-08-30 18:54:21', 'no');
INSERT INTO `soste` VALUES(561, 'Goito', '2025-08-30 11:45:08', '2025-08-30 13:49:36', 'no');
INSERT INTO `soste` VALUES(562, 'Goito', '2025-08-30 17:39:06', '2025-08-30 20:27:12', 'no');
INSERT INTO `soste` VALUES(563, 'Goito', '2025-08-30 19:26:08', '2025-07-27 22:51:10', 'no');
INSERT INTO `soste` VALUES(564, 'Goito', '2025-08-30 21:22:16', '2025-08-31 01:28:16', 'no');
INSERT INTO `soste` VALUES(565, 'Goito', '2025-08-30 22:03:36', '2025-08-31 02:44:36', 'no');
INSERT INTO `soste` VALUES(566, 'Goito', '2025-08-30 21:12:36', '2025-08-31 00:19:36', 'no');
INSERT INTO `soste` VALUES(567, 'Ospedale Nord', '2025-08-02 05:23:08', '2025-08-02 15:22:38', 'sì');
INSERT INTO `soste` VALUES(568, 'Ospedale Nord', '2025-08-02 11:51:15', '2025-08-02 13:26:38', 'sì');
INSERT INTO `soste` VALUES(569, 'Ospedale Nord', '2025-08-02 11:43:10', '2025-08-02 12:49:38', 'no');
INSERT INTO `soste` VALUES(570, 'Ospedale Nord', '2025-08-02 11:10:38', '2025-08-02 13:26:38', 'no');
INSERT INTO `soste` VALUES(571, 'Ospedale Nord', '2025-08-02 18:51:38', '2025-08-02 19:33:08', 'sì');
INSERT INTO `soste` VALUES(572, 'Ospedale Nord', '2025-08-02 19:13:38', '2025-08-02 20:20:38', 'sì');
INSERT INTO `soste` VALUES(573, 'Ospedale Nord', '2025-08-02 18:40:38', '2025-08-02 19:38:38', 'sì');
INSERT INTO `soste` VALUES(574, 'Ospedale Nord', '2025-08-02 11:10:38', '2025-08-02 12:10:38', 'sì');
INSERT INTO `soste` VALUES(575, 'Ospedale Nord', '2025-08-02 19:10:38', '2025-08-02 20:17:38', 'sì');
INSERT INTO `soste` VALUES(576, 'Ospedale Nord', '2025-08-02 12:00:38', '2025-08-02 12:41:38', 'sì');
INSERT INTO `soste` VALUES(577, 'Ospedale Nord', '2025-08-05 04:49:06', '2025-08-05 10:12:06', 'sì');
INSERT INTO `soste` VALUES(578, 'Ospedale Nord', '2025-08-05 06:47:16', '2025-08-05 08:12:27', 'no');
INSERT INTO `soste` VALUES(579, 'Ospedale Nord', '2025-08-05 07:13:33', '2025-08-05 08:07:06', 'no');
INSERT INTO `soste` VALUES(580, 'Ospedale Nord', '2025-08-05 11:49:26', '2025-08-05 13:06:33', 'no');
INSERT INTO `soste` VALUES(581, 'Ospedale Nord', '2025-08-05 11:43:06', '2025-08-05 12:51:06', 'no');
INSERT INTO `soste` VALUES(582, 'Ospedale Nord', '2025-08-05 19:07:06', '2025-08-05 20:19:06', 'no');
INSERT INTO `soste` VALUES(583, 'Ospedale Nord', '2025-08-05 19:33:06', '2025-08-05 20:16:06', 'no');
INSERT INTO `soste` VALUES(584, 'Ospedale Nord', '2025-08-05 11:53:06', '2025-08-05 12:05:06', 'sì');
INSERT INTO `soste` VALUES(585, 'Ospedale Nord', '2025-08-05 18:59:25', '2025-08-05 19:18:06', 'sì');
INSERT INTO `soste` VALUES(586, 'Ospedale Nord', '2025-08-05 06:51:06', '2025-08-05 10:46:15', 'sì');
INSERT INTO `soste` VALUES(587, 'Ospedale Nord', '2025-08-15 17:39:23', '2025-08-15 19:44:20', 'no');
INSERT INTO `soste` VALUES(588, 'Ospedale Nord', '2025-08-15 12:49:11', '2025-08-15 16:31:49', 'no');
INSERT INTO `soste` VALUES(589, 'Ospedale Nord', '2025-08-15 12:07:11', '2025-08-15 15:07:11', 'no');
INSERT INTO `soste` VALUES(590, 'Ospedale Nord', '2025-08-15 18:32:31', '2025-08-15 19:31:31', 'sì');
INSERT INTO `soste` VALUES(591, 'Ospedale Nord', '2025-08-15 08:37:11', '2025-08-15 16:41:11', 'sì');
INSERT INTO `soste` VALUES(592, 'Ospedale Nord', '2025-08-15 09:40:11', '2025-08-15 11:47:11', 'no');
INSERT INTO `soste` VALUES(593, 'Ospedale Nord', '2025-08-15 11:44:37', '2025-08-15 12:51:11', 'no');
INSERT INTO `soste` VALUES(594, 'Ospedale Nord', '2025-08-15 12:07:11', '2025-08-15 14:42:40', 'sì');
INSERT INTO `soste` VALUES(595, 'Ospedale Nord', '2025-08-16 02:23:48', '2025-08-16 09:40:11', 'no');
INSERT INTO `soste` VALUES(596, 'Ospedale Nord', '2025-08-15 01:41:39', '2025-08-15 08:45:31', 'no');
INSERT INTO `soste` VALUES(597, 'Ospedale Nord', '2025-08-26 12:12:59', '2025-08-26 16:31:23', 'no');
INSERT INTO `soste` VALUES(598, 'Ospedale Nord', '2025-08-26 07:20:39', '2025-08-26 14:12:59', 'no');
INSERT INTO `soste` VALUES(599, 'Ospedale Nord', '2025-08-26 08:37:15', '2025-08-26 14:27:15', 'no');
INSERT INTO `soste` VALUES(600, 'Ospedale Nord', '2025-08-26 20:41:26', '2025-08-27 00:12:59', 'no');
INSERT INTO `soste` VALUES(601, 'Ospedale Nord', '2025-08-26 16:22:21', '2025-08-26 18:26:16', 'no');
INSERT INTO `soste` VALUES(602, 'Ospedale Nord', '2025-08-26 07:41:27', '2025-08-26 18:32:19', 'no');
INSERT INTO `soste` VALUES(603, 'Ospedale Nord', '2025-08-26 00:28:59', '2025-07-27 09:47:59', 'no');
INSERT INTO `soste` VALUES(604, 'Ospedale Nord', '2025-07-27 16:43:15', '2025-07-27 23:42:17', 'no');
INSERT INTO `soste` VALUES(605, 'Ospedale Nord', '2025-08-26 18:42:25', '2025-07-27 22:35:27', 'no');
INSERT INTO `soste` VALUES(606, 'Ospedale Nord', '2025-07-27 18:30:19', '2025-07-27 23:27:27', 'no');
INSERT INTO `soste` VALUES(607, 'Ospedale Nord', '2025-08-17 09:28:23', '2025-08-17 13:44:44', 'no');
INSERT INTO `soste` VALUES(608, 'Ospedale Nord', '2025-08-17 06:39:43', '2025-08-17 12:28:23', 'sì');
INSERT INTO `soste` VALUES(609, 'Ospedale Nord', '2025-08-17 17:46:23', '2025-08-17 23:15:40', 'sì');
INSERT INTO `soste` VALUES(610, 'Ospedale Nord', '2025-08-17 18:02:23', '2025-08-17 20:51:11', 'no');
INSERT INTO `soste` VALUES(611, 'Ospedale Nord', '2025-08-17 05:40:23', '2025-08-17 19:37:23', 'no');
INSERT INTO `soste` VALUES(612, 'Ospedale Nord', '2025-08-24 03:47:23', '2025-08-24 21:28:23', 'no');
INSERT INTO `soste` VALUES(613, 'Ospedale Nord', '2025-08-24 15:40:23', '2025-08-24 18:39:39', 'no');
INSERT INTO `soste` VALUES(614, 'Ospedale Nord', '2025-08-24 04:51:23', '2025-08-24 12:28:23', 'no');
INSERT INTO `soste` VALUES(615, 'Ospedale Nord', '2025-08-24 05:46:23', '2025-08-24 17:28:23', 'no');
INSERT INTO `soste` VALUES(616, 'Ospedale Nord', '2025-08-24 20:28:23', '2025-08-25 03:53:23', 'no');
INSERT INTO `soste` VALUES(617, 'Poliambulanza', '2025-08-05 08:32:05', '2025-08-05 12:32:05', 'no');
INSERT INTO `soste` VALUES(618, 'Poliambulanza', '2025-08-05 09:43:05', '2025-08-05 18:32:05', 'no');
INSERT INTO `soste` VALUES(619, 'Poliambulanza', '2025-08-05 17:16:05', '2025-08-05 21:32:35', 'no');
INSERT INTO `soste` VALUES(620, 'Poliambulanza', '2025-08-05 12:32:05', '2025-08-05 19:42:29', 'no');
INSERT INTO `soste` VALUES(621, 'Poliambulanza', '2025-08-05 06:11:05', '2025-08-05 18:46:25', 'no');
INSERT INTO `soste` VALUES(622, 'Poliambulanza', '2025-08-05 05:48:31', '2025-08-05 21:43:05', 'no');
INSERT INTO `soste` VALUES(623, 'Poliambulanza', '2025-08-05 05:32:05', '2025-08-08 18:11:38', 'no');
INSERT INTO `soste` VALUES(624, 'Poliambulanza', '2025-08-05 05:32:05', '2025-08-07 18:16:31', 'no');
INSERT INTO `soste` VALUES(625, 'Poliambulanza', '2025-08-05 09:32:05', '2025-08-05 17:15:18', 'no');
INSERT INTO `soste` VALUES(626, 'Poliambulanza', '2025-08-05 20:05:05', '2025-08-06 00:32:05', 'no');
INSERT INTO `soste` VALUES(627, 'Poliambulanza', '2025-08-09 09:36:20', '2025-08-09 12:36:20', 'sì');
INSERT INTO `soste` VALUES(628, 'Poliambulanza', '2025-08-09 12:36:20', '2025-08-09 14:13:45', 'no');
INSERT INTO `soste` VALUES(629, 'Poliambulanza', '2025-08-09 09:19:54', '2025-08-09 12:36:20', 'sì');
INSERT INTO `soste` VALUES(630, 'Poliambulanza', '2025-08-09 17:16:39', '2025-08-09 19:36:20', 'sì');
INSERT INTO `soste` VALUES(631, 'Poliambulanza', '2025-08-09 20:05:20', '2025-08-09 23:36:20', 'no');
INSERT INTO `soste` VALUES(632, 'Poliambulanza', '2025-08-09 21:36:20', '2025-08-10 03:08:50', 'no');
INSERT INTO `soste` VALUES(633, 'Poliambulanza', '2025-08-09 21:11:20', '2025-08-10 00:15:37', 'no');
INSERT INTO `soste` VALUES(634, 'Poliambulanza', '2025-08-09 18:11:48', '2025-08-09 21:36:50', 'no');
INSERT INTO `soste` VALUES(635, 'Poliambulanza', '2025-08-09 11:51:41', '2025-08-09 19:52:31', 'no');
INSERT INTO `soste` VALUES(636, 'Poliambulanza', '2025-08-09 11:11:45', '2025-08-09 19:10:48', 'no');
INSERT INTO `soste` VALUES(637, 'Poliambulanza', '2025-08-14 04:42:02', '2025-08-17 11:14:54', 'no');
INSERT INTO `soste` VALUES(638, 'Poliambulanza', '2025-08-14 07:42:02', '2025-08-15 19:08:02', 'no');
INSERT INTO `soste` VALUES(639, 'Poliambulanza', '2025-08-14 18:23:42', '2025-08-15 20:03:50', 'no');
INSERT INTO `soste` VALUES(640, 'Poliambulanza', '2025-08-14 08:42:02', '2025-08-14 17:25:43', 'no');
INSERT INTO `soste` VALUES(641, 'Poliambulanza', '2025-08-14 17:24:30', '2025-08-14 20:22:50', 'no');
INSERT INTO `soste` VALUES(642, 'Poliambulanza', '2025-08-14 07:30:39', '2025-08-14 17:12:02', 'no');
INSERT INTO `soste` VALUES(643, 'Poliambulanza', '2025-08-14 18:23:49', '2025-08-15 16:25:43', 'no');
INSERT INTO `soste` VALUES(644, 'Poliambulanza', '2025-08-14 09:42:37', '2025-08-14 15:42:02', 'no');
INSERT INTO `soste` VALUES(645, 'Poliambulanza', '2025-08-14 20:20:29', '2025-08-17 12:16:53', 'no');
INSERT INTO `soste` VALUES(646, 'Poliambulanza', '2025-08-14 17:21:39', '2025-08-15 00:17:37', 'no');
INSERT INTO `soste` VALUES(647, 'Poliambulanza', '2025-08-17 12:46:23', '2025-08-17 19:18:37', 'sì');
INSERT INTO `soste` VALUES(648, 'Poliambulanza', '2025-08-17 08:27:47', '2025-08-17 14:46:23', 'sì');
INSERT INTO `soste` VALUES(649, 'Poliambulanza', '2025-08-17 12:46:23', '2025-08-17 20:21:47', 'sì');
INSERT INTO `soste` VALUES(650, 'Poliambulanza', '2025-08-17 19:31:44', '2025-08-17 22:49:23', 'sì');
INSERT INTO `soste` VALUES(651, 'Poliambulanza', '2025-08-17 05:20:53', '2025-07-27 21:46:23', 'no');
INSERT INTO `soste` VALUES(652, 'Poliambulanza', '2025-08-31 07:13:47', '2025-08-31 12:46:23', 'no');
INSERT INTO `soste` VALUES(653, 'Poliambulanza', '2025-08-31 12:46:23', '2025-08-31 18:25:43', 'sì');
INSERT INTO `soste` VALUES(654, 'Poliambulanza', '2025-08-31 10:33:23', '2025-08-31 16:30:50', 'sì');
INSERT INTO `soste` VALUES(655, 'Poliambulanza', '2025-08-31 12:18:23', '2025-08-31 15:34:23', 'sì');
INSERT INTO `soste` VALUES(656, 'Poliambulanza', '2025-08-31 09:08:41', '2025-08-31 13:25:52', 'no');

-- --------------------------------------------------------

--
-- Struttura per vista `parcheggi_disponibilita`
--
DROP TABLE IF EXISTS `parcheggi_disponibilita`;

DROP VIEW IF EXISTS `parcheggi_disponibilita`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `parcheggi_disponibilita`  AS SELECT `p`.`nome_parcheggio` AS `nome_parcheggio`, `p`.`latitudine` AS `latitudine`, `p`.`longitudine` AS `longitudine`, `p`.`capacita` AS `capacita`, `p`.`orario_apertura` AS `orario_apertura`, `p`.`orario_chiusura` AS `orario_chiusura`, `p`.`orario_inizio_pagamento` AS `orario_inizio_pagamento`, `p`.`orario_fine_pagamento` AS `orario_fine_pagamento`, `p`.`posti_elettrico` AS `posti_elettrico`, `p`.`costo_orario_massimo` AS `costo_orario_massimo`, `p`.`pagamento_minimo` AS `pagamento_minimo`, `p`.`pagamento_massimo` AS `pagamento_massimo`, (`p`.`capacita` - coalesce(`s`.`soste_attive`,0)) AS `disponibilita_attuale` FROM (`parcheggi` `p` left join (select `s`.`nome_parcheggio` AS `nome_parcheggio`,count(0) AS `soste_attive` from `soste` `s` where (now() between `s`.`orario_inizio_sosta` and `s`.`orario_fine_sosta`) group by `s`.`nome_parcheggio`) `s` on((`p`.`nome_parcheggio` = `s`.`nome_parcheggio`)))  ;

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `parcheggi`
--
ALTER TABLE `parcheggi`
  ADD PRIMARY KEY (`nome_parcheggio`);

--
-- Indici per le tabelle `soste`
--
ALTER TABLE `soste`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `soste`
--
ALTER TABLE `soste`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=657;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
