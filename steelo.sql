-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 30, 2025 at 11:41 AM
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
-- Database: `steelo`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `activity` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp(),
  `customer_id` int(11) DEFAULT NULL,
  `payment_id` int(11) DEFAULT NULL,
  `users_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `activity`, `created_at`, `updated_at`, `customer_id`, `payment_id`, `users_id`) VALUES
(1, 'New admin created', '2024-01-02 04:26:48', '2024-01-02 04:26:48', NULL, NULL, 20),
(2, 'New admin created', '2024-01-02 05:51:46', '2024-01-02 05:51:46', NULL, NULL, 20),
(3, 'New admin created', '2024-01-02 07:07:39', '2024-01-02 07:07:39', NULL, NULL, 20),
(4, 'New admin created', '2024-01-02 07:11:51', '2024-01-02 07:11:51', NULL, NULL, 20),
(5, 'New admin created', '2024-01-02 08:25:07', '2024-01-02 08:25:07', NULL, NULL, 20),
(6, 'New admin created', '2024-01-02 09:22:14', '2024-01-02 09:22:14', NULL, NULL, 20),
(7, 'New admin created', '2024-01-02 12:14:14', '2024-01-02 12:14:14', NULL, NULL, 20),
(8, 'New admin created', '2024-01-03 06:05:55', '2024-01-03 06:05:55', NULL, NULL, 20),
(9, 'New payment type created', '2024-01-03 11:47:48', '2024-01-03 11:47:48', NULL, NULL, 20),
(10, 'New admin created', '2024-01-03 17:13:46', '2024-01-03 17:13:46', NULL, NULL, 20),
(11, 'New admin created', '2024-01-07 19:48:34', '2024-01-07 19:48:34', NULL, NULL, 20),
(12, 'New admin created', '2024-01-07 20:01:54', '2024-01-07 20:01:54', NULL, NULL, 20),
(13, 'New admin created', '2024-01-07 20:08:10', '2024-01-07 20:08:10', NULL, NULL, 20),
(14, 'New admin created', '2024-01-07 20:13:22', '2024-01-07 20:13:22', NULL, NULL, 20),
(15, 'New admin created', '2024-01-07 20:14:34', '2024-01-07 20:14:34', NULL, NULL, 20),
(16, 'New admin created', '2024-01-07 20:18:31', '2024-01-07 20:18:31', NULL, NULL, 20),
(17, 'New admin created', '2024-01-07 20:19:36', '2024-01-07 20:19:36', NULL, NULL, 20),
(18, 'New admin created', '2024-01-08 11:37:25', '2024-01-08 11:37:25', NULL, NULL, 20),
(19, 'New admin created', '2024-01-08 11:38:48', '2024-01-08 11:38:48', NULL, NULL, 20),
(20, 'Organisation profile updated', '2024-01-09 10:10:55', '2024-01-09 10:10:55', NULL, NULL, 20),
(21, 'Organisation profile updated', '2024-01-09 10:11:31', '2024-01-09 10:11:31', NULL, NULL, 20),
(22, 'Organisation profile updated', '2024-01-11 06:26:58', '2024-01-11 06:26:58', NULL, NULL, 20),
(23, 'Organisation profile updated', '2024-01-11 06:27:23', '2024-01-11 06:27:23', NULL, NULL, 20),
(24, 'New admin created', '2024-01-16 06:23:46', '2024-01-16 06:23:46', NULL, NULL, 20),
(25, 'New admin created', '2024-01-18 05:58:03', '2024-01-18 05:58:03', NULL, NULL, 20),
(26, 'New admin created', '2024-01-19 17:38:34', '2024-01-19 17:38:34', NULL, NULL, 20),
(27, 'New admin created', '2024-01-19 17:42:30', '2024-01-19 17:42:30', NULL, NULL, 20),
(28, 'New admin created', '2024-01-20 10:52:49', '2024-01-20 10:52:49', NULL, NULL, 20),
(29, 'New Student created', '2024-01-20 11:14:37', '2024-01-20 11:14:37', NULL, NULL, 20),
(30, 'New Student created', '2024-01-20 11:47:29', '2024-01-20 11:47:29', NULL, NULL, 20),
(31, 'New Student created', '2024-01-20 12:01:28', '2024-01-20 12:01:28', NULL, NULL, 20),
(32, 'New Student created', '2024-01-20 12:05:53', '2024-01-20 12:05:53', NULL, NULL, 20),
(33, 'New Parent created', '2024-01-20 12:45:42', '2024-01-20 12:45:42', NULL, NULL, 20),
(34, 'New Student created', '2024-01-23 17:45:25', '2024-01-23 17:45:25', NULL, NULL, 20),
(35, 'New Parent created', '2024-01-23 17:49:41', '2024-01-23 17:49:41', NULL, NULL, 20),
(36, 'New Parent created', '2024-01-23 17:52:06', '2024-01-23 17:52:06', NULL, NULL, 20),
(37, 'New admin created', '2024-01-24 04:33:50', '2024-01-24 04:33:50', NULL, NULL, 20),
(38, 'Admin updated', '2024-01-24 04:35:01', '2024-01-24 04:35:01', NULL, NULL, 20),
(39, 'New admin created', '2024-01-24 04:36:32', '2024-01-24 04:36:32', NULL, NULL, 20),
(40, 'New Student created', '2024-01-24 04:38:10', '2024-01-24 04:38:10', NULL, NULL, 20),
(41, 'New Student created', '2024-01-24 04:39:15', '2024-01-24 04:39:15', NULL, NULL, 20),
(42, 'New Student created', '2024-01-24 04:40:40', '2024-01-24 04:40:40', NULL, NULL, 20),
(43, 'New Parent created', '2024-01-24 04:42:10', '2024-01-24 04:42:10', NULL, NULL, 20),
(44, 'New Parent created', '2024-01-24 04:43:51', '2024-01-24 04:43:51', NULL, NULL, 20),
(45, 'New Parent created', '2024-01-24 04:45:13', '2024-01-24 04:45:13', NULL, NULL, 20),
(46, 'New admin created', '2024-01-24 06:37:44', '2024-01-24 06:37:44', NULL, NULL, 20),
(47, 'New admin created', '2024-01-24 07:29:18', '2024-01-24 07:29:18', NULL, NULL, 20),
(48, 'New Student created', '2024-01-24 07:31:03', '2024-01-24 07:31:03', NULL, NULL, 20),
(49, 'New Parent created', '2024-01-24 07:32:52', '2024-01-24 07:32:52', NULL, NULL, 20),
(50, 'New admin created', '2024-01-24 07:55:46', '2024-01-24 07:55:46', NULL, NULL, 20),
(51, 'New Student created', '2024-01-24 07:57:12', '2024-01-24 07:57:12', NULL, NULL, 20),
(52, 'New Parent created', '2024-01-24 07:58:53', '2024-01-24 07:58:53', NULL, NULL, 20),
(53, 'New admin created', '2024-01-26 09:09:34', '2024-01-26 09:09:34', NULL, NULL, 20),
(54, 'New admin created', '2024-01-26 09:13:15', '2024-01-26 09:13:15', NULL, NULL, 20),
(55, 'Organisation profile updated', '2024-01-30 05:17:40', '2024-01-30 05:17:40', NULL, NULL, 20),
(56, 'New Student created', '2024-02-16 10:54:58', '2024-02-16 10:54:58', NULL, NULL, 20),
(57, 'New Student created', '2024-02-16 11:15:45', '2024-02-16 11:15:45', NULL, NULL, 20),
(58, 'Admin updated', '2024-02-26 10:54:42', '2024-02-26 10:54:42', NULL, NULL, 20),
(59, 'Admin updated', '2024-02-26 11:00:02', '2024-02-26 11:00:02', NULL, NULL, 20),
(60, 'Admin updated', '2024-02-26 11:00:21', '2024-02-26 11:00:21', NULL, NULL, 20),
(61, 'New admin created', '2024-03-20 05:08:35', '2024-03-20 05:08:35', NULL, NULL, 20),
(62, 'Admin updated', '2024-03-20 05:09:03', '2024-03-20 05:09:03', NULL, NULL, 20),
(63, 'Organisation profile updated', '2024-03-20 05:26:08', '2024-03-20 05:26:08', NULL, NULL, 20),
(64, 'Organisation profile updated', '2024-03-20 05:26:27', '2024-03-20 05:26:27', NULL, NULL, 20),
(65, 'Booking record was updated', '2024-06-08 10:50:46', '2024-06-08 10:50:46', NULL, NULL, 20),
(66, 'Booking record was updated', '2024-06-08 10:52:21', '2024-06-08 10:52:21', NULL, NULL, 20),
(67, 'Booking record was updated', '2024-06-08 10:52:39', '2024-06-08 10:52:39', NULL, NULL, 20),
(68, 'Booking record was updated', '2024-06-08 10:52:51', '2024-06-08 10:52:51', NULL, NULL, 20),
(69, 'Booking record was updated', '2024-06-08 11:08:28', '2024-06-08 11:08:28', NULL, NULL, 20),
(70, 'Booking record was updated', '2024-06-11 04:16:01', '2024-06-11 04:16:01', NULL, NULL, 20),
(71, 'Booking record was updated', '2024-06-12 10:59:03', '2024-06-12 10:59:03', NULL, NULL, 20),
(72, 'Booking record was updated', '2024-06-12 10:59:03', '2024-06-12 10:59:03', NULL, NULL, 20),
(73, 'Booking record was updated', '2024-06-12 11:00:35', '2024-06-12 11:00:35', NULL, NULL, 20),
(74, 'Booking record was updated', '2024-06-13 10:02:14', '2024-06-13 10:02:14', NULL, NULL, 20),
(75, 'Organisation profile updated', '2024-06-13 10:12:56', '2024-06-13 10:12:56', NULL, NULL, 20),
(76, 'Organisation profile updated', '2024-06-13 10:13:07', '2024-06-13 10:13:07', NULL, NULL, 20),
(77, 'Organisation profile updated', '2024-06-13 10:14:39', '2024-06-13 10:14:39', NULL, NULL, 20),
(78, 'New admin created', '2024-06-14 10:00:54', '2024-06-14 10:00:54', NULL, NULL, 20),
(79, 'Organisation profile updated', '2024-06-15 10:34:23', '2024-06-15 10:34:23', NULL, NULL, 20),
(80, 'Customer feedback record was updated', '2024-06-17 08:31:44', '2024-06-17 08:31:44', NULL, NULL, 20),
(81, 'Customer feedback record was updated', '2024-06-17 08:34:04', '2024-06-17 08:34:04', NULL, NULL, 20),
(82, 'Customer feedback record was updated', '2024-06-17 08:35:55', '2024-06-17 08:35:55', NULL, NULL, 20),
(83, 'Customer feedback record was updated', '2024-06-17 08:36:17', '2024-06-17 08:36:17', NULL, NULL, 20),
(84, 'Customer feedback record was updated', '2024-06-17 08:36:24', '2024-06-17 08:36:24', NULL, NULL, 20),
(85, 'Customer feedback record was updated', '2024-06-17 11:51:21', '2024-06-17 11:51:21', NULL, NULL, 20),
(86, 'New admin created', '2025-04-23 06:43:20', '2025-04-23 06:43:20', NULL, NULL, 20),
(87, 'Organisation profile updated', '2025-04-23 06:45:15', '2025-04-23 06:45:15', NULL, NULL, 20),
(88, 'Booking record was updated', '2025-04-24 04:08:54', '2025-04-24 04:08:54', NULL, NULL, 20),
(89, 'Booking record deleted', '2025-04-24 04:09:02', '2025-04-24 04:09:02', NULL, NULL, 20),
(90, 'Organisation profile updated', '2025-04-24 05:03:10', '2025-04-24 05:03:10', NULL, NULL, 20),
(91, 'Admin updated', '2025-04-26 06:00:00', '2025-04-26 06:00:00', NULL, NULL, 20),
(92, 'Admin updated', '2025-04-26 06:04:46', '2025-04-26 06:04:46', NULL, NULL, 20),
(93, 'Admin updated', '2025-04-26 06:05:27', '2025-04-26 06:05:27', NULL, NULL, 20),
(94, 'Admin updated', '2025-04-26 06:05:43', '2025-04-26 06:05:43', NULL, NULL, 20),
(95, 'Admin updated', '2025-04-26 06:24:17', '2025-04-26 06:24:17', NULL, NULL, 20),
(96, 'New admin created', '2025-05-06 05:09:16', '2025-05-06 05:09:16', NULL, NULL, 88),
(97, 'Booking record deleted', '2025-05-06 05:12:21', '2025-05-06 05:12:21', NULL, NULL, 88),
(98, 'New Booking Added', '2025-05-06 05:13:05', '2025-05-06 05:13:05', NULL, NULL, 88),
(99, ' Package Updated', '2025-05-06 05:13:51', '2025-05-06 05:13:51', NULL, NULL, 88),
(100, ' Booking Deleted', '2025-05-06 05:14:12', '2025-05-06 05:14:12', NULL, NULL, 88),
(101, 'New admin created', '2025-05-06 05:25:03', '2025-05-06 05:25:03', NULL, NULL, 88),
(102, 'New admin created', '2025-05-06 05:27:10', '2025-05-06 05:27:10', NULL, NULL, 88),
(103, 'New admin created', '2025-05-06 05:31:23', '2025-05-06 05:31:23', NULL, NULL, 88),
(104, 'New admin created', '2025-05-06 05:36:54', '2025-05-06 05:36:54', NULL, NULL, 88),
(105, 'New admin created', '2025-05-06 05:50:03', '2025-05-06 05:50:03', NULL, NULL, 88),
(106, 'New admin created', '2025-05-06 05:58:48', '2025-05-06 05:58:48', NULL, NULL, 88),
(107, 'New admin created', '2025-05-06 06:03:56', '2025-05-06 06:03:56', NULL, NULL, 88),
(108, 'New Package Added', '2025-05-06 06:55:05', '2025-05-06 06:55:05', NULL, NULL, 20),
(109, ' Package Updated', '2025-05-06 06:56:28', '2025-05-06 06:56:28', NULL, NULL, 20),
(110, 'New Package Added', '2025-05-06 06:59:49', '2025-05-06 06:59:49', NULL, NULL, 20),
(111, 'New Package Added', '2025-05-06 07:03:21', '2025-05-06 07:03:21', NULL, NULL, 20),
(112, 'New Package Added', '2025-05-06 07:06:45', '2025-05-06 07:06:45', NULL, NULL, 20),
(113, 'New Package Added', '2025-05-06 07:11:20', '2025-05-06 07:11:20', NULL, NULL, 20),
(114, 'New Package Added', '2025-05-06 07:39:50', '2025-05-06 07:39:50', NULL, NULL, 20),
(115, 'New Package Added', '2025-05-06 07:47:35', '2025-05-06 07:47:35', NULL, NULL, 20),
(116, 'New Package Added', '2025-05-06 07:50:24', '2025-05-06 07:50:24', NULL, NULL, 20),
(117, 'New Package Added', '2025-05-06 07:54:44', '2025-05-06 07:54:44', NULL, NULL, 20),
(118, 'New Package Added', '2025-05-06 07:59:33', '2025-05-06 07:59:33', NULL, NULL, 20),
(119, 'New Package Added', '2025-05-06 08:11:01', '2025-05-06 08:11:01', NULL, NULL, 20),
(120, 'New Package Added', '2025-05-06 08:16:37', '2025-05-06 08:16:37', NULL, NULL, 20),
(121, 'New Package Added', '2025-05-06 08:52:11', '2025-05-06 08:52:11', NULL, NULL, 20),
(122, 'New Package Added', '2025-05-06 08:56:11', '2025-05-06 08:56:11', NULL, NULL, 20),
(123, 'New Package Added', '2025-05-06 09:01:51', '2025-05-06 09:01:51', NULL, NULL, 20),
(124, 'New Package Added', '2025-05-06 09:08:28', '2025-05-06 09:08:28', NULL, NULL, 20),
(125, 'New Package Added', '2025-05-06 09:12:53', '2025-05-06 09:12:53', NULL, NULL, 20),
(126, 'New Package Added', '2025-05-06 09:16:37', '2025-05-06 09:16:37', NULL, NULL, 20),
(127, 'New Package Added', '2025-05-06 09:37:47', '2025-05-06 09:37:47', NULL, NULL, 20),
(128, 'New Package Added', '2025-05-06 09:42:48', '2025-05-06 09:42:48', NULL, NULL, 20),
(129, 'New Package Added', '2025-05-06 09:47:21', '2025-05-06 09:47:21', NULL, NULL, 20),
(130, 'New Package Added', '2025-05-06 09:51:38', '2025-05-06 09:51:38', NULL, NULL, 20),
(131, 'New Package Added', '2025-05-06 09:56:11', '2025-05-06 09:56:11', NULL, NULL, 20),
(132, 'New Package Added', '2025-05-06 10:02:50', '2025-05-06 10:02:50', NULL, NULL, 20),
(133, 'New Package Added', '2025-05-06 10:24:34', '2025-05-06 10:24:34', NULL, NULL, 20),
(134, 'New Package Added', '2025-05-06 10:42:49', '2025-05-06 10:42:49', NULL, NULL, 20),
(135, 'New Package Added', '2025-05-06 10:46:49', '2025-05-06 10:46:49', NULL, NULL, 20),
(136, 'Organisation profile updated', '2025-05-07 05:03:34', '2025-05-07 05:03:34', NULL, NULL, 20),
(137, 'Admin updated', '2025-05-08 04:54:54', '2025-05-08 04:54:54', NULL, NULL, 20),
(138, ' Booking Deleted', '2025-06-20 03:49:30', '2025-06-20 03:49:30', NULL, NULL, 20),
(139, ' Booking Deleted', '2025-06-20 03:49:43', '2025-06-20 03:49:43', NULL, NULL, 20),
(140, ' Booking Deleted', '2025-06-20 03:49:46', '2025-06-20 03:49:46', NULL, NULL, 20),
(141, ' Booking Deleted', '2025-06-20 03:49:48', '2025-06-20 03:49:48', NULL, NULL, 20),
(142, ' Booking Deleted', '2025-06-20 03:49:50', '2025-06-20 03:49:50', NULL, NULL, 20),
(143, ' Booking Deleted', '2025-06-20 03:49:53', '2025-06-20 03:49:53', NULL, NULL, 20),
(144, ' Booking Deleted', '2025-06-20 03:49:56', '2025-06-20 03:49:56', NULL, NULL, 20),
(145, 'New Package Added', '2025-06-20 03:52:46', '2025-06-20 03:52:46', NULL, NULL, 20),
(146, ' Booking Deleted', '2025-06-20 03:53:28', '2025-06-20 03:53:28', NULL, NULL, 20),
(147, ' Booking Deleted', '2025-06-20 03:53:31', '2025-06-20 03:53:31', NULL, NULL, 20),
(148, ' Booking Deleted', '2025-06-20 03:53:33', '2025-06-20 03:53:33', NULL, NULL, 20),
(149, ' Booking Deleted', '2025-06-20 03:53:37', '2025-06-20 03:53:37', NULL, NULL, 20),
(150, ' Booking Deleted', '2025-06-20 03:53:40', '2025-06-20 03:53:40', NULL, NULL, 20),
(151, ' Booking Deleted', '2025-06-20 03:53:42', '2025-06-20 03:53:42', NULL, NULL, 20),
(152, ' Booking Deleted', '2025-06-20 03:53:43', '2025-06-20 03:53:43', NULL, NULL, 20),
(153, ' Booking Deleted', '2025-06-20 03:53:46', '2025-06-20 03:53:46', NULL, NULL, 20),
(154, ' Booking Deleted', '2025-06-20 03:53:48', '2025-06-20 03:53:48', NULL, NULL, 20),
(155, ' Booking Deleted', '2025-06-20 03:53:49', '2025-06-20 03:53:49', NULL, NULL, 20),
(156, ' Booking Deleted', '2025-06-20 03:53:51', '2025-06-20 03:53:51', NULL, NULL, 20),
(157, ' Booking Deleted', '2025-06-20 03:53:53', '2025-06-20 03:53:53', NULL, NULL, 20),
(158, ' Booking Deleted', '2025-06-20 03:53:57', '2025-06-20 03:53:57', NULL, NULL, 20),
(159, ' Booking Deleted', '2025-06-20 03:53:59', '2025-06-20 03:53:59', NULL, NULL, 20),
(160, ' Booking Deleted', '2025-06-20 03:54:01', '2025-06-20 03:54:01', NULL, NULL, 20),
(161, ' Booking Deleted', '2025-06-20 03:54:04', '2025-06-20 03:54:04', NULL, NULL, 20),
(162, ' Booking Deleted', '2025-06-20 03:54:05', '2025-06-20 03:54:05', NULL, NULL, 20),
(163, ' Booking Deleted', '2025-06-20 03:54:07', '2025-06-20 03:54:07', NULL, NULL, 20),
(164, ' Booking Deleted', '2025-06-20 03:54:09', '2025-06-20 03:54:09', NULL, NULL, 20),
(165, ' Booking Deleted', '2025-06-20 03:54:11', '2025-06-20 03:54:11', NULL, NULL, 20),
(166, ' Booking Deleted', '2025-06-20 03:54:13', '2025-06-20 03:54:13', NULL, NULL, 20),
(167, 'New Package Added', '2025-06-20 04:20:07', '2025-06-20 04:20:07', NULL, NULL, 20),
(168, 'New Package Added', '2025-06-20 04:44:11', '2025-06-20 04:44:11', NULL, NULL, 20),
(169, ' Package Updated', '2025-06-20 05:07:30', '2025-06-20 05:07:30', NULL, NULL, 20),
(170, ' Package Updated', '2025-06-20 05:07:45', '2025-06-20 05:07:45', NULL, NULL, 20),
(171, 'New Package Added', '2025-06-20 05:16:22', '2025-06-20 05:16:22', NULL, NULL, 20),
(172, ' Booking Deleted', '2025-06-20 05:19:40', '2025-06-20 05:19:40', NULL, NULL, 20),
(173, 'New Package Added', '2025-06-20 05:20:30', '2025-06-20 05:20:30', NULL, NULL, 20),
(174, ' Package Updated', '2025-06-20 05:20:49', '2025-06-20 05:20:49', NULL, NULL, 20),
(175, ' Package Updated', '2025-06-20 05:24:45', '2025-06-20 05:24:45', NULL, NULL, 20),
(176, ' Package Updated', '2025-06-20 05:28:20', '2025-06-20 05:28:20', NULL, NULL, 20),
(177, ' Package Updated', '2025-06-20 05:35:49', '2025-06-20 05:35:49', NULL, NULL, 20),
(178, 'New Package Added', '2025-06-20 05:37:31', '2025-06-20 05:37:31', NULL, NULL, 20),
(179, 'New Package Added', '2025-06-20 05:45:29', '2025-06-20 05:45:29', NULL, NULL, 20),
(180, 'New Package Added', '2025-06-20 05:48:17', '2025-06-20 05:48:17', NULL, NULL, 20),
(181, ' Package Updated', '2025-06-20 06:08:39', '2025-06-20 06:08:39', NULL, NULL, 20),
(182, ' Package Updated', '2025-06-20 06:09:03', '2025-06-20 06:09:03', NULL, NULL, 20),
(183, ' Package Updated', '2025-06-20 06:23:41', '2025-06-20 06:23:41', NULL, NULL, 20),
(184, 'New Package Added', '2025-06-20 06:24:37', '2025-06-20 06:24:37', NULL, NULL, 20),
(185, 'New Package Added', '2025-06-20 06:26:32', '2025-06-20 06:26:32', NULL, NULL, 20),
(186, 'New Package Added', '2025-06-20 06:35:08', '2025-06-20 06:35:08', NULL, NULL, 20),
(187, ' Package Updated', '2025-06-20 06:37:26', '2025-06-20 06:37:26', NULL, NULL, 20),
(188, 'New Package Added', '2025-06-20 06:39:08', '2025-06-20 06:39:08', NULL, NULL, 20),
(189, 'New Package Added', '2025-06-20 08:29:59', '2025-06-20 08:29:59', NULL, NULL, 20),
(190, 'New Package Added', '2025-06-20 09:09:43', '2025-06-20 09:09:43', NULL, NULL, 20),
(191, ' Booking Deleted', '2025-06-20 09:09:50', '2025-06-20 09:09:50', NULL, NULL, 20),
(192, ' Booking Deleted', '2025-06-20 09:09:54', '2025-06-20 09:09:54', NULL, NULL, 20),
(193, 'New Package Added', '2025-06-20 09:42:52', '2025-06-20 09:42:52', NULL, NULL, 20),
(194, ' Package Updated', '2025-06-20 09:44:39', '2025-06-20 09:44:39', NULL, NULL, 20),
(195, ' Package Updated', '2025-06-20 09:50:08', '2025-06-20 09:50:08', NULL, NULL, 20),
(196, 'New Package Added', '2025-06-20 10:01:37', '2025-06-20 10:01:37', NULL, NULL, 20),
(197, ' Package Updated', '2025-06-20 10:02:24', '2025-06-20 10:02:24', NULL, NULL, 20),
(198, 'New Package Added', '2025-06-20 10:22:40', '2025-06-20 10:22:40', NULL, NULL, 20),
(199, ' Package Updated', '2025-06-20 10:26:37', '2025-06-20 10:26:37', NULL, NULL, 20),
(200, 'New Package Added', '2025-06-20 10:41:15', '2025-06-20 10:41:15', NULL, NULL, 20),
(201, 'New Package Added', '2025-06-20 11:01:34', '2025-06-20 11:01:34', NULL, NULL, 20),
(202, ' Package Updated', '2025-06-20 11:05:02', '2025-06-20 11:05:02', NULL, NULL, 20),
(203, 'New Package Added', '2025-06-20 11:23:02', '2025-06-20 11:23:02', NULL, NULL, 20),
(204, 'New Package Added', '2025-06-20 11:54:35', '2025-06-20 11:54:35', NULL, NULL, 20),
(205, ' Booking Deleted', '2025-06-20 11:54:48', '2025-06-20 11:54:48', NULL, NULL, 20),
(206, 'New Package Added', '2025-06-20 11:58:23', '2025-06-20 11:58:23', NULL, NULL, 20),
(207, ' Booking Deleted', '2025-06-20 11:58:32', '2025-06-20 11:58:32', NULL, NULL, 20),
(208, 'New Package Added', '2025-06-20 12:09:09', '2025-06-20 12:09:09', NULL, NULL, 20),
(209, ' Package Updated', '2025-06-20 12:12:20', '2025-06-20 12:12:20', NULL, NULL, 20),
(210, 'New Package Added', '2025-06-20 12:37:08', '2025-06-20 12:37:08', NULL, NULL, 20),
(211, ' Booking Deleted', '2025-06-20 12:37:16', '2025-06-20 12:37:16', NULL, NULL, 20),
(212, 'New Package Added', '2025-06-20 12:37:57', '2025-06-20 12:37:57', NULL, NULL, 20),
(213, ' Booking Deleted', '2025-06-20 12:38:04', '2025-06-20 12:38:04', NULL, NULL, 20),
(214, 'New Package Added', '2025-06-20 12:39:01', '2025-06-20 12:39:01', NULL, NULL, 20),
(215, ' Booking Deleted', '2025-06-20 12:39:26', '2025-06-20 12:39:26', NULL, NULL, 20),
(216, 'New Package Added', '2025-06-20 12:40:41', '2025-06-20 12:40:41', NULL, NULL, 20),
(217, ' Package Updated', '2025-06-20 12:42:34', '2025-06-20 12:42:34', NULL, NULL, 20),
(218, ' Package Updated', '2025-06-20 12:43:51', '2025-06-20 12:43:51', NULL, NULL, 20),
(219, ' Package Updated', '2025-06-20 12:45:02', '2025-06-20 12:45:02', NULL, NULL, 20),
(220, 'New Package Added', '2025-06-20 13:09:03', '2025-06-20 13:09:03', NULL, NULL, 20),
(221, ' Package Updated', '2025-06-20 13:12:18', '2025-06-20 13:12:18', NULL, NULL, 20),
(222, ' Package Updated', '2025-06-20 13:14:48', '2025-06-20 13:14:48', NULL, NULL, 20),
(223, 'New Package Added', '2025-06-20 13:31:20', '2025-06-20 13:31:20', NULL, NULL, 20),
(224, ' Package Updated', '2025-06-20 13:36:21', '2025-06-20 13:36:21', NULL, NULL, 20),
(225, ' Package Updated', '2025-06-20 13:37:05', '2025-06-20 13:37:05', NULL, NULL, 20),
(226, ' Package Updated', '2025-06-20 13:37:45', '2025-06-20 13:37:45', NULL, NULL, 20),
(227, 'Booking record was updated', '2025-06-30 06:29:11', '2025-06-30 06:29:11', NULL, NULL, 20),
(228, 'Booking record was updated', '2025-06-30 06:29:20', '2025-06-30 06:29:20', NULL, NULL, 20),
(229, 'New Booking Added', '2025-06-30 06:35:43', '2025-06-30 06:35:43', NULL, NULL, 20),
(230, 'Booking record was updated', '2025-06-30 06:36:11', '2025-06-30 06:36:11', NULL, NULL, 20),
(231, 'New Booking Added', '2025-06-30 09:21:18', '2025-06-30 09:21:18', NULL, NULL, 20),
(232, 'Organisation profile updated', '2025-06-30 09:51:32', '2025-06-30 09:51:32', NULL, NULL, 20),
(233, 'New Booking Added', '2025-06-30 11:03:17', '2025-06-30 11:03:17', NULL, NULL, 20),
(234, 'New Booking Added', '2025-07-01 04:22:00', '2025-07-01 04:22:00', NULL, NULL, 20),
(235, 'Booking record was updated', '2025-07-01 05:01:11', '2025-07-01 05:01:11', NULL, NULL, 20),
(236, 'Booking record was updated', '2025-07-01 05:01:34', '2025-07-01 05:01:34', NULL, NULL, 20),
(237, 'New Booking Added', '2025-07-01 05:16:11', '2025-07-01 05:16:11', NULL, NULL, 20),
(238, 'Organisation profile updated', '2025-09-29 04:56:26', '2025-09-29 04:56:26', NULL, NULL, 20),
(239, 'Organisation profile updated', '2025-09-29 04:59:43', '2025-09-29 04:59:43', NULL, NULL, 20),
(240, 'Organisation profile updated', '2025-09-29 05:03:32', '2025-09-29 05:03:32', NULL, NULL, 20),
(241, 'New Package Added', '2025-09-29 05:14:41', '2025-09-29 05:14:41', NULL, NULL, 20),
(242, 'New Booking Added', '2025-09-29 07:54:12', '2025-09-29 07:54:12', NULL, NULL, 20),
(243, ' Package Updated', '2025-09-29 08:30:32', '2025-09-29 08:30:32', NULL, NULL, 20),
(244, ' Package Updated', '2025-09-29 08:32:05', '2025-09-29 08:32:05', NULL, NULL, 20),
(245, 'New Package Added', '2025-09-30 04:17:48', '2025-09-30 04:17:48', NULL, NULL, 20),
(246, ' Package Updated', '2025-09-30 04:20:01', '2025-09-30 04:20:01', NULL, NULL, 20),
(247, ' Package Updated', '2025-09-30 04:20:33', '2025-09-30 04:20:33', NULL, NULL, 20),
(248, 'New Package Added', '2025-09-30 05:02:03', '2025-09-30 05:02:03', NULL, NULL, 20),
(249, ' Package Updated', '2025-09-30 06:25:29', '2025-09-30 06:25:29', NULL, NULL, 20),
(250, ' Package Updated', '2025-09-30 06:38:28', '2025-09-30 06:38:28', NULL, NULL, 20),
(251, 'New Package Added', '2025-09-30 06:42:43', '2025-09-30 06:42:43', NULL, NULL, 20),
(252, 'New Package Added', '2025-09-30 06:46:01', '2025-09-30 06:46:01', NULL, NULL, 20),
(253, 'New Package Added', '2025-09-30 06:48:27', '2025-09-30 06:48:27', NULL, NULL, 20),
(254, 'New Package Added', '2025-09-30 06:51:37', '2025-09-30 06:51:37', NULL, NULL, 20),
(255, 'New Package Added', '2025-09-30 06:53:46', '2025-09-30 06:53:46', NULL, NULL, 20),
(256, 'New Package Added', '2025-09-30 06:55:33', '2025-09-30 06:55:33', NULL, NULL, 20),
(257, ' Package Updated', '2025-09-30 07:03:15', '2025-09-30 07:03:15', NULL, NULL, 20),
(258, ' Package Updated', '2025-09-30 07:07:20', '2025-09-30 07:07:20', NULL, NULL, 20),
(259, ' Package Updated', '2025-09-30 07:08:32', '2025-09-30 07:08:32', NULL, NULL, 20),
(260, ' Package Updated', '2025-09-30 07:10:08', '2025-09-30 07:10:08', NULL, NULL, 20),
(261, ' Package Updated', '2025-09-30 07:10:47', '2025-09-30 07:10:47', NULL, NULL, 20),
(262, ' Package Updated', '2025-09-30 07:11:52', '2025-09-30 07:11:52', NULL, NULL, 20),
(263, ' Package Updated', '2025-09-30 07:12:39', '2025-09-30 07:12:39', NULL, NULL, 20),
(264, ' Package Updated', '2025-09-30 07:13:15', '2025-09-30 07:13:15', NULL, NULL, 20),
(265, ' Package Updated', '2025-09-30 07:13:46', '2025-09-30 07:13:46', NULL, NULL, 20),
(266, ' Package Updated', '2025-09-30 07:22:02', '2025-09-30 07:22:02', NULL, NULL, 20);

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `name` varchar(200) DEFAULT NULL,
  `country` varchar(150) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `adults` int(11) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `children` int(11) DEFAULT NULL,
  `pregnant` varchar(45) DEFAULT NULL,
  `arrival_date` date DEFAULT NULL,
  `arrival_time` time DEFAULT NULL,
  `dep_date` date DEFAULT NULL,
  `dep_time` time DEFAULT NULL,
  `status` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted` int(11) DEFAULT 0,
  `country_code` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `name`, `country`, `email`, `adults`, `phone`, `children`, `pregnant`, `arrival_date`, `arrival_time`, `dep_date`, `dep_time`, `status`, `created_at`, `updated_at`, `deleted`, `country_code`) VALUES
