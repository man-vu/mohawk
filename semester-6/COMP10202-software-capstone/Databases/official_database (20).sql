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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_post`
--

LOCK TABLES `discussion_post` WRITE;
/*!40000 ALTER TABLE `discussion_post` DISABLE KEYS */;
INSERT INTO `discussion_post` (`post_id`, `content`, `thread_id`, `user_id`, `created_at`) VALUES (1,'Your essay is amazing! I don\'t find any mistake in it.',10,3,'2021-06-09 02:53:30'),(2,'Amazing essay! That\'s phenomenal ',12,3,'2021-06-09 03:02:35'),(3,'That\'s a fabulous essay! I can\'t find any grammatical mistake in it! Excellent work!',1,3,'2021-06-09 03:24:49'),(4,'Thanks, I\'ll post more model essays like this in the future!',1,1,'2021-06-09 03:50:42'),(5,'There\'s a weird box surrounding your content.',5,1,'2021-06-09 03:53:37');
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
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_thread`
--

LOCK TABLES `discussion_thread` WRITE;
/*!40000 ALTER TABLE `discussion_thread` DISABLE KEYS */;
INSERT INTO `discussion_thread` (`thread_id`, `subject`, `content`, `is_deleted`, `user_id`, `quiz_id`, `created_at`) VALUES (1,'IELTS Band 9 Essay - International sporting events','<p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;color:black;\">Some people think that it is a waste of money for countries to host big sporting events like the world cup, and that the money would be better spent on other things. However, others think that hosting large sporting events has a clear, positive impact on a country.<br>&nbsp;Discuss both these views and give your opinion.</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;People have different opinions as to whether nations should spend <strong>the national budget</strong> on hosting international sporting events. Personally, I believe that the events&nbsp;</span><span style=\"font-family:Helvetica;\">have</span><span style=\"font-family:Helvetica;\">&nbsp;beneficial impacts on&nbsp;</span><span style=\"font-family:Helvetica;\">the host nations <strong>as&nbsp;</strong></span><strong><span style=\"font-family:Helvetica;\">a&nbsp;</span></strong><strong><span style=\"font-family:Helvetica;\">whole</span></strong><span style=\"font-family:Helvetica;\">.</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;Advocates of the former view might assert that spending on sporting events could <strong>hurt countries&rsquo; economies</strong>. Staging the international sporting events would <strong>incur enormous expenses</strong>, <strong>to</strong><strong>&nbsp;the detriment of</strong> the host nations&rsquo; budgets. So significant is <strong>the expenditure on</strong> <strong>the renovation of</strong> stadiums, <strong>the implementation of&nbsp;</strong><strong>higher levels of security</strong>, and <strong>the employment of&nbsp;</strong><strong>performance artists</strong> that <strong>developing nations can hardly afford it</strong>. For example, instead of spending billions of dollars on hosting the 2010 World Cup and then drowning in debt, South Africa should have <strong>expended those budgets on</strong> <strong>addressing the physiological needs</strong> of their citizens, such as improving <strong>the standard of living</strong> and <strong>eliminating starvation</strong>.</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;However, I support the view that nations might <strong>reap a multiplicity of benefits</strong> from staging those sporting events. Firstly, A wide range of <strong>employment opportunities</strong> are <strong>made available</strong> during years of planning and investment, and this will contribute to <strong>a decrease in unemployment</strong>. Secondly, enthusiasm and excitement are <strong>an indispensable part of</strong> these events; it is clear that the host nation&rsquo;s population will <strong>experience an</strong><strong>&nbsp;emotional boost&nbsp;</strong>that will result in<strong>&nbsp;an overall increase</strong> in <strong>life satisfaction</strong>. Lastly, such events <strong>are conducive to</strong> the development of culture and tourism in the host nations. <strong>Social cohesion</strong> and <strong>cultural understanding</strong> are further developed, thanks to stadiums and arenas <strong>thronged with</strong> flows of people from all over the world</span><span style=\"font-family:Helvetica;\">&nbsp;coming together</span><span style=\"font-family:Helvetica;\">&nbsp;and learning about each other</span><span style=\"font-family:Helvetica;\">. &nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;In conclusion, I concur with the portion of people who&nbsp;</span><span style=\"font-family:Helvetica;\">believe that the benefits of hosting international events would outweigh the drawbacks,&nbsp;</span><span style=\"font-family:Helvetica;\">although&nbsp;</span><strong><span style=\"font-family:Helvetica;\">the resultant economic impact</span></strong><span style=\"font-family:Helvetica;\">&nbsp;is no doubt worth further investigation.</span></p>',0,1,1,'2021-06-09 01:25:04'),(2,'Please review my essay! Thanks a lot','<p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;\'><strong><span style=\"font-family:Helvetica;\">The increase in the need of using foreign products has led to the rise of delivery service from overseas. &nbsp;Some people say this activity is bringing negative effects to the environment and should be banned.&nbsp;</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;\'><strong><span style=\"font-family:Helvetica;\">To what extent do you agree or disagree?</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">It is sometimes argued that environmental issues are the corollary of international delivery service resulting from the increased demand for products from other regions, and there should be a law against this activity. I somewhat agree with this idea.</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;On the one hand, the primary reason I agree is that door-to-door delivery service can cause air pollution. Since the transportation of packages from one country to another requires a combination of transport vehicles, perhaps including airplanes and trucks, the amounts of exhaust fumes discharged into the environment would be considerable. For instance, a significant number of goods imported into China from America due to Chinese people&rsquo;s preference for products made in America have translated into a highly polluted China due to carbon dioxide emissions from transport vehicles, causing respiratory diseases among local citizens, such as lung cancer and pneumonia. Likewise, ships delivering goods can also cause air pollution. Since they cover long distances on the sea, they are very likely to produce carbon emissions contributing to global warming.</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;On the other hand, I believe that customers can have a wider range of choice when ordering foreign items. Certain products are exclusive to one or two regions in the world, and the only way to buy them is by placing orders and receiving delivery of these purchased items. A perfect example of this is that as a software developer in Canada, I found it very useful to have a technical book about computer science for work-related purposes which was only available in the US by placing an order on Amazon. Without international shipping, it would be impossible for me to make trips to America to purchase the book because of high expenses and profligate use of time.&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; In conclusion, I somewhat believe that international shipping should be prohibited because of air pollution it may cause. However, people should be at liberty to access products from all over the world.</span></p>',0,1,14,'2021-06-09 02:20:59'),(3,'IELTS Writing Essay: In education and employment, some people work harder than others','<div style=\"border:solid windowtext 1.0pt;padding:1.0pt 4.0pt 1.0pt 4.0pt;\"><br>    <p style=\"line-height:150%;border:none;padding:0cm;\"><strong><em><span style=\'font-family:\"Arial\",sans-serif;color:black;background:white;\'>In education and employment, some people work harder than others. Why do some people work harder? Is it always a good thing to work hard?</span></em></strong></p><br></div><br><p style=\"line-height:150%;\"><strong><span style=\'font-family:\"Arial\",sans-serif;color:black;background:white;\'>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;While some people are more driven and persistent as students or workers, others seem to be relaxed and satisfied with what they have. Personally, I believe that there are various reasons leading to the hard work ethic; while it is desirable up to a point, too much work will exert detrimental effects on the overall health.</span></strong></p><br><p style=\"line-height:150%;\"><strong><span style=\'font-family:\"Arial\",sans-serif;color:black;background:white;\'>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;<em><u>One fundamental reason</u></em> is that people are pressurized by the expectations of their families and the society. <em><u>In Vietnam, for example</u></em>, failing to exhibit spectacular academic performance, students may be penalized for such failures. <em><u>Another reason</u></em> is the determination to escape from the poverty and create a completely new life. Leading an impoverished life is incredibly challenging, which is a stimulus to the diligence in the workplace or at school. <em><u>The last reason</u>&nbsp;</em>is that they have found their particular interests and had passions for the fields in which they are working. This explains why they feel considerably more motivated, enjoyed, and willing to dedicate the whole life to exploring what they deeply love.&nbsp;</span></strong></p><br><p style=\"line-height:150%;\"><strong><span style=\'font-family:\"Arial\",sans-serif;color:black;background:white;\'>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; Even though people can reap a multiplicity of benefits from being hard-working, working so hard sometimes brings demerits. <em><u>In the realm of education</u></em>, students with studious habits are more likely to be top academic performers and thus be admitted to top-notch institutions. <em><u>Likewise, in an employment setting</u></em>, industrious and committed workers stand a much higher chance to rise to the top and become the leaders of teams or the managers of companies. <em><u>Nevertheless</u></em>, the strong desire for hard work has become an unhealthy obsession among some people</span></strong><span style=\"font-size:11px;line-height:150%;\"><a href=\"#_msocom_1\" id=\"_anchor_1\" language=\"JavaScript\" name=\"_msoanchor_1\">[CR1]</a>&nbsp;</span><strong><span style=\'font-family:\"Arial\",sans-serif;color:black;background:white;\'>. <em><u>Indeed</u></em>, taking an excessive workload can result in somatic and psychological problems such as headaches, backaches, and distress.&nbsp;</span></strong></p><br><p style=\"line-height:150%;\"><strong><span style=\'font-family:\"Arial\",sans-serif;color:black;background:white;\'>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;<em><u>In conclusion</u></em>, people in different situations have different reasons to work hard to achieve their personal goals. Although working hard is beneficial in some aspects, people work very long hours, to the detriment of their health.&nbsp;</span></strong></p><br><div id=\"_com_1\" language=\"JavaScript\"><br>    <p><span style=\"font-size:11px;\">&nbsp;<a href=\"#_msoanchor_1\">[CR1]</a></span>In some people the strong desire for hard work has <strong>become an unhealthy obsession with perfection,&nbsp;</strong>(which is) outcompeting others or being the best.</p><br></div>',0,2,13,'2021-06-09 02:23:01'),(4,'IELTS Essay Review: Architecture - Follow Existing Style or Unique Style','<div style=\"border:solid windowtext 1.0pt;padding:1.0pt 4.0pt 1.0pt 4.0pt;\"><br>    <p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Some people think that newly built houses should follow the style of old houses in local areas. Others think that people should have freedom to build houses of their own style.&nbsp;</span></strong></p><br>    <p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Discuss both these views and give your own opinion.</span></strong></p><br>    <p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">People have different opinions as to whether the<strong>&nbsp;architectural design</strong> of newly built houses should follow the same style of existing homes or follow their <strong>style preferences</strong>. Personally, I believe that they should have permission to <strong>construct unique houses</strong>.&nbsp;</span></p><br>    <p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">The option to construct all <strong>alike buildings in a vicinity&nbsp;</strong>is beneficial for many reasons. In many countries, traditional wisdom dictates that a house is <strong>a reflection of the wealth or social status</strong> of its owner. As a result, the owners of less attractive and less modern houses would feel inferior and less <strong>engaged in conversational exchanges</strong> with their neighbors. This unfortunate problem is likely to cause social isolation and an overall decrease in life satisfaction in the long term</span><span style=\"font-family:Helvetica;\">.</span><span style=\"font-family:Helvetica;\">&nbsp;By contrast, constructing similar houses helps to <strong>develop a sense of community</strong></span><strong><span style=\"font-family:Helvetica;\">&nbsp;</span></strong><strong><span style=\"font-family:Helvetica;\">and unity</span></strong><span style=\"font-family:Helvetica;\">&nbsp;within a residential area. On a government level, since all buildings <strong>share a common design</strong>, the <strong>task of supervising the process of construction</strong> becomes more manageable, ensuring these buildings satisfy <strong>construction safety requirements</strong>.</span></p><br>    <p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">However, I support the view that the <strong>aesthetic design</strong> of unique buildings has far more positive impacts on <strong>the psychology of humans</strong> and a town as a whole. Living in a modern and dynamic environment which is usually <strong>associated with security and comfort</strong> is thought to boost our emotional well-being. Research has shown the correlation between poorly-designed buildings and the risk of <strong>health deterioration</strong> and <strong>academic underachievement</strong>. On a larger scale, the <strong>vivid image</strong> of a town with a unique style attracts foreign tourists to come to visit the town, which <strong>is conducive to</strong> the development of tourism and culture.&nbsp;</span></p><br>    <p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">In conclusion, I concur with the idea that constructing unique houses has more benefits, whereas maintaining <strong>an identical design</strong></span><span style=\"font-family:Helvetica;\">&nbsp;</span><span style=\"font-family:Helvetica;\">for constructing all buildings in a particular area is worth consideration.</span></p><br>    <p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><em><span style=\"font-family:Helvetica;\">(296 words) &mdash; Written by Man Vu</span></em></p><br></div><br><div id=\"_com_1\" language=\"JavaScript\"><br></div>',0,3,14,'2021-06-09 02:26:20'),(5,'IELTS Writing Essay: Artists - Technology','<div style=\"border:solid windowtext 1.0pt;padding:1.0pt 4.0pt 1.0pt 4.0pt;\"><br>    <div style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:16px;font-family:\"Times New Roman\",serif;border:solid windowtext 1.0pt;padding:1.0pt 4.0pt 1.0pt 4.0pt;\'><br>        <p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:16px;font-family:\"Times New Roman\",serif;border:none;padding:0cm;\'><strong><em><span style=\"font-family:Helvetica;color:black;background:white;\">These days people pay more attention to artists (writers, painters and so on) and give less importance to science and technology.</span></em></strong><span style=\"font-family:Helvetica;color:black;\"><br>&nbsp;</span></p><br>        <p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:16px;font-family:\"Times New Roman\",serif;border:none;padding:0cm;\'><strong><em><span style=\"font-family:Helvetica;color:black;background:white;\">To what extent do you agree or disagree?</span></em></strong></p><br>    </div><br>    <p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:16px;font-family:\"Times New Roman\",serif;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; People have different views as to whether arts or science and technology should attract more public attention. While I believe the achievements of artists should be recognized, the significance of science and technology should not be overlooked.</span></p><br>    <p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:16px;font-family:\"Times New Roman\",serif;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;On the one hand, artists acquire positive publicity thanks to their gifts and contributions. Their prominence and unique talents are the reasons why they are usually in a blaze of publicity, allowing them to have beneficial impacts on the mindsets of people. For example, Ho Quang Hieu, a legendary Vietnamese singer and also a philanthropist, who</span><span style=\"font-family:Helvetica;\">&nbsp;</span><span style=\"font-family:Helvetica;\">donated half of his wealth to charity, is a perfect example for this. Without these musicians, singers, and writers, the world would develop into no more than a dull, tedious, and selfish society.&nbsp;</span></p><br>    <p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:16px;font-family:\"Times New Roman\",serif;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;On the other hand, I believe that science and technology are conducive the development of modern applications. Thanks to relentless advances in technology, electronic</span><span style=\"font-family:Helvetica;\">&nbsp;devices such&nbsp;</span><span style=\"font-family:Helvetica;\">as mobile phones, computers, and tablets have assisted business-to-business communication and computerized the mechanism of storing of information. It is clear that the world&rsquo;s population will experience a productivity boost that will result in an overall increase in life satisfaction. In the scientific setting, scientific research is an indispensable part of medical research. For example, the development of robotic surgeons has paved the way for a promising future of flawless surgery. With the advent of all the sophisticated machines above, humans are revolutionizing multiple facets of our life.&nbsp;</span></p><span style=\"font-size:16px;line-height:107%;font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; In conclusion, I concur with the idea that although artists are essential to the society, scientific and technological research is worth investing in as well.</span><br></div><br><div id=\"_com_1\" language=\"JavaScript\"><br></div>',0,4,15,'2021-06-09 02:30:44'),(6,'IELTS Writing Task 2: Master one course vs many courses - Please review! Thanks','<p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:115%;\'><strong><span style=\"font-family:Helvetica;\">University students should develop specialism in <span style=\"color:red;\">one subject&nbsp;</span>rather than learning a wide <span style=\"color:red;\">range of subjects</span>.&nbsp;</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:115%;\'><strong><span style=\"font-family:Helvetica;\">To what extent do you agree or disagree?</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:42.55pt;line-height:115%;\'><span style=\"font-family:Helvetica;\">&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:42.55pt;line-height:115%;\'><span style=\"font-family:Helvetica;\">People have different opinions as to whether college students should achieve the mastery level of one particular course or several courses. In my opinion, while students should be proficient in one subject, they should also excel in other courses if possible.</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:42.55pt;line-height:115%;\'><span style=\"font-family:Helvetica;\">&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:42.55pt;line-height:115%;\'><span style=\"font-family:Helvetica;\">&nbsp;There are clear benefits of having a well-rounded grasp of one subject. One fundamental reason is that college students stand a much higher chance of being employed by employers who seek candidates to solve specific problems for them, thanks to their expertise and prior experience in the relevant fields. From my experience, as a student with hands-on experience in the development of mobile applications, I was hired by Apple to develop mobile apps for them immediately after my freshman year at college. Another reason is that post-secondary students might have careers in the fields they have majored in as their part-time jobs; as a result, not only can they gain real-world experience in the workplace, but they also can subsidize many expenses such as accommodation costs and tuition fees.</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:42.55pt;line-height:115%;\'><span style=\"font-family:Helvetica;\">&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:42.55pt;line-height:115%;\'><span style=\"font-family:Helvetica;\">However, I believe that it is a good idea for them to have a deep understanding of other courses. Due to curriculum design and graduation requirements, students are required to pass all courses to graduate from university. If they are unfortunate and fail to pass the prerequisites, it is likely that they will not advance to the next semester. This will cause a delay in their graduation and incur enormous unnecessary expenses to retake the failed courses. For instance, my uncle usually regrets spending more than five years at university and wasting a lot of money due to failed courses during his time at university.&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:42.55pt;line-height:115%;\'><span style=\"font-family:Helvetica;\">&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:42.55pt;line-height:115%;\'><span style=\"font-family:Helvetica;\">In conclusion, I believe that college students should master one subject to make themselves available to employment opportunities,</span><span style=\"font-family:Helvetica;\">&nbsp;</span><span style=\"font-family:Helvetica;\">whereas</span><span style=\"font-family:Helvetica;\">&nbsp;passing all courses makes university life a lot easier.</span></p>',0,4,15,'2021-06-09 02:31:55'),(7,'IELTS Writing Task 2: Please review - Prison vs education and training','<p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Some people think sending criminals to <span style=\"color:red;\">prison&nbsp;</span>is not an effective way to deal with them. <span style=\"color:red;\">Education and training&nbsp;</span>are better. To what extent do you agree or disagree?</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">People have different opinions as to whether educational measures or imprisonment contributes more to the rehabilitation of criminals. In my opinion, while punitive measures are a better approach to deal with repeat or serious offenders, training sessions would be just enough for petty crimes.</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">On the one hand, sending criminals to correctional institutions acts as a deterrent to the lawbreakers. Fear of incarceration in prison may stop people from committing offenses. For example, upon intending to murder somebody, a murderer aware of the consequences of his or her wrongdoings is likely to think again and become discouraged. Leading a torturous life and losing all their freedom in jailhouses deters offenders who have been rehabilitated from repeatedly breaking the law. Reformed offenders are sent home to rebuild their lives, and hopefully, this punishment will discourage them from similar behavior in the future.&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">On the other hand, I believe that prisoners should receive education or vocational training for their minor crimes for many reasons. Firstly, forcing offenders to make reparation for their crimes such as shoplifting through community service is a feasible way to reform offenders. For example, in Vietnam, shoplifters are required to clean streets and schools, which makes them useful in local communities. Secondly, vocational training is considered conducive to the development of their personal skills and employment skills. Instead of being sent to prison, those convicted of minor offenses may gain hands-on experience through doing community service and become better citizens.</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">In conclusion, I believe that incarceration as a form of punishment is appropriate for serious offenders, whereas forcing to do community service is necessary to reduce petty crimes. &nbsp;&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp;</span></p>',0,5,15,'2021-06-09 02:35:32'),(8,'PLEASE REVIEW MY ESSAY! Financial aid vs advice','<p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:115%;\'><strong><span style=\"font-family:Helvetica;\">Many developing countries require aid from international organisations to develop. Many people think that this aid should be <span style=\"color:red;\">financial</span>, while others think that practical aid and <span style=\"color:red;\">advice</span> are more useful.&nbsp;</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:115%;\'><strong><span style=\"font-family:Helvetica;\">Discuss both views and give your own opinion.</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:115%;\'><strong><span style=\"font-family:Helvetica;\">&nbsp;</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:115%;\'><strong><span style=\"font-family:Helvetica;\">Planning</span></strong><strong><span style=\"font-family:Helvetica;\">:&nbsp;</span></strong></p><br><ol style=\"list-style-type: decimal;margin-left:44px;\"><br>    <li><strong><span style=\"font-family:Helvetica;\">Advantages of financial aid&nbsp;</span></strong></li><br></ol><br><ul style=\"list-style-type: undefined;margin-left:32.55px;\"><br>    <li><span style=\"font-family:Helvetica;\">Solve</span><span style=\"font-family:Helvetica;\">&nbsp;</span><span style=\"font-family:Helvetica;\">poverty, hunger, and water shortage.</span></li><br>    <li><span style=\"font-family:Helvetica;\">Cutbacks on crime and make it possible to execute development plans&nbsp;</span></li><br>    <li><span style=\"font-family:Helvetica;\">Enhance basic infrastructures and community facilities like roads or hospitals&nbsp;</span></li><br></ul><br><ol style=\"list-style-type: undefined;margin-left:44px;\"><br>    <li><strong><span style=\"font-family:Helvetica;\">Advantages&nbsp;</span></strong><strong><span style=\"font-family:Helvetica;\">of advice</span></strong></li><br></ol><br><ul style=\"list-style-type: undefined;margin-left:62px;\"><br>    <li><span style=\"font-family:Helvetica;\">Draw out plans that could be carried out in the long term</span></li><br>    <li><span style=\"font-family:Helvetica;\">Help countries that are disoriented in terms of development plans to become oriented</span></li><br></ul><br><ol style=\"list-style-type: undefined;margin-left:44px;\"><br>    <li><strong><span style=\"font-family:Helvetica;\">My opinion&nbsp;</span></strong></li><br></ol><br><ul style=\"list-style-type: undefined;margin-left:62px;\"><br>    <li><span style=\"font-family:Helvetica;\">Financial assistance will not fall into the hands of corrupt politicians who use it to serve their own interests&nbsp;</span></li><br>    <li><span style=\"font-family:Helvetica;\">Governments received consultation will know how to lead their citizens to develop their countries properly</span></li><br></ul><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:115%;\'><strong><span style=\"font-family:Helvetica;\">Essay</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;</span></strong><span style=\"font-family:Helvetica;\">Some people believe that multinational companies should provide financial assistance to underdeveloped nations to help them thrive, whereas other people argue that consultation would be more beneficial to those countries. Personally, I strongly agree that assistance in the form of advice would outperform the monetary aid.</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; Advocates of the former view believe that monetary aid may help impoverished countries to address existing issues at a national level. Those budgets might address the physiological needs of their citizens, such as eliminating starvation and improving the standard of living. As the livelihood of citizens is improved, and poverty is eradicated, there will a noticeable reduction in the number of crimes. In a similar way, if the financial support is expended on the betterment of public infrastructure, many people will benefit from it. In Vietnam, for example, the fact that the government spends international aid on upgrading the quality of hospitals and schools results in the majority of Vietnam&rsquo;s population reporting an overall increase in life satisfaction.&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;However</span><span style=\"font-family:Helvetica;\">, I support the view that</span><span style=\"font-family:Helvetica;\">&nbsp;holding consultations is conducive to the long-term development of poverty-stricken nations. In fact, there are some countries which are disoriented in terms of their development plans. Giving advice would help the governments of those countries to become clear about their plans, leading to proper execution. it is likely that financial assistance may fall into the hands of corrupt politicians who will use the money to serve their own purposes and interests. For instance, a notoriously infamous Vietnamese politician, Nguyen Van A, keeping millions of dollars received from Microsoft to support poor families in remote areas for his private use, got caught and sentenced to life imprisonment. &nbsp; &nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; In conclusion, while there are clear benefits of either financial aid or advice, I hold a view that the advice solution would have an even greater impact on needy countries in reality.</span></p>',0,5,15,'2021-06-09 02:37:05'),(9,'PLEASE REVIEW MY ESSAY! Literature and History','<p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Some people believe that it is more important to teach children the <span style=\"color:red;\">literature and history</span> of their <span style=\"color:red;\">own country</span>, rather than the literature and history of <span style=\"color:red;\">other countries</span>. To what extent do you agree or disagree?</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;color:black;background:white;\">Planning:&nbsp;</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;color:black;background:white;\">Introduction:&nbsp;</span></strong><span style=\"font-family:Helvetica;color:black;background:white;\">Paraphrase + My instinctive/intuitive answer &ndash; learn about their country&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;color:black;background:white;\">Body 1:&nbsp;</span></strong><span style=\"font-family:Helvetica;color:black;background:white;\">&nbsp;</span></p><br><ul style=\"list-style-type: undefined;\"><br>    <li><span style=\"font-family:Helvetica;background:white;\">Children begin to develop a sense of <strong>identity</strong> &lt;= more interested in learning about their <u>(local hometown, ethos and ideas, culture, and history)</u>&nbsp;</span></li><br>    <li><strong><span style=\"font-family:Helvetica;color:black;background:white;\">Parents&rsquo;</span></strong><span style=\"font-family:Helvetica;color:black;background:white;\">&nbsp;side &lt;= appealing to them &lt;= parents help their children with their schoolwork &lt;= use the same books and historical events&nbsp;</span></li><br>    <li><span style=\"font-family:Helvetica;\">Example: children learn Shakespeare just as their parents did =&gt; educational continuity across the generations&nbsp;</span></li><br>    <li><span style=\"font-family:Helvetica;\">Narrower teaching scope for educators =&gt; curriculum design is easier and more manageable&nbsp;</span></li><br></ul><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Body 2:&nbsp;</span></strong></p><br><ul style=\"list-style-type: undefined;\"><br>    <li><span style=\"font-family:Helvetica;\">Global events and foreign events =&gt; confusion and difficulty for school pupils&nbsp;</span></li><br>    <li><span style=\"font-family:Helvetica;\">Example: no point in presenting Russian or Chinese history to Vietnamese high school students who have not studied their history in detail&nbsp;</span></li><br>    <li><span style=\"font-family:Helvetica;\">Any exposure to international literature =&gt; requires the use of translations or proficiency in foreign languages =&gt; young people at primary or secondary schools not ready for such complications&nbsp;</span></li><br></ul><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Conclusion:&nbsp;</span></strong><span style=\"font-family:Helvetica;\">rephrase the introduction&nbsp;</span></p><br><p><strong><span style=\"font-size:16px;font-family:Helvetica;\"><br>&nbsp;</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;\'><strong><span style=\"font-family:Helvetica;\">&nbsp;</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Essay</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;</span></strong><span style=\"font-family:Helvetica;\">People have different opinions as to whether national or global literature and history should <strong>be incorporated in</strong> the elementary and secondary <strong>school curriculum</strong>. Personally, I believe that children reap more benefits from learning about their country.&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;One fundamental reason is children might enjoy studying different aspects of their hometown, such as <strong>the ethos of sharing and caring</strong>, culture, and history. As a result, they <strong>begin to develop a sense of identity and patriotism</strong>. From the perspective of parents, the approach may be more appealing to them because their children learn the same books and historical events <strong>just as they did</strong>, which means that it is easier for the parents to help their children with schoolwork, and there is <strong>an educational continuity across the generations</strong>. The last reason is <strong>an emphasis on</strong> the teaching of local history and literature makes <strong>curriculum design</strong> a more manageable task and gives <strong>educators</strong> a narrower <strong>teaching scope</strong>.&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;By contrast, there are several reasons why foreign novels and global events may be unsuitable for people at a young age. The main reason is they are likely to cause lots of <strong>unnecessary confusion and difficulty</strong> for <strong>school pupils</strong>. For example, I believe there is no point in <strong>presenting</strong> Chinese history <strong>to</strong> young Vietnamese students who have no idea about the history of their country in detail. Another reason is that <strong>any exposure to</strong> international literature <strong>requires</strong> the translation of foreign textbooks and proficiency in foreign languages. It is clear that school pupils are <strong>not ready for such complications</strong>.&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;In conclusion, I concur with the idea that the teaching of foreign literature and history is <strong>unnecessary for</strong> students in primary and secondary schools, whereas it is a better idea to <strong>ground them in</strong> the local culture instead.&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><em><span style=\"font-family:Helvetica;\">&nbsp;</span></em></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><em><span style=\"font-family:Helvetica;\">(289 words, band 8+) &mdash; Written by Man Vu</span></em></p>',0,5,15,'2021-06-09 02:38:04'),(10,'Review my essay please! Attend College - Why','<p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-align:justify;text-indent:2.0cm;\'><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">It is true that higher education plays a pivotal role in our life. In my opinion, people go to post-secondary institutions because of the society and family&rsquo;s expectations</span><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">&nbsp;and</span><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">&nbsp;a decisive advantage in the job market.</span></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-align:justify;text-indent:2.0cm;\'><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">The fact that lots of high school graduates go on to take college is attributed to their family&rsquo;s expectations. In many countries, traditional thinking dictates that university degree is associated with a high level of knowledge and intelligence. Hence, students graduating from high school are usually under an enormous amount of pressure from their parents to pursue tertiary education. In society, more respect and recognition tend to gravitate towards university degree holders rather than non-degree ones. For example, university students who exhibit spectacular academic performance are entitled to free use of public services and facilities such as subway or open gym.&nbsp;</span></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-align:justify;text-indent:2.0cm;\'><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">It is understandable that the current job market is incredibly competitive. A large number of people regardless of educational background are applying for the same position</span><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">,</span><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">&nbsp;making the cut-off range extremely high. This means those candidates who fail to demonstrate either their university degree or sound knowledge in the field are less competitive and thus unlikely to get</span><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">&nbsp;</span><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">the</span><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">&nbsp;job offer</span><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">s</span><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">. Furthermore, some professions like medicine requiring to have license to be allowed to work. Without any relevant certificate, it is considered illegal to be either employed or self-employed. &nbsp;</span></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-align:justify;text-indent:2.0cm;\'><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">In conclusion, there are many reasons why people choose to take post-secondary education from employment opportunities to the expectations of our parents and society.</span></p>',0,5,13,'2021-06-09 02:39:27'),(11,'Review my essay please: Book vs Experience','<p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-align:justify;\'><strong><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:black;\">Topic: <em>It has been said, &quot;Not everything that is learned is contained in books.&quot;&nbsp;</em></span></strong><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:red;\">Compare and contrast</span></em></strong><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:black;\">&nbsp;knowledge gained from&nbsp;</span></em></strong><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:red;\">experience&nbsp;</span></em></strong><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:black;\">with knowledge gained from&nbsp;</span></em></strong><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:red;\">books</span></em></strong><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:black;\">.</span></em></strong></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-align:justify;\'><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:black;\">In your opinion, which source is&nbsp;</span></em></strong><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:red;\">more important</span></em></strong><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:black;\">?&nbsp;</span></em></strong><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:red;\">Why</span></em></strong><strong><em><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;color:black;\">?</span></em></strong></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><strong><span style=\"font-family:Helvetica;\">Planning:</span></strong></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><strong><span style=\"font-family:Helvetica;\">Similarity</span></strong><span style=\"font-family:Helvetica;\">:&nbsp;</span></p><br><div style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><br>    <ul style=\"margin-bottom:0cm;list-style-type: undefined;\"><br>        <li style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><span style=\"font-family:Helvetica;\">Both are essential to life, personal and career development -&gt; to be successful</span></li><br>    </ul><br></div><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><strong><span style=\"font-family:Helvetica;\">Difference</span></strong><span style=\"font-family:Helvetica;\">:&nbsp;</span></p><br><div style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><br>    <ul style=\"margin-bottom:0cm;list-style-type: undefined;\"><br>        <li style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><span style=\"font-family:Helvetica;\">Books are theoretical while experience is practical -&gt; theoretical are not painful to learn while practical is -&gt; in real life, we learn after we are tested&nbsp;</span></li><br>    </ul><br></div><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:107%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><strong><span style=\"font-family:Helvetica;\">Both are equally important:</span></strong></p><br><ul style=\"list-style-type: undefined;\"><br>    <li><span style=\"font-family:Helvetica;\">Books are supplement to experience -&gt; execution is more accurate&nbsp;</span></li><br>    <li><span style=\"font-family:Helvetica;\">Without books -&gt; execution would be flawed -&gt; eventually catastrophic&nbsp;</span></li><br>    <li><span style=\"font-family:Helvetica;\">The other way round, without books, we just hold an enormous of useless knowledge&nbsp;</span></li><br></ul><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><strong><span style=\"font-family:Helvetica;\">Essay</span></strong></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;\'><span style=\"font-family:Helvetica;\">Some people believe that knowledge could be learned from many sources like real life experience other than books. In my opinion, although there are some similarities and differences between both methods of knowledge acquisition, they are of equal importance because they are a supplement to each other.&nbsp;</span></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;\'><span style=\"font-family:Helvetica;\">It is true that there are similarities and differences between lessons learned from books and hands-on experience. Admittedly, knowledge is a key to success and freedom, so both methods of learning either through books or experience are essential to the development of our careers and lives. The unique distinction between the two ways of acquiring knowledge is while learning theoretical knowledge from books is likely to be more of a less costly and painful way to undergo, the other way requires a considerate amount of effort, time, and money. However, experience learners tend to be more confident than book learners in terms of tackling real world problems.&nbsp;</span></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;\'><span style=\"font-family:Helvetica;\">My&nbsp;</span><span style=\"font-family:Helvetica;\">personal view is that books are indispensable for real experience, and vice versa. On the one hand, many people seek to indulge in books to acquire theoretical knowledge in aid of their execution, helping them become more accurate decision makers. Without the help of the type of knowledge, they may find them hard to execute their tasks properly and be less confident when it comes to decision making, eventually causing their productivity to drop down. Those who have learned an enormous deal of knowledge from books without any hands-on experience are unlikely to produce any real products that have tremendous benefits on the lives of others.</span></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;\'><span style=\"font-family:Helvetica;\">In conclusion, while learning from either books or experience are similar and different to some extent, they are supplementary to each other and thus equally essential from my point of view.</span></p>',0,3,11,'2021-06-09 02:40:54'),(12,'Environment - Governments vs Individuals','<p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><em><span style=\"font-family:Helvetica;color:black;background:white;\">Explain some of the ways in which humans are damaging the environment. What can governments do to address these problems? What can individual people do?</span></em></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Planning:&nbsp;</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Problems:&nbsp;</span></strong></p><br><ul style=\"list-style-type: undefined;\"><br>    <li><strong><span style=\"font-family:Helvetica;\">Air pollution</span></strong><span style=\"font-family:Helvetica;\">: exhaust fumes released from industrial factories and vehicles (high volumes of traffic)</span></li><br>    <li><strong><span style=\"font-family:Helvetica;\">Household waste</span></strong><span style=\"font-family:Helvetica;\">: People throw away plastic materials and recycling has not been yet fully encouraged&nbsp;</span></li><br></ul><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Governments:</span></strong></p><br><ul style=\"list-style-type: undefined;\"><br>    <li><strong><span style=\"font-family:Helvetica;\">1&nbsp;</span></strong><span style=\"font-family:Helvetica;\">Put education in the center of environmental campaigns =&gt; encourage their citizens to obey</span></li><br>    <li><strong><span style=\"font-family:Helvetica;\">1&nbsp;</span></strong><span style=\"font-family:Helvetica;\">Create stricter regulations and force every individual must follow&nbsp;</span></li><br>    <li><strong><span style=\"font-family:Helvetica;\">1&nbsp;</span></strong><span style=\"font-family:Helvetica;\">Failure to adhere to law would result in imprisonment, deterrent</span></li><br>    <li><strong><s><span style=\"font-family:Helvetica;\">2&nbsp;</span></s></strong><s><span style=\"font-family:Helvetica;\">Relocate industrial factories to rural areas and <strong>2</strong> impose higher taxes on private vehicles to encourage public vehicles</span></s></li><br></ul><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Individuals:</span></strong></p><br><ul style=\"list-style-type: undefined;\"><br>    <li><strong><span style=\"font-family:Helvetica;\">1&nbsp;</span></strong><span style=\"font-family:Helvetica;\">Have better environmental awareness =&gt; <strong>2</strong> use biodegradeable products and &nbsp;<strong>2&nbsp;</strong>disposing their wastes more responsibly&nbsp;</span></li><br>    <li><strong><span style=\"font-family:Helvetica;\">1&nbsp;</span></strong><span style=\"font-family:Helvetica;\">Be responsible citizens by categorizing waste from homes&nbsp;</span></li><br>    <li><strong><span style=\"font-family:Helvetica;\">3&nbsp;</span></strong><span style=\"font-family:Helvetica;\">Use public transports instead of private cars&nbsp;</span></li><br></ul><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">Essay</span></strong></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><strong><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;</span></strong><span style=\"font-family:Helvetica;\">This essay will discuss two environmental problems, namely air pollution and household waste. In my opinion, there are measures that both governments and individuals should take to reduce the problems.&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;There are many sources that make air pollution worse. Due to high volumes of traffic and many industrial factories, large quantities of exhaust fumes are released from cars and factories into the atmosphere, making the air more polluted. Another source is household waste which has not yet</span><span style=\"font-family:Helvetica;\">&nbsp;been</span><span style=\"font-family:Helvetica;\">&nbsp;fully recycled. The overuse of plastic material has created an enormous amount of non-recyclable waste and overwhelmed recycling campaigns.</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;Governments should take action to mitigate the issues and protect the environment. First, the government should put education in the center of environmental campaigns, which would encourage their citizens to obey the rules. Second, governments could create stricter regulations and force every individual to follow them. Failure to adhere to the laws would result in prison sentences, which acts as a deterrent to lawbreakers. For example, they could impose heavy fines on those who do not categorize their waste from homes and imprison repeat offenders. &nbsp; &nbsp;&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;However, every individual should also be responsible for their day-to-day actions and have environmental awareness. As they are better aware of environmental problems, they will move from using plastic to biodegradable products; as a result, they will dispose of their wastes more responsibly. In addition, every person using public vehicles such as buses as a means of transport instead of private cars would reduce large amounts of gases discharged into the air, which is conducive to environmental protection &nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><span style=\"font-family:Helvetica;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;In conclusion, I believe although two most pressing issues facing us today are polluted air and waste from homes, there are many solutions that the government and citizens could do to make a clean and waste-free environment.&nbsp;</span></p><br><p style=\'margin:0cm;font-size:16px;font-family:\"Calibri\",sans-serif;line-height:150%;\'><em><span style=\"font-family:Helvetica;\">(296 words)&nbsp;</span></em><em><span style=\"font-family:Helvetica;\">&mdash;</span></em><em><span style=\"font-family:Helvetica;\">&nbsp;Written by Man Vu</span></em></p>',0,3,15,'2021-06-09 02:51:08'),(13,'Band 8 Essay: Computer - Library','<p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:115%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><strong><span style=\"font-size:16px;line-height:115%;font-family:Helvetica;\">Maintaining public libraries is a waste of money since there is computer technology.&nbsp;</span></strong></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:115%;font-size:15px;font-family:\"Calibri\",sans-serif;\'><strong><span style=\"font-size:16px;line-height:115%;font-family:Helvetica;\">To what extent do you agree or disagree?</span></strong></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;\'><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">In the past few years, the emergence of computer technology has undoubtedly revolutionized the method of storing information. While many people believe that spending money on the upkeep of public libraries is wasteful, I agree that equal amounts should be diverted to enhancing the computer capability and traditional libraries.</span></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;\'><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">From a technological perspective, allocating a portion of tax revenue for upgrading the computer can bring heaps of benefits. Firstly, the speed of latest technological devices like computers, tablets, and smart phones is incredibly fast, which makes a vast contribution to helping people to access digitized data almost instantly. Secondly, the endurance and longevity of the data are endless, as it is stored in the&rdquo; cloud&rdquo;, another name for internet-based storage, allowing people to file books in their electronic gadgets without caring about them being wet or damaged. Last but not least, the most important characteristic of such data is its mobility. This offers book readers conveniences and feasibility to get access to their archive with only one-click of the mouse or one-touch of the screen</span></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;\'><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">However, I would argue that the significance of traditional libraries cannot be undervalued. The primary reason for this is they do provide a study environment for students. By this I mean they can have face-to-face interaction with each other, which meliorates their verbal communication skills, such as social interaction, public speaking, and relationship establishment. These skills people may not acquire in the online learning mode. Moreover, there is an array of data that has not yet been digitized and the only way to get access to them is going to the libraries. Also, those who find technological advancements hard to follow may seek to indulge in their favorite books lent by the public libraries.</span></p><br><p style=\'margin-top:0cm;margin-right:0cm;margin-bottom:8.0pt;margin-left:0cm;line-height:150%;font-size:15px;font-family:\"Calibri\",sans-serif;text-indent:36.0pt;\'><span style=\"font-size:16px;line-height:150%;font-family:Helvetica;\">In conclusion, as I mentioned above, while the modern technology enables features like ease of use and access, traditional libraries provide an educational place for many students and citizens. Therefore, both should be maintained and upgraded to reap the benefits.</span></p>',0,3,15,'2021-06-09 02:51:56'),(14,'Test thread for capstone project','Test description<br>Test description<br>Test description<br>Test description<br>Test description',0,2,4,'2021-06-10 05:05:11');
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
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
) ENGINE=InnoDB AUTO_INCREMENT=80 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question`
--

LOCK TABLES `question` WRITE;
/*!40000 ALTER TABLE `question` DISABLE KEYS */;
INSERT INTO `question` (`question_id`, `type_id`, `instruction_id`, `is_active`, `paragraph_title`, `question`) VALUES (1,1,1,1,NULL,'I felt an _______ with the writer from his descriptions of a world that seemed to have a great deal in common with my own.'),(2,1,1,1,NULL,'We\'d all been at school together for 12 years and at our leaving celebrations we _______ eternal friendship.'),(3,1,1,1,NULL,'One of the most powerful pressure groups in the country is the road and car _______, which opposes any legislation that will increase taxes specifically for them.'),(4,1,1,1,NULL,'Take care that your love for him doesn\'t _______ your judgement.'),(5,1,1,1,NULL,'Do you have any figures showing the _______ of left-handedness is in the general population?'),(6,1,1,1,NULL,'In her speech the Prime Minister _______ tribute to the valuable contributions to society made by voluntary organisations.'),(7,1,1,1,NULL,'The weather is going to change soon. I can feel it in my _______ .'),(8,1,1,1,NULL,'There is a very strong movement now against _______ sports like hunting or shooting.'),(9,1,1,1,NULL,'Maria and Jean had a _______ romance. they met and married within two months.'),(10,1,1,1,NULL,'The boys ran out of the old man\'s garden when he _______ his fist and shook his stick at them.'),(11,1,1,1,NULL,'In the course of his long life in business George G. Matthews _______ a substantial fortune.'),(12,1,1,1,NULL,'Ever year many small companies get _______ up by large multinationals.'),(13,1,1,1,NULL,'Why not buy the dress on ______  then you can take it back if it doesn\'t fit your mother.'),(14,1,1,1,NULL,'I\'m looking forward to meeting your new boss. you\'ve been _______ his praises ever since he arrived.'),(15,1,1,1,NULL,'Although the twins look identical, they have widely _______ opinions on almost every topic under the sun.'),(16,1,1,1,NULL,'Anyone who lies under oath will be charged with _______ the course of justice.'),(17,1,1,1,NULL,'James never really broke the rules but he did _______ them a little bit when it suited him.'),(18,1,1,1,NULL,'The recently discovered documents _______ credence to Professor Vaughan\'s interpretation of events.'),(19,1,1,1,NULL,'If you say you\'d like _______ of cream on you\'re your strawberries then you don\'t want very much cream.'),(20,1,1,1,NULL,'The princess\'s nanny\'s autobiography really gives the _______ on life among the royals.'),(21,1,1,1,NULL,'It\'s as if that silly argument we had has driven a _______ between us and we\'ve lost all our old closeness.'),(22,1,1,1,NULL,'The nuclear industry _______  most of the country\'s electrical power.'),(23,1,1,1,NULL,'The government is doing all it can to _______ war on dangerous driving.'),(24,1,1,1,NULL,'Most critics praise that actor\'s work but I think he\'s rather _______.'),(25,1,1,1,NULL,'I\'m afraid we got our _______ crossed. I thought my husband would be picking up the children and he thought I was doing it.'),(26,1,1,1,NULL,'The country has few natural resources and its economy has been _______ for some time now.'),(27,1,1,1,NULL,'It was so hot in the restaurant that, after half an hour, we were all starting to _______ .'),(28,1,1,1,NULL,'My sister likes wearing tight tops and close-fitting dresses but I prefer _______;  sweaters and jeans.'),(29,1,1,1,NULL,'Serena is still  _______  ignorant of the fact that she is about to be made redundant.'),(30,1,1,1,NULL,'The book _______ to a number of interesting research studies which I would really like to find out more about.'),(31,1,1,1,NULL,'_______  to popular belief, Pluto is not a planet.'),(32,1,1,1,NULL,'I\'m afraid that argument really doesn\'t hold _______ '),(33,1,1,1,NULL,'The children\'s interest in playing the game soon _______'),(34,1,1,1,NULL,'I don\'t think Paul will ever get married. he\'s the stereotypical _______ bachelor.'),(35,1,1,1,NULL,'Sources in France suggested that further _______ would be needed before they would agree to a deal.'),(36,1,1,1,NULL,'I\'m sure I was invited to join the committee as the _______ woman.'),(37,1,1,1,NULL,'Unfortunately, his report doesn\'t _______ with what we\'ve learnt from other sources.'),(38,1,1,1,NULL,'A great deal can be _______ about the composer\'s state of mind from his works at this period.'),(39,1,1,1,NULL,'What do you _______ as the main issues affecting the situation?'),(40,1,1,1,NULL,'All sides have to accept that the arbitrator\'s decision will be _______'),(41,1,1,1,NULL,'Sometimes a pension can provide you with a _______ sum on retirement as well as or instead of a monthly income.'),(42,1,1,1,NULL,'It was a close _______ but we just made it to the airport on time for our flight.'),(43,1,1,1,NULL,'I\'d like to _______ my argument with an anecdote whose significance will soon become apparent.'),(44,1,1,1,NULL,'The UN has called for an immediate _______ of hostilities.'),(45,1,1,1,NULL,'Not many people are good at assessing their own abilities and Mark must be _______ for recognising that he would never become a great musician.'),(46,1,1,1,NULL,'The _______ of things was that he was sacked from a job that he had held for over twenty years.'),(47,1,1,1,NULL,'It\'s always nice to see Bella. she\'s such a _______ of sunshine.'),(48,1,1,1,NULL,'Tamara has set her _______ on becoming a ballet-dancer.'),(49,1,1,1,NULL,'After the football match the crowds _______ out of the stadium into  the nearest bars and cafes.'),(50,1,1,1,NULL,'Marlene is quite _______ - I don\'t know she manages to fit everything in.'),(51,2,3,1,NULL,'1.  The employment crisis is {1} that it is affecting one in four people.<br><br>2.    {1} torrential rain is rare in this part of the world.<br><br>3.  I didn\'t have a problem with the new manager\'s ideas as {1} , but I disliked some of his mannerisms.'),(52,2,3,1,NULL,'1.  Tom is bound to get a real wake up {1} when he enters the world of work after being closeted in the university for the last seven years.<br><br>2.  Many young men answered the {1} to arms and signed up as soon as war was declared.<br><br>3.  That car nearly drove into us, it was a really close {1} .'),(53,2,3,1,NULL,'1.  You’d be {1} off if you put some money aside every month.<br><br>2.  The guidelines for the office’s policy on {1} practice are displayed in the folder.<br><br>3.  Come on! You need to put your {1} foot forward if you want to make it to the summit!'),(54,2,3,1,NULL,'1.  It isn’t {1} why she changed her mind at the last minute.<br><br>2.  The intravenous solution was a {1} , blue liquid.<br><br>3.  Sheila decided to {1} out the drawers of her desk.'),(55,2,3,1,NULL,'1.  The president promised to take no {1} measures in order to improve the company’s productivity.<br><br>2.  The forest looked eerie in the {1} light.<br><br>3.  The top {1} of the statue was knocked down, while the base remains.'),(56,2,3,1,NULL,'1.  Today’s crossword puzzle will definitely exercise your {1} matter!<br><br>2.  What the government intends to do to solve the problem is still a {1} area.<br><br>3.  Although aging populations are often associated with poor economic growth, the {1} economy provides business opportunities not only in care provision, but also in recreational activities catering for the elderly.'),(57,2,3,1,NULL,'1.  The teacher would not {1} for the pupils’ unruly behaviour.<br><br>2.  The union leader promised to {1} his ground with regards to the proposed job cuts.<br><br>3.  The locals made a {1} against the plans for a new by-pass through the country park.'),(58,2,10,1,NULL,'Across the centuries, people’s daily lives {1} <b>(continually transform)</b> by innovation. One of the most obvious characteristics of the 20th century was the rapid growth of technology, with individual quality of life {2} <b>(improve)</b> immeasurably as a result. Basic labour-saving appliances such as washing machines, refrigerators and freezers were commonplace in the home by the 1960s and the demand for these and other ‘white goods’ {3} <b>(further stimulate)</b> by the availability of cheap electricity and noticeable increases in personal wealth during that decade.<br><br>Personal computers first made their appearance in the home in the 1970s, but surely few people {4} <b>(be able to)</b> imagine then that the home computer could evolve into the super-fast, super-sleek machines of today. Nor could they {5} <b>(even think)</b> that handheld mobile gadgets would {6} <b>(use constantly)</b> by all of us, in our desperation to keep up with everything from office correspondence to world news.<br><br>So what lies ahead of us? By 2025, will we {7} <b>(embrace)</b> even more sophisticated technological aids – or will the world’s resources {8} <b>(deplete)</b> by mankind to such an extent that there will be insufficient electricity to support these advances? Only time will tell.'),(59,2,12,1,NULL,'1. On our _______ we were greeted by the head of the department. <b>(ARRIVE)</b><br>2. He bowed to us with elaborate _______ <b>(COURTEOUS)</b><br>3. A person with an _______ complex is generally quite shy. <b>(INFERIOR)</b><br>4. This has been an unusually _______ remark for you. <b>(COMPLIMENT)</b><br>5. The injured men were carried to the ambulance on _______ <b>(STRETCH)</b><br>6. Do you happen to know the _______ of Ben Nevis ? <b>(HIGH)</b><br>7. It is amazing how _______ she looks at her age! <b>(YOUTH)</b><br>8. We had an _______ day boating on the lake. <b>(ENJOY)</b><br>9. Snow lasts longer in _______ regions. <b>(MOUNTAIN)</b><br>10. He proved so stubborn that it seemed _______ to me to insist. <b>(POINT)</b><br>'),(60,2,13,1,NULL,'Ask anyone to name the most famous detective in the world, and nine out of ten people will say ‘Sherlock Holmes’. This celebrated fictional sleuth was the	<b>(1)</b>_______________ of Arthur Conan Doyle, a doctor turned writer, <b>(2)</b>_______________ many other works are now largely forgotten.<br>The hawk-eyed Sherlock and his loyal companion, Doctor Watson, first appeared in 1887 and delighted and fascinated readers, making Doyle a very wealthy man. Eventually, however, Doyle became bored with Holmes and killed him <b>(3)</b>_______________ as he and his arch enemy, Moriarty, locked in mortal combat, plunged to their <b>(4)</b>_______________ in the Reichenbach Falls, the Swiss Alps. <b>(5)</b>_______________ was the public outcry that Doyle was forced to revive Sherlock Homes and he <b>(6)</b>_______________ in 1901 in the ‘Adventure of the Empty House’. The Sherlock Holmes stories have never been out of fashion and films and TV have <b>(7)</b>_______________ to the reputation of the sleuth.<br>Now there is an interesting new development in the Sherlock Holmes phenomenon. Anthony Horrowitz, a respected novelist, has written a <b>(8)</b>_______________ to the Holmes stories. Horrowitz sets his novel The House of Silk in 1890 and takes us back into the London of fog and gas-lamps and horse-drawn carriages. Horrowitz believes that he has done <b>(9)</b>_______________ to Sherlock Holmes and his creator. In fact, he maintains that he could <b>(10)</b>_______________ feel Conan Doyle standing beside him as he wrote, encouraging him and giving his approval.'),(64,3,14,1,NULL,'<div><br><h3>Is it Art?</h3><br><br><strong>Corinne</strong><br><br>Art is the result of an artist using her or his skill or creative imagination for a creative purpose, to give pleasure to the viewer through its aesthetic qualities, or to get a reaction from the audience to a wider more significant issue outside of the work of art itself. That work of art might be a painting, a sculpture, an installation of some kind or an example from the performing arts like dance or mime. I think we sometimes get bogged down by the notion of \'skill\'. For many in the anti modern art camp, there needs to be evidence of the artist\'s craft on show before the work is taken seriously and can merit the term \'art\', be it intricate drawing skills, expert use of form or an artist\'s eye for colour. I\'m not suggesting that an artist need not have these credentials but hand in hand with craft is, as I said earlier, creative imagination, the ability to see the value or beauty of something unremarkable which would often go unnoticed by the untrained eye. Much of modern art I think possesses this second quality which is why I often leave an exhibition of modern art feeling that I\'ve had the chance to reflect on something that I wouldn\'t normally have given the time of day to. The art has engaged me, has had an impact, made me think about something in a way that I wouldn\'t have thought about before. <br><br><strong>Michael</strong><br><br>I would certainly call myself an art enthusiast and have been for many years and in my opinion the modern art world is full of second-rate junk which most of us, if we were being totally honest, would agree a 4-year-old child could do. The idea that a slept-in bed such as that \'produced\' by Tracy Emin or many of the pieces by Damien Hirst and his ilk are works of art is hard to justify as is the huge price tag that accompanies their work. I find it particularly galling when extremely talented people out there who have spent years honing their skills and learning the craft of drawing or painting are completely ignored. What\'s more, one of the dangers of this kind of \'art\' is that it serves to alienate the mass of the population from the visual arts. The man in the street viewing one of these pieces is left thinking the world of modern art has no value; worse still, that he lacks the intellectual ability to understand the meaning of the piece when in fact there is little to interpret. Thankfully, one or two great artists make it through, but I\'m afraid many are lost amongst the deluge of dross the art-world deems \'art\'. For me, the first measure of the worth of an artist must be the degree of skill exhibited in the work or at the very least a pedigree of fine art preceeding any more abstract pieces produced by the artist such as was the case with Picasso.<br><br><strong>Robert</strong><br><br>The idea that modern art is some kind of mass deception and that all modern artists are talentless fraudsters just doesn\'t hold water. And I\'m not talking here about the painters who for centuries have made a living out of copying works of art and selling them on as originals. I\'m talking about abstract art and the idea that the great art collectors such as the Saatchis or Rockefellas and the great museums of art around the world, would somehow allow themselves to be duped into paying a fortune for an abstract painting or sculpture. Are these artists really tricking these people into paying huge sums of money for something worthless? Of course not. Though some of these works may not appear to the layman as having any artistic merit, neither did the great impressionists or the more abstract works of Picasso or Rothko when they were first exhibited. In the same way that great poetry can speak to us in a way that prose never can, abstract art can engage with the audience in more subtle and effective ways than is the case with art of a more realistic nature. So, they may get their fingers burnt now and again but I don\'t think the Saatchis will be cursing the day they spent huge sums on works of abstract art. Quite the opposite in fact and in the process of making a canny investment they have helped further raise the profile of some of our great modern artists.<br><br><strong>Janet</strong><br><br>Here we go again: the media are once more up in arms about the latest \'is it art\' shock-horror editorials following the latest Turner Prize shortlisting. When will they learn? For decades art in many forms has moved away from realism and towards abstraction. Ever since the invention and popularisation of photography, art has had to reinvent itself. Patrons who wanted a perfect representation of themselves no longer needed to turn to the artist. Artists started to struggle with the challenge of catching the essence of the thing depicted rather than simply its external appearance. Abstract artists try to convey a pure idea, not the exact replica of the subject concerned. It\'s true that some works of art are so obscure that you may need to read up on the theory behind the creation, which is usually helpfully supplied in art galleries. But this isn\'t always necessary. Take Guernica by Picasso. To get a full understanding of this painting it could be argued the audience needs to appreciate the historical context, the bombing of the Basque city during the Spanish Civil War. It would also probably help to have a good understanding of the techniques of abstraction that Picasso had used to create the effect. However, I think most people viewing this masterpiece would be struck by the horror it depicts even without this background knowledge. And I would argue it is the effect of this abstraction that adds to the impact on us compared to a realistic portrayal of such a scene.<br><br></div>'),(66,2,21,1,'THE GREATEST ICE-SKATING COMEDIAN EVER','Werner Groebli was undoubtedly ONE of the most famous ice-skating comedians of all time. But even to his many fans the name will mean nothing. They knew him as Frick – from the ice-skating partnership Frick and Frack – a skater with an outstanding ability to combine complex skills with zany and contorted body positions that often had audiences {1} stitches. Good {2} to be Swiss junior skating champion, Groebli nevertheless got more {3} of fooling around, ridiculing, as he put {4} , ‘the pomposity of professional skaters’.<br><br>Frick and Frack were praised for their grace, comic timing and daring acrobatics. {5} than depending on falls or costumes to get laughs, the duo were celebrated for taking the traditional elements of figure skating and distorting them into amazing feats that left audiences enthralled. One crowd favourite involved Frack throwing Frick an invisible rope, {6} which point he would slowly glide forward as though {7} pulled. {8} was ‘the farmer’, in which the duo would skate as if sitting on a bouncing tractor seat.'),(68,1,27,1,NULL,'Wait a moment – the document you need is _____ about here somewhere.'),(69,1,27,1,NULL,'I think we should stop the car and let the children _____ around for a bit.'),(70,1,27,1,NULL,'The room looks different. Have you _____ the furniture around?'),(71,1,27,1,NULL,'If you _____ around, you might be able to find someone with a car for sale.'),(72,1,27,1,NULL,'I hate the way rumours _____ around the office.'),(73,1,27,1,NULL,'You really shouldn’t leave such important papers _____ about.'),(74,1,27,1,NULL,'Yanis made the children laugh by _____ around with pieces of fruit.'),(75,2,12,1,NULL,'We are <b>ASSURED</b> by the experts that we are, as a species, designed for face-to-face communication. But does that really mean having every meeting in person? Ask the bleary-eyed sales team this question as they struggle {17} <b>(LABOUR)</b> through their weekly teambuilding session and that answer is unlikely to be in the {18} <b>(AFFIRM)</b> . Unless you work for a very small business or have an {19} <b>(EXCEPT)</b> high boredom threshold, you doubtless spend more time sitting in meetings than you want to. Of course, you could always follow business guru Archie Norman’s example. He liked to express {20} <b>(SOLID)</b> with customers queuing at the checkout by holding management meetings standing up.<br><br>Is email a realistic {21} <b>(ALTERNATE)</b> ? It’s certainly a powerful tool for disseminating information, but as a meeting substitute it’s seriously flawed. Words alone can cause trouble. We’re all full of {22} <b>(SECURE)</b> that can be unintentionally triggered by others and people are capable of reading anything they like into an email. There is also a {23} <b>(TEND)</b> for email to be used by people who wish to avoid ‘real’ encounters because they don’t want to be {24} <b>(FRONT)</b> with any awkwardness.'),(76,3,36,1,NULL,'High on granite cliffs towering above the restless Atlantic, walkers on Britain\'s longest national trail, the spectacular 630-mile South West Coast Path, are left in no doubt of the sea\'s role in shaping this area\'s landscape and heritage. England\'s far south-western counties of Cornwall and Devon boast a seafaring tradition of adventurers, explorers, pirates and emigrants, reinforced by the salty flavour of novels by Daphne du Maurier and Rosamunde Pilcher.<br><br>Add to this the fine cuisine, stylish hotels, National Parks and one of Europe\'s favourite surfing resorts, picturesque harbours and gardens warmed by Gulf Stream currents - and you have the recipe for a perfect all-year holiday destination.<br><br>The 08:35 train from London\'s Paddington station to Plymouth, Devon bears a ship\'s name - \"The Mayflower\". This was the vessel which carried a band of determined religious reformers, the Pilgrim Fathers, on their momentous journey to a new life in North America, in 1620. After 66 days at sea they eventually settled in New Plymouth and laid the foundation of the New England states.<br><br>The story is brought to life in the naval port and city of Plymouth\'s Mayflower exhibition, situated on The Barbican, opposite the historic harbour steps from which they set off nearly four centuries ago. It also tells how thousands of emigrants to the USA and other countries (mainly Australia and New Zealand, with Canada becoming popular later) started their journey here.<br><br>The city is full of seaside atmosphere, particularly around the old harbour with its fish market and customs house and the waterfront park, the Hoe. Here Elizabethan seafarer Sir Francis Drake is said to have finished a game of bowls before sailing off to confront the approaching Spanish Armada.<br><br>Also here is the National Marine Aquarium which, among its many fishy delights, boasts the world\'s largest collection of sea-horses. Britain\'s biggest aquarium, its attractions include a coral reef teeming with brightly-coloured fish and the deepest tank in Europe - three storeys high - containing a wide variety of sharks which you can view close-up (if you dare) from inside a walk-through transparent tunnel.<br><br>To see marine life of a warm-blooded variety, head east to the popular seaside resort of Torquay. Coastal creatures from puffins and penguins to fur seals are all at home in an environment of reconstructed beaches, cliff-faces and an estuary. Living Coasts, Paignton Zoo\'s marine aviary, opened in July 2004 to rave reviews. The birds fly freely over your head and acrylic tunnels also allow unobstructed underwater views.<br><br>Going west from Plymouth you cross the wide River Tamar on one of two high bridges, road and rail, leave Devon and enter Cornwall. There are views of battleships at anchor and the sparkling ocean beyond.<br><br>The UK has more coastline than any other country in Europe, with no-one living more than 75 miles from the sea. But it is only in Cornwall that you feel the sea is ever-present: a leg of land jutting precariously into the Atlantic, its two coasts only four miles apart at the narrowest point.<br><br>Cornwall was the obvious choice as location for a new National Maritime Museum, which opened in late 2002. The stylish, modern building, clad in English oak, rises beside the water in the harbour-town of Falmouth, on the edge of the world\'s third largest natural harbour (Rio and Sydney take the top slots).<br><br>Falmouth was an almost sleepy place, despite once being the British Empire\'s second busiest port. Its main occupations after tourism are luxury yacht-building, ship repair and oyster fishing (oyster sail-boats can still be seen working the River Fal). But the museum has brought new life and \"buzz\' to the town.<br><br>The entrance is through Events Square, surrounded by shops and dining places, and the focal point for open-air entertainment, particularly during the town\'s Oyster Festival, held every October.<br><br>The galleries include historic small vessels from the national collection. They range from a 70ft. rowing boat used by Eton schoolboys in the late 1800s, through Olympic medal-winning boats, canoes, yachts, power-boats and working craft to the ketch used by Sir Robin Knox-Johnston to make the first solo, non-stop global circumnavigation. You can compare Queen Elizabeth II\'s little yacht Bluebottle to the latest state-of-the-art, carbon-fibre racing dinghy.<br><br>Find out more about Cornwall\'s nautical traditions in various exhibits. How seven generations of the same family made a living from the sea; and how the 40 mail ships of Falmouth Packet Service made the town a world communication hub, from 1688 until the electric telegraph took over.<br><br>Then descend to the Tidal Zone, where windows thicker than a man\'s fist, and five metres high, look directly out under the waters of Falmouth Harbour. See fish and other marine creatures - sometimes cormorants diving for their dinner - it\'s like an aquarium in reverse. Climb the museum\'s 30-metre tall tower for an aerial view of the harbour. A cafe offers refreshment and more spectacular views.<br><br>No visit to Cornwall should exclude the artists\' town of St. Ives, its Tate Gallery sitting right on the beach; Newquay, a young surfers\' paradise with a nightlife to match; or the Eden Project near St. Austell. This is a garden with a difference, reminiscent of something out of science-fiction, its spherical hot-houses or \"biomes\' containing waterfalls, beech houses and tropical flora from distant parts of the world - all in a former quarry.<br><br>Something with a definite maritime flavour is the region\'s food. It is now as easy to find freshly-caught sea bass or native oysters as everyone\'s favourite: fish-and-chips. Rick Stein\'s Seafood Restaurant in Padstow is one of the best of its kind and the celebrity chef has now complemented it with his own fish-and-chip shop. All fish is locally sourced -- monkfish, Dover sole and gurnard are available as well as cod, haddock and plaice - customers choose their fish and wait earnestly while it is cooked.<br><br>In the North Devon harbour-town of Ilfracombe, controversial modern artist Damien Hirst has opened the White Hart Bar at 11 The Quay, overlooking the harbour. The locals hope it will give a prominence to the town in the way Rick Stein raised Padstow\'s profile. Go along and sample the tapas, mezze, freshly baked bread and cakes and judge for yourself.<br><br>As for places to stay, these range from friendly farmhouses and family-run bed and breakfasts to luxurious hotels such as Bovey Castle. This Edwardian mansion in the fine scenery of Dartmoor National Park has been transformed into the \"ultimate luxury destination\" by entrepreneur Peter de Savary and opened earlier in 2004. With a 1920\'s Palm Court dining room, a piano-bar serving 142 different cocktails, individually designed bedrooms and suites, a spa and championship golf course, this is a place for people who expect the very best.'),(77,1,50,1,NULL,'Test question 1'),(78,2,21,1,NULL,'Test question {1} test question {2}'),(79,3,36,1,NULL,'Matching question 1');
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
  `sequence_id` int NOT NULL,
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
INSERT INTO `question_gap_filling` (`question_id`, `sequence_id`, `correct_answer`) VALUES (51,1,'such'),(52,1,'call'),(53,1,'best'),(54,1,'clear'),(55,1,'half'),(56,1,'grey|gray'),(57,1,'stand'),(58,1,'have been continually transformed'),(58,2,'being improved / improving / having improved / having been improved'),(58,3,'was further stimulated / was stimulated further'),(58,4,'would have been able to'),(58,5,'even have thought / have even thought'),(58,6,'be being used constantly / constantly be being used'),(58,7,'have embraced / be embracing'),(58,8,'have been depleted / be depleted'),(59,1,''),(59,2,''),(59,3,''),(59,4,''),(59,5,''),(59,6,''),(59,7,''),(59,8,''),(59,9,''),(59,10,''),(60,1,''),(60,2,''),(60,3,''),(60,4,''),(60,5,''),(60,6,''),(60,7,''),(60,8,''),(60,9,''),(60,10,''),(66,1,'in'),(66,2,'enough'),(66,3,'out'),(66,4,'it'),(66,5,'Rather'),(66,6,'at'),(66,7,'being / getting'),(66,8,'Another'),(75,1,'laboriously'),(75,2,'affirmative'),(75,3,'exceptionally'),(75,4,'solidarity'),(75,5,'alternative'),(75,6,'insecurity / insecurities'),(75,7,'tendency'),(75,8,'confronted'),(78,1,'other'),(78,2,'so');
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
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_instruction`
--

