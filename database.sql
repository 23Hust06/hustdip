-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: hust
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `apartments`
--

DROP TABLE IF EXISTS `apartments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `apartments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(18,2) NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `area` decimal(10,2) NOT NULL,
  `rooms` int NOT NULL,
  `floor` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `completionDate` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `shortDescription` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imageUrl` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `isPopular` tinyint(1) DEFAULT '0',
  `isActive` tinyint(1) DEFAULT '1',
  `buildingNumber` int DEFAULT NULL,
  `hasBalcony` tinyint(1) DEFAULT '0',
  `renovationType` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apartments`
--

LOCK TABLES `apartments` WRITE;
/*!40000 ALTER TABLE `apartments` DISABLE KEYS */;
INSERT INTO `apartments` VALUES (1,'Студия \"Уют\" 31 м²',52500000.00,'studio',31.20,0,'2-5','4 кв. 2025','Квартира-студия 31,2 м². Жилая зона 19,0 м², кухня-ниша 4,2 м², санузел 4,3 м², прихожая 3,7 м². Уютная студия с панорамными окнами. Идеально подходит для одного человека или пары. Высокие потолки 3.2м.','Студия 31.2м²: жилая 19.0м², кухня 4.2м²','http://localhost:3047/images/apartments/studio1.jpg',1,1,1,1,'chistovaya','2026-06-11 20:02:34','2026-06-11 20:32:56'),(2,'Студия \"Скандинавия\" 33 м²',5480000.00,'studio',33.00,0,'6-10','4 кв. 2025','Квартира-студия 33,0 м². Жилая зона 21,4 м², кухня-ниша 4,7 м², санузел 4,2 м², прихожая 2,7 м². Светлая студия в скандинавском стиле. Окна выходят во двор.','Студия 33.0м²: жилая 21.4м², кухня 4.7м²','/images/apartments/studio2.jpg',0,1,1,1,'predchistovaya','2026-06-11 20:02:34','2026-06-11 20:02:34'),(3,'Студия \"Минимализм\" 28 м²',5650000.00,'studio',28.70,0,'11-15','1 кв. 2026','Квартира-студия 28,7 м². Жилая зона 18,3 м², кухня 4,5 м², санузел 3,8 м², прихожая 3,6 м². Компактная студия с зонированием пространства. Возможность сделать отдельную спальню.','Студия 28.7м²: жилая 18.3м², кухня 4.5м²','/images/apartments/studio3.jpg',1,1,2,1,'chernovaya','2026-06-11 20:02:34','2026-06-11 20:02:34'),(4,'Студия \"Эконом\" 27 м²',4990000.00,'studio',27.90,0,'2-7','4 кв. 2025','Квартира-студия 27,9 м². Жилая зона 17,1 м², кухня 5,1 м², санузел 3,9 м², прихожая 3,8 м². Компактная и функциональная студия по доступной цене. Удачное расположение - рядом с лифтом.','Студия 27.9м²: жилая 17.1м², кухня 5.1м²','/images/apartments/studio4.jpg',0,1,2,0,'chernovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(5,'Студия \"Премиум\" 29 м²',6150000.00,'studio',29.50,0,'16-20','2 кв. 2026','Комната-студия 18,5 м², кухня-ниша 5,0 м², санузел 3,8 м², прихожая 3,2 м². Премиальная студия с оригинальной планировкой. Два окна, панорамный вид на город.','Студия 29.5м²: жилая 18.5м², кухня 5.0м²','/images/apartments/studio5.jpg',1,1,3,1,'chistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(6,'1-комнатная \"Комфорт\" 38 м²',7250000.00,'onebedroom',38.20,1,'3-8','4 кв. 2025','Однокомнатная квартира общей площадью 38.2 м². Жилая комната 14,4 м², кухня 10,9 м², санузел 6,0 м², прихожая 3,9 м², кладовая 2,6 м². Уютная квартира с изолированной комнатой. Раздельный санузел. Лоджия 3м².','1-комнатная 38.2м²: комната 14.4м², кухня 10.9м²','/images/apartments/onebed1.jpg',1,1,1,1,'chistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(7,'1-комнатная \"Семейная\" 39 м²',7680000.00,'onebedroom',39.20,1,'7-12','4 кв. 2025','Однокомнатная квартира 39.2 м². Жилая комната 12,0 м², кухня 7,8 м², санузел 6,5 м², прихожая 1,1 м². Просторная квартира для семьи с ребенком. Две лоджии (3м² и 2.5м²).','1-комнатная 39.2м²: комната 12.0м², кухня 7.8м²','/images/apartments/onebed2.jpg',0,1,1,1,'predchistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(8,'1-комнатная \"Евро\" 45 м²',8120000.00,'onebedroom',45.00,1,'10-15','1 кв. 2026','Квартира евро-формата. Просторная планировка с панорамными окнами, вид на парк. Удачное расположение комнат.','1-комнатная евро 45м²','/images/apartments/onebed3.jpg',1,1,2,1,'chistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(9,'1-комнатная \"Студия плюс\" 40 м²',6980000.00,'onebedroom',40.20,1,'2-6','4 кв. 2025','Просторная однокомнатная квартира 40.2 м². Гостиная 16.2 м², кухня 12.2 м². Компактная квартира с хорошей планировкой. Раздельный санузел. Кладовка 1.5м².','1-комнатная 40.2м²: гостиная 16.2м², кухня 12.2м²','/images/apartments/onebed4.jpg',0,1,2,0,'chernovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(10,'1-комнатная \"Люкс\" 48 м²',8750000.00,'onebedroom',48.00,1,'14-18','2 кв. 2026','Премиальная однокомнатная квартира улучшенной планировки. Гардеробная, большая лоджия 6м². Два санузла. Вид на город.','1-комнатная премиум 48м²','/images/apartments/onebed5.jpg',1,1,3,1,'chistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(11,'2-комнатная \"Классика\" 55 м²',10250000.00,'twobedroom',55.20,2,'5-11','1 кв. 2026','Классическая двухкомнатная квартира 55.2 м². Жилая комната 14.6 м², спальня 12.5 м², кухня 10.6 м², санузел 4.9 м², прихожая 4.0 м², кладовая 2.5 м², лоджия 3.5 м², коридор 2.6 м². Изолированные комнаты.','2-комнатная 55.2м²: комната 14.6м², спальня 12.5м²','/images/apartments/two1.jpg',1,1,1,1,'chistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(12,'2-комнатная \"Семейная\" 57 м²',10980000.00,'twobedroom',57.70,2,'9-15','1 кв. 2026','Просторная двухкомнатная квартира 57.7 м². Жилая комната 18.3 м², спальня 13.7 м², кухня 11.7 м², санузел 3.0 м², прихожая 9.0 м², кладовая 1.4 м². Для семьи с двумя детьми. Три лоджии.','2-комнатная 57.7м²: комната 18.3м², спальня 13.7м²','/images/apartments/two2.jpg',0,1,1,1,'predchistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(13,'2-комнатная \"Улучшенная\" 65 м²',11560000.00,'twobedroom',65.10,2,'13-18','2 кв. 2026','Улучшенная планировка двухкомнатной квартиры 65.1 м². Жилая комната 22.5 м², спальня 17.3 м², кухня 10.4 м², санузел 9.1 м², коридор 4.1 м², кладовая 1.7 м². Два санузла.','2-комнатная 65.1м²: комната 22.5м², спальня 17.3м²','/images/apartments/two3.jpg',1,1,2,1,'chistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(14,'2-комнатная \"Распашонка\" 54 м²',9850000.00,'twobedroom',54.20,2,'4-8','4 кв. 2025','Квартира-распашонка 54.2 м² с окнами на две стороны. Жилая комната 18.7 м², спальня 12.3 м², кухня 11.7 м², санузел 4.0 м², коридор 6.0 м², прихожая 1.5 м². Очень светлая.','2-комнатная 54.2м²: комната 18.7м², спальня 12.3м²','/images/apartments/two4.jpg',0,1,2,0,'chernovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(15,'2-комнатная \"Премиум\" 72 м²',12450000.00,'twobedroom',72.00,2,'16-22','2 кв. 2026','Премиальная двухкомнатная квартира с панорамными окнами и большой террасой 12м². Вид на город. Улучшенная планировка.','2-комнатная 72м² с террасой','/images/apartments/two5.jpg',1,1,3,1,'chistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(16,'3-комнатная \"Простор\" 73 м²',13850000.00,'threebedroom',73.80,3,'6-12','2 кв. 2026','Просторная трехкомнатная квартира 73.8 м². Жилая комната 15.8 м², спальня 12.1 м², детская 12.1 м², кухня 12.0 м², санузел 4.2 м², прихожая 10.0 м², кладовая 1.6 м². Три изолированные комнаты.','3-комнатная 73.8м²: комнаты 15.8, 12.1, 12.1м²','/images/apartments/three1.jpg',1,1,1,1,'chistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(17,'3-комнатная \"Комфорт\" 78 м²',14620000.00,'threebedroom',78.80,3,'10-16','2 кв. 2026','Комфортная трехкомнатная квартира 78.8 м². Жилая комната 24.0 м², спальня 15.2 м², детская 14.6 м², кухня 14.0 м², санузел 4.0 м², прихожая 2.8 м², коридор 1.6 м², лоджия 1.6 м². Два санузла.','3-комнатная 78.8м²: комнаты 24.0, 15.2, 14.6м²','/images/apartments/three2.jpg',0,1,1,1,'predchistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(18,'3-комнатная \"Семейная\" 89 м²',15870000.00,'threebedroom',89.40,3,'14-20','2 кв. 2026','Просторная трехкомнатная квартира для большой семьи. Удобная планировка, большая кухня-гостиная, три изолированные комнаты. Четыре лоджии. Две кладовые.','3-комнатная 89.4м², 4 лоджии','/images/apartments/three3.jpg',1,1,2,1,'chistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(19,'3-комнатная \"Угловая\" 80 м²',13480000.00,'threebedroom',80.50,3,'5-9','1 кв. 2026','Угловая трехкомнатная квартира 80.5 м² с окнами на три стороны. Жилая комната 16.3 м², спальня 14.4 м², детская 10.6 м², кухня 6.2 м², санузел 4.1 м², прихожая 5.7 м². Много света и воздуха.','3-комнатная 80.5м² угловая: комнаты 16.3, 14.4, 10.6м²','/images/apartments/three4.jpg',0,1,2,0,'chernovaya','2026-06-11 20:16:51','2026-06-11 20:16:51'),(20,'3-комнатная \"Президент\" 94 м²',18500000.00,'threebedroom',94.60,3,'17-24','2 кв. 2026','Элитная трехкомнатная квартира 94.6 м² с панорамным видом на город. Жилая комната 20.3 м², спальня 18.3 м², детская 15.8 м², кухня 14.6 м², санузел 5.3 м², прихожая 12.2 м², кладовая 2.9 м². Терраса 12м². Три санузла. Сауна.','3-комнатная 94.6м² с террасой: комнаты 20.3, 18.3, 15.8м²','/images/apartments/three5.jpg',1,1,3,1,'chistovaya','2026-06-11 20:16:51','2026-06-11 20:16:51');
/*!40000 ALTER TABLE `apartments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carouselimages`
--

DROP TABLE IF EXISTS `carouselimages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carouselimages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `imageUrl` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sortOrder` int DEFAULT '0',
  `isActive` tinyint(1) DEFAULT '1',
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carouselimages`
--

LOCK TABLES `carouselimages` WRITE;
/*!40000 ALTER TABLE `carouselimages` DISABLE KEYS */;
INSERT INTO `carouselimages` VALUES (7,'/images/carousel/building1.jpg','Вид на комплекс',1,1,'2026-06-11 20:02:34'),(8,'/images/carousel/building2.jpg','Внутренний двор',2,1,'2026-06-11 20:02:34'),(9,'/images/carousel/building3.jpg','Детская площадка',3,1,'2026-06-11 20:02:34');
/*!40000 ALTER TABLE `carouselimages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contactsubmissions`
--

DROP TABLE IF EXISTS `contactsubmissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contactsubmissions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `apartmentId` int DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'new',
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `processedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contactsubmissions`
--

LOCK TABLES `contactsubmissions` WRITE;
/*!40000 ALTER TABLE `contactsubmissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `contactsubmissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mortgageapplications`
--

DROP TABLE IF EXISTS `mortgageapplications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mortgageapplications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `propertyPrice` decimal(18,2) DEFAULT NULL,
  `initialPayment` decimal(5,2) DEFAULT NULL,
  `loanTerm` int DEFAULT NULL,
  `monthlyPayment` decimal(18,2) DEFAULT NULL,
  `bank` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'new',
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `processedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mortgageapplications`
--

LOCK TABLES `mortgageapplications` WRITE;
/*!40000 ALTER TABLE `mortgageapplications` DISABLE KEYS */;
INSERT INTO `mortgageapplications` VALUES (1,'dsfdg','+7 933 933 59 56','kurochknsergey2006@gmail.com',8120000.00,20.00,20,NULL,'none','Льготная программа: стандартная, ставка: 6.6%','processed','2026-06-11 20:30:44','2026-06-11 20:31:06');
/*!40000 ALTER TABLE `mortgageapplications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `news` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `shortContent` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imageUrl` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `isImportant` tinyint(1) DEFAULT '0',
  `isActive` tinyint(1) DEFAULT '1',
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (1,'Начало строительства третьей очереди','Мы рады сообщить о начале строительства третьей очереди нашего жилого комплекса \"Hust\". Новые корпуса будут сданы в 4 квартале 2026 года. В продажу поступили квартиры с улучшенными планировками. Все квартиры в новых корпусах будут сдаваться с чистовой отделкой премиум-класса. Начало продаж запланировано на май 2026 года.','Начало строительства третьей очереди ЖК \"HUST\". Новые корпуса сдадут в 2026 году.','/images/news/news1.jpg','2026-03-01',1,1,'2026-06-11 20:02:34'),(2,'Открытие нового детского сада','На территории комплекса открылся новый детский сад \"Столичный\" на 150 мест. Современное оборудование, бассейн и опытные педагоги. Детский сад оснащен по последнему слову техники: интерактивные доски, сенсорные комнаты, спортивный зал и бассейн. Прием детей осуществляется с 2 до 7 лет.','Открытие нового детского сада на 150 мест с бассейном.','/images/news/news2.jpg','2026-02-15',1,1,'2026-06-11 20:02:34'),(3,'Скидки на квартиры с отделкой','При покупке квартиры с отделкой до конца месяца - скидка 5% на все квартиры в корпусах 1 и 2. Воспользуйтесь выгодным предложением и получите квартиру с дизайнерским ремонтом по сниженной цене. В стоимость включены: входные и межкомнатные двери, напольные покрытия, обои под покраску, сантехника и электрика.','Скидка 5% на квартиры с отделкой до конца месяца.','/images/news/news3.jpg','2026-02-20',0,1,'2026-06-11 20:02:34'),(4,'Запуск ипотечной программы','Запущена новая ипотечная программа с господдержкой. Первоначальный взнос от 15%, ставка от 6.5% годовых. Программа распространяется на все квартиры в комплексе. Специальные условия для молодых семей и работников бюджетной сферы. Подробности у менеджеров отдела продаж.','Ипотека с господдержкой от 6.5%','/images/news/news4.jpg','2026-03-05',1,1,'2026-06-11 20:02:34');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotions`
--

DROP TABLE IF EXISTS `promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `shortDescription` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imageUrl` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discountPercent` int DEFAULT '0',
  `validFrom` date DEFAULT NULL,
  `validTo` date DEFAULT NULL,
  `isActive` tinyint(1) DEFAULT '1',
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions`
--

LOCK TABLES `promotions` WRITE;
/*!40000 ALTER TABLE `promotions` DISABLE KEYS */;
INSERT INTO `promotions` VALUES (1,'Запуск ипотечной программы','Запущена новая ипотечная программа с господдержкой. Первоначальный взнос от 15%, ставка от 6.5% годовых. Программа распространяется на все квартиры в комплексе. Специальные условия для молодых семей и работников бюджетной сферы.','Ипотека с господдержкой от 6.5%','/images/promo/promo1.jpg',0,'2026-03-01','2026-12-31',1,'2026-06-11 20:02:34'),(2,'Ипотека с господдержкой','Специальные условия ипотеки с господдержкой для семей с детьми. Первоначальный взнос от 10%, ставка от 5.5% годовых. Программа действует для семей, в которых с 2018 по 2025 год родился ребенок. Максимальная сумма кредита - 12 млн рублей.','Ипотека для семей с детьми от 5.5%','/images/promo/promo2.jpg',0,'2026-03-01','2026-12-31',1,'2026-06-11 20:02:34'),(3,'Трейд-ин','Обмен старой квартиры на новую с доплатой. Программа trade-in позволяет быстро и выгодно обменять ваше жилье. Мы принимаем квартиры в любом районе города. Оценка производится бесплатно в течение одного дня. Возможен обмен с доплатой или рассрочкой.','Обмен старой квартиры на новую','/images/promo/promo3.jpg',0,'2026-03-01','2026-06-30',1,'2026-06-11 20:02:34');
/*!40000 ALTER TABLE `promotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'manager',
  `lastLogin` datetime DEFAULT NULL,
  `isActive` tinyint(1) DEFAULT '1',
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (5,'admin','$2b$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,'superadmin',NULL,1,'2026-06-11 20:02:34');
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

-- Dump completed on 2026-06-11 21:04:41
