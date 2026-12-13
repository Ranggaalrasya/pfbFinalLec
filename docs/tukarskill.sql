-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: tukarskill
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Current Database: `tukarskill`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `tukarskill` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `tukarskill`;

--
-- Table structure for table `availabilities`
--

DROP TABLE IF EXISTS `availabilities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `availabilities` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `day` enum('senin','selasa','rabu','kamis','jumat','sabtu','minggu') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_availabilities_user` (`user_id`),
  CONSTRAINT `fk_availabilities_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `availabilities`
--

LOCK TABLES `availabilities` WRITE;
/*!40000 ALTER TABLE `availabilities` DISABLE KEYS */;
INSERT INTO `availabilities` VALUES (1,2,'rabu','14:00:00','17:00:00'),(2,2,'sabtu','10:00:00','13:00:00'),(3,3,'selasa','13:00:00','16:00:00'),(4,3,'sabtu','10:00:00','14:00:00'),(5,4,'kamis','15:00:00','18:00:00'),(6,5,'jumat','13:00:00','16:00:00'),(7,6,'senin','16:00:00','19:00:00'),(8,7,'selasa','14:00:00','17:00:00'),(9,7,'sabtu','09:00:00','12:00:00'),(10,8,'rabu','15:00:00','18:00:00'),(11,9,'kamis','13:00:00','16:00:00'),(12,10,'minggu','13:00:00','17:00:00'),(13,2,'senin','13:00:00','16:00:00'),(14,2,'jumat','13:30:00','17:00:00'),(15,3,'kamis','14:00:00','17:00:00'),(16,4,'senin','15:00:00','18:00:00'),(17,4,'rabu','10:00:00','12:30:00'),(18,4,'sabtu','13:00:00','16:00:00'),(19,5,'selasa','13:00:00','16:00:00'),(20,5,'minggu','10:00:00','13:00:00'),(21,6,'rabu','13:00:00','16:00:00'),(22,6,'kamis','15:30:00','18:00:00'),(23,6,'sabtu','15:00:00','18:00:00'),(24,7,'senin','10:00:00','13:00:00'),(25,7,'kamis','13:00:00','16:00:00'),(26,8,'selasa','15:00:00','18:00:00'),(27,8,'jumat','09:00:00','11:30:00'),(28,8,'minggu','14:00:00','17:00:00'),(29,9,'senin','14:00:00','17:00:00'),(30,9,'rabu','16:00:00','19:00:00'),(31,9,'jumat','15:00:00','18:00:00'),(32,10,'selasa','14:00:00','17:30:00'),(33,10,'kamis','16:00:00','19:00:00'),(34,11,'senin','11:00:00','14:00:00'),(35,11,'rabu','14:00:00','17:00:00'),(36,11,'sabtu','10:00:00','13:00:00'),(37,12,'selasa','16:00:00','19:00:00'),(38,12,'kamis','13:00:00','16:00:00'),(39,12,'sabtu','14:00:00','17:00:00'),(40,13,'senin','09:00:00','12:00:00'),(41,13,'rabu','13:00:00','15:30:00'),(42,13,'jumat','13:00:00','16:00:00'),(43,14,'selasa','13:00:00','16:00:00'),(44,14,'jumat','16:00:00','19:00:00'),(45,14,'minggu','15:00:00','18:00:00'),(46,15,'rabu','10:00:00','13:00:00'),(47,15,'kamis','15:00:00','18:00:00'),(48,15,'sabtu','11:00:00','14:00:00'),(49,16,'senin','15:00:00','18:00:00'),(50,16,'kamis','10:00:00','13:00:00'),(51,16,'minggu','09:00:00','12:00:00'),(52,17,'selasa','10:00:00','13:00:00'),(53,17,'jumat','14:00:00','17:00:00'),(54,17,'sabtu','13:00:00','16:00:00'),(55,18,'rabu','15:00:00','18:00:00'),(56,18,'kamis','16:00:00','19:00:00'),(57,18,'sabtu','16:00:00','19:00:00');
/*!40000 ALTER TABLE `availabilities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `badges`
--

DROP TABLE IF EXISTS `badges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `badges` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `icon` varchar(20) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `min_points` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `badges`
--

LOCK TABLES `badges` WRITE;
/*!40000 ALTER TABLE `badges` DISABLE KEYS */;
INSERT INTO `badges` VALUES (1,'Bibit','🌱','Mahasiswa baru terdaftar yang siap berbagi dan belajar',0),(2,'Tunas','🌿','Mulai aktif bertukar skill dan mengumpulkan reputasi',50),(3,'Pohon','🌳','Rutin mengajar dan menjadi teman belajar favorit di kampus',150),(4,'Mentor','🏆','Inspirasi komunitas dengan puluhan sesi tukar skill sukses',300);
/*!40000 ALTER TABLE `badges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `slug` varchar(100) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Pemrograman & Web','pemrograman-web','💻','Pengembangan aplikasi web, mobile, algoritma, dan data science.','2026-10-22 14:34:39'),(2,'Desain Grafis & UI/UX','desain-kreatif','🎨','UI/UX design, ilustrasi digital, branding, dan desain grafis.','2026-10-22 14:34:39'),(3,'Bahasa Asing','bahasa-asing','🗣️','Persiapan TOEFL/IELTS, разговор/percakapan bahasa Inggris, Jepang, Mandarin, & Korea.','2026-10-22 14:34:39'),(4,'Fotografi & Videografi','media-audiovisual','📸','Fotografi, videografi, color grading, dan motion graphics.','2026-10-22 14:34:39'),(5,'Public Speaking & Komunikasi','bisnis-komunikasi','🎤','Public speaking, pitch deck bisnis, kepemimpinan, dan debat.','2026-10-22 14:34:39'),(6,'Tutoring Mata Kuliah','akademik-kuliah','📚','Tutoring kalkulus, statistika, akuntansi, dan mata kuliah inti.','2026-10-22 14:34:39');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exchanges`
--

