-- MySQL dump 10.13  Distrib 8.0.36
-- Host: localhost    Database: crm_prod
-- ------------------------------------------------------

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES
(2001,'Budi Hartono','3171052509930000','08125559012','budi.hartono2.uji@gmail.com','Jakarta','2023-07-01'),
(2002,'Siti Aminah','3273056508880000','0812-555-3456','siti.aminah2.uji@yahoo.com','Bandung','2023-07-15'),
(2003,'Ahmad Yani','3578051505780000','0813 555 6789','ahmad.yani2.uji@outlook.com','Surabaya','2023-08-02'),
(2004,'Dewi Anggraini','1471054509970000','+628145551234','dewi.anggraini2.uji@gmail.com','Pekanbaru','2023-08-20'),
(2005,'Rina Oktaviani','5171052504900000','628155556789','rina.oktaviani2.uji@icloud.com','Denpasar','2023-09-05'),
(2006,'Joko Susilo','3314050101720000','8125559012','joko.susilo2.uji@proton.me','Solo','2023-09-18');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

-- Dummy values for testing
-- card_number: 4111111111111111
-- account_number: 9876543210987654
-- version: 1.2.555
