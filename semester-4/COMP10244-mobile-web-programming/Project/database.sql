-- -- phpMyAdmin SQL Dump
-- -- version 4.8.5
-- -- https://www.phpmyadmin.net/
-- --
-- -- Host: localhost
-- -- Generation Time: Nov 26, 2020 at 04:12 AM
-- -- Server version: 10.1.38-MariaDB
-- -- PHP Version: 7.3.4

-- SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
-- SET AUTOCOMMIT = 0;
-- START TRANSACTION;
-- SET time_zone = "+00:00";


-- /*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
-- /*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
-- /*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
-- /*!40101 SET NAMES utf8mb4 */;

-- --
-- -- Database: `restaurant_management`
-- --

-- -- --------------------------------------------------------

-- --
-- -- Table structure for table `restaurant`
-- --

CREATE TABLE `restaurant` (
  `restaurant_name` varchar(50) NOT NULL,
  `address` text NOT NULL,
  `rating` int(11) DEFAULT NULL,
  `favorite` bit(1) NOT NULL DEFAULT b'0',
  `restaurant_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --
-- -- Indexes for dumped tables
-- --

-- --
-- -- Indexes for table `restaurant`
-- --
ALTER TABLE `restaurant`
  ADD PRIMARY KEY (`restaurant_id`);

-- --
-- -- AUTO_INCREMENT for dumped tables
-- --

-- --
-- -- AUTO_INCREMENT for table `restaurant`
-- --
ALTER TABLE `restaurant`
  MODIFY `restaurant_id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

-- /*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
-- /*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
-- /*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
USE restaurant_management;

INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES ('Island Hi Eatery','1150 King St E, Hamilton, ON L8M 1E8',5,b'1');
INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES ('Cora - Burlington - North','2455 Appleby Line, Burlington, ON L7L 0B6',4,b'0');
INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES ('Earth to Table: Bread Bar Locke','258 Locke St S, Hamilton, ON L8P 4B9',4,b'0');
INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES ('The Mule','41 King William St, Hamilton, ON L8R 1A2',5,b'0');
INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES ('Planted in Hamilton','225 John St S Unit 1, Hamilton, ON L8N 2C7',5,b'1');
INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES ('Mattson & Co.','225 Locke St S, Hamilton, ON L8P 4B6',4,b'0');
INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES ('The Burnt Tongue','10 Cannon St E, Hamilton, ON L8L 1Z5',5,b'0');
INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES ('Motel Restaurant','359 Barton St E, Hamilton, ON L8L 2X8',3,b'1');
INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES ('HAMBRGR King William','49 King William St, Hamilton, ON L8R 1A2',5,b'0');
INSERT INTO restaurant(restaurant_name, address, rating, favorite) VALUES ('Charred Rotisserie House','244 James St N, Hamilton, ON L8R 2L2',4,b'1');