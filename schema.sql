/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.2-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: sy_recruit_test
-- ------------------------------------------------------
-- Server version	11.8.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `sy`
--

DROP TABLE IF EXISTS `sy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sy` (
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(63) DEFAULT NULL,
  `year` enum('DSE','SE') DEFAULT NULL,
  `roll_number` varchar(8) DEFAULT NULL,
  `division` varchar(8) DEFAULT NULL,
  `contact` varchar(255) DEFAULT NULL,
  `coding` tinyint(1) DEFAULT NULL,
  `electronics` tinyint(1) DEFAULT NULL,
  `mechanical` tinyint(1) DEFAULT NULL,
  `video_editing` tinyint(1) DEFAULT NULL,
  `sponsorship` tinyint(1) DEFAULT NULL,
  `attended_last_workshop` tinyint(1) DEFAULT NULL,
  `diploma_domain` varchar(255) DEFAULT NULL,
  `reason_for_applying` varchar(2047) DEFAULT NULL,
  `describe_projects` varchar(2047) DEFAULT NULL,
  `other_clubs` varchar(255) DEFAULT NULL,
  `hom_much_time_for_robotic` varchar(511) DEFAULT NULL,
  `date_17th` tinyint(1) DEFAULT NULL,
  `date_18th` tinyint(1) DEFAULT NULL,
  `date_19th` tinyint(1) DEFAULT NULL,
  `preferred_time` decimal(2,1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-09-16 15:33:58
