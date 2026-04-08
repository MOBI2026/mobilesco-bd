-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: erp_mobilesco
-- ------------------------------------------------------
-- Server version	8.0.41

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

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_categoria_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,_binary '','','2026-03-20 01:39:17.322806','2026-03-20 01:39:17.322806','Primaria'),(2,_binary '','','2026-03-20 01:39:24.236048','2026-03-20 01:39:24.236048','Secundaria'),(3,_binary '','','2026-03-20 01:47:44.944249','2026-03-20 01:47:44.944249','Prescolar');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `centro_trabajo`
--

DROP TABLE IF EXISTS `centro_trabajo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `centro_trabajo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) DEFAULT NULL,
  `capacidad_diaria` double DEFAULT NULL,
  `codigo` varchar(20) NOT NULL,
  `costo_hora` double NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `horas_disponibles_dia` double DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `unidad_capacidad` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_centro_trabajo_codigo` (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `centro_trabajo`
--

LOCK TABLES `centro_trabajo` WRITE;
/*!40000 ALTER TABLE `centro_trabajo` DISABLE KEYS */;
INSERT INTO `centro_trabajo` VALUES (1,_binary '',NULL,'CORTADORA-01',0.01,'','2026-03-20 02:01:17.795865','2026-03-20 01:51:23.431746',8,'Sierra ',''),(2,_binary '',NULL,'DOBLADORA-01',0.01,'','2026-03-20 01:57:59.124962','2026-03-20 01:54:02.739639',8,'Dobladora industrial',''),(3,_binary '',NULL,'SOLD-01',0.01,'','2026-03-20 01:58:05.315083','2026-03-20 01:55:04.118022',8,'Planta soldadora',''),(4,_binary '',NULL,'LAV-01',0.01,'','2026-03-20 01:58:34.956973','2026-03-20 01:58:34.956973',8,'Mesa de lavado',''),(5,_binary '',NULL,'HOR-01',0.01,'','2026-03-20 01:59:27.746975','2026-03-20 01:59:27.746975',NULL,'Horno industrial',''),(6,_binary '',NULL,'BARRE-01',0.01,'','2026-03-20 02:00:58.949772','2026-03-20 02:00:58.949772',NULL,'Barrenadora ',''),(7,_binary '',NULL,'CARP-01',0.01,'','2026-03-20 02:04:42.755157','2026-03-20 02:04:42.755157',NULL,'Mesa de carpinteria',''),(8,_binary '',NULL,'ARM-01',0.01,'','2026-03-20 02:05:32.481382','2026-03-20 02:05:32.481382',NULL,'Mesa de Armado','');
/*!40000 ALTER TABLE `centro_trabajo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compra`
--

DROP TABLE IF EXISTS `compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compra` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `estado` varchar(20) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_compra` date NOT NULL,
  `fecha_recepcion` date DEFAULT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `folio` varchar(50) DEFAULT NULL,
  `impuesto` double DEFAULT NULL,
  `numero_documento` varchar(50) DEFAULT NULL,
  `observaciones` varchar(500) DEFAULT NULL,
  `subtotal` double DEFAULT NULL,
  `tipo_documento` varchar(30) DEFAULT NULL,
  `total` double DEFAULT NULL,
  `proveedor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_compra_proveedor` (`proveedor_id`),
  CONSTRAINT `fk_compra_proveedor` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedor` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compra`
--

