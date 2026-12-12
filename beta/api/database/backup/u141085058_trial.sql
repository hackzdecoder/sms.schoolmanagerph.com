-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 06, 2026 at 07:38 AM
-- Server version: 11.8.9-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u141085058_trial`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance_records`
--

CREATE TABLE `attendance_records` (
  `id` int(11) NOT NULL,
  `user_id` varchar(20) DEFAULT NULL,
  `school_code` varchar(20) NOT NULL,
  `date` date DEFAULT NULL,
  `time_in` time DEFAULT NULL,
  `kiosk_terminal_in` varchar(50) DEFAULT NULL,
  `time_out` time DEFAULT NULL,
  `kiosk_terminal_out` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `attendance_type` varchar(20) NOT NULL,
  `level` varchar(50) NOT NULL,
  `section_course` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `attendance_records`
--

INSERT INTO `attendance_records` (`id`, `user_id`, `school_code`, `date`, `time_in`, `kiosk_terminal_in`, `time_out`, `kiosk_terminal_out`, `status`, `full_name`, `created_at`, `updated_at`, `attendance_type`, `level`, `section_course`) VALUES
(1, '09171139756', 'trial', '2026-08-12', '07:13:46', 'S', NULL, '-', 'unread', 'PASAMBA, ATHAN THIRDY T.', '2026-10-26 08:24:32', NULL, 'present', 'GRADE 10', 'SAMUEL'),
(2, '09171139756', 'trial', '2026-08-12', '12:17:12', 'S', NULL, '-', 'unread', 'ADONA, JOHN JACOB R.', '2026-10-26 08:46:38', NULL, 'late', 'GRADE 8', 'EXODUS'),
(3, '09171139756', 'trial', '2026-08-12', '12:14:17', 'S', NULL, '-', 'unread', 'AGUILAR, KESHIA YURI S.', '2026-10-26 13:19:51', NULL, 'present', 'GRADE 9', 'LEVITICUS');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `school_code` varchar(20) NOT NULL,
  `user_id` varchar(20) NOT NULL,
  `date` date NOT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `school_code`, `user_id`, `date`, `subject`, `message`, `status`, `full_name`, `created_at`, `updated_at`) VALUES
