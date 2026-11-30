-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2026 at 02:35 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `arduino_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `email`, `password`) VALUES
(1, 'admin@gmail.com', '$2y$10$Xb/IcQHmPC1u8/FWMBxcj.nCtOHjL1665OdmvbvbH52GA.QtlODtG'),
(6, 'aicslibrarystaff@gmail.com', '$2y$10$REO8WW2ZZirbOGRlXm4/V.ZdAsZnJIWDBlFQOJz6aOjRr/FfX.aem');

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int(11) NOT NULL,
  `admin_email` varchar(100) NOT NULL,
  `action` varchar(30) NOT NULL,
  `details` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`id`, `admin_email`, `action`, `details`, `created_at`) VALUES
(1, 'admin@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-27 16:15:14'),
(2, 'admin@gmail.com', 'Re-validation', '123456 requested: Change of grade / year level', '2026-11-27 16:15:28'),
(3, 'admin@gmail.com', 'Re-validation', '123456 confirmed, card scanned; grade: (blank) to Grade 11; course: (blank) to GAS; section: (blank) to A', '2026-11-27 16:15:50'),
(4, 'admin@gmail.com', 'Re-validation', '202410139 requested: Change of name', '2026-11-27 16:17:42'),
(5, 'admin@gmail.com', 'Re-validation', '202410139 confirmed, card scanned; name: NICOLE KYLIE A. FRANCISCO to NICOLE KYLIE ALVAREZ FRANCISCO; grade: (blank) to Grade 11; course: (blank) to GAS; section: (blank) to A', '2026-11-27 16:18:12'),
(6, 'admin@gmail.com', 'Admin login', 'Logged in from IP 127.0.0.1', '2026-11-27 17:29:08'),
(7, 'admin@gmail.com', 'Admin logout', 'Logged out', '2026-11-27 17:29:27'),
(8, 'admin@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-27 17:53:34'),
(9, 'admin@gmail.com', 'Admin logout', 'Logged out', '2026-11-27 17:54:15'),
(10, 'admin@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-29 16:02:57'),
(11, 'admin@gmail.com', 'Admin logout', 'Logged out', '2026-11-29 16:03:47'),
(12, 'admin@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-30 12:24:18'),
(13, 'admin@gmail.com', 'Admin logout', 'Logged out', '2026-11-30 12:25:05'),
(14, 'admin@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-30 17:52:12'),
(15, 'admin@gmail.com', 'Re-validation', '123465 requested: Change of grade / year level', '2026-11-30 17:52:31'),
(16, 'admin@gmail.com', 'Re-validation', '123465 confirmed, card scanned; grade: (blank) to Grade 11; course: (blank) to GAS; section: (blank) to A', '2026-11-30 17:52:52'),
(17, 'admin@gmail.com', 'Delete student', '123465: Nebula Sirius Cosmic', '2026-11-30 17:53:02'),
(18, 'admin@gmail.com', 'Delete student', '202410139: NICOLE KYLIE ALVAREZ FRANCISCO', '2026-11-30 17:53:04'),
(19, 'admin@gmail.com', 'Delete student', '020103: Skadi Skadidi Skadoosh', '2026-11-30 17:53:06'),
(20, 'admin@gmail.com', 'Delete student', '123456: SPONGEBOB SQUAREPANTS', '2026-11-30 17:53:08'),
(21, 'admin@gmail.com', 'Admin logout', 'Logged out', '2026-11-30 17:59:33'),
(22, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 17:59:47'),
(23, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 17:59:48'),
(24, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 17:59:57'),
(25, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:09'),
(26, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:09'),
(27, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:10'),
(28, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:42'),
(29, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:43'),
(30, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:43'),
(31, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:43'),
(32, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:43'),
(33, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:43'),
(34, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:43'),
(35, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:44'),
(36, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:44'),
(37, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:44'),
(38, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:44'),
(39, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:45'),
(40, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:45'),
(41, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:50'),
(42, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:50'),
(43, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:50'),
(44, 'aics-bacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:00:51'),
(45, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:21'),
(46, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:22'),
(47, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:22'),
(48, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:22'),
(49, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:22'),
(50, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:22'),
(51, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:29'),
(52, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:30'),
(53, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:30'),
(54, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:30'),
(55, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:31'),
(56, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:31'),
(57, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:31'),
(58, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:31'),
(59, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:31'),
(60, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:31'),
(61, 'aicsbacoor2026@gmail.com', 'Failed login', 'Wrong password | IP ::1', '2026-11-30 18:03:31'),
(62, 'aicsbacoor2026@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-30 18:10:22'),
(63, 'aicsbacoor2026@gmail.com', 'Admin logout', 'Logged out', '2026-11-30 18:12:35'),
(64, 'aicslibrarystaff@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-30 18:12:46'),
(65, 'aicslibrarystaff@gmail.com', 'Admin logout', 'Logged out', '2026-11-30 18:13:24'),
(66, 'aicslibrarystaff@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-30 18:19:22'),
(67, 'aicslibrarystaff@gmail.com', 'Admin logout', 'Logged out', '2026-11-30 18:19:29'),
(68, 'aicslibrarystaff@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-30 21:05:29'),
(69, 'aicslibrarystaff@gmail.com', 'Delete student', '201356544: John Harris Doe', '2026-11-30 21:05:35'),
(70, 'aicslibrarystaff@gmail.com', 'Delete student', '202410564: Nicolas Giovani Alvarez Francisco', '2026-11-30 21:05:37'),
(71, 'aicslibrarystaff@gmail.com', 'Admin logout', 'Logged out', '2026-11-30 21:05:40'),
(72, 'aicslibrarystaff@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-30 21:09:02'),
(73, 'aicslibrarystaff@gmail.com', 'Delete student', '202410264: Nicolas Giovani Alvarez Francisco', '2026-11-30 21:09:12'),
(74, 'aicslibrarystaff@gmail.com', 'Re-validation', '201356588 requested: Lost / broken NFC sticker', '2026-11-30 21:13:11'),
(75, 'aicslibrarystaff@gmail.com', 'Re-validation', '201356588 confirmed, new card registered (old card no longer works); no changes', '2026-11-30 21:13:18'),
(76, 'aicslibrarystaff@gmail.com', 'Delete student', '123456789: John Harris Doe', '2026-11-30 21:15:01'),
(77, 'aicslibrarystaff@gmail.com', 'Re-validation', '201356588 requested: Lost / broken NFC sticker', '2026-11-30 21:15:04'),
(78, 'aicslibrarystaff@gmail.com', 'Re-validation', '201356588 confirmed, new card registered (old card no longer works); no changes', '2026-11-30 21:15:10'),
(79, 'aicslibrarystaff@gmail.com', 'Admin logout', 'Logged out', '2026-11-30 21:25:16'),
(80, 'aicslibrarystaff@gmail.com', 'Admin login', 'Logged in from IP ::1', '2026-11-30 21:26:31'),
(81, 'aicslibrarystaff@gmail.com', 'Delete student', '123456789: FRANCISCO NICOLAS GIOVANI A', '2026-11-30 21:26:35'),
(82, 'aicslibrarystaff@gmail.com', 'Delete student', '147258369: Hatdog NICOLAS GIOVANI A', '2026-11-30 21:26:37'),
(83, 'aicslibrarystaff@gmail.com', 'Delete student', '202412345: Michael Olive Terrance', '2026-11-30 21:26:39'),
(84, 'aicslibrarystaff@gmail.com', 'Delete student', '201356588: Nicolas Giovani Alvarez Francisco', '2026-11-30 21:26:40'),
(85, 'aicslibrarystaff@gmail.com', 'Re-validation', '202645878 requested: Change of grade / year level', '2026-11-30 21:35:13'),
(86, 'aicslibrarystaff@gmail.com', 'Re-validation', '202645878 confirmed, card scanned; grade: Grade 11 to Grade 12', '2026-11-30 21:35:25'),
(87, 'aicslibrarystaff@gmail.com', 'Admin logout', 'Logged out', '2026-11-30 21:35:31');

-- --------------------------------------------------------

--
-- Table structure for table `library_in`
--

CREATE TABLE `library_in` (
  `id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `login_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `library_in`
--

INSERT INTO `library_in` (`id`, `student_id`, `login_time`) VALUES
(136, '2024102645', '2026-11-30 10:17:02'),
(147, '202112569', '2026-11-30 13:30:35'),
(148, '202645878', '2026-11-30 13:31:19');

-- --------------------------------------------------------

--
-- Table structure for table `library_out`
--

CREATE TABLE `library_out` (
  `id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `logout_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `library_out`
--

INSERT INTO `library_out` (`id`, `student_id`, `logout_time`) VALUES
(55, '202112569', '2026-11-30 13:33:36'),
(56, '202645878', '2026-11-30 13:34:54');

-- --------------------------------------------------------

--
-- Table structure for table `options`
--

CREATE TABLE `options` (
  `id` int(11) NOT NULL,
  `kind` enum('grade','course') NOT NULL,
  `level` enum('SHS','College') NOT NULL,
  `name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `options`
