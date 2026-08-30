-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 30, 2026 at 11:03 AM
-- Server version: 8.0.41
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `club_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `aid` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`aid`, `name`, `password`) VALUES
(1, 'admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `chat_messages`
--

CREATE TABLE `chat_messages` (
  `id` int NOT NULL,
  `club` varchar(100) DEFAULT NULL,
  `sender` varchar(100) DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `chat_messages`
--

INSERT INTO `chat_messages` (`id`, `club`, `sender`, `message`, `created_at`) VALUES
(1, 'Admin General', 'admin', 'hiiiiii', '2025-05-18 16:46:12'),
(2, 'General', 'sony', 'hiiiiii', '2025-05-18 16:46:50'),
(3, 'Admin General', 'sony', 'hello', '2025-05-18 16:47:02'),
(4, 'Admin General', 'LEELA', 'HIIIII', '2025-05-18 16:49:33'),
(5, 'Dance Club', 'SAI', 'NAMASTHE', '2025-05-18 16:51:50'),
(6, 'Admin General', 'sai', 'hlooo', '2025-05-18 17:35:14'),
(7, 'General', 'me', 'hlo', '2025-05-18 17:39:45'),
(8, 'Admin General', 'me', 'hehe', '2025-05-18 17:40:02'),
(9, 'Admin General', 'pranitha', 'hi', '2025-05-28 13:43:16'),
(10, 'Admin General', 'vennala ', 'y busy', '2025-05-30 15:28:53'),
(11, 'General', 'venkat', 'hi', '2025-06-11 06:28:13'),
(12, 'General', 'venkat', 'hi', '2025-06-11 06:28:44'),
(13, 'General', 'm', 'h', '2025-06-11 06:29:32'),
(14, 'Admin General', 'pranitha', 'hlo', '2025-06-11 06:58:29'),
(15, 'Admin General', 'admin', 'HLO', '2025-06-11 06:58:39'),
(16, 'General', 'poojitha', 'ela unnv', '2025-06-11 07:05:01'),
(17, 'Admin General', 'varun', 'helloooo', '2025-06-27 05:13:29');

-- --------------------------------------------------------

--
-- Table structure for table `clubs`
--

CREATE TABLE `clubs` (
  `id` int NOT NULL,
  `club_name` varchar(100) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `clubs`
--

INSERT INTO `clubs` (`id`, `club_name`, `description`, `created_at`) VALUES
(1, 'Dance Club', 'Performs dance events and workshops', '2025-06-09 09:09:00'),
(2, 'Music Club', 'Hosts musical events and performances', '2025-06-09 09:09:00'),
(3, 'Drama Club', 'Organizes theatre and drama performances', '2025-06-09 09:09:00');

-- --------------------------------------------------------

--
-- Table structure for table `club_chats`
--

CREATE TABLE `club_chats` (
  `id` int NOT NULL,
  `club` varchar(100) DEFAULT NULL,
  `sender` varchar(100) DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `club_chats`
--

INSERT INTO `club_chats` (`id`, `club`, `sender`, `message`, `created_at`) VALUES
(1, 'General', 'admin', 'hello', '2025-05-18 07:21:34'),
(2, 'General', 'sony', 'hii', '2025-05-18 15:07:01'),
(3, 'Dance Club', 'sony', 'hii', '2025-05-18 15:24:17'),
(4, 'General', 'RAM', 'HIIIII', '2025-05-18 15:32:17'),
(5, 'Dance Club', 'LEELA', 'HLO', '2025-05-18 15:35:01');

-- --------------------------------------------------------

--
-- Table structure for table `coach`
--

CREATE TABLE `coach` (
  `cid` int NOT NULL,
  `wid` int DEFAULT NULL,
  `cname` varchar(50) DEFAULT NULL,
  `usnc` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `dance_style` varchar(50) DEFAULT NULL,
  `psw` varchar(255) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `cselect` varchar(20) DEFAULT NULL,
  `club_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `coach`
--

