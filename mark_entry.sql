-- phpMyAdmin SQL Dump
-- version 3.3.9
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Jul 09, 2024 at 08:27 AM
-- Server version: 5.5.8
-- PHP Version: 5.3.5

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `mark_entry`
--

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE IF NOT EXISTS `courses` (
  `course_id` int(11) NOT NULL AUTO_INCREMENT,
  `course_name` varchar(255) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`course_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`course_id`, `course_name`, `description`) VALUES
(1, 'MCA', ''),
(2, 'BCA', ''),
(3, 'BBA', '');

-- --------------------------------------------------------

--
-- Table structure for table `course_groups`
--

CREATE TABLE IF NOT EXISTS `course_groups` (
  `group_id` int(11) NOT NULL AUTO_INCREMENT,
  `group_name` varchar(255) DEFAULT NULL,
  `course_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`group_id`),
  KEY `course_id` (`course_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

--
-- Dumping data for table `course_groups`
--

INSERT INTO `course_groups` (`group_id`, `group_name`, `course_id`) VALUES
(1, 'CS', 1),
(2, 'CSE', 2),
(3, 'CS', 2),
(4, 'MGT', 3),
(5, 'accounts', 3),
(6, 'mgt', 3);

-- --------------------------------------------------------

--
-- Table structure for table `evaluation_scheme`
--

CREATE TABLE IF NOT EXISTS `evaluation_scheme` (
  `scheme_id` int(11) NOT NULL AUTO_INCREMENT,
  `theory_weightage` int(11) DEFAULT NULL,
  `lab_weightage` int(11) DEFAULT NULL,
  `ia1_weightage` int(11) DEFAULT NULL,
  `ia2_weightage` int(11) DEFAULT NULL,
  `subject_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`scheme_id`),
  KEY `subject_id` (`subject_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `evaluation_scheme`
--

INSERT INTO `evaluation_scheme` (`scheme_id`, `theory_weightage`, `lab_weightage`, `ia1_weightage`, `ia2_weightage`, `subject_id`) VALUES
(1, 20, 20, 20, 20, 4),
(2, 20, 15, 15, 25, 4),
(3, 30, 20, 25, 25, 6),
(4, 30, 40, 20, 25, 4);

-- --------------------------------------------------------

--
-- Table structure for table `marksentry`
--

CREATE TABLE IF NOT EXISTS `marksentry` (
  `entry_id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) DEFAULT NULL,
  `subject_id` int(11) DEFAULT NULL,
  `group_id` int(11) DEFAULT NULL,
  `course_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `theory` int(11) DEFAULT NULL,
  `lab` int(11) DEFAULT NULL,
  `IA1` int(11) DEFAULT NULL,
  `IA2` int(11) DEFAULT NULL,
  `from_date` date DEFAULT NULL,
  `till_date` date DEFAULT NULL,
  `approved` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`entry_id`),
  KEY `student_id` (`student_id`),
  KEY `subject_id` (`subject_id`),
  KEY `group_id` (`group_id`),
  KEY `course_id` (`course_id`),
  KEY `staff_id` (`staff_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=10 ;

--
-- Dumping data for table `marksentry`
--