(1, 'trial', '09171139756', '2026-08-12', 'TAP-IN NOTICE', 'Good day! ATHAN THIRDY has entered the school premises on November 15, 2025 at 12:13:46 PM. Have a nice day ahead of you!', 'unread', 'PASAMBA, ATHAN THIRDY T.', '2026-10-26 08:24:32', '2026-10-26 08:24:32'),
(2, 'trial', '09171139756', '2026-08-12', 'TAP-OUT NOTICE', 'Good day! JSON has left the school premises on November 15, 2025 at 12:19:05 PM.', 'unread', 'ABANI, JSON', '2026-10-26 08:39:54', '2026-10-26 08:39:54'),
(3, 'trial', '09171139756', '2026-08-12', 'TAP-IN NOTICE (TARDY)', 'Good day! JOHN JACOB was late today. He entered the school premises on November 15, 2025 at 12:17:12 PM w/o his School ID. Kindly help him to come early next time. For clarifications, please coordinate with the school.', 'read', 'ADONA, JOHN JACOB R.', '2026-10-26 08:46:38', '2026-11-09 17:26:32'),
(4, 'trial', '09171139756', '2026-08-12', 'TAP-IN NOTICE', 'Good day! KESHIA YURI has entered the school premises on November 15, 2025 at 12:14:17 PM. Have a nice day ahead of you!', 'unread', 'AGUILAR, KESHIA YURI S.', '2026-10-26 13:19:51', '2026-10-26 13:19:51');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_logs`
--

CREATE TABLE `notification_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `school_code` varchar(255) NOT NULL,
  `record_type` varchar(255) NOT NULL,
  `record_id` bigint(20) UNSIGNED NOT NULL,
  `sent_successfully` tinyint(1) NOT NULL DEFAULT 0,
  `notified_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `push_devices`
--

CREATE TABLE `push_devices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `school_code` varchar(255) DEFAULT NULL,
  `player_id` varchar(255) NOT NULL,
  `platform` varchar(255) NOT NULL DEFAULT 'web',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_records`
--

CREATE TABLE `student_records` (
  `id` int(11) NOT NULL,
  `user_id` varchar(20) DEFAULT NULL,
  `student_id` varchar(20) DEFAULT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `nickname` varchar(255) DEFAULT NULL,
  `foreign_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `course` varchar(100) DEFAULT NULL,
  `level` varchar(50) DEFAULT NULL,
  `school_level` varchar(255) DEFAULT NULL,
  `section` varchar(50) DEFAULT NULL,
  `school_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `mobile_number` varchar(50) DEFAULT NULL,
  `lrn` varchar(20) DEFAULT NULL,
  `profile_img` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `student_records`
--

INSERT INTO `student_records` (`id`, `user_id`, `student_id`, `fullname`, `nickname`, `foreign_name`, `gender`, `course`, `level`, `school_level`, `section`, `school_name`, `email`, `mobile_number`, `lrn`, `profile_img`, `created_at`, `updated_at`) VALUES
(1, '11234567890', '25050000122', 'USER 1', 'USER 1', '', 'Male', '', 'KINDER', '', 'AMETHYST', 'Noname Academy', '', '', '', '', '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(2, '21234567890', '25060000001', 'USER 2', 'USER 2', '', 'Male', '', 'GRADE 4', '', 'GARNET', 'Noname Academy', '', '', '', '', '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(3, '31234567890', '25050000121', 'USER 3', 'USER 3', '', 'Female', '', 'GRADE 1', '', 'TOPAZ', 'Noname Academy', '', '', '', '', '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(4, '41234567890', '25060000003', 'USER 4', 'USER 4', '', 'Female', '', 'GRADE 1', '', 'TOPAZ', 'Noname Academy', '', '', '', '', '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(5, '51234567890', '25060000147', 'USER 5', 'USER 5', '', 'Male', '', 'GRADE 1', '', 'RUBY', 'Noname Academy', '', '', '', '', '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(6, '61234567890', '25060000004', 'USER 6', 'USER 6', '', 'Female', '', 'GRADE 1', '', 'RUBY', 'Noname Academy', '', '', '', '', '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(7, '71234567890', '25060000007', 'USER 7', 'USER 7', '', 'Male', '', 'GRADE 2', '', 'DIAMOND', 'Noname Academy', '', '', '', '', '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(9, '81234567890', '25060000139', 'USER 8', 'USER 8', '', 'Male', '', 'GRADE 2', '', 'DIAMOND', 'Noname Academy', '', '', '', '', '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(10, '91234567890', '25060000157', 'USER 9', 'USER 9', '', 'Male', '', 'GRADE 4', '', 'SAPPHIRE', 'Noname Academy', '', '', '', '', '0000-00-00 00:00:00', '0000-00-00 00:00:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance_records`
--
ALTER TABLE `attendance_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `date` (`date`),
  ADD KEY `full_name` (`full_name`),
  ADD KEY `attendance_type` (`attendance_type`),
  ADD KEY `school_code` (`school_code`),
  ADD KEY `level` (`level`),
  ADD KEY `section_course` (`section_course`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `date` (`date`),
  ADD KEY `full_name` (`full_name`),
  ADD KEY `school_code` (`school_code`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_logs`
--
ALTER TABLE `notification_logs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_notification` (`user_id`,`school_code`,`record_type`,`record_id`),
  ADD KEY `notification_logs_user_id_index` (`user_id`),
  ADD KEY `notification_logs_school_code_index` (`school_code`),
  ADD KEY `notification_logs_record_type_index` (`record_type`);

--
-- Indexes for table `push_devices`
--
ALTER TABLE `push_devices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `push_devices_user_id_index` (`user_id`),
  ADD KEY `push_devices_school_code_index` (`school_code`),
  ADD KEY `push_devices_player_id_index` (`player_id`);

--
-- Indexes for table `student_records`
--
ALTER TABLE `student_records`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance_records`
--
ALTER TABLE `attendance_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification_logs`
--
ALTER TABLE `notification_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `push_devices`
--
ALTER TABLE `push_devices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_records`
--
ALTER TABLE `student_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