INSERT INTO `coach` (`cid`, `wid`, `cname`, `usnc`, `email`, `dance_style`, `psw`, `gender`, `cselect`, `club_id`) VALUES
(1, NULL, 'member1', '1CM20MC001', 'member1@example.com', 'Hip-Hop', '$2y$10$2XZ0U1cKdyGrM0OeVmZ4A.iDhO2RmkBaP5e0E9xtHtVEEnr7AQ2b2', 'Male', 'approved', 1),
(3, NULL, 'clubuser3', 'C001', 'club1@example.com', 'Dance', '$2y$10$5/1hv9V4q8Fg1qa09mc3qeJ9cPTP.OmM9tp.P2OeZzNH.92Zf5Iha', 'Female', 'approved', 2),
(4, NULL, 'sony', '1', 'sony@gmail.com', 'sports', '$2y$10$NY.hoDnMKAlqy1zTZ8MMrO5BSgtD4Gl8UHs1jkMt0wVZE1R3U5O8u', NULL, 'rejected', 3),
(5, NULL, 'sony', '1', 'sony@gmail.com', 'sports', '$2y$10$QA60HonYzUxouUCA7IoF6uS5Z0iOiuW4tT/P6t3l19jqUd0zouhra', NULL, 'rejected', 3),
(6, NULL, 'sony', '1', 'sony@gmail.com', 'sports', 'PRANEETH@18', NULL, 'approved', 3),
(7, NULL, 'clubuser5', 'C001', 'club1@example.com', 'Dance', 'club123', 'Female', 'approved', 1),
(11, NULL, 'leela', '88', 'student3@example.com', 'sports', 'PRANEETH@18', NULL, 'approved', 2),
(13, NULL, 'srija', '11', 's@gmail.com', 'Dance', 'PRANEETH@18', NULL, 'approved', 1),
(15, NULL, 'sheelam', '5b5', 'sheelamsaileela2405@gmail.com', 'Dance', 'PRANEETH@18', NULL, 'approved', NULL),
(19, NULL, 'mentor_dance', NULL, NULL, NULL, 'admin444', NULL, 'approved', 1),
(20, NULL, 'mentor_music', NULL, NULL, NULL, 'admin555', NULL, 'approved', 2),
(28, NULL, 'sheelam saileela', NULL, 'sheelamsaileela243@gmail.com', 'sing', 'saileela', NULL, 'approved', 1),
(29, NULL, 'leela', NULL, 's@gmail.com', 'e', '111', NULL, 'approved', 1),
(30, NULL, 'ch .pranitha', NULL, 'p@gmail.com', 'sports', 'pranitha', NULL, 'approved', 2),
(31, NULL, 'R.Srija', NULL, 'srija@gmail.com', 'sing', 'srija', NULL, 'approved', 1),
(32, NULL, 'sheelam', NULL, 's@gmail.com', 'talented', 'saileela', NULL, 'pending', 2),
(33, NULL, 'Praneeth kumar', NULL, 'praneethkumar207576@gmail.com', 'hero kosam', '9618040518', NULL, 'approved', 1),
(34, NULL, 'Praneeth kumar', NULL, 'praneethkumar207576@gmail.com', 'hero kosam', '9618040518', NULL, 'pending', 1);

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` int NOT NULL,
  `usn` varchar(50) DEFAULT NULL,
  `club` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `usn`, `club`) VALUES
(1, 'student5', 'Dance Club'),
(2, 'student5', 'Music Club'),
(4, 'student5', 'Drama Club');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int NOT NULL,
  `user` varchar(100) DEFAULT NULL,
  `message` text,
  `role` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `seen` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user`, `message`, `role`, `created_at`, `seen`) VALUES
