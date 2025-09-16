-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 16, 2025 at 06:47 PM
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
-- Database: `capstone_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `client_project_links`
--

CREATE TABLE `client_project_links` (
  `client_user_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client_project_links`
--

INSERT INTO `client_project_links` (`client_user_id`, `project_id`) VALUES
(33, 63);

-- --------------------------------------------------------

--
-- Table structure for table `client_users`
--

CREATE TABLE `client_users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_logged_in` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client_users`
--

INSERT INTO `client_users` (`id`, `username`, `password`, `is_logged_in`) VALUES
(33, 'Lowbeed', '123456789', 1);

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `lastname` varchar(100) NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `middlename` varchar(100) DEFAULT NULL,
  `birthday` date DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `contact_no` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Active',
  `position` varchar(100) DEFAULT NULL,
  `last_active` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `photo`, `lastname`, `firstname`, `middlename`, `birthday`, `gender`, `age`, `address`, `contact_no`, `status`, `position`, `last_active`) VALUES
(79, 'uploads/68c97bebcdf2d_6T.jpeg', 'Sanchez', 'Leonard khin', 'Sumagang', '2001-06-11', 'Male', NULL, 'Bangbang , Cordova , Cebu', '09105006060', 'Active', 'Foreman', NULL),
(81, 'uploads/68c97c6ac565e_dm.jpeg', 'Sumagang', 'DM', 'Diez', '2000-04-06', 'Male', NULL, 'Sanmiguel , Cordova , Cebu', '09654781362', 'Active', 'Helper', NULL),
(83, 'uploads/68c98843c33fa_q.png', 'Papasin', 'Marvin', 'Sumagang', '2003-08-04', 'Male', NULL, 'Bangbang , Cordova , Cebu', '09478512365', 'Active', 'Mason', NULL),
(84, 'uploads/68c9883a38f1e_q.png', 'Manayon', 'Rovic', 'Apa', '2004-06-11', 'Male', NULL, 'Babag 2 , Lapulapu City, Cebu', '09654128745', 'Active', 'Paintor', NULL),
(86, 'uploads/68c98cb5a804d_q.png', 'Sumagang', 'Roldan', 'Baguio', '1996-05-29', 'Male', NULL, 'Bangbang ,Cordova , Cebu', '09654781254', 'Active', 'Welder', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payroll_batches`
--

CREATE TABLE `payroll_batches` (
  `id` int(11) NOT NULL,
  `date_from` date DEFAULT NULL,
  `date_to` date DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll_batches`
--

INSERT INTO `payroll_batches` (`id`, `date_from`, `date_to`, `created_at`) VALUES
(7, '2025-09-01', '2025-09-15', '2025-09-17 00:23:00'),
(8, '2025-09-15', '2025-09-30', '2025-09-17 00:24:19');

-- --------------------------------------------------------

--
-- Table structure for table `payroll_lines`
--

CREATE TABLE `payroll_lines` (
  `id` int(11) NOT NULL,
  `batch_id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `employee_name` varchar(255) NOT NULL,
  `position` varchar(255) DEFAULT '',
  `daily_salary` decimal(12,2) DEFAULT 0.00,
  `days_present` decimal(8,2) DEFAULT 0.00,
  `halfdays` decimal(8,2) DEFAULT 0.00,
  `cash_advance` decimal(12,2) DEFAULT 0.00,
  `holiday_pay` decimal(12,2) DEFAULT 0.00,
  `overtime_pay` decimal(12,2) DEFAULT 0.00,
  `total_pay` decimal(12,2) DEFAULT 0.00,
  `project_name` varchar(255) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll_lines`
--

INSERT INTO `payroll_lines` (`id`, `batch_id`, `employee_id`, `employee_name`, `position`, `daily_salary`, `days_present`, `halfdays`, `cash_advance`, `holiday_pay`, `overtime_pay`, `total_pay`, `project_name`) VALUES
(19, 7, 84, 'Manayon, Rovic Apa', 'Paintor', 900.00, 4.00, 1.00, 950.00, 1800.00, 60.00, 4960.00, ''),
(20, 7, 83, 'Papasin, Marvin Sumagang', 'Mason', 800.00, 4.00, 1.00, 400.00, 1600.00, 60.00, 4860.00, ''),
(21, 7, 79, 'Sanchez, Leonard khin Sumagang', 'Foreman', 1000.00, 4.00, 1.00, 1500.00, 2000.00, 120.00, 5120.00, ''),
(22, 7, 81, 'Sumagang, DM Diez', 'Helper', 500.00, 4.00, 1.00, 750.00, 1000.00, 120.00, 2620.00, ''),
(23, 7, 86, 'Sumagang, Roldan Baguio', 'Welder', 1000.00, 4.00, 1.00, 500.00, 2000.00, 180.00, 6180.00, ''),
(24, 8, 84, 'Manayon, Rovic Apa', 'Paintor', 900.00, 5.00, 0.00, 1000.00, 1800.00, 120.00, 5420.00, ''),
(25, 8, 83, 'Papasin, Marvin Sumagang', 'Mason', 800.00, 5.00, 0.00, 1000.00, 1600.00, 180.00, 4780.00, ''),
(26, 8, 79, 'Sanchez, Leonard khin Sumagang', 'Foreman', 1000.00, 5.00, 0.00, 1000.00, 2000.00, 60.00, 6060.00, ''),
(27, 8, 81, 'Sumagang, DM Diez', 'Helper', 500.00, 5.00, 0.00, 1000.00, 1000.00, 180.00, 2680.00, ''),
(28, 8, 86, 'Sumagang, Roldan Baguio', 'Welder', 1000.00, 5.00, 0.00, 1000.00, 2000.00, 180.00, 6180.00, '');

-- --------------------------------------------------------

--
-- Table structure for table `positions`
--

CREATE TABLE `positions` (
  `id` int(11) NOT NULL,
  `position_name` varchar(100) NOT NULL,
  `daily_rate` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `positions`
--

INSERT INTO `positions` (`id`, `position_name`, `daily_rate`) VALUES
(29, 'Foreman', 1000.00),
(30, 'Mason', 800.00),
(31, 'Paintor', 900.00),
(32, 'Helper', 500.00),
(33, 'Welder', 1000.00);

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `project_id` int(11) NOT NULL,
  `project_name` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `deadline` date NOT NULL,
  `location` varchar(255) NOT NULL,
  `project_cost` decimal(15,2) NOT NULL,
  `foreman` varchar(255) NOT NULL,
  `project_type` varchar(100) NOT NULL,
  `project_status` varchar(50) NOT NULL,
  `project_divisions` varchar(255) NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `client_name` varchar(255) DEFAULT NULL,
  `client_number` varchar(255) DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`project_id`, `project_name`, `start_date`, `deadline`, `location`, `project_cost`, `foreman`, `project_type`, `project_status`, `project_divisions`, `image_path`, `client_name`, `client_number`, `rating`) VALUES
(63, 'BALAY NI LOWBEED', '2025-09-17', '2028-07-12', 'BANGBANG , CORDOVA , CEBU', 3000000.00, 'Sanchez, Leonard khin Sumagang', 'HOUSE', 'Finished', 'Phase 1', 'uploads/68c98c20b4ea8.jpg', 'JAMES A. SUMAGANG', '09927904755', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `project_phase_steps`
--

CREATE TABLE `project_phase_steps` (
  `project_id` int(11) NOT NULL,
  `phase_name` varchar(255) NOT NULL,
  `step_name` varchar(255) NOT NULL,
  `step_order` int(11) DEFAULT 1,
  `description` text DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Pending',
  `date_started` date DEFAULT NULL,
  `date_completed` date DEFAULT NULL,
  `division_name` varchar(255) DEFAULT NULL,
  `step_description` text DEFAULT NULL,
  `is_finished` tinyint(1) DEFAULT 0,
  `image_path` varchar(255) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT '',
  `step_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_phase_steps`
--

INSERT INTO `project_phase_steps` (`project_id`, `phase_name`, `step_name`, `step_order`, `description`, `status`, `date_started`, `date_completed`, `division_name`, `step_description`, `is_finished`, `image_path`, `file_path`, `step_id`) VALUES
(63, '', '', 1, NULL, 'Pending', NULL, NULL, 'Phase 1', 'Clearing', 1, 'uploads/step_images/step_63_Phase 1_1_1758039468_0.jpg', '', 222),
(63, '', '', 2, NULL, 'Pending', NULL, NULL, 'Phase 1', 'Boundary', 1, 'uploads/step_images/step_63_Phase 1_2_1758039468_0.jpg', '', 223),
(63, '', '', 3, NULL, 'Pending', NULL, NULL, 'Phase 1', 'Level Ground', 1, 'uploads/step_images/step_63_Phase 1_3_1758039468_0.jpg', '', 224),
(63, '', '', 4, NULL, 'Pending', NULL, NULL, 'Phase 1', 'Digging', 1, 'uploads/step_images/step_63_Phase 1_4_1758039468_0.webp', '', 225),
(63, '', '', 5, NULL, 'Pending', NULL, NULL, 'Phase 1', 'Concrete Footing', 1, 'uploads/step_images/step_63_Phase 1_5_1758039468_0.jpg', '', 226),
(63, '', '', 6, NULL, 'Pending', NULL, NULL, 'Phase 1', 'Bearing walls', 1, 'uploads/step_images/step_63_Phase 1_6_1758039468_0.jpg', '', 227),
(63, '', '', 7, NULL, 'Pending', NULL, NULL, 'Phase 1', 'Scaffold', 1, 'uploads/step_images/step_63_Phase 1_7_1758039468_0.jpg', '', 228),
(63, '', '', 8, NULL, 'Pending', NULL, NULL, 'Phase 1', 'Skeleton', 1, 'uploads/step_images/step_63_Phase 1_8_1758039468_0.jpg', '', 229),
(63, '', '', 9, NULL, 'Pending', NULL, NULL, 'Phase 1', 'Pouring concrete', 1, 'uploads/step_images/step_63_Phase 1_9_1758039468_0.jpg', '', 230),
(63, '', '', 10, NULL, 'Pending', NULL, NULL, 'Phase 1', 'Paint', 1, 'uploads/step_images/step_63_Phase 1_10_1758039468_0.webp', '', 231);

-- --------------------------------------------------------

--
-- Table structure for table `project_progress`
--

CREATE TABLE `project_progress` (
  `id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `division` varchar(255) NOT NULL,
  `phase` varchar(255) NOT NULL,
  `step` varchar(255) NOT NULL,
  `progress_percent` decimal(5,2) DEFAULT 0.00,
  `remarks` text DEFAULT NULL,
  `updated_at` datetime DEFAULT current_timestamp(),
  `division_name` varchar(255) DEFAULT NULL,
  `progress_percentage` decimal(5,2) DEFAULT 0.00,
  `date_updated` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_progress`
--

INSERT INTO `project_progress` (`id`, `project_id`, `division`, `phase`, `step`, `progress_percent`, `remarks`, `updated_at`, `division_name`, `progress_percentage`, `date_updated`) VALUES
(34, 63, '', '', '', 0.00, NULL, '2025-09-17 00:15:16', 'Phase 1', 100.00, '2025-09-17 00:15:00');

-- --------------------------------------------------------

--
-- Table structure for table `project_team`
--

CREATE TABLE `project_team` (
  `id` int(11) NOT NULL,
  `foreman_id` int(11) NOT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_team`
--

INSERT INTO `project_team` (`id`, `foreman_id`, `status`, `created_at`, `updated_at`) VALUES
(28, 79, 'Active', '2025-09-16 16:14:20', '2025-09-16 16:14:20');

-- --------------------------------------------------------

--
-- Table structure for table `project_team_members`
--

CREATE TABLE `project_team_members` (
  `id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_team_members`
--

INSERT INTO `project_team_members` (`id`, `team_id`, `employee_id`) VALUES
(45, 28, 84),
(46, 28, 83),
(47, 28, 81),
(48, 28, 86);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_logged_in` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `is_logged_in`) VALUES
(1, 'admin', '123456789', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `client_project_links`
--
ALTER TABLE `client_project_links`
  ADD PRIMARY KEY (`client_user_id`,`project_id`),
  ADD UNIQUE KEY `uniq_project_id` (`project_id`);

--
-- Indexes for table `client_users`
--
ALTER TABLE `client_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payroll_batches`
--
ALTER TABLE `payroll_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payroll_lines`
--
ALTER TABLE `payroll_lines`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_batch` (`batch_id`);

--
-- Indexes for table `positions`
--
ALTER TABLE `positions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`project_id`);

--
-- Indexes for table `project_phase_steps`
--
ALTER TABLE `project_phase_steps`
  ADD PRIMARY KEY (`step_id`),
  ADD KEY `project_id` (`project_id`);

--
-- Indexes for table `project_progress`
--
ALTER TABLE `project_progress`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`);

--
-- Indexes for table `project_team`
--
ALTER TABLE `project_team`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_foreman` (`foreman_id`);

--
-- Indexes for table `project_team_members`
--
ALTER TABLE `project_team_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `team_id` (`team_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `client_users`
--
ALTER TABLE `client_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- AUTO_INCREMENT for table `payroll_batches`
--
ALTER TABLE `payroll_batches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `payroll_lines`
--
ALTER TABLE `payroll_lines`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `positions`
--
ALTER TABLE `positions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `project_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `project_phase_steps`
--
ALTER TABLE `project_phase_steps`
  MODIFY `step_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=232;

--
-- AUTO_INCREMENT for table `project_progress`
--
ALTER TABLE `project_progress`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `project_team`
--
ALTER TABLE `project_team`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `project_team_members`
--
ALTER TABLE `project_team_members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payroll_lines`
--
ALTER TABLE `payroll_lines`
  ADD CONSTRAINT `fk_batch` FOREIGN KEY (`batch_id`) REFERENCES `payroll_batches` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `project_phase_steps`
--
ALTER TABLE `project_phase_steps`
  ADD CONSTRAINT `project_phase_steps_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`);

--
-- Constraints for table `project_progress`
--
ALTER TABLE `project_progress`
  ADD CONSTRAINT `project_progress_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`);

--
-- Constraints for table `project_team`
--
ALTER TABLE `project_team`
  ADD CONSTRAINT `fk_foreman` FOREIGN KEY (`foreman_id`) REFERENCES `employees` (`id`),
  ADD CONSTRAINT `project_team_ibfk_1` FOREIGN KEY (`foreman_id`) REFERENCES `employees` (`id`);

--
-- Constraints for table `project_team_members`
--
ALTER TABLE `project_team_members`
  ADD CONSTRAINT `project_team_members_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `project_team` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `project_team_members_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
