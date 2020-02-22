-- MySQL dump 10.13  Distrib 8.0.19, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: authoring
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.11-MariaDB-1:10.4.11+maria~bionic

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
-- Table structure for table `tblConcepts`
--

DROP TABLE IF EXISTS `tblConcepts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblConcepts` (
  `fldConceptId` int(11) NOT NULL AUTO_INCREMENT,
  `fldConceptTitle` varchar(45) DEFAULT NULL,
  `fldConceptMetadata` longtext DEFAULT NULL,
  `fldConceptActive` tinyint(4) DEFAULT 1,
  `fldConceptDeleted` tinyint(4) DEFAULT 0,
  `fldConceptCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldConceptModified` datetime DEFAULT NULL,
  `tblTeachers_fldTeacherId` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`fldConceptId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblConcepts`
--

LOCK TABLES `tblConcepts` WRITE;
/*!40000 ALTER TABLE `tblConcepts` DISABLE KEYS */;
INSERT INTO `tblConcepts` VALUES (1,'My Concept','<mxGraphModel><root><mxCell id=\"0\" value=\"concept-map\"/><mxCell id=\"1\" parent=\"0\"/><mxCell id=\"2\" value=\"Mathematics 2\" vertex=\"1\" parent=\"1\"><mxGeometry x=\"230\" width=\"200\" height=\"40\" as=\"geometry\"/></mxCell><mxCell id=\"3\" value=\"Algebra\" style=\"\" vertex=\"1\"><mxGeometry y=\"140\" width=\"200\" height=\"40\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/><Array as=\"edges\"><mxCell id=\"7\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"3\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"266.6666666666667\" y=\"52\"/><mxPoint x=\"100\" y=\"128\"/></Array></mxGeometry></mxCell></Array></mxCell><mxCell id=\"4\" value=\"Trigonometry\" style=\"\" vertex=\"1\"><mxGeometry x=\"230\" y=\"140\" width=\"200\" height=\"40\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/><Array as=\"edges\"><mxCell id=\"8\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"4\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"330\" y=\"54\"/><mxPoint x=\"330\" y=\"128\"/></Array></mxGeometry></mxCell></Array></mxCell><mxCell id=\"5\" value=\"Calculus\" style=\"\" vertex=\"1\"><mxGeometry x=\"460\" y=\"140\" width=\"200\" height=\"40\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/><Array as=\"edges\"><mxCell id=\"9\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"5\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"393.3333333333333\" y=\"52\"/><mxPoint x=\"560\" y=\"128\"/></Array></mxGeometry></mxCell></Array></mxCell><mxCell id=\"7\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"3\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"266.6666666666667\" y=\"52\"/><mxPoint x=\"100\" y=\"128\"/></Array></mxGeometry></mxCell><mxCell id=\"8\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"4\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"330\" y=\"54\"/><mxPoint x=\"330\" y=\"128\"/></Array></mxGeometry></mxCell><mxCell id=\"9\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"5\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"393.3333333333333\" y=\"52\"/><mxPoint x=\"560\" y=\"128\"/></Array></mxGeometry></mxCell></root></mxGraphModel>',1,0,'2020-02-22 17:43:18','2020-02-22 17:43:18','1');
/*!40000 ALTER TABLE `tblConcepts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblContents`
--

DROP TABLE IF EXISTS `tblContents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblContents` (
  `fldContentId` varchar(250) NOT NULL,
  `fldContentTitle` varchar(45) DEFAULT NULL,
  `fldContentType` varchar(45) DEFAULT NULL,
  `fldContentFile` varchar(100) DEFAULT NULL,
  `fldContentDeleted` tinyint(4) DEFAULT 0,
  `fldContentCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldContentModified` datetime DEFAULT NULL,
  `tblNodes_fldNodeId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldContentId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblContents`
--

LOCK TABLES `tblContents` WRITE;
/*!40000 ALTER TABLE `tblContents` DISABLE KEYS */;
/*!40000 ALTER TABLE `tblContents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblCourses`
--

DROP TABLE IF EXISTS `tblCourses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblCourses` (
  `fldCourseId` int(11) NOT NULL AUTO_INCREMENT,
  `fldCourseCode` varchar(45) DEFAULT NULL,
  `fldCourseTitle` varchar(45) DEFAULT NULL,
  `fldCourseDeleted` tinyint(4) DEFAULT 0,
  `fldCourseCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldCourseModified` datetime DEFAULT NULL,
  PRIMARY KEY (`fldCourseId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblCourses`
--

LOCK TABLES `tblCourses` WRITE;
/*!40000 ALTER TABLE `tblCourses` DISABLE KEYS */;
INSERT INTO `tblCourses` VALUES (1,'MTH-01','Mathematics 1',0,'2020-02-17 14:48:05','2020-02-17 14:48:05'),(2,'MTH-02','Mathematics 2',0,'2020-02-17 14:48:39','2020-02-17 14:48:39');
/*!40000 ALTER TABLE `tblCourses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblNodes`
--

DROP TABLE IF EXISTS `tblNodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblNodes` (
  `fldNodeId` varchar(250) NOT NULL,
  `fldNodeTitle` varchar(45) DEFAULT NULL,
  `fldNodeMetadata` longtext DEFAULT NULL,
  `fldNodeDeleted` tinyint(4) DEFAULT 0,
  `fldNodeCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldNodeModified` datetime DEFAULT NULL,
  PRIMARY KEY (`fldNodeId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblNodes`
--

LOCK TABLES `tblNodes` WRITE;
/*!40000 ALTER TABLE `tblNodes` DISABLE KEYS */;
/*!40000 ALTER TABLE `tblNodes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblQuizAnswers`
--

DROP TABLE IF EXISTS `tblQuizAnswers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblQuizAnswers` (
  `fldQuizAnswerId` int(11) NOT NULL AUTO_INCREMENT,
  `fldQuizAnswerContent` text DEFAULT NULL,
  `fldQuizAnswerCorrect` tinyint(4) DEFAULT 0,
  `fldQuizAnswerDeleted` tinyint(4) DEFAULT 0,
  `fldQuizAnswerCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldQuizAnswerModified` datetime DEFAULT NULL,
  PRIMARY KEY (`fldQuizAnswerId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblQuizAnswers`
--

LOCK TABLES `tblQuizAnswers` WRITE;
/*!40000 ALTER TABLE `tblQuizAnswers` DISABLE KEYS */;
/*!40000 ALTER TABLE `tblQuizAnswers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblQuizQuestions`
--

DROP TABLE IF EXISTS `tblQuizQuestions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblQuizQuestions` (
  `fldQuizQuestionId` int(11) NOT NULL AUTO_INCREMENT,
  `fldQuizQuestionContent` text DEFAULT NULL,
  `fldQuizQuestionDeleted` tinyint(4) DEFAULT 0,
  `fldQuizQuestionCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldQuizQuestionModified` datetime DEFAULT NULL,
  `tblContents_fldContentId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldQuizQuestionId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblQuizQuestions`
--

LOCK TABLES `tblQuizQuestions` WRITE;
/*!40000 ALTER TABLE `tblQuizQuestions` DISABLE KEYS */;
/*!40000 ALTER TABLE `tblQuizQuestions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblRoles`
--

DROP TABLE IF EXISTS `tblRoles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblRoles` (
  `fldRoleId` int(11) NOT NULL AUTO_INCREMENT,
  `fldRoleTitle` varchar(45) DEFAULT NULL,
  `fldRoleCreated` timestamp NULL DEFAULT NULL,
  `fldRoleModified` datetime DEFAULT NULL,
  `fldRoleDeleted` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`fldRoleId`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblRoles`
--

LOCK TABLES `tblRoles` WRITE;
/*!40000 ALTER TABLE `tblRoles` DISABLE KEYS */;
INSERT INTO `tblRoles` VALUES (1,'Administrator','2020-02-06 22:57:00','2020-02-06 22:57:00',0),(2,'Teachers','2020-02-06 22:57:00','2020-02-06 22:57:00',0),(3,'Students','2020-02-06 22:57:00','2020-02-06 22:57:00',0);
/*!40000 ALTER TABLE `tblRoles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblStudents`
--

DROP TABLE IF EXISTS `tblStudents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblStudents` (
  `fldStudentId` int(11) NOT NULL AUTO_INCREMENT,
  `fldStudentFirstname` varchar(45) DEFAULT NULL,
  `fldStudentMiddlename` varchar(45) DEFAULT NULL,
  `fldStudentLastname` varchar(45) DEFAULT NULL,
  `fldStudentMobile` varchar(45) DEFAULT NULL,
  `fldStudentDeleted` tinyint(4) DEFAULT 0,
  `fldStudentCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldStudentModified` datetime DEFAULT NULL,
  `tblUsers_fldUserId` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`fldStudentId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblStudents`
--

LOCK TABLES `tblStudents` WRITE;
/*!40000 ALTER TABLE `tblStudents` DISABLE KEYS */;
INSERT INTO `tblStudents` VALUES (1,'Student','Middlename','Sample','9167004314',0,'2020-02-06 15:22:37','2020-02-16 16:12:30','3');
/*!40000 ALTER TABLE `tblStudents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblTeachers`
--

DROP TABLE IF EXISTS `tblTeachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblTeachers` (
  `fldTeacherId` int(11) NOT NULL AUTO_INCREMENT,
  `fldTeacherFirstname` varchar(45) DEFAULT NULL,
  `fldTeacherLastname` varchar(45) DEFAULT NULL,
  `fldTeacherMobile` varchar(45) DEFAULT NULL,
  `fldTeacherDeleted` tinyint(4) DEFAULT 0,
  `fldTeacherCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldTeacherModified` datetime DEFAULT NULL,
  `tblUsers_fldUserId` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`fldTeacherId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblTeachers`
--

LOCK TABLES `tblTeachers` WRITE;
/*!40000 ALTER TABLE `tblTeachers` DISABLE KEYS */;
INSERT INTO `tblTeachers` VALUES (1,'Teacher','Test','9167004314',0,'2020-02-06 15:22:37','2020-02-16 16:16:12','4'),(2,'Teacher','Test','1234',0,'2020-02-16 16:39:36','2020-02-16 16:39:35','5');
/*!40000 ALTER TABLE `tblTeachers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblTeachersCourses`
--

DROP TABLE IF EXISTS `tblTeachersCourses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblTeachersCourses` (
  `fldTeacherCourseId` int(11) NOT NULL AUTO_INCREMENT,
  `fldTeacherCourseDeleted` tinyint(4) DEFAULT 0,
  `fldTeacherCourseCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldTeacherCourseModified` datetime DEFAULT NULL,
  `tblTeachers_fldTeacherId` int(11) DEFAULT NULL,
  `tblCourses_fldCourseId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldTeacherCourseId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblTeachersCourses`
--

LOCK TABLES `tblTeachersCourses` WRITE;
/*!40000 ALTER TABLE `tblTeachersCourses` DISABLE KEYS */;
INSERT INTO `tblTeachersCourses` VALUES (1,0,'2020-02-18 16:37:02','2020-02-18 16:38:29',2,1),(2,0,'2020-02-18 16:39:06','2020-02-18 16:39:06',1,2);
/*!40000 ALTER TABLE `tblTeachersCourses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblUsers`
--

DROP TABLE IF EXISTS `tblUsers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblUsers` (
  `fldUserId` int(11) NOT NULL AUTO_INCREMENT,
  `fldUserUsername` varchar(45) DEFAULT NULL,
  `fldUserPassword` text DEFAULT NULL,
  `fldUserActive` tinyint(4) DEFAULT NULL,
  `fldUserCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldUserModified` datetime DEFAULT NULL,
  `fldUserDeleted` tinyint(4) DEFAULT 0,
  `tblRoles_fldRoleId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldUserId`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblUsers`
--

LOCK TABLES `tblUsers` WRITE;
/*!40000 ALTER TABLE `tblUsers` DISABLE KEYS */;
INSERT INTO `tblUsers` VALUES (1,'admin','$2a$12$ypcl1RwEmUG5lal9dmaBnO0P78P.qrH2ZaOTpcCxy3kt7ybEujhYW',1,'2020-02-06 15:22:37','2020-02-06 15:22:37',0,1),(2,'jptiposo','$2a$12$xnupgn/yvq.wwcqcLpQ17.CoFPj0G9lFvbr4naOi1hreY7lz0z9mS',1,'2020-02-06 15:22:37','2020-02-13 14:01:56',0,1),(3,'student1','$2a$12$lPEXGG5PifGemLk0pe6dM.gyaQ3x2vPswOUS3PDbRp4o5LQZYM5SO',1,'2020-02-06 15:22:37','2020-02-16 16:12:30',0,3),(4,'teacher1','$2a$12$OSyW/5I59NSsj/qj/x2P1OtA/pc/vo4q69TdBX7bHwhrinAJ5EKRi',1,'2020-02-06 15:22:37','2020-02-16 16:16:12',0,2),(5,'teacher2','$2a$12$38N5miXXga8JJGXCvcrd9.1CLoSOBZ/wuiblTBoBe2mT6ApfHUweO',1,'2020-02-06 15:22:37','2020-02-16 16:39:35',0,2);
/*!40000 ALTER TABLE `tblUsers` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2020-02-23  3:32:52
