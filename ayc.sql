/*
SQLyog Community v13.3.1 (64 bit)
MySQL - 8.0.45 : Database - ayc_section
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`ayc_section` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `ayc_section`;

/*Table structure for table `entry_details` */

DROP TABLE IF EXISTS `entry_details`;

CREATE TABLE `entry_details` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `pilotName` varchar(255) DEFAULT NULL,
  `assistantPilotName` varchar(255) DEFAULT NULL,
  `routeName` varchar(255) DEFAULT NULL,
  `isPlay` tinyint(1) DEFAULT '0',
  `modifytime` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `stationName` varchar(255) DEFAULT NULL,
  `trainNo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `entry_details` */

insert  into `entry_details`(`id`,`pilotName`,`assistantPilotName`,`routeName`,`isPlay`,`modifytime`,`stationName`,`trainNo`) values 
(1,'121','232','AYC-SLN-PRYJ',0,'2025-05-22 11:45:05',NULL,NULL),
(2,'1223','2343','AYC-SLN-PRYJ',0,'2025-05-22 11:50:15',NULL,NULL),
(3,'1121','1332','AYC-SLN-PRYJ',1,'2025-05-22 11:51:48',NULL,NULL),
(4,'1121','1131','AYC-SLN-PRYJ',1,'2025-05-22 11:53:57',NULL,NULL),
(5,'1221','1331','AYC-SLN-PRYJ',1,'2025-05-22 11:57:44',NULL,NULL),
(6,'1232','1232','PRYJ-SLN-AYC',1,'2025-05-22 11:59:59',NULL,NULL),
(7,'1221','1332','AYC TO SLN TO PRYJ',1,'2025-05-22 14:25:37',NULL,NULL),
(8,'1121','1231','AYC TO LKO',0,'2025-05-22 14:26:39',NULL,NULL),
(9,'1221','1334','AYC TO PRYJ',0,'2025-05-24 00:19:28',NULL,NULL),
(10,'1332','1443','AYC TO LKO',1,'2025-05-24 00:19:52',NULL,NULL),
(11,'1332','1442','AYC TO MUR',0,'2025-05-24 00:20:44',NULL,NULL),
(12,'112','132','AYC TO PRYJ',0,'2025-05-24 00:37:46',NULL,NULL),
(13,'1221','1343','AYC TO BSB TO DDU',1,'2025-05-24 00:42:12',NULL,NULL),
(14,'2323','2443','AYC TO PRYJ',1,'2025-05-24 10:17:03',NULL,NULL),
(15,'3321','4432','AYC TO LKO',1,'2025-05-24 10:15:48',NULL,NULL),
(16,'1221','1432','AYC TO LKO',1,'2025-05-24 10:17:23',NULL,NULL),
(17,'1221','1321','AYC TO PRYJ',1,'2025-05-24 10:19:41',NULL,NULL),
(18,'4332','2343','AYC TO MUR',1,'2025-05-24 10:20:15',NULL,NULL),
(19,'2332','1442','AYC TO PRYJ',1,'2025-05-24 10:29:26',NULL,NULL),
(20,'1321','1432','AYC TO LKO',1,'2025-05-24 10:29:38',NULL,NULL),
(21,'7886','5654','AYC TO BSB TO DDU',1,'2025-05-24 10:29:54',NULL,NULL),
(22,'121','1331','AYC TO SLN TO PRYJ',1,'2025-05-27 16:55:07',NULL,NULL),
(23,'121','131','AYC TO PRYJ',1,'2025-07-03 12:19:55',NULL,NULL),
(24,'11','12','AYC TO BSB TO DDU',1,'2025-07-03 12:22:45',NULL,NULL),
(25,'11','14','AYC TO BSB TO DDU',1,'2025-07-03 12:23:04',NULL,NULL),
(26,'11','12','AYC TO PRYJ',1,'2025-07-03 12:27:00',NULL,NULL),
(27,'112','113','AYC TO BSB TO DDU',1,'2025-07-03 12:36:02',NULL,NULL),
(28,'1234','1234','PRYJ TO SLN TO AYC',1,'2026-07-06 14:04:50',NULL,NULL),
(29,'123','232','PRYJ TO SLN TO AYC',1,'2026-07-06 14:06:58',NULL,NULL);

/*Table structure for table `history` */

DROP TABLE IF EXISTS `history`;

CREATE TABLE `history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `station_id` int DEFAULT NULL,
  `t_id` varchar(100) DEFAULT NULL,
  `station_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `signal_name` varchar(255) DEFAULT NULL,
  `speed` int DEFAULT NULL,
  `signal_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `signal_color_code` int DEFAULT NULL,
  `startTimestamp` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `endTimestamp` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `loc_pilot_name` varchar(500) DEFAULT NULL,
  `loc_pilot_color` varchar(100) DEFAULT NULL,
  `loc_pilot_color_code` int DEFAULT NULL,
  `loc_pilot_speak_count` int DEFAULT NULL,
  `loc_pilot` varchar(100) DEFAULT NULL,
  `loc_pilot_timestamps` datetime DEFAULT NULL,
  `as_loc_pilot_name` varchar(500) DEFAULT NULL,
  `as_loc_pilot_color` varchar(100) DEFAULT NULL,
  `as_loc_pilot_color_code` int DEFAULT NULL,
  `as_loc_pilot_speak_count` int DEFAULT NULL,
  `as_loc_pilot` varchar(100) DEFAULT NULL,
  `as_loc_pilot_timestamps` datetime DEFAULT NULL,
  `touch` varchar(100) DEFAULT NULL,
  `touchtimestamp` datetime DEFAULT NULL,
  `touch_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `touch_pull` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `touch_pull_timestamps` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `touch_pull_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `condition_mat_loc_pilot` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `condition_mat_as_pilot` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `touchtime_difference` varchar(100) DEFAULT NULL,
  `pulltime_difference` varchar(100) DEFAULT NULL,
  `istran` tinyint(1) DEFAULT '0',
  `created_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `touchtime_difference_remain` varchar(100) DEFAULT NULL,
  `pulltime_difference_remain` varchar(100) DEFAULT NULL,
  `train_no` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `history` */

insert  into `history`(`id`,`station_id`,`t_id`,`station_name`,`signal_name`,`speed`,`signal_color`,`signal_color_code`,`startTimestamp`,`endTimestamp`,`loc_pilot_name`,`loc_pilot_color`,`loc_pilot_color_code`,`loc_pilot_speak_count`,`loc_pilot`,`loc_pilot_timestamps`,`as_loc_pilot_name`,`as_loc_pilot_color`,`as_loc_pilot_color_code`,`as_loc_pilot_speak_count`,`as_loc_pilot`,`as_loc_pilot_timestamps`,`touch`,`touchtimestamp`,`touch_status`,`touch_pull`,`touch_pull_timestamps`,`touch_pull_status`,`condition_mat_loc_pilot`,`condition_mat_as_pilot`,`touchtime_difference`,`pulltime_difference`,`istran`,`created_date`,`touchtime_difference_remain`,`pulltime_difference_remain`,`train_no`) values 
(1,NULL,'IN-97123','Masodha','doubleyellow',70,'doubleyellow',3,'2025-05-22 11:54:17.916','2025-05-22 11:54:27.916','1121',NULL,NULL,NULL,NULL,NULL,'1131',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-22 11:55:36',NULL,NULL,NULL),
(2,NULL,'IN-97123','Masodha','yellow',50,'yellow',2,'2025-05-22 11:54:49.091','2025-05-22 11:54:59.091','1121',NULL,NULL,NULL,NULL,NULL,'1131',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-22 11:55:36',NULL,NULL,NULL),
(3,NULL,'IN-97123','Masodha','red',10,'red',4,'2025-05-22 11:55:20.221','2025-05-22 11:55:30.221','1121',NULL,NULL,NULL,NULL,NULL,'1131',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Fail','Fail',NULL,NULL,0,'2025-05-22 11:55:36',NULL,NULL,NULL),
(4,NULL,'IN-55895','Phaphamau','doubleyellow',70,'doubleyellow',3,'2025-05-22 11:58:05.002','2025-05-22 11:58:15.002','1221',NULL,NULL,NULL,NULL,NULL,'1331',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-22 11:59:23',NULL,NULL,NULL),
(5,NULL,'IN-55895','Phaphamau','yellow',50,'yellow',2,'2025-05-22 11:58:36.079','2025-05-22 11:58:46.079','1221',NULL,NULL,NULL,NULL,NULL,'1331',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-22 11:59:23',NULL,NULL,NULL),
(6,NULL,'IN-55895','Phaphamau','red',10,'red',4,'2025-05-22 11:59:07.133','2025-05-22 11:59:17.133','1221',NULL,NULL,NULL,NULL,NULL,'1331',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Fail','Fail',NULL,NULL,0,'2025-05-22 11:59:23',NULL,NULL,NULL),
(7,NULL,'IN-34452','Bilharghat','doubleyellow',70,'doubleyellow',3,'2025-05-24 00:42:32.326','2025-05-24 00:42:42.326','1221',NULL,NULL,NULL,NULL,NULL,'1343',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-24 00:44:21',NULL,NULL,NULL),
(8,NULL,'IN-34452','Bilharghat','doubleyellow',70,'doubleyellow',3,'2025-05-24 00:43:03.410','2025-05-24 00:43:13.410','1221',NULL,NULL,NULL,NULL,NULL,'1343',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-24 00:44:21',NULL,NULL,NULL),
(9,NULL,'IN-34452','Bilharghat','yellow',50,'yellow',2,'2025-05-24 00:43:34.498','2025-05-24 00:43:44.498','1221',NULL,NULL,NULL,NULL,NULL,'1343',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-24 00:44:21',NULL,NULL,NULL),
(10,NULL,'IN-34452','Bilharghat','red',10,'red',4,'2025-05-24 00:44:05.584','2025-05-24 00:44:15.584','1221',NULL,NULL,NULL,NULL,NULL,'1343',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Fail','Fail',NULL,NULL,0,'2025-05-24 00:44:21',NULL,NULL,NULL),
(11,NULL,'IN-49116','Patranga','doubleyellow',70,'doubleyellow',3,'2025-05-24 10:17:44.224','2025-05-24 10:17:54.224','1221',NULL,NULL,NULL,NULL,NULL,'1432',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-24 10:19:03',NULL,NULL,NULL),
(12,NULL,'IN-49116','Patranga','yellow',50,'yellow',2,'2025-05-24 10:18:16.438','2025-05-24 10:18:26.438','1221',NULL,NULL,NULL,NULL,NULL,'1432',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-24 10:19:03',NULL,NULL,NULL),
(13,NULL,'IN-49116','Patranga','red',10,'red',4,'2025-05-24 10:18:47.536','2025-05-24 10:18:57.536','1221',NULL,NULL,NULL,NULL,NULL,'1432',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Fail','Fail',NULL,NULL,0,'2025-05-24 10:19:03',NULL,NULL,NULL),
(14,NULL,'IN-94276','Bharatkund','doubleyellow',70,'doubleyellow',3,'2025-05-27 16:55:27.658','2025-05-27 16:55:37.658','121',NULL,NULL,NULL,NULL,NULL,'1331',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-27 16:56:46',NULL,NULL,NULL),
(15,NULL,'IN-94276','Bharatkund','yellow',50,'yellow',2,'2025-05-27 16:55:58.743','2025-05-27 16:56:08.743','121',NULL,NULL,NULL,NULL,NULL,'1331',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-05-27 16:56:46',NULL,NULL,NULL),
(16,NULL,'IN-94276','Bharatkund','red',10,'red',4,'2025-05-27 16:56:29.829','2025-05-27 16:56:39.829','121',NULL,NULL,NULL,NULL,NULL,'1331',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Fail','Fail',NULL,NULL,0,'2025-05-27 16:56:46',NULL,NULL,NULL),
(17,NULL,'IN-78192','Bharatkund','doubleyellow',70,'doubleyellow',3,'2025-07-03 12:20:15.525','2025-07-03 12:20:25.525','121',NULL,NULL,NULL,NULL,NULL,'131',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-07-03 12:21:31',NULL,NULL,NULL),
(18,NULL,'IN-78192','Bharatkund','yellow',50,'yellow',2,'2025-07-03 12:20:45.613','2025-07-03 12:20:55.613','121',NULL,NULL,NULL,NULL,NULL,'131',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-07-03 12:21:31',NULL,NULL,NULL),
(19,NULL,'IN-78192','Bharatkund','red',10,'red',4,'2025-07-03 12:21:16.075','2025-07-03 12:21:26.075','121',NULL,NULL,NULL,NULL,NULL,'131',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Fail','Fail',NULL,NULL,0,'2025-07-03 12:21:31',NULL,NULL,NULL),
(20,NULL,'IN-98438','Ulna Bhari','doubleyellow',70,'doubleyellow',3,'2025-07-03 12:23:24.377','2025-07-03 12:23:34.377','11',NULL,NULL,NULL,NULL,NULL,'14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-07-03 12:24:39',NULL,NULL,NULL),
(21,NULL,'IN-98438','Ulna Bhari','yellow',50,'yellow',2,'2025-07-03 12:23:54.443','2025-07-03 12:24:04.443','11',NULL,NULL,NULL,NULL,NULL,'14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-07-03 12:24:39',NULL,NULL,NULL),
(22,NULL,'IN-98438','Ulna Bhari','red',10,'red',4,'2025-07-03 12:24:24.514','2025-07-03 12:24:34.514','11',NULL,NULL,NULL,NULL,NULL,'14',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Fail','Fail',NULL,NULL,0,'2025-07-03 12:24:39',NULL,NULL,NULL),
(23,NULL,'IN-88867','Siwaith','doubleyellow',70,'doubleyellow',3,'2025-07-03 12:27:20.498','2025-07-03 12:27:30.498','11',NULL,NULL,NULL,NULL,NULL,'12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-07-03 12:28:35',NULL,NULL,NULL),
(24,NULL,'IN-88867','Siwaith','yellow',50,'yellow',2,'2025-07-03 12:27:50.575','2025-07-03 12:28:00.575','11',NULL,NULL,NULL,NULL,NULL,'12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-07-03 12:28:35',NULL,NULL,NULL),
(25,NULL,'IN-88867','Siwaith','red',10,'red',4,'2025-07-03 12:28:20.651','2025-07-03 12:28:30.651','11',NULL,NULL,NULL,NULL,NULL,'12',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Fail','Fail',NULL,NULL,0,'2025-07-03 12:28:35',NULL,NULL,NULL),
(26,NULL,'IN-17327','Bilharghat','doubleyellow',70,'doubleyellow',3,'2025-07-03 12:36:22.988','2025-07-03 12:36:32.988','112',NULL,NULL,NULL,NULL,NULL,'113',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-07-03 12:37:38',NULL,NULL,NULL),
(27,NULL,'IN-17327','Bilharghat','yellow',50,'yellow',2,'2025-07-03 12:36:53.054','2025-07-03 12:37:03.054','112',NULL,NULL,NULL,NULL,NULL,'113',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2025-07-03 12:37:38',NULL,NULL,NULL),
(28,NULL,'IN-17327','Bilharghat','red',10,'red',4,'2025-07-03 12:37:23.127','2025-07-03 12:37:33.127','112',NULL,NULL,NULL,NULL,NULL,'113',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Fail','Fail',NULL,NULL,0,'2025-07-03 12:37:38',NULL,NULL,NULL),
(29,NULL,'IN-69594','Masodha','doubleyellow',70,'doubleyellow',3,'2026-07-06 14:05:10.802','2026-07-06 14:05:20.802','1234',NULL,NULL,NULL,NULL,NULL,'1234',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2026-07-06 14:06:26',NULL,NULL,NULL),
(30,NULL,'IN-69594','Masodha','yellow',50,'yellow',2,'2026-07-06 14:05:40.872','2026-07-06 14:05:50.872','1234',NULL,NULL,NULL,NULL,NULL,'1234',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2026-07-06 14:06:26',NULL,NULL,NULL),
(31,NULL,'IN-69594','Masodha','red',10,'red',4,'2026-07-06 14:06:10.934','2026-07-06 14:06:20.934','1234',NULL,NULL,NULL,NULL,NULL,'1234',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Fail','Fail',NULL,NULL,0,'2026-07-06 14:06:26',NULL,NULL,NULL),
(32,NULL,'IN-69061','Phaphamau','doubleyellow',70,'doubleyellow',3,'2026-07-06 14:07:18.495','2026-07-06 14:07:28.495','123',NULL,NULL,NULL,NULL,NULL,'232',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Fail','Fail',NULL,NULL,0,'2026-07-06 14:08:34',NULL,NULL,NULL),
(33,NULL,'IN-69061','Phaphamau','yellow',50,'yellow',2,'2026-07-06 14:07:49.190','2026-07-06 14:07:59.190','123',NULL,NULL,2,NULL,NULL,'232',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Hold',NULL,NULL,NULL,'Pass','Fail',NULL,NULL,0,'2026-07-06 14:08:34',NULL,NULL,NULL),
(34,NULL,'IN-69061','Phaphamau','red',10,'red',4,'2026-07-06 14:08:19.237','2026-07-06 14:08:29.237','123',NULL,NULL,2,NULL,NULL,'232',NULL,NULL,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Not Pull','Pass','Pass',NULL,NULL,0,'2026-07-06 14:08:34',NULL,NULL,NULL);

/*Table structure for table `history_backup` */

DROP TABLE IF EXISTS `history_backup`;

CREATE TABLE `history_backup` (
  `id` int NOT NULL AUTO_INCREMENT,
  `station_id` int DEFAULT NULL,
  `t_id` varchar(100) DEFAULT NULL,
  `station_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `signal_name` varchar(255) DEFAULT NULL,
  `speed` int DEFAULT NULL,
  `signal_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `signal_color_code` int DEFAULT NULL,
  `startTimestamp` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `endTimestamp` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `loc_pilot_name` varchar(500) DEFAULT NULL,
  `loc_pilot_color` varchar(100) DEFAULT NULL,
  `loc_pilot_color_code` int DEFAULT NULL,
  `loc_pilot_speak_count` int DEFAULT NULL,
  `loc_pilot` varchar(100) DEFAULT NULL,
  `loc_pilot_timestamps` datetime DEFAULT NULL,
  `as_loc_pilot_name` varchar(500) DEFAULT NULL,
  `as_loc_pilot_color` varchar(100) DEFAULT NULL,
  `as_loc_pilot_color_code` int DEFAULT NULL,
  `as_loc_pilot_speak_count` int DEFAULT NULL,
  `as_loc_pilot` varchar(100) DEFAULT NULL,
  `as_loc_pilot_timestamps` datetime DEFAULT NULL,
  `touch` varchar(100) DEFAULT NULL,
  `touchtimestamp` datetime DEFAULT NULL,
  `touch_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `touch_pull` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `touch_pull_timestamps` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `touch_pull_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `condition_mat_loc_pilot` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `condition_mat_as_pilot` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `touchtime_difference` varchar(100) DEFAULT NULL,
  `pulltime_difference` varchar(100) DEFAULT NULL,
  `istran` tinyint(1) DEFAULT '0',
  `created_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `train_no` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `history_backup` */

