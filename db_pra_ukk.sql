-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 05, 2025 at 10:27 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pra_ukk`
--

-- --------------------------------------------------------

--
-- Table structure for table `task`
--

CREATE TABLE `task` (
  `id` int NOT NULL,
  `task_name` varchar(100) NOT NULL,
  `prioritas` enum('cukup','biasa','penting') NOT NULL,
  `deadline` date NOT NULL,
  `status` enum('belum','selesai') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'belum',
  `user_id` int NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `keterangan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `task`
--

INSERT INTO `task` (`id`, `task_name`, `prioritas`, `deadline`, `status`, `user_id`, `deleted_at`, `created_at`, `updated_at`, `keterangan`) VALUES
(1, 'tesar', 'penting', '2025-10-29', 'belum', 1, NULL, '2025-10-03 16:03:48', '2025-10-05 22:23:40', 'asd'),
(3, '1234', 'cukup', '2025-10-03', 'selesai', 1, NULL, '2025-10-03 11:25:14', '2025-10-04 23:06:37', '123'),
(4, '1234', 'cukup', '2025-10-16', 'selesai', 1, NULL, '2025-10-03 11:25:26', '2025-10-05 22:23:37', '123'),
(5, '1', 'cukup', '2025-09-27', '', 1, '2025-10-03 23:06:13', '2025-10-03 11:26:10', '2025-10-03 23:06:13', '123'),
(6, '1', 'penting', '2025-09-27', 'selesai', 1, '2025-10-04 00:11:49', '2025-10-03 11:26:52', '2025-10-04 00:11:49', '123'),
(7, '11412414221', 'cukup', '2025-10-03', '', 1, '2025-10-03 23:06:15', '2025-10-03 12:46:16', '2025-10-03 23:06:15', '123'),
(8, 'tesar', 'cukup', '2025-10-29', 'belum', 1, '2025-10-04 00:12:20', '2025-10-04 00:12:18', '2025-10-04 00:12:20', 'asd'),
(9, 'tesar', 'cukup', '2025-10-29', 'belum', 1, '2025-10-04 00:12:45', '2025-10-04 00:12:43', '2025-10-04 00:12:45', 'asd'),
(10, 'tesar', 'cukup', '2025-10-29', 'belum', 1, '2025-10-04 00:13:28', '2025-10-04 00:13:26', '2025-10-04 00:13:28', 'asd'),
(11, 'tesanj', 'penting', '2025-01-02', 'belum', 1, NULL, '2025-10-04 00:14:24', '2025-10-05 22:22:21', 'asd'),
(12, 'dasdasaaas', 'penting', '2025-10-04', 'selesai', 2, NULL, '2025-10-04 09:53:49', '2025-10-04 12:56:15', '123'),
(14, 'deletetryue', 'cukup', '2025-10-04', 'selesai', 2, NULL, '2025-10-04 10:21:08', '2025-10-05 22:23:42', '123');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `balance` decimal(20,2) NOT NULL,
  `status` enum('free','trial','premium') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'free'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `balance`, `status`) VALUES
(1, 'owner', '$2y$10$P8TXu531bZSEUdfyge22b.g5MMOzlghL99ZSVaHxWfzFdKk7IYWdW', 10000000.00, 'premium'),
(2, 'owner1', '$2y$10$1MvtwpsrC7x6jxMXjBHgAunmcC3XUor2pvGRv2ztPrpvtm.DrS552', 0.00, 'free'),
(3, 'sahroni', '$2y$10$k/0jECPz9YdiVa2z8BT7l.Vt.NC5Nn8uvQeZo5ILaO9boJPrrbyDe', 0.00, 'free');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `task`
--
ALTER TABLE `task`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `task`
--
ALTER TABLE `task`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `task`
--
ALTER TABLE `task`
  ADD CONSTRAINT `task_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
