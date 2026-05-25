-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 27, 2026 at 02:55 PM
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
-- Database: `smart_expense_tracker`
--

-- --------------------------------------------------------

--
-- Table structure for table `budget`
--

CREATE TABLE `budget` (
  `budget_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `budget_limit` decimal(10,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `budget`
--

INSERT INTO `budget` (`budget_id`, `user_id`, `category_id`, `budget_limit`, `start_date`, `end_date`, `status`) VALUES
(1, 2, 1, 100.00, '2026-01-25', '2026-01-25', 'Exceeded'),
(2, 3, 5, 5000.00, '2026-01-01', '2026-01-31', 'Within Limit'),
(3, 4, 7, 1200.00, '2026-01-01', '2026-01-31', 'Exceeded'),
(4, 4, 9, 1400.00, '2026-01-06', '2026-01-10', 'Within Limit'),
(5, 2, 1, 150.00, '2026-01-01', '2026-01-01', 'Within Limit'),
(6, 2, 2, 100.00, '2026-01-01', '2026-01-01', 'Within Limit'),
(7, 5, 12, 1200.00, '2026-02-02', '2026-02-15', 'Within Limit'),
(8, 5, 13, 2500.00, '2026-02-02', '2026-02-15', 'Within Limit'),
(9, 17, 15, 12000.00, '2026-02-02', '2026-02-28', 'Within Limit'),
(10, 17, 16, 10000.00, '2026-02-02', '2026-02-28', 'Within Limit'),
(11, 17, 17, 3000.00, '2026-02-03', '2026-02-25', 'Within Limit'),
(12, 18, 18, 12000.00, '2026-02-02', '2026-02-28', 'Within Limit'),
(13, 18, 19, 5000.00, '2026-02-03', '2026-02-28', 'Within Limit'),
(14, 18, 20, 10000.00, '2026-02-03', '2026-02-28', 'Within Limit');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `category_name` varchar(50) DEFAULT NULL,
  `category_type` varchar(20) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `allocation_budget` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_id`, `user_id`, `category_name`, `category_type`, `description`, `allocation_budget`) VALUES
(1, 2, 'food', 'Expense', 'Expenses related to daily meals, snacks, groceries, restaurants, and beverages', 12000),
(2, 2, 'travel', 'Expense', 'Expenses for transportation such as bus, train, cab, fuel, or travel tickets.', 5000),
(3, 2, 'Rent', 'Expense', 'Monthly payment made for house, room, hostel, or office accommodation.', 8000),
(4, 2, 'Rent', 'Income', 'Monthly payment made for house, room, hostel, or office accommodation.', 8000),
(5, 3, 'food', 'Expense', 'Expenses related to daily meals, snacks, groceries, restaurants, and beverages', 12000),
(6, 3, 'travel', 'Expense', 'Expenses for transportation such as bus, train, cab, fuel, or travel tickets.', 5000),
(7, 4, 'food', 'Expense', 'Expenses related to daily meals, snacks, groceries, restaurants, and beverages', 12000),
(8, 4, 'travel', 'Expense', 'Expenses for transportation such as bus, train, cab, fuel, or travel tickets.', 5000),
(9, 4, 'Rent', 'Expense', 'Monthly payment made for house, room, hostel, or office accommodation.', 8000),
(10, 2, 'food', 'Expense', 'Expenses related to daily meals, snacks, groceries, restaurants, and beverages', 12000),
(11, 2, 'travel', 'Expense', 'Expenses for transportation such as bus, train, cab, fuel, or travel tickets.', 5000),
(12, 5, 'food', 'Expense', 'Tracks daily food expenses to control spending and plan budgets.', 12000),
(13, 5, 'travel', 'Expense', 'Tracks monthly house or room rent payments.', 5000),
(14, 5, 'rent', 'Expense', '', 8000),
(15, 17, 'Food', 'Expense', NULL, 12000),
(16, 17, 'Travel', 'Expense', NULL, 5000),
(17, 17, 'Registration', 'Expense', NULL, 0),
(18, 18, 'Food', 'Expense', NULL, 12000),
(19, 18, 'Rent', 'Expense', NULL, 8000),
(20, 18, 'Travel', 'Expense', NULL, 5000);

