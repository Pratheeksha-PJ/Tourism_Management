-- MySQL dump 10.13  Distrib 8.0.39, for Win64 (x86_64)
--
-- Host: localhost    Database: places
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
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alaska`
--

LOCK TABLES `alaska` WRITE;
/*!40000 ALTER TABLE `alaska` DISABLE KEYS */;
INSERT INTO `alaska` VALUES ('Alaska Native Heritage Center','₹1,162'),('Alaska Wildlife Conservation Center','₹2,076'),('Denali','₹1,245'),('Fountainhead Antique Auto Museum','₹2,491'),('Hubbard Glacier','₹4,983'),('Mendenhall Glacier Visitor Center','₹500'),('Tracy Arm Fjord','₹14,203'),('University of Alaska Museum of the North','₹1,162');
/*!40000 ALTER TABLE `alaska` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `argentina`
--

DROP TABLE IF EXISTS `argentina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `argentina` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `argentina`
--

LOCK TABLES `argentina` WRITE;
/*!40000 ALTER TABLE `argentina` DISABLE KEYS */;
INSERT INTO `argentina` VALUES ('Buenos Aires ','₹2,569'),('Buenos Aires province','₹2456'),('Mendoza province','₹3349'),('Parque Nacional Iberá','₹2679'),('Península Valdés','₹1129'),('Salta','₹1090'),('The Argentine Lake District','₹1489'),('The Pampas','₹1409');
/*!40000 ALTER TABLE `argentina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `austria`
--

DROP TABLE IF EXISTS `austria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `austria` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `austria`
--

LOCK TABLES `austria` WRITE;
/*!40000 ALTER TABLE `austria` DISABLE KEYS */;
INSERT INTO `austria` VALUES ('Albertina','₹2,252'),('Hallstatt','₹3,600'),('Historic centre of Vienna','₹1,387'),('Salzburg','₹2,522'),('Schönbrunn Palace','₹5,088'),('St. Stephen\'s Cathedral','₹1,388'),('The Hofburg','₹1,150'),('Zell am See','₹4,865');
/*!40000 ALTER TABLE `austria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bahamanas`
--

DROP TABLE IF EXISTS `bahamanas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bahamanas` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bahamanas`
--

LOCK TABLES `bahamanas` WRITE;
/*!40000 ALTER TABLE `bahamanas` DISABLE KEYS */;
INSERT INTO `bahamanas` VALUES ('Castaway cay','₹5690'),('Elbow Cay','₹4999'),('Grand Bahama','₹2,000'),('Harbour Island','₹2,900'),('Lucayan National Park','₹1,265'),('Pirates of Nassau','₹999'),('Ten Bay Beach ','₹2999'),('The Exumas','₹2,900');
/*!40000 ALTER TABLE `bahamanas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bali`
--

DROP TABLE IF EXISTS `bali`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bali` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bali`
--

LOCK TABLES `bali` WRITE;
/*!40000 ALTER TABLE `bali` DISABLE KEYS */;
INSERT INTO `bali` VALUES ('Kuta Beach','No specific entry'),('Mount Batur','No specific entry'),('Seminyak Beach','No specific entry'),('Tanah Lot Temple','₹300 - ₹400'),('Tegallalang Rice Terraces','₹50 - ₹100'),('Ubud Art Market','No specifc entry'),('Ubud Monkey Forest','₹400'),('Uluwatu Temple','₹150 - ₹250'),('Waterbom Bali','₹2,100 - ₹2,600');
/*!40000 ALTER TABLE `bali` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `belgium`
--

DROP TABLE IF EXISTS `belgium`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `belgium` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `belgium`
--

LOCK TABLES `belgium` WRITE;
/*!40000 ALTER TABLE `belgium` DISABLE KEYS */;
INSERT INTO `belgium` VALUES ('Adolphe Sax Statue','₹2,100'),('Bell Tower','₹1,577'),('Castle of Bouillon','₹1,683'),('Grand Place','No Fee'),('Historic Centre of Brugge','₹1,577'),('Hoge Kempen National Park','₹1,104'),('Les Galeries Royales Saint-Hubert','No Fee'),('Plantin Moretus museum','₹1,262');
/*!40000 ALTER TABLE `belgium` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `boston`
--

DROP TABLE IF EXISTS `boston`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `boston` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boston`
--

LOCK TABLES `boston` WRITE;
/*!40000 ALTER TABLE `boston` DISABLE KEYS */;
INSERT INTO `boston` VALUES ('Boston Public Garden','No Fee'),('Boston Public Library','No Fee'),('Faneuil Hall','No Fee'),('Fenway Park','No Fee'),('Freedom Trail','No Fee'),('Massachusetts State House','No Fee'),('Park Street Church','₹920'),('USS Constitution','No Fee');
/*!40000 ALTER TABLE `boston` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brazil`
--

DROP TABLE IF EXISTS `brazil`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brazil` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brazil`
--

LOCK TABLES `brazil` WRITE;
/*!40000 ALTER TABLE `brazil` DISABLE KEYS */;
INSERT INTO `brazil` VALUES ('Florianopolis','₹840'),('Foz do Iguacu','₹120'),('Manaus','₹8,359'),('Olinda','₹2,900'),('Parati','₹3,900'),('Recife','₹1,265'),('Rio de Janeiro','₹3,000'),('Salvador','₹1,200');
/*!40000 ALTER TABLE `brazil` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brisbane`
--

DROP TABLE IF EXISTS `brisbane`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brisbane` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brisbane`
--

LOCK TABLES `brisbane` WRITE;
/*!40000 ALTER TABLE `brisbane` DISABLE KEYS */;
INSERT INTO `brisbane` VALUES ('Brisbane Botanic Gardens Mount Coot-tha','No specific entry'),('Lone Pine Koala Sanctuary','₹2,600'),('Queensland Museum and Sciencentre','Free'),('River Cruise on the Brisbane River','₹1,350 - ₹1,900'),('South Bank Parklands','No specific entry'),('Story Bridge Adventure Climb','₹6,900');
/*!40000 ALTER TABLE `brisbane` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `california`
--

DROP TABLE IF EXISTS `california`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `california` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `california`
--

LOCK TABLES `california` WRITE;
/*!40000 ALTER TABLE `california` DISABLE KEYS */;
INSERT INTO `california` VALUES ('Alcatraz Island','No Fee'),('Death Valley National Park','₹2,500'),('Disneyland Park','₹9,883'),('Golden Gate Bridge','₹810'),('La Jolla Cove','No Fee'),('Lake Tahoe','No Fee'),('Universal Studios Hollywood','₹9,000'),('USS Midway Museum','₹2,159');
/*!40000 ALTER TABLE `california` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `canada`
--

DROP TABLE IF EXISTS `canada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `canada` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `canada`
--

LOCK TABLES `canada` WRITE;
/*!40000 ALTER TABLE `canada` DISABLE KEYS */;
INSERT INTO `canada` VALUES ('Banff National Park','₹2599'),('Montreal ','₹8,999'),('Niagara Falls','₹1,299'),('Ottawa','₹7,999'),('St. John\'s','₹2,889'),('Toronto','₹1,999'),('Vancouver','₹3,999'),('Victoria','₹3,900');
/*!40000 ALTER TABLE `canada` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chicago`
--

DROP TABLE IF EXISTS `chicago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chicago` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chicago`
--

LOCK TABLES `chicago` WRITE;
/*!40000 ALTER TABLE `chicago` DISABLE KEYS */;
INSERT INTO `chicago` VALUES ('360 Chicago','₹2,500'),('Chicago Architecture Center','₹1,162'),('Millennium Park','No Fee'),('Riverwalk','No Fee'),('Shedd Aquarium','₹1,657'),('The Art Institute of Chicago','₹2,657'),('The Magnificent Mile','No Fee'),('Willis Tower','₹2,660');
/*!40000 ALTER TABLE `chicago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chile`
--

DROP TABLE IF EXISTS `chile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chile` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chile`
--

LOCK TABLES `chile` WRITE;
/*!40000 ALTER TABLE `chile` DISABLE KEYS */;
INSERT INTO `chile` VALUES ('Atacama Desert ','₹1129'),('Cape Horn','₹4359'),('Easter Island','₹999'),('Lauca National Park','₹4250'),('Pumalín Park','₹3559'),('Santiago','₹2229'),('The Chilean Lake District','₹1119'),('Torres Del Paine National Park','₹2599');
/*!40000 ALTER TABLE `chile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `china`
--

DROP TABLE IF EXISTS `china`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `china` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `china`
--

LOCK TABLES `china` WRITE;
/*!40000 ALTER TABLE `china` DISABLE KEYS */;
INSERT INTO `china` VALUES ('Chengdu Panda Base','₹690'),('Forbidden City','₹710'),('Great Wall of China','₹475 - ₹710'),('Leshan Giant Buddha','₹950'),('Li River Cruise','₹2,370'),('Potala Palace','₹2,370'),('Terracotta Warriors','₹1,420'),('West Lake','No entry fee'),('Yellow Mountain','₹2,250'),('Zhangjiajie National Forest Park','₹2,660');
/*!40000 ALTER TABLE `china` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colombia`
--

DROP TABLE IF EXISTS `colombia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colombia` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colombia`
--

LOCK TABLES `colombia` WRITE;
/*!40000 ALTER TABLE `colombia` DISABLE KEYS */;
INSERT INTO `colombia` VALUES ('Bogotá','₹999'),('Cartagena','₹1409'),('La Guajira Peninsula','₹2779'),('Medellín','₹1099'),('Parque Nacional Natural Tayrona','₹3679'),('Sierra Nevada de Santa Marta','₹3229'),('The Amazon jungle ','₹1009'),('Zona Cafetera ','₹2059');
/*!40000 ALTER TABLE `colombia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `costarica`
--

DROP TABLE IF EXISTS `costarica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `costarica` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `costarica`
--

LOCK TABLES `costarica` WRITE;
/*!40000 ALTER TABLE `costarica` DISABLE KEYS */;
INSERT INTO `costarica` VALUES ('Arenal Volcano National park','₹1,000'),('La Fortuna','₹2,999'),('Manuel Antonio National park','₹1,299'),('Mistico Arenal Hanging Bridges','₹8,700'),('Monteverde','₹2,900'),('Osa Peninsula','₹1,265'),('Pacuare River','₹7,499'),('Tamarindo','₹2599');
/*!40000 ALTER TABLE `costarica` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `croatia`
--

DROP TABLE IF EXISTS `croatia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `croatia` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `croatia`
--

LOCK TABLES `croatia` WRITE;
/*!40000 ALTER TABLE `croatia` DISABLE KEYS */;
INSERT INTO `croatia` VALUES ('Dubrovnik','₹3,150'),('Forest Park Marjan','No Fee'),('Lokrum Island','₹1,351'),('Old Split','₹1,081'),('Plitvice Lakes National Park','₹1,441'),('Walls of Dubrovnik','₹4,507'),('Zadar','₹ 4956'),('Zagreb','₹ 900');
/*!40000 ALTER TABLE `croatia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cuba`
--

DROP TABLE IF EXISTS `cuba`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cuba` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cuba`
--

LOCK TABLES `cuba` WRITE;
/*!40000 ALTER TABLE `cuba` DISABLE KEYS */;
INSERT INTO `cuba` VALUES ('Baracoa','₹8400'),('Cayo Coco','₹2469'),('El Malecon','₹1,000'),('Guardalavaca','₹3499'),('Old Havana','₹1,899'),('Plaza Vieja','₹7999'),('Trinidad','₹2,989'),('Varadero','₹1,299');
/*!40000 ALTER TABLE `cuba` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dc`
--

DROP TABLE IF EXISTS `dc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dc` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dc`
--

LOCK TABLES `dc` WRITE;
/*!40000 ALTER TABLE `dc` DISABLE KEYS */;
INSERT INTO `dc` VALUES ('Library of Congress','No Fee'),('Lincoln Memorial','No Fee'),('National Museum Of American History','No Fee'),('National Museum Of Natural History','No Fee'),('National World War II Memorial','No Fee'),('U.S. Capitol','No Fee'),('Washington Monument','No Fee'),('Washington National Cathedral','₹1,245');
/*!40000 ALTER TABLE `dc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `denmark`
--

DROP TABLE IF EXISTS `denmark`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `denmark` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `denmark`
--

LOCK TABLES `denmark` WRITE;
/*!40000 ALTER TABLE `denmark` DISABLE KEYS */;
INSERT INTO `denmark` VALUES ('Copenhagen Zoo','₹2,522'),('Experimentarium Museum','₹2,594'),('Legoland','₹2,884'),('Nyhavn','₹2,110'),('Odense zoo','₹2,365'),('Rosenborg Castle','₹2,600'),('The Little Mermaid Of Copenhagen','No Fee'),('Tivoli Gardens','₹2,100');
/*!40000 ALTER TABLE `denmark` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dubai`
--

DROP TABLE IF EXISTS `dubai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dubai` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dubai`
--

LOCK TABLES `dubai` WRITE;
/*!40000 ALTER TABLE `dubai` DISABLE KEYS */;
INSERT INTO `dubai` VALUES ('Aquaventure Waterpark','₹6,800'),('Burj Khalifa','₹3,400 - ₹5,100'),('Desert Safari','₹3,400 - ₹6,800'),('Dubai Fountain Show','₹1,500'),('Dubai Mall','₹5,300'),('Dubai Marina','₹3,400 - ₹4,500'),('Dubai Museum','₹70'),('Global Village','₹340'),('IMG Worlds of Adventure','₹7,600'),('Ski Dubai','₹4,500 - ₹6,800'),('The Dubai Frame','₹1,100'),('Wild Wadi Waterpark','₹7,600');
/*!40000 ALTER TABLE `dubai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ecuador`
--

DROP TABLE IF EXISTS `ecuador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ecuador` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ecuador`
--

LOCK TABLES `ecuador` WRITE;
/*!40000 ALTER TABLE `ecuador` DISABLE KEYS */;
INSERT INTO `ecuador` VALUES ('Baños ','₹990'),('Cuenca','₹2680'),('Ingapirca','₹3990'),('Otavalo','₹1879'),('The Avenue of Volcanoes','₹1999'),('The Equator','₹3679'),('The Galápagos Islands','₹4250'),('The Oriente','₹2599');
/*!40000 ALTER TABLE `ecuador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `egypt`
--

DROP TABLE IF EXISTS `egypt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `egypt` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `egypt`
--

LOCK TABLES `egypt` WRITE;
/*!40000 ALTER TABLE `egypt` DISABLE KEYS */;
INSERT INTO `egypt` VALUES ('Abu Simbel Temples','₹1000'),('Egyptian Museum','₹1,000 - ₹1,500'),('Egyptian Red Sea Riviera','No specific entry'),('Islamic Cairo','No specific entry'),('Karnak Temple Complex','₹1,000 - ₹1,500'),('Philae Temple','₹500 - ₹1,000'),('Pyramids of Giza','₹1,000 - ₹2,000'),('Valley of the Kings','₹1000 - ₹1,500');
/*!40000 ALTER TABLE `egypt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `england`
--

DROP TABLE IF EXISTS `england`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `england` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `england`
--

LOCK TABLES `england` WRITE;
/*!40000 ALTER TABLE `england` DISABLE KEYS */;
INSERT INTO `england` VALUES ('Alnwick Castle','₹2,000'),('Big Ben','₹2,700'),('Buckingham Palace','₹3,345'),('Spinnaker Tower','₹1,710'),('St Michael\'s Mount','₹1,600'),('Stonehenge','₹3,260'),('The Roman Baths','₹2,150'),('Windsor Castle','₹3,155');
/*!40000 ALTER TABLE `england` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ethiopia`
--

DROP TABLE IF EXISTS `ethiopia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ethiopia` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ethiopia`
--

LOCK TABLES `ethiopia` WRITE;
/*!40000 ALTER TABLE `ethiopia` DISABLE KEYS */;
INSERT INTO `ethiopia` VALUES ('Axum','₹350 - ₹400'),('Danakil Depression','Entry fee varies'),('Gondar','₹350 - ₹450'),('Harar Jugol','No specific entry'),('Lake Tana and the Blue Nile Falls','₹140 - ₹230'),('Omo Valley','Entry fees vary'),('Rock-Hewn Churches of Lalibela','₹800 - ₹900'),('Simien Mountains National Park','₹200 - ₹350');
/*!40000 ALTER TABLE `ethiopia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fiji`
--

DROP TABLE IF EXISTS `fiji`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fiji` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fiji`
--

LOCK TABLES `fiji` WRITE;
/*!40000 ALTER TABLE `fiji` DISABLE KEYS */;
INSERT INTO `fiji` VALUES ('Bouma National Heritage Park','₹1,140'),('Fiji Museum','₹380'),('Garden of the Sleeping Giant','₹680'),('Mamanuca Islands','Free to visit'),('Navua River','₹7,600'),('Sabeto Hot Springs and Mud Pool','₹760'),('Sigatoka Sand Dunes National Park','₹360'),('Sri Siva Subramaniya Temple','No specific entry');
/*!40000 ALTER TABLE `fiji` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `france`
--

DROP TABLE IF EXISTS `france`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `france` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `france`
--

LOCK TABLES `france` WRITE;
/*!40000 ALTER TABLE `france` DISABLE KEYS */;
INSERT INTO `france` VALUES ('Arc de triomphe','₹2,035'),('Castles of the loire valley','₹1,712'),('Eiffel Tower','₹2,766'),('Louvre Museum','₹3,691'),('Luxembourg gardens','No fee'),('Palace of versailes','₹2,883'),('palais Garnier','₹1,351'),('Sainte','₹1,850');
/*!40000 ALTER TABLE `france` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `germany`
--

DROP TABLE IF EXISTS `germany`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `germany` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `germany`
--

LOCK TABLES `germany` WRITE;
/*!40000 ALTER TABLE `germany` DISABLE KEYS */;
INSERT INTO `germany` VALUES ('Baltic coast','₹1,900'),('Black Forest','₹1,531'),('Brandenburg Gate','No Fee'),('Cologne','₹550'),('Frankfurt Old Town Center','₹1,171'),('Memorial of Berlin Wall','No Fee'),('Mercedes-Benz Museum','₹1,100'),('Miniatur Wunderland','₹1,800');
/*!40000 ALTER TABLE `germany` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `goldcoast`
--

DROP TABLE IF EXISTS `goldcoast`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `goldcoast` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `goldcoast`
--

LOCK TABLES `goldcoast` WRITE;
/*!40000 ALTER TABLE `goldcoast` DISABLE KEYS */;
INSERT INTO `goldcoast` VALUES ('Currumbin Wildlife Sanctuary','₹2,900'),('Dreamworld','₹5,350'),('Sea World','₹4,800'),('SkyPoint Observation Deck','₹1,500'),('Surfers Paradise Beach','No specific entry'),('Tamborine Mountain','₹1,050'),('Warner Bros. Movie World ','₹5,350'),('Wet\'n\'Wild Gold Coast','₹4,300');
/*!40000 ALTER TABLE `goldcoast` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `greece`
--

DROP TABLE IF EXISTS `greece`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `greece` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `greece`
--

LOCK TABLES `greece` WRITE;
/*!40000 ALTER TABLE `greece` DISABLE KEYS */;
INSERT INTO `greece` VALUES ('Ancient Agora of Athens','₹1,171'),('Arcopolis Museum','₹1,109'),('Elafonissi Beach ','No Fee'),('Heraklion Archaeological Museum','₹7,308'),('Panathenaic Stadium','₹1,000'),('Parthenon','₹1,802'),('Temple of Olympian Zeus ','₹800'),('Village of Lindos','₹1,100 ');
/*!40000 ALTER TABLE `greece` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hawaii`
--

DROP TABLE IF EXISTS `hawaii`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hawaii` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hawaii`
--

LOCK TABLES `hawaii` WRITE;
/*!40000 ALTER TABLE `hawaii` DISABLE KEYS */;
INSERT INTO `hawaii` VALUES ('Diamond Head State Monument','₹500'),('Hanauma Bay Nature Preserve','₹2,100'),('Hawaii Volcanoes National Park','₹1,245'),('Iolani Palace ','₹1,660'),('Ka\'anapali Beach','No Fee'),('Moloka’i’s Kalaupapa National Historical Park','No Fee'),('Waikiki Beach','No Fee'),('Waimea Canyon State Park','₹500');
/*!40000 ALTER TABLE `hawaii` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hongkong`
--

DROP TABLE IF EXISTS `hongkong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hongkong` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hongkong`
--

LOCK TABLES `hongkong` WRITE;
/*!40000 ALTER TABLE `hongkong` DISABLE KEYS */;
INSERT INTO `hongkong` VALUES ('Hong Kong Disneyland','₹6,100'),('Hong Kong Museum of History','₹190'),('Hong Kong Science Museum','₹190'),('Ladies\' Market','No specific entry'),('Ngong Ping 360 Cable Car','₹2,440'),('Ocean Park','₹4,750'),('Stanley Market','No specifc entry'),('Symphony of Lights','No specifc entry'),('Temple Street Night Market','No specifc entry'),('Victoria Peak','₹450');
/*!40000 ALTER TABLE `hongkong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `india`
--

DROP TABLE IF EXISTS `india`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `india` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `india`
--

LOCK TABLES `india` WRITE;
/*!40000 ALTER TABLE `india` DISABLE KEYS */;
INSERT INTO `india` VALUES ('Ajanta Caves','₹40'),('Amer Fort','₹100'),('Ellora Caves','₹40'),('Gateway of India','No entry fee'),('Hampi','₹40'),('Konark Sun Temple','₹40'),('Meenakshi Temple','No entry fee'),('Mysore Palace','₹70'),('Qutub Minar','₹40'),('Red Fort','₹50'),('Sundarbans National Park','₹60'),('Taj Mahal','₹50');
/*!40000 ALTER TABLE `india` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `indonesia`
--

DROP TABLE IF EXISTS `indonesia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `indonesia` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `indonesia`
--

LOCK TABLES `indonesia` WRITE;
/*!40000 ALTER TABLE `indonesia` DISABLE KEYS */;
INSERT INTO `indonesia` VALUES ('Borobudur Temple','₹1,000'),('Gili Islands','price varies'),('Komodo National Park','₹2,000'),('Mount Bromo','₹1,000'),('Prambanan Temple','₹800'),('Raja Ampat Islands','price varies');
/*!40000 ALTER TABLE `indonesia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `iran`
--

DROP TABLE IF EXISTS `iran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `iran` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `iran`
--

LOCK TABLES `iran` WRITE;
/*!40000 ALTER TABLE `iran` DISABLE KEYS */;
INSERT INTO `iran` VALUES ('Ali Qapu Palace','₹540'),('Chehel Sotoun Palace','₹360'),('Golestan Palace','₹900'),('Imam Mosque','₹360'),('Nasir al-Mulk Mosque','₹360'),('Persepolis','₹900'),('Sheikh Lotfollah Mosque','₹260');
/*!40000 ALTER TABLE `iran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `israel`
--

DROP TABLE IF EXISTS `israel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `israel` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `israel`
--

LOCK TABLES `israel` WRITE;
/*!40000 ALTER TABLE `israel` DISABLE KEYS */;
INSERT INTO `israel` VALUES ('Church of the Holy Sepulchre','No specific entry'),('Old Jaffa','No specific entry'),('Palmach Museum','₹660'),('Tel Aviv Museum of Art','₹1,100'),('Tower of David Museum','₹880'),('Western Wall','No secific entry'),('Yad Vashem','No specific entry');
/*!40000 ALTER TABLE `israel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `italy`
--

DROP TABLE IF EXISTS `italy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `italy` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `italy`
--

LOCK TABLES `italy` WRITE;
/*!40000 ALTER TABLE `italy` DISABLE KEYS */;
INSERT INTO `italy` VALUES ('colosseum','₹2,960'),('Doge\'s Palace','₹3,968'),('Duomo di milano','₹2,488'),('leaning tower of Pisa','₹1,526'),('ortigia','8,110'),('St.peter\'s basilica','₹1,898'),('Trevi Fountain','No Fee'),('vatican museums','₹2,793');
/*!40000 ALTER TABLE `italy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `japan`
--

DROP TABLE IF EXISTS `japan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `japan` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `japan`
--

LOCK TABLES `japan` WRITE;
/*!40000 ALTER TABLE `japan` DISABLE KEYS */;
INSERT INTO `japan` VALUES ('Fushimi Inari Shrine in Kyoto','No entry fee'),('Himeji Castle','₹540'),('Hiroshima Peace Memorial Museum','₹110'),('Kawaguchiko','₹435'),('Kenroku-en Garden in Kanazawa','₹175'),('Kyoto\'s Kinkaku-ji (Golden Pavilion)','₹220'),('Naoshima Island','₹560 - ₹1,120'),('Nara\'s Todai-ji Temple','₹325'),('Okinawa Churaumi Aquarium','₹1,020'),('Tokyo Skytree','₹1,140');
/*!40000 ALTER TABLE `japan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kenya`
--

DROP TABLE IF EXISTS `kenya`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kenya` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kenya`
--

LOCK TABLES `kenya` WRITE;
/*!40000 ALTER TABLE `kenya` DISABLE KEYS */;
INSERT INTO `kenya` VALUES ('Giraffe Centre','₹932'),('Kitale Nature Conservancy','₹830'),('Lord Egerton Castle','₹95'),('Mombasa Marine National Park','₹63'),('Mount Elgon National Park','₹2,491'),('Treasures of Africa Museum','₹318'),('Wild Waters','₹1210');
/*!40000 ALTER TABLE `kenya` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kuwait`
--

DROP TABLE IF EXISTS `kuwait`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kuwait` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kuwait`
--

LOCK TABLES `kuwait` WRITE;
/*!40000 ALTER TABLE `kuwait` DISABLE KEYS */;
INSERT INTO `kuwait` VALUES ('Al Kout Beach','No Specific entry'),('Al Shaheed Park','No Specific entry'),('Aqua Park','₹925'),('Failaka Island','₹4,000'),('Kuwait National Museum','No Specific entry'),('Kuwait Towers ','₹800'),('Scientific Center','₹2,100'),('Souq Al-Mubarakiya','No Specific entry'),('Tareq Rajab Museum','₹530'),('The Grand Mosque','No Specific entry');
/*!40000 ALTER TABLE `kuwait` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `london`
--

DROP TABLE IF EXISTS `london`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `london` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `london`
--

LOCK TABLES `london` WRITE;
/*!40000 ALTER TABLE `london` DISABLE KEYS */;
INSERT INTO `london` VALUES ('London Eye','₹3,347'),('Royal Albert Hall','₹1,712'),('Sky Garden','No Fee'),('Tate Modern','₹1,351'),('The British Museum','No Fee'),('The National Gallery','₹2,117'),('Tower Bridge','₹1,418'),('Westminster Abbey','₹3,031');
/*!40000 ALTER TABLE `london` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `losvegas`
--

DROP TABLE IF EXISTS `losvegas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `losvegas` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `losvegas`
--

LOCK TABLES `losvegas` WRITE;
/*!40000 ALTER TABLE `losvegas` DISABLE KEYS */;
INSERT INTO `losvegas` VALUES ('Bellagio Conservatory & Botanical Garden','No Fee'),('Fountains of Bellagio','No Fee'),('Fremont Street Experience','No Fee'),('High Roller','₹1,950'),('Red Rock Canyon National Conservation Area','No Fee'),('Stratosphere Tower','₹3,320'),('The Mob Museum','₹2,240'),('Titanic: The Artifact Exhibition','₹3,360');
/*!40000 ALTER TABLE `losvegas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `madagascar`
--

DROP TABLE IF EXISTS `madagascar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `madagascar` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `madagascar`
--

LOCK TABLES `madagascar` WRITE;
/*!40000 ALTER TABLE `madagascar` DISABLE KEYS */;
INSERT INTO `madagascar` VALUES ('Andasibe-Mantadia National Park','₹600 - ₹700'),('Antananarivo (Capital City)','No specific fee'),('Avenue of the Baobabs','No specific entry'),('Isalo National Park','₹1,500 - ₹1,700'),('Karamoja Region','₹1,200 - ₹1,400'),('Nosy Be','No specific entry'),('Ranomafana National Park','₹1,300 - ₹1,500'),('Tsingy de Bemaraha National Park','₹1,500 - ₹1,700');
/*!40000 ALTER TABLE `madagascar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `malaysia`
--

DROP TABLE IF EXISTS `malaysia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `malaysia` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `malaysia`
--

LOCK TABLES `malaysia` WRITE;
/*!40000 ALTER TABLE `malaysia` DISABLE KEYS */;
INSERT INTO `malaysia` VALUES ('Batu Caves','₹270'),('Cameron Highlands','No specific entry'),('Gunung Mulu National Park, Sarawak','₹1,000'),('Kek Lok Si Temple','No specific entry'),('Legoland Malaysia','₹1,831'),('Mount Kinabalu','₹3,180'),('Panorama Langkawi SkyCab','₹3,074'),('Penang Hill','₹422'),('Petronas Twin Towers','₹1,136'),('Sepilok Orangutan Rehabilitation Centre','₹330');
/*!40000 ALTER TABLE `malaysia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maldives`
--

DROP TABLE IF EXISTS `maldives`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maldives` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maldives`
--

LOCK TABLES `maldives` WRITE;
/*!40000 ALTER TABLE `maldives` DISABLE KEYS */;
INSERT INTO `maldives` VALUES ('Ari Atoll','₹10,000'),('Baa Atoll Biosphere Reserve ','No specific entry'),('Banana Reef ','₹5,000'),('Fulhadhoo Island','No specific entry'),('Hulhumalé','No specific entry'),('Maafushi Island ','No specific entry'),('Malé','No specific entry'),('Manta Point','₹5,000');
/*!40000 ALTER TABLE `maldives` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mauritius`
--

DROP TABLE IF EXISTS `mauritius`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mauritius` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mauritius`
--

LOCK TABLES `mauritius` WRITE;
/*!40000 ALTER TABLE `mauritius` DISABLE KEYS */;
INSERT INTO `mauritius` VALUES ('Black River Gorges National Park','No specific entry'),('Casela World of Adventures','₹1000'),('Chamarel Seven Coloured Earths','₹300 - ₹400'),('Chamarel Waterfall','No specific entry'),('Ile aux Cerfs','No specific entry'),('La Vanille Nature Park','₹700 - ₹800'),('Le Morne Brabant','No specific entry'),('Pamplemousses Botanical Garden','₹400 - ₹500');
/*!40000 ALTER TABLE `mauritius` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `melbourne`
--

DROP TABLE IF EXISTS `melbourne`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `melbourne` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `melbourne`
--

LOCK TABLES `melbourne` WRITE;
/*!40000 ALTER TABLE `melbourne` DISABLE KEYS */;
INSERT INTO `melbourne` VALUES ('Docklands','No specific entry'),('Fitzroy Gardens','₹385'),('Melbourne Museum','₹825'),('Melbourne Zoo','₹2,300'),('National Gallery of Victoria (NGV)','Free'),('Puffing Billy Railway ','₹3,500'),('St Kilda Beach','No specific entry'),('Yarra River Cruise','₹1,375 - ₹1,925');
/*!40000 ALTER TABLE `melbourne` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mexico`
--

DROP TABLE IF EXISTS `mexico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mexico` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mexico`
--

LOCK TABLES `mexico` WRITE;
/*!40000 ALTER TABLE `mexico` DISABLE KEYS */;
INSERT INTO `mexico` VALUES ('Bacalar','₹3,959'),('El Castillo','₹999'),('Gran Cenote','₹8,599'),('Isla Holbox','₹3,299'),('Museo Jumex','₹1,599'),('National Art Museum','₹5999'),('San Miguel de Allende','₹1,269'),('Xcaret Park','₹2,999');
/*!40000 ALTER TABLE `mexico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `miami`
--

DROP TABLE IF EXISTS `miami`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `miami` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `miami`
--

LOCK TABLES `miami` WRITE;
/*!40000 ALTER TABLE `miami` DISABLE KEYS */;
INSERT INTO `miami` VALUES ('Bayside Marketplace','No Fee'),('Little Havana','₹6,100'),('Matheson Hammock Park','₹850'),('Miami Beach','No Fee'),('Sunny Isles Beach','No Fee'),('Vizcaya Museum and Gardens','₹1,495'),('Wynwood Walls','₹1,660'),('Zoological Wildlife Foundation','₹1,906');
/*!40000 ALTER TABLE `miami` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `moroco`
--

DROP TABLE IF EXISTS `moroco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `moroco` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `moroco`
--

LOCK TABLES `moroco` WRITE;
/*!40000 ALTER TABLE `moroco` DISABLE KEYS */;
INSERT INTO `moroco` VALUES ('Agadir Beach','No specific entry'),('Ait Ben Haddou','₹350 - ₹700'),('Atlas Mountains','No specific entry'),('Chefchaouen (Blue City) ','No specific entry'),('Fes - Medina (Old City)','No specific entry'),('Marrakech - Djemaa el Fna','No specific entry'),('Sahara Desert - Erg Chebbi','Entry fees vary');
/*!40000 ALTER TABLE `moroco` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nepal`
--

DROP TABLE IF EXISTS `nepal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nepal` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nepal`
--

LOCK TABLES `nepal` WRITE;
/*!40000 ALTER TABLE `nepal` DISABLE KEYS */;
INSERT INTO `nepal` VALUES ('Bhaktapur Durbar Square','₹315'),('Boudhanath Stupa','₹400'),('Kathmandu Durbar Square','₹625'),('Pashupatinath Temple','₹625'),('Patan Durbar Square','₹315'),('Pokhara Lakeside','No specific entry'),('Sarangkot','No specifc entry'),('Swayambhunath Stupa (Monkey Temple)','₹200');
/*!40000 ALTER TABLE `nepal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nether`
--

DROP TABLE IF EXISTS `nether`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nether` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nether`
--

LOCK TABLES `nether` WRITE;
/*!40000 ALTER TABLE `nether` DISABLE KEYS */;
INSERT INTO `nether` VALUES ('Amsterdam Central','₹2,342'),('Anne Frank House','₹1,500'),('Haarlem','₹1,200'),('NEMO Science Museum','₹1,577'),('Rotterdam zoo','₹2,613'),('Toverland','₹2,973'),('Van Gogh Museum','₹1,892'),('World Heritage Kinderdijk','₹1,662');
/*!40000 ALTER TABLE `nether` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newyork`
--

DROP TABLE IF EXISTS `newyork`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newyork` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newyork`
--

LOCK TABLES `newyork` WRITE;
/*!40000 ALTER TABLE `newyork` DISABLE KEYS */;
INSERT INTO `newyork` VALUES ('Brooklyn Bridge','₹2,599'),('Central park','₹3,000'),('Empire State Building','₹1,400'),('Flatiron Building','₹4,899'),('Little Island','₹1,299'),('The High Line','₹8,359'),('The Lincoln Center','₹3,459'),('The Museum Of  Modern Art','₹7,999');
/*!40000 ALTER TABLE `newyork` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newzeland`
--

DROP TABLE IF EXISTS `newzeland`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newzeland` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newzeland`
--

LOCK TABLES `newzeland` WRITE;
/*!40000 ALTER TABLE `newzeland` DISABLE KEYS */;
INSERT INTO `newzeland` VALUES ('Auckland War Memorial Museum','₹1,400'),('Hobbiton Movie Set','₹4,500'),('Larnach Castle','₹1,900'),('Milford Sound','₹4,500'),('Mount Cook National Park','No specific entry'),('Rotorua Geothermal Areas','₹3,300'),('Sky Tower','₹1,600'),('Te Papa Tongarewa','Free'),('Tongariro Alpine Crossing','No specific entry'),('Waiheke Island ','No specific entry'),('Waitomo Caves','₹2,800');
/*!40000 ALTER TABLE `newzeland` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oman`
--

DROP TABLE IF EXISTS `oman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oman` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oman`
--

LOCK TABLES `oman` WRITE;
/*!40000 ALTER TABLE `oman` DISABLE KEYS */;
INSERT INTO `oman` VALUES ('Al Alam Palace ','No Specific entry'),('Bait Al Zubair Museum','₹430'),('Jebel Shams','No Specific entry'),('Muttrah Souq','No Specific entry'),('Nizwa Fort','₹1,080'),('Royal Opera House Muscat','₹430'),('Sultan Qaboos Grand Mosque','No Specific entry'),('Sultan’s Armed Forces Museum','₹215'),('Wadi Shab','₹215'),('Wahiba Sands','No Specific entry');
/*!40000 ALTER TABLE `oman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peru`
--

DROP TABLE IF EXISTS `peru`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `peru` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peru`
--

LOCK TABLES `peru` WRITE;
/*!40000 ALTER TABLE `peru` DISABLE KEYS */;
INSERT INTO `peru` VALUES ('Arequipa','₹2999'),('Caral','₹2980'),('Choquequirao',' ₹1990'),('Huaraz','₹4569'),('Kuelap ','₹3200'),('Lake Titicaca','₹990'),('Machu Picchu','₹1999'),('The Sacred Valley','₹2600');
/*!40000 ALTER TABLE `peru` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portugal`
--

DROP TABLE IF EXISTS `portugal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portugal` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portugal`
--

LOCK TABLES `portugal` WRITE;
/*!40000 ALTER TABLE `portugal` DISABLE KEYS */;
INSERT INTO `portugal` VALUES ('Belem Tower','₹1,100'),('Carmo Convent','₹500'),('Castelo de S.Jorge','₹2,343'),('Luis I Bridge','₹1,622'),('Monte Palace Madeira','₹1,127'),('Mosteiro dos Jeronimos','₹1,000'),('Oceanário de Lisboa','₹1,441'),('The Moorish Castle','₹1,200');
/*!40000 ALTER TABLE `portugal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qatar`
--

DROP TABLE IF EXISTS `qatar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qatar` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qatar`
--

LOCK TABLES `qatar` WRITE;
/*!40000 ALTER TABLE `qatar` DISABLE KEYS */;
INSERT INTO `qatar` VALUES ('Al Zubarah Fort','No Specific entry'),('Aspire Park','No Specific entry'),('Katara Cultural Village','No Specific entry'),('Mathaf: Arab Museum of Modern Art','₹1,130'),('National Museum of Qatar','₹1,120'),('Purple Island (Al Khor Island)','No Specific entry'),('Sheikh Faisal Bin Qassim Al Thani Museum','₹340'),('Souq Waqif','No Specific entry'),('The Pearl-Qatar','No Specific entry');
/*!40000 ALTER TABLE `qatar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sandiego`
--

DROP TABLE IF EXISTS `sandiego`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sandiego` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sandiego`
--

LOCK TABLES `sandiego` WRITE;
/*!40000 ALTER TABLE `sandiego` DISABLE KEYS */;
INSERT INTO `sandiego` VALUES ('Balboa Park','No Fee'),('Cabrillo National Monument','₹850'),('Gaslamp Quarter','No Fee'),('Petco Park','₹1,495'),('San Diego Zoo','₹5,398'),('Sunset Cliffs Natural Park ','No Fee'),('Torrey Pines State Beach','No Fee'),('Windansea Beach','No Fee');
/*!40000 ALTER TABLE `sandiego` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `saudi`
--

DROP TABLE IF EXISTS `saudi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `saudi` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saudi`
--

LOCK TABLES `saudi` WRITE;
/*!40000 ALTER TABLE `saudi` DISABLE KEYS */;
INSERT INTO `saudi` VALUES ('Al Ula and Madain Saleh','₹2,100'),('Al Wahbah Crater','No specific entry'),('Diriyah ','₹2,250'),('Edge of the World','₹4,500 - ₹9,000'),('Farasan Islands','No specific entry'),('Janadriyah Festival','₹230'),('Jebel Fihrayn','₹4,500 - ₹9,000'),('Jeddah Corniche','No specific entry'),('King Fahd\'s Fountain','No specific entry'),('Kingdom Centre Tower','₹1,400'),('Masmak Fortress','No secific entry'),('National Museum of Saudi Arabia','₹230'),('Red Sea Mall ','No specific entry');
/*!40000 ALTER TABLE `saudi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `singapore`
--

DROP TABLE IF EXISTS `singapore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `singapore` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `singapore`
--

LOCK TABLES `singapore` WRITE;
/*!40000 ALTER TABLE `singapore` DISABLE KEYS */;
INSERT INTO `singapore` VALUES ('Gardens by the Bay','₹1,500'),('Marina Bay Sands Skypark','₹2,000'),('National Museum of Singapore','₹500'),('S.E.A. Aquarium','₹1,800'),('Sentosa Island','₹3,000'),('Singapore Flyer','₹1,200'),('Singapore Zoo','₹1,500');
/*!40000 ALTER TABLE `singapore` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skorea`
--

DROP TABLE IF EXISTS `skorea`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `skorea` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skorea`
--

LOCK TABLES `skorea` WRITE;
/*!40000 ALTER TABLE `skorea` DISABLE KEYS */;
INSERT INTO `skorea` VALUES ('Bukchon Hanok Village','No specific entry'),('Everland Theme Park','₹3,360'),('Gamcheon Culture Village','No specific entry'),('Gyeongbokgung Palace','₹180'),('Gyeongju Historic Areas','₹540'),('Haeundae Beach','No specific entry'),('Myeongdong Shopping Street','No specific entry'),('N Seoul Tower','₹600'),('Nami Island','₹780'),('Seoraksan National Park','₹240');
/*!40000 ALTER TABLE `skorea` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `spain`
--

DROP TABLE IF EXISTS `spain`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `spain` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `spain`
--

LOCK TABLES `spain` WRITE;
/*!40000 ALTER TABLE `spain` DISABLE KEYS */;
INSERT INTO `spain` VALUES ('Basílica de la Sagrada Familia','₹4,625'),('Casa Batllo','₹3,238'),('Cathedral of Barcelona','₹1,351'),('El Retiro Park','No Fee '),('Museo Nacional del Prado','₹1,352'),('Palace of Catalan Music','₹1,500'),('Plaza Mayor','No Fee'),('The Alhambra','₹1,716');
/*!40000 ALTER TABLE `spain` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sweden`
--

DROP TABLE IF EXISTS `sweden`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sweden` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sweden`
--

LOCK TABLES `sweden` WRITE;
/*!40000 ALTER TABLE `sweden` DISABLE KEYS */;
INSERT INTO `sweden` VALUES ('Abisko National Park','No Fee'),('Göteborgs Botaniska Trädgård','₹500'),('Gothenburg','₹1,070'),('Øresund Bridge - Öresund Bridge','₹1,337'),('Skansen','₹1,870'),('Stockholm','₹1,245'),('The Royal Palace','₹1,528'),('Vasa Musuem','₹1,452');
/*!40000 ALTER TABLE `sweden` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `switz`
--

DROP TABLE IF EXISTS `switz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `switz` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `switz`
--

LOCK TABLES `switz` WRITE;
/*!40000 ALTER TABLE `switz` DISABLE KEYS */;
INSERT INTO `switz` VALUES ('Chapel Bridge','No Fee'),('Chillon Castle','₹1,351'),('Lake Lucerne','₹2,798'),('Lake Zurich','₹3,989'),('Lion Monument','No Fee'),('Pilatus Luzern','₹7,385'),('Rhine Falls','₹3,191'),('Schilthorn Piz Gloria','₹5,000');
/*!40000 ALTER TABLE `switz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sydney`
--

DROP TABLE IF EXISTS `sydney`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sydney` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sydney`
--

LOCK TABLES `sydney` WRITE;
/*!40000 ALTER TABLE `sydney` DISABLE KEYS */;
INSERT INTO `sydney` VALUES ('Art Gallery of New South Wales','Free'),('Australian Museum','₹850'),('Royal Botanic Garden ','No specific entry'),('SEA LIFE Sydney Aquarium ','₹2,600'),('Sydney Harbour Bridge','₹9,500'),('Sydney Opera House','₹2,300'),('Sydney Tower Eye','₹1,700'),('Taronga Zoo','₹2,800');
/*!40000 ALTER TABLE `sydney` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tanzania`
--

DROP TABLE IF EXISTS `tanzania`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tanzania` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tanzania`
--

LOCK TABLES `tanzania` WRITE;
/*!40000 ALTER TABLE `tanzania` DISABLE KEYS */;
INSERT INTO `tanzania` VALUES ('Arusha Cultural Heritage Centre','₹500 - ₹1,000'),('Kikuletwa Hot Springs','₹500 - ₹1000'),('Lake Manyara National Park','₹1,500 - ₹2000'),('Mafia Island Marine Park','₹1,000 - ₹2,000'),('Materuni Waterfalls','₹500 - ₹1,000'),('Mount Kilimanjaro','₹4,000 - ₹5,000'),('Serengeti National Park','₹2,500 - ₹3,000'),('Zanzibar Spice Tour','₹1,000 - ₹2,000');
/*!40000 ALTER TABLE `tanzania` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `thailand`
--

DROP TABLE IF EXISTS `thailand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `thailand` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thailand`
--

LOCK TABLES `thailand` WRITE;
/*!40000 ALTER TABLE `thailand` DISABLE KEYS */;
INSERT INTO `thailand` VALUES ('Ayutthaya Historical Park','₹117'),('Chiang Mai Old City Temples','No specific entry'),('Doi Suthep','₹70'),('Grand Palace','₹1,175'),('Khao Yai National Park','₹940'),('Phi Phi Islands','No specific entry'),('Railay Beach','No specific entry'),('Sukhothai Historical Park','₹235'),('Wat Arun (Temple of Dawn)','₹117'),('Wat Pho (Temple of the Reclining Buddha)','₹235');
/*!40000 ALTER TABLE `thailand` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `turkey`
--

DROP TABLE IF EXISTS `turkey`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `turkey` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turkey`
--

LOCK TABLES `turkey` WRITE;
/*!40000 ALTER TABLE `turkey` DISABLE KEYS */;
INSERT INTO `turkey` VALUES ('Blue Mosque','No specific entry'),('Cappadocia','₹900'),('Dolmabahce Palace','₹1,200'),('Ephesus','₹1,200'),('Hagia Sophia','₹3,000'),('Konya','No specific entry'),('Pamukkale Thermal Pools','₹1,200'),('Topkapi Palace','₹1,920');
/*!40000 ALTER TABLE `turkey` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `uganda`
--

DROP TABLE IF EXISTS `uganda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uganda` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `uganda`
--

LOCK TABLES `uganda` WRITE;
/*!40000 ALTER TABLE `uganda` DISABLE KEYS */;
INSERT INTO `uganda` VALUES ('Jinja Source of the Nile','No specific entry'),('Karamoja Region','₹500 - ₹1,000'),('Kidepo Valley National Park','₹3,000 - ₹3,700'),('Lake Bunyonyi','No specific entry'),('Murchison Falls National Park','₹3,000 - ₹3,700'),('Queen Elizabeth National Park','₹3,000 - ₹3,700'),('Sipi Falls','No specific entry');
/*!40000 ALTER TABLE `uganda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vietnam`
--

DROP TABLE IF EXISTS `vietnam`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vietnam` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vietnam`
--

LOCK TABLES `vietnam` WRITE;
/*!40000 ALTER TABLE `vietnam` DISABLE KEYS */;
INSERT INTO `vietnam` VALUES ('Cu Chi Tunnels','₹270'),('Dalat','No specific entry'),('Golden Dragon Water Puppet Theatre','₹330'),('Ha Long Bay','₹1,000'),('Imperial City of Hue','₹500'),('My Son','₹500'),('Phong Nha-Ke Bang National Park','₹500 - ₹1,000'),('Temple of Literature','₹50 - ₹100'),('Thien Hau Temple, Ho Chi Minh City','No specific entry'),('War Remnants Museum','₹130');
/*!40000 ALTER TABLE `vietnam` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zambia`
--

DROP TABLE IF EXISTS `zambia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zambia` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zambia`
--

LOCK TABLES `zambia` WRITE;
/*!40000 ALTER TABLE `zambia` DISABLE KEYS */;
INSERT INTO `zambia` VALUES ('Chimfunshi Wildlife Orphanage','₹740 - ₹1,500'),('Kalambo Falls','No specific entry'),('Livingstone Museum','₹370 - ₹740'),('Lower Zambezi National Park','₹1,900 - ₹2,600'),('Ndola Golf Club','Entry fee varies'),('South Luangwa National Park','₹1,900 - ₹2,600'),('Victoria Falls','₹1,500 - ₹2,200');
/*!40000 ALTER TABLE `zambia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zimbabwe`
--

DROP TABLE IF EXISTS `zimbabwe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zimbabwe` (
  `Place` varchar(100) NOT NULL,
  `Fee` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Place`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zimbabwe`
--

LOCK TABLES `zimbabwe` WRITE;
/*!40000 ALTER TABLE `zimbabwe` DISABLE KEYS */;
INSERT INTO `zimbabwe` VALUES ('Eastern Highlands','No specific entry'),('Great Zimbabwe National Monument','₹740 - ₹1,100'),('Harare (Capital City)','No specific entry'),('Hwange National Park','₹1,500 - ₹2,200'),('Lake Kariba','No specific entry'),('Mana Pools National Park','₹1,500 - ₹2,200'),('Matobo National Park','₹1,100 - ₹1,800');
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

-- Dump completed on 2024-10-11 15:04:51
