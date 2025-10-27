-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: social_media
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `comment_id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `comment_text` varchar(255) DEFAULT NULL,
  `comment_date` date DEFAULT NULL,
  PRIMARY KEY (`comment_id`),
  KEY `post_id` (`post_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`post_id`),
  CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
INSERT INTO `comments` VALUES (1,1,2,'That’s great, keep going!','2024-10-11'),(2,1,3,'SQL can be fun once you master it.','2024-10-12'),(3,2,5,'Goa trip looks amazing!','2024-10-12'),(4,3,6,'Python is my favorite too!','2024-10-13'),(5,4,7,'Totally agree with this!','2024-10-13'),(6,5,8,'Midnight debugging squad ?','2024-10-14'),(7,6,9,'Will try that mask soon!','2024-10-15'),(8,7,10,'Share your playlist please!','2024-10-16'),(9,8,11,'Canva is super easy!','2024-10-17'),(10,9,12,'Gujarati food is the best ?','2024-10-18'),(11,10,13,'Yes, new tech always excites me!','2024-10-19'),(12,11,14,'Yoga is the secret to energy!','2024-10-20'),(13,12,15,'AI is taking over everything!','2024-10-21'),(14,13,16,'That’s the perfect combo!','2024-10-22'),(15,14,17,'Wow, congrats on your site!','2024-10-23'),(16,15,18,'Festive mood on! ?','2024-10-24'),(17,5,19,'I feel you bro ?','2024-10-14'),(18,10,20,'New tech stack? Tell us more!','2024-10-19'),(19,3,1,'Python lovers unite!','2024-10-12'),(20,7,4,'Coding music is life!','2024-10-16'),(21,9,5,'Gujarati thali ?','2024-10-18'),(22,12,6,'AI + data = future','2024-10-21'),(23,13,8,'Coffee forever ☕','2024-10-22'),(24,14,9,'Proud of you!','2024-10-23'),(25,15,10,'Happy festival to all!','2024-10-24'),(26,8,11,'Canva is my favorite too.','2024-10-17'),(27,11,12,'Morning routine goals!','2024-10-20'),(28,1,13,'Learning SQL too ?','2024-10-11'),(29,4,14,'Books ❤️ always.','2024-10-13'),(30,2,15,'Goa forever ?️','2024-10-12');
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-27 12:09:04
