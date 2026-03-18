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
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_post`
--

LOCK TABLES `discussion_post` WRITE;
/*!40000 ALTER TABLE `discussion_post` DISABLE KEYS */;
INSERT INTO `discussion_post` (`post_id`, `content`, `thread_id`, `user_id`, `created_at`) VALUES (3,'asdfasdasdf',1,14,'2021-02-22 23:49:26'),(9,'This is my side',2,28,'2021-05-08 00:41:29'),(10,'This is my side',2,28,'2021-05-08 00:42:49'),(13,'Sint commodo ex elit id nulla sit ipsum proident est minim elit voluptate non occaecat.',1,1,'2021-05-13 20:03:42'),(14,'erstertertttttttttttttttttttttttttttttttttt',16,50,'2021-05-22 23:20:59'),(15,'erstertertttttttttttttttttttttttttttttttttt',16,50,'2021-05-22 23:21:03'),(16,'asdffffffffffffffdsafffffffffffffffffffffffffffff',16,50,'2021-05-22 23:22:35'),(17,'asdffffffffffffffdsafffffffffffffffffffffffffffff asdffffffffffffffdsafffffffffffffffffffffffffffff asdffffffffffffffdsafffffffffffffffffffffffffffff',16,50,'2021-05-22 23:25:02'),(18,'asdffffffffffffffdsafffffffffffffffffffffffffffff',16,50,'2021-05-22 23:29:45'),(19,'asdffffffffffffffdsafffffffffffffffffffffffffffff',16,50,'2021-05-22 23:30:25'),(21,'asdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfg',16,50,'2021-05-23 00:47:25'),(22,'asdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfg',16,50,'2021-05-23 00:47:54'),(23,'asdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfg',16,50,'2021-05-23 00:48:00'),(24,'asdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfg',16,50,'2021-05-23 00:48:12'),(25,'asdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfgasdfadsfgdfsgdfg',16,50,'2021-05-23 00:48:15'),(26,'thread.posts.length > 0thread.posts.length > 0thread.posts.length > 0thread.posts.length > 0thread.posts.length > 0',15,50,'2021-05-23 01:00:20'),(27,'hhhhhhhhhhhhhhhhhhhhh\ndfgvbcvb\ncv\nb\ncvbdfgdfgdfg',17,50,'2021-05-29 15:01:56'),(28,'asdfadsfadsfa\nsdf\nadsf\nasd\nfads\nadsf',17,50,'2021-05-29 15:05:41'),(29,'asdfasdf<br>ads\nfads\nf\nadsf\nadsadf\ns',17,50,'2021-05-29 15:07:02'),(30,'adsfadsfasd<br>fasd<br>f<br>adsf<br>as<br>fadsf',17,50,'2021-05-29 15:07:26');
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
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_thread`
--

LOCK TABLES `discussion_thread` WRITE;
/*!40000 ALTER TABLE `discussion_thread` DISABLE KEYS */;
INSERT INTO `discussion_thread` (`thread_id`, `subject`, `content`, `is_deleted`, `user_id`, `quiz_id`, `created_at`) VALUES (1,'Every cloud has a silver lining','One silver lining for me has been starting this site. :)\r\n\r\nI really hope the world can learn from the experience, specifically the importance of health, education, the environment, family and communities.',0,1,1,'2021-02-19 03:59:29'),(2,'Cover Letter writing','Hello!\r\n\r\nI need some help regarding a cover letter that I wrote. I would like to have your opinion about it to make sure it makes sense and there\'s no mistake.\r\n\r\nDear Hiring Manager,\r\n\r\nIt is with much interest that I am applying for the administrative assistant internship (reference number 188888). I was delighted to find that my academic, professional accomplishments and skills meet the necessary requirements.\r\n\r\nAs a previous client relations coordinator for a law firm in the United States, I got the chance to work in a multicultural environment. Thanks to this experience, I developed my customer service skills to be able to satisfy clients’ requests and needs regarding their immigration process. I was also responsible for managing the office calendar to efficiently coordinate the court appearances scheduled every week. During my studies, I previously worked as a resident assistant on campus, developing programs for more than fifty residents and proving support to students. This opportunity has strengthened my communication, teamwork and organizational skills. I truly believe my bachelor’s degree in International Business Administration as well as my skills and knowledge would be an advantage to successfully assist the Biologicals team in London. My data management and advanced Microsoft Office skills will give me the ability to effectively perform the duties related to the internship position as well.\r\n\r\nHaving the privilege of serving as intern with you would give me the chance to bring my focus and dedication to an organization whose mission I believe in. I always find my motivation increased when my work supports a good cause and makes a positive impact. Thus, I would love to be part of an organization which strives for a better world by fostering a more sustainable agriculture. Having responsibilities and helping people are part of the factors that really attracted me to this role. I am willing to expand my knowledge and skills to achieve the company’s objectives. I believe very strongly in personal accountability and integrity and have always made sure to represent my myself in a professional and ethical manner. I strive to ensure that I am always paying close attention to detail and ensuring that my work is nothing short of my best at all times.\r\n\r\nThank you for taking time to consider my application. I welcome the opportunity to discuss this position and my qualifications with you further.\r\n\r\nMarine',0,14,2,'2021-02-19 03:59:29'),(4,'This slackbot answers inquiries','This slackbot answers inquiries',0,14,1,'2021-02-22 19:29:44'),(5,'This slackbot answers inquiries','This slackbot answers inquiries',0,14,1,'2021-02-22 19:39:19'),(6,'This slackbot answers inquiries','This slackbot answers inquiries',0,14,1,'2021-02-22 19:39:44'),(7,'Weblog Child Template 1','Weblog Child Template 1',0,14,1,'2021-02-22 19:46:08'),(8,'This slackbot answers inquiries','This slackbot answers inquiries',0,14,1,'2021-02-22 19:46:53'),(9,'Nulla do laborum magna eu Lorem ex ex et consequat velit do eiusmod et.','Cillum duis id consectetur elit est non nulla ea magna. Laboris ipsum velit eiusmod tempor quis sit proident reprehenderit. Aliquip magna aute fugiat dolor minim reprehenderit esse consectetur. Nisi non ullamco eu magna ut laboris sint. Mollit laborum aute aliqua nulla laborum consectetur sunt quis ea qui laboris. Cillum occaecat laboris aliqua aliquip Lorem qui dolore nulla.',0,14,1,'2021-02-22 19:48:14'),(10,'This is the best..................','dafasdfasdfadsf',0,28,1,'2021-05-07 23:29:04'),(11,'This is the best..................','dafasdfasdfadsf',0,28,1,'2021-05-09 23:08:42'),(12,'createThreadcreateThreadcreateThreadcreateThreadcreateThreadcreateThreadcreateThread','createThreadcreateThreadcreateThreadcreateThreadcreateThreadcreateThreadcreateThread',0,28,3,'2021-05-21 02:56:26'),(13,'CREATETHREADCREATETHREADCREATETHREADCREATETHREADCREATETHREADCREATETHREADCREATETHREAD','CREATETHREADCREATETHREADCREATETHREADCREATETHREADCREATETHREADCREATETHREADCREATETHREAD',0,28,2,'2021-05-21 03:00:10'),(14,'The best in the world is here','The best in the world is here\nThe best in the world is here\nThe best in the world is here\nThe best in the world is here',0,28,1,'2021-05-21 14:34:22'),(15,'The best in the world is here The best in the wor...','The best in the world is here The best in the world is here The best in the wor...',0,28,1,'2021-05-21 14:38:26'),(16,'Weblog Child Template 1','erdteterterteeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee',0,50,3,'2021-05-22 23:20:42'),(17,'Weblog Child Template 1','Weblog Child Template 1Weblog Child Template 1Weblog Child Template 1Weblog Child Template 1',0,50,42,'2021-05-29 14:43:20'),(18,'Weblog Child Template 1','sfhsdklftdgsjkfgsdhjfdshdsf\nsfhsdklftdgsjkfgsdhjfdshdsf\nsfhsdklftdgsjkfgsdhjfdshdsf\nsfhsdklftdgsjkfgsdhjfdshdsf\nsfhsdklftdgsjkfgsdhjfdshdsf',0,50,3,'2021-05-29 15:09:04'),(19,'Weblog Child Template 1','asdfadsfadsfasd<br>asdfadsfadsfasd<br>asdfadsfadsfasd<br>asdfadsfadsfasd',0,50,3,'2021-05-29 15:10:53');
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
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mime_type`
--

LOCK TABLES `mime_type` WRITE;
/*!40000 ALTER TABLE `mime_type` DISABLE KEYS */;
INSERT INTO `mime_type` (`mime_id`, `image_url`, `image_alt`) VALUES (1,'default-profile-picture.png','Default Profile Picture'),(2,'50_1621793618862.png','50\'s profile picture'),(3,'50_1621802394148.png','50\'s profile picture'),(4,'50_1621802521316.png','50\'s profile picture'),(5,'50_1621802736295.png','50\'s profile picture'),(6,'50_1621802916234.png','50\'s profile picture'),(7,'50_1621802972977.png','50\'s profile picture'),(8,'50_1621803008941.png','50\'s profile picture'),(9,'50_1621803040006.png','50\'s profile picture'),(10,'50_1621803103952.png','50\'s profile picture'),(11,'50_1621803145964.png','50\'s profile picture'),(12,'50_1621803181133.png','50\'s profile picture'),(13,'50_1621803232201.png','50\'s profile picture'),(14,'50_1621803264778.png','50\'s profile picture'),(15,'50_1621803274314.png','50\'s profile picture'),(16,'50_1621803303209.png','50\'s profile picture'),(17,'50_1621803319481.png','50\'s profile picture'),(18,'50_1621803700275.png','50\'s profile picture'),(19,'50_1621803761048.png','50\'s profile picture'),(20,'50_1621803844660.png','50\'s profile picture'),(21,'50_1621803908213.png','50\'s profile picture'),(22,'50_1621804046306.png','50\'s profile picture'),(23,'50_1621804189713.png','50\'s profile picture'),(24,'50_1621804215572.png','50\'s profile picture'),(25,'50_1621804249592.png','50\'s profile picture'),(26,'50_1621804471299.png','50\'s profile picture'),(27,'50_1621804499178.png','50\'s profile picture'),(28,'50_1621804520264.png','50\'s profile picture'),(29,'50_1621804603317.png','50\'s profile picture'),(30,'50_1621804702882.png','50\'s profile picture'),(31,'50_1621804785855.png','50\'s profile picture'),(32,'50_1621804937943.png','50\'s profile picture'),(33,'50_1621805011476.png','50\'s profile picture'),(34,'50_1621805021272.png','50\'s profile picture'),(35,'50_1621805069379.png','50\'s profile picture'),(36,'50_1621805257206.png','50\'s profile picture'),(37,'50_1621949618500.png','50\'s profile picture');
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
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question`
--

