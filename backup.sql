
DROP TABLE IF EXISTS `clients`;

CREATE TABLE `clients` (
  `client_id` int(11) NOT NULL AUTO_INCREMENT,
  `nom_complet` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `cin` varchar(50) NOT NULL,
  `telephone` varchar(50) DEFAULT NULL,
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp(),
  `agent_id` int(11) NOT NULL,
  PRIMARY KEY (`client_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `cin` (`cin`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;



LOCK TABLES `clients` WRITE;

INSERT INTO `clients` VALUES (1,'Marshall Higgins','tibytif@mailinator.com','h450','+1 (741) 761-5632','2024-08-22 15:12:21',1),(2,'Martina Carpenter','kuqejaw@mailinator.com','lk5554','+1 (629) 619-6757','2025-12-17 10:29:45',0);

UNLOCK TABLES;


DROP TABLE IF EXISTS `comptes`;

CREATE TABLE `comptes` (
  `compte_id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `type_compte` enum('courant','épargne') NOT NULL,
  `solde` decimal(12,2) DEFAULT 0.00,
  `statut` enum('actif','inactif') DEFAULT 'actif',
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp(),
  `agent_id` int(11) NOT NULL,
  PRIMARY KEY (`compte_id`),
  KEY `client_id` (`client_id`),
  CONSTRAINT `comptes_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `clients` (`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

LOCK TABLES `comptes` WRITE;

INSERT INTO `comptes` VALUES (1,1,'épargne',8560000.00,'inactif','2024-08-26 22:00:00',1),(6,1,'courant',79920.00,'actif','2025-12-17 11:21:18',0),(7,1,'courant',80000.00,'actif','2025-12-17 11:21:55',0),(8,1,'épargne',4000.00,'actif','2025-12-17 14:10:36',0),(9,1,'épargne',80000.00,'actif','2025-12-17 14:11:49',0),(10,2,'courant',800000.00,'actif','2025-12-18 10:59:32',0);

UNLOCK TABLES;



DROP TABLE IF EXISTS `transactions`;

CREATE TABLE `transactions` (
  `transaction_id` int(11) NOT NULL AUTO_INCREMENT,
  `compte_id` int(11) NOT NULL,
  `type_transaction` enum('depot','retrait') NOT NULL,
  `montant` decimal(12,2) NOT NULL,
  `date_transaction` timestamp NOT NULL DEFAULT current_timestamp(),
  `agent_id` int(11) NOT NULL,
  PRIMARY KEY (`transaction_id`),
  KEY `compte_id` (`compte_id`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`compte_id`) REFERENCES `comptes` (`compte_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


LOCK TABLES `transactions` WRITE;

INSERT INTO `transactions` VALUES (1,1,'depot',5000.00,'2025-12-10 08:21:29',1),(2,1,'depot',5000.00,'2025-12-27 09:09:33',1),(3,1,'depot',500.00,'2025-12-17 09:20:21',1),(8,6,'',80.00,'2025-12-17 14:47:01',0),(13,1,'retrait',5000.00,'2025-12-18 13:44:14',0);

UNLOCK TABLES;


DROP TABLE IF EXISTS `utilisateur`;

CREATE TABLE `utilisateur` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','agent') DEFAULT 'agent',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


LOCK TABLES `utilisateur` WRITE;

INSERT INTO `utilisateur` VALUES (1,'mohamed','mohamedlfarh7@gmail.com','$2y$10$zNn9eiYQfOLLfujDJ32HI.MVDWtGrDVWbik7WW7tVnIiw4nS/bzyu','admin'),(2,'Jonah Walters','pahisyxo@mailinator.com','$2y$10$Yyhu.32Zhofvsuzuu3M3W.KTpNb7xNQrCltoYEwq5mHz4uC1PDHci','agent');

UNLOCK TABLES;

