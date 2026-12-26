-- Dump created by MySQL pump utility, version: 8.0.46, Win64 (x86_64)
-- Dump start time: Sat Dec 26 08:36:50 2026
-- Server version: 8.0.46

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE;
SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET @@SESSION.SQL_LOG_BIN= 0;
SET @OLD_TIME_ZONE=@@TIME_ZONE;
SET TIME_ZONE='+00:00';
SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT;
SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS;
SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION;
SET NAMES utf8mb4;
CREATE DATABASE /*!32312 IF NOT EXISTS*/ `universite_dev` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
CREATE TABLE `universite_dev`.`inscription` (
`id` int NOT NULL AUTO_INCREMENT,
`etudiant_id` int DEFAULT NULL,
`cours_id` int DEFAULT NULL,
`date_inscription` date DEFAULT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE TABLE `universite_dev`.`etudiant` (
`id` int NOT NULL AUTO_INCREMENT,
`nom` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
`email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
CREATE TABLE `universite_dev`.`cours` (
`id` int NOT NULL AUTO_INCREMENT,
`titre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
`credits` int DEFAULT '3',
PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
;
INSERT INTO `universite_dev`.`etudiant` VALUES (1,"Alice Martin","alice@example.com"),(2,"Bob Smith","bob@example.com"),(3,"Charlie Brown","charlie@example.com");
INSERT INTO `universite_dev`.`inscription` VALUES (1,1,1,"2025-02-10"),(2,2,2,"2025-03-15"),(3,3,1,"2024-11-20");
INSERT INTO `universite_dev`.`cours` VALUES (1,"Programmation Python",3),(2,"Bases de données",4),(3,"Réseaux",3);
USE `universite_dev`;
ALTER TABLE `universite_dev`.`etudiant` ADD UNIQUE KEY `email` (`email`);
USE `universite_dev`;
ALTER TABLE `universite_dev`.`inscription` ADD KEY `etudiant_id` (`etudiant_id`);
ALTER TABLE `universite_dev`.`inscription` ADD KEY `cours_id` (`cours_id`);
ALTER TABLE `universite_dev`.`inscription` ADD CONSTRAINT `inscription_ibfk_1` FOREIGN KEY (`etudiant_id`) REFERENCES `etudiant` (`id`);
ALTER TABLE `universite_dev`.`inscription` ADD CONSTRAINT `inscription_ibfk_2` FOREIGN KEY (`cours_id`) REFERENCES `cours` (`id`);
SET TIME_ZONE=@OLD_TIME_ZONE;
SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT;
SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS;
SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
SET SQL_MODE=@OLD_SQL_MODE;
-- Dump end time: Sat Dec 26 08:36:50 2026
