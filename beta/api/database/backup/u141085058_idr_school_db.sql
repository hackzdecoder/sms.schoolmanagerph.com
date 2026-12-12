-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 06, 2026 at 07:24 AM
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
-- Database: `u141085058_idr_school_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_03_12_065717_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(34, 'App\\Models\\User', 3, 'access_token', '4b899edfc4e2cc4221a512691edaf863c5d2818677cccdd9b61d58acf568a08b', '[\"*\"]', '2026-03-12 08:42:48', '2026-03-12 16:42:45', '2026-03-12 08:42:45', '2026-03-12 08:42:48'),
(35, 'App\\Models\\User', 3, 'refresh_token', '79b3dd7a959c384cb7abc11c927e522089bded5d71e1e62eec485b86ec15fc3f', '[\"*\"]', NULL, '2026-03-26 08:42:45', '2026-03-12 08:42:45', '2026-03-12 08:42:45'),
(134, 'App\\Models\\User', 22, 'access_token', '9dc036d6dec7ea0dbb71c49fe74670092bcc213903788351fb559a49da11f6d3', '[\"*\"]', '2026-03-17 07:23:17', '2026-03-17 15:23:13', '2026-03-17 07:23:13', '2026-03-17 07:23:17'),
(135, 'App\\Models\\User', 22, 'refresh_token', 'c2afc19f11d173f6c5348b077810968bc3bff175566c0660d8cc61702d89df2f', '[\"*\"]', NULL, '2026-03-31 07:23:13', '2026-03-17 07:23:13', '2026-03-17 07:23:13'),
(144, 'App\\Models\\User', 21, 'access_token', 'a4b4ab3a55732e238fbfb27f25bbf07300433f44a5fa7dc6e79cb8e948fb8ed7', '[\"*\"]', '2026-03-18 20:25:42', '2026-03-19 04:24:17', '2026-03-18 20:24:17', '2026-03-18 20:25:42'),
(145, 'App\\Models\\User', 21, 'refresh_token', 'df9e945cf22c08b5809ba05159c15c1f91f46c5d36de44a31ee0093748539f53', '[\"*\"]', NULL, '2026-04-01 20:24:17', '2026-03-18 20:24:17', '2026-03-18 20:24:17'),
(146, 'App\\Models\\User', 1, 'access_token', 'ee3b7c5ec2827c438b3c4ed1e59d7050ad55d39258f6ffcbc6961d0a5a8ec300', '[\"*\"]', '2026-03-19 09:29:32', '2026-03-19 17:29:29', '2026-03-19 09:29:29', '2026-03-19 09:29:32'),
(148, 'App\\Models\\User', 1, 'access_token', 'a18467fe0600c5afd22413d51ec08d02ea05a9c9fde918ae02806def93699da1', '[\"*\"]', '2026-03-20 08:29:23', '2026-03-20 16:29:23', '2026-03-20 08:29:23', '2026-03-20 08:29:23');

-- --------------------------------------------------------

--
-- Table structure for table `profiles`
--

CREATE TABLE `profiles` (
  `id` int(150) NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `profiles`
--

INSERT INTO `profiles` (`id`, `user_id`, `fullname`, `created_at`, `updated_at`) VALUES
(1, '10000000021', 'Super Admin System', '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(2, '10000000021', 'Admin One User', '2026-03-12 17:18:45', '2026-03-12 17:18:45');

-- --------------------------------------------------------

--
-- Table structure for table `school_id`
--

CREATE TABLE `school_id` (
  `id` bigint(20) NOT NULL,
  `school_code` varchar(20) NOT NULL,
  `school_name` varchar(255) NOT NULL,
  `school_logo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_id_info`
--

CREATE TABLE `student_id_info` (
  `id` bigint(20) NOT NULL,
  `school_code` varchar(20) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `middle_initial` varchar(10) NOT NULL,
  `surname` varchar(255) NOT NULL,
  `suffix_name` varchar(10) NOT NULL,
  `name_to_appear_on_id` varchar(255) NOT NULL,
  `nick_name` varchar(255) NOT NULL,
  `birth_date` varchar(10) NOT NULL,
  `gender` varchar(6) NOT NULL,
  `residential_address` varchar(255) NOT NULL,
  `emergency_contact_person` varchar(255) NOT NULL,
  `emergency_contact_number` varchar(11) NOT NULL,
  `student_picture` varchar(255) NOT NULL,
  `level` varchar(100) NOT NULL,
  `section_course` varchar(100) NOT NULL,
  `lrn` varchar(20) DEFAULT NULL,
  `student_type` varchar(10) NOT NULL,
  `esc_voucher_recipient` varchar(3) NOT NULL,
  `esc_number` varchar(20) DEFAULT NULL,
  `parent_first_name` varchar(255) NOT NULL,
  `parent_surname` varchar(255) NOT NULL,
  `parent_email` varchar(255) NOT NULL,
  `id_info_status` varchar(20) NOT NULL DEFAULT 'pending',
  `id_info_approval_date` timestamp NULL DEFAULT NULL,
  `class_details_status` varchar(20) NOT NULL DEFAULT 'pending',
  `class_details_approval_date` timestamp NULL DEFAULT NULL,
  `id_print_status` varchar(20) NOT NULL DEFAULT 'pending',
  `id_print_date` timestamp NULL DEFAULT NULL,
  `id_reprint_status` varchar(3) NOT NULL DEFAULT 'no',
  `id_reprint_date` timestamp NULL DEFAULT NULL,
  `id_reprint_count` varchar(3) NOT NULL,
  `sms_app_credentials` varchar(3) NOT NULL DEFAULT 'no',
  `sms_app_created_at` timestamp NULL DEFAULT NULL,
  `account_status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_registrations`
--

CREATE TABLE `student_registrations` (
  `id` bigint(20) NOT NULL,
  `school_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(200) NOT NULL,
  `student_id` varchar(200) DEFAULT NULL,
  `lrn` varchar(200) DEFAULT NULL,
  `first_name` varchar(200) DEFAULT NULL,
  `middle_name` varchar(200) DEFAULT NULL,
  `last_name` varchar(200) DEFAULT NULL,
  `suffix` varchar(200) DEFAULT NULL,
  `nickname` varchar(200) DEFAULT NULL,
  `present_address` varchar(255) DEFAULT NULL,
  `permanent_address` varchar(255) DEFAULT NULL,
  `profile_img` varchar(255) DEFAULT NULL,
  `registration_type` varchar(200) DEFAULT NULL,
  `registration_status` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `student_registrations`
