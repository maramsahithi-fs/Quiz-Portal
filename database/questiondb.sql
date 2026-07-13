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
) ENGINE=InnoDB AUTO_INCREMENT=72 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question`
--

LOCK TABLES `question` WRITE;
/*!40000 ALTER TABLE `question` DISABLE KEYS */;
INSERT INTO `question` VALUES (1,'Java','easy','Java Virtual Machine','Java Very Machine','Joint Virtual Machine','Just Virtual Module','What does JVM stand for?','Java Virtual Machine'),(2,'Java','easy','int','float','boolean','char','Which keyword is used to define integer type in Java?','int'),(3,'Java','easy','class','struct','object','define','Which keyword is used to create a class in Java?','class'),(4,'Java','easy','JVM','JDK','JRE','JAR','Which runs Java bytecode?','JVM'),(5,'Java','easy','extends','implements','inherit','super','Which keyword is used for inheritance?','extends'),(6,'Java','easy','System.out.println()','print()','echo()','printf()','Which method prints output in Java?','System.out.println()'),(7,'Java','easy','==','=','!=','equals()','Which operator is used for comparison of primitives?','=='),(8,'Java','medium','ArrayList','HashMap','TreeMap','HashSet','Which is a List implementation?','ArrayList'),(9,'Java','medium','HashMap','ArrayList','LinkedList','Vector','Which stores key-value pairs?','HashMap'),(10,'Java','medium','public static void main','main public static void','static public main void','void main static public','Correct main method signature?','public static void main'),(11,'Java','medium','Encapsulation','Inheritance','Polymorphism','Abstraction','Binding data with methods?','Encapsulation'),(12,'Java','medium','final','finally','finalize','static','Keyword to make variable constant?','final'),(13,'Java','medium','try-catch','if-else','switch-case','for-loop','Exception handling uses?','try-catch'),(14,'Java','medium','JRE','JDK','JVM','JAR','Which includes development tools?','JDK'),(15,'Java','hard','Polymorphism','Encapsulation','Abstraction','Inheritance','Ability of object to take many forms?','Polymorphism'),(16,'Java','hard','Heap memory','Stack memory','Cache memory','ROM','Where are objects stored in Java?','Heap memory'),(17,'Java','hard','Overloading','Overriding','Hiding','Binding','Same method name with different parameters?','Overloading'),(18,'Java','hard','Overriding','Overloading','Encapsulation','Abstraction','Redefining parent class method?','Overriding'),(19,'Java','hard','String','StringBuilder','StringBuffer','All of these','Which is immutable in Java?','String'),(20,'Java','hard','Garbage Collector','JVM','JRE','JDK','Who manages memory cleanup?','Garbage Collector'),(21,'Python','easy','print()','echo()','printf()','console.log()','Which function is used to display output in Python?','print()'),(22,'Python','easy','int','float','str','char','Which data type is used for whole numbers?','int'),(23,'Python','easy','def','function','fun','define','Which keyword is used to define a function?','def'),(24,'Python','easy','list','array','tuple','set','Which is mutable in Python?','list'),(25,'Python','easy','//','/* */','#','--','Which symbol is used for comments in Python?','#'),(26,'Python','easy','True','true','TRUE','1','What is the boolean value for truth in Python?','True'),(27,'Python','medium','for loop','if loop','switch','do-while','Which loop is used for iteration in Python?','for loop'),(28,'Python','medium','dict','list','tuple','set','Which data structure stores key-value pairs?','dict'),(29,'Python','medium','append()','add()','insert()','push()','Which method adds element to list?','append()'),(30,'Python','medium','len()','size()','length()','count()','Function to find length of object?','len()'),(31,'Python','hard','deep copy','shallow copy','clone','duplicate','Which creates independent object copy?','deep copy'),(32,'Python','Easy','list','tuple','dictionary','set','Which data type is used to store multiple values in an ordered and changeable collection?','list'),(33,'Python','Easy','def','function','func','define','Which keyword is used to create a function in Python?','def'),(34,'Python','Easy','print()','echo()','display()','write()','Which function is used to display output in Python?','print()'),(35,'Python','Medium','int','str','float','bool','Which data type is used to store decimal numbers in Python?','float'),(36,'Python','Medium','try-except','if-else','for-loop','while-loop','Which statement is used for exception handling in Python?','try-except'),(37,'Python','Medium','append()','add()','insert()','push()','Which method is used to add an element at the end of a list?','append()'),(38,'Python','Medium','pip','npm','maven','composer','Which tool is used to install Python packages?','pip'),(39,'Python','Hard','lambda','anonymous','inline','function','Which keyword is used to create an anonymous function in Python?','lambda'),(40,'Python','Hard','__init__()','constructor()','start()','create()','Which method is called automatically when an object is created in a Python class?','__init__()'),(41,'Python','Hard','virtual environment','compiler','interpreter','package manager','Which feature allows Python projects to have isolated dependencies?','virtual environment'),(42,'Spring Boot','Easy','SpringApplication','SpringBootApplication','EnableBoot','BootStarter','Which annotation is used to mark the main class of a Spring Boot application?','@SpringBootApplication'),(43,'Spring Boot','Easy','Controller','RestController','Service','Repository','Which annotation is used to create REST APIs in Spring Boot?','@RestController'),(44,'Spring Boot','Easy','application.properties','pom.xml','web.xml','config.xml','Which file is commonly used to configure Spring Boot application properties?','application.properties'),(45,'Spring Boot','Medium','Hibernate','JDBC','JPA','Servlet','Which technology is commonly used for database operations in Spring Boot?','JPA'),(46,'Spring Boot','Medium','Autowired','Inject','Resource','Bean','Which annotation is used for dependency injection in Spring?','@Autowired'),(47,'Spring Boot','Medium','Tomcat','Apache','Nginx','Jetty','Which embedded server is commonly used by Spring Boot?','Tomcat'),(48,'Spring Boot','Medium','GET','POST','PUT','DELETE','Which HTTP method is generally used to retrieve data from a REST API?','GET'),(49,'Spring Boot','Hard','Spring Security','Spring Cloud','Spring Batch','Spring Data','Which module is used to implement authentication and authorization in Spring Boot?','Spring Security'),(50,'Spring Boot','Hard','application.yml','pom.xml','Dockerfile','settings.xml','Which file can be used instead of application.properties for configuration?','application.yml'),(51,'Spring Boot','Hard','Bean','Object','Class','Component','What is an object managed by the Spring container called?','Bean'),(52,'JavaScript','Easy','var','let','const','define','Which keyword is used to declare a variable in modern JavaScript?','let'),(53,'JavaScript','Easy','console.log()','print()','echo()','display()','Which function is used to print output in the browser console?','console.log()'),(54,'JavaScript','Easy','Array','List','Collection','Tuple','Which data structure is used to store multiple values in JavaScript?','Array'),(55,'JavaScript','Medium','==','===','=','!=','Which operator checks both value and data type equality?','==='),(56,'JavaScript','Medium','function','method','define','func','Which keyword is used to create a function in JavaScript?','function'),(57,'JavaScript','Medium','JSON','XML','HTML','CSS','Which format is commonly used for exchanging data between frontend and backend?','JSON'),(58,'JavaScript','Medium','map()','filter()','reduce()','forEach()','Which method creates a new array by applying a function to each element?','map()'),(59,'JavaScript','Hard','Promise','Callback','Async','Await','Which object is used to handle asynchronous operations in JavaScript?','Promise'),(60,'JavaScript','Hard','DOM','BOM','API','HTTP','Which JavaScript feature allows manipulation of HTML elements?','DOM'),(61,'JavaScript','Hard','Arrow function','Normal function','Constructor','Class','Which function syntax uses the => symbol?','Arrow function'),(62,'SQL','Easy','SELECT','GET','FETCH','READ','Which SQL command is used to retrieve data from a database?','SELECT'),(63,'SQL','Easy','INSERT','ADD','CREATE','UPDATE','Which command is used to add new records into a table?','INSERT'),(64,'SQL','Easy','WHERE','FILTER','HAVING','CHECK','Which clause is used to filter rows in SQL?','WHERE'),(65,'SQL','Medium','PRIMARY KEY','FOREIGN KEY','UNIQUE KEY','INDEX','Which key uniquely identifies each record in a table?','PRIMARY KEY'),(66,'SQL','Medium','JOIN','CONNECT','MERGE','LINK','Which SQL operation is used to combine rows from multiple tables?','JOIN'),(67,'SQL','Medium','UPDATE','MODIFY','CHANGE','ALTER','Which command is used to modify existing records?','UPDATE'),(68,'SQL','Medium','COUNT()','SUM()','TOTAL()','NUMBER()','Which SQL function returns the number of rows?','COUNT()'),(69,'SQL','Hard','INNER JOIN','OUTER JOIN','LEFT JOIN','RIGHT JOIN','Which JOIN returns only matching records from both tables?','INNER JOIN'),(70,'SQL','Hard','NORMALIZATION','INDEXING','BACKUP','MIGRATION','Which process reduces data redundancy in databases?','NORMALIZATION'),(71,'SQL','Hard','VIEW','TABLE','INDEX','PROCEDURE','What is a virtual table based on the result of an SQL query called?','VIEW');
/*!40000 ALTER TABLE `question` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_seq`
--