LOCK TABLES `question` WRITE;
/*!40000 ALTER TABLE `question` DISABLE KEYS */;
INSERT INTO `question` (`question_id`, `type_id`, `instruction_id`, `is_active`, `paragraph_title`, `question`) VALUES (1,1,1,1,NULL,'After the football match the crowds _______ out of the stadium into the nearest bars and cafes.'),(2,1,1,1,NULL,'I\'m sure I was invited to join the committee as the _______ woman.'),(3,2,2,1,'Global English','Global English exists {0} as a political and cultural reality. Many misguided theories attempt to explain why the English language should have succeeded internationally, whilst {1} have not. Is it because there is something inherently logical or beautiful about the structure of English? Does its simple grammar make it easy to learn? Such ideas are misconceived. Latin was once a major international language, {2} having a complicated grammatical structure, and English also presents learners with all manner of real difficulties, {3} least its spelling system. Ease of learning, therefore, has little to do with it. {4} all, children learn to speak their mother tongue in approximately the same period of time, {5} of their language. English has spread not {6} much for linguistic reasons, but rather because it has often found {7} in the right place, at the right time. Since the 1960s, two major developments have contributed to strengthening this global status. Firstly, in a number of countries, English is now used in addition to national or regional languages. As well as this, an electronic revolution has taken place. It is estimated that {8} the region of 80% of worldwide electronic communication is now in English.'),(4,3,3,1,NULL,'My name is Peter. I am a student. I am 19 years old. I am from London. I have 2 brothers and a sister. My father is a doctor. My mother is a teacher.'),(5,1,12,1,NULL,'ertertret'),(6,1,12,1,NULL,'ertertret'),(7,1,17,1,NULL,'werwer'),(8,1,18,1,NULL,'ewrwerwer'),(9,1,19,1,NULL,'werwer'),(10,1,19,1,NULL,'werwer'),(11,1,19,1,NULL,'werwer'),(12,1,19,1,NULL,'werwer'),(13,1,23,1,NULL,'rtewrtewrt'),(14,1,24,0,NULL,'werewr'),(15,1,25,1,NULL,'dfgdfdfg'),(16,1,25,1,NULL,'dfgdfdfg'),(17,1,27,0,NULL,'dsfdsfdsf{1}{2}'),(18,1,27,0,NULL,'dsfdsfdsf{1}{2}'),(19,1,27,0,NULL,'dsfdsfdsf{1}{2}'),(20,2,30,0,NULL,'werwer{1}{2}'),(21,1,27,0,NULL,'dsfdsfdsf{1}{2}'),(22,1,27,0,NULL,'dsfdsfdsf{1}{2}'),(23,2,30,0,NULL,'werwer{1}{2}'),(24,2,30,0,NULL,'werwer{1}{2}'),(25,1,35,1,NULL,'rtret'),(26,3,36,1,NULL,'rdfdfg'),(27,3,37,1,NULL,'ertertfgfg'),(28,3,38,0,NULL,''),(29,3,38,0,NULL,''),(30,3,40,0,NULL,'dsfgdfsg'),(31,3,40,0,NULL,'dsfgdfsg'),(32,3,38,0,NULL,''),(33,3,38,0,NULL,''),(34,3,40,0,NULL,'dsfgdfsg'),(35,3,38,0,NULL,''),(36,3,38,0,NULL,''),(37,3,38,0,NULL,''),(38,3,38,0,NULL,''),(39,3,49,1,NULL,'rtyrty'),(40,3,49,1,NULL,'rtyrty'),(41,3,49,1,NULL,'rtyrty'),(42,3,49,1,NULL,'rtyrty'),(43,3,49,1,NULL,'rtyrty'),(44,3,49,1,NULL,'rtyrty'),(45,3,49,1,NULL,'rtyrty'),(46,3,49,1,NULL,'rtyrty'),(47,1,57,1,NULL,'sdfsdfsdfdsfds'),(48,1,57,1,NULL,'sdfsdfsdfdsfds'),(49,1,59,1,NULL,'gdfgdfgdf'),(50,1,59,1,NULL,'gdfgdfgdf'),(51,1,61,1,NULL,'dsdfsdf'),(52,1,61,1,NULL,'dsdfsdf'),(53,1,61,1,NULL,'dsdfsdf'),(54,1,61,1,NULL,'dsdfsdf'),(55,1,61,1,NULL,'dsdfsdf'),(56,1,61,1,NULL,'dsdfsdf'),(57,1,61,1,NULL,'dsdfsdf'),(58,1,61,1,NULL,'dsdfsdf'),(59,1,61,1,NULL,'dsdfsdf'),(60,1,70,1,NULL,'ertertert'),(61,1,70,1,NULL,'ertertert'),(62,1,72,1,NULL,'adfasdf'),(63,1,72,1,NULL,'adfasdf'),(64,1,72,1,NULL,'adfasdf'),(65,1,75,1,NULL,'dfgdsfgdfsg'),(66,1,75,1,NULL,'dfgdsfgdfsg'),(67,1,77,1,NULL,'dfsgsdfg'),(68,1,78,1,NULL,'fwerwerewr'),(69,1,38,1,NULL,'dsfsdf'),(70,1,80,1,NULL,'dfadf'),(71,1,38,1,NULL,'dfgdfg'),(72,1,75,1,NULL,'dfgdfg'),(73,1,83,1,NULL,'terter'),(74,1,84,1,NULL,'gdfgdf'),(75,1,90,1,NULL,'asdfasdf'),(76,1,91,1,NULL,'dgdfgdfgdfg'),(77,1,92,1,NULL,'ewrewrewr'),(78,1,93,1,NULL,'rdfgdfgdfgdfg'),(79,1,97,1,NULL,'wer'),(80,1,38,1,NULL,'gdfgdfg'),(85,1,111,1,NULL,'Test question'),(90,1,111,1,NULL,'Test question'),(97,3,111,1,NULL,'fsdgdfsg'),(98,3,111,1,NULL,'This is the test'),(99,1,111,1,NULL,'Test question'),(105,1,138,1,NULL,'Test question'),(107,3,111,1,NULL,'ertert'),(108,2,138,1,NULL,'er {1} adsfadsfadsf {2} werwerew'),(109,1,111,1,NULL,'Test question'),(111,1,179,1,NULL,'This is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the testThis is the test'),(112,2,111,1,NULL,'A Throughout history, there have been instances in which people have been unwilling to accept new theories, despite startling evidence.  This was certainly the case when Copernicus published his theory - that the earth was not the centre of the universe.<br>B Until the early 16th century, western thinkers believed the theory put forward by Ptolemy, an Egyptian living in Alexandria in about 150 A.D.  His theory, which was formulated by gathering and organizing the thoughts of the earlier thinkers, proposed that the universe was a closed space bounded by a spherical envelope beyond which there was nothing.  The earth, according to Ptolemy, was a fixed and immobile mass, located at the centre of the universe.  The sun and the stars, revolved around it.<br><br>C The theory appealed to human nature.  Someone making casual observations as they looked into the sky might come to a similar conclusion.  It also fed the human ego.  Humans could believe that they were at the centre of God\'s universe, and the sun and stars were created for their benefit.<br><br>D Ptolemy\'s theory, was of course, incorrect, but at the time nobody contested it.  European astronomers were more inclined to save face.  Instead of proposing new ideas, they attempted to patch up and refine Ptolemy\'s flawed model.  Students were taught using a book called The Sphere which had been written two hundred years previously.  In short, astronomy failed to advance.<br><br>E In 1530, however, Mikolaj Kopernik, more commonly known as Copernicus, made an assertion which shook the world. He proposed that the earth turned on its axis once per day, and travelled around the sun once per year.  Even when he made his discovery, he was reluctant to make it public, knowing how much his shocking revelations would disturb the church.  However, George Rheticus, a German mathematics professor who had become Copernicus\'s student, convinced Copernicus to publish his ideas, even though Copernicus, a perfectionist, was never satisfied that his observations were complete. <br><br>F Copernicus\'s ideas went against all the political and religious beliefs of the time.  Humans, it was believed, were made in God\'s image, and were superior to all creatures.  The natural world had been created for humans to exploit.  Copernicus\'s theories contradicted the ideas of all the powerful churchmen of the time.  Even the famous playwright William Shakespeare feared the new theory, pronouncing that it would destroy social order and bring chaos to the world.  However, Copernicus never had to suffer at the hands of those who disagreed with his theories.  He died just after the work was published in 1543.<br><br>G However, the scientists who followed in Copernicus\'s footsteps bore the brunt of the church\'s anger.  Two other Italian scientists of the time, Galileo and Bruno, agreed wholeheartedly with the Copernican theory.  Bruno even dared to say that space was endless and contained many other suns, each with its own planets.  For this, Bruno was sentenced to death by burning in 1600.  Galileo, famous for his construction of the telescope, was forced to deny his belief in the Copernican theories.  He escaped capital punishment, but was imprisoned for the rest of his life. <br><br>H In time however, Copernicus\'s work became more accepted.  Subsequent scientists and mathematicians such as Brahe, Kepler and Newton took Copernicus\'s work as a starting point and used it to glean further truths about the laws of celestial mechanics.<br><br>I The most important aspect of Copernicus\' work is that it forever changed the place of man in the cosmos.  With Copernicus\' work, man could no longer take that premier position which the theologians had immodestly assigned him. This was the first, but certainly not the last time in which man would have to accept his position as a mere part of the universe, not at the centre of it.{1}'),(114,1,111,1,NULL,'Test question'),(116,1,209,0,NULL,'This \'s my question<br>asdfasd<br>adsfadsf<br>cxv'),(117,1,111,1,NULL,'Test question'),(118,1,111,1,NULL,'Test question'),(121,1,111,1,NULL,'Test question'),(122,2,111,1,NULL,'asdfadsfadsf {1} adsfasdf {2}{3}'),(123,3,111,1,NULL,'This \'s my question<br>asdfasd<br>adsfadsf<br>cxv'),(124,3,111,1,NULL,'My friend\'s laptop has been stolen.<br>Operation<br>Forces'),(125,1,111,1,NULL,'Test question'),(126,1,111,1,NULL,'Test question');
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
INSERT INTO `question_gap_filling` (`question_id`, `sequence_id`, `correct_answer`) VALUES (3,'1','others'),(3,'2','despite'),(3,'3','not'),(3,'4','after'),(3,'5','regardless'),(3,'6','so'),(3,'7','itself'),(3,'8','in'),(20,'1','sdf'),(20,'2','cv'),(23,'1','sdf'),(23,'2','cv'),(24,'1','sdf'),(24,'2','cv'),(108,'1','ewrwer2343434'),(108,'2','sdfsdfe3434'),(112,'1','asdfa'),(122,'1','asdf'),(122,'2','xzcvxcv'),(122,'3','ewrewr');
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
) ENGINE=InnoDB AUTO_INCREMENT=213 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_instruction`
--

LOCK TABLES `question_instruction` WRITE;
/*!40000 ALTER TABLE `question_instruction` DISABLE KEYS */;
INSERT INTO `question_instruction` (`instruction_id`, `instruction`) VALUES (38,''),(12,'4tert'),(90,'adsf'),(77,'asd'),(88,'asdf'),(92,'asdfasdf'),(72,'asf'),(3,'Choose from the list (A-B) for each question'),(1,'Choose the most suitable option to fill in the blank'),(80,'dafa'),(91,'dewrfew'),(59,'dff'),(75,'dfg'),(25,'dfgg'),(86,'dsa'),(57,'dsf'),(40,'dsfg'),(61,'dsfs'),(24,'dsfsdf'),(70,'er'),(35,'ert'),(4,'ertert'),(36,'ewrew'),(97,'ewrewrewr'),(89,'ewrwe'),(17,'ewrwerew'),(19,'fewrewr'),(84,'fg'),(2,'Read the text below and think of the word which best fits each gap'),(83,'reter'),(30,'rewr'),(49,'rtyrty'),(78,'sds'),(208,'This \'s my question'),(202,'This \'s my question<br>asdfasd<br>adsfadsf<br>cxv'),(205,'This \'s my question<br>cxv'),(206,'This \'s my question<br>cxv<br>dsf'),(111,'This is the test'),(138,'This is the test 2'),(179,'This is the testThis is the testThis is the testThis is the testThis is the testThis is '),(209,'This\'s my question'),(37,'tret'),(105,'undefined'),(18,'wer'),(85,'wesdefrwe'),(93,'wrew'),(23,'wrewew'),(27,'wrewrwer');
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
INSERT INTO `question_matching` (`question_id`, `correct_answers`, `shuffle_answers`) VALUES (4,'1.B 2.A',1),(43,'1.B 2.A',1),(44,'1.B 2.A',1),(45,'1.B 2.A',1),(46,'1.B 2.A',1),(97,'1.B 2.A',1),(98,'1.B 2.A',1),(107,'1.B 2.B',1),(123,'1.B 2.A',1),(124,'1.B 2.A',1);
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
INSERT INTO `question_matching_sub` (`subquestion_id`, `question_id`, `text`, `letter`, `column_assigned`) VALUES (1,4,'How many brothers does Peter have?','1',1),(1,46,'rtyrty','1',1),(1,46,'dgh','A',2),(1,97,'cvbcv','1',1),(1,97,'vhgh34','A',2),(1,98,'dfg','1',1),(1,98,'3432','A',2),(1,107,'3erwdfdfdf','1',1),(1,107,'dsaf','A',2),(1,123,'ewrtewtrerw','1',1),(1,123,'s','A',2),(1,124,'test','1',1),(1,124,'match','A',2),(2,4,'What does Peter do?','2',1),(2,46,'rtyrtyrty','2',1),(2,46,'dfgh','B',2),(2,97,'ertertert','2',1),(2,97,'3432','B',2),(2,98,'dfewrwerewr','2',1),(2,98,'66767','B',2),(2,107,'sadfasd','2',1),(2,107,'r343434','B',2),(2,123,'erwt','2',1),(2,123,'ertewrtert','B',2),(2,124,'test 2','2',1),(2,124,'match 2','B',2),(3,4,'He is a student.','A',2),(4,4,'He has 2 brothers','B',2);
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_matching_sub_column`
--