--

INSERT INTO `student_registrations` (`id`, `school_code`, `user_id`, `student_id`, `lrn`, `first_name`, `middle_name`, `last_name`, `suffix`, `nickname`, `present_address`, `permanent_address`, `profile_img`, `registration_type`, `registration_status`, `created_at`, `updated_at`) VALUES
(1, '', '10000000001', 'S2024-001', '123456789001', 'Paul John', 'Mari', 'Sager', NULL, 'Sagara Kyosuke', '123 Rizal St, Manila', '456 Mabini St, Manila 255', NULL, 'OLD', 'Approved', '2026-03-12 17:23:51', '2026-03-18 19:51:44'),
(2, '', '10000000002', 'S2024-002', '123456789002', 'Maria', 'Reyes', 'Santos', NULL, 'Mar', '789 Bonifacio St, Quezon City', '101 Luna St, Quezon City', NULL, 'NEW', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(3, '', '10000000003', 'S2024-003', '123456789003', 'Jose', 'Villanueva', 'Garcia', 'Jr', 'Pepe', '222 Aguinaldo St, Caloocan', '333 Jacinto St, Caloocan', NULL, 'OLD', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(4, '', '10000000004', 'S2024-004', '123456789004', 'Ana', 'Fernandez', 'Lopez', NULL, 'Annie', '444 Mabuhay St, Pasig', '555 Sunrise St, Pasig', NULL, 'NEW', 'Declined', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(5, '', '10000000005', 'S2024-005', '123456789005', 'Pedro', 'Gutierrez', 'Ramos', NULL, 'Pedring', '666 Sunset St, Mandaluyong', '777 Moonlight St, Mandaluyong', NULL, 'OLD', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(6, '', '10000000006', 'S2024-006', '123456789006', 'Luisa', 'Mendoza', 'Torres', NULL, 'Louie', '888 Broadway St, Makati', '999 Park Ave, Makati', NULL, 'NEW', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(7, '', '10000000007', 'S2024-007', '123456789007', 'Miguel', 'Castro', 'Rivera', 'II', 'Mike', '111 Lake St, Taguig', '222 River St, Taguig', NULL, 'OLD', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(8, '', '10000000008', 'S2024-008', '123456789008', 'Carmen', 'Romualdez', 'Mercado', NULL, 'Menchie', '333 Hill St, Pasay', '444 Valley St, Pasay', NULL, 'NEW', 'Declined', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(9, '', '10000000009', 'S2024-009', '123456789009', 'Antonio', 'Alvarez', 'Villanueva', NULL, 'Tony', '555 Beach St, Paranaque', '666 Shore St, Paranaque', NULL, 'OLD', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(10, '', '10000000010', 'S2024-010', '123456789010', 'Isabel', 'Santos', 'Gonzales', NULL, 'Isay', '777 Garden St, Las Pinas', '888 Flower St, Las Pinas', NULL, 'NEW', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(11, '', '10000000011', 'S2024-011', '123456789011', 'Ramon', 'Cruz', 'Fernandez', 'Sr', 'Mon-mon', '999 Tree St, Muntinlupa', '111 Forest St, Muntinlupa', NULL, 'OLD', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(12, '', '10000000012', 'S2024-012', '123456789012', 'Teresa', 'Garcia', 'Luna', NULL, 'Terry', '222 Cloud St, Valenzuela', '333 Sky St, Valenzuela', NULL, 'NEW', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(13, '', '10000000013', 'S2024-013', '123456789013', 'Emilio', 'Aquino', 'Jacinto', NULL, 'Emil', '444 Pearl St, Marikina', '555 Diamond St, Marikina', NULL, 'OLD', 'Declined', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(14, '', '10000000014', 'S2024-014', '123456789014', 'Josefina', 'Laurel', 'Romero', NULL, 'Pining', '666 Ruby St, San Juan', '777 Emerald St, San Juan', NULL, 'NEW', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(15, '', '10000000015', 'S2024-015', '123456789015', 'Fernando', 'Pascual', 'Dizon', 'III', 'Nando', '888 Sapphire St, Navotas', '999 Topaz St, Navotas', NULL, 'OLD', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(16, '', '10000000016', 'S2024-016', '123456789016', 'Luzviminda', 'Magsaysay', 'Bautista', NULL, 'Luz', '111 Bronze St, Malabon', '222 Copper St, Malabon', NULL, 'NEW', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(17, '', '10000000017', 'S2024-017', '123456789017', 'Roberto', 'Marcos', 'Tolentino', NULL, 'Bob', '333 Silver St, Pateros', '444 Gold St, Pateros', NULL, 'OLD', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(18, '', '10000000018', 'S2024-018', '123456789018', 'Gloria', 'Macapagal', 'Ocampo', NULL, 'Glow', '555 Iron St, Mandaluyong', '666 Steel St, Mandaluyong', NULL, 'NEW', 'Declined', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(19, '', '10000000019', 'S2024-019', '123456789019', 'Benigno', 'Noynoy', 'Simpson', NULL, 'Noy', '777 Cement St, Pasig', '888 Concrete St, Pasig', NULL, 'OLD', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41'),
(20, '', '10000000020', 'S2024-020', '123456789020', 'Corazon', 'Cojuangco', 'Roxas', NULL, 'Cory', '999 Brick St, Manila', '111 Stone St, Manila', NULL, 'NEW', 'Approved', '2026-03-12 17:23:51', '2026-03-14 05:36:41');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `school_code` varchar(20) NOT NULL,
  `school_email` varchar(100) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `mobile_number` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `account_name` varchar(255) NOT NULL,
  `user_role` varchar(50) NOT NULL,
  `account_status` varchar(20) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `last_successful_login` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `school_code`, `school_email`, `student_id`, `mobile_number`, `username`, `password`, `account_name`, `user_role`, `account_status`, `remember_token`, `created_at`, `last_successful_login`) VALUES
(1, 'sva', '', '10000000001', 'juandelacru', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(2, '', '', '10000000002', 'student2', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(3, '', '', '10000000003', 'student3', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(4, '', '', '10000000004', 'student4', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(5, '', '', '10000000005', 'student5', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(6, '', '', '10000000006', 'student6', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(7, '', '', '10000000007', 'student7', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(8, '', '', '10000000008', 'student8', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(9, '', '', '10000000009', 'student9', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(10, '', '', '10000000010', 'student10', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(11, '', '', '10000000011', 'student11', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(12, '', '', '10000000012', 'student12', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(13, '', '', '10000000013', 'student13', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(14, '', '', '10000000014', 'student14', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(15, '', '', '10000000015', 'student15', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(16, '', '', '10000000016', 'student16', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(17, '', '', '10000000017', 'student17', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(18, '', '', '10000000018', 'student18', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(19, '', '', '10000000019', 'student19', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(20, '', '', '10000000020', 'student20', '', '', '', 'Student', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(21, '', '', '10000000021', 'superadmin', '', '', '', 'Super Admin', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(22, '', '', '10000000022', 'admin1', '', '', '', 'Admin', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(23, '', '', '10000000023', 'faculty1', '', '', '', 'Faculty', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45'),
(24, '', '', '10000000024', 'accounting1', '', '', '', 'Accounting', 'active', NULL, '2026-03-12 17:18:45', '2026-03-12 17:18:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `school_id`
--
ALTER TABLE `school_id`
  ADD PRIMARY KEY (`id`),
  ADD KEY `school_code` (`school_code`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `student_id_info`
--
ALTER TABLE `student_id_info`
  ADD PRIMARY KEY (`id`),
  ADD KEY `school_code` (`school_code`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `emergency_contact_number` (`emergency_contact_number`),
  ADD KEY `name_to_appear_on_id` (`name_to_appear_on_id`),
  ADD KEY `level` (`level`),
  ADD KEY `section_course` (`section_course`),
  ADD KEY `id_info_status` (`id_info_status`),
  ADD KEY `class_details_status` (`class_details_status`),
  ADD KEY `id_print_status` (`id_print_status`),
  ADD KEY `account_status` (`account_status`),
  ADD KEY `student_type` (`student_type`),
  ADD KEY `esc_voucher_recipient` (`esc_voucher_recipient`),
  ADD KEY `sms_app_credentials` (`sms_app_credentials`);

--
-- Indexes for table `student_registrations`
--
ALTER TABLE `student_registrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id_2` (`user_id`),
  ADD UNIQUE KEY `id` (`id`,`user_id`,`student_id`,`lrn`,`first_name`,`middle_name`,`last_name`,`suffix`,`nickname`,`present_address`,`permanent_address`,`registration_type`,`registration_status`,`created_at`,`updated_at`),
  ADD KEY `id_2` (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `school_code` (`school_code`),
  ADD KEY `user_id_3` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mobile_number` (`mobile_number`),
  ADD KEY `school_code` (`school_code`),
  ADD KEY `student_id` (`student_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=149;

--
-- AUTO_INCREMENT for table `profiles`
--
ALTER TABLE `profiles`
  MODIFY `id` int(150) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `school_id`
--
ALTER TABLE `school_id`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_registrations`
--
ALTER TABLE `student_registrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