/*Table structure for table `route_station_signal_types` */

DROP TABLE IF EXISTS `route_station_signal_types`;

CREATE TABLE `route_station_signal_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `route_name` varchar(500) DEFAULT NULL,
  `station_name` varchar(500) DEFAULT NULL,
  `station_short_name` varchar(500) DEFAULT NULL,
  `signal_type` varchar(500) DEFAULT NULL,
  `pole_no` varchar(100) DEFAULT NULL,
  `signal_name` varchar(100) DEFAULT NULL,
  `signal_colour` varchar(100) DEFAULT NULL,
  `signal_code` int DEFAULT NULL,
  `speed` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `route_station_signal_types` */

insert  into `route_station_signal_types`(`id`,`route_name`,`station_name`,`station_short_name`,`signal_type`,`pole_no`,`signal_name`,`signal_colour`,`signal_code`,`speed`) values 
(1,'AYC TO SLN TO PRYJ','Masodha','MSOD','Distant','5/01',NULL,NULL,NULL,NULL),
(2,'AYC TO SLN TO PRYJ','Masodha','MSOD','Home','6/02',NULL,NULL,NULL,NULL),
(3,'AYC TO SLN TO PRYJ','Masodha','MSOD','Starter','7/05',NULL,NULL,NULL,NULL),
(4,'AYC TO SLN TO PRYJ','Bharatkund','BTKD','Distant','13/02',NULL,NULL,NULL,NULL),
(5,'AYC TO SLN TO PRYJ','Bharatkund','BTKD','Home','14/03',NULL,NULL,NULL,NULL),
(6,'AYC TO SLN TO PRYJ','Bharatkund','BTKD','Starter','15/07',NULL,NULL,NULL,NULL),
(7,'AYC TO SLN TO PRYJ','Siwaith','SWE','Distant','136/8',NULL,NULL,NULL,NULL),
(8,'AYC TO SLN TO PRYJ','Siwaith','SWE','Home','137/8',NULL,NULL,NULL,NULL),
(9,'AYC TO SLN TO PRYJ','Siwaith','SWE','Starter','138/12',NULL,NULL,NULL,NULL),
(10,'AYC TO SLN TO PRYJ','Phaphamau','PFM','Distant','141/6',NULL,NULL,NULL,NULL),
(11,'AYC TO SLN TO PRYJ','Phaphamau','PFM','Home','142/6',NULL,NULL,NULL,NULL),
(12,'AYC TO SLN TO PRYJ','Phaphamau','PFM','Starter','143/3',NULL,NULL,NULL,NULL),
(13,'PRYJ TO SLN TO AYC','Badshahpur','BSE','Distant','865/26',NULL,NULL,NULL,NULL),
(14,'PRYJ TO SLN TO AYC','Badshahpur','BSE','Home','864/28',NULL,NULL,NULL,NULL),
(15,'PRYJ TO SLN TO AYC','Badshahpur','BSE','Starter','863/18',NULL,NULL,NULL,NULL),
(16,'PRYJ TO SLN TO AYC','Bharatkund','BTKD','Distant','16/16',NULL,NULL,NULL,NULL),
(17,'PRYJ TO SLN TO AYC','Bharatkund','BTKD','Home','15/17',NULL,NULL,NULL,NULL),
(18,'PRYJ TO SLN TO AYC','Bharatkund','BTKD','Starter','14/13',NULL,NULL,NULL,NULL),
(19,'PRYJ TO SLN TO AYC','Masodha','MSOD','Distant','8/13',NULL,NULL,NULL,NULL),
(20,'PRYJ TO SLN TO AYC','Masodha','MSOD','Home','7/16',NULL,NULL,NULL,NULL),
(21,'PRYJ TO SLN TO AYC','Masodha','MSOD','Starter','6/13',NULL,NULL,NULL,NULL),
(22,'PRYJ TO SLN TO AYC','Phaphamau','PFM','Distant','146/19',NULL,NULL,NULL,NULL),
(23,'PRYJ TO SLN TO AYC','Phaphamau','PFM','Home','145/7',NULL,NULL,NULL,NULL),
(24,'PRYJ TO SLN TO AYC','Phaphamau','PFM','Starter','146/13',NULL,NULL,NULL,NULL),
(25,'PRYJ TO SLN TO AYC','Siwaith','SWE','Distant','140/4',NULL,NULL,NULL,NULL),
(26,'PRYJ TO SLN TO AYC','Siwaith','SWE','Home','139/6',NULL,NULL,NULL,NULL),
(27,'PRYJ TO SLN TO AYC','Siwaith','SWE','Starter','138/2',NULL,NULL,NULL,NULL),
(28,'AYC TO LKO','Rudauli','RDL','Distant','1002/11',NULL,NULL,NULL,NULL),
(29,'AYC TO LKO','Rudauli','RDL','Inner Distant','1003/17',NULL,NULL,NULL,NULL),
(30,'AYC TO LKO','Rudauli','RDL','Home','1004/21',NULL,NULL,NULL,NULL),
(31,'AYC TO LKO','Rudauli','RDL','Starter','1005/41',NULL,NULL,NULL,NULL),
(32,'AYC TO LKO','Patranga','PTH','Distant','1017/17',NULL,NULL,NULL,NULL),
(33,'AYC TO LKO','Patranga','PTH','Inner Distant','1018/19',NULL,NULL,NULL,NULL),
(34,'AYC TO LKO','Patranga','PTH','Home','1019/23',NULL,NULL,NULL,NULL),
(35,'AYC TO LKO','Patranga','PTH','Starter','1020/37',NULL,NULL,NULL,NULL),
(36,'AYC TO BSB TO DDU','Bilharghat','BLG','Distant','949/14',NULL,NULL,NULL,NULL),
(37,'AYC TO BSB TO DDU','Bilharghat','BLG','Inner Distant','948/14',NULL,NULL,NULL,NULL),
(38,'AYC TO BSB TO DDU','Bilharghat','BLG','Home','947/12',NULL,NULL,NULL,NULL),
(39,'AYC TO BSB TO DDU','Bilharghat','BLG','Starter','946/18',NULL,NULL,NULL,NULL),
(40,'AYC TO BSB TO DDU','Ulna Bhari','ULN','Distant','940/08',NULL,NULL,NULL,NULL),
(41,'AYC TO BSB TO DDU','Ulna Bhari','ULN','Inner Distant','939/06',NULL,NULL,NULL,NULL),
(42,'AYC TO BSB TO DDU','Ulna Bhari','ULN','Home','938/06',NULL,NULL,NULL,NULL),
(43,'AYC TO BSB TO DDU','Ulna Bhari','ULN','Starter','937/10',NULL,NULL,NULL,NULL),
(44,'AYC TO PRYJ','Bharatkund','BTKD','Distant','13/02',NULL,NULL,NULL,NULL),
(45,'AYC TO PRYJ','Bharatkund','BTKD','Home','14/03',NULL,NULL,NULL,NULL),
(46,'AYC TO PRYJ','Bharatkund','BTKD','Starter','15/07',NULL,NULL,NULL,NULL),
(47,'AYC TO PRYJ','Siwaith','SWE','Distant','136/08',NULL,NULL,NULL,NULL),
(48,'AYC TO PRYJ','Siwaith','SWE','Home','137/08',NULL,NULL,NULL,NULL),
(49,'AYC TO PRYJ','Siwaith','SWE','Starter','138/12',NULL,NULL,NULL,NULL),
(50,'AYC TO MUR','Katra','KEA','Distant','30/25',NULL,NULL,NULL,NULL),
(51,'AYC TO MUR','Katra','KEA','Home','29/21',NULL,NULL,NULL,NULL),
(52,'AYC TO MUR','Katra','KEA','Starter','28/18',NULL,NULL,NULL,NULL),
(53,'AYC TO MUR','Mankapur JN','MUR','Distant','2/5',NULL,NULL,NULL,NULL),
(54,'AYC TO MUR','Mankapur JN','MUR','Home','1/6',NULL,NULL,NULL,NULL),
(55,'AYC TO MUR','Mankapur JN','MUR','Starter','628/36',NULL,NULL,NULL,NULL);

/*Table structure for table `routes` */

DROP TABLE IF EXISTS `routes`;

CREATE TABLE `routes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `routes` */