DROP TABLE IF EXISTS `question_seq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_seq` (
  `next_val` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_seq`
--

LOCK TABLES `question_seq` WRITE;
/*!40000 ALTER TABLE `question_seq` DISABLE KEYS */;
INSERT INTO `question_seq` VALUES (1);
/*!40000 ALTER TABLE `question_seq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz`
--

DROP TABLE IF EXISTS `quiz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz`
--

LOCK TABLES `quiz` WRITE;
/*!40000 ALTER TABLE `quiz` DISABLE KEYS */;
INSERT INTO `quiz` VALUES (1,'JQuiz');
/*!40000 ALTER TABLE `quiz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_questions`
--

DROP TABLE IF EXISTS `quiz_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_questions` (
  `quiz_id` int NOT NULL,
  `questions_id` int NOT NULL,
  KEY `FKpmfvwer12y1nrjc0efm04dq16` (`questions_id`),
  KEY `FKcgp9e1c6ww3t383aui4w8feae` (`quiz_id`),
  CONSTRAINT `FKcgp9e1c6ww3t383aui4w8feae` FOREIGN KEY (`quiz_id`) REFERENCES `quiz` (`id`),
  CONSTRAINT `FKpmfvwer12y1nrjc0efm04dq16` FOREIGN KEY (`questions_id`) REFERENCES `question` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_questions`
--

LOCK TABLES `quiz_questions` WRITE;
/*!40000 ALTER TABLE `quiz_questions` DISABLE KEYS */;
INSERT INTO `quiz_questions` VALUES (1,16),(1,19),(1,1),(1,20),(1,2);
/*!40000 ALTER TABLE `quiz_questions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-13 15:38:49