(32, 'Roman Diaz', 'Poland', 'roman@gmail.com', 2, '12345678', 1, '0', '2024-06-18', '07:23:00', '2024-06-20', '20:23:00', 0, '2024-06-17 06:23:26', '2024-06-17 06:23:26', 0, 'Poland (+48)'),
(33, 'Romesh', 'Argentina', 'rom@gmail.com', 3, '12345678', 1, '0', '2024-06-18', '14:14:00', '2024-06-20', '20:15:00', 1, '2024-06-17 11:15:13', '2024-06-17 11:16:54', 0, 'Argentina (+54)');

-- --------------------------------------------------------

--
-- Table structure for table `customer_messages`
--

CREATE TABLE `customer_messages` (
  `id` int(11) NOT NULL,
  `first_name` varchar(200) DEFAULT NULL,
  `last_name` varchar(200) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `comments` varchar(350) DEFAULT NULL,
  `active` int(11) DEFAULT 0,
  `deleted` int(11) DEFAULT 0,
  `phone` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_messages`
--

INSERT INTO `customer_messages` (`id`, `first_name`, `last_name`, `email`, `comments`, `active`, `deleted`, `phone`, `created_at`, `updated_at`) VALUES
(12, 'Sean', 'Spears', 'sean@gmail.com', 'very good service.', 1, 0, '3456789', '2024-06-16 13:16:16', '2024-06-17 03:28:42'),
(14, 'Shone', 'Williams', 'shown@gmail.com', 'kkkkkkkkkk iii dddddddddddddddddd wwwwwwwwwwwww kkkkkkd rrrrrrrrrrrrrrrrrrrr wwwwwwkekfkkl.', 0, 0, '077 2656034', '2024-06-17 06:19:54', '2024-06-17 06:21:21'),
(15, 'Deshan', 'Perera', 'deshan@gmail.com', 'satisfied with the service.thank you.', 0, 0, '12345678', '2024-06-17 11:13:29', '2024-06-17 11:13:29');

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
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `comments` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `first_name`, `last_name`, `email`, `phone`, `comments`, `created_at`) VALUES
(1, 'stefan', 'jehan', 'stefan.jehan37@gmail.com', '0762374112', 'stefan is hereee', '2025-06-30 09:33:36'),
(3, 'ashen', 'fernando', 'ashen@gmail.com', '0769898888', 'hello im ashen', '2025-06-30 11:44:31'),
(4, 'Iranthi', 'Fernando', 'iranthi@gmail.com', '07623741122', 'hello im iranthi', '2025-06-30 21:57:09'),
(6, 'last', 'last', 'last@gmail.com', '012345678', 'last', '2025-06-30 23:46:45'),
(7, 'Jude', 'Stephan', 'Jude@gmail.com', '07822378787', 'hi im jude', '2025-07-02 11:22:00');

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
-- Table structure for table `organisation_details`
--

CREATE TABLE `organisation_details` (
  `id` int(11) NOT NULL,
  `name` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `address` text NOT NULL,
  `telephone` varchar(45) NOT NULL,
  `logo` text NOT NULL,
  `account_no` varchar(45) NOT NULL,
  `bank_name` varchar(45) NOT NULL,
  `swift_code` varchar(45) DEFAULT NULL,
  `country` varchar(45) NOT NULL,
  `active` int(11) NOT NULL DEFAULT 1 COMMENT '1 for active',
  `deleted` int(11) NOT NULL DEFAULT 0 COMMENT '1 for deleted',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `users_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `organisation_details`
--

INSERT INTO `organisation_details` (`id`, `name`, `email`, `address`, `telephone`, `logo`, `account_no`, `bank_name`, `swift_code`, `country`, `active`, `deleted`, `created_at`, `updated_at`, `users_id`) VALUES
(1, 'STEELO (Pvt)', 'steelosrilanka@gmail.com', 'A/B-1/47, Ranpokunagama,, Nittambuwa, Sri Lanka', '0777733113', '1759122212_68da1324d882b.png', '123456789632', 'Sampath', '123444444', 'Sri Lanka', 1, 0, '2024-03-20 06:21:27', '2025-09-29 05:03:32', 20);

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `longdescription` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration` varchar(100) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `locations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`locations`)),
  `map_urls` text DEFAULT NULL,
  `include` longtext DEFAULT NULL,
  `nonincludes` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`id`, `title`, `description`, `longdescription`, `price`, `duration`, `image`, `created_at`, `updated_at`, `locations`, `map_urls`, `include`, `nonincludes`) VALUES
