-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Creato il: Mar 03, 2025 alle 08:27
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
  `pagamento_massimo` decimal(3,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dump dei dati per la tabella `parcheggi`
--

INSERT INTO `parcheggi` (`nome_parcheggio`, `capacita`, `latitudine`, `longitudine`, `orario_apertura`, `orario_chiusura`, `orario_inizio_pagamento`, `orario_fine_pagamento`, `posti_elettrico`, `costo_orario_massimo`, `pagamento_minimo`, `pagamento_massimo`) VALUES
('BresciaDue', 125, 45.52655, 10.21163, '00:00:00', '23:59:59', NULL, NULL, 0, '0.00', '0.00', '0.00'),
('Goito', 215, 45.53475, 10.23046, '06:00:00', '01:00:00', '09:00:00', '22:00:00', 0, '1.50', '0.70', '4.50'),
('Poliambulanza', 574, 45.51692, 10.23596, '00:00:00', '23:59:59', NULL, NULL, 0, '0.00', '0.00', '0.00');

-- --------------------------------------------------------

--
-- Struttura della tabella `soste`
--

CREATE TABLE `soste` (
  `id` bigint(255) NOT NULL,
  `nome_parcheggio` varchar(500) NOT NULL,
  `orario_inizio_sosta` datetime NOT NULL,
  `orario_fine_sosta` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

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
  MODIFY `id` bigint(255) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