(3, 'student1', 'You are enrolled in the Dance Fiesta.', NULL, '2025-05-17 11:54:50', 0),
(4, NULL, NULL, NULL, '2025-05-18 06:50:07', 0),
(5, NULL, NULL, NULL, '2025-05-18 06:50:17', 0),
(6, NULL, NULL, NULL, '2025-05-18 06:50:38', 0),
(7, NULL, NULL, NULL, '2025-05-18 06:54:01', 0),
(8, NULL, NULL, NULL, '2025-05-18 06:54:03', 0),
(9, '', 'hii', 'all', '2025-05-18 07:10:05', 1),
(13, '', 'HELOOOO', 'all', '2025-05-18 15:30:47', 1),
(16, '', 'hiiiiiiiii', 'all', '2025-05-19 15:13:24', 0),
(17, '', 'uguyfuhbkj\r\n\r\n\r\n', 'all', '2025-05-28 13:26:24', 0),
(18, NULL, 'clubuser5 submitted a new event for approval: project expo.', 'admin', '2025-05-28 13:41:37', 1),
(19, '', 'hello ....', 'all', '2025-05-29 08:50:30', 0),
(20, '', 'venneal ...hiii', 'all', '2025-05-30 15:27:16', 0),
(21, NULL, 'admin submitted a new event for approval: learn.', 'admin', '2025-06-09 16:24:21', 1),
(22, NULL, 'clubuser5 submitted a new event for approval: lalla.', 'admin', '2025-06-10 10:13:39', 1),
(23, NULL, 'clubuser5 submitted a new event for approval: hip hop.', 'admin', '2025-06-10 17:54:15', 1),
(24, NULL, 'clubuser5 submitted a new event for approval: a.', 'admin', '2025-06-10 18:06:24', 1),
(25, NULL, 'clubuser5 submitted a new event for approval: test.', 'admin', '2025-06-10 18:33:32', 1),
(26, NULL, 'clubuser5 submitted a new event for approval: learn.', 'admin', '2025-06-10 18:57:00', 1),
(27, NULL, 'unknown submitted a new event for approval: hip hop.', 'admin', '2025-06-10 19:51:02', 1),
(28, NULL, 'clubuser5 submitted a new event for approval: ai.', 'admin', '2025-06-10 20:23:15', 1),
(29, NULL, 'clubuser5 submitted a new event for approval: explore.', 'admin', '2025-06-11 05:32:07', 1),
(30, NULL, 'clubuser5 submitted a new event for approval: c orientation.', 'admin', '2025-06-11 06:17:49', 1),
(32, NULL, 'clubuser5 submitted a new event for approval: salsa dance.', 'admin', '2025-06-11 07:00:52', 1),
(33, '', 'htomorow dance event', 'all', '2025-06-11 07:06:32', 0),
(34, NULL, 'sheelam submitted a new event for approval: AAA.', 'admin', '2025-06-11 08:44:15', 1),
(35, NULL, 'sheelam submitted a new event for approval: AAA.', 'admin', '2025-06-11 08:44:24', 1),
(36, NULL, 'sheelam submitted a new event for approval: BBBB.', 'admin', '2025-06-11 08:45:16', 1),
(37, NULL, 'sheelam submitted a new event for approval: blast.', 'admin', '2025-06-11 09:25:09', 1),
(38, NULL, 'sheelam submitted a new event for approval: QQQ.', 'admin', '2025-06-11 09:40:03', 1),
(39, NULL, 'clubuser5 submitted a new event for approval: nnnn.', 'admin', '2025-06-11 15:47:48', 1),
(40, NULL, 'clubuser5 submitted a new event for approval: nnnn.', 'admin', '2025-06-11 15:48:45', 1),
(41, NULL, 'clubuser5 submitted a new event for approval: mini.', 'admin', '2025-06-11 16:59:54', 1),
(42, NULL, 'clubuser5 submitted a new event for approval: mini.', 'admin', '2025-06-11 16:59:59', 1),
(43, NULL, 'clubuser5 submitted a new event for approval: MAJOR.', 'admin', '2025-06-11 17:00:28', 1),
(44, NULL, 'clubuser5 submitted a new event for approval: hello.', 'admin', '2025-06-11 17:00:44', 1),
(45, NULL, 'clubuser5 submitted a new event for approval: hello.', 'admin', '2025-06-11 17:02:29', 1),
(46, NULL, 'clubuser5 submitted a new event for approval: MAJOR PRO.', 'admin', '2025-06-11 17:03:30', 1),
(47, NULL, 'clubuser5 submitted a new event for approval: MAJOR PRO.', 'admin', '2025-06-11 17:03:35', 1),
(48, NULL, 'clubuser5 submitted a new event for approval: fair.', 'admin', '2025-06-12 05:50:27', 1),
(49, NULL, 'clubuser5 submitted a new event for approval: fair33.', 'admin', '2025-06-12 05:52:51', 1),
(50, NULL, 'clubuser5 submitted a new event for approval: learn.', 'admin', '2025-06-12 05:54:12', 1),
(51, NULL, 'ch .pranitha submitted a new event for approval: hello.', 'admin', '2025-06-12 05:59:16', 1),
(52, NULL, 'clubuser5 submitted a new event for approval: learnjjj.', 'admin', '2025-06-12 06:45:41', 1),
(53, NULL, 'clubuser5 submitted a new event for approval: learnjjj.', 'admin', '2025-06-12 06:51:49', 1),
(54, NULL, 'clubuser5 submitted a new event for approval: hello.', 'admin', '2025-06-12 09:01:06', 1),
(55, NULL, 'clubuser5 submitted a new event for approval: hello.', 'admin', '2025-06-12 09:56:32', 1),
(56, NULL, 'clubuser5 submitted a new event for approval: namesthe.', 'admin', '2025-06-12 09:59:16', 1),
(57, NULL, 'clubuser5 submitted a new event for approval: namesthe.', 'admin', '2025-06-12 10:05:48', 1),
(58, NULL, 'clubuser5 submitted a new event for approval: namesthe.', 'admin', '2025-06-12 10:19:59', 1),
(59, NULL, 'clubuser5 submitted a new event for approval: namesthe.', 'admin', '2025-06-12 10:20:12', 1),
(60, NULL, 'clubuser5 submitted a new event for approval: gang.', 'admin', '2025-06-12 10:27:22', 1),
(61, NULL, 'clubuser5 submitted a new event for approval: bjb.', 'admin', '2025-06-12 10:30:01', 1),
(62, NULL, 'ch .pranitha submitted a new event for approval: hello.', 'admin', '2025-06-12 14:39:02', 1),
(63, NULL, 'ch .pranitha submitted a new event for approval: hello.', 'admin', '2025-06-12 15:06:10', 1),
(64, NULL, 'ch .pranitha submitted a new event for approval: hello.', 'admin', '2025-06-12 15:06:20', 1),
(65, NULL, 'clubuser5 submitted a new event for approval: hello.', 'admin', '2025-06-12 15:08:39', 1),
(66, NULL, 'clubuser5 submitted a new event for approval: hello.', 'admin', '2025-06-12 15:17:11', 1),
(67, NULL, 'clubuser5 submitted a new event for approval: hello.', 'admin', '2025-06-12 15:17:23', 1),
(68, NULL, 'clubuser5 submitted a new event for approval: hello.', 'admin', '2025-06-12 15:18:00', 1),
(69, NULL, 'clubuser5 submitted a new event for approval: hello.', 'admin', '2025-06-12 15:18:14', 1),
(70, NULL, 'clubuser5 submitted a new event for approval: r.', 'admin', '2025-06-12 15:36:04', 1),
(71, NULL, 'clubuser5 submitted a new event for approval: r.', 'admin', '2025-06-12 15:36:23', 1),
(72, NULL, 'clubuser5 submitted a new event for approval: r.', 'admin', '2025-06-12 15:37:57', 1),
(73, NULL, 'clubuser5 submitted a new event for approval: hello.', 'admin', '2025-06-12 15:42:52', 1),
(74, NULL, 'clubuser5 submitted a new event for approval: expo.', 'admin', '2025-06-13 06:10:24', 1),
(75, NULL, 'clubuser5 submitted a new event for approval: expo.', 'admin', '2025-06-13 06:12:25', 1),
(76, NULL, 'clubuser5 submitted a new event for approval: expo.', 'admin', '2025-06-13 06:15:35', 1),
(77, NULL, 'clubuser5 submitted a new event for approval: aiml expo.', 'admin', '2025-06-13 06:35:55', 1),
(78, NULL, 'clubuser5 submitted a new event for approval: aiml expo.', 'admin', '2025-06-13 06:39:48', 1),
(79, NULL, 'Praneeth kumar submitted a new event for approval: dance baby dance.', 'admin', '2025-06-13 09:21:31', 1),
(80, NULL, 'clubuser5 submitted a new event for approval: yoga.', 'admin', '2025-06-27 04:46:30', 1),
(81, NULL, 'clubuser5 submitted a new event for approval: yoga.', 'admin', '2025-06-27 04:47:33', 1),
(82, NULL, 'clubuser5 submitted a new event for approval: learn.', 'admin', '2025-06-27 05:16:18', 0);

