-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 27, 2024 at 04:24 PM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ycms`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `insert_date` text DEFAULT NULL,
  `insert_time` text DEFAULT NULL,
  `created_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `insert_date`, `insert_time`, `created_by`) VALUES
(16, 'Home Appliance', '', '2019-05-10', '03:48:18 PM', '1'),
(17, 'Kitchen Appliance', NULL, '2019-05-10', '03:48:37 PM', '1'),
(18, 'Gas Appliances', NULL, '2019-05-20', '02:17:25 PM', '1'),
(19, 'Geyser', NULL, '2019-12-04', '12:44:09 PM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` int(11) NOT NULL,
  `name` text DEFAULT NULL,
  `province` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `name`, `province`) VALUES
(1, 'Abbotabad', ''),
(2, 'Ahmad Abad', ''),
(3, 'Ahmedpur Sial', ''),
(4, 'Akora Khattak', ''),
(5, 'Alipur Chattha / Gujrat', ''),
(6, 'Arifwala', ''),
(7, 'Badin', ''),
(8, 'Bannu', ''),
(9, 'Batkhela', ''),
(10, 'Bela', ''),
(11, 'Bhakkar / Punjab', ''),
(12, 'Bhawalpur', ''),
(13, 'Bunair', ''),
(14, 'Burewala', ''),
(15, 'Charsadda', ''),
(16, 'Chichawatni', ''),
(17, 'Chiniot', ''),
(18, 'Dadu', ''),
(19, 'Daska / Sialkot', ''),
(20, 'Depalpur', ''),
(21, 'Dera Ghazi Khan', ''),
(22, 'Dera Ismail Khan', ''),
(23, 'Dera Nawab', ''),
(24, 'Dherki', ''),
(25, 'Dilawarpur / Gujrat', ''),
(26, 'Dinga / Gujrat', ''),
(27, 'Faisalabad', ''),
(28, 'Fatehpur', ''),
(29, 'Ghotki', ''),
(30, 'Gojra', ''),
(31, 'Gujranwala', ''),
(32, 'Gujrat', ''),
(33, 'Hafizabad / Gujranwala', ''),
(34, 'Hangu', ''),
(35, 'Harappa', ''),
(36, 'Hasilpur', ''),
(37, 'Hyderabad', ''),
(38, 'Islamabad', ''),
(39, 'Jalalpur Jattan / Gujrat', ''),
(40, 'Jatoi / Punjab', ''),
(41, 'Jehangira', ''),
(42, 'Jhang', ''),
(43, 'Jhelum', ''),
(44, 'Jhumra', ''),
(45, 'Kabirwala', ''),
(46, 'Kamalia', ''),
(47, 'Kamoke / Gujranwala', ''),
(48, 'Kamra Cantt', ''),
(49, 'Kandhkot', ''),
(50, 'Karachi', ''),
(51, 'Karak', ''),
(52, 'Karianwala', ''),
(53, 'Karor Lal Eesan / Punjab', ''),
(54, 'Kasur', ''),
(55, 'Khairpur', ''),
(56, 'Khanewal', ''),
(57, 'Khanpur', ''),
(58, 'Kharian / Gujrat', ''),
(59, 'Kohat', ''),
(60, 'Kot Addu / Muzaffargarh', ''),
(61, 'Lahore', ''),
(62, 'Lalamusa', ''),
(63, 'Larkana', ''),
(64, 'Layyah / Punjab', ''),
(65, 'Liaqatabad', ''),
(66, 'Liaquatpur', ''),
(67, 'Lodhran', ''),
(68, 'Mailsi', ''),
(69, 'Mailsi / Vehari', ''),
(70, 'Mandi Bahauddin', ''),
(71, 'Mangowal Gharbi / Gujrat', ''),
(72, 'Mardan', ''),
(73, 'Matli', ''),
(74, 'Mehrabpur', ''),
(75, 'Mian Chunnu / Khanewal / Punjab', ''),
(76, 'Mir Ali', ''),
(77, 'Mirpur', ''),
(78, 'Mirpurkhas', ''),
(79, 'Moro', ''),
(80, 'Multan', ''),
(81, 'Muzaffargarh', ''),
(82, 'Nankana Sahib', ''),
(83, 'Nawabshah', ''),
(84, 'Nowshera', ''),
(85, 'Okara', ''),
(86, 'Pabbi', ''),
(87, 'Pakpattan', ''),
(88, 'Pano Aqil / Sukkur', ''),
(89, 'Pasrur / Sialkot', ''),
(90, 'Peshawar', ''),
(91, 'Phalia', ''),
(92, 'Pirmehal', ''),
(93, 'Qalla Didar Singh / Gujranwala', ''),
(94, 'Quetta', ''),
(95, 'Rahimyarkhan', ''),
(96, 'Rajanpur / Punjab', ''),
(97, 'Ravi Rayan', ''),
(98, 'Rawalpindi', ''),
(99, 'Sadiqabad', ''),
(100, 'Sahiwal', ''),
(101, 'Sakhakot', ''),
(102, 'Sakkakot', ''),
(103, 'Sambrial / Sialkot', ''),
(104, 'Samundri', ''),
(105, 'Sanghar', ''),
(106, 'Sanghar / S.pur', ''),
(107, 'Saraialamgir', ''),
(108, 'Sargodha', ''),
(109, 'Serai Naurang', ''),
(110, 'Shabqadar', ''),
(111, 'Shaikhupura', ''),
(112, 'Shaikhupura / Lahore', ''),
(113, 'Shikarpur', ''),
(114, 'Shiva Adda', ''),
(115, 'Sialkot', ''),
(116, 'Sukkur', ''),
(117, 'Sultanpur / Jhelum', ''),
(118, 'Swabi', ''),
(119, 'Swat', ''),
(120, 'Takht-e-nusrati', ''),
(121, 'Tando Jahania', ''),
(122, 'Tandoadam', ''),
(123, 'Tandoalayar', ''),
(124, 'Tank', ''),
(125, 'Timergara', ''),
(126, 'Timergra', ''),
(127, 'Tobateksingh', ''),
(128, 'Topi', ''),
(129, 'Uch Sharif', ''),
(130, 'Vehari', ''),
(131, 'Wah Cantt', '');

-- --------------------------------------------------------

--
-- Table structure for table `complaint`
--