DROP TABLE IF EXISTS `exchanges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `exchanges` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `requester_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `type` enum('swap','points') NOT NULL DEFAULT 'swap',
  `requested_skill_id` int(11) NOT NULL,
  `offered_skill_id` int(11) DEFAULT NULL,
  `points_cost` int(11) NOT NULL DEFAULT 0,
  `message` text DEFAULT NULL,
  `scheduled_at` datetime NOT NULL,
  `mode` enum('online','offline') NOT NULL DEFAULT 'online',
  `location` varchar(255) DEFAULT NULL,
  `status` enum('pending','accepted','rejected','cancelled','completed') NOT NULL DEFAULT 'pending',
  `requester_confirmed` tinyint(1) NOT NULL DEFAULT 0,
  `receiver_confirmed` tinyint(1) NOT NULL DEFAULT 0,
  `reject_reason` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `completed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_exchanges_requester` (`requester_id`),
  KEY `fk_exchanges_receiver` (`receiver_id`),
  KEY `fk_exchanges_req_skill` (`requested_skill_id`),
  KEY `fk_exchanges_off_skill` (`offered_skill_id`),
  CONSTRAINT `fk_exchanges_off_skill` FOREIGN KEY (`offered_skill_id`) REFERENCES `skills` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_exchanges_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_exchanges_req_skill` FOREIGN KEY (`requested_skill_id`) REFERENCES `skills` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_exchanges_requester` FOREIGN KEY (`requester_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exchanges`
--

LOCK TABLES `exchanges` WRITE;
/*!40000 ALTER TABLE `exchanges` DISABLE KEYS */;
INSERT INTO `exchanges` VALUES (1,2,3,'swap',6,1,0,'Halo Jennifer! Boleh barter belajar UI/UX Figma dengan Web Dev PHP?','2026-10-18 10:00:00','online','Google Meet (meet.google.com/ts-figma-php)','completed',1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33','2026-10-12 16:00:00'),(2,3,9,'swap',17,6,0,'Kak Syifa, mau latihan TOEFL ITP bareng dong, nanti aku ajarin desain Canva Pro!','2026-10-25 14:00:00','offline','Zoom Meeting Komunitas TukarSkill','completed',1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33','2026-10-14 17:00:00'),(3,5,7,'points',10,NULL,15,'Rangga, barter belajar PHP Native dengan Python Data Analysis yuk buat persiapan tugas akhir!','2026-10-28 15:00:00','online','Perpustakaan Lantai 2 — Binus Anggrek','completed',1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33','2026-10-15 15:30:00'),(4,3,12,'swap',3,6,0,'Bagas, tukar ilmu JavaScript ES6+ dengan Design System di Figma yuk!','2026-10-16 16:00:00','online','Discord Voice Channel TukarSkill #1','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-16 18:00:00'),(5,6,10,'swap',15,17,0,'Bro Dimas, ajarin color grading Premiere Pro dong, gantinya kita latihan Public Speaking!','2026-10-17 14:00:00','offline','Creative Student Lounge Kampus','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-17 16:00:00'),(6,11,2,'swap',1,12,0,'Kak Rangga, mau belajar bikin web portofolio HTML/PHP, nanti aku ajarin Kaiwa Bahasa Jepang JLPT N4!','2026-10-18 10:00:00','online','Google Meet','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-18 12:00:00'),(7,13,4,'swap',2,22,0,'Kak Liftya, barter belajar Python Pandas dengan Akuntansi Dasar & Financial Excel yuk!','2026-10-19 13:00:00','online','Microsoft Teams Binus','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-19 15:00:00'),(8,15,3,'swap',6,18,0,'Jennifer, bantuin review UI prototipe aplikasi startup kami ya, nanti aku sharing cara nyusun Pitch Deck juara!','2026-10-20 15:00:00','offline','Co-Working Space Kampus','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-20 17:00:00'),(9,8,11,'swap',12,20,0,'Nadia, ajarin dasar Hiragana & percakapan Jepang dong! Aku siap bantu kalau ada materi Kalkulus/Statistika.','2026-10-21 14:00:00','online','Zoom Meeting','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-21 16:00:00'),(10,9,16,'swap',14,18,0,'Rafiendra, tukar ilmu teknik lighting fotografi produk dengan strategi copywriting TikTok/Reels yuk!','2026-10-21 16:00:00','offline','Taman Kampus & Studio Mini','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-21 18:00:00'),(11,14,7,'swap',11,9,0,'Kak Syifa, mau latihan English Speaking buat pitching klien luar negeri, nanti aku ajarin 3D Modeling di Blender!','2026-10-22 10:00:00','online','Google Meet','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-22 12:00:00'),(12,18,6,'swap',17,5,0,'Revano, ajarin tips presentasi teknis biar gak kaku dong! Gantinya aku ajarin algoritma C++ & keamanan jaringan.','2026-10-22 15:00:00','offline','Student Center Lantai 1','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-22 17:00:00'),(13,12,2,'swap',1,3,0,'Rangga, diskusi arsitektur backend PHP & MySQL yuk, sekalian aku sharing modern JS Fetch API!','2026-10-23 14:00:00','online','Discord TukarSkill','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-23 16:00:00'),(14,17,5,'swap',8,13,0,'Kak Lucky, ajarin bikin poster budaya estetik di Canva Pro ya, nanti aku ajarin percakapan Bahasa Mandarin HSK!','2026-10-23 16:00:00','online','Zoom Meeting','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-23 18:00:00'),(15,10,15,'swap',18,15,0,'Kak Aurelia, mau belajar cara bikin Business Model Canvas buat freelance videoku, gantinya aku ajarin editing Premiere!','2026-10-24 11:00:00','offline','Perpustakaan Kampus','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-24 13:00:00'),(16,7,3,'swap',6,11,0,'Jennifer, ajarin bikin auto-layout komponen di Figma ya! Nanti kita latihan IELTS Speaking Part 2 & 3.','2026-10-24 14:00:00','online','Google Meet','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-24 16:00:00'),(17,15,4,'swap',4,17,0,'Liftya, ajarin query SQL JOIN & agregasi buat baca metrik bisnis dong! Nanti kita latihan public speaking.','2026-10-25 10:00:00','online','Google Meet','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-25 12:00:00'),(18,2,18,'swap',5,1,0,'Daffa, bahas bareng proteksi keamanan web dan optimasi C++ yuk!','2026-10-25 15:00:00','online','Discord Voice','completed',1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33','2026-10-25 17:00:00'),(19,12,3,'swap',6,3,0,'Jennifer, lanjut sesi kedua prototyping mobile app di Figma minggu depan yuk!','2026-11-28 14:00:00','online','Google Meet (meet.google.com/ux-mobile-2)','accepted',0,0,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33',NULL),(20,7,2,'swap',1,10,0,'Rangga, boleh bantu cek struktur database tugas sistem informasiku? Nanti aku kasih tips TOEFL Structure!','2026-11-29 15:30:00','online','Zoom Meeting','accepted',0,0,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33',NULL),(21,15,2,'swap',1,18,0,'Halo Rangga! Mau diskusi teknis pembuatan MVP web startup kampus kami, nanti aku sharing materi Pitch Deck!','2026-11-30 13:00:00','offline','Perpustakaan Binus Anggrek','pending',0,0,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33',NULL);
/*!40000 ALTER TABLE `exchanges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_notif_user` (`user_id`),
  CONSTRAINT `fk_notif_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,2,'Pertukaran skill dengan Jennifer telah selesai! Kamu mendapatkan +35 poin total.','exchange-detail.php?id=1',1,'2026-10-22 14:34:39'),(2,3,'Rangga telah memberikan review bintang 5 untukmu! Cek profilmu.','profile.php',1,'2026-10-22 14:34:39'),(3,9,'Jennifer Lovinda mengirimkan request pertukaran skill: Public Speaking!','exchange-detail.php?id=2',0,'2026-10-22 14:34:39'),(4,7,'Lucky Fadlan mengirimkan request sesi TOEFL menggunakan 15 Poin.','exchange-detail.php?id=3',0,'2026-10-22 14:34:39');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `point_transactions`
--

DROP TABLE IF EXISTS `point_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `point_transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `exchange_id` int(11) DEFAULT NULL,
  `amount` int(11) NOT NULL,
  `type` varchar(50) NOT NULL DEFAULT 'general',
  `description` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_points_user` (`user_id`),
  KEY `fk_points_exchange` (`exchange_id`),
  CONSTRAINT `fk_points_exchange` FOREIGN KEY (`exchange_id`) REFERENCES `exchanges` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_points_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `point_transactions`
--

LOCK TABLES `point_transactions` WRITE;
/*!40000 ALTER TABLE `point_transactions` DISABLE KEYS */;
INSERT INTO `point_transactions` VALUES (1,2,NULL,20,'welcome','Bonus selamat datang akun TukarSkill','2026-10-22 14:34:39'),(2,2,NULL,10,'profile_complete','Bonus melengkapi profil & skill pertama kali','2026-10-22 14:34:39'),(3,2,1,20,'teach_complete','Mengajarkan Web Development ke Jennifer','2026-10-22 14:34:39'),(4,2,1,5,'review_given','Memberikan review untuk Jennifer','2026-10-22 14:34:39'),(5,2,1,10,'five_star','Menerima review bintang 5 dari Jennifer','2026-10-22 14:34:39'),(6,3,NULL,20,'welcome','Bonus selamat datang akun TukarSkill','2026-10-22 14:34:39'),(7,3,NULL,10,'profile_complete','Bonus melengkapi profil & skill pertama kali','2026-10-22 14:34:39'),(8,3,1,20,'teach_complete','Mengajarkan UI/UX Design ke Rangga','2026-10-22 14:34:39'),(9,3,1,5,'review_given','Memberikan review untuk Rangga','2026-10-22 14:34:39'),(10,3,1,10,'five_star','Menerima review bintang 5 dari Rangga','2026-10-22 14:34:39'),(11,5,NULL,20,'welcome','Bonus selamat datang akun TukarSkill','2026-10-22 14:34:39'),(12,5,3,-15,'points_spent','Poin ditahan untuk request TOEFL ke Syifa','2026-10-22 14:34:39'),(13,7,NULL,20,'welcome','Bonus selamat datang akun TukarSkill','2026-10-22 14:34:39');
/*!40000 ALTER TABLE `point_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reviews` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `exchange_id` int(11) NOT NULL,
  `reviewer_id` int(11) NOT NULL,
  `reviewee_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL CHECK (`rating` between 1 and 5),
  `comment` text DEFAULT NULL,
  `is_hidden` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_exchange_reviewer` (`exchange_id`,`reviewer_id`),
  KEY `fk_reviews_reviewer` (`reviewer_id`),
  KEY `fk_reviews_reviewee` (`reviewee_id`),
  CONSTRAINT `fk_reviews_exchange` FOREIGN KEY (`exchange_id`) REFERENCES `exchanges` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_reviews_reviewee` FOREIGN KEY (`reviewee_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_reviews_reviewer` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,1,2,3,5,'Kak Jennifer ngajarin Figma dari dasar auto-layout sampai prototyping interaktif dengan sangat sabar dan terstruktur! Sekarang tugas UI/UX kelompokku jadi jauh lebih rapi.',0,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(2,1,3,2,5,'Rangga jago banget jelasin logika PHP & MySQLi prepared statements! Yang tadinya aku bingung soal koneksi database, dalam 2 jam langsung paham dan jalan lancar.',0,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(3,2,5,7,5,'Gila sih, tips TOEFL Structure dari Syifa bener-bener ngebuka mata! Latihan soal yang biasanya makan waktu lama sekarang bisa dikerjain cepet dan akurat.',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(4,2,7,5,5,'Lucky ngajarin trik komposisi warna dan tipografi di Canva Pro yang belum pernah aku tahu sebelumnya. Desain slide presentasiku langsung naik kelas!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(5,3,4,2,5,'Penjelasan Rangga tentang arsitektur CRUD PHP sangat sistematis dan mudah diikuti. Recommended banget buat teman-teman yang mau belajar web dev!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(6,3,2,4,5,'Liftya ngajarin data cleaning pake Python Pandas dengan studi kasus nyata. Sangat membantu buat persiapan olah data riset kuliah!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(7,4,3,12,5,'Bagas menjelaskan konsep async/await dan Fetch API di JavaScript dengan analogi yang gampang dimengerti oleh desainer seperti aku. Mantap!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(8,4,12,3,5,'Desain aplikasi Flutter-ku jadi jauh lebih konsisten setelah diajarin cara bikin Design System & Component Variants di Figma oleh Jennifer!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(9,5,6,10,5,'Dimas ngajarin workflow video editing dan Lut color grading di Premiere Pro secara detail. Hasil video tugas komunikasiku langsung kelihatan sinematik!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(10,5,10,6,5,'Berkat latihan vokal dan gestur tubuh bareng Revano, aku nggak grogi lagi waktu harus pitching konsep video di depan dosen penguji.',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(11,6,11,2,5,'Terima kasih banyak Kak Rangga! Website portofolio pribadiku akhirnya berhasil jalan di localhost dan tampilannya responsif di HP.',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(12,6,2,11,5,'Nadia ngajarin pelafalan bahasa Jepang dan pola kalimat JLPT dengan sangat menyenangkan. Dapet banyak insight soal beasiswa ke Jepang juga!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(13,7,13,4,5,'Liftya sabar banget membimbing aku instal Jupyter Notebook sampai bisa visualisasi grafik keuangan pake Matplotlib. Mentor data terbaik!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(14,7,4,13,5,'Clarissa jago banget nerangin laporan neraca dan arus kas pake rumus Excel yang efisien. Ilmu akuntansinya kepake banget!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(15,8,15,3,5,'Masukan UX audit dari Jennifer bikin alur onboarding prototipe startup kami jauh lebih intuitif. Partner barter skill paling top di kampus!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(16,8,3,15,5,'Aurelia bener-bener mentor bisnis kelas berat! Diajarin cara menyusun problem-solution fit dan storytelling pitch deck yang memukau juri.',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(17,9,8,11,5,'Cara Nadia ngajarin cara cepat menghafal Hiragana & Katakana pake jembatan keledai efektif banget, dalam sehari udah hafal separuh!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(18,10,9,16,5,'Rafiendra ngajarin cara ngatur arah cahaya lampu studio dan pantulan reflektor buat foto produk. Foto katalog kontenku langsung kelihatan pro!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(19,10,16,9,5,'Amanda ngasih framework hook 3 detik pertama buat video Reels yang langsung bikin views portofolio fotografiku naik drastis!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(20,11,14,7,5,'Latihan simulasi interview dan negosiasi bahasa Inggris bareng Syifa bener-bener ningkatin kepercayaan diriku waktu ngobrol sama klien internasional.',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(21,12,18,6,5,'Tips struktur pembukaan presentasi dari Revano bikin materi keamanan siber yang berat jadi seru dan gampang ditangkap audiens awam!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(22,13,12,2,5,'Diskusi bareng Rangga soal keamanan session, cookie, dan struktur database bener-bener daging semua. Sangat menginspirasi!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(23,14,17,5,5,'Lucky ngasih template grid dan panduan pemilihan font yang keren banget buat poster acara kebudayaan jurusan kami. Xie xie!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(24,15,10,15,5,'Aurelia ngebantu aku memetakan value proposition jasa videografiku lewat Business Model Canvas yang jelas dan aplikatif.',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(25,16,7,3,5,'Sesi kedua belajar Figma bareng Jennifer tetap seru dan penuh ilmu baru! Auto-layout sekarang udah di luar kepala.',0,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(26,17,15,4,5,'Sekarang aku udah lancar nulis query SQL GROUP BY dan JOIN buat narik laporan penjualan mingguan berkat bimbingan Liftya!',0,'2026-11-25 20:23:33','2026-11-25 20:23:33');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skills`
--

DROP TABLE IF EXISTS `skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `skills` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  KEY `fk_skills_category` (`category_id`),
  CONSTRAINT `fk_skills_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skills`
--

LOCK TABLES `skills` WRITE;
/*!40000 ALTER TABLE `skills` DISABLE KEYS */;
INSERT INTO `skills` VALUES (1,1,'Web Development (HTML, CSS, PHP)',NULL,'2026-10-22 14:34:39'),(2,1,'Python & Data Analysis',NULL,'2026-10-22 14:34:39'),(3,1,'JavaScript & React',NULL,'2026-10-22 14:34:39'),(4,1,'Database MySQL & Query Optimization',NULL,'2026-10-22 14:34:39'),(5,1,'Git & GitHub Collaboration',NULL,'2026-10-22 14:34:39'),(6,2,'UI/UX Design (Figma & Prototyping)',NULL,'2026-10-22 14:34:39'),(7,2,'Graphic Design (Adobe Illustrator & Photoshop)',NULL,'2026-10-22 14:34:39'),(8,2,'3D Modeling (Blender)',NULL,'2026-10-22 14:34:39'),(9,2,'Canva for Pitch Deck & Presentation',NULL,'2026-10-22 14:34:39'),(10,3,'Bahasa Inggris (TOEFL & Daily Conversation)',NULL,'2026-10-22 14:34:39'),(11,3,'Bahasa Jepang (JLPT N5-N4)',NULL,'2026-10-22 14:34:39'),(12,3,'Bahasa Mandarin Dasar',NULL,'2026-10-22 14:34:39'),(13,3,'Bahasa Korea (Hangul & Percakapan)',NULL,'2026-10-22 14:34:39'),(14,4,'Fotografi Portrait & Lighting',NULL,'2026-10-22 14:34:39'),(15,4,'Video Editing (Premiere Pro & CapCut)',NULL,'2026-10-22 14:34:39'),(16,4,'Color Grading (DaVinci Resolve)',NULL,'2026-10-22 14:34:39'),(17,5,'Public Speaking & Presentation Skills',NULL,'2026-10-22 14:34:39'),(18,5,'Debat & Argumentasi Kritis',NULL,'2026-10-22 14:34:39'),(19,5,'Interview Kerja & CV Review',NULL,'2026-10-22 14:34:39'),(20,6,'Kalkulus & Aljabar Linear',NULL,'2026-10-22 14:34:39'),(21,6,'Statistika & Probabilitas',NULL,'2026-10-22 14:34:39'),(22,6,'Algoritma & Struktur Data',NULL,'2026-10-22 14:34:39'),(23,6,'Akuntansi Dasar & Keuangan Bisnis',NULL,'2026-10-22 14:34:39');
/*!40000 ALTER TABLE `skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_badges`
--

DROP TABLE IF EXISTS `user_badges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_badges` (
  `user_id` int(11) NOT NULL,
  `badge_id` int(11) NOT NULL,
  `earned_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`,`badge_id`),
  KEY `fk_ub_badge` (`badge_id`),
  CONSTRAINT `fk_ub_badge` FOREIGN KEY (`badge_id`) REFERENCES `badges` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ub_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_badges`
--

LOCK TABLES `user_badges` WRITE;
/*!40000 ALTER TABLE `user_badges` DISABLE KEYS */;
INSERT INTO `user_badges` VALUES (1,1,'2026-10-22 14:34:39'),(1,2,'2026-10-22 14:34:39'),(1,3,'2026-10-22 14:34:39'),(1,4,'2026-10-22 14:34:39'),(2,1,'2026-10-22 14:34:39'),(2,2,'2026-10-22 14:34:39'),(2,3,'2026-11-25 20:23:33'),(2,4,'2026-11-25 20:23:33'),(3,1,'2026-10-22 14:34:39'),(3,2,'2026-10-22 14:34:39'),(3,3,'2026-11-25 20:23:33'),(3,4,'2026-11-25 20:23:33'),(4,1,'2026-10-22 14:34:39'),(4,2,'2026-10-22 14:34:39'),(4,3,'2026-11-25 20:23:33'),(5,1,'2026-10-22 14:34:39'),(5,2,'2026-10-22 14:34:39'),(5,3,'2026-11-25 20:23:33'),(6,1,'2026-10-22 14:34:39'),(6,2,'2026-10-22 14:34:39'),(6,3,'2026-11-25 20:23:33'),(7,1,'2026-10-22 14:34:39'),(7,2,'2026-10-22 14:34:39'),(7,3,'2026-10-22 14:34:39'),(7,4,'2026-11-25 20:23:33'),(8,1,'2026-10-22 14:34:39'),(8,2,'2026-10-22 14:34:39'),(8,3,'2026-11-25 20:23:33'),(9,1,'2026-10-22 14:34:39'),(9,2,'2026-10-22 14:34:39'),(9,3,'2026-11-25 20:23:33'),(10,1,'2026-10-22 14:34:39'),(10,2,'2026-10-22 14:34:39'),(10,3,'2026-10-22 14:34:39'),(11,1,'2026-11-25 20:23:33'),(11,2,'2026-11-25 20:23:33'),(11,3,'2026-11-25 20:23:33'),(12,1,'2026-11-25 20:23:33'),(12,2,'2026-11-25 20:23:33'),(12,3,'2026-11-25 20:23:33'),(13,1,'2026-11-25 20:23:33'),(13,2,'2026-11-25 20:23:33'),(13,3,'2026-11-25 20:23:33'),(14,1,'2026-11-25 20:23:33'),(14,2,'2026-11-25 20:23:33'),(14,3,'2026-11-25 20:23:33'),(15,1,'2026-11-25 20:23:33'),(15,2,'2026-11-25 20:23:33'),(15,3,'2026-11-25 20:23:33'),(15,4,'2026-11-25 20:23:33'),(16,1,'2026-11-25 20:23:33'),(16,2,'2026-11-25 20:23:33'),(16,3,'2026-11-25 20:23:33'),(17,1,'2026-11-25 20:23:33'),(17,2,'2026-11-25 20:23:33'),(18,1,'2026-11-25 20:23:33'),(18,2,'2026-11-25 20:23:33'),(18,3,'2026-11-25 20:23:33');
/*!40000 ALTER TABLE `user_badges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_skills`
--

DROP TABLE IF EXISTS `user_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_skills` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `type` enum('offer','want') NOT NULL,
  `level` enum('pemula','menengah','mahir') NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_skill_type` (`user_id`,`skill_id`,`type`),
  KEY `fk_userskills_skill` (`skill_id`),
  CONSTRAINT `fk_userskills_skill` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_userskills_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_skills`
--

LOCK TABLES `user_skills` WRITE;
/*!40000 ALTER TABLE `user_skills` DISABLE KEYS */;
INSERT INTO `user_skills` VALUES (1,2,1,'offer','mahir','Bisa ajarin dasar HTML, layout CSS modern, sampe koneksi database PHP MySQL','2026-10-22 14:34:39'),(2,2,5,'offer','menengah','Praktek Git branching, commit convention, pull request','2026-10-22 14:34:39'),(3,2,6,'want','pemula','Pengen ngerti cara bikin wireframe & komponen di Figma','2026-10-22 14:34:39'),(4,2,10,'want','menengah','Mau ningkatin kelancaran percakapan bahasa Inggris','2026-10-22 14:34:39'),(5,3,6,'offer','mahir','Figma dari nol, auto-layout, design tokens, sampai interactive prototype','2026-10-22 14:34:39'),(6,3,9,'offer','mahir','Bikin presentasi bisnis & pitch deck visual memukau di Canva','2026-10-22 14:34:39'),(7,3,1,'want','pemula','Pengen tahu cara slicing desain UI jadi kode HTML & CSS','2026-10-22 14:34:39'),(8,3,17,'want','pemula','Pengen percaya diri ngomong pas presentasi project','2026-10-22 14:34:39'),(9,4,7,'offer','mahir','Vektor art, logo design, tipografi di Adobe Illustrator','2026-10-22 14:34:39'),(10,4,1,'want','pemula','Mau belajar bikin portofolio website pribadi pake PHP','2026-10-22 14:34:39'),(11,5,2,'offer','menengah','Python scripting, pengolahan data pandas, jupyter notebook','2026-10-22 14:34:39'),(12,5,10,'want','menengah','Persiapan skor TOEFL minimal 550 untuk syarat kelulusan dan beasiswa.','2026-10-22 14:34:39'),(13,6,23,'offer','menengah','Pencatatan kas UMKM, laporan laba rugi sederhana','2026-10-22 14:34:39'),(14,6,1,'want','pemula','Mau bisa bikin halaman web produk sendiri','2026-10-22 14:34:39'),(15,7,10,'offer','mahir','Strategi menjawab soal Structure, Written Expression, dan Listening TOEFL ITP (Skor 627).','2026-10-22 14:34:39'),(16,7,6,'want','pemula','Ingin belajar dasar pembuatan wireframe dan prototipe aplikasi di Figma.','2026-10-22 14:34:39'),(17,8,4,'offer','mahir','Perancangan ERD, normalisasi, query JOIN kompleks & indexing','2026-10-22 14:34:39'),(18,8,15,'want','pemula','Bikin video reels/tiktok edukasi data yang estetik','2026-10-22 14:34:39'),(19,9,17,'offer','mahir','Teknik vokal, bahasa tubuh, mengatasi grogi saat bicara depan umum','2026-10-22 14:34:39'),(20,9,14,'want','pemula','Ingin belajar teknik fotografi produk menggunakan kamera mirrorless.','2026-10-22 14:34:39'),(21,10,15,'offer','mahir','Editing video sinematik, pacing, sound design, dan color grading di Premiere Pro.','2026-10-22 14:34:39'),(22,10,2,'want','pemula','Ingin belajar dasar pemrograman Python untuk automasi workflow.','2026-10-22 14:34:39'),(23,4,2,'offer','mahir','Analisis data menggunakan Python Pandas, Matplotlib, dan Jupyter Notebook untuk riset kuliah.','2026-11-25 20:23:33'),(24,4,4,'offer','mahir','Perancangan ERD, normalisasi database, dan query SQL kompleks di MySQL/PostgreSQL.','2026-11-25 20:23:33'),(25,4,17,'want','pemula','Ingin melatih kemampuan presentasi data di depan publik agar lebih meyakinkan.','2026-11-25 20:23:33'),(26,5,7,'offer','mahir','Ilustrasi vektor dan pembuatan aset branding menggunakan Adobe Illustrator & Photoshop.','2026-11-25 20:23:33'),(27,5,8,'offer','mahir','Desain deck presentasi profesional, poster lomba, dan feed Instagram dengan Canva Pro.','2026-11-25 20:23:33'),(28,6,17,'offer','mahir','Teknik public speaking tanpa gugup, olah vokal, dan bahasa tubuh untuk sidang/presentasi.','2026-11-25 20:23:33'),(29,6,11,'offer','mahir','Debat bahasa Inggris parlementer (Asian/British Parliamentary) dan critical thinking.','2026-11-25 20:23:33'),(30,6,15,'want','pemula','Ingin belajar memotong dan mengedit video podcast di Adobe Premiere Pro.','2026-11-25 20:23:33'),(31,7,11,'offer','mahir','Latihan speaking IELTS 1-on-1 lengkap dengan koreksi grammar dan pronunciation.','2026-11-25 20:23:33'),(32,8,20,'offer','mahir','Pembahasan soal ujian Kalkulus I & II, turunan, integral, dan deret Taylor.','2026-11-25 20:23:33'),(33,8,21,'offer','mahir','Statistika deskriptif & inferensial, uji hipotesis, regresi, dan olah data SPSS/R.','2026-11-25 20:23:33'),(34,8,12,'want','pemula','Ingin belajar huruf Hiragana, Katakana, dan percakapan Jepang dasar.','2026-11-25 20:23:33'),(35,9,18,'offer','mahir','Copywriting kreatif, penyusunan content pillar, dan strategi kampanye media sosial.','2026-11-25 20:23:33'),(36,9,19,'offer','menengah','Kepemimpinan organisasi mahasiswa, manajemen tim acara kampus, dan negosiasi sponsor.','2026-11-25 20:23:33'),(37,10,16,'offer','menengah','Pembuatan intro animasi logo dan lower-third menggunakan Adobe After Effects.','2026-11-25 20:23:33'),(38,11,12,'offer','mahir','Percakapan Bahasa Jepang (Kaiwa), tata bahasa JLPT N5-N3, dan tips beasiswa MEXT Jepang.','2026-11-25 20:23:33'),(39,11,1,'want','pemula','Ingin membuat website portofolio pribadi menggunakan HTML, CSS, dan PHP dasar.','2026-11-25 20:23:33'),(40,12,3,'offer','mahir','Modern JavaScript (ES6+), DOM Manipulation, Fetch API, dan arsitektur komponen frontend.','2026-11-25 20:23:33'),(41,12,5,'offer','mahir','Struktur Data & Algoritma C++ (Pointer, Linked List, Tree, Graph, Dynamic Programming).','2026-11-25 20:23:33'),(42,12,6,'want','menengah','Ingin memperdalam Design System dan Auto-Layout di Figma untuk aplikasi mobile.','2026-11-25 20:23:33'),(43,13,22,'offer','mahir','Siklus Akuntansi Pengantar, jurnal umum, buku besar, neraca saldo, dan laporan keuangan.','2026-11-25 20:23:33'),(44,13,23,'offer','mahir','Penulisan karya tulis ilmiah, sitasi Mendeley/Zotero, dan penyusunan metodologi skripsi.','2026-11-25 20:23:33'),(45,13,2,'want','pemula','Ingin belajar Python dasar untuk mengolah data keuangan dan akuntansi.','2026-11-25 20:23:33'),(46,14,9,'offer','mahir','3D Modeling, lighting, texturing, dan rendering objek isometrik menggunakan Blender 3D.','2026-11-25 20:23:33'),(47,14,16,'offer','mahir','Motion graphics 2D/3D dan komposisi visual untuk kebutuhan bumper video acara.','2026-11-25 20:23:33'),(48,14,11,'want','menengah','Ingin melatih kemampuan English conversation untuk pitching ke klien luar negeri.','2026-11-25 20:23:33'),(49,15,18,'offer','mahir','Penyusunan Pitch Deck startup, Business Model Canvas, dan proyeksi finansial untuk lomba bisnis.','2026-11-25 20:23:33'),(50,15,17,'offer','mahir','Teknik pitching 5 menit yang memukau juri kompetisi bisnis nasional & internasional.','2026-11-25 20:23:33'),(51,15,4,'want','pemula','Ingin paham cara membaca dan menulis query SQL untuk analisis metrik produk bisnis.','2026-11-25 20:23:33'),(52,16,14,'offer','mahir','Teknik segitiga eksposur (ISO, Aperture, Shutter Speed), komposisi portrait, dan Lightroom.','2026-11-25 20:23:33'),(53,16,7,'want','menengah','Ingin belajar retouching foto tingkat lanjut dan manipulasi gambar di Photoshop.','2026-11-25 20:23:33'),(54,17,13,'offer','mahir','Bahasa Mandarin Dasar-Menengah (Pinyin, nada pelafalan, kosakata HSK 1-4, & percakapan bisnis).','2026-11-25 20:23:33'),(55,17,8,'want','pemula','Ingin belajar mendesain materi presentasi dan poster budaya yang estetik di Canva.','2026-11-25 20:23:33'),(56,18,5,'offer','mahir','Algoritma & Pemrograman C/C++, optimasi memori, serta pengenalan keamanan jaringan & Linux.','2026-11-25 20:23:33'),(57,18,1,'offer','mahir','Keamanan aplikasi web PHP (proteksi SQL Injection, XSS, CSRF, dan autentikasi aman).','2026-11-25 20:23:33'),(58,18,17,'want','pemula','Ingin belajar berbicara di depan umum agar tidak kaku saat mempresentasikan riset teknis.','2026-11-25 20:23:33');
/*!40000 ALTER TABLE `user_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `nim` char(10) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `major` varchar(100) NOT NULL,
  `batch_year` year(4) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `whatsapp` varchar(20) DEFAULT NULL,
  `role` enum('user','student','admin') NOT NULL DEFAULT 'user',
  `points` int(11) NOT NULL DEFAULT 20,
  `total_points` int(11) NOT NULL DEFAULT 20,
  `rating` decimal(3,2) NOT NULL DEFAULT 4.90,
  `profile_bonus_given` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `remember_token` varchar(64) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nim` (`nim`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin TukarSkill','0000000000','admin@tukarskill.id','$2y$10$/OtuKCqS7zTB878T5LBRL.z0Vy8.fg65yMY9lKsGIa48CMCBcCgkq','Computer Science',2024,'Administrator Sistem TukarSkill & Koordinator Komunitas SDG 4.','https://randomuser.me/api/portraits/men/15.jpg','081234567890','admin',500,500,5.00,1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(2,'Rangga Alrasya Nazriel Alamsyah','2902691122','rangga.alrasya@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Computer Science',2025,'Full-Stack Web Developer (PHP, Laravel, JS) & Ketua Kelompok 3 PFB. Senang membantu teman kampus belajar koding dari nol dan ingin mendalami UI/UX Figma.','https://randomuser.me/api/portraits/men/32.jpg','081299887711','user',340,360,4.95,1,1,'cccfa890b4d54f08de563e5d6133885993f41845d6c269013c67d1d49432e231','2026-10-22 14:34:39','2026-11-25 20:23:33'),(3,'Jennifer Lovinda Tampinongkol','2902662860','jennifer.lovinda@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Information Systems',2025,'UI/UX Designer & Product Enthusiast. Sudah menangani 15+ proyek desain aplikasi di Figma. Siap barter ilmu desain dengan pemrograman web atau data!','https://randomuser.me/api/portraits/women/44.jpg','081299887722','user',315,330,4.98,1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(4,'Liftya Muthi Pradipta','2902666165','liftya.muthi@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Visual Communication Design',2025,'Data Analyst & Python Enthusiast. Suka ngulik visualisasi data, SQL, dan machine learning dasar. Ingin belajar public speaking dan pitch deck bisnis.','https://randomuser.me/api/portraits/women/68.jpg','081299887733','user',265,280,4.92,1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(5,'Lucky Fadlan Kusuma Anggoro','2902656750','lucky.fadlan@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Computer Science',2025,'Graphic Designer & Illustrator (Photoshop, Illustrator, Canva Pro). Sering menang lomba poster nasional. Lagi nyari partner latihan speaking TOEFL/IELTS!','https://randomuser.me/api/portraits/men/45.jpg','081299887744','user',240,255,4.88,1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(6,'Revano Hartojo','2902703734','revano.hartojo@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Business Management',2025,'Public Speaker, MC Kampus & Debater Bahasa Inggris. Siap bimbing kamu biar pede presentasi di depan kelas. Ingin belajar video editing Premiere Pro.','https://randomuser.me/api/portraits/men/22.jpg','081299887755','user',215,230,4.90,1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(7,'Syifa Az-Zahra','2902611234','syifa.azzahra@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','English Literature',2024,'Peraih skor TOEFL ITP 627 & IELTS 7.5. Berpengalaman membimbing 20+ mahasiswa lolos seleksi exchange luar negeri. Ingin belajar desain grafis & UI/UX.','https://randomuser.me/api/portraits/women/33.jpg','081299887766','user',295,310,5.00,1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(8,'Budi Santoso','2902623456','budi.santoso@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Data Science',2024,'Asisten Laboratorium Kalkulus & Statistika. Suka ngajarin rumus rumit pake cara simpel. Lagi pengen belajar bahasa Jepang dasar (JLPT N5).','https://randomuser.me/api/portraits/men/64.jpg','081299887777','user',185,200,4.85,1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(9,'Amanda Putri','2902634567','amanda.putri@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Marketing Communication',2025,'Content Creator, Copywriter & Social Media Strategist. Paham algoritma TikTok/Reels dan storytelling. Ingin belajar fotografi produk & lighting.','https://randomuser.me/api/portraits/women/17.jpg','081299887788','user',170,185,4.91,1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(10,'Dimas Pratama','2902645678','dimas.pratama@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Film & Animation',2024,'Videographer & Editor (Premiere Pro, After Effects, DaVinci Resolve). Siap bantu kamu bikin portofolio video sinematik. Ingin belajar Python & Web Dev.','https://randomuser.me/api/portraits/men/11.jpg','081299887799','user',250,265,4.94,1,1,NULL,'2026-10-22 14:34:39','2026-11-25 20:23:33'),(11,'Nadia Kusuma Wardhani','2902692011','nadia.kusuma@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Japanese Literature',2024,'Pemegang sertifikat JLPT N2 & penerima beasiswa pertukaran pelajar ke Tokyo. Senang mengajar percakapan bahasa Jepang & Kanji.','https://randomuser.me/api/portraits/women/65.jpg','6281290001111','user',225,240,4.96,1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(12,'Bagas Arya Wibowo','2902692012','bagas.arya@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Computer Science',2023,'Mobile App Developer (Flutter & React Native) dan finalis Gemastik. Suka berbagi ilmu arsitektur aplikasi dan Git workflow.','https://randomuser.me/api/portraits/men/75.jpg','6281290001112','user',280,295,4.93,1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(13,'Clarissa Valery Tan','2902692013','clarissa.tan@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Accounting & Finance',2024,'Juara 1 Accounting Olympiad & tutor sebaya Akuntansi Dasar serta Excel Financial Modeling. Ingin belajar Python untuk analisis data.','https://randomuser.me/api/portraits/women/24.jpg','6281290001113','user',195,210,4.97,1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(14,'Farhan Rizky Maulana','2902692014','farhan.rizky@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Visual Communication Design',2024,'3D Artist (Blender) & Motion Designer. Sering bikin aset 3D interaktif buat web dan game. Ingin belajar bahasa Inggris bisnis.','https://randomuser.me/api/portraits/men/86.jpg','6281290001114','user',160,175,4.89,1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(15,'Aurelia Michelle Wijaya','2902692015','aurelia.wijaya@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','International Business Management',2023,'Co-founder startup kampus & pemenang Business Case Competition tingkat Asia Tenggara. Siap mentoring Pitch Deck & Business Model Canvas.','https://randomuser.me/api/portraits/women/50.jpg','6281290001115','user',305,320,4.99,1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(16,'Rafiendra Putra Pratama','2902692016','rafiendra.putra@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Photography & Film',2025,'Fotografer portrait & event kampus sejak SMA. Hafal teknik komposisi, studio lighting, dan Lightroom color grading.','https://randomuser.me/api/portraits/men/54.jpg','6281290001116','user',145,160,4.87,1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(17,'Kezia Anastasya','2902692017','kezia.anastasya@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Chinese Literature',2024,'Lulusan HSK 5 Mandarin & tutor percakapan bahasa Mandarin bisnis sehari-hari. Ingin belajar UI/UX Design dan Canva.','https://randomuser.me/api/portraits/women/79.jpg','6281290001117','user',130,145,4.92,1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33'),(18,'Daffa Ghifari Ramadhan','2902692018','daffa.ghifari@binus.ac.id','$2y$10$LT4BGOYhxhfZKN2V674I.uDZ5dBoyEVPGyOevY.0TfVIlTQUVH47y','Cyber Security',2023,'CTF Player & Linux/Network Security enthusiast. Bisa ngajarin dasar keamanan web, SQL Injection defense, dan Struktur Data C++.','https://randomuser.me/api/portraits/men/19.jpg','6281290001118','user',210,225,4.91,1,1,NULL,'2026-11-25 20:23:33','2026-11-25 20:23:33');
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

-- Dump completed on 2026-11-25 20:24:47