LOCK TABLES `compra` WRITE;
/*!40000 ALTER TABLE `compra` DISABLE KEYS */;
INSERT INTO `compra` VALUES (1,_binary '','RECIBIDA','2026-03-20 02:41:38.820275','2026-03-20','2026-03-19','2026-03-20 02:41:05.201639','COMP-001',0,'FAC-01','',607.97,'FACTURA',607.97,1),(2,_binary '','RECIBIDA','2026-03-21 02:44:43.123248','2026-03-21','2026-03-20','2026-03-21 02:43:38.373983','COMP-0030',0,'521564','',210,'FACTURA',210,1);
/*!40000 ALTER TABLE `compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `costo_indirecto`
--

DROP TABLE IF EXISTS `costo_indirecto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `costo_indirecto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) DEFAULT NULL,
  `base_distribucion` enum('COSTO_DIRECTO','HORAS_MAQUINA','HORAS_MOD','METROS_CUADRADOS','PESO','UNIDADES','VOLUMEN') NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `monto_mensual` double DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `porcentaje_asignado` double DEFAULT NULL,
  `tasa_variable` double DEFAULT NULL,
  `tipo` enum('FIJO','VARIABLE') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_costo_indirecto_codigo` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `costo_indirecto`
--

LOCK TABLES `costo_indirecto` WRITE;
/*!40000 ALTER TABLE `costo_indirecto` DISABLE KEYS */;
/*!40000 ALTER TABLE `costo_indirecto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_compra`
--

DROP TABLE IF EXISTS `detalle_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_compra` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad` double NOT NULL,
  `cantidad_recibida` double DEFAULT NULL,
  `factor_conversion` double NOT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `observaciones` varchar(255) DEFAULT NULL,
  `precio_unitario` double NOT NULL,
  `subtotal` double DEFAULT NULL,
  `compra_id` bigint NOT NULL,
  `insumo_id` bigint NOT NULL,
  `unidad_compra_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_detalle_compra` (`compra_id`),
  KEY `fk_detalle_insumo` (`insumo_id`),
  KEY `fk_detalle_unidad_compra` (`unidad_compra_id`),
  CONSTRAINT `fk_detalle_compra` FOREIGN KEY (`compra_id`) REFERENCES `compra` (`id`),
  CONSTRAINT `fk_detalle_insumo` FOREIGN KEY (`insumo_id`) REFERENCES `insumo` (`id`),
  CONSTRAINT `fk_detalle_unidad_compra` FOREIGN KEY (`unidad_compra_id`) REFERENCES `unidad_medida` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_compra`
--

LOCK TABLES `detalle_compra` WRITE;
/*!40000 ALTER TABLE `detalle_compra` DISABLE KEYS */;
INSERT INTO `detalle_compra` VALUES (1,1,1,6,'2026-03-20 02:41:05.209154','2026-03-20 02:41:05.209154','',126,126,1,1,7),(2,10,10,1,'2026-03-20 02:41:05.220664','2026-03-20 02:41:05.220664','',11.76,117.6,1,2,1),(3,10,10,1,'2026-03-20 02:41:05.222667','2026-03-20 02:41:05.222667','',11.2,112,1,3,4),(4,1,1,1,'2026-03-20 02:41:05.224727','2026-03-20 02:41:05.224727','',28.87,28.87,1,4,1),(5,10,10,1,'2026-03-20 02:41:05.226726','2026-03-20 02:41:05.226726','',21.23,212.3,1,5,1),(6,10,10,1,'2026-03-20 02:41:05.228730','2026-03-20 02:41:05.228730','',0.2,2,1,6,1),(7,10,10,1,'2026-03-20 02:41:05.231727','2026-03-20 02:41:05.231727','',0.92,9.200000000000001,1,7,1),(8,1,1,6,'2026-03-21 02:43:38.386146','2026-03-21 02:43:38.386146','',200,200,2,1,7),(9,1,1,1,'2026-03-21 02:43:38.391656','2026-03-21 02:43:38.391656','',10,10,2,4,1);
/*!40000 ALTER TABLE `detalle_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `distribucion_costo`
--

DROP TABLE IF EXISTS `distribucion_costo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `distribucion_costo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `anio` int NOT NULL,
  `base_calculo` double DEFAULT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `mes` int NOT NULL,
  `monto_asignado` double NOT NULL,
  `porcentaje_participacion` double DEFAULT NULL,
  `costo_indirecto_id` bigint NOT NULL,
  `producto_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_distribucion_mensual` (`costo_indirecto_id`,`producto_id`,`anio`,`mes`),
  KEY `fk_distribucion_producto` (`producto_id`),
  CONSTRAINT `fk_distribucion_costo` FOREIGN KEY (`costo_indirecto_id`) REFERENCES `costo_indirecto` (`id`),
  CONSTRAINT `fk_distribucion_producto` FOREIGN KEY (`producto_id`) REFERENCES `producto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `distribucion_costo`
--

LOCK TABLES `distribucion_costo` WRITE;
/*!40000 ALTER TABLE `distribucion_costo` DISABLE KEYS */;
/*!40000 ALTER TABLE `distribucion_costo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleados` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `apellido_materno` varchar(80) DEFAULT NULL,
  `apellido_paterno` varchar(80) NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `foto_url` varchar(300) DEFAULT NULL,
  `nombre` varchar(80) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleados`
--

LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
INSERT INTO `empleados` VALUES (1,_binary '','Perez','Aguilar','2003-03-25','2026-03-20 01:25:07.188546','/uploads/empleados/1/perfil/f762360f-00ae-4317-b3bf-2b57b3fb420a.jpg','Nahum','7712345678');
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `familia`
--

DROP TABLE IF EXISTS `familia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `familia` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `padre_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_familia_nombre_padre` (`nombre`,`padre_id`),
  KEY `fk_familia_padre` (`padre_id`),
  CONSTRAINT `fk_familia_padre` FOREIGN KEY (`padre_id`) REFERENCES `familia` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `familia`
--

LOCK TABLES `familia` WRITE;
/*!40000 ALTER TABLE `familia` DISABLE KEYS */;
INSERT INTO `familia` VALUES (1,_binary '','','2026-03-20 01:32:16.031913','2026-03-20 01:32:16.031913','Sillas',NULL);
/*!40000 ALTER TABLE `familia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insumo`
--

DROP TABLE IF EXISTS `insumo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insumo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `columna` varchar(255) DEFAULT NULL,
  `descripcion` varchar(500) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `fila` varchar(255) DEFAULT NULL,
  `nombre` varchar(150) NOT NULL,
  `stock_actual` double NOT NULL,
  `stock_minimo` double DEFAULT NULL,
  `ubicacion` varchar(255) DEFAULT NULL,
  `unidad_medida_id` bigint NOT NULL,
  `codigo` varchar(150) NOT NULL,
  `costo_cotizar` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_insumo_nombre` (`nombre`),
  KEY `fk_insumo_unidad_medida` (`unidad_medida_id`),
  CONSTRAINT `fk_insumo_unidad_medida` FOREIGN KEY (`unidad_medida_id`) REFERENCES `unidad_medida` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insumo`
--

LOCK TABLES `insumo` WRITE;
/*!40000 ALTER TABLE `insumo` DISABLE KEYS */;
INSERT INTO `insumo` VALUES (1,_binary '','3','','2026-03-21 02:44:43.123248','2026-03-20 02:26:43.727033','1','Tubo 3/4 calibre 18',22,10,'A',6,'',NULL),(2,_binary '','3','','2026-03-20 02:41:38.820275','2026-03-20 02:28:58.851426','1','Soldadura',10,10,'A',1,'',NULL),(3,_binary '','3','','2026-03-20 02:41:38.820275','2026-03-20 02:30:21.971255','1','Pintura',10,1,'A',4,'',NULL),(4,_binary '','','','2026-03-21 02:44:43.123248','2026-03-20 02:30:48.685489','','Asiento',2,1,'',1,'',NULL),(5,_binary '','','','2026-03-20 02:41:38.820275','2026-03-20 02:31:13.349024','','Respaldo',10,1,'',1,'',NULL),(6,_binary '','','','2026-03-20 02:41:38.820275','2026-03-20 02:32:07.811974','','Tapones 3/4',10,1,'',1,'',NULL),(7,_binary '','','','2026-03-20 02:41:38.821274','2026-03-20 02:34:11.754793','','Remaches 614',10,1,'',1,'',NULL);
/*!40000 ALTER TABLE `insumo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kardex`
--

DROP TABLE IF EXISTS `kardex`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kardex` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `ajuste_id` bigint DEFAULT NULL,
  `cantidad` double NOT NULL,
  `compra_id` bigint DEFAULT NULL,
  `concepto` varchar(30) NOT NULL,
  `costo_total` double NOT NULL,
  `costo_unitario` double NOT NULL,
  `documento` varchar(50) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `observaciones` varchar(255) DEFAULT NULL,
  `produccion_id` bigint DEFAULT NULL,
  `referencia` varchar(100) DEFAULT NULL,
  `stock_anterior` double NOT NULL,
  `stock_nuevo` double NOT NULL,
  `tipo` varchar(10) NOT NULL,
  `usuario` varchar(50) DEFAULT NULL,
  `insumo_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_kardex_insumo` (`insumo_id`),
  CONSTRAINT `fk_kardex_insumo` FOREIGN KEY (`insumo_id`) REFERENCES `insumo` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kardex`
--

LOCK TABLES `kardex` WRITE;
/*!40000 ALTER TABLE `kardex` DISABLE KEYS */;
INSERT INTO `kardex` VALUES (1,NULL,6,1,'COMPRA',126,21,'FAC-01','2026-03-20 02:41:38.804076','2026-03-20 02:41:38.804076','Entrada por compra: COMP-001',NULL,'Compra #1',16,22,'ENTRADA',NULL,1),(2,NULL,10,1,'COMPRA',117.6,11.76,'FAC-01','2026-03-20 02:41:38.808075','2026-03-20 02:41:38.808075','Entrada por compra: COMP-001',NULL,'Compra #1',10,20,'ENTRADA',NULL,2),(3,NULL,10,1,'COMPRA',112,11.2,'FAC-01','2026-03-20 02:41:38.810076','2026-03-20 02:41:38.810076','Entrada por compra: COMP-001',NULL,'Compra #1',10,20,'ENTRADA',NULL,3),(4,NULL,1,1,'COMPRA',28.87,28.87,'FAC-01','2026-03-20 02:41:38.811074','2026-03-20 02:41:38.811074','Entrada por compra: COMP-001',NULL,'Compra #1',1,2,'ENTRADA',NULL,4),(5,NULL,10,1,'COMPRA',212.3,21.23,'FAC-01','2026-03-20 02:41:38.813077','2026-03-20 02:41:38.813077','Entrada por compra: COMP-001',NULL,'Compra #1',10,20,'ENTRADA',NULL,5),(6,NULL,10,1,'COMPRA',2,0.2,'FAC-01','2026-03-20 02:41:38.815273','2026-03-20 02:41:38.815273','Entrada por compra: COMP-001',NULL,'Compra #1',10,20,'ENTRADA',NULL,6),(7,NULL,10,1,'COMPRA',9.200000000000001,0.92,'FAC-01','2026-03-20 02:41:38.817275','2026-03-20 02:41:38.817275','Entrada por compra: COMP-001',NULL,'Compra #1',10,20,'ENTRADA',NULL,7),(8,NULL,6,2,'COMPRA',200,33.333333333333336,'521564','2026-03-21 02:44:43.113181','2026-03-21 02:44:43.114182','Entrada por compra: COMP-0030',NULL,'Compra #2',22,28,'ENTRADA',NULL,1),(9,NULL,1,2,'COMPRA',10,10,'521564','2026-03-21 02:44:43.117181','2026-03-21 02:44:43.117181','Entrada por compra: COMP-0030',NULL,'Compra #2',2,3,'ENTRADA',NULL,4);
/*!40000 ALTER TABLE `kardex` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `linea_producto`
--

DROP TABLE IF EXISTS `linea_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `linea_producto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_linea_producto_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `linea_producto`
--

LOCK TABLES `linea_producto` WRITE;
/*!40000 ALTER TABLE `linea_producto` DISABLE KEYS */;
INSERT INTO `linea_producto` VALUES (1,_binary '','','2026-03-20 01:34:16.323473','2026-03-20 01:34:16.323473','ISO'),(2,_binary '','','2026-03-20 01:34:28.520463','2026-03-20 01:34:28.520463','STACK');
/*!40000 ALTER TABLE `linea_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `material`
--

DROP TABLE IF EXISTS `material`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `material` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_material_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `material`
--

LOCK TABLES `material` WRITE;
/*!40000 ALTER TABLE `material` DISABLE KEYS */;
INSERT INTO `material` VALUES (1,_binary '','','2026-03-20 01:43:24.221218','2026-03-20 01:43:24.221218','Formaica'),(2,_binary '','','2026-03-20 01:44:00.458365','2026-03-20 01:44:00.458365','Natural'),(3,_binary '','','2026-03-20 01:44:24.649663','2026-03-20 01:44:24.649663','Tela'),(4,_binary '','','2026-03-20 01:44:31.089875','2026-03-20 01:44:31.089875','Vinil');
/*!40000 ALTER TABLE `material` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operacion`
--

DROP TABLE IF EXISTS `operacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operacion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `costo_hora` double DEFAULT NULL,
  `costo_minuto` double DEFAULT NULL,
  `descripcion` varchar(500) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `tiempo_operacion` double NOT NULL,
  `centro_trabajo_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_operacion_codigo` (`codigo`),
  KEY `fk_operacion_centro_trabajo` (`centro_trabajo_id`),
  CONSTRAINT `fk_operacion_centro_trabajo` FOREIGN KEY (`centro_trabajo_id`) REFERENCES `centro_trabajo` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operacion`
--

LOCK TABLES `operacion` WRITE;
/*!40000 ALTER TABLE `operacion` DISABLE KEYS */;
INSERT INTO `operacion` VALUES (1,_binary '','CORTE-01',42.599999999999994,0.71,'Corte de tubo calibre 18 \n- 1x 1.15m\n- 2x 0.76m\n- 1x 0.30m','2026-03-20 02:14:40.072843','2026-03-20 02:09:58.924003','Cortes de tubo para SN01',0.3,1),(2,_binary '','DOB-01',55.800000000000004,0.93,'','2026-03-20 02:14:20.328857','2026-03-20 02:14:20.328857','Doblez para SN-01',0.5,2),(3,_binary '','SOLD-01',51,0.85,'','2026-03-20 02:15:44.934002','2026-03-20 02:15:44.934002','Soldadura para SN-01',0.5,3),(4,_binary '','LAV-01',39,0.65,'','2026-03-20 02:16:50.520319','2026-03-20 02:16:50.520319','Lavado ',1,4),(5,_binary '','PINT-01',39,0.65,'','2026-03-20 02:18:07.190404','2026-03-20 02:18:07.190404','Pintura de estructura',1,5),(6,_binary '','BARRE-01',42.599999999999994,0.71,'','2026-03-20 02:19:06.350083','2026-03-20 02:19:06.350083','Barrenado',0.5,6),(7,_binary '','CARP-01',48,0.8,'','2026-03-20 02:20:14.421049','2026-03-20 02:20:14.421049','Asiento y respaldo',18,7),(8,_binary '','ENS-01',39,0.65,'','2026-03-20 02:21:16.412886','2026-03-20 02:21:16.412886','Colocar Tapones',0.5,8),(9,_binary '','ENS-02',39,0.65,'','2026-03-20 02:22:08.549755','2026-03-20 02:22:08.549755','Ensamblado General',1.5,8),(10,_binary '','ENS-03',39,0.65,'','2026-03-20 02:22:44.398709','2026-03-20 02:22:44.398709','Empaque',1,8);
/*!40000 ALTER TABLE `operacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produccion`
--

DROP TABLE IF EXISTS `produccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produccion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `cantidad` int NOT NULL,
  `costo_total` double DEFAULT NULL,
  `costo_unitario` double DEFAULT NULL,
  `estado` varchar(20) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_fin` datetime(6) DEFAULT NULL,
  `fecha_inicio` datetime(6) DEFAULT NULL,
  `fecha_produccion` date NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `folio` varchar(50) NOT NULL,
  `observaciones` varchar(500) DEFAULT NULL,
  `producto_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKkvae3fi5btpsx6pbipfrfitqq` (`folio`),
  KEY `fk_produccion_producto` (`producto_id`),
  CONSTRAINT `fk_produccion_producto` FOREIGN KEY (`producto_id`) REFERENCES `producto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produccion`
--

LOCK TABLES `produccion` WRITE;
/*!40000 ALTER TABLE `produccion` DISABLE KEYS */;
/*!40000 ALTER TABLE `produccion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produccion_insumo`
--

DROP TABLE IF EXISTS `produccion_insumo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produccion_insumo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad_real` double NOT NULL,
  `cantidad_teorica` double NOT NULL,
  `costo_total` double NOT NULL,
  `costo_unitario` double NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `insumo_id` bigint NOT NULL,
  `produccion_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_prodinsumo_insumo` (`insumo_id`),
  KEY `fk_prodinsumo_produccion` (`produccion_id`),
  CONSTRAINT `fk_prodinsumo_insumo` FOREIGN KEY (`insumo_id`) REFERENCES `insumo` (`id`),
  CONSTRAINT `fk_prodinsumo_produccion` FOREIGN KEY (`produccion_id`) REFERENCES `produccion` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produccion_insumo`
--

LOCK TABLES `produccion_insumo` WRITE;
/*!40000 ALTER TABLE `produccion_insumo` DISABLE KEYS */;
/*!40000 ALTER TABLE `produccion_insumo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produccion_tiempo`
--

DROP TABLE IF EXISTS `produccion_tiempo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produccion_tiempo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `costo_minuto` double NOT NULL,
  `costo_total` double NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `minutos_reales` double NOT NULL,
  `minutos_teoricos` double NOT NULL,
  `centro_trabajo_id` bigint DEFAULT NULL,
  `operacion_id` bigint NOT NULL,
  `produccion_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_prodtiempo_centro` (`centro_trabajo_id`),
  KEY `fk_prodtiempo_operacion` (`operacion_id`),
  KEY `fk_prodtiempo_produccion` (`produccion_id`),
  CONSTRAINT `fk_prodtiempo_centro` FOREIGN KEY (`centro_trabajo_id`) REFERENCES `centro_trabajo` (`id`),
  CONSTRAINT `fk_prodtiempo_operacion` FOREIGN KEY (`operacion_id`) REFERENCES `operacion` (`id`),
  CONSTRAINT `fk_prodtiempo_produccion` FOREIGN KEY (`produccion_id`) REFERENCES `produccion` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produccion_tiempo`
--

LOCK TABLES `produccion_tiempo` WRITE;
/*!40000 ALTER TABLE `produccion_tiempo` DISABLE KEYS */;
/*!40000 ALTER TABLE `produccion_tiempo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `caracteristicas` varchar(500) DEFAULT NULL,
  `descripcion` varchar(500) DEFAULT NULL,
  `dimensiones` varchar(100) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `peso_kg` double DEFAULT NULL,
  `sku` varchar(50) NOT NULL,
  `categoria_id` bigint DEFAULT NULL,
  `linea_id` bigint DEFAULT NULL,
  `material_id` bigint DEFAULT NULL,
  `tipo_producto_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_producto_sku` (`sku`),
  KEY `fk_producto_categoria` (`categoria_id`),
  KEY `fk_producto_linea` (`linea_id`),
  KEY `fk_producto_material` (`material_id`),
  KEY `fk_producto_tipo` (`tipo_producto_id`),
  CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categoria` (`id`),
  CONSTRAINT `fk_producto_linea` FOREIGN KEY (`linea_id`) REFERENCES `linea_producto` (`id`),
  CONSTRAINT `fk_producto_material` FOREIGN KEY (`material_id`) REFERENCES `material` (`id`),
  CONSTRAINT `fk_producto_tipo` FOREIGN KEY (`tipo_producto_id`) REFERENCES `tipo_producto` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,_binary '','','','','2026-03-20 01:48:38.044123','2026-03-20 01:48:38.044123','Prescolar en Formaica',NULL,'SF-01',3,NULL,1,1),(2,_binary '','','Tubo de 3/$ Asiento y Respaldo en Triplay','','2026-03-20 02:24:20.714255','2026-03-20 01:49:32.438998','Prescolar al natural',NULL,'SN-01',3,NULL,2,1),(3,_binary '','','','','2026-03-21 02:49:49.018748','2026-03-21 02:49:49.018748','STACK EN POLIPROPILENO',NULL,'STACK',NULL,2,1,1);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto_insumo`
--

DROP TABLE IF EXISTS `producto_insumo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto_insumo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cantidad` double NOT NULL,
  `desperdicio_porcentaje` double DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `observaciones` varchar(255) DEFAULT NULL,
  `insumo_id` bigint NOT NULL,
  `producto_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_producto_insumo` (`producto_id`,`insumo_id`),
  KEY `fk_bom_insumo` (`insumo_id`),
  CONSTRAINT `fk_bom_insumo` FOREIGN KEY (`insumo_id`) REFERENCES `insumo` (`id`),
  CONSTRAINT `fk_bom_producto` FOREIGN KEY (`producto_id`) REFERENCES `producto` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto_insumo`
--

LOCK TABLES `producto_insumo` WRITE;
/*!40000 ALTER TABLE `producto_insumo` DISABLE KEYS */;
INSERT INTO `producto_insumo` VALUES (4,2.97,0.001,'2026-03-20 02:51:23.155984','2026-03-20 02:51:23.155984','',1,2),(5,1,0.001,'2026-03-20 02:51:23.158984','2026-03-20 02:51:23.158984','',2,2),(6,1,0.001,'2026-03-20 02:51:23.161986','2026-03-20 02:51:23.161986','',3,2),(7,1,0.001,'2026-03-20 02:51:23.165121','2026-03-20 02:51:23.165121','',4,2),(8,1,0.001,'2026-03-20 02:51:23.168120','2026-03-20 02:51:23.168120','',5,2),(9,6,0.001,'2026-03-20 02:51:23.171120','2026-03-20 02:51:23.171120','',6,2),(10,7,0.001,'2026-03-20 02:51:23.174195','2026-03-20 02:51:23.174195','',7,2);
/*!40000 ALTER TABLE `producto_insumo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto_operacion`
--

DROP TABLE IF EXISTS `producto_operacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto_operacion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `cantidad` int NOT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `importe_actividad` double DEFAULT NULL,
  `observaciones` varchar(500) DEFAULT NULL,
  `orden` int NOT NULL,
  `tiempo_total` double DEFAULT NULL,
  `operacion_id` bigint NOT NULL,
  `producto_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_producto_operacion` (`producto_id`,`operacion_id`),
  KEY `fk_prodop_operacion` (`operacion_id`),
  CONSTRAINT `fk_prodop_operacion` FOREIGN KEY (`operacion_id`) REFERENCES `operacion` (`id`),
  CONSTRAINT `fk_prodop_producto` FOREIGN KEY (`producto_id`) REFERENCES `producto` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto_operacion`
--

LOCK TABLES `producto_operacion` WRITE;
/*!40000 ALTER TABLE `producto_operacion` DISABLE KEYS */;
INSERT INTO `producto_operacion` VALUES (1,_binary '',8,'2026-03-20 02:42:27.337916','2026-03-20 02:42:27.337916',1.704,'',0,2.4,1,2),(2,_binary '',8,'2026-03-20 02:42:39.879975','2026-03-20 02:42:39.879975',3.72,'',1,4,2,2),(3,_binary '',8,'2026-03-20 02:43:02.263838','2026-03-20 02:43:02.263838',3.4,'',2,4,3,2),(4,_binary '',1,'2026-03-20 02:43:19.078612','2026-03-20 02:43:19.078612',0.65,'',3,1,4,2),(5,_binary '',1,'2026-03-20 02:43:31.769992','2026-03-20 02:43:31.769992',0.65,'',4,1,5,2),(6,_binary '',7,'2026-03-20 02:43:50.094084','2026-03-20 02:43:50.094084',2.485,'',5,3.5,6,2),(7,_binary '',1,'2026-03-20 02:45:25.039201','2026-03-20 02:45:25.039201',14.4,'',6,18,7,2),(8,_binary '',1,'2026-03-20 02:45:42.646703','2026-03-20 02:45:42.646703',0.325,'',7,0.5,8,2),(9,_binary '',2,'2026-03-20 02:46:07.126174','2026-03-20 02:46:07.126174',1.9500000000000002,'',8,3,9,2),(10,_binary '',1,'2026-03-20 02:46:14.093694','2026-03-20 02:46:14.093694',0.65,'',9,1,10,2);
/*!40000 ALTER TABLE `producto_operacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedor`
--

DROP TABLE IF EXISTS `proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) DEFAULT NULL,
  `apellido_materno` varchar(255) DEFAULT NULL,
  `apellido_paterno` varchar(255) DEFAULT NULL,
  `calle` varchar(255) DEFAULT NULL,
  `ciudad` varchar(255) DEFAULT NULL,
  `codigo_postal` varchar(255) DEFAULT NULL,
  `colonia` varchar(255) DEFAULT NULL,
  `correo` varchar(255) DEFAULT NULL,
  `estado` varchar(255) DEFAULT NULL,
  `fecha_registro` date DEFAULT NULL,
  `fecha_ultimo_contacto` date DEFAULT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `numero_exterior` varchar(255) DEFAULT NULL,
  `numero_interior` varchar(255) DEFAULT NULL,
  `razon_social` varchar(255) DEFAULT NULL,
  `rfc` varchar(255) DEFAULT NULL,
  `telefono` varchar(255) DEFAULT NULL,
  `tipo_insumo` enum('CARPINTERIA','HERRAJES','PINTURA','PLASTICOS','TAPICERIA') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedor`
--

LOCK TABLES `proveedor` WRITE;
/*!40000 ALTER TABLE `proveedor` DISABLE KEYS */;
INSERT INTO `proveedor` VALUES (1,_binary '','Prado','Guillen','','','','','collado@gmail.com','','2026-03-19',NULL,'Diana','','','Grupo Collado','MAC980202LK3','7712345679','HERRAJES');
/*!40000 ALTER TABLE `proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refresh_tokens`
--

DROP TABLE IF EXISTS `refresh_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refresh_tokens` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `expires_at` datetime(6) NOT NULL,
  `revoked_at` datetime(6) DEFAULT NULL,
  `token_hash` varchar(64) NOT NULL,
  `replaced_by_id` bigint DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKo2mlirhldriil2y7krapq4frt` (`token_hash`),
  UNIQUE KEY `UKhkcrwjlidmbl0101irup9g8x5` (`replaced_by_id`),
  KEY `FK1lih5y2npsf8u5o3vhdb9y0os` (`user_id`),
  CONSTRAINT `FK1lih5y2npsf8u5o3vhdb9y0os` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FK8t7pumj9jua4tpa6bdr0kuxsi` FOREIGN KEY (`replaced_by_id`) REFERENCES `refresh_tokens` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refresh_tokens`
--

LOCK TABLES `refresh_tokens` WRITE;
/*!40000 ALTER TABLE `refresh_tokens` DISABLE KEYS */;
INSERT INTO `refresh_tokens` VALUES (1,'2026-04-19 01:25:27.957768','2026-03-20 01:40:38.271252','dc4b5058982cede7a77a7d7633104efaec00b632775ac28adf8a1257b9874824',2,1),(2,'2026-04-19 01:40:38.271252','2026-03-20 01:57:48.476344','a6943f7aadf9c263802d57b32524b06498f34704a0d4750811de20dab03b6cfe',3,1),(3,'2026-04-19 01:57:48.476344','2026-03-20 02:12:50.522808','ef70b236265ff4f34aa0fa8cebd0db47e9d0ebf2867f1217f8da5c5997beef6f',4,1),(4,'2026-04-19 02:12:50.522808','2026-03-20 02:28:31.608986','8f2d90def7d20fcd7983bff62a982b0fe0de3de4c8810b007771beaa316d3d78',5,1),(5,'2026-04-19 02:28:31.608986','2026-03-20 02:43:31.749778','de291c8e2eae0aa0847311b5ff461a4328afa960b84e78612b7a4ff8e85046a0',6,1),(6,'2026-04-19 02:43:31.749778','2026-03-20 02:59:05.804910','95d6b7ce68ba22c2c2275c136bba69a8a093f824684e15c44afffcecade49eea',7,1),(7,'2026-04-19 02:59:05.804910','2026-03-20 03:05:10.175909','8f6ddf60e28d5d2a6ef2cb16f0fa109048635256bf74c6b53a39eba9651b5d6c',NULL,1),(8,'2026-04-19 03:05:14.307912','2026-03-20 03:27:51.628344','4a396c2ae45095c3b81d505b8fef43503e4ad1c12bb82ba76e643d314ba4aea8',9,1),(9,'2026-04-19 03:27:51.628344','2026-03-20 03:43:48.748239','bc00ffcdc938668413dc6a98edbc1a4dd3267eaf8588c4324f83d707f7adf018',10,1),(10,'2026-04-19 03:43:48.748239',NULL,'982039c400da8789beec8d008055da9106dbca326a43ef0c5c488e1d2b356db5',NULL,1),(11,'2026-04-19 03:44:59.884940',NULL,'aeb4314b3b64a31d5d771ca290f4241aa88c586ed1ec952a87ebc8e4c60338df',NULL,1),(12,'2026-04-19 03:48:57.747241',NULL,'ac3def80449420d30020e08f7448e55d779b1debcc22f98c46465cb6de5e90df',NULL,1),(13,'2026-04-19 03:51:27.865595','2026-03-20 04:04:59.403554','6f4e6934adbacb8589019db750833893f43a0a51835d727ba88c770c6b5d7088',NULL,1),(14,'2026-04-19 04:05:05.188107','2026-03-20 04:21:04.720643','dfedf9d5de35afa71b63ea59a1644f566ac896f8d22a9c9e64ece55cd8d7806c',15,1),(15,'2026-04-19 04:21:04.720643',NULL,'008d081420dfb78aab37bc94bd4a4c37397e8466bd29b3a34e059ee5470871da',NULL,1),(16,'2026-04-20 02:32:59.602195','2026-03-21 02:35:31.332263','9921f29b243a1ac8f74d4330dea666f11231120cebe8b35f4164a608fa08443d',NULL,1),(17,'2026-04-20 02:35:36.787881','2026-03-21 02:50:37.893615','d39144ff3ba30a31785fd5627ef94eed1d732ba0c9327795420f611925baaeac',18,1),(18,'2026-04-20 02:50:37.893615','2026-03-23 00:45:04.444190','846d9f2a5b91ebb228074268c39e0266ec71c733128bbd553aa6c3ff2358b1c5',19,1),(19,'2026-04-22 00:45:04.444190',NULL,'33440cdf8b5e20b93c412807a74b16c45c909f9d20a6b9e4ea10d092c47d5f78',NULL,1),(20,'2026-04-22 00:45:43.180516','2026-03-23 00:46:23.364083','472d1e1614acb0c6479916916144510aa5b3fb60108d73dba9e0822b43e839d1',NULL,1),(21,'2026-04-22 00:46:27.886835','2026-03-25 02:03:52.121813','93f151f4b44283144e2d43f7ace205e8e2d2a008c2c9a346a113923eb79a458d',22,1),(22,'2026-04-24 02:03:52.121813',NULL,'e7b47687e2191c7028d4eb61ea2e8e067f357862379a8cf114fb9b581fee8c09',NULL,1);
/*!40000 ALTER TABLE `refresh_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKofx66keruapi6vyqpv6f2or37` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'ADMIN'),(2,'EMPLOYEE');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_producto`
--

DROP TABLE IF EXISTS `tipo_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_producto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `activo` bit(1) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `familia_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_tipo_producto_nombre` (`nombre`),
  KEY `fk_tipo_producto_familia` (`familia_id`),
  CONSTRAINT `fk_tipo_producto_familia` FOREIGN KEY (`familia_id`) REFERENCES `familia` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_producto`
--

LOCK TABLES `tipo_producto` WRITE;
/*!40000 ALTER TABLE `tipo_producto` DISABLE KEYS */;
INSERT INTO `tipo_producto` VALUES (1,_binary '','','2026-03-20 01:46:39.513870','2026-03-20 01:46:39.513870','Silla',1),(2,_binary '','','2026-03-20 01:46:55.513056','2026-03-20 01:46:55.513056','Silla con paleta',1);
/*!40000 ALTER TABLE `tipo_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `unidad_medida`
--

DROP TABLE IF EXISTS `unidad_medida`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unidad_medida` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `estado` bit(1) DEFAULT NULL,
  `fecha_registro` date DEFAULT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `simbolo` varchar(255) DEFAULT NULL,
  `tipo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unidad_medida`
--

LOCK TABLES `unidad_medida` WRITE;
/*!40000 ALTER TABLE `unidad_medida` DISABLE KEYS */;
INSERT INTO `unidad_medida` VALUES (1,_binary '','2026-03-19','Piezas','PZA',''),(2,_binary '','2026-03-19','Juego','JGO',''),(3,_binary '','2026-03-19','Kilogramo','kg',''),(4,_binary '','2026-03-19','Litro','L',''),(5,_binary '','2026-03-19','Pares','par',''),(6,_binary '','2026-03-19','Metro','m',''),(7,_binary '','2026-03-19','Tramo','tr','');
/*!40000 ALTER TABLE `unidad_medida` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `user_id` bigint NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `FKh8ciramu9cc9q3qcqiv4ue8a6` (`role_id`),
  CONSTRAINT `FKh8ciramu9cc9q3qcqiv4ue8a6` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `FKhfh9dx7w3ubf1co1vdev94g3f` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` VALUES (1,1);
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(190) NOT NULL,
  `enabled` bit(1) NOT NULL,
  `last_login_at` datetime(6) DEFAULT NULL,
  `locked` bit(1) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `empleado_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`),
  UNIQUE KEY `UK1x3i83bs11ily5fbktkmxkfg9` (`empleado_id`),
  CONSTRAINT `FKg3jhy2plw09l4a9s47r61npoe` FOREIGN KEY (`empleado_id`) REFERENCES `empleados` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'dev.mobilesco@outlook.com',_binary '',NULL,_binary '\0','$2a$10$WxufIQXeAd/G3ntRp.jJ0.CvTX1kGHTQ1JqZ3rYPkF7fznabZu.TW',1);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-26 19:51:21
