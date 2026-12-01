/*
 Navicat Premium Dump SQL

 Source Server         : Bazy Danych lokalnie
 Source Server Type    : MySQL
 Source Server Version : 100432 (10.4.32-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : project

 Target Server Type    : MySQL
 Target Server Version : 100432 (10.4.32-MariaDB)
 File Encoding         : 65001

 Date: 01/12/2026 22:40:30
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bookings
-- ----------------------------
DROP TABLE IF EXISTS `bookings`;
CREATE TABLE `bookings`  (
  `id_booking` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_game` int UNSIGNED NOT NULL,
  `id_player` int UNSIGNED NOT NULL,
  `id_club` int UNSIGNED NOT NULL,
  `card_type` enum('yellow','second_yellow','red') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `minute` tinyint UNSIGNED NOT NULL,
  `added_minute` tinyint UNSIGNED NULL DEFAULT NULL,
  `reason` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id_booking`) USING BTREE,
  INDEX `idx_bookings_game`(`id_game` ASC) USING BTREE,
  INDEX `idx_bookings_player`(`id_player` ASC) USING BTREE,
  INDEX `fk_bookings_club`(`id_club` ASC) USING BTREE,
  CONSTRAINT `fk_bookings_club` FOREIGN KEY (`id_club`) REFERENCES `clubs` (`id_club`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_bookings_game` FOREIGN KEY (`id_game`) REFERENCES `games` (`id_game`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_bookings_player` FOREIGN KEY (`id_player`) REFERENCES `players` (`id_player`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for club_leagues
-- ----------------------------
DROP TABLE IF EXISTS `club_leagues`;
CREATE TABLE `club_leagues`  (
  `id_club` int UNSIGNED NOT NULL,
  `id_league` int UNSIGNED NOT NULL,
  `id_season` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id_club`, `id_league`, `id_season`) USING BTREE,
  INDEX `fk_club_leagues_league`(`id_league` ASC) USING BTREE,
  INDEX `idx_club_leagues_season`(`id_season` ASC) USING BTREE,
  CONSTRAINT `fk_club_leagues_club` FOREIGN KEY (`id_club`) REFERENCES `clubs` (`id_club`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_club_leagues_league` FOREIGN KEY (`id_league`) REFERENCES `leagues` (`id_league`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_club_leagues_season` FOREIGN KEY (`id_season`) REFERENCES `seasons` (`id_season`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for club_managers
-- ----------------------------
DROP TABLE IF EXISTS `club_managers`;
CREATE TABLE `club_managers`  (
  `id_club_manager` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_club` int UNSIGNED NOT NULL,
  `id_manager` int UNSIGNED NOT NULL,
  `role` enum('head_coach','caretaker','assistant') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'head_coach',
  `start_date` date NOT NULL,
  `end_date` date NULL DEFAULT NULL,
  PRIMARY KEY (`id_club_manager`) USING BTREE,
  INDEX `idx_club_managers_club`(`id_club` ASC) USING BTREE,
  INDEX `idx_club_managers_manager`(`id_manager` ASC) USING BTREE,
  CONSTRAINT `fk_club_managers_club` FOREIGN KEY (`id_club`) REFERENCES `clubs` (`id_club`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_club_managers_manager` FOREIGN KEY (`id_manager`) REFERENCES `managers` (`id_manager`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `chk_club_managers_dates` CHECK (`end_date` is null or `end_date` >= `start_date`)
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for clubs
-- ----------------------------
DROP TABLE IF EXISTS `clubs`;
CREATE TABLE `clubs`  (
  `id_club` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `club_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `id_stadium` int UNSIGNED NULL DEFAULT NULL,
  `id_country` int UNSIGNED NOT NULL,
  `is_national_team` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_club`) USING BTREE,
  INDEX `clubs_ibfk_1`(`id_country` ASC) USING BTREE,
  INDEX `idx_clubs_stadium`(`id_stadium` ASC) USING BTREE,
  CONSTRAINT `clubs_ibfk_1` FOREIGN KEY (`id_country`) REFERENCES `countries` (`id_country`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_clubs_stadium` FOREIGN KEY (`id_stadium`) REFERENCES `stadiums` (`id_stadium`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1046 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for comments
-- ----------------------------
DROP TABLE IF EXISTS `comments`;
CREATE TABLE `comments`  (
  `id_comment` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_user` int UNSIGNED NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `creation_date` datetime NOT NULL,
  PRIMARY KEY (`id_comment`) USING BTREE,
  INDEX `id_user`(`id_user` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC PARTITION BY SYSTEM_TIME (unix_timestamp(`row_end`))
PARTITIONS 2
(PARTITION `p_cur` ENGINE = InnoDB MAX_ROWS = 0 MIN_ROWS = 0 ,
PARTITION `p_hist` ENGINE = InnoDB MAX_ROWS = 0 MIN_ROWS = 0 )
;

-- ----------------------------
-- Table structure for countries
-- ----------------------------
DROP TABLE IF EXISTS `countries`;
CREATE TABLE `countries`  (
  `id_country` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name_country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `federation_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `confederation_country` enum('UEFA','CONMEBOL','CONCACAF','FIFA','OFC','AFC','CAF') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id_country`) USING BTREE,
  UNIQUE INDEX `uq_federation_name`(`federation_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 212 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for game_lineups
-- ----------------------------
DROP TABLE IF EXISTS `game_lineups`;
CREATE TABLE `game_lineups`  (
  `id_game` int UNSIGNED NOT NULL,
  `id_player` int UNSIGNED NOT NULL,
  `id_club` int UNSIGNED NOT NULL,
  `id_position` int UNSIGNED NULL DEFAULT NULL,
  `jersey_nr` tinyint UNSIGNED NULL DEFAULT NULL,
  `is_starting` tinyint(1) NOT NULL DEFAULT 1,
  `is_captain` tinyint(1) NOT NULL DEFAULT 0,
  `minute_in` tinyint UNSIGNED NULL DEFAULT NULL,
  `minute_out` tinyint UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id_game`, `id_player`) USING BTREE,
  INDEX `fk_lineups_player`(`id_player` ASC) USING BTREE,
  INDEX `fk_lineups_club`(`id_club` ASC) USING BTREE,
  INDEX `fk_lineups_position`(`id_position` ASC) USING BTREE,
  CONSTRAINT `fk_lineups_club` FOREIGN KEY (`id_club`) REFERENCES `clubs` (`id_club`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_lineups_game` FOREIGN KEY (`id_game`) REFERENCES `games` (`id_game`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_lineups_player` FOREIGN KEY (`id_player`) REFERENCES `players` (`id_player`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_lineups_position` FOREIGN KEY (`id_position`) REFERENCES `positions` (`id_position`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for games
-- ----------------------------
DROP TABLE IF EXISTS `games`;
CREATE TABLE `games`  (
  `id_game` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_home_club` int UNSIGNED NOT NULL,
  `id_away_club` int UNSIGNED NOT NULL,
  `game_date` datetime NOT NULL,
  `status` enum('scheduled','in_progress','finished','postponed','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'scheduled',
  `ended_after` enum('regular','extra_time','penalties') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'regular',
  `home_penalties` tinyint UNSIGNED NULL DEFAULT NULL,
  `away_penalties` tinyint UNSIGNED NULL DEFAULT NULL,
  `attendance` int UNSIGNED NULL DEFAULT NULL,
  `id_league` int UNSIGNED NOT NULL,
  `id_season` int UNSIGNED NOT NULL,
  `matchday` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `id_stadium` int UNSIGNED NULL DEFAULT NULL,
  `id_referee` int UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id_game`) USING BTREE,
  INDEX `id_home_club`(`id_home_club` ASC) USING BTREE,
  INDEX `id_away_club`(`id_away_club` ASC) USING BTREE,
  INDEX `id_league`(`id_league` ASC) USING BTREE,
  INDEX `idx_games_season`(`id_season` ASC) USING BTREE,
  INDEX `idx_games_stadium`(`id_stadium` ASC) USING BTREE,
  INDEX `idx_games_referee`(`id_referee` ASC) USING BTREE,
  CONSTRAINT `games_ibfk_1` FOREIGN KEY (`id_home_club`) REFERENCES `clubs` (`id_club`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `games_ibfk_2` FOREIGN KEY (`id_away_club`) REFERENCES `clubs` (`id_club`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `games_ibfk_3` FOREIGN KEY (`id_league`) REFERENCES `leagues` (`id_league`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_games_referee` FOREIGN KEY (`id_referee`) REFERENCES `referees` (`id_referee`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_games_season` FOREIGN KEY (`id_season`) REFERENCES `seasons` (`id_season`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_games_stadium` FOREIGN KEY (`id_stadium`) REFERENCES `stadiums` (`id_stadium`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `games_different_clubs` CHECK (`id_home_club` <> `id_away_club`)
) ENGINE = InnoDB AUTO_INCREMENT = 241 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for goal_history
-- ----------------------------
DROP TABLE IF EXISTS `goal_history`;
CREATE TABLE `goal_history`  (
  `id_goal_history` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_game` int UNSIGNED NOT NULL,
  `id_player` int UNSIGNED NOT NULL,
  `id_assist_player` int UNSIGNED NULL DEFAULT NULL,
  `id_credited_club` int UNSIGNED NOT NULL,
  `is_own_goal` tinyint(1) NOT NULL DEFAULT 0,
  `goal_type` enum('open_play','penalty','free_kick') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'open_play',
  `minute` tinyint UNSIGNED NOT NULL,
  `added_minute` tinyint UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id_goal_history`) USING BTREE,
  INDEX `goal_history_game_club`(`id_game` ASC, `id_credited_club` ASC) USING BTREE,
  INDEX `id_player`(`id_player` ASC) USING BTREE,
  INDEX `id_credited_club`(`id_credited_club` ASC) USING BTREE,
  INDEX `fk_goal_assist_player`(`id_assist_player` ASC) USING BTREE,
  CONSTRAINT `goal_history_ibfk_1` FOREIGN KEY (`id_game`) REFERENCES `games` (`id_game`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `goal_history_ibfk_2` FOREIGN KEY (`id_player`) REFERENCES `players` (`id_player`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `goal_history_ibfk_3` FOREIGN KEY (`id_credited_club`) REFERENCES `clubs` (`id_club`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_goal_assist_player` FOREIGN KEY (`id_assist_player`) REFERENCES `players` (`id_player`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `chk_valid_assist` CHECK (`id_assist_player` is null or `id_assist_player` <> `id_player` and `is_own_goal` = 0)
) ENGINE = InnoDB AUTO_INCREMENT = 205 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for injuries
-- ----------------------------
DROP TABLE IF EXISTS `injuries`;
CREATE TABLE `injuries`  (
  `id_injury` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_player` int UNSIGNED NOT NULL,
  `id_game` int UNSIGNED NULL DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `start_date` date NOT NULL,
  `end_date` date NULL DEFAULT NULL,
  PRIMARY KEY (`id_injury`) USING BTREE,
  INDEX `id_player`(`id_player` ASC) USING BTREE,
  INDEX `idx_injuries_game`(`id_game` ASC) USING BTREE,
  CONSTRAINT `injuries_ibfk_1` FOREIGN KEY (`id_player`) REFERENCES `players` (`id_player`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_injuries_game` FOREIGN KEY (`id_game`) REFERENCES `games` (`id_game`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `injuries_valid_dates` CHECK (`end_date` is null or `end_date` >= `start_date`)
) ENGINE = InnoDB AUTO_INCREMENT = 156 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for jersey_history
-- ----------------------------
DROP TABLE IF EXISTS `jersey_history`;
CREATE TABLE `jersey_history`  (
  `id_jersey_history` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_player` int UNSIGNED NOT NULL,
  `id_club` int UNSIGNED NULL DEFAULT NULL,
  `jersey_nr` tinyint UNSIGNED NOT NULL,
  `jersey_date` date NOT NULL,
  PRIMARY KEY (`id_jersey_history`) USING BTREE,
  INDEX `fk_jersey_history_player`(`id_player` ASC) USING BTREE,
  INDEX `fk_jersey_history_club`(`id_club` ASC) USING BTREE,
  CONSTRAINT `fk_jersey_history_club` FOREIGN KEY (`id_club`) REFERENCES `clubs` (`id_club`) ON DELETE NO ACTION ON UPDATE RESTRICT,
  CONSTRAINT `fk_jersey_history_player` FOREIGN KEY (`id_player`) REFERENCES `players` (`id_player`) ON DELETE NO ACTION ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1260 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for leagues
-- ----------------------------
DROP TABLE IF EXISTS `leagues`;
CREATE TABLE `leagues`  (
  `id_league` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `league_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `competition_type` enum('league','cup','friendly') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'friendly',
  `id_country` int UNSIGNED NULL DEFAULT NULL,
  `confederation_league` enum('UEFA','CONMEBOL','CONCACAF','FIFA','OFC','AFC','CAF') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `is_national_only` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_league`) USING BTREE,
  INDEX `id_country`(`id_country` ASC) USING BTREE,
  CONSTRAINT `leagues_ibfk_1` FOREIGN KEY (`id_country`) REFERENCES `countries` (`id_country`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB AUTO_INCREMENT = 438 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for managers
-- ----------------------------
DROP TABLE IF EXISTS `managers`;
CREATE TABLE `managers`  (
  `id_manager` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `surname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `date_of_birth` date NULL DEFAULT NULL,
  `id_country` int UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id_manager`) USING BTREE,
  INDEX `idx_managers_country`(`id_country` ASC) USING BTREE,
  CONSTRAINT `fk_managers_country` FOREIGN KEY (`id_country`) REFERENCES `countries` (`id_country`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for match_audit_logs
-- ----------------------------
DROP TABLE IF EXISTS `match_audit_logs`;
CREATE TABLE `match_audit_logs`  (
  `id_log` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_game` int UNSIGNED NOT NULL,
  `action_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `logged_at` datetime NOT NULL,
  `details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  PRIMARY KEY (`id_log`, `logged_at`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic PARTITION BY RANGE (year(`logged_at`))
PARTITIONS 4
(PARTITION `p_before_2026` VALUES LESS THAN (2026) ENGINE = InnoDB MAX_ROWS = 0 MIN_ROWS = 0 ,
PARTITION `p_2026` VALUES LESS THAN (2027) ENGINE = InnoDB MAX_ROWS = 0 MIN_ROWS = 0 ,
PARTITION `p_2027` VALUES LESS THAN (2028) ENGINE = InnoDB MAX_ROWS = 0 MIN_ROWS = 0 ,
PARTITION `p_future` VALUES LESS THAN (MAXVALUE) ENGINE = InnoDB MAX_ROWS = 0 MIN_ROWS = 0 )
;

-- ----------------------------
-- Table structure for players
-- ----------------------------
DROP TABLE IF EXISTS `players`;
CREATE TABLE `players`  (
  `id_player` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `surname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `jersey_nr` tinyint UNSIGNED NULL DEFAULT NULL,
  `height` decimal(5, 2) NULL DEFAULT NULL,
  `date_of_birth` date NULL DEFAULT NULL,
  `id_country` int UNSIGNED NULL DEFAULT NULL,
  `preferred_foot` enum('left','right','both') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `is_retired` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_player`) USING BTREE,
  INDEX `id_country`(`id_country` ASC) USING BTREE,
  CONSTRAINT `players_ibfk_1` FOREIGN KEY (`id_country`) REFERENCES `countries` (`id_country`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB AUTO_INCREMENT = 221 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for players_positions
-- ----------------------------
DROP TABLE IF EXISTS `players_positions`;
CREATE TABLE `players_positions`  (
  `id_player` int UNSIGNED NOT NULL,
  `id_position` int UNSIGNED NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `primary_guard` int UNSIGNED GENERATED ALWAYS AS (case when `is_primary` = 1 then `id_player` else NULL end) VIRTUAL NULL,
  PRIMARY KEY (`id_player`, `id_position`) USING BTREE,
  UNIQUE INDEX `uq_one_primary_position_per_player`(`primary_guard` ASC) USING BTREE,
  INDEX `id_position`(`id_position` ASC) USING BTREE,
  CONSTRAINT `players_positions_ibfk_1` FOREIGN KEY (`id_player`) REFERENCES `players` (`id_player`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `players_positions_ibfk_2` FOREIGN KEY (`id_position`) REFERENCES `positions` (`id_position`) ON DELETE RESTRICT ON UPDATE NO ACTION
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for positions
-- ----------------------------
DROP TABLE IF EXISTS `positions`;
CREATE TABLE `positions`  (
  `id_position` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `position_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `position_code` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_position`) USING BTREE,
  UNIQUE INDEX `uq_position_code`(`position_code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for referees
-- ----------------------------
DROP TABLE IF EXISTS `referees`;
CREATE TABLE `referees`  (
  `id_referee` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `surname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `date_of_birth` date NULL DEFAULT NULL,
  `id_country` int UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id_referee`) USING BTREE,
  INDEX `idx_referees_country`(`id_country` ASC) USING BTREE,
  CONSTRAINT `fk_referees_country` FOREIGN KEY (`id_country`) REFERENCES `countries` (`id_country`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for roles
-- ----------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles`  (
  `id_role` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_role`) USING BTREE,
  UNIQUE INDEX `uq_role`(`role` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for seasons
-- ----------------------------
DROP TABLE IF EXISTS `seasons`;
CREATE TABLE `seasons`  (
  `id_season` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `season_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  PRIMARY KEY (`id_season`) USING BTREE,
  UNIQUE INDEX `uq_season_name`(`season_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for stadiums
-- ----------------------------
DROP TABLE IF EXISTS `stadiums`;
CREATE TABLE `stadiums`  (
  `id_stadium` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `stadium_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `capacity` int UNSIGNED NULL DEFAULT NULL,
  `id_country` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id_stadium`) USING BTREE,
  INDEX `idx_stadiums_country`(`id_country` ASC) USING BTREE,
  CONSTRAINT `fk_stadiums_country` FOREIGN KEY (`id_country`) REFERENCES `countries` (`id_country`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB AUTO_INCREMENT = 1024 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for transfers
-- ----------------------------
DROP TABLE IF EXISTS `transfers`;
CREATE TABLE `transfers`  (
  `id_transfer` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_player` int UNSIGNED NOT NULL,
  `id_from_club` int UNSIGNED NULL DEFAULT NULL,
  `id_to_club` int UNSIGNED NULL DEFAULT NULL,
  `transfer_date` date NOT NULL,
  `transfer_fee` int UNSIGNED NULL DEFAULT NULL,
  `transfer_type` enum('permanent','loan','loan_return','free') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'permanent',
  `loan_end_date` date NULL DEFAULT NULL,
  PRIMARY KEY (`id_transfer`) USING BTREE,
  INDEX `id_player`(`id_player` ASC) USING BTREE,
  INDEX `id_from_club`(`id_from_club` ASC) USING BTREE,
  INDEX `id_to_club`(`id_to_club` ASC) USING BTREE,
  CONSTRAINT `transfers_ibfk_1` FOREIGN KEY (`id_player`) REFERENCES `players` (`id_player`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `transfers_ibfk_2` FOREIGN KEY (`id_from_club`) REFERENCES `clubs` (`id_club`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `transfers_ibfk_3` FOREIGN KEY (`id_to_club`) REFERENCES `clubs` (`id_club`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `chk_loan_end_date` CHECK (`loan_end_date` is null or `transfer_type` = 'loan' and `loan_end_date` >= `transfer_date`)
) ENGINE = InnoDB AUTO_INCREMENT = 993 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_roles
-- ----------------------------
DROP TABLE IF EXISTS `user_roles`;
CREATE TABLE `user_roles`  (
  `id_user` int UNSIGNED NOT NULL,
  `id_role` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id_user`, `id_role`) USING BTREE,
  INDEX `fk_user_roles_role`(`id_role` ASC) USING BTREE,
  CONSTRAINT `fk_user_roles_role` FOREIGN KEY (`id_role`) REFERENCES `roles` (`id_role`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_user_roles_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id_user` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `login` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_user`) USING BTREE,
  UNIQUE INDEX `login`(`login` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- System versioning (pominięte przez eksport Navicata)
-- ----------------------------
ALTER TABLE `players` ADD SYSTEM VERSIONING;
ALTER TABLE `games` ADD SYSTEM VERSIONING;
ALTER TABLE `injuries` ADD SYSTEM VERSIONING;
ALTER TABLE `bookings` ADD SYSTEM VERSIONING;
ALTER TABLE `transfers` ADD SYSTEM VERSIONING;
ALTER TABLE `goal_history` ADD SYSTEM VERSIONING;
ALTER TABLE `users` ADD SYSTEM VERSIONING;
ALTER TABLE `roles` ADD SYSTEM VERSIONING;
ALTER TABLE `user_roles` ADD SYSTEM VERSIONING;

-- ----------------------------
-- View structure for v_active_injuries
-- ----------------------------
DROP VIEW IF EXISTS `v_active_injuries`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_active_injuries` AS SELECT
    i.`id_injury`,
    p.`id_player`,
    CONCAT_WS(' ', p.`name`, p.`surname`) AS `player_name`,
    i.`description` AS `injury_description`,
    i.`start_date`,
    i.`end_date`,
    DATEDIFF(CURDATE(), i.`start_date`) AS `days_elapsed`,
    DATEDIFF(i.`end_date`, CURDATE()) AS `expected_days_remaining`
FROM `injuries` AS i
JOIN `players` AS p ON i.`id_player` = p.`id_player`
WHERE i.`start_date` <= CURDATE()
  AND (i.`end_date` IS NULL OR i.`end_date` >= CURDATE()) ;

-- ----------------------------
-- View structure for v_club_position_matrix
-- ----------------------------
DROP VIEW IF EXISTS `v_club_position_matrix`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_club_position_matrix` AS SELECT
    c.`id_club`,
    c.`club_name`,
    pos.`position_code`,
    pos.`position_name`,
    COUNT(vd.`id_player`) AS `players_count`
FROM `clubs` AS c
CROSS JOIN `positions` AS pos
LEFT JOIN `v_player_details` AS vd
  ON vd.`id_club` = c.`id_club`
 AND vd.`id_position` = pos.`id_position`
WHERE c.`is_national_team` = 0
GROUP BY c.`id_club`, c.`club_name`, pos.`id_position`, pos.`position_code`, pos.`position_name` ;

-- ----------------------------
-- View structure for v_club_squad_metrics
-- ----------------------------
DROP VIEW IF EXISTS `v_club_squad_metrics`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_club_squad_metrics` AS SELECT
    c.`id_club`,
    CONCAT(c.`club_name`, ' (', co.`name_country`, ')') AS `club_label`,
    COUNT(vd.`id_player`) AS `squad_size`,
    ROUND(AVG(vd.`height`), 2) AS `avg_height_cm`,
    MIN(vd.`height`) AS `min_height_cm`,
    ROUND(AVG(TIMESTAMPDIFF(YEAR, vd.`date_of_birth`, CURDATE())), 1) AS `avg_age_years`,
    FLOOR(MIN(DATEDIFF(CURDATE(), vd.`date_of_birth`)) / 365.25) AS `youngest_player_age`,
    ROUND(ABS(AVG(vd.`height`) - 180.0), 2) AS `abs_diff_from_180cm`
FROM `clubs` AS c
JOIN `countries` AS co ON c.`id_country` = co.`id_country`
JOIN `v_player_details` AS vd ON vd.`id_club` = c.`id_club`
WHERE c.`is_national_team` = 0
  AND vd.`date_of_birth` IS NOT NULL
GROUP BY c.`id_club`, c.`club_name`, co.`name_country`
HAVING COUNT(vd.`id_player`) >= 2
   AND AVG(vd.`height`) IS NOT NULL ;

-- ----------------------------
-- View structure for v_football_personnel
-- ----------------------------
DROP VIEW IF EXISTS `v_football_personnel`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_football_personnel` AS SELECT `name`, `surname`, 'Player' AS `role_type`, `id_country` FROM `players`
UNION
SELECT `name`, `surname`, 'Manager' AS `role_type`, `id_country` FROM `managers`
UNION
SELECT `name`, `surname`, 'Referee' AS `role_type`, `id_country` FROM `referees` ;

-- ----------------------------
-- View structure for v_injury_free_players
-- ----------------------------
DROP VIEW IF EXISTS `v_injury_free_players`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_injury_free_players` AS SELECT
    p.`id_player`,
    CONCAT(p.`name`, ' ', COALESCE(p.`surname`, '')) AS `full_name`,
    co.`name_country`
FROM `players` AS p
LEFT JOIN `countries` AS co ON p.`id_country` = co.`id_country`
WHERE EXISTS (
    SELECT 1
    FROM `game_lineups` AS gl
    WHERE gl.`id_player` = p.`id_player`
)
AND NOT EXISTS (
    SELECT 1
    FROM `injuries` AS i
    WHERE i.`id_player` = p.`id_player`
) ;

-- ----------------------------
-- View structure for v_league_attendance_stats
-- ----------------------------
DROP VIEW IF EXISTS `v_league_attendance_stats`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_league_attendance_stats` AS SELECT
    l.`id_league`,
    l.`league_name`,
    YEAR(g.`game_date`) AS `match_year`,
    DATE_FORMAT(MIN(g.`game_date`), '%Y-%m-%d') AS `first_match_date`,
    COUNT(g.`id_game`) AS `matches_count`,
    CEIL(AVG(g.`attendance`)) AS `avg_attendance_ceil`,
    MIN(g.`attendance`) AS `min_attendance`
FROM `leagues` AS l
JOIN `games` AS g ON l.`id_league` = g.`id_league`
WHERE g.`attendance` IS NOT NULL
GROUP BY l.`id_league`, l.`league_name`, YEAR(g.`game_date`)
HAVING COUNT(g.`id_game`) >= 1 ;

-- ----------------------------
-- View structure for v_match_results
-- ----------------------------
DROP VIEW IF EXISTS `v_match_results`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_match_results` AS SELECT
    g.`id_game`,
    g.`id_season`,
    s.`season_name`,
    g.`matchday`,
    g.`id_league`,
    l.`league_name`,
    g.`game_date`,
    g.`id_home_club`,
    c_home.`club_name` AS `home_club_name`,
    COALESCE(SUM(CASE WHEN gh.`id_credited_club` = g.`id_home_club` THEN 1 ELSE 0 END), 0) AS `home_goals`,
    COALESCE(SUM(CASE WHEN gh.`id_credited_club` = g.`id_away_club` THEN 1 ELSE 0 END), 0) AS `away_goals`,
    g.`id_away_club`,
    c_away.`club_name` AS `away_club_name`,
    g.`status`,
    g.`ended_after`,
    g.`home_penalties`,
    g.`away_penalties`,
    g.`id_stadium`,
    st.`stadium_name`,
    g.`id_referee`,
    CONCAT_WS(' ', r.`name`, r.`surname`) AS `referee_name`
FROM `games` AS g
JOIN `clubs` AS c_home ON g.`id_home_club` = c_home.`id_club`
JOIN `clubs` AS c_away ON g.`id_away_club` = c_away.`id_club`
JOIN `leagues` AS l ON g.`id_league` = l.`id_league`
JOIN `seasons` AS s ON g.`id_season` = s.`id_season`
LEFT JOIN `stadiums` AS st ON g.`id_stadium` = st.`id_stadium`
LEFT JOIN `referees` AS r ON g.`id_referee` = r.`id_referee`
LEFT JOIN `goal_history` AS gh ON g.`id_game` = gh.`id_game`
GROUP BY
    g.`id_game`,
    g.`id_season`,
    s.`season_name`,
    g.`matchday`,
    g.`id_league`,
    l.`league_name`,
    g.`game_date`,
    g.`id_home_club`,
    c_home.`club_name`,
    g.`id_away_club`,
    c_away.`club_name`,
    g.`status`,
    g.`ended_after`,
    g.`home_penalties`,
    g.`away_penalties`,
    g.`id_stadium`,
    st.`stadium_name`,
    g.`id_referee`,
    r.`name`,
    r.`surname` ;

-- ----------------------------
-- View structure for v_match_timeline
-- ----------------------------
DROP VIEW IF EXISTS `v_match_timeline`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_match_timeline` AS SELECT
    gh.`id_game`,
    gh.`minute`,
    gh.`added_minute`,
    IF(gh.`is_own_goal` = 1, 'OWN_GOAL', 'GOAL') AS `event_type`,
    gh.`id_player`,
    CONCAT(p.`name`, ' ', COALESCE(p.`surname`, '')) AS `player_name`,
    c.`club_name`,
    gh.`goal_type` AS `details`
FROM `goal_history` AS gh
JOIN `players` AS p ON gh.`id_player` = p.`id_player`
JOIN `clubs` AS c ON gh.`id_credited_club` = c.`id_club`

UNION ALL

SELECT
    b.`id_game`,
    b.`minute`,
    b.`added_minute`,
    UPPER(b.`card_type`) AS `event_type`,
    b.`id_player`,
    CONCAT(p.`name`, ' ', COALESCE(p.`surname`, '')) AS `player_name`,
    c.`club_name`,
    COALESCE(b.`reason`, '') AS `details`
FROM `bookings` AS b
JOIN `players` AS p ON b.`id_player` = p.`id_player`
JOIN `clubs` AS c ON b.`id_club` = c.`id_club`

UNION ALL

SELECT
    gl.`id_game`,
    gl.`minute_in` AS `minute`,
    NULL AS `added_minute`,
    'SUB_IN' AS `event_type`,
    gl.`id_player`,
    CONCAT(p.`name`, ' ', COALESCE(p.`surname`, '')) AS `player_name`,
    c.`club_name`,
    CONCAT('Nr ', COALESCE(gl.`jersey_nr`, '-')) AS `details`
FROM `game_lineups` AS gl
JOIN `players` AS p ON gl.`id_player` = p.`id_player`
JOIN `clubs` AS c ON gl.`id_club` = c.`id_club`
WHERE gl.`is_starting` = 0 AND gl.`minute_in` IS NOT NULL

UNION ALL

SELECT
    gl.`id_game`,
    gl.`minute_out` AS `minute`,
    NULL AS `added_minute`,
    'SUB_OUT' AS `event_type`,
    gl.`id_player`,
    CONCAT(p.`name`, ' ', COALESCE(p.`surname`, '')) AS `player_name`,
    c.`club_name`,
    CONCAT('Nr ', COALESCE(gl.`jersey_nr`, '-')) AS `details`
FROM `game_lineups` AS gl
JOIN `players` AS p ON gl.`id_player` = p.`id_player`
JOIN `clubs` AS c ON gl.`id_club` = c.`id_club`
WHERE gl.`minute_out` IS NOT NULL ;

-- ----------------------------
-- View structure for v_players_history_2026
-- ----------------------------
DROP VIEW IF EXISTS `v_players_history_2026`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_players_history_2026` AS SELECT
    `id_player`,
    `name`,
    `surname`,
    `jersey_nr`,
    `height`,
    `is_retired`,
    `ROW_START` AS `valid_from`,
    `ROW_END` AS `valid_to`
FROM `players` FOR SYSTEM_TIME FROM '2026-01-01 00:00:00' TO '2026-12-31 23:59:59' ;

-- ----------------------------
-- View structure for v_player_details
-- ----------------------------
DROP VIEW IF EXISTS `v_player_details`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_player_details` AS WITH ranked_transfers AS (
    SELECT
        tr.`id_player`,
        tr.`id_to_club`,
        ROW_NUMBER() OVER (
            PARTITION BY tr.`id_player` ORDER BY tr.`transfer_date` DESC, tr.`id_transfer` DESC
        ) AS `transfer_rank`
    FROM `transfers` AS tr
    LEFT JOIN `clubs` AS cl ON cl.`id_club` = tr.`id_to_club`
    WHERE tr.`transfer_date` <= CURRENT_DATE
      AND (tr.`id_to_club` IS NULL OR cl.`is_national_team` = 0)
), lineup_totals AS (
    SELECT
        `id_player`,
        COUNT(DISTINCT `id_game`) AS `matches_played`,
        COALESCE(SUM(`is_starting`), 0) AS `starting_appearances`,
        COALESCE(SUM(`is_captain`), 0) AS `captain_appearances`
    FROM `game_lineups`
    GROUP BY `id_player`
), goal_totals AS (
    SELECT
        `id_player`,
        SUM(CASE WHEN `is_own_goal` = FALSE THEN 1 ELSE 0 END) AS `total_goals`,
        SUM(CASE WHEN `is_own_goal` = TRUE THEN 1 ELSE 0 END) AS `total_own_goals`
    FROM `goal_history`
    GROUP BY `id_player`
), assist_totals AS (
    SELECT
        `id_assist_player` AS `id_player`,
        COUNT(*) AS `total_assists`
    FROM `goal_history`
    WHERE `id_assist_player` IS NOT NULL
    GROUP BY `id_assist_player`
), booking_totals AS (
    SELECT
        `id_player`,
        SUM(CASE WHEN `card_type` = 'yellow' THEN 1 ELSE 0 END) AS `yellow_cards`,
        SUM(CASE WHEN `card_type` = 'second_yellow' THEN 1 ELSE 0 END) AS `second_yellow_cards`,
        SUM(CASE WHEN `card_type` = 'red' THEN 1 ELSE 0 END) AS `red_cards`
    FROM `bookings`
    GROUP BY `id_player`
), elapsed_injuries AS (
    SELECT
        `id_injury`,
        `id_player`,
        `start_date`,
        LEAST(COALESCE(`end_date`, CURRENT_DATE), CURRENT_DATE) AS `elapsed_end_date`,
        CASE WHEN `end_date` IS NULL OR `end_date` >= CURRENT_DATE THEN 1 ELSE 0 END AS `is_active`
    FROM `injuries`
    WHERE `start_date` <= CURRENT_DATE
), injury_ranges AS (
    SELECT
        `id_injury`,
        `id_player`,
        `start_date`,
        `elapsed_end_date`,
        `is_active`,
        MAX(`elapsed_end_date`) OVER (
            PARTITION BY `id_player` ORDER BY `start_date`, `id_injury`
            ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
        ) AS `previous_end_date`
    FROM elapsed_injuries
), injury_totals AS (
    SELECT
        `id_player`,
        COUNT(*) AS `total_injuries`,
        MAX(`is_active`) AS `is_currently_injured`,
        SUM(
            CASE
                WHEN `previous_end_date` IS NULL OR `start_date` > `previous_end_date`
                    THEN DATEDIFF(`elapsed_end_date`, `start_date`) + 1
                ELSE GREATEST(0, DATEDIFF(`elapsed_end_date`, `previous_end_date`))
            END
        ) AS `total_days_injured`
    FROM injury_ranges
    GROUP BY `id_player`
)
SELECT
    p.`id_player`,
    p.`name`,
    p.`surname`,
    pp.`id_position`,
    pos.`position_name`,
    pos.`position_code`,
    p.`jersey_nr`,
    p.`height`,
    p.`preferred_foot`,
    p.`date_of_birth`,
    p.`is_retired`,
    p.`id_country`,
    country.`name_country`,
    t.`id_to_club` AS `id_club`,
    c.`club_name`,
    COALESCE(l.`matches_played`, 0) AS `matches_played`,
    COALESCE(l.`starting_appearances`, 0) AS `starting_appearances`,
    COALESCE(l.`captain_appearances`, 0) AS `captain_appearances`,
    COALESCE(g.`total_goals`, 0) AS `total_goals`,
    COALESCE(a.`total_assists`, 0) AS `total_assists`,
    COALESCE(g.`total_own_goals`, 0) AS `total_own_goals`,
    COALESCE(b.`yellow_cards`, 0) AS `yellow_cards`,
    COALESCE(b.`second_yellow_cards`, 0) AS `second_yellow_cards`,
    COALESCE(b.`red_cards`, 0) AS `red_cards`,
    COALESCE(i.`total_injuries`, 0) AS `total_injuries`,
    COALESCE(i.`is_currently_injured`, 0) AS `is_currently_injured`,
    COALESCE(i.`total_days_injured`, 0) AS `total_days_injured`
FROM `players` AS p
LEFT JOIN `players_positions` AS pp ON pp.`id_player` = p.`id_player` AND pp.`is_primary` = 1
LEFT JOIN `positions` AS pos ON pos.`id_position` = pp.`id_position`
LEFT JOIN `countries` AS country ON country.`id_country` = p.`id_country`
LEFT JOIN ranked_transfers AS t ON t.`id_player` = p.`id_player` AND t.`transfer_rank` = 1
LEFT JOIN `clubs` AS c ON c.`id_club` = t.`id_to_club`
LEFT JOIN lineup_totals AS l ON l.`id_player` = p.`id_player`
LEFT JOIN goal_totals AS g ON g.`id_player` = p.`id_player`
LEFT JOIN assist_totals AS a ON a.`id_player` = p.`id_player`
LEFT JOIN booking_totals AS b ON b.`id_player` = p.`id_player`
LEFT JOIN injury_totals AS i ON i.`id_player` = p.`id_player` ;

-- ----------------------------
-- View structure for v_top_scorers
-- ----------------------------
DROP VIEW IF EXISTS `v_top_scorers`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `v_top_scorers` AS SELECT
    p.`id_player`,
    p.`name`,
    p.`surname`,
    co.`name_country` AS `nationality`,
    COUNT(gh.`id_goal_history`) AS `goals_scored`
FROM `players` AS p
JOIN `goal_history` AS gh ON p.`id_player` = gh.`id_player`
LEFT JOIN `countries` AS co ON p.`id_country` = co.`id_country`
WHERE gh.`is_own_goal` = 0
GROUP BY p.`id_player`, p.`name`, p.`surname`, co.`name_country`; ;

SET FOREIGN_KEY_CHECKS = 1;
