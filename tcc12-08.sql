-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.28-MariaDB


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema tcc
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ tcc;
USE tcc;

--
-- Table structure for table `tcc`.`carrinho`
--

DROP TABLE IF EXISTS `carrinho`;
CREATE TABLE `carrinho` (
  `idcarrinho` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `idusuario` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`idcarrinho`,`idusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `tcc`.`denuncias`
--

DROP TABLE IF EXISTS `denuncias`;
CREATE TABLE `denuncias` (
  `iddenuncias` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(200) NOT NULL DEFAULT '',
  `email` varchar(200) NOT NULL DEFAULT '',
  `denuncia` varchar(5000) NOT NULL DEFAULT '',
  PRIMARY KEY (`iddenuncias`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tcc`.`denuncias`
--

/*!40000 ALTER TABLE `denuncias` DISABLE KEYS */;
INSERT INTO `denuncias` (`iddenuncias`,`nome`,`email`,`denuncia`) VALUES 
 (1,'Pedro Henrique','pedrohenriqueemail@gmail.com','Preciso falar que minhas peças vieram com defeito e o motoboy se recusou a leva-las novamente para a troca, estou com as peças defeituosas em casa e preciso que elas sejam recolhidas e trocadas por peças novas!'),
 (2,'bicicleta','email@hotmail.com','denuncia teste'),
 (3,'bicicleta','email@hotmail.com','Teste');
/*!40000 ALTER TABLE `denuncias` ENABLE KEYS */;


--
-- Table structure for table `tcc`.`itempedidos`
--

DROP TABLE IF EXISTS `itempedidos`;
CREATE TABLE `itempedidos` (
  `iditempedidos` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `idpedidos` int(10) unsigned NOT NULL DEFAULT 0,
  `idprodutos` int(10) unsigned NOT NULL DEFAULT 0,
  `quantidade` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`iditempedidos`,`idprodutos`,`idpedidos`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



--
-- Table structure for table `tcc`.`itenscarrinho`
--

DROP TABLE IF EXISTS `itenscarrinho`;
CREATE TABLE `itenscarrinho` (
  `iditenscarrinho` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `idcarrinho` int(10) unsigned NOT NULL DEFAULT 0,
  `idprodutos` int(10) unsigned NOT NULL DEFAULT 0,
  `quantidade` int(10) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`iditenscarrinho`,`idprodutos`,`idcarrinho`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


--
-- Table structure for table `tcc`.`pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
CREATE TABLE `pedidos` (
  `idpedidos` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `idusuario` int(10) unsigned NOT NULL DEFAULT 0,
  `endereco` varchar(1000) NOT NULL DEFAULT '',
  `total` varchar(50) NOT NULL DEFAULT '',
  `formacompra` char(1) NOT NULL DEFAULT '',
  `status` char(1) NOT NULL DEFAULT 'P',
  `idmotoboy` int(10) unsigned NOT NULL DEFAULT 0,
  `previsao` varchar(15) NOT NULL DEFAULT '',
  PRIMARY KEY (`idpedidos`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


--
-- Table structure for table `tcc`.`produtos`
--

DROP TABLE IF EXISTS `produtos`;
CREATE TABLE `produtos` (
  `idprodutos` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(245) NOT NULL DEFAULT '',
  `preco` float NOT NULL DEFAULT 0,
  `descricao` varchar(5000) NOT NULL,
  `foto` varchar(350) NOT NULL DEFAULT '',
  `peso` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`idprodutos`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tcc`.`produtos`
--

/*!40000 ALTER TABLE `produtos` DISABLE KEYS */;
INSERT INTO `produtos` (`idprodutos`,`nome`,`preco`,`descricao`,`foto`,`peso`) VALUES 
 (1,'Computador Gamer Mancer ',2117,'AMD Ryzen 5 4600G, 16GB DDR4, SSD 480GB','1.jpg','8700'),
 (2,'Computador Pichau Highflyer',4551,'Intel i9-13900KF, GeForce RTX 4090 24GB, 32GB DDR5, SSD M.2 2TB','2.jpg','6400'),
 (3,'Mouse Gamer Redragon',376,'26000DPI, 5 BOTOES, WIRELESS, PRETO','3.jpg','500'),
 (4,'Monitor Gamer AOC Premium',1223,'23.8 POL, VA, FHD, 1MS, 165HZ, FREESYNC PREMIUM, HDMI/DP','4.jpg','3500'),
 (5,'Fonte Mancer Thunder',458,'FONTE MANCER THUNDER 500W BRONZE 80 PLUS','5.jpg','1100'),
 (6,'Cooler Thermalright',399,'COOLER PARA PROCESSADOR THERMALRIGHT PEERLESS ASSASSIN MINI, 120MM, PRETO,','6.jpg','1200'),
 (7,'Placa Mãe Mancer AMD',850,'DDR4,SOCKET AMD AM4, M-ATX, CHIPSET AMD A520','7.jpg','900'),
 (8,'Controle Gamer Mancer RCW66',211,'CONTROLE GAMER MANCER RCW66, PC/PS3/ANDROID, BRANCO','8.jpg','700'),
 (9,'Microfone Pichau Izar Pro',470,'MICROFONE PICHAU IZAR PRO PFT, RGB, USB, PRETO,','9.jpg','600'),
 (10,'Headset HyperX Cloud III',823,'HEADSET GAMER HYPERX CLOUD III, SOM SURROUND 7.1, DRIVERS 53MM, PRETO','10.jpg','600');
INSERT INTO `produtos` (`idprodutos`,`nome`,`preco`,`descricao`,`foto`,`peso`) VALUES 
 (11,'Cadeira DT3 Office Vita',941,'CADEIRA DT3 OFFICE VITA, PRETO','11.jpg','5800'),
 (12,'SSD Adata Legend 710',352,'SSD ADATA LEGEND 710, 512GB, M.2 2280, PCIE NVME, LEITURA 2400 MB/S, GRAVACAO 1600 MB/S','12.jpg','300'),
 (14,'Cooler Sage C2 Pichau ',129,'COOLER PARA PROCESSADOR PICHAU SAGE C2, ARGB, 92MM','14.jpg','900'),
 (15,'Processador AMD Ryzen 7',2941,'PROCESSADOR AMD RYZEN 7 5700G, 8-CORE, 16-THREADS, 3.8GHZ (4.6GHZ TURBO), CACHE 20MB, AM4','15.jpg','200'),
 (16,'Jaqueta Puffer Mancer',470,'JAQUETA PUFFER MANCER GG, ROXO','16.jpg','500'),
 (17,'Teclado Logitech G Pro X',1764,'TECLADO MECANICO LOGITECH G PRO X TKL LIGHTSPEED, RGB, SWITCH MARROM, WIRELESS, PRETO','17.jpg','2300'),
 (18,'Jaqueta Bomber Pichau',505,'JAQUETA BOMBER PICHAU, G, PRETO','18.jpg','500'),
 (19,'Monitor Gamer TGT Altay Ts4',1764,'MONITOR GAMER TGT ALTAY TS4, 27 POL, IPS, FHD, 1MS, 180HZ, FREESYNC, HDMI/DP','19.jpg','3500'),
 (20,'Gabinete AIGO DARKFLASH',705,'GABINETE GAMER AIGO DARKFLASH ARC1, MID-TOWER, LATERAL DE VIDRO, BRANCO','20.jpg','3200');
INSERT INTO `produtos` (`idprodutos`,`nome`,`preco`,`descricao`,`foto`,`peso`) VALUES 
 (21,'Water Cooler MasterLiquid',1058,'WATER COOLER MASTER MASTERLIQUID 360L CORE, ARGB, 360MM, PRETO','13.jpg','1200');
/*!40000 ALTER TABLE `produtos` ENABLE KEYS */;


--
-- Table structure for table `tcc`.`usuario`
--

DROP TABLE IF EXISTS `usuario`;
CREATE TABLE `usuario` (
  `idusuario` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(245) NOT NULL DEFAULT '',
  `cpf` char(14) NOT NULL DEFAULT '',
  `email` varchar(245) NOT NULL DEFAULT '',
  `senha` varchar(300) NOT NULL DEFAULT '',
  `cadastro` datetime DEFAULT NULL,
  `alteracao` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `funcao` char(1) NOT NULL DEFAULT 'U',
  `foto` varchar(240) NOT NULL DEFAULT '',
  `ativo` char(1) NOT NULL DEFAULT 'D',
  `placamoto` varchar(7) NOT NULL DEFAULT '',
  `cnh` varchar(12) NOT NULL DEFAULT '',
  `vip` char(1) NOT NULL DEFAULT 'D',
  `cartao` char(19) NOT NULL DEFAULT '',
  `cvc` char(3) NOT NULL DEFAULT '',
  `validade` char(5) NOT NULL DEFAULT '',
  PRIMARY KEY (`idusuario`)
) ENGINE=InnoDB AUTO_INCREMENT=517 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tcc`.`usuario`
--

/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (1,'Pedro ADM','273.610.548-62','admpedro@zipty.com','$2y$12$4fQNnCYj11Ui7A0pHQWtQOk4n9h9QEx.nmoJb3yptwccOdbXoQeCy','2024-07-31 13:16:50','2024-07-31 13:34:11','A','fotoperfil.jpg','D','','','A','1234 1234 1234 1234','002','12/30'),
 (2,'Calebe ADM','365.794.812-00','admcalebe@zipty.com','$2y$12$FRS1djdls1q69gvHTjAAreGkneD.RmUeGntNcB/d3GBetaiS8GSw6','2024-07-31 13:19:46','2024-07-31 13:21:50','A','Captura de tela 2024-07-05 150528.png','D','','','D','','',''),
 (3,'Átila ADM','095.863.421-15','admatila@zipty.com','$2y$12$5zVCqURWJEdkeDGGQTMDz.S8TtfcVAU.LZOPh7t1EE5B7AGnym2Zy','2024-07-31 13:22:35','2024-08-05 13:22:57','A','70F2B723-8022-4E89-9C0E-A1EC2A2C6FD7.jpg','D','','','D','','',''),
 (4,'Rebeka ADM','098.431.576-48','admrebeka@zipty.com','$2y$12$BzdI/IrJ8NUL7EiWj0B7r.6f/HmFEu7EU.126YljsEhD1a2QXii8m','2024-07-31 13:23:18','2024-07-31 13:24:38','A','fotouser.png','D','','','D','','',''),
 (5,'João ADM','912.835.047-23','admjoao@zipty.com','$2y$12$jucxwWMaYtdxyt8OgbywaOBRiKJADKXLZJE2kTR2n9fmYtnb5L7aq','2024-07-31 13:23:58','2024-07-31 13:32:52','A','could-someone-edit-the-thousand-yard-stare-cat-to-have-a-v0-nc8vhrqcr6rb1.webp','D','','','D','2312 3233 2132 1321','231','31/23');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (6,'João Vitor ADM','590.248.671-85','admjoaovitor@zipty.com','$2y$12$5yRj0ItwZmoMvkJyBibb8.dUUeAu4iYcyGwSD8eXaAZpx/Ldojpxi','2024-07-31 13:27:39','2024-07-31 13:27:40','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (19,'Marcelo Pacheco','276.548.390-65','henry63@example.org','$2y$12$uY1EZRzDIL2lxWxJneJpb.Pob6GKJK/SCIitOPi.rPK43COv.yZCK','2024-07-31 13:33:33','2024-07-31 13:33:33','U','fotouser.png','D','','','D','','',''),
 (20,'Antony S','612.579.408-30','sda-mota@example.org','$2y$12$IYbc854IWkEyz7pndTUQAeub9QP2YdsYC2TgirYPU/dIY0GFN/28O','2024-07-31 13:33:43','2024-07-31 13:33:43','U','fotouser.png','D','','','D','','',''),
 (21,'Emanuelly Souza','624.035.819-33','ocassiano@example.net','$2y$12$YydYxfdXu5sdl/gTe3OX.uKmzviSldmUmWoUk4WcAUIPYR8vjmvW2','2024-07-31 13:33:52','2024-07-31 13:33:53','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (22,'Carlos Eduardo Ferreira','651.240.837-35','antonycorreia@example.com','$2y$12$5hfh82Nzre3JsHU0YrnwROlatIUbpt1z/zxxPlWn8kaZQQhxf5z2S','2024-07-31 13:34:02','2024-07-31 13:34:02','U','fotouser.png','D','','','D','','',''),
 (23,'Brbara Rios','904.183.562-89','yasminsilveira@example.net','$2y$12$f/5rqz3.2gKjc/TLmKtU/O4Vi4Amy9zFZV9dwoGNJhlRjA1JTmsju','2024-07-31 13:34:12','2024-07-31 13:34:12','U','fotouser.png','D','','','D','','',''),
 (24,'Elisa Aparecida','168.953.402-89','xsampaio@example.net','$2y$12$XiPbFfaI4isW0j17xDBbKO.XQ067OHB.vyVAGGifS2SAyZqvvTdXi','2024-07-31 13:34:21','2024-07-31 13:34:22','U','fotouser.png','D','','','D','','',''),
 (25,'Agatha Pinto','279.605.413-61','marquesnicolas@example.com','$2y$12$.UZ57.D6XMF.38kgX6VlqOPbqis2J.4c3SboVewnLmf73HC9cw1r6','2024-07-31 13:34:31','2024-07-31 13:34:31','U','fotouser.png','D','','','D','','',''),
 (26,'Maria Flor da Cruz','685.021.734-80','brendacaldeira@example.net','$2y$12$sIrVf8TAT0jj8dq39gifwuA5qHt9iVGnhzVxFjz/sfg8ivpQEQx0y','2024-07-31 13:34:41','2024-07-31 13:34:41','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (27,'Helosa Cmara','963.257.180-03','andreviana@example.org','$2y$12$Zi2TYmX4L1y.N6IsjguvRec6qSzY5Xs7Vx0oFriz0BoeFYEDxRogS','2024-07-31 13:34:50','2024-07-31 13:34:51','U','fotouser.png','D','','','D','','',''),
 (28,'Natlia Gomes','768.025.419-20','sbrito@example.org','$2y$12$ZIPLDMkt69uXZde89U12xe1Cge8TeP0.3OQuGqqXBIMQn1Ctlt3Uu','2024-07-31 13:35:00','2024-07-31 13:35:00','U','fotouser.png','D','','','D','','',''),
 (29,'Yago Martins','647.931.508-10','wvargas@example.net','$2y$12$1PBstZXVybSMEvxuqkU.LOjBHGoBF6pFI4uwEDCClUfXeuOC/xgX6','2024-07-31 13:35:10','2024-07-31 13:35:10','U','fotouser.png','D','','','D','','',''),
 (30,'Davi da Mata','704.382.165-71','smarques@example.com','$2y$12$P0l75u9xIfDJNiP9vclKQOtkdx6rqCQrv8dQQvFFoo2YYN24GGPb2','2024-07-31 13:35:19','2024-07-31 13:35:20','U','fotouser.png','D','','','D','','',''),
 (31,'Sr. Bento Barbosa','237.915.048-60','udas-neves@example.org','$2y$12$Ah.uai29n0kHKZ828IfCze.AOD6fL.ESoc71xtlf6pmH9WIT9z1Eq','2024-07-31 13:35:29','2024-07-31 13:35:29','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (32,'Maria Laura Cirino','364.125.908-89','sampaiosophia@example.org','$2y$12$W7VGf0Pnm/irDPulmF/sT..TDbu4TIt7J4K80r33gcD8ui20ilDEa','2024-07-31 13:35:39','2024-07-31 13:35:39','U','fotouser.png','D','','','D','','',''),
 (33,'Maria Novais','035.246.891-24','erick31@example.net','$2y$12$BIPRqXRDc4blnhSaiMNbRuCxOhS1nAHp31XZ0B2iUKXbyJzRHnQ5.','2024-07-31 13:35:48','2024-07-31 13:35:49','U','fotouser.png','D','','','D','','',''),
 (34,'Rebeca Carvalho','691.453.780-10','sofiaaragao@example.net','$2y$12$hs8Sdb/XXlGdIbla6YdM3.ZAPbb/t1RCJXQvR8tc.MPmG6bYEa9iC','2024-07-31 13:35:58','2024-07-31 13:35:58','U','fotouser.png','D','','','D','','',''),
 (35,'Joo Gabriel Ramos','982.736.154-64','leonardogarcia@example.org','$2y$12$AmbYVMKJiUzbN7eQbsWJZ.iG0ufAWjxDf58NJ9nkXSPunxXSpzUba','2024-07-31 13:36:08','2024-07-31 13:36:08','U','fotouser.png','D','','','D','','',''),
 (36,'Bencio Montenegro','527.689.043-92','monteiroravi@example.com','$2y$12$XtXs11J1jqOOrCCjzUTMwOrmFn2NLHi6TxLT.WCcoOKwtKYeH/HwS','2024-07-31 13:36:17','2024-07-31 13:36:18','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (37,'Sra. Luara Vieira','718.962.530-59','emanuella77@example.com','$2y$12$NpmppNCu2uXc8YMIJAPRhu7vewpWv4jX/JR72R6qkaau65E62ytiO','2024-07-31 13:36:27','2024-07-31 13:36:27','U','fotouser.png','D','','','D','','',''),
 (38,'Las S','052.397.481-79','vitoria05@example.com','$2y$12$9Nqb5.bGGQfmfAhsbBzcN.XkpjpfHs.L6ay3jju5ub/XxcIrJjWwO','2024-07-31 13:36:37','2024-07-31 13:36:37','U','fotouser.png','D','','','D','','',''),
 (39,'Rael Aparecida','170.239.468-96','isis80@example.net','$2y$12$HLpH/Txhb2LIi.newA5APOVXd0rhD4j.45TEYLQxsNiFbI6DSMxii','2024-07-31 13:36:46','2024-07-31 13:36:47','U','fotouser.png','D','','','D','','',''),
 (40,'Benjamim Rezende','649.513.820-24','mariane31@example.com','$2y$12$vro5nPapY9o4hln/bLareeXl3kmgVrnnb/IQWHEakpCpRgGrjBzjm','2024-07-31 13:36:56','2024-07-31 13:36:56','U','fotouser.png','D','','','D','','',''),
 (41,'Dra. Maya Sousa','452.310.769-61','castrojoaquim@example.net','$2y$12$dBQfyTCz/u3bDfHABj86ueC0F9KBBO70h5Da/OT7JHMH2IZAIZbFa','2024-07-31 13:37:06','2024-07-31 13:37:06','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (42,'Marcelo Garcia','135.072.846-26','nda-rocha@example.com','$2y$12$6cUGUMrK.sZUeHfIga/p3uf5xgLsNO.Jkn/HDRFHvuvwYZT9i9.Q6','2024-07-31 13:37:15','2024-07-31 13:37:16','U','fotouser.png','D','','','D','','',''),
 (43,'Mariane da Cunha','395.178.240-41','arthur29@example.com','$2y$12$N8K5JgxppKx0uEN8VQxjA.RFHhSPhQe1tDlEJlKDVndUMAKNVLdB.','2024-07-31 13:37:25','2024-07-31 13:37:25','U','fotouser.png','D','','','D','','',''),
 (44,'Stephany Borges','760.392.458-83','marquesluan@example.net','$2y$12$Mq.PSrGlOrM.yX6Syx0YKe.MNemiXaD4IGIUgBRW3cz3l/.xpKp96','2024-07-31 13:37:35','2024-07-31 13:37:35','U','fotouser.png','D','','','D','','',''),
 (45,'Luiza Siqueira','602.315.749-16','matheusalbuquerque@example.net','$2y$12$SOdU.OBVMkXwmLaaVVy1RuQJO9wq3z.FeGqL221w2erA2LLWqnSGK','2024-07-31 13:37:44','2024-07-31 13:37:45','U','fotouser.png','D','','','D','','',''),
 (46,'Dra. Bruna Fernandes','054.789.213-60','viniciussousa@example.org','$2y$12$1oFRbujwJNNVdINVnVx2x.LyQLHIm/YIkG5FA0jCF3V6vvrIxMyVC','2024-07-31 13:37:54','2024-07-31 13:37:54','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (47,'Maria Vitria Moraes','245.376.819-00','jesusluiz-miguel@example.org','$2y$12$JDEqcD8inu4ab5k7JoF0/.Gwv67IRebXojul0kV3ocSUzBcoQeC0a','2024-07-31 13:38:04','2024-07-31 13:38:04','U','fotouser.png','D','','','D','','',''),
 (48,'Isabel Cavalcante','582.791.064-30','doliveira@example.org','$2y$12$hrbljH9wFyguU4G3VMPnFud99NYNb83sng5cbENvb0cDYHe6RKYd2','2024-07-31 13:38:13','2024-07-31 13:38:14','U','fotouser.png','D','','','D','','',''),
 (49,'Asafe Aparecida','431.750.286-08','vitoria76@example.net','$2y$12$c/0xRdvLer0pK1X9Zz9pQ.IhuaFIPAPlfvj/r4WK1/O7WZmesBE7e','2024-07-31 13:38:23','2024-07-31 13:38:23','U','fotouser.png','D','','','D','','',''),
 (50,'Daniela Pastor','921.647.085-20','daniela71@example.net','$2y$12$6y66bclbtQLlWIcq.tMBCeqej8plB1jomJ60xh/3grcxRjWhwiCl2','2024-07-31 13:38:33','2024-07-31 13:38:33','U','fotouser.png','D','','','D','','',''),
 (51,'Jos Pedro Gomes','063.428.571-80','salesmariana@example.com','$2y$12$nNA7p3j3gSwViAwRRYuw.O5hPXE0uAMo7b786Zro39JE4qtbMcqlO','2024-07-31 13:38:42','2024-07-31 13:38:43','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (52,'Mateus Gomes','023.856.714-17','igornovais@example.com','$2y$12$9pGiILHB4oRy0b85Qjm31efUOwzFpKed5XsFYkBFzwLHk5vuUA7WC','2024-07-31 13:38:52','2024-07-31 13:38:52','U','fotouser.png','D','','','D','','',''),
 (53,'Ana Beatriz Andrade','598.321.706-21','fernandesjoao-lucas@example.net','$2y$12$d7mtCj7jxlf2MhsNlJ7T3eyjtm47O5Yi0FNmdP1K1eBXMGl.x9qBu','2024-07-31 13:39:02','2024-07-31 13:39:02','U','fotouser.png','D','','','D','','',''),
 (54,'Sra. Mirella Leo','759.416.823-28','leticiavasconcelos@example.com','$2y$12$SMEfc/b1A9xaqbQh3VkP.uv1WSiATY/aGGhs4bTo38401XGXlIxmu','2024-07-31 13:39:12','2024-07-31 13:39:12','U','fotouser.png','D','','','D','','',''),
 (55,'Fernando S','527.893.640-10','joao-pedrosilva@example.com','$2y$12$s14KZMZ4uYvKHF70GA4SQ.fEkvggzTiPTk3YFby4b8ZKu6doEVj5u','2024-07-31 13:39:21','2024-07-31 13:39:21','U','fotouser.png','D','','','D','','',''),
 (56,'Sra. Natlia Dias','349.157.826-46','asilva@example.net','$2y$12$d4l/s9584lrXqCo9ql5ih.alN95bplIRKGVmO3I4oGeoYIsNNPmLW','2024-07-31 13:39:31','2024-07-31 13:39:31','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (57,'Sr. Vitor Hugo Cmara','596.103.784-39','josuepeixoto@example.net','$2y$12$EZ.t.YeRCwr7Vs1Z09C9EeXswT91kyH6tkcx35RKsecXnoffb1L/S','2024-07-31 13:39:41','2024-07-31 13:39:41','U','fotouser.png','D','','','D','','',''),
 (58,'Pedro Henrique Brito','483.705.192-88','breno46@example.org','$2y$12$qPNyJl8HZFPboXLtpTOM2OSr1nm/ayQlmzH5F/8pD/qPIsvmD2lNC','2024-07-31 13:39:50','2024-07-31 13:39:50','U','fotouser.png','D','','','D','','',''),
 (59,'Srta. Stella Fonseca','937.802.514-50','fernanda26@example.net','$2y$12$PrA8hUib9vvEMlP/wCoMQeYVS.P1ueofrEM28J176FJk8mSlsMUnS','2024-07-31 13:40:00','2024-07-31 13:40:00','U','fotouser.png','D','','','D','','',''),
 (60,'Danilo Ramos','426.308.197-87','efreitas@example.net','$2y$12$I7Pt0wpvz.jaVuDhFLGQZu1bSpJti4O318hWXJPGisxe4RYAw.DxO','2024-07-31 13:40:10','2024-07-31 13:40:10','U','fotouser.png','D','','','D','','',''),
 (61,'Rael Nascimento','840.765.213-07','da-cunhaluana@example.org','$2y$12$9fDhXb.byEGbH07YHoalke43jy2n.daSy/qnJUWj4HtbPjrMUkhga','2024-07-31 13:40:19','2024-07-31 13:40:20','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (62,'Alexia Ribeiro','175.309.862-95','vicente06@example.net','$2y$12$pX1N.fBPl9JW9gnWOVZe7OzdoW8JnzXart4es0Y.ij8c6uXtRsTLW','2024-07-31 13:40:29','2024-07-31 13:40:29','U','fotouser.png','D','','','D','','',''),
 (63,'Mariana da Cunha','129.653.084-15','castrogael@example.org','$2y$12$hFCLLn4/E6TYpM7zNkI6guFs2IZCLFNHOvrZO8kCZk/d9k76pvoBG','2024-07-31 13:40:39','2024-07-31 13:40:39','U','fotouser.png','D','','','D','','',''),
 (64,'Josu Lima','124.835.079-05','da-rochajoao-gabriel@example.org','$2y$12$S8gwaMpX2c3Vp.Fg1Q5mf.edjEwqm87k8rvLhSSinmeAfU9XrMCiW','2024-07-31 13:40:48','2024-07-31 13:40:49','U','fotouser.png','D','','','D','','',''),
 (65,'Zoe Vasconcelos','142.753.908-14','qcardoso@example.net','$2y$12$ZRsZUUhTJXM5kZ7lcTqeoOIxpHe1cphDDowgI.Bwr5zq6stpk.Oyq','2024-07-31 13:40:58','2024-07-31 13:40:58','U','fotouser.png','D','','','D','','',''),
 (66,'Enzo Gabriel Silva','408.139.276-50','isaac61@example.net','$2y$12$FVuLnZmHj0mtayllV3ViN.JOU/o7LFXR09785m.U0FgQx32y6cn8S','2024-07-31 13:41:08','2024-07-31 13:41:08','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (67,'Lo Souza','856.371.094-00','silvamatteo@example.com','$2y$12$TSczvZTa/vUfxC/8uME.1OSATYTwRz5x314gGWQghvmXcokJe6FxC','2024-07-31 13:41:17','2024-07-31 13:41:18','U','fotouser.png','D','','','D','','',''),
 (68,'Sra. Ana Julia Lima','358.674.012-35','matheus47@example.com','$2y$12$gvhdwMinpH0AGC/6dGkXcOer6lzERTMPnW33a5N.bqPqYF0KErrae','2024-07-31 13:41:27','2024-07-31 13:41:27','U','fotouser.png','D','','','D','','',''),
 (69,'Hellena Ferreira','786.391.054-48','mda-rocha@example.org','$2y$12$AGpb.mNlLqmBXrIkTXO1/evYLFBIoKHlPM09V2IEHdbyu4ftWHvj6','2024-07-31 13:41:37','2024-07-31 13:41:37','U','fotouser.png','D','','','D','','',''),
 (70,'Asafe Lopes','142.586.703-08','bianca92@example.org','$2y$12$Y1jFr5Wp/5sV51IUyXjdJOEojgD8rXZo0tbPe9OXhmbKAiBha3cvW','2024-07-31 13:41:46','2024-07-31 13:41:47','U','fotouser.png','D','','','D','','',''),
 (71,'Evelyn Arajo','893.047.512-41','diasmaria-vitoria@example.com','$2y$12$V8BW3xHP7ObxXVXBDf59c.l0R8d57Wvuj/mtU3r.2BUEWv/uB9Ooi','2024-07-31 13:41:56','2024-07-31 13:41:56','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (72,'Luan Cmara','843.567.120-80','isabellymartins@example.net','$2y$12$73sJhHdPjfEDvz60Yxji1e3LrbJD9qdKN55pezH32qrfKLh7um1Oq','2024-07-31 13:42:06','2024-07-31 13:42:06','U','fotouser.png','D','','','D','','',''),
 (73,'Tho Moura','204.963.158-89','fariasoliver@example.org','$2y$12$OX9GL066mcA3xfVaNuWzn.2zJtqKBXvhWpuMqSnMOK.HULla7AhV6','2024-07-31 13:42:15','2024-07-31 13:42:16','U','fotouser.png','D','','','D','','',''),
 (74,'Vitor Gabriel Farias','038.174.265-26','pbrito@example.org','$2y$12$9ZJfgFeQAMZBwwd6gTqMHerCX1y5ZNfnaRsO.wQMGCrmES28nVDj.','2024-07-31 13:42:25','2024-07-31 13:42:25','U','fotouser.png','D','','','D','','',''),
 (75,'Pedro Lucas Duarte','018.976.452-01','thomas05@example.com','$2y$12$iR1sZzGtpNj97EGq1k6jEeS3BE7Uk/nvtINjg3ne6FD.EGQvm04/6','2024-07-31 13:42:35','2024-07-31 13:42:35','U','fotouser.png','D','','','D','','',''),
 (76,'Mariana Caldeira','924.107.835-97','martinspaulo@example.org','$2y$12$h4xncPNgfCw87Dt6uA/m/.BXfSc9kMTgjHMYZmQ1oDEJn0QGcC/Le','2024-07-31 13:42:44','2024-07-31 13:42:45','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (77,'Srta. Laura Barros','376.421.809-69','wcorreia@example.com','$2y$12$z.il9Q2tnc1L8S9eUtxkGOCN4cNDJ48O43Lncc34r8JF7DVQVh8qi','2024-07-31 13:42:54','2024-07-31 13:42:54','U','fotouser.png','D','','','D','','',''),
 (78,'Pedro Miguel Costa','731.502.649-52','lopesotavio@example.org','$2y$12$viB6fV6ZkRlvOYq.0sc8vuUOrpPa2SUyhhjz4Al6SNdbjf30G/pDe','2024-07-31 13:43:04','2024-07-31 13:43:04','U','fotouser.png','D','','','D','','',''),
 (79,'Joo Gabriel Peixoto','521.609.874-76','freitaslucas-gabriel@example.org','$2y$12$CdGGwcNszLjlMQpnbofnj.lsy.3yMVBdYJn55nxM75WaPKiebrMVa','2024-07-31 13:43:13','2024-07-31 13:43:14','U','fotouser.png','D','','','D','','',''),
 (80,'Vinicius da Rosa','329.705.816-12','souzagustavo-henrique@example.com','$2y$12$yeza0wX4vdsmtZycnIyGm.FonuAdFFliSuhePBucGnO/nk7DA50Na','2024-07-31 13:43:23','2024-07-31 13:43:23','U','fotouser.png','D','','','D','','',''),
 (81,'Lorena Duarte','103.472.859-88','sabrina95@example.com','$2y$12$eSDdqwof1/pyb2PTUJZv4.zTSgvdfnpha6dsZ7ufGeFLeayVjpH02','2024-07-31 13:43:33','2024-07-31 13:43:33','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (82,'Pietra Dias','408.293.715-32','isabella23@example.com','$2y$12$wAVGFwv1nkRoelwBNZh52u1DsBul9DWsExATeU7Xs2fFHh4dCM9da','2024-07-31 13:43:42','2024-07-31 13:43:43','U','fotouser.png','D','','','D','','',''),
 (83,'Tho Andrade','109.752.468-01','fernandocunha@example.com','$2y$12$nAvF3hMfZHNpes.kFOfZzOU60J5hiucn/xWNP4FCxAt7MttePJHUC','2024-07-31 13:43:52','2024-07-31 13:43:52','U','fotouser.png','D','','','D','','',''),
 (84,'Olivia Gonalves','563.290.418-06','azevedolucca@example.org','$2y$12$tCjukn9scjrDZvNrd81fEO3BKhbOe3KJypFvjfKP4XiY2GHQlF2pW','2024-07-31 13:44:02','2024-07-31 13:44:02','U','fotouser.png','D','','','D','','',''),
 (85,'Bencio Rodrigues','408.376.159-84','xabreu@example.org','$2y$12$XS6NBLm9OklrmCarJShcaOkOvSly/5p7BbXjlrhxEstbBvrBMBznu','2024-07-31 13:44:11','2024-07-31 13:44:12','U','fotouser.png','D','','','D','','',''),
 (86,'Thiago da Rosa','138.692.450-42','salesjoana@example.com','$2y$12$yboVjOOeVeB3s/bjdaZjHODP1RzeQWEgxkqeQDjZnDJCWGRsbGoAC','2024-07-31 13:44:21','2024-07-31 13:44:21','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (87,'Mariane Casa Grande','852.017.394-23','lunnacamargo@example.com','$2y$12$FbrxVQoH6jdHZAFWKX4yJOHWH6MrCScrVb0/z4wxP5tu/KQqT/TZO','2024-07-31 13:44:31','2024-07-31 13:44:31','U','fotouser.png','D','','','D','','',''),
 (88,'Pedro Castro','904.835.172-32','cardosoallana@example.net','$2y$12$Wx9hkTa/1RjAFgaoAyfz8e1j7Q7mpY/YbLlKircOgnZgBb3y3Aw4S','2024-07-31 13:44:40','2024-07-31 13:44:41','U','fotouser.png','D','','','D','','',''),
 (89,'Luiz Miguel Correia','731.059.462-25','isadora16@example.org','$2y$12$RE9/28yaAR24Eia/5ivgIedEtl..lkNduDGgYxMX7RzlnePUh5kcu','2024-07-31 13:44:50','2024-07-31 13:44:50','U','fotouser.png','D','','','D','','',''),
 (90,'Lunna Rezende','780.423.596-83','grodrigues@example.net','$2y$12$UCFlg9an6.ogQBNBmKDEpuE31ok2ra6P4MpI829d8QmDbuupr3DCy','2024-07-31 13:45:00','2024-07-31 13:45:00','U','fotouser.png','D','','','D','','',''),
 (91,'Elisa Moraes','038.126.457-26','samiguel@example.net','$2y$12$YGNDaiCq4fL4Bjy7BftQveUIM90JDbG4o3l/D9ofUnmlIyefyVoNe','2024-07-31 13:45:09','2024-07-31 13:45:10','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (92,'Isabel Ferreira','168.594.320-98','saragao@example.com','$2y$12$dzP61SwKMyMA8A0abYcWwO.7eWcVoiBhseb3ZHM04pPZC3QpvUEhm','2024-07-31 13:45:19','2024-07-31 13:45:19','U','fotouser.png','D','','','D','','',''),
 (93,'Oliver Nascimento','925.634.870-56','cavalcanteayla@example.org','$2y$12$abkWv9JjYInxbfZJjH4WVuzakMKcxBfSm1bdL/grx7vqFg0hZNzJ6','2024-07-31 13:45:29','2024-07-31 13:45:29','U','fotouser.png','D','','','D','','',''),
 (94,'Srta. Raquel Sousa','028.716.345-80','marcos-viniciusmonteiro@example.net','$2y$12$auCJxZaoMC84quFcxcYaA.x.54eXUujJ5RTJFJb4us/SfwFyDEv52','2024-07-31 13:45:38','2024-07-31 13:45:39','U','fotouser.png','D','','','D','','',''),
 (95,'Dr. Thomas Carvalho','476.508.329-29','ana-laura17@example.net','$2y$12$O5T2uzl.wp0fyN7r5DnaE.OqZTHt25bZP4MXGuuhoRSKx79Wq87Nm','2024-07-31 13:45:48','2024-07-31 13:45:48','U','fotouser.png','D','','','D','','',''),
 (96,'Catarina Monteiro','482.635.197-64','ana-ceciliagarcia@example.net','$2y$12$GGazoi1NkX769wUkl5qmQOCLiweK5Zvs1u5vshNkr/dfKT1564Lpu','2024-07-31 13:45:58','2024-07-31 13:45:58','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (97,'Pedro Henrique Caldeira','590.142.786-67','sajoao@example.com','$2y$12$OdDIO.hZ.FoN2qEVsX30AOstYrP8vz4DlBDTny5V7zIvqAXSFOFdG','2024-07-31 13:46:08','2024-07-31 13:46:08','U','fotouser.png','D','','','D','','',''),
 (98,'Pedro Lucas Rezende','243.768.195-73','azevedogael-henrique@example.com','$2y$12$.DmtcMegVqSEh3CCTn733OxpYlBVEm2D2QIKx0XJpI6641hmHzaCG','2024-07-31 13:46:17','2024-07-31 13:46:17','U','fotouser.png','D','','','D','','',''),
 (99,'Ravy Pereira','543.619.870-84','correiajoao-felipe@example.com','$2y$12$c8.TwSXPcIchSIG3VyMIxuZ9yhRxD9P2Z/ERocQIy1YmapujmTfhG','2024-07-31 13:46:27','2024-07-31 13:46:27','U','fotouser.png','D','','','D','','',''),
 (100,'Enrico Macedo','941.762.053-34','lucca09@example.com','$2y$12$DWxA7Zcb/5pV0LEr3k3dQOpDUvRdO797s52bQFzV5.7OJ2vJx08m.','2024-07-31 13:46:37','2024-07-31 13:46:37','U','fotouser.png','D','','','D','','',''),
 (101,'Camila Cunha','284.635.170-80','uda-cunha@example.org','$2y$12$YYW7Jot8TMT5WUgti/gk2.crT.aBU3KaiRcfchl/0yBG.7EWqil8K','2024-07-31 13:46:46','2024-07-31 13:46:47','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (102,'Jos Pedro Arago','438.510.967-20','brunamendonca@example.com','$2y$12$SXtN/x9MONgoJGF89dCr1O1bvaYieTuNj0izKd.PD.Iu/KJT/QXq.','2024-07-31 13:46:56','2024-07-31 13:46:56','U','fotouser.png','D','','','D','','',''),
 (103,'Gustavo Monteiro','402.759.816-49','ymartins@example.net','$2y$12$Dcbj.fycMWvcc1nV4N7QNeJ1.YAuj9tZUhr/ni9L4iffA4HGWyjlO','2024-07-31 13:47:06','2024-07-31 13:47:06','U','fotouser.png','D','','','D','','',''),
 (104,'Cecilia Barbosa','642.879.530-29','beniciosiqueira@example.com','$2y$12$HiAgEXCcECDY8f4Rh8VZMuC2WQd/RRqgeQ2MwtoISjViVKNbAosja','2024-07-31 13:47:15','2024-07-31 13:47:16','U','fotouser.png','D','','','D','','',''),
 (105,'Alexia Arago','123.507.689-02','onovais@example.org','$2y$12$QyXTnPiOYDEaYpxPtwr2VO0Vgt8Zzb6m2.l5KPv0wERArkgET5wMi','2024-07-31 13:47:25','2024-07-31 13:47:25','U','fotouser.png','D','','','D','','',''),
 (106,'Danilo Alves','054.817.269-20','ramosisis@example.com','$2y$12$z5EfCAi5mDHvzU8Uk9EPbeAjdgs9ZGn/cqkWNZDtLlpv/46gQ.N9m','2024-07-31 13:47:35','2024-07-31 13:47:35','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (107,'Kaique Santos','578.642.109-02','isabelafarias@example.com','$2y$12$8EuMx2Kg56XJEGQ.CTpCVuN5Ab6fymw2M8SGqJkfE0l4bRh3uEKLS','2024-07-31 13:47:44','2024-07-31 13:47:45','U','fotouser.png','D','','','D','','',''),
 (108,'Dr. Andr Marques','065.347.921-25','pedro-miguel47@example.org','$2y$12$cqljdr8k5u3DzNBF.etDTOswKRHGllxJDPPXgrJYBUujQjKQTHm7S','2024-07-31 13:47:54','2024-07-31 13:47:54','U','fotouser.png','D','','','D','','',''),
 (109,'Otto Farias','736.982.514-00','psales@example.net','$2y$12$kqwx0RULSFyF4DmKKASzs.3qmMe7qsvkDpxqUcRE94Cwx9bPmVqia','2024-07-31 13:48:04','2024-07-31 13:48:04','U','fotouser.png','D','','','D','','',''),
 (110,'Stephany Oliveira','604.581.397-93','asafe10@example.org','$2y$12$UFYdU9mpvqQ2bn3XRyLuK.fP3uVrHxaZAKFOdZdcWl6yFrM2XIjhW','2024-07-31 13:48:13','2024-07-31 13:48:14','U','fotouser.png','D','','','D','','',''),
 (111,'Ayla Cavalcanti','617.824.905-58','lucas-gabrielmontenegro@example.net','$2y$12$jF/qhlp8k5Snowa0zeWYeOpBBq728sVQ91hsKkdxWUVe/y8ql4n3i','2024-07-31 13:48:23','2024-07-31 13:48:23','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (112,'Isabela Fogaa','328.456.017-35','rodrigosales@example.net','$2y$12$gREvym33cc3Gt/EnWqFQhuBNt/FJF/IsaO2YbI.fOrBODqc0kcgKS','2024-07-31 13:48:33','2024-07-31 13:48:33','U','fotouser.png','D','','','D','','',''),
 (113,'Dr. Valentim Barros','543.196.287-64','gcostela@example.net','$2y$12$X/PwclrUaO/6l.m0e8yXpO0TU8NFlLAa6t9AF3FWjalX6VEUzt3ue','2024-07-31 13:48:42','2024-07-31 13:48:43','U','fotouser.png','D','','','D','','',''),
 (114,'Joo Guilherme Montenegro','123.780.694-13','benjamim62@example.org','$2y$12$R0Czy.L0V69KVZ0Ck8/rIeS55zG6vOHqvPhn3sE9wMQmk8CRrnjyK','2024-07-31 13:48:52','2024-07-31 13:48:52','U','fotouser.png','D','','','D','','',''),
 (115,'Murilo Viana','947.581.206-76','ifogaca@example.com','$2y$12$SYrN9mapgzi4FZvV0ZOjQeHnnW009GsTcw8Lg17Xmb04k4q3bUJq.','2024-07-31 13:49:02','2024-07-31 13:49:02','U','fotouser.png','D','','','D','','',''),
 (116,'Benjamin Vasconcelos','480.261.957-01','obarros@example.com','$2y$12$3H6XUHIRPeZQa2C1pwNmLOEDoyXM76DxCI9xDetaHjEr7Dlf4RbSG','2024-07-31 13:49:11','2024-07-31 13:49:12','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (117,'Maria Helena Correia','049.865.371-48','milena38@example.net','$2y$12$hafBBx0N8XfmXqLPcHmRseux0eFup6TB9atg0zOBU77eyqIjGX3ga','2024-07-31 13:49:21','2024-07-31 13:49:21','U','fotouser.png','D','','','D','','',''),
 (118,'Juan Macedo','392.160.485-06','antoniogoncalves@example.net','$2y$12$1pmAy5kwz.kBzZvSq1BBJ.25970yYtjvuNbp09iZbgHsxaRjYMRre','2024-07-31 13:49:31','2024-07-31 13:49:31','U','fotouser.png','D','','','D','','',''),
 (119,'Gustavo Henrique Arajo','704.318.659-57','vsales@example.net','$2y$12$8n5nWBY22pj2p/glFrjUmOyWp9KZqQ8FXlCbKsak2D5dFpSNaMRgy','2024-07-31 13:49:40','2024-07-31 13:49:41','U','fotouser.png','D','','','D','','',''),
 (120,'Francisco Sampaio','540.967.831-10','jose-pedro51@example.com','$2y$12$MpG.xQrjZxFopYminGsif.pt5KF8v/p7BfvEu8nXtM6SogA2C.6TW','2024-07-31 13:49:50','2024-07-31 13:49:50','U','fotouser.png','D','','','D','','',''),
 (121,'Nina Pinto','716.598.204-30','zrocha@example.com','$2y$12$iH7J0v1MpwjYwHwMCY5PQuIqIFh0ct6QG9vkY85Yy91Fu0GWcNcQa','2024-07-31 13:50:00','2024-07-31 13:50:00','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (122,'Sophie da Mata','653.824.701-62','lucas-gabriel84@example.com','$2y$12$xU2AXAwryBJX9sDWVVNQIOOBN106k/5fxNha0Yu9jTTxwSEcjLTq.','2024-07-31 13:50:09','2024-07-31 13:50:10','U','fotouser.png','D','','','D','','',''),
 (123,'Lunna Pacheco','108.537.924-88','luisa23@example.net','$2y$12$IBb1UWABNJCevCtGlHRC5OOExvoirrsssk07q3SgSg8Kga2Pcbtly','2024-07-31 13:50:19','2024-07-31 13:50:19','U','fotouser.png','D','','','D','','',''),
 (124,'Pedro Lucas Alves','359.417.682-73','breno50@example.net','$2y$12$s.O.1IWzgxgULVBdsoUJ5OU03zkXYe365MfcPwZS/VVcoSUQHMkEa','2024-07-31 13:50:29','2024-07-31 13:50:29','U','fotouser.png','D','','','D','','',''),
 (125,'Luiz Otvio Silveira','028.563.419-42','maria-claraabreu@example.com','$2y$12$Kg4D01RcXrN8pYbAU.a9fedHd7BdVFumAOzjNPwBjCfY9u1Mbuhp.','2024-07-31 13:50:39','2024-07-31 13:50:39','U','fotouser.png','D','','','D','','',''),
 (126,'Yago Cavalcanti','896.352.470-10','maya27@example.com','$2y$12$QBIt80b6XyXMH/9BcaS.nurqjP/a3Xb1OgjU54x2uM42aI3L4/Hx6','2024-07-31 13:50:48','2024-07-31 13:50:48','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (127,'Vitor Casa Grande','457.913.802-32','lnunes@example.org','$2y$12$3a3z0zJOFS1/noEWQLhDOOqntmrCRdhvH/xDya5JWljPZfacuwoN2','2024-07-31 13:50:58','2024-07-31 13:50:58','U','fotouser.png','D','','','D','','',''),
 (128,'Bernardo Macedo','478.912.065-11','andradelavinia@example.com','$2y$12$WmO6/sbvFLkGm1UmOb0pNuCppKSg1Td3m88hbTvzpDeOMkiGT9AQW','2024-07-31 13:51:08','2024-07-31 13:51:08','U','fotouser.png','D','','','D','','',''),
 (129,'Caroline Pinto','386.405.179-75','tcosta@example.org','$2y$12$WKo8YHML1UzuAtZL2/cswevGNtT3Jw3w.bVZZHP1WziOpDiAeY4nG','2024-07-31 13:51:17','2024-07-31 13:51:17','U','fotouser.png','D','','','D','','',''),
 (130,'Catarina Freitas','240.759.618-85','ferreiramaria-helena@example.net','$2y$12$OS/WUSzdPRRqDl6Vd6miGeleVbT6rst5lPPXqfqX9TQCpcoQyuwYa','2024-07-31 13:51:27','2024-07-31 13:51:27','U','fotouser.png','D','','','D','','',''),
 (131,'Lavnia Rezende','510.834.729-41','uoliveira@example.com','$2y$12$pNthna4a1BmP.rmkpAkl4uOJwPx5RB6MYAU3W446dyClJ.RtmPhU6','2024-07-31 13:51:37','2024-07-31 13:51:37','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (132,'Josu Siqueira','793.205.186-02','erezende@example.net','$2y$12$rF/3uOFPsBgLU0xTqGmOseezDdxWQ7C99D5.WE8Di9IbqSTJ8NEXy','2024-07-31 13:51:46','2024-07-31 13:51:47','U','fotouser.png','D','','','D','','',''),
 (133,'Sr. Rael da Paz','923.476.185-55','ymoreira@example.com','$2y$12$881DHOTKwvLmk6B2t8ymsOH2yLu1tEm7T1yFbaalIkQfOfdp175DO','2024-07-31 13:51:56','2024-07-31 13:51:56','U','fotouser.png','D','','','D','','',''),
 (134,'Jade Cassiano','860.793.521-68','anthony-gabriel29@example.net','$2y$12$GHr0GGuhN4Ccg.eL//D8oeC8BxeMRlv7tODIT6ZpShiJ6ZYmVLltW','2024-07-31 13:52:06','2024-07-31 13:52:06','U','fotouser.png','D','','','D','','',''),
 (135,'Clara da Luz','948.152.763-82','mcardoso@example.com','$2y$12$plgoTp2AiXqJkbyyyMfCEuK8ocSKezI2gN3BMt0RYFjpIq.HxKwrm','2024-07-31 13:52:15','2024-07-31 13:52:16','U','fotouser.png','D','','','D','','',''),
 (136,'Maria Clara Arajo','120.756.843-08','borgesenzo@example.net','$2y$12$nYJrRjXEgmWKnxOxdfFYEOzTuLCo2pa.cEnNMoIojbZeadsVrFRRO','2024-07-31 13:52:25','2024-07-31 13:52:25','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (137,'Dr. Matheus Fernandes','035.817.264-08','renanpires@example.com','$2y$12$nSPIfpm4M2vta25EnW7gwO9QyEyN6scyDqhRsf56wGzA3Kj0BQUQu','2024-07-31 13:52:35','2024-07-31 13:52:35','U','fotouser.png','D','','','D','','',''),
 (138,'Josu Leo','107.483.962-50','moreiraenrico@example.org','$2y$12$SnWzvB.firAfiWTSjUeuMuv1JoeCPwv3KGoU50HItcJ2q.Cmn6TX2','2024-07-31 13:52:44','2024-07-31 13:52:45','U','fotouser.png','D','','','D','','',''),
 (139,'Srta. Luna Santos','458.762.319-91','santosvitor-gabriel@example.net','$2y$12$64I92irZ8g0/fUCUNx.QDuT2dTta2aAAO6LKd4kh4ltu4xM2LO.wa','2024-07-31 13:52:54','2024-07-31 13:52:54','U','fotouser.png','D','','','D','','',''),
 (140,'Otvio Viana','983.201.476-03','costavalentim@example.net','$2y$12$hIZJ2LBh8yrZ8.lj7ACAiuTS0jAH0PDL1Bo2yL8Vr4oYq8exg77te','2024-07-31 13:53:13','2024-07-31 13:53:14','U','fotouser.png','D','','','D','','',''),
 (141,'Breno Leo','281.967.045-85','ana-liviaoliveira@example.net','$2y$12$8KFr.yAnvo5DhucLK2dxx.DfEu44De2vIqy5/YyU81ipJKNz/unZ6','2024-07-31 13:53:23','2024-07-31 13:53:23','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (142,'Dr. Rodrigo Abreu','168.350.294-98','manuela61@example.org','$2y$12$CG9eJ8ZvRUNrggjJab5hgu/9SNF/JLkVgDBHSK46wNH1m8/Fi9/Dm','2024-07-31 13:53:33','2024-07-31 13:53:33','U','fotouser.png','D','','','D','','',''),
 (143,'Maria Julia Duarte','543.706.291-52','emanuellyramos@example.net','$2y$12$Ta0DaBLmBSSBIdUQ50x3OepPnbiECmAQxaKcYIeBYE80qG/qU7LyK','2024-07-31 13:53:42','2024-07-31 13:53:43','U','fotouser.png','D','','','D','','',''),
 (144,'Manuella Siqueira','527.389.461-19','souzarafaela@example.net','$2y$12$8RrZMAp4PpASgPsavreXmOIfJIuHcVOePIKiOc1kU2hPNhwj/7Qe2','2024-07-31 13:53:52','2024-07-31 13:53:52','U','fotouser.png','D','','','D','','',''),
 (145,'Dra. Marina Ribeiro','410.726.835-71','da-luzmanuella@example.com','$2y$12$6zw8gVs7w5XBJTE4hxp00uzs8lwusBixqNIqjpR46l./ce1o2lULy','2024-07-31 13:54:02','2024-07-31 13:54:02','U','fotouser.png','D','','','D','','',''),
 (146,'Maria Fernanda Oliveira','371.846.592-28','rafaelada-luz@example.net','$2y$12$wHeyYCva4OYrSPb5IghweukyRIZe8Z0idHkj2YHWNsiv2H.X4hMyy','2024-07-31 13:54:11','2024-07-31 13:54:12','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (147,'Bento Andrade','825.901.643-51','theo85@example.com','$2y$12$tt4R.VfRfInsTSfC9viB9e5RThaF6TWvdUOmAIV9eFGIJkC1PC/Qy','2024-07-31 13:54:21','2024-07-31 13:54:21','U','fotouser.png','D','','','D','','',''),
 (148,'Gustavo Henrique Rocha','087.692.431-31','diego68@example.org','$2y$12$rveeygXFH8S83gNC7lOEH.JZhCHPS6iIbCoZyD803HdUopaO3oS6K','2024-07-31 13:54:31','2024-07-31 13:54:31','U','fotouser.png','D','','','D','','',''),
 (149,'Dra. Alice Castro','710.324.958-04','unovais@example.org','$2y$12$2BreO/bGAA/T6kAN5h2qDuwhL4Xt5JOjrQFMFJmYG.wpcCztykglO','2024-07-31 13:54:40','2024-07-31 13:54:41','U','fotouser.png','D','','','D','','',''),
 (150,'Isaac Sousa','852.631.947-73','renanda-rocha@example.org','$2y$12$h02omBGRKIxbAgBYjtN9cOvhiniXv8EPBRGSN0zQxy7Qi3cL5zCJG','2024-07-31 13:54:50','2024-07-31 13:54:50','U','fotouser.png','D','','','D','','',''),
 (151,'Yasmin Barbosa','026.198.354-70','manuella47@example.net','$2y$12$tXR3r87Xq.EaNlOkZ7Nk8eyIJWJM/nkhE4zAIjOIGZ/xnFt9ZFTzm','2024-07-31 13:55:00','2024-07-31 13:55:00','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (152,'Olivia da Rosa','349.756.180-01','azevedosarah@example.net','$2y$12$KJaRB4F5vQDGZ2s5BsoVF.xQLz8Z81oBJDbRcPSUI4D66b9r9tQau','2024-07-31 13:55:09','2024-07-31 13:55:10','U','fotouser.png','D','','','D','','',''),
 (153,'Nicole Correia','316.907.845-39','maria-juliafernandes@example.org','$2y$12$0N4rqrFxG06GIvvDva9UUevUhSa5CImqHUbHyFDR/ubL8PDc/tAti','2024-07-31 13:55:19','2024-07-31 13:55:19','U','fotouser.png','D','','','D','','',''),
 (154,'Carolina da Cunha','675.914.320-52','catarinapinto@example.net','$2y$12$ilgLr5MqKlvv90BB.Ma1se8oYR41mwpZ6H4dR8TpUYMBE/krjg8FG','2024-07-31 13:55:29','2024-07-31 13:55:29','U','fotouser.png','D','','','D','','',''),
 (155,'Sr. Levi da Paz','102.745.863-71','leaovitor-hugo@example.org','$2y$12$9VxyLfxci1C3vf9FUZeJXOoTmqrQ2yKKL477a8y6IriQc7v3fhQ02','2024-07-31 13:55:38','2024-07-31 13:55:39','U','fotouser.png','D','','','D','','',''),
 (156,'Ana Beatriz Teixeira','450.792.816-85','nascimentomanuela@example.org','$2y$12$5WvEf3/YOBwJ8zKGZPNqCeGcWjgk2TXztwnXrj/QVJ.4tLRErRrcO','2024-07-31 13:55:48','2024-07-31 13:55:48','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (157,'Lara Pacheco','914.328.507-41','theo31@example.org','$2y$12$v72NDFwn05V0yrc6IqMkQeVywB5c4y4SUvLInBt8JqUpfbWaAPRie','2024-07-31 13:55:58','2024-07-31 13:55:58','U','fotouser.png','D','','','D','','',''),
 (158,'Helosa Barbosa','763.251.489-91','esthervieira@example.com','$2y$12$r0odSyohWaYUB6UYh5ijEOpLpkATEnGIdIXxQ51Y1IgQ7lTJxVGJa','2024-07-31 13:56:07','2024-07-31 13:56:08','U','fotouser.png','D','','','D','','',''),
 (159,'Jos Pedro Vargas','281.973.405-79','jesusisaque@example.com','$2y$12$Z2DDuq2HhDZTP30wVGIfu.Arsda040l/mNzU8uNa.U/nAga6rlIhu','2024-07-31 13:56:17','2024-07-31 13:56:17','U','fotouser.png','D','','','D','','',''),
 (160,'Vitor Hugo da Paz','529.681.730-30','gomesmaria-helena@example.net','$2y$12$X7P7BmHRpkJ8BkqkyGb49enz4HH8ZzXuv.nTpZK1zbYwE.goy8G1q','2024-07-31 13:56:27','2024-07-31 13:56:27','U','fotouser.png','D','','','D','','',''),
 (161,'Luan Teixeira','160.584.239-70','gael-henrique44@example.net','$2y$12$.1JcAgXfWCjBWwd7Sn2dP.W/MhjFFh9TNlhdmBXII2YfYoetJ/2ai','2024-07-31 13:56:36','2024-07-31 13:56:37','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (162,'Antonella da Cunha','823.716.549-73','larissa11@example.net','$2y$12$F5hMcnwZ16DRCOHbWqCcYu91VYaVPPI9CjGXNjWXAHaEe3IoDIwuq','2024-07-31 13:56:46','2024-07-31 13:56:46','U','fotouser.png','D','','','D','','',''),
 (163,'Valentina Santos','431.925.076-16','rezendegael-henrique@example.net','$2y$12$SDtLA/6JtpNQDwONTSz2SuMrufSWdxv2zGm6QeqVpl7hIO/TULxO2','2024-07-31 13:56:56','2024-07-31 13:56:56','U','fotouser.png','D','','','D','','',''),
 (164,'Maria Liz Camargo','016.983.542-15','bcardoso@example.net','$2y$12$MZ7xOZHCFi9Fw0BNjznWU.XXsxggFRYeoZ58.7J2NCJOxho5hbkIK','2024-07-31 13:57:05','2024-07-31 13:57:06','U','fotouser.png','D','','','D','','',''),
 (165,'Emanuelly Camargo','961.857.032-03','levi45@example.org','$2y$12$UYpAoscHXR4xwTBowQ2Dsu3QANG4Lr80PUyzMpXHAJcHJhCHgVkQi','2024-07-31 13:57:15','2024-07-31 13:57:15','U','fotouser.png','D','','','D','','',''),
 (166,'Calebe Garcia','971.435.602-43','dpereira@example.com','$2y$12$cLYeA6WwsUANDjdchYDE9..gvsiwQkUeyli8xN0/85feFydvRfmV2','2024-07-31 13:57:25','2024-07-31 13:57:25','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (167,'Maria Eduarda Macedo','056.487.329-29','danilo52@example.com','$2y$12$Jj5ZztcsaDNMThAqpeZ5bOvRiuVD.xO.4axjYKBREvdL2xH60agK.','2024-07-31 13:57:34','2024-07-31 13:57:35','U','fotouser.png','D','','','D','','',''),
 (168,'Sr. Dante Melo','862.105.479-58','castromariah@example.com','$2y$12$q.559wkHHzhsfV/xxPqmVecT570MeAZl/QsONTJFKzmQAMPLN3gIq','2024-07-31 13:57:44','2024-07-31 13:57:44','U','fotouser.png','D','','','D','','',''),
 (169,'Maria Julia da Mota','784.352.610-26','ester64@example.net','$2y$12$Kz0EmlIOcjBQo2d5DWeFqulYAkuX6aN3NsJeOEjXjLcBvPu2WyJJq','2024-07-31 13:57:54','2024-07-31 13:57:54','U','fotouser.png','D','','','D','','',''),
 (170,'Ana Vitria Brito','271.654.830-71','campospedro-miguel@example.net','$2y$12$yVzgdlmMKKReofbcIPVFDuzH81nZu.Bkx6m4clIp19wIKYjdVsV6e','2024-07-31 13:58:04','2024-07-31 13:58:04','U','fotouser.png','D','','','D','','',''),
 (171,'Sra. Allana Nunes','731.205.869-86','yrezende@example.com','$2y$12$EVhYl/AE1OAcBH/zvETx4.sfb/FxQEazWne7o4Sl2lU/uNYd3yW5O','2024-07-31 13:58:13','2024-07-31 13:58:13','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (172,'Sr. Pietro Dias','920.486.371-40','gael05@example.com','$2y$12$RyBdrLv/JdE.9ls4hiQlPuBN6XLZCEMDVBZqTn3Rj4U45v8bHbB4C','2024-07-31 13:58:23','2024-07-31 13:58:23','U','fotouser.png','D','','','D','','',''),
 (173,'Pedro Novaes','198.650.724-67','henrydias@example.net','$2y$12$Ay6NiSvD5JLv3.d95igrsud.TdwiEyDuXz4/s2UsHGtnRincXhGFW','2024-07-31 13:58:33','2024-07-31 13:58:33','U','fotouser.png','D','','','D','','',''),
 (174,'Dr. Jos Pedro Vargas','370.681.529-02','marquesmaria-isis@example.org','$2y$12$q6oltbc8VdANVq9UIjADTeOzVMA6xT1xVkmfxQVzWZtGnT3eVB3xy','2024-07-31 13:58:42','2024-07-31 13:58:43','U','fotouser.png','D','','','D','','',''),
 (175,'Luigi Dias','197.643.058-57','bryanduarte@example.com','$2y$12$1.9qwh1HnrNHJy1saC2kO.t8FGfu7Tu6HB.8Xp5O7YqNo22Iwo2R2','2024-07-31 13:58:52','2024-07-31 13:58:52','U','fotouser.png','D','','','D','','',''),
 (176,'Cecilia Gomes','612.359.804-05','da-luzcaroline@example.org','$2y$12$DGQc5hQMKL3ny/cUr33UoeDqUE4S1RoZEYb6pjo/0AwPuSnRkWXXG','2024-07-31 13:59:02','2024-07-31 13:59:02','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (177,'Anna Liz Souza','269.751.034-61','barbosavitor-hugo@example.com','$2y$12$xjywrzRipJ2R5Hn4irqaA.bs7g.0kokUCiEn4sTys6tBxVYqdwZh2','2024-07-31 13:59:11','2024-07-31 13:59:12','U','fotouser.png','D','','','D','','',''),
 (178,'Maria Mendona','503.987.421-97','henriquemendes@example.net','$2y$12$c4F8M7DCEXSjPV9KBYWm8.JVvy./jWYHTUruQA3Z//UAEKOjhs5Yu','2024-07-31 13:59:21','2024-07-31 13:59:21','U','fotouser.png','D','','','D','','',''),
 (179,'Eduardo Borges','871.065.439-93','moreiramarina@example.org','$2y$12$cN1B5nS3diSzcyfIiwTK7uAv5cqH08PjCfKhNfebXUAtrUBkERy4W','2024-07-31 13:59:31','2024-07-31 13:59:31','U','fotouser.png','D','','','D','','',''),
 (180,'Ravy da Cruz','857.069.134-39','earagao@example.net','$2y$12$HXSbbLWMBZqKFOyp8mlcpeFu6PpOBRxA53odFlMwJk9c4ea7PoH5a','2024-07-31 13:59:40','2024-07-31 13:59:41','U','fotouser.png','D','','','D','','',''),
 (181,'Felipe Silveira','019.764.382-50','da-rocharaul@example.net','$2y$12$zXtd7RcqwP5/6VajSBxUbeEHekeKOBYuh08k/LD3Ef/H7qt0b2Hqe','2024-07-31 13:59:50','2024-07-31 13:59:50','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (182,'Olvia Arajo','517.039.862-02','mariana87@example.org','$2y$12$rw/R3LEDXz6CXk7VeWDcMOIZDAf3rHDZJQAi7ipGw0PWL5MUSt.MC','2024-07-31 14:00:00','2024-07-31 14:00:00','U','fotouser.png','D','','','D','','',''),
 (183,'Bianca Oliveira','130.968.572-02','cassianonicolas@example.org','$2y$12$vaw0uL/59fZ29x6FRFVI9u9hJPkkDc7EoHZtK9qPOavUx2KBZqlUW','2024-07-31 14:00:09','2024-07-31 14:00:10','U','fotouser.png','D','','','D','','',''),
 (184,'Dr. Kevin Teixeira','271.906.854-30','rramos@example.org','$2y$12$t8/XW9smbiFdWo6Q7AA78eUrbwbPKDJLW5cp/K67ZDI3yZHgQTbXy','2024-07-31 14:00:19','2024-07-31 14:00:19','U','fotouser.png','D','','','D','','',''),
 (185,'Sarah Pinto','081.493.576-10','cavalcantimaria-isis@example.com','$2y$12$UrISJKU6UI5tr8bsPaffp.24sjJhTqMXxTpdqA7ZIWkwJSFoRtlBi','2024-07-31 14:00:29','2024-07-31 14:00:29','U','fotouser.png','D','','','D','','',''),
 (186,'Davi Lucca Moura','468.239.751-64','eduardomachado@example.org','$2y$12$sZlZWOqL61Zz63bNMLxfzOf9u1cGlaC5AN8k7hqoYkuutHLN3YT3y','2024-07-31 14:00:38','2024-07-31 14:00:39','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (187,'Sara Vieira','147.503.968-93','maria-lauracavalcante@example.com','$2y$12$grVwyWJz7UzPyZaGsllY.ufo0jljh3Qoj3sfSQS2qhGMx0h9rEiaW','2024-07-31 14:00:48','2024-07-31 14:00:48','U','fotouser.png','D','','','D','','',''),
 (188,'Emanuel Brito','064.125.738-44','francisco90@example.org','$2y$12$UtH8AP0tL.8m7fqW3UTxb.Uh7fXCS8BwHhd6AOAKP2hUZZ3zasqbi','2024-07-31 14:00:58','2024-07-31 14:00:58','U','fotouser.png','D','','','D','','',''),
 (189,'Catarina Arago','398.725.416-55','joaoteixeira@example.com','$2y$12$hYC1ZoiRzQQzTxlMIGK1/eF/RFeKSTp0FWR912piqTPN91BueS1Ta','2024-07-31 14:01:07','2024-07-31 14:01:08','U','fotouser.png','D','','','D','','',''),
 (190,'Matteo Mendona','496.120.783-78','aylla52@example.com','$2y$12$S8Kb.Q1lpB86pPfVdvi1pOsuVHXn7XGXIXjSyEIfJQZO9LbZ/AAWC','2024-07-31 14:01:17','2024-07-31 14:01:17','U','fotouser.png','D','','','D','','',''),
 (191,'Alana da Costa','801.296.473-22','britoluna@example.org','$2y$12$gRVwqnUOj.hPmIHdv50GiuvCHQrENaqBWXDSy.EWClPXzRssy/iL6','2024-07-31 14:01:27','2024-07-31 14:01:27','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (192,'Gael Henrique Cirino','324.609.817-40','framos@example.com','$2y$12$jsDANfTeYSFlG3pNzDNtd.gXR2UOiODIS8UJs2bYHWY3NrEo76T1O','2024-07-31 14:01:36','2024-07-31 14:01:37','U','fotouser.png','D','','','D','','',''),
 (193,'Allana da Costa','019.634.857-93','isabel98@example.com','$2y$12$7V49IA0budjRqqFkB5agXO6lhz18Juund9Ir1FqVnb5SfjjuK9hii','2024-07-31 14:01:46','2024-07-31 14:01:46','U','fotouser.png','D','','','D','','',''),
 (194,'Josu Abreu','730.186.594-57','marcela97@example.net','$2y$12$14tYew1WBaLk3xsrAmFDcuLNjTKTdxgbANRhMyYQuQogx7elRDVR2','2024-07-31 14:01:56','2024-07-31 14:01:56','U','fotouser.png','D','','','D','','',''),
 (195,'Stella Correia','816.720.594-02','novaisesther@example.com','$2y$12$.M21nYjJXUSJu//1Q6TuGejuuMMqgcxg86zYxpzfFh530umsbF.Wa','2024-07-31 14:02:05','2024-07-31 14:02:06','U','fotouser.png','D','','','D','','',''),
 (196,'Mait Castro','468.123.709-40','marcos-vinicius02@example.com','$2y$12$F1zccqekmgj3jItOyt7KeuABE2SPiu7vMjSoWugMn4waq47so6veS','2024-07-31 14:02:15','2024-07-31 14:02:15','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (197,'Dra. Brbara Cmara','953.406.871-39','arthurda-cunha@example.org','$2y$12$ZvAp7RfCG27a1LDQpGDIeuaGXjjoiMeZ0dU2n0HxReJC8cxfp2L7q','2024-07-31 14:02:25','2024-07-31 14:02:25','U','fotouser.png','D','','','D','','',''),
 (198,'Sophie Leo','582.139.470-88','naragao@example.com','$2y$12$ZESv9YYbpYbcs9qgF4/loeG73mSKlvg/q7vadpOCdn8XCM4XR//tO','2024-07-31 14:02:34','2024-07-31 14:02:35','U','fotouser.png','D','','','D','','',''),
 (199,'Davi Luiz Nogueira','905.813.674-48','aparecidajoao-guilherme@example.com','$2y$12$R5WRIr4.10Z13XT7jrv8DO8ewOH7dlTairnNsminhUXKPrpeLcMUC','2024-07-31 14:02:44','2024-07-31 14:02:44','U','fotouser.png','D','','','D','','',''),
 (200,'Marcela Andrade','273.160.984-22','maria-eduardagoncalves@example.net','$2y$12$RBGqbTr13l4brus04lm55umlZ/2uNYsJWE2q20hrD9BdQwLLg4TWK','2024-07-31 14:02:54','2024-07-31 14:02:54','U','fotouser.png','D','','','D','','',''),
 (201,'Gabriel Fogaa','384.261.059-98','ian12@example.org','$2y$12$vw4GvvWYGkaG2xkLmX3XKucYheFvbizk6/crFmVUOvc9v3S5Gi4XO','2024-07-31 14:03:03','2024-07-31 14:03:04','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (202,'Otto Alves','274.863.059-92','sophiada-conceicao@example.net','$2y$12$KjVW15RuUCVmuvB2U4rL8efHllpfn.QnP9DxuowY1Wr5ItjBuAn6m','2024-07-31 14:03:13','2024-07-31 14:03:13','U','fotouser.png','D','','','D','','',''),
 (203,'Luna Costela','714.368.095-84','cirinogabriel@example.com','$2y$12$dOVzhAjJIrtAth1acRSQwOOZSG1H1Ha7T8Pi6JaW/d99Af5Vb0t9G','2024-07-31 14:03:23','2024-07-31 14:03:23','U','fotouser.png','D','','','D','','',''),
 (204,'Davi Miguel Arago','026.379.851-86','fernanda02@example.com','$2y$12$2lnwZN4KuSTBXTJSrERWoeCqrEGwLSzY8oD46joTsDAIKbCXeh2Sm','2024-07-31 14:03:32','2024-07-31 14:03:33','U','fotouser.png','D','','','D','','',''),
 (205,'Gabriela Duarte','752.418.693-28','almeidadavi-luiz@example.org','$2y$12$U/mqo7Vg3R8bb2xoJQkNQeRY3.3EpQPtj5ZzbPCQLXl5TQ2w24M1m','2024-07-31 14:03:42','2024-07-31 14:03:42','U','fotouser.png','D','','','D','','',''),
 (206,'Cau Novaes','912.487.063-31','santosheitor@example.net','$2y$12$9aPNCVUFGHaUCFJVszSkdeYL67kcMu5HUQJVgiEpH9lSSrOOIvoba','2024-07-31 14:03:52','2024-07-31 14:03:52','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (207,'Luiz Gustavo Campos','897.216.540-94','tfreitas@example.com','$2y$12$B/AV5c6gjYKY1SgykV7RFuqGm06ULtWBnntMCcaNi3yt2CwHNTUJm','2024-07-31 14:04:01','2024-07-31 14:04:02','U','fotouser.png','D','','','D','','',''),
 (208,'Joo Miguel Sampaio','386.271.495-00','maria-sophia33@example.org','$2y$12$vFGXRcGZrdz4IsyGxpQaBOtLlVvXheCknN2w7TsdRWKzmcTX6//pa','2024-07-31 14:04:11','2024-07-31 14:04:11','U','fotouser.png','D','','','D','','',''),
 (209,'Breno Borges','491.503.762-25','arthur-gabriel36@example.net','$2y$12$hG0KfWqNvHbNRP9BfbCT8usQfMJ68COOn4VlKkWKc/5ZmwTMhDele','2024-07-31 14:04:21','2024-07-31 14:04:21','U','fotouser.png','D','','','D','','',''),
 (210,'Jos Miguel Almeida','475.903.612-16','das-nevescarolina@example.com','$2y$12$trC.boge9CnUTk.O6ErSW.hji6PdsKZSRqSQn0A9uXBBji.k9ST76','2024-07-31 14:04:30','2024-07-31 14:04:31','U','fotouser.png','D','','','D','','',''),
 (211,'Marcelo Sousa','871.025.349-14','dcostela@example.net','$2y$12$O7c.4KDBw9uxw/VycBDmuuweLdxx4q5DuNuJemvc1ByZIgPo0XP82','2024-07-31 14:04:40','2024-07-31 14:04:40','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (212,'Luan Costela','384.567.902-65','almeidamaria-cecilia@example.net','$2y$12$Ojtc6i6Nede2wmjUWP4GmugG/BtumFjnBVZ.Kygc3Kwkhl91p/PQe','2024-07-31 14:04:50','2024-07-31 14:04:50','U','fotouser.png','D','','','D','','',''),
 (213,'Isabel Fogaa','832.601.947-03','souzaalana@example.org','$2y$12$6ppdoUbRG5oNJNyQQKw9PuaymCglMsn4YpD5ni/LXzIcisyCQzRy.','2024-07-31 14:04:59','2024-07-31 14:05:00','U','fotouser.png','D','','','D','','',''),
 (214,'Sr. Rael Siqueira','126.348.597-91','joao-miguellopes@example.org','$2y$12$CV.0GGfckC.x8dYShedi..TY9Yjfc8.TBxY7jpx.kZODEDPUD.xFS','2024-07-31 14:05:09','2024-07-31 14:05:09','U','fotouser.png','D','','','D','','',''),
 (215,'Otvio Moura','086.231.957-95','heloisa49@example.com','$2y$12$yMYCisEk8oLsrlTo0JlU7.knXXwrPVRXMlPSUSHv1BbbFAV/2quhC','2024-07-31 14:05:19','2024-07-31 14:05:19','U','fotouser.png','D','','','D','','',''),
 (216,'Pedro Henrique Andrade','658.079.421-67','bernardomartins@example.org','$2y$12$q5.YlIbwd4YnH7JArYzr0.HXIY3bInKVStQb7OBKiIAIh2C1qU3DG','2024-07-31 14:05:28','2024-07-31 14:05:29','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (217,'Renan Ribeiro','325.460.189-06','luanasales@example.net','$2y$12$DimfpzwXK8//a2ts3wO84.SpEiIVycNyeOoVtCKfVK7WGfhzm8/yy','2024-07-31 14:05:38','2024-07-31 14:05:38','U','fotouser.png','D','','','D','','',''),
 (218,'Jade Almeida','620.493.851-70','ucorreia@example.net','$2y$12$qID4I0WuWxJiyS7916iEq.zggBHKZ/9kl2srrDrRgl9LW7JrhmnFm','2024-07-31 14:05:48','2024-07-31 14:05:48','U','fotouser.png','D','','','D','','',''),
 (219,'Felipe Cmara','907.562.438-74','ayla39@example.net','$2y$12$PUc4KCXrIahlv0GM7QYgU..9WqED/N8Wtpn4dOleTQNUCb/LY.lay','2024-07-31 14:05:57','2024-07-31 14:05:58','U','fotouser.png','D','','','D','','',''),
 (220,'Isaac Ramos','528.614.370-90','mramos@example.com','$2y$12$CWTFj9V6T8k1PTv8UnrLVuKSh/9gbNhSo137/rPL96qQ7aCWsnsda','2024-07-31 14:06:07','2024-07-31 14:06:07','U','fotouser.png','D','','','D','','',''),
 (221,'Dr. Juan Azevedo','405.786.931-00','lsousa@example.com','$2y$12$AwpryY2BSt6bs.f9.lUIsOCi.yHEpgD.iAcP5ezkocn5L26olU/be','2024-07-31 14:06:17','2024-07-31 14:06:17','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (222,'Dra. Esther da Cunha','956.431.827-00','ialbuquerque@example.net','$2y$12$pG8XpStW7uJOMpJquWRcZ.pWay3qmfgYfKcQ/X62neLDJEo76QrB2','2024-07-31 14:06:26','2024-07-31 14:06:27','U','fotouser.png','D','','','D','','',''),
 (223,'Lorena Almeida','048.169.327-04','dsantos@example.com','$2y$12$JFQcyb72isQLRoir30pbp.MhltqK9MTGcY3pPAg2D.34LkKoNrny.','2024-07-31 14:06:36','2024-07-31 14:06:36','U','fotouser.png','D','','','D','','',''),
 (224,'Luan Sales','260.713.859-03','felipemonteiro@example.com','$2y$12$WIx9X2z8UETyRE21EDSJmeS5Vv9SUarkcMtX/Yf8Pf.MVxXYFyaku','2024-07-31 14:06:46','2024-07-31 14:06:46','U','fotouser.png','D','','','D','','',''),
 (225,'Helena Sales','326.490.187-04','breno06@example.net','$2y$12$flg39skwDo8Fx6qGf2YPEu7LM0lpOMR.x6WbvzV1W.vrYSi3wrJiO','2024-07-31 14:06:55','2024-07-31 14:06:56','U','fotouser.png','D','','','D','','',''),
 (226,'Caio Dias','065.391.874-75','maria-aliceda-conceicao@example.com','$2y$12$t0Bh7eAiNJ0LQfIpz1vfdOjyQ0W9jVpt.Lia7ahs7EKC6Bnq31B8q','2024-07-31 14:07:05','2024-07-31 14:07:05','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (227,'Ana Liz da Rosa','167.043.298-03','nogueiramaya@example.net','$2y$12$LPwsEkZci6mowNqaQyud5OYoAjjMRCqkva7QjH3LxRXWxsg3EnsDu','2024-07-31 14:07:15','2024-07-31 14:07:15','U','fotouser.png','D','','','D','','',''),
 (228,'Maria Isis da Conceio','026.934.851-42','giovanna45@example.net','$2y$12$8Y3iluFEoCeHH8hLxTw1ZeW7rk2U8g0P1W4GkS77OIB4Blbq7yTCq','2024-07-31 14:07:24','2024-07-31 14:07:25','U','fotouser.png','D','','','D','','',''),
 (229,'Hellena Martins','946.850.123-05','aliciacastro@example.com','$2y$12$g0DbwTJXjwMcpPxReUv85.3m27pDIqEV2VTNmTFc3tBAzf4GVhklG','2024-07-31 14:07:34','2024-07-31 14:07:34','U','fotouser.png','D','','','D','','',''),
 (230,'Mariah da Mata','170.629.453-07','nicolecostela@example.net','$2y$12$EOqNBQYiCfzlrB16AStRFea0wjo22sWrv2IlGZaBaE00Uhf8mP69O','2024-07-31 14:07:44','2024-07-31 14:07:44','U','fotouser.png','D','','','D','','',''),
 (231,'Eduarda Moraes','056.792.831-40','da-rochaian@example.org','$2y$12$WAURIa3HdAS0dZGXsyVvouIRo2M6EkflKFiM18km9xoe/UJ4wAVUW','2024-07-31 14:07:53','2024-07-31 14:07:54','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (232,'Kamilly Vieira','473.052.681-35','raul91@example.net','$2y$12$kfxKVE2qYxzvU8Y1Qa5JW.bDtSv8FWVxoIeIoWI6nekCEHoJFuqaO','2024-07-31 14:08:03','2024-07-31 14:08:03','U','fotouser.png','D','','','D','','',''),
 (233,'Mariane Cmara','760.823.159-95','pereirarenan@example.net','$2y$12$SzW4.0ijpCf94EEwKM.O1.1397kZiOAPJ4A22hFZl4ak66EAN8rk6','2024-07-31 14:08:13','2024-07-31 14:08:13','U','fotouser.png','D','','','D','','',''),
 (234,'Luiz Fernando Borges','725.391.864-91','dmoreira@example.org','$2y$12$fPjdNTPiOov8hFVO0ui7ROBVjZQBGb5vczykwuH6AN/ujfosPfomK','2024-07-31 14:08:22','2024-07-31 14:08:23','U','fotouser.png','D','','','D','','',''),
 (235,'Sra. Alana Rios','092.138.567-68','cardosoanna-liz@example.com','$2y$12$v8Vg5LWtATufyZK3ggmpWeUpShamJiZtGaC0TrADIPOWaFsn5Muz2','2024-07-31 14:08:32','2024-07-31 14:08:32','U','fotouser.png','D','','','D','','',''),
 (236,'Sra. Valentina Farias','208.673.491-31','nsa@example.org','$2y$12$Tjss5Hy3OmaDCWBEeN8dceCMDiqUMKaQkPPkSyq2ShoDlzGr2Fjs.','2024-07-31 14:08:42','2024-07-31 14:08:42','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (237,'Levi Rocha','120.357.968-30','augusto23@example.org','$2y$12$wfKOJP9/EWfdnUVCkpMav.3FcUdHnsFfNUSaV7j5ksPJ/p0g9UShW','2024-07-31 14:08:52','2024-07-31 14:08:52','U','fotouser.png','D','','','D','','',''),
 (238,'Esther da Cunha','972.360.154-07','heloisacassiano@example.com','$2y$12$PrL7k4Tna5q1Fukda7xSzO326wcZ7xVYNxnz1oocWVBE9CFegXpx.','2024-07-31 14:09:01','2024-07-31 14:09:01','U','fotouser.png','D','','','D','','',''),
 (239,'Srta. Ana Laura Casa Grande','739.861.042-40','salesfernando@example.com','$2y$12$qhRjB3Ng/z9SFwouEC3cdeeVuWG3bp5WRzYKXLmA4ecquu2X4fmIK','2024-07-31 14:09:11','2024-07-31 14:09:11','U','fotouser.png','D','','','D','','',''),
 (240,'Cau Barros','123.645.098-15','jesusyasmin@example.com','$2y$12$XbqasAnySrGFzyyQOkgi3O5JS6JB/XP.TDkx2Y5RS3yVinTDZ4l2m','2024-07-31 14:09:21','2024-07-31 14:09:21','U','fotouser.png','D','','','D','','',''),
 (241,'Arthur Miguel Vieira','352.491.670-80','ana-juliada-rosa@example.com','$2y$12$rNubPoK/CPYDKknHswk70uMj188AIVPJoVfo2yMhTH26e8ZjehJjK','2024-07-31 14:09:30','2024-07-31 14:09:30','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (242,'Juliana Jesus','836.592.147-28','ncirino@example.org','$2y$12$rzJoLA4p88bnUaQQ52Kq1eKpapqXA0fFppaQWGNgvLKBkwAeP.uOa','2024-07-31 14:09:40','2024-07-31 14:09:40','U','fotouser.png','D','','','D','','',''),
 (243,'Maria Laura Leo','861.023.549-15','wmonteiro@example.org','$2y$12$A46aZbs82nL0D2gczUZlle2lEpFkgY6xQZTLVy5z3AvabyeTwuyBO','2024-07-31 14:09:50','2024-07-31 14:09:50','U','fotouser.png','D','','','D','','',''),
 (244,'Fernando das Neves','128.403.796-78','duarterafaela@example.net','$2y$12$SDHsrP1xNQkbFt.TdFkOHu/lF3fWs2K4N2jnpC.zRiveTXiUSgtVW','2024-07-31 14:09:59','2024-07-31 14:10:00','U','fotouser.png','D','','','D','','',''),
 (245,'Matteo Jesus','430.721.896-50','yagolopes@example.com','$2y$12$sKvSclg8QwmZpNJFgBVME.hglA2mVOzWOetTdu91cZsaleL/GkCdS','2024-07-31 14:10:09','2024-07-31 14:10:09','U','fotouser.png','D','','','D','','',''),
 (246,'Larissa Fernandes','925.471.683-91','beniciomelo@example.org','$2y$12$0mK7ipnHFjLAZfPd7UdyQuNtC0Vz4rwvwuXoXZztUsW7CAmsKsqvW','2024-07-31 14:10:19','2024-07-31 14:10:19','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (247,'Dra. Vitria Viana','467.502.839-00','ebarbosa@example.net','$2y$12$PUtVKywrxvcrNiUqk7yVAu.bVfUHmLd4dzQOrjXyia4C1c0NJcDxW','2024-07-31 14:10:28','2024-07-31 14:10:29','U','fotouser.png','D','','','D','','',''),
 (248,'Maria Luiza Viana','718.352.406-07','gabriela87@example.com','$2y$12$6m091mARhXJKanuUU/.nket7e60yK8MEsU9cRP84DQXmUvZrxh97K','2024-07-31 14:10:38','2024-07-31 14:10:38','U','fotouser.png','D','','','D','','',''),
 (249,'Sr. Luan Gonalves','095.367.412-61','brayanramos@example.net','$2y$12$18dzBJPu5lFyzhovWNPGx.scb/JV.MwsRJndyERmzjsRxzVFLAyga','2024-07-31 14:10:48','2024-07-31 14:10:48','U','fotouser.png','D','','','D','','',''),
 (250,'Jos Pedro Novais','349.257.681-82','qfogaca@example.com','$2y$12$OHK5hcUqfj.0p6D253ySNO1V3RjRv4iXOZzGPC8zPYtMRM3sWSVga','2024-07-31 14:10:57','2024-07-31 14:10:58','U','fotouser.png','D','','','D','','',''),
 (251,'Otto Vieira','439.278.051-14','luiz-gustavo70@example.org','$2y$12$diM2ELA2JdeaF2B50j9U2.NQ0IZ6FcoS.21fcvFdmtMD3BEJ7MBCC','2024-07-31 14:11:07','2024-07-31 14:11:07','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (252,'Dr. Anthony da Mata','042.186.537-71','noah08@example.com','$2y$12$rNssnhJCOYOPHMH1ILqueu4ymJ2W.rogJylVbazJpec7DKA.gGWPi','2024-07-31 14:11:17','2024-07-31 14:11:17','U','fotouser.png','D','','','D','','',''),
 (253,'Olvia Alves','147.902.538-05','sda-paz@example.com','$2y$12$EjSSf2pRZOkgqss4pxlB9OHNvPMK4bJ/le6trJNO7ujhZ5xKdRzH6','2024-07-31 14:11:26','2024-07-31 14:11:27','U','fotouser.png','D','','','D','','',''),
 (254,'Vitor Gabriel Rocha','350.978.624-65','tsilva@example.net','$2y$12$R9mSEdUtYeaq6WKDCCXXWugni.AA/W892rxoBTBsQuGMI5phyAlme','2024-07-31 14:11:36','2024-07-31 14:11:36','U','fotouser.png','D','','','D','','',''),
 (255,'Ana Vitria Pinto','738.019.526-30','maria-helenaferreira@example.com','$2y$12$Vao3PUTDtdNYvVrn.gizz.EDnYFwQFQbOYZNCvZgsEf/JPBw9N0MC','2024-07-31 14:11:46','2024-07-31 14:11:46','U','fotouser.png','D','','','D','','',''),
 (256,'Srta. Ana Beatriz Souza','542.713.089-60','maria-laurasouza@example.org','$2y$12$sfx/Zqiza0hx/MvLYwbySOiE87Vb3MdDcHmk6/C46.w0PG9bL3Z6u','2024-07-31 14:11:55','2024-07-31 14:11:56','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (257,'Srta. Clarice Costa','436.851.970-10','oazevedo@example.org','$2y$12$lsSBUVydElvqu0zlZCsdPeqn4F.wtiwlaS7JRjyu6fWx0NuZ3b4dO','2024-07-31 14:12:05','2024-07-31 14:12:05','U','fotouser.png','D','','','D','','',''),
 (258,'Dra. Raquel Fogaa','731.058.962-95','hlopes@example.net','$2y$12$GiJDyJxv8vnTVWmr/kB1O.uTkX/Fh/5/VXGNMDqGHHdchpkvUvFjO','2024-07-31 14:12:15','2024-07-31 14:12:15','U','fotouser.png','D','','','D','','',''),
 (259,'Lavnia Pastor','978.025.461-76','rmoreira@example.com','$2y$12$73d3WdlJsOCI0il6pHmie.L6hDvdQuL1SemM4LnrwmFJ/aIs79F0.','2024-07-31 14:12:24','2024-07-31 14:12:25','U','fotouser.png','D','','','D','','',''),
 (260,'Maya Melo','182.760.543-07','ravi-lucca98@example.org','$2y$12$QOKqgMxtS8zILu89g0HBRevhVY.gguTRjtjdXyjXbG2KKjU2ZerU2','2024-07-31 14:12:34','2024-07-31 14:12:34','U','fotouser.png','D','','','D','','',''),
 (261,'Dr. Cau Marques','905.273.186-12','davi-luiznascimento@example.org','$2y$12$Y3Xjzc4qf3mXYRimbzk//eM/CZF7BujWqqcNHJ0I.tZJX2hb.Ls/K','2024-07-31 14:12:44','2024-07-31 14:12:44','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (262,'Breno Santos','416.578.230-08','grios@example.net','$2y$12$ltOAW2dl8XfP.KTceTdfge3ymm.WskCbfpZoLCwDD/.Mdo7vP1mbe','2024-07-31 14:12:53','2024-07-31 14:12:54','U','fotouser.png','D','','','D','','',''),
 (263,'Bryan Cavalcanti','457.306.189-48','ana-clara09@example.org','$2y$12$nkRLyXvn2V06hgfMTdaI.OXfRPFRfS.do5g2pa0/ZUGXpyZHjx1AC','2024-07-31 14:13:03','2024-07-31 14:13:03','U','fotouser.png','D','','','D','','',''),
 (264,'Dr. Danilo da Rosa','137.254.906-43','joaquimborges@example.com','$2y$12$YwMf4GerbHCUd9ngRwmgIe./DVQp2T0MaFucU/DA74439DRHwVDUm','2024-07-31 14:13:13','2024-07-31 14:13:13','U','fotouser.png','D','','','D','','',''),
 (265,'Antonella Pimenta','275.049.681-02','milena07@example.org','$2y$12$NmYOr6INS6NOzTTBToWtXulSOfvy03nobPOG3ol5pTSl0vZz3QIQ2','2024-07-31 14:13:22','2024-07-31 14:13:23','U','fotouser.png','D','','','D','','',''),
 (266,'Alcia Pacheco','827.094.315-05','leonardoazevedo@example.net','$2y$12$k6R4s9K55b4m0MhmWAYFfudsmOkIt.TXRTxZJwVQQKYbTgzOyNOiO','2024-07-31 14:13:32','2024-07-31 14:13:32','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (267,'Alexia da Cruz','042.875.936-00','alveskevin@example.com','$2y$12$TE7Jy6uWzGPjXKvp/1/uYug2UIkPdpuwuTWe2nvU2kdswfSEjUSIe','2024-07-31 14:13:42','2024-07-31 14:13:42','U','fotouser.png','D','','','D','','',''),
 (268,'Elisa da Conceio','150.783.429-23','jose-pedro30@example.org','$2y$12$8E/v3z9Kn9mXQW444W8oS.GPK1BEBgDGiVH7H5bX5V5njcm9V9kVG','2024-07-31 14:13:51','2024-07-31 14:13:52','U','fotouser.png','D','','','D','','',''),
 (269,'Dr. Alexandre Guerra','453.267.018-71','zteixeira@example.org','$2y$12$wPuZQMKR2c5qY1GxeQdIf.dANOSosz2l24AcGxSBb0oJugpQUPyaG','2024-07-31 14:14:01','2024-07-31 14:14:01','U','fotouser.png','D','','','D','','',''),
 (270,'Sr. Thales Duarte','025.413.697-43','sabrinamarques@example.com','$2y$12$XBQb1du4HPWu4/PkhlefaO4CPDm8NTuOZ1rpZaLl/5p5t1i61EGGq','2024-07-31 14:14:11','2024-07-31 14:14:11','U','fotouser.png','D','','','D','','',''),
 (271,'Elo Moraes','401.925.687-01','jose-miguel84@example.net','$2y$12$HLxw2Alx3lJ1oZoNK9yP8eVdKLj.IyVZhqOFWXh.qag5PkrSFWwei','2024-07-31 14:14:20','2024-07-31 14:14:21','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (272,'Carlos Eduardo Albuquerque','912.065.873-77','novaissophie@example.org','$2y$12$tIWRV6RKkEeYjkFv82xHqOQKldpcRjrNxAL9Q387eFcmSJLnZtCA6','2024-07-31 14:14:30','2024-07-31 14:14:30','U','fotouser.png','D','','','D','','',''),
 (273,'Jos Camargo','526.174.893-37','lopesbernardo@example.org','$2y$12$yVoFH4nyF/rmjwzx0oJ5dOgso1sh9IgxjURFDYH86eFwMlQVnvI9e','2024-07-31 14:14:40','2024-07-31 14:14:40','U','fotouser.png','D','','','D','','',''),
 (274,'Yago Nogueira','327.864.091-87','mvieira@example.org','$2y$12$n51Q.3DhV/I9ITwi.Mt4gu2HQ8asiV/vQZ7OVf.twHyJr5sMqASMm','2024-07-31 14:14:49','2024-07-31 14:14:50','U','fotouser.png','D','','','D','','',''),
 (275,'Lara Mendona','745.801.936-01','ppires@example.org','$2y$12$eEBjc5jYmur6JrQZAES3Z.k3r3AeoqTDRPcZH6QjcPx5a/RKvP4E.','2024-07-31 14:14:59','2024-07-31 14:14:59','U','fotouser.png','D','','','D','','',''),
 (276,'Sophie Moraes','901.724.368-69','qnunes@example.com','$2y$12$GRt3IJvm6JIDinl0G16Kr.s9v/zvTjSenNL4J2cPLkZeJ1FRe45zG','2024-07-31 14:15:09','2024-07-31 14:15:09','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (277,'Juliana da Cruz','213.960.548-98','olivia14@example.org','$2y$12$87jqzBQf36kdB9fn.ArJI.LJMLfndt2DIAHbuo39AOkxpBUW5wKKO','2024-07-31 14:15:18','2024-07-31 14:15:19','U','fotouser.png','D','','','D','','',''),
 (278,'Luna Freitas','206.715.983-68','stella74@example.com','$2y$12$p57QnCvBVlTiqTgC22AfMun13sGFfeltU61gQPF27PsrKjBSB2IaK','2024-07-31 14:15:28','2024-07-31 14:15:28','U','fotouser.png','D','','','D','','',''),
 (279,'Letcia Aparecida','893.574.120-50','castrocecilia@example.com','$2y$12$g1ESJcBqDMyxUI8jo9/DOePkG7Blr8UZP0fRtVZJ.IxkPvbPRY4vO','2024-07-31 14:15:38','2024-07-31 14:15:38','U','fotouser.png','D','','','D','','',''),
 (280,'Sra. Ana Laura da Luz','640.235.817-71','igomes@example.org','$2y$12$LjboyuyZLc4lQNNG6kHzReD3mOZjGaAti8ZYSFPnBSAnnYCINtjbO','2024-07-31 14:15:47','2024-07-31 14:15:48','U','fotouser.png','D','','','D','','',''),
 (281,'Dr. Yago Cunha','065.271.493-52','isis80@example.com','$2y$12$.zE9T1B9NGTJTHt/fQfUCOBFPQ5ankJQFipWzNBh.HJB/ZHDWVUDe','2024-07-31 14:15:57','2024-07-31 14:15:57','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (282,'Mariane Aparecida','623.458.701-17','lcunha@example.org','$2y$12$5lp6glbAKveS/qYWtZTFWOpgDpjNFRjeURpSSU36AqrRO6O8ZLmiG','2024-07-31 14:16:07','2024-07-31 14:16:07','U','fotouser.png','D','','','D','','',''),
 (283,'Caroline Mendes','960.312.754-06','nicolascassiano@example.org','$2y$12$wXM/BWuC.qJTPjy9MDw8eudZvoQ7M4QJb25XsETgAjXo4NzipFS42','2024-07-31 14:16:17','2024-07-31 14:16:17','U','fotouser.png','D','','','D','','',''),
 (284,'Srta. Carolina Duarte','261.475.039-52','maria-aliceduarte@example.org','$2y$12$e3nZeF8A3NjjWcfjvdyUtOvOGaWgc/CSJJCCQMhxVN3OYf1fH9JnS','2024-07-31 14:16:26','2024-07-31 14:16:26','U','fotouser.png','D','','','D','','',''),
 (285,'Isis Santos','185.642.730-71','castrocatarina@example.com','$2y$12$sKAU8jiHLojPELbUVmiB/.8XpUiryaa8I0i8hyuwN.pMdQZmp.L9.','2024-07-31 14:16:46','2024-07-31 14:16:46','U','fotouser.png','D','','','D','','',''),
 (286,'Paulo Machado','471.352.096-99','eduarda55@example.com','$2y$12$j4lktzhQVqncnCvTdw837uzLhXeAWfXDrjwAnw4WfJaTwfuCpU8oC','2024-07-31 14:16:55','2024-07-31 14:16:55','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (287,'Lavnia Abreu','391.076.584-00','gael01@example.org','$2y$12$Kauv3uNxiQoVBvAM/y5wV.qPs3ldwzYHIlYrsR5ea0CrbaELyNF0m','2024-07-31 14:17:05','2024-07-31 14:17:05','U','fotouser.png','D','','','D','','',''),
 (288,'Olvia Moraes','621.938.504-70','theodoro10@example.net','$2y$12$H/8BepYakoEqB7asONU0a./DK5hKV7a1IqQHxn/ah3FJ/R5sJt4NO','2024-07-31 14:17:15','2024-07-31 14:17:15','U','fotouser.png','D','','','D','','',''),
 (289,'Sr. Luiz Gustavo Cirino','083.569.742-83','lsiqueira@example.net','$2y$12$OsB98F3OOR1scCor69dPbO/Ik3fSe1M/Jeid5A.vccAr1JFUz0H9m','2024-07-31 14:17:24','2024-07-31 14:17:25','U','fotouser.png','D','','','D','','',''),
 (290,'sis Vasconcelos','759.426.138-00','isadora87@example.com','$2y$12$M2WuRQNFm28JXYm604c9reiD/7fi1opxa8b5zmLoSAsrBfeK3YbDK','2024-07-31 14:17:34','2024-07-31 14:17:34','U','fotouser.png','D','','','D','','',''),
 (291,'Thales Porto','897.501.463-01','siqueirapedro-henrique@example.org','$2y$12$seUDOgJnN9Bi4t5jPOJGNeQweHstRFgC80GD/IDpt/08Ejd0Dz4gq','2024-07-31 14:17:44','2024-07-31 14:17:44','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (292,'Alexandre Moura','384.695.021-15','lpinto@example.org','$2y$12$PZJ31wm02aWDH6Y4Wyki2.Tf3IwHXbsT6pomq1k9z4cdl2SxVPc4O','2024-07-31 14:17:53','2024-07-31 14:17:54','U','fotouser.png','D','','','D','','',''),
 (293,'Dr. Heitor Viana','869.734.052-74','liammarques@example.net','$2y$12$xnFilt3E3tmuEN8xqeTbcO9dnJl5HPhcOVKpVgIwCbYpAdCo5kmva','2024-07-31 14:18:03','2024-07-31 14:18:03','U','fotouser.png','D','','','D','','',''),
 (294,'Mariane Sampaio','832.591.467-09','andre03@example.com','$2y$12$jMJ9kxPWs5sc2DympfHbyevAgmmetvwbumg7Y/HndKozMbc1ZqWqG','2024-07-31 14:18:13','2024-07-31 14:18:13','U','fotouser.png','D','','','D','','',''),
 (295,'Maria Isis Lima','513.069.428-70','kfreitas@example.org','$2y$12$9/i8.46onQiZW.ubQ7lV9eH2SD.bNjWomMj0HUhT8dBLqF7qrWCjm','2024-07-31 14:18:22','2024-07-31 14:18:23','U','fotouser.png','D','','','D','','',''),
 (296,'Mirella Andrade','619.208.734-22','ana-ceciliamontenegro@example.org','$2y$12$jKnyYn1CwQDMwIuaGL32IO6.RQ09BLYDYa1cX/7wZjOLHkeoxrc..','2024-07-31 14:18:32','2024-07-31 14:18:32','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (297,'Maria Flor Vieira','164.209.735-70','ayla25@example.com','$2y$12$.DF06uh1p/66IksHyooT1ukCcgQ0QZwhs95U0aLxA8VOtj3CQhtp6','2024-07-31 14:18:42','2024-07-31 14:18:42','U','fotouser.png','D','','','D','','',''),
 (298,'Theo Pinto','943.527.810-88','asilveira@example.net','$2y$12$aIagxOmePs9xIccQWHq0munUxYxd8yVKDQciTNu5wzlz6AB.vZ9/S','2024-07-31 14:18:51','2024-07-31 14:18:52','U','fotouser.png','D','','','D','','',''),
 (299,'Pedro Moura','549.372.086-83','nmendonca@example.org','$2y$12$e/nE0FUp6FtCSGZh774vm.ODdOp.mbe1t.bcbh/z/eQ7ARo7.PC3m','2024-07-31 14:19:01','2024-07-31 14:19:01','U','fotouser.png','D','','','D','','',''),
 (300,'Lara Rodrigues','129.586.374-09','rfonseca@example.org','$2y$12$9BWmIIcPzqf11uOtxd36XuTIYZie.hxUuNy/lfbNBwqmX2suOR7YO','2024-07-31 14:19:11','2024-07-31 14:19:11','U','fotouser.png','D','','','D','','',''),
 (301,'Joo Lucas Sampaio','354.721.890-04','luara96@example.net','$2y$12$gxp3OEMkgqM7expsHQrYiOFQ4.41Zw33RCuZdBR1FaDOUDtX3U/MK','2024-07-31 14:19:20','2024-07-31 14:19:21','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (302,'Joo Felipe Farias','857.342.106-17','gabriellyda-rocha@example.com','$2y$12$iUphIfxQz5c7nhR0QDJ.9e8j1oTRloAPfediqu5Nbs60rfGyfs/o2','2024-07-31 14:19:30','2024-07-31 14:19:30','U','fotouser.png','D','','','D','','',''),
 (303,'Gustavo Henrique Albuquerque','980.136.427-04','eloaleao@example.com','$2y$12$3ywxoBCBlxBbaY8xIv3FquUVJ9y.GFP6F5u8odsXY1TlvqtXiiZmO','2024-07-31 14:19:40','2024-07-31 14:19:40','U','fotouser.png','D','','','D','','',''),
 (304,'Davi Miguel da Costa','683.214.079-78','alvesdiego@example.com','$2y$12$aKfAbRyqJuey9SpXPxoNBO9eTmkbziF3/frqXpMioD/YzQcCuj6cS','2024-07-31 14:19:49','2024-07-31 14:19:50','U','fotouser.png','D','','','D','','',''),
 (305,'Catarina Oliveira','297.305.614-43','cardosoluna@example.net','$2y$12$15U4pbvKzVfwTDmxpSv5HObLqiaCBtO/ueMSMAhNpnNn7jplAMCuO','2024-07-31 14:19:59','2024-07-31 14:19:59','U','fotouser.png','D','','','D','','',''),
 (306,'Vitor Gabriel Garcia','307.516.489-57','aylaribeiro@example.com','$2y$12$FzgVHGaJ4sblo8IiB3jFAuBTtR0eSi0GdBZMpBzRDupMCIxj4Eh9C','2024-07-31 14:20:09','2024-07-31 14:20:09','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (307,'Otto da Cunha','587.602.419-85','maria-flor75@example.com','$2y$12$qzYGQvNEtDpeA/CSehCXLuBGzHVf5zniHOADJhy8186Ufr.98TvaK','2024-07-31 14:20:18','2024-07-31 14:20:19','U','fotouser.png','D','','','D','','',''),
 (308,'Maria Fernanda Correia','210.947.683-40','vieirajoao-vitor@example.com','$2y$12$L0aVIqerEzvJjDXcsPPwWeMZBHKavAmkHK12dmdPk2eM1BV1DybLy','2024-07-31 14:20:28','2024-07-31 14:20:28','U','fotouser.png','D','','','D','','',''),
 (309,'Davi Jesus','589.317.624-37','castroluiza@example.net','$2y$12$6yqvVTl5H84JvYuCOXq6X.yf8XgiZJb.3iTjZyYfXmWBxOhoMG5Vm','2024-07-31 14:20:38','2024-07-31 14:20:38','U','fotouser.png','D','','','D','','',''),
 (310,'Helena Arajo','952.870.463-83','lrios@example.org','$2y$12$C2CefbHxG/7XBHwnmemmOuZ8lu0gDwCzC2hk9xBYAvrIJs4dZICtS','2024-07-31 14:20:47','2024-07-31 14:20:48','U','fotouser.png','D','','','D','','',''),
 (311,'Beatriz Gomes','832.754.016-53','nsantos@example.com','$2y$12$wpulnmbg4n71qZje5buamOyApTIFd9nkxIrJQ4F7w/5mQ4TPeXAz6','2024-07-31 14:20:57','2024-07-31 14:20:57','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (312,'Juan Arago','391.650.842-33','allanamontenegro@example.org','$2y$12$PhfS4K1VqMEOqtn1idIkHePmn.9Dt1BLQqUGWGciiPxjdsOKGg7c.','2024-07-31 14:21:07','2024-07-31 14:21:07','U','fotouser.png','D','','','D','','',''),
 (313,'Davi Lucca S','437.651.082-35','jadeazevedo@example.org','$2y$12$szXCJ1rll4dTxkZnU7tQXeADSmAVD.ZWPEdjcQvmk9lHFfSBlk/4m','2024-07-31 14:21:16','2024-07-31 14:21:17','U','fotouser.png','D','','','D','','',''),
 (314,'Maria Sophia Arago','397.084.126-78','luiz-fernandoda-rosa@example.net','$2y$12$4ZYru7dVMwhNptxMOVG6xuliKcOkIBMMSg.UWkMTE/hhRx5DeL1Z6','2024-07-31 14:21:26','2024-07-31 14:21:26','U','fotouser.png','D','','','D','','',''),
 (315,'Srta. Valentina Santos','462.035.781-26','monteirotheo@example.org','$2y$12$2L61xz.vfexVSmEZ/OL8cOuBOZHmBJa.nbNB55aNQmejKAK0FE6i6','2024-07-31 14:21:36','2024-07-31 14:21:36','U','fotouser.png','D','','','D','','',''),
 (316,'Caroline Gomes','049.832.761-22','hmoreira@example.org','$2y$12$lsa2uI3XOoEvDxw.N1EyKu4IGg6nWtycH2CEswO8gwZ7uI7Hlg.Be','2024-07-31 14:21:45','2024-07-31 14:21:46','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (317,'Joo Azevedo','589.163.027-30','bryan80@example.net','$2y$12$fphlWZXDEINCQMlGeEB7Ge7HkVhcue6oEJLvh4gGiNGp3gQJsDr.K','2024-07-31 14:21:55','2024-07-31 14:21:55','U','fotouser.png','D','','','D','','',''),
 (318,'Vitor Hugo Santos','067.823.954-10','erick25@example.com','$2y$12$ruo2DWJILKRwljPC8.PLQ.GkWEoU8b.4hAWsgPP6FuQJC5lzmUb/2','2024-07-31 14:22:05','2024-07-31 14:22:05','U','fotouser.png','D','','','D','','',''),
 (319,'Maria Alice da Costa','453.102.698-51','dda-cunha@example.com','$2y$12$1U5HAjRKsGa0BW90ffMcd.iZQI./z1yTKxs8ey4FxhSJSpbGq7uRa','2024-07-31 14:22:14','2024-07-31 14:22:15','U','fotouser.png','D','','','D','','',''),
 (320,'Ravi Camargo','184.597.306-20','ester06@example.net','$2y$12$Rj.T7ehFFFQHlB/jancM2OL9xl4e3cS2C3fCK3m0sqB36dkFul5kC','2024-07-31 14:22:24','2024-07-31 14:22:24','U','fotouser.png','D','','','D','','',''),
 (321,'Davi Campos','843.096.715-00','luiz-fernandoaragao@example.org','$2y$12$fl6tyyl9kK2PYWus4Y4rOOtRW/SrYQC5rF5ytrOo1g9UoFrUPUtpO','2024-07-31 14:22:34','2024-07-31 14:22:34','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (322,'Sr. Luiz Miguel Peixoto','470.813.265-44','marina55@example.com','$2y$12$8fmBJNien1cDYaUeIe3lGuSPR04BjcR5v1Cg52GCvYcqD2d91liaC','2024-07-31 14:22:44','2024-07-31 14:22:44','U','fotouser.png','D','','','D','','',''),
 (323,'Jade Sousa','135.029.768-21','vsilveira@example.net','$2y$12$VwpPgfTx5cQcK7tS4JaWx.zRYV6zfx81PsNQPFI9sCIzJEEqU4X8m','2024-07-31 14:22:53','2024-07-31 14:22:53','U','fotouser.png','D','','','D','','',''),
 (324,'Melina Caldeira','498.062.137-69','karagao@example.com','$2y$12$1RhMs6mKY0G27DsGbM..5O8cqFZNAtpZTQ2Qmuacv0VigP6lBNpE2','2024-07-31 14:23:03','2024-07-31 14:23:03','U','fotouser.png','D','','','D','','',''),
 (325,'Pietro Nogueira','403.756.982-56','jmacedo@example.com','$2y$12$L8H19eb8nQNoUh3VnQQlkeg5vgQtpF1pAVqQxQWdFq9PEw7mT797K','2024-07-31 14:23:13','2024-07-31 14:23:13','U','fotouser.png','D','','','D','','',''),
 (326,'Dra. Helena Sousa','580.324.619-06','kaique09@example.net','$2y$12$mSVFeELg0VKEkkUXxcJrHOubz/CrNKb991sZLxVhJvpk.SgOtVNsS','2024-07-31 14:23:22','2024-07-31 14:23:22','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (327,'Joo Miguel Lima','156.432.970-43','osales@example.org','$2y$12$kKy7tGr/QZJC3B7A2OQQuOpSWSfv4fgctn3wmQhQAlSP9rGF9QiJ6','2024-07-31 14:23:32','2024-07-31 14:23:32','U','fotouser.png','D','','','D','','',''),
 (328,'Pedro Nogueira','789.523.061-12','bento12@example.net','$2y$12$qfEYJH2ipsaTpEDOXxqa3OV9xr2yeOYYUt1PC6M/M2uNpH3y5NhHK','2024-07-31 14:23:42','2024-07-31 14:23:42','U','fotouser.png','D','','','D','','',''),
 (329,'Bruna Siqueira','318.946.507-00','wvasconcelos@example.org','$2y$12$1pHO86ZAEo.ggTxyYK1bI.j8qB9ba3GRvaeuFL/ncYiOkPKEXOrWG','2024-07-31 14:23:51','2024-07-31 14:23:52','U','fotouser.png','D','','','D','','',''),
 (330,'Mariane Freitas','216.708.534-62','asiqueira@example.net','$2y$12$.yNScNrp1JR3IM3zc2vlmOfGgnJqlFlM2840tg.P0xs9NEG1kQy3K','2024-07-31 14:24:01','2024-07-31 14:24:01','U','fotouser.png','D','','','D','','',''),
 (331,'Ana Vitria Silva','125.394.867-46','ycasa-grande@example.net','$2y$12$k7gc6yweVC43b.AUHjcKCuO8/A04uIQKF1hmvKrui/lczAC3mhble','2024-07-31 14:24:11','2024-07-31 14:24:11','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (332,'Alexandre Silveira','276.405.389-47','marianearaujo@example.com','$2y$12$A9FvsAFjqwDNpMhGK1s8YuM45FKYzPnRgNI0zF2XS/XJxu8TRiRYi','2024-07-31 14:24:20','2024-07-31 14:24:21','U','fotouser.png','D','','','D','','',''),
 (333,'Isabelly Barros','836.412.759-46','fsantos@example.net','$2y$12$PL6Xy/3E5N09ssT8/vFsTO21sQqZKwec/yRGVPn4aH8rdrJFErDOG','2024-07-31 14:24:30','2024-07-31 14:24:30','U','fotouser.png','D','','','D','','',''),
 (334,'Ana Julia Campos','964.703.851-84','maria-alicebarbosa@example.com','$2y$12$CLsMJRxJSc3oLdfjlUWKMuvV3uMhDYTt4Gij.Mmz72rFWcoaELvH.','2024-07-31 14:24:40','2024-07-31 14:24:40','U','fotouser.png','D','','','D','','',''),
 (335,'Henrique Viana','742.618.305-07','gpacheco@example.org','$2y$12$5NGQocx8xEQh/5dgMezBSOnUQjrx/WHUJpDkAbCj48eHdY/0tLy9u','2024-07-31 14:24:49','2024-07-31 14:24:50','U','fotouser.png','D','','','D','','',''),
 (336,'Gabriel da Rosa','452.917.086-11','hlopes@example.com','$2y$12$5.syJlDb0e3oVCujC8tsnuHlNGQe9r0MRITN2T6XIQf80meWMsNre','2024-07-31 14:24:59','2024-07-31 14:24:59','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (337,'Stephany Rocha','396.217.450-80','silveirahenrique@example.com','$2y$12$UhcCBf17qnQXA1wHSjKf9uZ.kTPb3i0X8R2UVACwLtood5mRIOUw6','2024-07-31 14:25:09','2024-07-31 14:25:09','U','fotouser.png','D','','','D','','',''),
 (338,'Joo Felipe Rios','590.461.872-76','joao-guilherme80@example.org','$2y$12$O4UHi6MnulPZfat5Ml4UYe6v3AwgrKJ1nSjJt2vlszHqXGwAFio2i','2024-07-31 14:25:18','2024-07-31 14:25:19','U','fotouser.png','D','','','D','','',''),
 (339,'Leonardo Cardoso','943.756.082-00','rmartins@example.org','$2y$12$YnxoyABylrNjEB/hoQBD.uiKfuUt0cDWPKtG5N0P07BEQUZwyvArG','2024-07-31 14:25:28','2024-07-31 14:25:28','U','fotouser.png','D','','','D','','',''),
 (340,'Enrico Monteiro','726.098.453-83','stephany65@example.com','$2y$12$62I5eqQ.PHGDFZKa6c88hO839vPaTYb1MCM0F2DjTQT.yDDL3P5.m','2024-07-31 14:25:38','2024-07-31 14:25:38','U','fotouser.png','D','','','D','','',''),
 (341,'Joo Miguel Duarte','760.189.524-67','aylasousa@example.com','$2y$12$fn7ZnS.vW2vzs9yXyWyW6ug9b22VeSVHCvtKp8.5oyjg5KHF5gERm','2024-07-31 14:25:47','2024-07-31 14:25:48','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (342,'Pedro Lucas Rocha','730.586.412-90','brendacavalcanti@example.org','$2y$12$AbpGnjg9byyB.D33ojC8D.FhvMt7BoJQd1OV0TyLm4qWqvv7pDrWK','2024-07-31 14:25:57','2024-07-31 14:25:57','U','fotouser.png','D','','','D','','',''),
 (343,'Maria Laura Nascimento','984.613.205-06','mariah47@example.net','$2y$12$LFJ4A9pYfqp44Max2P/pu.SQmmKfCHdLP6a5/442sAp1KkjhiqihG','2024-07-31 14:26:07','2024-07-31 14:26:07','U','fotouser.png','D','','','D','','',''),
 (344,'Carlos Eduardo Gonalves','103.267.895-02','diasguilherme@example.net','$2y$12$70.P4g3r7o/u76.zAFwJyecHtm7Q/Z72w.VqzduuCqrTGt4CTkC9W','2024-07-31 14:26:16','2024-07-31 14:26:17','U','fotouser.png','D','','','D','','',''),
 (345,'Olvia Mendona','502.381.946-98','ana-clarada-conceicao@example.net','$2y$12$Eb74owxgFtR1By4PC8U2OeRiirPqyNdr/sfKau1ZMKTPxxlnr8LBu','2024-07-31 14:26:26','2024-07-31 14:26:26','U','fotouser.png','D','','','D','','',''),
 (346,'Eduarda Mendona','154.687.029-67','gabriel30@example.net','$2y$12$Sc4KleidR7FE8ULWcmnxS.SV1pQRG4N0hZaGf0LwrhokOwYjGsAF2','2024-07-31 14:26:36','2024-07-31 14:26:36','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (347,'Isabel Fernandes','074.126.893-04','jviana@example.org','$2y$12$4Yq0SfhK5Q5k8N9chEJjh.lzu16SSTUZfZF.NFN/qeZbWB0eKRbSC','2024-07-31 14:26:45','2024-07-31 14:26:46','U','fotouser.png','D','','','D','','',''),
 (348,'Maria Eduarda da Rosa','247.513.869-64','costamirella@example.net','$2y$12$quupfpKntWPq/Knc/Bk0X.ZJ8tSO/J5ukil3163P75M0lPmnK9gVW','2024-07-31 14:26:55','2024-07-31 14:26:55','U','fotouser.png','D','','','D','','',''),
 (349,'Maria Isis da Rocha','781.540.392-14','esther65@example.org','$2y$12$UrXqVU2jwgHHJSq1ix7cju68IHkTgI83vKBQUnZ1PGmQ4ZAUHsvhi','2024-07-31 14:27:05','2024-07-31 14:27:05','U','fotouser.png','D','','','D','','',''),
 (350,'Ana Carolina da Costa','142.956.730-99','piresdavi-luiz@example.com','$2y$12$9zlYq3Kj0XZtxzazCT3BkeSLUULGzmDWb3.YpJHZ/Qy.8vd2eFLwO','2024-07-31 14:27:14','2024-07-31 14:27:15','U','fotouser.png','D','','','D','','',''),
 (351,'Marcela Macedo','193.526.870-86','maria-juliafonseca@example.net','$2y$12$DXy7CWWENq7Wc7h2LaXiTOyXNS323HbRnfWNqvTz70MU0qe0qb5xC','2024-07-31 14:27:24','2024-07-31 14:27:24','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (352,'Lorenzo Siqueira','203.195.764-34','sousajulia@example.com','$2y$12$m2zYactfnmD5msMCWsBDY.PN26lD0RdGpH8D/1fbjRLoII6n4bROG','2024-07-31 14:27:34','2024-07-31 14:27:34','U','fotouser.png','D','','','D','','',''),
 (353,'Hellena Cirino','983.527.401-05','calebe38@example.net','$2y$12$u2bUYNzV/OnuMDo/QlOdlezOCYWgz79TR4/.VW.Oc6QjmNz.eprL6','2024-07-31 14:27:44','2024-07-31 14:27:44','U','fotouser.png','D','','','D','','',''),
 (354,'Aylla da Conceio','974.658.312-37','yfernandes@example.com','$2y$12$klh3z3/GqAs5SPrqgnW.xe1kGGU/quistoCH99xVRnj/562YU0Yt2','2024-07-31 14:27:53','2024-07-31 14:27:53','U','fotouser.png','D','','','D','','',''),
 (355,'Srta. Maria Isis da Luz','589.401.762-94','bruna37@example.org','$2y$12$Ddo6RgqgN685/K91Zo9N0eUhkpeSo14bz6zu4JaRiphrOM9xONkdq','2024-07-31 14:28:03','2024-07-31 14:28:03','U','fotouser.png','D','','','D','','',''),
 (356,'Maria Ceclia Martins','932.578.140-97','pedro89@example.com','$2y$12$pWQGPTAMe8Ip8Grjz/CzZ.vEsPafT835mwqNdCzLuZ3Q9N1G5UaBC','2024-07-31 14:28:12','2024-07-31 14:28:13','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (357,'Luiz Otvio Cassiano','564.973.021-07','mathiascorreia@example.net','$2y$12$hFtA4wRjhNni7dlH/StCjeoDnAblKIFitBl8D2v5i1yKtpbZekYD2','2024-07-31 14:28:22','2024-07-31 14:28:22','U','fotouser.png','D','','','D','','',''),
 (358,'Ana Beatriz Moraes','321.975.806-12','manuela29@example.org','$2y$12$BjnrDJZxHs2gDWY8YcbrZerb.eSrAfxTYWWnBHF4MQR836X/dwkNm','2024-07-31 14:28:32','2024-07-31 14:28:32','U','fotouser.png','D','','','D','','',''),
 (359,'Maria Alice Mendes','503.472.961-06','bernardo07@example.org','$2y$12$TmB40/D2HhHfgB88s6rt6u3a9efxsGNxFoZkw1VI3F0Zcq6Xf2jfW','2024-07-31 14:28:42','2024-07-31 14:28:42','U','fotouser.png','D','','','D','','',''),
 (360,'Ana Beatriz Melo','471.085.293-60','hda-rosa@example.org','$2y$12$NQPmfv7fjOWWwFnYGlLmHOjO5yg58mix7QwepunJMf.GeQ9nBxHVi','2024-07-31 14:28:51','2024-07-31 14:28:51','U','fotouser.png','D','','','D','','',''),
 (361,'Leandro Lopes','170.635.294-80','eduardo42@example.com','$2y$12$FXhQHZ837no3gKLCrxkrNuS.S2X/S.8dewKsKCYXDCvEsXu5HWBEy','2024-07-31 14:29:01','2024-07-31 14:29:01','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (362,'Arthur Gabriel Melo','760.182.493-40','diasluiz-felipe@example.com','$2y$12$kh8xn.Dw06uuD.Bu2XMI8uGhSAF6C8Ka3yloxMCOfJzRsvqgOp6dW','2024-07-31 14:29:11','2024-07-31 14:29:11','U','fotouser.png','D','','','D','','',''),
 (363,'Isaque Arago','748.096.152-94','ycavalcante@example.com','$2y$12$oz5lav.m9pQ/YF44jpNIleA.H6jJ3AIXU/S1dZ67o7DoO.Bk7uHvy','2024-07-31 14:29:20','2024-07-31 14:29:21','U','fotouser.png','D','','','D','','',''),
 (364,'Dra. Mariane Guerra','302.487.516-62','maria-juliaazevedo@example.net','$2y$12$9MIPpe9oZg3HEtvm/jBkVufxfkuQu759pFooMLjWb6pk3yu2u0YNK','2024-07-31 14:29:30','2024-07-31 14:29:30','U','fotouser.png','D','','','D','','',''),
 (365,'Caleb Fogaa','784.213.596-73','fbrito@example.com','$2y$12$PYR9EkxCIUEQN4UMh4kKL.oAJaMNT8p56ntHh37E.PrU1yvfvGXx6','2024-07-31 14:29:40','2024-07-31 14:29:40','U','fotouser.png','D','','','D','','',''),
 (366,'Yan Moreira','152.903.786-77','domcunha@example.com','$2y$12$5GFAFwUROIlmA8Vo9zgKpOIqveZJ.cgYmRNcuZfCh.9qq5DYvpO5S','2024-07-31 14:29:49','2024-07-31 14:29:50','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (367,'Igor Gonalves','753.498.062-38','josue78@example.com','$2y$12$/3sMvaCM9JEqEjozcx26cex955W/DZvaP.hXXEvSeKy545uWQ1LE6','2024-07-31 14:29:59','2024-07-31 14:29:59','U','fotouser.png','D','','','D','','',''),
 (368,'Joo Guilherme Cavalcanti','745.198.602-02','ryan73@example.net','$2y$12$plvd0iReaZ19scOTv.JwaOtfOFpfhINAC4rcQuZkN0ASP40Mb2vti','2024-07-31 14:30:09','2024-07-31 14:30:09','U','fotouser.png','D','','','D','','',''),
 (369,'Lunna Cardoso','694.132.785-55','da-rochaluiz-fernando@example.org','$2y$12$tVJ3SuadotW91j/X/8z3HeVD0sxiSM5PAHgaasNaGwEUCwNZcGJ7S','2024-07-31 14:30:18','2024-07-31 14:30:19','U','fotouser.png','D','','','D','','',''),
 (370,'Dr. Benicio Sales','746.590.312-25','martinsfelipe@example.com','$2y$12$ACSNexLL263coUSdfpZO4uxp/yf/iO16fhYBtgEa7ZvrnUpsGCf5G','2024-07-31 14:30:28','2024-07-31 14:30:28','U','fotouser.png','D','','','D','','',''),
 (371,'Kamilly Viana','056.381.729-12','lucas18@example.com','$2y$12$lSoghvl2Sp23vchjBrUhLuCmUFVpUMeAJbXVZVZHVCTCUhcwIE2Nq','2024-07-31 14:30:38','2024-07-31 14:30:38','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (372,'Elo Sampaio','072.134.659-61','ceciliasouza@example.com','$2y$12$SjjGZdDYQyr9T/UhEQOeWuQykZZMJpTBAir9zc7jRMnNeA5c3ivpu','2024-07-31 14:30:47','2024-07-31 14:30:48','U','fotouser.png','D','','','D','','',''),
 (373,'Vitor Alves','276.083.951-68','bcavalcante@example.net','$2y$12$twwOu79zQM2CCAVmCc5.LeT8iQDSOf3zTQ5pAJndb6Y62mHqKUC0K','2024-07-31 14:30:57','2024-07-31 14:30:57','U','fotouser.png','D','','','D','','',''),
 (374,'Zoe Santos','952.076.381-30','ipinto@example.net','$2y$12$wYCLiuReqxV6xxZLOSuv3.oeL/PyU3PRpvqTZxIdruqhmQGduoNBq','2024-07-31 14:31:07','2024-07-31 14:31:07','U','fotouser.png','D','','','D','','',''),
 (375,'Dr. Murilo Brito','845.612.379-09','arezende@example.net','$2y$12$q7AQX6luzdejrIjs6OoZOOAUSSKFNBmEpYsMuxnOBPYoQ9XdJb6DC','2024-07-31 14:31:16','2024-07-31 14:31:17','U','fotouser.png','D','','','D','','',''),
 (376,'Amanda Cunha','432.518.970-04','cassianocatarina@example.com','$2y$12$EIShIAC0zQ/PMq31vz2FU.sgKLGami8tEl7Z8yflRawBm6XJkAE7q','2024-07-31 14:31:26','2024-07-31 14:31:26','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (377,'Dra. Maria Luiza Teixeira','965.723.081-03','rezendeeloah@example.org','$2y$12$JefE5XeP7M7f3Sqr.l6CnOhMUH1Tkq/GsKxsX.24T1TF/yaMy3fdC','2024-07-31 14:31:36','2024-07-31 14:31:36','U','fotouser.png','D','','','D','','',''),
 (378,'Vinicius Moreira','390.471.825-88','olivia21@example.org','$2y$12$Bb8amyJk6hHEq2TCCInNOelTPyiBQsEiO9X/JQ5FTlFsMqykcDybS','2024-07-31 14:31:45','2024-07-31 14:31:46','U','fotouser.png','D','','','D','','',''),
 (379,'Dr. Levi Montenegro','715.923.684-09','calebemarques@example.com','$2y$12$40qqXzbWBlDkVLX3xp7rOOr5Zs9DxVQLYzZhZJ.ebH0Q7fO5TkYRy','2024-07-31 14:31:55','2024-07-31 14:31:55','U','fotouser.png','D','','','D','','',''),
 (380,'sis Rocha','321.746.098-78','lizda-luz@example.com','$2y$12$PaW4h41tCsQh.Fvn/68T6ewTjOYn/xC7nUT/2dTL.ZkiT8KpLOrVS','2024-07-31 14:32:05','2024-07-31 14:32:05','U','fotouser.png','D','','','D','','',''),
 (381,'Helena Costa','743.280.519-97','luiz-henriquepastor@example.org','$2y$12$r6Xtlxmuu3QNR12p/wKaF.MucJmPZdilolo2w5.EoyOZwwZuKV9..','2024-07-31 14:32:14','2024-07-31 14:32:15','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (382,'Srta. Isabel Pimenta','321.748.560-26','sophiegarcia@example.net','$2y$12$jXzjRiZLx6nLB3C1IXqZGeD1j/RzZSvnd33piHeFf4A/hQlZuyZMK','2024-07-31 14:32:24','2024-07-31 14:32:24','U','fotouser.png','D','','','D','','',''),
 (383,'Lucca S','273.158.940-04','julianada-conceicao@example.org','$2y$12$abAx9meQoHhv/UWp8iimdOBSurLmElrQ7oaEN2n3IFXr3gYgOaIIe','2024-07-31 14:32:34','2024-07-31 14:32:34','U','fotouser.png','D','','','D','','',''),
 (384,'Maria Alice Costela','189.706.543-48','pietro35@example.net','$2y$12$suOfP6NlkAqikVrPeDr9CONlXq2OyzQTWnXXci/GjAHV8fOWyZBLq','2024-07-31 14:32:43','2024-07-31 14:32:44','U','fotouser.png','D','','','D','','',''),
 (385,'Sr. Heitor Moreira','169.580.472-49','peixotomaria-isis@example.com','$2y$12$ciSFy4FSeecS/GoRP95eEehFX.2hJnbxkpMRv0K1jnH6sZ3eSltkG','2024-07-31 14:32:53','2024-07-31 14:32:53','U','fotouser.png','D','','','D','','',''),
 (386,'Davi Miguel S','071.943.682-69','ana-ceciliafarias@example.org','$2y$12$QA40J5GSquyzeo6Vz1k3IeeguYslfxBxslaOuFOBlZH3bi6fEz.DS','2024-07-31 14:33:03','2024-07-31 14:33:03','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (387,'Mirella Mendes','124.598.376-82','thiagocavalcante@example.org','$2y$12$q6X1HQOL/WL/On2uWup69uS4qlAp3EHR0XMgAXQJ8q4l2YitCq4su','2024-07-31 14:33:12','2024-07-31 14:33:13','U','fotouser.png','D','','','D','','',''),
 (388,'Thomas Barbosa','945.837.216-09','nsampaio@example.com','$2y$12$hV7HvBd.bxtdZCG9UQUyeuPIRIV45r2k2NDmWEbC9xHGWFp5prL2O','2024-07-31 14:33:22','2024-07-31 14:33:22','U','fotouser.png','D','','','D','','',''),
 (389,'Sr. Marcos Vinicius Sampaio','107.952.834-23','epacheco@example.com','$2y$12$HpTfLss.YANIJB/cZ.D9LuOkb64rs0nBgJNLtlPHvaEnul7GuwvNS','2024-07-31 14:33:32','2024-07-31 14:33:32','U','fotouser.png','D','','','D','','',''),
 (390,'Guilherme Mendes','375.482.961-00','julianaalmeida@example.org','$2y$12$G9lzvhdXigh3.Z9mZUGQiug.SUYy4r.Un0CGuBXds/gGweB0RR8Jq','2024-07-31 14:33:41','2024-07-31 14:33:42','U','fotouser.png','D','','','D','','',''),
 (391,'Antony Castro','176.850.423-71','daniel35@example.com','$2y$12$S4arRWqaBm8X1ASnDd.b4.XX/WOzbXmr5QoUinAQR4n2fsgmM6V7S','2024-07-31 14:33:51','2024-07-31 14:33:51','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (392,'Pedro Lucas Correia','632.148.079-78','benjamin16@example.com','$2y$12$QDNsS.aP78MNZIxnhpjrreAE/K0FB2cwrQcWDH2iNyEo1NjIe0MVW','2024-07-31 14:34:01','2024-07-31 14:34:01','U','fotouser.png','D','','','D','','',''),
 (393,'Sra. Gabriela Pires','812.796.453-00','bryanpereira@example.org','$2y$12$hkIAeorwj28O8P40dJQ4Ve0qQTjsBtZpyfAjQ7SB6KuFg71JzrnIy','2024-07-31 14:34:10','2024-07-31 14:34:11','U','fotouser.png','D','','','D','','',''),
 (394,'Larissa Monteiro','908.617.235-03','ccardoso@example.org','$2y$12$3X8piAttTi/DjL2uKVyx2u5VwukNKLHPjv0iqJY4MZxBdh5I9qymm','2024-07-31 14:34:20','2024-07-31 14:34:20','U','fotouser.png','D','','','D','','',''),
 (395,'Valentim Brito','251.649.783-00','britovinicius@example.net','$2y$12$J.Cp7BVSOvKxHeE7yHAya.L3z9qYkyisU5nkPbrAqbFV2zUeIHGNG','2024-07-31 14:34:30','2024-07-31 14:34:30','U','fotouser.png','D','','','D','','',''),
 (396,'Dr. Yan Pires','273.819.460-50','cunhagustavo-henrique@example.com','$2y$12$g24qxFUNxq6r4bmYAORV9uZqttGdyUhx9Wv/ZTw9.G26R8wPgMsge','2024-07-31 14:34:39','2024-07-31 14:34:40','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (397,'Daniela Cmara','867.502.419-30','emillycardoso@example.net','$2y$12$8YWwWWmwOXGSXyBfc1YO0OzuP5hsqzXchfz9DbzbWstxYG8CYBwge','2024-07-31 14:34:49','2024-07-31 14:34:49','U','fotouser.png','D','','','D','','',''),
 (398,'Marcela Ribeiro','973.086.215-02','costalevi@example.org','$2y$12$ZyYAaSoE6On51jZzsLv.bOVj1arhSbxtmMi0V4l6VoqAzlrkjwsk.','2024-07-31 14:34:59','2024-07-31 14:34:59','U','fotouser.png','D','','','D','','',''),
 (399,'Levi Cavalcante','520.846.719-49','lara11@example.org','$2y$12$XSmM53/QbmvFtBRZ7uQNROUBGYW03dLVIGaXxxaDBm7PufBr5uN4i','2024-07-31 14:35:08','2024-07-31 14:35:09','U','fotouser.png','D','','','D','','',''),
 (400,'Dr. Fernando Borges','123.754.986-82','apereira@example.com','$2y$12$XOeKX3eJjcwlTZlo8XlWBeHK.iTKmDQpVS3.yvYRT8ALH2e7Mk6dS','2024-07-31 14:35:18','2024-07-31 14:35:18','U','fotouser.png','D','','','D','','',''),
 (401,'Dr. Andr da Rosa','518.629.037-86','mendessophia@example.org','$2y$12$KJecJHLrxLe3WbXOAwf2HuCG4zFvCOO7sXE/o4baVxa/4jCsF9qL6','2024-07-31 14:35:28','2024-07-31 14:35:28','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (402,'Alcia Gomes','679.514.023-70','vribeiro@example.com','$2y$12$sqKFkYkqALXr5yKNgBuA6u3e4mEPpMhi4CwNccF.crQBuKE7lyZdq','2024-07-31 14:35:38','2024-07-31 14:35:38','U','fotouser.png','D','','','D','','',''),
 (403,'Sr. Josu Rios','082.634.975-74','novaesmaria-alice@example.net','$2y$12$XyWN723ZfcR5q9CTzNWGUeXLEdX2LzTdW7rZn3P27LD/gSCy2iuHa','2024-07-31 14:35:47','2024-07-31 14:35:48','U','fotouser.png','D','','','D','','',''),
 (404,'Sophia Silveira','802.479.561-20','siqueiracaleb@example.net','$2y$12$rJzMiWAlRLtgt.lvVq9VHOAGD8MFrefqouUlSh0qU.uv9OLwwlNd6','2024-07-31 14:35:57','2024-07-31 14:35:57','U','fotouser.png','D','','','D','','',''),
 (405,'Pietra Farias','057.184.632-71','emanuelleao@example.com','$2y$12$ic2Zb9Z/UmN4Sv3YhGpsk.gd9n8vonU5OEcE6Ya.Gu91xwnbVNdEi','2024-07-31 14:36:07','2024-07-31 14:36:07','U','fotouser.png','D','','','D','','',''),
 (406,'Carlos Eduardo Castro','275.908.436-10','thomas64@example.com','$2y$12$0X9zSAGSD0lFE.wPbaw23eldWYPFeLa.wPNRoh54y9R5ZZX/DimWG','2024-07-31 14:36:16','2024-07-31 14:36:17','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (407,'Srta. Ana Clara Vieira','734.065.821-17','da-costastella@example.com','$2y$12$QYCXEWypvzkPp4XabuQJbeUGKt1Y19ENzjeawcm3/oPXeNLKadJCy','2024-07-31 14:36:26','2024-07-31 14:36:26','U','fotouser.png','D','','','D','','',''),
 (408,'Felipe Sales','657.980.214-67','benjamim76@example.com','$2y$12$fkzR62ORpN9HRWFPl5vJwOtx/FLNYNkQAWZySL3RR0ts5lKL.fT5O','2024-07-31 14:36:36','2024-07-31 14:36:36','U','fotouser.png','D','','','D','','',''),
 (410,'Dr. Ravy da Conceio','514.987.632-19','fnovais@example.org','$2y$12$a73b89CSLOrSBIBMYTjYwOYJgnnRPROtryXfBScckRvXJBKMWzwwm','2024-07-31 14:36:55','2024-07-31 14:36:55','U','fotouser.png','D','','','D','','',''),
 (411,'Sra. Maysa Macedo','691.873.245-55','emendes@example.com','$2y$12$z/Ys2fkQaWwUnPt822Xr1OfP.moq8/o0tPTcVWyYJFe2STEl482ou','2024-07-31 14:37:05','2024-07-31 14:37:05','U','fotouser.png','D','','','D','','',''),
 (412,'Maria Lusa Cirino','715.693.208-02','xnovaes@example.com','$2y$12$PnI/bsuO9.yN75i98TllZeOzse2Yh5Vj2yDNo1CE0u3MPW6LXu.Ji','2024-07-31 14:37:14','2024-07-31 14:37:15','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (413,'Gustavo Henrique Macedo','704.539.281-88','heitorporto@example.org','$2y$12$cKNcwjcr1jsfW/.6AhDPH.Qtrfc5OJP/2.9iW5WcFfjS5YKaGZHmK','2024-07-31 14:37:24','2024-07-31 14:37:24','U','fotouser.png','D','','','D','','',''),
 (414,'Levi Correia','128.560.749-01','caldeirazoe@example.org','$2y$12$BKaSwEGiFdTct8hCiZXjHu/9fJd7htajBI7rHvrrE.PgCKNIPJUR2','2024-07-31 14:37:34','2024-07-31 14:37:34','U','fotouser.png','D','','','D','','',''),
 (415,'Vitria da Cunha','329.658.471-46','correiahenrique@example.org','$2y$12$YYAz2m3BQrJgzDBz6Uj8Wuy6YkyKXhWb9wtlVUXvdRycMPBiE0FEa','2024-07-31 14:37:43','2024-07-31 14:37:44','U','fotouser.png','D','','','D','','',''),
 (416,'Antony Caldeira','284.915.703-14','maria-julia95@example.org','$2y$12$LULi6x9hC5Kdl7tgUlruDONSuh/QdUF9ynZN6.dY/xLcCO2ztH51C','2024-07-31 14:37:53','2024-07-31 14:37:53','U','fotouser.png','D','','','D','','',''),
 (417,'Danilo Pinto','760.592.134-99','otto34@example.net','$2y$12$oRG1MLGPgEa5P9ou/Rig4eaiNl0.Z1R/V4p2pgQZAaMcIhnNadEwS','2024-07-31 14:38:03','2024-07-31 14:38:03','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (418,'Brayan da Mota','093.254.187-97','heloisa17@example.com','$2y$12$anZuVjHWVzDiY2aHgUmzh.b5exaeqhmmmx5UiQuCb0wWua6BmUUM2','2024-07-31 14:38:12','2024-07-31 14:38:13','U','fotouser.png','D','','','D','','',''),
 (419,'Srta. Maria Isis Costa','430.876.915-93','cda-luz@example.net','$2y$12$shWBAxywJvEeKKKc4j0y9eqlhMjLdCxZvI.0h2cFUWh8U2iu48wti','2024-07-31 14:38:22','2024-07-31 14:38:22','U','fotouser.png','D','','','D','','',''),
 (420,'Asafe Rodrigues','962.835.047-10','eduardalopes@example.net','$2y$12$XNfIYLWJXe.fsMfe5C39iuQ4qayvcIeSznf07V2nGYs5SwGbb2tWe','2024-07-31 14:38:32','2024-07-31 14:38:32','U','fotouser.png','D','','','D','','',''),
 (421,'Lucas Gabriel Barros','460.395.728-92','rodrigueseduarda@example.net','$2y$12$KhyBbSBxbrVJdgxy.Mc.GelZJxEeDzVfQTTI82lNDI9QOQ9yoHH9C','2024-07-31 14:38:41','2024-07-31 14:38:42','U','fotouser.png','D','','','D','','',''),
 (422,'Davi Lucas da Cunha','079.412.538-79','bcirino@example.net','$2y$12$Fy0Lm6lZX0ftP5tGVtYWYuTFiUSpuCV/5s7zaO/Qp4YUs2uFdQ4Q.','2024-07-31 14:38:51','2024-07-31 14:38:51','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (423,'Thiago Melo','839.415.267-82','camaraluiz-felipe@example.net','$2y$12$NpVhpfu1XpjlJQZRNv0dsOnENdIxuqQrW8VqcK/Ggu279p2YxCnB.','2024-07-31 14:39:01','2024-07-31 14:39:01','U','fotouser.png','D','','','D','','',''),
 (424,'Theo Pereira','950.317.846-01','camilapereira@example.net','$2y$12$lr3oIP30fmM310BQJPbgGOVjG5lj0EGDkfLzFpA57vISrnPmPhdx6','2024-07-31 14:39:10','2024-07-31 14:39:11','U','fotouser.png','D','','','D','','',''),
 (425,'Caleb Rodrigues','826.731.504-71','murilocaldeira@example.net','$2y$12$pReY7DvX9TsbgOheQI5hounaIxD62X4FtY6tT6ZmVhgNwRaBUDyfS','2024-07-31 14:39:20','2024-07-31 14:39:20','U','fotouser.png','D','','','D','','',''),
 (426,'Ana Lvia Cavalcante','573.124.906-70','larapires@example.org','$2y$12$MpGkN9TOm4i7tVxoC7/vpekg5jEiCb2vhGIvMGhZy7gCSShem95d2','2024-07-31 14:39:30','2024-07-31 14:39:30','U','fotouser.png','D','','','D','','',''),
 (427,'Lavnia Camargo','654.307.219-99','emanuelcavalcante@example.org','$2y$12$uuJOvf7.eO5mg/yn4/lC3OoF5J0saG2t88AwFuvagQa0RZsg8NIGi','2024-07-31 14:39:39','2024-07-31 14:39:40','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (428,'Antony Carvalho','403.628.195-05','kpeixoto@example.com','$2y$12$DLrnVlBQ/HOXM0FGLahZ/emJGgharJvkqGV.HR8ui4RSAnINNa7gy','2024-07-31 14:39:59','2024-07-31 14:39:59','U','fotouser.png','D','','','D','','',''),
 (429,'Enzo Gabriel Caldeira','097.586.413-01','rodrigo00@example.org','$2y$12$Jca1DabEF0NECb2YcOxkCuROrK2NvBGLCYUVbgHNHvWvRFDudkFsa','2024-07-31 14:40:18','2024-07-31 14:40:18','U','fotouser.png','D','','','D','','',''),
 (430,'Luiz Fernando Abreu','059.371.682-59','joao-felipe69@example.net','$2y$12$oWh3AnVd86nEe9kOCjj2rOM/VO/YIcLqAtrlQ1w5FfEnhdw9yv8/G','2024-07-31 14:40:28','2024-07-31 14:40:28','U','fotouser.png','D','','','D','','',''),
 (431,'Emilly Pastor','651.084.923-24','biancamendonca@example.org','$2y$12$vv1YhgbjPMdNege2UKjryOnW7Q2vXMqTPik8J0u2.Of8qJMzwaU6e','2024-07-31 14:40:38','2024-07-31 14:40:38','U','fotouser.png','D','','','D','','',''),
 (432,'Dr. Noah Lopes','687.253.194-00','maria-ceciliacosta@example.net','$2y$12$B22ave1ffIVigSrxTNpuYOghK7aGal5JnXZhfScCJWsppMfatfp6K','2024-07-31 14:40:47','2024-07-31 14:40:47','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (433,'Lucca Caldeira','371.684.029-78','marcos-viniciusnovais@example.net','$2y$12$gEXUV1DU0JoNuImrDvF06u4Q5ma4s2dWLWxmsL01hKrIG5EfJ.awC','2024-07-31 14:40:57','2024-07-31 14:40:57','U','fotouser.png','D','','','D','','',''),
 (434,'Maria Ceclia Machado','831.269.450-15','anthonymachado@example.net','$2y$12$0Ya5m1QlnOVoAhRE0ra1B.IUFJNOuH5ttG3y3UYHMVlNyRTSYMN5y','2024-07-31 14:41:07','2024-07-31 14:41:07','U','fotouser.png','D','','','D','','',''),
 (435,'Rafaela Pastor','481.573.602-26','diogoramos@example.net','$2y$12$qIA7y7CwK1kyC0GzRBR4neW7sdK9rp7DHFOWUH2xrAdQmpNhlee2G','2024-07-31 14:41:16','2024-07-31 14:41:17','U','fotouser.png','D','','','D','','',''),
 (436,'Gabriel Caldeira','507.914.832-23','maria-vitoriasa@example.net','$2y$12$tP2kxLwUOZiXRaCKvSSmE.SOfm5UVbsBAFWmJ2jkAyedRkTMDIgqC','2024-07-31 14:41:26','2024-07-31 14:41:26','U','fotouser.png','D','','','D','','',''),
 (437,'Heloisa Almeida','562.809.374-29','uaraujo@example.net','$2y$12$GIfowpAUD0fJfpGPrfCy4uydZKD4rNMP5It0Z6E3YLPhB0BVB6g1K','2024-07-31 14:41:36','2024-07-31 14:41:36','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (438,'Maria Luiza Cmara','715.032.946-25','guilherme63@example.net','$2y$12$OxQY30sDB9Ddn3Rc1e04iOQs6H9pidD8nLtgxG/h9quNwJEBHq6XK','2024-07-31 14:41:45','2024-07-31 14:41:46','U','fotouser.png','D','','','D','','',''),
 (439,'Lucas Gabriel Pires','351.689.027-40','aragaohellena@example.org','$2y$12$yLlX/LrKFmcl1YDpFFeFleRO.mZRvKXGJpWxuh3DW7F4mRWhMD8qK','2024-07-31 14:41:55','2024-07-31 14:41:55','U','fotouser.png','D','','','D','','',''),
 (440,'Luiz Felipe Gonalves','784.216.359-64','ngoncalves@example.net','$2y$12$0rBE24mphhgSws182nda3.wLG.E93qB8tmhXYsvFBIo55NiQqBpme','2024-07-31 14:42:05','2024-07-31 14:42:05','U','fotouser.png','D','','','D','','',''),
 (441,'Isabela Monteiro','697.120.358-59','das-nevescatarina@example.net','$2y$12$YQ9TC5FXUO7YqEJNK38b9O3bgqETy8PI0M11IqMXx2r/LowCtf706','2024-07-31 14:42:14','2024-07-31 14:42:15','U','fotouser.png','D','','','D','','',''),
 (442,'Sofia Ferreira','497.658.201-94','kleao@example.com','$2y$12$4oRhq3BYVkVHu5wURefwBOZOxl7.O/zqYjfROu0LuoiS1SIafxL4y','2024-07-31 14:42:24','2024-07-31 14:42:24','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (443,'Dom Nascimento','561.482.379-46','wviana@example.org','$2y$12$tj8qwNdGnYv7ImKJUSoG9uwY01wTSTFAjD6Hg.mpgwSrt45KZxN4W','2024-07-31 14:42:34','2024-07-31 14:42:34','U','fotouser.png','D','','','D','','',''),
 (444,'Elisa Gomes','236.710.589-86','gabriela59@example.com','$2y$12$WZJfM9CwRmoSsgTOc5sg1.BFQea7iP06ZJFeKs2ewECPwysnHbJxW','2024-07-31 14:42:43','2024-07-31 14:42:44','U','fotouser.png','D','','','D','','',''),
 (445,'Enzo Gomes','014.792.365-43','esterdias@example.net','$2y$12$qNlygbiBmVCIXSMr/wAEF.QupLI7NMIyVOViAyf3wIuqyAU0vGLa.','2024-07-31 14:42:53','2024-07-31 14:42:53','U','fotouser.png','D','','','D','','',''),
 (446,'Rodrigo Novais','510.236.749-80','renansales@example.org','$2y$12$vBD56wYUL4UY9UQR1DfYZ.tHGSNxL//cnWeg4p4JhEqtZNaBYjVGO','2024-07-31 14:43:03','2024-07-31 14:43:03','U','fotouser.png','D','','','D','','',''),
 (447,'Pietro Cassiano','342.879.150-97','acavalcante@example.com','$2y$12$w1tzHqGokDUkKJ3p/ieVAee9rZmaBNs5xEa/p5TWspPU5QFrD5mLe','2024-07-31 14:43:12','2024-07-31 14:43:13','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (448,'Agatha Oliveira','309.142.856-70','oliver65@example.com','$2y$12$BXyPV1nkycoLi8M3XDdFM.tvggMxyZFbfo3PD/3hK9UxNAm4oJWNS','2024-07-31 14:43:22','2024-07-31 14:43:22','U','fotouser.png','D','','','D','','',''),
 (449,'Diego Vasconcelos','759.034.621-70','gustavo-henrique40@example.net','$2y$12$42Lt1SqyOM0EqCgiGlok..JOvIRwJg.UlZWx0EsElWVFjk3fMKngu','2024-07-31 14:43:32','2024-07-31 14:43:32','U','fotouser.png','D','','','D','','',''),
 (450,'Bella Duarte','402.578.613-35','raulleao@example.com','$2y$12$0KJutb67Y0doDPcq.WR0Z.u6JSvVoZzLGWhoZ21yvWtQMA8Ole7QC','2024-07-31 14:43:41','2024-07-31 14:43:42','U','fotouser.png','D','','','D','','',''),
 (451,'Benjamin Gomes','156.837.294-91','joao-guilherme89@example.com','$2y$12$W2ngkGFcMSw7esoibe.X6uhM.arGByRAGxwncwlavb166VsAu0dke','2024-07-31 14:43:51','2024-07-31 14:43:51','U','fotouser.png','D','','','D','','',''),
 (452,'Dr. Theodoro Cmara','964.271.830-87','macedolorena@example.com','$2y$12$ijaeiUFxXa2BSqQj4eE/But0B/goc8/0da.5zfpO/fIrj1zMhhatC','2024-07-31 14:44:01','2024-07-31 14:44:01','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (453,'Cau Macedo','129.407.358-32','emanuellavargas@example.org','$2y$12$qiEt3SGVBLB9XPoP5gOT1.kzRfGP3lzm4OSpiySIqQgcYonZX7neS','2024-07-31 14:44:10','2024-07-31 14:44:11','U','fotouser.png','D','','','D','','',''),
 (454,'Beatriz Vargas','072.568.419-49','maria-fernanda61@example.net','$2y$12$5gPS4NKET2IWKsPmJMaS2ONwf5a8aLPANsVdAskGK7GntU5hebTuO','2024-07-31 14:44:20','2024-07-31 14:44:20','U','fotouser.png','D','','','D','','',''),
 (455,'Thomas Casa Grande','869.754.320-74','ecasa-grande@example.org','$2y$12$9KyibxvvUPSJ4Qj4X1PsveGMHvvE6a5p0X9JUgdpt/sQejZ7EQUcu','2024-07-31 14:44:30','2024-07-31 14:44:30','U','fotouser.png','D','','','D','','',''),
 (456,'Maria Sophia Teixeira','921.635.470-43','jteixeira@example.net','$2y$12$HNKUj9vJ2LafwKaQqhj5u.K2qgg46NQ1DZnA.HMbY9DZrVtgq33R.','2024-07-31 14:44:39','2024-07-31 14:44:40','U','fotouser.png','D','','','D','','',''),
 (457,'Sra. Julia da Rocha','035.879.426-92','elisagarcia@example.com','$2y$12$ClXAy9vbHANQHUY8R2FcxOHXgBPVg8WDIgwGotrAlHP3hOUXdh5yW','2024-07-31 14:44:49','2024-07-31 14:44:49','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (458,'Maria Isis da Mata','042.158.796-20','rochamilena@example.org','$2y$12$snm1h6VdidX0hr6JCFkBTut0.xsU2xzhMJZ2RyuEnzT3Le9XmdUCm','2024-07-31 14:44:59','2024-07-31 14:44:59','U','fotouser.png','D','','','D','','',''),
 (459,'Sr. Jos Miguel Rezende','129.350.864-06','mnogueira@example.net','$2y$12$7fTZkRqYqphh6iwI.bAHhenwzRxlaWMRh3uK4pYdnZP6ol8.jjdom','2024-07-31 14:45:08','2024-07-31 14:45:09','U','fotouser.png','D','','','D','','',''),
 (460,'Dra. Maria Fernanda Rodrigues','159.720.463-34','davi-lucas71@example.org','$2y$12$WFI2gGrgyCusCGqNq9nPrushA1gbPYWd7KHkxhgoB5zhiJlpMIJZa','2024-07-31 14:45:18','2024-07-31 14:45:18','U','fotouser.png','D','','','D','','',''),
 (461,'Gael Cavalcanti','217.950.348-23','henry-gabriel36@example.net','$2y$12$p2X7pwJj6Wh7pqAl8M5SRebKoiFnAHEBbR6Y7kX9KpIlRb3Z5TfJy','2024-07-31 14:45:28','2024-07-31 14:45:28','U','fotouser.png','D','','','D','','',''),
 (462,'Maya da Cruz','510.462.793-43','vianabruno@example.net','$2y$12$5TYrd0b4aaNP6TFFzD3cM.m52tPHpCYnJYY0uRxK5kyMvsNKqkTSy','2024-07-31 14:45:38','2024-07-31 14:45:38','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (463,'Joo Vitor Melo','548.632.097-38','ninabrito@example.com','$2y$12$oK11qtGOsw7ekRIBx9wdku2MQmrgQynhPQ69wmbDAwcqUPOaZI/rW','2024-07-31 14:45:47','2024-07-31 14:45:47','U','fotouser.png','D','','','D','','',''),
 (464,'Sr. Rodrigo Novais','509.867.314-39','zmacedo@example.com','$2y$12$bP5h9DOjypFzahgqwij09OmMT/WNY4HlhGDdHnhszZTIMK/ABA/KS','2024-07-31 14:45:57','2024-07-31 14:45:57','U','fotouser.png','D','','','D','','',''),
 (465,'Renan Moraes','236.489.501-42','maria-fernandacunha@example.org','$2y$12$IT5iGCg0buanYt5.5R.tGesdM2Tp0cXp2/c3b13wFOk8mZmIa4Le6','2024-07-31 14:46:07','2024-07-31 14:46:07','U','fotouser.png','D','','','D','','',''),
 (466,'Isaque Sousa','902.174.568-20','catarinaoliveira@example.net','$2y$12$T7aEb6Ujw704p65Gy.06t.agNGoWsQDrdXyAUV.0x3ikNzV2TEfpu','2024-07-31 14:46:16','2024-07-31 14:46:16','U','fotouser.png','D','','','D','','',''),
 (467,'Ana Jlia Novais','394.562.071-61','rteixeira@example.com','$2y$12$3tAl/cKMUJSWmiU6I/HxU.saK7kGCLKWGQcHx/sDmjWrD3IWSuoFi','2024-07-31 14:46:26','2024-07-31 14:46:26','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (468,'Marcos Vinicius Oliveira','579.024.613-34','lucasaragao@example.com','$2y$12$2xXOwt3eReOQ/hiR2XzkROsTfLW7ELgIvy4qRy0NGS4hfuMprF0cC','2024-07-31 14:46:36','2024-07-31 14:46:36','U','fotouser.png','D','','','D','','',''),
 (469,'Valentina Cassiano','148.795.620-76','pedro-miguel34@example.net','$2y$12$RYBUUWMQ7DAfWsfXMVNbXOHxjPOFgLODwuKEMoNhw/m1yeSA83moW','2024-07-31 14:46:45','2024-07-31 14:46:45','U','fotouser.png','D','','','D','','',''),
 (470,'Lusa Fogaa','304.276.195-99','alanavieira@example.net','$2y$12$eueUYRVX2dRJeHyUfx/7zuX5.W3W7BQZDhv6AhyciYiWanveOIaGu','2024-07-31 14:46:55','2024-07-31 14:46:55','U','fotouser.png','D','','','D','','',''),
 (471,'Gabriela da Rocha','812.965.730-95','da-rosagustavo-henrique@example.net','$2y$12$5sYRAI87bMiR5R8rPZsDJ.iEJXip7nOdRi.SNU3zXcTRL58NWHvwq','2024-07-31 14:47:05','2024-07-31 14:47:05','U','fotouser.png','D','','','D','','',''),
 (472,'Anthony das Neves','524.730.681-35','uda-costa@example.com','$2y$12$dSa06n2N9fIDN/gt.zEdXO5qLt7aHMioWi1uuRbvOmkRHawEdKvu.','2024-07-31 14:47:14','2024-07-31 14:47:15','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (473,'Helena Pacheco','829.714.350-32','davi-miguelpacheco@example.net','$2y$12$9Ng4FR4VT7.lf1oBfp8j2eB.4BWu4Yd5wBANOchV7r.h4nDXZAABy','2024-07-31 14:47:24','2024-07-31 14:47:24','U','fotouser.png','D','','','D','','',''),
 (474,'Sr. Calebe Casa Grande','614.507.983-57','barbosamaria-julia@example.net','$2y$12$L5qyaABzjjMeDSgRPno/IO/aABngofSFTlMMMJ9yrOZbK4zpkvwBK','2024-07-31 14:47:34','2024-07-31 14:47:34','U','fotouser.png','D','','','D','','',''),
 (475,'Otto Siqueira','614.978.502-58','raelcorreia@example.org','$2y$12$rBMLkJ6rB.DFSsSjFi4jKuyZDF8k0VHq9p4yNdYAexdyPmPidsGy2','2024-07-31 14:47:43','2024-07-31 14:47:44','U','fotouser.png','D','','','D','','',''),
 (476,'Sabrina Cmara','349.560.821-42','sfarias@example.net','$2y$12$Ee7U/LNfPsmNRB.4219VhO70I7VyeMUqFbzfuVqL4gjBHuGGuz2by','2024-07-31 14:47:53','2024-07-31 14:47:53','U','fotouser.png','D','','','D','','',''),
 (477,'Cau Rodrigues','091.453.276-61','antony09@example.org','$2y$12$XnBaUXw2ncY7WslYgkseFeTKGPsm3i72Rj9Tiw.A0zsm1IOqGOETy','2024-07-31 14:48:03','2024-07-31 14:48:03','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (478,'Pedro Lucas da Cunha','248.309.165-24','arthur-miguel50@example.org','$2y$12$u2ek5FgM4VrTBTqzT2DNg.YxoM69L5XVe3vEY1hoc0KmfdKhoGsPS','2024-07-31 14:48:12','2024-07-31 14:48:13','U','fotouser.png','D','','','D','','',''),
 (479,'Ana Vitria Oliveira','782.401.396-04','zgoncalves@example.org','$2y$12$gJaci6sT0wLH6EfuXToXKOpXL3NJEemqAYI9EWROwMGu4pWBbG0aW','2024-07-31 14:48:22','2024-07-31 14:48:22','U','fotouser.png','D','','','D','','',''),
 (480,'Sr. Murilo Duarte','059.183.267-40','arthur-miguel39@example.com','$2y$12$mBZsZZQBQB0W6suVcK2HEOldNXP60v5mHJsRI3KamZsRw9/5eiqfS','2024-07-31 14:48:32','2024-07-31 14:48:32','U','fotouser.png','D','','','D','','',''),
 (481,'Mariane Ferreira','427.158.069-49','albuquerquebella@example.com','$2y$12$5kFlgm0HkKGlAvJjcSXVGeGy5H6.OGY1E0k00F2KtR2yLwVkbgMFy','2024-07-31 14:48:41','2024-07-31 14:48:42','U','fotouser.png','D','','','D','','',''),
 (482,'Maria Isis Teixeira','730.412.865-80','lorenzo41@example.org','$2y$12$zmcwk1kGfhj0oTrYAGFSZe5H1DFnqpzEnphLPHuB.Asl005UZYgWG','2024-07-31 14:48:51','2024-07-31 14:48:51','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (483,'Lucas da Cunha','245.801.937-41','qcasa-grande@example.net','$2y$12$FbwH7oFLpOeS2M5E0TB06.A9E0MuIi2fTHME1Gx1sPiHih0.h7HHy','2024-07-31 14:49:01','2024-07-31 14:49:01','U','fotouser.png','D','','','D','','',''),
 (484,'Arthur Gabriel Pires','865.420.913-51','alexandre77@example.org','$2y$12$c7nFYbUzhv9HUjUp4lwEAujLh14RvRLYLA15441BQBX1ygTGBcBOK','2024-07-31 14:49:10','2024-07-31 14:49:11','U','fotouser.png','D','','','D','','',''),
 (485,'Francisco da Rosa','718.564.239-64','sousamaria-cecilia@example.com','$2y$12$7wO/orjHWfuwQ4SiTPnAqeuTKAocIDu0w5awt2wOExU92h/H67Oom','2024-07-31 14:49:20','2024-07-31 14:49:20','U','fotouser.png','D','','','D','','',''),
 (486,'Zoe Barbosa','981.260.437-50','dalves@example.net','$2y$12$OKUty8PJWJGt5SHjJIxQD.MH8gq2V4KmPEFH/52Ksq2pYSWMYedc2','2024-07-31 14:49:30','2024-07-31 14:49:30','U','fotouser.png','D','','','D','','',''),
 (487,'Vitor Gabriel Costa','825.691.734-28','odias@example.com','$2y$12$/w2N/muXJVSUUJdXUa1HDeukS4Yl037u589gg3fg83lFg3cWj7Jni','2024-07-31 14:49:39','2024-07-31 14:49:40','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (488,'Luiz Miguel Almeida','518.396.072-03','ramosmaria-flor@example.org','$2y$12$UagZ0nhvFmMZbYpU6MXWY.oc8QfOv3ut25M7Xv/H/73xYcDQUVQoW','2024-07-31 14:49:49','2024-07-31 14:49:49','U','fotouser.png','D','','','D','','',''),
 (489,'Alexandre da Rocha','257.804.169-58','da-matamaysa@example.com','$2y$12$HM2.vDnoXIEIQyXfnNsie.1EWTzLks8azdRRKViLxXQ8DzrFQq4sS','2024-07-31 14:49:59','2024-07-31 14:49:59','U','fotouser.png','D','','','D','','',''),
 (490,'Breno da Luz','964.327.815-82','tpeixoto@example.org','$2y$12$rg034P3XKaaerns.EFf6O.mWvEebeKC/9Pr4s4iDQKPuIKnliEHpy','2024-07-31 14:50:08','2024-07-31 14:50:09','U','fotouser.png','D','','','D','','',''),
 (491,'Maria Lusa Caldeira','491.037.265-25','leaohellena@example.org','$2y$12$jC2cmnuQmSaL5jYTPRsBUexO7kkL7k3dgLCrY22tSTNI7Unt5Bis6','2024-07-31 14:50:18','2024-07-31 14:50:18','U','fotouser.png','D','','','D','','',''),
 (492,'Milena Fernandes','871.946.053-84','isaquemelo@example.org','$2y$12$p7iH7tEd389xVocChplYweWNHHvuzPtRnVqLbbli.uy6B8IAj2r6i','2024-07-31 14:50:28','2024-07-31 14:50:28','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (493,'Bernardo Casa Grande','261.430.875-71','qcarvalho@example.org','$2y$12$Z1lriygQHRc7s6g1dMxHuuHprRR..WVIPSslxWaPWuw0ZMZ2T3dye','2024-07-31 14:50:37','2024-07-31 14:50:38','U','fotouser.png','D','','','D','','',''),
 (494,'Sofia Arago','735.264.018-53','borgesana@example.org','$2y$12$yVTvxder3A8GDabE9h8Cae.0ZUVXqjgfjLO7VzjbI3BF9oi4hsUc.','2024-07-31 14:50:47','2024-07-31 14:50:47','U','fotouser.png','D','','','D','','',''),
 (495,'Sra. Alcia Silveira','463.950.218-42','kamillydias@example.net','$2y$12$j6/DM5PHXoaszT.fv4znFuLMczUb.sPbFfn51D5gqBwdS/8vhWcBu','2024-07-31 14:50:57','2024-07-31 14:50:57','U','fotouser.png','D','','','D','','',''),
 (496,'Rael Ramos','092.173.684-31','aylla74@example.com','$2y$12$.Cl26FFXQ/yMR7CZyBDmD.rwNgHfZHoRkpyiUBLF0ykUtWu3FCMF.','2024-07-31 14:51:06','2024-07-31 14:51:07','U','fotouser.png','D','','','D','','',''),
 (497,'Tho Sales','709.256.341-07','ncamara@example.org','$2y$12$B.aiTMNhyKq.05nCQ0VU1OdxEED6RYtF8zgj9c7pmE/XUjg6BJa7C','2024-07-31 14:51:16','2024-07-31 14:51:16','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (498,'Andr Ramos','258.194.706-30','luigi65@example.com','$2y$12$eHE7.1cJkU9k3LpXf3iLi.OLfhnoW0ARuyZcdWPOhFbXTKFhVIb9G','2024-07-31 14:51:26','2024-07-31 14:51:26','U','fotouser.png','D','','','D','','',''),
 (499,'Davi Miguel Fogaa','652.497.810-20','cmarques@example.net','$2y$12$hLV3FNKgiPm1CaNtTC30Pum28NAW.FuM9WkhfkEcz1Q5W7YB17jve','2024-07-31 14:51:35','2024-07-31 14:51:36','U','fotouser.png','D','','','D','','',''),
 (500,'Elisa Novaes','358.912.674-46','cavalcanteaugusto@example.org','$2y$12$LY/7JGimIXOoxCO7Spzy8.7G196wAC86wyiqeJdQFd4QNXY5HUfS2','2024-07-31 14:51:45','2024-07-31 14:51:45','U','fotouser.png','D','','','D','','',''),
 (501,'Manuella Marques','428.173.096-69','cavalcantizoe@example.com','$2y$12$X1nxjpLpMzEo.N.88oXXZuD/XYkYo42o6ecNBiNE4n8X/AOOamKPG','2024-07-31 14:51:55','2024-07-31 14:51:55','U','fotouser.png','D','','','D','','',''),
 (502,'Lavnia Pinto','297.340.568-83','cferreira@example.org','$2y$12$AOLPLTdlrGWLBuBHO2GZPuPEL9pR.XNE7S4KEs9DGcOMlr.fUDn1q','2024-07-31 14:52:04','2024-07-31 14:52:05','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (503,'Dr. Bruno Silva','512.830.496-51','luiz-gustavo37@example.com','$2y$12$FWAQt2vxOd7rPJK.Shk7O.E/96HxwJp3m3DYnfvhQdOgQbrmqmhga','2024-07-31 14:52:14','2024-07-31 14:52:14','U','fotouser.png','D','','','D','','',''),
 (504,'Dr. Caleb Siqueira','203.891.764-78','nnascimento@example.com','$2y$12$.q8SzvkOweWOWvxGlghDF.TR8J.jdaYwtm879lwnVJ.Yxdsb1i2By','2024-07-31 14:52:24','2024-07-31 14:52:24','U','fotouser.png','D','','','D','','',''),
 (505,'Srta. Cecilia Macedo','567.348.902-10','monteiromanuella@example.net','$2y$12$0xzXYz8yRMdhinOHjeEF.e1gRRckSYRWc0ynl.3NO1Dw/ewwDj7pC','2024-07-31 14:52:33','2024-07-31 14:52:34','U','fotouser.png','D','','','D','','',''),
 (506,'Julia Cunha','078.145.326-71','daniela05@example.org','$2y$12$kvej5.7Cxfu3sgK4M.ryE.BT5JhXCJTOc96y.IGN/5Q/ZGDTWrBLC','2024-07-31 14:52:43','2024-07-31 14:52:43','U','fotouser.png','D','','','D','','',''),
 (507,'Cau da Luz','695.038.241-33','emanuellaviana@example.com','$2y$12$UwhhY5o.dq1QQMNgxmmWK.p2HOoh1bFwHU0pVnPR25pYihafzYjoy','2024-07-31 14:52:53','2024-07-31 14:52:53','U','fotouser.png','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (508,'Sr. Theo Martins','842.607.359-00','gabriellylopes@example.com','$2y$12$YKpGPw1nNVgvwo1ycmkm2O7KNU7Fskb3iSRBDkEK3zAuAbNoz./Su','2024-07-31 14:53:02','2024-07-31 14:53:03','U','fotouser.png','D','','','D','','',''),
 (509,'Miguel Ferreira Rodrigues','695.038.241-33','ferroG@gmail.com','$2y$12$Cbe93P7pt6VEg0Rgw5EZKuXkk24yZabiyuOWPf07Rl7HZyXVYSR3G','2024-07-31 15:18:51','2024-07-31 15:18:52','U','fotouser.png','D','','','D','','',''),
 (511,'Pedro Teste','695.038.241-33','pedropedro@gmail.com','$2y$12$lQNGY9y3i8RAuLR5NqoyWeexW4ct.DhROkFytie35LP1v2TRjxsnW','2024-08-05 13:09:33','2024-08-05 13:09:33','U','fotouser.png','D','','','D','','',''),
 (512,'motojoao','695.038.241-33','motojoao@zipty.com','$2y$12$jZ1nh3TY383KQZ8Th/IHf.l2A3tWYS5a4LyyuToRI6rm0Qv2Q/aFa','2024-08-05 15:11:19','2024-08-07 16:52:27','M','fotomoto.png','D','','','D','','',''),
 (513,'Pedro Henrique','695.038.241-33','pedrohenriquephalves@gmail.com','$2y$12$KKOMTEpFKluE0k37c3Kyw.nOx9GYLMjgwzuW5t0HbIhekbnkbKQ7.','2024-08-07 16:32:22','2024-08-07 16:32:22','U','fotoperfil.jpg','D','','','D','','','');
INSERT INTO `usuario` (`idusuario`,`nome`,`cpf`,`email`,`senha`,`cadastro`,`alteracao`,`funcao`,`foto`,`ativo`,`placamoto`,`cnh`,`vip`,`cartao`,`cvc`,`validade`) VALUES 
 (514,'atilasmoto','695.038.241-33','atilasmoto@gmail.com','$2y$12$K/iqflvY80YZ2cw7NKtnkO5EIxEvI4YrhOEzr0NkkDQ58nXeArezm','2024-08-07 16:37:29','2024-08-07 16:50:50','M','fotomoto.png','D','','','D','','',''),
 (516,'Pedro Motoboy','695.038.241-33','motopedro@zipty.com','$2y$12$QEfHeFDtve9ilp0ZqqpebeLqM6DFaEdy9cbJeKIq34CIGXRKkaMAm','2024-08-12 13:07:55','2024-08-12 13:07:55','M','fds.jpg','D','','','D','','','');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
