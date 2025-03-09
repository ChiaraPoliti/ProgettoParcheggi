-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Creato il: Mar 09, 2025 alle 20:43
-- Versione del server: 5.7.24
-- Versione PHP: 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `parcheggibrescia`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `parcheggi`
--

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

INSERT INTO `parcheggi` (`nome_parcheggio`, `capacita`, `latitudine`, `longitudine`, `orario_apertura`, `orario_chiusura`, `orario_inizio_pagamento`, `orario_fine_pagamento`, `posti_elettrico`, `costo_orario_massimo`, `pagamento_minimo`, `pagamento_massimo`) VALUES
('Apollonio', 115, 45.54662, 10.22388, '00:00:00', '23:59:59', '09:00:00', '19:00:00', 10, '1.20', '0.40', '5.00'),
('Benedetto Croce', 72, 45.53459, 10.21959, '00:00:00', '23:59:59', '00:00:00', '23:59:59', 0, '1.80', '0.00', NULL),
('BresciaDue', 125, 45.52655, 10.21163, '00:00:00', '23:59:59', NULL, NULL, 0, '0.00', '0.00', '0.00'),
('Goito', 215, 45.53475, 10.23046, '06:00:00', '01:00:00', '09:00:00', '22:00:00', 0, '1.50', '0.70', '4.50'),
('Ospedale Nord', 1410, 45.56015, 10.23258, '00:00:00', '23:59:59', '00:00:00', '23:59:59', 20, '1.70', '0.00', NULL),
('Poliambulanza', 574, 45.51692, 10.23596, '00:00:00', '23:59:59', NULL, NULL, 0, '0.00', '0.00', '0.00');

-- --------------------------------------------------------

--
-- Struttura della tabella `soste`
--