CREATE TABLE `complaint` (
  `id` int(11) NOT NULL,
  `name` text DEFAULT NULL,
  `contact_number` text DEFAULT NULL,
  `email` text DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city_ref_id` text DEFAULT NULL,
  `purchase_date` text DEFAULT NULL,
  `item_ref_id` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `complaint_number` text DEFAULT NULL,
  `technician_ref_id` text DEFAULT NULL,
  `assign_date` text DEFAULT NULL,
  `assign_time` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `before_trash_status` text DEFAULT NULL,
  `completed_status_desc` text DEFAULT NULL,
  `completed_date` text DEFAULT NULL,
  `completed_time` text DEFAULT NULL,
  `bill_document` text DEFAULT NULL,
  `bill_amount` text DEFAULT NULL,
  `payment_desc` text DEFAULT NULL,
  `closed_status_desc` text DEFAULT NULL,
  `closed_date` text DEFAULT NULL,
  `closed_time` text DEFAULT NULL,
  `insert_date` text DEFAULT NULL,
  `insert_time` text DEFAULT NULL,
  `created_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `complaint`
--

INSERT INTO `complaint` (`id`, `name`, `contact_number`, `email`, `address`, `city_ref_id`, `purchase_date`, `item_ref_id`, `description`, `complaint_number`, `technician_ref_id`, `assign_date`, `assign_time`, `status`, `before_trash_status`, `completed_status_desc`, `completed_date`, `completed_time`, `bill_document`, `bill_amount`, `payment_desc`, `closed_status_desc`, `closed_date`, `closed_time`, `insert_date`, `insert_time`, `created_by`) VALUES
(78, 'Maria bhabi', '+92 301 2122590', 'syedzohairatif@gmail.com', 'Block 17 gulshan e iqbal', '50', NULL, '23', 'Khizer AC is not working', '05-16-12050299', '15', '2019-05-16', '04:35:51 PM', 'closed', '', 'Bill was not given', '2020-05-06', '03:40:08 PM', '78_6e0ba_1769.pdf', '10800', '', NULL, '2020-05-06', '03:40:08 PM', '2019-05-16', '12:08:02 AM', ''),
(80, 'Nizam', '0300-2255615', 'dodoforfun@hotmail.com', 'C-189, Block 14, Gulistan-e-Jauhar Tajdar-e-Madina', '50', NULL, '23', NULL, '05-17-11055761', '15', '2019-05-17', '11:20:22 AM', 'closed', '', 'Bill was given by Farrukh', '2019-05-18', '03:52:35 PM', '80_a4c8d_1773.pdf', '5500', '', NULL, '2019-05-18', '03:52:35 PM', '2019-05-17', '11:19:57 AM', '1'),
(81, 'Master Tiles', '03343615344', 'shayan3211@hotmail.com', 'Ameer Khusro Road', '50', NULL, '23', 'AC Position needs to be changed', '05-17-11052794', '14', '2019-05-27', '05:03:41 PM', 'closed', '', '', '2020-05-06', '03:39:45 PM', '81_fb5c7_1790.pdf', '4500', '', NULL, '2020-05-06', '03:39:45 PM', '2019-05-17', '11:44:27 AM', '1'),
(82, 'Mr. Mushtaq', '03213891952', 'dodoforfun@hotmail.com', 'Flat No. 402, Al-Burhan Homes', '50', NULL, '23', 'Two AC Check', '05-18-02051014', '15', '2019-05-18', '03:49:16 PM', 'closed', '', '', '', '', '82_9f7df_1778.pdf', '6000', '', NULL, '2019-05-22', '11:50:01 AM', '2019-05-18', '02:27:10 PM', '1'),
(83, 'Amirdin Instruments', '34559673/34381615', 'dodoforfun@hotmail.com', 'Tariq Road, Karachi', '50', NULL, '23', 'AC Drain Clearing', '05-18-02055876', '15', '2019-05-18', '03:55:06 PM', 'closed', '', 'This is again lodged complaint, Bill will not be made', '2019-05-18', '03:59:05 PM', '83_f2562_1776.pdf', '0', '', NULL, '2019-05-18', '03:59:05 PM', '2019-05-18', '02:32:58 PM', '1'),
(84, 'SM Saleem Sahab', '34531525', 'dodoforfun@hotmail.com', 'Karsaz Road, Khi', '50', NULL, '23', NULL, '05-22-11054951', '14', '2019-05-23', '03:18:12 PM', 'closed', '', '', '2020-05-06', '11:21:59 AM', '84_55210_1798.pdf', '1000', '', NULL, '2020-05-06', '11:21:59 AM', '2019-05-22', '11:51:49 AM', '1'),
(85, 'Rashid Sahab', 'Dad has it', 'dodoforfun@hotmail.com', 'Block 18, Gulshan', '50', NULL, '23', 'Dawlance indoor unit brought', '05-22-11054484', '14', '2019-05-23', '03:36:27 PM', 'closed', '', '', '2019-05-23', '03:45:24 PM', '85_0d2ec_Zero Bill.pdf', '0', '', NULL, '2019-05-23', '03:45:24 PM', '2019-05-22', '11:53:44 AM', '1'),
(86, 'Sohaib', '03009295855', 'dodoforfun@hotmail.com', 'B-206, Block-N, North Nazimabad', '50', '2017-09-01T09:57:54.393Z', '23', 'AC no cooling', '05-22-02053983', '15', '2019-05-23', '03:07:33 PM', 'closed', '', '', '', '', '86_625fb_715.pdf', '1000', '', NULL, '2019-05-23', '03:17:03 PM', '2019-05-22', '02:58:39 PM', '1'),
(87, 'Shabbir Sb', '554544', 'dodoforfun@hotmail.com', 'Ask Dad', '50', NULL, '23', NULL, '05-22-05054631', '14', '2019-05-23', '03:18:28 PM', 'closed', '', '', '2020-05-06', '03:39:08 PM', '87_a1f56_1783.pdf', '1000', '', NULL, '2020-05-06', '03:39:08 PM', '2019-05-22', '05:12:46 PM', '1'),
(88, 'Mansoor Sb Blk-17', '65456454', 'dodoforfun@hotmail.com', 'Block-17, Gulshan-e-Iqbal', '50', NULL, '23', NULL, '05-22-05054386', '15', '2019-05-23', '03:35:34 PM', 'closed', '', '', '2019-05-27', '12:31:16 PM', '88_56b51_1784.pdf', '11500', 'Payment was received at home', NULL, '2019-05-27', '12:31:16 PM', '2019-05-22', '05:13:43 PM', '1'),
(89, 'Mrs. Faisal', '03333383993', 'dodoforfun@hotmail.com', 'House No. 5, Street No. 9, Falcon Complex', '50', NULL, '25', NULL, '05-23-03055248', '14', '2019-05-24', '02:25:03 PM', 'closed', '', '', '2019-05-24', '02:36:33 PM', '89_84d83_Zero Bill.pdf', '0', 'Fridge was alright', NULL, '2019-05-24', '02:36:33 PM', '2019-05-23', '03:06:52 PM', '1'),
(90, 'Omer Sahab', '34531525', 'dodoforfun@hotmail.com', 'MIMA, CAvish Court', '50', NULL, '23', NULL, '05-24-12053816', '14', '2019-05-24', '02:30:08 PM', 'closed', '', '', '2020-05-06', '03:41:53 PM', '90_bd3f6_1786.pdf', '600', '', NULL, '2020-05-06', '03:41:53 PM', '2019-05-24', '12:20:38 PM', '1'),
(91, 'Yousuf Azam', '03328264767', 'dodoforfun@hotmail.com', '35-A, Adamjee Nagar', '50', NULL, '23', NULL, '05-24-12051777', '16', '2019-05-24', '02:30:26 PM', 'closed', '', '', '', '', '91_14bd4_717.pdf', '1000', '', NULL, '2019-05-24', '04:33:27 PM', '2019-05-24', '12:55:17 PM', '1'),
(92, 'Shabbir Hazari', '03012179872', 'dodoforfun@hotmail.com', '46-A, Shabbirabad', '50', NULL, '23', 'AC Drain issue', '05-24-02053689', '16', '2019-05-24', '02:30:42 PM', 'closed', '', '', '2019-05-25', '04:03:14 PM', '92_2dbf5_1785.pdf', '1000', '', NULL, '2019-05-25', '04:03:14 PM', '2019-05-24', '02:24:36 PM', '1'),
(93, 'Salman Sb Amiruddin', '03458232678', 'dodoforfun@hotmail.com', '100/3 Khayaban-e-Rahat Phase 7', '50', NULL, '23', NULL, '05-24-02051019', '15', '2019-05-28', '12:04:06 PM', 'closed', '', '', '2020-05-06', '11:20:37 AM', '93_70aba_1780.pdf', '2600', '', NULL, '2020-05-06', '11:20:37 AM', '2019-05-24', '02:34:10 PM', '1'),
(94, 'Metchem', '34546044', 'usman@metchem.com.pk', 'Off-Shah/Faisal', '50', NULL, '23', NULL, '05-25-11055860', '14', '2019-05-30', '05:06:18 PM', 'closed', '', '', '2019-06-17', '07:12:14 PM', '94_d009b_Zero Bill.pdf', '0', '', NULL, '2019-06-17', '07:12:14 PM', '2019-05-25', '11:41:58 AM', '1'),
(95, 'Mrs. Faisal', '03333383993', 'dodoforfun@hotmail.com', 'House No. 5, Street 9, Falcon', '50', NULL, '25', NULL, '05-25-01054437', '14', '2019-05-25', '04:10:46 PM', 'closed', '', '', '2019-05-28', '12:07:04 PM', '95_de234_1791.pdf', '500', '', NULL, '2019-05-28', '12:07:04 PM', '2019-05-25', '01:44:44 PM', '1'),
(96, 'Shakeel siddiqui', '03332156040', 'dodoforfun@hotmail.com', 'Falcon, Karachi', '50', NULL, '23', 'AC was not working so he chnaged circuit breaker position whuch caused a small blast', '05-27-11051926', '14', '2019-05-27', '05:03:16 PM', 'closed', '', '', '2020-05-06', '11:21:08 AM', '96_8fb15_1792.pdf', '7200', '', NULL, '2020-05-06', '11:21:08 AM', '2019-05-27', '11:24:19 AM', '1'),
(97, 'Shahana Phuppo', '34973778', 'dodoforfun@hotmail.com', 'Gulshan, Karachi', '50', NULL, '23', NULL, '05-27-11054179', '14', '2019-05-28', '12:01:34 PM', 'trash', 'work in progress', NULL, '', '', NULL, '', '', NULL, '', '', '2019-05-27', '11:29:41 AM', '1'),
(98, 'Hussain Hazari', '03008256550', 'dodoforfun@hotmail.com', 'Shabbirabad', '50', NULL, '23', 'no cooling', '05-27-12050761', '15', '2019-05-30', '01:52:58 PM', 'trash', 'work in progress', NULL, '', '', NULL, '', '', NULL, '', '', '2019-05-27', '12:48:07 PM', '1'),
(99, 'Mrs. Tahir Tipu Sultan Road', '03002729524', 'dodoforfun@hotmail.com', 'House No. 20, Tipu Sultan Road', '50', NULL, '23', 'AC Service', '05-27-03053647', '16', '2019-05-28', '12:01:16 PM', 'closed', '', '', '', '', '99_83d4f_718.pdf', '1000', '', NULL, '2019-05-28', '03:45:20 PM', '2019-05-27', '03:57:36 PM', '1'),
(100, 'Mrs. Anwaar Karsaz', '03002108825', 'dodoforfun@hotmail.com', 'Karsaz Road, Khi', '50', NULL, '23', '2,3 AC checking', '05-30-02055568', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-05-30', '02:22:55 PM', '1'),
(104, 'Mansoor Sb JB Saeed', '35242616-21', NULL, 'Defense', '50', NULL, '23', NULL, '05-31-12051781', '14', '2019-06-11', '12:23:52 PM', 'closed', '', '', '2019-07-03', '12:02:50 PM', '104_e4e91_1814.pdf', '800', '', NULL, '2019-07-03', '12:02:50 PM', '2019-05-31', '12:41:17 PM', '1'),
(105, '46-Shabbirabad', '123', NULL, '46-Shabbirabad', '50', NULL, '23', NULL, '05-31-04050980', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-05-31', '04:45:09 PM', '1'),
(106, 'Mr. Iftikhar', '03000564900', NULL, 'Bridgeview Appartments', '50', NULL, '24', NULL, '06-03-03065534', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-03', '03:52:55 PM', '1'),
(107, 'Imaad', '03332165080', NULL, 'AFOHS', '50', NULL, '23', 'Imaad Sahab room AC is not cooling', '06-03-03060033', '15', '2019-06-04', '02:51:26 PM', 'closed', '', '', '2020-05-06', '11:20:16 AM', '107_9694f_1806.pdf', '2000', '', NULL, '2020-05-06', '11:20:16 AM', '2019-06-03', '03:59:00 PM', '1'),
(108, 'Naseem Sb AOHS', '34526400', NULL, 'AOHS', '50', NULL, '23', 'Drain problem', '06-04-11060943', '15', '2019-06-13', '11:56:58 AM', 'closed', '', '', '2020-05-06', '11:19:04 AM', '108_c48e3_1807.pdf', '600', '', NULL, '2020-05-06', '11:19:04 AM', '2019-06-04', '11:45:09 AM', '1'),
(109, 'Mustafa Hatim(Mustafa Jeevajee)', 'N/A', '', '55-A, Shabbirabad', '50', NULL, '23', 'AC chaltay chaltay trip kar raha hai', '06-04-11063059', '14', '2019-06-13', '12:17:51 PM', 'closed', '', '', '', '', '109_da4d1_726.pdf', '1500', '', NULL, '2019-06-13', '12:21:38 PM', '2019-06-04', '11:50:30 AM', '1'),
(110, 'Mustafa jeevajee', '123', 'dodoforfun@hotmail.com', '55-A, Shabbirabad', '50', NULL, '23', NULL, '06-08-12065929', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-08', '12:51:59 PM', ''),
(111, 'Mrs. Yousuf', '03328264767', '', 'Civic view Appt, block no. C-6, Appt #111 1st floor, Backside Hassan Square', '50', NULL, '23', 'AC Service\nAfter 4.00 pm\nAlso AC Check at 35-A, Adamjee Nagar', '06-10-11063999', '15', '2019-06-17', '04:09:59 PM', 'closed', '', '', '2020-05-06', '03:42:50 PM', '111_5fab6_1843.pdf', '2500', '', NULL, '2020-05-06', '03:42:50 PM', '2019-06-10', '11:32:39 AM', '1'),
(112, 'Shabbir Hazari', '03012179872', NULL, 'Shabbirabad', '50', NULL, '23', 'AC Drain', '06-10-11062857', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-10', '11:35:28 AM', '1'),
(113, 'Emaad Siddiqui Sb', '03332165080', '', 'AFOHS', '50', NULL, '23', 'AC Repair then shifting, Plaster of Paris Hole band', '06-10-12060492', '18', '2019-06-14', '12:36:46 PM', 'trash', 'work in progress', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-10', '12:07:04 PM', '1'),
(114, 'Naveed Anwar', '03022220516', NULL, 'PECHS Block 6', '50', NULL, '23', '2 AC Service\n1 AC trip kar raha hai', '06-10-12060999', '16', '2019-06-13', '12:48:15 PM', 'closed', '', '', '2020-05-06', '11:18:14 AM', '114_210f9_1816.pdf', '1500', '', NULL, '2020-05-06', '11:18:14 AM', '2019-06-10', '12:57:09 PM', '1'),
(115, 'MIMA Masjid', '34531525', NULL, 'Cavish Court', '50', NULL, '23', 'AC Service and checking', '06-11-12065350', '15', '2019-06-22', '06:59:05 PM', 'trash', 'work in progress', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-11', '12:19:53 PM', '1'),
(116, 'KnS', '34397906-7', NULL, 'off-Shahrah-e-Quaideen', '50', NULL, '23', 'Iqbal knows', '06-11-12061747', '14', '2019-06-17', '12:11:47 PM', 'closed', '', '', '2020-05-06', '11:17:49 AM', '116_6f1b3_1834.pdf', '3700', '', NULL, '2020-05-06', '11:17:49 AM', '2019-06-11', '12:26:17 PM', '1'),
(117, 'Spartan', '34920001-8', NULL, 'Shaheed-e-Millat Rd', '50', NULL, '23', NULL, '06-11-12064611', '16', '2019-06-11', '12:33:03 PM', 'trash', 'work in progress', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-11', '12:32:46 PM', '1'),
(118, 'Mansoor Sb Block-17', '34802157', NULL, 'Block 17, Gulshan-e-Iqbal', '50', NULL, '25', NULL, '06-11-01062571', '14', '2019-06-11', '01:01:24 PM', 'trash', 'work in progress', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-11', '01:00:25 PM', '1'),
(119, 'Kashan c.o. Shahzad', '03432970069', NULL, 'Office No. 104, Plot 11-F, Main Commercial Area, Mohd. Ali Co-operative Housing Society', '50', NULL, '23', NULL, '06-11-01060656', '14', '2019-06-13', '12:43:41 PM', 'closed', '', '', '', '', '119_3e641_1822.pdf', '6000', '', NULL, '2019-06-13', '12:44:46 PM', '2019-06-11', '01:50:06 PM', '1'),
(120, 'Baray abu', '03008295231', NULL, 'Faisal Tower', '50', NULL, '23', NULL, '06-11-02060570', '14', '2019-06-17', '07:10:40 PM', 'closed', '', '', '2020-05-06', '11:17:28 AM', '120_bb1e8_1871.pdf', '5000', '', NULL, '2020-05-06', '11:17:28 AM', '2019-06-11', '02:53:05 PM', '1'),
(121, 'Mrs. Khayyam Sb', '03452984910', '', 'karachi', '50', NULL, '23', 'AC Shifting\nMrs. Khayyam 03008226294', '06-11-05060837', '18', '2019-06-14', '12:33:06 PM', 'trash', 'completed', '', '2019-06-22', '07:05:49 PM', '121_26750_1812.pdf', '', '', NULL, '', '', '2019-06-11', '05:21:08 PM', '1'),
(122, 'Sardar Aijaz', '0300-3473910', NULL, 'Clifton', '50', NULL, '23', 'Circuit was repaired', '06-11-06062214', '15', '2019-06-11', '06:30:40 PM', 'closed', '', '', '2020-05-06', '11:16:31 AM', '122_e07cf_1821.pdf', '3000', '', NULL, '2020-05-06', '11:16:31 AM', '2019-06-11', '06:30:22 PM', '1'),
(123, 'Jb Saeed (Mr. Mansoor)', '35242616-21', NULL, 'Defense', '50', NULL, '23', 'Ground Floor AC not working', '06-12-12064717', '14', '2019-06-22', '07:03:14 PM', 'closed', '', '', '2020-05-06', '11:14:56 AM', '123_193bf_1833.pdf', '1000', '', NULL, '2020-05-06', '11:14:56 AM', '2019-06-12', '12:57:47 PM', '1'),
(124, 'Quaid', '03342660353', 'dodoforfun@hotmail.com', '37-A', '50', NULL, '23', 'No cooling', '06-12-04060857', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-12', '04:20:08 PM', ''),
(125, 'Irfan Metchem', '123', NULL, 'Off-Shah/Faisal', '50', NULL, '23', 'Kabhi on, off ho raha hai', '06-12-05062697', '15', '2019-06-21', '05:14:34 PM', 'closed', '', '', '2020-05-06', '11:14:31 AM', '125_60ce1_1876.pdf', '1500', '', NULL, '2020-05-06', '11:14:31 AM', '2019-06-12', '05:15:26 PM', '1'),
(126, 'Zahid Stillmans', '123', NULL, 'Defense', '50', NULL, '23', '2 AC Complaint', '06-12-06064582', '15', '2019-06-13', '07:01:18 PM', 'closed', '', '', '2020-05-06', '11:13:23 AM', '126_0e426_1828.pdf', '3000', '', NULL, '2020-05-06', '11:13:23 AM', '2019-06-12', '06:40:45 PM', '1'),
(127, 'Tri star', '123', NULL, 'Parsa Tower', '50', NULL, '23', 'AC no cooling, Dawlance AC', '06-12-06065236', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-12', '06:49:52 PM', '1'),
(128, 'Mrs. Tahir', '03002729524', NULL, '20, Tipu Sultan Road', '50', NULL, '23', 'inverter AC, which was serviced, cools for some 30 min to 1 hr, then no cooling', '06-13-02062661', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-13', '02:24:26 PM', '1'),
(129, 'Nadeem uncle(Roomi Aunty)', '03008288262', NULL, 'Defense', '50', NULL, '24', 'Fridge Service', '06-13-02064858', '18', '2019-06-13', '02:45:13 PM', 'trash', 'work in progress', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-13', '02:43:48 PM', '1'),
(130, 'Mrs. Nadeem', '123', NULL, 'KDA Scheme # 1, ', '50', NULL, '23', '1 AC Drain Problem\n2 AC no cooling', '06-13-06064889', '15', '2019-06-17', '04:09:44 PM', 'closed', '', '', '2020-05-06', '11:12:21 AM', '130_163b0_1838.pdf', '2100', '', NULL, '2020-05-06', '11:12:21 AM', '2019-06-13', '06:59:48 PM', '1'),
(131, 'Shabbir Hazari', '03333599551', NULL, 'Shabbirabad', '50', NULL, '23', 'no cooling in AC', '06-14-04062299', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-14', '04:37:22 PM', '1'),
(132, 'Spartan', '123', NULL, 'shaheed-e-Millat Road', '50', NULL, '23', 'no cooling in AC', '06-14-05064015', '15', '2019-06-17', '12:13:50 PM', 'closed', '', '', '2019-07-06', '11:56:23 AM', '132_b5e0a_1840.pdf', '1000', '', NULL, '2019-07-06', '11:56:23 AM', '2019-06-14', '05:07:40 PM', '1'),
(133, 'Anwar Kashif Sahab', '03008230093', NULL, 'B-149/1, Block 18, Gulshan-e-Iqbal,', '50', NULL, '23', 'AC, checking and service', '06-15-12061629', '15', '2019-06-17', '12:13:36 PM', 'closed', '', '', '2020-05-06', '11:10:36 AM', '133_83482_1841.pdf', '94000', '', NULL, '2020-05-06', '11:10:36 AM', '2019-06-15', '12:43:16 PM', '1'),
(134, 'Asad Ahmad', ' ', NULL, '21 DMCHS', '50', NULL, '23', 'Imran Sb lodged complaint. AC is not working', '06-17-05062721', '14', '2019-06-18', '12:37:54 PM', 'closed', '', '', '', '', '134_52a7d_1835.pdf', '3000', '', NULL, '2019-06-22', '07:10:59 PM', '2019-06-17', '05:16:27 PM', '1'),
(135, 'Irfan-Marketing Centre', '34523240', NULL, 'Marketing Centre,Amber Estate', '50', NULL, '23', 'AC no cooling', '06-18-01064893', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-18', '01:58:48 PM', '1'),
(136, 'A. Majeed MIMA', '34531527', NULL, 'Cavish Court', '50', NULL, '23', 'SM Jameel Sb\nMasjid.\nCash room', '06-19-01061779', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-19', '01:11:17 PM', '1'),
(137, 'Ahmad Shabbir', '03003774141', NULL, 'C-23, KDA Scheme # 1', '50', NULL, '23', 'AC Drain Problem', '06-21-05063995', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-21', '05:12:39 PM', '1'),
(138, 'Rashid Sb', '03212023652', NULL, 'B-25, Block 18', '50', NULL, '23', 'AC- no cooling', '06-22-06062543', '14', '2019-06-24', '03:23:56 PM', 'trash', 'work in progress', NULL, '', '', NULL, '', '', NULL, '', '', '2019-06-22', '06:26:25 PM', '1'),
(139, 'Jb Saeed (Mr. Mansoor)', '35242616', NULL, 'Defense', '50', NULL, '23', 'sheet dismantling marking of Ground floor for new AC', '07-01-12075234', '14', '2019-07-03', '12:03:10 PM', 'closed', '', '', '2020-05-06', '11:09:15 AM', '139_fe0cb_1879.pdf', '16000', '', NULL, '2020-05-06', '11:09:15 AM', '2019-07-01', '12:28:52 PM', '1'),
(140, 'Naseem Sb AOHS-Home', '123', NULL, 'AOHS', '50', NULL, '23', '2 AC check', '07-03-11070734', '14', '2019-07-06', '11:51:59 AM', 'closed', '', '', '', '', '140_704ca_1888.pdf', '17000', '', NULL, '2019-07-25', '02:56:13 PM', '2019-07-03', '11:53:07 AM', '1'),
(141, 'Amir', 'Talib(Contractor) 03343081700, Amir 03212802037', '', 'mian mohd. rafi road sey syedna ismail road. House no. 271(Left wala gate)', '50', NULL, '23', 'AC piping work', '07-03-11070246', '14', '2019-07-06', '11:52:19 AM', 'closed', '', '', '2020-05-06', '11:08:33 AM', '141_30b01_1905.pdf', '10000', '', NULL, '2020-05-06', '11:08:33 AM', '2019-07-03', '11:59:02 AM', '1'),
(142, 'Shakeel Siddiqui', '123', NULL, 'AOHS', '50', NULL, '24', NULL, '07-10-11075222', '14', '2019-07-23', '11:57:53 AM', 'closed', '', '', '', '', '142_52f15_1923.pdf', '1000', 'it was adjusted in amount payable', NULL, '2019-07-23', '11:58:57 AM', '2019-07-10', '11:29:52 AM', '1'),
(143, 'Zulfiqar ', 'Khurram 03452085880', NULL, 'G-8, Dolmen Height,opp Hill Park', '50', NULL, '23', NULL, '07-10-11072524', '18', '2019-07-23', '11:59:39 AM', 'trash', 'work in progress', NULL, '', '', NULL, '', '', NULL, '', '', '2019-07-10', '11:54:25 AM', '1'),
(144, 'Farhat Saeed', '03332107153', '', 'R-195, Block 18, Samanabad Federal B. Area, near Mazedar Haleem', '50', NULL, 'other', 'Stove complaint-Knobs are hard to move', '07-10-11074280', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-07-10', '11:58:42 AM', '1'),
(145, 'Qaizar Hussain', '0334-2465752', NULL, 'Flat no. 504, Anum Pride Block-A', '50', NULL, '24', 'no cooling', '07-13-11072129', '18', '2019-07-15', '06:54:22 PM', 'trash', 'work in progress', NULL, '', '', NULL, '', '', NULL, '', '', '2019-07-13', '11:51:21 AM', '1'),
(146, 'Hafeez', '0305-3619153', NULL, 'Qayyuumabad D-Area, Makaan no. 52', '50', NULL, '24', 'Fridge not working but Freezer working', '07-17-04070943', '18', '2019-07-23', '11:49:41 AM', 'closed', '', '', '', '', '146_544fd_1928.pdf', '3000', 'Rs. 500 Balance', NULL, '2019-07-25', '02:59:41 PM', '2019-07-17', '04:09:09 PM', '1'),
(147, 'KnS', '123', NULL, 'off-Shahrah-e-Quaideen', '50', NULL, '23', 'AC Checking', '07-18-12070039', '14', '2019-07-22', '12:39:27 PM', 'closed', '', '', '2020-05-06', '11:18:41 AM', '147_e6e0a_1916.pdf', '6400', '', NULL, '2020-05-06', '11:18:41 AM', '2019-07-18', '12:50:00 PM', '1'),
(148, 'Ali Faizan ', 'see business card', NULL, 'neighbourhood', '50', NULL, '23', NULL, '07-22-07070475', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-07-22', '07:12:04 PM', '1'),
(149, 'Mrs. Yousuf', '03342963780', NULL, 'Plot-45, abdul sattar churi wala, near ideal bakery--/gol masjid, Block 7/8, Khi memon', '50', NULL, '23', '2 AC shifting(they will come)', '07-23-03074572', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-07-23', '03:02:45 PM', '1'),
(150, 'Shabbir Hazari', '123', NULL, '46-A, Shabbirabad', '50', NULL, '23', 'AC, low cooling', '07-24-11073628', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-07-24', '11:59:36 AM', '1'),
(151, 'N/A', '03313518053', NULL, '47-A, Syed Abdali Road', '50', NULL, 'other', 'water dispenser', '07-24-06073777', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-07-24', '06:38:37 PM', '1'),
(152, 'Mr. Akbar Ali', '0336-2278362', NULL, 'N/A', '50', '2014-08-06T06:49:16.932Z', 'other', 'Water Dispenser', '08-06-11085312', NULL, '', '', 'trash', 'received', NULL, '', '', NULL, '', '', NULL, '', '', '2019-08-06', '11:49:53 AM', '1'),
(154, 'Imaad S/o. Shakeel Siddiqui', '123', NULL, 'AOHS', '50', NULL, '23', NULL, '09-11-05092975', '14', '2019-09-11', '05:24:05 PM', 'closed', NULL, '', '2020-05-06', '11:21:31 AM', '154_ce4fb_1988.pdf', '7200', '', NULL, '2020-05-06', '11:21:31 AM', '2019-09-11', '05:23:29 PM', '1'),
(155, 'Mrs. Asif PTA', '03002004440', NULL, 'Defense', '50', NULL, '23', 'Mrs. Asif Mother AC - no cooling\nMrs. Asif Dismantled AC install', '09-11-07093434', '14', '2019-09-16', '12:04:55 PM', 'closed', NULL, '', '2020-05-06', '11:19:28 AM', '155_10f57_1990.pdf', '6000', '', NULL, '2020-05-06', '11:19:28 AM', '2019-09-11', '07:18:34 PM', '1'),
(156, 'Mazhar Sb', '123', NULL, 'Block 17 Gulshan', '50', NULL, '23', NULL, '09-16-12091835', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2019-09-16', '12:08:18 PM', '1'),
(157, 'Tipu Sultan Hall', '123', NULL, 'Banglore Town', '50', NULL, 'other', 'Electric Water Cooler', '11-02-04114177', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2019-11-02', '04:56:41 PM', '1'),
(158, 'Naveed Anwar Iqra School', '34543505', NULL, '21-B', '50', NULL, '24', 'Room Fridge', '11-27-12113010', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2019-11-27', '12:01:30 PM', '1'),
(159, 'Badar Sahab', '123', NULL, 'Block 18 Gulshan-e-Iqbal Karachi', '50', NULL, '24', 'Room Fridge', '11-27-12115818', '15', '2019-11-27', '12:03:15 PM', 'trash', 'completed', '', '2019-11-27', '06:26:24 PM', '159_5b353_2076.pdf', '', '', NULL, NULL, NULL, '2019-11-27', '12:02:58 PM', '1'),
(160, 'unknown', '03112049153', '', '79-E, Block 6, PECHS, near Masjid-e-Ayesha', '50', NULL, 'other', 'Geyser', '12-04-12124086', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2019-12-04', '12:43:40 PM', '1'),
(161, 'Naveena Home', '123', NULL, 'Defense', '50', NULL, '23', 'The AC in which valve was changed', '12-06-12123575', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2019-12-06', '12:17:35 PM', '1'),
(162, 'Zohair', '123', NULL, 'Flat No.9, Lacewala Manzil', '50', NULL, 'other', 'Geyser- Send on monday', '12-14-02121088', '17', '2019-12-30', '12:20:20 PM', 'closed', NULL, '', '2019-12-30', '12:24:04 PM', '162_cb85e_751.pdf', '700', '', NULL, '2019-12-30', '12:24:04 PM', '2019-12-14', '02:14:10 PM', '1'),
(163, 'ITC', '123', NULL, 'shahrah-e-Faisal', '50', NULL, '23', 'All ACs including plant', '12-14-02121574', '14', '2019-12-30', '12:18:37 PM', 'closed', NULL, '', '2020-05-06', '03:44:10 PM', '163_867d9_2093.pdf', '6000', '', NULL, '2020-05-06', '03:44:10 PM', '2019-12-14', '02:16:15 PM', '1'),
(164, 'Ladies', '0310-2135166', NULL, 'R-10, Block-9, Khi Adminstration', '50', NULL, 'other', 'Washing machine-Call before sending', '01-01-12012670', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-01-01', '12:37:26 PM', '1'),
(165, 'REHANA KHALIQ', '123', 'syedzohairatif@gmail.com', 'B-175, Block 18, Gulshan-e-Iqbal', '50', NULL, '23', NULL, '02-18-12022252', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-02-18', '12:25:22 PM', ''),
(166, 'Mrs. Danish', '03018206969', NULL, '20-DMCHS', '50', NULL, '23', 'AC Service', '03-11-11030093', '14', '2020-03-16', '12:59:30 PM', 'closed', NULL, '', '2020-05-06', '11:07:13 AM', '166_2b4dd_2170.pdf', '13000', '', NULL, '2020-05-06', '11:07:13 AM', '2020-03-11', '11:32:00 AM', '1'),
(167, 'Mushtaq Sb', 'N/A', NULL, '402', '50', NULL, '23', 'AC Checking', '03-16-04032885', '14', '2020-03-16', '06:29:24 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-03-16', '04:55:28 PM', '1'),
(168, 'Zain Sb', 'N/A', NULL, 'AOHS', '50', NULL, '23', 'AC Checking\nSend on 17-Mar at 11:30 am', '03-16-04031195', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-03-16', '04:57:11 PM', '1'),
(169, 'Tri star industries', 'N/A', NULL, 'SITE', '50', NULL, '23', 'AC Gas charging\nAC Circuit repair', '03-16-06034274', '15', '2020-03-16', '06:29:34 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-03-16', '06:28:42 PM', '1'),
(170, 'Shabbir Sb', '-', NULL, 'KDA', '50', NULL, '23', '1 AC brought for repair', '03-18-05031583', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-03-18', '05:19:15 PM', '1'),
(171, 'Iqbal s/o. Alvi Sb', '0333-3223177', NULL, '-', '50', NULL, '23', 'AC gas unlock', '03-18-05030688', '15', '2020-03-19', '11:53:20 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-03-18', '05:24:06 PM', '1'),
(172, 'Metchem', '123', NULL, 'Off-Shah/Faisal', '50', NULL, '23', 'AC Shifting from Quaid Sb to Saleem Sb', '03-21-12031234', '14', '2020-04-27', '11:17:17 AM', 'closed', '', '', '2020-05-28', '05:20:29 PM', '172_cc495_2200.pdf', '5500', '', NULL, '2020-05-28', '05:20:29 PM', '2020-03-21', '12:08:12 PM', '1'),
(173, 'Naseem Sb AOHS-Home', '123', NULL, 'AOHS', '50', NULL, '23', 'AC shifting', '03-21-12033341', '15', '2020-03-21', '12:39:57 PM', 'closed', NULL, '', '2020-05-06', '04:22:43 PM', '173_92fdf_2181.pdf', '10000', '', NULL, '2020-05-06', '04:22:43 PM', '2020-03-21', '12:39:33 PM', '1'),
(174, 'Naseem Sb Daughter', '03332350997', NULL, '131-Bahadur yar Jhang Society', '50', NULL, '23', NULL, '04-13-12044944', '15', '2020-04-13', '12:03:06 PM', 'closed', NULL, 'Gas was charged', '2020-05-06', '10:58:38 AM', '174_31fae_2181.pdf', '3000', '', NULL, '2020-05-06', '10:58:38 AM', '2020-04-13', '12:02:49 PM', '1'),
(175, 'Imran c.o. Wajiha phuppo class fellow', '03351233972', NULL, '162-B-1, Block 3, PECHS, Sir Syed Road, Margalla Motors ki line main', '50', NULL, '23', 'AC Shifting', '04-13-02041916', '15', '2020-04-14', '02:35:40 PM', 'closed', NULL, '', '2020-04-16', '12:09:22 PM', '175_2f768_763.pdf', '5000', '', NULL, '2020-04-16', '12:09:22 PM', '2020-04-13', '02:03:19 PM', '1'),
(176, 'Shahzad bhai nei gulshan', '123', NULL, 'Gulshan', '50', NULL, '23', 'Ac check', '04-13-07041227', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-04-13', '07:30:12 PM', ''),
(177, 'Shahzad bhai nei gulshan', '123', NULL, 'Gulshan', '50', NULL, '23', 'Ac check', '04-13-07043781', '14', '2020-04-16', '11:56:10 AM', 'completed', NULL, '', '2020-05-06', '04:28:41 PM', '177_f51ce_2202.pdf', '', '', NULL, NULL, NULL, '2020-04-13', '07:30:37 PM', ''),
(178, 'Shireen Baji', '03352451889', NULL, 'R-11, Row C, Block 2, Gulshan-e-Kaneez Fatma Society', '50', NULL, '23', 'AC is not cooling', '04-20-12042433', '15', '2020-04-21', '01:03:20 PM', 'closed', NULL, '', NULL, NULL, '178_a4af0_765.pdf', '500', '', NULL, '2020-04-25', '11:47:11 AM', '2020-04-20', '12:28:24 PM', '1'),
(179, 'Anwar Kashif Sahab', '03008230093', NULL, 'Block 18 Gulshan-e-Iqbal Karachi', '50', NULL, '23', 'Drain leak repairing\nAC cooling issue', '04-20-01043988', '14', '2020-04-25', '11:48:46 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-04-20', '01:11:39 PM', '1'),
(180, 'Tasneem Hazari', '03219266652', NULL, '24- shabbirabad ground floor', '50', NULL, '24', NULL, '04-23-12042328', '15', '2020-04-28', '01:34:11 PM', 'trash', 'completed', '', '2020-05-03', '12:52:19 PM', '180_0efd1_Zero Bill.pdf', '0', '', NULL, NULL, NULL, '2020-04-23', '12:42:23 PM', ''),
(181, 'Nadeem sb h/o roomi aunty', '123', NULL, 'Defense', '50', NULL, '23', NULL, '04-23-02041217', '15', '2020-04-25', '11:49:11 AM', 'closed', NULL, '', '2020-09-17', '12:37:12 PM', '181_514be_2198.pdf', '5500', '', NULL, '2020-09-17', '12:37:12 PM', '2020-04-23', '02:44:12 PM', ''),
(182, 'Mrs. Tahir', '03002729524', NULL, 'Tipu Sultan Road', '50', NULL, '23', 'AC check', '04-25-11044788', '16', '2020-04-27', '06:33:56 AM', 'closed', NULL, '', NULL, NULL, '182_711c1_visit charges.pdf', '500', '', NULL, '2020-04-27', '06:36:32 AM', '2020-04-25', '11:34:47 AM', '1'),
(183, 'Salman Sb', '123', NULL, 'Defense, Kh-Rahat', '50', NULL, 'other', '-Dispenser\n-AC for repair\n', '04-27-06042863', '14', '2020-04-27', '06:38:03 AM', 'closed', NULL, '', '2020-05-10', '02:29:01 AM', '183_52890_Zero Bill.pdf', '0', '', NULL, '2020-05-10', '02:29:01 AM', '2020-04-27', '06:33:28 AM', '1'),
(184, 'Shahid Sb Techno Geyser', '03333279088', NULL, 'N/A', '50', NULL, '23', '2 AC check', '04-27-12043465', '14', '2020-04-28', '01:33:42 PM', 'closed', NULL, '', NULL, NULL, '184_5aac8_2220.pdf', '5500', '', NULL, '2020-05-09', '02:54:33 PM', '2020-04-27', '12:28:34 PM', '1'),
(185, 'Yousuf Sb', '0300-2339652', NULL, 'D-4, Moona PLaza', '50', NULL, '23', NULL, '04-27-12045337', '14', '2020-04-27', '01:33:00 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-04-27', '12:45:53 PM', '1'),
(186, 'Dadoo bhai', '03142384078', NULL, '-', '50', NULL, '24', 'Check warranty date', '05-03-11054276', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-03', '11:27:42 AM', '1'),
(187, 'Shabbir Hazari', '123', NULL, '46-A shabbirabad', '50', NULL, '23', 'Gaba National AC', '05-03-12051240', '14', '2020-05-04', '11:24:49 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-03', '12:48:12 PM', '1'),
(188, 'Farhan Sb', '0336-1808001', NULL, '52/II, 21st street, khayaban-e-Mujahid', '50', '2020-04-04T07:50:55.284Z', '23', 'Damaged plastic received', '05-03-12052293', '19', '2020-05-06', '04:41:38 PM', 'closed', NULL, '', '2020-06-01', '02:15:49 PM', '188_1bfac_Zero Bill.pdf', '0', '', NULL, '2020-06-01', '02:15:49 PM', '2020-05-03', '12:51:22 PM', '1'),
(189, 'Shireen Baji', '123', NULL, 'Kaneez Fatma society', '50', NULL, '23', 'Gas Filling', '05-03-11055718', '16', '2020-05-06', '10:45:11 AM', 'closed', NULL, '', NULL, NULL, '189_90279_771.pdf', '2200', '', NULL, '2020-05-06', '10:47:21 AM', '2020-05-03', '11:45:57 PM', '1'),
(190, 'Mustafa Hatim(Mustafa Jeevajee)', '123', NULL, ';iyguyf', '50', NULL, '23', 'AC gas filling', '05-03-11050165', '14', '2020-05-04', '10:59:28 AM', 'closed', NULL, '', '2020-05-06', '04:23:15 PM', '190_e0a17_2208.pdf', '3000', '', NULL, '2020-05-06', '04:23:15 PM', '2020-05-03', '11:48:01 PM', '1'),
(191, 'Shahbaz khan', '0331-8469414', NULL, 'mehran highway', '50', NULL, '23', 'AC repair and sale', '05-04-05055428', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-04', '05:58:54 AM', '1'),
(192, 'sacasc', '5156415', NULL, 'asfaf', '37', NULL, '24', 'awdwf', '05-04-08055516', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-04', '08:07:55 AM', ''),
(193, 'Haris', '03060821459', NULL, 'North Karachi', '50', NULL, '23', 'My AC is giving no cooling\n', '05-04-08055171', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-04', '08:11:51 AM', ''),
(194, 'xaxa', '1651651', NULL, 'kaxmkn', '116', NULL, '25', 'axasxcacx', '05-04-08055336', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-04', '08:13:53 AM', ''),
(195, 'Syed Haris Ul Hassan', '03060821459', 'harishassanaptech@gmail.com', 'House No. R 247 1st Floor Sector 9 North Karachi Near Baradari Or Babul Islam Masjid', '50', '2020-05-01T09:15:41.928Z', '23', 'test message', '05-04-02052269', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-04', '02:17:22 PM', ''),
(196, 'Syed Haris Ul Hassan', '03060821459', 'harishassanaptech@gmail.com', 'House No. R 247 1st Floor Sector 9 North Karachi Near Baradari Or Babul Islam Masjid', '50', '2020-05-01T09:15:41.928Z', '24', 'test message', '05-04-02054782', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-04', '02:17:47 PM', ''),
(197, 'Syed Haris Ul Hassan', '03060821459', 'harishassanaptech@gmail.com', 'House No. R 247 1st Floor Sector 9 North Karachi Near Baradari Or Babul Islam Masjid', '50', '2020-05-01T09:15:41.928Z', '24', 'test message', '05-04-02055263', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-04', '02:17:52 PM', ''),
(198, 'Syed Haris Ul Hassan', '03060821459', 'harishassanaptech@gmail.com', 'House No. R 247 1st Floor Sector 9 North Karachi Near Baradari Or Babul Islam Masjid', '50', '2020-05-01T09:15:41.928Z', '24', 'test message', '05-04-02055639', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-04', '02:17:56 PM', ''),
(199, 'Syed Haris Ul Hassan', '03060821459', 'harishassanaptech@gmail.com', 'House No. R 247 1st Floor Sector 9 North Karachi Near Baradari Or Babul Islam Masjid', '50', '2020-05-01T09:15:41.928Z', '24', 'test message', '05-04-02055247', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-04', '02:40:52 PM', ''),
(200, 'Kashif Fazal', '03152048416', 'kashiffazal99@gmail.com', 'Karachi, Sindh', '50', '2020-05-04T20:42:24.088Z', '27', 'This is demo complaint', '05-05-02051932', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-05', '02:08:19 AM', ''),
(201, 'Kashif Fazal 33', '03152048416', 'kashiffazal99@gmail.com', 'Karachi, Sindh', '2', '2020-05-05T00:46:37.246Z', '26', 'asasdasd', '05-05-05054780', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-05', '05:46:47 AM', '1'),
(202, 'Mrs. Khursheed', '123', NULL, '25-Tipu Sultan Road', '50', NULL, '23', 'AC SERVICE', '05-05-10051417', '15', '2020-05-05', '10:23:27 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-05', '10:23:14 AM', '1'),
(203, 'Abdus Samad', '123', NULL, 'House no.  25  -     Tipu Sultan Road', '50', NULL, '23', 'AC check', '05-05-10051474', '15', '2020-05-05', '10:35:30 AM', 'closed', NULL, '', NULL, NULL, '203_fd474_770.pdf', '800', '', NULL, '2020-05-06', '10:43:21 AM', '2020-05-05', '10:34:14 AM', '1'),
(204, 'Mrs. Khursheed', '0300-2375580', NULL, 'Ocean point', '50', NULL, '23', 'AC Check', '05-05-10050376', '15', '2020-05-05', '10:35:22 AM', 'closed', NULL, '', NULL, NULL, '204_20625_visit charges.pdf', '500', '', NULL, '2020-05-06', '10:44:47 AM', '2020-05-05', '10:35:03 AM', '1'),
(205, 'Rehan Sb', '123', NULL, 'Defense', '50', NULL, '23', '', '05-05-11054743', '15', '2020-05-06', '10:48:16 AM', 'closed', NULL, '', '2020-05-18', '04:34:32 PM', '205_e0e91_2215.pdf', '7000', '', NULL, '2020-05-18', '04:34:32 PM', '2020-05-05', '11:05:47 AM', '1'),
(206, 's.o. Iqbal', '123', NULL, 'Jameel bakery backside', '50', NULL, '23', 'AC and Geyser', '05-05-11054146', '15', '2020-05-06', '03:08:31 PM', 'closed', NULL, '', NULL, NULL, '206_69b52_772.pdf', '300', '', NULL, '2020-05-06', '04:30:50 PM', '2020-05-05', '11:06:41 AM', '1'),
(207, 'Nusrat Aunty', '0334-1223304', NULL, 'backside of our house', '50', NULL, '23', '2 AC SERVICE', '05-05-01054565', '16', '2020-05-06', '10:47:33 AM', 'closed', NULL, '', NULL, NULL, '207_a19b1_2221.pdf', '7600', '', NULL, '2020-05-10', '02:27:41 AM', '2020-05-05', '01:42:45 PM', '1'),
(208, 'Zafar Sb', '0300-8274338', NULL, 'Sharfabad', '50', NULL, '23', 'AC installation', '05-05-01055396', '14', '2020-05-06', '10:53:12 AM', 'closed', NULL, '', NULL, NULL, '208_81d55_769.pdf', '43000', '', NULL, '2020-05-06', '10:54:35 AM', '2020-05-05', '01:58:53 PM', '1'),
(209, 'Naveena Home', '123', NULL, 'Defense', '50', NULL, '23', NULL, '05-06-10055474', '14', '2020-05-06', '12:55:39 PM', 'closed', NULL, '', '2020-09-17', '12:36:26 PM', '209_6bb5c_2214.pdf', '800', '', NULL, '2020-09-17', '12:36:26 PM', '2020-05-06', '10:48:54 AM', '1'),
(210, 'Shahid Sb Techno Geyser', '03333279088', NULL, 'tech know', '50', NULL, '23', 'Ac remote setting', '05-06-12050969', '16', '2020-05-07', '04:28:03 PM', 'closed', NULL, '', NULL, NULL, '210_d49a2_2220.pdf', '5500', '', NULL, '2020-05-08', '08:59:01 AM', '2020-05-06', '12:05:09 PM', '1'),
(211, 'Fayyaz Sb office, Tipu Hall', '123', NULL, 'Tipu sultan Hall, Sh/Faisal', '50', NULL, '23', 'AC service Fayyaz Sb office\nAC service Tipu Sultan Hall', '05-06-01050369', '15', '2020-05-07', '04:27:51 PM', 'closed', NULL, '', NULL, NULL, '211_68a33_2217.pdf', '1800', '', NULL, '2020-05-12', '11:05:57 AM', '2020-05-06', '01:20:03 PM', '1'),
(212, 'Yousuf ', '123', NULL, 'D-4 Moona Plaza', '50', NULL, '23', 'AC service', '05-06-01051243', '15', '2020-05-06', '04:42:35 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-06', '01:22:12 PM', '1'),
(213, 'Asif Abdul kAreem sb', '03218218972', NULL, 'Block 18 Gulshan-e-Iqbal Karachi', '50', NULL, '23', '2 AC circuit fault perhaps', '05-06-04054879', '15', '2020-05-09', '02:04:35 PM', 'closed', NULL, '', '2020-05-13', '12:31:12 PM', '213_89481_2218.pdf', '5000', '', NULL, '2020-05-13', '12:31:12 PM', '2020-05-06', '04:32:48 PM', '1'),
(214, 'Agha Fidaullah (online)', '0300-2149355', NULL, 'G-21/11, Amlani Townhouses, opposite afghan carpet, block-8, clifton', '50', NULL, '23', '3 AC Checking', '05-07-10055690', '15', '2020-05-18', '04:45:01 PM', 'closed', NULL, '', NULL, NULL, '214_a7b35_2233.pdf', '7000', '', NULL, '2020-05-20', '05:11:31 PM', '2020-05-07', '10:28:56 AM', '1'),
(215, 'Erum nei', '123', NULL, 'Block-18, Gulshan-e-Iqbal, Karachi', '50', NULL, '23', 'LG AC complaint', '05-09-10054821', '15', '2020-05-10', '02:23:13 AM', 'closed', NULL, '', NULL, NULL, '215_c1291_774.pdf', '4000', '', NULL, '2020-05-18', '10:49:21 AM', '2020-05-09', '10:35:48 AM', '1'),
(216, 'Aftab Ahmad Opal', '123', NULL, 'E-192, near Iqra university', '50', NULL, '23', 'AC instalation', '05-09-11050833', '14', '2020-05-09', '01:53:42 PM', 'closed', NULL, '', NULL, NULL, '216_bc327_2222.pdf', '20000', '', NULL, '2020-05-10', '02:25:38 AM', '2020-05-09', '11:08:08 AM', '1'),
(217, 'Rehan Sb', '123', NULL, 'Defense', '50', NULL, '23', 'Ask Iqbal for making bill', '05-09-12051880', '14', '2020-05-09', '12:19:30 PM', 'closed', NULL, '', '2020-05-18', '04:32:09 PM', '217_2a271_2215.pdf', '11000', '', NULL, '2020-05-18', '04:32:09 PM', '2020-05-09', '12:19:18 PM', '1'),
(218, 'Tauseef uncle', '34986042', NULL, 'gulshan', '50', NULL, '23', 'AC wire issue', '05-10-11053575', '15', '2020-05-11', '11:31:41 AM', 'completed', NULL, '', '2020-05-12', '11:04:50 AM', '218_d5a0b_2225.pdf', '', '', NULL, NULL, NULL, '2020-05-10', '11:10:35 PM', '1'),
(219, 'Hussain Hazari', '123', '', 'Banglore Town', '50', NULL, '28', 'Dispenser repair\nsend Farrukh', '05-10-11053988', '16', '2020-05-12', '11:51:22 AM', 'completed', NULL, '', '2020-07-01', '05:10:50 PM', '219_56c45_1037,1038-merged.pdf', '', '', NULL, NULL, NULL, '2020-05-10', '11:37:39 PM', '1'),
(220, 'Salman Sb', '123', NULL, 'Defense, Kh-Rahat', '50', NULL, 'other', 'AC Circuit repair\nDispenser delivery', '05-11-10052121', '15', '2020-05-18', '10:51:07 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-11', '10:37:21 AM', '1'),
(221, 'Maria Bhabi', '123', NULL, 'Block 17 Gulshan', '50', NULL, '23', 'ac remote complaints', '05-11-10054863', '15', '2020-05-12', '10:41:42 AM', 'closed', NULL, '', NULL, NULL, '221_5b9b1_773.pdf', '500', '', NULL, '2020-05-12', '10:58:35 AM', '2020-05-11', '10:53:48 AM', '1'),
(222, 'SM Saleem Sahab', '123', NULL, 'Karsaz Road, Khi', '50', NULL, '23', 'AC CHECKING', '05-11-11054612', '15', '2020-05-12', '11:46:40 AM', 'closed', NULL, '', '2020-08-13', '03:07:32 PM', '222_6b4f3_2224.pdf', '3500', '', NULL, '2020-08-13', '03:07:32 PM', '2020-05-11', '11:53:46 AM', '1'),
(223, 'Aftab Ahmad Opal', '123', NULL, 'iqra uni', '50', NULL, '23', 'H-3 error after some time', '05-11-11053883', '14', '2020-05-12', '11:12:59 AM', 'closed', NULL, '', NULL, NULL, '223_065ac_2222.pdf', '20000', '', NULL, '2020-05-12', '11:15:22 AM', '2020-05-11', '11:54:38 AM', '1'),
(224, 'Tazeen KU', '0306-2180161', NULL, 'Nazimabad', '50', NULL, '23', '110 AC complaint', '05-11-02050140', '20', '2020-05-12', '11:08:09 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-11', '02:10:01 PM', '1'),
(225, 'Omer khala', '123', NULL, 'bahadurabad', '50', NULL, 'other', NULL, '05-11-03050955', '15', '2020-05-12', '11:46:02 AM', 'closed', NULL, '', '2020-05-28', '05:16:00 PM', '225_bb707_2230.pdf', '7000', '', NULL, '2020-05-28', '05:16:00 PM', '2020-05-11', '03:07:09 PM', '1'),
(226, 'Ahmad Motiwala', '03332148712', NULL, 'shahrah-e-Faisal', '50', NULL, '23', 'PEL AC compresser not starting', '05-12-11053089', '19', '2020-05-12', '12:28:02 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-12', '11:07:30 AM', '1'),
(227, 'Anwar Sb Ferozsons', 'dad know', NULL, 'KDA officers', '50', NULL, '23', NULL, '05-12-12055212', '15', '2020-05-12', '12:36:04 PM', 'closed', NULL, '', '2020-05-30', '06:28:40 PM', '227_99992_2229.pdf', '10500', '', NULL, '2020-05-30', '06:28:40 PM', '2020-05-12', '12:35:52 PM', '1'),
(228, 'Shabbir sb KDA', 'dad know', NULL, 'KDA', '50', NULL, '23', 'AC installation', '05-13-10055132', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-13', '10:34:51 AM', '1'),
(229, 'Seema', 'dad know', NULL, 'sjshj', '50', NULL, '29', 'on nahin ho raha', '05-13-01051416', '21', '2020-05-18', '04:46:36 PM', 'closed', NULL, '', NULL, NULL, '229_df4d6_visit charges.pdf', '500', '', NULL, '2020-05-18', '04:47:12 PM', '2020-05-13', '01:24:14 PM', '1'),
(230, 'Erum', '34974358', NULL, 'Block 18, gulshan', '50', NULL, '23', 'Low AC cooling', '05-17-01053638', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-17', '01:48:36 PM', ''),
(231, 'Online ', 'Whatsapp', NULL, 'Online', '50', NULL, '23', 'Remote required', '05-17-01054186', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-17', '01:49:41 PM', ''),
(232, 'Imaad S/o. Shakeel Siddiqui', '0333-2165080', NULL, 'AOHS', '50', NULL, '23', 'AC check', '05-18-11055688', '14', '2020-05-20', '12:17:55 PM', 'trash', 'completed', '', '2020-05-21', '11:14:05 AM', '232_067a0_2235.pdf', '', '', NULL, NULL, NULL, '2020-05-18', '11:25:56 AM', '1'),
(233, 'Asif Abdul kAreem sb', '123', NULL, 'gulshan', '50', NULL, '23', 'Farrukh received complaint', '05-18-11054954', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-18', '11:43:49 AM', '1'),
(234, 'Naseem Sb AOHS-Home', '123', NULL, 'AOHS', '50', NULL, '23', 'AC Drain', '05-18-02054864', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-18', '02:55:48 PM', '1'),
(235, 'Khurram PSX', 'Zohair\'s cell has', '', 'Block 18 Gulshan-e-Iqbal Karachi', '50', NULL, '23', 'AC outdoor ice', '05-18-04054462', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-18', '04:37:44 PM', '1'),
(236, '4th Floor-Hafeez centre', '34320641', NULL, 'shahrah-e-Faisal', '50', NULL, '23', 'AC KA OUTDOOR  NAHIN CHAL raha', '05-21-12052546', '14', '2020-05-22', '03:10:40 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-21', '12:39:25 PM', '1'),
(237, 'Fauzia Aunty(tai)', 'Zohair\'s cell has', NULL, '107, Faisal Tower, Shahrah-e-Faisal, Karachi', '50', NULL, '23', 'no cooling of AC', '05-21-03050311', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-21', '03:43:03 PM', '1'),
(238, 'Naveena Home', '123', NULL, 'Defense', '50', NULL, '23', 'Indoor brought', '05-22-03054517', '14', '2020-05-22', '03:11:59 PM', 'closed', NULL, '', '2020-08-24', '03:39:55 PM', '238_e9d6d_2258.pdf', '2500', '', NULL, '2020-08-24', '03:39:55 PM', '2020-05-22', '03:11:45 PM', '1'),
(239, 'Saqib c.o. Shakeel watchman', '03452464318', '', 'Bungalow No. 86, Main Kh-Hafiz phase 6 near Shahbaz Mkt signal ', '50', NULL, '23', 'AC checking', '05-28-11051020', '15', '2020-06-04', '01:59:18 PM', 'closed', NULL, '', '2020-08-15', '05:56:21 PM', '239_d8e92_2250.pdf', '5400', '', NULL, '2020-08-15', '05:56:21 PM', '2020-05-28', '11:05:10 AM', '1'),
(240, 'Baray abu', '123', NULL, 'Faisal tower', '50', NULL, '23', 'AC gas leaked', '05-28-11050320', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-28', '11:06:03 AM', '1'),
(241, 'Naeem opp office', '03219265160', NULL, 'Korangi office', '50', NULL, '23', 'AC checking', '05-28-11051652', '15', '2020-05-28', '05:24:00 PM', 'completed', NULL, '', '2020-06-03', '07:38:34 PM', '241_fc986_2259.pdf', '', '', NULL, NULL, NULL, '2020-05-28', '11:07:16 AM', '1'),
(242, 'Ahmad Motiwala', '03332148712', NULL, 'shahrah-e-Faisal', '50', NULL, '23', 'PEL AC complaint', '05-28-11053913', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-05-28', '11:08:39 AM', '1'),
(243, 'Anwar Feroz', '123', NULL, 'tech know', '50', NULL, '23', NULL, '05-28-11055071', '14', '2020-05-28', '05:23:29 PM', 'closed', NULL, 'Dad knows about this complaint', '2020-07-16', '12:36:06 PM', '243_7f79c_2256.pdf', '7500', '', NULL, '2020-07-16', '12:36:06 PM', '2020-05-28', '11:46:50 AM', '1'),
(244, 'Imaad S/o. Shakeel Siddiqui', '123', NULL, 'AFOHS', '50', NULL, '23', '2 AC check', '05-28-05054962', '14', '2020-06-06', '05:43:18 AM', 'closed', NULL, '', '2020-07-16', '12:34:58 PM', '244_16fc3_1020.pdf', '6600', '', NULL, '2020-07-16', '12:34:58 PM', '2020-05-28', '05:10:49 PM', '1'),
(245, 'Naseem Sb Daughter', '123', NULL, 'Ameer Khusro Road', '50', NULL, '23', 'no cooling in gas charged AC', '05-28-05054089', '14', '2020-06-04', '02:07:52 PM', 'closed', NULL, '', '2020-07-02', '05:58:10 PM', '245_f4961_2249.pdf', '6000', '', NULL, '2020-07-02', '05:58:10 PM', '2020-05-28', '05:18:40 PM', '1'),
(246, 'Chacha nei', 'Zohair have', NULL, 'Block 18 Gulshan-e-Iqbal Karachi', '50', NULL, '23', 'AC circuit problem', '05-28-08051817', '15', '2020-06-01', '02:19:06 PM', 'closed', NULL, '', '2020-07-02', '05:58:42 PM', '246_2f7b9_2252.pdf', '1800', '', NULL, '2020-07-02', '05:58:42 PM', '2020-05-28', '08:34:18 PM', ''),
(247, 'Danish Sahab', '34150876', NULL, 'Tri star education', '50', NULL, '23', 'AC paani gir raha hai and no cooling', '05-29-12054697', '16', '2020-06-02', '11:45:08 AM', 'closed', NULL, 'AC\'s wire was changed', '2020-07-16', '12:34:39 PM', '247_5d2bf_2257.pdf', '800', '', NULL, '2020-07-16', '12:34:39 PM', '2020-05-29', '12:25:46 PM', '1'),
(248, 'Shabbir Hazari', '123', NULL, 'Banglore Town', '50', NULL, '23', 'AC remote fitting', '06-01-12060051', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-01', '12:04:00 PM', '1'),
(249, 'Ferozsons', '123', NULL, 'shahrah-e-Faisal', '50', NULL, '23', 'AC drain of manager', '06-01-02062311', '15', '2020-06-06', '05:43:35 AM', 'completed', NULL, '', '2020-07-07', '05:54:22 PM', '249_4a01a_1001.pdf', '', '', NULL, NULL, NULL, '2020-06-01', '02:03:23 PM', '1'),
(250, 'Master Feed', '34387277', NULL, 'Master Feed, 4th floor, Hafeez centre', '50', NULL, '23', 'AC installation', '06-01-02065819', '14', '2020-06-02', '11:45:36 AM', 'closed', NULL, '', '2020-06-04', '12:41:39 PM', '250_b7a7c_2253.pdf', '3800', '', NULL, '2020-06-04', '12:41:39 PM', '2020-06-01', '02:11:58 PM', '1'),
(251, 'Dr. Rehana', '03218251134', NULL, 'Defense', '50', NULL, '23', 'AC Installation', '06-02-12061443', '15', '2020-06-03', '07:36:27 PM', 'closed', NULL, '', '2020-07-02', '06:02:12 PM', '251_a4c9f_2260.pdf', '56900', '', NULL, '2020-07-02', '06:02:12 PM', '2020-06-02', '12:56:14 PM', '1'),
(252, 'Tahir Sb Tri star', '123', NULL, '20, Tipu Sultan Road', '50', NULL, '23', 'no cooling in AC', '06-02-07064634', '14', '2020-06-06', '01:06:28 PM', 'trash', 'completed', 'indoor borought', '2020-06-06', '01:09:34 PM', NULL, '', '', NULL, NULL, NULL, '2020-06-02', '07:48:46 PM', '1'),
(253, 'Mansoor sb', '123', NULL, 'Block 17 Gulshan', '50', NULL, '23', 'No cooling', '06-03-11061456', '22', '2020-07-03', '05:23:25 PM', 'closed', NULL, '', NULL, NULL, '253_d9b48_1010.pdf', '10000', '', NULL, '2020-07-07', '05:43:10 PM', '2020-06-03', '11:45:14 AM', ''),
(254, 'Sarwar sheikh', 'Dad mobile', NULL, 'Nursery', '50', NULL, '23', 'Old AC repair', '06-03-01065244', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-03', '01:44:52 PM', '1');
INSERT INTO `complaint` (`id`, `name`, `contact_number`, `email`, `address`, `city_ref_id`, `purchase_date`, `item_ref_id`, `description`, `complaint_number`, `technician_ref_id`, `assign_date`, `assign_time`, `status`, `before_trash_status`, `completed_status_desc`, `completed_date`, `completed_time`, `bill_document`, `bill_amount`, `payment_desc`, `closed_status_desc`, `closed_date`, `closed_time`, `insert_date`, `insert_time`, `created_by`) VALUES
(255, 'Azhar bhai', '123', NULL, 'Block 17 Gulshan', '50', NULL, '23', 'AC Drain issue', '06-04-12062784', '15', '2020-06-05', '03:22:43 PM', 'closed', NULL, '', '2020-07-02', '06:04:01 PM', '255_85549_visit charges.pdf', '500', '', NULL, '2020-07-02', '06:04:01 PM', '2020-06-04', '12:02:27 PM', '1'),
(256, 'Saifuddin Sahab', '03332224186', NULL, '12 Banglore Town near Banglore town masjid', '50', NULL, 'other', 'AC , Fridge', '06-04-12064195', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-04', '12:39:41 PM', '1'),
(257, 'Tauseef uncle', '1', NULL, 'gulshan', '50', NULL, '23', 'AC red light error', '06-04-02065771', '15', '2020-06-05', '03:22:33 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-04', '02:05:57 PM', '1'),
(258, 'Sara baji backside nei', '1', NULL, 'gulshan', '50', NULL, '23', 'AC checking', '06-04-02064740', '15', '2020-06-05', '03:22:19 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-04', '02:06:47 PM', '1'),
(259, 'Shahid Sb Techno Geyser', '1', NULL, 'Mairaj masjid, Industrial estate, near license office', '50', NULL, '23', 'AC installation', '06-04-02064448', '14', '2020-06-04', '07:30:12 PM', 'closed', NULL, '', '2020-07-06', '03:18:27 PM', '259_31a35_2265.pdf', '118000', '', NULL, '2020-07-06', '03:18:27 PM', '2020-06-04', '02:54:44 PM', '1'),
(260, 'Yousuf Azam', '03328264767', NULL, '35-A Adamjee nagar', '50', NULL, '23', 'AC service', '06-05-02063277', '15', '2020-06-06', '12:41:57 PM', 'trash', 'completed', 'indoor brought', '2020-06-06', '01:09:12 PM', NULL, '', '', NULL, NULL, NULL, '2020-06-05', '02:21:32 PM', '1'),
(261, 'Ahmad Motiwala', 'Zohair\'s cell has', NULL, 'shahrah-e-Faisal', '50', NULL, '23', 'khala AC query 1.5 ton and 2 ton sada wala(non inverter)', '06-06-05063713', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-06', '05:58:37 AM', '1'),
(262, 'Rehan RK Memon', 'Zohair\'s cell has', NULL, 'Neighbour', '50', NULL, '23', 'AC change', '06-06-05064428', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-06', '05:59:44 AM', '1'),
(263, 'Anwar Sb Karsaz', 'dad know', NULL, 'Karsaz Road, Khi', '50', NULL, '23', 'AC check', '06-06-01065924', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-06', '01:05:59 PM', '1'),
(264, 'Naeem Korangi Factory', 'Zohair\'s cell has', NULL, 'Korangi Factory', '50', NULL, '23', 'AC repair', '06-06-01063527', '22', '2020-07-03', '05:38:48 PM', 'completed', NULL, '', '2020-07-07', '05:39:27 PM', '264_4c165_2259.pdf', '', '', NULL, NULL, NULL, '2020-06-06', '01:16:35 PM', '1'),
(265, 'Shayan Ahmed (Master Tiles)', '03343615344', 'shayan3211@hotmail.com', 'Banglow # 17 Block 7/8 O.C.H.S Ameer Khusro Road Near Kamal Park Karachi', '50', NULL, '23', 'Kindly visit our location for service or repair our AC\'s', '06-06-03065798', '15', '2020-06-10', '06:38:13 AM', 'closed', NULL, '', '2020-07-29', '07:58:32 PM', '265_e1a90_1047.pdf', '6000', '', NULL, '2020-07-29', '07:58:32 PM', '2020-06-06', '03:30:57 PM', ''),
(266, 'Zain KU', 'Zohair\'s cell has', NULL, 'khi uni', '50', NULL, '23', 'Quote AC Rate', '06-07-07065684', '15', '2020-06-28', '04:56:52 AM', 'trash', 'completed', '', '2020-06-28', '04:57:27 AM', NULL, '', '', NULL, NULL, NULL, '2020-06-07', '07:32:56 PM', '1'),
(267, 'c.o. Kashif Bhai nei', '03052101010', NULL, 'near Tabani\'s School of Accountancy', '50', NULL, '23', '2-3 ACs with piping work', '06-07-07060044', '15', '2020-06-10', '06:37:59 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-07', '07:39:00 PM', '1'),
(268, 'Kashif Fazal', '03152048416', 'kashiffazal99@gmail.com', 'Kharadar', '50', '2020-06-10T20:32:25.070Z', '26', 'sfsa fsad fas dfa f', '06-28-01060314', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-28', '01:33:03 AM', '1'),
(269, 'Kashif Fazal 2', '03152048416', 'kashiffazal99@gmail.com', 'Karachi', '50', '2020-06-10T20:34:12.185Z', '25', 'dfdfd4545', '06-28-01065272', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-28', '01:34:52 AM', '1'),
(270, 'Kashif Fazal', '03152048416', 'kashiffazal99@gmail.com', 'Karachi', '2', '2020-06-04T20:36:50.548Z', '27', 'aaa', '06-28-01062635', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-28', '01:37:26 AM', '1'),
(271, 'Zulfiqar Sb', '03355152588', NULL, '27/A. Sajjad apartments Flat No. A-3', '50', NULL, '24', NULL, '06-28-06063845', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-28', '06:40:38 AM', ''),
(272, 'Mujtaba Sahab', '123', NULL, 'Maymar view near national stadium', '50', NULL, '23', 'Dad knows all details', '06-29-11061829', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-29', '11:39:18 AM', '1'),
(273, 'Naseem Sb AOHS-Home', '123', '', 'AOHS', '50', NULL, '23', 'AC piping and wiring shifting shifting\nsend tomorrow', '06-29-11062686', '14', '2020-07-03', '05:06:04 PM', 'closed', NULL, '', '2020-08-13', '02:59:51 PM', '273_9fb31_5.pdf', '7200', '', NULL, '2020-08-13', '02:59:51 PM', '2020-06-29', '11:48:26 AM', '1'),
(274, 'Nadeem uncle(Roomi Aunty)', '35884582', NULL, 'Defense', '50', NULL, 'other', 'Call back', '06-30-12063139', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-30', '12:07:31 PM', '1'),
(275, 'Qaisar Sahab', '03333086814', NULL, 'home', '50', NULL, '23', 'AC drain clearing\nlow cooling\nsend with gas cylinder\nnational gaba \nbedroom', '06-30-12063942', '14', '2020-07-07', '03:44:43 PM', 'closed', NULL, '', '2020-07-29', '08:04:14 PM', '275_c0664_1049.pdf', '2000', '', NULL, '2020-07-29', '08:04:14 PM', '2020-06-30', '12:35:39 PM', '1'),
(276, 'MIMA Leather (Pvt) Ltd', '34531525-28', 'admin@mimagrp.com', 'Cavish Court A-35 Block 7/8 KCHSU Shahre Faisal karachi ', '50', NULL, '23', 'Please check our A/c Cavish Court Top floor Masjid use pl. arrange to repair at your earliest.', '06-30-01065417', '16', '2020-06-30', '02:46:12 PM', 'closed', NULL, '', '2020-07-02', '11:48:20 AM', '276_d99c6_Zero Bill.pdf', '0', '', NULL, '2020-07-02', '11:48:20 AM', '2020-06-30', '01:48:54 PM', ''),
(277, 'M. Raheel Khan c.o. Shariq Techno Geyser', '03336662906', NULL, 'House no. R-699, Block-19, FB area. Al-Noor Society. Near Noor Hospital', '50', NULL, '23', 'AC installation and also purchased from us', '06-30-02061969', '14', '2020-07-03', '05:04:45 PM', 'closed', NULL, '', NULL, NULL, '277_377a7_1046.pdf', '71000', '', NULL, '2020-07-10', '05:03:17 PM', '2020-06-30', '02:43:19 PM', '1'),
(278, 'Ferozsons', '123', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'AC Complaint', '07-01-05073180', '14', '2020-07-01', '05:06:50 PM', 'completed', NULL, '', '2020-07-07', '07:55:57 PM', '278_613ec_1045.pdf', '', '', NULL, NULL, NULL, '2020-07-01', '05:06:31 PM', '1'),
(279, 'Shahid Sb Techno Geyser', '123', NULL, 'tech knw', '50', NULL, '23', 'AC low cooling', '07-02-01074542', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-02', '01:13:45 PM', '1'),
(280, 'Sundus Chemistry', '123', NULL, 'Flat No. 2 Hassan Ahmad Apartment Plot No. 55-C street 21, Kh-Ittehaad  Above surmawala', '50', NULL, '23', 'AC check', '07-02-01073755', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-02', '01:17:37 PM', '1'),
(281, 'Madiha Baji', '03313519496', NULL, 'H. No. A-483, Block-3, Gulshan-e-Iqbal near disco bakery', '50', NULL, '23', 'AC Service and aeroflex', '07-03-06075889', '16', '2020-07-07', '01:55:50 PM', 'closed', NULL, '', NULL, NULL, '281_cb428_1051.pdf', '1000', '', NULL, '2020-07-07', '07:23:10 PM', '2020-07-03', '06:20:58 PM', '1'),
(282, ' Shoaib Azam B/i/l Zain KU', '03226273146', NULL, 'R-994, Block 16, FB area', '50', NULL, '23', 'AC check', '07-03-06070394', '14', '2020-07-07', '01:55:26 PM', 'closed', NULL, '', NULL, NULL, '282_abb77_1052.pdf', '6000', '', NULL, '2020-07-10', '04:58:59 PM', '2020-07-03', '06:24:03 PM', '1'),
(283, 'Nusrat Aunty', '1213', NULL, 'backside of our home', '50', NULL, '24', 'Low cooling in Fridge', '07-04-03075674', '14', '2020-07-10', '04:49:43 PM', 'closed', NULL, '', '2020-07-16', '12:23:03 PM', '283_1a029_1053.pdf', '3500', '', NULL, '2020-07-16', '12:23:03 PM', '2020-07-04', '03:12:56 PM', '1'),
(284, 'Kashif Fazal Demo 1', '03152048416', 'kashiffazal99@gmail.com', 'Karachi', '6', '2020-07-17T11:36:07.143Z', '29', 'aaaa', '07-04-04071512', '21', '2020-07-04', '04:36:47 PM', 'closed', NULL, 'aaaa', '2020-07-04', '04:38:05 PM', '284_23872_Wizord_4i.pdf', '1500', 'aa', NULL, '2020-07-04', '04:38:05 PM', '2020-07-04', '04:36:15 PM', '1'),
(285, 'Kashif Fazal Demo 2', '03152048416', 'kashiffazal99@gmail.com', 'Karachi', '3', '2020-07-09T11:39:01.937Z', '26', 'aaa', '07-04-04071190', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-04', '04:39:11 PM', '1'),
(286, 'Baray Abbu', '123', NULL, 'Faisal Tower', '50', NULL, 'other', 'AC, Fridge check\nFrudge is leak', '07-07-01070742', '15', '2020-07-07', '01:55:39 PM', 'closed', NULL, '', '2020-07-27', '08:24:35 PM', '286_e8df1_24.pdf', '9000', '', NULL, '2020-07-27', '08:24:35 PM', '2020-07-07', '01:49:07 PM', '1'),
(287, 'Azhar Bhai', '123', NULL, 'Block-17, Gulshan', '50', NULL, '23', 'AC bought and we will install it', '07-07-01070721', '14', '2020-07-10', '04:49:31 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-07', '01:53:07 PM', '1'),
(288, 'Baba', '123', NULL, 'Block 19 gulshan', '50', NULL, '23', 'AC complaint and Rechargable fan required', '07-07-01074039', '15', '2020-07-07', '01:54:59 PM', 'closed', NULL, '', '2020-07-16', '12:22:37 PM', '288_d7045_1054.pdf', '8900', '', NULL, '2020-07-16', '12:22:37 PM', '2020-07-07', '01:54:40 PM', '1'),
(289, 'Zohair', '123', NULL, 'Lacewala manzil', '50', NULL, '24', 'No cooling Fridge', '07-07-03070384', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-07', '03:40:03 PM', '1'),
(290, 'Mrs. Tahir', '123', NULL, 'tech knw', '50', NULL, '23', 'AC repair', '07-09-04070029', '14', '2020-07-16', '12:01:36 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-09', '04:36:00 PM', '1'),
(291, 'Qaisar Sb', '123', NULL, 'Residence', '50', NULL, '28', 'Dispenser brought for repair', '07-09-04071483', '14', '2020-07-10', '04:49:11 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-09', '04:37:14 PM', '1'),
(292, 'Mr. Shariq', '0333-2283684', '', 'B-37 As-salam Apt. to C-11, KDA overseas apartment, ', '50', NULL, '23', 'AC shifting', '07-10-03075767', '14', '2020-07-10', '06:03:52 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-10', '03:52:57 PM', '1'),
(293, 'Baqar sahab', '03002008135', NULL, 'Opp. Shaheed-e-Millat Road', '50', NULL, '23', 'AC Gas charging in Sanyo AC', '07-10-04074347', '14', '2020-07-11', '02:20:09 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-10', '04:20:43 PM', '1'),
(294, 'Sheeza\'s beauty Parlor', '0300-2157090', NULL, 'Shop No. 2, Plot No. A-189, Block-13/C Saima Apartment near Prime Shopping Mall Gulshan-e-Iqbal', '50', NULL, '23', 'AC Check', '07-10-04073095', '15', '2020-07-10', '04:48:45 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-10', '04:48:30 PM', '1'),
(295, 'Matloob', '0301-2377748', NULL, 'Plot 78, kamal park wali gali,  ', '50', NULL, '26', 'Dad know what to do', '07-10-05075330', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-10', '05:28:53 PM', '1'),
(296, 'Mr. Anwar Kashif', '123', NULL, 'Gulshan', '50', NULL, '25', NULL, '07-11-01072993', '14', '2020-07-16', '12:02:04 PM', 'closed', NULL, '', '2020-08-13', '03:05:00 PM', '296_5989f_1066.pdf', '1500', '', NULL, '2020-08-13', '03:05:00 PM', '2020-07-11', '01:20:29 PM', '1'),
(297, 'Yousuf Azam', '123', NULL, '35-A Adamje Nagar', '50', NULL, '23', 'Dining Room AC repair either windwow or AC', '07-13-06075013', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-13', '06:47:50 PM', '1'),
(298, 'Sarwar Sheikh', '34546660', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'AC deliver and installation\nDad call back', '07-14-12072989', '14', '2020-07-16', '12:00:43 PM', 'closed', NULL, '', '2020-08-13', '03:00:35 PM', '298_6b948_1072.pdf', '47500', '', NULL, '2020-08-13', '03:00:35 PM', '2020-07-14', '12:42:29 PM', '1'),
(299, 'Adil Ferozsons', '0332-4180328', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'repaired AC again complaint', '07-14-06072644', '14', '2020-07-16', '12:00:06 PM', 'completed', NULL, '', '2020-08-13', '02:58:39 PM', '299_aa36f_1045.pdf', '', '', NULL, NULL, NULL, '2020-07-14', '06:43:26 PM', '1'),
(300, 'Asad Sb', '123', NULL, 'Tipu Sultan Road', '50', NULL, '23', 'AC no cooling', '07-16-11072350', '14', '2020-07-22', '04:21:59 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-16', '11:59:23 AM', '1'),
(301, 'Salman Sb Off.', '-', NULL, 'Shaheed-e-Millat Road ', '50', NULL, '23', 'ACs and dispenser delivered\nInstallation is in progress', '07-16-03071039', '14', '2020-07-16', '03:02:27 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-16', '03:02:10 PM', '1'),
(302, 'Naseem sb office', '-', NULL, 'Office', '50', NULL, '23', 'AC no cooling', '07-16-05075033', '14', '2020-07-20', '08:05:08 PM', 'closed', NULL, 'AC needs to be changed', '2020-07-23', '04:21:47 PM', '302_d53d0_9.pdf', '11200', '', NULL, '2020-08-13', '03:04:12 PM', '2020-07-16', '05:22:50 PM', ''),
(303, 'Mansoor Sb', '34802157', NULL, 'Block-17, Gulshan', '50', NULL, '23', 'no cooling in repaired AC of Mr. Khalid', '07-16-06074718', '14', '2020-07-17', '12:55:49 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-16', '06:51:47 PM', '1'),
(304, 'Image bahadurabad', '123', NULL, 'bahadurabad', '50', NULL, '23', NULL, '07-20-11073617', '15', '2020-07-20', '08:04:51 PM', 'trash', 'completed', 'AC needs to be changed', '2020-07-21', '11:52:54 AM', NULL, '', '', NULL, NULL, NULL, '2020-07-20', '11:31:36 AM', ''),
(305, 'Ameen Saiduddin', '35313582', NULL, 'Defense', '50', NULL, '24', 'Washing Machine home of Anwar Kashif Sahab\nFridge of Saiduudin office(Send Iqbal with welding set and fridge gas)\n', '07-20-08070338', '14', '2020-07-22', '04:22:50 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-20', '08:10:03 PM', '1'),
(306, 'Arif Sahab Online customer', '03348201689', NULL, '2A, Main Shahrah-e-Quaideen', '50', NULL, '28', 'Dispenser icing in fridge and water melting when light turns off', '07-21-07074787', '19', '2020-07-22', '04:21:16 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-21', '07:36:47 PM', '1'),
(307, 'Sir Khaleel', '-', NULL, 'Defense', '50', NULL, '23', 'AC Complaint', '07-22-04070831', '15', '2020-07-22', '04:13:20 PM', 'completed', NULL, '', '2020-07-27', '07:41:31 PM', '307_f8551_15.pdf', '', '', NULL, NULL, NULL, '2020-07-22', '04:13:08 PM', '1'),
(308, 'Omer Old worker', '-', NULL, 'dad know', '50', NULL, '24', NULL, '07-23-04073251', '22', '2020-08-10', '03:58:39 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-23', '04:28:32 PM', '1'),
(309, 'Talha ex jb saeed employee', 'Saved in zohair cell', NULL, '-', '50', NULL, '23', 'Quote AC price', '07-23-11074669', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-23', '11:14:46 PM', ''),
(310, 'Khalid Mansoor Sb bro', '03333016179', NULL, 'E-1, Block-17, Gulshan', '50', NULL, '23', 'AC Drain problem', '07-25-12074268', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-25', '12:32:42 PM', '1'),
(311, 'Rubina Perviaz', 'dad cell', NULL, 'Karsaz Road', '50', NULL, '23', 'AC Shifting', '07-29-12071556', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-29', '12:37:15 PM', '1'),
(312, 'Iftikhar Bridgeview ', 'Zohair Have', NULL, 'Bridgeview Apartment', '50', NULL, 'other', 'AC and Geyser complaint', '07-29-12070378', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-29', '12:40:03 PM', '1'),
(313, 'Tri star Factory', '123', NULL, 'SITE area', '50', NULL, '23', 'AC complaint', '07-29-12070455', '15', '2020-08-10', '04:00:13 PM', 'completed', NULL, '', '2020-08-21', '01:00:28 PM', '313_e6cb2_Tri star factory.pdf', '', '', NULL, NULL, NULL, '2020-07-29', '12:42:04 PM', '1'),
(314, 'BASF', '0307-7773298', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', '2 AC installation and Gas charging in one AC', '07-29-07072328', '14', '2020-07-29', '07:57:31 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-07-29', '07:40:23 PM', '1'),
(315, 'Irfan', 'Khalid 0300-3624694', NULL, 'at workshop', '50', NULL, '29', 'Gaba NAtional Microwave', '08-04-11085957', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-04', '11:35:59 AM', '1'),
(316, 'Imran - ITC', 'Zohair Have', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'AC service 1st floor', '08-05-06082653', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-05', '06:45:26 PM', '1'),
(317, 'Muhammad Rizwan', '123', NULL, '230 Shabbirabad', '50', NULL, '26', NULL, '08-10-01083135', '14', '2020-08-10', '03:57:39 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-10', '01:40:31 PM', '1'),
(318, 'Mrs. Tahir', '03002729524', NULL, '20 DMCHS', '50', NULL, '24', 'water dropping from freezer to fridge', '08-12-12082567', '20', '2020-08-21', '01:07:30 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-12', '12:18:25 PM', '1'),
(319, 'Anwar Kashif Sb', '03008230093', NULL, 'B-149/2 Block-18 Gulshan-e-Iqbal', '50', NULL, '23', 'no cooling in sis AC', '08-12-03083736', '14', '2020-08-13', '02:53:35 PM', 'completed', NULL, '2 AC filter cleaning and one AC remote setting', '2020-08-13', '02:54:31 PM', '319_4789e_39.pdf', '', '', NULL, NULL, NULL, '2020-08-12', '03:25:37 PM', '1'),
(320, 'Naseem Sb MIMA ', 'Abdul Rauf', NULL, 'tech knw', '50', NULL, '23', '', '08-12-04085447', '22', '2020-08-22', '12:38:20 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-12', '04:24:54 PM', '1'),
(321, 'Hussain Hazari', '03008256550', NULL, 'Banglore Town', '50', NULL, '23', 'Bedroom AC not cooling', '08-13-11084563', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-13', '11:36:45 AM', '1'),
(322, 'Saif Orient water technologies', '03453169799', NULL, 'House No. 94, Street 7, AOHS', '50', NULL, '26', 'geyser check,\n2nd geyser send with parts', '08-13-03085130', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-13', '03:51:51 PM', '1'),
(323, 'Saiduddin Office', '35313584', NULL, 'Defense', '50', NULL, '24', 'Fridge start for 1 or 2 sec then turns off', '08-15-12080482', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-15', '12:36:04 PM', '1'),
(324, 'c.o. Molvi sahab ', '123', NULL, 'Anum Pride Block B 6th floor 608', '50', NULL, '23', 'AC leak repair', '08-17-02082187', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-17', '02:07:21 PM', '1'),
(325, 'Quaid Johar Sahab', 'Zohair\'s cell has', NULL, 'Flat No. 102, Anum Pride', '50', NULL, '23', 'no Gas in AC\n', '08-19-07080648', '16', '2020-08-19', '07:00:20 PM', 'completed', NULL, '', '2020-08-21', '12:48:23 PM', '325_0bfc9_53.pdf', '', '', NULL, NULL, NULL, '2020-08-19', '07:00:06 PM', '1'),
(326, 'Saboor Sb(Khursheed Khan Associates)', '123', '', 'Tipu Sultan Road', '50', NULL, '23', 'Madam Rosila\nAC outdoor change(Iqbal know)', '08-22-12082740', '14', '2020-08-24', '11:50:49 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-22', '12:17:27 PM', '1'),
(327, 'Quaid Johar Sahab', 'Zohair\'s cell has', NULL, 'Anum Pride', '50', '2020-08-21T05:44:56.116Z', '23', 'Will you please ask one of your worker to fill in the hole they left open. \nLast time also they promised; forgot and did not fill. This time also they promised and have left open. \nMay be they again forgot as it got late in the evening when they left.', '08-23-10085471', '15', '2020-09-12', '02:13:01 PM', 'closed', NULL, '', NULL, NULL, '327_a0235_53.pdf', '6000', '', NULL, '2020-10-08', '12:36:23 PM', '2020-08-23', '10:47:54 AM', ''),
(328, 'Basf factory', 'Zohair cell', NULL, 'Landhi', '50', NULL, '23', 'Ac installation and service', '08-24-10080951', '14', '2020-09-02', '02:18:18 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-24', '10:21:09 AM', ''),
(329, 'KnS', '123', NULL, 'Off Shahrah-e-Quaideen', '50', NULL, '23', 'AC outdoor position change', '08-24-11080157', '15', '2020-08-24', '11:50:34 AM', 'completed', NULL, 'KnS\nAC outdoor position change', '2020-09-10', '04:47:11 PM', '329_7684f_59.pdf', '', '', NULL, NULL, NULL, '2020-08-24', '11:50:01 AM', '1'),
(330, 'Izhar', '0333-3440220', NULL, 'office no. 403 Al-Rehman Centre', '50', NULL, '29', NULL, '08-24-12083218', '21', '2020-08-24', '12:46:55 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-24', '12:46:32 PM', '1'),
(331, 'old lady', '34539843', '', 'fLAT NO 507 5TH FLOOR Jetpur TERRACE ', '50', NULL, '24', 'pani gir raha hau baraf pighal k', '08-24-03085038', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-24', '03:09:50 PM', '1'),
(332, 'Yousuf', '03002339652', NULL, 'D-4, Moona PLaza', '50', NULL, '23', 'AC no cooling', '08-24-03085382', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-24', '03:54:53 PM', '1'),
(333, 'image-clifton', 'not known', NULL, 'Zamzama', '50', NULL, '23', 'AC Service', '08-24-04083355', '16', '2020-09-02', '04:58:22 PM', 'completed', NULL, '', '2020-09-03', '12:43:06 PM', '333_49a9c_Invoice 62.pdf', '', '', NULL, NULL, NULL, '2020-08-24', '04:41:33 PM', '1'),
(334, 'Rehan c.o. Zeeshan Sb Stillman', '123', NULL, 'Defense', '50', NULL, '23', 'AC installation', '08-26-04085224', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-26', '04:25:52 PM', '1'),
(335, 'Shahrukh bhai', 'Zohair cell', NULL, 'Navy housing scheme', '50', NULL, '23', 'AC water problem', '08-27-04084572', '14', '2020-09-05', '05:17:00 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-27', '04:30:45 PM', ''),
(336, 'C.o. shahriyar plumber', 'Zohair cell', NULL, '373 Block B Adamjee Nagar Ghazi Salahuddin Road near Mariam Masjid. Karachi.', '50', '2020-07-27T12:41:17.261Z', '26', 'Call before sending technician', '08-27-05085049', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-27', '05:41:50 PM', ''),
(337, 'Kashif Fazal', '03152048416', 'kashiffazal99@gmail.com', 'Karachi', '50', '2020-08-20T02:25:30.597Z', '27', 'This is a test message.', '08-29-07083025', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-29', '07:27:30 AM', ''),
(338, 'Kashif Test', '03152048416', 'kashiffazal99@gmail.com', 'Karachi', '4', '2020-08-20T02:27:22.790Z', '26', 'This is a test message.', '08-29-07084175', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-08-29', '07:28:41 AM', ''),
(339, 'Asad sb', 'Ghj', NULL, 'Dad know', '50', NULL, '23', '2 AC check', '08-31-11085221', '14', '2020-08-31', '04:44:16 PM', 'completed', NULL, '', '2020-09-05', '06:13:09 PM', '339_aeacb_64.pdf', '', '', NULL, NULL, NULL, '2020-08-31', '11:44:52 AM', ''),
(340, 'Rehan sb', 'We already have', NULL, 'Iqbal know', '50', NULL, '23', 'AC installation', '08-31-11083078', '14', '2020-09-01', '03:08:08 PM', 'closed', NULL, '', '2020-09-10', '04:44:51 PM', '340_cd276_Invoice 499.pdf', '6000', '', NULL, '2020-09-10', '04:44:51 PM', '2020-08-31', '11:47:30 AM', ''),
(341, 'Mr. Zahoor', '123', NULL, '110 Banglore Town', '50', NULL, '26', 'Geysser is off', '09-01-12091439', '17', '2020-09-02', '07:45:56 PM', 'closed', NULL, '', NULL, NULL, '341_c61ee_SR.pdf', '800', '', NULL, '2020-09-02', '07:47:41 PM', '2020-09-01', '12:16:14 PM', '1'),
(342, 'Aqib Sb', '0332-2589898', NULL, '64-F opp sara ladies tailor Block 2 PECHS Society Alfalah Road ', '50', NULL, '26', 'Thermostat change', '09-01-07094152', '17', '2020-09-05', '04:13:21 PM', 'closed', NULL, 'no part was replaced', NULL, NULL, '342_6ad9c_SR.pdf', '800', '', NULL, '2020-09-05', '05:16:24 PM', '2020-09-01', '07:21:41 PM', '1'),
(343, 'Naseem Sb AOHS-Home', 'Zohair cell', NULL, 'AFOHS', '50', NULL, '23', 'AC indoor dropping water', '09-03-11095081', '14', '2020-09-03', '04:40:56 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-03', '11:44:50 AM', '1'),
(344, 'Mr. Anwar Kashif Sahab', 'zohair cell', NULL, 'Block -18 Gulshan', '50', NULL, '23', 'AC indoor is dropping water', '09-03-12094879', '14', '2020-09-12', '12:57:47 PM', 'completed', NULL, 'AC Filter cleaned, Drain Bottle removed because drain pipe was heading to garden ', '2020-09-12', '01:07:12 PM', '344_aa808_Invoice 81.pdf', '', '', NULL, NULL, NULL, '2020-09-03', '12:27:48 PM', '1'),
(345, 'Salman sb k office sey arshad sb', '123', NULL, 'Shaheed-e-Millat Road', '50', NULL, '23', 'Pani gir raha hai', '09-04-11090981', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-04', '11:37:09 AM', ''),
(346, 'Imran co Asad sb', '123', NULL, 'Tipu sultan Road', '50', NULL, '23', 'AC check', '09-04-11091439', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-04', '11:41:14 AM', ''),
(347, 'Naeem sb 26th street', 'Dad cell', NULL, '26th street DHA', '50', NULL, '23', 'AC not cooling', '09-04-11092644', '15', '2020-09-04', '02:30:08 PM', 'completed', NULL, '', '2020-09-10', '05:44:42 PM', '347_4b041_Invoice.pdf', '', '', NULL, NULL, NULL, '2020-09-04', '11:42:26 AM', ''),
(348, 'Khayyam Sb ACPL', 'zohair cell', NULL, 'Clifton', '50', NULL, '23', 'no cooling in AC', '09-04-02095061', '15', '2020-09-04', '02:32:05 PM', 'completed', NULL, '', '2020-09-10', '05:22:30 PM', '348_f4361_Invoice 71.pdf', '', '', NULL, NULL, NULL, '2020-09-04', '02:31:50 PM', '1'),
(349, 'Mustafa jeevanjee', 'Zohair cell', NULL, 'Banglore town', '50', NULL, '23', 'Gree 2 ton sada Gas charge', '09-04-03095541', '14', '2020-09-05', '03:19:43 PM', 'closed', NULL, '', NULL, NULL, '349_65dd5_SR.pdf', '3000', '', NULL, '2020-09-08', '04:15:44 PM', '2020-09-04', '03:21:55 PM', ''),
(350, 'Unknown', 'Shakeel bhai know', NULL, '35-A', '50', NULL, '23', 'AC hasnâ€™t came back', '09-05-11092398', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-05', '11:27:23 AM', ''),
(351, 'Mehran Engg industries', '123', NULL, 'first floor', '50', NULL, '23', 'AC very less cooling \ntill 6 pm', '09-07-03094322', '16', '2020-09-09', '12:27:18 PM', 'closed', NULL, '', NULL, NULL, '351_9e974_Invoice 79.pdf', '600', '', NULL, '2020-09-10', '05:21:05 PM', '2020-09-07', '03:30:43 PM', '1'),
(352, 'Sir Khaleel', '123', NULL, 'Defense', '50', NULL, '23', 'Dad know', '09-07-03092496', '15', '2020-09-08', '12:22:02 PM', 'completed', NULL, '', '2020-09-08', '03:04:11 PM', '352_8b21f_Invoice 74.pdf', '', '', NULL, NULL, NULL, '2020-09-07', '03:32:24 PM', '1'),
(353, 'Asif Saad', '123', NULL, 'Defense', '50', NULL, '23', 'AC Gas charging', '09-07-03090141', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-07', '03:33:01 PM', '1'),
(354, 'Saqib (naveena)', '123', NULL, 'Defense', '50', NULL, '23', 'Dad know', '09-07-03095038', '15', '2020-09-08', '12:21:22 PM', 'completed', NULL, '', '2020-09-08', '01:12:01 PM', '354_d53e1_Invoice 75.pdf', '', '', NULL, NULL, NULL, '2020-09-07', '03:33:50 PM', '1'),
(355, 'Hshj', '122', NULL, 'Hsjsh', '50', NULL, '25', 'Test msg', '09-07-07095135', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-07', '07:18:51 PM', ''),
(356, 'Mrs. Iqbal', '0301-2660818', NULL, 'Flat No. 3, 3rd Floor, Rehmat Manzil near maqbool masjid park', '50', NULL, '29', 'button issue', '09-08-11093398', '21', '2020-09-09', '04:41:07 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-08', '11:59:33 AM', '1'),
(357, 'Aftab Sahab', '0333-3003913 / 0300-2109935', NULL, 'Flat no. 203 Anum Pride Block-A', '50', NULL, 'other', 'Washing Machine', '09-09-12095443', '15', '2020-09-10', '03:35:16 PM', 'closed', NULL, '', NULL, NULL, '357_579ea_Invoice 82.pdf', '200', '', NULL, '2020-09-12', '01:16:40 PM', '2020-09-09', '12:49:54 PM', '1'),
(358, 'Mehran Engg. Industries', '-', NULL, 'First Floor Al-Hamra Centre', '50', NULL, '29', 'Microwave magnetrol problem', '09-10-06093235', '21', '2020-09-10', '06:48:38 PM', 'closed', NULL, '', NULL, NULL, '358_15f04_Invoice 80.pdf', '2500', '', NULL, '2020-09-12', '01:11:50 PM', '2020-09-10', '06:45:32 PM', '1'),
(359, 'Naseem Sb Office', '32628705', NULL, 'Denso Hall', '50', NULL, '23', 'no cooling', '09-12-11093653', '14', '2020-09-12', '02:13:41 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-12', '11:54:36 AM', '1'),
(360, 'Baray Abbu', '-', NULL, 'Shahrah-e-Faisal', '50', NULL, '24', 'Noise issue', '09-12-12092765', '15', '2020-09-12', '12:13:39 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-12', '12:13:27 PM', '1'),
(361, 'Iqra School', '123', NULL, 'Shahrah-e-Faisal', '50', NULL, '24', '', '09-12-12095724', '16', '2020-09-14', '12:35:30 PM', 'completed', NULL, '', '2020-09-16', '12:11:03 PM', '361_6dcb2_Invoice 86.pdf', '', '', NULL, NULL, NULL, '2020-09-12', '12:56:57 PM', '1'),
(362, 'old man', '0331-4968379', NULL, 'Right Floor 3rd Floor Shabbirabad Aprtment', '50', NULL, '26', NULL, '09-12-04092591', '17', '2020-09-12', '04:55:11 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-12', '04:52:25 PM', '1'),
(363, 'Khalid Sahab', '-', NULL, 'E-1, Block 17', '50', NULL, '23', 'AC indoor leakage water problem', '09-14-02091969', '15', '2020-09-16', '12:04:34 PM', 'completed', NULL, '', '2020-09-16', '05:46:01 PM', '363_571a6_Invoice 89.pdf', '', '', NULL, NULL, NULL, '2020-09-14', '02:32:19 PM', '1'),
(364, 'Tri Star Education-Danish Sb Office', '-', NULL, '404-Parsa Tower', '50', NULL, '23', 'no cooling', '09-14-05090210', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-14', '05:11:02 PM', '1'),
(365, 'Sajjad', '03', NULL, '285 Block B Shabbirabad, Syedna Qutubuddin Shaheed Road', '50', NULL, '26', NULL, '09-15-11093681', '17', '2020-09-15', '11:56:51 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-15', '11:56:36 AM', '1'),
(366, 'Danish Sb Home', '-', NULL, 'Tipu Sultan Road', '50', NULL, '23', 'AC not working', '09-18-11090869', '14', '2020-09-18', '11:42:20 AM', 'completed', NULL, '', '2020-10-13', '03:56:00 PM', '366_817fd_Invoice No. 138.pdf', '', '', NULL, NULL, NULL, '2020-09-18', '11:42:08 AM', '1'),
(367, 'c.o. Ammar Sb', '-', NULL, 'Defense', '50', NULL, '23', ' inverter unit\nno cooling\n', '09-18-11094582', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-18', '11:46:45 AM', '1'),
(368, 'Iqra School', '-', NULL, 'Shah/Faisal', '50', NULL, '24', 'Complaint reolodged', '09-18-11092899', '16', '2020-09-18', '12:00:34 PM', 'closed', NULL, '', '2020-10-13', '04:00:06 PM', '368_ed2ee_Invoice 86.pdf', '500', '', NULL, '2020-10-13', '04:00:06 PM', '2020-09-18', '11:56:28 AM', '1'),
(369, 'Nusrat Aunty', '34983032', NULL, 'backside of our house', '50', NULL, '23', 'no cooling', '09-18-04093027', '16', '2020-09-19', '12:42:12 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-18', '04:28:30 PM', '1'),
(370, 'Tri Star Education', '123', NULL, 'Office', '50', NULL, '23', 'AC sey pani gir raha hai', '09-24-12092662', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-09-24', '12:17:26 PM', '1'),
(371, 'Auto com', 'zohair cell', NULL, 'west wharf', '50', NULL, '31', 'chang hong ruba 45\" turns on and off again again', '10-02-12102339', '23', '2020-10-02', '12:38:52 PM', 'closed', NULL, '', NULL, NULL, '371_5e627_visit charges.pdf', '500', '', NULL, '2020-10-08', '11:28:21 AM', '2020-10-02', '12:37:23 PM', '1'),
(372, 'Iftikhaar Sahab Bridgeview', '-', NULL, 'Bridgeview Apartment', '50', NULL, '23', 'AC no cooling', '10-05-01104997', '16', '2020-10-09', '11:55:52 AM', 'closed', NULL, '', NULL, NULL, '372_5142d_SR137.pdf', '1000', '', NULL, '2020-10-13', '03:10:44 PM', '2020-10-05', '01:04:49 PM', '1'),
(373, 'Nadeem uncle(Roomi Aunty)', '-', NULL, 'Defense', '50', NULL, '23', '-AC no cooling in umer room\n-AC indoor position change\n-2 remote\n', '10-09-12101413', '15', '2020-10-13', '03:56:54 PM', 'completed', NULL, '', '2020-10-15', '12:08:19 PM', '373_55540_Invoice 130.pdf', '', '', NULL, NULL, NULL, '2020-10-09', '12:02:14 PM', '1'),
(374, 'Hussain Antaria', 'Aqeela sahiba03002369876', NULL, '17-C', '50', NULL, '26', NULL, '10-09-03102648', '17', '2020-10-09', '03:24:41 PM', 'closed', NULL, '', NULL, NULL, '374_fd18d_visit charges.pdf', '700', '', NULL, '2020-10-13', '03:08:02 PM', '2020-10-09', '03:23:26 PM', ''),
(375, 'Zafar BASF Maintenance', '-', NULL, 'Shahrah-e-Faisal Head office', '50', NULL, '23', 'AC Shifting \nSend Gas Cylinder 410 Gas\nAC check for leak\nsend Pipe 1.5 ton kenwood inverter', '10-09-04100322', '14', '2020-10-13', '03:56:41 PM', 'completed', NULL, '', '2020-10-13', '03:57:51 PM', '375_ab92b_Z7.xlsx', '', '', NULL, NULL, NULL, '2020-10-09', '04:57:03 PM', '1'),
(376, 'Arshad Ameerdin Instruments', '-', '', 'Office', '50', NULL, '23', '-AC Drain water leakage\n-AC complaint as well', '10-14-11102883', '15', '2020-10-22', '11:45:13 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-14', '11:45:28 AM', '1'),
(377, 'Mrs. Tahir Tipu Sultan Road', '-', NULL, 'Tipu Sultan Road', '50', NULL, '23', 'AC Installation', '10-14-05102351', '15', '2020-10-15', '12:07:28 PM', 'completed', NULL, '', '2020-10-15', '05:55:07 PM', '377_37f13_djQ6OTEzMDM0ODYzMjUzNDgyNjovdHJhbnNhY3Rpb25zL1RyYW5zYWN0aW9uOg_713.pdf', '', '', NULL, NULL, NULL, '2020-10-14', '05:56:23 PM', '1'),
(378, 'Hussain Hazari', '03219266652', NULL, '34 block A', '50', NULL, '23', 'AC band ho raha hai', '10-15-01104486', '16', '2020-10-15', '05:37:13 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-15', '01:08:44 PM', '1'),
(379, 'Naseem sb AOHS daighter', '-', '', '-', '50', NULL, '23', 'Gas ki badboo kamray main aa rahi hai\nSend on Saturday', '10-16-11105919', '15', '2020-10-19', '05:19:04 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-16', '11:28:59 AM', ''),
(380, 'Salman Sahab - Home', '-', NULL, '-', '50', NULL, '23', 'AC dismantling', '10-16-11101956', '14', '2020-10-24', '03:58:44 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-16', '11:46:19 AM', '1'),
(381, 'basf Factory', '-', NULL, '-', '50', NULL, '23', 'MOnday Factory\nAC NAHIN CHAL RAHAY HAI', '10-16-12103962', '14', '2020-10-19', '12:04:47 PM', 'completed', NULL, '', '2020-10-21', '12:11:41 PM', '381_cac33_Z8.xlsx', '', '', NULL, NULL, NULL, '2020-10-16', '12:56:39 PM', '1'),
(382, 'Rehan Sb', '-', NULL, '-', '50', NULL, 'other', 'Dad know all work', '10-17-04102764', '14', '2020-10-17', '04:41:41 PM', 'completed', NULL, '', '2020-12-09', '01:34:58 PM', NULL, '', '', NULL, NULL, NULL, '2020-10-17', '04:39:27 PM', '1'),
(383, 'KnS', '-', NULL, '-', '50', NULL, 'other', 'Iqbal know all work', '10-17-04102115', '14', '2020-10-17', '04:41:33 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-17', '04:41:21 PM', '1'),
(384, 'Nadeem uncle c.o. Roomi aunty', '-', '', 'Defense', '50', NULL, '23', 'Assalamu Alykum. Gree Ac filled gas last week, but not cooling again.\n-AC change\n-Coil chnage', '10-18-11101151', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-18', '11:51:11 PM', ''),
(385, 'Mustafa Jeevanjee', '-', NULL, 'banglore town', '50', NULL, '23', 'AC Gas charging', '10-19-11102728', '14', '2020-10-19', '05:12:38 PM', 'completed', NULL, '', '2020-10-21', '04:05:35 PM', '385_adf3c_Invoice 145.pdf', '', '', NULL, NULL, NULL, '2020-10-19', '11:45:27 AM', '1'),
(386, 'Zulfiqar Naveena', '0333-3328514', '', 'B-21, cosmos plaza, block 16 near shell petrol pump, Super Highway', '50', NULL, '26', 'Shakeel Bhai know', '10-19-12101439', '17', '2020-10-19', '12:04:33 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-19', '12:02:14 PM', '1'),
(387, 'Ladies', '0333-0228009', NULL, 'R-91, Block-9, KAECHS, Baloch colony', '50', NULL, '26', 'Geyser baar baar band ho raha hai', '10-19-12102867', '17', '2020-10-19', '12:13:43 PM', 'closed', NULL, '', '2020-10-21', '01:23:25 PM', '387_b0a6d_Zero Bill.pdf', '0', '', NULL, '2020-10-21', '01:23:25 PM', '2020-10-19', '12:13:28 PM', '1'),
(388, 'Abdul wahab son of saleem dhobi', 'Zohair cell', NULL, '-', '50', NULL, '26', 'Put instant geyser in car', '10-19-01105123', '17', '2020-10-19', '05:16:19 PM', 'completed', NULL, '', '2020-10-24', '03:48:21 PM', '388_66c1d_Invoice 150.pdf', '', '', NULL, NULL, NULL, '2020-10-19', '01:45:51 PM', '1'),
(389, 'ITC building', '34370471 Ext 129', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', '3 AC installation', '10-20-11100517', '14', '2020-10-20', '11:37:27 AM', 'completed', NULL, '', '2020-10-21', '01:21:57 PM', '389_106eb_Invoice 149.pdf', '', '', NULL, NULL, NULL, '2020-10-20', '11:37:05 AM', '1'),
(390, '-', '-', NULL, 'Burhani residency', '50', NULL, '26', 'Shakeel bhai know', '10-21-11103753', '17', '2020-10-21', '11:39:29 AM', 'completed', NULL, '', '2020-10-21', '02:40:28 PM', '390_5788f_SR 151.pdf', '', '', NULL, NULL, NULL, '2020-10-21', '11:38:37 AM', '1'),
(391, 'Mrs. Saleem', '03008207313', NULL, 'B-88, KDA officers society Block A near Masjid Umer', '50', NULL, '26', 'Geyser ka burner nahin jal raha albatta pilot jal raha hai', '10-21-12103385', '14', '2020-10-24', '03:53:31 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-21', '12:15:33 PM', '1'),
(392, 'basf', '-', NULL, 'Head Office', '50', NULL, '23', 'AC indoor cover change', '10-21-01101050', '14', '2020-10-21', '01:17:28 PM', 'completed', NULL, '', '2020-10-31', '11:59:10 AM', '392_2e06c_Z9.xlsx', '', '', NULL, NULL, NULL, '2020-10-21', '01:17:10 PM', '1'),
(393, 'Mania Sahab', '0300-8238846', NULL, 'House nO. 5, opp. medicare hospital', '50', NULL, '26', 'Too much gas bill due to geyser', '10-21-04103791', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-21', '04:08:37 PM', '1'),
(394, 'c.o. Omer', '-', NULL, '-', '50', NULL, '23', NULL, '10-22-01102891', '16', '2020-10-22', '01:02:41 PM', 'completed', NULL, '', '2020-10-26', '12:03:40 PM', NULL, '', '', NULL, NULL, NULL, '2020-10-22', '01:02:28 PM', '1'),
(395, 'Baloch milk shop', 'dad cell log', NULL, 'Baloch milk shop', '50', NULL, '23', 'AC service', '10-22-07103146', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-22', '07:08:31 PM', '1'),
(396, 'Boy came', '0303-286675', NULL, 'Flat no. 13, 4th Floor, Fatma Square, near Maqbool Masjid above Asad Hotel', '50', NULL, '26', 'Shakeel bhai know complaint', '10-23-05105323', '17', '2020-10-24', '03:53:03 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-23', '05:54:53 PM', '1'),
(397, 'Shahrukh bhai', '-', NULL, 'Navy housing scheme', '50', NULL, '23', 'Can you send one technician for 30 minutes\nOne AC 8s not cooling properly plus not draining water\n', '10-26-10104039', '14', '2020-11-02', '05:53:26 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-26', '10:03:40 PM', '1'),
(398, 'Mumtaz Ali', '0330-4152666', NULL, '198 koh e saar view hill park flat no. A-3 first floor', '50', NULL, '26', NULL, '10-29-11102714', '15', '2020-10-29', '01:46:48 PM', 'closed', NULL, '', NULL, NULL, '398_d695c_visit charges.pdf', '300', '', NULL, '2020-10-29', '01:47:28 PM', '2020-10-29', '11:30:27 AM', ''),
(399, '-', '-', NULL, 'Faisal Arcade', '50', NULL, '26', 'After 3:00\nShakeel bhai know complaint', '10-29-11104238', '17', '2020-10-31', '12:24:45 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-29', '11:56:42 AM', '1'),
(400, 'Salman Sb Home', '0345-8299944', NULL, 'Defense', '50', NULL, '23', 'Saturday First Half\nCheck if pipes are not lea', '10-29-12101963', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-29', '12:27:19 PM', '1'),
(401, 'Mohd . Hanif', '0300-2008045', NULL, 'Flat no. 702, paint house, arsal house above pizzza one/pizza max', '50', NULL, '26', 'Geyser on nahin ho raha ', '10-31-12102695', '15', '2020-10-31', '02:28:38 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-10-31', '12:42:26 PM', '1'),
(402, 'Baloch colony', '-', NULL, 'Baloch colony', '50', NULL, '26', 'Thermostat change', '11-02-02110554', '17', '2020-11-03', '12:44:22 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-02', '02:18:05 PM', '1'),
(403, 'Mr. Malik Farooq Javed', '0307-8295404', NULL, '40-H, Block 6, PECHS', '50', NULL, '23', 'AC Dismantling, packing and shifting', '11-02-05110887', '14', '2020-11-02', '06:20:32 PM', 'completed', NULL, '', '2020-11-05', '06:31:52 PM', '403_eac19_SI-000094.pdf', '', '', NULL, NULL, NULL, '2020-11-02', '05:55:08 PM', '1'),
(404, 'Naseem', '-', NULL, 'AOHS', '50', NULL, '26', 'Geyser baar bar bujh raha hai', '11-04-11110070', '22', '2020-11-04', '03:41:23 PM', 'completed', NULL, '', '2020-11-07', '02:16:27 PM', NULL, '', '', NULL, NULL, NULL, '2020-11-04', '11:44:00 AM', '1'),
(405, 'Naveed Sb Iqra', '-', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'AC Shifting', '11-04-03110065', '14', '2020-11-04', '03:43:13 PM', 'closed', NULL, '', NULL, NULL, '405_29de3_SI-000095.pdf', '15000', '', NULL, '2020-11-07', '02:07:40 PM', '2020-11-04', '03:43:00 PM', '1'),
(406, 'basf', '-', NULL, '-', '50', NULL, '23', 'Direct phone came to employee', '11-05-03115337', '15', '2020-11-05', '03:42:12 PM', 'completed', NULL, '', '2020-11-09', '12:07:13 PM', '406_e0c97_Z10.xlsx', '', '', NULL, NULL, NULL, '2020-11-05', '03:41:53 PM', '1'),
(407, 'ITC', '-', NULL, '-', '50', NULL, '23', '2 AC installation', '11-05-04112763', '14', '2020-11-05', '06:25:30 PM', 'completed', NULL, 'Bill has been made', '2020-11-10', '03:49:41 PM', NULL, '', '', NULL, NULL, NULL, '2020-11-05', '04:50:27 PM', '1'),
(408, 'Mr. Amir', '0321-2802037', NULL, 'New Home ', '50', NULL, '23', 'AC installation 2 no.', '11-06-12110326', '15', '2020-11-07', '12:49:29 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-06', '12:19:03 PM', '1'),
(409, 'Nadeem uncle (Roomi)', '-', NULL, 'Defense', '50', NULL, '23', 'Ruba room AC', '11-06-12112924', '22', '2020-11-11', '12:36:34 PM', 'completed', NULL, '', '2020-11-11', '12:38:21 PM', '409_7d429_SI-108.pdf', '', '', NULL, NULL, NULL, '2020-11-06', '12:35:29 PM', '1'),
(410, 'Ummul baneen', '03008262421', NULL, '69-A mian muhd rafi road', '50', NULL, '26', NULL, '11-07-11115072', '17', '2020-11-07', '01:57:09 PM', 'completed', NULL, '', '2020-11-07', '02:10:05 PM', NULL, '', '', NULL, NULL, NULL, '2020-11-07', '11:40:50 AM', ''),
(411, 'Imaad s/o Shakeel Siddiqui', '-', NULL, 'Residence', '50', NULL, '25', 'Light gone, and when light came back, deep freezer isnâ€™t turning on', '11-10-10115434', '15', '2020-11-10', '03:46:35 PM', 'completed', NULL, '', '2020-11-11', '12:43:26 PM', '411_2fba1_SI-109.pdf', '', '', NULL, NULL, NULL, '2020-11-10', '10:25:54 AM', ''),
(412, 'Tri Star', '-', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'AC installation', '11-12-12112631', '14', '2020-11-12', '12:20:49 PM', 'completed', NULL, '', '2020-11-13', '03:18:40 PM', '412_5338e_SI-000112.pdf', '', '', NULL, NULL, NULL, '2020-11-12', '12:20:26 PM', '1'),
(413, 'Yahya bhai', '0321-9290871', NULL, '171 block A, adamjee nagar, backside makkah masjid', '50', NULL, '26', 'geyser baar bujh raha hai', '11-12-12112234', '15', '2020-11-12', '05:01:27 PM', 'closed', NULL, '', '2020-11-14', '05:10:40 PM', '413_22b0f_SI-000115.pdf', '3000', 'Rs.500 discount given', NULL, '2020-11-14', '05:29:40 PM', '2020-11-12', '12:43:22 PM', '1'),
(414, 'Abdul Hameed Home', '-', NULL, 'Gulshan', '50', NULL, '23', 'AC installation', '11-13-11115349', '14', '2020-11-13', '03:15:48 PM', 'completed', NULL, '', '2020-11-13', '05:43:04 PM', '414_5108f_SI-000113.pdf', '', '', NULL, NULL, NULL, '2020-11-13', '11:45:53 AM', '1'),
(415, 'Tri Star Factory', '-', NULL, 'SITE', '50', NULL, '23', 'Installed AC no gas', '11-13-05115776', '22', '2020-11-14', '12:53:16 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-13', '05:19:57 PM', '1'),
(416, 'Malik Farooq Jawaid Sahab', '-', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'AC Dismantling', '11-14-12114662', '14', '2020-11-14', '12:33:48 PM', 'closed', NULL, '', NULL, NULL, '416_31f24_SI-000094.pdf', '1000', '', NULL, '2020-11-14', '05:20:42 PM', '2020-11-14', '12:32:46 PM', '1'),
(417, 'Mr. Kashif', '03008290994', NULL, 'A-303, 3rd Floor, Rao Israr Heights, Block 13, Gulistan-e-Jauhar opp. Rabia city', '50', NULL, '26', NULL, '11-14-01111776', '14', '2020-11-14', '02:11:32 PM', 'closed', NULL, '', NULL, NULL, '417_7cc96_visit charges.pdf', '500', '', NULL, '2020-11-16', '11:34:18 AM', '2020-11-14', '01:35:17 PM', '1'),
(418, 'Habib Sahab', '0333-3734860', NULL, 'B-7, Saifi square, 1st floor, adjacent ameer khusro road, shabbirabad block B, chai gari k samnay', '50', NULL, '26', 'Geyser buhat zayada garam kar raha hai even on slow', '11-14-03115997', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-14', '03:05:59 PM', '1'),
(419, 'Mr. Kashif c.o. Merck', '03008290994', NULL, 'A-303, 3rd Floor, Rao Israr Heights, Block 13, Gulistan-e-Jauhar opp. Rabia city', '50', NULL, '26', 'Geyser thermostat change', '11-16-11112666', '14', '2020-11-18', '12:30:51 PM', 'closed', NULL, '', NULL, NULL, '419_91740_SI-000117.pdf', '3000', '', NULL, '2020-11-18', '12:39:25 PM', '2020-11-16', '11:51:26 AM', '1'),
(420, 'Mustafa Sb', '0333-3047393', NULL, '104-Jauhar Arcade, faymotrs wali gali', '50', NULL, '26', 'Thermostat change', '11-17-02111647', '22', '2020-11-18', '12:19:50 PM', 'closed', NULL, '', NULL, NULL, '420_8f2ae_SI-000119.pdf', '3500', '', NULL, '2020-11-18', '12:30:09 PM', '2020-11-17', '02:58:16 PM', '1'),
(421, 'Juzer', '-', NULL, '402', '50', NULL, '26', NULL, '11-18-11111880', '17', '2020-11-18', '11:50:13 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-18', '11:49:18 AM', '1'),
(422, 'Naveed Sb Iqra School', '-', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'AC Service', '11-18-05114783', '16', '2020-11-18', '05:15:03 PM', 'completed', NULL, '', '2021-01-16', '03:32:16 PM', NULL, '', '', NULL, NULL, NULL, '2020-11-18', '05:14:47 PM', '1'),
(423, 'Defense customer', '-', NULL, 'Defense', '50', NULL, '26', 'Dad noted this complaint', '11-18-06113471', '14', '2020-11-19', '12:59:38 PM', 'closed', NULL, 'Balow was changed', NULL, NULL, '423_15243_SI-000121.pdf', '1000', '', NULL, '2020-11-21', '11:55:51 AM', '2020-11-18', '06:32:34 PM', '1'),
(424, 'Mr. Anwar Kashif Sb', '-', NULL, 'Block 18, gulshan', '50', NULL, '24', 'Fridge checking', '11-20-12111363', '19', '2020-11-27', '12:28:09 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-20', '12:42:13 PM', '1');
INSERT INTO `complaint` (`id`, `name`, `contact_number`, `email`, `address`, `city_ref_id`, `purchase_date`, `item_ref_id`, `description`, `complaint_number`, `technician_ref_id`, `assign_date`, `assign_time`, `status`, `before_trash_status`, `completed_status_desc`, `completed_date`, `completed_time`, `bill_document`, `bill_amount`, `payment_desc`, `closed_status_desc`, `closed_date`, `closed_time`, `insert_date`, `insert_time`, `created_by`) VALUES
(425, 'Minhaj c.o. Asif Bhai former technician and Iqbal WS Ayesha Manzil', '0313-2023346', '', 'Ayesha Manzil', '50', NULL, '26', 'may be thermostat change', '11-21-11114084', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-21', '11:47:40 AM', '1'),
(426, 'Mohd. Farooq', '0300-2156928', NULL, 'M-24/4, Khayaban-e-Saadi, Phase 7, Karachi', '50', NULL, '26', 'Call before sending\nGeyser\'s heating is very low', '11-21-03113072', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-21', '03:00:30 PM', '1'),
(427, 'c.o. Mehdi', '-', NULL, '332, usmania masjid k pas, ayesha hospital', '50', NULL, '26', NULL, '11-21-03113213', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-21', '03:10:32 PM', '1'),
(428, 'Nasir Sahab', '03008236132', NULL, '108-D, off Tipu Sultan Road', '50', NULL, '26', 'pilot bhuj jata hai\napni marzi sa chalta hai(thermostat issue)', '11-23-03114025', '14', '2020-11-23', '03:26:13 PM', 'closed', NULL, '', NULL, NULL, '428_142b0_SI-000127.pdf', '900', '', NULL, '2020-11-25', '01:50:08 PM', '2020-11-23', '03:23:40 PM', '1'),
(429, 'Deloitte employee(beared man)', '-', NULL, '-', '50', NULL, '32', 'Washing Machine belt required. Model No. GNW-930177JD', '11-24-06110881', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-24', '06:47:08 PM', '1'),
(430, 'Rehan Sb', '-', NULL, '-', '50', NULL, '25', 'Quote rates of Waves deep Freezer 13 cubic ft', '11-24-07113729', '22', '2020-12-09', '01:35:39 PM', 'completed', NULL, '', '2020-12-09', '01:35:50 PM', NULL, '', '', NULL, NULL, NULL, '2020-11-24', '07:07:37 PM', '1'),
(431, 'Zohaib', '34394520', NULL, '39-A, Banglore Town', '50', NULL, '26', 'Geyser complaint', '11-25-11112073', '14', '2020-11-25', '01:51:35 PM', 'closed', NULL, '', NULL, NULL, '431_1b3b7_SI-000130.pdf', '4000', '', NULL, '2020-11-25', '03:10:25 PM', '2020-11-25', '11:43:20 AM', '1'),
(432, 'Naseem Sb AOHS', '-', NULL, 'AOHS', '50', NULL, '26', 'Geyser nahin chal raha', '11-25-11113230', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-25', '11:45:32 AM', '1'),
(433, '-', '-', NULL, '-', '50', NULL, '26', 'Geyser delivery\nDad know', '11-25-06113564', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-25', '06:16:35 PM', ''),
(434, 'Mr. Mustafa', '0333-3047393', NULL, 'Flat No. 104, Al-Jauhar Arcade, Old Virtual University wali gali', '50', NULL, '23', 'AC Service', '11-26-04111630', '16', '2020-11-26', '04:46:30 PM', 'closed', NULL, '', NULL, NULL, '434_35a7b_SI-000133.pdf', '600', '', NULL, '2020-11-26', '06:10:17 PM', '2020-11-26', '04:46:16 PM', '1'),
(435, 'Shakeel Sahab', '0300-9292850', NULL, 'F-8, Kokan Society, band gali main', '50', NULL, '26', NULL, '11-27-03110725', '14', '2020-11-28', '12:26:52 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-27', '03:36:07 PM', '1'),
(436, 'Khaleel Sahab', '0300-8216568', NULL, '64-F 2nd Floor , Alfalah Road opp. Alfalah MAsjid, ground floor Khubaib Foundation ', '50', NULL, '26', 'geyser baar baar bhuj raha hai\nburner\nsend at 3:00', '11-28-12112167', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-28', '12:50:21 PM', '1'),
(437, 'Waqas Sahab, otsuka Pakistan', '34528651-54', NULL, 'Shahrah-e-Faisal', '50', NULL, '32', 'Commercial Washing Machine required', '11-30-02111039', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-30', '02:29:10 PM', '1'),
(438, 'Abu bakar sahab', '03440139214', NULL, 'B-67, block 5, KAECHS Near osama ground', '50', NULL, '26', 'New geysee deliver', '11-30-02112019', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-11-30', '02:57:20 PM', ''),
(439, '-', '-', NULL, 'Flat no. 13, Fatma Square', '50', NULL, '26', 'Geyser baar baar bhuj raha hai', '12-01-12122434', '17', '2020-12-01', '12:09:37 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-12-01', '12:02:24 PM', '1'),
(440, 'Naeem Sb Korangi office', '-', NULL, 'Korangi office', '50', NULL, '23', 'AC Shifting from one office room to another\n', '12-02-11122012', '14', '2020-12-02', '11:50:14 AM', 'completed', NULL, 'Bill has been made and sent via whatsapp', '2020-12-08', '02:13:33 PM', NULL, '', '', NULL, NULL, NULL, '2020-12-02', '11:48:20 AM', '1'),
(441, 'Ali Kazmi s/o. Azam Sahab plumber came', 'Sultan 0348-2710038', NULL, 'House No. 29-D', '50', NULL, '26', '20 Gallon/15 Gallon geyser (dad know)deliver\n', '12-02-11125365', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-12-02', '11:56:53 AM', '1'),
(442, 'Naseem Sb', '-', NULL, 'AOHS', '50', NULL, '26', NULL, '12-24-12123271', '14', '2020-12-24', '12:39:10 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2020-12-24', '12:04:32 PM', '1'),
(443, 'An old man came', '0314-2276366', NULL, 'Shakeel bhai know', '50', NULL, '26', 'Geyser on nahin ho raha ', '12-24-12122912', '17', '2020-12-24', '12:38:49 PM', 'completed', NULL, '', '2021-01-11', '12:25:25 PM', NULL, '', '', NULL, NULL, NULL, '2020-12-24', '12:38:29 PM', '1'),
(444, '-', '-', NULL, '81-B, Shabbirabad', '50', NULL, '26', NULL, '12-30-04125962', '15', '2020-12-30', '04:23:09 PM', 'completed', NULL, '', '2021-01-05', '03:22:51 PM', NULL, '', '', NULL, NULL, NULL, '2020-12-30', '04:22:59 PM', '1'),
(445, 'Aslam ', '0300-2259782', '', 'Ground Floor Jamshed Bagh opp. Holy Family Hospital', '50', NULL, '26', 'Deliver Geyser 20 Gallon Pressure on Monday 4-Jan-2021\nAlso Cannon Hood required 34\"', '01-01-12011027', '22', '2021-01-07', '06:35:14 PM', 'completed', NULL, '', '2021-01-07', '06:38:37 PM', '445_f71c2_SaleInvoice-SI-000160-mr-aslam.pdf', '', '', NULL, NULL, NULL, '2021-01-01', '12:50:10 PM', '1'),
(446, 'Shahrukh Bhai', '-', NULL, 'NHS', '50', NULL, '26', 'Geyser baar baar bhuj raha hai', '01-02-03014813', '15', '2021-01-06', '03:49:04 PM', 'completed', NULL, '', '2021-01-12', '12:16:38 PM', '446_bf4b4_SaleInvoice-SI-000163-mr-shahrukh-masood.pdf', '', '', NULL, NULL, NULL, '2021-01-02', '03:52:48 PM', '1'),
(447, 'Nadeem Sb (Roomi)', '-', NULL, 'Defense', '50', NULL, '26', 'Geyser thermostat issue', '01-02-03012738', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-01-02', '03:53:27 PM', '1'),
(448, 'Mrs Basharat ', '0302 4724364', 'Virgo.276@hotmail.com', 'House no 106 Hamza town , 19 km ferozepur road . Near Glaxo welcome laboratories ', '61', '2020-01-03T19:12:04.083Z', '26', 'Geyser is not working since 15 th December n itâ€™s really cold now a days . We need it to b fixed as soon as possible n local plumber canâ€™t understand the problem . We need professional help urgently as old parents at home n we suffering in this cold in spite of spending so much money on this geyser . Please help us on urgent basis . ', '01-04-12015110', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-01-04', '12:16:51 AM', ''),
(449, 'Iqbal Sahab', '0345-2232046', NULL, 'Flat No. B-1, 2nd Floor, Moona PLaza, ', '50', NULL, '26', 'Instant Geyser Compaint', '01-06-01015868', '15', '2021-01-06', '06:14:41 PM', 'closed', NULL, '', NULL, NULL, '449_20fb6_SaleInvoice-SI-000165-iqbal-sahab.pdf', '1500', '', NULL, '2021-01-06', '06:15:09 PM', '2021-01-06', '01:55:58 PM', '1'),
(450, 'Iqbal Hussain Marvi', '0300-2761648', NULL, 'Jameela Mansion, 3rd Floor, Shabbirabad Block A, Amaan autos k ooper', '50', NULL, '24', NULL, '01-11-12015649', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-01-11', '12:33:56 PM', '1'),
(451, 'Yahya Bhai', '0321-9290871', NULL, '171 behind makkah Masjid', '50', NULL, '24', NULL, '01-11-01012389', '14', '2021-01-16', '12:28:27 PM', 'closed', NULL, '', '2021-01-16', '03:26:50 PM', '451_e5b13_SI-000115.pdf', '3000', '', NULL, '2021-01-23', '05:46:12 PM', '2021-01-11', '01:54:23 PM', '1'),
(452, 'Iqbal Patel', '0300-8281582', NULL, '-', '50', NULL, '23', '6 pc. Kenwood req\nF/S REQ', '01-11-06014310', '25', '2021-01-12', '12:44:48 PM', 'trash', 'completed', '', '2021-01-16', '03:31:58 PM', NULL, '', '', NULL, NULL, NULL, '2021-01-11', '06:48:43 PM', '1'),
(453, 'Ashraf Sahab', '0300-2320326', NULL, 'A-96, Block 1, gulshan-e-Iqbal near Total PARCO', '50', NULL, '26', NULL, '01-16-11013635', '14', '2021-01-16', '12:28:10 PM', 'closed', NULL, '', NULL, NULL, '453_857df_SaleInvoice-SI-000175-ashraf-sb-near-mochi-morr.pdf', '800', '', NULL, '2021-01-16', '03:25:33 PM', '2021-01-16', '11:54:36 AM', '1'),
(454, 'Ashraf Sahab', 'dAD CELL', NULL, 'A-104, Block-18', '50', NULL, '26', 'Geyser k ooper sey kaala dhuan nikal raha hai', '01-16-12013039', '14', '2021-01-16', '12:27:37 PM', 'completed', NULL, '', '2021-02-25', '11:06:32 AM', NULL, '', '', NULL, NULL, NULL, '2021-01-16', '12:19:30 PM', '1'),
(455, 'Naila Aunty Nei', '-', NULL, '-', '50', NULL, '26', 'Geyser baar baar bhuj raha hai', '01-18-03014519', '14', '2021-01-18', '06:05:24 PM', 'completed', NULL, '', '2021-01-19', '05:58:24 PM', '455_36f56_SaleInvoice-SI-000179-sohail-kareemi-nei.pdf', '', '', NULL, NULL, NULL, '2021-01-18', '03:29:45 PM', '1'),
(456, 'Shabbir Hazari', '-', NULL, 'Banglore Town', '50', NULL, '24', 'Room Fridge Gas Charge', '01-18-06010155', '14', '2021-01-18', '06:05:14 PM', 'closed', NULL, '', NULL, NULL, '456_ec3e5_SaleInvoice-SI-000178-shabbir-hazari.pdf', '2000', '', NULL, '2021-01-20', '05:31:54 PM', '2021-01-18', '06:05:01 PM', '1'),
(457, 'Shahzaib ', '-', NULL, 'House No. A-7, Block 3-A, Gulistan-e-Jauhar', '50', NULL, '26', 'Kabhi garam paani aa raha hai aur kabhi nahin', '01-26-12012185', '15', '2021-01-26', '12:28:25 PM', 'completed', NULL, '', '2021-01-26', '05:45:48 PM', NULL, '', '', NULL, NULL, NULL, '2021-01-26', '12:15:21 PM', '1'),
(458, 'Shakeel bhai know', '-', NULL, 'Karsaz Road opp. Fan', '50', NULL, '26', 'Shakeel bhai know', '01-26-12012527', '14', '2021-01-26', '05:46:07 PM', 'completed', NULL, '', '2021-01-26', '05:46:23 PM', NULL, '', '', NULL, NULL, NULL, '2021-01-26', '12:16:25 PM', '1'),
(459, 'Danish Sahab', 'Zohair cell', NULL, 'Tipu Sultan Road', '50', NULL, '23', '2 AC 1 ton inverter shifting', '01-29-11015656', '22', '2021-02-01', '03:45:19 PM', 'completed', NULL, '', '2021-02-01', '03:45:38 PM', NULL, '', '', NULL, NULL, NULL, '2021-01-29', '11:28:56 AM', '1'),
(460, 'Shahana Phuppo', '-', NULL, 'Gulshan e Iqbal', '50', NULL, '26', 'Iqbal know', '01-29-05011424', '22', '2021-02-16', '11:48:37 AM', 'completed', NULL, '', '2021-02-16', '11:49:09 AM', NULL, '', '', NULL, NULL, NULL, '2021-01-29', '05:50:14 PM', '1'),
(461, 'Tariq Sahab', '03002737193 / 03062723655', NULL, 'Bungalow No. 123, Banglore Town', '50', NULL, '24', 'compressor is not starting', '02-01-11021841', '15', '2021-02-01', '11:48:57 AM', 'completed', NULL, '', '2021-02-01', '03:46:17 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-01', '11:45:18 AM', '1'),
(462, 'Hussain Hazari', '0300-8256550', NULL, '-', '50', NULL, '24', 'Salaam, please send person at home to repair fridge as it becomes ice in fridge.(Whatsapp msg)', '02-01-11021849', '15', '2021-02-01', '11:48:36 AM', 'completed', NULL, '', '2021-02-02', '12:39:56 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-01', '11:47:18 AM', '1'),
(463, '401 Anum Pride', 'Shakeel Bhai might know', '', '401 Anum Pride', '50', NULL, '26', 'baar baar bujh raha hai', '02-01-11022091', '14', '2021-02-01', '03:45:02 PM', 'completed', NULL, '', '2021-02-02', '12:39:02 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-01', '11:48:20 AM', '1'),
(464, 'Shabber Zaidi c.o. Sarwat KU', '03332278993', NULL, 'Flat No. 9, Block-6, Pakistan Housing Authority, Gulistan-e-Jauhar Block-10 near Kamran Chowrangi', '50', NULL, '26', 'Geyser sey gas nikal rahi hai', '02-01-12020563', '14', '2021-02-02', '12:06:18 PM', 'completed', NULL, '', '2021-02-02', '12:37:23 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-01', '12:09:05 PM', '1'),
(465, 'Naeem', '-', NULL, '26th street', '50', NULL, '25', '', '02-01-12020542', '15', '2021-02-02', '12:07:02 PM', 'closed', NULL, '', NULL, NULL, '465_c26b7_SaleInvoice-SI-000197-mr-naeem-sb-relative.pdf', '4000', '', NULL, '2021-02-02', '05:44:51 PM', '2021-02-01', '12:55:05 PM', '1'),
(466, 'Molvi Ateeq Sahab', '-', NULL, 'Sattar Masjid', '50', NULL, '29', 'Microwave is sparking', '02-03-05020932', '21', '2021-02-03', '05:33:27 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-02-03', '05:33:09 PM', '1'),
(467, 'Ferozsons', '-', NULL, 'Shahra-e-Faisal', '50', NULL, '23', 'Annual ACs maintenance', '02-03-05022129', '15', '2021-02-04', '11:44:58 AM', 'completed', NULL, '', '2021-02-12', '03:09:49 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-03', '05:34:21 PM', '1'),
(468, 'Muhammad', '0334-3552603', NULL, 'Bridgeview Apartment', '50', NULL, '24', 'Side by side fridge inquiry of Haier', '02-04-04025422', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-02-04', '04:42:54 PM', '1'),
(469, 'Zain KU', '-', NULL, 'Karachi Uni', '50', NULL, '23', 'Kenwood AC repair', '02-11-11024892', '14', '2021-02-11', '03:24:35 PM', 'completed', NULL, '', '2021-02-20', '11:51:40 AM', NULL, '', '', NULL, NULL, NULL, '2021-02-11', '11:57:48 AM', '1'),
(470, 'Rehan Sb', '-', NULL, 'Defense', '50', NULL, '23', 'Dad know all work', '02-13-06023683', '14', '2021-02-15', '03:36:00 PM', 'completed', NULL, '', '2021-02-16', '11:47:00 AM', NULL, '', '', NULL, NULL, NULL, '2021-02-13', '06:54:36 PM', '1'),
(471, 'Asad sb', '-', NULL, 'Tipu sultan road', '50', NULL, '23', 'AC dismantling and new AC installation\nKit was also given', '02-13-06023772', '14', '2021-02-15', '03:35:14 PM', 'completed', NULL, '', '2021-02-16', '11:47:42 AM', NULL, '', '', NULL, NULL, NULL, '2021-02-13', '06:55:37 PM', '1'),
(472, 'Shabbir Hazari', '-', NULL, 'Banglore town', '50', NULL, '24', 'Bed room fridge again same issue', '02-15-09022417', '15', '2021-02-16', '11:23:34 AM', 'completed', NULL, '', '2021-02-25', '11:06:08 AM', NULL, '', '', NULL, NULL, NULL, '2021-02-15', '09:23:24 PM', ''),
(473, 'Saqib Sb Naveena(Contact Person Tariq)', '-', NULL, 'Defense', '50', NULL, '23', 'All AC Service', '02-16-11021169', '15', '2021-02-16', '11:23:25 AM', 'completed', NULL, '', '2021-03-03', '07:33:22 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-16', '11:23:11 AM', '1'),
(474, 'Hassan', '-', NULL, 'Whatsapp', '50', NULL, '26', 'Geyser survey', '02-17-05020951', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-02-17', '05:49:09 AM', '1'),
(475, 'Zaeem Sb, Yousuf Adil Chartered Accountants', '-', NULL, '-', '50', NULL, '23', 'Gree AC saada 2.5 Ton', '02-19-11025622', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-02-19', '11:42:56 AM', '1'),
(476, 'Munnawar PAF', '-', NULL, 'Jaffer Tayyar Society', '50', NULL, '23', 'AC Service', '02-20-06020766', '15', '2021-02-25', '11:06:50 AM', 'completed', NULL, '', '2021-02-25', '11:07:05 AM', NULL, '', '', NULL, NULL, NULL, '2021-02-20', '06:55:07 PM', '1'),
(477, 'Zain KU', '-', NULL, 'Khi uni', '50', NULL, '23', 'AC service of many ACs', '02-20-06022482', '14', '2021-02-23', '12:31:20 PM', 'completed', NULL, '', '2021-03-03', '07:31:47 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-20', '06:56:24 PM', '1'),
(478, 'Shabbir Hazari', '-', NULL, 'Bangalore Town', '50', NULL, '23', 'Ac service  4 humara or 7 bacho kA ghar defence ma', '02-20-06024399', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-02-20', '06:59:43 PM', '1'),
(479, 'Imaad S/o. Shakeel Siddiqui', '-', NULL, 'AOHS', '50', NULL, '23', 'AC installation and all AC service', '02-24-11022467', '14', '2021-02-27', '02:39:16 PM', 'completed', NULL, '', '2021-03-09', '11:30:51 AM', NULL, '', '', NULL, NULL, NULL, '2021-02-24', '11:07:24 AM', '1'),
(480, 'Dr.  Dispenser', '-', NULL, '-', '50', NULL, '28', 'Dispenser needs repairing', '02-24-11020224', '15', '2021-02-24', '11:53:40 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-02-24', '11:53:02 AM', '1'),
(481, 'Anwar Kashif Sahab', '-', NULL, 'Block-18, Gulshan-e-Iqbal', '50', NULL, '23', 'AC Service Normal', '02-25-05020129', '14', '2021-02-27', '02:38:47 PM', 'completed', NULL, '', '2021-03-06', '03:48:49 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-25', '05:45:01 PM', '1'),
(482, 'Friend of Arshad', '03452876821', NULL, 'C-centre k peechay wali gali near Zafar Bakery (Farrukh know)', '50', NULL, '24', NULL, '02-26-12025896', '14', '2021-02-26', '06:59:32 PM', 'completed', NULL, '', '2021-03-01', '11:06:23 AM', NULL, '', '', NULL, NULL, NULL, '2021-02-26', '12:59:58 PM', '1'),
(483, 'Hussain Hazari', '-', NULL, 'Banglore Town', '50', NULL, '23', 'AC Service', '02-27-11023071', '15', '2021-02-27', '02:38:32 PM', 'completed', NULL, '', '2021-03-03', '07:30:54 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-27', '11:33:30 AM', '1'),
(484, 'Mrs. Asif PTA', '-', NULL, 'Defense', '50', NULL, '23', 'AC Check and service', '02-27-11021519', '14', '2021-03-06', '03:53:49 PM', 'completed', NULL, '', '2021-03-06', '03:55:17 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-27', '11:34:15 AM', '1'),
(485, 'Quaid Johar Sahab', '-', NULL, '102 Anum Block A, above Askari ', '50', NULL, '23', 'AC installation\nsend on monday', '02-27-12023441', '14', '2021-03-02', '12:35:39 PM', 'completed', NULL, '', '2021-03-03', '06:05:45 PM', NULL, '', '', NULL, NULL, NULL, '2021-02-27', '12:45:34 PM', '1'),
(486, 'SM Saleem Sahab', '-', NULL, 'Karsaz Road', '50', NULL, '23', 'AC Service', '03-01-12034914', '14', '2021-03-05', '06:00:06 PM', 'completed', NULL, '', '2021-03-09', '11:29:37 AM', NULL, '', '', NULL, NULL, NULL, '2021-03-01', '12:14:49 PM', '1'),
(487, 'Faisal Abdullah', '03333383993', NULL, 'House NO. 5, Street 9, Falcon Complex', '50', NULL, '25', 'no cooling in caravell no frost deep freezer', '03-01-04030517', '14', '2021-03-02', '12:35:57 PM', 'completed', NULL, '', '2021-03-03', '12:03:48 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-01', '04:37:05 PM', '1'),
(488, 'Captain Khalid', '-', NULL, 'Defense Phase 8', '50', NULL, '23', 'All AC Service', '03-01-04031374', '14', '2021-03-01', '04:39:54 PM', 'completed', NULL, '', '2021-03-03', '01:44:25 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-01', '04:39:13 PM', '1'),
(489, 'Mrs. Zohair', '0321-2040358', NULL, 'Opp. Showroom', '50', NULL, '23', '1 Ton AC required', '03-02-01033332', '25', '2021-03-03', '07:35:01 PM', 'completed', NULL, '', '2021-03-04', '12:14:11 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-02', '01:31:33 PM', '1'),
(490, 'Quaid Jauhar Sahab', '030024459127', NULL, 'Flat No. 12, 2nd Floor, Lacewala Manzil', '50', NULL, '23', 'AC service(Master)\n', '03-02-02032273', '16', '2021-03-03', '07:34:42 PM', 'completed', NULL, '', '2021-03-06', '03:48:03 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-02', '02:28:22 PM', '1'),
(491, 'Ferozsons', '-', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'AC deliever and install', '03-02-02033061', '14', '2021-03-03', '07:34:14 PM', 'completed', NULL, '', '2021-03-06', '03:47:02 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-02', '02:31:30 PM', '1'),
(492, 'Mahmood Sahab', 'Son Ather 03002503942 / self 03362776804', NULL, '13-A. Overseas Co-operative Housing ociety, Ameer khusro rOad Opp. Kamaal Park', '50', NULL, '26', 'Geyser check', '03-03-04034040', '17', '2021-03-03', '04:25:39 PM', 'completed', NULL, '', '2021-03-09', '04:54:57 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-03', '04:07:40 PM', '1'),
(493, 'Shabbir Sahab KDA', '-', NULL, '-', '50', NULL, '23', 'AC Service', '03-03-04032235', '15', '2021-03-04', '01:02:29 PM', 'completed', NULL, '', '2021-03-17', '04:30:23 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-03', '04:21:22 PM', '1'),
(494, 'Saqib Sahab Naveena', '-', NULL, 'Defense', '50', NULL, '23', 'AC indoor water dropping', '03-04-01032369', '15', '2021-03-06', '03:53:29 PM', 'completed', NULL, '', '2021-03-06', '03:54:42 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-04', '01:03:23 PM', '1'),
(495, 'image bahadurabad', '-', NULL, 'bahadurabad', '50', NULL, '23', 'AC Service', '03-04-03033584', '15', '2021-03-06', '12:15:26 PM', 'completed', NULL, '', '2021-03-17', '02:42:07 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-04', '03:34:35 PM', '1'),
(496, 'Nizam Sahab Tipu Sultan Road', '-', '', 'Banglore Town', '50', NULL, '23', 'Send Quotaion first\nAC Installation', '03-05-05034485', '14', '2021-03-09', '12:08:17 PM', 'completed', NULL, '', '2021-03-09', '02:19:53 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-05', '05:59:44 PM', '1'),
(497, 'Dr. Moona', '-', NULL, '-', '50', NULL, '23', 'Gree 1.5 Ton inverter\nHaier 1.5 Ton sada\n1st half or till 2 pm\ncall before sending', '03-06-04030591', '14', '2021-03-17', '12:53:29 PM', 'completed', NULL, '', '2021-03-17', '02:38:56 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-06', '04:00:05 PM', '1'),
(498, 'Abdullah Metchem', '03332244732', NULL, 'Residence and Office', '50', NULL, '23', 'Tell AC Service discounted price ', '03-08-04032099', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-03-08', '04:40:20 PM', '1'),
(499, 'Mustafa Jeevajee', '-', NULL, 'Banglore Town', '50', NULL, '23', 'AC check and service', '03-08-04031532', '22', '2021-03-11', '11:35:53 AM', 'completed', NULL, '', '2021-03-11', '11:43:00 AM', NULL, '', '', NULL, NULL, NULL, '2021-03-08', '04:51:15 PM', '1'),
(500, 'Zia Sahab c.o Papa', '0334-3874367', '', 'Flat no. 606B, Anum Pride above Askari Bank', '50', NULL, 'other', 'Plumber required\n', '03-10-12035081', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-03-10', '12:18:50 PM', '1'),
(501, 'Zoaib Marvi', '34394520', NULL, '39-A Shabbirabad, syedena Zoiab Road', '50', NULL, '26', 'Pilot installation', '03-11-10035818', '17', '2021-03-11', '10:05:58 AM', 'completed', NULL, '', '2021-03-12', '12:00:50 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-11', '10:03:58 AM', '1'),
(502, 'Zohaib Azad', '03322052827', '', '69-R PECHS Block 6 near Ambala Bakery', '50', NULL, '23', 'PEL 1 ton inverter', '03-11-05034857', '14', '2021-03-11', '07:21:38 PM', 'completed', NULL, '', '2021-03-12', '12:00:06 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-11', '05:06:48 PM', '1'),
(503, 'SM Saleem Sahab', '-', NULL, 'Karsaz Road', '50', NULL, '23', 'AC noise problem', '03-12-12034517', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-03-12', '12:17:45 PM', '1'),
(504, 'image Zamzama Outlet', '-', NULL, 'Zamzama', '50', NULL, '23', 'AC work continue\nSend on Monday', '03-12-05030487', '22', '2021-04-17', '11:54:38 AM', 'completed', NULL, '', '2021-04-20', '12:24:54 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-12', '05:17:04 PM', '1'),
(505, 'Khursheed Khan Associates', '-', NULL, 'Tipu Sultan Road', '50', NULL, '23', '', '03-13-03032952', '14', '2021-03-13', '03:15:40 PM', 'completed', NULL, '', '2021-03-17', '12:21:11 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-13', '03:15:29 PM', '1'),
(506, 'Naveena ', '-', NULL, '-', '50', NULL, '23', NULL, '03-13-03031082', '22', '2021-03-24', '12:06:52 PM', 'completed', NULL, '', '2021-03-24', '12:07:02 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-13', '03:16:10 PM', '1'),
(507, 'Asad sb', '-', NULL, 'Tipu sultan road', '50', NULL, '26', NULL, '03-14-09031749', '17', '2021-03-19', '07:41:59 PM', 'completed', NULL, '', '2021-03-20', '02:11:34 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-14', '09:02:17 PM', ''),
(508, 'Imaad s/o. Shakeel Siddiqui', '-', NULL, 'AOHS-', '50', NULL, '23', 'Children room AC smell issue', '03-15-11034698', '16', '2021-03-17', '12:47:30 PM', 'completed', NULL, '', '2021-03-19', '04:26:46 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-15', '11:22:46 AM', '1'),
(509, 'Ali Mooney TSA', '-', NULL, 'B 3 205 2nd Floor Afshan Apartment Soldier Bazaar no. 3', '50', NULL, '23', 'AC no gas', '03-15-11031776', '14', '2021-03-17', '12:52:00 PM', 'completed', NULL, '', '2021-04-15', '09:39:01 AM', NULL, '', '', NULL, NULL, NULL, '2021-03-15', '11:25:17 AM', '1'),
(510, 'Naila Aunty Nei', '-', NULL, 'Block 18 Gulshan-e-Iqbal Karachi', '50', NULL, '23', 'AC Check\nsend before 2 PM', '03-17-12031158', '15', '2021-03-17', '12:53:08 PM', 'completed', NULL, '', '2021-03-19', '04:24:46 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-17', '12:37:11 AM', '1'),
(511, 'Zameer Sahab Query', 'Small Phone has', NULL, 'Ittehaad Park', '50', NULL, '23', '1.5 Ton inverter Query', '03-17-07034259', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-03-17', '07:19:42 AM', '1'),
(512, 'Mrs. Khurram', '0321-8986721', NULL, '-', '50', NULL, '25', NULL, '03-17-02035627', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-03-17', '02:09:56 PM', '1'),
(513, 'Shabana Asif', '-', NULL, '72/1, Street 21, Off. Khayaban-e-Hilal, DHA Phase VI', '50', NULL, '23', 'new AC install', '03-17-04030320', '15', '2021-03-18', '05:04:12 PM', 'completed', NULL, '', '2021-03-19', '04:23:36 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-17', '04:32:03 PM', '1'),
(514, 'Izzat khan', '03022593284', NULL, 'Malang hotel, Pathan colony, ', '50', NULL, '23', NULL, '03-19-04035486', '15', '2021-03-19', '07:40:41 PM', 'completed', NULL, '', '2021-03-22', '12:14:15 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-19', '04:29:54 PM', '1'),
(515, 'Shabbir sahab KDA', '-', NULL, '-', '50', NULL, '23', 'AC indoor service', '03-20-11032176', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-03-20', '11:43:21 AM', ''),
(516, 'Jawaid Ul Hassan Block 18 Gulshan', '03002271341', NULL, 'B-146, Block 18, Gulshan-e-Iqbal', '50', NULL, '23', 'AC Install ', '03-20-07033833', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-03-20', '07:11:38 PM', '1'),
(517, 'Imaad sb ', '-', NULL, 'Falcon', '50', NULL, '23', 'AC repair', '03-21-06034087', '16', '2021-03-22', '01:06:30 PM', 'completed', NULL, '', '2021-03-25', '11:52:27 AM', NULL, '', '', NULL, NULL, NULL, '2021-03-21', '06:35:40 AM', ''),
(518, 'Ali jamshed CF', '-', NULL, 'Gulshan', '50', NULL, '23', 'AC service normal', '03-21-12031641', '22', '2021-04-15', '05:14:52 PM', 'completed', NULL, '', '2021-04-20', '02:50:01 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-21', '12:30:16 PM', ''),
(519, 'Aqeel khaloo', '-', NULL, 'Dubai', '50', NULL, '31', 'LED valuation', '03-21-12031058', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-03-21', '12:31:10 PM', ''),
(520, 'Naseem Sb', '-', NULL, '-', '50', NULL, '23', 'AC Service', '03-24-11035569', '15', '2021-03-24', '11:52:18 AM', 'completed', NULL, '', '2021-04-15', '05:03:46 PM', NULL, '', '', NULL, NULL, NULL, '2021-03-24', '11:51:55 AM', '1'),
(521, 'Maria Bhabi', '-', NULL, 'Block 17, Gulshan', '50', NULL, '23', 'ac is not working', '04-12-05045539', '16', '2021-04-15', '10:10:40 AM', 'completed', NULL, '', '2021-04-20', '12:19:48 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-12', '05:59:55 PM', '1'),
(522, 'Hussain Hazari', '-', NULL, 'Banglore Town', '50', NULL, '23', 'repaired AC check', '04-13-09043187', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-04-13', '09:22:31 AM', '1'),
(523, 'Mohsin Sahab', '03152410520', NULL, 'B-292, Block 4 ,Baloch Colony (thanay k samnay wali gali)', '50', NULL, '26', 'geyser on nahin ho raha', '04-13-10043770', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-04-13', '10:55:37 AM', '1'),
(524, 'Shariq(Techno Geyser)', '-', '', '-', '50', NULL, '23', 'AC dismantling(Dad know)', '04-13-11045359', '22', '2021-04-17', '12:21:03 PM', 'completed', NULL, '', '2021-04-17', '12:22:33 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-13', '11:23:53 AM', '1'),
(525, 'Shakeel Ikram', '-', NULL, 'Gulshan-e-Iqbal', '50', NULL, '23', 'AC Service Normal', '04-13-12043514', '16', '2021-04-15', '10:10:50 AM', 'completed', NULL, '', '2021-04-20', '12:05:13 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-13', '12:36:35 PM', '1'),
(526, 'Hammad Moazzam(Logistic Edens)', '-', NULL, 'Behind Hohar Chambers', '50', NULL, '23', 'AC Service', '04-14-11043259', '14', '2021-04-14', '02:30:48 PM', 'completed', NULL, '', '2021-04-15', '05:02:15 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-14', '11:09:32 AM', '1'),
(527, 'Molvi Sahab', '-', NULL, '-', '50', NULL, '23', 'Ask dad about bill', '04-17-11041017', '22', '2021-04-17', '11:31:00 AM', 'completed', NULL, '', '2021-04-20', '12:07:17 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-17', '11:30:10 AM', '1'),
(528, 'Irfan Saleem Sahab', '-', NULL, 'Karsaz Road', '50', NULL, '23', 'AC Drain clearing', '04-17-12041865', '14', '2021-04-17', '12:20:35 PM', 'completed', NULL, '', '2021-04-20', '11:42:55 AM', NULL, '', '', NULL, NULL, NULL, '2021-04-17', '12:20:18 PM', '1'),
(529, 'Kamran', '03002140710', NULL, 'Flat No. 2, Ground Floor, Plot No. 70N, Block-2, PECHS (Noor Masjid Ground backside)', '50', NULL, '23', 'AC Service', '04-17-04045534', '15', '2021-04-20', '12:24:18 PM', 'completed', NULL, '', '2021-04-22', '02:25:42 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-17', '04:45:55 PM', '1'),
(530, 'Mushtaq Sahab', '-', NULL, '-', '50', NULL, '23', 'repaired AC Check', '04-19-12042316', '22', '2021-05-18', '07:36:15 PM', 'completed', NULL, '', '2021-05-18', '07:36:27 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-19', '12:38:23 PM', '1'),
(531, 'Anwar Feroz(Home)', 'Dad Cell', NULL, 'KDA Officers', '50', NULL, '23', 'Gas charged AC not cooling\nAC Complaint', '04-24-01044155', '14', '2021-04-26', '12:18:02 PM', 'completed', NULL, '', '2021-05-10', '05:12:19 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-24', '01:53:41 PM', '1'),
(532, 'Umer(Old worker)', '-', NULL, 'nani house', '50', NULL, '24', 'Dad know', '04-24-04043754', '22', '2021-04-29', '02:32:54 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-04-24', '04:03:37 PM', '1'),
(533, 'Tariq c.p. Tariq Sahab', '-', NULL, 'Defense', '50', NULL, '23', 'AC check', '04-26-12044494', '15', '2021-04-26', '02:52:21 PM', 'completed', NULL, '', '2021-04-29', '11:04:57 AM', NULL, '', '', NULL, NULL, NULL, '2021-04-26', '12:05:44 PM', '1'),
(534, 'Fayyaz Sahab', '-', NULL, '87 Banglore Town', '50', NULL, '23', 'AC check', '04-26-12040792', '14', '2021-04-28', '12:40:20 PM', 'completed', NULL, '', '2021-04-29', '03:34:26 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-26', '12:11:07 PM', '1'),
(535, 'Naila Aunty Nei', '-', NULL, 'Block 18, Gulshan', '50', NULL, '23', 'Repaired AC again problem', '04-26-12043466', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-04-26', '12:14:34 PM', '1'),
(536, 'Salman Sahab Home', '-', NULL, 'Defense', '50', NULL, '23', NULL, '04-26-04040468', '15', '2021-04-26', '04:19:17 PM', 'completed', NULL, '', '2021-06-17', '07:17:47 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-26', '04:19:04 PM', '1'),
(537, 'Danish sahab home', '-', NULL, 'Tipu sultan', '50', NULL, '23', 'AC shifting', '04-27-04045984', '14', '2021-05-04', '02:15:34 PM', 'completed', NULL, '', '2021-05-17', '08:31:45 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-27', '04:19:59 PM', ''),
(538, 'Shabbir Sahab KDA', '-', NULL, '-', '50', NULL, '23', 'Dad know', '04-28-11042671', '15', '2021-04-28', '11:35:14 AM', 'completed', NULL, '', '2021-04-29', '10:59:13 AM', NULL, '', '', NULL, NULL, NULL, '2021-04-28', '11:31:26 AM', '1'),
(539, 'Mansoor Khaloo', '-', NULL, 'Gulshan', '50', NULL, '23', 'AC Coil repair and Gas charging', '04-28-12040817', '15', '2021-04-29', '03:31:23 PM', 'completed', NULL, '', '2021-04-29', '03:32:32 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-28', '12:33:08 PM', '1'),
(540, 'Sikka bahria', '-', NULL, 'In whatsapp chat', '50', NULL, '24', 'No cooling in haier fridge', '04-29-04042374', '20', '2021-04-29', '10:53:01 AM', 'completed', NULL, '', '2021-05-04', '03:22:23 PM', NULL, '', '', NULL, NULL, NULL, '2021-04-29', '04:55:23 AM', ''),
(541, 'Khalid Anwar', 'Nadeem 0333-2236599', NULL, 'Bungalow No. 56, Khayaban-e-Shaheed', '50', NULL, '26', '30 Gallon Normal Geyser deliver', '04-29-11042846', '25', '2021-04-30', '11:23:36 AM', 'completed', NULL, '', '2021-04-30', '11:23:50 AM', NULL, '', '', NULL, NULL, NULL, '2021-04-29', '11:51:28 AM', '1'),
(542, 'Quaid Jauhar Sb', '-', NULL, '-', '50', NULL, '23', 'Look at AC offer', '04-29-08041940', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-04-29', '08:17:19 PM', '1'),
(543, 'Umair b.o. Ali Jamshed CF', '-', NULL, '-', '50', NULL, '31', 'TCL 40â€ smart and Android smart rate send', '05-02-11050320', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-02', '11:31:03 PM', ''),
(544, 'Maria bhabi', '-', NULL, '-', '50', NULL, '23', 'Take AC remote', '05-02-11054722', '25', '2021-05-04', '03:25:04 PM', 'completed', NULL, '', '2021-05-17', '08:36:44 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-02', '11:32:47 PM', ''),
(545, 'Shahida Shoaib Customer', '-', NULL, 'Maymar View Apt', '50', NULL, '23', 'Gas Balanced AC low cooling', '05-07-05053953', '15', '2021-05-10', '04:57:21 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-07', '05:03:39 PM', '1'),
(546, 'Dr. Rehana', '-', NULL, 'DEfense', '50', NULL, '23', 'AC no cooling, AC Check', '05-08-01054317', '14', '2021-05-10', '04:57:11 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-08', '01:05:43 PM', '1'),
(547, 'Tri Star Factory', '-', NULL, 'SITE', '50', NULL, '23', NULL, '05-08-01053917', '15', '2021-05-29', '07:10:15 PM', 'completed', NULL, '', '2021-06-05', '12:41:10 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-08', '01:10:39 PM', '1'),
(548, 'Tauseef shamsi', '-', NULL, 'Gulshan', '50', NULL, '23', 'AC main sey tuk tuk awaz aa rahi hai\nShayad kabootar ghus gaya hai', '05-09-08055660', '15', '2021-05-10', '04:56:35 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-09', '08:04:56 PM', ''),
(549, 'Hammad Moazzam', '-', NULL, 'Nazimabad', '50', NULL, '23', 'See voice note for details', '05-10-12050237', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-10', '12:15:02 AM', ''),
(550, 'Zain KU Bro', '-', NULL, 'KU', '50', NULL, '23', 'AC weird behaviour\nthrow is upto 2 ft.\nlow cooling', '05-10-04051529', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-10', '04:56:15 PM', '1'),
(551, 'Baray abu Bohri Frnd', '-', NULL, 'neighbourhood', '50', NULL, '23', NULL, '05-11-11050723', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-11', '11:50:07 AM', '1'),
(552, 'Shahana phuppo', '-', NULL, 'Gulshan', '50', NULL, '23', 'AC service', '05-12-01052443', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-12', '01:14:24 AM', ''),
(553, 'Basir Ali Zaidi(sarwat bro)', 'In zohair cell', NULL, 'Nawaz shareer housing scheme', '50', NULL, '23', 'AC drain problem\n', '05-14-05052040', '14', '2021-05-21', '07:10:39 PM', 'completed', NULL, '', '2021-05-21', '07:11:00 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-14', '05:18:20 PM', ''),
(554, 'Azhar bhai', '-', NULL, 'Block 17 gulshan', '50', NULL, '23', 'AC outdoor making noise', '05-16-11053897', '14', '2021-05-17', '08:37:41 PM', 'completed', NULL, '', '2021-05-22', '06:20:15 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-16', '11:54:38 AM', ''),
(555, 'Dr. Anwar Khan Quetta', '-', NULL, '-', '50', NULL, '23', 'no cooling in gas charged AC', '05-17-12051630', '15', '2021-05-18', '07:34:53 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-17', '12:56:16 PM', '1'),
(556, 'Shariq(Techno Geyser)', '-', NULL, '-', '50', NULL, '23', 'Dad know work', '05-17-01052126', '22', '2021-05-25', '11:10:08 AM', 'completed', NULL, '', '2021-06-05', '12:40:40 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-17', '01:51:21 PM', '1'),
(557, 'Ferozsons', '-', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'Please find below mentioned email for arrange your technician for checking our Haier AC 1.5ton due to Not Proper working.\n\nAlso required drain pipe proper.', '05-18-11053058', '14', '2021-05-18', '06:59:02 PM', 'completed', NULL, '', '2021-05-21', '06:42:19 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-18', '11:40:30 AM', '1'),
(558, 'Fayyaz Sahab', '-', NULL, '-', '50', NULL, '23', 'Fayyaz sahab AC shifting', '05-18-11051361', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-18', '11:54:13 AM', '1'),
(559, 'Bangloe Town Hall Office', '-', NULL, 'Banglore Town', '50', NULL, '23', 'BAnglore Town Hall office AC is triping\n', '05-18-11050363', '14', '2021-05-29', '07:09:30 PM', 'completed', NULL, '', '2021-06-05', '12:40:01 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-18', '11:55:03 AM', '1'),
(560, 'Usman s/o Nadeem uncle', '-', NULL, 'Defense', '50', NULL, '23', 'Electrolux AC inverter 1.5 ton no cooling', '05-19-11054260', '19', '2021-05-21', '07:10:26 PM', 'completed', NULL, '', '2021-05-28', '04:47:37 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-19', '11:49:42 AM', '1'),
(561, 'Tri Star Education(Danish Sb)', '-', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', 'AC low cooling in drain cleared AC', '05-19-12050380', '16', '2021-05-19', '01:23:53 PM', 'completed', '', '', '2021-06-11', '12:05:22 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-19', '12:13:03 PM', '1'),
(562, 'Khursheed Sb-adjacent najam masjid', '-', NULL, '-', '50', NULL, '23', 'LG window AC-noise problem\nvery low cooling', '05-19-01050132', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-19', '01:50:01 PM', '1'),
(563, 'Irfan', '-', NULL, 'Defense', '50', NULL, '23', 'Ac is triping', '05-20-12052832', '15', '2021-05-21', '02:55:45 PM', 'completed', NULL, '', '2021-06-05', '12:39:40 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-20', '12:07:28 AM', ''),
(564, 'Naveed Anwar', '-', NULL, 'Shah / Faisal', '50', NULL, '23', 'No cooling in bedroom AC', '05-20-12053322', '14', '2021-05-21', '05:57:38 PM', 'completed', NULL, '', '2021-05-21', '06:01:27 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-20', '12:09:33 PM', ''),
(565, 'Saiduddin and Co.', '-', NULL, 'Defense', '50', NULL, '23', 'AC no ccoling', '05-20-02050717', '15', '2021-05-21', '02:55:18 PM', 'completed', NULL, '', '2021-06-05', '12:39:26 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-20', '02:56:07 PM', '1'),
(566, 'Nadeem uncle', '-', NULL, 'Defense', '50', NULL, '23', 'AC checking, shifting from KH. Shahbaz, Gas charging etc.', '05-21-03050945', '15', '2021-05-22', '06:23:27 PM', 'completed', NULL, '', '2021-06-05', '12:50:01 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-21', '03:37:09 PM', '1'),
(567, 'Daniyal Sb', '03342316228', NULL, '35-A, Shabbirabad', '50', NULL, '26', 'Problem in thermostat', '05-21-06051489', '17', '2021-05-22', '05:59:59 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-21', '06:39:14 PM', '1'),
(568, 'Shakeel Bhai Relative Mobilink', '-', NULL, '-', '50', NULL, '23', 'Gas charging', '05-22-01053592', '14', '2021-05-25', '11:09:10 AM', 'completed', NULL, '', '2021-06-02', '06:47:19 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-22', '01:59:35 PM', '1'),
(569, 'Zain KU Bro', '-', NULL, 'Khi uni', '50', NULL, '23', 'Low throw in repaired AC', '05-27-09053987', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-27', '09:34:39 PM', ''),
(570, 'Zahid(new customer)', '0300-8228630', NULL, 'From House No. 87, Rohail Khand Society off Haier Ali Road(4th left street) TO Flat No. 2 D-139 DMCHS Near Riaz Masjid', '50', NULL, '23', 'AC Shifting', '05-28-12053876', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-28', '12:11:38 PM', '1'),
(571, 'Ferozsons', '-', '', '-', '50', NULL, '23', 'Haier AC Complaint', '05-28-12054819', '14', '2021-06-11', '12:02:04 PM', 'completed', NULL, '', '2021-06-11', '12:02:31 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-28', '12:13:48 PM', '1'),
(572, 'Mustafa Jeevanjee', '-', NULL, 'Bangloe Town', '50', NULL, '23', 'F-3 error in Kenwood AC(non inverter)\nGas charging in 1 Ton inverter AC', '05-28-12051441', '14', '2021-05-29', '07:08:58 PM', 'completed', NULL, '', '2021-06-05', '12:02:40 PM', NULL, '', '', NULL, NULL, NULL, '2021-05-28', '12:15:14 PM', '1'),
(573, 'used AC req. Bridgeview', '0323-2901129', NULL, 'Bridge view Apt', '50', NULL, '23', 'used AC required', '05-29-12051698', NULL, NULL, NULL, 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-05-29', '12:28:16 PM', '1'),
(574, 'Nizam Sb meat shop', '-', NULL, 'Gulistan-e-Jauhar', '50', NULL, '23', 'AC Gas charging', '06-01-02060829', '14', '2021-06-05', '12:44:03 PM', 'completed', NULL, '', '2021-06-05', '12:49:06 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-01', '02:56:08 PM', '1'),
(575, 'Allah Ditta', '03343099338', NULL, 'sindhi hotel, shanti nagar', '50', NULL, '24', 'Fridge delivery of Daniyal Nei', '06-02-04061927', '25', '2021-06-05', '12:43:33 PM', 'completed', NULL, '', '2021-06-10', '06:05:03 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-02', '04:44:19 PM', '1'),
(576, 'Ferozsons', '-', NULL, '-', '50', NULL, '23', 'no cooling in repaired AC', '06-04-06064461', '15', '2021-06-05', '12:42:52 PM', 'completed', NULL, '', '2021-06-09', '06:55:52 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-04', '06:09:44 PM', '1'),
(577, 'Tauseef uncle', '-', NULL, 'Behind urdu uni', '50', NULL, '23', 'noise in AC', '06-04-06063994', '22', '2021-06-10', '06:15:45 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-04', '06:10:39 PM', '1'),
(578, 'Mother of Dr. Haleem', '35895267', '', '-', '50', NULL, '23', 'Panasonic 1.5 ton / 2 Ton AC required. Quote rate as soon as stock is available', '06-04-06062326', '25', '2021-06-10', '06:14:53 PM', 'completed', NULL, '', '2021-06-11', '12:06:54 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-04', '06:17:23 PM', '1'),
(579, 'Saiduddin and Co.', '-', NULL, 'Defense', '50', NULL, '23', '2 AC check\nAmmar Sahab Room and Ameen Room', '06-05-12062320', '22', '2021-06-10', '06:15:14 PM', 'completed', NULL, '', '2021-07-19', '12:50:21 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-05', '12:36:23 PM', '1'),
(580, 'Khayam SB', '-', NULL, 'DEfense', '50', NULL, '23', '2 ton AC install', '06-05-12061568', '15', '2021-06-10', '06:14:27 PM', 'completed', NULL, '', '2021-06-17', '07:10:18 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-05', '12:46:15 PM', '1'),
(581, 'Maria bhabi', '-', NULL, 'Block 17', '50', NULL, '23', 'I donâ€™t know suddenly the guest room ac Panasonic stopped working in the middle while it was On . I tried turning main switch of ac on and off but it didnâ€™t work \nMay be the main plug of ac burnt or the sensor of ac that connects remote isnâ€™t working', '06-06-02062880', '14', '2021-06-10', '06:14:08 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-06', '02:41:28 PM', ''),
(582, 'Molvi Ateeq', '-', NULL, 'Sattar masjid', '50', NULL, '32', 'Deliver washing machine', '06-07-11060789', '25', '2021-06-10', '06:13:50 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-07', '11:00:07 AM', ''),
(583, 'Tri Star Factory', '-', NULL, 'SITE', '50', NULL, '23', '2 AC on nahin ho rahay', '06-07-12060055', '15', '2021-06-10', '06:11:32 PM', 'completed', NULL, '', '2021-06-21', '06:56:38 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-07', '12:32:00 PM', '1'),
(584, 'Nadeem uncle', '-', '', 'defense', '50', NULL, '23', 'outdoor unit location change\nalso send 10 ft pipe and welding set\n1 ton outdoor required for dining room', '06-07-05064334', '14', '2021-06-10', '06:13:31 PM', 'completed', NULL, '', '2021-06-21', '06:54:58 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-07', '05:14:43 PM', '1'),
(585, 'Dr. Haleem', '35852269 / 03222700348', NULL, 'Khayaban-e-Bahria', '50', NULL, '23', '1 Ton AC required', '06-08-06063086', '25', '2021-06-14', '04:19:59 PM', 'completed', NULL, '', '2021-06-16', '11:29:55 AM', NULL, '', '', NULL, NULL, NULL, '2021-06-08', '06:44:30 PM', '1'),
(586, 'Rehan Sb', '-', NULL, 'Shaheen Complex', '50', NULL, '23', 'no cooling in AC', '06-14-11062360', '14', '2021-06-14', '04:19:47 PM', 'completed', NULL, '', '2021-06-21', '06:54:25 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-14', '11:37:23 AM', '1'),
(587, 'Saleem Sb c.o. Metchem(residence)', '-', NULL, '-', '50', NULL, '23', 'AC complaint in repaired AC', '06-14-11065738', '15', '2021-06-14', '04:20:17 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-14', '11:39:57 AM', '1'),
(588, '12, Lace wala manzil', '-', '', '12, Lace wala manzil', '50', NULL, '24', 'repaired fridge not working now', '06-14-11064880', '15', '2021-06-14', '11:56:09 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-14', '11:48:48 AM', '1'),
(589, 'Mustafa Jeevanjee', '-', NULL, 'Banglore Town', '50', NULL, '23', 'FRidge ka paani tray k bjaey neechay gir raha hai\nAC check', '06-14-12063352', '14', '2021-06-14', '04:19:37 PM', 'completed', NULL, '', '2021-06-21', '06:45:24 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-14', '12:06:33 PM', '1'),
(590, 'Ammar Bahria', '-', NULL, '-', '50', NULL, '23', 'Haier 1.5 ton sada AC sale', '06-14-01065915', '25', '2021-06-17', '07:18:55 PM', 'completed', NULL, '', '2021-06-21', '06:42:16 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-14', '01:22:59 PM', '1'),
(591, 'Mrs. Tahir ', '-', NULL, 'Tipu Sultan Road', '50', NULL, '23', 'Fridge check\nAC stops cooling after 1 hour', '06-15-06063517', '15', '2021-06-17', '07:18:39 PM', 'completed', NULL, '', '2021-06-22', '11:45:49 AM', NULL, '', '', NULL, NULL, NULL, '2021-06-15', '06:44:35 PM', '1'),
(592, 'Shabana ', '-', NULL, '421, mashriq centre', '50', NULL, '23', 'AC service', '06-15-08063795', '15', '2021-06-21', '07:07:03 PM', 'completed', NULL, '', '2021-06-21', '07:19:23 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-15', '08:46:37 PM', ''),
(593, 'Ali jamshed CF', '-', NULL, 'Gulshan', '50', NULL, '23', 'AC deliver and install', '06-15-08061357', '14', '2021-06-17', '07:18:28 PM', 'completed', NULL, '', '2021-06-22', '11:42:53 AM', NULL, '', '', NULL, NULL, NULL, '2021-06-15', '08:48:13 PM', ''),
(594, 'Anwaar Sb Karsaz Rd', '-', NULL, 'Karsaz Road', '50', NULL, '23', 'AC check(dad know)', '06-16-11064741', '15', '2021-06-17', '07:18:14 PM', 'completed', NULL, '', '2021-06-21', '07:18:11 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-16', '11:28:47 AM', '1'),
(595, 'Saiduddin and Co.', '-', NULL, 'Defense', '50', NULL, '23', 'AC main sey paani gir raha hai', '06-17-05060546', '22', '2021-06-22', '11:49:52 AM', 'completed', NULL, '', '2021-07-19', '12:50:08 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-17', '05:25:05 PM', '1'),
(596, 'Mustafa Jeevanjee', '-', NULL, 'Banglore Town', '50', NULL, '23', 'F3 error aa raha hai Kenwood AC main', '06-18-12062917', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-18', '12:37:29 PM', '1'),
(597, 'Nadir c.o. Baray abu', '0333-2121608', NULL, '78/2, 12th Lane, Main Kh-Hilal, Phase 7, DHA', '50', NULL, 'other', 'Dad know work', '06-19-11061890', '22', '2021-07-19', '12:52:07 PM', 'completed', NULL, '', '2021-07-19', '12:52:40 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-19', '11:41:18 AM', '1'),
(598, 'Tri Star Factory', '-', NULL, 'SITE', '50', NULL, '23', '2, 3 AC Service', '06-19-12062172', '15', '2021-06-22', '11:49:33 AM', 'completed', NULL, '', '2021-07-19', '12:49:12 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-19', '12:27:21 PM', '1'),
(599, 'ITC', '-', NULL, 'Shah/Faisal', '50', NULL, '23', 'Ground Floor AC not cooling', '06-21-02064618', '14', '2021-06-22', '11:49:22 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-21', '02:16:46 PM', '1'),
(600, 'Riaz Khursheed Khan Associates', '-', NULL, 'Tipu SUltan Road ', '50', NULL, '23', 'no cooling in AC ', '06-23-01064278', '22', '2021-07-19', '12:53:57 PM', 'completed', NULL, '', '2021-07-19', '12:54:21 PM', NULL, '', '', NULL, NULL, NULL, '2021-06-23', '01:41:42 PM', '1'),
(601, 'Apiya Khala', '-', NULL, 'Gulshan', '50', NULL, '24', 'no cooling in Fridge', '06-26-01063683', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-26', '01:03:36 PM', '1'),
(602, 'Asad Sb Home', '-', NULL, 'Tipu Sultan Road', '50', NULL, '23', 'AC Drain Clearing ', '06-26-01065977', '22', '2021-07-24', '11:48:09 AM', 'completed', NULL, '', '2021-07-24', '11:48:18 AM', NULL, '', '', NULL, NULL, NULL, '2021-06-26', '01:04:59 PM', '1');
INSERT INTO `complaint` (`id`, `name`, `contact_number`, `email`, `address`, `city_ref_id`, `purchase_date`, `item_ref_id`, `description`, `complaint_number`, `technician_ref_id`, `assign_date`, `assign_time`, `status`, `before_trash_status`, `completed_status_desc`, `completed_date`, `completed_time`, `bill_document`, `bill_amount`, `payment_desc`, `closed_status_desc`, `closed_date`, `closed_time`, `insert_date`, `insert_time`, `created_by`) VALUES
(603, 'Sunbul Phuppo', '-', NULL, 'Askari IV', '50', NULL, '23', 'WATER drain issue.\npaani deewar main mar raha hai', '07-19-12070714', '22', '2021-07-28', '11:44:19 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-19', '12:03:07 PM', '1'),
(604, 'Naila Aunty Nei', '-', NULL, 'Block 18, Gulshan-e-Iqbal Karachi', '50', NULL, '23', 'AC no cooling', '07-19-12075052', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-19', '12:21:50 PM', '1'),
(605, 'Ammar Sb', '-', NULL, '10/1, Syedna Zoeb Road, Shabbirabad', '50', NULL, '23', 'no cooling in AC', '07-19-01072410', '15', '2021-07-19', '01:36:41 PM', 'completed', NULL, '', '2021-07-27', '06:50:59 PM', NULL, '', '', NULL, NULL, NULL, '2021-07-19', '01:36:24 PM', '1'),
(606, 'Anwar Kashif Sb Home ', '-', NULL, 'Block 18, Gulshan-e-Iqbal', '50', NULL, '23', 'Anwar Sb AC Children Room AC', '07-19-01070543', '22', '2021-07-28', '11:42:39 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-19', '01:54:05 PM', '1'),
(607, 'image- Zamzama outlet', '-', NULL, 'Zamzama', '50', NULL, '23', 'AC water leaking problem', '07-24-11073846', '14', '2021-07-24', '12:40:01 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-24', '11:52:38 AM', '1'),
(608, 'Salman Sb Ameer din Residence', '-', NULL, 'Defense', '50', NULL, '23', 'Dad know complaint\n', '07-24-02072087', '15', '2021-07-28', '11:34:44 AM', 'completed', NULL, '', '2021-07-28', '11:36:17 AM', NULL, '', '', NULL, NULL, NULL, '2021-07-24', '02:38:20 PM', '1'),
(609, 'Imaad s.o, Shakeel Siddiqui', '-', NULL, 'Super Highway', '50', NULL, '23', 'Farm AC Service\n', '07-27-06071093', '16', '2021-07-27', '06:57:28 PM', 'completed', NULL, '', '2021-07-29', '06:28:32 PM', NULL, '', '', NULL, NULL, NULL, '2021-07-27', '06:37:10 PM', '1'),
(610, 'Aslam Sb Spartan ', '-', NULL, 'Shaheed-e-Millat Road', '50', NULL, '23', 'Outdoor change', '07-28-11071712', '14', '2021-07-28', '11:47:08 AM', 'completed', NULL, '', '2021-07-29', '06:28:12 PM', NULL, '', '', NULL, NULL, NULL, '2021-07-28', '11:46:17 AM', '1'),
(611, 'Banglore Town Hall', '-', NULL, 'Banglore Town', '50', NULL, '28', 'not cooling water', '07-28-11071369', '16', '2021-07-31', '08:07:55 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:57:13 AM', '1'),
(612, 'Adil-Ferozsons', '-', NULL, 'Off Shahrah-e-Faisal', '50', NULL, '23', 'AC installation\nused AC is unable to cover', '07-29-12073073', '14', '2021-07-29', '12:50:05 PM', 'completed', NULL, '', '2021-08-10', '11:36:04 AM', NULL, '', '', NULL, NULL, NULL, '2021-07-29', '12:31:30 PM', '1'),
(613, 'ANwaar Sb Karsaz Road', '-', NULL, 'Karsaz Road', '50', NULL, '23', 'Dad know', '07-29-12071662', '14', '2021-07-29', '12:52:29 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-29', '12:52:16 PM', '1'),
(614, 'Shahzad bhai nei', '-', NULL, 'Super highway', '50', NULL, '23', 'AC gas kholni hai', '07-30-03072128', '25', '2021-07-31', '11:30:05 AM', 'completed', NULL, '', '2021-08-03', '12:03:26 PM', NULL, '', '', NULL, NULL, NULL, '2021-07-30', '03:19:21 PM', ''),
(615, 'Salman ITC', '-', NULL, 'SITE Factory', '50', NULL, '23', '2 AC shifting\n1st Floor', '07-31-11075617', '14', '2021-07-31', '01:19:33 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-31', '11:01:56 AM', '1'),
(616, 'SM Saleem Sahab Office', '-', NULL, 'MIMA', '50', NULL, '23', '2 AC Checking\nSM Saleem Sahab Room and other', '07-31-01070725', '16', '2021-07-31', '01:19:23 PM', 'completed', NULL, '', '2021-08-10', '11:33:13 AM', NULL, '', '', NULL, NULL, NULL, '2021-07-31', '01:19:07 PM', '1'),
(617, 'Nabiya baji d.o. Naila aunty', 'Zohair cell', NULL, 'Flat no 703, amber pride apts, pechs block 6', '50', NULL, '23', 'AC check', '08-07-10085389', '14', '2021-08-10', '11:28:28 AM', 'completed', NULL, '', '2021-08-10', '11:32:40 AM', NULL, '', '', NULL, NULL, NULL, '2021-08-07', '10:33:53 AM', ''),
(618, 'AC check(1st Floor)', '-', NULL, 'Al Hamra Centre', '50', NULL, '23', 'AC check', '08-10-11085477', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-10', '11:31:54 AM', '1'),
(619, 'Salman ITC', '-', NULL, 'SITE', '50', NULL, '23', '4-5 AC dismantled AC installation', '08-17-12081645', '14', '2021-08-23', '11:08:53 AM', 'completed', NULL, '', '2021-09-07', '02:56:15 PM', NULL, '', '', NULL, NULL, NULL, '2021-08-17', '12:34:16 PM', '1'),
(620, 'Nooruddin Sahab', '-', NULL, 'Defense', '50', NULL, '23', 'no cooling in AC', '08-21-06083634', '15', '2021-08-23', '11:55:41 AM', 'completed', NULL, '', '2021-09-03', '02:58:49 PM', NULL, '', '', NULL, NULL, NULL, '2021-08-21', '06:45:36 PM', '1'),
(621, 'Mustansar Sahab', 'Zohair cell', NULL, '  70, A, Shabbirabad Block A, Mian Mohammed Rafi Road Karachi', '50', NULL, '26', 'Asalaamalikum !\nJust wanted to inform you that the Gas Geyser 20 gallons for pressure water line we brought on Saturday, the water is leaking from behind thermostat nut, please send your man to rectify the fault on Monday Morning,\nThanks \nMustansir Hussain \n70, A, Shabbirabad Block A, Mian Mohammed Rafi Road\nKarachi', '08-22-07080143', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-22', '07:05:01 PM', ''),
(622, 'Spartan', '-', NULL, 'Shaheed-e-Millat Road', '50', NULL, '23', 'AC Dismantling', '08-23-03082998', '15', '2021-08-23', '03:00:44 PM', 'completed', NULL, '', '2021-09-03', '02:57:32 PM', NULL, '', '', NULL, NULL, NULL, '2021-08-23', '03:00:29 PM', '1'),
(623, 'Shahid Aluminium', '-', NULL, 'Backside', '50', NULL, '28', 'Water Leakage(Dad know)', '08-23-07084613', '22', '2021-08-28', '11:20:30 AM', 'completed', NULL, '', '2021-09-07', '02:55:47 PM', NULL, '', '', NULL, NULL, NULL, '2021-08-23', '07:36:46 PM', '1'),
(624, 'Anwar Kashif Sahab Sis', '-', NULL, 'Block 18, Gulshan-e-Iqbal', '50', NULL, '23', 'AC Serice, drain problem, remote setting', '08-25-11081294', '14', '2021-08-28', '11:21:55 AM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-25', '11:28:12 AM', '1'),
(625, 'Adil Ferozsons', '-', NULL, 'Sh/Faisal', '50', NULL, '28', 'no cooling', '08-25-11082860', '14', '2021-08-28', '11:20:11 AM', 'completed', NULL, '', '2021-09-03', '02:56:54 PM', NULL, '', '', NULL, NULL, NULL, '2021-08-25', '11:33:28 AM', '1'),
(626, 'Rukhsaar', '03328264767', NULL, 'Zamzam Residency Clifton Teen Talwar', '50', NULL, '23', 'Overhead Panel are open', '09-02-04094629', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-02', '04:47:46 PM', '1'),
(627, 'Qaisar Sb', 'Zohair cell', NULL, '-', '50', NULL, '23', '2 AC check and service / repair', '09-04-01093784', '14', '2021-09-06', '12:15:53 PM', 'completed', NULL, '', '2021-09-17', '07:38:06 PM', NULL, '', '', NULL, NULL, NULL, '2021-09-04', '01:03:37 PM', '1'),
(628, 'Yousuf Adil CA', '-', NULL, 'Shahrah-e-Faisal', '50', NULL, '29', '', '09-07-02093275', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-07', '02:53:32 PM', '1'),
(629, 'Abdullah Sahab c.o. Quaid Sahab', '03332244732', '', '280, Shabbirabad B-Block', '50', NULL, '23', '15 July Repaired AC again complaint', '09-08-12090865', '14', '2021-09-08', '05:53:22 PM', 'completed', NULL, '', '2021-09-17', '07:34:32 PM', NULL, '', '', NULL, NULL, NULL, '2021-09-08', '12:38:08 PM', '1'),
(630, 'Sara Baji Nei', 'Zohair Cell', NULL, 'backside of our house', '50', NULL, '23', 'AC Service', '09-15-02093711', '14', '2021-09-18', '01:41:06 PM', 'completed', NULL, '', '2021-09-18', '01:41:17 PM', NULL, '', '', NULL, NULL, NULL, '2021-09-15', '02:02:37 PM', '1'),
(631, 'Daniyal Nei', 'Zohair Cell', NULL, 'House no b 136 block 18 gulshane iqbal', '50', NULL, '23', 'Gree AC 1.5 Ton Coil change', '09-15-02092228', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-15', '02:03:22 PM', '1'),
(632, 'Mubashar Sahab', '-', NULL, 'Gulshan-e-Iqbal', '50', NULL, '23', 'AC Service', '09-15-06090486', '15', '2021-09-18', '11:50:43 AM', 'completed', NULL, '', '2021-09-18', '11:50:56 AM', NULL, '', '', NULL, NULL, NULL, '2021-09-15', '06:17:04 PM', '1'),
(633, 'Riaz Sb, Khursheed Khan Associates', '0346-2869601', NULL, 'Tipu Sultan Rd', '50', NULL, '23', 'no cooling in AC', '09-16-10092449', '14', '2021-09-16', '12:31:09 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-16', '10:03:24 AM', '1'),
(634, 'yousuf Azam', '-', NULL, 'Clifton', '50', NULL, '23', NULL, '09-16-02095964', '15', '2021-09-18', '01:40:28 PM', 'completed', NULL, '', '2021-09-21', '12:09:54 PM', NULL, '', '', NULL, NULL, NULL, '2021-09-16', '02:05:59 PM', '1'),
(635, 'Shariq Techno Geyser', '-', NULL, '-', '50', NULL, '23', 'Dad know work', '09-16-02090545', '14', '2021-09-18', '01:40:03 PM', 'completed', NULL, '', '2021-09-21', '12:00:10 PM', NULL, '', '', NULL, NULL, NULL, '2021-09-16', '02:07:05 PM', '1'),
(636, 'Nadeem Sb H/o. Roomi AUnty', '-', NULL, 'Defense', '50', NULL, '23', 'remote sey drawing room wala AC on nahin ho raha\nalso send someone for fridge ', '09-16-06091818', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-16', '06:11:18 PM', '1'),
(637, 'Anwar Kashif Sahab', '-', NULL, '-', '50', NULL, '23', 'Ground Floor Room AC Complaint', '09-17-11090012', '14', '2021-09-18', '01:40:40 PM', 'completed', NULL, '', '2021-09-21', '11:57:05 AM', NULL, '', '', NULL, NULL, NULL, '2021-09-17', '11:20:00 AM', '1'),
(638, 'Mahmood Motiwala', '-', NULL, '-', '50', NULL, '25', 'Dad know complaint', '09-17-11095880', '14', '2021-09-18', '01:55:07 PM', 'completed', NULL, '', '2021-09-21', '11:58:50 AM', NULL, '', '', NULL, NULL, NULL, '2021-09-17', '11:20:58 AM', '1'),
(639, 'Sohaib Ali kHan', '03322456128', NULL, '12 Amber Court, 3rd floor', '50', NULL, '24', 'Fridge opening and closing', '09-17-12090822', '14', '2021-09-21', '12:14:12 PM', 'completed', NULL, '', '2021-09-22', '06:21:46 PM', NULL, '', '', NULL, NULL, NULL, '2021-09-17', '12:31:08 PM', '1'),
(640, 'Quaid Johar Sb', '-', NULL, '102 Anum Pride', '50', NULL, '23', 'Sold AC is not working', '09-18-12091799', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '12:53:17 PM', '1'),
(641, 'Sara Baji', '-', NULL, 'Backside of our house', '50', NULL, '31', 'Also send someone to check my tv speaker.The volume and clarity of sound is not good', '09-18-01091357', '23', '2021-09-21', '12:11:00 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '01:51:13 PM', '1'),
(642, 'Asif Abdul Kareem Sahab', '-', NULL, 'Defense', '50', NULL, '23', 'U1 error', '09-18-02093121', '26', '2021-09-21', '12:10:31 PM', 'completed', NULL, '', '2021-10-07', '10:10:26 AM', NULL, '', '', NULL, NULL, NULL, '2021-09-18', '02:13:31 PM', '1'),
(643, 'Mrs. Deewan', '0300-8268864', NULL, '-', '50', NULL, '29', NULL, '09-20-11091957', '21', '2021-09-21', '12:14:27 PM', 'completed', NULL, '', '2021-09-22', '06:09:50 PM', NULL, '', '', NULL, NULL, NULL, '2021-09-20', '11:50:19 AM', '1'),
(644, 'Ather Saeed Sb Home', '-', NULL, 'Defense', '50', NULL, '23', '', '09-20-11095817', '15', '2021-09-21', '11:18:36 AM', 'completed', NULL, '', '2021-11-03', '05:44:21 PM', NULL, '', '', NULL, NULL, NULL, '2021-09-20', '11:50:58 AM', '1'),
(645, 'Banglore Town School', '-', NULL, 'Banglore Town', '50', NULL, '33', 'also Dispenser', '09-21-11091093', '14', '2021-09-21', '11:53:03 AM', 'completed', NULL, '', '2021-11-03', '05:43:57 PM', NULL, '', '', NULL, NULL, NULL, '2021-09-21', '11:43:10 AM', '1'),
(646, 'Ferozsons', '-', NULL, 'Shahrah-e-Faisal', '50', NULL, '23', '2 AC Dismantling and Installation', '09-21-04091461', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '04:13:14 PM', '1'),
(647, 'Mohsin Sahab', '03152410520', NULL, 'B-292, block 4, khi admin society', '50', NULL, '26', 'thermostat not working', '09-22-02093961', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-22', '02:27:39 PM', '1'),
(648, 'Naveena Zakir', '-', NULL, 'Defense', '50', NULL, '23', 'Dad know', '10-08-12105419', '14', '2021-10-08', '12:09:06 PM', 'completed', NULL, '', '2021-10-11', '03:56:04 PM', NULL, '', '', NULL, NULL, NULL, '2021-10-08', '12:08:54 PM', '1'),
(649, 'Saiduddin and Co. and Ather Sahab home', '-', '', 'Defense', '50', NULL, '23', 'Ammar Sb AC not cooling\nResidence AC complaint', '10-09-12103656', '14', '2021-10-11', '12:46:59 PM', 'completed', NULL, '', '2021-11-03', '05:43:27 PM', NULL, '', '', NULL, NULL, NULL, '2021-10-09', '12:06:36 PM', '1'),
(650, 'Salman Sahab', '-', NULL, 'Defense', '50', NULL, '23', 'Dad know complaint', '10-11-12104012', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-11', '12:47:40 PM', '1'),
(651, 'Mrs. Deewan', '03008268864', '', '-', '50', NULL, '29', 'Button is out of order\nstop working at any time', '10-11-03100021', '21', '2021-11-03', '05:45:26 PM', 'completed', NULL, '', '2021-11-11', '02:42:12 PM', NULL, '', '', NULL, NULL, NULL, '2021-10-11', '03:55:00 PM', '1'),
(652, 'Naeem Sb 26th street', '-', NULL, '26th street Defense', '50', NULL, '23', 'low cooling', '10-12-06105772', '14', '2021-10-14', '05:54:44 PM', 'completed', NULL, '', '2021-10-14', '05:55:37 PM', NULL, '', '', NULL, NULL, NULL, '2021-10-12', '06:02:57 PM', '1'),
(653, 'MIMA', '34531525', '', '-', '50', NULL, '23', 'ac SHIFTING MIMA office to MIMA Knit(IN AFTERNOON)', '10-13-11105898', '22', '2021-11-03', '05:46:07 PM', 'completed', NULL, '', '2021-12-16', '11:15:56 AM', NULL, '', '', NULL, NULL, NULL, '2021-10-13', '11:37:58 AM', '1'),
(654, 'Used Geyser required', '03423986551', NULL, '-', '50', NULL, '26', NULL, '10-15-12100414', NULL, NULL, NULL, 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-15', '12:38:04 PM', '1'),
(655, 'Sara Baji Nei', '-', NULL, 'Block 18 Gulshan-e-Iqbal', '50', NULL, '23', 'AC repair', '10-15-04101660', '22', '2021-11-11', '02:43:16 PM', 'completed', NULL, '', '2021-12-16', '11:17:00 AM', NULL, '', '', NULL, NULL, NULL, '2021-10-15', '04:13:16 PM', '1'),
(656, '-', '-', NULL, '108 Jetpur Terrace', '50', NULL, '26', '', '10-18-06100536', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-18', '06:36:05 PM', '1'),
(657, 'Khalid Sahab', '2200504', NULL, '32/5B', '50', NULL, '26', NULL, '10-21-11100484', '17', '2021-11-11', '02:45:14 PM', 'completed', NULL, '', '2021-11-11', '02:45:23 PM', NULL, '', '', NULL, NULL, NULL, '2021-10-21', '11:12:04 AM', '1'),
(658, 'Shoukat', '03218216800', NULL, '9G, Askari 2, opposite FG public school Karachi', '50', NULL, '26', 'Burner is on continuously. Too hot water', '10-26-08100166', '14', '2021-11-11', '02:46:00 PM', 'completed', NULL, '', '2021-11-24', '05:47:03 PM', NULL, '', '', NULL, NULL, NULL, '2021-10-26', '08:59:01 PM', ''),
(659, 'Kashif Sahab', '0300-8290994', NULL, 'A-303, 3rd Floor rao israr heights , petrol pump wali gali', '50', NULL, '26', NULL, '10-30-12103173', '22', '2021-11-11', '02:52:28 PM', 'trash', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-30', '12:12:31 PM', '1'),
(660, 'Imaad s/o shakeel siddiqui', '-', NULL, 'AOHS', '50', NULL, '23', 'Coil repaired AC installation', '11-08-07112394', '22', '2021-11-11', '02:52:43 PM', 'completed', NULL, '', '2021-12-16', '11:17:45 AM', NULL, '', '', NULL, NULL, NULL, '2021-11-08', '07:15:23 PM', '1'),
(661, 'Amir Mama', '-', NULL, 'Korangi', '50', NULL, '24', 'Fridge main sey pani gir k jama ho raha hai', '11-09-10110688', NULL, NULL, NULL, 'trash', 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-11-09', '10:25:06 PM', ''),
(662, 'Zeeshan Sahab', '34962172', NULL, 'Gulshan-e-Iqbal', '50', NULL, '26', NULL, '11-12-02113982', '22', '2021-12-16', '11:26:47 AM', 'completed', NULL, '', '2021-12-16', '11:26:56 AM', NULL, '', '', NULL, NULL, NULL, '2021-11-12', '02:59:39 PM', '1'),
(663, 'Azeem Ahmad Sahab', '0333-2386593', NULL, '227-A, Block 8, Khi Administration', '50', NULL, '26', '30G normal(without thermostat)\n4000 old geyser and thermostat', '11-16-05113673', '22', '2021-12-15', '05:12:17 PM', 'completed', NULL, '', '2021-12-15', '05:12:36 PM', NULL, '', '', NULL, NULL, NULL, '2021-11-16', '05:15:36 PM', '1'),
(664, 'image - Zamzama outlet', '35878132', NULL, 'Zamzama', '50', NULL, '23', '1) paani gir raha hai \n2) pipes pey baraf jam rahi hai', '11-18-02112898', '14', '2021-12-10', '07:02:35 PM', 'completed', NULL, '', '2021-12-16', '11:19:47 AM', NULL, '', '', NULL, NULL, NULL, '2021-11-18', '02:53:28 PM', '1'),
(665, 'Aqeel Hassan', '0300-9272026', NULL, 'H. No. D-6, Dawood Co-operative Housing Society', '50', NULL, '26', '30 G Geyser deliver ', '11-18-03111322', '22', '2021-12-16', '11:28:05 AM', 'completed', NULL, '', '2021-12-16', '11:28:17 AM', NULL, '', '', NULL, NULL, NULL, '2021-11-18', '03:21:13 PM', '1'),
(666, 'Huzaifa', '0333-3511909', NULL, '39-A, Shabbirabad, Syedina Zoiab Road', '50', NULL, '26', 'Geyser burner service', '11-23-02111042', NULL, NULL, NULL, 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-11-23', '02:44:10 PM', '1'),
(667, 'Dr. Asghar', '03343147165', '', '2nd floor, 132-banglore town', '50', NULL, '26', 'Geyser complaint\nTake Rs. 500', '11-24-12110979', '17', '2021-11-24', '03:53:53 PM', 'closed with bill', NULL, '', '2021-11-30', '01:46:58 PM', '667_5f71f_download.jpg', '2000', 'Demo bill', 'Done', '2024-01-27', '08:20:08 PM', '2021-11-24', '12:59:09 PM', '1'),
(668, 'Mrs. Inayatullah', '0300-8238190', '', 'C-178/2, KDA Ext. 1', '50', NULL, '26', 'Geyser Deliver\nReceived Rs. 30k', '11-24-02110170', NULL, NULL, NULL, 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-11-24', '02:50:01 PM', '1'),
(669, 'mrs. tahir', '-', NULL, '20 DMCHS', '50', NULL, '32', 'Washing machine\'s pipe came out', '11-24-03114618', NULL, NULL, NULL, 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-11-24', '03:46:46 PM', '1'),
(670, 'Basheer', '03323493921', NULL, '142-A, Bahadur yar jang society, block 7/8, Ameer Khusro Road, bACKSIDE of Kamal Park', '50', NULL, '26', 'Geyser is not turning on', '12-11-11125824', NULL, NULL, NULL, 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-12-11', '11:45:58 AM', '1'),
(671, 'Mrs. Tahir', '-', NULL, 'Tipu Sultan Road', '50', NULL, '23', 'AC installation', '12-11-12123236', NULL, NULL, NULL, 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-12-11', '12:21:32 PM', '1'),
(672, 'Saleem Sahab', '-', NULL, '-', '50', NULL, '23', 'AC Piping in channel patti', '12-13-11120031', '22', '2021-12-13', '11:21:16 AM', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-12-13', '11:20:00 AM', '1'),
(673, 'Salman ITC(Tri Star Factory)', '-', NULL, 'Tri Star Factory', '50', NULL, '23', '2-3 AC Complaint', '12-15-10121115', '15', '2021-12-15', '05:08:53 PM', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-12-15', '10:11:11 AM', '1'),
(674, 'Bakar Sahab', '-', NULL, 'Opp. Showroom', '50', NULL, '26', 'Geyser complaint done Rs. 500 + Geyser cap Delivered worth Rs. 300\nTotal amount to be taken Rs. 800', '12-15-05120721', '17', '2021-12-15', '05:09:06 PM', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-12-15', '05:03:07 PM', '1'),
(675, 'Asad Sb', '-', NULL, 'Tipu Sultan Road', '50', NULL, '23', 'Dismantled AC installation', '12-16-11120331', NULL, NULL, NULL, 'received', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-12-16', '11:24:03 AM', '1'),
(676, 'Quaid Johar Sb', '-', NULL, 'Opp. showroom', '50', NULL, '29', NULL, '12-16-02124743', '21', '2021-12-16', '03:00:44 PM', 'work in progress', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2021-12-16', '02:59:47 PM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int(11) NOT NULL,
  `name` text DEFAULT NULL,
  `item_img` text DEFAULT NULL,
  `category_ref_id` text DEFAULT NULL,
  `sub_category_ref_id` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `insert_date` text DEFAULT NULL,
  `insert_time` text DEFAULT NULL,
  `created_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `name`, `item_img`, `category_ref_id`, `sub_category_ref_id`, `description`, `status`, `insert_date`, `insert_time`, `created_by`) VALUES
(18, 'Cambridge Dry Iron (DI-3286)', '27f15_previewFile.jpeg', '16', '18', '', 'deleted', '2019-05-10', '03:53:05 PM', '1'),
(19, 'Cambridge Dry Iron (DI-7921)', 'f4257_previewFile.jpeg', '16', '18', '', 'deleted', '2019-05-10', '03:53:58 PM', '1'),
(20, 'Blender by Cambridge (Model BL-2156)', '30821_previewFile.jpeg', '17', '16', '', 'deleted', '2019-05-10', '03:54:58 PM', '1'),
(21, 'Cambridge BL-2236 â€“ 3-in-1 Blender â€“ 1.5 LTR â€“ Black', '3b740_previewFile.jpeg', '17', '16', '', 'deleted', '2019-05-10', '03:55:30 PM', '1'),
(22, 'Chopper', '6f069_previewFile.jpeg', '17', '17', '', 'deleted', '2019-05-10', '03:57:27 PM', '1'),
(23, 'AC', 'c43f3_previewFile.jpeg', '16', '20', '', 'active', '2019-05-14', '02:15:25 PM', '1'),
(24, 'Fridge', 'b2873_previewFile.jpeg', '16', '22', '', 'active', '2019-05-20', '02:14:30 PM', '1'),
(25, 'Deep Freezer', '43494_previewFile.jpeg', '16', '22', '', 'active', '2019-05-20', '02:14:53 PM', '1'),
(26, 'Geyser', 'f2f05_previewFile.jpeg', '19', '28', 'Get your Leak geyser diagnosed', 'active', '2020-05-01', '08:06:08 AM', '1'),
(27, 'Kitchen Appliance', '8fc7b_previewFile.jpeg', '17', '16', 'Get your Blender repaired by professional', 'active', '2020-05-01', '08:08:12 AM', '1'),
(28, 'Dispenser', 'ff4a7_previewFile.jpeg', '16', '29', 'Dispenser complaint', 'active', '2020-05-10', '11:40:55 PM', '1'),
(29, 'Microwave', 'a8002_previewFile.jpeg', '17', '30', '', 'active', '2020-05-13', '01:23:39 PM', '1'),
(30, 'Cooking Range', 'bbe9c_previewFile.jpeg', '17', '31', '', 'active', '2020-09-10', '06:47:55 PM', '1'),
(31, 'LED', 'e1b7f_previewFile.jpeg', '16', '32', '', 'active', '2020-10-02', '12:35:59 PM', '1'),
(32, 'Washing Machine', 'e1efd_previewFile.jpeg', '16', '33', '', 'active', '2020-11-24', '06:45:31 PM', '1'),
(33, 'Electric Water Cooler', '2f0d2_previewFile.jpeg', '16', '34', '', 'active', '2021-09-21', '11:41:24 AM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `sub_categories`
--

CREATE TABLE `sub_categories` (
  `id` int(11) NOT NULL,
  `name` text DEFAULT NULL,
  `category_ref_id` text DEFAULT NULL,
  `insert_date` text DEFAULT NULL,
  `insert_time` text DEFAULT NULL,
  `created_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `sub_categories`
--

INSERT INTO `sub_categories` (`id`, `name`, `category_ref_id`, `insert_date`, `insert_time`, `created_by`) VALUES
(16, 'Blender', '17', '2019-05-10', '03:49:43 PM', '1'),
(17, 'Chopper', '17', '2019-05-10', '03:49:56 PM', '1'),
(18, 'Irons', '16', '2019-05-10', '03:50:30 PM', '1'),
(19, 'Microwave Oven', '16', '2019-05-10', '03:50:46 PM', '1'),
(20, 'AC', '16', '2019-05-14', '02:11:25 PM', '1'),
(21, 'Fan Heater', '16', '2019-05-17', '08:14:12 AM', '2'),
(22, 'Refrigerator & Freezers', '16', '2019-05-17', '08:14:50 AM', '2'),
(23, 'Stabilizers', '16', '2019-05-17', '08:15:21 AM', '2'),
(24, 'Geyser', '16', '2019-05-20', '02:16:18 PM', '1'),
(25, 'Geyser', '18', '2019-05-20', '02:18:21 PM', '1'),
(26, 'Cooking Range', '18', '2019-05-20', '02:18:46 PM', '1'),
(27, 'Stove', '18', '2019-05-20', '02:18:53 PM', '1'),
(28, 'Geyser', '19', '2020-05-01', '08:05:12 AM', '1'),
(29, 'Dispenser', '16', '2020-05-10', '11:39:24 PM', '1'),
(30, 'Microwave oven', '17', '2020-05-13', '01:20:29 PM', '1'),
(31, 'Cooking Range', '17', '2020-09-10', '06:47:34 PM', '1'),
(32, 'LED', '16', '2020-10-02', '12:35:31 PM', '1'),
(33, 'Washing Machine', '16', '2020-11-24', '06:43:55 PM', '1'),
(34, 'Electric Water Cooler', '16', '2021-09-21', '11:38:07 AM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `technician`
--

CREATE TABLE `technician` (
  `id` int(11) NOT NULL,
  `name` text DEFAULT NULL,
  `contact_number` text DEFAULT NULL,
  `email` text DEFAULT NULL,
  `address` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `profile_image` text DEFAULT NULL,
  `documents` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `insert_date` text DEFAULT NULL,
  `insert_time` text DEFAULT NULL,
  `created_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `technician`
--

INSERT INTO `technician` (`id`, `name`, `contact_number`, `email`, `address`, `description`, `profile_image`, `documents`, `status`, `insert_date`, `insert_time`, `created_by`) VALUES
(14, 'Iqbal', '03044199752', '', 'Model Colony Karachi', '', 'd2e83_previewFile.jpeg', NULL, 'active', '2019-05-15', '11:26:35 AM', '1'),
(15, 'Farrukh', '03112427878', '', 'Model Colony Karachi', '', '9a6ce_previewFile.jpeg', NULL, 'active', '2019-05-15', '11:29:58 AM', '1'),
(16, 'Aqeel', '03042283141', '', 'Mehran Town', '', '712b2_previewFile.png', NULL, 'active', '2019-05-15', '11:30:57 AM', '1'),
(17, 'Shakeel ', '03333902029', '', 'Ittehad Town', '', '89f98_previewFile.png', NULL, 'active', '2019-05-15', '02:21:05 PM', '1'),
(18, 'Iqbal Shah', '03212625079', '', 'karachi', '', '4c626_previewFile.jpeg', NULL, 'active', '2019-05-27', '11:08:56 AM', '1'),
(19, 'Company', '123', '', 'qdwdd', '', 'e5419_previewFile.png', NULL, 'active', '2020-05-06', '04:41:24 PM', '1'),
(20, 'Mairaj', '0300-9205162', '', 'asgjh', '', 'f42f3_previewFile.jpeg', NULL, 'active', '2020-05-11', '01:52:26 PM', '1'),
(21, 'Kamran Microwave', '0300-2088798', '', 'sefsef', '', '730c2_previewFile.jpeg', NULL, 'active', '2020-05-18', '04:46:21 PM', '1'),
(22, 'unknown', '-', '', '-', '', NULL, NULL, 'trash', '2020-07-03', '05:23:10 PM', '1'),
(23, 'Faisal Farrukh Bro', '03452199039', '', 'Malir', '', '4c574_previewFile.jpeg', NULL, 'active', '2020-10-02', '12:38:32 PM', '1'),
(24, 'Amjad Plumber', '03212774003', '', 'Safoora', '', 'e551b_previewFile.jpeg', NULL, 'active', '2020-11-07', '12:48:53 PM', '1'),
(25, 'Zohair', '-', '', '-', '', '2c53d_previewFile.png', NULL, 'active', '2021-01-12', '12:43:55 PM', '1'),
(26, 'Rauf ex worker', '-', '', '-', '', 'cae6e_previewFile.jpeg', NULL, 'active', '2021-09-18', '02:12:47 PM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` text DEFAULT NULL,
  `last_name` text DEFAULT NULL,
  `username` text DEFAULT NULL,
  `password` text DEFAULT NULL,
  `gender` text DEFAULT NULL,
  `contact_number` text DEFAULT NULL,
  `email` text DEFAULT NULL,
  `address` text DEFAULT NULL,
  `profile_image` text DEFAULT NULL,
  `role` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `token` text DEFAULT NULL,
  `created_date` text DEFAULT NULL,
  `created_time` text DEFAULT NULL,
  `created_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `username`, `password`, `gender`, `contact_number`, `email`, `address`, `profile_image`, `role`, `status`, `token`, `created_date`, `created_time`, `created_by`) VALUES
(1, 'Kashif', 'Fazal', 'kashiffazal99@gmail.com', '123456', 'Male', '03152048416', 'kashiffazal99@gmail.com', 'Karachi, Pakistan', 'a9c05_previewFile.jpeg', 'admin', 'active', NULL, '25-04-2019', '5:52:15 AM', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `complaint`
--
ALTER TABLE `complaint`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sub_categories`
--
ALTER TABLE `sub_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `technician`
--
ALTER TABLE `technician`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=132;

--
-- AUTO_INCREMENT for table `complaint`
--
ALTER TABLE `complaint`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=677;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `sub_categories`
--
ALTER TABLE `sub_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `technician`
--
ALTER TABLE `technician`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
