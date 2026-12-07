-- MySQL dump 10.13  Distrib 8.0.39, for Win64 (x86_64)
--
-- Host: localhost    Database: seasons
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `alaska`
--

DROP TABLE IF EXISTS `alaska`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alaska` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alaska`
--

LOCK TABLES `alaska` WRITE;
/*!40000 ALTER TABLE `alaska` DISABLE KEYS */;
INSERT INTO `alaska` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `alaska` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `argentina`
--

DROP TABLE IF EXISTS `argentina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `argentina` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `argentina`
--

LOCK TABLES `argentina` WRITE;
/*!40000 ALTER TABLE `argentina` DISABLE KEYS */;
INSERT INTO `argentina` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `argentina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `austria`
--

DROP TABLE IF EXISTS `austria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `austria` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `austria`
--

LOCK TABLES `austria` WRITE;
/*!40000 ALTER TABLE `austria` DISABLE KEYS */;
INSERT INTO `austria` VALUES ('Winter','It would generally cover a period from November To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `austria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bahamanas`
--

DROP TABLE IF EXISTS `bahamanas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bahamanas` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bahamanas`
--

LOCK TABLES `bahamanas` WRITE;
/*!40000 ALTER TABLE `bahamanas` DISABLE KEYS */;
INSERT INTO `bahamanas` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `bahamanas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bali`
--

DROP TABLE IF EXISTS `bali`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bali` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bali`
--

LOCK TABLES `bali` WRITE;
/*!40000 ALTER TABLE `bali` DISABLE KEYS */;
INSERT INTO `bali` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `bali` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `belgium`
--

DROP TABLE IF EXISTS `belgium`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `belgium` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `belgium`
--

LOCK TABLES `belgium` WRITE;
/*!40000 ALTER TABLE `belgium` DISABLE KEYS */;
INSERT INTO `belgium` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `belgium` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `boston`
--

DROP TABLE IF EXISTS `boston`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `boston` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boston`
--

LOCK TABLES `boston` WRITE;
/*!40000 ALTER TABLE `boston` DISABLE KEYS */;
INSERT INTO `boston` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `boston` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brazil`
--

DROP TABLE IF EXISTS `brazil`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brazil` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brazil`
--

LOCK TABLES `brazil` WRITE;
/*!40000 ALTER TABLE `brazil` DISABLE KEYS */;
INSERT INTO `brazil` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `brazil` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brisbane`
--

DROP TABLE IF EXISTS `brisbane`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brisbane` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brisbane`
--

LOCK TABLES `brisbane` WRITE;
/*!40000 ALTER TABLE `brisbane` DISABLE KEYS */;
INSERT INTO `brisbane` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `brisbane` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `california`
--

DROP TABLE IF EXISTS `california`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `california` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `california`
--

LOCK TABLES `california` WRITE;
/*!40000 ALTER TABLE `california` DISABLE KEYS */;
INSERT INTO `california` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `california` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `canada`
--

DROP TABLE IF EXISTS `canada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `canada` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `canada`
--

LOCK TABLES `canada` WRITE;
/*!40000 ALTER TABLE `canada` DISABLE KEYS */;
INSERT INTO `canada` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `canada` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chicago`
--

DROP TABLE IF EXISTS `chicago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chicago` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chicago`
--