--

INSERT INTO `options` (`id`, `kind`, `level`, `name`) VALUES
(1, 'grade', 'SHS', 'Grade 11'),
(2, 'grade', 'SHS', 'Grade 12'),
(3, 'grade', 'College', '1st Year'),
(4, 'grade', 'College', '2nd Year'),
(5, 'grade', 'College', '3rd Year'),
(6, 'grade', 'College', '4th Year'),
(7, 'course', 'SHS', 'GAS'),
(9, 'course', 'SHS', 'HUMSS'),
(8, 'course', 'SHS', 'ICT'),
(10, 'course', 'College', 'Entrep');

-- --------------------------------------------------------

--
-- Table structure for table `revalidations`
--

CREATE TABLE `revalidations` (
  `id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `status` enum('pending','confirmed','cancelled') NOT NULL DEFAULT 'pending',
  `docs_checked` varchar(255) NOT NULL DEFAULT '',
  `requested_at` datetime NOT NULL DEFAULT current_timestamp(),
  `confirmed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `revalidations`
--

INSERT INTO `revalidations` (`id`, `student_id`, `reason`, `status`, `docs_checked`, `requested_at`, `confirmed_at`) VALUES
(6, '202645878', 'Change of grade / year level', 'confirmed', 'student_id,reg_form', '2026-11-30 21:35:13', '2026-11-30 21:35:25');

-- --------------------------------------------------------

--
-- Table structure for table `rfid_logs`
--

CREATE TABLE `rfid_logs` (
  `id` int(11) NOT NULL,
  `uid` varchar(64) NOT NULL,
  `scanned_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rfid_logs`
--

INSERT INTO `rfid_logs` (`id`, `uid`, `scanned_at`) VALUES
(398, '1572D406', '2026-11-30 13:32:08'),
(399, '1572D406', '2026-11-30 13:33:36'),
(400, '79CCD106', '2026-11-30 13:33:40'),
(401, '1572D406', '2026-11-30 13:34:32'),
(402, '1572D406', '2026-11-30 13:34:50'),
(403, '79CCD106', '2026-11-30 13:34:53'),
(404, '79CCD106', '2026-11-30 13:35:23');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL DEFAULT '',
  `middle_name` varchar(50) NOT NULL DEFAULT '',
  `last_name` varchar(50) NOT NULL DEFAULT '',
  `name` varchar(100) NOT NULL,
  `rfid_uid` varchar(64) NOT NULL,
  `registered_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `level` varchar(10) NOT NULL DEFAULT 'SHS',
  `grade` varchar(20) DEFAULT NULL,
  `course` varchar(30) DEFAULT NULL,
  `section` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `student_id`, `first_name`, `middle_name`, `last_name`, `name`, `rfid_uid`, `registered_at`, `level`, `grade`, `course`, `section`) VALUES
(38, '202112569', 'Robert', 'Cuevas', 'Tagle', 'Robert Cuevas Tagle', '93277d18b19acbf7653876240a60aac3f8d74ca9cc678e9d70c7ad744873f4fa', '2026-11-30 13:30:33', 'College', '4th Year', 'Entrep', 'C'),
(39, '202645878', 'Oliver', 'Benitez', 'Oakley', 'Oliver Benitez Oakley', 'fc1aa9ad1e19e1653c67105af47caa8ad867fc50790dfae08df5b108d78e681b', '2026-11-30 13:31:16', 'SHS', 'Grade 12', 'ICT', 'C');

-- --------------------------------------------------------

--
-- Table structure for table `student_status`
--

CREATE TABLE `student_status` (
  `student_id` varchar(20) NOT NULL,
  `status` enum('in','out') NOT NULL DEFAULT 'out',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_status`
--

INSERT INTO `student_status` (`student_id`, `status`, `updated_at`) VALUES
('2024102645', 'in', '2026-11-30 10:17:02'),
('202645878', 'out', '2026-11-30 13:34:54');

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `rfid_uid` varchar(64) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`id`, `name`, `rfid_uid`, `created_at`) VALUES
(1, 'Chuhay Quilao', 'ca5478b3810e06b82e81337c645d43a690d8d97b4ab057b504b27b72db68be6f', '2026-11-07 07:34:58');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `library_in`
--
ALTER TABLE `library_in`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `library_out`
--
ALTER TABLE `library_out`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `options`
--
ALTER TABLE `options`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kind` (`kind`,`level`,`name`);

--
-- Indexes for table `revalidations`
--
ALTER TABLE `revalidations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rfid_logs`
--
ALTER TABLE `rfid_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_id` (`student_id`),
  ADD UNIQUE KEY `rfid_uid` (`rfid_uid`),
  ADD UNIQUE KEY `full_name` (`first_name`,`last_name`);

--
-- Indexes for table `student_status`
--
ALTER TABLE `student_status`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rfid_uid` (`rfid_uid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT for table `library_in`
--
ALTER TABLE `library_in`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=150;

--
-- AUTO_INCREMENT for table `library_out`
--
ALTER TABLE `library_out`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `options`
--
ALTER TABLE `options`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `revalidations`
--
ALTER TABLE `revalidations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `rfid_logs`
--
ALTER TABLE `rfid_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=405;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
