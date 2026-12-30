-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: HOSPITAL_MANAGEMENT
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `HOSPITAL_MANAGEMENT`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `HOSPITAL_MANAGEMENT` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `HOSPITAL_MANAGEMENT`;

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `appointment_id` int NOT NULL,
  `patient_id` int DEFAULT NULL,
  `doctor_id` int DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  PRIMARY KEY (`appointment_id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `fk_appointment_department` (`department_id`),
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`),
  CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_id`),
  CONSTRAINT `fk_appointment_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (1,1,1,'2026-12-28','09:00:00',1,NULL),(2,2,2,'2026-12-28','09:30:00',1,NULL),(3,3,3,'2026-12-28','10:00:00',1,NULL),(4,4,4,'2026-12-28','10:30:00',0,NULL),(5,5,5,'2026-12-28','11:00:00',1,NULL),(6,6,6,'2026-12-29','09:00:00',1,NULL),(7,7,7,'2026-12-29','09:30:00',1,NULL),(8,8,8,'2026-12-29','10:00:00',0,NULL),(9,9,9,'2026-12-29','10:30:00',1,NULL),(10,10,10,'2026-12-29','11:00:00',1,NULL),(11,11,11,'2026-12-30','09:00:00',1,NULL),(12,12,12,'2026-12-30','09:30:00',0,NULL),(13,13,13,'2026-12-30','10:00:00',1,NULL),(14,14,14,'2026-12-30','10:30:00',1,NULL),(15,15,15,'2026-12-30','11:00:00',1,NULL),(16,16,16,'2026-12-31','09:00:00',0,NULL),(17,17,17,'2026-12-31','09:30:00',1,NULL),(18,18,18,'2026-12-31','10:00:00',1,NULL),(19,19,19,'2026-12-31','10:30:00',0,NULL),(20,20,20,'2026-12-31','11:00:00',1,NULL),(21,1,1,'2026-12-28','12:00:00',1,1),(22,2,2,'2026-12-29','14:00:00',1,2);
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `check_doctor_department` BEFORE INSERT ON `appointments` FOR EACH ROW BEGIN

    DECLARE doctor_dept INT;

    SELECT department_id
    INTO doctor_dept
    FROM doctors
    WHERE doctor_id = NEW.doctor_id;

    IF doctor_dept IS NULL OR doctor_dept <> NEW.department_id THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Doctor does not belong to the selected department';

    END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `create_default_bill` AFTER INSERT ON `appointments` FOR EACH ROW BEGIN

    INSERT INTO bill
    (appointment_id, amount, payment_mode, payment_status)
    VALUES
    (NEW.appointment_id, 1, 'UPI', 'Pending');

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `bill`
--

