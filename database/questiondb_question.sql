-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: questiondb
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `question`
--

DROP TABLE IF EXISTS `question`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category` varchar(255) DEFAULT NULL,
  `difficulty_level` varchar(255) DEFAULT NULL,
  `option_1` varchar(255) DEFAULT NULL,
  `option_2` varchar(255) DEFAULT NULL,
  `option_3` varchar(255) DEFAULT NULL,
  `option_4` varchar(255) DEFAULT NULL,
  `question_title` varchar(255) DEFAULT NULL,
  `right_answer` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question`
--

LOCK TABLES `question` WRITE;
/*!40000 ALTER TABLE `question` DISABLE KEYS */;
INSERT INTO `question` VALUES (1,'Java','easy','Java Virtual Machine','Java Very Machine','Joint Virtual Machine','Just Virtual Module','What does JVM stand for?','Java Virtual Machine'),(2,'Java','easy','int','float','boolean','char','Which keyword is used to define integer type in Java?','int'),(3,'Java','easy','class','struct','object','define','Which keyword is used to create a class in Java?','class'),(4,'Java','easy','JVM','JDK','JRE','JAR','Which runs Java bytecode?','JVM'),(5,'Java','easy','extends','implements','inherit','super','Which keyword is used for inheritance?','extends'),(6,'Java','easy','System.out.println()','print()','echo()','printf()','Which method prints output in Java?','System.out.println()'),(7,'Java','easy','==','=','!=','equals()','Which operator is used for comparison of primitives?','=='),(8,'Java','medium','ArrayList','HashMap','TreeMap','HashSet','Which is a List implementation?','ArrayList'),(9,'Java','medium','HashMap','ArrayList','LinkedList','Vector','Which stores key-value pairs?','HashMap'),(10,'Java','medium','public static void main','main public static void','static public main void','void main static public','Correct main method signature?','public static void main'),(11,'Java','medium','Encapsulation','Inheritance','Polymorphism','Abstraction','Binding data with methods?','Encapsulation'),(12,'Java','medium','final','finally','finalize','static','Keyword to make variable constant?','final'),(13,'Java','medium','try-catch','if-else','switch-case','for-loop','Exception handling uses?','try-catch'),(14,'Java','medium','JRE','JDK','JVM','JAR','Which includes development tools?','JDK'),(15,'Java','hard','Polymorphism','Encapsulation','Abstraction','Inheritance','Ability of object to take many forms?','Polymorphism'),(16,'Java','hard','Heap memory','Stack memory','Cache memory','ROM','Where are objects stored in Java?','Heap memory'),(17,'Java','hard','Overloading','Overriding','Hiding','Binding','Same method name with different parameters?','Overloading'),(18,'Java','hard','Overriding','Overloading','Encapsulation','Abstraction','Redefining parent class method?','Overriding'),(19,'Java','hard','String','StringBuilder','StringBuffer','All of these','Which is immutable in Java?','String'),(20,'Java','hard','Garbage Collector','JVM','JRE','JDK','Who manages memory cleanup?','Garbage Collector'),(21,'Python','easy','print()','echo()','printf()','console.log()','Which function is used to display output in Python?','print()'),(22,'Python','easy','int','float','str','char','Which data type is used for whole numbers?','int'),(23,'Python','easy','def','function','fun','define','Which keyword is used to define a function?','def'),(24,'Python','easy','list','array','tuple','set','Which is mutable in Python?','list'),(25,'Python','easy','//','/* */','#','--','Which symbol is used for comments in Python?','#'),(26,'Python','easy','True','true','TRUE','1','What is the boolean value for truth in Python?','True'),(27,'Python','medium','for loop','if loop','switch','do-while','Which loop is used for iteration in Python?','for loop'),(28,'Python','medium','dict','list','tuple','set','Which data structure stores key-value pairs?','dict'),(29,'Python','medium','append()','add()','insert()','push()','Which method adds element to list?','append()'),(30,'Python','medium','len()','size()','length()','count()','Function to find length of object?','len()'),(31,'Python','hard','deep copy','shallow copy','clone','duplicate','Which creates independent object copy?','deep copy');
/*!40000 ALTER TABLE `question` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-06 17:37:37
