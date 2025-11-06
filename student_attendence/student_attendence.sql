-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 24, 2025 at 08:44 AM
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
-- Database: `student_attendence`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
(25, 'Can add batch', 7, 'add_batch'),
(26, 'Can change batch', 7, 'change_batch'),
(27, 'Can delete batch', 7, 'delete_batch'),
(28, 'Can view batch', 7, 'view_batch'),
(29, 'Can add course', 8, 'add_course'),
(30, 'Can change course', 8, 'change_course'),
(31, 'Can delete course', 8, 'delete_course'),
(32, 'Can view course', 8, 'view_course'),
(33, 'Can add login', 9, 'add_login'),
(34, 'Can change login', 9, 'change_login'),
(35, 'Can delete login', 9, 'delete_login'),
(36, 'Can view login', 9, 'view_login'),
(37, 'Can add semester', 10, 'add_semester'),
(38, 'Can change semester', 10, 'change_semester'),
(39, 'Can delete semester', 10, 'delete_semester'),
(40, 'Can view semester', 10, 'view_semester'),
(41, 'Can add student register', 11, 'add_studentregister'),
(42, 'Can change student register', 11, 'change_studentregister'),
(43, 'Can delete student register', 11, 'delete_studentregister'),
(44, 'Can view student register', 11, 'view_studentregister'),
(45, 'Can add parent register', 12, 'add_parentregister'),
(46, 'Can change parent register', 12, 'change_parentregister'),
(47, 'Can delete parent register', 12, 'delete_parentregister'),
(48, 'Can view parent register', 12, 'view_parentregister'),
(49, 'Can add teacher register', 13, 'add_teacherregister'),
(50, 'Can change teacher register', 13, 'change_teacherregister'),
(51, 'Can delete teacher register', 13, 'delete_teacherregister'),
(52, 'Can view teacher register', 13, 'view_teacherregister'),
(53, 'Can add attendance', 14, 'add_attendance'),
(54, 'Can change attendance', 14, 'change_attendance'),
(55, 'Can delete attendance', 14, 'delete_attendance'),
(56, 'Can view attendance', 14, 'view_attendance'),
(57, 'Can add complaint', 15, 'add_complaint'),
(58, 'Can change complaint', 15, 'change_complaint'),
(59, 'Can delete complaint', 15, 'delete_complaint'),
(60, 'Can view complaint', 15, 'view_complaint'),
(61, 'Can add parent complaint', 16, 'add_parentcomplaint'),
(62, 'Can change parent complaint', 16, 'change_parentcomplaint'),
(63, 'Can delete parent complaint', 16, 'delete_parentcomplaint'),
(64, 'Can view parent complaint', 16, 'view_parentcomplaint');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$720000$ar2uId9Qjjakv1n7hHUrnr$0rQNqAHgtM5hIUZQ7RsnLUYS8+Jt93xMYsGcRWYesKg=', NULL, 1, 'admin', '', '', 'admin@gmail.com', 1, 1, '2025-03-21 06:08:12.667829');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(14, 'myapp', 'attendance'),
(7, 'myapp', 'batch'),
(15, 'myapp', 'complaint'),
(8, 'myapp', 'course'),
(9, 'myapp', 'login'),
(16, 'myapp', 'parentcomplaint'),
(12, 'myapp', 'parentregister'),
(10, 'myapp', 'semester'),
(11, 'myapp', 'studentregister'),
(13, 'myapp', 'teacherregister'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-03-20 10:43:33.586163'),
(2, 'auth', '0001_initial', '2025-03-20 10:43:34.430445'),
(3, 'admin', '0001_initial', '2025-03-20 10:43:34.668184'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-03-20 10:43:34.683817'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-03-20 10:43:34.699438'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-03-20 10:43:34.808810'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-03-20 10:43:34.918163'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-03-20 10:43:34.933787'),
(9, 'auth', '0004_alter_user_username_opts', '2025-03-20 10:43:34.949424'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-03-20 10:43:35.027531'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-03-20 10:43:35.027531'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-03-20 10:43:35.043163'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-03-20 10:43:35.058777'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-03-20 10:43:35.074401'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-03-20 10:43:35.090025'),
(16, 'auth', '0011_update_proxy_permissions', '2025-03-20 10:43:35.105649'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-03-20 10:43:35.121283'),
(18, 'myapp', '0001_initial', '2025-03-20 10:43:36.280379'),
(19, 'sessions', '0001_initial', '2025-03-20 10:43:36.327266'),
(20, 'myapp', '0002_remove_batch_name', '2025-03-20 10:54:55.099726'),
(21, 'myapp', '0003_attendance', '2025-03-21 06:56:37.308429'),
(22, 'myapp', '0004_complaint', '2025-03-21 10:12:54.713711'),
(23, 'myapp', '0005_remove_complaint_parent_remove_complaint_subject_and_more', '2025-03-21 10:31:19.133391'),
(24, 'myapp', '0006_remove_parentregister_batch_and_more', '2025-03-24 04:21:40.233290');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('j6u9z9o88le91vietryugehn3nuusxau', 'eyJ0bmFtZSI6InN1bml0aGExMiIsInNsb2dpZCI6MSwidGVhY2hlcl9pZCI6MX0:1twDMA:PbTc3wNge28luhODGzgY4gTO0m_aeMPwPWIovNDn1RA', '2025-04-06 04:54:42.498042');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_attendance`
--

CREATE TABLE `myapp_attendance` (
  `attendance_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `status` varchar(10) NOT NULL,
  `batch_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `semester_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_attendance`
--

INSERT INTO `myapp_attendance` (`attendance_id`, `date`, `status`, `batch_id`, `course_id`, `semester_id`, `student_id`) VALUES
(1, '2025-03-24', 'Present', 2, 2, 3, 4),
(2, '2025-03-24', 'Absent', 1, 1, 1, 1),
(3, '2025-03-24', 'Present', 1, 1, 1, 3),
(4, '2025-03-24', 'Present', 1, 2, 3, 2);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_batch`
--

CREATE TABLE `myapp_batch` (
  `batch_id` int(11) NOT NULL,
  `academic_year` varchar(9) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_batch`
--

INSERT INTO `myapp_batch` (`batch_id`, `academic_year`) VALUES
(1, '2020-2023'),
(2, '2021-2024');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_complaint`
--

CREATE TABLE `myapp_complaint` (
  `complaint_id` int(11) NOT NULL,
  `complaint` longtext NOT NULL,
  `replay` longtext DEFAULT NULL,
  `student_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_complaint`
--

INSERT INTO `myapp_complaint` (`complaint_id`, `complaint`, `replay`, `student_id`) VALUES
(1, 'htght', 'ok', 2),
(2, 'htght', NULL, 2);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_course`
--

CREATE TABLE `myapp_course` (
  `course_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_course`
--

INSERT INTO `myapp_course` (`course_id`, `name`) VALUES
(1, 'BCA'),
(2, 'MCA');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_login`
--

CREATE TABLE `myapp_login` (
  `login_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` longtext NOT NULL,
  `Usertype` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_login`
--

INSERT INTO `myapp_login` (`login_id`, `username`, `password`, `Usertype`) VALUES
(1, 'sunitha12', 'sunitha', 'Teacher'),
(2, 'malavika12', 'malavika', 'Student'),
(3, 'jisha12', 'jisha', 'Parent'),
(4, 'parvathi12', 'parvathi', 'Student'),
(5, 'shobhana12', 'shobhana', 'Parent'),
(6, 'hari12', 'hari', 'Student'),
(7, 'akku12', 'akku', 'Student'),
(8, 'preethi12', 'preethi', 'Teacher'),
(9, 'john12', 'john', 'Parent');

-- --------------------------------------------------------

--
-- Table structure for table `myapp_parentcomplaint`
--

CREATE TABLE `myapp_parentcomplaint` (
  `complaint_id` int(11) NOT NULL,
  `complaint` longtext NOT NULL,
  `replay` longtext DEFAULT NULL,
  `parent_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_parentcomplaint`
--

INSERT INTO `myapp_parentcomplaint` (`complaint_id`, `complaint`, `replay`, `parent_id`) VALUES
(1, 'ujk', 'ju', 1);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_parentregister`
--

CREATE TABLE `myapp_parentregister` (
  `parent_id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `login_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_parentregister`
--

INSERT INTO `myapp_parentregister` (`parent_id`, `Name`, `phone_number`, `Email`, `Address`, `login_id`, `student_id`) VALUES
(1, 'jisha', NULL, 'jisha@gmail.com', 'thiruvalla', 3, 1),
(2, 'shobhana', 8976453209, 'shobhana@gmail.com', 'pandalam', 5, 2),
(3, 'john', 9087564523, 'john@gmail.com', 'pathanamthitta', 9, 4);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_semester`
--

CREATE TABLE `myapp_semester` (
  `semester_id` int(11) NOT NULL,
  `semester_number` int(11) NOT NULL,
  `batch_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_semester`
--

INSERT INTO `myapp_semester` (`semester_id`, `semester_number`, `batch_id`) VALUES
(1, 1, 1),
(3, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_studentregister`
--

CREATE TABLE `myapp_studentregister` (
  `student_id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `batch_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `login_id` int(11) NOT NULL,
  `semester_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_studentregister`
--

INSERT INTO `myapp_studentregister` (`student_id`, `Name`, `phone_number`, `Email`, `Address`, `batch_id`, `course_id`, `login_id`, `semester_id`) VALUES
(1, 'malavika', 9087564565, 'malavika@gmail.com', 'thiruvalla', 1, 1, 2, 1),
(2, 'parvathi', 9087563456, 'parvathi@gmail.com', 'pandalam', 1, 2, 4, 3),
(3, 'hari', 8976453456, 'hari@gmail.com', 'nallanikkunn,\r\npathanamthitta', 1, 1, 6, 1),
(4, 'akku', 9087564356, 'akku@gmail.com', 'pathanamthitta', 2, 2, 7, 3);

-- --------------------------------------------------------

--
-- Table structure for table `myapp_teacherregister`
--

CREATE TABLE `myapp_teacherregister` (
  `teacher_id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `Subject` varchar(50) NOT NULL,
  `login_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myapp_teacherregister`
--

INSERT INTO `myapp_teacherregister` (`teacher_id`, `Name`, `phone_number`, `Email`, `Address`, `Subject`, `login_id`) VALUES
(1, 'Sunitha', 8976453456, 'sunitha@gmail.com', 'pandalam', 'c programming', 1),
(2, 'preethi', 9087564532, 'preethi@gmail.com', 'pathanamthitta', 'java', 8);

--
-- Indexes for dumped tables
--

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
-- Indexes for table `myapp_attendance`
--
ALTER TABLE `myapp_attendance`
  ADD PRIMARY KEY (`attendance_id`),
  ADD KEY `myapp_attendance_batch_id_a25e8dd1_fk_myapp_batch_batch_id` (`batch_id`),
  ADD KEY `myapp_attendance_course_id_dc34c057_fk_myapp_course_course_id` (`course_id`),
  ADD KEY `myapp_attendance_semester_id_2cf76791_fk_myapp_sem` (`semester_id`),
  ADD KEY `myapp_attendance_student_id_fc574228_fk_myapp_stu` (`student_id`);

--
-- Indexes for table `myapp_batch`
--
ALTER TABLE `myapp_batch`
  ADD PRIMARY KEY (`batch_id`);

--
-- Indexes for table `myapp_complaint`
--
ALTER TABLE `myapp_complaint`
  ADD PRIMARY KEY (`complaint_id`),
  ADD KEY `myapp_complaint_student_id_a6b50316_fk_myapp_stu` (`student_id`);

--
-- Indexes for table `myapp_course`
--
ALTER TABLE `myapp_course`
  ADD PRIMARY KEY (`course_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `myapp_login`
--
ALTER TABLE `myapp_login`
  ADD PRIMARY KEY (`login_id`);

--
-- Indexes for table `myapp_parentcomplaint`
--
ALTER TABLE `myapp_parentcomplaint`
  ADD PRIMARY KEY (`complaint_id`),
  ADD KEY `myapp_parentcomplain_parent_id_2eea961b_fk_myapp_par` (`parent_id`);

--
-- Indexes for table `myapp_parentregister`
--
ALTER TABLE `myapp_parentregister`
  ADD PRIMARY KEY (`parent_id`),
  ADD KEY `myapp_parentregister_login_id_b0060fcf_fk_myapp_login_login_id` (`login_id`),
  ADD KEY `myapp_parentregister_student_id_b3c0b1a4_fk_myapp_stu` (`student_id`);

--
-- Indexes for table `myapp_semester`
--
ALTER TABLE `myapp_semester`
  ADD PRIMARY KEY (`semester_id`),
  ADD KEY `myapp_semester_batch_id_c83e65bb_fk_myapp_batch_batch_id` (`batch_id`);

--
-- Indexes for table `myapp_studentregister`
--
ALTER TABLE `myapp_studentregister`
  ADD PRIMARY KEY (`student_id`),
  ADD KEY `myapp_studentregister_batch_id_1ee00b37_fk_myapp_batch_batch_id` (`batch_id`),
  ADD KEY `myapp_studentregiste_course_id_54b24fd6_fk_myapp_cou` (`course_id`),
  ADD KEY `myapp_studentregister_login_id_97ef3980_fk_myapp_login_login_id` (`login_id`),
  ADD KEY `myapp_studentregiste_semester_id_9e6c3dd8_fk_myapp_sem` (`semester_id`);

--
-- Indexes for table `myapp_teacherregister`
--
ALTER TABLE `myapp_teacherregister`
  ADD PRIMARY KEY (`teacher_id`),
  ADD KEY `myapp_teacherregister_login_id_224effa5_fk_myapp_login_login_id` (`login_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `myapp_attendance`
--
ALTER TABLE `myapp_attendance`
  MODIFY `attendance_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `myapp_batch`
--
ALTER TABLE `myapp_batch`
  MODIFY `batch_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `myapp_complaint`
--
ALTER TABLE `myapp_complaint`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `myapp_course`
--
ALTER TABLE `myapp_course`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `myapp_login`
--
ALTER TABLE `myapp_login`
  MODIFY `login_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `myapp_parentcomplaint`
--
ALTER TABLE `myapp_parentcomplaint`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `myapp_parentregister`
--
ALTER TABLE `myapp_parentregister`
  MODIFY `parent_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `myapp_semester`
--
ALTER TABLE `myapp_semester`
  MODIFY `semester_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `myapp_studentregister`
--
ALTER TABLE `myapp_studentregister`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `myapp_teacherregister`
--
ALTER TABLE `myapp_teacherregister`
  MODIFY `teacher_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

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
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `myapp_attendance`
--
ALTER TABLE `myapp_attendance`
  ADD CONSTRAINT `myapp_attendance_batch_id_a25e8dd1_fk_myapp_batch_batch_id` FOREIGN KEY (`batch_id`) REFERENCES `myapp_batch` (`batch_id`),
  ADD CONSTRAINT `myapp_attendance_course_id_dc34c057_fk_myapp_course_course_id` FOREIGN KEY (`course_id`) REFERENCES `myapp_course` (`course_id`),
  ADD CONSTRAINT `myapp_attendance_semester_id_2cf76791_fk_myapp_sem` FOREIGN KEY (`semester_id`) REFERENCES `myapp_semester` (`semester_id`),
  ADD CONSTRAINT `myapp_attendance_student_id_fc574228_fk_myapp_stu` FOREIGN KEY (`student_id`) REFERENCES `myapp_studentregister` (`student_id`);

--
-- Constraints for table `myapp_complaint`
--
ALTER TABLE `myapp_complaint`
  ADD CONSTRAINT `myapp_complaint_student_id_a6b50316_fk_myapp_stu` FOREIGN KEY (`student_id`) REFERENCES `myapp_studentregister` (`student_id`);

--
-- Constraints for table `myapp_parentcomplaint`
--
ALTER TABLE `myapp_parentcomplaint`
  ADD CONSTRAINT `myapp_parentcomplain_parent_id_2eea961b_fk_myapp_par` FOREIGN KEY (`parent_id`) REFERENCES `myapp_parentregister` (`parent_id`);

--
-- Constraints for table `myapp_parentregister`
--
ALTER TABLE `myapp_parentregister`
  ADD CONSTRAINT `myapp_parentregister_login_id_b0060fcf_fk_myapp_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `myapp_login` (`login_id`),
  ADD CONSTRAINT `myapp_parentregister_student_id_b3c0b1a4_fk_myapp_stu` FOREIGN KEY (`student_id`) REFERENCES `myapp_studentregister` (`student_id`);

--
-- Constraints for table `myapp_semester`
--
ALTER TABLE `myapp_semester`
  ADD CONSTRAINT `myapp_semester_batch_id_c83e65bb_fk_myapp_batch_batch_id` FOREIGN KEY (`batch_id`) REFERENCES `myapp_batch` (`batch_id`);

--
-- Constraints for table `myapp_studentregister`
--
ALTER TABLE `myapp_studentregister`
  ADD CONSTRAINT `myapp_studentregiste_course_id_54b24fd6_fk_myapp_cou` FOREIGN KEY (`course_id`) REFERENCES `myapp_course` (`course_id`),
  ADD CONSTRAINT `myapp_studentregiste_semester_id_9e6c3dd8_fk_myapp_sem` FOREIGN KEY (`semester_id`) REFERENCES `myapp_semester` (`semester_id`),
  ADD CONSTRAINT `myapp_studentregister_batch_id_1ee00b37_fk_myapp_batch_batch_id` FOREIGN KEY (`batch_id`) REFERENCES `myapp_batch` (`batch_id`),
  ADD CONSTRAINT `myapp_studentregister_login_id_97ef3980_fk_myapp_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `myapp_login` (`login_id`);

--
-- Constraints for table `myapp_teacherregister`
--
ALTER TABLE `myapp_teacherregister`
  ADD CONSTRAINT `myapp_teacherregister_login_id_224effa5_fk_myapp_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `myapp_login` (`login_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
