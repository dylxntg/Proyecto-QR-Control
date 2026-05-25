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
-- DROP DATABASE qrcontrol;
CREATE DATABASE qrcontrol;
use qrcontrol;
--
-- Table structure for table `aprendices`
--

-- DROP TABLE IF EXISTS `aprendices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aprendices` (
  `id_aprendiz` int NOT NULL AUTO_INCREMENT,
  `tipo_documento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_documento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombres` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rh` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_ficha` int DEFAULT NULL,
  `id_rol` int NOT NULL,
  `id_estado` int DEFAULT NULL,
  PRIMARY KEY (`id_aprendiz`),
  UNIQUE KEY `numero_documento` (`numero_documento`),
  KEY `id_ficha` (`id_ficha`),
  KEY `id_rol` (`id_rol`),
  KEY `id_estado` (`id_estado`),
  CONSTRAINT `aprendices_ibfk_1` FOREIGN KEY (`id_ficha`) REFERENCES `ficha` (`id_ficha`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `aprendices_ibfk_2` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `aprendices_ibfk_3` FOREIGN KEY (`id_estado`) REFERENCES `estados` (`id_estado`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=159 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aprendices`
--

LOCK TABLES `aprendices` WRITE;
/*!40000 ALTER TABLE `aprendices` DISABLE KEYS */;
INSERT INTO `aprendices` VALUES (1,'CC','18784515','Joan Orobio','paz',NULL,'16151154','joan@sena.com','o+',1,4,4),(2,'CC','16120000','jooo','paez',NULL,'31254566','sena@paes.com',NULL,2,4,1),(3,'CC','106135946','YEppia','papo',NULL,'358465223','elopi@sena.pi',NULL,4,4,1),(91,'CC','1234567890','Juan','Pérez García',NULL,'3001234567','juan.perez@sena.com','O+',10,4,1),(92,'CC','9876543210','María','González López',NULL,'3109876543','maria.gonzalez@sena.com','A+',10,4,1),(93,'TI','1122334455','Carlos','Rodríguez Martínez',NULL,'3201122334','carlos.rodriguez@sena.com','B+',10,4,1),(94,'CC','1784556548','Juan','Rogeles',NULL,'3201122335','Juan@sena.com','B+',10,4,1),(95,'CC','1458877854','Pedro','Smith',NULL,'3201122336','Pedro@sena.com','B+',10,4,1),(96,'CC','1458795321','María','Restrepo',NULL,'3201122337','María@sena.com','B+',10,4,1),(97,'CC','1255626230','Mauricio','Espitia',NULL,'3201122338','Mauricio@sena.com','B+',10,4,1),(98,'CC','1775626669','Aldemar','Orobio',NULL,'3201122339','Aldemar@sena.com','B+',10,4,1),(99,'CC','1955626996','David','Bravo',NULL,'3201122340','David@sena.com','B+',10,4,1),(100,'CC','1635626555','Albertho','Caicedo',NULL,'3201122341','Albertho@sena.com','B+',10,4,1),(101,'CC','1755626111','Freddy','Narvaez',NULL,'3201122342','Freddy@sena.com','B+',10,4,1),(102,'CC','1000626222','Daniel','Rojas',NULL,'3201122343','Daniel@sena.com','B+',10,4,1),(103,'CC','1115626233','Juan Camilo','Leon',NULL,'3201122344','JuanCamilo@sena.com','B+',10,4,1),(104,'CC','1005626288','Camilo','Martinez',NULL,'3201122345','Camilo@sena.com','B+',10,4,1),(105,'CC','1995626000','Mateo','Micai',NULL,'3201122346','Mateo@sena.com','B+',10,4,1),(106,'CC','1225626444','Matias','Lopez',NULL,'3201122347','Matias@sena.com','B+',10,4,1),(107,'CC','1005626859','Miguel','Gonzales',NULL,'3201122348','Miguel@sena.com','B+',10,4,1),(108,'CC','1995626777','Luisa','Garcia',NULL,'3201122349','Luisa@sena.com','B+',10,4,1),(109,'CC','1055626241','Andres','Perez',NULL,'3201122350','Andres@sena.com','A+',10,4,1),(110,'CC','1635626242','Mayra','Ramirez',NULL,'3201122351','Mayra@sena.com','A+',10,4,1),(111,'CC','1745626247','Jose','Asprilla',NULL,'3201122352','Jose@sena.com','A+',10,4,1),(112,'CC','1325626287','Roy','Quintero',NULL,'3201122353','Roy@sena.com','A+',10,4,1),(113,'CC','1875626296','Luciana','Arboleda',NULL,'3201122354','Luciana@sena.com','A+',10,4,1),(114,'CC','1315626200','Salomé','Caicedo',NULL,'3201122355','Salomé@sena.com','O+',10,4,1),(115,'CC','1225626278','Joan','Paz',NULL,'3201122356','Joan@sena.com','O+',10,4,1),(116,'CC','1155626236','Steven','Trochez',NULL,'3201122357','Steven@sena.com','O+',10,4,1),(117,'CC','1945626299','Mateo Daniel','Londoño',NULL,'3201122358','MateoDaniel@sena.com','O+',10,4,1),(118,'CC','1755626245','Marcus','Chaves',NULL,'3201122359','Marcus@sena.com','O+',10,4,1),(119,'CC','1777726877','Ana','Chaves',NULL,'3201122360','Ana@sena.com','O+',10,4,1),(120,'CC','100147805','Esteban','Suarez Giraldo',NULL,'3171122334','jorge.arias@sena.com','O+',11,4,1),(121,'CC','1040567890','Daniela','Castro Perea',NULL,'3182233445','daniela.castro@sena.com','B+',11,4,1),(122,'TI','1050678901','Felipe','Vargas Lleras',NULL,'3193344556','felipe.vargas@sena.com','AB+',11,4,1),(123,'CC','1060789012','Camila','Ortiz Mena',NULL,'3204455667','camila.ortiz@sena.com','O+',11,4,1),(124,'CC','1070890123','Nicolas','Rios Suarez',NULL,'3215566778','nicolas.rios@sena.com','A+',11,4,1),(125,'CC','1080901234','Mariana','Vega Cordoba',NULL,'3226677889','mariana.vega@sena.com','O-',11,4,1),(126,'CC','1090012345','Esteban','Guzman Bernal',NULL,'3237788990','esteban.guzman@sena.com','B-',11,4,1),(127,'CC','1100123456','Sofia','Navarro Gil',NULL,'3248899001','sofia.navarro@sena.com','O+',11,4,1),(128,'CC','1110234567','Diego','Salazar Pinto',NULL,'3259900112','diego.salazar@sena.com','A+',11,4,1),(129,'CC','1120345678','Laura','Mejia Velez',NULL,'3260011223','laura.mejia@sena.com','O+',11,4,1),(130,'CC','1130456789','Pablo','Cardenas Solis',NULL,'3271122334','pablo.cardenas@sena.com','AB-',11,4,1),(131,'CC','1140567890','Andrea','Romero Diaz',NULL,'3282233445','andrea.romero@sena.com','O+',11,4,1),(132,'CC','1150678901','Kevin','Muñoz Zapata',NULL,'3293344556','kevin.munoz@sena.com','A+',11,4,1),(133,'CC','123456','Test','Test',NULL,'3158888888','ferley@sena.com','O+',1,4,1),(134,'CC','1098765432','Patricia','Lara Bonilla',NULL,'3005556666','patricia.lara@sena.com','O+',12,4,1),(135,'CC','1087654321','Ricardo','Montoya Cruz',NULL,'3016667777','ricardo.montoya@sena.com','A+',12,4,1),(136,'CC','1076543210','Tatiana','Ibarguen Paz',NULL,'3027778888','tatiana.ibarguen@sena.com','B+',12,4,1),(137,'CC','1065432109','Fernando','Gil Osorio',NULL,'3038889999','fernando.gil@sena.com','O-',12,4,1),(138,'CC','1054321098','Gabriela','Serrano Luna',NULL,'3049990000','gabriela.serrano@sena.com','A+',12,4,1),(139,'CC','1043210987','Manuel','Cortes Villa',NULL,'3050001111','manuel.cortes@sena.com','AB+',12,4,1),(140,'CC','1032109876','Ximena','Duarte Rey',NULL,'3061112222','ximena.duarte@sena.com','O+',12,4,1),(141,'CC','1021098765','Julian','Parra Marin',NULL,'3072223333','julian.parra@sena.com','B+',12,4,1),(142,'CC','1010987654','Monica','Leon Tovar',NULL,'3083334444','monica.leon@sena.com','O+',12,4,1),(143,'CC','1009876543','Oscar','Rincon Vega',NULL,'3094445555','oscar.rincon@sena.com','A+',12,4,1),(144,'CC','1122334401','Elena','Fuentes Jaramillo',NULL,'3112223301','elena.fuentes@sena.com','A+',13,4,1),(145,'CC','1122334402','Victor','Herrera Cano',NULL,'3112223302','victor.herrera@sena.com','O+',13,4,1),(146,'TI','1122334403','Isabella','Buitrago Solano',NULL,'3112223303','isabella.buitrago@sena.com','B+',13,4,1),(147,'CC','1122334404','Samuel','Giraldo Calle',NULL,'3112223304','samuel.giraldo@sena.com','O+',13,4,1),(148,'CC','1122334405','Clara','Velasco Rico',NULL,'3112223305','clara.velasco@sena.com','AB+',13,4,1),(149,'CC','1122334406','Tomas','Aguilar Pino',NULL,'3112223306','tomas.aguilar@sena.com','A-',13,4,1),(150,'CC','1122334407','Lucia','Bermudez Saenz',NULL,'3112223307','lucia.bermudez@sena.com','O+',13,4,1),(151,'CC','1122334408','Martin','Cano Trujillo',NULL,'3112223308','martin.cano@sena.com','B+',13,4,1),(152,'CC','1122334409','Sara','Delgado Rios',NULL,'3112223309','sara.delgado@sena.com','O+',13,4,1),(153,'TI','1122334410','Emmanuel','Echeverry Pardo',NULL,'3112223310','emmanuel.echeverry@sena.com','A+',13,4,1),(154,'CC','1122334411','Juliana','Fajardo Luna',NULL,'3112223311','juliana.fajardo@sena.com','O-',13,4,1),(155,'CC','1122334412','Cristian','Gallego Mesa',NULL,'3112223312','cristian.gallego@sena.com','A+',13,4,1),(156,'CC','1061200351','Ferley','Orobio Paz',NULL,'3001234567','ferley@sena.com','O+',11,4,1),(158,'cc','94424086','david','marquez',NULL,'21654646465','davimare@gmail.com','O+',18,4,1);
/*!40000 ALTER TABLE `aprendices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `areas`
--

-- DROP TABLE IF EXISTS `areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `areas` (
  `id_area` int NOT NULL AUTO_INCREMENT,
  `descripcion` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_area`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `areas`
--

LOCK TABLES `areas` WRITE;
/*!40000 ALTER TABLE `areas` DISABLE KEYS */;
INSERT INTO `areas` VALUES (1,'Entrada Principal'),(2,'General'),(3,'Laboratorios'),(4,'Biblioteca'),(5,'Cafetería'),(6,'Talleres'),(7,'Administración');
/*!40000 ALTER TABLE `areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estados`
--

-- DROP TABLE IF EXISTS `estados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estados` (
  `id_estado` int NOT NULL AUTO_INCREMENT,
  `nombre_estado` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_aplica` enum('aprendiz','instructor','funcionario','visitante') COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_estado`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estados`
--

LOCK TABLES `estados` WRITE;
/*!40000 ALTER TABLE `estados` DISABLE KEYS */;
INSERT INTO `estados` VALUES (1,'En formación','aprendiz'),(2,'Condicionado','aprendiz'),(3,'Cancelado','aprendiz'),(4,'Certificado','aprendiz'),(5,'Planta','instructor'),(6,'Contratista','instructor'),(7,'Planta','funcionario'),(8,'Contratista','funcionario'),(9,'Visitante','visitante'),(14,'Retiro voluntario','aprendiz'),(15,'Activo','visitante');
/*!40000 ALTER TABLE `estados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ficha`
--

-- DROP TABLE IF EXISTS `ficha`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ficha` (
  `id_ficha` int NOT NULL AUTO_INCREMENT,
  `numero_ficha` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `programa_formacion` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `ambiente` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jornada` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_instructor` int DEFAULT NULL,
  PRIMARY KEY (`id_ficha`),
  KEY `id_instructor` (`id_instructor`),
  CONSTRAINT `ficha_ibfk_1` FOREIGN KEY (`id_instructor`) REFERENCES `personas` (`id_persona`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ficha`
--

LOCK TABLES `ficha` WRITE;
/*!40000 ALTER TABLE `ficha` DISABLE KEYS */;
INSERT INTO `ficha` VALUES (1,'2824518','Gestion Administrativa','2023-10-02','2025-10-06','201','DIURNA',NULL),(2,'587844','Dibujo Mecanico','2025-11-26','2025-11-26','122','DIURNA',NULL),(3,'2999176','Mantenimiento Mecanico Industrial','2024-07-08','2026-10-07','201','NOCTURNA',NULL),(4,'2928090','Mantenimiento Electronico e Instrumental Industrial','2024-04-15','2026-04-14','201','MIXTA',NULL),(10,'2715071','Gestión Logística','2024-01-15','2024-01-15','301','DIURNA',NULL),(11,'3066202','Análisis y Desarrollo de Software','2024-10-25','2026-07-07','115','DIURNA',NULL),(12,'2950999','Gestión del Talento Humano','1969-12-31','1969-12-31','105','NOCTURNA',NULL),(13,'2650500','Contabilización de Operaciones','1969-12-31','1969-12-31','402','DIURNA',NULL),(14,'2849458','Análisis y Desarrollo de Software','2023-07-11','2026-02-06','Ambiente 301','DIURNA',NULL),(15,'2715072','Gestión Logística','2024-02-01','2025-11-30','Ambiente 205','NOCTURNA',NULL),(16,'2715071','Análisis y Desarrollo de Software','2024-01-15','2025-12-15','Ambiente 301','DIURNA',NULL),(17,'2715072','Gestión Logística','1969-12-31','2025-11-30','Ambiente 205','NOCTURNA',NULL),(18,'2928088','Análisis y Desarrollo de Software','1969-12-31','2025-11-30','Ambiente 205','DIURNA',NULL),(19,'2715071','Análisis y Desarrollo de Software','2024-01-15','2025-12-15','Ambiente 301','DIURNA',NULL),(20,'2715072','Gestión Logística','2024-01-15','2025-11-30','Ambiente 205','NOCTURNA',NULL),(21,'2928088','Análisis y Desarrollo de Software','2024-01-15','2025-11-30','Ambiente 205','DIURNA',NULL);
/*!40000 ALTER TABLE `ficha` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personas`
--

-- DROP TABLE IF EXISTS `personas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personas` (
  `id_persona` int NOT NULL AUTO_INCREMENT,
  `tipo_documento` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_documento` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombres` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellidos` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_rol` int NOT NULL,
  `rh` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_estado` int DEFAULT NULL,
  PRIMARY KEY (`id_persona`),
  UNIQUE KEY `numero_documento` (`numero_documento`),
  KEY `fk_personas_roles` (`id_rol`),
  KEY `id_estado` (`id_estado`),
  CONSTRAINT `fk_personas_roles` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `personas_ibfk_1` FOREIGN KEY (`id_estado`) REFERENCES `estados` (`id_estado`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personas`
--

LOCK TABLES `personas` WRITE;
/*!40000 ALTER TABLE `personas` DISABLE KEYS */;
INSERT INTO `personas` VALUES (5,'CC','1061200855','Steven','Tangarife',NULL,'31290990','steventc@gmail.com',5,NULL,NULL),(6,'CC','1000000','visit123','vista',NULL,'30114151','vist@sena.com',5,NULL,NULL),(7,'CC','1061278994','Andrew','Miller',NULL,'314596320','Andrew12@sena.com',3,'O+',5),(8,'CC','157899945','Jhonatan','Caicedo',NULL,'315846545','jhonatan@sena.com',6,'O-',7),(9,'CC','178994545','luis','Escobar',NULL,'378855246','Luis@sena.com',5,'O+',NULL),(10,'CC','106226262','Andres','Agudelo',NULL,'3219655656','Agudelo@guardiol.com',5,'O+',9),(11,'CC','1061200351','Emmanuel','Ibarra',NULL,'3001234567','Emmanuel@sena.com',4,'O+',1),(12,'CC','1854535456','Gustavo','Rodrigues',NULL,'3012545522','Gustavo@visit.com',5,'O+',NULL),(13,'CC','1285555556','Alvaro','Gutierres',NULL,'312321221','alvaro@correo.com',6,NULL,7),(14,'CC','1203966555','julian','Perez',NULL,'312556956',NULL,5,NULL,NULL),(15,'CC','18784515','Alejandra','Muñoz',NULL,'16151154','aleja@sena.com',4,'o+',4),(16,'CC','123998877','Fuldrip','Osorio',NULL,'3117895263','Fulsito@correo.com',5,NULL,NULL),(17,'CC','1222222222','Freddy','Otoniel',NULL,'31111111',NULL,5,NULL,NULL),(18,'CC','1635626555','Eduardo','Caicedo',NULL,'3201122341','eduardo@sena.com',4,'B+',1),(19,'CC','94424086','david','marquez',NULL,'31748698598','davimare@gmail.com',4,'o+',1),(20,'CC','944240860','david','marquez',NULL,'21135564949','davimare@gmail.com',5,NULL,NULL);
/*!40000 ALTER TABLE `personas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registro_acceso`
--

-- DROP TABLE IF EXISTS `registro_acceso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registro_acceso` (
  `id_registro` int NOT NULL AUTO_INCREMENT,
  `id_persona` int NOT NULL,
  `id_area` int NOT NULL,
  `fecha` date NOT NULL,
  `hora_entrada` time DEFAULT NULL,
  `hora_salida` time DEFAULT NULL,
  `tipo_acceso` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_registro`),
  KEY `id_persona` (`id_persona`),
  KEY `id_area` (`id_area`),
  CONSTRAINT `registro_acceso_ibfk_1` FOREIGN KEY (`id_persona`) REFERENCES `personas` (`id_persona`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `registro_acceso_ibfk_2` FOREIGN KEY (`id_area`) REFERENCES `areas` (`id_area`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registro_acceso`
--

LOCK TABLES `registro_acceso` WRITE;
/*!40000 ALTER TABLE `registro_acceso` DISABLE KEYS */;
INSERT INTO `registro_acceso` VALUES (1,7,1,'2025-11-30','14:30:19',NULL,'ENTRADA'),(2,7,1,'2025-11-30','14:30:29',NULL,'ENTRADA'),(3,7,1,'2025-11-30',NULL,'14:30:31','SALIDA'),(4,7,1,'2025-11-30','14:36:50',NULL,'ENTRADA'),(5,7,1,'2025-11-30',NULL,'14:37:01','SALIDA'),(6,11,1,'2025-11-30','14:49:11',NULL,'ENTRADA'),(7,11,1,'2025-11-30',NULL,'14:49:41','SALIDA'),(8,11,1,'2025-11-30','14:54:10',NULL,'ENTRADA'),(9,11,1,'2025-11-30',NULL,'14:54:20','SALIDA'),(10,11,1,'2025-11-30','15:07:17',NULL,'ENTRADA'),(11,11,1,'2025-11-30',NULL,'16:40:32','SALIDA'),(12,11,1,'2025-12-02','20:35:23',NULL,'ENTRADA'),(13,11,1,'2025-12-02',NULL,'20:35:32','SALIDA'),(14,14,1,'2025-12-02','20:37:00',NULL,'ENTRADA'),(15,15,1,'2025-12-02','21:27:27',NULL,'ENTRADA'),(16,16,1,'2025-12-03','19:31:03',NULL,'ENTRADA'),(17,17,1,'2025-12-03','21:24:43',NULL,'ENTRADA'),(18,17,1,'2025-12-03',NULL,'21:26:46','SALIDA'),(19,18,1,'2025-12-03','21:31:35',NULL,'ENTRADA'),(20,11,1,'2025-12-05','20:39:59',NULL,'ENTRADA'),(21,11,1,'2025-12-05',NULL,'20:40:12','SALIDA'),(22,19,1,'2025-12-05','21:00:55',NULL,'ENTRADA'),(23,20,1,'2025-12-05','21:01:27',NULL,'ENTRADA'),(24,20,1,'2025-12-05',NULL,'21:02:06','SALIDA'),(25,19,1,'2025-12-05',NULL,'21:02:37','SALIDA'),(26,19,1,'2025-12-05','21:02:49',NULL,'ENTRADA'),(27,19,1,'2025-12-05',NULL,'21:12:50','SALIDA'),(28,19,1,'2025-12-05','21:13:53',NULL,'ENTRADA');
/*!40000 ALTER TABLE `registro_acceso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

-- DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `nombre_rol` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) DEFAULT '1',
  `permite_login` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'administrador',1,1),(2,'guarda',1,1),(3,'instructor',1,1),(4,'aprendiz',1,0),(5,'visitante',1,0),(6,'funcionario',1,0);
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

-- DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `tipo_usuario` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `correo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_rol` int NOT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `correo` (`correo`),
  KEY `id_rol` (`id_rol`),
  CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'administrador','admin@correo.com','$2b$10$OiXB87R5uY/t/inoixuKW.Tul4wUDxiEfkkGZTONWcxFFTqLa5Knm',1),(2,'guarda','guarda@correo.com','$2b$10$/Gzmxyla2C0PzibzWj0pYuHLYnHCkDUMgnPo6bsE3d.7M7NuYdrbS',2),(3,'instructor','instructor@correo.com','$2b$10$PRmQ5IMSuTibRmH2oFJXwOQAc1hEYdtSqpVY0za/tL4CZnwYTp4I6',3);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'controlacceso'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-07 16:13:05
