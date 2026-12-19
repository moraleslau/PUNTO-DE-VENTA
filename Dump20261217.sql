-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: tecnoaccesorios
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `detalleventa`
--

DROP TABLE IF EXISTS `detalleventa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalleventa` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `VentaId` int NOT NULL,
  `ProductoId` int NOT NULL,
  `Cantidad` int NOT NULL,
  `PrecioUnitario` decimal(10,2) NOT NULL,
  `Importe` decimal(10,2) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `VentaId` (`VentaId`),
  KEY `ProductoId` (`ProductoId`),
  CONSTRAINT `detalleventa_ibfk_1` FOREIGN KEY (`VentaId`) REFERENCES `ventas` (`Id`),
  CONSTRAINT `detalleventa_ibfk_2` FOREIGN KEY (`ProductoId`) REFERENCES `productos` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalleventa`
--

LOCK TABLES `detalleventa` WRITE;
/*!40000 ALTER TABLE `detalleventa` DISABLE KEYS */;
INSERT INTO `detalleventa` VALUES (1,1,7,1,250.00,250.00),(2,2,11,1,2500.00,2500.00),(3,3,13,1,5000.00,5000.00),(4,4,12,1,180.00,180.00),(5,5,7,1,250.00,250.00),(6,6,12,1,180.00,180.00),(7,7,19,2,60.00,120.00),(8,7,9,1,300.00,300.00),(9,8,7,2,250.00,500.00),(10,9,13,2,5000.00,10000.00);
/*!40000 ALTER TABLE `detalleventa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleados` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `Usuario` varchar(50) NOT NULL,
  `Contrasena` varchar(255) NOT NULL,
  `Activo` tinyint(1) DEFAULT '1',
  `Rol` varchar(20) NOT NULL DEFAULT 'Cajero',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `Usuario` (`Usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleados`
--

LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
INSERT INTO `empleados` VALUES (1,'diana','admin','Admin123',1,'Administrador'),(4,'Cajero de prueba','cajero1','Caja123',1,'Cajero'),(5,'Luis','caja2','Cajaluis',1,'Cajero'),(6,'Mariel','caja3','cajera3',1,'Cajero');
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Codigo` varchar(30) NOT NULL,
  `Nombre` varchar(100) NOT NULL,
  `Categoria` varchar(60) DEFAULT NULL,
  `PrecioCompra` decimal(10,2) NOT NULL,
  `PrecioVenta` decimal(10,2) NOT NULL,
  `Stock` int NOT NULL DEFAULT '0',
  `StockMinimo` int DEFAULT '5',
  `Activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `Codigo` (`Codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,'ACC001','Mouse inlambrico','Accesorios',150.00,250.00,14,5,1),(2,'ACC002','Audifonos','Audio',200.00,359.00,10,5,0),(7,'ACC003','Audifonos','Audio',150.00,250.00,1,5,1),(8,'ACC','Mouse','Acessorios',100.00,260.00,10,5,0),(9,'ACC004','Teclado','Accesorios',200.00,300.00,15,5,1),(11,'ACC005','Cargador','Accesorios',1000.00,2500.00,7,3,1),(12,'ACC006','Audifonos inalambricos','Audio',80.00,180.00,8,3,1),(13,'ACC007','Monitor','Accesorios',2500.00,5000.00,0,1,1),(14,'ACC008','Cargador Tipo C','Cargadores',60.00,120.00,27,9,1),(15,'ACC009','Cable USB Tipo C','Cables',30.00,80.00,29,5,1),(16,'ACC010','Memoria USB 32 GB','Almacenamiento',50.00,130.00,8,3,1),(17,'ACC011','Memoria USB 64 GB','Almacenamiento',70.00,150.00,10,3,1),(18,'ACC012','Bocina Bluetooth','Audio',180.00,300.00,6,3,1),(19,'ACC8','Audifonos de mano','Audio',20.00,60.00,8,4,1);
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ventas`
--

DROP TABLE IF EXISTS `ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ventas` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  `EmpleadoId` int NOT NULL,
  `Subtotal` decimal(10,2) NOT NULL,
  `Total` decimal(10,2) NOT NULL,
  `MetodoPago` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `EmpleadoId` (`EmpleadoId`),
  CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`EmpleadoId`) REFERENCES `empleados` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ventas`
--

LOCK TABLES `ventas` WRITE;
/*!40000 ALTER TABLE `ventas` DISABLE KEYS */;
INSERT INTO `ventas` VALUES (1,'2026-12-04 01:32:15',1,250.00,250.00,'Efectivo'),(2,'2026-12-05 09:15:50',1,2500.00,2500.00,'Efectivo'),(3,'2026-12-08 20:11:11',4,5000.00,5000.00,'Efectivo'),(4,'2026-12-08 21:40:49',4,180.00,180.00,'Efectivo'),(5,'2026-12-08 22:17:03',4,250.00,250.00,'Efectivo'),(6,'2026-12-09 22:38:20',5,180.00,180.00,'Efectivo'),(7,'2026-12-17 10:58:59',1,420.00,420.00,'Efectivo'),(8,'2026-12-17 11:09:10',6,500.00,500.00,'Efectivo'),(9,'2026-12-17 11:12:33',5,10000.00,10000.00,'Efectivo');
/*!40000 ALTER TABLE `ventas` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 13:59:16