LOCK TABLES `question_instruction` WRITE;
/*!40000 ALTER TABLE `question_instruction` DISABLE KEYS */;
INSERT INTO `question_instruction` (`instruction_id`, `instruction`) VALUES (1,'<b>Choose the correct answer.</b>'),(12,'<b>Complete the following sentences using the appropriate form of the word given in the brackets.</b>'),(10,'<b>Complete the text below, using the words in brackets in such a way that they fit the space grammatically.</b>'),(13,'<b>Complete the text with one word that best fits into each gap</b>'),(27,'<b>Select the correct answer(s).</b>'),(36,'Complete the question by selecting an appropriate option for each text on the left column.'),(21,'Complete the text with one word that best fits into each gap.'),(50,'Select the correct answer(s).'),(3,'Think of <b>one</b> word only which can be used appropriately in <b>all three sentences</b>.'),(14,'You are going to read an extract from an article about modern art and whether it can be called \'art\'. For questions <strong>1-10</strong>, choose from the people <strong>(A, B, C or D)</strong>. The people may be chosen more than once.');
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
INSERT INTO `question_matching` (`question_id`, `correct_answers`, `shuffle_answers`) VALUES (64,'1.C 2.D 3.A 4.B 5.A 6.D 7.C 8.B 9.C 10.D',1),(76,'1.C 2.C 3.D 4.E 5.A 6.D 7.C 8.B 9.B 10.C',1),(79,'1.B 2.A',1);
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
INSERT INTO `question_matching_sub` (`subquestion_id`, `question_id`, `text`, `letter`, `column_assigned`) VALUES (1,64,'Some practices have been going on for hundreds of years.','1',1),(1,64,'Corinne','A',2),(1,76,'possesses boats used in historic voyages?','1',1),(1,76,'Plymouth','A',2),(1,79,'left item 1','1',1),(1,79,'right item 1','A',2),(2,64,'Some people may not have the knowledge to understand a work of art fully.','2',1),(2,64,'Michael','B',2),(2,76,'lets you watch a show on the streets? ','2',1),(2,76,'Torquay','B',2),(2,79,'left item 2','2',1),(2,79,'right item 2','B',2),(3,64,'Certain aesthetic qualities can be invisible until brought to our attention by the artist.','3',1),(3,64,'Robert','C',2),(3,76,'is noted for its evening entertainment? ','3',1),(3,76,'Falmouth','C',2),(4,64,'Picasso is an example of an artist who proved his craftsmanship.','4',1),(4,64,'Janet','D',2),(4,76,'has a celebrity amongst its local businessmen? ','4',1),(4,76,'St. Ives','D',2),(5,64,'Appreciation of the work itself is not always the artist\'s aim.','5',1),(5,76,'has a recreational area near the beach? ','5',1),(5,76,'Ilfracombe','E',2),(6,64,'The purpose of Art has undergone change.','6',1),(6,76,'has houses made of wood? ','6',1),(7,64,'People don\'t always appreciate the works of great artists initially.','7',1),(7,76,'allows you to observe animals in the wild under the water? ','7',1),(8,64,'Abstract art is generally overpriced.','8',1),(8,76,'has a tourist attraction which has been praised?','8',1),(9,64,'Abstract art isn\'t always a good investment.','9',1),(9,76,'has altered its natural coastline? ','9',1),(10,64,'We can be touched by a work of art without knowing the context.','10',1),(10,76,'used to play an important role in the postal service? ','10',1);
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
INSERT INTO `question_multiple_choice` (`question_id`, `is_correct_choice`, `choice_text`, `choice_id`) VALUES (1,0,'affection',1),(1,0,'adherence',2),(1,1,'affinity',3),(1,0,'acknowledgement',4),(2,1,'pledged',1),(2,0,'undertook',2),(2,0,'assured',3),(2,0,'confided',4),(3,0,'branch',1),(3,0,'folder',2),(3,0,'segment',3),(3,1,'lobby',4),(4,0,'shadow',1),(4,1,'cloud',2),(4,0,'darken',3),(4,0,'topple',4),(5,0,'accidence',1),(5,0,'occurrence ',2),(5,1,'incidence',3),(5,0,'persistence',4),(6,0,'gave',1),(6,1,'paid',2),(6,0,'sent',3),(6,0,'brought',4),(7,0,'skin',1),(7,0,'teeth',2),(7,0,'legs',3),(7,1,'bones',4),(8,1,'blood',1),(8,0,'death',2),(8,0,'killing',3),(8,0,'terminal',4),(9,0,'cyclone',1),(9,0,'hurricane',2),(9,1,'whirlwind',3),(9,0,'typhoon',4),(10,0,'scrunched',1),(10,0,'clasped',2),(10,0,'gritted',3),(10,1,'clenched',4),(11,0,'assembled',1),(11,0,'compiled',2),(11,1,'amassed',3),(11,0,'totalled',4),(12,0,'burnt',1),(12,1,'swallowed',2),(12,0,'digested',3),(12,0,'drowned',4),(13,0,'agreement',1),(13,0,'affection',2),(13,0,'affirmation',3),(13,1,'approval',4),(14,1,'singing',1),(14,0,'calling',2),(14,0,'shouting',3),(14,0,'crying',4),(15,0,'distinct',1),(15,0,'dissimilar',2),(15,1,'divergent',3),(15,0,'distinguished',4),(16,0,'diverting',1),(16,1,'perverting',2),(16,0,'inverting',3),(16,0,'converting',4),(17,0,'twist',1),(17,0,'curve',2),(17,0,'move',3),(17,1,'bend',4),(18,0,'afford',1),(18,1,'lend',2),(18,0,'provide',3),(18,0,'supply',4),(19,0,'a dollop',1),(19,1,'a dash',2),(19,0,'oodles',3),(19,0,'lashings',4),(20,0,'show-down',1),(20,0,'know-how',2),(20,1,'low-down',3),(20,0,'look-out',4),(21,0,'beam',1),(21,0,'ledge',2),(21,0,'plank',3),(21,1,'wedge',4),(22,1,'generates',1),(22,0,'engenders',2),(22,0,'originates',3),(22,0,'initiates',4),(23,0,'stage',1),(23,0,'launch',2),(23,1,'wage',3),(23,0,'battle',4),(24,0,'over-played',1),(24,1,'over-rated',2),(24,0,'over-blown',3),(24,0,'over-priced',4),(25,0,'fingers',1),(25,0,'minds',2),(25,0,'purposes',3),(25,1,'wires',4),(26,1,'ailing',1),(26,0,'diseased',2),(26,0,'unwell',3),(26,0,'sickening',4),(27,0,'shrivel',1),(27,1,'wilt',2),(27,0,'fade',3),(27,0,'weed',4),(28,0,'shabby',1),(28,0,'floppy',2),(28,1,'baggy',3),(28,0,'flabby',4),(29,0,'delightedly',1),(29,1,'blissfully',2),(29,0,'jubilantly',3),(29,0,'ecstatically',4),(30,1,'alludes',1),(30,0,'hints',2),(30,0,'cites',3),(30,0,'declares',4),(31,0,'Opposite',1),(31,0,'Compared',2),(31,1,'Contrary',3),(31,0,'Conversely',4),(32,0,'firm',1),(32,1,'water',2),(32,0,'sense',3),(32,0,'meaning',4),(33,0,'stumbled',1),(33,1,'flagged',2),(33,0,'tottered',3),(33,0,'thawed',4),(34,0,'fixed',1),(34,0,'settled',2),(34,1,'confirmed',3),(34,0,'determined',4),(35,1,'concessions',1),(35,0,'consolations',2),(35,0,'contractions',3),(35,0,'contortions',4),(36,0,'sample',1),(36,1,'token',2),(36,0,'representative',3),(36,0,'coupon',4),(37,0,'ally',1),(37,0,'pally',2),(37,0,'rally',3),(37,1,'tally',4),(38,0,'implied',1),(38,0,'inferred',2),(38,1,'deduced',3),(38,0,'comprised',4),(39,0,'conceive',1),(39,1,'perceive',2),(39,0,'receive',3),(39,0,'deceive',4),(40,0,'tying',1),(40,0,'fixing',2),(40,1,'binding',3),(40,0,'compelling',4),(41,1,'lump ',1),(41,0,'mass',2),(41,0,'block',3),(41,0,'chunk',4),(42,0,'run',1),(42,0,'drive',2),(42,1,'call',3),(42,0,'go',4),(43,0,'predict',1),(43,0,'announce',2),(43,0,'herald',3),(43,1,'preface',4),(44,0,'deletion',1),(44,1,'cessation',2),(44,0,'cancellation',3),(44,0,'ceasefire',4),(45,1,'commended',1),(45,0,'merited',2),(45,0,'advocated',3),(45,0,'talented',4),(46,0,'upturn',1),(46,1,'upshot',2),(46,0,'uptake',3),(46,0,'upbeat',4),(47,0,'beam',1),(47,0,'light',2),(47,1,'ray',3),(47,0,'glow',4),(48,0,'head',1),(48,0,'feet',2),(48,0,'brain',3),(48,1,'heart',4),(49,0,'leaked',1),(49,1,'poured',2),(49,0,'trickled',3),(49,0,'dripped',4),(50,0,'inexhaustible',1),(50,0,'tiresome',2),(50,0,'inexorable',3),(50,1,'indefatigable',4),(68,0,'flying',1),(68,1,'floating',2),(68,0,'running',3),(69,0,'get',1),(69,0,'lie',2),(69,1,'run',3),(70,0,'pottered',1),(70,1,'switched',2),(70,0,'banged',3),(71,1,'ask',1),(71,0,'boss',2),(71,0,'play',3),(72,0,'run',1),(72,1,'fly',2),(72,0,'lie',3),(73,0,'clowning',1),(73,1,'lying',2),(73,0,'playing',3),(74,0,'banging',1),(74,0,'getting',2),(74,1,'clowning',3),(77,0,'choice 1',1),(77,1,'choice 2',2),(77,0,'choice 3',3);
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
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz`
--

LOCK TABLES `quiz` WRITE;
/*!40000 ALTER TABLE `quiz` DISABLE KEYS */;
INSERT INTO `quiz` (`quiz_id`, `course_name`, `skill_id`, `description`, `is_active`, `time_allowed`, `created_by`, `created_at`) VALUES (1,'CPE',5,'Exercises from ExamEnglish',1,30,1,'2021-05-30 16:42:55'),(2,'CPE',5,'Use of English Part 3',1,30,1,'2021-05-30 20:49:51'),(3,'CPE',6,'Objective Proficiency p.11',1,30,1,'2021-05-30 21:44:28'),(4,'CPE',5,'1000 Word Formation - Part 1',1,30,1,'2021-05-31 03:34:39'),(5,'Gifted Students',2,'Open Cloze Exercises',1,60,1,'2021-05-31 04:05:27'),(6,'CPE',2,'Reading part 7',1,30,1,'2021-06-03 23:16:29'),(7,'CPE',5,'Objective Proficiency Practice Tests',1,45,1,'2021-06-08 03:30:33'),(8,'CPE',5,'CPE Practice Test 1',1,60,1,'2021-06-08 04:39:53'),(9,'CPE',2,'CPE Practice Test 2',1,75,1,'2021-06-08 04:43:23'),(10,'CPE',6,'CPE Practice Test 3',1,30,1,'2021-06-08 04:43:38'),(11,'CPE',5,'CPE Practice Test 4',1,45,1,'2021-06-08 04:44:38'),(12,'CPE',1,'CPE Practice Test 5',1,60,1,'2021-06-08 04:45:02'),(13,'CPE',4,'CPE Practice Test 6',1,30,1,'2021-06-08 04:45:16'),(15,'IELTS',3,'IELTS Writing Task 2',1,60,1,'2021-06-09 02:27:09'),(16,'IELTS 101',2,'Traveling',1,60,1,'2021-06-10 12:54:02');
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
INSERT INTO `quiz_question` (`quiz_id`, `question_id`) VALUES (1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15),(1,16),(1,17),(1,18),(1,19),(1,20),(1,21),(1,22),(1,23),(1,24),(1,25),(1,26),(1,27),(1,28),(1,29),(1,30),(1,31),(1,32),(1,33),(1,34),(1,35),(1,36),(1,37),(1,38),(1,39),(1,40),(1,41),(1,42),(1,43),(1,44),(1,45),(1,46),(1,47),(1,48),(1,49),(1,50),(2,51),(2,52),(2,53),(2,54),(2,55),(2,56),(2,57),(3,58),(4,59),(5,60),(6,64),(4,66),(7,68),(7,69),(7,70),(7,71),(7,72),(7,73),(7,74),(7,75),(7,76),(16,77),(16,78),(16,79);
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` (`user_id`, `email`, `password_hash`, `password_salt`, `gender`, `role_id`, `profile_picture_id`, `created_at`, `first_name`, `last_name`, `password_reset_hash`, `password_reset_salt`, `password_reset_expiry`) VALUES (1,'drinvisible1997@gmail.com','$2b$10$bY2/bhlicGOUMPZTkdyV4eLtUwcfNSvI.D76lhO5trMVgGOogSFAa','$2b$10$bY2/bhlicGOUMPZTkdyV4e','U',1,1,'2021-05-30 16:18:40','Invisible','Vu',NULL,NULL,NULL),(2,'timblack@gmail.com','$2b$10$lruhKW6R/DhNiKdfM/I0Nu9n6Z912oGadfwsmWZy0ZGWp1ej5CHdC','$2b$10$lruhKW6R/DhNiKdfM/I0Nu','U',2,1,'2021-06-08 05:23:27','Tim','Black',NULL,NULL,NULL),(3,'johncena@gmail.com','$2b$10$UoAgpFY152rH7Mpr2GWc0OcOlUn0tOOX7lIUN5jYmi7VTR.UDb5yy','$2b$10$UoAgpFY152rH7Mpr2GWc0O','U',2,1,'2021-06-09 02:25:23','John','Cena',NULL,NULL,NULL),(4,'testemail2007@gmail.com','$2b$10$zYpJFN5YbCcxZogN24kQseLM5hdA.QuKHHs56BhBItS/j39ZBOfyS','$2b$10$zYpJFN5YbCcxZogN24kQse','U',2,1,'2021-06-09 02:29:20','Trang','Nguyen',NULL,NULL,NULL),(5,'magnuscarlsen@gmail.com','$2b$10$CNdTddT3v7r4cjovBoX8B.b5pFD0tCrXnP8uqjRDJwHiKI99g78.G','$2b$10$CNdTddT3v7r4cjovBoX8B.','U',2,1,'2021-06-09 02:34:32','Magnus','Carlsen',NULL,NULL,NULL);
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
INSERT INTO `user_answer_question` (`user_id`, `quiz_id`, `attempt_id`, `question_id`, `answer_text`, `is_correct`) VALUES (2,1,1,1,'',4),(2,1,1,2,'',4),(2,1,1,3,'',4),(2,1,1,4,'',4),(2,1,1,5,'',4),(2,1,1,6,'',4),(2,1,1,7,'',4),(2,1,1,8,'',4),(2,1,1,9,'',4),(2,1,1,10,'',4),(2,1,1,11,'',4),(2,1,1,12,'',4),(2,1,1,13,'',4),(2,1,1,14,'',4),(2,1,1,15,'',4),(2,1,1,16,'',4),(2,1,1,17,'',4),(2,1,1,18,'',4),(2,1,1,19,'',4),(2,1,1,20,'',4),(2,1,1,21,'',4),(2,1,1,22,'',4),(2,1,1,23,'',4),(2,1,1,24,'',4),(2,1,1,25,'',4),(2,1,1,26,'',4),(2,1,1,27,'',4),(2,1,1,28,'',4),(2,1,1,29,'',4),(2,1,1,30,'',4),(2,1,1,31,'',4),(2,1,1,32,'',4),(2,1,1,33,'',4),(2,1,1,34,'',4),(2,1,1,35,'',4),(2,1,1,36,'',4),(2,1,1,37,'',4),(2,1,1,38,'',4),(2,1,1,39,'',4),(2,1,1,40,'',4),(2,1,1,41,'',4),(2,1,1,42,'',4),(2,1,1,43,'',4),(2,1,1,44,'',4),(2,1,1,45,'',4),(2,1,1,46,'',4),(2,1,1,47,'',4),(2,1,1,48,'',4),(2,1,1,49,'',4),(2,1,1,50,'',4),(2,7,1,68,'2',1),(2,7,1,69,'1',2),(2,7,1,70,'1',2),(2,7,1,71,'2',2),(2,7,1,72,'1',2),(2,7,1,73,'2',1),(2,7,1,74,'2',2),(2,7,1,75,'1.other,2.?,3.?,4.?,5.?,6.?,7.?,8.?',2),(2,7,1,76,'1.D 2.D 3.B 4.D 5.E 6.B 7.C 8.D 9.B 10.C',3),(2,7,2,68,'2',1),(2,7,2,69,'2',2),(2,7,2,70,'1',2),(2,7,2,71,'1',1),(2,7,2,72,'1',2),(2,7,2,73,'3',2),(2,7,2,74,'3',1),(2,7,2,75,'1.others,2.?,3.other,4.?,5.?,6.?,7.?,8.?',2),(2,7,2,76,'1.A 2.B 3.C 4.B 5.? 6.? 7.? 8.? 9.? 10.?',2),(2,7,3,68,'',4),(2,7,3,69,'',4),(2,7,3,70,'',4),(2,7,3,71,'',4),(2,7,3,72,'',4),(2,7,3,73,'',4),(2,7,3,74,'',4),(2,7,3,75,'',4),(2,7,3,76,'',4),(2,7,4,68,'2',1),(2,7,4,69,'2',2),(2,7,4,70,'2',1),(2,7,4,71,'3',2),(2,7,4,72,'2',1),(2,7,4,73,'2',1),(2,7,4,74,'1',2),(2,7,4,75,'1.others,2.so,3.other,4.?,5.?,6.?,7.?,8.?',2),(2,7,4,76,'1.B 2.D 3.C 4.B 5.D 6.A 7.C 8.? 9.? 10.?',3),(2,16,1,77,'2',1),(2,16,1,78,'1.other,2.so',1),(2,16,1,79,'1.B 2.A',1),(3,7,1,68,'2',1),(3,7,1,69,'2',2),(3,7,1,70,'1',2),(3,7,1,71,'2',2),(3,7,1,72,'1',2),(3,7,1,73,'2',1),(3,7,1,74,'1',2),(3,7,1,75,'',4),(3,7,1,76,'1.B 2.B 3.B 4.C 5.B 6.B 7.C 8.D 9.C 10.C',3),(3,7,2,68,'2',1),(3,7,2,69,'1',2),(3,7,2,70,'3',2),(3,7,2,71,'1',1),(3,7,2,72,'1',2),(3,7,2,73,'1',2),(3,7,2,74,'2',2),(3,7,2,75,'',4),(3,7,2,76,'1.C 2.C 3.C 4.C 5.C 6.E 7.C 8.C 9.B 10.B',3),(5,1,1,1,'3',1),(5,1,1,2,'1',1),(5,1,1,3,'4',1),(5,1,1,4,'2',1),(5,1,1,5,'3',1),(5,1,1,6,'2',1),(5,1,1,7,'4',1),(5,1,1,8,'1',1),(5,1,1,9,'3',1),(5,1,1,10,'4',1),(5,1,1,11,'3',1),(5,1,1,12,'2',1),(5,1,1,13,'4',1),(5,1,1,14,'1',1),(5,1,1,15,'3',1),(5,1,1,16,'4',2),(5,1,1,17,'4',1),(5,1,1,18,'2',1),(5,1,1,19,'2',1),(5,1,1,20,'2',2),(5,1,1,21,'2',2),(5,1,1,22,'2',2),(5,1,1,23,'3',1),(5,1,1,24,'2',1),(5,1,1,25,'2',2),(5,1,1,26,'3',2),(5,1,1,27,'3',2),(5,1,1,28,'3',1),(5,1,1,29,'1',2),(5,1,1,30,'2',2),(5,1,1,31,'3',1),(5,1,1,32,'2',1),(5,1,1,33,'3',2),(5,1,1,34,'3',1),(5,1,1,35,'1',1),(5,1,1,36,'2',1),(5,1,1,37,'4',1),(5,1,1,38,'3',1),(5,1,1,39,'3',2),(5,1,1,40,'2',2),(5,1,1,41,'1',1),(5,1,1,42,'1',2),(5,1,1,43,'4',1),(5,1,1,44,'4',2),(5,1,1,45,'1',1),(5,1,1,46,'2',1),(5,1,1,47,'2',2),(5,1,1,48,'1',2),(5,1,1,49,'1',2),(5,1,1,50,'4',1),(5,7,1,68,'1',2),(5,7,1,69,'2',2),(5,7,1,70,'3',2),(5,7,1,71,'2',2),(5,7,1,72,'1',2),(5,7,1,73,'3',2),(5,7,1,74,'2',2),(5,7,1,75,'',4),(5,7,1,76,'',4),(5,7,2,68,'',4),(5,7,2,69,'',4),(5,7,2,70,'',4),(5,7,2,71,'',4),(5,7,2,72,'',4),(5,7,2,73,'',4),(5,7,2,74,'',4),(5,7,2,75,'',4),(5,7,2,76,'',4),(5,7,3,68,'',4),(5,7,3,69,'',4),(5,7,3,70,'',4),(5,7,3,71,'',4),(5,7,3,72,'',4),(5,7,3,73,'',4),(5,7,3,74,'',4),(5,7,3,75,'',4),(5,7,3,76,'',4),(5,7,4,68,'1',2),(5,7,4,69,'2',2),(5,7,4,70,'1',2),(5,7,4,71,'3',2),(5,7,4,72,'2',1),(5,7,4,73,'1',2),(5,7,4,74,'3',1),(5,7,4,75,'',4),(5,7,4,76,'',4),(5,7,5,68,'2',1),(5,7,5,69,'2',2),(5,7,5,70,'2',1),(5,7,5,71,'1',1),(5,7,5,72,'1',2),(5,7,5,73,'2',1),(5,7,5,74,'1',2),(5,7,5,75,'',4),(5,7,5,76,'1.C 2.C 3.C 4.C 5.C 6.C 7.C 8.? 9.? 10.?',3);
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
  `start_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
INSERT INTO `user_attempt` (`user_id`, `quiz_id`, `attempt_id`, `start_time`, `end_time`, `remaining_time`, `grade`) VALUES (2,1,1,'2021-06-10 16:54:34','2021-06-10 17:24:45',0,0.00),(5,1,1,'2021-06-09 03:41:03','2021-06-09 03:42:39',0,66.00),(2,7,1,'2021-06-09 03:43:11','2021-06-09 03:43:43',0,35.00),(3,7,1,'2021-06-10 13:58:13','2021-06-10 13:58:39',0,27.78),(5,7,1,'2021-06-10 13:50:46','2021-06-10 13:50:56',0,0.00),(2,16,1,'2021-06-10 13:23:15','2021-06-10 13:23:39',0,100.00),(2,7,2,'2021-06-10 04:47:53','2021-06-10 04:50:39',0,40.00),(3,7,2,'2021-06-10 13:58:47','2021-06-10 13:59:14',0,27.78),(5,7,2,'2021-06-10 13:51:25','2021-06-10 13:51:28',0,0.00),(2,7,3,'2021-06-10 04:57:18','2021-06-10 05:00:50',0,0.00),(5,7,3,'2021-06-10 13:51:31','2021-06-10 13:51:34',0,0.00),(2,7,4,'2021-06-10 13:49:55','2021-06-10 13:50:29',0,50.00),(5,7,4,'2021-06-10 13:51:44','2021-06-10 13:51:56',0,22.22),(5,7,5,'2021-06-10 13:52:01','2021-06-10 13:57:35',0,50.00);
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
INSERT INTO `user_rating` (`user_id`, `quiz_id`, `rating_given`) VALUES (1,1,5),(1,2,4),(1,3,5),(1,4,3),(1,5,5),(1,6,3),(1,7,2),(1,11,4),(1,12,3),(1,13,3),(2,1,5);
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

-- Dump completed on 2021-06-10 13:40:54
