-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 23, 2021 at 10:14 AM
-- Server version: 10.4.17-MariaDB
-- PHP Version: 8.0.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hub`
--

-- --------------------------------------------------------

--
-- Table structure for table `answer`
--

CREATE TABLE `answer` (
  `id` int(11) NOT NULL,
  `description` longtext DEFAULT NULL,
  `date` date NOT NULL,
  `postquery_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `answer`
--

INSERT INTO `answer` (`id`, `description`, `date`, `postquery_id`, `user_id`) VALUES
(1, 'This is for Testing', '2021-03-10', 1, 5),
(2, 'You haven\'t declared Variable', '2021-03-11', 1, 5);

-- --------------------------------------------------------

--
-- Table structure for table `apply_job`
--

CREATE TABLE `apply_job` (
  `id` int(11) NOT NULL,
  `about` longtext NOT NULL,
  `resume` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `job_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `apply_job`
--

INSERT INTO `apply_job` (`id`, `about`, `resume`, `date`, `job_id`, `user_id`) VALUES
(2, 'This is for Testing', 'uploads/CamScanner_02-28-2021_22.00.39_JIsDXSd.pdf', '2021-03-10', 2, 5),
(3, 'This is Alkesh', 'uploads/RE_Python_6.pdf', '2021-03-11', 2, 5);

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add subtechnology', 7, 'add_subtechnology'),
(26, 'Can change subtechnology', 7, 'change_subtechnology'),
(27, 'Can delete subtechnology', 7, 'delete_subtechnology'),
(28, 'Can view subtechnology', 7, 'view_subtechnology'),
(29, 'Can add technology', 8, 'add_technology'),
(30, 'Can change technology', 8, 'change_technology'),
(31, 'Can delete technology', 8, 'delete_technology'),
(32, 'Can view technology', 8, 'view_technology'),
(33, 'Can add profile', 9, 'add_profile'),
(34, 'Can change profile', 9, 'change_profile'),
(35, 'Can delete profile', 9, 'delete_profile'),
(36, 'Can view profile', 9, 'view_profile'),
(37, 'Can add contact', 10, 'add_contact'),
(38, 'Can change contact', 10, 'change_contact'),
(39, 'Can delete contact', 10, 'delete_contact'),
(40, 'Can view contact', 10, 'view_contact'),
(41, 'Can add postquery', 11, 'add_postquery'),
(42, 'Can change postquery', 11, 'change_postquery'),
(43, 'Can delete postquery', 11, 'delete_postquery'),
(44, 'Can view postquery', 11, 'view_postquery'),
(45, 'Can add company', 12, 'add_company'),
(46, 'Can change company', 12, 'change_company'),
(47, 'Can delete company', 12, 'delete_company'),
(48, 'Can view company', 12, 'view_company'),
(49, 'Can add feedback', 13, 'add_feedback'),
(50, 'Can change feedback', 13, 'change_feedback'),
(51, 'Can delete feedback', 13, 'delete_feedback'),
(52, 'Can view feedback', 13, 'view_feedback'),
(53, 'Can add project', 14, 'add_project'),
(54, 'Can change project', 14, 'change_project'),
(55, 'Can delete project', 14, 'delete_project'),
(56, 'Can view project', 14, 'view_project'),
(57, 'Can add job', 15, 'add_job'),
(58, 'Can change job', 15, 'change_job'),
(59, 'Can delete job', 15, 'delete_job'),
(60, 'Can view job', 15, 'view_job'),
(61, 'Can add apply_ job', 16, 'add_apply_job'),
(62, 'Can change apply_ job', 16, 'change_apply_job'),
(63, 'Can delete apply_ job', 16, 'delete_apply_job'),
(64, 'Can view apply_ job', 16, 'view_apply_job'),
(65, 'Can add answer', 17, 'add_answer'),
(66, 'Can change answer', 17, 'change_answer'),
(67, 'Can delete answer', 17, 'delete_answer'),
(68, 'Can view answer', 17, 'view_answer');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$216000$r0QZQT3u65OY$sSP7vqmW1U/1NhySuU/anQHrW0JMg7B6XNQ4YxJZ4u8=', '2021-03-10 00:54:37.721713', 1, 'admin', '', '', 'admin@gmail.com', 1, 1, '2021-03-08 07:00:03.628316'),
(5, 'pbkdf2_sha256$216000$jvJsLSAzdDKY$C1r71NaM8Iwzr/ndiriaD/xTqARmvqPxsau0V0Kr7LE=', '2021-03-11 02:36:31.413396', 0, 'sakshi', 'Sakshi', 'Rana', 'sakshi@gmail.com', 0, 1, '2021-03-09 09:56:54.946846'),
(7, 'pbkdf2_sha256$216000$Jdf1P6NcEYmK$F3ZZwWJVxMmMb0tarH9r0hQ2F/4nBULNhuT5ZE8JNL4=', NULL, 0, 'praxware', 'Praxware', 'Technologies', 'praxware@gmail.com', 0, 1, '2021-03-09 11:36:45.898919'),
(8, 'pbkdf2_sha256$216000$0o5LPZteeRqb$KGQL7tvDmQt4gspqek2I8kjuiFFkdvl2kRvVzpaXAGQ=', '2021-03-10 02:36:51.527758', 0, 'compindia', 'Compindia', 'Technologies', 'compindia@gmail.com', 0, 1, '2021-03-10 00:58:51.133992'),
(9, 'pbkdf2_sha256$216000$dcYnJBetnjbh$TJMa0qShy0VeSYYEGozEFlv0GXGFdkzQA8wNoV7WP1w=', '2021-03-31 10:41:13.741160', 0, 'sneha', 'Sneha', 'Patel', 'kabaalkesh293@gmail.com', 0, 1, '2021-03-31 10:36:36.483998');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `company`
--

CREATE TABLE `company` (
  `id` int(11) NOT NULL,
  `contact` varchar(15) DEFAULT NULL,
  `ed` date DEFAULT NULL,
  `website` varchar(10) DEFAULT NULL,
  `location` longtext DEFAULT NULL,
  `about` longtext DEFAULT NULL,
  `comp_type` varchar(20) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `company`
--

INSERT INTO `company` (`id`, `contact`, `ed`, `website`, `location`, `about`, `comp_type`, `user_id`) VALUES
(1, '9013455678', '2021-03-08', 'www.praxwa', 'Ahmedabad', 'This is for Testing', 'Partnership', 7),
(2, '9016647480', '2021-03-08', 'www.compin', 'Ahmedabad', 'This is an It Company', 'Propriter', 8);

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(17, 'myadmin', 'answer'),
(16, 'myadmin', 'apply_job'),
(12, 'myadmin', 'company'),
(10, 'myadmin', 'contact'),
(13, 'myadmin', 'feedback'),
(15, 'myadmin', 'job'),
(11, 'myadmin', 'postquery'),
(9, 'myadmin', 'profile'),
(14, 'myadmin', 'project'),
(7, 'myadmin', 'subtechnology'),
(8, 'myadmin', 'technology'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2021-03-08 06:59:05.570393'),
(2, 'auth', '0001_initial', '2021-03-08 06:59:14.960377'),
(3, 'admin', '0001_initial', '2021-03-08 06:59:28.256299'),
(4, 'admin', '0002_logentry_remove_auto_add', '2021-03-08 06:59:30.896756'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2021-03-08 06:59:31.021735'),
(6, 'contenttypes', '0002_remove_content_type_name', '2021-03-08 06:59:32.396634'),
(7, 'auth', '0002_alter_permission_name_max_length', '2021-03-08 06:59:34.255879'),
(8, 'auth', '0003_alter_user_email_max_length', '2021-03-08 06:59:34.427744'),
(9, 'auth', '0004_alter_user_username_opts', '2021-03-08 06:59:34.521495'),
(10, 'auth', '0005_alter_user_last_login_null', '2021-03-08 06:59:36.208898'),
(11, 'auth', '0006_require_contenttypes_0002', '2021-03-08 06:59:36.474507'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2021-03-08 06:59:36.583874'),
(13, 'auth', '0008_alter_user_username_max_length', '2021-03-08 06:59:36.849483'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2021-03-08 06:59:37.083841'),
(15, 'auth', '0010_alter_group_name_max_length', '2021-03-08 06:59:37.318177'),
(16, 'auth', '0011_update_proxy_permissions', '2021-03-08 06:59:37.396287'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2021-03-08 06:59:37.615029'),
(18, 'sessions', '0001_initial', '2021-03-08 06:59:39.145645'),
(19, 'myadmin', '0001_initial', '2021-03-09 01:01:02.463018'),
(20, 'myadmin', '0002_profile', '2021-03-09 09:36:06.454084'),
(21, 'myadmin', '0003_remove_profile_area', '2021-03-09 09:41:19.562464'),
(22, 'myadmin', '0004_contact', '2021-03-09 10:04:44.672081'),
(23, 'myadmin', '0005_postquery', '2021-03-09 10:42:05.117531'),
(24, 'myadmin', '0006_remove_postquery_status', '2021-03-09 10:44:05.713828'),
(25, 'myadmin', '0007_company', '2021-03-09 11:09:35.864031'),
(26, 'myadmin', '0008_auto_20210309_1716', '2021-03-09 11:47:04.919884'),
(27, 'myadmin', '0009_project', '2021-03-10 00:21:50.243598'),
(28, 'myadmin', '0010_auto_20210310_0559', '2021-03-10 00:29:23.924707'),
(29, 'myadmin', '0011_job', '2021-03-10 01:18:25.652803'),
(30, 'myadmin', '0012_apply_job', '2021-03-10 02:13:58.109483'),
(31, 'myadmin', '0013_answer', '2021-03-10 10:08:13.977192'),
(32, 'myadmin', '0014_auto_20210310_1601', '2021-03-10 10:31:57.254225');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('hl4md2nafjv6989zs60kytij4sluztow', '.eJxVjEsOwiAUAO_C2hAe_7p03zOQxwOkamhS2pXx7oakC93OTObNAh57DUfPW1gSuzJgl18WkZ65DZEe2O4rp7Xt2xL5SPhpO5_XlF-3s_0bVOx1bL0QEI1AKmDJiCxLttEpqZNBkqnoaRJYQEcyjqSTWjlhFXhAVRA8-3wB1zA3UA:1lJb7F:xYHwNURzL_NKTrj1RZlsiBWhTJZf6RidW9rckinKp88', '2021-03-23 12:05:33.885341'),
('mju6xzhuhqhe6ymsg9hs7t64h5i0b9kw', '.eJxVjEsOwiAUAO_C2hAe_7p03zOQxwOkamhS2pXx7oakC93OTObNAh57DUfPW1gSuzJgl18WkZ65DZEe2O4rp7Xt2xL5SPhpO5_XlF-3s_0bVOx1bL0QEI1AKmDJiCxLttEpqZNBkqnoaRJYQEcyjqSTWjlhFXhAVRA8-3wB1zA3UA:1lJQgO:M3zhwwpCy7kZBE9CixdAecnI-_ekDAsozMeuJBL21QM', '2021-03-23 00:57:08.490311');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `rating` varchar(30) NOT NULL,
  `message` longtext NOT NULL,
  `date` date NOT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `rating`, `message`, `date`, `user_id`) VALUES
(1, '5', 'this is for testing', '2021-03-09', 5);

-- --------------------------------------------------------

--
-- Table structure for table `inquiry`
--

CREATE TABLE `inquiry` (
  `id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `email` varchar(254) NOT NULL,
  `contact` varchar(15) NOT NULL,
  `message` longtext NOT NULL,
  `inq_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `inquiry`
--

INSERT INTO `inquiry` (`id`, `name`, `email`, `contact`, `message`, `inq_date`) VALUES
(1, 'Alkesh Kaba', 'kabaalkesh293@gmail.com', 'Hello Krupa', 'This is for Testing Purpose', '2021-03-09');

-- --------------------------------------------------------

--
-- Table structure for table `job`
--

CREATE TABLE `job` (
  `id` int(11) NOT NULL,
  `title` varchar(254) DEFAULT NULL,
  `description` longtext NOT NULL,
  `job_type` varchar(254) DEFAULT NULL,
  `vacancy` varchar(254) NOT NULL,
  `min_salary` varchar(254) NOT NULL,
  `max_salary` varchar(254) NOT NULL,
  `exp_from` varchar(254) NOT NULL,
  `exp_to` varchar(254) NOT NULL,
  `date` date NOT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `job`
--

INSERT INTO `job` (`id`, `title`, `description`, `job_type`, `vacancy`, `min_salary`, `max_salary`, `exp_from`, `exp_to`, `date`, `user_id`) VALUES
(2, 'PHP DEVELOPER Coder', 'Expert-level PHP , MySQL, JavaScript (jQuery).\r\n• Expert level Object Oriented Design, and MVC implementation .\r\n• Intermediate-level SQL syntax (JOIN, UNION, aggregation and conditional functions)\r\n• Experience with different technology of PHP (Ex. Codeigniter, Laravel, Magneto, WordPress) will be plus\r\n• Developing and/or designing large web systems.\r\n• Experience with both frontend and backend development.\r\n• Expert in database design\r\n• Experience with React native will be plus point\r\nQualifications-Diploma, B.Com, M.Com, BCA, BE/B.Tech, BSc, MCA, ME/M.Tech, MSc, PG Diploma, 12th Pass (HSE)', 'FullTime', '5', '2000', '50000', '5', '10', '2021-03-10', 8);

-- --------------------------------------------------------

--
-- Table structure for table `postquery`
--

CREATE TABLE `postquery` (
  `id` int(11) NOT NULL,
  `title` varchar(15) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `image` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `subtechnology_id` int(11) NOT NULL,
  `technology_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `postquery`
--

INSERT INTO `postquery` (`id`, `title`, `description`, `image`, `date`, `subtechnology_id`, `technology_id`, `user_id`) VALUES
(1, 'PHP PROGRAMMING', 'This is for Testing Purpose', 'uploads/m1.jpg', '2021-03-09', 1, 1, 5);

-- --------------------------------------------------------

--
-- Table structure for table `profile`
--

CREATE TABLE `profile` (
  `id` int(11) NOT NULL,
  `contact` varchar(15) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `address` longtext DEFAULT NULL,
  `state` varchar(20) DEFAULT NULL,
  `city` varchar(20) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `profile`
--

INSERT INTO `profile` (`id`, `contact`, `dob`, `gender`, `address`, `state`, `city`, `user_id`) VALUES
(1, '9013455678', '2021-03-08', 'male', 'Bapunagar, Ahmedabad', 'Gujarat', 'Ahmedabad', 5),
(2, '9016647480', '2020-12-31', 'female', 'Ahmedabad Gujarat', 'Gujarat', 'Ahmedabad', 9);

-- --------------------------------------------------------

--
-- Table structure for table `project`
--

CREATE TABLE `project` (
  `id` int(11) NOT NULL,
  `title` varchar(254) NOT NULL,
  `abstract` longtext NOT NULL,
  `description` longtext NOT NULL,
  `dbname` varchar(20) NOT NULL,
  `tools` varchar(100) NOT NULL,
  `pdoc` varchar(100) NOT NULL,
  `pzip` varchar(100) NOT NULL,
  `subtechnology_id` int(11) NOT NULL,
  `technology_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `project`
--

INSERT INTO `project` (`id`, `title`, `abstract`, `description`, `dbname`, `tools`, `pdoc`, `pzip`, `subtechnology_id`, `technology_id`, `user_id`) VALUES
(1, 'PHP PROGRAMMING', 'ASDAFDAFSFF', 'bhhhhhhhhhhhhhhhhhh', 'hhhhhh', 'hhhhhh', 'uploads/RE_Python.pdf', 'uploads/m13.rar', 1, 1, 5),
(2, 'PHP PROGRAMMING', 'bbbbbbbbbbbbbbbbbbbbbb', 'hhhhhhhhhhhhhhhhhhhhhhh', 'mmmmmmmm', 'nnnnnnn', 'uploads/CamScanner_02-28-2021_22.00.39.pdf', 'uploads/m13_QkQtxxL.rar', 1, 1, 5);

-- --------------------------------------------------------

--
-- Table structure for table `subtechnologies`
--

CREATE TABLE `subtechnologies` (
  `id` int(11) NOT NULL,
  `subtech_name` varchar(100) NOT NULL,
  `technology_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `subtechnologies`
--

INSERT INTO `subtechnologies` (`id`, `subtech_name`, `technology_id`) VALUES
(1, 'PHP DEVELOPER', 1),
(2, 'JAVA CODER', 1),
(4, 'WD', 4),
(5, 'Python Developer Best', 1);

-- --------------------------------------------------------

--
-- Table structure for table `technologies`
--

CREATE TABLE `technologies` (
  `id` int(11) NOT NULL,
  `tech_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `technologies`
--

INSERT INTO `technologies` (`id`, `tech_name`) VALUES
(1, 'Developer'),
(2, 'Software Tester Manual'),
(4, 'Web Designer Test');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `answer`
--
ALTER TABLE `answer`
  ADD PRIMARY KEY (`id`),
  ADD KEY `answer_postquery_id_bb288bac_fk_postquery_id` (`postquery_id`),
  ADD KEY `answer_user_id_5d3bcab5_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `apply_job`
--
ALTER TABLE `apply_job`
  ADD PRIMARY KEY (`id`),
  ADD KEY `apply_job_job_id_f817ccdd_fk_job_id` (`job_id`),
  ADD KEY `apply_job_user_id_bff27292_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `company`
--
ALTER TABLE `company`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `feedback_user_id_0104a377_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `inquiry`
--
ALTER TABLE `inquiry`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `job`
--
ALTER TABLE `job`
  ADD PRIMARY KEY (`id`),
  ADD KEY `job_user_id_3f4b2c27_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `postquery`
--
ALTER TABLE `postquery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `postquery_subtechnology_id_b0306804_fk_subtechnologies_id` (`subtechnology_id`),
  ADD KEY `postquery_technology_id_48542acd_fk_technologies_id` (`technology_id`),
  ADD KEY `postquery_user_id_b9511197_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `profile`
--
ALTER TABLE `profile`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `project`
--
ALTER TABLE `project`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_subtechnology_id_7e8c2e79_fk_subtechnologies_id` (`subtechnology_id`),
  ADD KEY `project_technology_id_2089dedd_fk_technologies_id` (`technology_id`),
  ADD KEY `project_user_id_b5fbb914_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `subtechnologies`
--
ALTER TABLE `subtechnologies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subtechnologies_technology_id_307545aa_fk_technologies_id` (`technology_id`);

--
-- Indexes for table `technologies`
--
ALTER TABLE `technologies`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `answer`
--
ALTER TABLE `answer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `apply_job`
--
ALTER TABLE `apply_job`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company`
--
ALTER TABLE `company`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `inquiry`
--
ALTER TABLE `inquiry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `job`
--
ALTER TABLE `job`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `postquery`
--
ALTER TABLE `postquery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `profile`
--
ALTER TABLE `profile`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `project`
--
ALTER TABLE `project`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `subtechnologies`
--
ALTER TABLE `subtechnologies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `technologies`
--
ALTER TABLE `technologies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `answer`
--
ALTER TABLE `answer`
  ADD CONSTRAINT `answer_postquery_id_bb288bac_fk_postquery_id` FOREIGN KEY (`postquery_id`) REFERENCES `postquery` (`id`),
  ADD CONSTRAINT `answer_user_id_5d3bcab5_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `apply_job`
--
ALTER TABLE `apply_job`
  ADD CONSTRAINT `apply_job_job_id_f817ccdd_fk_job_id` FOREIGN KEY (`job_id`) REFERENCES `job` (`id`),
  ADD CONSTRAINT `apply_job_user_id_bff27292_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `company`
--
ALTER TABLE `company`
  ADD CONSTRAINT `company_user_id_a9bbeeb6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_user_id_0104a377_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `job`
--
ALTER TABLE `job`
  ADD CONSTRAINT `job_user_id_3f4b2c27_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `postquery`
--
ALTER TABLE `postquery`
  ADD CONSTRAINT `postquery_subtechnology_id_b0306804_fk_subtechnologies_id` FOREIGN KEY (`subtechnology_id`) REFERENCES `subtechnologies` (`id`),
  ADD CONSTRAINT `postquery_technology_id_48542acd_fk_technologies_id` FOREIGN KEY (`technology_id`) REFERENCES `technologies` (`id`),
  ADD CONSTRAINT `postquery_user_id_b9511197_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `profile`
--
ALTER TABLE `profile`
  ADD CONSTRAINT `profile_user_id_2aeb6f6b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `project`
--
ALTER TABLE `project`
  ADD CONSTRAINT `project_subtechnology_id_7e8c2e79_fk_subtechnologies_id` FOREIGN KEY (`subtechnology_id`) REFERENCES `subtechnologies` (`id`),
  ADD CONSTRAINT `project_technology_id_2089dedd_fk_technologies_id` FOREIGN KEY (`technology_id`) REFERENCES `technologies` (`id`),
  ADD CONSTRAINT `project_user_id_b5fbb914_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `subtechnologies`
--
ALTER TABLE `subtechnologies`
  ADD CONSTRAINT `subtechnologies_technology_id_307545aa_fk_technologies_id` FOREIGN KEY (`technology_id`) REFERENCES `technologies` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
