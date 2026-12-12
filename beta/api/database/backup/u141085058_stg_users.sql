-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 06, 2026 at 07:35 AM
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
-- Database: `u141085058_stg_users`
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

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('tkjtapar@gmail.com', '$2y$12$9zwuqdrM9MpOqE6Xi3nIoOtqPfANqoPrikD/Eh12adM9.IHO6r6x.', '2025-11-30 17:58:00'),
('tkjtapar@yahoo.com', '$2y$12$bjadY9ApwgGDNo4MoqSIHujfl8kwDigNvrY97yCKT/wkqhgIcLuvC', '2025-11-26 23:37:50');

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
(22, 'App\\Models\\User', 1, 'auth_token', '23821492e81753112ea52e25b27b014409ffdfb4e1d19db85b0ca317bc3aa1f7', '[\"*\"]', '2025-11-04 23:57:24', NULL, '2025-11-04 18:00:54', '2025-11-04 23:57:24'),
(31, 'App\\Models\\User', 2061577643, 'auth_token', 'cc8b0f26921a4e1cfb035143caed9324e5fcfb9b885da39e41e391fe5ffe352b', '[\"*\"]', '2025-11-13 13:37:58', NULL, '2025-11-12 21:02:20', '2025-11-13 13:37:58'),
(35, 'App\\Models\\User', 2417304651, 'auth_token', '32ada7b60e9f5356bb6bf1a943747e2291d3e692f193458477dfad3ea0884411', '[\"*\"]', '2025-11-16 13:56:56', NULL, '2025-11-16 13:56:42', '2025-11-16 13:56:56'),
(39, 'App\\Models\\User', 2063547355, 'auth_token', 'f628d3cd546d0c7bce9d036b5ef8edbe795326c0c7b4a756e5f27e9f1358a970', '[\"*\"]', '2025-11-16 23:09:39', NULL, '2025-11-16 22:41:38', '2025-11-16 23:09:39'),
(43, 'App\\Models\\User', 2062306251, 'auth_token', 'ba0ecaf658880286db26e6d27002cb6185d2de9b2e08fb946bda873cec3b3073', '[\"*\"]', '2025-11-16 23:48:34', NULL, '2025-11-16 23:35:29', '2025-11-16 23:48:34'),
(91, 'App\\Models\\User', 3152023349, 'auth_token', '473e7f3d99977b72e167d624336651dc57980c40dced40a01c510e345e1e06b0', '[\"*\"]', '2025-12-07 08:58:01', NULL, '2025-12-07 08:58:00', '2025-12-07 08:58:01'),
(241, 'App\\Models\\User', 2063160571, 'auth_token', 'f896cf617fe34604c517563b63065f01203de086fea252e3753cfa70ffa68afe', '[\"*\"]', '2025-12-21 11:57:41', NULL, '2025-12-21 11:57:41', '2025-12-21 11:57:41'),
(270, 'App\\Models\\User', 9171139756, 'auth_token', '58adc40b910f970028dedd75f1a6ff55a051c38c0d27522108318e5415330580', '[\"*\"]', '2026-01-14 11:37:00', NULL, '2026-01-12 23:26:55', '2026-01-14 11:37:00'),
(273, 'App\\Models\\User', 2062439771, 'auth_token', '432a1e305dd9649f7b951588c98290ddb5211f2cc48006f151ddda9e8f4e6d18', '[\"*\"]', '2026-01-20 15:51:21', NULL, '2026-01-20 15:20:20', '2026-01-20 15:51:21');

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
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `reset_password_token` varchar(255) DEFAULT NULL,
  `reset_token_expires_at` timestamp NULL DEFAULT NULL,
  `otp_code` varchar(255) DEFAULT NULL,
  `otp_code_expired_at` timestamp NOT NULL,
  `otp_verified_at` datetime DEFAULT NULL,
  `remember_token` varchar(255) DEFAULT NULL,
  `account_status` varchar(255) DEFAULT NULL,
  `last_successfull_login` datetime DEFAULT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `school_code` varchar(255) DEFAULT NULL,
  `gs_access_status` varchar(255) DEFAULT NULL,
  `password_update_by` varchar(255) DEFAULT NULL,
  `assigned_admin_email` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `user_id`, `username`, `email`, `email_verified_at`, `password`, `reset_password_token`, `reset_token_expires_at`, `otp_code`, `otp_code_expired_at`, `otp_verified_at`, `remember_token`, `account_status`, `last_successfull_login`, `fullname`, `school_code`, `gs_access_status`, `password_update_by`, `assigned_admin_email`, `created_at`, `updated_at`) VALUES