LOCK TABLES `chicago` WRITE;
/*!40000 ALTER TABLE `chicago` DISABLE KEYS */;
INSERT INTO `chicago` VALUES ('Winter','It would generally cover a period from December To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `chicago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chile`
--

DROP TABLE IF EXISTS `chile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chile` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chile`
--

LOCK TABLES `chile` WRITE;
/*!40000 ALTER TABLE `chile` DISABLE KEYS */;
INSERT INTO `chile` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `chile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `china`
--

DROP TABLE IF EXISTS `china`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `china` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `china`
--

LOCK TABLES `china` WRITE;
/*!40000 ALTER TABLE `china` DISABLE KEYS */;
INSERT INTO `china` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `china` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colombia`
--

DROP TABLE IF EXISTS `colombia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colombia` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colombia`
--

LOCK TABLES `colombia` WRITE;
/*!40000 ALTER TABLE `colombia` DISABLE KEYS */;
INSERT INTO `colombia` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `colombia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `costarica`
--

DROP TABLE IF EXISTS `costarica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `costarica` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `costarica`
--

LOCK TABLES `costarica` WRITE;
/*!40000 ALTER TABLE `costarica` DISABLE KEYS */;
INSERT INTO `costarica` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `costarica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `croatia`
--

DROP TABLE IF EXISTS `croatia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `croatia` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `croatia`
--

LOCK TABLES `croatia` WRITE;
/*!40000 ALTER TABLE `croatia` DISABLE KEYS */;
INSERT INTO `croatia` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `croatia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cuba`
--

DROP TABLE IF EXISTS `cuba`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cuba` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cuba`
--

LOCK TABLES `cuba` WRITE;
/*!40000 ALTER TABLE `cuba` DISABLE KEYS */;
INSERT INTO `cuba` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `cuba` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dc`
--

DROP TABLE IF EXISTS `dc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dc` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dc`
--

LOCK TABLES `dc` WRITE;
/*!40000 ALTER TABLE `dc` DISABLE KEYS */;
INSERT INTO `dc` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `dc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `denmark`
--

DROP TABLE IF EXISTS `denmark`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `denmark` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `denmark`
--

LOCK TABLES `denmark` WRITE;
/*!40000 ALTER TABLE `denmark` DISABLE KEYS */;
INSERT INTO `denmark` VALUES ('Winter','It would generally cover a period from December To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `denmark` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dubai`
--

DROP TABLE IF EXISTS `dubai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dubai` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dubai`
--

LOCK TABLES `dubai` WRITE;
/*!40000 ALTER TABLE `dubai` DISABLE KEYS */;
INSERT INTO `dubai` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `dubai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ecuador`
--

DROP TABLE IF EXISTS `ecuador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ecuador` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ecuador`
--

LOCK TABLES `ecuador` WRITE;
/*!40000 ALTER TABLE `ecuador` DISABLE KEYS */;
INSERT INTO `ecuador` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `ecuador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `egypt`
--

DROP TABLE IF EXISTS `egypt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `egypt` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `egypt`
--

LOCK TABLES `egypt` WRITE;
/*!40000 ALTER TABLE `egypt` DISABLE KEYS */;
INSERT INTO `egypt` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `egypt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `england`
--

DROP TABLE IF EXISTS `england`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `england` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `england`
--

LOCK TABLES `england` WRITE;
/*!40000 ALTER TABLE `england` DISABLE KEYS */;
INSERT INTO `england` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `england` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ethiopia`
--

DROP TABLE IF EXISTS `ethiopia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ethiopia` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ethiopia`
--

LOCK TABLES `ethiopia` WRITE;
/*!40000 ALTER TABLE `ethiopia` DISABLE KEYS */;
INSERT INTO `ethiopia` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `ethiopia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiji`
--

DROP TABLE IF EXISTS `fiji`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiji` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiji`
--

LOCK TABLES `fiji` WRITE;
/*!40000 ALTER TABLE `fiji` DISABLE KEYS */;
INSERT INTO `fiji` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `fiji` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `france`
--

DROP TABLE IF EXISTS `france`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `france` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `france`
--

LOCK TABLES `france` WRITE;
/*!40000 ALTER TABLE `france` DISABLE KEYS */;
INSERT INTO `france` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `france` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `germany`
--

DROP TABLE IF EXISTS `germany`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `germany` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `germany`
--

LOCK TABLES `germany` WRITE;
/*!40000 ALTER TABLE `germany` DISABLE KEYS */;
INSERT INTO `germany` VALUES ('Winter','It would generally cover a period from December To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `germany` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `goldcoast`
--

DROP TABLE IF EXISTS `goldcoast`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `goldcoast` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `goldcoast`
--

LOCK TABLES `goldcoast` WRITE;
/*!40000 ALTER TABLE `goldcoast` DISABLE KEYS */;
INSERT INTO `goldcoast` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `goldcoast` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `greece`
--

DROP TABLE IF EXISTS `greece`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `greece` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `greece`
--

LOCK TABLES `greece` WRITE;
/*!40000 ALTER TABLE `greece` DISABLE KEYS */;
INSERT INTO `greece` VALUES ('Winter','It would generally cover a period from November To March.'),('Spring','It would be from April To June.'),('Summer','It would be from July To August .'),('Autumn','It  would be from September To October ');
/*!40000 ALTER TABLE `greece` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hawaii`
--

DROP TABLE IF EXISTS `hawaii`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hawaii` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hawaii`
--

LOCK TABLES `hawaii` WRITE;
/*!40000 ALTER TABLE `hawaii` DISABLE KEYS */;
INSERT INTO `hawaii` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `hawaii` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hongkong`
--

DROP TABLE IF EXISTS `hongkong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hongkong` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hongkong`
--

LOCK TABLES `hongkong` WRITE;
/*!40000 ALTER TABLE `hongkong` DISABLE KEYS */;
INSERT INTO `hongkong` VALUES ('Winter','It would generally cover a period from December To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `hongkong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `india`
--

DROP TABLE IF EXISTS `india`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `india` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `india`
--

LOCK TABLES `india` WRITE;
/*!40000 ALTER TABLE `india` DISABLE KEYS */;
INSERT INTO `india` VALUES ('Winter','It would generally cover a period from December To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `india` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `indonesia`
--

DROP TABLE IF EXISTS `indonesia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `indonesia` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `indonesia`
--

LOCK TABLES `indonesia` WRITE;
/*!40000 ALTER TABLE `indonesia` DISABLE KEYS */;
INSERT INTO `indonesia` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To October .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `indonesia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `iran`
--

DROP TABLE IF EXISTS `iran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `iran` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `iran`
--

LOCK TABLES `iran` WRITE;
/*!40000 ALTER TABLE `iran` DISABLE KEYS */;
INSERT INTO `iran` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `iran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `israel`
--

DROP TABLE IF EXISTS `israel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `israel` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `israel`
--

LOCK TABLES `israel` WRITE;
/*!40000 ALTER TABLE `israel` DISABLE KEYS */;
INSERT INTO `israel` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `israel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `italy`
--

DROP TABLE IF EXISTS `italy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `italy` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `italy`
--

LOCK TABLES `italy` WRITE;
/*!40000 ALTER TABLE `italy` DISABLE KEYS */;
INSERT INTO `italy` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `italy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `japan`
--

DROP TABLE IF EXISTS `japan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `japan` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `japan`
--

LOCK TABLES `japan` WRITE;
/*!40000 ALTER TABLE `japan` DISABLE KEYS */;
INSERT INTO `japan` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `japan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kenya`
--

DROP TABLE IF EXISTS `kenya`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kenya` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kenya`
--

LOCK TABLES `kenya` WRITE;
/*!40000 ALTER TABLE `kenya` DISABLE KEYS */;
INSERT INTO `kenya` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `kenya` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kuwait`
--

DROP TABLE IF EXISTS `kuwait`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kuwait` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kuwait`
--

LOCK TABLES `kuwait` WRITE;
/*!40000 ALTER TABLE `kuwait` DISABLE KEYS */;
INSERT INTO `kuwait` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `kuwait` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `london`
--

DROP TABLE IF EXISTS `london`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `london` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `london`
--

LOCK TABLES `london` WRITE;
/*!40000 ALTER TABLE `london` DISABLE KEYS */;
INSERT INTO `london` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `london` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `losvegas`
--

DROP TABLE IF EXISTS `losvegas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `losvegas` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `losvegas`
--

LOCK TABLES `losvegas` WRITE;
/*!40000 ALTER TABLE `losvegas` DISABLE KEYS */;
INSERT INTO `losvegas` VALUES ('Winter','It would generally cover a period from December To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `losvegas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `madagascar`
--

DROP TABLE IF EXISTS `madagascar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `madagascar` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `madagascar`
--

LOCK TABLES `madagascar` WRITE;
/*!40000 ALTER TABLE `madagascar` DISABLE KEYS */;
INSERT INTO `madagascar` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `madagascar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `malaysia`
--

DROP TABLE IF EXISTS `malaysia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `malaysia` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `malaysia`
--

LOCK TABLES `malaysia` WRITE;
/*!40000 ALTER TABLE `malaysia` DISABLE KEYS */;
INSERT INTO `malaysia` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `malaysia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maldives`
--

DROP TABLE IF EXISTS `maldives`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maldives` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maldives`
--

LOCK TABLES `maldives` WRITE;
/*!40000 ALTER TABLE `maldives` DISABLE KEYS */;
INSERT INTO `maldives` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `maldives` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mauritius`
--

DROP TABLE IF EXISTS `mauritius`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mauritius` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mauritius`
--

LOCK TABLES `mauritius` WRITE;
/*!40000 ALTER TABLE `mauritius` DISABLE KEYS */;
INSERT INTO `mauritius` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `mauritius` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `melbourne`
--

DROP TABLE IF EXISTS `melbourne`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `melbourne` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `melbourne`
--

LOCK TABLES `melbourne` WRITE;
/*!40000 ALTER TABLE `melbourne` DISABLE KEYS */;
INSERT INTO `melbourne` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `melbourne` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mexico`
--

DROP TABLE IF EXISTS `mexico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mexico` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mexico`
--

LOCK TABLES `mexico` WRITE;
/*!40000 ALTER TABLE `mexico` DISABLE KEYS */;
INSERT INTO `mexico` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `mexico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `miami`
--

DROP TABLE IF EXISTS `miami`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `miami` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `miami`
--

LOCK TABLES `miami` WRITE;
/*!40000 ALTER TABLE `miami` DISABLE KEYS */;
INSERT INTO `miami` VALUES ('Winter','It would generally cover a period from November To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `miami` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `moroco`
--

DROP TABLE IF EXISTS `moroco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `moroco` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `moroco`
--

LOCK TABLES `moroco` WRITE;
/*!40000 ALTER TABLE `moroco` DISABLE KEYS */;
INSERT INTO `moroco` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To October .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `moroco` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nepal`
--

DROP TABLE IF EXISTS `nepal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nepal` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nepal`
--

LOCK TABLES `nepal` WRITE;
/*!40000 ALTER TABLE `nepal` DISABLE KEYS */;
INSERT INTO `nepal` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `nepal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nether`
--

DROP TABLE IF EXISTS `nether`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nether` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nether`
--

LOCK TABLES `nether` WRITE;
/*!40000 ALTER TABLE `nether` DISABLE KEYS */;
INSERT INTO `nether` VALUES ('Winter','It would generally cover a period from November To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `nether` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newyork`
--

DROP TABLE IF EXISTS `newyork`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newyork` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newyork`
--

LOCK TABLES `newyork` WRITE;
/*!40000 ALTER TABLE `newyork` DISABLE KEYS */;
INSERT INTO `newyork` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `newyork` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newzeland`
--

DROP TABLE IF EXISTS `newzeland`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newzeland` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newzeland`
--

LOCK TABLES `newzeland` WRITE;
/*!40000 ALTER TABLE `newzeland` DISABLE KEYS */;
INSERT INTO `newzeland` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `newzeland` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oman`
--

DROP TABLE IF EXISTS `oman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oman` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oman`
--

LOCK TABLES `oman` WRITE;
/*!40000 ALTER TABLE `oman` DISABLE KEYS */;
INSERT INTO `oman` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `oman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peru`
--

DROP TABLE IF EXISTS `peru`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `peru` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peru`
--

LOCK TABLES `peru` WRITE;
/*!40000 ALTER TABLE `peru` DISABLE KEYS */;
INSERT INTO `peru` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `peru` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portugal`
--

DROP TABLE IF EXISTS `portugal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portugal` (
  `season` varchar(30) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portugal`
--

LOCK TABLES `portugal` WRITE;
/*!40000 ALTER TABLE `portugal` DISABLE KEYS */;
INSERT INTO `portugal` VALUES ('Winter','It would generally cover a period from November To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `portugal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qatar`
--

DROP TABLE IF EXISTS `qatar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qatar` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qatar`
--

LOCK TABLES `qatar` WRITE;
/*!40000 ALTER TABLE `qatar` DISABLE KEYS */;
INSERT INTO `qatar` VALUES ('Winter','It would generally cover a period from December To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `qatar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sandiego`
--

DROP TABLE IF EXISTS `sandiego`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sandiego` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sandiego`
--

LOCK TABLES `sandiego` WRITE;
/*!40000 ALTER TABLE `sandiego` DISABLE KEYS */;
INSERT INTO `sandiego` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `sandiego` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `saudi`
--

DROP TABLE IF EXISTS `saudi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `saudi` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saudi`
--

LOCK TABLES `saudi` WRITE;
/*!40000 ALTER TABLE `saudi` DISABLE KEYS */;
INSERT INTO `saudi` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `saudi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `singapore`
--

DROP TABLE IF EXISTS `singapore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `singapore` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `singapore`
--

LOCK TABLES `singapore` WRITE;
/*!40000 ALTER TABLE `singapore` DISABLE KEYS */;
INSERT INTO `singapore` VALUES ('Winter','It would generally cover a period from December To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `singapore` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skorea`
--

DROP TABLE IF EXISTS `skorea`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `skorea` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skorea`
--

LOCK TABLES `skorea` WRITE;
/*!40000 ALTER TABLE `skorea` DISABLE KEYS */;
INSERT INTO `skorea` VALUES ('Winter','It would generally cover a period from December To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `skorea` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `spain`
--

DROP TABLE IF EXISTS `spain`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `spain` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `spain`
--

LOCK TABLES `spain` WRITE;
/*!40000 ALTER TABLE `spain` DISABLE KEYS */;
INSERT INTO `spain` VALUES ('Winter','It would generally cover a period from November To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `spain` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sweden`
--

DROP TABLE IF EXISTS `sweden`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sweden` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sweden`
--

LOCK TABLES `sweden` WRITE;
/*!40000 ALTER TABLE `sweden` DISABLE KEYS */;
INSERT INTO `sweden` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `sweden` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `switz`
--

DROP TABLE IF EXISTS `switz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `switz` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `switz`
--

LOCK TABLES `switz` WRITE;
/*!40000 ALTER TABLE `switz` DISABLE KEYS */;
INSERT INTO `switz` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `switz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sydney`
--

DROP TABLE IF EXISTS `sydney`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sydney` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sydney`
--

LOCK TABLES `sydney` WRITE;
/*!40000 ALTER TABLE `sydney` DISABLE KEYS */;
INSERT INTO `sydney` VALUES ('Winter','It would generally cover a period from December To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To December');
/*!40000 ALTER TABLE `sydney` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tanzania`
--

DROP TABLE IF EXISTS `tanzania`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tanzania` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tanzania`
--

LOCK TABLES `tanzania` WRITE;
/*!40000 ALTER TABLE `tanzania` DISABLE KEYS */;
INSERT INTO `tanzania` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `tanzania` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `thailand`
--

DROP TABLE IF EXISTS `thailand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `thailand` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thailand`
--

LOCK TABLES `thailand` WRITE;
/*!40000 ALTER TABLE `thailand` DISABLE KEYS */;
INSERT INTO `thailand` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `thailand` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `turkey`
--

DROP TABLE IF EXISTS `turkey`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `turkey` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turkey`
--

LOCK TABLES `turkey` WRITE;
/*!40000 ALTER TABLE `turkey` DISABLE KEYS */;
INSERT INTO `turkey` VALUES ('Winter','It would generally cover a period from December To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To November');
/*!40000 ALTER TABLE `turkey` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `uganda`
--

DROP TABLE IF EXISTS `uganda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uganda` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `uganda`
--

LOCK TABLES `uganda` WRITE;
/*!40000 ALTER TABLE `uganda` DISABLE KEYS */;
INSERT INTO `uganda` VALUES ('Winter','It would generally cover a period from November To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `uganda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vietnam`
--

DROP TABLE IF EXISTS `vietnam`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vietnam` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vietnam`
--

LOCK TABLES `vietnam` WRITE;
/*!40000 ALTER TABLE `vietnam` DISABLE KEYS */;
INSERT INTO `vietnam` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `vietnam` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zambia`
--

DROP TABLE IF EXISTS `zambia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zambia` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zambia`
--

LOCK TABLES `zambia` WRITE;
/*!40000 ALTER TABLE `zambia` DISABLE KEYS */;
INSERT INTO `zambia` VALUES ('Winter','It would generally cover a period from November To February.'),('Spring','It would be from March To May .'),('Summer','It would be from June To August .'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `zambia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zimbabwe`
--

DROP TABLE IF EXISTS `zimbabwe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zimbabwe` (
  `season` varchar(40) DEFAULT NULL,
  `timing` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zimbabwe`
--

LOCK TABLES `zimbabwe` WRITE;
/*!40000 ALTER TABLE `zimbabwe` DISABLE KEYS */;
INSERT INTO `zimbabwe` VALUES ('Winter','It would generally cover a period from November To February'),('Spring','It would be from March To May'),('Summer','It would be from June To August'),('Autumn','It  would be from September To October');
/*!40000 ALTER TABLE `zimbabwe` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-10-11 15:10:24
