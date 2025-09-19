-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Sep 19, 2025 at 08:17 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ljay`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
CREATE TABLE IF NOT EXISTS `attendance` (
  `employeeID` varchar(50) NOT NULL,
  `date` varchar(50) NOT NULL,
  `timein` varchar(50) NOT NULL,
  `timeOut` varchar(50) NOT NULL,
  `late` varchar(50) NOT NULL,
  `overtime` varchar(30) NOT NULL,
  PRIMARY KEY (`employeeID`),
  UNIQUE KEY `employeeID` (`employeeID`),
  UNIQUE KEY `employeeID_2` (`employeeID`),
  UNIQUE KEY `employeeID_4` (`employeeID`),
  KEY `employeeID_3` (`employeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`employeeID`, `date`, `timein`, `timeOut`, `late`, `overtime`) VALUES
('1366483', '9/19/20225', '2:47pm', '5:00pm', '3:00pm', '8:00pm'),
('1366484', '9/20/20225', '2:47pm', '5:00pm', '3:00pm', '9:00pm');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
CREATE TABLE IF NOT EXISTS `department` (
  `departmentID` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `dep head` varchar(50) NOT NULL,
  `office location` varchar(50) NOT NULL,
  UNIQUE KEY `departmentID_2` (`departmentID`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `lastname` (`lastname`),
  KEY `departmentID` (`departmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`departmentID`, `name`, `lastname`, `dep head`, `office location`) VALUES
('1366483', 'justin', 'avelino', '1', 'faculty'),
('1366484', 'lawrencejay', 'gabiojboy2', 'justin', 'faculty');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
CREATE TABLE IF NOT EXISTS `employees` (
  `employeeID` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `name` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `department` varchar(50) NOT NULL,
  `position` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  PRIMARY KEY (`employeeID`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `employeeID` (`employeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employeeID`, `username`, `password`, `name`, `lastname`, `department`, `position`, `email`) VALUES
('1366483', 'justinavelino', 'AVELINO22', 'justin', 'avelino', '1', '1', 'justinavelino@gmail.com'),
('1366484', 'lawrencejay', 'gabiojboy2', 'lawrencejay', 'Gabionza', '1', '1', 'lawrencejaygabionza@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `payroll`
--

DROP TABLE IF EXISTS `payroll`;
CREATE TABLE IF NOT EXISTS `payroll` (
  `payrollID` varchar(50) NOT NULL,
  `employeeID` varchar(50) NOT NULL,
  `salaryID` varchar(50) NOT NULL,
  `payPeriodstart` varchar(50) NOT NULL,
  `payPeriodEnd` varchar(50) NOT NULL,
  `netPay` varchar(50) NOT NULL,
  PRIMARY KEY (`payrollID`),
  UNIQUE KEY `salaryID` (`salaryID`),
  UNIQUE KEY `employeeID` (`employeeID`,`salaryID`),
  UNIQUE KEY `payrollID` (`payrollID`),
  UNIQUE KEY `salaryID_2` (`salaryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `payroll`
--

INSERT INTO `payroll` (`payrollID`, `employeeID`, `salaryID`, `payPeriodstart`, `payPeriodEnd`, `netPay`) VALUES
('1366483', '1366483', '1366483', '9/25/2025', '9/28/2025', '1000'),
('1366484', '1366484', '1366484', '9/25/2025', '9/30/2025', '2000');

-- --------------------------------------------------------

--
-- Table structure for table `sallaries`
--

DROP TABLE IF EXISTS `sallaries`;
CREATE TABLE IF NOT EXISTS `sallaries` (
  `salaryID` varchar(50) NOT NULL,
  `salary` varchar(50) NOT NULL,
  `amount incentives` varchar(50) NOT NULL,
  PRIMARY KEY (`salaryID`),
  UNIQUE KEY `salaryID` (`salaryID`),
  UNIQUE KEY `salary` (`salary`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sallaries`
--

INSERT INTO `sallaries` (`salaryID`, `salary`, `amount incentives`) VALUES
('1366483', '100', '200'),
('1366484', '200', '20000');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_3` FOREIGN KEY (`employeeID`) REFERENCES `department` (`departmentID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `attendance_ibfk_4` FOREIGN KEY (`employeeID`) REFERENCES `payroll` (`payrollID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `attendance_ibfk_5` FOREIGN KEY (`employeeID`) REFERENCES `sallaries` (`salaryID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `attendance_ibfk_6` FOREIGN KEY (`employeeID`) REFERENCES `employees` (`employeeID`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `payroll`
--
ALTER TABLE `payroll`
  ADD CONSTRAINT `payroll_ibfk_1` FOREIGN KEY (`employeeID`) REFERENCES `attendance` (`employeeID`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `payroll_ibfk_2` FOREIGN KEY (`salaryID`) REFERENCES `sallaries` (`salaryID`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