INSERT INTO `marksentry` (`entry_id`, `student_id`, `subject_id`, `group_id`, `course_id`, `staff_id`, `theory`, `lab`, `IA1`, `IA2`, `from_date`, `till_date`, `approved`) VALUES
(1, 4, 1, 1, 1, 4, NULL, NULL, NULL, NULL, '2024-07-05', '2024-07-11', 1),
(2, 4, 4, 1, 1, 4, NULL, NULL, NULL, NULL, '2024-07-03', '2024-07-06', 0),
(3, 4, 1, 1, 1, 2, NULL, NULL, NULL, NULL, '2024-07-08', '2024-07-08', 1),
(4, 5, 1, 1, 1, 2, 10, 7, 6, 2, '2024-07-08', '2024-07-08', 0),
(5, 4, 4, 1, 1, 2, 6, 12, 11, 7, '2024-07-08', '2024-07-08', 0),
(6, 5, 4, 1, 1, 2, NULL, NULL, NULL, NULL, '2024-07-08', '2024-07-08', 1),
(7, 4, 1, 1, 1, 7, 30, 40, 20, 20, '2024-07-08', '2024-07-09', 1),
(8, 5, 1, 1, 1, 7, NULL, NULL, NULL, NULL, '2024-07-08', '2024-07-09', 0),
(9, 7, 1, 1, 1, 7, NULL, NULL, NULL, NULL, '2024-07-08', '2024-07-09', 0);

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE IF NOT EXISTS `staff` (
  `staff_id` int(11) NOT NULL AUTO_INCREMENT,
  `employee_number` int(11) DEFAULT NULL,
  `staff_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('staff','coordinator','admin') DEFAULT 'staff',
  `course_name` varchar(255) DEFAULT 'DAC',
  PRIMARY KEY (`staff_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staff_id`, `employee_number`, `staff_name`, `email`, `password`, `role`, `course_name`) VALUES
(2, 8, 'rohit', 'rohit@gmail.com', 'ab9d9c584798af87523cbf841af93e820fc37781bb9d977c561bb703f70d6e53', 'staff', 'MCA'),
(3, 2, 'likita', 'likita@gmail.com', 'b2b22d265adc2e70f574f50284565fa41d9687edba9af73f0bc5f4cc48c27ff9', 'admin', NULL),
(4, 3, 'sai', 'sai@gmail.com', '17a63e19755a1f67f743af2ea1c59f4e973e304ca688c8ba7609a7892cf44469', 'coordinator', 'MCA'),
(5, 13, 'deepak', 'deepak@gmail.com', '4f97b132def2fcf1d500d84b8ff7c2cea72af1a24ffc56f134c28b2c859abb9f', 'staff', 'BBA'),
(6, 4, 'shravani', 'shrav@gmail.com', '5837ceab9c1acec7b1c65ce5433955e474f75abe0bc214fe01803bd5c0181583', 'staff', 'BCA'),
(7, 6, 'ritesh', 'ritya@gmail.com', '01ac9e36ff180c37dd0c17b51cee5602ce26fc3fd6a504caf38f3db096fec9df', 'staff', 'MCA');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE IF NOT EXISTS `students` (
  `student_id` int(11) NOT NULL AUTO_INCREMENT,
  `roll_number` int(11) DEFAULT NULL,
  `student_name` varchar(255) DEFAULT NULL,
  `course_id` int(11) DEFAULT NULL,
  `group_id` int(11) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT 'student',
  PRIMARY KEY (`student_id`),
  KEY `idx_course_id` (`course_id`),
  KEY `idx_group_id` (`group_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=8 ;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `roll_number`, `student_name`, `course_id`, `group_id`, `email`, `password`, `role`) VALUES
(4, 1, 'likita', 1, 1, 'likita@gmail.com', '111c9b1ba9d972fb7042308fb61bbfa70fb998304995f8eb741cf0b1e18b1d51', 'student'),
(5, 2, 'pranita', 2, 1, 'prani@gmail.com', '2fc8538db61255aeaeff658b8ce5331e0acabaeb2e7196b82146f9b632bd4a79', 'student'),
(6, 3, 'yash', 3, 5, 'yash@gmail.com', 'b7ffd5dbcc629690bab84544f38bbbe81099117e23772bb3d46c8129a453eea1', 'student'),
(7, 5, 'akshata', 1, 1, 'akshu@gmail.com', '91628fd7d62710bdbe2cc45cd36acd1d916c878de3eea1b94bd02b1fa72bfea0', 'student');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE IF NOT EXISTS `subjects` (
  `subject_id` int(11) NOT NULL AUTO_INCREMENT,
  `subject_name` varchar(255) DEFAULT NULL,
  `course_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`subject_id`),
  KEY `course_id` (`course_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=7 ;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subject_id`, `subject_name`, `course_id`) VALUES
(1, 'PYTHON', 1),
(2, 'JAVA', 2),
(3, 'MFOB', 3),
(4, 'DBMS', 1),
(5, 'Accounts', 2),
(6, 'accounts', 3);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `course_groups`
--
ALTER TABLE `course_groups`
  ADD CONSTRAINT `course_groups_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`);

--
-- Constraints for table `evaluation_scheme`
--
ALTER TABLE `evaluation_scheme`
  ADD CONSTRAINT `evaluation_scheme_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`);

--
-- Constraints for table `marksentry`
--
ALTER TABLE `marksentry`
  ADD CONSTRAINT `marksentry_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  ADD CONSTRAINT `marksentry_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`),
  ADD CONSTRAINT `marksentry_ibfk_3` FOREIGN KEY (`group_id`) REFERENCES `course_groups` (`group_id`),
  ADD CONSTRAINT `marksentry_ibfk_4` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  ADD CONSTRAINT `marksentry_ibfk_5` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`);

--
-- Constraints for table `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `subjects_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`);