insert  into `routes`(`id`,`name`) values 
(1,'AYC TO SLN TO PRYJ'),
(2,'PRYJ TO SLN TO AYC'),
(3,'AYC TO LKO'),
(4,'AYC TO BSB TO DDU'),
(5,'AYC TO PRYJ'),
(6,'AYC TO MUR');

/*Table structure for table `transaction_table5` */

DROP TABLE IF EXISTS `transaction_table5`;

CREATE TABLE `transaction_table5` (
  `id` int NOT NULL AUTO_INCREMENT,
  `station_id` int DEFAULT NULL,
  `t_id` varchar(100) DEFAULT NULL,
  `station_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `signal_name` varchar(255) DEFAULT NULL,
  `speed` int DEFAULT NULL,
  `signal_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `signal_color_code` int DEFAULT NULL,
  `startTimestamp` varchar(100) DEFAULT NULL,
  `endTimestamp` varchar(100) DEFAULT NULL,
  `loc_pilot_name` varchar(500) DEFAULT NULL,
  `loc_pilot_color` varchar(100) DEFAULT NULL,
  `loc_pilot_color_code` int DEFAULT NULL,
  `loc_pilot_speak_count` int DEFAULT NULL,
  `loc_pilot` varchar(100) DEFAULT NULL,
  `loc_pilot_timestamps` datetime DEFAULT NULL,
  `as_loc_pilot_name` varchar(500) DEFAULT NULL,
  `as_loc_pilot_color` varchar(100) DEFAULT NULL,
  `as_loc_pilot_color_code` int DEFAULT NULL,
  `as_loc_pilot_speak_count` int DEFAULT NULL,
  `as_loc_pilot` varchar(100) DEFAULT NULL,
  `as_loc_pilot_timestamps` datetime DEFAULT NULL,
  `touch` varchar(100) DEFAULT NULL,
  `touchtimestamp` varchar(100) DEFAULT NULL,
  `touch_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `touch_pull` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `touch_pull_timestamps` varchar(100) DEFAULT NULL,
  `touch_pull_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `condition_mat_loc_pilot` varchar(100) DEFAULT NULL,
  `condition_mat_as_pilot` varchar(100) DEFAULT NULL,
  `touchtime_difference` varchar(100) DEFAULT NULL,
  `pulltime_difference` varchar(100) DEFAULT NULL,
  `touch_upload` varchar(100) DEFAULT NULL,
  `touchtime_difference_remain` varchar(100) DEFAULT NULL,
  `pulltime_difference_remain` varchar(100) DEFAULT NULL,
  `train_no` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `transaction_table5` */

/*!50106 set global event_scheduler = 1*/;

/* Event structure for event `transfer_to_backup` */

/*!50106 DROP EVENT IF EXISTS `transfer_to_backup`*/;

DELIMITER $$

/*!50106 CREATE DEFINER=`root`@`%` EVENT `transfer_to_backup` ON SCHEDULE EVERY 1 DAY STARTS '2024-12-09 10:36:03' ON COMPLETION NOT PRESERVE ENABLE DO BEGIN
 
    -- Delete those records from the main table
    DELETE FROM `history`
    WHERE `created_date` < NOW() - INTERVAL 180 DAY;
    
      -- Delete those records from the main table
    DELETE FROM `entry_details`
    WHERE `modifytime` < NOW() - INTERVAL 180 DAY;
    
    
END */$$
DELIMITER ;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
