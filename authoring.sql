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
-- Table structure for table `tblAssessments`
--

DROP TABLE IF EXISTS `tblAssessments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblAssessments` (
  `fldAssessmentId` int(11) NOT NULL AUTO_INCREMENT,
  `fldAssessmentDescription` text DEFAULT NULL,
  `fldAssessmentDeleted` tinyint(4) DEFAULT 0,
  `fldAssessmentCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldAssessmentModified` datetime DEFAULT NULL,
  `tblTeachersCourses_fldTeacherCourseId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldAssessmentId`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblAssessments`
--

LOCK TABLES `tblAssessments` WRITE;
/*!40000 ALTER TABLE `tblAssessments` DISABLE KEYS */;
INSERT INTO `tblAssessments` VALUES (1,'Sample description',0,'2020-02-26 15:36:17','2020-02-26 15:36:17',2),(2,'Sample description',0,'2020-02-29 18:14:51','2020-02-29 18:14:51',1),(3,'Sample description',0,'2020-03-01 15:48:17','2020-03-01 15:48:17',NULL);
/*!40000 ALTER TABLE `tblAssessments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblAssessmentsAnswers`
--

DROP TABLE IF EXISTS `tblAssessmentsAnswers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblAssessmentsAnswers` (
  `fldAssessmentAnswerId` int(11) NOT NULL AUTO_INCREMENT,
  `fldAssessmentAnswerContent` text DEFAULT NULL,
  `fldAssessmentAnswerCorrect` tinyint(4) DEFAULT 0,
  `fldAssessmentAnswerDeleted` tinyint(4) DEFAULT 0,
  `fldAssessmentAnswerCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldAssessmentAnswerModified` datetime DEFAULT NULL,
  `tblAssessmentsQuestions_fldAssessmentQuestionId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldAssessmentAnswerId`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblAssessmentsAnswers`
--

LOCK TABLES `tblAssessmentsAnswers` WRITE;
/*!40000 ALTER TABLE `tblAssessmentsAnswers` DISABLE KEYS */;
INSERT INTO `tblAssessmentsAnswers` VALUES (1,'Yes',0,0,'2020-02-26 15:36:17','2020-02-26 15:36:17',1),(2,'No',1,0,'2020-02-26 15:36:17','2020-02-26 15:36:17',1),(3,'wrong',0,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',2),(4,'wrong',0,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',2),(5,'correct',1,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',2),(6,'wrong',0,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',2),(7,'correct',1,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',3),(8,'wrong',0,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',3),(9,'wrong',0,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',3),(10,'wrong',0,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',3),(11,'wrong',0,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',4),(12,'correct',1,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',4),(13,'wrong',0,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',4),(14,'wrong',0,0,'2020-02-29 18:14:51','2020-02-29 18:14:51',4);
/*!40000 ALTER TABLE `tblAssessmentsAnswers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblAssessmentsQuestions`
--

DROP TABLE IF EXISTS `tblAssessmentsQuestions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblAssessmentsQuestions` (
  `fldAssessmentQuestionId` int(11) NOT NULL AUTO_INCREMENT,
  `fldAssessmentQuestionContent` longtext DEFAULT NULL,
  `fldAssessmentQuestionDeleted` tinyint(4) DEFAULT 0,
  `fldAssessmentQuestionCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldAssessmentQuestionModified` datetime DEFAULT NULL,
  `tblAssessments_fldAssessmentId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldAssessmentQuestionId`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblAssessmentsQuestions`
--

LOCK TABLES `tblAssessmentsQuestions` WRITE;
/*!40000 ALTER TABLE `tblAssessmentsQuestions` DISABLE KEYS */;
INSERT INTO `tblAssessmentsQuestions` VALUES (1,'Are you good?',0,'2020-02-26 15:36:17','2020-02-26 15:36:17',1),(2,'I wanna try this question',0,'2020-02-29 18:14:51','2020-02-29 18:14:51',2),(3,'Test question 2',0,'2020-02-29 18:14:51','2020-02-29 18:14:51',2),(4,'Test question 3',0,'2020-02-29 18:14:51','2020-02-29 18:14:51',2);
/*!40000 ALTER TABLE `tblAssessmentsQuestions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblAssessmentsResults`
--

DROP TABLE IF EXISTS `tblAssessmentsResults`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblAssessmentsResults` (
  `fldAssessmentResultId` int(11) NOT NULL AUTO_INCREMENT,
  `fldAssessmentResultScore` varchar(45) DEFAULT NULL,
  `fldAssessmentResultPercentage` varchar(45) DEFAULT NULL,
  `fldAssessmentResultDeleted` tinyint(4) DEFAULT 0,
  `fldAssessmentResultCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldAssessmentResultModified` datetime DEFAULT NULL,
  `tblTeachersCourses_fldTeacherCourseId` int(11) DEFAULT NULL,
  `tblStudents_fldStudentId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldAssessmentResultId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblAssessmentsResults`
--

LOCK TABLES `tblAssessmentsResults` WRITE;
/*!40000 ALTER TABLE `tblAssessmentsResults` DISABLE KEYS */;
INSERT INTO `tblAssessmentsResults` VALUES (1,'1','100',0,'2020-03-04 16:48:28','2020-03-04 16:48:28',2,1);
/*!40000 ALTER TABLE `tblAssessmentsResults` ENABLE KEYS */;
UNLOCK TABLES;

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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblConcepts`
--

LOCK TABLES `tblConcepts` WRITE;
/*!40000 ALTER TABLE `tblConcepts` DISABLE KEYS */;
INSERT INTO `tblConcepts` VALUES (1,'My Concept','<mxGraphModel><root><mxCell id=\"0\" value=\"concept-map\"/><mxCell id=\"1\" parent=\"0\"/><mxCell id=\"2\" value=\"Mathematics 2\" vertex=\"1\" parent=\"1\"><mxGeometry x=\"230\" width=\"200\" height=\"40\" as=\"geometry\"/></mxCell><mxCell id=\"3\" value=\"Algebra\" style=\"\" vertex=\"1\"><mxGeometry y=\"140\" width=\"200\" height=\"40\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/><Array as=\"edges\"><mxCell id=\"7\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"3\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"266.6666666666667\" y=\"52\"/><mxPoint x=\"100\" y=\"128\"/></Array></mxGeometry></mxCell></Array></mxCell><mxCell id=\"4\" value=\"Trigonometry\" style=\"\" vertex=\"1\"><mxGeometry x=\"230\" y=\"140\" width=\"200\" height=\"40\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/><Array as=\"edges\"><mxCell id=\"8\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"4\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"330\" y=\"54\"/><mxPoint x=\"330\" y=\"128\"/></Array></mxGeometry></mxCell></Array></mxCell><mxCell id=\"5\" value=\"Calculus\" style=\"\" vertex=\"1\"><mxGeometry x=\"460\" y=\"140\" width=\"200\" height=\"40\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/><Array as=\"edges\"><mxCell id=\"9\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"5\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"393.3333333333333\" y=\"52\"/><mxPoint x=\"560\" y=\"128\"/></Array></mxGeometry></mxCell></Array></mxCell><mxCell id=\"7\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"3\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"266.6666666666667\" y=\"52\"/><mxPoint x=\"100\" y=\"128\"/></Array></mxGeometry></mxCell><mxCell id=\"8\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"4\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"330\" y=\"54\"/><mxPoint x=\"330\" y=\"128\"/></Array></mxGeometry></mxCell><mxCell id=\"9\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"5\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"393.3333333333333\" y=\"52\"/><mxPoint x=\"560\" y=\"128\"/></Array></mxGeometry></mxCell></root></mxGraphModel>',1,0,'2020-02-22 17:43:18','2020-02-22 17:43:18','1'),(2,'Mathematics 2','<mxGraphModel><root><mxCell id=\"0\" value=\"concept-map\"/><mxCell id=\"1\" parent=\"0\"/><Mathematics-2 title=\"Mathematics 2\" isCourse=\"true\" id=\"2\"><mxCell vertex=\"1\" parent=\"1\"><mxGeometry x=\"115\" width=\"200\" height=\"40\" as=\"geometry\"/></mxCell></Mathematics-2><mxCell id=\"e234478b-cad6-4c5c-9df1-e1aec0d1dcfd\" value=\"Algebra\" style=\"\" vertex=\"1\"><mxGeometry y=\"140\" width=\"200\" height=\"40\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/><Array as=\"edges\"><mxCell id=\"3\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"e234478b-cad6-4c5c-9df1-e1aec0d1dcfd\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"167.5\" y=\"52\"/><mxPoint x=\"100\" y=\"128\"/></Array></mxGeometry></mxCell></Array></mxCell><mxCell id=\"1e09c5f4-b78b-4c7d-92e4-268c19d47116\" value=\"Statistics\" style=\"\" vertex=\"1\"><mxGeometry x=\"230\" y=\"140\" width=\"200\" height=\"40\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/><Array as=\"edges\"><mxCell id=\"4\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"1e09c5f4-b78b-4c7d-92e4-268c19d47116\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"262.5\" y=\"52\"/><mxPoint x=\"330\" y=\"128\"/></Array></mxGeometry></mxCell></Array></mxCell><mxCell id=\"3\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"e234478b-cad6-4c5c-9df1-e1aec0d1dcfd\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"167.5\" y=\"52\"/><mxPoint x=\"100\" y=\"128\"/></Array></mxGeometry></mxCell><mxCell id=\"4\" style=\"noEdgeStyle=1;orthogonal=1;\" edge=\"1\" parent=\"1\" source=\"2\" target=\"1e09c5f4-b78b-4c7d-92e4-268c19d47116\"><mxGeometry relative=\"1\" as=\"geometry\"><Array as=\"points\"><mxPoint x=\"262.5\" y=\"52\"/><mxPoint x=\"330\" y=\"128\"/></Array></mxGeometry></mxCell></root></mxGraphModel>',1,0,'2020-02-22 20:11:09','2020-02-22 20:11:09','2');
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
  `tblNodes_fldNodeId` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`fldContentId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblContents`
--

LOCK TABLES `tblContents` WRITE;
/*!40000 ALTER TABLE `tblContents` DISABLE KEYS */;
INSERT INTO `tblContents` VALUES ('197128b4-81c1-4733-b550-948fdb737c7a','QUIZ','quiz','197128b4-81c1-4733-b550-948fdb737c7a',0,'2020-02-24 17:49:03','2020-02-24 17:49:03','e234478b-cad6-4c5c-9df1-e1aec0d1dcfd'),('80be84ac-a176-4aa7-81d3-97bc5e8e34c0','WORD','word','1e3cfa9e326514cd.jpg',0,'2020-02-24 17:49:03','2020-02-24 17:49:03','e234478b-cad6-4c5c-9df1-e1aec0d1dcfd'),('9473c875-a964-4bd4-aa7e-cf37d715a3e3','PRESENTATION','presentation','36a8f2f15ac32cab.jpg',0,'2020-02-24 17:49:03','2020-02-24 17:49:03','e234478b-cad6-4c5c-9df1-e1aec0d1dcfd');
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
-- Table structure for table `tblHabits`
--

DROP TABLE IF EXISTS `tblHabits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblHabits` (
  `fldHabitId` int(11) NOT NULL AUTO_INCREMENT,
  `fldHabitDeleted` tinyint(4) DEFAULT 0,
  `fldHabitCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldHabitModified` datetime DEFAULT NULL,
  `tblSemesters_fldSemesterId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldHabitId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblHabits`
--

LOCK TABLES `tblHabits` WRITE;
/*!40000 ALTER TABLE `tblHabits` DISABLE KEYS */;
INSERT INTO `tblHabits` VALUES (1,0,'2020-03-02 15:56:40','2020-03-02 15:56:40',1);
/*!40000 ALTER TABLE `tblHabits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblHabitsQuestions`
--

DROP TABLE IF EXISTS `tblHabitsQuestions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblHabitsQuestions` (
  `fldHabitQuestionId` int(11) NOT NULL AUTO_INCREMENT,
  `fldHabitQuestionContent` text DEFAULT NULL,
  `fldHabitQuestionCategory` varchar(45) DEFAULT NULL,
  `fldHabitQuestionDeleted` tinyint(4) DEFAULT 0,
  `fldHabitQuestionCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldHabitQuestionModified` datetime DEFAULT NULL,
  `tblHabits_fldHabitId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldHabitQuestionId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblHabitsQuestions`
--

LOCK TABLES `tblHabitsQuestions` WRITE;
/*!40000 ALTER TABLE `tblHabitsQuestions` DISABLE KEYS */;
INSERT INTO `tblHabitsQuestions` VALUES (1,'Concentrate?','concentration_and_memory',0,'2020-03-02 15:56:40','2020-03-02 15:56:40',1),(2,'Read?','reading_and_selecting_the_main_idea',0,'2020-03-02 15:56:40','2020-03-02 15:56:40',1);
/*!40000 ALTER TABLE `tblHabitsQuestions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblHabitsResults`
--

DROP TABLE IF EXISTS `tblHabitsResults`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblHabitsResults` (
  `fldHabitResultId` int(11) NOT NULL AUTO_INCREMENT,
  `fldHabitResultScore` int(11) DEFAULT NULL,
  `fldHabitResultDeleted` tinyint(4) DEFAULT 0,
  `fldHabitResultCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldHabitResultModified` datetime DEFAULT NULL,
  `tblHabitsQuestions_fldHabitQuestionId` int(11) DEFAULT NULL,
  `tblStudents_fldStudentId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldHabitResultId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblHabitsResults`
--

LOCK TABLES `tblHabitsResults` WRITE;
/*!40000 ALTER TABLE `tblHabitsResults` DISABLE KEYS */;
INSERT INTO `tblHabitsResults` VALUES (1,3,0,'2020-03-04 14:37:32','2020-03-04 14:37:32',1,1),(2,5,0,'2020-03-04 14:37:32','2020-03-04 14:37:32',2,1);
/*!40000 ALTER TABLE `tblHabitsResults` ENABLE KEYS */;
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
INSERT INTO `tblNodes` VALUES ('e234478b-cad6-4c5c-9df1-e1aec0d1dcfd','Node','<mxGraphModel><root><mxCell id=\"0\" value=\"concept-map\"/><mxCell id=\"1\" parent=\"0\"/><mxCell id=\"80be84ac-a176-4aa7-81d3-97bc5e8e34c0\" style=\"\" vertex=\"1\"><WORD type=\"word\" as=\"value\"/><mxGeometry x=\"161\" y=\"37\" width=\"200\" height=\"80\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><Array as=\"children\"><mxCell id=\"2\" value=\"word\" style=\"identifier\" vertex=\"1\" connectable=\"0\" parent=\"80be84ac-a176-4aa7-81d3-97bc5e8e34c0\"><mxGeometry x=\"0.5\" y=\"1\" relative=\"1\" as=\"geometry\"/></mxCell><mxCell id=\"5\" value=\"1e3cfa9e326514cd.jpg\" style=\"image\" vertex=\"1\" connectable=\"0\" parent=\"80be84ac-a176-4aa7-81d3-97bc5e8e34c0\"><mxGeometry x=\"0.85\" y=\"0.6\" width=\"30\" height=\"30\" relative=\"1\" as=\"geometry\"/></mxCell></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/></mxCell><mxCell id=\"2\" value=\"word\" style=\"identifier\" vertex=\"1\" connectable=\"0\" parent=\"80be84ac-a176-4aa7-81d3-97bc5e8e34c0\"><mxGeometry x=\"0.5\" y=\"1\" relative=\"1\" as=\"geometry\"/></mxCell><mxCell id=\"5\" value=\"1e3cfa9e326514cd.jpg\" style=\"image\" vertex=\"1\" connectable=\"0\" parent=\"80be84ac-a176-4aa7-81d3-97bc5e8e34c0\"><mxGeometry x=\"0.85\" y=\"0.6\" width=\"30\" height=\"30\" relative=\"1\" as=\"geometry\"/></mxCell><mxCell id=\"9473c875-a964-4bd4-aa7e-cf37d715a3e3\" style=\"\" vertex=\"1\"><PRESENTATION type=\"presentation\" as=\"value\"/><mxGeometry x=\"256\" y=\"145\" width=\"200\" height=\"80\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><Array as=\"children\"><mxCell id=\"3\" value=\"presentation\" style=\"identifier\" vertex=\"1\" connectable=\"0\" parent=\"9473c875-a964-4bd4-aa7e-cf37d715a3e3\"><mxGeometry x=\"0.5\" y=\"1\" relative=\"1\" as=\"geometry\"/></mxCell><mxCell id=\"6\" value=\"36a8f2f15ac32cab.jpg\" style=\"image\" vertex=\"1\" connectable=\"0\" parent=\"9473c875-a964-4bd4-aa7e-cf37d715a3e3\"><mxGeometry x=\"0.85\" y=\"0.6\" width=\"30\" height=\"30\" relative=\"1\" as=\"geometry\"/></mxCell></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/></mxCell><mxCell id=\"3\" value=\"presentation\" style=\"identifier\" vertex=\"1\" connectable=\"0\" parent=\"9473c875-a964-4bd4-aa7e-cf37d715a3e3\"><mxGeometry x=\"0.5\" y=\"1\" relative=\"1\" as=\"geometry\"/></mxCell><mxCell id=\"6\" value=\"36a8f2f15ac32cab.jpg\" style=\"image\" vertex=\"1\" connectable=\"0\" parent=\"9473c875-a964-4bd4-aa7e-cf37d715a3e3\"><mxGeometry x=\"0.85\" y=\"0.6\" width=\"30\" height=\"30\" relative=\"1\" as=\"geometry\"/></mxCell><mxCell id=\"197128b4-81c1-4733-b550-948fdb737c7a\" style=\"\" vertex=\"1\"><QUIZ type=\"quiz\" as=\"value\"/><mxGeometry x=\"334\" y=\"257\" width=\"200\" height=\"80\" as=\"geometry\"/><Array as=\"mxTransient\"><add value=\"id\"/><add value=\"value\"/><add value=\"parent\"/><add value=\"source\"/><add value=\"target\"/><add value=\"children\"/><add value=\"edges\"/></Array><Array as=\"children\"><mxCell id=\"4\" value=\"quiz\" style=\"identifier\" vertex=\"1\" connectable=\"0\" parent=\"197128b4-81c1-4733-b550-948fdb737c7a\"><mxGeometry x=\"0.5\" y=\"1\" relative=\"1\" as=\"geometry\"/></mxCell><mxCell id=\"7\" value=\"197128b4-81c1-4733-b550-948fdb737c7a\" style=\"quiz\" vertex=\"1\" connectable=\"0\" parent=\"197128b4-81c1-4733-b550-948fdb737c7a\"><mxGeometry x=\"0.03\" y=\"0.6\" width=\"30\" height=\"30\" relative=\"1\" as=\"geometry\"/></mxCell></Array><mxCell id=\"1\" parent=\"0\" as=\"parent\"/></mxCell><mxCell id=\"4\" value=\"quiz\" style=\"identifier\" vertex=\"1\" connectable=\"0\" parent=\"197128b4-81c1-4733-b550-948fdb737c7a\"><mxGeometry x=\"0.5\" y=\"1\" relative=\"1\" as=\"geometry\"/></mxCell><mxCell id=\"7\" value=\"197128b4-81c1-4733-b550-948fdb737c7a\" style=\"quiz\" vertex=\"1\" connectable=\"0\" parent=\"197128b4-81c1-4733-b550-948fdb737c7a\"><mxGeometry x=\"0.03\" y=\"0.6\" width=\"30\" height=\"30\" relative=\"1\" as=\"geometry\"/></mxCell></root></mxGraphModel>',0,'2020-02-24 17:49:03','2020-02-24 17:49:03');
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
  `tblQuizQuestions_fldQuizQuestionId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldQuizAnswerId`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblQuizAnswers`
--

LOCK TABLES `tblQuizAnswers` WRITE;
/*!40000 ALTER TABLE `tblQuizAnswers` DISABLE KEYS */;
INSERT INTO `tblQuizAnswers` VALUES (1,'Jeremey',0,0,'2020-02-24 17:48:57','2020-02-24 17:48:57',1),(2,'Jeremy',0,0,'2020-02-24 17:48:57','2020-02-24 17:48:57',1),(3,'Jeremiah',1,0,'2020-02-24 17:48:57','2020-02-24 17:48:57',1),(4,'1',0,0,'2020-02-24 17:48:57','2020-02-24 17:48:57',2),(5,'2',1,0,'2020-02-24 17:48:57','2020-02-24 17:48:57',2);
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
  `tblContents_fldContentId` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`fldQuizQuestionId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblQuizQuestions`
--

LOCK TABLES `tblQuizQuestions` WRITE;
/*!40000 ALTER TABLE `tblQuizQuestions` DISABLE KEYS */;
INSERT INTO `tblQuizQuestions` VALUES (1,'What is your name?',0,'2020-02-24 17:48:57','2020-02-24 17:48:57','197128b4-81c1-4733-b550-948fdb737c7a'),(2,'How many years old?',0,'2020-02-24 17:48:57','2020-02-24 17:48:57','197128b4-81c1-4733-b550-948fdb737c7a');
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
-- Table structure for table `tblSemesters`
--

DROP TABLE IF EXISTS `tblSemesters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblSemesters` (
  `fldSemesterId` int(11) NOT NULL AUTO_INCREMENT,
  `fldSemesterTitle` varchar(45) DEFAULT NULL,
  `fldSemesterActive` tinyint(4) DEFAULT 0,
  `fldSemesterDeleted` tinyint(4) DEFAULT 0,
  `fldSemesterCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldSemesterModified` datetime DEFAULT NULL,
  PRIMARY KEY (`fldSemesterId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblSemesters`
--

LOCK TABLES `tblSemesters` WRITE;
/*!40000 ALTER TABLE `tblSemesters` DISABLE KEYS */;
INSERT INTO `tblSemesters` VALUES (1,'2018 - 2019',1,0,'2020-02-25 14:21:51','2020-02-25 14:21:51');
/*!40000 ALTER TABLE `tblSemesters` ENABLE KEYS */;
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
  `fldStudentAssessed` tinyint(4) DEFAULT 0,
  `fldStudentDeleted` tinyint(4) DEFAULT 0,
  `fldStudentCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldStudentModified` datetime DEFAULT NULL,
  `tblUsers_fldUserId` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`fldStudentId`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblStudents`
--

LOCK TABLES `tblStudents` WRITE;
/*!40000 ALTER TABLE `tblStudents` DISABLE KEYS */;
INSERT INTO `tblStudents` VALUES (1,'Student','Middlename','Sample','9167004314',1,0,'2020-02-06 15:22:37','2020-03-04 14:37:32','3'),(2,'Student 2','Middlename','Test','912121212121',0,0,'2020-02-25 06:29:31','2020-02-25 06:29:30','6'),(3,'Student 3','Middlename','Test','912121212121',0,0,'2020-02-25 06:30:56','2020-02-25 06:30:56','7'),(4,'Student 4','Middlename','Test','912121212121',0,0,'2020-02-25 06:31:15','2020-02-25 06:31:15','8'),(5,'Student 5','Middlename','Test','912121212121',0,0,'2020-02-25 06:32:29','2020-02-25 06:32:29','9'),(6,'Student 6','Middlename','Test','912121212121',0,0,'2020-02-25 06:32:29','2020-02-25 06:32:29','10');
/*!40000 ALTER TABLE `tblStudents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblStudentsAssessments`
--

DROP TABLE IF EXISTS `tblStudentsAssessments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblStudentsAssessments` (
  `fldStudentAssessmentId` int(11) NOT NULL AUTO_INCREMENT,
  `fldStudentAssessmentScore` varchar(45) DEFAULT NULL,
  `fldStudentAssessmentPercentage` varchar(45) DEFAULT NULL,
  `fldStudentAssessmentDeleted` tinyint(4) DEFAULT 0,
  `fldStudentAssessmentCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldStudentAssessmentModified` datetime DEFAULT NULL,
  `tblStudents_fldStudentId` int(11) DEFAULT NULL,
  `tblAssessments_fldAssessmentId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldStudentAssessmentId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblStudentsAssessments`
--

LOCK TABLES `tblStudentsAssessments` WRITE;
/*!40000 ALTER TABLE `tblStudentsAssessments` DISABLE KEYS */;
/*!40000 ALTER TABLE `tblStudentsAssessments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblStudentsCourses`
--

DROP TABLE IF EXISTS `tblStudentsCourses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tblStudentsCourses` (
  `fldStudentCourseId` int(11) NOT NULL AUTO_INCREMENT,
  `fldStudentCourseDeleted` tinyint(4) DEFAULT 0,
  `fldStudentCourseCreated` timestamp NULL DEFAULT current_timestamp(),
  `fldStudentCourseModified` datetime DEFAULT NULL,
  `tblStudents_fldStudentId` int(11) DEFAULT NULL,
  `tblTeachersCourses_fldTeacherCourseId` int(11) DEFAULT NULL,
  PRIMARY KEY (`fldStudentCourseId`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblStudentsCourses`
--

LOCK TABLES `tblStudentsCourses` WRITE;
/*!40000 ALTER TABLE `tblStudentsCourses` DISABLE KEYS */;
INSERT INTO `tblStudentsCourses` VALUES (1,0,'2020-02-25 06:22:23','2020-03-04 16:40:39',1,2),(2,0,'2020-02-25 06:37:05','2020-02-25 06:37:05',2,2),(3,0,'2020-02-25 06:37:10','2020-02-25 06:37:10',3,2),(4,0,'2020-02-25 06:37:16','2020-02-25 06:37:16',6,2),(5,0,'2020-03-01 16:18:13','2020-03-01 16:18:13',NULL,NULL);
/*!40000 ALTER TABLE `tblStudentsCourses` ENABLE KEYS */;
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
  `tblSemesters_fldSemesterId` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`fldTeacherCourseId`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblTeachersCourses`
--

LOCK TABLES `tblTeachersCourses` WRITE;
/*!40000 ALTER TABLE `tblTeachersCourses` DISABLE KEYS */;
INSERT INTO `tblTeachersCourses` VALUES (1,0,'2020-02-18 16:37:02','2020-02-18 16:38:29',1,1,'1'),(2,0,'2020-02-18 16:39:06','2020-02-26 11:48:10',2,2,'1');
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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblUsers`
--

LOCK TABLES `tblUsers` WRITE;
/*!40000 ALTER TABLE `tblUsers` DISABLE KEYS */;
INSERT INTO `tblUsers` VALUES (1,'admin','$2a$12$ypcl1RwEmUG5lal9dmaBnO0P78P.qrH2ZaOTpcCxy3kt7ybEujhYW',1,'2020-02-06 15:22:37','2020-02-06 15:22:37',0,1),(2,'jptiposo','$2a$12$xnupgn/yvq.wwcqcLpQ17.CoFPj0G9lFvbr4naOi1hreY7lz0z9mS',1,'2020-02-06 15:22:37','2020-02-13 14:01:56',0,1),(3,'student1','$2a$12$lPEXGG5PifGemLk0pe6dM.gyaQ3x2vPswOUS3PDbRp4o5LQZYM5SO',1,'2020-02-06 15:22:37','2020-02-16 16:12:30',0,3),(4,'teacher1','$2a$12$OSyW/5I59NSsj/qj/x2P1OtA/pc/vo4q69TdBX7bHwhrinAJ5EKRi',1,'2020-02-06 15:22:37','2020-02-16 16:16:12',0,2),(5,'teacher2','$2a$12$38N5miXXga8JJGXCvcrd9.1CLoSOBZ/wuiblTBoBe2mT6ApfHUweO',1,'2020-02-06 15:22:37','2020-02-16 16:39:35',0,2),(6,'student2','$2a$12$5/As/g5tLFkCGR8WeFqdP.D0FrUw2rwZm/vzOBHyXVH3A/Eb1vTPa',1,'2020-02-25 06:29:31','2020-02-25 06:29:30',0,3),(7,'student3','$2a$12$Ws9tu8gYzUZnZY3aPfIEhuzPtspKHecktCiS8bgJmw6GAvcAS.eTG',1,'2020-02-25 06:30:56','2020-02-25 06:30:56',0,3),(8,'student4','$2a$12$lvwcLV9kgk35Yt6bboFXvuNI0hpDIDdIqtWtpxwVnNLiUcUMoTsk.',1,'2020-02-25 06:31:15','2020-02-25 06:31:15',0,3),(9,'student5','$2a$12$s3CdlZHz/0X/rQLwJftFN.IA16Z30Ih/K1u2Z/7Nsb591MLI77JC.',1,'2020-02-25 06:32:29','2020-02-25 06:32:29',0,3),(10,'student6','$2a$12$WDRgnnHBadRD9pQRG2q9wOtA/Qgw6ZD6RpgQ9MYQFx8DA5YdR9tSC',1,'2020-02-25 06:32:47','2020-02-25 06:32:47',0,3);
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

-- Dump completed on 2020-03-30 20:54:22