DROP TABLE IF EXISTS `bill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bill` (
  `bill_id` int NOT NULL AUTO_INCREMENT,
  `appointment_id` int DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `payment_mode` varchar(100) DEFAULT NULL,
  `payment_status` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`bill_id`),
  KEY `appointment_id` (`appointment_id`),
  CONSTRAINT `bill_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`appointment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bill`
--

LOCK TABLES `bill` WRITE;
/*!40000 ALTER TABLE `bill` DISABLE KEYS */;
INSERT INTO `bill` VALUES (1,1,2500,'UPI','Paid'),(2,2,1800,'Cash','Paid'),(3,3,5000,'Credit Card','Pending'),(4,4,1500,'UPI','Pending'),(5,5,3500,'Debit Card','Paid'),(6,6,4200,'Cash','Paid'),(7,7,2200,'UPI','Paid'),(8,8,3000,'Credit Card','Pending'),(9,9,1800,'Cash','Paid'),(10,10,6000,'UPI','Paid'),(11,11,2700,'Debit Card','Paid'),(12,12,4500,'UPI','Pending'),(13,13,1200,'Cash','Paid'),(14,14,3200,'Credit Card','Paid'),(15,15,5500,'UPI','Paid'),(16,16,2000,'Cash','Pending'),(17,17,3800,'Debit Card','Paid'),(18,18,2600,'UPI','Paid'),(19,19,4800,'Credit Card','Pending'),(20,20,1500,'Cash','Paid'),(21,21,2500,'UPI','Paid'),(22,22,1,'UPI','Pending');
/*!40000 ALTER TABLE `bill` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `validate_bill` BEFORE INSERT ON `bill` FOR EACH ROW BEGIN

    IF NEW.amount <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Bill amount must be greater than zero';

    END IF;

    IF NEW.payment_mode IS NULL
       OR NEW.payment_mode NOT IN ('Cash', 'Card', 'UPI') THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment mode. Allowed: Cash, Card, UPI';

    END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int NOT NULL,
  `department_name` varchar(100) NOT NULL,
  `location` text,
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'joint care','Vijayawada'),(2,'Neurology','Vijayawada'),(3,'Orthopedics','Guntur'),(4,'Pediatrics','Vijayawada'),(5,'Dermatology','Hyderabad'),(6,'Oncology','Visakhapatnam'),(7,'Gynecology','Vijayawada'),(8,'Emergency Medicine','Guntur'),(9,'General Medicine','Vijayawada'),(10,'General Surgery','Hyderabad'),(11,'Radiology','Visakhapatnam'),(12,'Anesthesiology','Vijayawada'),(13,'Ophthalmology','Guntur'),(14,'ENT','Vijayawada'),(15,'Urology','Hyderabad'),(16,'Nephrology','Visakhapatnam'),(17,'Psychiatry','Vijayawada'),(18,'Pulmonology','Guntur'),(19,'Dentistry','Vijayawada'),(20,'Physiotherapy','Hyderabad');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `doctor_id` int NOT NULL,
  `department_id` int DEFAULT NULL,
  `doctor_name` varchar(100) DEFAULT NULL,
  `specialization` varchar(150) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `experience` int DEFAULT NULL,
  PRIMARY KEY (`doctor_id`),
  UNIQUE KEY `phone` (`phone`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `doctors_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,1,'shiva','surgeon','9848082233',8),(2,2,'Dr. Priya Reddy','Clinical Neurology','9876500002',12),(3,3,'Dr. Suresh Kumar','Joint Replacement Surgery','9876500003',18),(4,4,'Dr. Anjali Rao','Child Healthcare','9876500004',10),(5,5,'Dr. Kiran Patel','Skin Specialist','9876500005',8),(6,6,'Dr. Meena Das','Medical Oncology','9876500006',14),(7,7,'Dr. Kavitha Reddy','Obstetrics and Gynecology','9876500007',11),(8,8,'Dr. Arjun Varma','Emergency Medicine','9876500008',9),(9,9,'Dr. Naveen Kumar','Internal Medicine','9876500009',13),(10,10,'Dr. Deepak Rao','General Surgery','9876500010',16),(11,11,'Dr. Swathi Nair','Diagnostic Radiology','9876500011',7),(12,12,'Dr. Mahesh Babu','Anesthesiology','9876500012',12),(13,13,'Dr. Divya Singh','Ophthalmology','9876500013',9),(14,14,'Dr. Ramesh Gupta','ENT Specialist','9876500014',14),(15,15,'Dr. Pavan Kumar','Urology','9876500015',10),(16,16,'Dr. Lakshmi Devi','Nephrology','9876500016',11),(17,17,'Dr. Sanjay Rao','Psychiatry','9876500017',8),(18,18,'Dr. Harish Reddy','Pulmonology','9876500018',13),(19,19,'Dr. Sneha Sharma','Dental Surgery','9876500019',6),(20,20,'Dr. Venkatesh Rao','Physiotherapy','9876500020',10);
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `prevent_doctor_delete` BEFORE DELETE ON `doctors` FOR EACH ROW BEGIN

    IF EXISTS (
        SELECT 1
        FROM appointments
        WHERE doctor_id = OLD.doctor_id
    ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot delete doctor: appointments are already associated with this doctor';

    END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `medicine`
--

DROP TABLE IF EXISTS `medicine`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicine` (
  `medicine_id` int NOT NULL,
  `manfacturer` varchar(150) DEFAULT NULL,
  `price` int DEFAULT NULL,
  `medicine_name` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`medicine_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicine`
--

LOCK TABLES `medicine` WRITE;
/*!40000 ALTER TABLE `medicine` DISABLE KEYS */;
INSERT INTO `medicine` VALUES (1,'Sun Pharmaceutical',120,'Paracetamol'),(2,'Cipla Limited',85,'Cetirizine'),(3,'Dr. Reddys Laboratories',250,'Amoxicillin'),(4,'Lupin Limited',150,'Ibuprofen'),(5,'Zydus Lifesciences',95,'Azithromycin'),(6,'Abbott India',180,'Pantoprazole'),(7,'Mankind Pharma',75,'Metformin'),(8,'Alkem Laboratories',220,'Omeprazole'),(9,'Torrent Pharmaceuticals',160,'Vitamin C'),(10,'Glenmark Pharmaceuticals',110,'Dolo 650'),(11,'Aurobindo Pharma',90,'Montelukast'),(12,'Intas Pharmaceuticals',200,'Aspirin'),(13,'Biocon Limited',350,'Atorvastatin'),(14,'IPCA Laboratories',130,'Diclofenac'),(15,'Emcure Pharmaceuticals',175,'Calcium Tablets'),(16,'Alembic Pharmaceuticals',105,'Levocetirizine'),(17,'Micro Labs',80,'ORS'),(18,'Natco Pharma',275,'Rabeprazole'),(19,'Pfizer Limited',300,'Folic Acid'),(20,'Johnson and Johnson',240,'Multivitamin');
/*!40000 ALTER TABLE `medicine` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient`
--

DROP TABLE IF EXISTS `patient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient` (
  `patient_id` int NOT NULL,
  `patient_name` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `phone` bigint DEFAULT NULL,
  `address` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`patient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient`
--

LOCK TABLES `patient` WRITE;
/*!40000 ALTER TABLE `patient` DISABLE KEYS */;
INSERT INTO `patient` VALUES (1,'Ramesh Kumar','Male',45,9876510001,'Benz Circle, Vijayawada'),(2,'Sita Devi','Female',32,9876510002,'Governorpet, Vijayawada'),(3,'Arjun Reddy','Male',28,9876510003,'Guntur, Andhra Pradesh'),(4,'Priya Sharma','Female',25,9876510004,'Moghalrajpuram, Vijayawada'),(5,'Kiran Kumar','Male',56,9876510005,'Hyderabad, Telangana'),(6,'Lakshmi Rao','Female',62,9876510006,'Eluru, Andhra Pradesh'),(7,'Venkatesh Babu','Male',38,9876510007,'Patamata, Vijayawada'),(8,'Anjali Reddy','Female',19,9876510008,'Tirupati, Andhra Pradesh'),(9,'Suresh Naidu','Male',50,9876510009,'Machilipatnam, Andhra Pradesh'),(10,'Divya Singh','Female',35,9876510010,'Visakhapatnam, Andhra Pradesh'),(11,'Mahesh Kumar','Male',42,9876510011,'Bhimavaram, Andhra Pradesh'),(12,'Kavitha Devi','Female',29,9876510012,'Nellore, Andhra Pradesh'),(13,'Naveen Rao','Male',31,9876510013,'Poranki, Vijayawada'),(14,'Swathi Reddy','Female',24,9876510014,'Guntur, Andhra Pradesh'),(15,'Prakash Sharma','Male',67,9876510015,'Rajahmundry, Andhra Pradesh'),(16,'Meena Kumari','Female',53,9876510016,'Kankipadu, Vijayawada'),(17,'Harish Varma','Male',40,9876510017,'Ongole, Andhra Pradesh'),(18,'Sneha Patel','Female',27,9876510018,'Hyderabad, Telangana'),(19,'Ravi Teja','Male',36,9876510019,'Gunadala, Vijayawada'),(20,'Pavani Devi','Female',48,9876510020,'Kakinada, Andhra Pradesh');
/*!40000 ALTER TABLE `patient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescription`
--

DROP TABLE IF EXISTS `prescription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prescription` (
  `prescription_id` int NOT NULL,
  `appointment_id` int DEFAULT NULL,
  `medicine_id` int DEFAULT NULL,
  `dosage` varchar(150) DEFAULT NULL,
  `duration` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`prescription_id`),
  KEY `appointment_id` (`appointment_id`),
  KEY `medicine_id` (`medicine_id`),
  CONSTRAINT `prescription_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`appointment_id`),
  CONSTRAINT `prescription_ibfk_2` FOREIGN KEY (`medicine_id`) REFERENCES `medicine` (`medicine_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescription`
--

LOCK TABLES `prescription` WRITE;
/*!40000 ALTER TABLE `prescription` DISABLE KEYS */;
INSERT INTO `prescription` VALUES (1,1,1,'1 tablet twice daily','5 days'),(2,2,2,'1 tablet once daily','7 days'),(3,3,3,'1 tablet twice daily','10 days'),(4,4,4,'1 tablet after meals','5 days'),(5,5,5,'1 tablet once daily','3 days'),(6,6,6,'1 tablet twice daily','7 days'),(7,7,7,'1 tablet three times daily','5 days'),(8,8,8,'1 tablet once daily','10 days'),(9,9,9,'1 tablet twice daily','5 days'),(10,10,10,'1 capsule once daily','7 days'),(11,11,11,'1 tablet after breakfast','5 days'),(12,12,12,'1 tablet twice daily','7 days'),(13,13,13,'1 tablet once daily','10 days'),(14,14,14,'1 tablet after meals','5 days'),(15,15,15,'1 capsule twice daily','7 days'),(16,16,16,'1 tablet once daily','5 days'),(17,17,17,'1 tablet twice daily','3 days'),(18,18,18,'1 tablet after dinner','7 days'),(19,19,19,'1 tablet once daily','5 days'),(20,20,20,'1 capsule twice daily','10 days'),(21,21,1,'2','5');
/*!40000 ALTER TABLE `prescription` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `validate_prescription` BEFORE INSERT ON `prescription` FOR EACH ROW BEGIN

    IF NEW.dosage IS NULL
       OR TRIM(NEW.dosage) = ''
       OR TRIM(NEW.dosage) NOT REGEXP '^[0-9]+([.][0-9]+)?$'
       OR CAST(NEW.dosage AS DECIMAL(10,2)) <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Dosage must be a positive numeric value';

    END IF;

    IF NEW.duration IS NULL
       OR TRIM(NEW.duration) = ''
       OR TRIM(NEW.duration) NOT REGEXP '^[0-9]+([.][0-9]+)?$'
       OR CAST(NEW.duration AS DECIMAL(10,2)) <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Duration must be a positive numeric value';

    END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff` (
  `staff_id` int NOT NULL,
  `department_id` int DEFAULT NULL,
  `staff_name` varchar(100) DEFAULT NULL,
  `designation` varchar(150) DEFAULT NULL,
  `phone` bigint DEFAULT NULL,
  PRIMARY KEY (`staff_id`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `staff_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,1,'Ravi Kumar','Senior Nurse',9876520001),(2,2,'Suresh Rao','Lab Technician',9876520002),(3,3,'Anil Kumar','Ward Assistant',9876520003),(4,4,'Priya Devi','Pediatric Nurse',9876520004),(5,5,'Lakshmi Reddy','Receptionist',9876520005),(6,6,'Kiran Kumar','Pharmacy Assistant',9876520006),(7,7,'Swathi Rao','Staff Nurse',9876520007),(8,8,'Mahesh Babu','Emergency Technician',9876520008),(9,9,'Divya Sharma','Medical Assistant',9876520009),(10,10,'Naveen Reddy','Surgical Assistant',9876520010),(11,11,'Harish Kumar','Radiology Technician',9876520011),(12,12,'Meena Devi','Anesthesia Technician',9876520012),(13,13,'Pavan Rao','Eye Care Assistant',9876520013),(14,14,'Kavitha Reddy','ENT Assistant',9876520014),(15,15,'Ramesh Naidu','Urology Assistant',9876520015),(16,16,'Sneha Patel','Dialysis Technician',9876520016),(17,17,'Arjun Varma','Counselor',9876520017),(18,18,'Venkatesh Rao','Respiratory Therapist',9876520018),(19,19,'Anjali Singh','Dental Assistant',9876520019),(20,20,'Prakash Kumar','Hospital Administrator',9876520020);
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-30  8:59:17
