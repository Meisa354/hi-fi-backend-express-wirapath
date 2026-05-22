-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: wirapath_db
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
-- Table structure for table `assessment_categories`
--

DROP TABLE IF EXISTS `assessment_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `assessment_categories` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_categories`
--

LOCK TABLES `assessment_categories` WRITE;
/*!40000 ALTER TABLE `assessment_categories` DISABLE KEYS */;
INSERT INTO `assessment_categories` VALUES (1,'Data Analysis'),(2,'Design Brief'),(3,'Problem Solving'),(4,'Web Development');
/*!40000 ALTER TABLE `assessment_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessment_reports`
--

DROP TABLE IF EXISTS `assessment_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `assessment_reports` (
  `report_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `overall_score` int(11) DEFAULT 0,
  `mcq_accuracy_pct` int(11) DEFAULT 0,
  `task_completion_pct` int(11) DEFAULT 0,
  `completion_time_sec` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`report_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `assessment_reports_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_reports`
--

LOCK TABLES `assessment_reports` WRITE;
/*!40000 ALTER TABLE `assessment_reports` DISABLE KEYS */;
INSERT INTO `assessment_reports` VALUES (1,1,38,38,100,322,'2026-05-22 03:10:29'),(2,1,25,25,100,322,'2026-05-22 03:18:12'),(3,1,25,25,100,322,'2026-05-22 03:23:56'),(4,1,50,50,100,322,'2026-05-22 03:54:31'),(5,1,63,63,100,322,'2026-05-22 04:04:25');
/*!40000 ALTER TABLE `assessment_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_logs`
--

DROP TABLE IF EXISTS `chat_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat_logs` (
  `chat_logs_id` int(11) NOT NULL AUTO_INCREMENT,
  `session_id` int(11) DEFAULT NULL,
  `sender` enum('bot','user') DEFAULT NULL,
  `message_content` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`chat_logs_id`),
  KEY `session_id` (`session_id`),
  CONSTRAINT `chat_logs_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `simulation_sessions` (`session_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_logs`
--

LOCK TABLES `chat_logs` WRITE;
/*!40000 ALTER TABLE `chat_logs` DISABLE KEYS */;
INSERT INTO `chat_logs` VALUES (1,5,'user','Tell me about yourself','2026-05-22 03:27:38'),(2,5,'bot','Terima kasih, saya mengerti maksud Anda. Mari kita lanjutkan diskusinya.','2026-05-22 03:27:38'),(3,5,'user','my name is meisa, i am interested this position because i want to be a software enginerr','2026-05-22 03:28:36'),(4,5,'bot','Terima kasih, saya mengerti maksud Anda. Mari kita lanjutkan diskusinya.','2026-05-22 03:28:36'),(5,6,'user','I am a passionate software engineer with 2 years of Node.js experience.','2026-05-22 03:38:59'),(6,6,'bot','Gojek deals with massive scale. How would you design a system to handle millions of orders per day, and what databases or caching strategies would you use?','2026-05-22 03:38:59'),(7,6,'user','I would use Redis for caching and split the system into multiple microservices.','2026-05-22 03:38:59'),(8,6,'bot','What experience do you have with microservices architecture and containerization (like Docker/Kubernetes)?','2026-05-22 03:38:59'),(9,17,'user','my name is meisa, i am interested in this position because i want to be a software engineer','2026-05-22 03:42:14'),(10,17,'bot','Gojek deals with massive scale. How would you design a system to handle millions of orders per day, and what databases or caching strategies would you use?','2026-05-22 03:42:14'),(11,20,'user','Thank you so much for the offer; I am very excited about the possibility of joining the team as a Junior Software Engineer.  Based on my research for similar roles in the industry and considering my practical experience in full-stack development, project management, and system analysis—including my work on web-based projects like [sebutkan proyek Anda]—the market range for this position is typically between IDR 9,500,000 and IDR 12,000,000 per month.  With that in mind, would it be possible to adjust the salary to closer to IDR 10,500,000? I am very enthusiastic about the work gojek is doing and am confident that I can deliver significant value to the team.','2026-05-22 03:46:16'),(12,20,'bot','That\'s a reasonable start. The recruiter replies: \'We understand your expectation is higher, but we offer great benefits including health insurance and yearly bonuses. Would you consider Rp 8,500,000/month?\' How would you counter or negotiate this?','2026-05-22 03:46:16');
/*!40000 ALTER TABLE `chat_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `companies`
--

DROP TABLE IF EXISTS `companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `companies` (
  `company_id` int(11) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(100) NOT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `companies`
--

LOCK TABLES `companies` WRITE;
/*!40000 ALTER TABLE `companies` DISABLE KEYS */;
INSERT INTO `companies` VALUES (1,'Gojek',NULL),(2,'Tokopedia',NULL),(3,'Bank BCA',NULL),(4,'Telkom Indonesia',NULL),(5,'Shopee',NULL),(6,'Bukalapak',NULL),(7,'Traveloka',NULL);
/*!40000 ALTER TABLE `companies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback_bullets`
--

DROP TABLE IF EXISTS `feedback_bullets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feedback_bullets` (
  `feedback_bullets_id` int(11) NOT NULL AUTO_INCREMENT,
  `section_summary_id` int(11) DEFAULT NULL,
  `type` enum('strength','weakness') DEFAULT NULL,
  `point_text` text DEFAULT NULL,
  PRIMARY KEY (`feedback_bullets_id`),
  KEY `section_summary_id` (`section_summary_id`),
  CONSTRAINT `feedback_bullets_ibfk_1` FOREIGN KEY (`section_summary_id`) REFERENCES `section_summaries` (`section_summary_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback_bullets`
--

LOCK TABLES `feedback_bullets` WRITE;
/*!40000 ALTER TABLE `feedback_bullets` DISABLE KEYS */;
/*!40000 ALTER TABLE `feedback_bullets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_positions`
--

DROP TABLE IF EXISTS `job_positions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_positions` (
  `job_position_id` int(11) NOT NULL AUTO_INCREMENT,
  `company_id` int(11) DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`job_position_id`),
  KEY `company_id` (`company_id`),
  CONSTRAINT `job_positions_ibfk_1` FOREIGN KEY (`company_id`) REFERENCES `companies` (`company_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_positions`
--

LOCK TABLES `job_positions` WRITE;
/*!40000 ALTER TABLE `job_positions` DISABLE KEYS */;
INSERT INTO `job_positions` VALUES (1,1,'Software Engineer'),(2,2,'Frontend Developer'),(3,3,'IT Analyst'),(4,4,'Backend Developer'),(5,5,'Full Stack Developer'),(6,6,'Data Engineer'),(7,7,'Mobile Developer');
/*!40000 ALTER TABLE `job_positions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_options`
--

DROP TABLE IF EXISTS `question_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `question_options` (
  `question_options_id` int(11) NOT NULL AUTO_INCREMENT,
  `question_id` int(11) DEFAULT NULL,
  `option_text` text DEFAULT NULL,
  `is_correct` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`question_options_id`),
  KEY `question_id` (`question_id`),
  CONSTRAINT `question_options_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `questions` (`question_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_options`
--

LOCK TABLES `question_options` WRITE;
/*!40000 ALTER TABLE `question_options` DISABLE KEYS */;
INSERT INTO `question_options` VALUES (1,1,'Delete all rows with missing values',0),(2,1,'Fill missing values with mean/median after checking patterns',1),(3,1,'Replace with zero',0),(4,1,'Ignore the missing values',0),(5,4,'3:1',0),(6,4,'4.5:1',1),(7,4,'7:1',0),(8,6,'Nested Loops (O(n^2))',0),(9,6,'Hash Map / Set (O(n))',1),(10,6,'Sorting first (O(n log n))',0),(11,8,'To manage local component state',0),(12,8,'To handle side effects in functional components',1),(13,8,'To increase render speed',0);
/*!40000 ALTER TABLE `question_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `questions`
--

DROP TABLE IF EXISTS `questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `questions` (
  `question_id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) DEFAULT NULL,
  `question_type` enum('multiple_choice','essay','file_upload') NOT NULL,
  `question_text` text NOT NULL,
  PRIMARY KEY (`question_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `assessment_categories` (`category_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questions`
--

LOCK TABLES `questions` WRITE;
/*!40000 ALTER TABLE `questions` DISABLE KEYS */;
INSERT INTO `questions` VALUES (1,1,'multiple_choice','You\'re given a dataset with 10,000 rows and notice that 15% of entries in the \'income\' column are missing. Which approach is most appropriate?'),(2,1,'essay','Explain how you would approach analyzing customer churn for a SaaS company with 50,000 users.'),(3,1,'file_upload','Practical Test: Perform data cleaning on the provided CSV dataset.'),(4,2,'multiple_choice','When designing for accessibility (WCAG 2.1 AA), what is the minimum contrast ratio for normal text?'),(5,2,'file_upload','Design Task: Create a 3-screen onboarding flow for a fitness app.'),(6,3,'multiple_choice','Which approach gives the best time complexity to find duplicates in an array of 1 million integers?'),(7,3,'essay','Describe a complex technical problem you\'ve solved recently.'),(8,4,'multiple_choice','In React, what is the primary purpose of the useEffect hook?'),(9,4,'essay','Explain the differences between SSR and CSR.');
/*!40000 ALTER TABLE `questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quick_replies`
--

DROP TABLE IF EXISTS `quick_replies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quick_replies` (
  `quick_reply_id` int(11) NOT NULL AUTO_INCREMENT,
  `job_position_id` int(11) DEFAULT NULL,
  `reply_text` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`quick_reply_id`),
  KEY `job_position_id` (`job_position_id`),
  CONSTRAINT `quick_replies_ibfk_1` FOREIGN KEY (`job_position_id`) REFERENCES `job_positions` (`job_position_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quick_replies`
--

LOCK TABLES `quick_replies` WRITE;
/*!40000 ALTER TABLE `quick_replies` DISABLE KEYS */;
INSERT INTO `quick_replies` VALUES (6,1,'Tell me about yourself'),(7,1,'Why should we hire you?'),(8,1,'What is your experience with microservices?'),(9,1,'What is your expected salary?'),(10,2,'Tell me about yourself'),(11,2,'Why should we hire you?'),(12,2,'How do you optimize page performance in React?'),(13,2,'What is your expected salary?'),(14,3,'Tell me about yourself'),(15,3,'Why should we hire you?'),(16,3,'How do you ensure IT security and compliance?'),(17,3,'What is your expected salary?'),(18,4,'Tell me about yourself'),(19,4,'Why should we hire you?'),(20,4,'How do you handle API performance and databases?'),(21,4,'What is your expected salary?'),(22,5,'Tell me about yourself'),(23,5,'Why should we hire you?'),(24,5,'Explain a full stack project you have built'),(25,5,'What is your expected salary?'),(26,6,'Tell me about yourself'),(27,6,'Why should we hire you?'),(28,6,'What tools do you use for ETL/ELT pipelines?'),(29,6,'What is your expected salary?'),(30,7,'Tell me about yourself'),(31,7,'Why should we hire you?'),(32,7,'How do you manage offline caching in mobile apps?'),(33,7,'What is your expected salary?');
/*!40000 ALTER TABLE `quick_replies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `section_summaries`
--

DROP TABLE IF EXISTS `section_summaries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `section_summaries` (
  `section_summary_id` int(11) NOT NULL AUTO_INCREMENT,
  `report_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `score_pct` int(11) DEFAULT NULL,
  `status_label` varchar(20) DEFAULT NULL,
  `general_feedback` text DEFAULT NULL,
  `ai_recommendation` text DEFAULT NULL,
  PRIMARY KEY (`section_summary_id`),
  KEY `report_id` (`report_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `section_summaries_ibfk_1` FOREIGN KEY (`report_id`) REFERENCES `assessment_reports` (`report_id`) ON DELETE CASCADE,
  CONSTRAINT `section_summaries_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `assessment_categories` (`category_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section_summaries`
--

LOCK TABLES `section_summaries` WRITE;
/*!40000 ALTER TABLE `section_summaries` DISABLE KEYS */;
/*!40000 ALTER TABLE `section_summaries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `simulation_sessions`
--

DROP TABLE IF EXISTS `simulation_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `simulation_sessions` (
  `session_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `job_position_id` int(11) DEFAULT NULL,
  `simulation_type` enum('Recruiter','Salary','Jobdesk') DEFAULT 'Recruiter',
  `status` enum('active','completed') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`session_id`),
  KEY `user_id` (`user_id`),
  KEY `job_position_id` (`job_position_id`),
  CONSTRAINT `simulation_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `simulation_sessions_ibfk_2` FOREIGN KEY (`job_position_id`) REFERENCES `job_positions` (`job_position_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `simulation_sessions`
--

LOCK TABLES `simulation_sessions` WRITE;
/*!40000 ALTER TABLE `simulation_sessions` DISABLE KEYS */;
INSERT INTO `simulation_sessions` VALUES (1,1,1,'Recruiter','completed','2026-05-22 03:10:29'),(2,1,1,'Recruiter','completed','2026-05-22 03:18:12'),(3,1,1,'Recruiter','completed','2026-05-22 03:23:56'),(4,1,NULL,'Recruiter','active','2026-05-22 03:27:00'),(5,1,NULL,'Recruiter','active','2026-05-22 03:27:00'),(6,1,1,'Recruiter','active','2026-05-22 03:38:59'),(7,1,1,'Recruiter','active','2026-05-22 03:40:14'),(8,1,2,'Recruiter','active','2026-05-22 03:40:18'),(9,1,1,'Recruiter','active','2026-05-22 03:40:20'),(10,1,3,'Recruiter','active','2026-05-22 03:40:21'),(11,1,4,'Recruiter','active','2026-05-22 03:40:24'),(12,1,5,'Recruiter','active','2026-05-22 03:40:25'),(13,1,6,'Recruiter','active','2026-05-22 03:40:26'),(14,1,7,'Recruiter','active','2026-05-22 03:40:27'),(15,1,1,'Recruiter','active','2026-05-22 03:40:29'),(16,1,2,'Recruiter','active','2026-05-22 03:40:53'),(17,1,1,'Recruiter','active','2026-05-22 03:40:55'),(18,1,NULL,'Salary','active','2026-05-22 03:44:19'),(19,1,NULL,'Salary','active','2026-05-22 03:44:24'),(20,1,NULL,'Salary','active','2026-05-22 03:44:24'),(21,1,NULL,'Salary','active','2026-05-22 03:47:17'),(22,1,NULL,'Salary','active','2026-05-22 03:47:17'),(23,1,1,'Recruiter','active','2026-05-22 03:47:21'),(24,1,2,'Recruiter','active','2026-05-22 03:47:23'),(25,1,1,'Recruiter','active','2026-05-22 03:47:25'),(26,1,2,'Recruiter','active','2026-05-22 03:47:31'),(27,1,3,'Recruiter','active','2026-05-22 03:47:40'),(28,1,1,'Recruiter','completed','2026-05-22 03:54:31'),(29,1,1,'Recruiter','completed','2026-05-22 04:04:25'),(30,1,1,'Recruiter','active','2026-05-22 04:06:35'),(31,1,1,'Recruiter','active','2026-05-22 04:06:35');
/*!40000 ALTER TABLE `simulation_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skills`
--

DROP TABLE IF EXISTS `skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `skills` (
  `skill_id` int(11) NOT NULL AUTO_INCREMENT,
  `skill_name` varchar(50) NOT NULL,
  `skill_group` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`skill_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skills`
--

LOCK TABLES `skills` WRITE;
/*!40000 ALTER TABLE `skills` DISABLE KEYS */;
INSERT INTO `skills` VALUES (1,'JavaScript','Language'),(2,'React','Framework'),(3,'Node.js','Runtime'),(4,'Python','Language'),(5,'SQL','Database'),(6,'TypeScript','Language'),(7,'System Design','Architecture'),(8,'Testing','Quality'),(9,'Docker','DevOps'),(10,'Git','Tools');
/*!40000 ALTER TABLE `skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_skills`
--

DROP TABLE IF EXISTS `user_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_skills` (
  `user_skill_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `skill_id` int(11) DEFAULT NULL,
  `mastery_level_pct` int(11) DEFAULT 0,
  `market_demand_pct` int(11) DEFAULT 0,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_skill_id`),
  KEY `user_id` (`user_id`),
  KEY `skill_id` (`skill_id`),
  CONSTRAINT `user_skills_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `user_skills_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`skill_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_skills`
--

LOCK TABLES `user_skills` WRITE;
/*!40000 ALTER TABLE `user_skills` DISABLE KEYS */;
INSERT INTO `user_skills` VALUES (1,1,1,50,85,'2026-05-22 04:04:25'),(2,1,2,90,75,'2026-05-22 04:04:25'),(3,1,3,50,90,'2026-05-22 04:04:25'),(4,1,4,100,60,'2026-05-22 04:04:25'),(5,1,5,20,80,'2026-05-22 04:04:25'),(6,1,6,100,85,'2026-05-22 04:04:25'),(7,1,7,28,70,'2026-05-22 04:01:18'),(8,1,8,35,65,'2026-05-22 04:01:18'),(9,1,9,30,70,'2026-05-22 04:01:18'),(10,1,10,82,90,'2026-05-22 04:01:18');
/*!40000 ALTER TABLE `user_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `major` varchar(50) DEFAULT NULL,
  `semester` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Alex Rahman','alex.rahman@email.com','Informatika',8,'2026-05-21 19:48:34');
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

-- Dump completed on 2026-05-22 11:54:25
