-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema social_media
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema social_media
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `social_media` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `social_media` ;

-- -----------------------------------------------------
-- Table `social_media`.`users`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `social_media`.`users` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL,
  `join_date` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 21
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `social_media`.`posts`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `social_media`.`posts` (
  `post_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NULL DEFAULT NULL,
  `content` TEXT NULL DEFAULT NULL,
  `post_date` DATE NULL DEFAULT NULL,
  `like_count` INT NULL DEFAULT '0',
  PRIMARY KEY (`post_id`),
  INDEX `user_id` (`user_id` ASC) VISIBLE,
  CONSTRAINT `posts_ibfk_1`
    FOREIGN KEY (`user_id`)
    REFERENCES `social_media`.`users` (`user_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 16
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `social_media`.`comments`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `social_media`.`comments` (
  `comment_id` INT NOT NULL AUTO_INCREMENT,
  `post_id` INT NULL DEFAULT NULL,
  `user_id` INT NULL DEFAULT NULL,
  `comment_text` VARCHAR(255) NULL DEFAULT NULL,
  `comment_date` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`comment_id`),
  INDEX `post_id` (`post_id` ASC) VISIBLE,
  INDEX `user_id` (`user_id` ASC) VISIBLE,
  CONSTRAINT `comments_ibfk_1`
    FOREIGN KEY (`post_id`)
    REFERENCES `social_media`.`posts` (`post_id`),
  CONSTRAINT `comments_ibfk_2`
    FOREIGN KEY (`user_id`)
    REFERENCES `social_media`.`users` (`user_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 31
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `social_media`.`likes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `social_media`.`likes` (
  `like_id` INT NOT NULL AUTO_INCREMENT,
  `post_id` INT NULL DEFAULT NULL,
  `user_id` INT NULL DEFAULT NULL,
  `like_date` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`like_id`),
  INDEX `post_id` (`post_id` ASC) VISIBLE,
  INDEX `user_id` (`user_id` ASC) VISIBLE,
  CONSTRAINT `likes_ibfk_1`
    FOREIGN KEY (`post_id`)
    REFERENCES `social_media`.`posts` (`post_id`),
  CONSTRAINT `likes_ibfk_2`
    FOREIGN KEY (`user_id`)
    REFERENCES `social_media`.`users` (`user_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 62
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

USE `social_media` ;

-- -----------------------------------------------------
-- View `social_media`.`post_engagement`
-- -----------------------------------------------------
USE `social_media`;
CREATE  OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `social_media`.`post_engagement` AS select `p`.`post_id` AS `post_id`,`u`.`username` AS `username`,count(distinct `l`.`like_id`) AS `total_likes`,count(distinct `c`.`comment_id`) AS `total_comments`,(count(distinct `l`.`like_id`) + count(distinct `c`.`comment_id`)) AS `engagement_score` from (((`social_media`.`posts` `p` left join `social_media`.`likes` `l` on((`p`.`post_id` = `l`.`post_id`))) left join `social_media`.`comments` `c` on((`p`.`post_id` = `c`.`post_id`))) join `social_media`.`users` `u` on((`p`.`user_id` = `u`.`user_id`))) group by `p`.`post_id`,`u`.`username`;

-- -----------------------------------------------------
-- View `social_media`.`top_posts_ranked`
-- -----------------------------------------------------
USE `social_media`;
CREATE  OR REPLACE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `social_media`.`top_posts_ranked` AS select `p`.`post_id` AS `post_id`,`u`.`username` AS `username`,`p`.`content` AS `content`,count(distinct `l`.`like_id`) AS `total_likes`,count(distinct `c`.`comment_id`) AS `total_comments`,((count(distinct `l`.`like_id`) * 1.0) + (count(distinct `c`.`comment_id`) * 2.0)) AS `engagement_score`,rank() OVER (ORDER BY ((count(distinct `l`.`like_id`) * 1.0) + (count(distinct `c`.`comment_id`) * 2.0)) desc )  AS `rank_position` from (((`social_media`.`posts` `p` join `social_media`.`users` `u` on((`p`.`user_id` = `u`.`user_id`))) left join `social_media`.`likes` `l` on((`p`.`post_id` = `l`.`post_id`))) left join `social_media`.`comments` `c` on((`p`.`post_id` = `c`.`post_id`))) group by `p`.`post_id`,`u`.`username`,`p`.`content`;
USE `social_media`;

DELIMITER $$
USE `social_media`$$
CREATE
DEFINER=`root`@`localhost`
TRIGGER `social_media`.`trg_after_like_delete`
AFTER DELETE ON `social_media`.`likes`
FOR EACH ROW
BEGIN
    UPDATE posts
    SET like_count = like_count - 1
    WHERE post_id = OLD.post_id;
END$$

USE `social_media`$$
CREATE
DEFINER=`root`@`localhost`
TRIGGER `social_media`.`trg_after_like_insert`
AFTER INSERT ON `social_media`.`likes`
FOR EACH ROW
BEGIN
    UPDATE posts
    SET like_count = like_count + 1
    WHERE post_id = NEW.post_id;
END$$


DELIMITER ;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
