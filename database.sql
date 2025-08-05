-- MySQL dump 10.19  Distrib 10.3.39-MariaDB, for debian-linux-gnu (aarch64)
--
-- Host: localhost    Database: cms_project_monitoring
-- ------------------------------------------------------
-- Server version	10.3.39-MariaDB-0+deb10u2

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `projects` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `project_name` varchar(255) NOT NULL,
  `initial_team_name` varchar(255) NOT NULL,
  `initial_team_contact` varchar(255) NOT NULL,
  `followup_team_name` varchar(255) NOT NULL,
  `followup_team_contact` varchar(255) NOT NULL,
  `status_project` varchar(100) NOT NULL,
  `google_drive_link` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
INSERT INTO `projects` VALUES (4,'CMS Monitoring Project (website ini)','-----','-----','Tim 1 UGM PI Juni-Agustus 2025','wa.me/6287821017502','','https://drive.google.com/drive/folders/1em1ieaApMcsmaCfnVBf5D3AU8H5dXUvN?usp=share_link','2025-08-04 05:24:07','2025-08-04 06:06:33'),(5,'Wifi Coin','-----','-----','Tim 1 UGM PI Juni - Agustus 2025','wa.me/6287821017502','Still On Going','https://drive.google.com/drive/folders/12h5IUz0t_44P5pKV1UXDs6fbj9GvqPzH?usp=share_link','2025-08-04 06:08:46','2025-08-04 06:08:46'),(6,'CCTV (Monitoring CCTV)','-----','-----','-----','-----','-----','https://drive.google.com/drive/folders/1L__HlS_jBkUjeLH4FDX8KSkY3U4iF3Lo?usp=sharing','2025-08-04 06:10:23','2025-08-04 06:10:23'),(7,'Custom Board Wifi Coin (PCB)','Tim Polinema 2024','-----','Tim Polinema Juli - Oktober 2025','----','Masih Bisa Dikembangkan','https://drive.google.com/drive/folders/1QAgtpD7nh0xNU05Da4Ln9cbWUMQ82jz-?usp=sharing','2025-08-04 06:13:33','2025-08-04 06:13:33'),(8,'Face Recognition','-----','-----','-----','-----','-----','https://drive.google.com/drive/folders/1QeOoVeeSXyUg76c_fu-7mYLr-tnwWyCb?usp=share_link','2025-08-04 06:16:15','2025-08-04 06:16:15'),(9,'Bot Telegram Wifi Coin','Tim Magang UGM 2025 (Mas Wikan)','wa.me/6285729574852','-----','-----','Selesai, Masih bisa dilanjut','https://drive.google.com/drive/folders/1YVRY0NVfSq_9w3aldy9KLWruDfgYmnBn?usp=share_link','2025-08-04 06:17:57','2025-08-04 06:17:57'),(10,'Monitoring CCTV Sekolah','-----','-----','-----','-----','-----','https://drive.google.com/drive/folders/11BjamDP3sRMsW238OQNkYMWISLDn7zWv?usp=share_link','2025-08-04 06:20:59','2025-08-04 06:20:59'),(11,'Monitoring Juanfi','-----','-----','-----','-----','Selesai','https://drive.google.com/drive/folders/1qa83nAUqKgW-W70M_guOcE9S7vbp_x_W?usp=share_link','2025-08-04 06:22:01','2025-08-04 06:22:01'),(12,'Monitoring PPPOE & Hotspot','Tim Magang UGM 2025 (Mas Wikan)','wa.me/6285729574852','-----','-----','Selesai','https://drive.google.com/drive/folders/1ecJPzgs_AG5EWhlVhwv2FqHEkYiIyOuR?usp=share_link','2025-08-04 06:23:40','2025-08-04 06:23:40'),(13,'Panic Button','-----','-----','Tim UGM x Polinema','-----','','https://drive.google.com/drive/folders/1JTXhXWvZPs_ytOtNw6gXf86IXdy98Q4i?usp=share_link','2025-08-04 06:26:23','2025-08-04 06:52:37'),(14,'SOPilot','Tim Magang Polinema 2025','wa.me/62‪85183305689‬','-----','-----','Selesai','https://drive.google.com/drive/folders/14soDStwwWvfEz7-mxycQ9ZWRv1TnrXrN?usp=share_link','2025-08-04 06:40:27','2025-08-04 06:40:27'),(15,'STB','-----','-----','-----','-----','-----','https://drive.google.com/drive/folders/1ayEYDGdyRO98Q_HgbUhZ1PVQFPyKkhlI?usp=share_link','2025-08-04 06:45:37','2025-08-04 06:45:37'),(16,'Telegram (tidak tau project apa)','-----','-----','-----','-----','-----','https://drive.google.com/drive/folders/1ayEYDGdyRO98Q_HgbUhZ1PVQFPyKkhlI?usp=share_link','2025-08-04 06:46:41','2025-08-04 06:46:41'),(17,'VOD','-----','-----','-----','-----','Tidak Tahu','https://drive.google.com/drive/folders/16F9JYftu2mqWIXvGk5uKt_3Dn631s4QP?usp=share_link','2025-08-04 06:55:21','2025-08-04 06:55:21'),(18,'Web Monitoring Wifi Coin','Tim Magang UGM 2025 (Mas Gabriel)','wa.me/6281779000843','Tim 1 UGM PI Juni - Agustus 2025','wa.me/6287821017502','Selesai, masih bisa dikembangkan','https://drive.google.com/drive/folders/1taynpB1w0-QWpJqvpQIwOqCxWoK4Jnid?usp=share_link','2025-08-04 06:58:49','2025-08-04 06:58:49'),(19,'Web Testing Streaming','-----','-----','-----','-----','-----','https://drive.google.com/drive/folders/1U2i8SgYnjC3pjHYjVpgVVVFYMo78favm?usp=share_link','2025-08-04 07:02:04','2025-08-04 07:02:04'),(20,'Widget Cuaca','-----','-----','-----','-----','-----','https://drive.google.com/drive/folders/1LEndiEQygOyXuo4GBH2I1go71x1KZjqV?usp=share_link','2025-08-04 07:03:22','2025-08-04 07:03:22');
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-05  9:18:28
