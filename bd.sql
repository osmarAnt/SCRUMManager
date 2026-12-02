-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: scrument
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `burndown_historial`
--

CREATE DATABASE IF NOT EXISTS scrument;
USE scrument;

CREATE USER IF NOT EXISTS 'userScrument'@'localhost' IDENTIFIED BY 'scrument123';
GRANT ALL PRIVILEGES ON scrument.* TO 'userScrument'@'localhost';
FLUSH PRIVILEGES;

DROP TABLE IF EXISTS `burndown_historial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `burndown_historial` (
  `id_sprint` int NOT NULL,
  `fecha` date NOT NULL,
  `puntos_totales` int NOT NULL DEFAULT '0',
  `puntos_completados` int NOT NULL DEFAULT '0',
  `puntos_restantes` int NOT NULL DEFAULT '0',
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_sprint`,`fecha`),
  CONSTRAINT `fk_burndown_sprint` FOREIGN KEY (`id_sprint`) REFERENCES `sprints` (`id_sprint`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `burndown_historial`
--

LOCK TABLES `burndown_historial` WRITE;
/*!40000 ALTER TABLE `burndown_historial` DISABLE KEYS */;
INSERT INTO `burndown_historial` VALUES (1,'2026-10-23',13,8,5,'2026-10-27 04:28:24'),(1,'2026-10-24',13,8,5,'2026-10-27 04:28:24'),(1,'2026-10-25',13,8,5,'2026-10-27 04:28:24'),(1,'2026-10-26',13,13,0,'2026-10-27 04:32:31'),(1,'2026-10-27',13,13,0,'2026-11-24 07:30:03'),(1,'2026-10-28',13,13,0,'2026-11-24 07:30:03'),(1,'2026-10-29',13,13,0,'2026-11-24 07:30:03'),(1,'2026-10-30',13,13,0,'2026-11-24 07:30:03'),(1,'2026-10-31',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-01',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-02',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-03',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-04',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-05',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-06',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-07',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-08',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-09',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-10',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-11',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-12',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-13',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-14',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-15',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-16',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-17',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-18',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-19',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-20',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-21',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-22',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-23',13,13,0,'2026-11-24 07:30:03'),(1,'2026-11-24',13,13,0,'2026-11-24 07:30:03'),(2,'2026-10-26',2,0,2,'2026-10-27 04:28:33'),(2,'2026-10-27',2,2,0,'2026-10-27 13:26:00'),(2,'2026-10-28',2,2,0,'2026-10-28 14:56:48'),(2,'2026-10-29',2,2,0,'2026-11-03 14:13:12'),(2,'2026-10-30',2,2,0,'2026-11-03 14:13:12'),(2,'2026-10-31',2,2,0,'2026-11-03 14:13:12'),(2,'2026-11-01',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-02',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-03',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-04',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-05',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-06',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-07',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-08',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-09',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-10',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-11',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-12',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-13',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-14',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-15',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-16',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-17',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-18',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-19',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-20',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-21',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-22',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-23',2,2,0,'2026-11-24 07:30:09'),(2,'2026-11-24',15,2,13,'2026-11-24 07:30:09'),(2,'2026-11-25',15,10,5,'2026-11-25 14:50:59');
/*!40000 ALTER TABLE `burndown_historial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `capacitaciones_completadas`
--

DROP TABLE IF EXISTS `capacitaciones_completadas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `capacitaciones_completadas` (
  `id_registro` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `tipo_capacitacion` enum('SCRUM_MASTER','PRODUCT_OWNER','DESARROLLADOR') COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_intento` char(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_finalizacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_registro`),
  UNIQUE KEY `uq_capacitacion_intento` (`id_usuario`,`id_intento`),
  KEY `idx_capacitacion_usuario_tipo` (`id_usuario`,`tipo_capacitacion`),
  CONSTRAINT `fk_capacitacion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `capacitaciones_completadas`
--

LOCK TABLES `capacitaciones_completadas` WRITE;
/*!40000 ALTER TABLE `capacitaciones_completadas` DISABLE KEYS */;
/*!40000 ALTER TABLE `capacitaciones_completadas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `criterios_aceptacion`
--

DROP TABLE IF EXISTS `criterios_aceptacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `criterios_aceptacion` (
  `id_criterio` int NOT NULL AUTO_INCREMENT,
  `id_historia` int NOT NULL,
  `descripcion` text NOT NULL,
  `completado` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_criterio`),
  KEY `fk_criterios_historia` (`id_historia`),
  CONSTRAINT `fk_criterios_historia` FOREIGN KEY (`id_historia`) REFERENCES `product_backlog` (`id_historia`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `criterios_aceptacion`
--

LOCK TABLES `criterios_aceptacion` WRITE;
/*!40000 ALTER TABLE `criterios_aceptacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `criterios_aceptacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dod_requisitos`
--

DROP TABLE IF EXISTS `dod_requisitos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dod_requisitos` (
  `id_requisito` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `id_sprint` int DEFAULT NULL,
  `id_historia` int DEFAULT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cumplido` tinyint(1) NOT NULL DEFAULT '0',
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_requisito`),
  KEY `idx_dod_sprint` (`id_sprint`),
  KEY `idx_dod_historia` (`id_historia`),
  KEY `fk_dod_proyecto` (`id_proyecto`),
  CONSTRAINT `fk_dod_historia` FOREIGN KEY (`id_historia`) REFERENCES `product_backlog` (`id_historia`) ON DELETE CASCADE,
  CONSTRAINT `fk_dod_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE,
  CONSTRAINT `fk_dod_sprint` FOREIGN KEY (`id_sprint`) REFERENCES `sprints` (`id_sprint`) ON DELETE CASCADE,
  CONSTRAINT `chk_dod_destino` CHECK ((((`id_sprint` is not null) and (`id_historia` is null)) or ((`id_sprint` is null) and (`id_historia` is not null))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dod_requisitos`
--

LOCK TABLES `dod_requisitos` WRITE;
/*!40000 ALTER TABLE `dod_requisitos` DISABLE KEYS */;
/*!40000 ALTER TABLE `dod_requisitos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `epicas`
--

DROP TABLE IF EXISTS `epicas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `epicas` (
  `id_epica` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` char(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_autor` int DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_epica`),
  UNIQUE KEY `uq_epica_nombre` (`id_proyecto`,`nombre`),
  KEY `fk_epicas_autor` (`id_autor`),
  CONSTRAINT `fk_epicas_autor` FOREIGN KEY (`id_autor`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL,
  CONSTRAINT `fk_epicas_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE,
  CONSTRAINT `chk_epica_color` CHECK (regexp_like(`color`,_utf8mb4'^#[0-9A-Fa-f]{6}$'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `epicas`
--

LOCK TABLES `epicas` WRITE;
/*!40000 ALTER TABLE `epicas` DISABLE KEYS */;
/*!40000 ALTER TABLE `epicas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evidencias_historia`
--

DROP TABLE IF EXISTS `evidencias_historia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evidencias_historia` (
  `id_evidencia` int NOT NULL AUTO_INCREMENT,
  `id_historia` int NOT NULL,
  `id_usuario` int DEFAULT NULL,
  `nombre_original` varchar(255) NOT NULL,
  `nombre_archivo` varchar(255) NOT NULL,
  `tipo_mime` varchar(100) DEFAULT NULL,
  `tamano_bytes` int unsigned DEFAULT NULL,
  `fecha_subida` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_evidencia`),
  KEY `idx_evidencias_historia` (`id_historia`),
  KEY `fk_evidencias_usuario` (`id_usuario`),
  CONSTRAINT `fk_evidencias_historia` FOREIGN KEY (`id_historia`) REFERENCES `product_backlog` (`id_historia`) ON DELETE CASCADE,
  CONSTRAINT `fk_evidencias_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evidencias_historia`
--

LOCK TABLES `evidencias_historia` WRITE;
/*!40000 ALTER TABLE `evidencias_historia` DISABLE KEYS */;
INSERT INTO `evidencias_historia` VALUES (1,1,8,'Actividad XV_Sprint 1.xlsx','08b5745c-5b5b-473d-8902-978629fe23ad.xlsx','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',39467,'2026-10-25 18:36:42'),(2,2,7,'Actividad XV_Sprint 1.xlsx','940202e0-68a5-4677-be4c-6707ec431343.xlsx','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',39467,'2026-10-27 04:32:57'),(3,3,3,'Sprint_2_Scrument.pdf','8b3d67f8-5b99-4379-9077-ef9cbad64130.pdf','application/pdf',351507,'2026-10-28 14:32:56'),(4,5,8,'Scrument_Sprint6xlsb.xlsx','9c664b3a-e2a0-40a8-b64c-ab53e2c54ab0.xlsx','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',53509,'2026-11-25 14:51:25');
/*!40000 ALTER TABLE `evidencias_historia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historial_cambios_historias`
--

DROP TABLE IF EXISTS `historial_cambios_historias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial_cambios_historias` (
  `id_historial` int NOT NULL AUTO_INCREMENT,
  `id_historia` int NOT NULL,
  `id_usuario` int DEFAULT NULL,
  `fecha_modificacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `cambios` text NOT NULL,
  PRIMARY KEY (`id_historial`),
  KEY `idx_historial_historia` (`id_historia`,`id_historial`),
  KEY `fk_historial_usuario` (`id_usuario`),
  CONSTRAINT `fk_historial_historia` FOREIGN KEY (`id_historia`) REFERENCES `product_backlog` (`id_historia`) ON DELETE CASCADE,
  CONSTRAINT `fk_historial_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_cambios_historias`
--

LOCK TABLES `historial_cambios_historias` WRITE;
/*!40000 ALTER TABLE `historial_cambios_historias` DISABLE KEYS */;
/*!40000 ALTER TABLE `historial_cambios_historias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `impedimentos`
--

DROP TABLE IF EXISTS `impedimentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `impedimentos` (
  `id_impedimento` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `id_sprint` int DEFAULT NULL,
  `titulo` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `impacto` enum('Bajo','Medio','Alto') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Medio',
  `estado` enum('Activo','Resuelto') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Activo',
  `solucion` text COLLATE utf8mb4_unicode_ci,
  `id_autor` int DEFAULT NULL,
  `id_resolutor` int DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_resolucion` datetime DEFAULT NULL,
  PRIMARY KEY (`id_impedimento`),
  KEY `idx_impedimentos_proyecto` (`id_proyecto`,`estado`,`fecha_registro`),
  KEY `fk_impedimentos_sprint` (`id_sprint`),
  KEY `fk_impedimentos_autor` (`id_autor`),
  KEY `fk_impedimentos_resolutor` (`id_resolutor`),
  CONSTRAINT `fk_impedimentos_autor` FOREIGN KEY (`id_autor`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL,
  CONSTRAINT `fk_impedimentos_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE,
  CONSTRAINT `fk_impedimentos_resolutor` FOREIGN KEY (`id_resolutor`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL,
  CONSTRAINT `fk_impedimentos_sprint` FOREIGN KEY (`id_sprint`) REFERENCES `sprints` (`id_sprint`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `impedimentos`
--

LOCK TABLES `impedimentos` WRITE;
/*!40000 ALTER TABLE `impedimentos` DISABLE KEYS */;
/*!40000 ALTER TABLE `impedimentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invitaciones_proyecto`
--

DROP TABLE IF EXISTS `invitaciones_proyecto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invitaciones_proyecto` (
  `id_invitacion` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `id_invitado` int NOT NULL,
  `id_invitador` int NOT NULL,
  `rol` enum('Product Owner','Desarrollador') NOT NULL,
  `estado` enum('Pendiente','Aceptada') NOT NULL DEFAULT 'Pendiente',
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_respuesta` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_invitacion`),
  UNIQUE KEY `uq_invitacion_por_proyecto` (`id_proyecto`,`id_invitado`),
  KEY `idx_invitaciones_bandeja` (`id_invitado`,`estado`),
  KEY `fk_invitaciones_invitador` (`id_invitador`),
  CONSTRAINT `fk_invitaciones_invitado` FOREIGN KEY (`id_invitado`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  CONSTRAINT `fk_invitaciones_invitador` FOREIGN KEY (`id_invitador`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  CONSTRAINT `fk_invitaciones_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invitaciones_proyecto`
--

LOCK TABLES `invitaciones_proyecto` WRITE;
/*!40000 ALTER TABLE `invitaciones_proyecto` DISABLE KEYS */;
INSERT INTO `invitaciones_proyecto` VALUES (7,1,2,1,'Product Owner','Aceptada','2026-10-23 13:31:27','2026-10-23 13:33:49'),(8,1,3,1,'Desarrollador','Aceptada','2026-10-23 13:31:41','2026-10-23 13:37:18'),(9,1,7,1,'Desarrollador','Aceptada','2026-10-23 13:31:50','2026-10-23 13:33:36'),(10,1,8,1,'Desarrollador','Aceptada','2026-10-23 13:31:57','2026-10-23 13:39:48'),(11,1,9,1,'Desarrollador','Aceptada','2026-10-23 13:32:03','2026-10-23 13:36:21');
/*!40000 ALTER TABLE `invitaciones_proyecto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lecturas_mensajes_product_owner`
--

DROP TABLE IF EXISTS `lecturas_mensajes_product_owner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lecturas_mensajes_product_owner` (
  `id_mensaje` int NOT NULL,
  `id_usuario` int NOT NULL,
  `fecha_lectura` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_mensaje`,`id_usuario`),
  KEY `fk_lecturas_po_usuario` (`id_usuario`),
  CONSTRAINT `fk_lecturas_po_mensaje` FOREIGN KEY (`id_mensaje`) REFERENCES `mensajes_product_owner` (`id_mensaje`) ON DELETE CASCADE,
  CONSTRAINT `fk_lecturas_po_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lecturas_mensajes_product_owner`
--

LOCK TABLES `lecturas_mensajes_product_owner` WRITE;
/*!40000 ALTER TABLE `lecturas_mensajes_product_owner` DISABLE KEYS */;
INSERT INTO `lecturas_mensajes_product_owner` VALUES (2,2,'2026-10-27 04:32:02'),(2,3,'2026-10-27 13:25:26'),(2,7,'2026-10-27 04:32:18'),(2,8,'2026-10-27 13:26:17');
/*!40000 ALTER TABLE `lecturas_mensajes_product_owner` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mensajes_foro`
--

DROP TABLE IF EXISTS `mensajes_foro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mensajes_foro` (
  `id_mensaje` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `id_autor` int DEFAULT NULL,
  `contenido` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_mensaje`),
  KEY `idx_foro_proyecto_mensaje` (`id_proyecto`,`id_mensaje`),
  KEY `fk_foro_autor` (`id_autor`),
  CONSTRAINT `fk_foro_autor` FOREIGN KEY (`id_autor`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL,
  CONSTRAINT `fk_foro_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mensajes_foro`
--

LOCK TABLES `mensajes_foro` WRITE;
/*!40000 ALTER TABLE `mensajes_foro` DISABLE KEYS */;
INSERT INTO `mensajes_foro` VALUES (1,1,1,'Hola','2026-11-17 09:02:00');
/*!40000 ALTER TABLE `mensajes_foro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mensajes_product_owner`
--

DROP TABLE IF EXISTS `mensajes_product_owner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mensajes_product_owner` (
  `id_mensaje` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `id_autor` int DEFAULT NULL,
  `tipo` enum('Scrum Master','Product Owner') NOT NULL DEFAULT 'Product Owner',
  `titulo` varchar(150) NOT NULL,
  `contenido` text NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_mensaje`),
  KEY `idx_mensajes_po_proyecto_fecha` (`id_proyecto`,`fecha_creacion`,`id_mensaje`),
  KEY `fk_mensajes_po_autor` (`id_autor`),
  CONSTRAINT `fk_mensajes_po_autor` FOREIGN KEY (`id_autor`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL,
  CONSTRAINT `fk_mensajes_po_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mensajes_product_owner`
--

LOCK TABLES `mensajes_product_owner` WRITE;
/*!40000 ALTER TABLE `mensajes_product_owner` DISABLE KEYS */;
INSERT INTO `mensajes_product_owner` VALUES (2,1,1,'Scrum Master','Trabajo','Ya terminar el trabajo','2026-10-27 04:30:09');
/*!40000 ALTER TABLE `mensajes_product_owner` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notificaciones_historias`
--

DROP TABLE IF EXISTS `notificaciones_historias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificaciones_historias` (
  `id_notificacion` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_proyecto` int NOT NULL,
  `id_historia` int NOT NULL,
  `titulo_historia` varchar(150) NOT NULL,
  `leida` tinyint(1) NOT NULL DEFAULT '0',
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_notificacion`),
  KEY `idx_notificaciones_usuario` (`id_usuario`,`leida`),
  KEY `fk_notificaciones_proyecto` (`id_proyecto`),
  KEY `fk_notificaciones_historia` (`id_historia`),
  CONSTRAINT `fk_notificaciones_historia` FOREIGN KEY (`id_historia`) REFERENCES `product_backlog` (`id_historia`) ON DELETE CASCADE,
  CONSTRAINT `fk_notificaciones_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE,
  CONSTRAINT `fk_notificaciones_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificaciones_historias`
--

LOCK TABLES `notificaciones_historias` WRITE;
/*!40000 ALTER TABLE `notificaciones_historias` DISABLE KEYS */;
INSERT INTO `notificaciones_historias` VALUES (1,7,1,4,'Hacer notificacion',1,'2026-11-04 03:32:57'),(2,8,1,5,'Autenticacion',1,'2026-11-04 03:58:54');
/*!40000 ALTER TABLE `notificaciones_historias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `planning_rondas`
--

DROP TABLE IF EXISTS `planning_rondas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planning_rondas` (
  `id_ronda` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `id_historia` int NOT NULL,
  `numero` int NOT NULL,
  `fase` enum('votacion','revelada','repetida','cerrada','cancelada') NOT NULL DEFAULT 'votacion',
  `puntos_acordados` int DEFAULT NULL,
  PRIMARY KEY (`id_ronda`),
  KEY `idx_planning_proyecto_ronda` (`id_proyecto`,`id_ronda`),
  KEY `fk_planning_historia` (`id_historia`),
  CONSTRAINT `fk_planning_historia` FOREIGN KEY (`id_historia`) REFERENCES `product_backlog` (`id_historia`) ON DELETE CASCADE,
  CONSTRAINT `fk_planning_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `planning_rondas`
--

LOCK TABLES `planning_rondas` WRITE;
/*!40000 ALTER TABLE `planning_rondas` DISABLE KEYS */;
INSERT INTO `planning_rondas` VALUES (1,1,1,1,'votacion',NULL);
/*!40000 ALTER TABLE `planning_rondas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `planning_votos`
--

DROP TABLE IF EXISTS `planning_votos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planning_votos` (
  `id_ronda` int NOT NULL,
  `id_usuario` int NOT NULL,
  `carta` varchar(3) DEFAULT NULL,
  PRIMARY KEY (`id_ronda`,`id_usuario`),
  KEY `fk_planning_voto_usuario` (`id_usuario`),
  CONSTRAINT `fk_planning_voto_ronda` FOREIGN KEY (`id_ronda`) REFERENCES `planning_rondas` (`id_ronda`) ON DELETE CASCADE,
  CONSTRAINT `fk_planning_voto_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `planning_votos`
--

LOCK TABLES `planning_votos` WRITE;
/*!40000 ALTER TABLE `planning_votos` DISABLE KEYS */;
INSERT INTO `planning_votos` VALUES (1,3,NULL),(1,7,'8'),(1,8,NULL),(1,9,NULL);
/*!40000 ALTER TABLE `planning_votos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_backlog`
--

DROP TABLE IF EXISTS `product_backlog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_backlog` (
  `id_historia` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `id_sprint` int DEFAULT NULL,
  `id_epica` int DEFAULT NULL,
  `titulo` varchar(150) NOT NULL,
  `descripcion` text NOT NULL,
  `puntos` int DEFAULT NULL,
  `horas_estimadas` decimal(6,2) DEFAULT NULL,
  `valor_negocio` int DEFAULT NULL,
  `prioridad` enum('Alta','Media','Baja') DEFAULT 'Media',
  `orden` int NOT NULL DEFAULT '0',
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `estado_historia` enum('Pendiente','En curso','Terminada','En revision','Aprobada','Rechazada') NOT NULL DEFAULT 'Pendiente',
  `id_responsable` int DEFAULT NULL,
  PRIMARY KEY (`id_historia`),
  KEY `fk_pb_proyecto` (`id_proyecto`),
  KEY `fk_pb_sprint` (`id_sprint`),
  KEY `fk_pb_responsable` (`id_responsable`),
  KEY `fk_pb_epica` (`id_epica`),
  CONSTRAINT `fk_pb_epica` FOREIGN KEY (`id_epica`) REFERENCES `epicas` (`id_epica`) ON DELETE SET NULL,
  CONSTRAINT `fk_pb_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE,
  CONSTRAINT `fk_pb_responsable` FOREIGN KEY (`id_responsable`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL,
  CONSTRAINT `fk_pb_sprint` FOREIGN KEY (`id_sprint`) REFERENCES `sprints` (`id_sprint`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_backlog`
--

LOCK TABLES `product_backlog` WRITE;
/*!40000 ALTER TABLE `product_backlog` DISABLE KEYS */;
INSERT INTO `product_backlog` VALUES (1,1,1,NULL,'Funcionalidad de grafica','Hacer una grafica que registre todo el proyecto con su proceso',8,NULL,12,'Alta',0,'2026-10-23 13:35:39','Aprobada',8),(2,1,1,NULL,'Hacer tablero canva','Realizar un tablero con funciones',5,NULL,4,'Alta',0,'2026-10-25 23:11:37','Aprobada',7),(3,1,2,NULL,'Nivel de valor','Gestionar el esfuerzo de acada quien',2,NULL,5,'Baja',0,'2026-10-25 23:31:34','En revision',3),(4,1,2,NULL,'Hacer notificacion','Hacer notificaciones',5,NULL,2,'Media',0,'2026-11-04 03:31:47','Pendiente',7),(5,1,2,NULL,'Autenticacion','seguridad',8,NULL,4,'Alta',0,'2026-11-04 03:58:08','En revision',8);
/*!40000 ALTER TABLE `product_backlog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proyecto_usuarios`
--

DROP TABLE IF EXISTS `proyecto_usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proyecto_usuarios` (
  `id_proyecto` int NOT NULL,
  `id_usuario` int NOT NULL,
  `rol` enum('Scrum Master','Product Owner','Desarrollador') NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_proyecto`,`id_usuario`),
  KEY `fk_proyecto_usuarios_usuario` (`id_usuario`),
  CONSTRAINT `fk_proyecto_usuarios_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE,
  CONSTRAINT `fk_proyecto_usuarios_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proyecto_usuarios`
--

LOCK TABLES `proyecto_usuarios` WRITE;
/*!40000 ALTER TABLE `proyecto_usuarios` DISABLE KEYS */;
INSERT INTO `proyecto_usuarios` VALUES (1,1,'Scrum Master',1),(1,2,'Product Owner',1),(1,7,'Desarrollador',1),(1,8,'Desarrollador',1);
/*!40000 ALTER TABLE `proyecto_usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proyectos`
--

DROP TABLE IF EXISTS `proyectos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proyectos` (
  `id_proyecto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `objetivo` text,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `repositorio_github` varchar(140) DEFAULT NULL,
  PRIMARY KEY (`id_proyecto`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proyectos`
--

LOCK TABLES `proyectos` WRITE;
/*!40000 ALTER TABLE `proyectos` DISABLE KEYS */;
INSERT INTO `proyectos` VALUES (1,'Proyecto gestion de procesos','Crear una app de scrum que permita organizar tus tareas',1,'2026-10-23 13:30:56','osmarAnt/SCRUMManager');
/*!40000 ALTER TABLE `proyectos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registros_tiempo`
--

DROP TABLE IF EXISTS `registros_tiempo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registros_tiempo` (
  `id_registro` int NOT NULL AUTO_INCREMENT,
  `id_historia` int NOT NULL,
  `id_usuario` int NOT NULL,
  `fecha_trabajo` date NOT NULL,
  `horas` decimal(5,2) NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_registro`),
  KEY `idx_tiempos_historia` (`id_historia`),
  KEY `idx_tiempos_usuario_fecha` (`id_usuario`,`fecha_trabajo`),
  CONSTRAINT `fk_tiempos_historia` FOREIGN KEY (`id_historia`) REFERENCES `product_backlog` (`id_historia`) ON DELETE CASCADE,
  CONSTRAINT `fk_tiempos_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE,
  CONSTRAINT `chk_tiempos_horas` CHECK (((`horas` > 0) and (`horas` <= 24)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registros_tiempo`
--

LOCK TABLES `registros_tiempo` WRITE;
/*!40000 ALTER TABLE `registros_tiempo` DISABLE KEYS */;
/*!40000 ALTER TABLE `registros_tiempo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `retrospectivas_sprint`
--

DROP TABLE IF EXISTS `retrospectivas_sprint`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `retrospectivas_sprint` (
  `id_retrospectiva` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `id_sprint` int NOT NULL,
  `id_usuario` int NOT NULL,
  `aciertos` text NOT NULL,
  `aspectos_mejorar` text NOT NULL,
  `acciones_acordadas` text NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_retrospectiva`),
  UNIQUE KEY `uq_retrospectiva_sprint_usuario` (`id_sprint`,`id_usuario`),
  KEY `fk_retro_proyecto` (`id_proyecto`),
  KEY `fk_retro_usuario` (`id_usuario`),
  CONSTRAINT `fk_retro_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE,
  CONSTRAINT `fk_retro_sprint` FOREIGN KEY (`id_sprint`) REFERENCES `sprints` (`id_sprint`) ON DELETE CASCADE,
  CONSTRAINT `fk_retro_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `retrospectivas_sprint`
--

LOCK TABLES `retrospectivas_sprint` WRITE;
/*!40000 ALTER TABLE `retrospectivas_sprint` DISABLE KEYS */;
/*!40000 ALTER TABLE `retrospectivas_sprint` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reuniones`
--

DROP TABLE IF EXISTS `reuniones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reuniones` (
  `id_reunion` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `id_autor` int DEFAULT NULL,
  `titulo` varchar(150) NOT NULL,
  `tipo` enum('Sprint Planning','Daily Scrum','Sprint Review','Sprint Retrospective','Otra') NOT NULL DEFAULT 'Otra',
  `descripcion` text NOT NULL,
  `fecha_reunion` datetime NOT NULL,
  `modalidad` enum('Presencial','En linea') NOT NULL,
  `lugar_enlace` varchar(500) NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_reunion`),
  KEY `idx_reuniones_proyecto_fecha` (`id_proyecto`,`fecha_reunion`,`id_reunion`),
  KEY `fk_reuniones_autor` (`id_autor`),
  CONSTRAINT `fk_reuniones_autor` FOREIGN KEY (`id_autor`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL,
  CONSTRAINT `fk_reuniones_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reuniones`
--

LOCK TABLES `reuniones` WRITE;
/*!40000 ALTER TABLE `reuniones` DISABLE KEYS */;
INSERT INTO `reuniones` VALUES (1,1,1,'Revision sprint 6','Sprint Review','Revisar historias cumplidas del sprint','2026-11-24 08:00:00','Presencial','Salon cristal','2026-11-24 13:33:39'),(2,1,1,'Planeacion sprint 3','Sprint Planning','Revisar y planear historias para sprint 4','2026-11-10 07:34:00','Presencial','Salon 101','2026-11-24 13:35:10'),(3,1,1,'Seguimiento diario','Daily Scrum','Cada integrante compartirá las actividades realizadas, las tareas que desarrollará durante el día y los posibles impedimentos que estén afectando su progreso.','2026-11-25 07:45:00','Presencial','Salon 102','2026-11-24 13:45:13'),(4,1,1,'Retrospectiva del Sprint 6','Sprint Retrospective','El equipo analizará el desarrollo del Sprint 6, identificará los aspectos que funcionaron correctamente, los problemas encontrados durante el trabajo y las acciones de mejora para el siguiente Sprint.','2026-11-27 07:46:00','Presencial','Salon tc','2026-11-24 13:46:19'),(5,1,1,'Reunión extraordinaria de integración','Otra','Se revisarán los problemas de integración entre el frontend y el backend, se identificarán errores de comunicación con la base de datos y se establecerán actividades para resolver los inconvenientes encontrados.','2026-11-28 07:51:00','Presencial','Salon 8','2026-11-24 13:46:56');
/*!40000 ALTER TABLE `reuniones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `revisiones_historia`
--

DROP TABLE IF EXISTS `revisiones_historia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `revisiones_historia` (
  `id_revision` int NOT NULL AUTO_INCREMENT,
  `id_historia` int NOT NULL,
  `id_revisor` int DEFAULT NULL,
  `decision` enum('Aprobada','Rechazada') NOT NULL,
  `observaciones` text,
  `fecha_revision` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_revision`),
  KEY `idx_revisiones_historia` (`id_historia`,`id_revision`),
  KEY `fk_revisiones_revisor` (`id_revisor`),
  CONSTRAINT `fk_revisiones_historia` FOREIGN KEY (`id_historia`) REFERENCES `product_backlog` (`id_historia`) ON DELETE CASCADE,
  CONSTRAINT `fk_revisiones_revisor` FOREIGN KEY (`id_revisor`) REFERENCES `usuarios` (`id_usuario`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `revisiones_historia`
--

LOCK TABLES `revisiones_historia` WRITE;
/*!40000 ALTER TABLE `revisiones_historia` DISABLE KEYS */;
INSERT INTO `revisiones_historia` VALUES (1,1,2,'Aprobada',NULL,'2026-10-25 18:37:24'),(2,2,2,'Aprobada',NULL,'2026-10-28 14:31:36'),(3,3,2,'Rechazada','Porque si','2026-10-28 14:34:37');
/*!40000 ALTER TABLE `revisiones_historia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sprints`
--

DROP TABLE IF EXISTS `sprints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sprints` (
  `id_sprint` int NOT NULL AUTO_INCREMENT,
  `id_proyecto` int NOT NULL,
  `numero` int NOT NULL,
  `nombre` varchar(120) DEFAULT NULL,
  `objetivo` text NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `duracion_dias` int NOT NULL,
  `capacidad_horas` decimal(7,2) DEFAULT NULL,
  `estado` enum('Planificado','En curso','Finalizado') NOT NULL DEFAULT 'Planificado',
  `fecha_creacion` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_cierre` date DEFAULT NULL,
  PRIMARY KEY (`id_sprint`),
  UNIQUE KEY `uq_sprint_numero` (`id_proyecto`,`numero`),
  CONSTRAINT `fk_sprints_proyecto` FOREIGN KEY (`id_proyecto`) REFERENCES `proyectos` (`id_proyecto`) ON DELETE CASCADE,
  CONSTRAINT `chk_sprint_fechas` CHECK ((`fecha_fin` >= `fecha_inicio`))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sprints`
--

LOCK TABLES `sprints` WRITE;
/*!40000 ALTER TABLE `sprints` DISABLE KEYS */;
INSERT INTO `sprints` VALUES (1,1,1,NULL,'Terminar bien la grafica','2026-10-23','2026-10-26',4,NULL,'Finalizado','2026-10-23 13:40:45','2026-11-24'),(2,1,2,NULL,'Terminar todo','2026-10-27','2026-10-31',5,NULL,'Planificado','2026-10-25 23:29:47',NULL);
/*!40000 ALTER TABLE `sprints` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('Scrum Master','Product Owner','Desarrollador') NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Nino Alessandro','nino','1234','Scrum Master',1),(2,'Cesar Rodrigo','cesar','1234','Product Owner',1),(3,'Francisco','francisco','1234','Desarrollador',1),(7,'Emanuel','emanuel','1234','Desarrollador',1),(8,'Jesus Alfredo','jesus','1234','Desarrollador',1),(9,'Osmar Antonio','osmar','1234','Desarrollador',1);
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'scrument'
--

--
-- Dumping routines for database 'scrument'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 19:34:41
