-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 12, 2025 at 09:07 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nkb_y_main`
--

-- --------------------------------------------------------

--
-- Table structure for table `organizations`
--

CREATE TABLE `organizations` (
  `id` int(11) NOT NULL,
  `ref_name` varchar(200) NOT NULL,
  `ref_db` varchar(150) NOT NULL,
  `date` date NOT NULL,
  `u_room` int(11) NOT NULL,
  `backup` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `organizations`
--

INSERT INTO `organizations` (`id`, `ref_name`, `ref_db`, `date`, `u_room`, `backup`) VALUES
(187, 'Uzjakl}Shgklgdau}Uzmjuz}Aflwjfslagfsd}>USUA.', 'org_1871', '2023-11-12', 1, '1970-01-01'),
(216, 'Lzw}Uzmjuz}Gx}Hwflwugkl', 'org_2161', '2024-03-21', 1, '1970-01-01'),
(218, 'Lzw}Uzmjuz}Gx}Hwflwugkl', 'org_2182', '2024-05-15', 2, '1970-01-01'),
(219, 'Uzjakl}Shgklgdau}Uzmjuz', 'org_2192', '2024-05-31', 2, '2024-05-31');

-- --------------------------------------------------------

--
-- Table structure for table `org_users`
--

CREATE TABLE `org_users` (
  `id` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `org_id` int(11) NOT NULL,
  `m_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `org_users`
--

INSERT INTO `org_users` (`id`, `u_id`, `org_id`, `m_id`) VALUES
(124, 1, 187, 1),
(144, 1, 216, 1),
(146, 2, 218, 1),
(147, 2, 219, 0),
(149, 6, 218, 2);

-- --------------------------------------------------------

--
-- Table structure for table `u_grps`
--

CREATE TABLE `u_grps` (
  `id` int(11) NOT NULL,
  `pw` varchar(200) NOT NULL,
  `date` date NOT NULL DEFAULT current_timestamp(),
  `taken_by` int(11) NOT NULL,
  `type` tinyint(1) NOT NULL,
  `room` int(11) NOT NULL,
  `a_k` bigint(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `u_grps`
--

INSERT INTO `u_grps` (`id`, `pw`, `date`, `taken_by`, `type`, `room`, `a_k`) VALUES
(1, '74d44b5357a55bc2c898cf1b886f34dc4e468baa', '1988-11-14', 0, 1, 1, 20251012071011),
(2, '83a14f7f61185c9ab90bc1f50858225a67c50d3f', '2023-10-20', 0, 1, 2, 20241001101022),
(4, '7fa0bb5430186847b7541eafe1c56ae72d2e0e09', '2024-01-31', 2, 3, 2, 20240130100124),
(5, '1200703571cb2172cf2ad5fd60b22adc70b76517', '2024-01-31', 2, 3, 2, 20240130110125),
(6, 'ff4b26c4f33c0829c09f33a3267cf824e3a93442', '2024-08-10', 2, 3, 2, 20240809090826);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `organizations`
--
ALTER TABLE `organizations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `org_users`
--
ALTER TABLE `org_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `u_grps`
--
ALTER TABLE `u_grps`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `organizations`
--
ALTER TABLE `organizations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=221;

--
-- AUTO_INCREMENT for table `org_users`
--
ALTER TABLE `org_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=150;

--
-- AUTO_INCREMENT for table `u_grps`
--
ALTER TABLE `u_grps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
