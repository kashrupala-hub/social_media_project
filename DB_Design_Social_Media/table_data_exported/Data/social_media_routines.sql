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
-- Temporary view structure for view `post_engagement`
--

DROP TABLE IF EXISTS `post_engagement`;
/*!50001 DROP VIEW IF EXISTS `post_engagement`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `post_engagement` AS SELECT 
 1 AS `post_id`,
 1 AS `username`,
 1 AS `total_likes`,
 1 AS `total_comments`,
 1 AS `engagement_score`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `top_posts_ranked`
--

DROP TABLE IF EXISTS `top_posts_ranked`;
/*!50001 DROP VIEW IF EXISTS `top_posts_ranked`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `top_posts_ranked` AS SELECT 
 1 AS `post_id`,
 1 AS `username`,
 1 AS `content`,
 1 AS `total_likes`,
 1 AS `total_comments`,
 1 AS `engagement_score`,
 1 AS `rank_position`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `post_engagement`
--

/*!50001 DROP VIEW IF EXISTS `post_engagement`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `post_engagement` AS select `p`.`post_id` AS `post_id`,`u`.`username` AS `username`,count(distinct `l`.`like_id`) AS `total_likes`,count(distinct `c`.`comment_id`) AS `total_comments`,(count(distinct `l`.`like_id`) + count(distinct `c`.`comment_id`)) AS `engagement_score` from (((`posts` `p` left join `likes` `l` on((`p`.`post_id` = `l`.`post_id`))) left join `comments` `c` on((`p`.`post_id` = `c`.`post_id`))) join `users` `u` on((`p`.`user_id` = `u`.`user_id`))) group by `p`.`post_id`,`u`.`username` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `top_posts_ranked`
--

/*!50001 DROP VIEW IF EXISTS `top_posts_ranked`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `top_posts_ranked` AS select `p`.`post_id` AS `post_id`,`u`.`username` AS `username`,`p`.`content` AS `content`,count(distinct `l`.`like_id`) AS `total_likes`,count(distinct `c`.`comment_id`) AS `total_comments`,((count(distinct `l`.`like_id`) * 1.0) + (count(distinct `c`.`comment_id`) * 2.0)) AS `engagement_score`,rank() OVER (ORDER BY ((count(distinct `l`.`like_id`) * 1.0) + (count(distinct `c`.`comment_id`) * 2.0)) desc )  AS `rank_position` from (((`posts` `p` join `users` `u` on((`p`.`user_id` = `u`.`user_id`))) left join `likes` `l` on((`p`.`post_id` = `l`.`post_id`))) left join `comments` `c` on((`p`.`post_id` = `c`.`post_id`))) group by `p`.`post_id`,`u`.`username`,`p`.`content` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-27 12:09:05