CREATE TABLE `soste` (
  `id` int(11) NOT NULL,
  `nome_parcheggio` varchar(500) NOT NULL,
  `orario_inizio_sosta` datetime NOT NULL,
  `orario_fine_sosta` datetime NOT NULL,
  `elettrico` text CHARACTER SET utf16 COLLATE utf16_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dump dei dati per la tabella `soste`
--

INSERT INTO `soste` (`id`, `nome_parcheggio`, `orario_inizio_sosta`, `orario_fine_sosta`, `elettrico`) VALUES
(5, 'BresciaDue', '2024-02-28 11:30:08', '2024-02-28 19:45:11', NULL),
(13, 'Brescia Due', '2024-02-28 06:48:00', '2024-02-28 11:47:26', 'no'),
(14, 'Brescia Due', '2024-02-28 09:48:15', '2024-02-28 12:49:44', 'no'),
(17, 'Brescia Due', '2024-02-28 14:32:15', '2024-02-28 17:59:16', 'no'),
(18, 'Brescia Due', '2024-02-28 16:14:59', '2024-02-28 19:48:49', 'no'),
(19, 'Brescia Due', '2024-02-28 08:16:47', '2024-02-28 16:30:59', 'no'),
(20, 'Brescia Due', '2024-02-28 08:22:16', '2024-02-28 17:05:46', 'no'),
(21, 'Brescia Due', '2024-02-28 07:48:52', '2024-02-28 17:25:48', 'no'),
(22, 'Brescia Due', '2024-02-28 08:45:12', '2024-02-28 18:23:15', 'no'),
(23, 'Brescia Due', '2024-02-28 08:46:48', '2024-02-28 20:01:20', 'no'),
(24, 'Brescia Due', '2024-02-28 07:26:03', '2024-02-28 17:16:02', 'no'),
(25, 'Brescia Due', '2024-02-28 06:37:15', '2024-02-28 16:05:49', 'no'),
(26, 'Brescia Due', '2024-02-28 08:01:14', '2024-02-28 13:06:54', 'no'),
(27, 'Brescia Due', '2024-02-28 09:45:06', '2024-02-28 15:04:19', 'no'),
(28, 'Brescia Due', '2024-02-28 06:49:05', '2024-02-28 19:20:15', 'no'),
(29, 'Brescia Due', '2024-02-28 05:03:19', '2024-02-28 17:48:16', 'no'),
(30, 'Brescia Due', '2024-02-28 07:56:15', '2024-02-28 15:47:02', 'no'),
(31, 'Brescia Due', '2024-02-28 08:17:19', '2024-02-28 15:00:00', NULL),
(32, 'Brescia Due', '2024-02-28 07:57:01', '2024-02-28 19:42:15', 'no'),
(33, 'Brescia Due', '2024-02-28 08:51:02', '2024-02-28 17:06:04', 'no'),
(34, 'Brescia Due', '2024-02-28 08:59:06', '2024-02-28 14:08:59', 'no'),
(35, 'Brescia Due', '2024-02-28 11:48:57', '2024-02-28 14:01:50', 'no'),
(36, 'Ospedale Nord', '2024-02-28 06:15:09', '2024-02-28 14:18:19', 'sì'),
(37, 'Ospedale Nord', '2024-02-28 06:29:48', '2024-02-28 14:08:49', 'no'),
(38, 'Ospedale Nord', '2024-02-28 06:48:06', '2024-02-28 14:48:59', 'no'),
(39, 'Ospedale Nord', '2024-02-28 06:06:14', '2024-02-28 15:19:06', 'no'),
(40, 'Ospedale Nord', '2024-02-28 05:59:48', '2024-02-28 14:08:49', 'sì'),
(41, 'Ospedale Nord', '2024-02-28 06:01:19', '2024-02-28 14:08:02', 'sì'),
(42, 'Ospedale Nord', '2024-02-28 06:03:15', '2024-02-28 14:07:59', 'no'),
(43, 'Ospedale Nord', '2024-02-28 06:58:18', '2024-02-28 14:36:48', 'sì'),
(44, 'Ospedale Nord', '2024-02-28 06:38:58', '2024-02-28 14:46:57', 'no'),
(45, 'Ospedale Nord', '2024-02-28 06:42:06', '2024-02-28 14:10:09', 'sì'),
(46, 'Ospedale Nord', '2024-02-28 13:30:48', '2024-02-28 22:35:09', 'sì'),
(47, 'Ospedale Nord', '2024-02-28 13:48:16', '2024-02-28 22:45:06', 'no'),
(48, 'Ospedale Nord', '2024-02-28 13:37:19', '2024-02-28 23:48:49', 'no'),
(49, 'Ospedale Nord', '2024-02-28 13:15:48', '2024-02-28 22:48:46', 'sì'),
(50, 'Ospedale Nord', '2024-02-28 13:10:46', '2024-02-28 22:49:16', 'no'),
(51, 'Ospedale Nord', '2024-02-28 13:09:48', '2024-02-28 22:58:16', 'no'),
(52, 'Ospedale Nord', '2024-02-28 13:14:00', '2024-02-28 23:02:45', 'sì'),
(53, 'Ospedale Nord', '2024-02-28 13:06:37', '2024-02-28 22:59:59', 'no'),
(54, 'Ospedale Nord', '2024-02-28 13:26:47', '2024-02-28 23:06:57', 'no'),
(55, 'Ospedale Nord', '2024-02-28 13:22:28', '2024-02-28 23:37:56', 'no'),
(96, 'Ospedale Nord', '2024-02-28 21:00:56', '2024-02-29 07:45:59', 'sì'),
(97, 'Ospedale Nord', '2024-02-28 21:15:44', '2024-02-29 07:48:56', 'sì'),
(98, 'Ospedale Nord', '2024-02-28 21:16:36', '2024-02-29 07:22:25', 'no'),
(99, 'Ospedale Nord', '2024-02-28 21:07:42', '2024-02-29 07:42:09', 'sì'),
(100, 'Ospedale Nord', '2024-02-28 21:28:19', '2024-02-29 08:09:06', 'no'),
(101, 'Ospedale Nord', '2024-02-28 21:19:06', '2024-02-29 08:30:41', 'no'),
(102, 'Ospedale Nord', '2024-02-28 20:59:15', '2024-02-29 09:00:26', 'sì'),
(103, 'Ospedale Nord', '2024-02-28 21:28:03', '2024-02-29 07:59:04', 'sì'),
(104, 'Ospedale Nord', '2024-02-28 21:19:45', '2024-02-29 07:49:58', 'no'),
(105, 'Ospedale Nord', '2024-02-28 21:21:00', '2024-02-29 07:38:19', 'sì'),
(106, 'Ospedale Nord', '2024-02-28 07:59:26', '2024-02-28 17:40:18', 'sì'),
(107, 'Ospedale Nord', '2024-02-28 08:26:19', '2024-02-28 17:48:26', 'no'),
(108, 'Ospedale Nord', '2024-02-28 08:15:08', '2024-02-28 18:05:16', 'no'),
(109, 'Ospedale Nord', '2024-02-28 08:08:17', '2024-02-28 17:58:56', 'no'),
(110, 'Ospedale Nord', '2024-02-28 08:01:06', '2024-02-28 17:50:00', 'no'),
(113, 'Ospedale Nord', '2024-02-28 08:57:16', '2024-02-28 20:15:00', 'no'),
(114, 'Ospedale Nord', '2024-02-28 09:02:26', '2024-02-28 20:37:34', 'sì'),
(115, 'Ospedale Nord', '2024-02-28 19:06:18', '2024-02-29 08:26:48', 'sì'),
(116, 'Ospedale Nord', '2024-02-28 19:35:47', '2024-02-29 08:49:26', 'no'),
(117, 'Ospedale Nord', '2024-02-28 19:34:35', '2024-02-29 08:22:08', 'sì'),
(118, 'Ospedale Nord', '2024-02-28 12:29:48', '2024-02-28 14:16:48', 'no'),
(119, 'Ospedale Nord', '2024-02-28 12:49:48', '2024-02-28 14:30:48', 'no'),
(120, 'Ospedale Nord', '2024-02-28 12:58:16', '2024-02-28 14:11:00', 'no'),
(121, 'Ospedale Nord', '2024-02-28 12:50:16', '2024-02-28 14:01:06', 'sì'),
(122, 'Ospedale Nord', '2024-02-28 12:18:16', '2024-02-28 14:01:59', 'no'),
(123, 'Ospedale Nord', '2024-02-28 13:00:19', '2024-02-28 14:15:00', 'sì'),
(124, 'Ospedale Nord', '2024-02-28 12:37:18', '2024-02-28 14:39:18', 'no'),
(125, 'Ospedale Nord', '2024-02-28 12:57:19', '2024-02-28 14:18:19', 'no'),
(126, 'Ospedale Nord', '2024-02-28 12:36:02', '2024-02-28 14:39:58', 'sì'),
(127, 'Ospedale Nord', '2024-02-28 12:28:08', '2024-02-28 14:56:08', 'sì'),
(128, 'Ospedale Nord', '2024-02-28 06:18:49', '2024-02-28 07:18:17', 'no'),
(129, 'Ospedale Nord', '2024-02-28 06:48:49', '2024-02-28 07:53:19', 'sì'),
(130, 'Ospedale Nord', '2024-02-28 07:02:19', '2024-02-28 07:59:48', 'no'),
(131, 'Ospedale Nord', '2024-02-28 06:32:22', '2024-02-28 07:58:02', 'sì'),
(132, 'Ospedale Nord', '2024-02-28 06:42:08', '2024-02-28 07:45:15', 'no'),
(133, 'Ospedale Nord', '2024-02-28 12:00:48', '2024-02-28 15:47:05', 'sì'),
(134, 'Ospedale Nord', '2024-02-28 11:17:08', '2024-02-28 13:17:08', 'no'),
(135, 'Ospedale Nord', '2024-02-28 15:08:37', '2024-02-28 17:00:28', 'sì'),
(136, 'Ospedale Nord', '2024-02-28 14:17:37', '2024-02-28 15:36:04', 'no'),
(137, 'Ospedale Nord', '2024-02-28 12:06:08', '2024-02-28 13:48:08', 'no'),
(138, 'Goito', '2024-02-28 07:48:06', '2024-02-28 15:08:37', 'no'),
(139, 'Goito', '2024-02-28 07:38:08', '2024-02-28 13:30:28', 'sì'),
(140, 'Goito', '2024-02-28 09:28:06', '2024-02-28 11:37:48', 'no'),
(141, 'Goito', '2024-02-28 10:48:28', '2024-02-28 14:35:42', 'no'),
(142, 'Goito', '2024-02-28 11:58:59', '2024-02-28 15:18:37', 'no'),
(143, 'Goito', '2024-02-28 12:37:04', '2024-02-28 17:28:06', 'no'),
(144, 'Goito', '2024-02-28 14:37:06', '2024-02-28 19:06:38', 'no'),
(145, 'Goito', '2024-02-28 21:06:46', '2024-02-29 01:09:37', 'no'),
(146, 'Goito', '2024-02-28 21:48:59', '2024-02-29 00:48:16', 'no'),
(147, 'Goito', '2024-02-28 15:32:48', '2024-02-28 18:09:54', 'no'),
(148, 'Poliambulanza', '2024-02-28 07:48:06', '2024-02-28 12:38:27', 'no'),
(149, 'Poliambulanza', '2024-02-28 08:09:37', '2024-02-28 11:42:07', 'no'),
(150, 'Poliambulanza', '2024-02-28 10:59:00', '2024-02-28 14:06:38', 'no'),
(151, 'Poliambulanza', '2024-02-28 12:08:45', '2024-02-28 15:22:28', 'no'),
(152, 'Poliambulanza', '2024-02-28 13:41:18', '2024-02-28 16:47:09', 'no'),
(153, 'Poliambulanza', '2024-02-28 15:01:46', '2024-02-28 18:19:05', 'no'),
(154, 'Poliambulanza', '2024-02-28 17:08:56', '2024-02-28 20:49:58', 'no'),
(155, 'Poliambulanza', '2024-02-28 18:03:04', '2024-02-28 21:10:08', 'no'),
(156, 'Poliambulanza', '2024-02-28 08:14:08', '2024-02-28 19:05:22', 'no'),
(157, 'Poliambulanza', '2024-02-28 20:58:22', '2024-02-29 00:38:47', 'no'),
(158, 'Apollonio', '2024-02-28 07:32:47', '2024-02-28 17:18:47', 'no'),
(159, 'Apollonio', '2024-02-28 07:17:08', '2024-02-28 17:08:08', 'no'),
(160, 'Apollonio', '2024-02-28 07:56:27', '2024-02-28 18:30:47', 'no'),
(161, 'Apollonio', '2024-02-28 09:01:26', '2024-02-28 18:47:54', 'no'),
(162, 'Apollonio', '2024-02-28 07:31:22', '2024-02-28 18:25:47', 'no'),
(163, 'Apollonio', '2024-02-28 07:58:35', '2024-02-28 18:16:37', 'no'),
(164, 'Apollonio', '2024-02-28 08:15:00', '2024-02-28 18:58:04', 'no'),
(165, 'Apollonio', '2024-02-28 08:22:17', '2024-02-28 19:07:55', 'sì'),
(166, 'Apollonio', '2024-02-28 07:45:02', '2024-02-28 17:37:07', 'no'),
(167, 'Apollonio', '2024-02-28 08:07:44', '2024-02-28 18:41:00', 'no'),
(168, 'Benedetto Croce', '2024-02-28 08:22:07', '2024-02-28 16:47:56', 'no'),
(169, 'Benedetto Croce', '2024-02-28 08:30:08', '2024-02-28 18:01:26', 'no'),
(170, 'Benedetto Croce', '2024-02-28 07:49:57', '2024-02-28 17:19:22', 'no'),
(171, 'Benedetto Croce', '2024-02-28 08:14:55', '2024-02-28 16:50:06', 'no'),
(172, 'Benedetto Croce', '2024-02-28 16:48:07', '2024-02-28 20:55:07', 'no'),
(173, 'Benedetto Croce', '2024-02-28 18:47:06', '2024-02-28 22:58:06', 'no'),
(174, 'Benedetto Croce', '2024-02-28 20:19:00', '2024-02-28 23:47:07', 'no'),
(175, 'Benedetto Croce', '2024-02-28 20:24:47', '2024-02-29 00:20:17', 'no'),
(176, 'Benedetto Croce', '2024-02-28 20:27:00', '2024-02-29 00:01:59', 'no'),
(177, 'Benedetto Croce', '2024-02-28 20:14:47', '2024-02-29 01:18:48', 'sì'),
(178, 'Ospedale Nord', '2024-02-28 13:28:09', '2024-02-28 20:17:19', 'sì'),
(179, 'Ospedale Nord', '2024-02-28 06:18:37', '2024-02-28 09:07:46', 'no'),
(180, 'Ospedale Nord', '2024-02-28 15:47:00', '2024-02-28 19:06:59', 'no');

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=181;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
