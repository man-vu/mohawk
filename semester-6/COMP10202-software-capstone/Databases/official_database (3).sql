-- MySQL dump 10.13  Distrib 8.0.22, for macos10.15 (x86_64)
--
-- Host: localhost    Database: learning_english_app
-- ------------------------------------------------------
-- Server version	8.0.22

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
-- Table structure for table `discussion_post`
--

DROP TABLE IF EXISTS `discussion_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discussion_post` (
  `post_id` int NOT NULL AUTO_INCREMENT,
  `content` text NOT NULL,
  `thread_id` int NOT NULL,
  `user_id` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`post_id`),
  KEY `thread_id` (`thread_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `discussion_post_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `discussion_post_ibfk_2` FOREIGN KEY (`thread_id`) REFERENCES `discussion_thread` (`thread_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_post`
--

LOCK TABLES `discussion_post` WRITE;
/*!40000 ALTER TABLE `discussion_post` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussion_post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussion_thread`
--

DROP TABLE IF EXISTS `discussion_thread`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discussion_thread` (
  `thread_id` int NOT NULL AUTO_INCREMENT,
  `subject` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `user_id` int NOT NULL,
  `quiz_id` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`thread_id`),
  KEY `user_id` (`user_id`),
  KEY `quiz_id` (`quiz_id`),
  CONSTRAINT `discussion_thread_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `discussion_thread_ibfk_2` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`quiz_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_thread`
--

LOCK TABLES `discussion_thread` WRITE;
/*!40000 ALTER TABLE `discussion_thread` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussion_thread` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mime_type`
--

DROP TABLE IF EXISTS `mime_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mime_type` (
  `mime_id` int NOT NULL AUTO_INCREMENT,
  `image_url` varchar(255) NOT NULL,
  `image_alt` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`mime_id`),
  UNIQUE KEY `image_url` (`image_url`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mime_type`
--

LOCK TABLES `mime_type` WRITE;
/*!40000 ALTER TABLE `mime_type` DISABLE KEYS */;
INSERT INTO `mime_type` (`mime_id`, `image_url`, `image_alt`) VALUES (1,'default-profile-picture.png','Default Profile Picture');
/*!40000 ALTER TABLE `mime_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission`
--

DROP TABLE IF EXISTS `permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission` (
  `permission_id` int NOT NULL AUTO_INCREMENT,
  `permission_name` varchar(100) NOT NULL,
  PRIMARY KEY (`permission_id`),
  UNIQUE KEY `permission_name` (`permission_name`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission`
--

LOCK TABLES `permission` WRITE;
/*!40000 ALTER TABLE `permission` DISABLE KEYS */;
INSERT INTO `permission` (`permission_id`, `permission_name`) VALUES (3,'CAN_CREATE_THREAD'),(2,'CAN_DO_QUIZ'),(11,'CAN_FILTER_AND_SORT_QUIZZES'),(8,'CAN_GIVE_RATING'),(7,'CAN_MAKE_FAVORITE_QUIZ'),(6,'CAN_MANAGE_POST'),(1,'CAN_MANAGE_QUIZ'),(5,'CAN_MANAGE_THREAD'),(4,'CAN_REPLY_IN_THREAD'),(9,'CAN_VIEW_BOARD_STATISTICS'),(10,'CAN_VIEW_USER_STATISTICS');
/*!40000 ALTER TABLE `permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question`
--

DROP TABLE IF EXISTS `question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question` (
  `question_id` int NOT NULL AUTO_INCREMENT,
  `type_id` int NOT NULL,
  `instruction_id` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `paragraph_title` varchar(100) DEFAULT NULL,
  `question` text NOT NULL,
  PRIMARY KEY (`question_id`),
  KEY `type_id` (`type_id`),
  KEY `instruction_id` (`instruction_id`),
  CONSTRAINT `question_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `question_type` (`type_id`),
  CONSTRAINT `question_ibfk_2` FOREIGN KEY (`instruction_id`) REFERENCES `question_instruction` (`instruction_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question`
--

LOCK TABLES `question` WRITE;
/*!40000 ALTER TABLE `question` DISABLE KEYS */;
INSERT INTO `question` (`question_id`, `type_id`, `instruction_id`, `is_active`, `paragraph_title`, `question`) VALUES (1,1,1,1,NULL,'I felt an _______ with the writer from his descriptions of a world that seemed to have a great deal in common with my own.'),(2,1,1,1,NULL,'We\'d all been at school together for 12 years and at our leaving celebrations we _______ eternal friendship.'),(3,1,1,1,NULL,'One of the most powerful pressure groups in the country is the road and car _______, which opposes any legislation that will increase taxes specifically for them.'),(4,1,1,1,NULL,'Take care that your love for him doesn\'t _______ your judgement.'),(5,1,1,1,NULL,'Do you have any figures showing the _______ of left-handedness is in the general population?'),(6,1,1,1,NULL,'In her speech the Prime Minister _______ tribute to the valuable contributions to society made by voluntary organisations.'),(7,1,1,1,NULL,'The weather is going to change soon. I can feel it in my _______ .'),(8,1,1,1,NULL,'There is a very strong movement now against _______ sports like hunting or shooting.'),(9,1,1,1,NULL,'Maria and Jean had a _______ romance. they met and married within two months.'),(10,1,1,1,NULL,'The boys ran out of the old man\'s garden when he _______ his fist and shook his stick at them.'),(11,1,1,1,NULL,'In the course of his long life in business George G. Matthews _______ a substantial fortune.'),(12,1,1,1,NULL,'Ever year many small companies get _______ up by large multinationals.'),(13,1,1,1,NULL,'Why not buy the dress on ______  then you can take it back if it doesn\'t fit your mother.'),(14,1,1,1,NULL,'I\'m looking forward to meeting your new boss. you\'ve been _______ his praises ever since he arrived.'),(15,1,1,1,NULL,'Although the twins look identical, they have widely _______ opinions on almost every topic under the sun.'),(16,1,1,1,NULL,'Anyone who lies under oath will be charged with _______ the course of justice.'),(17,1,1,1,NULL,'James never really broke the rules but he did _______ them a little bit when it suited him.'),(18,1,1,1,NULL,'The recently discovered documents _______ credence to Professor Vaughan\'s interpretation of events.'),(19,1,1,1,NULL,'If you say you\'d like _______ of cream on you\'re your strawberries then you don\'t want very much cream.'),(20,1,1,1,NULL,'The princess\'s nanny\'s autobiography really gives the _______ on life among the royals.'),(21,1,1,1,NULL,'It\'s as if that silly argument we had has driven a _______ between us and we\'ve lost all our old closeness.'),(22,1,1,1,NULL,'The nuclear industry _______  most of the country\'s electrical power.'),(23,1,1,1,NULL,'The government is doing all it can to _______ war on dangerous driving.'),(24,1,1,1,NULL,'Most critics praise that actor\'s work but I think he\'s rather _______.'),(25,1,1,1,NULL,'I\'m afraid we got our _______ crossed. I thought my husband would be picking up the children and he thought I was doing it.'),(26,1,1,1,NULL,'The country has few natural resources and its economy has been _______ for some time now.'),(27,1,1,1,NULL,'It was so hot in the restaurant that, after half an hour, we were all starting to _______ .'),(28,1,1,1,NULL,'My sister likes wearing tight tops and close-fitting dresses but I prefer _______;  sweaters and jeans.'),(29,1,1,1,NULL,'Serena is still  _______  ignorant of the fact that she is about to be made redundant.'),(30,1,1,1,NULL,'The book _______ to a number of interesting research studies which I would really like to find out more about.'),(31,1,1,1,NULL,'_______  to popular belief, Pluto is not a planet.'),(32,1,1,1,NULL,'I\'m afraid that argument really doesn\'t hold _______ '),(33,1,1,1,NULL,'The children\'s interest in playing the game soon _______'),(34,1,1,1,NULL,'I don\'t think Paul will ever get married. he\'s the stereotypical _______ bachelor.'),(35,1,1,1,NULL,'Sources in France suggested that further _______ would be needed before they would agree to a deal.'),(36,1,1,1,NULL,'I\'m sure I was invited to join the committee as the _______ woman.'),(37,1,1,1,NULL,'Unfortunately, his report doesn\'t _______ with what we\'ve learnt from other sources.'),(38,1,1,1,NULL,'A great deal can be _______ about the composer\'s state of mind from his works at this period.'),(39,1,1,1,NULL,'What do you _______ as the main issues affecting the situation?'),(40,1,1,1,NULL,'All sides have to accept that the arbitrator\'s decision will be _______'),(41,1,1,1,NULL,'Sometimes a pension can provide you with a _______ sum on retirement as well as or instead of a monthly income.'),(42,1,1,1,NULL,'It was a close _______ but we just made it to the airport on time for our flight.'),(43,1,1,1,NULL,'I\'d like to _______ my argument with an anecdote whose significance will soon become apparent.'),(44,1,1,1,NULL,'The UN has called for an immediate _______ of hostilities.'),(45,1,1,1,NULL,'Not many people are good at assessing their own abilities and Mark must be _______ for recognising that he would never become a great musician.'),(46,1,1,1,NULL,'The _______ of things was that he was sacked from a job that he had held for over twenty years.'),(47,1,1,1,NULL,'It\'s always nice to see Bella. she\'s such a _______ of sunshine.'),(48,1,1,1,NULL,'Tamara has set her _______ on becoming a ballet-dancer.'),(49,1,1,1,NULL,'After the football match the crowds _______ out of the stadium into  the nearest bars and cafes.'),(50,1,1,1,NULL,'Marlene is quite _______ - I don\'t know she manages to fit everything in.');
/*!40000 ALTER TABLE `question` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_gap_filling`
--

DROP TABLE IF EXISTS `question_gap_filling`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_gap_filling` (
  `question_id` int NOT NULL,
  `sequence_id` varchar(255) NOT NULL,
  `correct_answer` varchar(255) NOT NULL,
  PRIMARY KEY (`question_id`,`sequence_id`),
  CONSTRAINT `question_gap_filling_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `question` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_gap_filling`
--

LOCK TABLES `question_gap_filling` WRITE;
/*!40000 ALTER TABLE `question_gap_filling` DISABLE KEYS */;
/*!40000 ALTER TABLE `question_gap_filling` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_instruction`
--

DROP TABLE IF EXISTS `question_instruction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_instruction` (
  `instruction_id` int NOT NULL AUTO_INCREMENT,
  `instruction` varchar(255) NOT NULL,
  PRIMARY KEY (`instruction_id`),
  UNIQUE KEY `instruction` (`instruction`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_instruction`
--

LOCK TABLES `question_instruction` WRITE;
/*!40000 ALTER TABLE `question_instruction` DISABLE KEYS */;
INSERT INTO `question_instruction` (`instruction_id`, `instruction`) VALUES (1,'Choose the correct answer.');
/*!40000 ALTER TABLE `question_instruction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_matching`
--

DROP TABLE IF EXISTS `question_matching`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_matching` (
  `question_id` int NOT NULL,
  `correct_answers` varchar(255) NOT NULL,
  `shuffle_answers` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`question_id`),
  CONSTRAINT `question_matching_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `question` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_matching`
--

LOCK TABLES `question_matching` WRITE;
/*!40000 ALTER TABLE `question_matching` DISABLE KEYS */;
/*!40000 ALTER TABLE `question_matching` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_matching_sub`
--

DROP TABLE IF EXISTS `question_matching_sub`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_matching_sub` (
  `subquestion_id` int NOT NULL,
  `question_id` int NOT NULL,
  `text` varchar(255) NOT NULL,
  `letter` varchar(10) NOT NULL,
  `column_assigned` int NOT NULL,
  PRIMARY KEY (`subquestion_id`,`question_id`,`column_assigned`),
  KEY `question_id` (`question_id`),
  KEY `column_assigned` (`column_assigned`),
  CONSTRAINT `question_matching_sub_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `question_matching` (`question_id`),
  CONSTRAINT `question_matching_sub_ibfk_2` FOREIGN KEY (`column_assigned`) REFERENCES `question_matching_sub_column` (`column_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_matching_sub`
--

LOCK TABLES `question_matching_sub` WRITE;
/*!40000 ALTER TABLE `question_matching_sub` DISABLE KEYS */;
/*!40000 ALTER TABLE `question_matching_sub` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_matching_sub_column`
--

DROP TABLE IF EXISTS `question_matching_sub_column`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_matching_sub_column` (
  `column_id` int NOT NULL AUTO_INCREMENT,
  `column_name` varchar(10) NOT NULL,
  PRIMARY KEY (`column_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_matching_sub_column`
--

LOCK TABLES `question_matching_sub_column` WRITE;
/*!40000 ALTER TABLE `question_matching_sub_column` DISABLE KEYS */;
/*!40000 ALTER TABLE `question_matching_sub_column` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_multiple_choice`
--

DROP TABLE IF EXISTS `question_multiple_choice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_multiple_choice` (
  `question_id` int NOT NULL,
  `is_correct_choice` tinyint(1) NOT NULL DEFAULT '0',
  `choice_text` varchar(128) NOT NULL,
  `choice_id` int NOT NULL,
  PRIMARY KEY (`question_id`,`choice_id`),
  CONSTRAINT `question_multiple_choice_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `question` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_multiple_choice`
--

LOCK TABLES `question_multiple_choice` WRITE;
/*!40000 ALTER TABLE `question_multiple_choice` DISABLE KEYS */;
INSERT INTO `question_multiple_choice` (`question_id`, `is_correct_choice`, `choice_text`, `choice_id`) VALUES (1,0,'affection',1),(1,0,'adherence',2),(1,1,'affinity',3),(1,0,'acknowledgement',4),(2,1,'pledged',1),(2,0,'undertook',2),(2,0,'assured',3),(2,0,'confided',4),(3, 0, 'branch', 1),
(3, 0, 'folder', 2),
(3, 0, 'segment', 3),
(3, 1, 'lobby', 4),

(4, 0, 'shadow', 1),
(4, 1, 'cloud', 2),
(4, 0, 'darken', 3),
(4, 0, 'topple', 4),

(5, 0, 'accidence', 1),
(5, 0, 'occurrence ', 2),
(5, 1, 'incidence', 3),
(5, 0, 'persistence', 4),

(6, 0, 'gave', 1),
(6, 1, 'paid', 2),
(6, 0, 'sent', 3),
(6, 0, 'brought', 4),

(7, 0, 'skin', 1),
(7, 0, 'teeth', 2),
(7, 0, 'legs', 3),
(7, 1, 'bones', 4),

(8, 1, 'blood', 1),
(8, 0, 'death', 2),
(8, 0, 'killing', 3),
(8, 0, 'terminal', 4),

(9, 0, 'cyclone', 1),
(9, 0, 'hurricane', 2),
(9, 1, 'whirlwind', 3),
(9, 0, 'typhoon', 4),

(10, 0, 'scrunched', 1),
(10, 0, 'clasped', 2),
(10, 0, 'gritted', 3),
(10, 1, 'clenched', 4),

(11, 0, 'assembled', 1),
(11, 0, 'compiled', 2),
(11, 1, 'amassed', 3),
(11, 0, 'totalled', 4),

(12, 0, 'burnt', 1),
(12, 1, 'swallowed', 2),
(12, 0, 'digested', 3),
(12, 0, 'drowned', 4),

(13, 0, 'agreement', 1),
(13, 0, 'affection', 2),
(13, 0, 'affirmation', 3),
(13, 1, 'approval', 4),

(14, 1, 'singing', 1),
(14, 0, 'calling', 2),
(14, 0, 'shouting', 3),
(14, 0, 'crying', 4),

(15, 0, 'distinct', 1),
(15, 0, 'dissimilar', 2),
(15, 1, 'divergent', 3),
(15, 0, 'distinguished', 4),

(16, 0, 'diverting', 1),
(16, 1, 'perverting', 2),
(16, 0, 'inverting', 3),
(16, 0, 'converting', 4),

(17, 0, 'twist', 1),
(17, 0, 'curve', 2),
(17, 0, 'move', 3),
(17, 1, 'bend', 4),

(18, 0, 'afford', 1),
(18, 1, 'lend', 2),
(18, 0, 'provide', 3),
(18, 0, 'supply', 4),

(19, 0, 'a dollop', 1),
(19, 1, 'a dash', 2),
(19, 0, 'oodles', 3),
(19, 0, 'lashings', 4),

(20, 0, 'show-down', 1),
(20, 0, 'know-how', 2),
(20, 1, 'low-down', 3),
(20, 0, 'look-out', 4),

(21, 0, 'beam', 1),
(21, 0, 'ledge', 2),
(21, 0, 'plank', 3),
(21, 1, 'wedge', 4),

(22, 1, 'generates', 1),
(22, 0, 'engenders', 2),
(22, 0, 'originates', 3),
(22, 0, 'initiates', 4),

(23, 0, 'stage', 1),
(23, 0, 'launch', 2),
(23, 1, 'wage', 3),
(23, 0, 'battle', 4),

(24, 0, 'over-played', 1),
(24, 1, 'over-rated', 2),
(24, 0, 'over-blown', 3),
(24, 0, 'over-priced', 4),

(25, 0, 'fingers', 1),
(25, 0, 'minds', 2),
(25, 0, 'purposes', 3),
(25, 1, 'wires', 4),

(26, 1, 'ailing', 1),
(26, 0, 'diseased', 2),
(26, 0, 'unwell', 3),
(26, 0, 'sickening', 4),

(27, 0, 'shrivel', 1),
(27, 1, 'wilt', 2),
(27, 0, 'fade', 3),
(27, 0, 'weed', 4),

(28, 0, 'shabby', 1),
(28, 0, 'floppy', 2),
(28, 1, 'baggy', 3),
(28, 0, 'flabby', 4),

(29, 0, 'delightedly', 1),
(29, 1, 'blissfully', 2),
(29, 0, 'jubilantly', 3),
(29, 0, 'ecstatically', 4),

(30, 1, 'alludes', 1),
(30, 0, 'hints', 2),
(30, 0, 'cites', 3),
(30, 0, 'declares', 4),

(31, 0, 'Opposite', 1),
(31, 0, 'Compared', 2),
(31, 1, 'Contrary', 3),
(31, 0, 'Conversely', 4),

(32, 0, 'firm', 1),
(32, 1, 'water', 2),
(32, 0, 'sense', 3),
(32, 0, 'meaning', 4),

(33, 0, 'stumbled', 1),
(33, 1, 'flagged', 2),
(33, 0, 'tottered', 3),
(33, 0, 'thawed', 4),

(34, 0, 'fixed', 1),
(34, 0, 'settled', 2),
(34, 1, 'confirmed', 3),
(34, 0, 'determined', 4),

(35, 1, 'concessions', 1),
(35, 0, 'consolations', 2),
(35, 0, 'contractions', 3),
(35, 0, 'contortions', 4),

(36, 0, 'sample', 1),
(36, 1, 'token', 2),
(36, 0, 'representative', 3),
(36, 0, 'coupon', 4),

(37, 0, 'ally', 1),
(37, 0, 'pally', 2),
(37, 0, 'rally', 3),
(37, 1, 'tally', 4),

(38, 0, 'implied', 1),
(38, 0, 'inferred', 2),
(38, 1, 'deduced', 3),
(38, 0, 'comprised', 4),

(39, 0, 'conceive', 1),
(39, 1, 'perceive', 2),
(39, 0, 'receive', 3),
(39, 0, 'deceive', 4),

(40, 0, 'tying', 1),
(40, 0, 'fixing', 2),
(40, 1, 'binding', 3),
(40, 0, 'compelling', 4),

(41, 1, 'lump ', 1),
(41, 0, 'mass', 2),
(41, 0, 'block', 3),
(41, 0, 'chunk', 4),

(42, 0, 'run', 1),
(42, 0, 'drive', 2),
(42, 1, 'call', 3),
(42, 0, 'go', 4),

(43, 0, 'predict', 1),
(43, 0, 'announce', 2),
(43, 0, 'herald', 3),
(43, 1, 'preface', 4),

(44, 0, 'deletion', 1),
(44, 1, 'cessation', 2),
(44, 0, 'cancellation', 3),
(44, 0, 'ceasefire', 4),

(45, 1, 'commended', 1),
(45, 0, 'merited', 2),
(45, 0, 'advocated', 3),
(45, 0, 'talented', 4),

(46, 0, 'upturn', 1),
(46, 1, 'upshot', 2),
(46, 0, 'uptake', 3),
(46, 0, 'upbeat', 4),

(47, 0, 'beam', 1),
(47, 0, 'light', 2),
(47, 1, 'ray', 3),
(47, 0, 'glow', 4),

(48, 0, 'head', 1),
(48, 0, 'feet', 2),
(48, 0, 'brain', 3),
(48, 1, 'heart', 4),

(49, 0, 'leaked', 1),
(49, 1, 'poured', 2),
(49, 0, 'trickled', 3),
(49, 0, 'dripped', 4),

(50, 0, 'inexhaustible', 1),
(50, 0, 'tiresome', 2),
(50, 0, 'inexorable', 3),
(50, 1, 'indefatigable', 4);











/*!40000 ALTER TABLE `question_multiple_choice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_type`
--

DROP TABLE IF EXISTS `question_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_type` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(100) NOT NULL,
  PRIMARY KEY (`type_id`),
  UNIQUE KEY `type_name` (`type_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_type`
--

LOCK TABLES `question_type` WRITE;
/*!40000 ALTER TABLE `question_type` DISABLE KEYS */;
INSERT INTO `question_type` (`type_id`, `type_name`) VALUES (2,'Gap Filling'),(3,'Matching'),(1,'Multiple Choice');
/*!40000 ALTER TABLE `question_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz`
--

DROP TABLE IF EXISTS `quiz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz` (
  `quiz_id` int NOT NULL AUTO_INCREMENT,
  `course_name` varchar(100) DEFAULT NULL,
  `skill_id` int DEFAULT NULL,
  `description` text,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `time_allowed` int DEFAULT '60',
  `created_by` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`quiz_id`),
  KEY `created_by` (`created_by`),
  KEY `skill_id` (`skill_id`),
  CONSTRAINT `quiz_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `user` (`user_id`),
  CONSTRAINT `quiz_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `quiz_skill` (`skill_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz`
--

LOCK TABLES `quiz` WRITE;
/*!40000 ALTER TABLE `quiz` DISABLE KEYS */;
INSERT INTO `quiz` (`quiz_id`, `course_name`, `skill_id`, `description`, `is_active`, `time_allowed`, `created_by`, `created_at`) VALUES (1,'CAE',5,'Exercises from ExamEnglish',1,30,1,'2021-05-30 16:42:55');
/*!40000 ALTER TABLE `quiz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_question`
--

DROP TABLE IF EXISTS `quiz_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_question` (
  `quiz_id` int NOT NULL,
  `question_id` int NOT NULL,
  PRIMARY KEY (`quiz_id`,`question_id`),
  KEY `question_id` (`question_id`),
  CONSTRAINT `quiz_question_ibfk_1` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`quiz_id`),
  CONSTRAINT `quiz_question_ibfk_2` FOREIGN KEY (`question_id`) REFERENCES `question` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_question`
--

LOCK TABLES `quiz_question` WRITE;
/*!40000 ALTER TABLE `quiz_question` DISABLE KEYS */;
INSERT INTO `quiz_question` (`quiz_id`, `question_id`) VALUES (1,1),(1,2),(1, 3),(1, 4),(1, 5),(1, 6),(1, 7),(1, 8),(1, 9),(1, 10),(1, 11),(1, 12),(1, 13),(1, 14),(1, 15),(1, 16),(1, 17),(1, 18),(1, 19),(1, 20),(1, 21),(1, 22),(1, 23),(1, 24),(1, 25),(1, 26),(1, 27),(1, 28),(1, 29),(1, 30),(1, 31),(1, 32),(1, 33),(1, 34),(1, 35),(1, 36),(1, 37),(1, 38),(1, 39),(1, 40),(1, 41),(1, 42),(1, 43),(1, 44),(1, 45),(1, 46),(1, 47),(1, 48),(1, 49),(1, 50);
/*!40000 ALTER TABLE `quiz_question` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_skill`
--

DROP TABLE IF EXISTS `quiz_skill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_skill` (
  `skill_id` int NOT NULL AUTO_INCREMENT,
  `skill_description` varchar(100) NOT NULL,
  PRIMARY KEY (`skill_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_skill`
--

LOCK TABLES `quiz_skill` WRITE;
/*!40000 ALTER TABLE `quiz_skill` DISABLE KEYS */;
INSERT INTO `quiz_skill` (`skill_id`, `skill_description`) VALUES (1,'Listening'),(2,'Reading'),(3,'Writing'),(4,'Speaking'),(5,'Vocabulary'),(6,'Grammar');
/*!40000 ALTER TABLE `quiz_skill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(100) NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` (`role_id`, `role_name`) VALUES (2,'student'),(1,'teacher');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permission`
--

DROP TABLE IF EXISTS `role_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permission` (
  `role_id` int NOT NULL,
  `permission_id` int NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  UNIQUE KEY `permission_id` (`permission_id`,`role_id`),
  KEY `role_id` (`role_id`,`permission_id`),
  CONSTRAINT `role_permission_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `role` (`role_id`),
  CONSTRAINT `role_permission_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `permission` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permission`
--

LOCK TABLES `role_permission` WRITE;
/*!40000 ALTER TABLE `role_permission` DISABLE KEYS */;
INSERT INTO `role_permission` (`role_id`, `permission_id`, `enabled`) VALUES (2,1,0),(1,2,1),(2,2,1),(1,3,1),(2,3,1),(1,4,1),(2,4,1),(1,5,1),(2,5,0),(1,6,1),(2,6,0),(1,7,1),(2,7,1),(1,8,1),(2,8,1),(1,9,1),(2,9,0),(1,10,1),(2,10,1),(1,11,1),(2,11,1);
/*!40000 ALTER TABLE `role_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(100) DEFAULT NULL,
  `password_salt` varchar(100) DEFAULT NULL,
  `gender` char(1) NOT NULL DEFAULT 'M',
  `role_id` int NOT NULL,
  `profile_picture_id` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `password_reset_hash` varchar(100) DEFAULT NULL,
  `password_reset_salt` varchar(100) DEFAULT NULL,
  `password_reset_expiry` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `profile_picture_id` (`profile_picture_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `user_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `role` (`role_id`),
  CONSTRAINT `user_ibfk_2` FOREIGN KEY (`profile_picture_id`) REFERENCES `mime_type` (`mime_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` (`user_id`, `email`, `password_hash`, `password_salt`, `gender`, `role_id`, `profile_picture_id`, `created_at`, `first_name`, `last_name`, `password_reset_hash`, `password_reset_salt`, `password_reset_expiry`) VALUES (1,'manvminh@gmail.com','$2b$10$BIJPCqj.OMRd1I1WV1l66uBTzytTpmwH.J5Qqps5v/xQFCpSxxjFq','$2b$10$BIJPCqj.OMRd1I1WV1l66u','U',1,1,'2021-05-30 16:18:40','Man','Vu',NULL,NULL,NULL);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_answer_question`
--

DROP TABLE IF EXISTS `user_answer_question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_answer_question` (
  `user_id` int NOT NULL,
  `quiz_id` int NOT NULL,
  `attempt_id` int NOT NULL,
  `question_id` int NOT NULL,
  `answer_text` varchar(128) NOT NULL,
  `is_correct` smallint DEFAULT NULL,
  PRIMARY KEY (`user_id`,`quiz_id`,`attempt_id`,`question_id`),
  UNIQUE KEY `user_id` (`user_id`,`quiz_id`,`attempt_id`,`question_id`),
  KEY `attempt_id` (`attempt_id`),
  KEY `question_id` (`question_id`),
  KEY `quiz_id` (`quiz_id`),
  CONSTRAINT `user_answer_question_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `user_answer_question_ibfk_2` FOREIGN KEY (`attempt_id`) REFERENCES `user_attempt` (`attempt_id`),
  CONSTRAINT `user_answer_question_ibfk_3` FOREIGN KEY (`question_id`) REFERENCES `question` (`question_id`),
  CONSTRAINT `user_answer_question_ibfk_4` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`quiz_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_answer_question`
--

LOCK TABLES `user_answer_question` WRITE;
/*!40000 ALTER TABLE `user_answer_question` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_answer_question` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_attempt`
--

DROP TABLE IF EXISTS `user_attempt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_attempt` (
  `user_id` int NOT NULL,
  `quiz_id` int NOT NULL,
  `attempt_id` int NOT NULL,
  `start_time` timestamp NOT NULL,
  `end_time` timestamp NULL DEFAULT NULL,
  `remaining_time` int DEFAULT NULL,
  `grade` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`attempt_id`,`quiz_id`,`user_id`),
  UNIQUE KEY `user_id` (`user_id`,`quiz_id`,`attempt_id`),
  KEY `quiz_id` (`quiz_id`),
  CONSTRAINT `user_attempt_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `user_attempt_ibfk_2` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`quiz_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_attempt`
--

LOCK TABLES `user_attempt` WRITE;
/*!40000 ALTER TABLE `user_attempt` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_attempt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_favorite`
--

DROP TABLE IF EXISTS `user_favorite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_favorite` (
  `user_id` int NOT NULL,
  `quiz_id` int NOT NULL,
  PRIMARY KEY (`user_id`,`quiz_id`),
  UNIQUE KEY `user_id` (`user_id`,`quiz_id`),
  KEY `user_id_2` (`user_id`,`quiz_id`),
  KEY `quiz_id` (`quiz_id`),
  CONSTRAINT `user_favorite_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `user_favorite_ibfk_2` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`quiz_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_favorite`
--

LOCK TABLES `user_favorite` WRITE;
/*!40000 ALTER TABLE `user_favorite` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_favorite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_rating`
--

DROP TABLE IF EXISTS `user_rating`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_rating` (
  `user_id` int NOT NULL,
  `quiz_id` int NOT NULL,
  `rating_given` tinyint NOT NULL,
  PRIMARY KEY (`user_id`,`quiz_id`),
  UNIQUE KEY `user_id` (`user_id`,`quiz_id`),
  KEY `user_id_2` (`user_id`,`quiz_id`),
  KEY `quiz_id` (`quiz_id`),
  CONSTRAINT `user_rating_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `user_rating_ibfk_2` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`quiz_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_rating`
--

LOCK TABLES `user_rating` WRITE;
/*!40000 ALTER TABLE `user_rating` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_rating` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2021-05-30 13:01:51
