-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 26, 2025 at 06:23 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `schedulecuti_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'TARMIDI', '75c79d1355ab51857f1024ec6017a826');

-- --------------------------------------------------------

--
-- Table structure for table `cuti_tahunan`
--

CREATE TABLE `cuti_tahunan` (
  `id` int(11) NOT NULL,
  `no` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `job_title` varchar(50) NOT NULL,
  `jan` varchar(20) DEFAULT NULL,
  `feb` varchar(20) DEFAULT NULL,
  `mar` varchar(20) DEFAULT NULL,
  `apr` varchar(20) DEFAULT NULL,
  `mei` varchar(20) DEFAULT NULL,
  `jun` varchar(20) DEFAULT NULL,
  `jul` varchar(20) DEFAULT NULL,
  `agu` varchar(20) DEFAULT NULL,
  `sep` varchar(20) DEFAULT NULL,
  `okt` varchar(20) DEFAULT NULL,
  `nov` varchar(20) DEFAULT NULL,
  `des` varchar(20) DEFAULT NULL,
  `total_cuti` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schedule_cuti`
--

CREATE TABLE `schedule_cuti` (
  `id` int(11) NOT NULL,
  `no` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `job_title` varchar(100) NOT NULL,
  `jan` varchar(50) DEFAULT NULL,
  `feb` varchar(50) DEFAULT NULL,
  `mar` varchar(50) DEFAULT NULL,
  `apr` varchar(50) DEFAULT NULL,
  `mei` varchar(50) DEFAULT NULL,
  `jun` varchar(50) DEFAULT NULL,
  `jul` varchar(50) DEFAULT NULL,
  `agu` varchar(50) DEFAULT NULL,
  `sep` varchar(50) DEFAULT NULL,
  `okt` varchar(50) DEFAULT NULL,
  `nov` varchar(50) DEFAULT NULL,
  `des` varchar(50) DEFAULT NULL,
  `total_cuti` varchar(20) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schedule_cuti`
--

INSERT INTO `schedule_cuti` (`id`, `no`, `nama`, `job_title`, `jan`, `feb`, `mar`, `apr`, `mei`, `jun`, `jul`, `agu`, `sep`, `okt`, `nov`, `des`, `total_cuti`, `status`) VALUES
(1, 1, 'RICHWAN', 'OPERATOR ATT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(2, 2, 'EKO SUSWANTO', 'OPERATOR ATT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(3, 3, 'ANTON SETIAWAN', 'OPERATOR ATT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(4, 4, 'MARJA', 'OPERATOR ATT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(5, 5, 'RUSWANDI', 'OPERATOR ATT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(6, 6, 'ATTA', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(7, 7, 'RIO RIVALDI', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(8, 8, 'AHMAD BALYA', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '08-11 NOV 2025', '', '4 HARI', 'PENGAJUAN'),
(9, 9, 'MARTIN', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '03-06 NOV 2025', '', '4 HARI', 'PENGAJUAN'),
(10, 10, 'YAHYA', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '21-24 OKT 2025', '', '', '4 HARI', 'PENGAJUAN'),
(11, 11, 'ERWAN', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '12-18 OKT 2025', '', '', '4 HARI', 'PENGAJUAN'),
(12, 12, 'YASIR', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(13, 13, 'RIZAL', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(14, 14, 'AHMAD JAELANI', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(15, 15, 'SUKRA', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(16, 16, 'SUHENDRA', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(17, 17, 'NURJAYA', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '20-23 NOV 2025', '', '4 HARI', 'PENAGJUAN'),
(18, 18, 'WILDAN', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '14-17 NOV 2025', '', '4 HARI', 'PENAGJUAN'),
(19, 19, 'AYUB', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '26-29 NOV 2025', '', '4 HARI', 'PENAGJUAN'),
(20, 20, 'BENI ADI', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(21, 21, 'ROSSIK', 'OPERATOR BTT', '', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(22, 22, 'MARDIN', 'WINGMAN', '', '', '', '', '', '', '', '', '27-30 SEP 2025', '', '', '', '4 HARI', 'APROVED'),
(23, 23, 'ACEP JAELANI', 'WINGMAN', '', '', '', '', '', '', '', '', '', '', '', '', '', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `cuti_tahunan`
--
ALTER TABLE `cuti_tahunan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `schedule_cuti`
--
ALTER TABLE `schedule_cuti`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cuti_tahunan`
--
ALTER TABLE `cuti_tahunan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `schedule_cuti`
--
ALTER TABLE `schedule_cuti`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