-- --------------------------------------------------------

--
-- Table structure for table `participants`
--

CREATE TABLE `participants` (
  `id` int NOT NULL,
  `email` varchar(255) NOT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int NOT NULL,
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`id`, `email`, `token`, `expires_at`) VALUES
(19, 'sheelamsaileela2405@gmail.com', '44087bce07c9f0630f300145fd4666e2', '2025-06-10 12:20:20'),
(23, 'S@GMAIL.COM', 'fa5b600e7473b4b03b3645b5efcbdf2c', '2025-06-12 19:16:05'),
(25, 'radamallasrija@gmail.com', 'aada5fd972cafa3d757a58dc8adc73e9', '2025-06-12 19:17:28'),
(26, 'sheelamsaileela@gmail.com', 'ab9da4dc2c40e1b5da97a9df1d55fded', '2025-06-27 07:37:43');

-- --------------------------------------------------------

--
-- Table structure for table `performer`
--

CREATE TABLE `performer` (
  `pid` int NOT NULL,
  `wid` int DEFAULT NULL,
  `pname` varchar(50) DEFAULT NULL,
  `usn` varchar(20) DEFAULT NULL,
  `sem` int DEFAULT NULL,
  `section` varchar(10) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `psw` varchar(255) DEFAULT NULL,
  `dance_style` varchar(50) DEFAULT NULL,
  `dtime` time DEFAULT NULL,
  `ddate` date DEFAULT NULL,
  `bookingdate` date DEFAULT NULL,
  `payment` varchar(10) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `club_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `performer`
--

INSERT INTO `performer` (`pid`, `wid`, `pname`, `usn`, `sem`, `section`, `email`, `psw`, `dance_style`, `dtime`, `ddate`, `bookingdate`, `payment`, `gender`, `club_id`) VALUES
(2, NULL, 'student2', '1AA21CS002', 5, 'A', 'student2@example.com', '$2y$10$2XZ0U1cKdyGrM0OeVmZ4A.iDhO2RmkBaP5e0E9xtHtVEEnr7AQ2b2', 'Hip-Hop', '15:00:00', '2024-06-12', '2024-06-02', 'Paid', 'Female', 2),
(3, NULL, 'sony', '3', NULL, NULL, 'student3@example.com', '$2y$10$GLDto15wgk21arMB4ffjceA5NYHPgScZQdiZbPDIFGtHz5GZel79K', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, NULL, 'student1', 'S001', NULL, NULL, 'student1@example.com', '$2y$10$e0MYzXyjpJS2Xn/8zbyPFeFkZbLh8FWTU7a5XLoTZoaiWlF5p/7G6', NULL, NULL, NULL, NULL, NULL, 'Male', 1),
(5, NULL, 'student3', 'S001', NULL, NULL, 'student1@example.com', '$2y$10$e0MYzXyjpJS2Xn/8zbyPFeFkZbLh8FWTU7a5XLoTZoaiWlF5p/7G6', NULL, NULL, NULL, NULL, NULL, 'Male', 3),
(6, NULL, 'student5', 'S001', NULL, NULL, 'student1@example.com', '12345', NULL, NULL, NULL, NULL, NULL, 'Male', 1),
(7, NULL, 'sony', '7', NULL, NULL, 'S@GMAIL.COM', '$2y$10$bBu2.Fdrv.ntbeNC88PPzeXJV2BTNHBRTV4gxcARAF3P7NN6cxay.', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, NULL, 'sony2', '8', NULL, NULL, 'ss@gmail.com', 'PRANEETH@18', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(10, NULL, 'pranita', 'chikkela', NULL, NULL, 'chikkelapranitha@gmail.com', 'PRANEETH@18', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, NULL, 'srija reddy', '5a9', NULL, NULL, 'sheelamsaileela2405@gmail.com', 'PRANEETH@18', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(17, NULL, 'naveen', 'naveen1122', NULL, NULL, 'karma124000@gmail.com', 'PRANEETH@18', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(18, NULL, 'saileela', 'leela', NULL, NULL, 'sheelamsaileela@gmail.com', 'leela12', NULL, NULL, NULL, NULL, NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `resources`
--

CREATE TABLE `resources` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `status` varchar(20) DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `resources`
--

INSERT INTO `resources` (`id`, `name`, `status`) VALUES
(1, 'MV 107', 'Available'),
(2, 'MV 302', 'Available'),
(3, 'SV 101', 'Available'),
(4, 'SV 110', 'Available'),
(5, 'mv 202', 'Available'),
(6, 'stadium', 'Available'),
(7, 'class 110', 'Available');

-- --------------------------------------------------------

--
-- Table structure for table `workshop`
--

CREATE TABLE `workshop` (
  `wid` int NOT NULL,
  `wname` varchar(100) DEFAULT NULL,
  `wdate` date DEFAULT NULL,
  `venue` varchar(100) DEFAULT NULL,
  `wshow` varchar(100) DEFAULT NULL,
  `wdesc` text,
  `wtime` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `resource_status` varchar(50) DEFAULT 'Pending',
  `approved` tinyint(1) DEFAULT '0',
  `resources` text,
  `image_path` varchar(255) DEFAULT NULL,
  `video_path` varchar(255) DEFAULT NULL,
  `club_id` int DEFAULT NULL,
  `resource_id` int DEFAULT NULL,
  `duration` int DEFAULT '60'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `workshop`
--

INSERT INTO `workshop` (`wid`, `wname`, `wdate`, `venue`, `wshow`, `wdesc`, `wtime`, `end_time`, `resource_status`, `approved`, `resources`, `image_path`, `video_path`, `club_id`, `resource_id`, `duration`) VALUES
(1, 'Photography Workshop', '2024-10-15', 'Media Room', 'Photo Day', 'Basics of editing, lighting and photo story.', '11:00:00', NULL, 'Approved', 1, '', NULL, NULL, NULL, NULL, 60),
(2, 'Dance Fiesta', '2024-12-05', 'Auditorium', 'Dance Show', 'Classical and Hip-Hop battle between clubs.', '17:00:00', NULL, 'Rejected', 1, '', NULL, NULL, NULL, NULL, 60),
(9, 'screen', '2025-05-21', 'sem', 'welcome', 'enjoy', '20:38:00', NULL, 'Approved', 1, NULL, 'uploads/images/Screenshot (2).png', '', NULL, NULL, 60),
(12, 'fun', '2025-05-12', 'hall', NULL, 'excite', '00:17:00', NULL, 'Approved', 1, 'none', 'uploads/images/Screenshot (2).png', '', NULL, NULL, 60),
(13, 'jolly', '2025-05-21', 'hall', 'fun', 'happy', '02:04:00', NULL, 'Pending', 0, NULL, 'uploads/images/Screenshot (2).png', '', NULL, NULL, 60),
(14, 'DAY', '2025-05-13', 'SEMINAR', NULL, 'HII', '02:06:00', NULL, 'Pending', 1, 'NONE', 'uploads/images/Screenshot (2).png', '', NULL, NULL, 60),
(15, 'project expo', '2025-05-29', 'sv block', NULL, 'Show case your knowledge by real time project expoo ', '12:30:00', NULL, 'Approved', 1, 'Room number 415', 'uploads/images/Screenshot 2024-12-08 191258.png', '', NULL, NULL, 60),
(16, 'learn', '2025-06-05', 'mv', NULL, 'learn learn', '21:57:00', NULL, 'Approved', 1, 'a,b', '', '', NULL, NULL, 60),
(17, 'lalla', '2024-02-01', 'class', NULL, 'wfwdfdf', '03:45:00', NULL, 'Pending', 0, 'dwdwewef', '', '', NULL, NULL, 60),
(18, 'hip hop', '2025-06-19', 'mv', NULL, 'dance', '01:23:00', NULL, 'Approved', 0, 'speaker', '', '', 1, NULL, 60),
(19, 'a', '2025-06-18', 'd', NULL, 'a', '01:40:00', NULL, 'Pending', 1, 's', '', '', 1, NULL, 60),
(20, 'test', '2025-06-11', 'ss', NULL, 'ssss', '00:04:00', NULL, 'Approved', 1, 'sss', '', '', 1, NULL, 60),
(21, 'learn', '2025-06-25', 'sv', NULL, 'explore', '04:24:00', NULL, 'Pending', 1, 'speakers', '', '', NULL, NULL, 60),
(22, 'hip hop', '2025-06-19', 'mv', NULL, 'dance', '01:23:00', NULL, 'Approved', 1, 'speaker', '', '', NULL, NULL, 60),
(23, 'ai', '2025-06-04', 'mv', NULL, 'presentation', '04:52:00', NULL, 'Approved', 1, 'hall', '', '', 1, NULL, 60),
(24, 'explore', '2025-06-18', 'mv block', NULL, 'class', '12:01:00', NULL, 'Approved', 1, 'seminar', 'uploads/images/Screenshot 2024-12-08 191404.png', '', 1, NULL, 60),
(25, 'c orientation', '2025-06-16', 'mv 102', NULL, 'na', '09:30:00', NULL, 'Pending', 1, 'na', '', '', 1, NULL, 60),
(26, 'salsa dance', '2025-09-12', 'auditorium', NULL, 'kdlkld', '04:00:00', NULL, 'Approved', 1, 'instrumentd', 'uploads/images/Screenshot 2024-12-08 191404.png', '', 1, NULL, 60),
(27, 'AAA', '2025-06-18', 'AA', NULL, 'SS', '16:14:00', NULL, 'Pending', 0, 'SS', '', '', NULL, NULL, 60),
(28, 'AAA', '2025-06-18', 'AA', NULL, 'SS', '16:14:00', NULL, 'Rejected', 1, 'SS', '', '', NULL, NULL, 60),
(29, 'BBBB', '2025-06-18', 'AA', NULL, 'SS', '16:14:00', NULL, 'Approved', 1, 'SS', '', '', NULL, NULL, 60),
(30, 'blast', '2025-06-18', 'AA', NULL, 'SS', '16:14:00', NULL, 'Rejected', 0, 'SS', '', '', NULL, NULL, 60),
(32, 'nnnn', '2025-06-12', 'hall', NULL, 'mmmmm', '21:21:00', NULL, 'Pending', 1, NULL, '', '', 1, 1, 60),
(33, 'nnnn', '2025-06-12', 'hall', NULL, 'mmmmm', '21:21:00', NULL, 'Approved', 1, NULL, '', '', 1, 1, 60),
(36, 'mini', '2025-06-12', 'sphn', NULL, 'JOIN', '22:29:00', '23:29:00', 'Approved', 1, NULL, '', '', 1, 2, 60),
(37, 'mini', '2025-06-12', 'sphn', NULL, 'JOIN', '22:29:00', '23:29:00', 'Pending', 0, NULL, '', '', 1, 2, 60),
(38, 'MAJOR', '2025-06-12', 'sphn', NULL, 'JOIN', '22:29:00', '23:29:00', 'Approved', 1, NULL, '', '', 1, 2, 60),
(39, 'hello', '2025-06-12', 'sph', NULL, 'aaaa', '01:21:00', NULL, 'Pending', 0, NULL, '', '', 1, 1, 60),
(40, 'hello', '2025-06-12', 'sph', NULL, 'aaaa', '01:21:00', NULL, 'Pending', 0, NULL, '', '', 1, 1, 60),
(41, 'MAJOR PRO', '2025-06-13', 'sphn', NULL, 'JOIN', '04:34:00', '23:29:00', 'Pending', 0, NULL, '', '', 1, 2, 60),
(42, 'MAJOR PRO', '2025-06-13', 'sphn', NULL, 'JOIN', '04:34:00', '23:29:00', 'Pending', 0, NULL, '', '', 1, 2, 60),
(43, 'fair', '2025-06-12', 'hall', NULL, 'hii', '21:23:00', '11:35:00', 'Approved', 1, NULL, '', '', 1, 1, 60),
(44, 'fair33', '2025-06-12', 'hall', NULL, 'hii', '21:23:00', '11:35:00', 'Approved', 1, NULL, '', '', 1, 1, 60),
(45, 'learn', '2025-06-12', 'hall', NULL, 'helo', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '', 1, 1, 60),
(46, 'hello', '2025-06-12', 'hall', NULL, 'h', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '', 2, 1, 60),
(47, 'learnjjj', '2025-06-12', 'hall', NULL, 'hi', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '', 1, 1, 60),
(48, 'learnjjj', '2025-06-12', 'hall', NULL, 'hi', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '', 1, 1, 60),
(49, 'hello', '2025-06-12', 'hall', NULL, 'm', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '', 1, 1, 60),
(50, 'hello', '2025-06-12', 'hall', NULL, 'm', '21:23:00', '11:35:00', 'Approved', 1, NULL, '', '0', 1, 1, 60),
(51, 'namesthe', '2025-06-12', 'hall', NULL, 'm', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(52, 'namesthe', '2025-06-12', 'hall', NULL, 'm', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(53, 'namesthe', '2025-06-12', 'hall', NULL, 'm', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(54, 'namesthe', '2025-06-12', 'hall', NULL, 'm', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(55, 'gang', '2025-06-12', 'hall', NULL, 'h', '21:23:00', '11:35:00', 'Approved', 1, NULL, '', '0', 1, 1, 60),
(56, 'bjb', '2025-06-12', 'hall', NULL, 'j', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(57, 'hello', '2025-06-12', 'hvjh', NULL, 'hhh', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '0', 2, 1, 60),
(58, 'hello', '2025-06-12', 'hvjh', NULL, 'hhh', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '0', 2, 1, 60),
(59, 'hello', '2025-06-12', 'hvjh', NULL, 'hhh', '21:23:00', '11:35:00', 'Pending', 0, NULL, '', '0', 2, 1, 60),
(60, 'hello', '2025-06-12', 'hall', NULL, 'j', '21:24:00', '11:34:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(61, 'hello', '2025-06-12', 'hall', NULL, 'j', '21:24:00', '11:34:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(62, 'hello', '2025-06-12', 'hall', NULL, 'j', '21:24:00', '11:34:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(63, 'hello', '2025-06-12', 'hall', NULL, 'j', '02:24:00', '03:34:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(64, 'hello', '2025-06-12', 'hall', NULL, 'j', '02:24:00', '03:34:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(65, 'r', '2025-06-12', 'h', NULL, 'h', '01:05:00', '02:05:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(66, 'r', '2025-06-12', 'h', NULL, 'h', '01:05:00', '02:05:00', 'Approved', 1, NULL, '', '0', 1, 1, 60),
(67, 'r', '2025-06-12', 'h', NULL, 'h', '03:05:00', '04:05:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(68, 'hello', '2025-06-12', 'hall', NULL, 'hh', '02:11:00', '03:11:00', 'Approved', 1, NULL, '', '0', 1, 1, 60),
(69, 'expo', '2025-06-13', 'hall', NULL, 'explore', '11:39:00', '12:39:00', 'Approved', 1, NULL, '', '0', 1, 1, 60),
(70, 'expo', '2025-06-14', 'hall', NULL, 'explore', '11:39:00', '12:39:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(71, 'expo', '2025-06-13', 'hall', NULL, 'explore', '13:39:00', '16:39:00', 'Pending', 0, NULL, '', '0', 1, 1, 60),
(72, 'aiml expo', '2025-06-13', 'sphn', NULL, 'projects', '13:11:00', '14:05:00', 'Approved', 1, NULL, '', '0', 1, 5, 60),
(73, 'aiml expo', '2025-06-14', 'sphn', NULL, 'projects', '13:11:00', '14:05:00', 'Pending', 0, NULL, '', '0', 1, 5, 60),
(74, 'dance baby dance', '2025-06-15', 'cvr', NULL, 'talent hut', '00:00:00', '23:59:00', 'Approved', 1, NULL, '', '0', 1, 6, 60),
(75, 'yoga', '2025-06-28', 'hall', NULL, 'exercise', '10:15:00', '11:15:00', 'Approved', 1, NULL, 'uploads/images/examp.jpg', '0', 1, 1, 60),
(76, 'yoga', '2025-06-28', 'hall', NULL, 'exercise', '14:15:00', '13:15:00', 'Approved', 1, NULL, 'uploads/images/examp.jpg', '0', 1, 1, 60),
(77, 'learn', '2025-06-28', 'hall', NULL, 'hi', '10:45:00', '11:45:00', 'Approved', 1, NULL, '', '0', 1, 7, 60);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`aid`);

--
-- Indexes for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `clubs`
--
ALTER TABLE `clubs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `club_chats`
--
ALTER TABLE `club_chats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coach`
--
ALTER TABLE `coach`
  ADD PRIMARY KEY (`cid`),
  ADD KEY `fk_coach_club` (`club_id`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `participants`
--
ALTER TABLE `participants`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `performer`
--
ALTER TABLE `performer`
  ADD PRIMARY KEY (`pid`),
  ADD KEY `fk_performer_club` (`club_id`);

--
-- Indexes for table `resources`
--
ALTER TABLE `resources`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `workshop`
--
ALTER TABLE `workshop`
  ADD PRIMARY KEY (`wid`),
  ADD KEY `fk_workshop_club` (`club_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `aid` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `chat_messages`
--
ALTER TABLE `chat_messages`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `clubs`
--
ALTER TABLE `clubs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `club_chats`
--
ALTER TABLE `club_chats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `coach`
--
ALTER TABLE `coach`
  MODIFY `cid` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `participants`
--
ALTER TABLE `participants`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `performer`
--
ALTER TABLE `performer`
  MODIFY `pid` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `resources`
--
ALTER TABLE `resources`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `workshop`
--
ALTER TABLE `workshop`
  MODIFY `wid` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `coach`
--
ALTER TABLE `coach`
  ADD CONSTRAINT `fk_coach_club` FOREIGN KEY (`club_id`) REFERENCES `clubs` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `performer`
--
ALTER TABLE `performer`
  ADD CONSTRAINT `fk_performer_club` FOREIGN KEY (`club_id`) REFERENCES `clubs` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `workshop`
--
ALTER TABLE `workshop`
  ADD CONSTRAINT `fk_workshop_club` FOREIGN KEY (`club_id`) REFERENCES `clubs` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
