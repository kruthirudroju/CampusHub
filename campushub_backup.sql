-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: campushub
-- ------------------------------------------------------
-- Server version	9.7.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '5955e0a5-81c8-11f1-8a73-00155d11e954:1-875';

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `institution_id` int DEFAULT NULL,
  `actor_id` int DEFAULT NULL,
  `actor_name` varchar(120) DEFAULT NULL,
  `actor_role` varchar(20) DEFAULT NULL,
  `action` varchar(60) NOT NULL,
  `entity_type` varchar(60) NOT NULL,
  `entity_id` varchar(60) DEFAULT NULL,
  `summary` varchar(400) DEFAULT NULL,
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  `ip_address` varchar(64) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_audit_inst_time` (`institution_id`,`created_at`),
  KEY `ix_audit_entity` (`entity_type`,`entity_id`),
  KEY `ix_audit_actor` (`actor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (1,1,103,'Rudroju Sai Kruthi','student','LOGIN','auth','103','Rudroju Sai Kruthi signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36 Edg/153.0.0.0','2026-09-22 17:08:15'),(2,1,103,'Rudroju Sai Kruthi','student','LOGIN','auth','103','Rudroju Sai Kruthi signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','2026-09-23 07:07:28'),(3,1,103,'Rudroju Sai Kruthi','student','LOGIN','auth','103','Rudroju Sai Kruthi signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36 Edg/153.0.0.0','2026-09-23 07:39:24'),(4,1,3,'Srinivasulu Gogula','faculty','LOGIN','auth','3','Srinivasulu Gogula signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','2026-09-23 08:03:27'),(5,1,3,'Srinivasulu Gogula','faculty','UPDATE','faculty_availability','3','Srinivasulu Gogula set availability to In Class','{\"note\": null, \"status\": \"Available\"}','{\"note\": null, \"status\": \"In Class\"}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','2026-09-23 08:03:30'),(6,1,3,'Srinivasulu Gogula','faculty','UPDATE','faculty_availability','3','Srinivasulu Gogula set availability to Out of Office','{\"note\": null, \"status\": \"In Class\"}','{\"note\": null, \"status\": \"Out of Office\"}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','2026-09-23 08:03:36'),(7,1,3,'Srinivasulu Gogula','faculty','UPDATE','faculty_availability','3','Srinivasulu Gogula set availability to Available','{\"note\": null, \"status\": \"Out of Office\"}','{\"note\": null, \"status\": \"Available\"}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','2026-09-23 08:03:38'),(8,1,3,'Srinivasulu Gogula','faculty','UPDATE','faculty_availability','3','Srinivasulu Gogula set availability to In Class','{\"note\": null, \"status\": \"Available\"}','{\"note\": null, \"status\": \"In Class\"}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','2026-09-23 08:03:55'),(9,1,107,'Admin','admin','LOGIN','auth','107','Admin signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','2026-09-23 08:04:50'),(10,1,107,'Admin','admin','LOGIN','auth','107','Admin signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','2026-09-23 15:50:28'),(11,1,3,'Srinivasulu Gogula','faculty','LOGIN','auth','3','Srinivasulu Gogula signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:37:44'),(12,1,3,'Srinivasulu Gogula','faculty','UPDATE','faculty_availability','3','Srinivasulu Gogula set availability to In Meeting','{\"note\": null, \"status\": \"In Class\"}','{\"note\": null, \"status\": \"In Meeting\"}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:37:51'),(13,1,3,'Srinivasulu Gogula','faculty','UPDATE','faculty_availability','3','Srinivasulu Gogula set availability to Available','{\"note\": null, \"status\": \"In Meeting\"}','{\"note\": null, \"status\": \"Available\"}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:37:52'),(14,1,3,'Srinivasulu Gogula','faculty','UPDATE','faculty_availability','3','Srinivasulu Gogula set availability to Available','{\"note\": null, \"status\": \"Available\"}','{\"note\": \"will be in Department at 3pm\", \"status\": \"Available\"}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:38:27'),(15,1,3,'Srinivasulu Gogula','faculty','CREATE','event','1','Srinivasulu Gogula created the event \"Web Development\" on 2026-12-29',NULL,'{\"title\": \"Web Development\", \"venue\": \"3021\", \"category\": \"Workshop\", \"event_date\": \"2026-12-29\"}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:39:20'),(16,1,57,'Harshit Kumar Gudla','student','LOGIN','auth','57','Harshit Kumar Gudla signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:40:02'),(17,1,103,'Rudroju Sai Kruthi','student','LOGIN_FAILED','auth','103','Failed sign-in (1/5) for 25885A1219@student.vardhaman.org',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:42:21'),(18,1,103,'Rudroju Sai Kruthi','student','LOGIN_FAILED','auth','103','Failed sign-in (2/5) for 25885A1219@student.vardhaman.org',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:42:30'),(19,1,103,'Rudroju Sai Kruthi','student','LOGIN_FAILED','auth','103','Failed sign-in (3/5) for 25885A1219@student.vardhaman.org',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:42:39'),(20,1,103,'Rudroju Sai Kruthi','student','LOGIN_FAILED','auth','103','Failed sign-in (4/5) for 25885A1219@student.vardhaman.org',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:42:47'),(21,1,103,'Rudroju Sai Kruthi','student','LOGIN_FAILED','auth','103','Failed sign-in (5/5) for 25885A1219@student.vardhaman.org',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:42:51'),(22,1,107,'Admin','admin','LOGIN','auth','107','Admin signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:46:38'),(23,1,100,'Borra Karthik','student','LOGIN','auth','100','Borra Karthik signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:48:13'),(24,1,100,'Borra Karthik','student','CREATE','event_registration','1','Borra Karthik registered for \"Web Development\"',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:48:24'),(25,1,100,'Borra Karthik','student','CREATE','club_member','9','Borra Karthik joined club #9',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:48:35'),(26,1,NULL,NULL,NULL,'CREATE','feedback','1','Anonymous feedback submitted (Transport)',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:49:18'),(27,1,102,'Gouda Bhavani','student','LOGIN','auth','102','Gouda Bhavani signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:49:57'),(28,1,102,'Gouda Bhavani','student','CREATE','event_registration','1','Gouda Bhavani registered for \"Web Development\"',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-24 16:50:40'),(29,1,47,'Darapuneni Jyoshnasri','student','LOGIN','auth','47','Darapuneni Jyoshnasri signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-25 18:29:19'),(30,1,47,'Darapuneni Jyoshnasri','student','CREATE','maintenance_request','2','Darapuneni Jyoshnasri reported a Water issue at Ground Floor 3rd block',NULL,'{\"category\": \"Water\", \"location\": \"Ground Floor 3rd block\", \"priority\": \"High\", \"description\": \"As it is summer, and the cooler in water filters isn\'t working, kindly check it\\n\", \"room_number\": null}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-25 18:32:26'),(31,1,63,'Kethavath Santhosh','student','LOGIN','auth','63','Kethavath Santhosh signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-25 18:33:15'),(32,1,63,'Kethavath Santhosh','student','CREATE','maintenance_request','3','Kethavath Santhosh reported a Other issue at seminar hall ',NULL,'{\"category\": \"Other\", \"location\": \"seminar hall \", \"priority\": \"High\", \"description\": \"Internet broadband is less in the room, as there is hackathon helding in that room next week , kindly increase the speed on that particular day.\", \"room_number\": \"3005\"}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-25 18:39:43'),(33,1,107,'Admin','admin','LOGIN','auth','107','Admin signed in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36','2026-12-25 18:39:53');
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `room_id` int NOT NULL,
  `requested_by` int NOT NULL,
  `purpose` varchar(200) DEFAULT NULL,
  `booking_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `status` enum('Pending','Approved','Rejected') DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `institution_id` int NOT NULL DEFAULT '1',
  `decided_by` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `room_id` (`room_id`),
  KEY `requested_by` (`requested_by`),
  CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bus_routes`
--

DROP TABLE IF EXISTS `bus_routes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_routes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bus_number` varchar(20) NOT NULL,
  `route_name` varchar(150) DEFAULT NULL,
  `gps_link` varchar(255) DEFAULT NULL,
  `driver_name` varchar(100) DEFAULT NULL,
  `driver_phone` varchar(20) DEFAULT NULL,
  `incharge1_name` varchar(100) DEFAULT NULL,
  `incharge1_phone` varchar(20) DEFAULT NULL,
  `incharge2_name` varchar(100) DEFAULT NULL,
  `incharge2_phone` varchar(20) DEFAULT NULL,
  `institution_id` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `bus_number` (`bus_number`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bus_routes`
--

LOCK TABLES `bus_routes` WRITE;
/*!40000 ALTER TABLE `bus_routes` DISABLE KEYS */;
INSERT INTO `bus_routes` VALUES (1,'1','K P H B',NULL,'Mahadev','7780419568','Deepika Rani','9000880620','Mr. Rama Krishna','7780418473',1),(2,'2','Secundrabad','https://go.fleetx.io/FLTXPL/9IXEIr3','Shyam','9989758418','Dr. Padmini','9100940551','Mr. Nirmal','9853168899',1),(3,'3','Alwal','https://go.fleetx.io/FLEETX/5nXHLgm','Srikanth','8978763207','Mr. Anjaneyulu','9910563704','Mr. Radha Krishna','9910563704',1),(4,'4','Mallapur','https://go.fleetx.io/FLTXPL/h5Uj95w','Vishnu Vardhan Reddy','8885550399','Mr. Anand','9900292650','Mr. M. Raghavandra','6303169820',1),(5,'5','ECIL','https://go.fleetx.io/FLTXPL/1HhnYJd','Parmeshwar','9908309117','Mrs. Kreethi','8919523402','Mr. Chataniya','7416413401',1),(6,'6','IDPL',NULL,'R. Anil Kumar','8142878966','Dr U. Sheshadri','9441319889','Mr M. Yugandhar','7989180241',1),(7,'7','Mothi Nagar',NULL,'Ushanna','9948894825','Mr. Praveen','8801148248','Mr. Srinivas Pavan','9705062045',1),(8,'8','Narsingi','https://go.fleetx.io/FLEETX/5jN7U5x','Mahesh','9908751794','Mrs. Dhruthi','9654357818',NULL,NULL,1),(9,'9','Lingampally','https://go.fleetx.io/FLEETX/9OgMK3k','Saidulu','9177296110','Pranavi','9866243985','Dheeraj Joshi','9030139404',1),(10,'10A','KPHB/JNTU','https://go.fleetx.io/FLEETX/7uAoniO','V. Venkat Reddy','9505739123','Mr. N. Srinivas','9989483439','Mr S P Kishore','9885365302',1),(11,'10B','JNTU Forum Mall',NULL,'Ayyanna','9849308349','Dr. Madhurya','8184922656','Mr. Bosu Babu','7207715153',1),(12,'11','Nizampet',NULL,'Nagender','7892881501','Dr. Sunitha','9441264836','Deepak Kolar','9100391045',1),(13,'12','Ramanthapur','https://go.fleetx.io/FLEETX/drYBM8g','Raghavender','8019522299','Dr. Mamatha','7989405487','Mrs CH. Sairupa','8688092652',1),(14,'13','Rayadurgam Dhabha',NULL,'Rama Rao','8465831191','Syeda Fathima Farheen','9885644826','Dr M. Siddarth','9885663920',1),(15,'14','Manikonda','https://go.fleetx.io/FLTXPL/6QCp8Jx','M. Bhopal','8008791421','Dr Jaya Lakshmi','7386984086','Mr E. Ravi Kumar','9885663920',1),(16,'15','Shaikpet',NULL,'Ramesh','9948962567','Dr. Mourya','9985477435','Mr. Tara Deshpandey','8548968314',1);
/*!40000 ALTER TABLE `bus_routes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bus_stops`
--

DROP TABLE IF EXISTS `bus_stops`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_stops` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bus_id` int NOT NULL,
  `stop_order` int NOT NULL,
  `stop_name` varchar(150) NOT NULL,
  `stop_time` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bus_id` (`bus_id`),
  CONSTRAINT `bus_stops_ibfk_1` FOREIGN KEY (`bus_id`) REFERENCES `bus_routes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=369 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bus_stops`
--

LOCK TABLES `bus_stops` WRITE;
/*!40000 ALTER TABLE `bus_stops` DISABLE KEYS */;
INSERT INTO `bus_stops` VALUES (1,1,1,'Nizampet X Roads','07:13'),(2,1,2,'South India Shopping Mall','07:15'),(3,1,3,'Vivekananda Nagar Kaman','07:16'),(4,1,4,'Kukatpally Metro','07:17'),(5,1,5,'BJP Office Kukatpally','07:20'),(6,1,6,'Metro Shopping','07:30'),(7,1,7,'Erragada','07:32'),(8,1,8,'ESI','07:35'),(9,1,9,'SR Nagar','07:40'),(10,1,10,'Ameerpet','07:45'),(11,1,11,'GVK Mall','07:47'),(12,1,12,'CARE Hospital','07:48'),(13,1,13,'Virinchi Hospital','07:50'),(14,1,14,'NMDC','07:52'),(15,1,15,'Traffic Police Station','07:55'),(16,1,16,'Hyderguda Pillar No 23','08:00'),(17,1,17,'College','08:40'),(18,2,1,'Tirumalagiri','07:15'),(19,2,2,'Kharkahana','07:20'),(20,2,3,'JBS','07:23'),(21,2,4,'Sangeeth','07:27'),(22,2,5,'Chilkalaguda X Roads','07:30'),(23,2,6,'Gandhi Hospital','07:34'),(24,2,7,'Musheerabad','07:36'),(25,2,8,'Chikadpally','07:43'),(26,2,9,'Narayanaguda','07:45'),(27,2,10,'Himayath Nagar','07:47'),(28,2,11,'Liberty','07:48'),(29,2,12,'Abids GPO','07:50'),(30,2,13,'Karachi Bakery','07:52'),(31,2,14,'Afzal Gunj','07:55'),(32,2,15,'College','08:40'),(33,3,1,'Lothukunta','07:05'),(34,3,2,'Lal Bazar','07:08'),(35,3,3,'Lal Bazar D Mart','07:12'),(36,3,4,'Old Bowenpally','07:20'),(37,3,5,'Paradise','07:27'),(38,3,6,'Prakash Nagar','07:30'),(39,3,7,'Begumpet','07:35'),(40,3,8,'Somajigud','07:38'),(41,3,9,'Khairatabad','07:45'),(42,3,10,'Lakdikapul','07:50'),(43,3,11,'Attapur Pillar No 102','08:00'),(44,3,12,'College','08:40'),(45,4,1,'Mallapur','07:10'),(46,4,2,'Nacharam','07:15'),(47,4,3,'Nacharam ESI','07:16'),(48,4,4,'Tarnaka','07:20'),(49,4,5,'University','07:25'),(50,4,6,'Adikmet','07:30'),(51,4,7,'Shanker Mutt','07:32'),(52,4,8,'Fever Hospital','07:34'),(53,4,9,'Kachiguda Railway Station','07:36'),(54,4,10,'Chaderghat','07:38'),(55,4,11,'CBS','07:42'),(56,4,12,'City College','00:00'),(57,4,13,'College','08:40'),(58,5,1,'ECIL','07:00'),(59,5,2,'Radhika','07:02'),(60,5,3,'A S Rao Nagar','07:04'),(61,5,4,'Sharadha Theater','07:05'),(62,5,5,'Vayupuri Basthi','07:07'),(63,5,6,'Neredmet','07:08'),(64,5,7,'Neredmet Old PS','07:10'),(65,5,8,'Anandbhag  oad','07:15'),(66,5,9,'Anutex','07:17'),(67,5,10,'Maljajgiri','07:18'),(68,5,11,'Sairam','07:19'),(69,5,12,'Mirzalguda','07:20'),(70,5,13,'Lalpet','07:24'),(71,5,14,'Tarnaka','07:24'),(72,5,15,'College','08:40'),(73,6,1,'IDPL','07:10'),(74,6,2,'Bala Nagar','07:15'),(75,6,3,'Bharat Nagar','07:20'),(76,6,4,'Erragadda','07:25'),(77,6,5,'ESI','07:26'),(78,6,6,'S R Nagar','07:27'),(79,6,7,'Ameerpet','07:30'),(80,6,8,'Errumazil','07:35'),(81,6,9,'Sakshi Office','07:40'),(82,6,10,'Masab Tank','07:45'),(83,6,11,'Mehadhipatnam','07:45'),(84,6,12,'College','08:40'),(85,7,1,'BJP Office Kukatpally','07:10'),(86,7,2,'Jana Priya Appartments','07:20'),(87,7,3,'PR Nagar','07:23'),(88,7,4,'Mothi Nagar','07:25'),(89,7,5,'Karmika Nagar','07:28'),(90,7,6,'Rahamath Nagar','07:30'),(91,7,7,'Yusuguda','07:35'),(92,7,8,'Sri Nagar Colony','07:40'),(93,7,9,'Nararjuna Circle','07:43'),(94,7,10,'College','08:40'),(95,8,1,'Deepthi Nagar','07:25'),(96,8,2,'R S Brother','07:27'),(97,8,3,'Temple','07:30'),(98,8,4,'Anu Furniture','07:32'),(99,8,5,'Lingampally','07:37'),(100,8,6,'Nallgandla Fly Over','07:40'),(101,8,7,'Gachbowli Bus Stop','07:50'),(102,8,8,'Gachbowli ORR','07:55'),(103,8,9,'Khaza Guda Circle','07:58'),(104,8,10,'My Home','08:00'),(105,8,11,'Narsingi','08:08'),(106,8,12,'College','08:50'),(107,9,1,'Alwyn','07:20'),(108,9,2,'R S Brother','07:25'),(109,9,3,'Chanda Nagar','07:30'),(110,9,4,'Lingampally','07:35'),(111,9,5,'Nallgandla Fly Over','07:40'),(112,9,6,'Park','07:45'),(113,9,7,'H C U Bus Stop','07:47'),(114,9,8,'SBI Signal','07:50'),(115,9,9,'IIT Signal','07:55'),(116,9,10,'Gachbowli','08:00'),(117,9,11,'ORR Toll Plaza','08:05'),(118,9,12,'College','08:50'),(119,10,1,'Nizampet','07:30'),(120,10,2,'South India Shopping Mall','07:32'),(121,10,3,'KPHB','07:35'),(122,10,4,'JNTUH','07:40'),(123,10,5,'Manjeera Mall','07:42'),(124,10,6,'College','08:45'),(125,11,1,'Forum Mall','07:30'),(126,11,2,'Ankur Mall','07:32'),(127,11,3,'Yashoda Hospital','07:35'),(128,11,4,'Hitech City','07:40'),(129,11,5,'KFC','07:42'),(130,11,6,'Telcom Nagar','08:00'),(131,11,7,'Gachibowli','08:05'),(132,11,8,'Royal Villa','08:35'),(133,11,9,'College','08:45'),(134,12,1,'Hyder Nagar','07:25'),(135,12,2,'Nizampet','07:30'),(136,12,3,'Miyapur','07:35'),(137,12,4,'Miyapur X Road','07:37'),(138,12,5,'Alwyn','07:45'),(139,12,6,'Hafeespet','07:47'),(140,12,7,'Kondapur RTO Office','07:50'),(141,12,8,'Bajaj Electronics','07:52'),(142,12,9,'Botanical Gardens','07:55'),(143,12,10,'Gachibowli','08:00'),(144,12,11,'ORR Toll Plaza','08:00'),(145,12,12,'College','08:50'),(146,13,1,'Ramanthapur Church','07:30'),(147,13,2,'Petrol Bunk','07:33'),(148,13,3,'Vishal Mart','07:35'),(149,13,4,'Mukthanja Hotel','07:37'),(150,13,5,'Golnaka','07:43'),(151,13,6,'Puranpool','08:02'),(152,13,7,'Bahadurpura Fly Over','08:03'),(153,13,8,'Zoo Park','08:04'),(154,13,9,'Tadbund','08:06'),(155,13,10,'Opp NPA','08:10'),(156,13,11,'College','08:50'),(157,14,1,'Rayadurgam Dhaba','07:30'),(158,14,2,'Darga','07:35'),(159,14,3,'OU Colony','07:40'),(160,14,4,'Panchavati Collony Arch','07:45'),(161,14,5,'Sampoorna Super Market','07:50'),(162,14,6,'Marichettu','07:50'),(163,14,7,'Lanco Hills','07:52'),(164,14,8,'Kanchi caf�','07:55'),(165,14,9,'Puppalaguda','07:57'),(166,14,10,'Narsingi','08:10'),(167,14,11,'Manchirevula','08:14'),(168,14,12,'College','08:50'),(169,15,1,'Gallexy','07:30'),(170,15,2,'Dilip Super Market','07:45'),(171,15,3,'Manikonda','07:50'),(172,15,4,'Andhra Bank','07:53'),(173,15,5,'Puppalaguda','08:00'),(174,15,6,'Narsingi','08:05'),(175,15,7,'TSPA Junction','08:10'),(176,15,8,'College','08:45'),(177,16,1,'Nalla Naga','07:50'),(178,16,2,'Lunger House','07:55'),(179,16,3,'Bapugat Bridge','07:57'),(180,16,4,'Tipu Khan Flyover','07:58'),(181,16,5,'ARMY School','08:00'),(182,16,6,'Bandlaguda','08:05'),(183,16,7,'Kalimandir','08:10'),(184,16,8,'College','08:45'),(185,1,1,'Nizampet X Roads','07:13'),(186,1,2,'South India Shopping Mall','07:15'),(187,1,3,'Vivekananda Nagar Kaman','07:16'),(188,1,4,'Kukatpally Metro','07:17'),(189,1,5,'BJP Office Kukatpally','07:20'),(190,1,6,'Metro Shopping','07:30'),(191,1,7,'Erragada','07:32'),(192,1,8,'ESI','07:35'),(193,1,9,'SR Nagar','07:40'),(194,1,10,'Ameerpet','07:45'),(195,1,11,'GVK Mall','07:47'),(196,1,12,'CARE Hospital','07:48'),(197,1,13,'Virinchi Hospital','07:50'),(198,1,14,'NMDC','07:52'),(199,1,15,'Traffic Police Station','07:55'),(200,1,16,'Hyderguda Pillar No 23','08:00'),(201,1,17,'College','08:40'),(202,2,1,'Tirumalagiri','07:15'),(203,2,2,'Kharkahana','07:20'),(204,2,3,'JBS','07:23'),(205,2,4,'Sangeeth','07:27'),(206,2,5,'Chilkalaguda X Roads','07:30'),(207,2,6,'Gandhi Hospital','07:34'),(208,2,7,'Musheerabad','07:36'),(209,2,8,'Chikadpally','07:43'),(210,2,9,'Narayanaguda','07:45'),(211,2,10,'Himayath Nagar','07:47'),(212,2,11,'Liberty','07:48'),(213,2,12,'Abids GPO','07:50'),(214,2,13,'Karachi Bakery','07:52'),(215,2,14,'Afzal Gunj','07:55'),(216,2,15,'College','08:40'),(217,3,1,'Lothukunta','07:05'),(218,3,2,'Lal Bazar','07:08'),(219,3,3,'Lal Bazar D Mart','07:12'),(220,3,4,'Old Bowenpally','07:20'),(221,3,5,'Paradise','07:27'),(222,3,6,'Prakash Nagar','07:30'),(223,3,7,'Begumpet','07:35'),(224,3,8,'Somajigud','07:38'),(225,3,9,'Khairatabad','07:45'),(226,3,10,'Lakdikapul','07:50'),(227,3,11,'Attapur Pillar No 102','08:00'),(228,3,12,'College','08:40'),(229,4,1,'Mallapur','07:10'),(230,4,2,'Nacharam','07:15'),(231,4,3,'Nacharam ESI','07:16'),(232,4,4,'Tarnaka','07:20'),(233,4,5,'University','07:25'),(234,4,6,'Adikmet','07:30'),(235,4,7,'Shanker Mutt','07:32'),(236,4,8,'Fever Hospital','07:34'),(237,4,9,'Kachiguda Railway Station','07:36'),(238,4,10,'Chaderghat','07:38'),(239,4,11,'CBS','07:42'),(240,4,12,'City College','00:00'),(241,4,13,'College','08:40'),(242,5,1,'ECIL','07:00'),(243,5,2,'Radhika','07:02'),(244,5,3,'A S Rao Nagar','07:04'),(245,5,4,'Sharadha Theater','07:05'),(246,5,5,'Vayupuri Basthi','07:07'),(247,5,6,'Neredmet','07:08'),(248,5,7,'Neredmet Old PS','07:10'),(249,5,8,'Anandbhag  oad','07:15'),(250,5,9,'Anutex','07:17'),(251,5,10,'Maljajgiri','07:18'),(252,5,11,'Sairam','07:19'),(253,5,12,'Mirzalguda','07:20'),(254,5,13,'Lalpet','07:24'),(255,5,14,'Tarnaka','07:24'),(256,5,15,'College','08:40'),(257,6,1,'IDPL','07:10'),(258,6,2,'Bala Nagar','07:15'),(259,6,3,'Bharat Nagar','07:20'),(260,6,4,'Erragadda','07:25'),(261,6,5,'ESI','07:26'),(262,6,6,'S R Nagar','07:27'),(263,6,7,'Ameerpet','07:30'),(264,6,8,'Errumazil','07:35'),(265,6,9,'Sakshi Office','07:40'),(266,6,10,'Masab Tank','07:45'),(267,6,11,'Mehadhipatnam','07:45'),(268,6,12,'College','08:40'),(269,7,1,'BJP Office Kukatpally','07:10'),(270,7,2,'Jana Priya Appartments','07:20'),(271,7,3,'PR Nagar','07:23'),(272,7,4,'Mothi Nagar','07:25'),(273,7,5,'Karmika Nagar','07:28'),(274,7,6,'Rahamath Nagar','07:30'),(275,7,7,'Yusuguda','07:35'),(276,7,8,'Sri Nagar Colony','07:40'),(277,7,9,'Nararjuna Circle','07:43'),(278,7,10,'College','08:40'),(279,8,1,'Deepthi Nagar','07:25'),(280,8,2,'R S Brother','07:27'),(281,8,3,'Temple','07:30'),(282,8,4,'Anu Furniture','07:32'),(283,8,5,'Lingampally','07:37'),(284,8,6,'Nallgandla Fly Over','07:40'),(285,8,7,'Gachbowli Bus Stop','07:50'),(286,8,8,'Gachbowli ORR','07:55'),(287,8,9,'Khaza Guda Circle','07:58'),(288,8,10,'My Home','08:00'),(289,8,11,'Narsingi','08:08'),(290,8,12,'College','08:50'),(291,9,1,'Alwyn','07:20'),(292,9,2,'R S Brother','07:25'),(293,9,3,'Chanda Nagar','07:30'),(294,9,4,'Lingampally','07:35'),(295,9,5,'Nallgandla Fly Over','07:40'),(296,9,6,'Park','07:45'),(297,9,7,'H C U Bus Stop','07:47'),(298,9,8,'SBI Signal','07:50'),(299,9,9,'IIT Signal','07:55'),(300,9,10,'Gachbowli','08:00'),(301,9,11,'ORR Toll Plaza','08:05'),(302,9,12,'College','08:50'),(303,10,1,'Nizampet','07:30'),(304,10,2,'South India Shopping Mall','07:32'),(305,10,3,'KPHB','07:35'),(306,10,4,'JNTUH','07:40'),(307,10,5,'Manjeera Mall','07:42'),(308,10,6,'College','08:45'),(309,11,1,'Forum Mall','07:30'),(310,11,2,'Ankur Mall','07:32'),(311,11,3,'Yashoda Hospital','07:35'),(312,11,4,'Hitech City','07:40'),(313,11,5,'KFC','07:42'),(314,11,6,'Telcom Nagar','08:00'),(315,11,7,'Gachibowli','08:05'),(316,11,8,'Royal Villa','08:35'),(317,11,9,'College','08:45'),(318,12,1,'Hyder Nagar','07:25'),(319,12,2,'Nizampet','07:30'),(320,12,3,'Miyapur','07:35'),(321,12,4,'Miyapur X Road','07:37'),(322,12,5,'Alwyn','07:45'),(323,12,6,'Hafeespet','07:47'),(324,12,7,'Kondapur RTO Office','07:50'),(325,12,8,'Bajaj Electronics','07:52'),(326,12,9,'Botanical Gardens','07:55'),(327,12,10,'Gachibowli','08:00'),(328,12,11,'ORR Toll Plaza','08:00'),(329,12,12,'College','08:50'),(330,13,1,'Ramanthapur Church','07:30'),(331,13,2,'Petrol Bunk','07:33'),(332,13,3,'Vishal Mart','07:35'),(333,13,4,'Mukthanja Hotel','07:37'),(334,13,5,'Golnaka','07:43'),(335,13,6,'Puranpool','08:02'),(336,13,7,'Bahadurpura Fly Over','08:03'),(337,13,8,'Zoo Park','08:04'),(338,13,9,'Tadbund','08:06'),(339,13,10,'Opp NPA','08:10'),(340,13,11,'College','08:50'),(341,14,1,'Rayadurgam Dhaba','07:30'),(342,14,2,'Darga','07:35'),(343,14,3,'OU Colony','07:40'),(344,14,4,'Panchavati Collony Arch','07:45'),(345,14,5,'Sampoorna Super Market','07:50'),(346,14,6,'Marichettu','07:50'),(347,14,7,'Lanco Hills','07:52'),(348,14,8,'Kanchi caf�','07:55'),(349,14,9,'Puppalaguda','07:57'),(350,14,10,'Narsingi','08:10'),(351,14,11,'Manchirevula','08:14'),(352,14,12,'College','08:50'),(353,15,1,'Gallexy','07:30'),(354,15,2,'Dilip Super Market','07:45'),(355,15,3,'Manikonda','07:50'),(356,15,4,'Andhra Bank','07:53'),(357,15,5,'Puppalaguda','08:00'),(358,15,6,'Narsingi','08:05'),(359,15,7,'TSPA Junction','08:10'),(360,15,8,'College','08:45'),(361,16,1,'Nalla Naga','07:50'),(362,16,2,'Lunger House','07:55'),(363,16,3,'Bapugat Bridge','07:57'),(364,16,4,'Tipu Khan Flyover','07:58'),(365,16,5,'ARMY School','08:00'),(366,16,6,'Bandlaguda','08:05'),(367,16,7,'Kalimandir','08:10'),(368,16,8,'College','08:45');
/*!40000 ALTER TABLE `bus_stops` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `club_members`
--

DROP TABLE IF EXISTS `club_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `club_members` (
  `id` int NOT NULL AUTO_INCREMENT,
  `club_id` int NOT NULL,
  `user_id` int NOT NULL,
  `joined_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_member` (`club_id`,`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `club_members`
--

LOCK TABLES `club_members` WRITE;
/*!40000 ALTER TABLE `club_members` DISABLE KEYS */;
INSERT INTO `club_members` VALUES (1,9,100,'2026-12-24 16:48:35');
/*!40000 ALTER TABLE `club_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `club_posts`
--

DROP TABLE IF EXISTS `club_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `club_posts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `club_id` int NOT NULL,
  `type` enum('Event','Contest','Announcement') NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text,
  `event_date` date DEFAULT NULL,
  `created_by` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `venue` varchar(160) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `club_id` (`club_id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `club_posts_ibfk_1` FOREIGN KEY (`club_id`) REFERENCES `clubs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `club_posts_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `club_posts`
--

LOCK TABLES `club_posts` WRITE;
/*!40000 ALTER TABLE `club_posts` DISABLE KEYS */;
INSERT INTO `club_posts` VALUES (1,2,'Event','Civista World','all are welcomed','2026-09-12',107,'2026-09-07 07:55:42',NULL);
/*!40000 ALTER TABLE `club_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clubs`
--

DROP TABLE IF EXISTS `clubs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clubs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `club_name` varchar(150) NOT NULL,
  `club_type` enum('Technical','Cultural') NOT NULL,
  `coordinator_id` int DEFAULT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `institution_id` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `club_name` (`club_name`),
  KEY `coordinator_id` (`coordinator_id`),
  CONSTRAINT `clubs_ibfk_1` FOREIGN KEY (`coordinator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clubs`
--

LOCK TABLES `clubs` WRITE;
/*!40000 ALTER TABLE `clubs` DISABLE KEYS */;
INSERT INTO `clubs` VALUES (1,'Elecsol Club','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(2,'Civista Club','Technical',37,'Welcome to Civista Club,\nmanaged by Mr. T. Kaushik Reddy','2026-09-07 05:35:47',1),(3,'Cybersync Club','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(4,'Machines Club','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(5,'Rosnes Club','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(6,'Student Developers Club','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(7,'Gaming Club','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(8,'Literature and Books Club','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(9,'Robotics Club','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(10,'Connect Club','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(11,'MUN Soc','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(12,'Science and Spirituality','Technical',NULL,NULL,'2026-09-07 05:35:47',1),(13,'Crew Capella','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(14,'Nrutya','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(15,'Fine Arts','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(16,'Abhinaya','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(17,'Capture Cliq','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(18,'Sports Club','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(19,'Otaku Club','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(20,'V-Chef','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(21,'Jouneyzia','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(22,'Eco-Star','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(23,'Vardhaman Unplugged','Cultural',NULL,NULL,'2026-09-07 05:35:47',1),(24,'Cine Club','Cultural',NULL,NULL,'2026-09-07 05:35:47',1);
/*!40000 ALTER TABLE `clubs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_registrations`
--

DROP TABLE IF EXISTS `event_registrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_registrations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `event_id` int NOT NULL,
  `user_id` int NOT NULL,
  `registered_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_reg` (`event_id`,`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_registrations`
--

LOCK TABLES `event_registrations` WRITE;
/*!40000 ALTER TABLE `event_registrations` DISABLE KEYS */;
INSERT INTO `event_registrations` VALUES (1,1,100,'2026-12-24 16:48:24'),(2,1,102,'2026-12-24 16:50:40');
/*!40000 ALTER TABLE `event_registrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `institution_id` int NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text,
  `category` enum('Fest','Guest Lecture','Placement','Workshop','Sports','Exam Notice','Other') DEFAULT 'Other',
  `venue` varchar(160) DEFAULT NULL,
  `event_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `organizer` varchar(160) DEFAULT NULL,
  `registration_open` tinyint(1) DEFAULT '1',
  `created_by` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_ev_inst_date` (`institution_id`,`event_date`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (1,1,'Web Development',NULL,'Workshop','3021','2026-12-29','09:20:00',NULL,'Srinivasulu Gogula',1,3,'2026-12-24 16:39:20');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faculty_availability`
--

DROP TABLE IF EXISTS `faculty_availability`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `faculty_availability` (
  `id` int NOT NULL AUTO_INCREMENT,
  `faculty_id` int NOT NULL,
  `status` enum('Available','In Class','In Meeting','Out of Office') DEFAULT 'Out of Office',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `note` varchar(160) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `faculty_id` (`faculty_id`),
  CONSTRAINT `faculty_availability_ibfk_1` FOREIGN KEY (`faculty_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faculty_availability`
--

LOCK TABLES `faculty_availability` WRITE;
/*!40000 ALTER TABLE `faculty_availability` DISABLE KEYS */;
INSERT INTO `faculty_availability` VALUES (1,2,'Available','2026-08-25 15:55:35',NULL),(2,3,'Available','2026-12-24 16:38:27','will be in Department at 3pm'),(3,4,'Out of Office','2026-09-03 17:14:34',NULL),(4,5,'Out of Office','2026-09-03 17:14:34',NULL),(5,6,'Out of Office','2026-09-03 17:14:34',NULL),(6,7,'Out of Office','2026-09-03 17:14:34',NULL),(7,8,'Out of Office','2026-09-03 17:14:34',NULL),(8,9,'Out of Office','2026-09-03 17:14:34',NULL),(9,10,'Out of Office','2026-09-03 17:14:34',NULL),(10,11,'Out of Office','2026-09-03 17:14:34',NULL),(11,12,'Out of Office','2026-09-03 17:14:34',NULL),(12,13,'Out of Office','2026-09-03 17:14:34',NULL),(13,14,'Out of Office','2026-09-03 17:14:34',NULL),(14,15,'Out of Office','2026-09-03 17:14:34',NULL),(15,16,'Out of Office','2026-09-03 17:14:34',NULL),(16,17,'Out of Office','2026-09-03 17:14:34',NULL),(17,18,'Out of Office','2026-09-03 17:14:34',NULL),(18,19,'Out of Office','2026-09-03 17:14:34',NULL),(19,20,'Out of Office','2026-09-03 17:14:34',NULL),(20,21,'Out of Office','2026-09-03 17:14:34',NULL),(21,22,'Out of Office','2026-09-03 17:14:34',NULL),(22,23,'Out of Office','2026-09-03 17:14:34',NULL),(23,24,'Out of Office','2026-09-03 17:14:34',NULL),(24,25,'Out of Office','2026-09-03 17:14:34',NULL),(25,26,'Out of Office','2026-09-03 17:14:34',NULL),(26,27,'Out of Office','2026-09-03 17:14:34',NULL),(27,28,'Out of Office','2026-09-03 17:14:34',NULL),(28,29,'Out of Office','2026-09-03 17:14:34',NULL),(29,30,'Out of Office','2026-09-03 17:14:34',NULL),(30,31,'Out of Office','2026-09-03 17:14:34',NULL),(31,32,'Out of Office','2026-09-03 17:14:34',NULL),(32,33,'Out of Office','2026-09-03 17:14:34',NULL),(33,34,'Out of Office','2026-09-03 17:14:34',NULL),(34,35,'Out of Office','2026-09-03 17:14:34',NULL),(35,36,'Out of Office','2026-09-03 17:14:34',NULL),(36,37,'Out of Office','2026-09-03 17:14:34',NULL);
/*!40000 ALTER TABLE `faculty_availability` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `id` int NOT NULL AUTO_INCREMENT,
  `institution_id` int NOT NULL,
  `category` enum('Facilities','Academics','Transport','Canteen','Safety','Other') DEFAULT 'Other',
  `message` text NOT NULL,
  `is_anonymous` tinyint(1) DEFAULT '1',
  `submitted_by` int DEFAULT NULL,
  `status` enum('New','Reviewed','Actioned') DEFAULT 'New',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
INSERT INTO `feedback` VALUES (1,1,'Transport','New links of the bus routes aren\'t updated',1,NULL,'New','2026-12-24 16:49:18');
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `institutions`
--

DROP TABLE IF EXISTS `institutions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `institutions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `slug` varchar(60) NOT NULL,
  `name` varchar(180) NOT NULL,
  `short_name` varchar(60) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  `accent_color` varchar(9) DEFAULT '#8C2F39',
  `email_domains` varchar(400) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `institutions`
--

LOCK TABLES `institutions` WRITE;
/*!40000 ALTER TABLE `institutions` DISABLE KEYS */;
INSERT INTO `institutions` VALUES (1,'vardhaman','Vardhaman College of Engineering','VCE','Shamshabad','Telangana','https://www.vardhaman.org',NULL,'#8C2F39','vardhaman.org,student.vardhaman.org',1,'2026-09-20 15:44:59');
/*!40000 ALTER TABLE `institutions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lost_found_items`
--

DROP TABLE IF EXISTS `lost_found_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lost_found_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `institution_id` int NOT NULL,
  `kind` enum('Lost','Found') NOT NULL,
  `item_name` varchar(160) NOT NULL,
  `category` varchar(80) DEFAULT NULL,
  `location` varchar(160) DEFAULT NULL,
  `occurred_on` date DEFAULT NULL,
  `description` text,
  `contact_info` varchar(160) DEFAULT NULL,
  `status` enum('Open','Claimed','Closed') DEFAULT 'Open',
  `reported_by` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_lf_inst` (`institution_id`,`kind`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lost_found_items`
--

LOCK TABLES `lost_found_items` WRITE;
/*!40000 ALTER TABLE `lost_found_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `lost_found_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maintenance_requests`
--

DROP TABLE IF EXISTS `maintenance_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maintenance_requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `reported_by` int NOT NULL,
  `category` enum('Electrical','Furniture','Internet','Cleaning','Water','Other') NOT NULL,
  `location` varchar(150) NOT NULL,
  `room_number` varchar(50) DEFAULT NULL,
  `description` text NOT NULL,
  `priority` enum('Low','Medium','High') DEFAULT 'Medium',
  `status` enum('Pending','In Progress','Completed') DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `institution_id` int NOT NULL DEFAULT '1',
  `admin_note` varchar(400) DEFAULT NULL,
  `resolved_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `reported_by` (`reported_by`),
  CONSTRAINT `maintenance_requests_ibfk_1` FOREIGN KEY (`reported_by`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maintenance_requests`
--

LOCK TABLES `maintenance_requests` WRITE;
/*!40000 ALTER TABLE `maintenance_requests` DISABLE KEYS */;
INSERT INTO `maintenance_requests` VALUES (1,103,'Electrical','IT Block, 2nd Floor','IT-204','Ceiling fan not working, its very hot in class','High','Completed','2026-09-04 05:43:49','2026-09-07 05:49:52',1,NULL,NULL),(2,47,'Water','Ground Floor 3rd block',NULL,'As it is summer, and the cooler in water filters isn\'t working, kindly check it\n','High','Pending','2026-12-25 18:32:26','2026-12-25 18:32:26',1,NULL,NULL),(3,63,'Other','seminar hall ','3005','Internet broadband is less in the room, as there is hackathon helding in that room next week , kindly increase the speed on that particular day.','High','Pending','2026-12-25 18:39:43','2026-12-25 18:39:43',1,NULL,NULL);
/*!40000 ALTER TABLE `maintenance_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `faculty_id` int NOT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `content` text NOT NULL,
  `status` enum('Pending','Read','Answered') DEFAULT 'Pending',
  `reply` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `replied_at` timestamp NULL DEFAULT NULL,
  `institution_id` int NOT NULL DEFAULT '1',
  `read_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  KEY `faculty_id` (`faculty_id`),
  CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`faculty_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,103,3,'Project Guidance','Sir, I wanted to ask about the CampusHub project scope for the DS course. When are you free to discuss?','Answered','Come to my cabin tomorrow at 11 AM, we can discuss the scope then.','2026-09-03 17:24:19','2026-09-04 05:30:12',1,NULL),(2,101,23,'picchi','mam naaku picchi pattindi\n','Pending',NULL,'2026-09-11 08:55:48',NULL,1,NULL);
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `id` int NOT NULL AUTO_INCREMENT,
  `room_number` varchar(50) NOT NULL,
  `room_type` enum('Classroom','Seminar Hall','Lab','Meeting Room') NOT NULL,
  `capacity` int DEFAULT NULL,
  `building` varchar(100) DEFAULT NULL,
  `institution_id` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `room_number` (`room_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('student','faculty','admin') NOT NULL,
  `department` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_checked_notifications` timestamp NULL DEFAULT NULL,
  `institution_id` int NOT NULL DEFAULT '1',
  `roll_number` varchar(40) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `failed_login_attempts` int NOT NULL DEFAULT '0',
  `locked_until` datetime DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=246 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Kruthi Test','kruthi@test.com','$2b$10$S.xs5MLr7o.r56Sx/Al9l.R97xdvQX3fWMGqLDutAZgByFxt6O85W','student',NULL,'2026-08-25 15:36:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(2,'Dr Rao','rao@vardhaman.org','$2b$10$XLHQICqgTd.06ArI3PA1euI5RbIQLz9F.StFKCVA5/Ytd1VUs1glO','faculty','CSE','2026-08-25 15:55:11',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(3,'Srinivasulu Gogula','srinivasulu.gogula@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,'2026-12-24 22:07:44'),(4,'Ganesh Bhaiyya Regulwar','ganesh.bhaiyya.regulwar@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(5,'B K Madhavi','b.k.madhavi@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(6,'Munipala Ramesh','munipala.ramesh@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(7,'Vivek Kulkarni','vivek.kulkarni@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(8,'E. Ravi Kumar','e.ravi.kumar@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(9,'K Nikhila','k.nikhila@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(10,'L Sunitha','l.sunitha@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(11,'Sameera Khan','sameera.khan@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(12,'Ruqsar Zaitoon','ruqsar.zaitoon@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(13,'K. Anvesh','k.anvesh@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(14,'P Swetha','p.swetha@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(15,'Farhana Begum','farhana.begum@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(16,'K Venkatesh','k.venkatesh@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(17,'s. Yadla Sunanda','s.yadla.sunanda@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(18,'B Swapna','b.swapna@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(19,'K Santosh Kumar','k.santosh.kumar@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(20,'S Satheesh Kumar','s.satheesh.kumar@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(21,'Ch. Danalaxmi','ch.danalaxmi@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(22,'Asma Begum','asma.begum@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(23,'A Rajitha','a.rajitha@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(24,'Nirmal Keshari Swain','nirmal.keshari.swain@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(25,'Vinayak G Biradar','vinayak.g.biradar@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(26,'M Yugandhar','m.yugandhar@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(27,'Swati Singh','swati.singh@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(28,'T Prashanthi','t.prashanthi@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(29,'Sumaiya SK','sumaiya.sk@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(30,'Shobanbabu R.J.','shobanbabu.rj@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(31,'P. Dastagiri Reddy','p.dastagiri.reddy@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(32,'s.Shruthi S Soma','sshruthi.s.soma@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(33,'s. M. Vijitha','s.m.vijitha@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(34,'K. Vijay Prakash Reddy','k.vijay.prakash.reddy@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(35,'D. Rama Devi','d.rama.devi@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(36,'K. Mahesh Kumar','k.mahesh.kumar@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(37,'T. Kaushik Reddy','t.kaushik.reddy@vardhaman.org','$2b$10$9DpC06UQbIDpdDtAwCO/ceguaP/kLyAoK/b6xFmbpf.e2SNNBZFru','faculty','IT','2026-09-03 17:14:34',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(38,'Acha Jyothika','24881A12C8@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(39,'Akshat Bhatnagar','24881A12C9@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(40,'Anireddy Anugnya Reddy','24881A12D0@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(41,'Arijala Nithisha Reddy','24881A12D1@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(42,'Bandameedi Chandravardhan','24881A12D2@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(43,'Bysani Kshema','24881A12D3@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(44,'Chatla Sunnith','24881A12D4@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(45,'Chigirintha Honey Reddy','24881A12D5@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(46,'Chithari Vignesh','2488A12D6@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(47,'Darapuneni Jyoshnasri','24881A12D7@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,'2026-12-25 23:59:19'),(48,'Dasarla Akshitha','24881A12D8@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(49,'Dubbaka Abhinay','24881A12D9@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(50,'Dugyala Sahasrara','24881A12E0@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(51,'Gaini Vinay Kumar','24881A12E1@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(52,'Geesa Shiva Balaji','24881A12E3@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(53,'Golla Abhilash','24881A12E4@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(54,'Gullapalli Pradeep Akilesh','24881A12E5@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(55,'Gummadi Hanisha','24881A12E6@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(56,'Hanumanthula Abhilash Goud','24881A12E7@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(57,'Harshit Kumar Gudla','24881A12E8@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35','2026-12-24 16:40:19',1,NULL,NULL,0,1,0,NULL,'2026-12-24 22:10:02'),(58,'K Jyothi','24881A12E9@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(59,'K Vishnu Vardhan','24881A12F0@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(60,'Kakaraparthi Gandi Ganesh','24881A12F1@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(61,'Kanike Sreevalli','24881A12F2@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(62,'Kankanti Kavya Sree','24881A12F3@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(63,'Kethavath Santhosh','24881A12F4@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,'2026-12-26 00:03:15'),(64,'Khammam Yakshitha','24881A12F5@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(65,'Komari Prathik Kumar','24881A12F6@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(66,'Korra Ganesh','24881A12F7@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(67,'Kurva Mallesh','24881A12F8@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(68,'Lahari Madaramoni','24881A12F9@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(69,'Lingampally Pranavi','24881A12G0@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(70,'Manchukonda Dheeraj','24881A12G1@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(71,'Modi Vamshi  Vardhan','24881A12G2@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(72,'Modusu Vasavi','24881A12G3@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(73,'Mukiri Aparna','24881A12G4@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(74,'Murari Shetti Anirudh','24881A12G5@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(75,'Narla Shiva Shankar','24881A12G6@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(76,'Neeli Maniraj','24881A12G7@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(77,'Neerati Bhanu Prasad','24881A12G8@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(78,'Pattem Guru Dharani Krushna','24881A12G9@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(79,'Rajula Shiva','24881A12H0@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(80,'Ramaswamy Venugopal Reddy','24881A12H1@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(81,'Rayapuri Charan','24881A12H2@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(82,'Saddi Amulya Reddy','24881A12H3@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(83,'Seelam Sindhu Reddy','24881A12H4@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(84,'Shankarampet Manudeep Reddy','24881A12H5@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(85,'Sirigiri Shashikumar','24881A12H6@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(86,'Tanguturi Dattathreya','24881A12H7@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(87,'Tatineni Sai Geethika','24881A12H8@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(88,'Tippani Akhil Reddy','24881A12H9@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(89,'Tumma Krishna Chandra','24881A12J0@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(90,'Upper Yashaswini','24881A12J1@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(91,'Vadlakonda Mayuri','24881A12J3@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(92,'Vadthya Vennela','24881A12J4@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(93,'Vaishnavi Tiwari','24881A12J5@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(94,'Vasa Nikitha','24881A12J6@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(95,'Vedire Bhavya','24881A12J7@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(96,'Velagapalli Merlyn','24881A12J8@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(97,'Vittedi Chakri','24881A12J9@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(98,'Yambari Avinash','24881A12K0@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(99,'Angala Abhinaya','25885A1215@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(100,'Borra Karthik','25885A1216@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35','2026-12-24 16:48:19',1,NULL,NULL,0,1,0,NULL,'2026-12-24 22:18:13'),(101,'Devu Akshaya','25885A1217@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(102,'Gouda Bhavani','25885A1218@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35','2026-12-24 16:50:30',1,NULL,NULL,0,1,0,NULL,'2026-12-24 22:19:57'),(103,'Rudroju Sai Kruthi','25885A1219@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35','2026-09-12 08:15:49',1,NULL,NULL,0,1,5,'2026-12-24 22:27:51','2026-09-23 13:09:24'),(104,'Vinay Kumar Bommoju','25885A1220@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(105,'K Bhanu Deepak','23881A12F8@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(106,'M Sai Koushik','23881A1235@student.vardhaman.org','$2b$10$W3BLL/ze.mZuOZwa2IX/luFobYCKwanxusSJSBKixF9UpiBzsHyBK','student','IT','2026-09-03 17:14:35',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(107,'Admin','admin@vardhaman.org','$2b$12$G9nykewhRb334VwJAOo3EuX8ag1l5py6v5U/glGabEZFfrWqDfgLe','admin',NULL,'2026-09-04 05:42:54',NULL,1,NULL,NULL,0,1,0,NULL,'2026-12-26 00:09:53'),(108,'Allapuram Abhignya Reddy','24881A1201@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(109,'Amgoth Lokesh','24881A1202@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(110,'Aniket Samanta','24881A1203@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(111,'Ansar','24881A1204@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(112,'Anushka Sugandhi','24881A1205@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(113,'Atakula Hasini','24881A1206@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(114,'B Sai Charan Reddy','24881A1207@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(115,'Baddepaka Vijay','24881A1208@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(116,'Bala Vamshi Krishna','24881A1209@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(117,'Banda Sushmitha','24881A1210@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(118,'Bandi Pooja Sri','24881A1211@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(119,'Barla Sathya Charan','24881A1212@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(120,'Baswa Vignesh','24881A1213@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(121,'Bejjarapu Shivasai Vivek','24881A1214@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(122,'Bhukya Lokesh Naik','24881A1215@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(123,'Burra Manish Goud','24881A1216@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(124,'Caleb Ruhan Dawson','24881A1217@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(125,'Chenna Naveen Kumar','24881A1218@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(126,'Derangula Kiran Sairam Teja','24881A1219@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(127,'Dharavath Srikanth','24881A1220@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(128,'Engle Shivaji','24881A1221@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(129,'Gankidi Vishnuvardhan Reddy','24881A1222@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(130,'Gattu Rithvik','24881A1223@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(131,'Gondela Madhuri','24881A1224@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(132,'Gondi Manasvi Reddy','24881A1225@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(133,'Gudapureddy Venkata Suseel Kumar Reddy','24881A1226@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(134,'Guduru Sidharth Reddy','24881A1227@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(135,'Kappala Sai Ganesh','24881A1228@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(136,'Kasthuri Purushotham','24881A1229@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(137,'Katla Akshara','24881A1230@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(138,'Kavali Sai  Manoj Kumar','24881A1231@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(139,'Kethavath Sandhya','24881A1232@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(140,'Kodam Tejaswi','24881A1233@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(141,'Kokku Arun','24881A1234@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(142,'Komatireddy Bhavani','24881A1235@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(143,'Kona Varshit Ram','24881A1236@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(144,'Kukkali Varshitha','24881A1237@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(145,'Kummari Pallavi','24881A1238@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(146,'Kummari Varunsandesh','24881A1239@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(147,'Kushangala Siddharth','24881A1240@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(148,'Maheshwaram Harishankar Chary','24881A1241@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(149,'Manchala Uday Kumar','24881A1242@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(150,'Mittapally Vinuthna','24881A1243@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(151,'Mohammed Farhan Arshad','24881A1244@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(152,'Mohammed Maaz Arfaat','24881A1245@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(153,'Mudavath Kavitha','24881A1246@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(154,'Pajjuri Bhavishya','24881A1247@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(155,'Palreddy Sahithi','24881A1248@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(156,'Parvathala Akshith Kumar','24881A1249@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(157,'Patllolla Harshitha Reddy','24881A1250@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(158,'Patlolla Rishitha Reddy','24881A1251@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(159,'Pole Raviteja','24881A1252@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(160,'Rangineni Pavani','24881A1253@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(161,'Reddy Harika','24881A1254@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(162,'Sada Harshith Reddy','24881A1255@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(163,'Sanem   Rithisha','24881A1256@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(164,'Siddamshetty Sai Teja','24881A1257@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(165,'Surasani Srinidhi','24881A1259@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(166,'Vakkala Sunil','24881A1260@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(167,'Vardhan Vanga','24881A1261@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(168,'Vuna Mythri','24881A1262@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(169,'Yamala Yaswanth Sai','24881A1263@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(170,'Yepuru Cherish','24881A1264@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(171,'Bhuneti Venu Gopal Goud','25885A1201@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(172,'Burugu Yashwanth','25885A1202@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(173,'Dubala Siddartha','25885A1203@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(174,'E Lavan Kumar Naidu','25885A1204@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(175,'Pullagurala Pooja Reddy','25885A1205@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(176,'Ramatenki Raghuveer','25885A1206@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(177,'S Karthik','25885A1207@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(178,'Addula Prathika Reddy','24881A1265@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(179,'Aili Rajesh','24881A1266@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(180,'Alakanti Varsha','24881A1267@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(181,'Apuri Shivani','24881A1269@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(182,'Ayman Nijamuddeen','24881A1270@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(183,'B Gayathri','24881A1271@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(184,'Baikani Akshitha','24881A1272@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(185,'Banda Supritha','24881A1273@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(186,'Bandlamudi Pavani','24881A1274@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(187,'Bantrapu Mahesh Goud','24881A1275@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(188,'Barre Chiranjeevi','24881A1276@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(189,'Bathuka Naveen','24881A1277@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(190,'Battu Sri Mani Harika','24881A1278@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(191,'Bayolla Sai Keerthan','24881A1279@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(192,'Boinipelli Rakshith Rao','24881A1280@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(193,'Bojjireddy Aravind Reddy','24881A1281@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(194,'Chakali Yamini','24881A1282@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(195,'Chanda Bhargavi','24881A1283@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(196,'Charaka Amulya','24881A1284@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(197,'Cheeti Keerthana','24881A1285@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(198,'Chilamakuri Haneesh Balaji','24881A1286@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(199,'Chintamaduka Ashish','24881A1287@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(200,'Doma Shashank','24881A1288@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(201,'Dunde Archana','24881A1289@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(202,'Gudimalla Rohith','24881A1290@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(203,'Jabbu Amulya','24881A1291@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(204,'Jai Aditya Varikuti','24881A1292@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(205,'Jayarapu Gouthami','24881A1293@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(206,'Kakkireni Deekshitha','24881A1294@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(207,'Kalakada Theekshitha','24881A1295@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(208,'Kallem Sahasra','24881A1296@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(209,'Kiladi Shiva Prasanna','24881A1297@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(210,'Kondapally Srikar','24881A1298@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(211,'Lonavath Nandini','24881A1299@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(212,'Manchiryala Rushi Chandra','24881A12A0@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(213,'Mandhula Nikhitha','24881A12A1@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(214,'Maram Dhanush Reddy','24881A12A2@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(215,'Merugu Akhila','24881A12A3@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(216,'Merugu Ramalyacharmiyana','24881A12A4@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(217,'Mir Owaiseuddin Baseer','24881A12A5@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(218,'Mohammed Affaan','24881A12A6@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(219,'Murthati Japaraju','24881A12A7@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(220,'Muthe Sathwik Varma','24881A12A8@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(221,'Mylarishetty Vishal','24881A12A9@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(222,'Nadikuda Sathish','24881A12B0@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(223,'Nenavath Swapna','24881A12B1@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(224,'Oggu Santhosh','24881A12B2@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(225,'Pagadala Harsha Vardhan Sai','24881A12B3@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(226,'Pakala Sanjana','24881A12B4@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(227,'Pakide Ram Charan','24881A12B5@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(228,'Perugu Hema Priya','24881A12B6@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(229,'Podugu Chetan Kumar','24881A12B7@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(230,'Prasadam Sreevarsha','24881A12B8@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(231,'Rathod Sanjeev','24881A12B9@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(232,'Somi Reddy Hareeshwar Reddy','24881A12C0@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(233,'Thalari Goutham','24881A12C1@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(234,'Thudi Sampath Kumar','24881A12C2@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(235,'Vadla Basvaraj','24881A12C4@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(236,'Vangeti Likithnandan','24881A12C5@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(237,'Voruganti Rahul','24881A12C6@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(238,'Yendapally Advitha','24881A12C7@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(239,'Chagonda Poojitha','25885A1208@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(240,'Karugam Vaishnavi','25885A1209@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(241,'Kummari Arun Kumar','25885A1210@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(242,'Nadkuda Raghavi','25885A1211@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(243,'Sanpangi Manoj','25885A1212@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(244,'Shaik Sameer','25885A1213@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL),(245,'Vallapudasu Sneha','25885A1214@student.vardhaman.org','$2b$10$GZgL/cPmxlX4tKVSmXScwuwMd2hsvUPIc1KIlEJeu0m4SQMItdb32','student','IT','2026-09-04 07:38:00',NULL,1,NULL,NULL,0,1,0,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-26 23:43:10
