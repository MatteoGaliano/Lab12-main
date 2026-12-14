-- --------------------------------------------------------
-- Database: rete_logistica
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE IF NOT EXISTS `rete_logistica` /*!40100 DEFAULT CHARACTER SET latin1 */;
USE `rete_logistica`;

-- Drop tables se già esistono
DROP TABLE IF EXISTS `rotta`;
DROP TABLE IF EXISTS `magazzino`;

-- Creazione tabella magazzino
CREATE TABLE IF NOT EXISTS `magazzino` (
  `id` int(6) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `citta` varchar(100) NOT NULL,
  `superficie` int(6) NOT NULL,
  `capienza` int(6) NOT NULL,
  `attivo` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Inserimento magazzini
LOCK TABLES `magazzino` WRITE;
/*!40000 ALTER TABLE `magazzino` DISABLE KEYS */;
INSERT INTO `magazzino` (`id`, `nome`, `citta`, `superficie`, `capienza`, `attivo`) VALUES
(1, 'Magazzino Alfa', 'Sassoalto', 3500, 1650, 1),
(2, 'Magazzino Beta', 'Fiordaia', 15000, 6900, 1),
(3, 'Magazzino Gamma', 'Pietranera', 4000, 1250, 1),
(4, 'Magazzino Delta', 'Fornaceo', 16000, 6500, 1),
(5, 'Magazzino Epsilon', 'Pianalto', 17000, 6450, 1),
(6, 'Magazzino Zeta', 'Lunaverde', 17000, 6850, 1),
(7, 'Magazzino Eta', 'Salinara', 7000, 2350, 1),
(8, 'Magazzino Theta', 'Ponteluce', 19500, 8400, 1),
(9, 'Magazzino Iota', 'Torrebella', 7000, 2950, 1),
(10, 'Magazzino Kappa', 'Rupealta', 17500, 5850, 1),
(11, 'Magazzino Lambda', 'Costaluce', 4000, 1450, 1),
(12, 'Magazzino Mu', 'Ginepraia', 13500, 4350, 1),
(13, 'Magazzino Nu', 'Collerosa', 3000, 1350, 1),
(14, 'Magazzino Xi', 'Cavallara', 19500, 7600, 1),
(15, 'Magazzino Omicron', 'Duneverde', 18500, 6400, 1),
(16, 'Magazzino Pi', 'Campomare', 20000, 7350, 1),
(17, 'Magazzino Rho', 'Valpiana', 6000, 2050, 1),
(18, 'Magazzino Sigma', 'Gelsomare', 19500, 7650, 1),
(19, 'Magazzino Tau', 'Selvamora', 2000, 600, 1),
(20, 'Magazzino Ypsilon', 'Fontelunga', 18000, 6050, 1),
(21, 'Magazzino Phi', 'Pratolungo', 16000, 6400, 1),
(22, 'Magazzino Chi', 'Falcosecco', 9000, 3950, 1),
(23, 'Magazzino Psi', 'Monterosso Alto', 5500, 1700, 1),
(24, 'Magazzino Omega', 'Mulinoalto', 4500, 1600, 1),
(25, 'Magazzino Bravo', 'Roccamare', 19000, 7300, 1),
(26, 'Magazzino Charlie', 'Piandoro', 10500, 4900, 1),
(27, 'Magazzino Echo', 'Casalbruno', 10500, 4200, 1),
(28, 'Magazzino Foxtrot', 'Terrabruna', 7000, 3300, 1),
(29, 'Magazzino Golf', 'Orsaia', 4000, 1550, 1),
(30, 'Magazzino Hotel', 'Prataviva', 14500, 4850, 1),
(31, 'Magazzino India', 'Torreverde', 5500, 1750, 1),
(32, 'Magazzino Juliet', 'Castelnero', 16500, 7150, 1),
(33, 'Magazzino Kilo', 'Valdoro', 12500, 5700, 1),
(34, 'Magazzino Lima', 'Sorgenera', 13000, 4600, 1),
(35, 'Magazzino Mike', 'Rivabianca', 5500, 1900, 1),
(36, 'Magazzino November', 'Valsole', 20000, 7600, 1),
(37, 'Magazzino Oscar', 'Vallemora', 10000, 3450, 1),
(38, 'Magazzino Papa', 'Ripalta Nuova', 19500, 9150, 1),
(39, 'Magazzino Quebec', 'Marebianco', 7500, 2750, 1),
(40, 'Magazzino Romeo', 'Granarolo Alto', 14500, 4600, 1),
(41, 'Magazzino Sierra', 'Portoverde', 14500, 6600, 1),
(42, 'Magazzino Tango', 'Borgoluna', 11500, 4200, 1),
(43, 'Magazzino Uniform', 'Boscoverde', 3000, 1000, 1),
(44, 'Magazzino Victor', 'Pinetanera', 8500, 3050, 1),
(45, 'Magazzino Whiskey', 'Cimarossa', 14000, 5350, 1),
(46, 'Magazzino Xray', 'Lagobruno', 3500, 1350, 1),
(47, 'Magazzino Yankee', 'Rocchetto Nuovo', 9500, 3700, 1),
(48, 'Magazzino Zulu', 'Altopiano Sereno', 14500, 4700, 1),
(49, 'Magazzino Atlas', 'Sabbiadoro', 6000, 2750, 1),
(50, 'Magazzino Orion', 'Cascinera', 2500, 1100, 1);
/*!40000 ALTER TABLE `magazzino` ENABLE KEYS */;
UNLOCK TABLES;

-- Creazione tabella rotta
CREATE TABLE IF NOT EXISTS `rotta` (
  `id` int(6) NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `id_magazzino1` int(6) NOT NULL,
  `id_magazzino2` int(6) NOT NULL,
  `distanza` decimal(5,2) NOT NULL,
  `tipo_strada` enum('autostrada','statale','sterrata') NOT NULL,
  `durata` time NOT NULL,
  `anno` int(4) NOT NULL,
  KEY `id_magazzino1` (`id_magazzino1`),
  KEY `id_magazzino2` (`id_magazzino2`),
  CONSTRAINT `FK_rotta_magazzino1` FOREIGN KEY (`id_magazzino1`) REFERENCES `magazzino` (`id`),
  CONSTRAINT `FK_rotta_magazzino2` FOREIGN KEY (`id_magazzino2`) REFERENCES `magazzino` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Inserimento delle rotte
LOCK TABLES `rotta` WRITE;
/*!40000 ALTER TABLE `rotta` DISABLE KEYS */;
INSERT INTO `rotta` (`id_magazzino1`, `id_magazzino2`, `distanza`, `tipo_strada`, `durata`, `anno`) VALUES
(1,2,37.60,'statale','00:38:00',1950),
(1,3,56.70,'statale','00:57:00',1951),
(2,4,52.90,'statale','00:53:00',1953),
(3,6,29.80,'sterrata','01:00:00',1955),
(2,5,32.40,'statale','00:32:00',1956),
(3,7,18.50,'statale','00:18:00',1957),
(4,9,37.90,'statale','00:38:00',1957),
(1,8,25.10,'statale','00:25:00',1959),
(4,8,24.20,'statale','00:24:00',1959),
(5,11,28.00,'statale','00:28:00',1960),
(6,12,5.40,'sterrata','00:11:00',1960),
(5,10,47.90,'statale','00:48:00',1961),
(6,13,38.90,'statale','00:39:00',1963),
(7,14,39.80,'statale','00:40:00',1964),
(7,15,55.30,'statale','00:55:00',1964),
(2,14,30.10,'statale','00:30:00',1966),
(8,16,84.40,'autostrada','00:56:00',1968),
(9,18,27.20,'statale','00:27:00',1968),
(9,19,48.70,'autostrada','00:32:00',1968),
(8,17,11.80,'sterrata','00:24:00',1969),
(6,15,49.50,'autostrada','00:33:00',1970),
(10,20,56.60,'autostrada','00:38:00',1970),
(10,21,46.10,'statale','00:46:00',1971),
(13,17,45.30,'statale','00:45:00',1971),
(16,21,55.10,'autostrada','00:37:00',1971),
(1,13,46.60,'statale','00:47:00',1972),
(11,22,24.10,'sterrata','00:48:00',1972),
(11,23,38.10,'statale','00:38:00',1973),
(1,11,27.60,'statale','00:28:00',1975),
(12,25,18.70,'sterrata','00:37:00',1976),
(14,19,65.20,'autostrada','00:43:00',1976),
(12,24,44.70,'autostrada','00:30:00',1977),
(7,11,70.10,'autostrada','00:47:00',1978),
(13,26,17.40,'sterrata','00:35:00',1978),
(10,19,17.70,'sterrata','00:35:00',1979),
(9,20,16.90,'statale','00:17:00',1980),
(9,15,38.50,'statale','00:38:00',1981),
(13,27,58.10,'statale','00:58:00',1981),
(14,28,38.40,'autostrada','00:26:00',1981),
(21,26,41.70,'autostrada','00:28:00',1981),
(11,19,33.10,'statale','00:33:00',1982),
(14,29,92.10,'autostrada','01:01:00',1982),
(23,29,28.70,'sterrata','00:57:00',1982),
(9,17,17.40,'sterrata','00:35:00',1983),
(15,30,58.10,'autostrada','00:39:00',1983),
(27,30,57.50,'statale','00:58:00',1983),
(15,31,23.80,'statale','00:24:00',1984),
(14,26,12.90,'sterrata','00:26:00',1986),
(16,32,26.50,'statale','00:26:00',1986),
(16,33,15.10,'statale','00:15:00',1986),
(20,24,66.50,'autostrada','00:44:00',1986),
(21,30,17.70,'sterrata','00:35:00',1986),
(26,33,18.10,'statale','00:18:00',1986),
(28,31,13.00,'sterrata','00:26:00',1986),
(29,33,10.20,'sterrata','00:20:00',1986),
(25,27,47.50,'statale','00:48:00',1987),
(25,26,21.60,'statale','00:22:00',1988),
(18,22,16.60,'statale','00:17:00',1989),
(20,31,28.40,'statale','00:28:00',1989),
(17,34,16.50,'statale','00:16:00',1990),
(17,35,88.30,'autostrada','00:59:00',1992),
(18,36,46.90,'statale','00:47:00',1992),
(30,32,40.80,'statale','00:41:00',1993),
(18,37,19.80,'sterrata','00:40:00',1995),
(19,39,44.80,'statale','00:45:00',1995),
(19,38,10.80,'sterrata','00:22:00',1996),
(31,36,23.20,'statale','00:23:00',1996),
(24,33,29.90,'sterrata','01:00:00',1997),
(20,41,46.20,'statale','00:46:00',1998),
(30,39,92.30,'autostrada','01:02:00',1998),
(20,40,44.10,'statale','00:44:00',1999),
(22,28,29.00,'sterrata','00:58:00',1999),
(28,38,76.60,'autostrada','00:51:00',1999),
(21,42,41.50,'statale','00:42:00',2000),
(21,43,42.50,'autostrada','00:28:00',2001),
(22,44,58.80,'statale','00:59:00',2001),
(36,38,55.90,'statale','00:56:00',2001),
(43,44,21.60,'sterrata','00:43:00',2001),
(29,35,79.70,'autostrada','00:53:00',2002),
(33,39,19.10,'sterrata','00:38:00',2003),
(40,44,56.00,'statale','00:56:00',2003),
(22,34,43.20,'statale','00:43:00',2004),
(22,45,18.60,'statale','00:19:00',2004),
(23,46,45.40,'statale','00:45:00',2004),
(34,40,53.40,'statale','00:53:00',2004),
(33,34,29.40,'statale','00:29:00',2005),
(23,34,37.80,'autostrada','00:25:00',2006),
(32,35,32.50,'statale','00:32:00',2006),
(44,46,76.10,'autostrada','00:51:00',2006),
(23,47,55.40,'statale','00:55:00',2007),
(31,34,27.50,'sterrata','00:55:00',2007),
(24,48,18.60,'statale','00:19:00',2008),
(26,36,25.70,'statale','00:26:00',2008),
(24,49,54.90,'statale','00:55:00',2009),
(36,45,51.70,'autostrada','00:34:00',2009),
(38,40,11.80,'sterrata','00:24:00',2009),
(39,48,48.20,'statale','00:48:00',2009),
(46,48,71.00,'autostrada','00:47:00',2010),
(25,50,13.00,'sterrata','00:26:00',2011),
(39,49,59.40,'statale','00:59:00',2011),
(40,42,16.00,'sterrata','00:32:00',2011),
(41,47,56.90,'statale','00:57:00',2011),
(45,50,25.80,'sterrata','00:52:00',2011),
(42,50,31.90,'statale','00:32:00',2013),
(37,40,17.60,'sterrata','00:35:00',2014),
(41,46,37.50,'statale','00:38:00',2015),
(38,46,25.70,'statale','00:26:00',2016),
(41,43,54.30,'statale','00:54:00',2016),
(45,47,38.80,'autostrada','00:26:00',2016),
(37,47,56.90,'autostrada','00:38:00',2018),
(38,50,41.30,'autostrada','00:28:00',2020),
(39,47,29.40,'sterrata','00:59:00',2021),
(44,47,54.70,'statale','00:55:00',2021),
(45,49,29.40,'sterrata','00:59:00',2021),
(42,46,29.40,'sterrata','00:59:00',2022),
(48,50,31.50,'statale','00:32:00',2022),
(43,50,79.90,'autostrada','00:53:00',2023),
(44,49,35.10,'statale','00:35:00',2024);

/*!40000 ALTER TABLE `rotta` ENABLE KEYS */;
UNLOCK TABLES;

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IF(@OLD_FOREIGN_KEY_CHECKS IS NULL, 1, @OLD_FOREIGN_KEY_CHECKS) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