-- --------------------------------------------------------

--
-- Table structure for table `category_savings`
--

CREATE TABLE `category_savings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `total_saving` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense`
--

CREATE TABLE `expense` (
  `expense_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `expense_date` date DEFAULT NULL,
  `payment_mode` varchar(30) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `item_name` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `expense`
--

INSERT INTO `expense` (`expense_id`, `user_id`, `category_id`, `amount`, `expense_date`, `payment_mode`, `description`, `category`, `item_name`) VALUES
(1, 2, 1, 20.00, '2005-01-25', 'Online', NULL, NULL, NULL),
(2, 2, 1, 200.00, '2026-01-10', 'Cash', NULL, NULL, NULL),
(3, 3, 5, 2400.00, '2026-01-10', 'Cash', NULL, NULL, NULL),
(4, 4, 7, 2400.00, '2026-01-12', 'Cash', NULL, NULL, NULL),
(5, 4, 8, 3000.00, '2026-01-10', 'Cash', NULL, NULL, NULL),
(6, 2, 1, 150.00, '2015-01-01', 'Cash', NULL, NULL, NULL),
(7, 2, 3, 100.00, '2026-01-01', 'Online', NULL, NULL, NULL),
(8, 5, 12, 1200.00, '2026-02-02', 'Cash', '', NULL, NULL),
(9, 5, 13, 2500.00, '2026-02-02', 'Online', '', NULL, NULL),
(10, 17, 15, 100.00, '2026-02-02', 'Cash', '', NULL, NULL),
(11, 18, 18, 100.00, '2026-02-04', 'Cash', 'college ', 'Food', 'momo'),
(12, 18, 18, 220.00, '2026-02-27', 'Cash', 'online order', 'Food', 'Chicken Biryani'),
(13, 18, 19, 5000.00, '2026-02-05', 'Online', 'house', 'Rent', 'House Rent'),
(14, 18, 20, 150.00, '2026-02-04', 'Cash', 'cuttack station', 'Travel', 'Train Ticket'),
(15, 18, 20, 250.00, '2026-02-20', 'Cash', 'balewshow to cuttack', 'Travel', 'Bus Ticket');

-- --------------------------------------------------------

--
-- Table structure for table `income`
--

CREATE TABLE `income` (
  `income_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `income_amount` decimal(10,2) DEFAULT NULL,
  `income_source` varchar(100) DEFAULT NULL,
  `income_date` date DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `income`
--

INSERT INTO `income` (`income_id`, `user_id`, `income_amount`, `income_source`, `income_date`, `remarks`) VALUES
(1, 3, 50000.00, 'Monthly Salary', '2026-01-29', NULL),
(2, 4, 20000.00, 'Monthly Salary', '2026-12-30', NULL),
(3, 5, 10000.00, 'Monthly Salary', '2026-02-02', NULL),
(4, 17, 50000.00, 'Monthly Salary', '2026-02-02', NULL),
(5, 18, 50000.00, 'Monthly Salary', '2026-02-02', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `report`
--

CREATE TABLE `report` (
  `report_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `report_type` varchar(20) DEFAULT NULL,
  `total_income` decimal(10,2) DEFAULT NULL,
  `total_expense` decimal(10,2) DEFAULT NULL,
  `generated_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary`
--

CREATE TABLE `salary` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `monthly_salary` int(11) DEFAULT NULL,
  `available_salary` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `salary`
--

INSERT INTO `salary` (`id`, `user_id`, `monthly_salary`, `available_salary`) VALUES
(1, 1, 50000, 50000);

-- --------------------------------------------------------

--
-- Table structure for table `savings`
--

CREATE TABLE `savings` (
  `savings_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `savings_amount` decimal(10,2) DEFAULT NULL,
  `savings_goal` varchar(100) DEFAULT NULL,
  `savings_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `savings`
--

INSERT INTO `savings` (`savings_id`, `user_id`, `savings_amount`, `savings_goal`, `savings_date`) VALUES
(1, 4, 5000.00, 'fees', '2026-01-05'),
(2, 4, 2500.00, 'Bike', '2026-01-05'),
(3, 5, 200.00, 'laptop', '2026-02-02'),
(4, 5, 2000.00, 'fees', '2026-02-02'),
(5, 5, 2000.00, 'fees', '2026-02-02'),
(6, 5, 1000.00, 'lic', '2026-02-02'),
(7, 5, 600.00, 'bike ', '2026-02-02'),
(8, 5, 400.00, 'vegetables ', '2026-02-02'),
(9, 18, 2000.00, '💻 Laptop', '2026-02-11'),
(10, 18, 1500.00, '📄 LIC Policy', '2026-02-15'),
(11, 18, 2000.00, '🏤 Postal Savings', '2026-02-07'),
(12, 18, 10000.00, '🏦 Bank Savings', '2026-02-10'),
(13, 18, 15000.00, '🎓 Education Fees', '2026-02-11');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `user_type` varchar(50) DEFAULT NULL,
  `monthly_income` decimal(10,2) DEFAULT NULL,
  `created_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `name`, `email`, `password`, `user_type`, `monthly_income`, `created_date`) VALUES
(1, 'user', 'user@gmail.com', '202cb962ac59075b964b07152d234b70', 'Student', 1000.00, '2026-01-20'),
(2, 'Rasmiranjan Rout', 'routrasmi29@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', 'Student', 0.00, '2026-01-20'),
(3, 'Rasmiranjan Rout', 'rasmi@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', 'Employee', 50000.00, '2026-01-29'),
(4, 'Rasmiranjan Rout', 'routrasmi@gmail.com', 'e10adc3949ba59abbe56e057f20f883e', 'Employee', 20000.00, '2026-01-30'),
(5, 'Priyanka Kabi', 'priyankakabi@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b', 'Employee', 10000.00, '2026-02-02'),
(8, 'Rasmiranjan Rout', '', '$2y$10$XIUF9ztD6nRvhDif5WjdOOY30NrfB7qFxNZUtmtmreoVDYQGXsrbO', NULL, NULL, NULL),
(17, 'Rasmiranjan Rout', 'routrasmi20@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b', 'Employee', 50000.00, '2026-02-23'),
(18, 'Rasmiranjan Rout', 'rasmirout@gmail.com', 'feb5feeebb5b0b5cf92ac426564687d3', 'Employee', 50000.00, '2026-02-23');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `budget`
--
ALTER TABLE `budget`
  ADD PRIMARY KEY (`budget_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `category_savings`
--
ALTER TABLE `category_savings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `expense`
--
ALTER TABLE `expense`
  ADD PRIMARY KEY (`expense_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `income`
--
ALTER TABLE `income`
  ADD PRIMARY KEY (`income_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `report`
--
ALTER TABLE `report`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `salary`
--
ALTER TABLE `salary`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `savings`
--
ALTER TABLE `savings`
  ADD PRIMARY KEY (`savings_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `budget`
--
ALTER TABLE `budget`
  MODIFY `budget_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `category_savings`
--
ALTER TABLE `category_savings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expense`
--
ALTER TABLE `expense`
  MODIFY `expense_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `income`
--
ALTER TABLE `income`
  MODIFY `income_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `report`
--
ALTER TABLE `report`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `salary`
--
ALTER TABLE `salary`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `savings`
--
ALTER TABLE `savings`
  MODIFY `savings_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `budget`
--
ALTER TABLE `budget`
  ADD CONSTRAINT `budget_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `budget_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`);

--
-- Constraints for table `category`
--
ALTER TABLE `category`
  ADD CONSTRAINT `category_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `expense`
--
ALTER TABLE `expense`
  ADD CONSTRAINT `expense_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `expense_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`);

--
-- Constraints for table `income`
--
ALTER TABLE `income`
  ADD CONSTRAINT `income_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `report`
--
ALTER TABLE `report`
  ADD CONSTRAINT `report_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `savings`
--
ALTER TABLE `savings`
  ADD CONSTRAINT `savings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