(101, '04 Nights / 05 Days Sri Lanka Delights', 'Explore Sri Lanka’s culture, heritage, and natural beauty on this 5-day journey. Visit Pinnawala Elephant Orphanage, Kandy’s Temple of the Tooth, Peradeniya Gardens, tea plantations, spice gardens, and enjoy a Madu River Safari. Relax in Bentota with turtle hatcheries and water sports, ending with a city tour and shopping in Colombo.', '[{\"topic\":\"Tour Description\",\"points\":[\"short this Discover Sri Lanka’s rich culture, heritage, and natural beauty in this 5-day journey. Visit the Pinnawala Elephant Orphanage, explore the sacred city of Kandy with its Temple of the Tooth Relic, Peradeniya Botanical Gardens, and cultural dance shows. Experience the charm of tea plantations, spice gardens, and the scenic Madu River Safari. Relax in Bentota with turtle hatcheries, water sports, and coastal beauty before ending your trip with a city tour and shopping in vibrant Colombo.\"]},{\"topic\":\"Day 01 : Arrival – Pinnawala - Kandy\",\"points\":[\"Arrive in Sri Lanka and meet our airport representative, who will assist you in connecting with your chauffeur/guide for the tour.\",\"Travel to Pinnawala to visit the Pinnawala Elephant Orphanage, located along the Colombo-Kandy road. Established in 1975 to care for abandoned and injured elephants, the orphanage now houses over 65 elephants, including babies brought from various locations and 14 born through the captive breeding program. The best times to visit are during feeding and bathing, when the elephants are taken to the nearby river.\",\"Continue to Kandy and check in to your hotel. Overnight stay in Kandy.\"]},{\"topic\":\"Day 02 : Kandy\",\"points\":[\"Breakfast at the hotel, then begin a city tour of Kandy, including Upper Lake Drive, Market Square, Gem Lapidary, and Batik Factory.\",\"Kandy, the hill capital and last stronghold of the Sinhala Kings (ceded to the British in 1815), showcases Sri Lanka’s rich Buddhist heritage. The city is home to the Dalada Maligawa (Temple of the Sacred Tooth Relic), one of the most sacred sites for Buddhists worldwide.\",\"Visit the Peradeniya Royal Botanical Gardens, spanning 147 acres and originally a pleasure garden of the Kings of Kandy. The gardens feature over 5,000 species of plants, including rare tropical and endemic flora, along with a Spice Garden and Orchid House.\",\"In the evening, enjoy a traditional Sri Lankan cultural dance show and a visit to the Temple of the Tooth Relic.\",\"Overnight stay in Kandy.\"]},{\"topic\":\"Day 03 : Kandy – Tea Factory – Spice Garden – Bentota\",\"points\":[\"Breakfast at the hotel\",\"After breakfast, begin the Kandy city tour, including Upper Lake Drive, Market Square, Gem Lapidary, Batik Factory, and a visit to a tea factory to enjoy a cup of world-famous Ceylon Tea.\",\"Tea was first introduced to Sri Lanka in 1824 at Peradeniya Botanical Gardens, with further plants from Assam in 1839. In 1867, James Taylor planted tea seedlings at Loolcondura Estate, and by 1873, tea exports to London began. Tea grows best on rolling terrain and is classified into low-, medium-, and high-grown. By 1996, Sri Lanka produced 258 million kg of tea, exporting 244 million kg and earning Rs. 34,068 million.\",\"Continue to Mawanella to visit a Spice Garden, experiencing Sri Lanka’s traditional spices and Ayurvedic herbal plants.\"]},{\"topic\":\"Day 04 : Bentota\",\"points\":[\"Breakfast at the hotel\",\"Enjoy a boat safari on the Madu River, one of Bentota’s top attractions with 54 islands and rich biodiversity, including fish, monkeys, water monitors, birds, and crocodiles. Cruise through colorful mangroves, explore natural caves, visit a Buddhist temple, Cinnamon Island, and experience fish therapy during the safari.\",\"Visit a Spice Garden in Mawanella to explore Sri Lanka’s traditional spices and Ayurvedic herbal plants.\",\"Stop at the Kosgoda Turtle Hatchery, home to endangered species like the hawksbill turtle. Thanks to local fishermen, tens of thousands of young turtles have been hatched and released since its opening.\",\"Evening at leisure for water sports in Bentota.\",\"Overnight stay in Bentota.\"]},{\"topic\":\"Day 05 : Bentota, Colombo, Airport, Departure\",\"points\":[\"Breakfast at the hotel\",\"After breakfast, depart for Colombo and enjoy a city tour followed by shopping.\",\"Explore key areas such as Fort, Pettah, and the upscale Cinnamon Gardens. Visit landmarks including the Hindu Temple at Sea Street, Dutch Church at Wolvendaal (1749), Davatagaha Mosque, Independence Hall, BMICH, Independence Square, and the Avukana Buddha replica.\",\"Shop at Mlesna Tea Boutique, cashew nut shops, Majestic City, Liberty Plaza, Lanka Ceramics Center for Noritake and other ceramics, and branded stores like Arena, Odel, Independent Arcade, and Colombo City Center.\",\"Finally, transfer to the airport for your departure flight.\"]}]', 100.00, '04 Nights / 05 Days', 'images/packages/6MvYFZuJpZPz4WZL9tiA4hIgVD2YWFmji7g4LjLx.jpg', '2025-09-28 23:44:41', '2025-09-30 01:33:15', '[\"Pinnawala - Kandy\",\"Kandy\",\"Kandy \\u2013 Tea Factory \\u2013 Spice Garden \\u2013 Bentota\",\"Bentota\",\"Bentota, Colombo, Airport, Departure\"]', 'https://www.google.com/maps/embed?pb=!1m44!1m8!1m3!1d1013919.9194813462!2d80.25069600000002!3d6.9353810000000005!3m2!1i1024!2i768!4f13.1!4m33!3e0!4m5!1s0x3ae2efb735f22d5d%3A0x6ebd702103828b37!2sColombo%20Bandaranaike%20International%20Airport%2C%20Airport%20and%20Aviation%20Services%20(Sri%20Lanka)%20(Private)%20Limited%2C%20Canada%20Friendship%20Rd%2C%20Katunayake%2011450!3m2!1d7.1801543!2d79.8842495!4m5!1s0x3ae315c9dd1d20b1%3A0x5b721ab11d88d6cf!2sPinnawala%2C%20Rambukkana!3m2!1d7.3014952!2d80.3867417!4m1!2sKandy!4m5!1s0x3ae2f86bd75870f7%3A0xee362e29dbc079a6!2sKadawatha!3m2!1d7.004632399999999!2d79.954155!4m5!1s0x3ae22e900168ca21%3A0x96c438f00a68c060!2sBentota!3m2!1d6.4187604!2d80.002455!4m5!1s0x3ae2efd7f3f7894f%3A0xbce244fafe80bdf1!2sKatunayake!3m2!1d7.1724849!2d79.8853484!5e0!3m2!1sen!2slk!4v1759215434360!5m2!1sen!2slk', 'Airport pick-up and drop-off,Private spacious vehicle with air-conditioning and comfortable seating,Accommodation at the mentioned hotels or similar star-class hotels (subject to availability at the time of booking),Services of an experienced English-speaking chauffeur/guide,Accommodation for the driver/guide,Expressway tolls,Parking fees', 'International or domestic air travel tickets & travel insurance,Visa fees,Entrance tickets to attractions and activities mentioned under excursions/activities,Personal expenses such as tips-shopping-beverages-etc.,Any other services not specified in the inclusions'),
(102, '06 Nights / 07 Days Sri Lanka Delights', 'Discover the wonders of Sri Lanka on this 7-day journey, exploring ancient cities, cultural landmarks, lush tea plantations, waterfalls, golden beaches, and vibrant Colombo. Highlights include the Pinnawala Elephant Orphanage, Sigiriya Rock Fortress, Dambulla Cave Temple, Kandy’s Temple of the Tooth, Nuwara Eliya tea estates, Madu River safari, Kosgoda Turtle Hatchery, and a Colombo city tour. A perfect blend of history, culture, nature, and leisure.', '[{\"topic\":\"Tour Description\",\"points\":[\"This 7-day Sri Lanka tour offers the perfect mix of culture, nature, and relaxation. Start with the Pinnawala Elephant Orphanage and the world-famous Sigiriya Rock Fortress, followed by the historic Dambulla Cave Temple. In Kandy, enjoy a cultural show and visit the sacred Temple of the Tooth Relic before heading to Nuwara Eliya, known as “Little England,” with its tea plantations, waterfalls, and cool climate.  Continue to Bentota for river safaris, turtle conservation, and beach leisure, with optional water sports and white-water rafting in Kitulgala. End the journey in Colombo, exploring colonial landmarks, temples, and modern shopping hubs.  This tour blends ancient heritage, scenic hill country, wildlife, and coastal beauty into one unforgettable experience of Sri Lanka.\"]},{\"topic\":\"Day 01 : Arrival – Pinnawala - Kandy\",\"points\":[\"On arrival in Sri Lanka, you will be greeted by our airport representative and introduced to your chauffeur/guide before beginning the journey.\",\"En route, stop at Pinnawala Elephant Orphanage, established in 1975 to care for abandoned and injured elephants. Today, it is home to over 65 elephants, including calves brought from different regions and 14 born through the orphanage’s successful breeding program. The most memorable times to visit are during feeding and bathing, when the herd is led to the nearby river.\",\"Continue to Sigiriya and check in at the hotel. In the evening, climb the Sigiriya Rock Fortress, a UNESCO World Heritage Site and one of Sri Lanka’s most iconic landmarks. Known as the “Fortress in the Sky” and also referred to as Lion Rock for the massive lion figure that once guarded its entrance, the citadel rises dramatically 500 feet above the surrounding plains. At the summit lie the ruins of a royal palace with gardens and even a swimming pool. Along the climb, you’ll find the famous frescoes—delicate life-sized maidens painted in vivid colors, considered the only surviving examples of ancient Sinhala secular art.\"]},{\"topic\":\"Day 02 : Sigiriya- Dambulla -Kandy\",\"points\":[\"After breakfast, check out from the hotel and proceed to Dambulla Rock Cave Temple.\",\"Dambulla is renowned for its remarkable complex of five cave temples carved into a massive rock. The first three caves are the largest, oldest, and most impressive, dating back to the 1st century B.C. The walls and ceilings of all five caves are richly adorned with intricate Buddhist murals, while inside are over 130 statues of the Buddha, along with figures of kings and deities.\",\"Continue the journey to Kandy, with a stop at a Spice Garden along the way to discover Sri Lanka’s traditional spices and Ayurvedic herbal plants.\",\"In the evening, enjoy a vibrant Sri Lankan Cultural Dance Show, showcasing traditional music, drumming, and Kandyan dance.\",\"Later, visit the sacred Temple of the Tooth Relic (Dalada Maligawa), one of the most revered Buddhist sites in the world. Kandy, once the final kingdom of the Sinhala kings before falling to the British in 1815, remains the cultural and spiritual heart of Sri Lanka. Its monasteries and shrines continue to uphold centuries-old Buddhist traditions, while the Temple of the Tooth Relic stands as the city’s most sacred treasure.\",\"Overnight stay at Oak Ray Regency, Kandy.\"]},{\"topic\":\"Day 03 : Kandy – Nuwaraeliya\",\"points\":[\"After breakfast, embark on a Kandy city tour, which includes Upper Lake Drive, Market Square, a Gem Lapidary, and a Batik Factory.\",\"Thereafter, depart for Nuwara Eliya.\",\"En route, visit the Hanuman Temple and the picturesque Ramboda Waterfalls. Continue to a Tea Plantation and Factory where you can learn about the island’s world-famous Ceylon Tea and enjoy a freshly brewed cup.\",\"Tea was first planted in Sri Lanka in 1824 at the Peradeniya Botanical Gardens with plants brought from China, followed by varieties from Assam in 1839. In 1867, James Taylor, a Scottish planter, cultivated tea seedlings on 8 hectares at the Loolcondura Estate, laying the foundation for Sri Lanka’s tea industry. The first export took place in 1873, with just 23 lbs shipped to London. Today, tea plantations flourish across rolling hills and are categorized by elevation as low-grown, medium-grown, and high-grown. By 1996, Sri Lanka produced 258 million kgs of tea, exporting 244 million kgs and earning Rs. 34,068 million.\",\"Proceed to Nuwara Eliya and take in the breathtaking scenery of this hill station.\",\"Often called the “Little England” of Sri Lanka, Nuwara Eliya is surrounded by misty mountains, lush valleys, gushing waterfalls, and endless tea plantations. The climate, cool and refreshing, resembles an English spring, though evenings can get chilly. The town’s Victoria Park, in its center, offers a peaceful setting for a stroll or picnic. Unlike much of the island, Nuwara Eliya experiences seasonal changes, marked by blooming flowers in spring (March–May) and autumn (August–September). During these times, people from the lowlands flock here to escape the coastal heat and humidity.\",\"Overnight stay at Summer Hill Breeze Hotel, Nuwara Eliya.\"]},{\"topic\":\"Day 04 : Nuwaraeliya - Bentota\",\"points\":[\"Enjoy breakfast at the hotel before departing for Bentota via Kitulgala.\",\"Along the way, visit the scenic St. Clare’s Waterfall and Devon Waterfall. Optional: For adventure seekers, experience White Water Rafting in Kitulgala, a thrilling activity set amidst lush greenery and rushing rivers.\",\"By afternoon, arrive in Bentota, check in to the hotel, and spend the rest of the day at leisure.\",\"Bentota – Located on Sri Lanka’s southern coast, Bentota is well known for its golden beaches, river landscapes, and birdlife. Along the shores, you can spot sea birds and waders, including the rare Indian Heron, while the lush riverbanks are home to many local and migratory species. From Bentota, several interesting excursions are possible, including visits to a Turtle Hatchery, Mask Factory, Galle Fort, Brief Garden, or enjoying a boat safari on the Bentota River.\",\"Overnight stay at Hotel Serandib, Bentota.\"]},{\"topic\":\"Day 05 : Bentota\",\"points\":[\"After breakfast, set out on a Madu River Boat Safari, one of the highlights of Bentota. The river is home to 54 islands, the highest number of islands found in any river in Sri Lanka. Rich in biodiversity, Madu River provides habitat for fish, monkeys, water monitors, crocodiles, and a variety of bird species. The lush mangroves add to its beauty, and drifting through natural mangrove tunnels by boat is a truly unique experience. Along the way, visit a Buddhist Temple, stop at Cinnamon Island, and even try a relaxing fish therapy treatment, adding excitement to the journey.\",\"Later, visit the Kosgoda Turtle Hatchery, dedicated to the conservation of endangered sea turtles, particularly the hawksbill turtle. The greatest threat to these creatures lies in their unprotected eggs, often left exposed on beaches. Thanks to the efforts of local fishermen, who donate eggs to the hatchery, over 100,000 baby turtles have been successfully hatched and released into the sea within just two years of its establishment. The project itself was made possible by the endowment of the Hasselblad Estate.\",\"In the evening, enjoy leisure time at the hotel or choose from a variety of water sports on the Bentota River.\",\"Overnight stay at Hotel Serandib, Bentota.\"]},{\"topic\":\"Day 07: Bentota - Colombo\",\"points\":[\"After breakfast, depart for Colombo and begin a city tour followed by shopping.\",\"A drive through the capital will take you past Fort and Pettah, Colombo’s bustling commercial districts, and through the tree-lined streets of Cinnamon Gardens (Colombo 07). The prime residential areas of Colombo (Colombo 3, 4, 5, and 8) also showcase the city’s charm.\",\"Sightseeing highlights include Sea Street’s Hindu Temple surrounded by goldsmith shops, the historic Dutch Church at Wolfendaal (dating back to 1749), the Davatagaha Mosque, Independence Hall, BMICH (Bandaranaike Memorial International Conference Hall), the replica of the Avukana Buddha, and Independence Square.\",\"Colombo is also a shopper’s paradise. Visit the Mlesna Tea Boutique, cashew nut shops, and browse for ready-made garments at Majestic City and Liberty Plaza. For fine ceramics, stop by the Lanka Ceramics Center, where you can find “Noritake” sets and other items. You will also have time to explore ODEL at Lipton Circus, The Arena at Darley Road, Independence Arcade, and Colombo City Center, all popular for branded goods and lifestyle shopping.\",\"Overnight stay at Radisson Hotel, Colombo.\"]},{\"topic\":\"Day 07: Colombo-Airport\",\"points\":[\"After breakfast leave Colombo to connect with the departure flight\"]}]', 100.00, '06 Nights / 07 Days', 'images/packages/ONpBF73HlTNOmX3zpoLzytZCWtru3p9Y71HFsQUE.jpg', '2025-09-29 22:47:48', '2025-09-30 01:37:20', '[\"Pinnawala - Kandy\",\"Sigiriya- Dambulla -Kandy\",\"Kandy \\u2013 Nuwaraeliya\",\"Nuwaraeliya - Bentota\",\"Bentota\",\"Bentota - Colombo\"]', 'https://www.google.com/maps/embed?pb=!1m44!1m8!1m3!1d1013919.9194813462!2d80.25069600000002!3d6.9353810000000005!3m2!1i1024!2i768!4f13.1!4m33!3e0!4m5!1s0x3ae2efb735f22d5d%3A0x6ebd702103828b37!2sColombo%20Bandaranaike%20International%20Airport%2C%20Airport%20and%20Aviation%20Services%20(Sri%20Lanka)%20(Private)%20Limited%2C%20Canada%20Friendship%20Rd%2C%20Katunayake%2011450!3m2!1d7.1801543!2d79.8842495!4m5!1s0x3ae315c9dd1d20b1%3A0x5b721ab11d88d6cf!2sPinnawala%2C%20Rambukkana!3m2!1d7.3014952!2d80.3867417!4m1!2sKandy!4m5!1s0x3ae2f86bd75870f7%3A0xee362e29dbc079a6!2sKadawatha!3m2!1d7.004632399999999!2d79.954155!4m5!1s0x3ae22e900168ca21%3A0x96c438f00a68c060!2sBentota!3m2!1d6.4187604!2d80.002455!4m5!1s0x3ae2efd7f3f7894f%3A0xbce244fafe80bdf1!2sKatunayake!3m2!1d7.1724849!2d79.8853484!5e0!3m2!1sen!2slk!4v1759216013645!5m2!1sen!2slk', 'Airport pick-up and drop-off,Private spacious vehicle with air-conditioning and comfortable seating,Accommodation at the mentioned hotels or similar star-class hotels (subject to availability at the time of booking),Services of an experienced English-speaking chauffeur/guide,Accommodation for the driver/guide,Expressway tolls,Parking fees', 'International or domestic air travel tickets & travel insurance,Visa fees,Entrance tickets to attractions and activities mentioned under excursions/activities,Personal expenses such as tips -shopping-beverages-etc.,Any other services not specified in the inclusions'),
(103, '08 Nights / 09 Days Sri Lanka Delights', 'Explore Sri Lanka in 9 days, experiencing Sigiriya, Polonnaruwa, Kandy, Nuwara Eliya, Yala, Mirissa, and Colombo with cultural sites, wildlife safaris, tea plantations, beaches, whale watching, and vibrant city tours.', '[{\"topic\":\"Tour Description\",\"points\":[\"Experience the best of Sri Lanka on this 9-day journey, blending ancient heritage, lush hill country, wildlife safaris, tea plantations, and pristine beaches. Begin with the iconic Sigiriya Rock Fortress and the historic city of Polonnaruwa, followed by spiritual wonders at Dambulla Cave Temple and Kandy’s Temple of the Tooth Relic. Explore scenic Nuwara Eliya and ride one of the world’s most beautiful trains to Ella. Enjoy thrilling wildlife safaris in Yala National Park, coastal relaxation at Mirissa, whale watching, stilt fishing, and turtle conservation experiences. Conclude with a vibrant city tour and shopping in Colombo. This package offers a perfect blend of culture, nature, adventure, and leisure for an unforgettable Sri Lankan experience.\"]},{\"topic\":\"Day 01: Arrival – Pinnawala – Sigiriya\",\"points\":[\"Arrive in Sri Lanka, where you will be warmly welcomed by our airport representative and introduced to your chauffeur/guide to begin your journey.\",\"En route, visit the Pinnawala Elephant Orphanage, established in 1975 to care for abandoned and injured elephants. Today, it is home to more than 65 elephants, including calves rescued from the wild and 14 born through the successful captive breeding program. The most memorable times to visit are during feeding and bathing, when the elephants are led to the nearby river.  Afterwards, continue to Sigiriya for your overnight stay.\"]},{\"topic\":\"Day 02: Sigiriya – Polonnaruwa – Sigiriya\",\"points\":[\"After breakfast, climb the world-famous Sigiriya Rock Fortress, a UNESCO World Heritage Site and one of Sri Lanka’s greatest landmarks. Built in the 5th century, this “Fortress in the Sky” is also called Lion Rock, after the massive lion figure that once stood at its entrance. Rising 500 feet above the plains, the summit holds the remains of a magnificent royal palace complete with gardens and a swimming pool. Along the stairway, admire the celebrated Sigiriya frescoes—life-sized maidens painted in vibrant colors, the only surviving examples of ancient Sinhala secular art.\",\"Later, continue to Polonnaruwa, Sri Lanka’s capital from the 11th to 13th centuries, and embark on a sightseeing tour. This medieval city showcases impressive ruins and sacred monuments, including Lankatilake, Tivanka, and Thuparama shrines, with Tivanka noted for its stunning frescoes. The Rankot Vihara and Kiri Vihara stupas remain well-preserved, while the Gal Vihara rock shrine, featuring four remarkable Buddha statues (seated, standing, and reclining), stands as a masterpiece of Sinhalese stone carving. Don’t miss the Vata-da-ge, a unique circular relic house, and the grand statue of King Parakramabahu.\",\"In the evening, return to Sigiriya for your overnight stay.\"]},{\"topic\":\"Day 03: Sigiriya – Dambulla – Matale – Kandy\",\"points\":[\"After breakfast, check out from your hotel and proceed to Dambulla Rock Cave Temple. This famous site features five cave temples, with the first three being the oldest and largest, some dating back to the 1st century B.C. The walls and ceilings are adorned with intricate Buddhist murals, and over 130 Buddha statues, along with figures of gods and kings, can be found throughout the caves.\",\"Continue the journey to Kandy, stopping en route at a Spice Garden to explore Sri Lanka’s traditional spices and Ayurvedic herbal plants.\",\"In the evening, enjoy a Sri Lankan Cultural Dance Show, followed by a visit to the sacred Temple of the Tooth Relic (Dalada Maligawa). Kandy, the last stronghold of the Sinhala kings before British rule in 1815, remains the spiritual heart of Sri Lanka. Its monasteries and shrines reflect the enduring influence of Buddhism, and the Temple of the Sacred Tooth is revered by Buddhists worldwide.\",\"Overnight stay at Oak Ray Regency, Kandy.\"]},{\"topic\":\"Day 04: Kandy – Nuwara Eliya\",\"points\":[\"After breakfast, embark on a Kandy city tour, including Upper Lake Drive, Market Square, a Gem Lapidary, and a Batik Factory.\",\"Later, depart for Nuwara Eliya, stopping en route at the Hanuman Temple and Ramboda Waterfalls. Visit a Tea Plantation and Factory to learn about the world-famous Ceylon Tea and enjoy a fresh cup. Tea was first planted in Sri Lanka in 1824 at Peradeniya Botanical Gardens, with further varieties introduced from Assam in 1839. In 1867, Scottish planter James Taylor cultivated seedlings at Loolcondura Estate, laying the foundation of Sri Lanka’s tea industry.\",\"Arrive in Nuwara Eliya, known as the “Little England” of Sri Lanka, set amidst mountains, valleys, waterfalls, and lush tea plantations. With its cool climate and charming colonial atmosphere, Nuwara Eliya offers scenic beauty and leisurely attractions such as Victoria Park, ideal for a stroll or picnic. The region experiences seasonal blooms in spring (March–May) and autumn (August–September), drawing visitors seeking relief from the lowland heat.\",\"Overnight stay at a hotel in Nuwara Eliya.\"]},{\"topic\":\"Day 05: Nuwara Eliya – Ella – Yala\",\"points\":[\"After breakfast, proceed to Nanu Oya Railway Station for a scenic train journey to Ella. This route is considered one of the most beautiful train rides in the world, passing through tea plantations, rolling hills, waterfalls, and misty mountains. Train tickets will be pre-booked 30 days in advance, as seats sell out within minutes due to high demand and limited availability.\",\"Upon arrival at Ella Railway Station, continue by road to Yala, checking in to your hotel for relaxation.  Enjoy dinner and overnight stay at your hotel in Yala.\"]},{\"topic\":\"Day 06: Yala – Mirissa\",\"points\":[\"Start the day with an early morning safari in Yala National Park, accompanied by a picnic breakfast. Yala is a wildlife paradise, home to a rich variety of fauna and migratory birds. Lagoons attract thousands of flamingoes, spot-billed ducks, spoonbills, cormorants, and herons. You may also spot pheasants, peafowl, wild buffalo, and herds of elephants roaming freely across the park.\",\"After the safari, depart for Mirissa and check in to your hotel. In the evening, relax and enjoy the serene Mirissa Beach, soaking in the coastal beauty.\",\"Overnight stay in Mirissa.\"]},{\"topic\":\"Day 07: Mirissa – Galle\",\"points\":[\"Early morning, head to Mirissa Harbor for an exciting whale and dolphin watching tour. Mirissa is one of the best places in Sri Lanka to spot blue whales, the largest animals on earth, along with playful dolphins. The peak season for whale watching here is from November to April.\",\"After returning, check out from the hotel and depart for Galle.\",\"En route, stop at Weligama to witness the traditional stilt fishermen in action. This unique method, practiced for centuries, involves fishermen balancing on stilts in shallow waters to catch fish sustainably.\",\"Also, visit a Turtle Hatchery, where you can observe endangered species like the hawksbill turtle. Thanks to the local fishermen who donate eggs, over 100,000 baby turtles have been hatched and released since the hatchery’s establishment, supported by the Hasselblad Estate.\",\"In the evening, explore the historic Galle Fort, a UNESCO World Heritage Site. Built initially by the Portuguese and later fortified by the Dutch in the 17th century, the fort spans 90 acres and features impressive ramparts, bastions, and a sophisticated drainage system. Its iconic gate, marked with the Dutch VOC crest, opens to a charming city of cobbled streets, colonial buildings, and seaside views.\",\"Overnight stay in Galle.\"]},{\"topic\":\"Day 07: Mirissa – Galle\",\"points\":[\"Early morning, head to Mirissa Harbor for an unforgettable whale and dolphin watching tour. Mirissa is one of the best spots in Sri Lanka to see blue whales, the largest animals on earth, along with playful dolphins. The prime season for sightings is November to April.\",\"After returning, check out from the hotel and proceed to Galle.\",\"En route, stop at Weligama to witness the unique tradition of stilt fishing. Fishermen balance on stilts in shallow waters to catch fish sustainably—a centuries-old practice found only in this region.\",\"Also visit a Turtle Hatchery to see endangered species like the hawksbill turtle. Local fishermen bring eggs to the hatchery, and over 100,000 baby turtles have been hatched and released since its establishment, supported by the Hasselblad Estate.\",\"In the evening, explore the historic Galle Fort, a UNESCO World Heritage Site. Built initially by the Portuguese and later fortified by the Dutch in the 17th century, the 90-acre fort features impressive ramparts, bastions, and a sophisticated drainage system. The original gate, adorned with the Dutch VOC crest, opens onto charming streets lined with colonial buildings, shops, and seaside views.\",\"Overnight stay in Galle.\"]},{\"topic\":\"Day 08: Galle – Colombo\",\"points\":[\"After breakfast, check out from the hotel and travel to Colombo for a city tour, including Galle Face Green and Beira Lake, followed by shopping opportunities.\",\"Drive through the city to explore Fort and Pettah, Colombo’s bustling commercial areas, and pass through the tree-lined streets of Cinnamon Gardens (Colombo 07). Visit key landmarks such as the Hindu Temple at Sea Street, lined with goldsmith shops, the historic Dutch Church at Wolfendaal (dating back to 1749), Davatagaha Mosque, Independence Hall, BMICH, a replica of the Avukana Buddha, and Independence Square.\",\"Colombo is also a shopper’s delight. Stop at the Mlesna Tea Boutique, cashew nut shops, and browse ready-made garments at Majestic City and Liberty Plaza. Explore Lanka Ceramics Center for “Noritake” sets or other ceramics, and visit ODEL at Lipton Circus, The Arena at Darley Road, Independence Arcade, and Colombo City Center for branded items.\",\"Spend the evening at leisure before your overnight stay at a hotel in Colombo.\"]},{\"topic\":\"Day 09: Colombo - Airport\",\"points\":[\"After breakfast leave Colombo to connect with the departure flight\"]}]', 100.00, '08 Nights / 09 Days', 'images/packages/170qAfUbO1yISHlyT8tOvI87A5kcFFy4lYLhCHC1.jpg', '2025-09-29 23:32:03', '2025-09-30 01:52:02', '[\"Pinnawala - Sigiriya\",\"Polonnaruwa - Sigiriya\",\"Sigiriya- Dambulla - Matale - Kandy\",\"Kandy \\u2013 Nuwaraeliya\",\"Nuwaraeliya - Ella - Yala\",\"Yala - Mirissa\",\"Mirissa - Galle\",\"Mirissa - Galle\",\"Galle - Colombo\",\"Colombo - Airport\"]', 'https://www.google.com/maps/embed?pb=!1m70!1m12!1m3!1d2027433.9367343076!2d80.62659699999998!3d7.029034999999996!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!4m55!3e0!4m5!1s0x3ae2efd7f3f7894f%3A0xbce244fafe80bdf1!2sKatunayake!3m2!1d7.1724849!2d79.8853484!4m5!1s0x3ae315c9dd1d20b1%3A0x5b721ab11d88d6cf!2sPinnawala%2C%20Rambukkana!3m2!1d7.3014952!2d80.3867417!4m5!1s0x3afca15b724c9ab3%3A0xab1771275b370d52!2sSigiriya!3m2!1d7.9570327!2d80.760257!4m5!1s0x3afb44ba3b16ce27%3A0xc34997a2b3032b7c!2sPolonnaruwa!3m2!1d7.914702999999999!2d81.0001183!4m5!1s0x3afcaff4c8adcc4f%3A0x67ae3cc5b1536914!2sDambulla!3m2!1d7.8741017!2d80.6510856!4m5!1s0x3ae380434e1554c7%3A0x291608404c937d9c!2sNuwara%20Eliya!3m2!1d6.9606886!2d80.7692959!4m5!1s0x3ae69b370000df5b%3A0x750fd43b0b8d347f!2sKirinda!3m2!1d6.235236!2d81.3344408!4m5!1s0x3ae173bb6932fce3%3A0x4a35b903f9c64c03!2sGalle!3m2!1d6.032894799999999!2d80.2167912!4m5!1s0x3ae2efd7f3f7894f%3A0xbce244fafe80bdf1!2sKatunayake!3m2!1d7.1724849!2d79.8853484!5e0!3m2!1sen!2slk!4v1759216088110!5m2!1sen!2slk', 'Airport pick-up and drop-off,Private spacious vehicle with air-conditioning and comfortable seating,Accommodation at the mentioned hotels or similar star-class hotels (subject to availability at the time of booking),Services of an experienced English-speaking chauffeur/guide,Accommodation for the driver/guide,Expressway tolls', 'International or domestic air travel tickets & travel insurance,Visa fees,Entrance tickets to attractions and activities mentioned under excursions/activities,Personal expenses such as tips- shopping- beverages- etc.,Any other services not specified in the inclusions'),
(104, 'Mirissa Day Tour', 'Witness whales and picturesque beaches. You will get a picnic breakfast where you will be venturing out to Indian Ocean off Mirissa in search of Blue whales. Boat will return to the land at around noon and you can spend some relaxing time in Mirissa beach. This small sandy tropical beach boasts some of Sri Lanka’s best and most stunning sunsets and sunrises.', '[{\"topic\":\"Tour Description\",\"points\":[\"Embark on an unforgettable adventure witnessing whales and exploring Sri Lanka’s pristine beaches. Begin your morning with a picnic breakfast before setting out into the Indian Ocean off Mirissa, where you may spot majestic blue whales, the largest animals on earth, along with playful dolphins. Return to shore around noon and spend a leisurely afternoon at Mirissa Beach, a serene sandy paradise perfect for swimming, sunbathing, or simply relaxing. This tropical haven is famous for its breathtaking sunrises and sunsets, creating picture-perfect moments and an idyllic backdrop to experience the natural beauty and tranquility of Sri Lanka’s southern coast.\"]}]', 100.00, 'Day Tour', 'images/packages/QqugnqvBmhvPMMfwqhTUG8jY3SbUA6xX2PXMaQg3.jpg', '2025-09-30 01:12:43', '2025-09-30 01:40:08', '[\"Mirissa\"]', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d31746.499045815497!2d80.44345464157104!3d5.951624902830945!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3ae13fce3177dc59%3A0xa2d8a78b36dc9c90!2sMirissa!5e0!3m2!1sen!2slk!4v1759216182721!5m2!1sen!2slk', 'Airport pick-up and drop-off,Private spacious vehicle with air-conditioning and comfortable seating,Accommodation at the mentioned hotels or similar star-class hotels (subject to availability at the time of booking),Services of an experienced English-speaking chauffeur/guide,Accommodation for the driver/guide,Expressway tolls,Parking fees', 'International or domestic air travel tickets & travel insurance,Visa fees,Entrance tickets to attractions and activities mentioned under excursions/activities,Personal expenses such as tips -shopping -beverages- etc,Any other services not specified in the inclusions'),
(105, 'Yala Day tour', 'Discover Yala National Park, the second-largest wildlife park in Sri Lanka on a Private Jeep Safari Tour. Experience unspoiled natural beauty and amazing wildlife. This day tour will make you experience Southern beach for relaxing anywhere you like. You can have a half day safaru or full day safari depending on your choice and keep the extra time for beach fun.', '[{\"topic\":\"Tour Description\",\"points\":[\"Discover the untamed beauty of Yala National Park, Sri Lanka’s second-largest wildlife sanctuary, on a private jeep safari. Immerse yourself in its unspoiled landscapes, from lush forests to open plains, and encounter an incredible variety of wildlife, including elephants, leopards, wild buffalo, peacocks, and countless bird species. This flexible day tour allows you to choose a half-day or full-day safari, depending on your preference. After an exciting wildlife adventure, enjoy some time to unwind along the southern coastline, where pristine beaches provide the perfect setting for relaxation, swimming, or sunbathing. With its combination of thrilling wildlife experiences and serene beach escapes, this tour offers a unique opportunity to connect with Sri Lanka’s natural wonders, making it a memorable day of adventure and leisure.\"]}]', 100.00, 'Day Tour', 'images/packages/lzemK5HQlqIgxjVG1xJjQDPefyJkyZcHWy111dbG.jpg', '2025-09-30 01:16:01', '2025-09-30 01:40:47', '[\"yala\"]', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d1981.4315800668244!2d80.06904608833496!3d6.663874962423571!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3ae24a96b51390fb%3A0x8a5dd4c63563bb60!2sYala!5e0!3m2!1sen!2slk!4v1759216220296!5m2!1sen!2slk', 'Airport pick-up and drop-off,Private spacious vehicle with air-conditioning and comfortable seating,Accommodation at the mentioned hotels or similar star-class hotels (subject to availability at the time of booking),Services of an experienced English-speaking chauffeur/guide,Accommodation for the driver/guide,Expressway tolls,Parking fees', 'International or domestic air travel tickets & travel insurance,Visa fees,Entrance tickets to attractions and activities mentioned under excursions/activities,Personal expenses such as tips -shopping -beverages- etc,Any other services not specified in the inclusions'),
(106, 'Galle & Bentota Day tour', 'This includes Galle Fort Visit, water sports experience at Sri Lankas water Sports hub – Bentota and in addition you can have a boat safari in Madu river. Visit a turtle fam also possible during the day tour.  In addition if you like, you can visit Moonsstone mines at Meetiyagoda skiopping one or few activities mentioned above as per your desire.', '[{\"topic\":\"Tour Description\",\"points\":[\"Enjoy a full-day tour of Sri Lanka’s southern highlights, combining history, adventure, and nature. Begin with a visit to the historic Galle Fort, a UNESCO World Heritage Site, exploring its cobbled streets, colonial architecture, and charming shops. For adventure seekers, indulge in water sports at Bentota, the island’s premier hub for jet skiing, snorkeling, and banana boating. Experience the serene beauty of the Madu River on a scenic boat safari, gliding through mangroves and spotting exotic birds and wildlife. Visit a turtle hatchery to observe endangered species like hawksbill turtles and learn about local conservation efforts. For those interested in gemstones, a stop at the Moonstone mines in Meetiyagoda can be included. This flexible tour allows you to choose and combine activities according to your preferences, whether it’s history, wildlife, adventure, or relaxation, making it a memorable and personalized day of exploration along Sri Lanka’s stunning southern coast.\"]}]', 100.00, 'Day Tour', 'images/packages/puoeHFqBKvdqbECXiFlR19N6EsDTaVYsOkmn5bsR.jpg', '2025-09-30 01:18:27', '2025-09-30 01:41:52', '[\"Galle\",\"Bentota\"]', 'https://www.google.com/maps/embed?pb=!1m28!1m12!1m3!1d507667.92913972295!2d79.80183513683487!3d6.243202129486624!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!4m13!3e6!4m5!1s0x3ae22e900168ca21%3A0x96c438f00a68c060!2sBentota!3m2!1d6.4187604!2d80.002455!4m5!1s0x3ae173bb6932fce3%3A0x4a35b903f9c64c03!2sGalle!3m2!1d6.032894799999999!2d80.2167912!5e0!3m2!1sen!2slk!4v1759216286292!5m2!1sen!2slk', 'Airport pick-up and drop-off,Private spacious vehicle with air-conditioning and comfortable seating,Accommodation at the mentioned hotels or similar star-class hotels (subject to availability at the time of booking),Services of an experienced English-speaking chauffeur/guide,Accommodation for the driver/guide,Expressway tolls,Parking fees', 'International or domestic air travel tickets & travel insurance,Visa fees,Entrance tickets to attractions and activities mentioned under excursions/activities,Personal expenses such as tips -shopping -beverages- etc,Any other services not specified in the inclusions'),
(107, 'Udwalawe Day tour', 'Experience Elephants in their natural habitat in Udawalawe National Park, Witness the scenic reservoir.  Visit feeding of Baby Elephants at Elephant Transit Home.', '[{\"topic\":\"Tour Details\",\"points\":[\"Experience the majestic elephants of Sri Lanka in their natural habitat at Udawalawe National Park. Embark on a thrilling safari across its open plains, spotting elephants, water buffalo, and a variety of bird species against the backdrop of the scenic Udawalawe Reservoir. Enhance your visit with a trip to the Elephant Transit Home, where you can witness the heartwarming feeding of baby elephants and learn about conservation efforts that help these young calves return safely to the wild. This tour offers a perfect blend of wildlife adventure, nature, and up-close encounters with one of Sri Lanka’s most iconic animals.\"]}]', 100.00, 'Day Tour', 'images/packages/wiG3Bhuj7CjV4OVozh1XcUzplydi7tEoHO99db6n.jpg', '2025-09-30 01:21:37', '2025-09-30 01:42:39', '[\"Udwalawe\"]', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d31718.1389405956!2d80.79770539175169!3d6.423928384882795!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3ae40750763484ed%3A0x302cc7e3f95389b5!2sUdawalawa!5e0!3m2!1sen!2slk!4v1759216334328!5m2!1sen!2slk', 'Airport pick-up and drop-off,Private spacious vehicle with air-conditioning and comfortable seating,Accommodation at the mentioned hotels or similar star-class hotels (subject to availability at the time of booking),Services of an experienced English-speaking chauffeur/guide,Accommodation for the driver/guide,Expressway tolls,Parking fees', 'International or domestic air travel tickets & travel insurance,Visa fees,Entrance tickets to attractions and activities mentioned under excursions/activities,Personal expenses such as tips -shopping -beverages- etc,Any other services not specified in the inclusions'),
(108, 'Ella Day tour', 'During Ella Day tour you can experince a scenic train tour from Nanuoya to Ella. Depending on time and your desire you can experience visiting the 9 Arch Bridge, Little Adamspeak and Rawana waterfall.', '[{\"topic\":\"Tour Description\",\"points\":[\"Experience the breathtaking landscapes of Sri Lanka’s hill country on a day tour in Ella. Begin with a scenic train journey from Nanu Oya to Ella, renowned as one of the most beautiful train rides in the world, passing through rolling tea plantations, misty mountains, and cascading waterfalls. Depending on your schedule and interests, you can explore the iconic Nine Arch Bridge, a remarkable feat of colonial-era engineering surrounded by lush greenery. Visit Little Adam’s Peak for panoramic hilltop views and enjoy the natural beauty of Rawana Falls, a stunning cascade tucked amidst tropical forests. This tour combines scenic travel, nature, and light adventure, offering a memorable experience in Sri Lanka’s picturesque hill country.\"]}]', 100.00, 'Day Tour', 'images/packages/WlWJOWmJ0qQ3ztB1090MpTKR5HRorGR7VRyR9Oyo.jpg', '2025-09-30 01:23:46', '2025-09-30 01:43:15', '[]', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d15844.842981835527!2d81.03704728173139!3d6.865330194125637!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3ae465955bc09a25%3A0xbdfadcdadec487fb!2sElla!5e0!3m2!1sen!2slk!4v1759216372875!5m2!1sen!2slk', 'Airport pick-up and drop-off,Private spacious vehicle with air-conditioning and comfortable seating,Accommodation at the mentioned hotels or similar star-class hotels (subject to availability at the time of booking),Services of an experienced English-speaking chauffeur/guide,Accommodation for the driver/guide,Expressway tolls,Parking fees', 'International or domestic air travel tickets & travel insurance,Visa fees,Entrance tickets to attractions and activities mentioned under excursions/activities,Personal expenses such as tips -shopping -beverages- etc,Any other services not specified in the inclusions'),
(109, 'Sigiriya Day tour', 'Visit the wonderful creation on rock – Sigiriya – a world heritage site. Get a Village tour, have a village lunch, experience a ride on an Elephant. If you are fit and have time, you can visit Dambulla Cave Temple.', '[{\"topic\":\"Tour Details\",\"points\":[\"Discover the ancient marvel of Sigiriya, a UNESCO World Heritage Site, renowned as the “Fortress in the Sky.” Explore the surrounding countryside with a village tour, where you can interact with locals and enjoy an authentic village-style lunch. Enhance your experience with a ride on an elephant, immersing yourself in the traditional ways of life and Sri Lanka’s rich cultural heritage. If time and energy allow, visit the Dambulla Cave Temple, famous for its intricate Buddhist murals and over 130 statues of Buddha, gods, and kings. This tour perfectly combines history, culture, and wildlife encounters, offering a unique glimpse into Sri Lanka’s fascinating past and vibrant village life.\"]}]', 100.00, 'Day Tour', 'images/packages/39wvHy195lKsA6LcbPiK80rXdWq1ckOoFPIlHYxg.jpg', '2025-09-30 01:25:33', '2025-09-30 01:43:46', '[]', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d31611.418182773574!2d80.72363569249848!3d7.954720195562514!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3afca0dfa73179d1%3A0x1e04c1150cff0edf!2sSigiriya!5e0!3m2!1sen!2slk!4v1759216406253!5m2!1sen!2slk', 'Airport pick-up and drop-off,Private spacious vehicle with air-conditioning and comfortable seating,Accommodation at the mentioned hotels or similar star-class hotels (subject to availability at the time of booking),Services of an experienced English-speaking chauffeur/guide,Accommodation for the driver/guide,Expressway tolls,Parking fees', 'International or domestic air travel tickets & travel insurance,Visa fees,Entrance tickets to attractions and activities mentioned under excursions/activities,Personal expenses such as tips -shopping -beverages- etc,Any other services not specified in the inclusions');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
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
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 20, 'app-token', '4c68a2b511237467c89d9b7d4d25c968e66925ce945acdc8ab60a66c30cedf47', '[\"*\"]', NULL, '2024-01-02 23:50:38', '2024-01-02 23:50:38');

-- --------------------------------------------------------

--
-- Table structure for table `royalwingsbookings`
--

CREATE TABLE `royalwingsbookings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `gender` varchar(255) NOT NULL,
  `dob` date NOT NULL,
  `destination` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `address1` varchar(255) NOT NULL,
  `address2` varchar(255) DEFAULT NULL,
  `packages` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `royalwingsbookings`
--

INSERT INTO `royalwingsbookings` (`id`, `title`, `first_name`, `last_name`, `email`, `phone`, `gender`, `dob`, `destination`, `city`, `address1`, `address2`, `packages`, `created_at`, `updated_at`) VALUES
(14, 'Mr.', 'Stefan', 'Fernando', 'stefan@gmail.com', '07622374888', 'Male', '2025-07-09', 'Galle', 'Negombo', 'Negombo', NULL, 'KITULGALA CITY TOUR ITINERARY', '2025-06-30 22:52:00', '2025-06-30 23:31:34'),
(15, 'Mr.', 'last', 'last', 'last@gmail.com', '012345678', 'Male', '2025-07-09', 'last', 'last', 'last', 'last', 'Explore the Wonders of Sri Lanka 6  Days  Adventure Tour Package', '2025-06-30 23:46:11', '2025-06-30 23:46:11'),
(16, 'Mr.', 'jude', 'stephan', 'jude@gmail.com', '0774597733', 'Male', '2025-07-02', 'Negombo', 'Negombo', 'Negombo', 'Negombo', 'KANDY CITY TOUR ITINERARY', '2025-07-02 11:11:23', '2025-07-02 11:11:23'),
(17, 'Mr.', 'jude', 'stephan', 'stephan@gmail.com', '07622378888', 'Male', '2025-07-02', 'Negombo', 'Negombo', 'Negombo', 'Negombo', 'KANDY CITY TOUR ITINERARY', '2025-07-02 11:14:43', '2025-07-02 11:14:43'),
(18, 'Mr.', 'Stephan', 'Jude', 'Stephan@gmailcom', '0876777777', 'Male', '2025-07-03', 'Negombo', 'Negombo', 'Negombo', 'Negombo', 'KANDY CITY TOUR ITINERARY', '2025-07-02 11:17:26', '2025-07-02 11:17:26'),
(19, 'Mr.', 'Jude', 'Stephan', 'Jude@gmail.com', '0872378787', 'Male', '2025-07-03', 'Negombo', 'Negombo', 'Negombo', 'Negombo', 'KANDY CITY TOUR ITINERARY', '2025-07-02 11:19:21', '2025-07-02 11:19:21'),
(20, 'Mr.', 'dd', 'dd', 'dd@gmail.com', '123456789', 'Male', '2025-09-17', 'negombo', 'sri lanka', 'dd', 'dd', 'Sri Lanka Delights', '2025-09-29 02:24:12', '2025-09-29 02:24:12');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `telephone` varchar(15) DEFAULT NULL,
  `age` varchar(2) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 for active',
  `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '1 for deleted',
  `type` varchar(100) DEFAULT NULL COMMENT 'Admin, Super Admin, Parent or Student',
  `country_code` varchar(20) DEFAULT '94',
  `enrolment_number` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `address`, `telephone`, `age`, `gender`, `dob`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `image_path`, `active`, `deleted`, `type`, `country_code`, `enrolment_number`) VALUES
(20, 'admin', NULL, NULL, NULL, NULL, NULL, 'admin@gmail.com', NULL, '$2y$10$/CK.4gSwm5Ba.cn4B8tyu.4fzjelQwaGkhQWxWyqOrN4/tDRgxxGe', NULL, '2023-04-03 02:10:52', '2023-04-03 02:10:52', NULL, 1, 0, 'Super Admin', '0', NULL),
(86, 'Jhone Smith', NULL, NULL, NULL, NULL, NULL, 'smithj@gmail.com', NULL, '$2y$10$WtlvAVSYS/Pa463KfVdrVOESQZDbxWYgcb/7C2Lzr3CF57wLP/arm', NULL, '2024-03-19 23:38:35', '2024-03-19 23:39:39', NULL, 1, 1, 'Admin', '94', NULL),
(87, 'admin x', NULL, NULL, NULL, NULL, NULL, 'adminx@gmail.com', NULL, '$2y$10$UO0BZYLneo3l1MZjU72dDOGx1Dfbr5kvNYo3hmcppC40ghroqtybS', NULL, '2024-06-14 04:30:54', '2025-05-07 23:24:54', NULL, 1, 0, 'Admin', '94', NULL),
(88, 'stefan', NULL, NULL, NULL, NULL, NULL, 'stefan.jehan32@gmail.com', NULL, '$2y$10$7UfiDIrRrlAmZKiGifCsW.NK6Z4wsw0WZ/9ZaC2eMR20p14nr6Zdi', NULL, '2025-04-23 01:13:20', '2025-05-07 23:23:10', '1745648657_680c7c11b17cb.jpeg', 1, 1, 'Super Admin', '94', NULL),
(89, 'jehan', NULL, NULL, NULL, NULL, NULL, 'st@gmail.com', NULL, '$2y$10$Etj59yTDvNiVtjkB11FZxu88Owjv5zaiha3LY3pNwAlkPvEac6/lK', NULL, '2025-05-05 23:55:03', '2025-05-05 23:55:38', '1746509103_68199d2f994cf.png', 1, 1, 'Super Admin', '94', NULL),
(90, 'Stefan', NULL, NULL, NULL, NULL, NULL, 'eee@gmail.com', NULL, '$2y$10$bz5HVZCr4y2IrSZO1YoUWOiRZz2amNh0UAC/BoG/w9hOuF7Dgzt0u', NULL, '2025-05-05 23:57:10', '2025-05-07 23:24:00', '1746509230_68199dae8245c.jpeg', 1, 1, 'Super Admin', '94', NULL),
(91, 'Stefan', NULL, NULL, NULL, NULL, NULL, 'eeeeeeeee@gmail.com', NULL, '$2y$10$COJojWLJSC7dSqn6F0wtsOYRvfqZG7ZcDS9xSIsZcdl6TLkyPGu7S', NULL, '2025-05-06 00:01:23', '2025-05-06 00:25:04', '1746509483_68199eab338dd.jpeg', 1, 1, 'Super Admin', '94', NULL),
(92, 'Stefan', NULL, NULL, NULL, NULL, NULL, 'eeeeeeeeeee@gmail.com', NULL, '$2y$10$v2j7uJ/F.ArY62xx9SYbTuAXG05Esb0t.CsCQtKhmWKIXLWv7HOJO', NULL, '2025-05-06 00:03:19', '2025-05-06 00:25:01', '1746509599_68199f1f1adcb.jpeg', 1, 1, 'Super Admin', '94', NULL),
(93, 'Stefan', NULL, NULL, NULL, NULL, NULL, 'eeeeeeedddeeee@gmail.com', NULL, '$2y$10$35l6ZW.AWCRxtbvvyVzeV.wkjWVjL3jlkzhehxQTVsBZwoVImbQxq', NULL, '2025-05-06 00:06:54', '2025-05-06 00:24:54', '1746509814_68199ff680176.jpeg', 1, 1, 'Super Admin', '94', NULL),
(94, 'Stefan', NULL, NULL, NULL, NULL, NULL, 'eeeeeehedddeeee@gmail.com', NULL, '$2y$10$XKPwBNY7ydZFtcjKYbJLHe/qlxcunZTtTKuqB61FGba47XY8kYY4C', NULL, '2025-05-06 00:20:03', '2025-05-06 00:24:49', '1746510603_6819a30bc218a.jpeg', 1, 1, 'Super Admin', '94', NULL),
(95, 'jehan', NULL, NULL, NULL, NULL, NULL, 'stefan.jehan37@gmail.com', NULL, '$2y$10$09kzitZVpDGCIo1gg67AW.1/F7zxjlV9p54/nFOHsPXSNZHGUd8vS', NULL, '2025-05-06 00:28:48', '2025-05-06 00:28:48', '1746511127_6819a517e86fb.jpeg', 1, 0, 'Super Admin', '94', NULL),
(96, 'jehan', NULL, NULL, NULL, NULL, NULL, 'stefan.jehan377@gmail.com', NULL, '$2y$10$LybIk3RGwanHsh/C.DcyDeA2Vs2OY14g4misvF3Ef5kcLV/.eeg3i', NULL, '2025-05-06 00:33:56', '2025-05-07 23:23:00', '1746511435_6819a64bcde95.jpeg', 1, 1, 'Super Admin', '94', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer_messages`
--
ALTER TABLE `customer_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `organisation_details`
--
ALTER TABLE `organisation_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_organisation_details_users1_idx` (`users_id`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `royalwingsbookings`
--
ALTER TABLE `royalwingsbookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `uniqe` (`enrolment_number`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=267;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `customer_messages`
--
ALTER TABLE `customer_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `organisation_details`
--
ALTER TABLE `organisation_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=110;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `royalwingsbookings`
--
ALTER TABLE `royalwingsbookings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=97;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `organisation_details`
--
ALTER TABLE `organisation_details`
  ADD CONSTRAINT `fk_organisation_details_users1` FOREIGN KEY (`users_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