(1, '2062439771', 'msabah', 'sagerpj311@gmail.com', NULL, '$2y$12$JZvnk9Y8owJO9eKc0IjaNONHwCTPxaTWVwjkHds0MzKo2iR7pi1..', NULL, NULL, '645752', '2025-12-19 17:52:40', NULL, NULL, 'active', '2026-01-20 15:20:20', 'ABAH, MEERA SAFIA S.', 'WLKAE', 'pending', '2', 'sagerpj311@gmail.com', '2025-11-14 07:25:05', '2025-12-16 10:20:37'),
(2, '2063547355', 'abacas', 'abacas321@yahoo.com', NULL, '$2y$10$28yfwxb29eodt4EkjSmpcOTqmbgsLgzdB1jcBDInBMmr1xZkEg7MK', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', '2025-11-16 22:41:38', 'ACAS, ALDOUS ANSLEIGH B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(3, '2417304651', 'mradonis', 'mradonis5678@yahoo.com', NULL, '$2y$10$/iUgbMfstluV6DCbwLhVOuAz00QrcLiyC5XiI8/AubQpNrdeyRyMq', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', '2025-11-16 21:56:42', 'ADONIS, MYRTEL FAITH R.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(4, '2062306251', 'apalbuen', 'fdsa@yahoo.com', '2025-11-16 23:35:29', '$2y$12$/ySwjCmCNnBPF4KDdcRDgevg3cvWUnNq1YMCeRh5D4GASNQQ6.cKi', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', '2025-11-16 23:35:29', 'ALBUEN, ANNAJOJ YELLOW P.', 'WLKAE', 'pending', '1', NULL, '2025-11-14 07:25:05', '2025-11-16 23:35:29'),
(6, '2065877723', 'kcalgoso', 'tkjtapar@yahoo.com', NULL, '$2y$10$mHMvlZ4TZbjv5JXH434sw.RljwM8phOubJoHB92vEjvYaxn73O9pm', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', '2025-12-11 20:52:07', 'ALGOSO, KHATNIZ RIONNA C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(7, '2063448411', 'faapolinario', NULL, NULL, '$2y$10$8ecwhEbX.dqooFsydF9Z9edJ2jSUBfABROCdU8pUzVy.N6Rh8PKSq', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'APOLINARIO, FRANCIS NICOLAI A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(8, '09171139756', 'tsadmin80', 'tkjtapar@gmail.com', '2025-12-12 09:12:29', '$2y$12$1A3pRC4HNp0dRmNQX4ARgetlSzDUqdIS56tpmNbX2WeQjLybxqOty', NULL, NULL, '595225', '2026-01-12 07:48:42', NULL, NULL, 'active', '2026-01-12 23:26:55', 'TS ADMIN', 'sshs', 'pending', '1', 'tkjtapar@gmail.com', '2025-11-14 07:25:05', '2026-01-11 11:39:39'),
(9, '2063478667', 'jlarrofo', NULL, NULL, '$2a$10$dzaNUQ/wVrJELv/03XJCLO02Nhvauib2CdhoFDZtYiFOOA2ceF.pe', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'ARROFO, JOHN STEPHEN L.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(10, '2061688779', 'edbacsarsa', NULL, NULL, '$2y$10$hmfjCyR/WqMeqCsRi6ZmM.FYl9MveRZS6.Tke3keD/XBgmhOMcd0K', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BACSARSA, ELLAIJAH MHARU D.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(11, '3149969797', 'lebajande', NULL, NULL, '$2y$10$5/5g3QRJuozsVy47wmzngOtnA1T.r9v7kSoAsOvXj9smiNUgM.REa', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BAJANDE, LYNDON EMMANUEL E.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(12, '2062322619', 'tabalisi', NULL, NULL, '$2y$12$13F2T/UxuorlNFWUFVV1kewVsrEnjTfJlXNI49XKQxByCWgYo/M6m', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', '2025-11-28 19:26:19', 'BALISI, THALIA A.', 'WLKAE', 'pending', '1', NULL, '2025-11-14 07:25:05', '2025-11-28 19:26:14'),
(13, '2066380891', 'emba�aga', NULL, NULL, '$2y$10$BLKH7C5A2SkNK6fNxMB46ew2a70.6A8Aqv9vzpFp4AKb4gpO.w202', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BA�AGA, ELLAINE GRACE M.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(14, '2061816523', 'pmba�aga', NULL, NULL, '$2y$10$rVTed..s0KWmkmyGkU2yh.F0IXX6drRX5PJsPw.QG9UTY/xZoIKnu', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BA�AGA, PAUL JUSTIN M.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(15, '2120187771', 'pcbarrameda', NULL, NULL, '$2y$10$H1EDGJEDwGGIonR7IltgKeTRAIn7QaNrfw1KkAkpzsLM//FbFk2pu', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BARRAMEDA, PAUL GERBEY C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(16, '2065889803', 'ajbautista', NULL, NULL, '$2y$10$60iVZijG1H2rV92CFa53uux37v366r8hcB6jE5R/IqPnl5Yi5cKh6', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BAUTISTA, AERYS CLYDE J.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(17, '2114647339', 'ifbautista', NULL, NULL, '$2y$10$ly0RcRUNzXZkRsC7koOHqergmo2QWK.E.bLYphEZX0M6wGLRunftq', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BAUTISTA, IRIS HARMONY F.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(18, '2119327451', 'eabenicarlo', NULL, NULL, '$2y$10$jpWcDnINc1v.JpHCjHh4XeRXVeL6tEoHkjg7iSGcXSWS80wZqDjWu', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BENICARLO, ELEVEN MAVIN A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(19, '2061999595', 'cvbicua', NULL, NULL, '$2y$10$IuCQMA/J/UT97YHA56xx6uE0Y6bBcwZy76rrGFmAZqhfaTjzoUE7.', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BICUA, CYAN CREY V.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(20, '2121167979', 'hgboco979', NULL, NULL, '$2y$10$5LjPy4czQLkldfxP7uVnj.Y/7nzZVBzLfGHAK06q/WXs7kWvIKOCG', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BOCO, HAILEON AERENDALE G.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(21, '2061577643', 'hgboco643', NULL, NULL, '$2y$10$om2OD9GGOsyJv2xPeh8KMeK8tgE/P3IrAmmuMNWqgG4BI/b5Hh8IK', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BOCO, HANZ I�IGO G.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(22, '2065555915', 'hcboco', NULL, NULL, '$2y$10$fd4kN8mAK25Z5Y2QvNhLS.IxuiknFMufHD4nJdCpMvuzqGSgLsdsm', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'BOCO, HARLEY VIENNE C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(23, '2066079675', 'jtbosi', 'a@a.com', NULL, '$2y$10$h.uiDLKC0MpEWMQFYcNN1e.UbBkAy2OYOfWE2A3XGPeCZIPlKJN.W', NULL, NULL, '874214', '2025-12-16 14:01:03', NULL, NULL, 'active', '2025-12-16 13:46:08', 'BOSI, JHION MANUEL T.', 'WLKAE', 'pending', '1', NULL, '2025-11-14 07:25:05', '2025-12-16 13:22:51'),
(24, '2116064555', 'fncabrera', NULL, NULL, '$2y$10$g/NWnETmJPksdE8q91Td0.6H62aSxEGBAsNmITG/L4gHISE4RUDCK', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CABRERA, FELICIA MAIA N.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(25, '2061816699', 'aacadena', 'b@b.com', NULL, '$2y$10$0Kk/sLryf7kwcsqfsLhdi.k2Od9y5/M5v23j3zllkk3fGiF0i6KIC', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CADENA, ANTONIO ELEANDRE A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(26, '2065088763', 'sbcaintic', NULL, NULL, '$2y$10$JmEvYeI9AXF8APfdrGeJB.IfpPY3kqTj0n649ehgj69i8hWSZDlEy', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CAINTIC, STELLA BEATRIZ B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(27, '2063400283', 'zqcaraan', NULL, NULL, '$2y$10$ZQ0matg.juBQ3Z4zewHMTua.DpzEAOPxnCTc..OrEB80UbzPJIkUG', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CARAAN, ZACK NAVEN Q.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(28, '2062793947', 'ncarillo', NULL, NULL, '$2y$12$Jlz7oYphASxqCuIAyRKZU.8ZrsdDhVkcm8LUtcfPWKGziT4Dylj9.', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', '2025-11-27 19:02:22', 'CARILLO, NATHAN JOAQUINN', 'WLKAE', 'pending', '1', NULL, '2025-11-14 07:25:05', '2025-11-27 19:01:50'),
(29, '2063519355', 'edcelestial', NULL, NULL, '$2y$10$yIMHdX65CZ0IAztqCHuhxOaikpqngUMtxPdCDAXb2ahMSxsXu25pu', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CELESTIAL, EMBER ZEFIA D.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(30, '2065835099', 'slcerio', NULL, NULL, '$2y$10$A7PSyDbN8fp2wy.L5.OSz.NUBFJ5n4NyTlN9U/2RBoMDqdYo8gc26', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', '2025-12-11 20:08:05', 'CERIO, SOFIA ELISE L.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(31, '2062058491', 'arcimafranca', NULL, NULL, '$2y$10$WvuOLkF1eKLZfPOznwkpA.RgIwmL3moKp9ShoIfF2t.nQNTjT6NQW', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CIMAFRANCA, ASHANTE ELISE R.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(32, '3151952101', 'ycondez', NULL, NULL, '$2y$10$dnKEUaVNvVHr9URB1re6OeZGUJW4qw8EqGxj79XYo7cC1nHZYa5zy', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CONDEZ, YOKI', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(33, '2061608075', 'lpconstantino', NULL, NULL, '$2y$10$mBLPjxkdvXYXcbMP1Lm6s.Qu0U3zsC5ncIToyZhNNfUx3ycCPPjHW', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CONSTANTINO, LUIS XYZEKIEL P.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(34, '2114665643', 'mdcorpuz', NULL, NULL, '$2y$10$FJD/SWMPimt1X0mheBVxc.iosAnCJykMmkrD5V49pyKHKjeDySrVS', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CORPUZ, MARIA VERONICA MAE D.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(35, '2062197179', 'accruz', NULL, NULL, '$2y$10$w1EgolKPLKLt97oRNxtwDeOKKijBwE59PZBNiYBNCxHD2vHrn23ze', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CRUZ, AESHA CASSANDRA SABEL C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(36, '2062868971', 'xpcruz', 'c@c.com', NULL, '$2y$10$iQrrWqu9XMwFrUvFfwG9bus1D37v/CuUbJaCJWsRuQcK38xFycNTO', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'CRUZ, XANDER P.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(37, '2112621611', 'aldabbay', NULL, NULL, '$2y$10$3qQSDJB2x9404xCAEwZXJ.jKFdsXpgXbu.e.JIONldAUZaqMy1EfK', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'DABBAY, ALLIE SANDRA L.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(38, '2063385611', 'hgdasilag', NULL, NULL, '$2y$10$LFSGmNikJ1XI/arXXNPlluKPdDXF1PLQTTz26qv9nXa74Y7/EBxpW', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'DASILAG, HANNAH REIGN G.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(39, '2064723691', 'aedavocol', NULL, NULL, '$2y$10$pCIeaPLCuVJNXuuo7AseHOtfAaeJLBgeBKVdZTbG/OzhvtyGb4FQi', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'DAVOCOL, AINAH CASSANDRA E.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(40, '2064734187', 'lcdeguzman', NULL, NULL, '$2y$10$i.kwWqLiqQCTiGLS.vbCLeHaFGN2P8dEgPJK3MUcbR1n/awT8r2P.', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'DE GUZMAN, LOURD CARLIXTO C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(41, '2063562987', 'msdeguzman', NULL, NULL, '$2y$10$Cr9EtBK50mtzelbkWe4cPusZCdDDUd4ZRiDMCDMX89sSOe8HK9iyW', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'DE GUZMAN, MOSES ADAM S.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(42, '2063704107', 'adelmo', NULL, NULL, '$2y$10$NRIzYiBtjcaYj5aEU5qE0enFrf4KSQ7jRZ/wnG7w7yCwjHQZ7UNeq', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'DELMO, ACE GREY', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(43, '2113797451', 'kcdomingo', NULL, NULL, '$2y$10$tW9Hw5fct87lRGCs.LW5GOUDQfF.r47xht5yoV62F65sWh7YwR0Zq', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'DOMINGO, KATNISS ALIYAH C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(44, '2062119275', 'aadupitas', NULL, NULL, '$2y$10$CRpIYki2KA1nBj1cBnXVy.HPjMw0ab.D5cbXvzZO2nXQhX.uhkota', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'DUPITAS, ATHENA JADE A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(45, '2063160571', 'ksdy', 'asdf@gmail.com', '2025-12-21 11:50:42', '$2y$12$qyKMPs3c4Dr1Gdn6tmbIbeOLE0VKQCRcGMq6nO2H6PQqJfZsYrqOe', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', '2025-12-21 11:57:41', 'DY, KLIO FRANCES S.', 'WLKAE', 'pending', '1', NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(46, '2061392507', 'scelaco', NULL, NULL, '$2y$10$w4fxMwPcxsUOWVOLak2MJ.3YQBQEuAKbnMS5lqf9ePiYtrwzQ3JkO', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'ELACO, SAGE AEDEN C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(47, '2112690539', 'rgencienzo', NULL, NULL, '$2y$10$PJ9eyC6.miIUtiD4Hxja2uCETxKWxWxF/C6JrXpKTZsSvxHmgrV9K', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'ENCIENZO, ROSEOF SHARON G.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(48, '2112566763', 'kbestocapio', NULL, NULL, '$2y$10$xUtOMTf.UqT764cqJNkahOeDI4rkyJl31YmlVh5mQlgs39R4gcwS2', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'ESTOCAPIO, KING BERNARD B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(49, '2065007147', 'zkfaustino', NULL, NULL, '$2y$10$jxH3Bsrof8gKWcToVofjUezOOxZs/z99rCO8JcoZsgUqRGexuBjz2', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'FAUSTINO, ZANE MIKHAIL K.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(50, '2058628027', 'rgfortaleza', NULL, NULL, '$2y$10$.Vj/3zcFAjZ9tF4xzOti8.4C4PtR.DirUf1Ngl/mc7RUoJC1GDa.a', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'FORTALEZA, RAIDEN G.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(51, '2064716155', 'pmfrondozo', NULL, NULL, '$2y$10$B6SlrQzlXc2z5JT0n0itXO3M3HZhOZAJGN4kr2wXJNh3lH..rYZJ6', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'FRONDOZO, PRECIOUS JACKIE M.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(52, '2064871739', 'kpgabriel', NULL, NULL, '$2y$10$8zwr5kO1HUe8MQnkixIJCuXzvcowNEM1FnAHeHURrWzNjnVmkx8Te', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'GABRIEL, KATHRINA MARLO P.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(53, '2115472603', 'fsgamo603', NULL, NULL, '$2y$10$fVHlzxvsvnGVeuaGYI8mpOlAtAukgJ6DWvjldfK8CszMrp.nuCH0O', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'GAMO, FRANCINE YLLONA S.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(54, '2064568779', 'fsgamo779', NULL, NULL, '$2y$10$egBZyXlERBmdoTcQ4ydC7.Hqvv8R90wvy95I9O/UWZ4kEkQDK3ZzW', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'GAMO, FREYA YSABELLA S.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(55, '2114204523', 'kagarcia', NULL, NULL, '$2y$10$CDmiBpvs9973gU4jXETm8uFAtfNJWflhD.oHUucKcuPinIsON2bLe', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'GARCIA, KING ERVIN A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(56, '2065495963', 'wdgozado', NULL, NULL, '$2y$10$ADGSqEut2lqNhwyjj5J6R.rLOqin9s6GXsC/PmomLPbYAQ98KAx7O', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'GOZADO, WIJAY REMN D.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(57, '2066480171', 'jlguettap', NULL, NULL, '$2y$10$Dzq/f2.jfDJhZ1nOx/4WBOQURUbh4OrWC0ZOUCPXAkLmYRNZFAIeC', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'GUETTAP, JHENA CLARIZ L.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(58, '2062127835', 'icguevarra', NULL, NULL, '$2y$10$DYEAdBbEY64oiU7t3wlAqueinwkouFY6UGJFG/AMI4Ffzh/zo3T/.', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'GUEVARRA, ISAAC AURELIUS VON C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(59, '2059631307', 'gnhonrade', NULL, NULL, '$2y$10$/jZGjx4gyUdKi9sWi4jmfO9PqRHtqItoJbbfyo8tG5PR3CrWkOCV6', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'HONRADE, GIANNA ELOIRA LI N.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(60, '2116858043', 'pjulian', NULL, NULL, '$2y$10$qVLnexoE60wRSz0jKjuz8eioD9GN1QmOqf6PtmrRgjvShXjlhclOy', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'JULIAN, PRINCE IVAN', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(61, '2114816123', 'jslegaspi', NULL, NULL, '$2y$10$rDKKO6A.ZU8kvRirOgBjY.8HPxaERN5UrxE2gKlK/RMmJt.Bzb2C6', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'LEGASPI, JHEILEEN ARABELLA S.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(62, '2122028267', 'vdllanto', NULL, NULL, '$2y$10$EASFuFFMrOlLl0icvgRzxOBNs52yRvOiMf1tlbxL0UI5xp4F7Xc6a', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'LLANTO, VINCE LEONEL D.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(63, '2417474795', 'prlocsin', NULL, NULL, '$2y$10$d9eIWs3YNGQ.9EBJytDgIuZa/8ZPoW4cSnfH.oMfDyq1j6/cvVC3S', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'LOCSIN, PAULINNA PHOENIX R.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(64, '2063783067', 'srlocsin067', NULL, NULL, '$2y$10$3/XTySsLnQ9L8DzczzUCwedkRI5sK4gpRaV8CJdZGI6787tuQfgM.', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'LOCSIN, SILVER NIKKOLO VIANNE R.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(65, '2062138091', 'srlocsin091', NULL, NULL, '$2y$10$anIeqS6qvica7bhPiKDXCugmHvhc2M77t8f5HUDzqcAVzRsL6p5x.', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'LOCSIN, SKYLER AUDRINNA R.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(66, '2114978795', 'rolorena', NULL, NULL, '$2y$10$lPzGZHY6sUPDc0QoYKmyROV0.HdYL60Q2fWN6HdW7/GZjh3uJsZM6', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'LORENA, ROSALYN O.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(67, '2065835627', 'zblumbre627', NULL, NULL, '$2y$10$kW.fsWcOI8OvS.MidAVdP.Pz.fmozc6GgRjCvnDlju8/knysSBewu', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'LUMBRE, ZACKHARRY ZANE B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(68, '2063687355', 'zblumbre355', NULL, NULL, '$2y$10$CyIeJ0wKq9tjC9.784TPDOCO8PyhGUCvynDZVEGl5f9Kl//YrKmWG', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'LUMBRE, ZOEY ANDREA B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(69, '2062727227', 'pblundag', NULL, NULL, '$2y$10$SlfcHtlHCTmN20fuIHCYWui2DNRvaNAcPq2QLOUXEgNIVjtd1UsWi', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'LUNDAG, PRINCE GABRIEL ELLIS B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(70, '2115507291', 'emagdangan', NULL, NULL, '$2y$10$ADcdMh3yQDXT4NIEOJilC.ylx0pbi2LHeRhy1fBT60voYGALcXB06', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MAGDANGAN, ELIJAH GABRIEL', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(71, '2062596715', 'kmmagdaraog', NULL, NULL, '$2y$10$4ZET/ZD3z7uAsMrKGN.weeXHjO4I6viIlDq1Y/5YrfeR9100INQ9q', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MAGDARAOG, KYLE ALEXANDER M.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(72, '2066278283', 'sbmanguira', NULL, NULL, '$2y$10$YgRM88im5x6tQZX90DAaEul7Vcg3pKMIqVTO9XqoUB0Kd16mv/L8W', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MANGUIRA, SIMON MARCUS B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(73, '2064780763', 'mrmanila', NULL, NULL, '$2y$10$J5vAwXH7/oKD9R2uWlYIZOjHgh314.jU9xDocwz3NOK3lc9p8qAB.', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MANILA, MARIA ISABEL R.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(74, '2061874731', 'amariano', NULL, NULL, '$2y$10$ZN6oNKf7WwjmzWiJu6zSHOC/w3VN4KaM1nvZusJs2.widpnzMvuNS', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MARIANO, ATHENA JANELLA', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(75, '2061888203', 'afmarquez', NULL, NULL, '$2y$10$rG0CZHmVIj87eFAElaXZwOVtyhyXOGVQM5FD2vkP43sPeozCz9Nyy', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MARQUEZ, AL BRYLE F.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(76, '2061692763', 'csmasancay', NULL, NULL, '$2y$10$2f9dmGMRWR0tHwhLDs7iiuyLXlKxnBJCMAwnBW6FtLVxFogDNBvJW', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MASANCAY, CHEZTER ZYKIER S.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(77, '2119854283', 'pamayo', NULL, NULL, '$2y$10$xzACG9T7ga9cenJb/7/wdu1HB.Kyc1h9BN81bFVjpD/evrgpAx95y', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MAYO, PRINCESS KEONNA A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(78, '2065389387', 'ddmedina', NULL, NULL, '$2y$10$P/BVObMMy7hotYvFih40uOMV6mb3CNmah02KffitefX1cq9fT5FVi', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MEDINA, DYLAN ZACHARY D.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(79, '2062547579', 'spmedina', NULL, NULL, '$2y$10$gvYX4ZuhJKBHky9w72DneeeZlNbTYVlIhzNPB6z1.iLeKm.M9slXS', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MEDINA, SHENELLE ZYRICH P.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(80, '2062789483', 'crmedrano', NULL, NULL, '$2y$10$EhBQgmjwaDnc2Y0f9PHhhOEcTYDgeJz2gCYaK7W5dIaff6Sny9jzi', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MEDRANO, CHARM RUBIE R.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(81, '2061922459', 'jcmelchor', NULL, NULL, '$2y$10$y5Wehna9.49Od1I27A4K.ORO5Bmw90op.gP6Lmop.lrsk1mxTZ5Ie', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MELCHOR, JOSE SEBASTIAN III C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(82, '2061559163', 'cmendoza', NULL, NULL, '$2y$10$BTtwP6Fboq2KQRnOFrcNrO1uLwwCH9LrX.237rSuNNmub7rgMG9Xa', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MENDOZA, CARLA', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(83, '2061979643', 'dmomongan', NULL, NULL, '$2y$10$xvwU.o1wei0Hg2LU9cp6tOTyJTGUpQzGSDUBYgxoVbm9QLGb0lA8u', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MOMONGAN, DRYSTAN NIGHEL', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(84, '2418714171', 'eemora', NULL, NULL, '$2y$10$NbitXHLy4ybcDjba6vVc1u.NMygJ2a5JKsNF.iKJzlupTQfGgoW8u', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MORA, ETHAN XANDER E.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(85, '2113655515', 'ermoreno', NULL, NULL, '$2y$10$b07RNswW7ry2hws8Uid3MuigCPc/AVQ0PUN24u2MKmCntMWXl6vyO', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MORENO, EUNICE JOSEPHINE R.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(86, '2115763835', 'ajmusaad', NULL, NULL, '$2y$10$NHWiWMi3nlSgVo/spPF.munSNRu222KOgKtqe5TfWbyFwW5vo1yhS', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'MUSAAD, ABDALLAH OMAR J.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(87, '2065778395', 'zanaraga395', NULL, NULL, '$2y$10$P7Jha624JJ3YS/XNrcq47edaGxsV2nnDku8EgYlvjHTn0FEncP4Jm', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'NARAGA, ZAYN TREVOR A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(88, '3152241493', 'zanaraga493', NULL, NULL, '$2y$10$I6yZ53v6s7DfLzcnuzUJCuCUYk8MAOcXsv.8F6Y0Mz85kyVQTD5zW', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'NARAGA, ZION TRAVIZ A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(89, '2118874587', 'lcnatalaray587', NULL, NULL, '$2y$10$cjm53EX0dmlGquLIq6N3J.ciNqCO67HMHEp1g1/BRZGsu8g3Mtiby', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'NATALARAY, LORDE KATARINA C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(90, '2062403787', 'lcnatalaray787', NULL, NULL, '$2y$10$qMcQqS6KNFHKz7BFkQAOy.MKX7.tgunbkvWSrcWvxq9/GHXdNiICO', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'NATALARAY, LORDE LEONA C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(91, '2062696939', 'ccnovencido', NULL, NULL, '$2y$10$PT9SXincSl6kwOPyKbDZpOWKZ6lNhHlVDG4cFi.1KNxGMFhIWbQFC', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'NOVENCIDO, CHRISTIAN C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(92, '2064530731', 'cboliveros', NULL, NULL, '$2y$10$icSnbyoL7EHlewOCWl6Jp.eLlxEbUr6suwtjR2OlottkFyU2ImEdG', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'OLIVEROS, CAILEN HARRIET B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(93, '2065739627', 'dboliveros', NULL, NULL, '$2y$10$lF9UjDufqa8meRuOeGbjuOCb5yefrF6b0EjOMfLiDEAZMSUC5bQ.u', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'OLIVEROS, DEAGLAN KIER B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(94, '2117236299', 'gdoliveros', NULL, NULL, '$2y$10$.AM4SvsfAdHxpaoaRsdI1OUZbbMWEXqgcT5Vkby1PK1W.PeSLAYXG', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'OLIVEROS, GILLIAN EILISH D.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(95, '2117275211', 'cmpacurib', NULL, NULL, '$2y$10$CmPVm75jlJwu10smseMboOMnpDXhlCYGnGNRDQfEBAFgVdb9Z2x9i', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'PACURIB, CAITLYN M.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(96, '2064071499', 'krpanotes', NULL, NULL, '$2y$10$SSevhAHqO1oq6DhjKTIRJuyMPMm1GmC5FiKuQ6IRhqwW9qrJqZrOG', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'PANOTES, KARA CLEMENTINE R.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(97, '2115426683', 'jepapa', NULL, NULL, '$2y$10$ID6C0/Flawalr.BoE5FppO42Is1GzUhiDS5iRYHAw7zUyIyeicnNy', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'PAPA, JAECOB REY E.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(98, '2112473851', 'klparinas', NULL, NULL, '$2y$10$ltKFQdf.v4G9gozbLpggQOuJPnGx6QoisSlNhQqSfjUf.o5B9YjkC', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'PARINAS, KHALIL EVO L.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(99, '2062247515', 'ebperez515', NULL, NULL, '$2y$10$fMNu5dr.yc4fdcVs4hdDmO/r/SvNQTaMxDGoDc9BIE3hKN8WUrEkO', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'PEREZ, ED GABRIEL B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(100, '2062533371', 'ebperez371', NULL, NULL, '$2y$10$rzXVtGnz2X3EwmEqX7htcOU1gBPlEhbmzZUrWHRHvaXmKj0g28vvu', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'PEREZ, ELYANAH GAIL B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(101, '2117233403', 'jpperez', NULL, NULL, '$2y$10$BDAIoABymkOZokAV6tCfnebiWiSLdqqYfrcX8.z020IaRxDZA8dMe', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'PEREZ, JORDAN COLLINS P.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(102, '2062705723', 'gtpesngot', NULL, NULL, '$2y$10$qrSnjiX6hqK3ZHnGeggjQecjYPNs/3qb8443KEqoKmIp3JPxcXkw2', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'PESNGOT, GEORGINA ZYANA T.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(103, '2118809163', 'sspicones', NULL, NULL, '$2y$10$gXGJFZs6lWU4hW3o5ERXQ./1l9wXh07bzp4BVXQyUzDJOqCqgUXj6', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'PICONES, SANTINO LAEL S.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(104, '2061532427', 'ktpuerto', NULL, NULL, '$2y$10$hMrg1QSnuXxTtRS/XvyMrOc/wArY.1IF299TEmalmIKdvGAb6I5xq', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'PUERTO, KENDRA MIERZELLE T.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(105, '2117894907', 'fbquicho', NULL, NULL, '$2y$10$z6KRPhac6vv4u0CEER2ZeOaTQIySag5d4IpfG51LDgMk78XU0REVW', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'QUICHO, FRANCINE MILLICENT IOANE B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(106, '2119915659', 'rfrabisanto659', NULL, NULL, '$2y$10$F.aK.PZQqymZYW/DDk/4Fek7ac8XJsb9a04RrAb9iHmsHbDQ6cMiS', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'RABISANTO, RISHA ELLA F.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(107, '2061549995', 'rfrabisanto995', NULL, NULL, '$2y$10$v/jxWC8Qb/sjmCJX/1ZKhOnkjTImJbDAajd0Upcl.oUE/Jcc5lN5q', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'RABISANTO, RYZA NADINE F.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(108, '2063478011', 'efrivera', NULL, NULL, '$2y$10$ivz4Tl4x4pbfCyLmFAa2P.szX1YV9Fs.KOKi4eOWiwKKOLST4D5My', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'RIVERA, ELOI MAKTRAV F.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(109, '2114578171', 'anromero', NULL, NULL, '$2y$10$z6BqpJqP2nlPpMEXTm3BdO.Si1w3ad7oKYzUoyPHzxE/7TjbVGYxa', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'ROMERO, AIDEN SZYMON N.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(110, '2061605115', 'mbros', NULL, NULL, '$2y$10$mwE7XFJghxs5lTDl2NWgaeLPa383k1.CSeah1nZXW1nH5FmlTBCBu', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'ROS, MARVIL ETHAN B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(111, '2063410571', 'iarumbo', NULL, NULL, '$2y$10$SBVhivF3Z7xu1N1lMbK/kOrQ7eMXRTuOjjCCG.FYc0ORZ//bEiiMi', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'RUMBO, IQUEL STEPHEN A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(112, '2064319915', 'scsaguin', NULL, NULL, '$2y$10$K4HR5v4NU/2ErAOWNi7lienPNlFkoJlItnDq3NSpE3YFQ.Cud41R2', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'SAGUIN, SAIMON ADKINS C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(113, '2417671579', 'mqsallo', NULL, NULL, '$2y$10$gdIeIbQE3kHmlgaPQu/WOeVshBxES5uySYHj85RQCbGVOU7PouZlS', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'SALLO, MARIA VIENNA Q.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(114, '2116920795', 'mssamar', NULL, NULL, '$2y$10$msBmckoGwR8SP2B3ESLaXuEmYo3V8ANhelKFEU0IUbOsopXozP5Ku', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'SAMAR, MIRIELLE NYX S.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(115, '2061403803', 'zasarinas', NULL, NULL, '$2y$10$kDjcdCopgkqVqEYmTPLUceW.8o1pj3sUJKZMt62vyBNtz9vnL7CZm', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'SARINAS, ZIA KERBELLE A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(116, '2064942875', 'ecsemilla', NULL, NULL, '$2y$10$QmnTDNmJpRwMuh7Q4XD1Jef596sBynbcMsRUpMMytK0KbLOZHmajq', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'SEMILLA, EIGHT EMANUELLE C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(117, '2061889147', 'rpsolis147', NULL, NULL, '$2y$10$kZnucZC6fAL7Syy6KqNDXOibQTYDMNoZowkl7tdRfoWJ2edW6iaSG', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'SOLIS, RALPH MIGUEL P.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(118, '2062564043', 'rpsolis043', NULL, NULL, '$2y$10$OCRIFVoZUWVMYaSjj1TmrOwwO.ZPkeEGA.isMpYiRTTMaIdGb3iEu', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'SOLIS, RALPH SAMUEL P.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(119, '2064698683', 'afsy', NULL, NULL, '$2y$10$fRcvTT7AmNSr8WJJiqOXduaPih9balBa8IaDk1v/s7oegf9.QtWW6', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'SY, ADRIAN AQUILES F.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(120, '2061973099', 'jptalape', NULL, NULL, '$2y$10$doWuNql/436k5bOuTjZSpOApVUOzdAEvxtV6DfVvKpuuLrmZtkq9y', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'TALAPE, JAIDAN LEVI P.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(121, '2061514091', 'frtare', NULL, NULL, '$2y$10$5tLWki6CWGBr42u4vUonLOr4.jhIUZHpJ6Ra84M7Xk6wGh6LOmcim', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'TARE, FREYA VALKYRIE R.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(122, '2062565979', 'atolentino', NULL, NULL, '$2y$10$YPkYsE2W5hU6I3pB/DBHbuEc/FrQWserJ4i0yS/v3T29Y/300x.nq', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'TOLENTINO, ANGEL ALEXANDER', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(123, '2121282539', 'btoroba', NULL, NULL, '$2y$10$8Fo/LiqD7IiTmOE9/Ev7i.qQY3wcUMNmiqJAy4wIEI84499LggnUe', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'TOROBA, BRENDAN YUICHI', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(124, '2065354731', 'rmtupas', NULL, NULL, '$2y$10$QI6zs26yV2kldYHxm4YnDe3cIVHFjLXCRbuBj8al8sCQ6oJm6kFzG', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'TUPAS, RJ DINGDONG M.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(125, '2114746027', 'smtupas027', NULL, NULL, '$2y$10$eeB37N5yq4K0pBL..0A1P.Jwmd7U6TQQFxl4EYyecnocsjN8PavjO', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'TUPAS, STACEY DIAMOND M.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(126, '2116564011', 'smtupas011', NULL, NULL, '$2y$10$KY9IiWlOGgTRmPoP6XO5auA8vy1I3HEO7Cfm3zRW1LYxWoEdzvSUi', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'TUPAS, STANLEY BRICKS M.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(127, '2116502747', 'tcundecimo747', NULL, NULL, '$2y$10$6jzRuZCTj1T7uCdfhBHe1ena4BLEbiac/pKiUxdLxCuI6k7ELwKCW', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'UNDECIMO, THADDEUS SANCTI C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(128, '2062109739', 'tcundecimo739', NULL, NULL, '$2y$10$9VhLKRT4Ni3HzJMQnVIuge7m0skWQjIG/laPTNEP6atqLB1rFaOxO', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'UNDECIMO, THEOBALD SEANNO C.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(129, '2058831739', 'npuy', NULL, NULL, '$2y$10$YskVOaJiA4jxS4q50ZFrluvT4isDL0X95s1bkneyILg6HYqn.NEoG', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'UY, NICCOLO IBRAHIM P.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(130, '2116569819', 'atvelasco', NULL, NULL, '$2y$10$ta6JInOTAt/PyhkS4B5yZO9PlFy56pqaAa4wRQ7SYe6OoelEp3DUi', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'VELASCO, ALVIN KYLE T.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(131, '2062231323', 'dbvillaflores', NULL, NULL, '$2y$10$FlKx0KrevWfOVOu2vXSaNOycdOwCfGNBmbWrnLLiGoww77uHv6M5C', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'VILLAFLORES, DESIREE JANE B.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(132, '2061803483', 'jnvillafuerte', NULL, NULL, '$2y$10$lSZSY/31fBPqTQwelqxwfexJ8EfebkUzR430VfhvhSvtYX5Hd.dNG', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'VILLAFUERTE, JOAQUIN I�IGO N.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(133, '2061947963', 'nnvillafuerte', NULL, NULL, '$2y$10$2u7uebW8T46Mn.uq8mEup.d2z1.LtTDYHd8jT90MBqctJYZyPZcIa', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'VILLAFUERTE, NOAH ELEAZAR N.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(134, '2062586763', 'cvvillaruz', NULL, NULL, '$2y$10$mCgCU6X1TURnDovaMvEhCe8Mqk0CWvC4XL1/c5U9JnUwerTu6CumO', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', NULL, 'VILLARUZ, CARWYN JOHN V.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05'),
(135, '2115110603', 'gavillas', NULL, NULL, '$2y$10$L1kpM6FYc3bsH11of1vfeOK0GDpw8v3yx0nZ/TpraJ4fW44KbOpF6', NULL, NULL, NULL, '0000-00-00 00:00:00', NULL, NULL, 'active', '2025-12-20 15:10:31', 'VILLAS, GEORGINA HEART SUMMER A.', 'WLKAE', 'pending', NULL, NULL, '2025-11-14 07:25:05', '2025-11-14 07:25:05');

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
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=274;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