LOCK TABLES `question_matching_sub_column` WRITE;
/*!40000 ALTER TABLE `question_matching_sub_column` DISABLE KEYS */;
INSERT INTO `question_matching_sub_column` (`column_id`, `column_name`) VALUES (1,'Left'),(2,'Right');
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
INSERT INTO `question_multiple_choice` (`question_id`, `is_correct_choice`, `choice_text`, `choice_id`) VALUES (1,1,'poured',1),(1,0,'trickled',2),(1,0,'dripped',3),(1,0,'leaked',4),(2,1,'token',1),(2,0,'representative',2),(2,0,'coupon',3),(2,0,'sample',4),(16,1,'erter',1),(16,0,'fgfgffg',2),(47,1,'fgdsfg',1),(47,0,'sdfg',2),(47,0,'sdfgdfsgd',3),(48,1,'fgdsfg',1),(48,0,'sdfg',2),(48,0,'sdfgdfsgd',3),(49,1,'xcvg',1),(49,0,'cvbcvbcvb',2),(49,0,'dfgfdg',3),(50,1,'xcvg',1),(50,0,'cvbcvbcvb',2),(50,0,'dfgfdg',3),(51,1,'sdf',1),(51,1,'vvbvvb',2),(52,1,'sdf',1),(52,1,'vvbvvb',2),(53,1,'sdf',1),(53,1,'vvbvvb',2),(54,1,'sdf',1),(54,1,'vvbvvb',2),(55,1,'sdf',1),(55,1,'vvbvvb',2),(56,1,'sdf',1),(56,1,'vvbvvb',2),(57,1,'sdf',1),(57,1,'vvbvvb',2),(58,1,'sdf',1),(58,1,'vvbvvb',2),(59,1,'sdf',1),(59,1,'vvbvvb',2),(60,0,'xcvbcxvb',1),(60,1,'cxvb',2),(61,0,'xcvbcxvb',1),(61,1,'cxvb',2),(62,1,'adsfa',1),(62,0,'asdfasdfasdf',2),(63,1,'adsfa',1),(63,0,'asdfasdfasdf',2),(64,1,'adsfa',1),(64,0,'asdfasdfasdf',2),(65,0,'adsfasf',1),(65,1,'adsfadsfasdf',2),(66,0,'adsfasf',1),(66,1,'adsfadsfasdf',2),(67,1,'asdf',1),(67,0,'asdfasdf',2),(68,0,'dfsgdfsg',1),(68,1,'sdfg',2),(69,0,'ewrwe',1),(69,1,'sdf',2),(70,1,'fdgdfg',1),(71,1,'dsf',1),(71,0,'dfgdfg',2),(72,1,'vbvb',1),(72,0,'xvbvxcb',2),(73,1,'fdgdffg',1),(73,0,'cvb',2),(74,1,'',1),(76,1,'ertertertert',1),(76,0,'bvnbvn',2),(77,1,'dfg',1),(77,0,'dfggert',2),(79,0,'asdf',1),(79,1,'ewrewrewr',2),(85,0,'cxvcxv',1),(85,1,'bnbnbn',2),(90,0,'cvb',1),(90,1,'cvbvbvb',2),(99,1,'rtyrtyrtrtyrt',1),(99,0,'ghffgh',2),(105,1,'ewrwerwrw',1),(105,1,'ewqr',2),(109,1,'dfgdfgdf',1),(109,0,'ertert',2),(111,1,'cvxsd',1),(111,0,'ewrewrewrewr',2),(114,1,'dfg',1),(114,0,'dfgdfsgfdsg',2),(116,1,'nv',1),(116,0,'',2),(117,0,'yrtyrty',1),(117,1,'fghfghfgh',2),(118,1,'g',1),(118,0,'ghngh',2),(121,1,'fghgfhfghgf',1),(121,0,'cvbn',2),(125,1,'dwf',1),(125,0,'cxvcxvcxv',2),(126,1,'adsfadsfasdf',1),(126,0,'adsf',2);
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
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz`
--

LOCK TABLES `quiz` WRITE;
/*!40000 ALTER TABLE `quiz` DISABLE KEYS */;
INSERT INTO `quiz` (`quiz_id`, `course_name`, `skill_id`, `description`, `is_active`, `time_allowed`, `created_by`, `created_at`) VALUES (3,'CPE',5,'Hobbies',1,60,1,'2021-02-19 01:16:01'),(42,'CPE',6,'edfewrewr',1,30,50,'2021-05-29 14:04:02'),(48,'Test',4,'Test',1,35,50,'2021-05-29 18:07:29'),(49,'Test',5,'Test',1,30,50,'2021-05-29 18:07:38'),(50,'Test',5,'Test',1,32,50,'2021-05-29 18:07:52'),(72,'CPE',1,'Testrteyertye',1,30,50,'2021-05-29 20:52:59');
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
INSERT INTO `quiz_question` (`quiz_id`, `question_id`) VALUES (3,1),(3,2),(3,3),(3,4),(42,112),(48,114),(72,116),(72,117),(72,118),(72,121),(72,122),(72,123),(50,124),(3,125),(3,126);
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;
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
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` (`user_id`, `email`, `password_hash`, `password_salt`, `gender`, `role_id`, `profile_picture_id`, `created_at`, `first_name`, `last_name`, `password_reset_hash`, `password_reset_salt`, `password_reset_expiry`) VALUES (1,'manvminh@gmail.com','$2b$10$AEa/hP/0dXTP92lufXwDqOYXD8CKbIs5kPtrj18NDJLr0MmJxNKSq','$2b$10$AEa/hP/0dXTP92lufXwDqO','M',1,1,'2021-01-29 18:52:11','Mantrv','Vubnb','$2b$10$MjreShWjsP0CSM1DGQiE1.WfbNA10TEfouL0LwFHKt8JEpStpgDUa','$2b$10$MjreShWjsP0CSM1DGQiE1.','2021-05-30 14:52:52'),(2,'manvminh1@gmail.com','$2b$10$AEa/hP/0dXTP92lufXwDqOYXD8CKbIs5kPtrj18NDJLr0MmJxNKSq','$2b$10$AEa/hP/0dXTP92lufXwDqO','M',1,1,'2021-01-29 23:35:47',NULL,NULL,NULL,NULL,NULL),(3,'manvminh2@gmail.com','$2b$10$AEa/hP/0dXTP92lufXwDqOYXD8CKbIs5kPtrj18NDJLr0MmJxNKSq','$2b$10$AEa/hP/0dXTP92lufXwDqO','M',1,1,'2021-01-29 23:37:40',NULL,NULL,NULL,NULL,NULL),(5,'manvminh4@gmail.com','$2b$10$AEa/hP/0dXTP92lufXwDqOYXD8CKbIs5kPtrj18NDJLr0MmJxNKSq','$2b$10$AEa/hP/0dXTP92lufXwDqO','M',1,1,'2021-01-29 23:41:26',NULL,NULL,NULL,NULL,NULL),(6,'manvminh6@gmail.com','$2b$10$AEa/hP/0dXTP92lufXwDqOYXD8CKbIs5kPtrj18NDJLr0MmJxNKSq','$2b$10$AEa/hP/0dXTP92lufXwDqO','F',2,1,'2021-01-29 23:58:01',NULL,NULL,NULL,NULL,NULL),(8,'manvminh8@gmail.com','$2b$10$AEa/hP/0dXTP92lufXwDqOYXD8CKbIs5kPtrj18NDJLr0MmJxNKSq','$2b$10$AEa/hP/0dXTP92lufXwDqO','F',2,1,'2021-01-30 00:01:14',NULL,NULL,NULL,NULL,NULL),(9,'manvminh8d@gmail.co','$2b$10$AEa/hP/0dXTP92lufXwDqOYXD8CKbIs5kPtrj18NDJLr0MmJxNKSq','$2b$10$AEa/hP/0dXTP92lufXwDqO','F',2,1,'2021-01-30 00:02:09',NULL,NULL,NULL,NULL,NULL),(11,'manvminh8d@gmail.cor4rt','$2b$10$AEa/hP/0dXTP92lufXwDqOYXD8CKbIs5kPtrj18NDJLr0MmJxNKSq','$2b$10$AEa/hP/0dXTP92lufXwDqO','F',2,1,'2021-01-30 00:45:03',NULL,NULL,NULL,NULL,NULL),(12,'abc@gmail.com','$2b$10$AEa/hP/0dXTP92lufXwDqOYXD8CKbIs5kPtrj18NDJLr0MmJxNKSq','$2b$10$AEa/hP/0dXTP92lufXwDqO','F',2,1,'2021-01-30 01:10:18',NULL,NULL,NULL,NULL,NULL),(14,'ab2c@gmail.com','$2b$10$AEa/hP/0dXTP92lufXwDqOYXD8CKbIs5kPtrj18NDJLr0MmJxNKSq','$2b$10$AEa/hP/0dXTP92lufXwDqO','F',1,1,'2021-01-30 01:21:02','Man','Vu',NULL,NULL,NULL),(20,'ab2c@gmail.comdfdf','$2b$10$/UP1v5JujqqIdHDxpic3YObmR7n0HL4kQm0wWqJug3w2QKs3ap6Z6','$2b$10$/UP1v5JujqqIdHDxpic3YO','F',2,1,'2021-01-30 02:33:31',NULL,NULL,NULL,NULL,NULL),(27,'ab2c3@gmail.com','$2b$10$IpbePYPTbpvx2lWWsMuirOm9lGuLJu5FEyxqr.TMaF9nvmxSfj80u','$2b$10$IpbePYPTbpvx2lWWsMuirO','U',2,1,'2021-02-18 23:52:11',NULL,NULL,NULL,NULL,NULL),(28,'test@gmail.com','$2b$10$FHvqwrrdmdkdr7XT8u6PgeHilJ531QaIayl.03o7htC3moWsRlLHS','$2b$10$FHvqwrrdmdkdr7XT8u6Pge','U',1,1,'2021-05-07 23:01:16','Magnus','Carlsen',NULL,NULL,NULL),(38,'test3@gmail.com','$2b$10$5ym06uoORYDB8Ng6KnpsG.kR9Nm0lfrelnVivjmelCgiEWiexwQHG','$2b$10$5ym06uoORYDB8Ng6KnpsG.','M',2,1,'2021-05-13 18:18:44',NULL,NULL,NULL,NULL,NULL),(41,'test4@gmail.com','$2b$10$yerv3HMEayy3ZXez0K9CCezBsbnEnttcJtdPZg7Rz4n2AS44tJABy','$2b$10$yerv3HMEayy3ZXez0K9CCe','M',2,1,'2021-05-13 18:30:40',NULL,NULL,NULL,NULL,NULL),(43,'test5@gmail.com','$2b$10$MLMUxQIgNaMOPUV.I/dJHOxfQDsQBRNWkYhcdXs0Eo8AoaPBpQiLS','$2b$10$MLMUxQIgNaMOPUV.I/dJHO','M',2,1,'2021-05-13 18:31:40',NULL,NULL,NULL,NULL,NULL),(50,'test10@gmail.com','$2b$10$/y0FWfiwLz26kOzJB757l.nZsRtnSR/LX4jw.CU40ZfcS0Ty1MNhi','$2b$10$/y0FWfiwLz26kOzJB757l.','M',1,37,'2021-05-17 20:13:54','Minh','Vu','$2b$10$YkIz5c3NRUqRxDMVi5I0ve','$2b$10$YkIz5c3NRUqRxDMVi5I0vejw1e/vQauBRyY94gmFw0eiMk0LF.LLG','2021-05-30 13:52:44'),(56,'test10@gmail.comg','$2b$10$r7xM4WphNF8XOGSsi033Qe2PTuMuf4i7lAhN4Q34vfNjKjQ.7r896','$2b$10$r7xM4WphNF8XOGSsi033Qe','U',2,1,'2021-05-21 23:16:01',NULL,NULL,NULL,NULL,NULL),(58,'test10@gmail.comgg','$2b$10$0P/eQT/KWr3q8GHh97TVx.LX35y9Nx4ut86A/f/jV6nOBnixHr2R2','$2b$10$0P/eQT/KWr3q8GHh97TVx.','U',2,1,'2021-05-21 23:16:08',NULL,NULL,NULL,NULL,NULL),(66,'test150@gmail.com','$2b$10$mfHl0kAt3Gq1LPw2Pg5Mu.h6C2Qq9gWZfCVrwxGWfmBVZ56pRjk82','$2b$10$mfHl0kAt3Gq1LPw2Pg5Mu.','U',2,1,'2021-05-21 23:43:50','Man','Vu',NULL,NULL,NULL),(67,'test1505@gmail.com','$2b$10$cUDCts8T6TNuNzwZhV2/KueFWagg.pPQhrZmVrGltnxOaGvc/BGGS','$2b$10$cUDCts8T6TNuNzwZhV2/Ku','U',2,1,'2021-05-22 00:12:35','Man','Vu',NULL,NULL,NULL),(68,'test1520@gmail.com','$2b$10$b/vDtuXTffTN/sfX4Jg93ejOdozYroOys65XC76jXlaMe2gekpb4y','$2b$10$b/vDtuXTffTN/sfX4Jg93e','U',2,1,'2021-05-22 00:13:33','Man','Vu',NULL,NULL,NULL),(69,'test10999@gmail.com','$2b$10$i6FxiVNVdtLVB/qy2f2NZOnfMzbNXXPI1sBHoCIOHulXIYd7D6XBW','$2b$10$i6FxiVNVdtLVB/qy2f2NZO','U',2,1,'2021-05-22 00:19:32','Crystal','Rhodes',NULL,NULL,NULL),(70,'test170@gmail.com','$2b$10$hv3S/R383pWSSMNyagZUceGRwKoeUx7FZzHi0xgVPUXl89R7wBejW','$2b$10$hv3S/R383pWSSMNyagZUce','U',2,1,'2021-05-22 00:20:08','Crystal','Rhodes',NULL,NULL,NULL),(71,'dfsdfsdf@gmail.com','$2b$10$c54fzYaSFdjLYlEGHZrsOekB8BS/BKBFTTn5XJBTMuU2UsNjzLoSq','$2b$10$c54fzYaSFdjLYlEGHZrsOe','U',2,1,'2021-05-22 02:16:54','Crystal','Rhodes',NULL,NULL,NULL),(72,'asdfasdf@gmail.com','$2b$10$l9DirzHp4Gd53I0d95l7puv3e336ienDzEsR7JT98E452Bubz2hkG','$2b$10$l9DirzHp4Gd53I0d95l7pu','U',2,1,'2021-05-22 02:18:52','Crystal','Rhodes',NULL,NULL,NULL),(73,'asdfasdffcv@gmail.com','$2b$10$slVuXCemsaBFQOKXRyhq/eFJJ4hIUx/3ymfTu43cAARuDA8G9Klx6','$2b$10$slVuXCemsaBFQOKXRyhq/e','U',2,1,'2021-05-22 02:19:28','Minh','Vu',NULL,NULL,NULL);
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
INSERT INTO `user_answer_question` (`user_id`, `quiz_id`, `attempt_id`, `question_id`, `answer_text`, `is_correct`) VALUES (1,3,1,1,'3',2),(1,3,1,2,'1',1),(1,3,1,3,'1.dsfdsfds,2.sdfd,3.sdf,4.dfgdfgdfg,5.cvbfg,6.vbcvb,7.fgfg,8.?',2),(1,3,1,4,'1.B 2.A',1),(1,3,2,1,'1',1),(1,3,2,2,'1',1),(1,3,2,3,'',4),(1,3,2,4,'',4),(1,3,3,1,'1',1),(1,3,3,2,'1',1),(1,3,3,3,'1.other,2.other,3.wwerew,4.other,5.ewrwer,6.so,7.other,8.ewrwer',3),(1,3,3,4,'1.B 2.A',1),(1,3,4,1,'',4),(1,3,4,2,'',4),(1,3,4,3,'',4),(1,3,4,4,'',4),(1,3,4,125,'',4),(1,3,4,126,'',4),(1,42,1,112,'',4),(1,42,2,112,'',4),(1,48,1,114,'',4),(1,50,1,124,'',4),(1,72,1,117,'',4),(1,72,1,118,'',4),(1,72,1,121,'',4),(1,72,1,122,'',4),(1,72,1,123,'',4),(14,3,1,1,'3',2),(14,3,1,2,'1',1),(14,3,1,3,'1.others,2.despite,3.not,4.after,5.?,6.so,7.itself,8.in',3),(14,3,1,4,'1.B 2.A',1),(28,3,1,1,'2',3),(28,3,1,2,'1',1),(28,3,1,3,'1.sdf,2.sdf,3.sdf,4.dfg,5.ghgh,6.erter,7.ert,8.fgdfg',2),(28,3,1,4,'1.B 2.A',1),(28,3,2,1,'3',3),(28,3,2,2,'2',3),(28,3,2,3,'1.others,2.despite,3.not,4.after,5.regardless,6.so,7.itself,8.in',1),(28,3,2,4,'1.B 2.A',1),(28,3,3,1,'2',3),(28,3,3,2,'4',3),(28,3,3,3,'1.others,2.despite,3.so,4.so,5.so,6.so,7.so,8.so',2),(28,3,3,4,'1.B 2.A',1),(28,3,4,1,'3',3),(28,3,4,2,'4',3),(28,3,4,3,'1.so,2.so,3.so,4.so,5.so,6.so,7.so,8.so',2),(28,3,4,4,'1.B 2.A',1),(28,3,5,1,'2',3),(28,3,5,2,'4',3),(28,3,5,3,'1.so,2.so,3.so,4.so,5.so,6.so,7.so,8.so',2),(28,3,5,4,'1.B 2.A',1),(28,3,6,1,'',4),(28,3,6,2,'',4),(28,3,6,3,'',4),(28,3,6,4,'',4),(50,3,1,1,'1',1),(50,3,1,2,'4',3),(50,3,1,3,'1.others,2.others,3.others,4.others,5.others,6.others,7.others,8.others',2),(50,3,1,4,'1.A 2.B',2),(50,3,2,1,'1',1),(50,3,2,2,'1',1),(50,3,2,3,'1.others,2.so,3.so,4.so,5.so,6.so,7.so,8.so',2),(50,3,2,4,'1.B 2.A',1),(50,3,3,1,'2',3),(50,3,3,2,'2',3),(50,3,3,3,'1.others,2.sdf,3.other,4.ewrwer,5.others,6.other,7.ewrwer,8.sdf',2),(50,3,3,4,'1.B 2.A',1),(50,3,4,1,'',4),(50,3,4,2,'',4),(50,3,4,3,'1.eewr,2.?,3.?,4.?,5.?,6.?,7.?,8.?',2),(50,3,4,4,'1.B 2.B',3),(50,3,5,1,'',4),(50,3,5,2,'',4),(50,3,5,3,'',4),(50,3,5,4,'',4),(50,3,6,1,'1',1),(50,3,6,2,'3',2),(50,3,6,3,'',4),(50,3,6,4,'1.B 2.A',1),(50,3,7,1,'3',2),(50,3,7,2,'2',2),(50,3,7,3,'',4),(50,3,7,4,'',4),(50,3,8,1,'2',2),(50,3,8,2,'1',1),(50,3,8,3,'1.?,2.sdf,3.?,4.sdf,5.?,6.?,7.?,8.?',2),(50,3,8,4,'1.A 2.?',2),(50,3,9,1,'',4),(50,3,9,2,'',4),(50,3,9,3,'',4),(50,3,9,4,'',4),(50,3,10,1,'',4),(50,3,10,2,'',4),(50,3,10,3,'',4),(50,3,10,4,'',4),(50,3,11,1,'',4),(50,3,11,2,'',4),(50,3,11,3,'',4),(50,3,11,4,'',4),(50,3,12,1,'',4),(50,3,12,2,'',4),(50,3,12,3,'',4),(50,3,12,4,'',4),(50,3,13,1,'',4),(50,3,13,2,'',4),(50,3,13,3,'',4),(50,3,13,4,'',4),(50,3,14,1,'',4),(50,3,14,2,'',4),(50,3,14,3,'',4),(50,3,14,4,'',4),(50,3,15,1,'',4),(50,3,15,2,'',4),(50,3,15,3,'',4),(50,3,15,4,'',4),(50,3,16,1,'',4),(50,3,16,2,'',4),(50,3,16,3,'',4),(50,3,16,4,'',4),(50,3,17,1,'',4),(50,3,17,2,'',4),(50,3,17,3,'',4),(50,3,17,4,'',4),(50,3,18,1,'',4),(50,3,18,2,'',4),(50,3,18,3,'',4),(50,3,18,4,'',4),(50,3,19,1,'2',2),(50,3,19,2,'2',2),(50,3,19,3,'1.wwerew,2.?,3.?,4.?,5.?,6.?,7.?,8.?',2),(50,3,19,4,'1.B 2.?',3),(50,3,20,1,'2',2),(50,3,20,2,'3',2),(50,3,20,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,20,4,'',4),(50,3,21,1,'',4),(50,3,21,2,'',4),(50,3,21,3,'1.adsfsda,2.cxvcxv,3.?,4.?,5.?,6.?,7.?,8.?',2),(50,3,21,4,'1.B 2.?',3),(50,3,22,1,'3,4',2),(50,3,22,2,'3,4,1',3),(50,3,22,3,'',4),(50,3,22,4,'',4),(50,3,23,1,'',4),(50,3,23,2,'',4),(50,3,23,3,'',4),(50,3,23,4,'',4),(50,3,24,1,'',4),(50,3,24,2,'',4),(50,3,24,3,'',4),(50,3,24,4,'',4),(50,3,25,1,'',4),(50,3,25,2,'',4),(50,3,25,3,'',4),(50,3,25,4,'',4),(50,3,26,1,'',4),(50,3,26,2,'',4),(50,3,26,3,'',4),(50,3,26,4,'',4),(50,3,27,1,'',4),(50,3,27,2,'',4),(50,3,27,3,'',4),(50,3,27,4,'',4),(50,3,28,1,'',4),(50,3,28,2,'',4),(50,3,28,3,'',4),(50,3,28,4,'',4),(50,3,29,1,'',4),(50,3,29,2,'',4),(50,3,29,3,'',4),(50,3,29,4,'',4),(50,3,30,1,'',4),(50,3,30,2,'',4),(50,3,30,3,'',4),(50,3,30,4,'',4),(50,3,31,1,'',4),(50,3,31,2,'',4),(50,3,31,3,'',4),(50,3,31,4,'',4),(50,3,32,1,'',4),(50,3,32,2,'',4),(50,3,32,3,'',4),(50,3,32,4,'',4),(50,3,33,1,'',4),(50,3,33,2,'',4),(50,3,33,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,33,4,'',4),(50,3,34,1,'',4),(50,3,34,2,'',4),(50,3,34,3,'',4),(50,3,34,4,'',4),(50,3,35,1,'',4),(50,3,35,2,'',4),(50,3,35,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,35,4,'',4),(50,3,36,1,'',4),(50,3,36,2,'',4),(50,3,36,3,'',4),(50,3,36,4,'',4),(50,3,37,1,'',4),(50,3,37,2,'',4),(50,3,37,3,'',4),(50,3,37,4,'',4),(50,3,38,1,'',4),(50,3,38,2,'',4),(50,3,38,3,'',4),(50,3,38,4,'',4),(50,3,39,1,'',4),(50,3,39,2,'',4),(50,3,39,3,'',4),(50,3,39,4,'',4),(50,3,40,1,'',4),(50,3,40,2,'',4),(50,3,40,3,'',4),(50,3,40,4,'',4),(50,3,41,1,'',4),(50,3,41,2,'',4),(50,3,41,3,'',4),(50,3,41,4,'',4),(50,3,42,1,'',4),(50,3,42,2,'',4),(50,3,42,3,'',4),(50,3,42,4,'',4),(50,3,43,1,'',4),(50,3,43,2,'',4),(50,3,43,3,'',4),(50,3,43,4,'',4),(50,3,44,1,'',4),(50,3,44,2,'',4),(50,3,44,3,'',4),(50,3,44,4,'',4),(50,3,45,1,'',4),(50,3,45,2,'',4),(50,3,45,3,'',4),(50,3,45,4,'',4),(50,3,46,1,'',4),(50,3,46,2,'',4),(50,3,46,3,'',4),(50,3,46,4,'',4),(50,3,47,1,'',4),(50,3,47,2,'',4),(50,3,47,3,'',4),(50,3,47,4,'',4),(50,3,48,1,'',4),(50,3,48,2,'',4),(50,3,48,3,'',4),(50,3,48,4,'',4),(50,3,49,1,'',4),(50,3,49,2,'',4),(50,3,49,3,'',4),(50,3,49,4,'',4),(50,3,50,1,'',4),(50,3,50,2,'',4),(50,3,50,3,'',4),(50,3,50,4,'',4),(50,3,51,1,'',4),(50,3,51,2,'',4),(50,3,51,3,'',4),(50,3,51,4,'',4),(50,3,52,1,'',4),(50,3,52,2,'',4),(50,3,52,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,52,4,'',4),(50,3,53,1,'',4),(50,3,53,2,'',4),(50,3,53,3,'',4),(50,3,53,4,'',4),(50,3,54,1,'',4),(50,3,54,2,'',4),(50,3,54,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,54,4,'',4),(50,3,55,1,'',4),(50,3,55,2,'',4),(50,3,55,3,'',4),(50,3,55,4,'',4),(50,3,56,1,'',4),(50,3,56,2,'',4),(50,3,56,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,56,4,'',4),(50,3,57,1,'',4),(50,3,57,2,'',4),(50,3,57,3,'',4),(50,3,57,4,'',4),(50,3,58,1,'',4),(50,3,58,2,'',4),(50,3,58,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,58,4,'',4),(50,3,59,1,'',4),(50,3,59,2,'',4),(50,3,59,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,59,4,'',4),(50,3,60,1,'',4),(50,3,60,2,'',4),(50,3,60,3,'',4),(50,3,60,4,'',4),(50,3,61,1,'',4),(50,3,61,2,'',4),(50,3,61,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,61,4,'',4),(50,3,62,1,'',4),(50,3,62,2,'',4),(50,3,62,3,'',4),(50,3,62,4,'1.A 2.B',2),(50,3,63,1,'',4),(50,3,63,2,'',4),(50,3,63,3,'',4),(50,3,63,4,'',4),(50,3,64,1,'',4),(50,3,64,2,'',4),(50,3,64,3,'',4),(50,3,64,4,'1.B 2.?',3),(50,3,65,1,'',4),(50,3,65,2,'',4),(50,3,65,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,65,4,'',4),(50,3,66,1,'',4),(50,3,66,2,'',4),(50,3,66,3,'',4),(50,3,66,4,'',4),(50,3,67,1,'',4),(50,3,67,2,'',4),(50,3,67,3,'',4),(50,3,67,4,'1.B 2.?',3),(50,3,68,1,'',4),(50,3,68,2,'',4),(50,3,68,3,'',4),(50,3,68,4,'',4),(50,3,69,1,'',4),(50,3,69,2,'',4),(50,3,69,3,'',4),(50,3,69,4,'1.B 2.?',3),(50,3,70,1,'',4),(50,3,70,2,'',4),(50,3,70,3,'',4),(50,3,70,4,'',4),(50,3,71,1,'',4),(50,3,71,2,'',4),(50,3,71,3,'',4),(50,3,71,4,'1.A 2.?',2),(50,3,72,1,'',4),(50,3,72,2,'',4),(50,3,72,3,'',4),(50,3,72,4,'',4),(50,3,73,1,'',4),(50,3,73,2,'',4),(50,3,73,3,'',4),(50,3,73,4,'',4),(50,3,74,1,'',4),(50,3,74,2,'',4),(50,3,74,3,'',4),(50,3,74,4,'',4),(50,3,75,1,'',4),(50,3,75,2,'',4),(50,3,75,3,'',4),(50,3,75,4,'',4),(50,3,76,1,'',4),(50,3,76,2,'',4),(50,3,76,3,'',4),(50,3,76,4,'',4),(50,3,77,1,'',4),(50,3,77,2,'',4),(50,3,77,3,'',4),(50,3,77,4,'1.B 2.?',3),(50,3,78,1,'',4),(50,3,78,2,'',4),(50,3,78,3,'',4),(50,3,78,4,'1.B 2.?',3),(50,3,79,1,'2',2),(50,3,79,2,'',4),(50,3,79,3,'',4),(50,3,79,4,'',4),(50,3,80,1,'',4),(50,3,80,2,'',4),(50,3,80,3,'',4),(50,3,80,4,'',4),(50,3,81,1,'',4),(50,3,81,2,'',4),(50,3,81,3,'',4),(50,3,81,4,'',4),(50,3,82,1,'',4),(50,3,82,2,'',4),(50,3,82,3,'',4),(50,3,82,4,'',4),(50,3,83,1,'',4),(50,3,83,2,'',4),(50,3,83,3,'',4),(50,3,83,4,'',4),(50,3,84,1,'',4),(50,3,84,2,'',4),(50,3,84,3,'',4),(50,3,84,4,'',4),(50,3,85,1,'',4),(50,3,85,2,'',4),(50,3,85,3,'',4),(50,3,85,4,'',4),(50,3,86,1,'',4),(50,3,86,2,'',4),(50,3,86,3,'',4),(50,3,86,4,'',4),(50,3,87,1,'2',2),(50,3,87,2,'',4),(50,3,87,3,'',4),(50,3,87,4,'',4),(50,3,88,1,'',4),(50,3,88,2,'',4),(50,3,88,3,'',4),(50,3,88,4,'',4),(50,3,89,1,'',4),(50,3,89,2,'',4),(50,3,89,3,'',4),(50,3,89,4,'',4),(50,3,90,1,'',4),(50,3,90,2,'',4),(50,3,90,3,'',4),(50,3,90,4,'',4),(50,3,91,1,'',4),(50,3,91,2,'',4),(50,3,91,3,'',4),(50,3,91,4,'',4),(50,3,92,1,'',4),(50,3,92,2,'',4),(50,3,92,3,'',4),(50,3,92,4,'',4),(50,3,93,1,'',4),(50,3,93,2,'',4),(50,3,93,3,'',4),(50,3,93,4,'',4),(50,3,94,1,'',4),(50,3,94,2,'',4),(50,3,94,3,'',4),(50,3,94,4,'',4),(50,3,95,1,'3',2),(50,3,95,2,'',4),(50,3,95,3,'',4),(50,3,95,4,'',4),(50,3,96,1,'2',2),(50,3,96,2,'',4),(50,3,96,3,'',4),(50,3,96,4,'',4),(50,3,97,1,'2',2),(50,3,97,2,'',4),(50,3,97,3,'',4),(50,3,97,4,'',4),(50,3,98,1,'',4),(50,3,98,2,'',4),(50,3,98,3,'',4),(50,3,98,4,'',4),(50,3,99,1,'',4),(50,3,99,2,'',4),(50,3,99,3,'',4),(50,3,99,4,'',4),(50,3,100,1,'2',2),(50,3,100,2,'',4),(50,3,100,3,'',4),(50,3,100,4,'',4),(50,3,101,1,'',4),(50,3,101,2,'',4),(50,3,101,3,'',4),(50,3,101,4,'',4),(50,3,102,1,'3',2),(50,3,102,2,'',4),(50,3,102,3,'',4),(50,3,102,4,'',4),(50,3,103,1,'4',2),(50,3,103,2,'',4),(50,3,103,3,'',4),(50,3,103,4,'',4),(50,3,104,1,'4',2),(50,3,104,2,'2',2),(50,3,104,3,'',4),(50,3,104,4,'',4),(50,3,105,1,'',4),(50,3,105,2,'',4),(50,3,105,3,'',4),(50,3,105,4,'',4),(50,3,106,1,'3',2),(50,3,106,2,'2',2),(50,3,106,3,'',4),(50,3,106,4,'',4),(50,3,107,1,'4',2),(50,3,107,2,'1',1),(50,3,107,3,'',4),(50,3,107,4,'',4),(50,3,108,1,'2',2),(50,3,108,2,'',4),(50,3,108,3,'',4),(50,3,108,4,'',4),(50,3,109,1,'4',2),(50,3,109,2,'',4),(50,3,109,3,'',4),(50,3,109,4,'',4),(50,3,110,1,'3',2),(50,3,110,2,'',4),(50,3,110,3,'',4),(50,3,110,4,'',4),(50,3,111,1,'1',1),(50,3,111,2,'',4),(50,3,111,3,'',4),(50,3,111,4,'',4),(50,3,112,1,'1',1),(50,3,112,2,'',4),(50,3,112,3,'',4),(50,3,112,4,'',4),(50,3,113,1,'3',2),(50,3,113,2,'',4),(50,3,113,3,'',4),(50,3,113,4,'',4),(50,3,114,1,'4',2),(50,3,114,2,'',4),(50,3,114,3,'',4),(50,3,114,4,'',4),(50,3,115,1,'1',1),(50,3,115,2,'',4),(50,3,115,3,'',4),(50,3,115,4,'',4),(50,3,116,1,'1',1),(50,3,116,2,'',4),(50,3,116,3,'',4),(50,3,116,4,'',4),(50,3,117,1,'1',1),(50,3,117,2,'',4),(50,3,117,3,'',4),(50,3,117,4,'',4),(50,3,118,1,'3',2),(50,3,118,2,'',4),(50,3,118,3,'',4),(50,3,118,4,'',4),(50,3,119,1,'',4),(50,3,119,2,'',4),(50,3,119,3,'',4),(50,3,119,4,'',4),(50,3,120,1,'',4),(50,3,120,2,'',4),(50,3,120,3,'',4),(50,3,120,4,'',4),(50,3,121,1,'',4),(50,3,121,2,'',4),(50,3,121,3,'',4),(50,3,121,4,'',4),(50,3,122,1,'',4),(50,3,122,2,'',4),(50,3,122,3,'',4),(50,3,122,4,'',4),(50,3,123,1,'',4),(50,3,123,2,'',4),(50,3,123,3,'',4),(50,3,123,4,'',4),(50,3,124,1,'',4),(50,3,124,2,'',4),(50,3,124,3,'',4),(50,3,124,4,'',4),(50,3,125,1,'',4),(50,3,125,2,'',4),(50,3,125,3,'',4),(50,3,125,4,'',4),(50,3,126,1,'',4),(50,3,126,2,'',4),(50,3,126,3,'',4),(50,3,126,4,'',4),(50,3,127,1,'',4),(50,3,127,2,'',4),(50,3,127,3,'',4),(50,3,127,4,'',4),(50,3,128,1,'',4),(50,3,128,2,'',4),(50,3,128,3,'',4),(50,3,128,4,'',4),(50,3,129,1,'',4),(50,3,129,2,'',4),(50,3,129,3,'',4),(50,3,129,4,'',4),(50,3,130,1,'',4),(50,3,130,2,'',4),(50,3,130,3,'',4),(50,3,130,4,'',4),(50,3,131,1,'1',1),(50,3,131,2,'',4),(50,3,131,3,'',4),(50,3,131,4,'',4),(50,3,132,1,'1',1),(50,3,132,2,'1',1),(50,3,132,3,'',4),(50,3,132,4,'',4),(50,3,133,1,'',4),(50,3,133,2,'',4),(50,3,133,3,'',4),(50,3,133,4,'',4),(50,3,134,1,'',4),(50,3,134,2,'',4),(50,3,134,3,'',4),(50,3,134,4,'',4),(50,3,135,1,'',4),(50,3,135,2,'',4),(50,3,135,3,'',4),(50,3,135,4,'',4),(50,3,136,1,'1',1),(50,3,136,2,'',4),(50,3,136,3,'',4),(50,3,136,4,'',4),(50,3,137,1,'',4),(50,3,137,2,'',4),(50,3,137,3,'',4),(50,3,137,4,'',4),(50,3,138,1,'',4),(50,3,138,2,'',4),(50,3,138,3,'',4),(50,3,138,4,'',4),(50,3,139,1,'1',1),(50,3,139,2,'',4),(50,3,139,3,'',4),(50,3,139,4,'',4),(50,3,140,1,'1',1),(50,3,140,2,'',4),(50,3,140,3,'',4),(50,3,140,4,'',4),(50,3,141,1,'1',1),(50,3,141,2,'',4),(50,3,141,3,'',4),(50,3,141,4,'',4),(50,3,142,1,'1',1),(50,3,142,2,'1',1),(50,3,142,3,'',4),(50,3,142,4,'',4),(50,3,143,1,'2,3',2),(50,3,143,2,'',4),(50,3,143,3,'',4),(50,3,143,4,'',4),(50,3,144,1,'1,2,3,4',3),(50,3,144,2,'',4),(50,3,144,3,'',4),(50,3,144,4,'',4),(50,3,145,1,'1,2,3,4',3),(50,3,145,2,'',4),(50,3,145,3,'',4),(50,3,145,4,'',4),(50,3,146,1,'1,2,3,4',3),(50,3,146,2,'',4),(50,3,146,3,'',4),(50,3,146,4,'',4),(50,3,147,1,'',4),(50,3,147,2,'',4),(50,3,147,3,'',4),(50,3,147,4,'',4),(50,3,148,1,'2,1,3,4',3),(50,3,148,2,'',4),(50,3,148,3,'',4),(50,3,148,4,'',4),(50,3,149,1,'',4),(50,3,149,2,'2,1,3,4',3),(50,3,149,3,'',4),(50,3,149,4,'',4),(50,3,150,1,'',4),(50,3,150,2,'',4),(50,3,150,3,'',4),(50,3,150,4,'',4),(50,3,151,1,'1',1),(50,3,151,2,'',4),(50,3,151,3,'',4),(50,3,151,4,'',4),(50,3,152,1,'',4),(50,3,152,2,'1',1),(50,3,152,3,'',4),(50,3,152,4,'',4),(50,3,153,1,'',4),(50,3,153,2,'',4),(50,3,153,3,'',4),(50,3,153,4,'',4),(50,3,154,1,'1',1),(50,3,154,2,'',4),(50,3,154,3,'',4),(50,3,154,4,'',4),(50,3,155,1,'1,2,3,4',3),(50,3,155,2,'1',1),(50,3,155,3,'',4),(50,3,155,4,'',4),(50,3,156,1,'',4),(50,3,156,2,'1,2,4,3',3),(50,3,156,3,'',4),(50,3,156,4,'',4),(50,3,157,1,'1',1),(50,3,157,2,'',4),(50,3,157,3,'',4),(50,3,157,4,'',4),(50,3,158,1,'1',1),(50,3,158,2,'',4),(50,3,158,3,'',4),(50,3,158,4,'',4),(50,3,159,1,'1',1),(50,3,159,2,'',4),(50,3,159,3,'',4),(50,3,159,4,'',4),(50,3,160,1,'1',1),(50,3,160,2,'',4),(50,3,160,3,'',4),(50,3,160,4,'',4),(50,3,161,1,'2,3,4',2),(50,3,161,2,'',4),(50,3,161,3,'',4),(50,3,161,4,'',4),(50,3,162,1,'1,2,3,4',3),(50,3,162,2,'1,2,3,4',3),(50,3,162,3,'',4),(50,3,162,4,'',4),(50,3,163,1,'1',1),(50,3,163,2,'1',1),(50,3,163,3,'',4),(50,3,163,4,'',4),(50,3,164,1,'1,2,3,4',3),(50,3,164,2,'',4),(50,3,164,3,'',4),(50,3,164,4,'',4),(50,3,165,1,'',4),(50,3,165,2,'',4),(50,3,165,3,'',4),(50,3,165,4,'',4),(50,3,166,1,'2,1,3,4',3),(50,3,166,2,'1,3,2,4',3),(50,3,166,3,'',4),(50,3,166,4,'',4),(50,3,167,1,'',4),(50,3,167,2,'',4),(50,3,167,3,'',4),(50,3,167,4,'',4),(50,3,168,1,'',4),(50,3,168,2,'',4),(50,3,168,3,'',4),(50,3,168,4,'',4),(50,3,169,1,'3,2,1,4',3),(50,3,169,2,'1,2,3,4',3),(50,3,169,3,'',4),(50,3,169,4,'',4),(50,3,170,1,'1',1),(50,3,170,2,'1',1),(50,3,170,3,'',4),(50,3,170,4,'',4),(50,3,171,1,'1,2,3,4',3),(50,3,171,2,'1,2,3,4',3),(50,3,171,3,'',4),(50,3,171,4,'',4),(50,3,172,1,'',4),(50,3,172,2,'',4),(50,3,172,3,'',4),(50,3,172,4,'',4),(50,3,173,1,'',4),(50,3,173,2,'',4),(50,3,173,3,'',4),(50,3,173,4,'',4),(50,3,174,1,'',4),(50,3,174,2,'',4),(50,3,174,3,'',4),(50,3,174,4,'',4),(50,3,175,1,'',4),(50,3,175,2,'',4),(50,3,175,3,'',4),(50,3,175,4,'',4),(50,3,176,1,'2,1,3,4',3),(50,3,176,2,'',4),(50,3,176,3,'',4),(50,3,176,4,'',4),(50,3,177,1,'',4),(50,3,177,2,'',4),(50,3,177,3,'',4),(50,3,177,4,'',4),(50,3,178,1,'',4),(50,3,178,2,'',4),(50,3,178,3,'',4),(50,3,178,4,'',4),(50,3,179,1,'',4),(50,3,179,2,'',4),(50,3,179,3,'',4),(50,3,179,4,'',4),(50,3,180,1,'',4),(50,3,180,2,'',4),(50,3,180,3,'',4),(50,3,180,4,'',4),(50,3,181,1,'1',1),(50,3,181,2,'2,1',3),(50,3,181,3,'',4),(50,3,181,4,'',4),(50,3,182,1,'',4),(50,3,182,2,'',4),(50,3,182,3,'',4),(50,3,182,4,'',4),(50,3,183,1,'',4),(50,3,183,2,'',4),(50,3,183,3,'',4),(50,3,183,4,'',4),(50,3,184,1,'1,2,3,4',3),(50,3,184,2,'1',1),(50,3,184,3,'',4),(50,3,184,4,'',4),(50,3,185,1,'',4),(50,3,185,2,'',4),(50,3,185,3,'',4),(50,3,185,4,'',4),(50,3,186,1,'',4),(50,3,186,2,'',4),(50,3,186,3,'',4),(50,3,186,4,'',4),(50,3,187,1,'3',2),(50,3,187,2,'',4),(50,3,187,3,'',4),(50,3,187,4,'',4),(50,3,188,1,'2,1',3),(50,3,188,2,'2',2),(50,3,188,3,'',4),(50,3,188,4,'',4),(50,3,189,1,'4,3,1',3),(50,3,189,2,'3',2),(50,3,189,3,'',4),(50,3,189,4,'',4),(50,3,190,1,'',4),(50,3,190,2,'',4),(50,3,190,3,'',4),(50,3,190,4,'',4),(50,3,191,1,'1',1),(50,3,191,2,'2',2),(50,3,191,3,'',4),(50,3,191,4,'',4),(50,3,192,1,'',4),(50,3,192,2,'',4),(50,3,192,3,'',4),(50,3,192,4,'',4),(50,3,193,1,'1',1),(50,3,193,2,'',4),(50,3,193,3,'',4),(50,3,193,4,'',4),(50,3,194,1,'',4),(50,3,194,2,'',4),(50,3,194,3,'',4),(50,3,194,4,'',4),(50,3,195,1,'',4),(50,3,195,2,'',4),(50,3,195,3,'',4),(50,3,195,4,'',4),(50,3,196,1,'',4),(50,3,196,2,'',4),(50,3,196,3,'',4),(50,3,196,4,'',4),(50,3,197,1,'',4),(50,3,197,2,'',4),(50,3,197,3,'',4),(50,3,197,4,'',4),(50,3,198,1,'',4),(50,3,198,2,'',4),(50,3,198,3,'',4),(50,3,198,4,'',4),(50,3,199,1,'',4),(50,3,199,2,'',4),(50,3,199,3,'',4),(50,3,199,4,'1.A 2.B',2),(50,3,200,1,'',4),(50,3,200,2,'',4),(50,3,200,3,'',4),(50,3,200,4,'',4),(50,3,201,1,'',4),(50,3,201,2,'',4),(50,3,201,3,'',4),(50,3,201,4,'',4),(50,3,202,1,'1,2',3),(50,3,202,2,'',4),(50,3,202,3,'',4),(50,3,202,4,'',4),(50,3,203,1,'1',1),(50,3,203,2,'',4),(50,3,203,3,'',4),(50,3,203,4,'',4),(50,3,204,1,'',4),(50,3,204,2,'',4),(50,3,204,3,'',4),(50,3,204,4,'',4),(50,3,205,1,'',4),(50,3,205,2,'',4),(50,3,205,3,'1.?,2.?,3.?,4.?,5.?,6.others,7.?,8.?',2),(50,3,205,4,'1.B 2.A',1),(50,3,206,1,'',4),(50,3,206,2,'1',1),(50,3,206,3,'',4),(50,3,206,4,'',4),(50,3,207,1,'1',1),(50,3,207,2,'',4),(50,3,207,3,'1.others,2.?,3.?,4.?,5.?,6.?,7.?,8.?',3),(50,3,207,4,'',4),(50,3,208,1,'1',1),(50,3,208,2,'1',1),(50,3,208,3,'',4),(50,3,208,4,'1.A 2.?',2),(50,3,209,1,'',4),(50,3,209,2,'',4),(50,3,209,3,'',4),(50,3,209,4,'',4),(50,3,210,1,'',4),(50,3,210,2,'',4),(50,3,210,3,'',4),(50,3,210,4,'',4),(50,3,211,1,'',4),(50,3,211,2,'',4),(50,3,211,3,'',4),(50,3,211,4,'',4),(50,3,212,1,'',4),(50,3,212,2,'',4),(50,3,212,3,'',4),(50,3,212,4,'',4),(50,3,213,1,'',4),(50,3,213,2,'',4),(50,3,213,3,'',4),(50,3,213,4,'',4),(50,3,214,1,'1',1),(50,3,214,2,'1',1),(50,3,214,3,'',4),(50,3,214,4,'',4),(50,3,215,1,'1',1),(50,3,215,2,'2',2),(50,3,215,3,'',4),(50,3,215,4,'',4),(50,3,216,1,'',4),(50,3,216,2,'',4),(50,3,216,3,'',4),(50,3,216,4,'',4),(50,3,217,1,'4,3,2,1',3),(50,3,217,2,'',4),(50,3,217,3,'',4),(50,3,217,4,'1.A 2.?',2),(50,3,218,1,'',4),(50,3,218,2,'',4),(50,3,218,3,'',4),(50,3,218,4,'',4),(50,3,219,1,'',4),(50,3,219,2,'',4),(50,3,219,3,'',4),(50,3,219,4,'',4),(50,3,220,1,'1',1),(50,3,220,2,'1',1),(50,3,220,3,'',4),(50,3,220,4,'',4),(50,3,221,1,'',4),(50,3,221,2,'',4),(50,3,221,3,'',4),(50,3,221,4,'',4),(50,42,1,112,'',4),(50,42,2,112,'',4),(50,42,3,112,'',4),(50,42,4,112,'',4),(50,42,5,112,'',4),(50,42,6,112,'',4),(50,48,1,114,'',4),(50,48,2,114,'',4),(50,50,1,124,'',4),(50,72,1,116,'2',2),(50,72,1,117,'1',2),(50,72,1,118,'1',1),(50,72,2,116,'',4),(50,72,2,117,'',4),(50,72,2,118,'',4),(50,72,2,121,'',4),(50,72,2,122,'',4),(50,72,2,123,'',4),(50,72,3,116,'',NULL),(50,72,3,117,'',4),(50,72,3,118,'',4),(50,72,3,121,'',4),(50,72,3,122,'',4),(50,72,3,123,'',4);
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
INSERT INTO `user_attempt` (`user_id`, `quiz_id`, `attempt_id`, `start_time`, `end_time`, `remaining_time`, `grade`) VALUES (1,3,1,'2021-05-30 02:56:46','2021-05-30 03:21:29',0,40.00),(9,3,1,'2021-05-18 12:05:14','2021-05-18 12:05:14',0,83.33),(28,3,1,'2021-05-18 11:39:00','2021-05-18 11:39:00',0,25.00),(50,3,1,'2021-05-17 20:34:12','2021-05-22 23:14:15',0,16.67),(1,42,1,'2021-05-30 02:56:48','2021-05-30 03:22:28',0,0.00),(50,42,1,'2021-05-29 16:31:47','2021-05-29 17:04:27',0,0.00),(1,48,1,'2021-05-30 03:01:47','2021-05-30 03:22:31',0,0.00),(50,48,1,'2021-05-29 21:28:39','2021-05-29 22:03:40',0,0.00),(1,50,1,'2021-05-30 03:01:49','2021-05-30 03:22:36',0,0.00),(50,50,1,'2021-05-29 22:27:58','2021-05-30 01:22:46',0,0.00),(1,72,1,'2021-05-30 02:54:26','2021-05-30 03:24:25',0,0.00),(50,72,1,'2021-05-29 21:28:41','2021-05-29 21:28:47',0,33.33),(1,3,2,'2021-05-30 03:21:37','2021-05-30 03:21:46',0,40.00),(9,3,2,'2021-05-18 12:09:38','2021-05-18 12:09:38',0,41.67),(28,3,2,'2021-05-18 12:05:14','2021-05-18 12:05:14',0,83.33),(50,3,2,'2021-05-23 01:33:56','2021-05-26 14:52:48',0,57.14),(1,42,2,'2021-05-30 03:22:46','2021-05-30 03:22:51',0,0.00),(50,42,2,'2021-05-29 17:35:49','2021-05-29 17:44:53',0,0.00),(50,48,2,'2021-05-29 22:27:57','2021-05-30 01:22:46',0,0.00),(50,72,2,'2021-05-29 21:29:30','2021-05-29 21:59:29',0,0.00),(1,3,3,'2021-05-30 03:23:22','2021-05-30 03:23:50',0,70.00),(9,3,3,'2021-05-18 12:13:09','2021-05-18 12:12:52',0,25.00),(28,3,3,'2021-05-18 12:09:38','2021-05-18 12:09:38',0,41.67),(50,3,3,'2021-05-26 14:53:04','2021-05-26 15:06:27',0,25.00),(50,42,3,'2021-05-29 17:45:05','2021-05-29 17:45:06',0,0.00),(50,72,3,'2021-05-29 22:01:03','2021-05-30 01:22:46',0,0.00),(1,3,4,'2021-05-30 14:44:15','2021-05-30 15:44:30',0,0.00),(28,3,4,'2021-05-18 12:13:09','2021-05-18 12:12:52',0,25.00),(50,3,4,'2021-05-26 18:24:22','2021-05-26 19:11:04',0,5.26),(50,42,4,'2021-05-29 17:50:48','2021-05-29 18:20:49',0,0.00),(9,3,5,'2021-05-18 12:17:07','2021-05-18 12:18:45',0,25.00),(28,3,5,'2021-05-18 12:17:07','2021-05-18 12:18:45',0,25.00),(50,3,5,'2021-05-26 19:12:47','2021-05-26 19:16:12',0,0.00),(50,42,5,'2021-05-29 21:29:27','2021-05-29 21:59:28',0,0.00),(28,3,6,'2021-05-19 23:03:18','2021-05-26 20:06:33',0,0.00),(50,3,6,'2021-05-26 19:16:19','2021-05-26 19:17:17',0,40.00),(50,42,6,'2021-05-29 22:27:56','2021-05-30 01:22:46',0,0.00),(50,3,7,'2021-05-26 19:27:02','2021-05-26 19:27:14',0,0.00),(50,3,8,'2021-05-26 19:30:15','2021-05-26 19:30:59',0,40.00),(50,3,9,'2021-05-26 16:34:27','2021-05-26 20:08:12',0,0.00),(50,3,10,'2021-05-26 22:01:48','2021-05-26 22:01:52',0,0.00),(50,3,11,'2021-05-26 22:05:23','2021-05-26 22:12:19',0,0.00),(50,3,12,'2021-05-26 22:13:21','2021-05-26 22:13:26',0,0.00),(50,3,13,'2021-05-26 22:14:56','2021-05-26 22:14:57',0,0.00),(50,3,14,'2021-05-26 22:18:52','2021-05-26 22:19:01',0,0.00),(50,3,15,'2021-05-26 22:46:16','2021-05-26 22:46:18',0,0.00),(50,3,16,'2021-05-26 22:46:36','2021-05-26 22:47:02',0,0.00),(50,3,17,'2021-05-26 22:47:12','2021-05-26 22:48:07',0,0.00),(50,3,18,'2021-05-26 22:48:10','2021-05-26 22:48:20',0,0.00),(50,3,19,'2021-05-26 22:48:23','2021-05-26 23:00:28',0,20.00),(50,3,20,'2021-05-26 23:00:32','2021-05-26 23:06:56',0,20.00),(50,3,21,'2021-05-26 23:06:58','2021-05-26 23:19:43',0,20.00),(50,3,22,'2021-05-26 23:22:41','2021-05-26 23:22:49',0,20.00),(50,3,23,'2021-05-26 23:36:30','2021-05-26 23:36:35',0,0.00),(50,3,24,'2021-05-26 23:54:49','2021-05-26 23:54:51',0,0.00),(50,3,25,'2021-05-26 23:58:38','2021-05-26 23:58:39',0,0.00),(50,3,26,'2021-05-26 23:59:56','2021-05-26 23:59:57',0,0.00),(50,3,27,'2021-05-27 00:00:20','2021-05-27 00:00:22',0,0.00),(50,3,28,'2021-05-27 00:34:56','2021-05-27 00:35:02',0,0.00),(50,3,29,'2021-05-27 00:35:41','2021-05-27 00:35:43',0,0.00),(50,3,30,'2021-05-27 00:43:38','2021-05-27 00:43:42',0,0.00),(50,3,31,'2021-05-27 01:20:57','2021-05-27 01:21:03',0,0.00),(50,3,32,'2021-05-27 01:21:12','2021-05-27 01:21:13',0,0.00),(50,3,33,'2021-05-27 01:24:52','2021-05-27 01:24:57',0,20.00),(50,3,34,'2021-05-27 01:27:12','2021-05-27 01:35:55',0,0.00),(50,3,35,'2021-05-27 01:36:05','2021-05-27 01:36:09',0,20.00),(50,3,36,'2021-05-27 01:48:22','2021-05-27 01:48:24',0,0.00),(50,3,37,'2021-05-27 01:50:23','2021-05-27 01:50:30',0,0.00),(50,3,38,'2021-05-27 01:51:24','2021-05-27 01:51:25',0,0.00),(50,3,39,'2021-05-27 01:54:54','2021-05-27 01:54:56',0,0.00),(50,3,40,'2021-05-27 01:55:01','2021-05-27 01:55:02',0,0.00),(50,3,41,'2021-05-27 01:55:31','2021-05-27 01:56:15',0,0.00),(50,3,42,'2021-05-27 01:58:02','2021-05-27 01:58:03',0,0.00),(50,3,43,'2021-05-27 02:00:04','2021-05-27 02:00:06',0,0.00),(50,3,44,'2021-05-27 02:00:43','2021-05-27 02:00:45',0,0.00),(50,3,45,'2021-05-27 02:02:00','2021-05-27 02:02:01',0,0.00),(50,3,46,'2021-05-27 02:02:20','2021-05-27 02:02:21',0,0.00),(50,3,47,'2021-05-27 02:03:01','2021-05-27 02:03:11',0,0.00),(50,3,48,'2021-05-27 02:04:00','2021-05-27 02:04:01',0,0.00),(50,3,49,'2021-05-27 02:05:34','2021-05-27 02:05:36',0,0.00),(50,3,50,'2021-05-27 02:05:59','2021-05-27 02:06:00',0,0.00),(50,3,51,'2021-05-27 02:07:03','2021-05-27 02:07:05',0,0.00),(50,3,52,'2021-05-27 02:08:15','2021-05-27 02:08:21',0,20.00),(50,3,53,'2021-05-27 02:09:10','2021-05-27 02:09:11',0,0.00),(50,3,54,'2021-05-27 02:09:13','2021-05-27 02:09:18',0,20.00),(50,3,55,'2021-05-27 02:09:43','2021-05-27 02:09:45',0,0.00),(50,3,56,'2021-05-27 02:09:46','2021-05-27 02:10:11',0,20.00),(50,3,57,'2021-05-27 02:10:21','2021-05-27 02:10:22',0,0.00),(50,3,58,'2021-05-27 02:11:18','2021-05-27 02:11:23',0,20.00),(50,3,59,'2021-05-27 02:11:27','2021-05-27 02:11:34',0,20.00),(50,3,60,'2021-05-27 02:13:55','2021-05-27 02:13:56',0,0.00),(50,3,61,'2021-05-27 02:14:02','2021-05-27 02:14:07',0,20.00),(50,3,62,'2021-05-27 02:15:20','2021-05-27 02:16:32',0,0.00),(50,3,63,'2021-05-27 02:17:11','2021-05-27 02:17:12',0,0.00),(50,3,64,'2021-05-27 02:17:14','2021-05-27 02:19:01',0,20.00),(50,3,65,'2021-05-27 02:19:13','2021-05-27 02:19:18',0,20.00),(50,3,66,'2021-05-27 02:20:32','2021-05-27 02:20:34',0,0.00),(50,3,67,'2021-05-27 02:20:36','2021-05-27 02:20:41',0,20.00),(50,3,68,'2021-05-27 02:20:58','2021-05-27 02:21:01',0,0.00),(50,3,69,'2021-05-27 02:21:03','2021-05-27 02:21:11',0,20.00),(50,3,70,'2021-05-27 02:22:20','2021-05-27 02:22:22',0,0.00),(50,3,71,'2021-05-27 02:22:25','2021-05-27 02:22:30',0,0.00),(50,3,72,'2021-05-27 02:25:56','2021-05-27 02:25:57',0,0.00),(50,3,73,'2021-05-27 02:27:26','2021-05-27 02:27:28',0,0.00),(50,3,74,'2021-05-27 02:27:44','2021-05-27 02:27:45',0,0.00),(50,3,75,'2021-05-27 02:29:49','2021-05-27 02:29:50',0,0.00),(50,3,76,'2021-05-27 02:31:02','2021-05-27 02:31:05',0,0.00),(50,3,77,'2021-05-27 02:32:31','2021-05-27 02:32:36',0,20.00),(50,3,78,'2021-05-27 02:33:14','2021-05-27 02:34:41',0,10.00),(50,3,79,'2021-05-27 02:39:25','2021-05-27 02:50:19',0,0.00),(50,3,80,'2021-05-27 02:51:07','2021-05-27 02:51:08',0,0.00),(50,3,81,'2021-05-27 02:54:28','2021-05-27 02:54:29',0,0.00),(50,3,82,'2021-05-27 02:55:25','2021-05-27 02:55:42',0,0.00),(50,3,83,'2021-05-27 02:58:46','2021-05-27 02:59:06',0,0.00),(50,3,84,'2021-05-27 03:02:10','2021-05-27 03:02:11',0,0.00),(50,3,85,'2021-05-27 03:05:51','2021-05-27 03:05:52',0,0.00),(50,3,86,'2021-05-27 03:06:28','2021-05-27 03:06:31',0,0.00),(50,3,87,'2021-05-27 03:08:06','2021-05-27 03:08:09',0,0.00),(50,3,88,'2021-05-27 03:08:26','2021-05-27 03:08:26',0,0.00),(50,3,89,'2021-05-27 03:09:55','2021-05-27 03:09:56',0,0.00),(50,3,90,'2021-05-27 03:10:24','2021-05-27 03:10:34',0,0.00),(50,3,91,'2021-05-27 03:11:03','2021-05-27 03:11:04',0,0.00),(50,3,92,'2021-05-27 03:14:40','2021-05-27 03:14:41',0,0.00),(50,3,93,'2021-05-27 03:15:05','2021-05-27 03:15:07',0,0.00),(50,3,94,'2021-05-27 03:15:19','2021-05-27 03:15:20',0,0.00),(50,3,95,'2021-05-27 03:19:57','2021-05-27 03:19:58',0,0.00),(50,3,96,'2021-05-27 03:20:23','2021-05-27 03:20:27',0,0.00),(50,3,97,'2021-05-27 03:20:38','2021-05-27 03:20:42',0,0.00),(50,3,98,'2021-05-27 03:21:39','2021-05-27 03:21:50',0,0.00),(50,3,99,'2021-05-27 03:23:18','2021-05-27 03:23:20',0,0.00),(50,3,100,'2021-05-27 03:23:34','2021-05-27 03:23:36',0,0.00),(50,3,101,'2021-05-27 03:23:59','2021-05-27 03:24:01',0,0.00),(50,3,102,'2021-05-27 03:24:03','2021-05-27 03:24:04',0,0.00),(50,3,103,'2021-05-27 03:24:06','2021-05-27 03:24:08',0,0.00),(50,3,104,'2021-05-27 03:24:09','2021-05-27 03:24:34',0,0.00),(50,3,105,'2021-05-27 03:24:38','2021-05-27 03:24:40',0,0.00),(50,3,106,'2021-05-27 03:24:44','2021-05-27 03:24:54',0,0.00),(50,3,107,'2021-05-27 03:25:03','2021-05-27 03:25:06',0,20.00),(50,3,108,'2021-05-27 03:25:14','2021-05-27 03:25:16',0,0.00),(50,3,109,'2021-05-27 03:25:17','2021-05-27 03:25:18',0,0.00),(50,3,110,'2021-05-27 03:25:20','2021-05-27 03:25:21',0,0.00),(50,3,111,'2021-05-27 03:25:22','2021-05-27 03:25:23',0,20.00),(50,3,112,'2021-05-27 03:26:10','2021-05-27 03:26:13',0,20.00),(50,3,113,'2021-05-27 03:27:34','2021-05-27 03:29:19',0,0.00),(50,3,114,'2021-05-27 03:29:46','2021-05-27 03:29:47',0,0.00),(50,3,115,'2021-05-27 03:29:53','2021-05-27 03:29:55',0,20.00),(50,3,116,'2021-05-27 03:30:44','2021-05-27 03:30:46',0,20.00),(50,3,117,'2021-05-27 03:32:16','2021-05-27 03:32:21',0,20.00),(50,3,118,'2021-05-27 03:32:55','2021-05-27 03:33:16',0,0.00),(50,3,119,'2021-05-27 03:35:20','2021-05-27 03:35:22',0,0.00),(50,3,120,'2021-05-27 03:36:36','2021-05-27 03:36:40',0,0.00),(50,3,121,'2021-05-27 03:36:59','2021-05-27 03:39:12',0,0.00),(50,3,122,'2021-05-27 03:39:26','2021-05-27 03:40:20',0,0.00),(50,3,123,'2021-05-27 03:40:26','2021-05-27 03:41:21',0,0.00),(50,3,124,'2021-05-27 03:41:23','2021-05-27 03:41:26',0,0.00),(50,3,125,'2021-05-27 03:41:46','2021-05-27 03:41:46',0,0.00),(50,3,126,'2021-05-27 03:42:07','2021-05-27 03:42:12',0,0.00),(50,3,127,'2021-05-27 03:46:21','2021-05-27 03:46:22',0,0.00),(50,3,128,'2021-05-27 03:46:30','2021-05-27 03:46:33',0,0.00),(50,3,129,'2021-05-27 03:47:35','2021-05-27 03:47:36',0,0.00),(50,3,130,'2021-05-27 03:48:24','2021-05-27 03:48:27',0,0.00),(50,3,131,'2021-05-27 03:51:15','2021-05-27 03:51:17',0,20.00),(50,3,132,'2021-05-27 03:51:57','2021-05-27 03:52:02',0,40.00),(50,3,133,'2021-05-27 03:52:09','2021-05-27 03:52:10',0,0.00),(50,3,134,'2021-05-27 03:52:15','2021-05-27 03:52:15',0,0.00),(50,3,135,'2021-05-27 03:53:13','2021-05-27 03:53:16',0,0.00),(50,3,136,'2021-05-27 03:53:20','2021-05-27 03:53:26',0,20.00),(50,3,137,'2021-05-27 03:54:26','2021-05-27 03:54:30',0,0.00),(50,3,138,'2021-05-27 03:54:38','2021-05-27 03:54:42',0,20.00),(50,3,139,'2021-05-27 03:56:51','2021-05-27 03:56:52',0,20.00),(50,3,140,'2021-05-27 03:57:16','2021-05-27 03:57:20',0,20.00),(50,3,141,'2021-05-27 03:57:27','2021-05-27 03:57:36',0,20.00),(50,3,142,'2021-05-27 03:58:09','2021-05-27 03:58:16',0,40.00),(50,3,143,'2021-05-27 03:58:28','2021-05-27 03:58:32',0,0.00),(50,3,144,'2021-05-27 03:58:46','2021-05-27 03:59:12',0,10.00),(50,3,145,'2021-05-27 04:00:36','2021-05-27 04:08:55',0,10.00),(50,3,146,'2021-05-27 04:09:49','2021-05-27 04:09:55',0,10.00),(50,3,147,'2021-05-27 04:10:08','2021-05-27 04:10:09',0,0.00),(50,3,148,'2021-05-27 04:13:53','2021-05-27 04:14:01',0,10.00),(50,3,149,'2021-05-27 04:16:00','2021-05-27 04:16:07',0,10.00),(50,3,150,'2021-05-27 12:05:22','2021-05-27 12:05:26',0,0.00),(50,3,151,'2021-05-27 12:05:51','2021-05-27 12:05:53',0,20.00),(50,3,152,'2021-05-27 12:05:55','2021-05-27 12:05:57',0,20.00),(50,3,153,'2021-05-27 12:06:00','2021-05-27 12:06:29',0,0.00),(50,3,154,'2021-05-27 12:07:03','2021-05-27 12:07:05',0,20.00),(50,3,155,'2021-05-27 12:07:10','2021-05-27 12:07:14',0,30.00),(50,3,156,'2021-05-27 12:07:16','2021-05-27 12:07:20',0,10.00),(50,3,157,'2021-05-27 12:07:44','2021-05-27 12:08:08',0,20.00),(50,3,158,'2021-05-27 12:09:08','2021-05-27 12:09:13',0,20.00),(50,3,159,'2021-05-27 12:11:42','2021-05-27 12:11:46',0,20.00),(50,3,160,'2021-05-27 12:12:43','2021-05-27 12:12:46',0,20.00),(50,3,161,'2021-05-27 12:12:54','2021-05-27 12:12:59',0,0.00),(50,3,162,'2021-05-27 12:13:06','2021-05-27 12:13:15',0,20.00),(50,3,163,'2021-05-27 12:13:42','2021-05-27 12:13:47',0,40.00),(50,3,164,'2021-05-27 12:14:27','2021-05-27 12:14:30',0,10.00),(50,3,165,'2021-05-27 12:18:37','2021-05-27 12:18:39',0,0.00),(50,3,166,'2021-05-27 12:19:19','2021-05-27 12:19:26',0,20.00),(50,3,167,'2021-05-27 12:19:52','2021-05-27 12:20:48',0,0.00),(50,3,168,'2021-05-27 12:23:30','2021-05-27 12:23:31',0,0.00),(50,3,169,'2021-05-27 12:23:48','2021-05-27 12:34:00',0,20.00),(50,3,170,'2021-05-27 12:34:15','2021-05-27 12:34:18',0,40.00),(50,3,171,'2021-05-27 12:35:07','2021-05-27 12:35:24',0,20.00),(50,3,172,'2021-05-27 13:21:20','2021-05-27 13:26:16',0,0.00),(50,3,173,'2021-05-27 13:24:07','2021-05-27 13:26:39',0,0.00),(50,3,174,'2021-05-27 13:26:44','2021-05-27 13:35:34',0,0.00),(50,3,175,'2021-05-27 13:35:37','2021-05-27 13:35:57',0,0.00),(50,3,176,'2021-05-27 13:37:26','2021-05-27 13:39:59',0,10.00),(50,3,177,'2021-05-27 13:40:53','2021-05-27 14:05:30',0,0.00),(50,3,178,'2021-05-27 14:05:35','2021-05-27 14:21:03',0,0.00),(50,3,179,'2021-05-27 14:21:12','2021-05-27 14:21:12',0,0.00),(50,3,180,'2021-05-27 14:21:46','2021-05-27 14:21:50',0,0.00),(50,3,181,'2021-05-27 14:22:09','2021-05-27 14:22:13',0,30.00),(50,3,182,'2021-05-27 14:26:23','2021-05-27 14:26:27',0,0.00),(50,3,183,'2021-05-27 14:27:36','2021-05-27 14:27:40',0,0.00),(50,3,184,'2021-05-27 14:27:53','2021-05-27 14:28:27',0,30.00),(50,3,185,'2021-05-27 14:28:56','2021-05-27 14:29:00',0,0.00),(50,3,186,'2021-05-27 14:29:05','2021-05-27 14:29:09',0,0.00),(50,3,187,'2021-05-27 14:42:22','2021-05-27 15:42:23',0,0.00),(50,3,188,'2021-05-27 15:50:32','2021-05-27 16:54:39',0,10.00),(50,3,189,'2021-05-27 16:59:34','2021-05-27 17:30:34',0,10.00),(50,3,190,'2021-05-27 18:20:47','2021-05-27 18:28:49',0,0.00),(50,3,191,'2021-05-27 18:37:03','2021-05-27 18:48:26',0,20.00),(50,3,192,'2021-05-27 18:48:28','2021-05-27 20:05:37',0,0.00),(50,3,193,'2021-05-28 02:36:00','2021-05-28 03:55:44',0,20.00),(50,3,194,'2021-05-28 16:49:19','2021-05-28 16:56:40',0,0.00),(50,3,195,'2021-05-28 16:57:23','2021-05-28 17:57:24',0,0.00),(50,3,196,'2021-05-28 18:14:55','2021-05-28 19:14:56',0,0.00),(50,3,197,'2021-05-29 00:55:31','2021-05-29 01:57:53',0,0.00),(50,3,198,'2021-05-29 01:54:28','2021-05-29 01:55:46',0,0.00),(50,3,199,'2021-05-29 01:55:49','2021-05-29 02:03:05',0,0.00),(50,3,200,'2021-05-29 02:03:21','2021-05-29 03:03:22',0,0.00),(50,3,201,'2021-05-29 03:59:40','2021-05-29 11:42:46',0,0.00),(50,3,202,'2021-05-29 11:53:20','2021-05-29 12:26:21',0,10.00),(50,3,203,'2021-05-29 12:26:33','2021-05-29 12:26:35',0,20.00),(50,3,204,'2021-05-29 12:27:06','2021-05-29 12:47:13',0,0.00),(50,3,205,'2021-05-29 12:47:26','2021-05-29 13:40:52',0,20.00),(50,3,206,'2021-05-29 13:41:08','2021-05-29 13:48:20',0,20.00),(50,3,207,'2021-05-29 13:48:26','2021-05-29 13:48:45',0,30.00),(50,3,208,'2021-05-29 13:48:53','2021-05-29 13:50:12',0,40.00),(50,3,209,'2021-05-29 13:53:31','2021-05-29 13:59:36',0,0.00),(50,3,210,'2021-05-29 14:03:31','2021-05-29 14:03:35',0,0.00),(50,3,211,'2021-05-29 14:05:08','2021-05-29 14:12:00',0,0.00),(50,3,212,'2021-05-29 14:12:12','2021-05-29 14:13:22',0,0.00),(50,3,213,'2021-05-29 14:17:44','2021-05-29 14:17:46',0,0.00),(50,3,214,'2021-05-29 14:19:17','2021-05-29 15:12:40',0,40.00),(50,3,215,'2021-05-29 15:14:37','2021-05-29 15:14:41',0,20.00),(50,3,216,'2021-05-29 16:35:37','2021-05-29 17:35:38',0,0.00),(50,3,217,'2021-05-29 17:59:40','2021-05-29 18:00:32',0,10.00),(50,3,218,'2021-05-29 18:26:30','2021-05-29 19:43:37',0,0.00),(50,3,219,'2021-05-29 21:29:31','2021-05-29 22:29:32',0,0.00),(50,3,220,'2021-05-30 01:23:23','2021-05-30 01:24:46',0,40.00),(50,3,221,'2021-05-30 01:37:54','2021-05-30 02:46:35',0,0.00);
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
INSERT INTO `user_favorite` (`user_id`, `quiz_id`) VALUES (1,3),(14,3),(50,3);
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
INSERT INTO `user_rating` (`user_id`, `quiz_id`, `rating_given`) VALUES (1,3,5),(2,3,4),(3,3,4),(6,3,4),(14,3,5),(27,3,4),(28,3,5);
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

-- Dump completed on 2021-05-30 11:56:35
