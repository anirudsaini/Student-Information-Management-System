-- phpMyAdmin SQL Dump
-- Student Information Management System
-- Developed by: Anirudh Saini
-- College: Shobhi University, Gangoh
--
-- Database: `student_details_mini_project_`
-- FRESH INSTALL - No default data included
--

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- --------------------------------------------------------
-- Table: announcements
-- --------------------------------------------------------
CREATE TABLE `announcements` (
  `ID` int(11) NOT NULL,
  `Title` varchar(100) NOT NULL,
  `Description` varchar(3000) NOT NULL,
  `Subject Code` varchar(11) NOT NULL,
  `Posted By` varchar(50) NOT NULL,
  `Posted On` varchar(20) NOT NULL,
  `Posted time` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: attendence
-- --------------------------------------------------------
CREATE TABLE `attendence` (
  `ID` int(11) NOT NULL,
  `Student ID` varchar(11) DEFAULT NULL,
  `Total Class` int(3) DEFAULT NULL,
  `Attended Class` int(3) DEFAULT NULL,
  `Percentage` int(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: exam_marks
-- --------------------------------------------------------
CREATE TABLE `exam_marks` (
  `ID` int(11) NOT NULL,
  `Student ID` varchar(11) DEFAULT NULL,
  `Subject Code` varchar(11) DEFAULT NULL,
  `External Marks` int(11) DEFAULT NULL,
  `Internals Total` int(11) DEFAULT NULL,
  `Total` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: internals_marks
-- --------------------------------------------------------
CREATE TABLE `internals_marks` (
  `ID` int(11) NOT NULL,
  `Student ID` varchar(11) DEFAULT NULL,
  `Subject Code` varchar(11) DEFAULT NULL,
  `IA1` int(3) DEFAULT NULL,
  `IA2` int(3) DEFAULT NULL,
  `IA3` int(3) DEFAULT NULL,
  `Average` int(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: student_details
-- --------------------------------------------------------
CREATE TABLE `student_details` (
  `Student ID` varchar(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Class` varchar(10) NOT NULL,
  `Gender` varchar(10) NOT NULL,
  `Blood Group` text NOT NULL,
  `DOB` varchar(15) NOT NULL,
  `Email` varchar(50) NOT NULL,
  `Admission Number` int(10) NOT NULL,
  `Admission Date` date NOT NULL,
  `Religion` varchar(15) NOT NULL,
  `Nationality` varchar(15) NOT NULL,
  `Father Name` varchar(50) NOT NULL,
  `Father Occupation` varchar(25) NOT NULL,
  `Father PhoneNum` varchar(15) NOT NULL,
  `Mother Name` varchar(50) NOT NULL,
  `Mother Occupation` varchar(25) NOT NULL,
  `Mother PhoneNum` varchar(15) NOT NULL,
  `Present Address` varchar(255) NOT NULL,
  `Permanent Address` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: stud_users
-- --------------------------------------------------------
CREATE TABLE `stud_users` (
  `ID` int(11) NOT NULL,
  `Unique_ID` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: subject_details
-- --------------------------------------------------------
CREATE TABLE `subject_details` (
  `Subject Code` varchar(11) NOT NULL,
  `Subject Name` varchar(255) NOT NULL,
  `Instructor Name` varchar(255) NOT NULL,
  `Instructor Email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Table: teacher_user
-- --------------------------------------------------------
CREATE TABLE `teacher_user` (
  `ID` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- Primary Keys & Indexes
-- --------------------------------------------------------
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`ID`), ADD KEY `Subject Code` (`Subject Code`);
ALTER TABLE `attendence`
  ADD PRIMARY KEY (`ID`), ADD KEY `Student ID` (`Student ID`);
ALTER TABLE `exam_marks`
  ADD PRIMARY KEY (`ID`), ADD KEY `Student ID` (`Student ID`), ADD KEY `Subject Code` (`Subject Code`);
ALTER TABLE `internals_marks`
  ADD PRIMARY KEY (`ID`), ADD KEY `Student ID` (`Student ID`), ADD KEY `Subject Code` (`Subject Code`);
ALTER TABLE `student_details`
  ADD PRIMARY KEY (`Student ID`);
ALTER TABLE `stud_users`
  ADD PRIMARY KEY (`ID`), ADD KEY `Unique_ID` (`Unique_ID`);
ALTER TABLE `subject_details`
  ADD PRIMARY KEY (`Subject Code`);
ALTER TABLE `teacher_user`
  ADD PRIMARY KEY (`ID`);

-- --------------------------------------------------------
-- AUTO_INCREMENT
-- --------------------------------------------------------
ALTER TABLE `announcements` MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `attendence` MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `exam_marks` MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `internals_marks` MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `stud_users` MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `teacher_user` MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------
-- Foreign Keys
-- --------------------------------------------------------
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_ibfk_1` FOREIGN KEY (`Subject Code`) REFERENCES `subject_details` (`Subject Code`) ON UPDATE CASCADE;
ALTER TABLE `attendence`
  ADD CONSTRAINT `attendence_ibfk_1` FOREIGN KEY (`Student ID`) REFERENCES `student_details` (`Student ID`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `exam_marks`
  ADD CONSTRAINT `exam_marks_ibfk_1` FOREIGN KEY (`Student ID`) REFERENCES `student_details` (`Student ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `exam_marks_ibfk_2` FOREIGN KEY (`Subject Code`) REFERENCES `subject_details` (`Subject Code`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `internals_marks`
  ADD CONSTRAINT `internals_marks_ibfk_1` FOREIGN KEY (`Student ID`) REFERENCES `student_details` (`Student ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `internals_marks_ibfk_2` FOREIGN KEY (`Subject Code`) REFERENCES `subject_details` (`Subject Code`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `stud_users`
  ADD CONSTRAINT `stud_users_ibfk_1` FOREIGN KEY (`Unique_ID`) REFERENCES `student_details` (`Student ID`) ON DELETE CASCADE ON UPDATE CASCADE;

-- --------------------------------------------------------
-- TRIGGERS (MariaDB compatible - all merged into single triggers)
-- --------------------------------------------------------
DELIMITER $$

CREATE TRIGGER `After_Student_Insert`
AFTER INSERT ON `student_details`
FOR EACH ROW
BEGIN
    INSERT INTO `attendence` (`Student ID`) VALUES (NEW.`Student ID`);
    INSERT INTO `internals_marks` (`Student ID`) VALUES (NEW.`Student ID`);
    INSERT INTO `exam_marks` (`Student ID`) VALUES (NEW.`Student ID`);
    INSERT INTO `stud_users` (`Unique_ID`) VALUES (NEW.`Student ID`);
END$$

CREATE TRIGGER `After_Subject_Insert`
AFTER INSERT ON `subject_details`
FOR EACH ROW
BEGIN
    INSERT INTO `exam_marks` (`Subject Code`) VALUES (NEW.`Subject Code`);
    INSERT INTO `internals_marks` (`Subject Code`) VALUES (NEW.`Subject Code`);
END$$

DELIMITER ;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
