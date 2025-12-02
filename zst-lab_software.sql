-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2025 at 05:03 PM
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
-- Database: `zst-lab_software`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `log_name` varchar(191) DEFAULT NULL,
  `description` text NOT NULL,
  `subject_type` varchar(191) DEFAULT NULL,
  `subject_id` bigint(20) UNSIGNED DEFAULT NULL,
  `causer_type` varchar(191) DEFAULT NULL,
  `causer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `properties` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`id`, `log_name`, `description`, `subject_type`, `subject_id`, `causer_type`, `causer_id`, `properties`, `created_at`, `updated_at`) VALUES
(1, 'default', 'User was updated', 'App\\Models\\User', 1, 'App\\Models\\User', 1, '[]', '2025-11-30 03:13:57', '2025-11-30 03:13:57'),
(2, 'default', 'Setting was updated', 'App\\Models\\Setting', 1, 'App\\Models\\User', 1, '[]', '2025-11-30 06:13:07', '2025-11-30 06:13:07'),
(3, 'default', 'Setting was updated', 'App\\Models\\Setting', 1, 'App\\Models\\User', 1, '[]', '2025-11-30 06:13:36', '2025-11-30 06:13:36'),
(4, 'default', 'Setting was updated', 'App\\Models\\Setting', 1, 'App\\Models\\User', 1, '[]', '2025-11-30 07:34:59', '2025-11-30 07:34:59');

-- --------------------------------------------------------

--
-- Table structure for table `antibiotics`
--

CREATE TABLE `antibiotics` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `shortcut` varchar(191) DEFAULT NULL,
  `commercial_name` longtext DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `lat` double(8,2) DEFAULT NULL,
  `lng` double(8,2) DEFAULT NULL,
  `zoom_level` int(11) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`id`, `name`, `address`, `phone`, `lat`, `lng`, `zoom_level`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Main Branch', 'Egypt', '+201063955280', 27.77, 30.88, 8, NULL, '2025-11-30 03:09:47', '2025-11-30 03:09:47');

-- --------------------------------------------------------

--
-- Table structure for table `chats`
--

CREATE TABLE `chats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `from` int(10) UNSIGNED DEFAULT NULL,
  `to` int(10) UNSIGNED DEFAULT NULL,
  `message` text NOT NULL,
  `read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contracts`
--

CREATE TABLE `contracts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `discount` double(8,2) UNSIGNED NOT NULL DEFAULT 0.00,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cultures`
--

CREATE TABLE `cultures` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `sample_type` varchar(191) DEFAULT NULL,
  `precautions` text DEFAULT NULL,
  `price` double DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cultures`
--

INSERT INTO `cultures` (`id`, `name`, `sample_type`, `precautions`, `price`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Blood Culture', NULL, NULL, 100, NULL, '2025-11-30 03:09:47', '2025-11-30 03:09:47');

-- --------------------------------------------------------

--
-- Table structure for table `culture_options`
--

CREATE TABLE `culture_options` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `value` varchar(191) DEFAULT NULL,
  `parent_id` int(11) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `culture_options`
--

INSERT INTO `culture_options` (`id`, `value`, `parent_id`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Organism', 0, NULL, NULL, NULL),
(2, 'Colony Count', 0, NULL, NULL, NULL),
(3, 'Condition', 0, NULL, NULL, NULL),
(4, 'opt 1', 1, NULL, NULL, NULL),
(5, 'opt 2', 1, NULL, NULL, NULL),
(6, 'opt 1', 2, NULL, NULL, NULL),
(7, 'opt 2', 2, NULL, NULL, NULL),
(8, 'opt 1', 3, NULL, NULL, NULL),
(9, 'opt 2', 3, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `iso` varchar(191) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `symbol` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `iso`, `name`, `symbol`) VALUES
(1, 'AED', 'United Arab Emirates Dirham', 'د.إ'),
(2, 'AFN', 'Afghan Afghani', '؋'),
(3, 'ALL', 'Albanian Lek', 'L'),
(4, 'AMD', 'Armenian Dram', 'դր.'),
(5, 'ANG', 'Netherlands Antillean Gulden', 'ƒ'),
(6, 'AOA', 'Angolan Kwanza', 'Kz'),
(7, 'ARS', 'Argentine Peso', '$'),
(8, 'AUD', 'Australian Dollar', '$'),
(9, 'AWG', 'Aruban Florin', 'ƒ'),
(10, 'AZN', 'Azerbaijani Manat', 'null'),
(11, 'BAM', 'Bosnia and Herzegovina Convertible Mark', 'КМ'),
(12, 'BBD', 'Barbadian Dollar', '$'),
(13, 'BDT', 'Bangladeshi Taka', '৳'),
(14, 'BGN', 'Bulgarian Lev', 'лв'),
(15, 'BHD', 'Bahraini Dinar', 'ب.د'),
(16, 'BIF', 'Burundian Franc', 'Fr'),
(17, 'BMD', 'Bermudian Dollar', '$'),
(18, 'BND', 'Brunei Dollar', '$'),
(19, 'BOB', 'Bolivian Boliviano', 'Bs.'),
(20, 'BRL', 'Brazilian Real', 'R$'),
(21, 'BSD', 'Bahamian Dollar', '$'),
(22, 'BTN', 'Bhutanese Ngultrum', 'Nu.'),
(23, 'BWP', 'Botswana Pula', 'P'),
(24, 'BYR', 'Belarusian Ruble', 'Br'),
(25, 'BZD', 'Belize Dollar', '$'),
(26, 'CAD', 'Canadian Dollar', '$'),
(27, 'CDF', 'Congolese Franc', 'Fr'),
(28, 'CHF', 'Swiss Franc', 'Fr'),
(29, 'CLF', 'Unidad de Fomento', 'UF'),
(30, 'CLP', 'Chilean Peso', '$'),
(31, 'CNY', 'Chinese Renminbi Yuan', '¥'),
(32, 'COP', 'Colombian Peso', '$'),
(33, 'CRC', 'Costa Rican Colón', '₡'),
(34, 'CUC', 'Cuban Convertible Peso', '$'),
(35, 'CUP', 'Cuban Peso', '$'),
(36, 'CVE', 'Cape Verdean Escudo', '$'),
(37, 'CZK', 'Czech Koruna', 'Kč'),
(38, 'DJF', 'Djiboutian Franc', 'Fdj'),
(39, 'DKK', 'Danish Krone', 'kr'),
(40, 'DOP', 'Dominican Peso', '$'),
(41, 'DZD', 'Algerian Dinar', 'د.ج'),
(42, 'EGP', 'Egyptian Pound', 'ج.م'),
(43, 'ERN', 'Eritrean Nakfa', 'Nfk'),
(44, 'ETB', 'Ethiopian Birr', 'Br'),
(45, 'EUR', 'Euro', '€'),
(46, 'FJD', 'Fijian Dollar', '$'),
(47, 'FKP', 'Falkland Pound', '£'),
(48, 'GBP', 'British Pound', '£'),
(49, 'GEL', 'Georgian Lari', 'ლ'),
(50, 'GHS', 'Ghanaian Cedi', '₵'),
(51, 'GIP', 'Gibraltar Pound', '£'),
(52, 'GMD', 'Gambian Dalasi', 'D'),
(53, 'GNF', 'Guinean Franc', 'Fr'),
(54, 'GTQ', 'Guatemalan Quetzal', 'Q'),
(55, 'GYD', 'Guyanese Dollar', '$'),
(56, 'HKD', 'Hong Kong Dollar', '$'),
(57, 'HNL', 'Honduran Lempira', 'L'),
(58, 'HRK', 'Croatian Kuna', 'kn'),
(59, 'HTG', 'Haitian Gourde', 'G'),
(60, 'HUF', 'Hungarian Forint', 'Ft'),
(61, 'IDR', 'Indonesian Rupiah', 'Rp'),
(62, 'ILS', 'Israeli New Sheqel', '₪'),
(63, 'INR', 'Indian Rupee', '₹'),
(64, 'IQD', 'Iraqi Dinar', 'ع.د'),
(65, 'IRR', 'Iranian Rial', '﷼'),
(66, 'ISK', 'Icelandic Króna', 'kr'),
(67, 'JMD', 'Jamaican Dollar', '$'),
(68, 'JOD', 'Jordanian Dinar', 'د.ا'),
(69, 'JPY', 'Japanese Yen', '¥'),
(70, 'KES', 'Kenyan Shilling', 'KSh'),
(71, 'KGS', 'Kyrgyzstani Som', 'som'),
(72, 'KHR', 'Cambodian Riel', '៛'),
(73, 'KMF', 'Comorian Franc', 'Fr'),
(74, 'KPW', 'North Korean Won', '₩'),
(75, 'KRW', 'South Korean Won', '₩'),
(76, 'KWD', 'Kuwaiti Dinar', 'د.ك'),
(77, 'KYD', 'Cayman Islands Dollar', '$'),
(78, 'KZT', 'Kazakhstani Tenge', '〒'),
(79, 'LAK', 'Lao Kip', '₭'),
(80, 'LBP', 'Lebanese Pound', 'ل.ل'),
(81, 'LKR', 'Sri Lankan Rupee', '₨'),
(82, 'LRD', 'Liberian Dollar', '$'),
(83, 'LSL', 'Lesotho Loti', 'L'),
(84, 'LTL', 'Lithuanian Litas', 'Lt'),
(85, 'LVL', 'Latvian Lats', 'Ls'),
(86, 'LYD', 'Libyan Dinar', 'ل.د'),
(87, 'MAD', 'Moroccan Dirham', 'د.م.'),
(88, 'MDL', 'Moldovan Leu', 'L'),
(89, 'MGA', 'Malagasy Ariary', 'Ar'),
(90, 'MKD', 'Macedonian Denar', 'ден'),
(91, 'MMK', 'Myanmar Kyat', 'K'),
(92, 'MNT', 'Mongolian Tögrög', '₮'),
(93, 'MOP', 'Macanese Pataca', 'P'),
(94, 'MRO', 'Mauritanian Ouguiya', 'UM'),
(95, 'MUR', 'Mauritian Rupee', '₨'),
(96, 'MVR', 'Maldivian Rufiyaa', 'MVR'),
(97, 'MWK', 'Malawian Kwacha', 'MK'),
(98, 'MXN', 'Mexican Peso', '$'),
(99, 'MYR', 'Malaysian Ringgit', 'RM'),
(100, 'MZN', 'Mozambican Metical', 'MTn'),
(101, 'NAD', 'Namibian Dollar', '$'),
(102, 'NGN', 'Nigerian Naira', '₦'),
(103, 'NIO', 'Nicaraguan Córdoba', 'C$'),
(104, 'NOK', 'Norwegian Krone', 'kr'),
(105, 'NPR', 'Nepalese Rupee', '₨'),
(106, 'NZD', 'New Zealand Dollar', '$'),
(107, 'OMR', 'Omani Rial', 'ر.ع.'),
(108, 'PAB', 'Panamanian Balboa', 'B/.'),
(109, 'PEN', 'Peruvian Nuevo Sol', 'S/.'),
(110, 'PGK', 'Papua New Guinean Kina', 'K'),
(111, 'PHP', 'Philippine Peso', '₱'),
(112, 'PKR', 'Pakistani Rupee', '₨'),
(113, 'PLN', 'Polish Złoty', 'zł'),
(114, 'PYG', 'Paraguayan Guaraní', '₲'),
(115, 'QAR', 'Qatari Riyal', 'ر.ق'),
(116, 'RON', 'Romanian Leu', 'Lei'),
(117, 'RSD', 'Serbian Dinar', 'РСД'),
(118, 'RUB', 'Russian Ruble', 'р.'),
(119, 'RWF', 'Rwandan Franc', 'FRw'),
(120, 'SAR', 'Saudi Riyal', 'ر.س'),
(121, 'SBD', 'Solomon Islands Dollar', '$'),
(122, 'SCR', 'Seychellois Rupee', '₨'),
(123, 'SDG', 'Sudanese Pound', '£'),
(124, 'SEK', 'Swedish Krona', 'kr'),
(125, 'SGD', 'Singapore Dollar', '$'),
(126, 'SHP', 'Saint Helenian Pound', '£'),
(127, 'SKK', 'Slovak Koruna', 'Sk'),
(128, 'SLL', 'Sierra Leonean Leone', 'Le'),
(129, 'SOS', 'Somali Shilling', 'Sh'),
(130, 'SRD', 'Surinamese Dollar', '$'),
(131, 'SSP', 'South Sudanese Pound', '£'),
(132, 'STD', 'São Tomé and Príncipe Dobra', 'Db'),
(133, 'SVC', 'Salvadoran Colón', '₡'),
(134, 'SYP', 'Syrian Pound', '£S'),
(135, 'SZL', 'Swazi Lilangeni', 'L'),
(136, 'THB', 'Thai Baht', '฿'),
(137, 'TJS', 'Tajikistani Somoni', 'ЅМ'),
(138, 'TMT', 'Turkmenistani Manat', 'T'),
(139, 'TND', 'Tunisian Dinar', 'د.ت'),
(140, 'TOP', 'Tongan Paʻanga', 'T$'),
(141, 'TRY', 'Turkish Lira', 'TL'),
(142, 'TTD', 'Trinidad and Tobago Dollar', '$'),
(143, 'TWD', 'New Taiwan Dollar', '$'),
(144, 'TZS', 'Tanzanian Shilling', 'Sh'),
(145, 'UAH', 'Ukrainian Hryvnia', '₴'),
(146, 'UGX', 'Ugandan Shilling', 'USh'),
(147, 'USD', 'United States Dollar', '$'),
(148, 'UYU', 'Uruguayan Peso', '$'),
(149, 'UZS', 'Uzbekistani Som', 'null'),
(150, 'VEF', 'Venezuelan Bolívar', 'Bs F'),
(151, 'VND', 'Vietnamese Đồng', '₫'),
(152, 'VUV', 'Vanuatu Vatu', 'Vt'),
(153, 'WST', 'Samoan Tala', 'T'),
(154, 'XAF', 'Central African Cfa Franc', 'Fr'),
(155, 'XAG', 'Silver (Troy Ounce)', 'oz t'),
(156, 'XAU', 'Gold (Troy Ounce)', 'oz t'),
(157, 'XCD', 'East Caribbean Dollar', '$'),
(158, 'XDR', 'Special Drawing Rights', 'SDR'),
(159, 'XOF', 'West African Cfa Franc', 'Fr'),
(160, 'XPF', 'Cfp Franc', 'Fr'),
(161, 'YER', 'Yemeni Rial', '﷼'),
(162, 'ZAR', 'South African Rand', 'R'),
(163, 'ZMK', 'Zambian Kwacha', 'ZK'),
(164, 'ZMW', 'Zambian Kwacha', 'ZK');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(191) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `commission` double NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `expense_category_id` int(11) DEFAULT NULL,
  `amount` double NOT NULL DEFAULT 0,
  `date` date DEFAULT NULL,
  `notes` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense_categories`
--

CREATE TABLE `expense_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` text NOT NULL,
  `exception` text NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `groups`
--

CREATE TABLE `groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `branch_id` int(10) UNSIGNED DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `contract_id` int(11) DEFAULT NULL,
  `discount` double(8,2) NOT NULL DEFAULT 0.00,
  `subtotal` double(8,2) NOT NULL DEFAULT 0.00,
  `total` double(8,2) NOT NULL DEFAULT 0.00,
  `paid` double(8,2) NOT NULL DEFAULT 0.00,
  `due` double(8,2) NOT NULL DEFAULT 0.00,
  `done` tinyint(1) NOT NULL DEFAULT 0,
  `report_pdf` text DEFAULT NULL,
  `receipt_pdf` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `barcode` varchar(191) DEFAULT NULL,
  `doctor_commission` double NOT NULL DEFAULT 0,
  `signature` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `group_cultures`
--

CREATE TABLE `group_cultures` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group_id` int(11) DEFAULT NULL,
  `culture_id` int(11) DEFAULT NULL,
  `price` double(8,2) DEFAULT NULL,
  `done` tinyint(1) NOT NULL DEFAULT 0,
  `comment` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `group_culture_options`
--

CREATE TABLE `group_culture_options` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group_culture_id` int(11) DEFAULT NULL,
  `culture_option_id` int(11) DEFAULT NULL,
  `value` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `group_culture_results`
--

CREATE TABLE `group_culture_results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group_culture_id` int(11) DEFAULT NULL,
  `antibiotic_id` int(11) DEFAULT NULL,
  `sensitivity` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `group_tests`
--

CREATE TABLE `group_tests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group_id` int(11) DEFAULT NULL,
  `test_id` int(11) DEFAULT NULL,
  `price` double(8,2) DEFAULT NULL,
  `has_results` tinyint(1) NOT NULL DEFAULT 0,
  `has_entered` tinyint(1) NOT NULL DEFAULT 0,
  `done` tinyint(1) NOT NULL DEFAULT 0,
  `comment` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `group_test_results`
--

CREATE TABLE `group_test_results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group_test_id` int(11) DEFAULT NULL,
  `test_id` int(11) DEFAULT NULL,
  `result` varchar(191) DEFAULT NULL,
  `status` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `iso` varchar(191) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `rtl` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`id`, `iso`, `active`, `created_at`, `updated_at`, `rtl`) VALUES
(1, 'ar', 1, NULL, NULL, 1),
(2, 'en', 1, NULL, NULL, 0),
(3, 'de', 1, NULL, NULL, 0),
(4, 'es', 1, NULL, NULL, 0),
(5, 'et', 1, NULL, NULL, 0),
(6, 'fa', 1, NULL, NULL, 1),
(7, 'fr', 1, NULL, NULL, 0),
(8, 'id', 1, NULL, NULL, 0),
(9, 'it', 1, NULL, NULL, 0),
(10, 'nl', 1, NULL, NULL, 0),
(11, 'de', 1, NULL, NULL, 0),
(12, 'pl', 1, NULL, NULL, 0),
(13, 'pt', 1, NULL, NULL, 0),
(14, 'ro', 1, NULL, NULL, 0),
(15, 'ru', 1, NULL, NULL, 0),
(16, 'th', 1, NULL, NULL, 0),
(17, 'tr', 1, NULL, NULL, 0),
(18, 'pt-br', 1, NULL, NULL, 0),
(19, 'zh-cn', 1, NULL, NULL, 0),
(20, 'zh-tw', 1, NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2016_06_01_000001_create_oauth_auth_codes_table', 1),
(2, '2016_06_01_000002_create_oauth_access_tokens_table', 1),
(3, '2016_06_01_000003_create_oauth_refresh_tokens_table', 1),
(4, '2016_06_01_000004_create_oauth_clients_table', 1),
(5, '2016_06_01_000005_create_oauth_personal_access_clients_table', 1),
(6, '2020_06_291_023147_create_patients_table', 1),
(7, '2020_06_29_0231471_create_group_tests_table', 1),
(8, '2020_06_29_0231471_create_groups_table', 1),
(9, '2020_06_29_023147_create_antibiotics_table', 1),
(10, '2020_06_29_023147_create_cultures_table', 1),
(11, '2020_06_29_023147_create_currencies_table', 1),
(12, '2020_06_29_023147_create_doctors_table', 1),
(13, '2020_06_29_023147_create_failed_jobs_table', 1),
(14, '2020_06_29_023147_create_group_culture_results_table', 1),
(15, '2020_06_29_023147_create_group_cultures_table', 1),
(16, '2020_06_29_023147_create_group_test_results_table', 1),
(17, '2020_06_29_023147_create_password_resets_table', 1),
(18, '2020_06_29_023147_create_permissions_table', 1),
(19, '2020_06_29_023147_create_role_permissions_table', 1),
(20, '2020_06_29_023147_create_roles_table', 1),
(21, '2020_06_29_023147_create_settings_table', 1),
(22, '2020_06_29_023147_create_user_roles_table', 1),
(23, '2020_06_29_023147_create_users_table', 1),
(24, '2020_07_14_164944_create_chats_table', 1),
(25, '2020_07_19_0402311212_create_visits_table', 1),
(26, '2020_07_23_00134911_create_branches_table', 1),
(27, '2020_07_25_0846441_create_contracts_table', 1),
(28, '2020_07_26_174857_create_expenses_table', 1),
(29, '2020_07_26_180427_create_expense_categories_table', 1),
(30, '2020_09_19_01584112_create_component_options_table', 1),
(31, '2020_09_21_081815_create_tests_table', 1),
(32, '2020_09_21_090444_create_culture_options_table', 1),
(33, '2020_09_22_000304_create_activity_log_table', 1),
(34, '2020_09_23_06421111_create_group_culture_options', 1),
(35, '2020_09_28_005305_create_modules_table', 1),
(36, '2020_10_13_163657_create_languages_table', 1),
(37, '2021_01_07_055724_add_direction_to_languages_table', 1),
(38, '2021_03_11_152345_add_barcode_to_groups_table', 1),
(39, '2021_03_12_112340_add_commission_to_doctors', 1),
(40, '2021_03_12_120501_add_doctor_commission_to_groups_table', 1),
(41, '2021_03_12_121735_add_doctor_id_to_expenses_table', 1),
(42, '2021_03_13_032624_add_code_to_doctors_table', 1),
(43, '2021_03_13_175226_add_signature_to_users_table', 1),
(44, '2021_03_13_180751_add_sinature_to_groups_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

CREATE TABLE `modules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'tests', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(2, 'cultures', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(3, 'antibiotics', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(4, 'culture options', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(5, 'doctors', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(6, 'groups tests', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(7, 'patients', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(8, 'tests reports', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(9, 'roles', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(10, 'users', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(11, 'price list', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(12, 'accounting reports', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(13, 'Home visits', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(14, 'Branches', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(15, 'contracts', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(16, 'expense categories', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(17, 'Expenses', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(18, 'Backups', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(19, 'setting', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(20, 'Chat', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(21, 'Actvity logs', '2025-11-30 03:09:44', '2025-11-30 03:09:44'),
(22, 'Translation', '2025-11-30 03:09:44', '2025-11-30 03:09:44');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_access_tokens`
--

CREATE TABLE `oauth_access_tokens` (
  `id` varchar(100) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_auth_codes`
--

CREATE TABLE `oauth_auth_codes` (
  `id` varchar(100) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `oauth_clients`
--

CREATE TABLE `oauth_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `secret` varchar(100) DEFAULT NULL,
  `provider` varchar(191) DEFAULT NULL,
  `redirect` text NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_clients`
--

INSERT INTO `oauth_clients` (`id`, `user_id`, `name`, `secret`, `provider`, `redirect`, `personal_access_client`, `password_client`, `revoked`, `created_at`, `updated_at`) VALUES
(1, NULL, 'lab Personal Access Client', 'fK4LwWDXJOqebPJU2lNqSB1LKtgIsisfC2U97RJ4', NULL, 'http://localhost', 1, 0, 0, '2025-11-30 03:09:42', '2025-11-30 03:09:42'),
(2, NULL, 'lab Password Grant Client', 'tGCFWMQ6J0YE2013GigHkUwRibU2Et39shVxxZ04', 'users', 'http://localhost', 0, 1, 0, '2025-11-30 03:09:42', '2025-11-30 03:09:42'),
(3, NULL, 'lab Personal Access Client', 'xLeFAmS7vRPdKe6FtxxKsa4dBMDMZFUtLxpW7LJx', NULL, 'http://localhost', 1, 0, 0, '2025-11-30 03:09:47', '2025-11-30 03:09:47'),
(4, NULL, 'lab Password Grant Client', 'e6oJ9RnXbgCVNp1Gy7B8dfML1RdAgv3jh7sPVteW', 'users', 'http://localhost', 0, 1, 0, '2025-11-30 03:09:47', '2025-11-30 03:09:47'),
(5, NULL, 'lab Personal Access Client', 'daaNEOvx6K0PQoTXARE9335yjfqds422xeVcqmxa', NULL, 'http://localhost', 1, 0, 0, '2025-11-30 03:09:49', '2025-11-30 03:09:49'),
(6, NULL, 'lab Password Grant Client', '8CRSGfpF171JUp365JAeqdwmaTjYpyNuYpvYUmmd', 'users', 'http://localhost', 0, 1, 0, '2025-11-30 03:09:49', '2025-11-30 03:09:49');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_personal_access_clients`
--

CREATE TABLE `oauth_personal_access_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `oauth_personal_access_clients`
--

INSERT INTO `oauth_personal_access_clients` (`id`, `client_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2025-11-30 03:09:42', '2025-11-30 03:09:42'),
(2, 3, '2025-11-30 03:09:47', '2025-11-30 03:09:47'),
(3, 5, '2025-11-30 03:09:49', '2025-11-30 03:09:49');

-- --------------------------------------------------------

--
-- Table structure for table `oauth_refresh_tokens`
--

CREATE TABLE `oauth_refresh_tokens` (
  `id` varchar(100) NOT NULL,
  `access_token_id` varchar(100) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(191) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `gender` varchar(191) DEFAULT NULL,
  `dob` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `code`, `name`, `gender`, `dob`, `phone`, `email`, `address`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, '1593914720', 'patient', 'male', '28-08-1995', '+201063955280', 'osamamohamed2050@gmail.com', 'Egypt', NULL, '2025-11-30 03:09:47', '2025-11-30 03:09:47');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `module_id` int(11) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `key` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `module_id`, `name`, `key`, `created_at`, `updated_at`) VALUES
(1, 1, 'View', 'view_test', NULL, NULL),
(2, 1, 'Create', 'create_test', NULL, NULL),
(3, 1, 'Edit', 'edit_test', NULL, NULL),
(4, 1, 'Delete', 'delete_test', NULL, NULL),
(5, 2, 'View', 'view_culture', NULL, NULL),
(6, 2, 'Create', 'create_culture', NULL, NULL),
(7, 2, 'Edit', 'edit_culture', NULL, NULL),
(8, 2, 'Delete', 'delete_culture', NULL, NULL),
(9, 3, 'View', 'view_antibiotic', NULL, NULL),
(10, 3, 'Create', 'create_antibiotic', NULL, NULL),
(11, 3, 'Edit', 'edit_antibiotic', NULL, NULL),
(12, 3, 'Delete', 'delete_antibiotic', NULL, NULL),
(13, 4, 'View', 'view_culture_option', NULL, NULL),
(14, 4, 'Create', 'create_culture_option', NULL, NULL),
(15, 4, 'Edit', 'edit_culture_option', NULL, NULL),
(16, 4, 'Delete', 'delete_culture_option', NULL, NULL),
(17, 5, 'View', 'view_doctor', NULL, NULL),
(18, 5, 'Create', 'create_doctor', NULL, NULL),
(19, 5, 'Edit', 'edit_doctor', NULL, NULL),
(20, 5, 'Delete', 'delete_doctor', NULL, NULL),
(21, 6, 'View', 'view_group', NULL, NULL),
(22, 6, 'Create', 'create_group', NULL, NULL),
(23, 6, 'Edit', 'edit_group', NULL, NULL),
(24, 6, 'Delete', 'delete_group', NULL, NULL),
(25, 7, 'View', 'view_patient', NULL, NULL),
(26, 7, 'Create', 'create_patient', NULL, NULL),
(27, 7, 'Edit', 'edit_patient', NULL, NULL),
(28, 7, 'Delete', 'delete_patient', NULL, NULL),
(29, 8, 'View', 'view_report', NULL, NULL),
(30, 8, 'Create', 'create_report', NULL, NULL),
(31, 8, 'Edit', 'edit_report', NULL, NULL),
(32, 8, 'Delete', 'delete_report', NULL, NULL),
(33, 8, 'Sign', 'sign_report', NULL, NULL),
(34, 9, 'View', 'view_role', NULL, NULL),
(35, 9, 'Create', 'create_role', NULL, NULL),
(36, 9, 'Edit', 'edit_role', NULL, NULL),
(37, 9, 'Delete', 'delete_role', NULL, NULL),
(38, 10, 'View', 'view_user', NULL, NULL),
(39, 10, 'Create', 'create_user', NULL, NULL),
(40, 10, 'Edit', 'edit_user', NULL, NULL),
(41, 10, 'Delete', 'delete_user', NULL, NULL),
(42, 11, 'View tests prices', 'view_test_prices', NULL, NULL),
(43, 11, 'update tests prices', 'update_test_prices', NULL, NULL),
(44, 11, 'View cultures prices', 'view_culture_prices', NULL, NULL),
(45, 11, 'Update cultures prices', 'update_culture_prices', NULL, NULL),
(46, 12, 'View', 'view_accounting_reports', NULL, NULL),
(47, 12, 'Generate', 'generate_report_accounting', NULL, NULL),
(48, 13, 'View', 'view_visit', NULL, NULL),
(49, 13, 'Create', 'create_visit', NULL, NULL),
(50, 13, 'Edit', 'edit_visit', NULL, NULL),
(51, 13, 'Delete', 'delete_visit', NULL, NULL),
(52, 14, 'View', 'view_branch', NULL, NULL),
(53, 14, 'Create', 'create_branch', NULL, NULL),
(54, 14, 'Edit', 'edit_branch', NULL, NULL),
(55, 14, 'Delete', 'delete_branch', NULL, NULL),
(56, 15, 'View', 'view_contract', NULL, NULL),
(57, 15, 'Create', 'create_contract', NULL, NULL),
(58, 15, 'Edit', 'edit_contract', NULL, NULL),
(59, 15, 'Delete', 'delete_contract', NULL, NULL),
(60, 16, 'View', 'view_expense_category', NULL, NULL),
(61, 16, 'Create', 'create_expense_category', NULL, NULL),
(62, 16, 'Edit', 'edit_expense_category', NULL, NULL),
(63, 16, 'Delete', 'delete_expense_category', NULL, NULL),
(64, 17, 'View', 'view_expense', NULL, NULL),
(65, 17, 'Create', 'create_expense', NULL, NULL),
(66, 17, 'Edit', 'edit_expense', NULL, NULL),
(67, 17, 'Delete', 'delete_expense', NULL, NULL),
(68, 18, 'View', 'view_backup', NULL, NULL),
(69, 18, 'Create', 'create_backup', NULL, NULL),
(70, 18, 'Delete', 'delete_backup', NULL, NULL),
(71, 19, 'Update', 'view_setting', NULL, NULL),
(72, 20, 'View', 'view_chat', NULL, NULL),
(73, 21, 'View', 'view_activity_log', NULL, NULL),
(74, 21, 'Clear', 'clear_activity_log', NULL, NULL),
(75, 22, 'View', 'view_translation', NULL, NULL),
(76, 22, 'Edit', 'edit_translation', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'super_admin', '2025-11-30 03:09:45', '2025-11-30 03:09:45');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `permission_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`id`, `role_id`, `permission_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(2, 1, 2, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(3, 1, 3, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(4, 1, 4, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(5, 1, 5, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(6, 1, 6, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(7, 1, 7, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(8, 1, 8, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(9, 1, 9, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(10, 1, 10, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(11, 1, 11, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(12, 1, 12, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(13, 1, 13, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(14, 1, 14, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(15, 1, 15, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(16, 1, 16, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(17, 1, 17, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(18, 1, 18, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(19, 1, 19, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(20, 1, 20, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(21, 1, 21, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(22, 1, 22, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(23, 1, 23, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(24, 1, 24, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(25, 1, 25, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(26, 1, 26, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(27, 1, 27, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(28, 1, 28, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(29, 1, 29, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(30, 1, 30, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(31, 1, 31, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(32, 1, 32, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(33, 1, 33, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(34, 1, 34, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(35, 1, 35, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(36, 1, 36, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(37, 1, 37, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(38, 1, 38, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(39, 1, 39, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(40, 1, 40, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(41, 1, 41, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(42, 1, 42, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(43, 1, 43, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(44, 1, 44, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(45, 1, 45, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(46, 1, 46, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(47, 1, 47, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(48, 1, 48, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(49, 1, 49, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(50, 1, 50, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(51, 1, 51, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(52, 1, 52, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(53, 1, 53, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(54, 1, 54, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(55, 1, 55, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(56, 1, 56, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(57, 1, 57, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(58, 1, 58, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(59, 1, 59, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(60, 1, 60, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(61, 1, 61, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(62, 1, 62, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(63, 1, 63, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(64, 1, 64, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(65, 1, 65, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(66, 1, 66, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(67, 1, 67, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(68, 1, 68, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(69, 1, 69, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(70, 1, 70, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(71, 1, 71, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(72, 1, 72, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(73, 1, 73, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(74, 1, 74, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(75, 1, 75, '2025-11-30 03:09:45', '2025-11-30 03:09:45'),
(76, 1, 76, '2025-11-30 03:09:45', '2025-11-30 03:09:45');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(191) DEFAULT NULL,
  `value` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'info', '{\"name\":\"GuidLab\",\"currency\":\"PHP\",\"address\":\"ABC\",\"phone\":\"+63 9298827491\",\"email\":\"info@demoguidlab.com\",\"website\":\"demoguidlab.com\",\"footer\":\"All rights are reserved\",\"facebook\":\"https:\\/\\/facebook.com\",\"twitter\":\"https:\\/\\/twitter.com\",\"instagram\":\"https:\\/\\/instagram.com\",\"youtube\":\"https:\\/\\/youtube.com\",\"reports_logo\":\"iVBORw0KGgoAAAANSUhEUgAAAGQAAABkCAYAAABw4pVUAAAAAXNSR0IB2cksfwAAAAlwSFlzAAALEwAACxMBAJqcGAAARMtJREFUeJztvQeUFNW2Ps5Mh+o4OQ85SkZAEQlGggGQIBlFQJCMBBMCShIEySBBch5gZpicc8459XSYnkGiAt7f+99331W\\/\\/z6nqnsGVIR7r3LvW6\\/WOqu7q6uqq\\/d3dt5nV7Nm\\/7f93\\/ao21oPrSzcR++T4yz0y3VRTczTqxeW6lWfV+vk22o06j0VWvnBKo3iULFO2FuqU2wr1wrr8vXC4hKdMK3ISfdirLO+zRZ3H+Xj\\/h\\/\\/kdtOJxdZirPOr0SvHFGrUe6s1yiSr6lk128oFD9VKmRIlckQrxWQrZTjOr2\\/qXBEjl6DS21b4GLrVgj08Ue8uwvq5TLckTvitrIZbikd8a1K8UOdIORXaoSDBXr1lEwnbZtvvL0Vj\\/v\\/\\/ltuH+v1DikeLq0rtOplZpU6wayS3yoRZD+VELGvyx3wneAAM73GjBqJ\\/DOnURUdjdz9+xDnpEe9wgFxzz2HuspS1FVVwFxYhqL9e1GgUBAYjvgLnXebgPyWAeesQ4RKQK4g\\/7lCkN+tUSvTy3XK1dnuLl03uatlj5sOj31LcdU1L3FWLTGqheLrguLHO0TcG0oHpDdvTgT\\/GgX7dyNVrcb3NNPNNC7NmA6T2YLNaz+D2WBAxLRJMMjlyPZwx9cvD4WlthYR+\\/YjvE8fGAiAOwTIDwTIHXpfRtdNW\\/MparNzkHbyGJKWr0Bqqxa4SmDdUMh\\/MmjktZUaxZpsF3W7TzTNHB43bf60bZ+fq0OKq3vHcp32K7Mgv5GrkP+cSAStVNKMVshJBMkQ0LkDLNXVqK+sQmDPHnx2m0n0HB72IqwmI0b37o3Cwnxkr1uNGvqunr476+OLepMB4YsW0LVkBKIIBAOZvdaRCDtP58UFXoTRaEBdSQXSXx1OQMuQ7aZHXLtWSJerUa1Wfl+rVh7Ic3HqfcjT0\\/Fx0+sP2y56uMlKdLoeVRphf5la\\/tdyQUCasxNSVn4Mc04mLvfqhQYi3C0iYEjL5jCXlSA+KRHRWzYin8C6QhxyqvfTMBtNOEHcU1NeieOvvQojAXiLiM8Boe+i330XDXTs9wQKB0PJACEuIG6JVKlQGBaOhBOnscvFCSVaNSpIF12e\\/S7qq6qRtHcnwl5\\/DWUaATcExx\\/rNMqACp322XjX\\/2W6JtVN72fW6L6+Jsj+UqnWIG70Gyg7eRobW7VE8tFDsJqtSNyxleS+I24SAcO9PFGdn4+Nn38Oc2kRAny8YSE9cqFTZ9TVGFFQWIDaGgNiSAQVEFddJ8Kfb9mSuMeERCJuAxdXDhJ3iOMmgXa5TSvUlpchZskyVMkVuEacFSvIURwRhrS4eCRfuABLYQ4SXV3pmjIajmhQKv5arVWfyfJw7fC46fhPb0mu7tpKnWqOVSW\\/eov+3G2auXluLsgPOIe6OgsC1m\\/AhilTUE2iyVxejiA\\/X1yjY6JJWZenpmPFksXIJ+LHrFiBUhItYf7NUVtajPWLluDYps2ojItBjEbDRVpoj+6oI3EWP2kyrhAAd5uAwd4zkAJJRDXQMWFDXsJVAshK+0L694eF9h2aNRMnSOHH+fsQ1ziimICO7t4V4UOHIN7bAwaV4o5ZI3xChoH746brP7Tlueq7GzTKxDyF\\/McwN1fEarWoJQJUEmEvjx1HM70G5QUFeGv4UCQnxqC0sAQxC95DMYmnRBJnJRExSEiIR1l5BSrTUhDi4YowDzdUZaUhZMd2fPnuDJhychBM+qeBuIHpGqvJguAhwwigZrgrv5dDiokTwpa9D3NJMc7pdMQdjtx0jl29ElaLFVmhQYgfPAAW4pwq+i7k+RdQW5CLOqMRJUFBSGrux4D\\/mcznijJnzdDHTd+H3tJ1TuparW7mt4L8epZaiZj3F+AKiYmKqCjEdu0GM4mCUBJJJVERSIqPR3hwIAIvXsD58+eQH3IZIfRdGoGWG3AWVSVFOL3tK5hIPIWMHolQtZZfJ\\/34MWx\\/eQhqUpMQ1qEdzX4ZIrp2gSktA9GDBpLV5NBEZJE+odcE4rz0C+eReeIoUmn2M04MbtUcZUkJiDt7BmmnTiBh3GhU04QIJ5GVffYsMqIisWreHNQUFiJm0CCum25wI0L+\\/6q0arLIdK6Pm94P3FL0zq5WtfzyLUH+I7vx6B7dUJuXi62fr0VSYADiJoxFraBAKREk5J13kJKSisjISKQmJWH92jUw1VYhYNI4JMqVSNu9F9mXA\\/GVSou8fbuRNncWcsi3iO3eDYkdOyKDFHKqpy8qSFEzACoFJZLc3FFGTuP3xCFNLazvaMR4e+JbMhQiFs5FFf1+NXHB5ekziKtqsY8Mini6Tg2JrGJBhsBZM1BHZvXB0aMRtmYlqkl8xrVpCyudk6zVILbLEyhRyH5uUAn5eU76to+b7r+65TnretWrFdl3yS\\/4gWYSU7ShLfxRnpyIoG+O4MMBA3DYyxsZ9MdraUaf02hhyM\\/F52vWoLK6ArHh4Qg8cxaVkWGIJsJkjH0DiTRjS4lAeQRQBV33Bomhq0Tcq0QY5q+QkUAeuAOuqBz5YO+vqUTD4Ds65rYECNNdzA+J79AWeS39+DVSVXIUXLwIQ0UVdr35BqJ9fchikyOI9EVNTi75KscR5O6GGC8PpD7dF6V0vVQCI\\/qTD1CTRpzZtTOK6Bq1KqWlyFn\\/yiZybh83BvatQis8861KaWJy+65CdMaYH1AiJyU5dw6ZsGVcaRfFxCB1\\/VrEtGiObPrzMV9uQnpiMvZu2woTff\\/VGyORPGUySlUKcvhkJN4cuUl7nQhv0MmR4qPAsY4C1vXVYPFADaa9pMOEYU4YPdwJb9AYN0yHqUN0WEDfrXpai\\/1PqBDrr0ClkwjYVYEmCgOKrllGvxE\\/cSLSjx2FpaoM6WtWIYs4MHrebNSUlmHTsFcQ9HQfZGrUsNAEKiNRdnnU6zCSDgqg\\/7CVQEr97GPkuHugQaW4XeWkHntO5\\/p4vf01WqVDkV41rk4lu3lFEg0sdnRbycIVjlyUMLM0sF0bnBozGgGbv0BFYTFyjn6DJPIDQnr3gTE9BUeHv4rYfk+hgJRsHQtzqB1g1DsirKUCnzytxrCRerSb5gr9HHco53vT8IFsARt+NLzhsNAbMhpy2ucoDdkCX36s9j1PNJ\\/ugedGO2PxAC3OtxVQ5qokIpKzSPeYQso+vFNHJHVsT++VSN2\\/D9EXA\\/DBpAkwktGRSUZHGd3XORK\\/5enpiA4OxoI+vZEeHkFefzZSW5K3T9\\/fEGR\\/K9epVgRotY8HlAMaF4cKvf41s6C4k0LyOfvlF5FPM4wF8u4qRE65K4FUQU7apYHP4otx47CZTNg6Ml3DO3RAsUaFnO5dkE9WVR0zTYlIyb4yfNJPi0FjXeA10wNyIr6ciOu40FcEYaFIbBEQ23txOBI4DCDxHPF7dp5yvi+BxvZ5w2W2N56c4Ia5g3UIaq2AWSvGua4xS4wIG7eAlHh1NarKaOIcO4IYMtNDSNRmk+K3kBWXRkZA+LnTxPEVuPTacK6P6mkCltNEMiplf69Ra2ZF+XnL\\/3RACrTqcXQDd1LJnA16axJqSwoRPnsW8khp3+Besoy8ZWbhONJNOyJz5UcklsjaKi1FIVlQyZ4e3Cv\\/juR7tV6Gkx2VeHmkExHMHYqFNPPZWCASkb0qiMj6Ja3h82FXdFnTH4M3v4axe6fjrUPv4d1ji\\/Heifcx\\/dB8TPx6Fl7Y+gZ6fD4IzT\\/sDuf320JJnGS7jny+xFkEkPY9L\\/Sa4IqtPYlrXGS4QiItV6HE5Wf7IWYc6RUyEiLJz0nYuhmG8lJ8NmMmUqKjYaquwuWZM5CnVHKr7EJLf5QeO4yIJ3vBKCj+VqFXfXjURf\\/ncUqFTtWvXincjCHzMHXrVmydOQtfrV6NanLigieMIfteiZuS\\/c8U6zUCJ8HTDdHvzUbCkiWIadsWJgKiXuOIgLZKDB3hAuc5HhIAjbNeToTz+6AHXt8zGauDNuJs8nkkFKeg3FIJQ70RxjoTTE2Hxcz31dYZUGOpQnpJBs6mX8Km8F2YeOAddFj5NIT5zQkUGzf5cqC0c73Qb5wrdnVTo4omB7Om6uSiJRY\\/YTSMxQU48eFyrCHxVV5UiORdOxHrrOMxs\\/Md2iA\\/8BLqzCZEfb6OrDUFjCrF3yq12kmHXFz++FhYgd6p53VBYWQ3nfrKUJgqK2GuMyPichB27dqFqvIiXCbFmErO1w0C4q5cBIWFLuoJBKYg60k0xfnL8dprTnCe7UXEYTPWC7L5\\/lDRaPFRD0zdPxvnswJRYa6A2Womz76OHDgLf2Vevm3U0+f6OiusfFj4sFjFYaXzrHXiOeweawnImMJYLDm1Ek+sfhbqxS0kzhHB18z1Ru8JLjjXToBVQ9YbcXZU61aIoIn0KXnthfGxKAkLQ1jzFigi3XOhY2dUJieguLgEeWmJmPPKEBSeOIG01i2J22R\\/IZE+9g8FI8nN1cWqVmWysDYTN5lKAcHz5sJYUY6Y6CgkkmddWlYKC8nX8HdnIp2UJDNBmZPGxRe9mshaWt9Hi45TXUkMESdw3eDHFXXX1f2xMngtUopSaKabYWHEt9RJhGZAWGnUE7Hr+BA\\/1\\/EhfrYNG0D1qLNa7d9Z2HuLlQOZX5GN7dH7MGjT6zQJpAnBgfGFz0x3vDdYg3w3BayCA3JILMW+NQ0G8psu9u+HVPp8rlc3lMVE4iI5tImJsfjiszVIiY1DwfnTSGzRgqcMrgmK66kap25\\/CBgperXapFGE1BMrWxSiH8DEErvZ4EkTUVmSj3WfforD279CJSltS1UFElgoXKPkYNyiP5bsI8fwEU5QcNEkynEFcUTP1QOxNWInakjU1FmsEvHNTQj8rx0W+3sLiTkDAtIu4sVNI4hjRF0jn+\\/N763HRFecaaeEmURrLv3PBF8vZNBr4HODUJWVicDjJ\\/DV5vVITUhEYV4OCs6dRCDpHatEH+YcXxHUNWl6V+9\\/OSAVWuUco0LxY3Tvnogd8Rqi1VrSA3JiazkyiH0j5syCoaAQmxfMw6cvPI+M02eQvnQJqsmjvimIuqL7JGeS4d52C8ltSQfMProQGZVZMFpNnECiuPljgLANBriZc1k9iTJR1JUYirH+0ia0+rg3AeJlt+ZaTnfDl70E1KsdebglzdMTlaHBCDtyAHMGDUB1SQmM1UakfrMPwb6+MJBILiKahHr7kVHghmp6X67T7FmjVP7rHMc0Z22fekFxK9FZi9LQUNRWVCLv1AmEvDEKiW7O5MXKkK5W4\\/LEcajOykXgxx\\/hsr8\\/yvRqmNRy7OouoO1brvRH2Qz0hJL+bO\\/Pn8fp9LP4nIgw\\/9QybA3ZSdxhuUcM\\/XGDfkPSL6IOEvWM0WJCXEEcXts+HrrFzSW\\/xg9es9yx7FkNdzAryDtPfn4gtrTvhJgzx1BXW4vso4cQ5uPDwikI9\\/VG3AfLUZ6YhKrIKEQQN9WQ5ZXnpJu82cn1nwcl0knQW9RCBgufZ+hUiFv\\/OarJBAwMCUVVaQlyzp1B8MjXEUmcEEfsHDR+PDKIM0qdNNw7\\/qK3mv6QB5fNzOTULmqFt7+Zj5yqLFRba9F\\/\\/SucWwZ\\/OYpEieVPAMOmeyx2XdOom0jH0GulsQKrgr+A17JOkm7xJ0vMB7Of08BADqtFLkPkM0\\/BUpCDxK1fIoy4homycz26oyjoEs92frNxI2LIeayOjgCBQaJLaEjUO7f8pwGp0irnfaeU\\/cjCDSzPEOXqhtiVHyMzJRmfr\\/wE4WGhXKnnnzyBiBEjkaoSUKERiDMcsamXCn4zPMl6Es1Lz6WdsCpwHcpN5ZwAtVYDntkwlJw3Hzz35Ugurv4cQGy6xMK5ssZSg9yqXMQXxONE2ll8GvAZcex27Is5SKZyX67z2KTRkd8y8wU9yp3lKFSrkDF8COLcXRFDkzFy7mzUpGciJyYKm8a8iVUjRyI3NRVVwYHId9KSgyxDjVq3b5eb8z\\/OJSmuOr8rguLaNaUY1GOvDaSgYzXEDZuIsIWFCAm+jBxiz9iTx1F29jgKVCpcJxG2u5uSszpz8JiY8lnaGXsiDsBkMtrleG2dEf04IN4EyChp1v4JQBDweWV52B\\/zDZae\\/QSv7ByPzmuegcti0YkUFrbkItRUV4OI3FB0Xz0AcmYN0sTRkM+ycKAOdRoy34kWzEOPfnsaLDVVCDt4AAu6dMehZe+TO1CNsrhoXCKusUhO8nVB\\/rc8nab\\/PwTGGZ1GVq3R7K0lpRTbrg0inh+MOFJaVURsZp+zkELsZ6tgNhpxbPUqHPXwQLafL+pIgZ9tq+A6g\\/0B9ke8l3fFvtj9ZMoa79ERteTEPbPhVR6HGmwD5A9W6HwykCWXV1GAyftmwYU8eaYr5AulsAzdSyviiuTSNJGDzGZczglFzzUDIVskfu\\/xrifW9SaRTFKgkIids3snTwHPHzIESWQGG0qLEP\\/ZaoS1boMqEm8VRK9c4iRmcZrUqpQYvV7zyIDk6PQ9rUr5X0JatUAV+Rd1ZgNKyTEKevF5JCsUKBNIjur0SNq6Ceb8IsS1bM7jQfG+Sm4uMgtFQdaKx7IO2BV5gJwyI+otVruj1hQQR5LTfyogzJqj+7mYE4wnPuvP\\/SAxKOnLY2HTDy3gHj+bPNwKM1sQkRPBxZeci18fHmc70lGAgSboZaKJubQcBuKKysRkXHpzHBfd5TSZw52cEDRuDCqCAhH7bH80yBV\\/L9U7j3gkMDa4OztUa4RDLPoaS75FFVlVH86YjshLgShIiEPk5o2IePNNhJBlccHdDcljRiFfo0KNToGhI52gmscUoRcp8NZYdWkDjGaTnRD3c0g\\/DghxyJaHEVnWJufXNyHwbx17PxAkrsjRLDOUYfXF9fBf0YXrBv3iNui78SV4vt8JqgUtEJIdSlxk+w3pnknXHEs4Cd\\/lXaTIsjc6TXNBipeAApqcsc8\\/h8SpUxHaphVSBQFRnh4IHvU6CoOCYCgpRN7Zs0jo04tXW9aphcxAZ83Dl7YmaV2euKqS\\/XeWTk164SzMNTUIpdevNqyHsbYGmYnxMFVXojgiApFj3kARzYYGtQNnY4UUaVUu8iNrah4qTFW\\/SehGQLzw3JaR3BRtJLrlF8Sss4dH6mAw1SA6Pw4Zpek0iy1NrCWLdHz9Pedb6qx8RBfGYvi2N0hX+EMxzx\\/+H\\/bCVvLYGUhn0s7j7YMLUEvSwHIfuEx8mUn\\/fRGyFU6LW\\/N7Zj7VhCFOZHmRGCfRVE3cEumkx8WhQ5BL1pa1phIFBEggARNNtGSphe\\/FlPLPRU761x8akEqt6iuWz2Ah8SgvH5x\\/ewrMBfmw1lpQnJ+PWS++iDWjRqE4NgYpc+fxG4n3V6LjVHfuazBTscfng5FdkfMAsXEvIIMfAEgjGHW8kCG\\/phBjd78Fr+Ud0PrjbqJIJP3UaDYz59Ishk8s9RwIE3n+BxIOofVHPURvnCZN\\/82v4XJeOCrMVdh8eQdyyEGtqa0mbrhy3+9L90TGAANr7K637LkXFs4\\/2FnFE19ZWhWKT5wiP60U1ekZODfxTUS5u6OKgGAG0fcsV0Q0\\/YHAu6IW4r9x9\\/r9MH28i9bvikpx\\/Tpd4Fu5mMRhNUzBpMTDZ89GeTzjjnKE7dmFvU\\/1RT5ZVUatDK+96iwG6hZ6kgfeEWdTL\\/GAntXO9vcDYr0PkBEP4BALl+XVRIwvI3aKomYh01FimF6xyBsvbXkDscUJ5IGbePiFncOUN+OexNIkjNo5CYIU3W3+YVdsDNmGaks1gjKC+eRhORPPpR2xIXTbb5jfVvt9p5ZloitZXsxcZzql3TQ3FLmScifCZ586joriEmwnIFhx+E0C6g6rT2Z1yiz9zAKtzGIVZH8lc\\/j3La4CJ9WCq0qHn1NUSlzu\\/ATO+XgjgXRJGXFBHktj+rdE0JIFaCgrQ8L0aWKJZhsF9HPE4JySxuxji2Eg4v2WLP9VK+s+HVJvqbsHkKLaYry1fxb05FgyIHQk6xcEfIQXNo\\/iTicTlW0\\/7o095DvUMjBIERvp9VTSWXRa+TQnOFPYfda+gJD8UFSTyMszFGHMnrftSS2WxBq\\/\\/x2aGMwa\\/GUszSoNFubfHbGXvPlW\\/N6Fed74vI8WBnKEA4e+DFNZOaKGvgQrKXUW02LiLI\\/en9drEfhEB0TotPw7g144+kAwFmg0Dka1qiCTDk7d9AXqjbWoJ12RHxqEyAULEPpUb\\/JBlMgkgJJIaZUR11Q4OWLYCCcpo+eL7msGIKsit0mo\\/LfHL83eOruVZZa8Z1OdAftjj6L9x3258leQRTRo60gE50RxoAzmWvKqN6HlB08SKN40IXwwdt\\/bOJ9xgfTBLAiL\\/Ll48fygCz4KWIsSUzEuZgbjmXVDsTtqP17fOcUeW2MiaAIHxPxAA4OBwpzJMTuniplKArIdmfmpPnISW1rkzpqBmA5tkEx0Cm\\/RAhfHjkLKvq9hLixFvcGEqrhYRHm4k4ug+P6kq9Nvm8AxTqoWZOr+z8nmfuT+l2P90iXY8t4c5JO5azQZYCguQv6xo4jo1p2vv7hFLHmqvQJuZJc7kI2unOeHzRE7JFn++9HaRkB+afYyK6faVIk5J5bBaUlrLho0JJ4WnvwExTXFyK3I4kr9cPRJVBsrEJUfhV6rnyPiizEo52VtOecwgj2xuj8Cci7BSMdtuPwF6Z6OdD1\\/7CFAXtvVFBBfTPh6BtcVv2\\/t1SO+NAFOC9tz7lQRlyzvr0WD4AADTehgElkJn36E8vRUNFTWwFRYgLPr1mLJ5Emooc9R5MlbSOqUOOtf+E1ASrXqxcwSSJoyAVajCQWZGTi5ejU+f+llLO7dG7sXLkROZhbySXEVkyy8Siz60ihnTgA2O7utGkgzx\\/AL8\\/b3AGHZu+e3jpKisCwCW4szKWfQ7bPBPE\\/CuKLvFy\\/jXGYgimtL8VngRjJRu+JgwmH0WzsE\\/b4YgnOpF8iiK8SaS1\\/Ae1lnsoD84b68PZacW0lcUYmyqnK88NUoyQr05YDsij6I13dNlSK7jYBYfue+xQlj5bpm3J53uCHDuNd\\/OkkNZwV3ntM++wyVVRU4veELfDLkJbxP9NszYwZiAy6S9WVA8MBnuadfq1UfX\\/ZrJUQb3T1ltWplzBU6KIO87gsjX0fmicOoq66CqaoG2ZHh2LpsKUIvXED2oSPIJ4883k8O19meXOSo6I9+GriOO3919oTSQwCy0QbISALDyg2BjYGb4La0kwg0maeTD81GVnUBjTy8umMC1HQ8I8Ch+GPovXY4ednMAe2EdaGbaUKUISwrBBvCtuECAVhjriFwAxCeF8MTYg6LpAwhAyTmAEb8JiAPF8YJSA+C+\\/vtRFOfuORAZw0qyC9J3folisgiXThiFMIPHkJlTi4aak0oT0rA5SmTkEPG0C0ymr4VBEOsk7P2F4CkuDh53xDkN1hWj1lYJgImk8TSGS8vBL89DaWXA2EqL4aJZHY4fTbQj370tIYUmi8nTsuPnkRqcRLnDEbY3\\/tD3MqyMkBe4YA8t3UkF1cmFnBc+zrUi9g1e2Jv\\/BHy8g3kb6Sh+fKu9koTpoT3Jx7BU+uGiLqFZikrjph5ZCESi5NxNvcSdsbsxsBNr6A1+RqX8kK4SBWLHMSU7e6YrzFi95RGQBYyQGbyLOPDgMFGDdFj0BevcjAZ2G+8qkcVWZ1hzw2CITcbV8iHq0hLQTIBdKL3kwhXKmHglfcOPL19S+X4tyJn7ZO\\/Zl0NJ3PsJ1aif1PGChMceUCR5c5ZGU+8Ro1L7dojauJEZLVpjWqdHINGSyES8sqn7psvxaoebFk1HQY6vhGQETz0XVfXgIrqUkTlRaOgKh95NVl4\\/\\/iHOE8zUTm\\/pRh3YhxCY3\\/CUfQlkeVgLw3yJqtpGt4\\/\\/SkXc3Jp1rPJEpgXBuVcf36MTMpYioBM\\/acAsRBH74g4wIFm5zef7okkbxWJLQViSKGH9OyGCDJ+Mukzq6jPFOQIYQksJUtkKXmq16BRrfoFIAa1sM1K+iO+fXsE9noS58k8O0eWwsX2bRDarjUutWyOQB8fpDm7cJMttJUSnrM8JUC8EZAV\\/FCy9x6R1ZRDyA+xsjw6yeWAtECykObj1d2T4UmiyI8spPPpFziRbTVZzLI5mHAcfdcP44Vycqkua8ze6Vh6ZhUP+duUdYuPeuFybjgB0pyLV7EciAFyoAkgvtzKGs+U+q9ECh40Ki0V5Hu15\\/fECiW29NTwlPUV4oJMQcCl1q1w8pl+uDj7XSQf2o\\/KjEwY8zMRt2ghKoiWZrUy8ReAGDWKpFzihpzTp9BgtPAy\\/HoDKeiaalgMlTCXlvHlA+nT34KJFPon\\/dS8MpDNQv8PuqHS\\/NshkgfrkEZA2L56cwO+DNshZRd9eH7bd0UvDggLdzQC4otDiRIgi2zFdCIgy86svgcQxiEheREihyz0seuQ3bH7CZBpdjHICDph\\/ww0VrU8zP+w0j1byDEdbY8ADBvhSp64DLkKFdLWr4WhtIQHZ821RiRFhOHizh04c\\/AALBVlCNWo0KCUN0xr1mRd4zR1M8d6tePVfOKQwiOHYSwrRQJ55GvXrMast6YiLjYKiaRD9o8ahfRO7cl+lmHISCfRrCRWfWPPZMlveHhArHZAht8LCDldDBAZs1ykikUGeED6JZoA\\/lL5qGjOHko40cgh80WCjtn7DpafWWMHRC4BcpkD0pwfwzKA3OyN2S9yiK0Kkr6bSH6IhfshD1tkYeE681PyceTzxftq\\/rYnWVsyBHt5oIEc0MPbt2L2M09j48cf4sTGjfig\\/7M4u38\\/rGQwhWr15Dwqfjzq7tK4tOGsj97zhiD7kemMdJWAoE4dEbVgPl\\/qVVtZiRqDEXFkXR3p3hPVMhmvNGw\\/1dXuma8lx8zyCLrD9kdqrbVk9g7nooIpdZZCZQ7l1pDdHGi5VJbj\\/0F3nMu6CIFbXV58yGkcTCIdsn64GH1lgCzywhvkFC47u6pRedP+FmQcBJJ3rpjHCOYpArXQE7s4h0y2V0gy8N888A5Nrkf5L2LAMygjkCzDdnwSad7zQDRZoGF6DY8BxgWHIJZX2lejMDEB579Yj9KoKETMmIZyhYJnE\\/OcnfrYAclyUvZkNbnfy9lC\\/GZ8qTBbDBnJ8sRP90PG7p2oyE5HXWoyeZ8yJPoo4PSeWGnovLg1zpJZ+egFCgQI+Rv9NgyzA8I5h3PIbk4cx4V+vMjAjwA5n3GJLLoW0gwXlfU3icfQd90rUpTAnyv3seQXfMBE1gLxfMZRzbkOiYDqveZNaoN9sSf6EJm9U6TaMHFM+no612XWh+R2S52YVsg35KHtJ09JdcVe+LqzklegBA99CSXnz6H43GnEEYcEPzcYkc46xLHQCdGbxbhukL6p0mgn2gEp1MvHsCrDCjogk5VQ0itLNjHzt4FOzCcQLnh6I7pvL34Rlphh+oMRwueDrkgqSpE4pP4RATFIgIh+iC3MfSbpEobvnIChO8bTmECKdhaic2Np3yQM3TUBw3bR\\/t1vEpFDMPfYBxi2exx9Nx7Dd40jX2gTeeDf8LTssJ0TMXzHREw8MIfuMQ2v0Hu+X7pGQHoIVl7cQMdN4L\\/H9n8W9AUvQ3pYQJhXb+XcbsDTG4ZK1fi+WPGMnhcJmoiuBTSx2WAAsYwqs2AtRN98om2OVuABxwq9dkOjh+4kzLKSKEqfNAl550\\/j\\/OTJCPZ2RzEBwcRYKdnLsWNGIbZXN9QRJ63to+YeLwOky+oB5CGX8Vn1sBzCdIfBUouKuko8vXGIBMgI1FhrYLQauSirqashs1gcLG5kIF+kuo6NGv4dO5Z9V22p4QV2NcRtNXQuf7UY+D52vEEaNeZqVFmqaF+V\\/RosAGpg166rpnOq6X0V7asiv6eW7sEo5lCstlzLb+lCqVSVjhuz+x27qT1xqB7XVDLcUooT+1siej0vPJcjRqfD6T69Ebt+Pcq3b0MZmb5WlfKAHZAyveqzSkb0FUvJGqhFnYn+VGIyLr7zFoK8vXBYJiA3KgJhc+agnOzohQM1dtPzuc0j+Ey3PqQSrKitILEyE91W9UfnNQOgX9KWO2xOS1uj+6oB6EYAd1v1LLrS6MJeV9Og4\\/ig911odKZz2av4WXzPJka31eJ5LITTdfVA+\\/6u\\/HoD+P5u9NpFuo5tPx+rxcG+775qECbsnoEyY7mY7n0AILyozypWsCw88YFdd70wygkmjQylajVCWrXilfEX+j6FU2PHoPByEOpIL1dlZyOLaM5WB1gF5UU7IJVa5Zesr0jYihXIjovDyif7IPXgXjLLSmEsKcLeT1YiNycLl9+dySvCp7yss1s7b+6ZAbPF9NAsXmGsxJT9c9Fn\\/cs0XuJAMHBdl7VDH\\/K6+6x7iY++NJ5a9zJ\\/FccL0nhR+mz77sUm+17i1xTHi9IQz7Fdl38nXeuptTTs1288h71\\/a\\/97KDeW28Xr7yl19roleJtdF\\/UZ74IiF\\/LYe\\/bE1doaMo1JLxGd6shErjWZsGXdOswbPBAn\\/FuhVsk4RIhu9EG08l1M22d88hGqTx1HolKFFEGBM+Rlpu7ZBVMl3ZilHhdHj0K1SoEJw50lj9eXO3Cmh4xd2QarEGQKvZyJLEnusnyIwWrgoolxnDhq7MNoH9X37qdzjFbpM70XR829g51jf287Rxq\\/+htsGB6hcE\\/koP1RB\\/hEZeKcFXqUOCuQ5kkW19QpCBk3FicHDUDAG6ORuo3EVGwMGqqrUX3hEjmPCrYsLtkOSJ3acd91OVusIke6UuAFcczTZHKPKaPA5v6IffNNxJO3blE74o1XXbgTxkzKd48u4Vm5+kcApKnZO3rn2+i4sj8m751D7G\\/6zRnJwvG20ZQIjzasv3ue\\/Xce+boWnE07K6awieM7T3ZDiZuCr5FkVivLvrLORqxFSCWNOKUS5\\/z9kPTiIC6yGgRlph0QIvIBMc3YjIaDtHrVgVsJN1j+l1iKdUK4omSrXgmQV1zF9CVxyHvHl8FCpuq9Gb7fHzxNSg5YNVOoZqa4TX9KCdAfM0RAAjLO8+g0q0XrPIU4xE3Gl\\/XdJrrdlgoNmfXK4le35Y5S6w6xV8u3giLLDkitRrHHtlBTTMI78PUfhZ50UT8fjiz7jkUnr2oc8CYTWQtFK+vtQ\\/NIh9RJWbZH5xKr5L9Y76vZ+s8Z4voTxlWH4o7aQz5dJ7mi3EXBl4j\\/wCe7A4qJlvneHjTJic6CA\\/\\/uL3JxPf01lTzNDkiFXrWFAcIW4rDFNey9lUb08CGIGT0SZr7YRgTrutoBk4foucjijtT+d3mtk+UfAuR\\/wxBNY1ZY8eXl7eK6F6JL7wmuqHaWiR0laFiUrAHbKISNeYP7JqwCReQeB76QyapWxDf6Ic6aTxlafI05rxuSoZBe03ZsQ\\/qe3ciT6onYMd+RYzN\\/kF4qFvPFS1tHwyRZWQ8yD\\/\\/3DlFcMT9k+ZlP7YHKF95wgUknEztKEN2KiIaZe\\/ci7\\/QJvvLstrT\\/tkKUPvWCMqgxF6JXzmRLg1kUl+WDWSz\\/ooseRYnxKE9OxlkXZ654jDSYifbh0xKHkNjqufZ5cs4MaLCYHwwIS3nW3b\\/07P7RuFjHVlP1e+ngeovtmk3WH9oX\\/Vjwq5Fba+Nx\\/0iBt\\/3a1sb7NpGEmPr1u5L16YdXX3FBnsYRJSSuillljosbytJSUJqZgpPu7rTfEeUyB1Szxa8876RodAyztMrRRW5uiBo3GoHTp+HS9LdwcukymIy1MBlqcWzp+wigfRfffhthb47CxwPFYBzL0rX4sBfSy7I5IA+0YMj+LqgsQHZZFjLLs5uMHGSW0SjPRRb\\/nMVHamUWTGYjX+lktfz2ddn3V8yi9cQALzNUIKuUHC52zYqc+35LHFl0\\/YKKQtTW1orH3T\\/oXvh9seMrpNHk\\/JxS8V6riT7i5DHzFWCDNr3GAWG6dfSrfrg8cTzOzluA0wvm4tDHH6GmpppX8hxevYr2z8OpBfNxcfJ4pLk6oVirWW8HJF2v6FlGHnjwM\\/1QmZXD8+Js5atoCdXxhZdshpelpyBgwLM42kINzTw3ziEuS9vhQnrQAxUym+1ltVUY9uVYuC1tD3c+2t0z3Phg+9vChZzEpz59EdXmSpp5VvsKp1\\/lkDrRRC2ozcfMIwvQ\\/qO+dH4HcjTv\\/40O0uhIv9MRQzaNQ3RJFFov78l\\/mx+zrOnx7Zuc00H6LF7TjR23pCMCMoMlE9mCElMZ2q96mosslltf2VONwM5dUBwWRk6hWBssJuDEklZWO1CZlIDz3XvwgrpSjXKCHZDLHjqPGwrHH41KOQLatkfqqaNSHEey2wmMjICzOEV2czWxV7mTHL7vePAFm8IiP2wP281Tmb8NiAXltRUY8IUYamfijlUrOkrZO0cp2ye2xPCGsKAltkXstosbywNSquw+MyozMZjlVeiacpZfn+crVoLw6\\/7KoIk0YN0IxBXFwvn99vZ2HI72jhA+9mNl86X8i\\/2evXixBPPBzmdcFIs6CJTI3Bh4rejIf1c91xuhLRW8lveCmzNi9u5E44otCz8+Zv8BnPD0FlsUkhoo0Ksaw++LVSrH64Ls2vc87K7A168OhdXU1Amrw9lpU1BJgDGLgAXNBo5x4TfMTLypB+Zw8\\/VBXFJmrCRAhklrRvzsoRcbKLZsGyPWk6teQLmx4uHkucmCKV\\/P5tFnhVSdKCarPLk\\/8Mvhw+vABqx\\/hQCJ5wtP2b2we3KU1ofwe5zv0zhhFoo5+Mbhzb3xgIwLov9FoGy8\\/BVf7MOOZUsVKlxk3NRlyxW+GT4UdRJ3MBqxJgcHR4xEudTL65Yg+\\/tRN5d7e29ZBXni90TwUjoobs1KAsSKwoxMFKSm8bBJ0vq1KJM5Sr6KIxYP0ElZNm90+rQ\\/jJaa31TqTKRUGw346PTneHPfDBrv2Me4fbPQ\\/OOuPA3L\\/oywoDlOJ5+W1pP\\/PiClpnK4LG4jlff40Yxvg1G7p2HC3lkYv2\\/mL4b4+zPw8anPkEE6hsWsbPcynn83CwM2vypGs6VJ8wxx9vivG+95\\/N6ZmLTnXcQWxIscTMQeJeXm2WR4ZpwTrqvEVVMspZG0cR3Xg9kx8ciKjkID65myczuyWQsSFlEXFPXN7t9qNcJWhlasWoWikCAUBF7E4XZtcbRNa+RdOo\\/S0BDE8R66ohd\\/vq2GV36LXXf8Ofs\\/KB\\/CuY159Gaz6LdII6c6D94km5XzRG4btnUczSDjQ4HBRkJxEjcuHKVC6mnErSaTGVb+O+Ko4xZg42d2Lw1kMFhItpstxib3I9YEH4n9Bqp5vtKiIz9si9rPv7Mdx5Nx\\/LoWfi2WCvBb0ZVzp3KePz7qpxGbJZDESdapURoRydtAHSeRf5ycw+wDB1AWG4cIrYZPbrNWkfALQEjLD7lFeiSheXMkf7YKwa6uvB8Jq36\\/rHdC1sefILV5C9ySuvxUush5Vx1bdHPZ6U94TEtM7jyMk1gPQ10tEfA9qU7KB97LnkBoTpTUSuPhOCSnKg\\/aeS3tmcQn176IwOxLCCuKRrg0ImhEstfCWKSUpfHch632+N6Ylfibh2KPS\\/lxUTTtJEB++x6spEvO87UmfLnbLG+EtVLwJQdsgmd6eSF5\\/lwEajS8ReAVtiZRUCFp4VwktmzJs4W1KtWnvwAkTe\\/iVa9SXDdpiUNY2zx5M64vmBxk76tUAmo1Sp5yvMPlniPmPqezK8EnVj2DvMpsLt7M1gf5DrZQg5V3UGAWi62KZM6R9\\/k6jwbJZ3kYQIyWWvT67Hm+YoubnIu8xWqY+V68DFXULSJhmbJn4u2lTaMQVxBF3Gr6RUsO9now9oQdEOXvAMKWvo3cPpGDwXTYwDGuMOtlvM05cwpNpJPZ+pnrEs14924a1WTVWgSBJbD+u0It9PoFIBu0ekezShl5l8VW5KxpjOi1\\/yAXPcpbPEAmhgF+kAKQoTQTdHO9OEG1C1tgR\\/ReUnI2LnnADLda+B8Ztn2stEzAC26L25ONn8HPr\\/uNNSW\\/ZcEdTzpF57eFrY0TNxjmN5cMBz9pWbaoo0Rd5cXXmLDy0jrzPwdIXFEM\\/D7ozH+Xgb\\/xSTXvVf+D1J72O6GZvdUg60P\\/Q5O4IOOgq0qZIUH\\/K6WkbKvUqObfJZbiBFc2Dlvv2++FxvfstU4nQ58JrpIC9MZzm0bwZBUj6G+Hr8XK+Mu5YdAsbGUvC33v2DK+4tX6iMUSzOw0mQ3YGr4LPks7cW5gZUE2E5aP+b52HSMWyvnx4r7Xt01EDfk6jw6IVPJEvz2f7lshhUs8Z7kjy1PBJQt\\/CICyERhb3IpPaLm4jz0kwKIWTsxX\\/kbbjSS9zv+m4Pg\\/dxRyfqE79427TcC4LYG2q4eaNwLj\\/sM8H5Kngb9bElRSU4J+64ZxMcXA6PHZYORV5Df5s49SylnPAa431SO7Jg8Hog9jQ8gWrL+8BevodZ39dTM+OrcGbT7sLoHjBdf3OyA4M6TJbz4kIFbRsio0FMOL9J5C0jWsB+RNQex8dPdX6GcbP9iac9KxhXrVS78KBtuWNWvmQHqkkHHJ\\/a26GfHvKhrRtTcodpej73gXqdWSJ8nnkeSVl4je\\/a8QkHmo28np46uPpJLODcFf8dVODy5Os\\/zqsEqAWNiqJym6YAuH15FYZD2zLPTaYBGdyAUnl0srrryhWdQSh+NPiKKPmdnWhwPEIsWu5p14X9RPdD3vme4Ia6nk3MH6zj8IkDucljK2rO12kKfLr4sru9jSKRfeUch+viMBwPIiFkUz8k9YT0FHfCfJwTtSf3XGKYxL1HPFhJV6UXOsC9rE+12JM6kO9uUJRJT00nR0\\/Pgpe7WgEynZHbG7cTDuIPbHs3EABxIO4kD8IXr\\/DdKKUpBamsY\\/i+Og\\/f3+OBrs2Lhv6Fi27xvpPNu1DtnHIbrulqgd6LzyGf67Dot8Se+0Iecu6FdFlsJuZfmKgNhKg6xiLdal9GB4rmjHDRoF6atZz+t4\\/8YaQck7nl6VegfbxFRTUc8j6qTsrWrFyQeCwbY0V6XfTUF+7baU\\/6gjhR7b\\/2lkbdqAjH79eAqSgfS9FDZmx9Xq5bx3obhwxxetP+6N+IIEKShobcIddVh5YT2JNn9JxvtI54icwmYls4TE4cPH5uAtRMhd4r750ph335gvir7799mOlUuD\\/46UWGPVj\\/3XD0UJ4+b7OPFgnAiI7f80coiVdFY9iquL8dKXo4h7RM\\/cmzzzZB8FrtFETXplOELnzES6TsfbqrO1mUY2sZWO9vbnzGC6Jcj\\/WuikGfy7gLCtWivbfkfyyLNoFJFjeGL5hzhJpm+YrzciO3dClk6LbxVivJ+xaUA7FXzoxmSsHxb98Vd2jOft+UTFK4a6E8mJa\\/VhL\\/4nHG0NLtkiGknxyqRaXnsHUhqbQrZhc9Ruroht3z3ykJQ74wqHhSLw7kuf4Ctw636xFpIAYX7IPJ97OUQCxEyicdnplVL9VXPer3HV0wI3aVnNWuLw4QjfsgVH581F9OpVSN2+EynvzuRpi0ax5Yh6rSLxuE75cI\\/BSHbTdLkhyP\\/7roytHnVA3te7EXf8JM4vXIjCsAiUpaYi4eMPkKwROLcw0\\/iqWoZ5g7Ww9dPVLmmBNcGb+GIb9idryF+YffR9CGxhjWRZ8c5tUgc38bPvPYNZL5uDt+HLyD3cY77\\/+0cZfEEoG0ToHqufxbGkk7xx5a\\/5SQfjjkF4TzxPaQdEjNieTz9PJnM3ycz1w+DRTih1Fbt53+RraeQ45+qMwgvncPirLaitMiDu\\/cUwKEXx9YPoQvxcpNWOeSgw2LbWWetgUgvf8EwWazTTtg1Sv1iP5B3bsfb117Fj9acw5OYieciLuMpuhFiTVecVuinQc6KrlMb04Ws7DsUe4YrcYDLgbGoAX\\/V08L5xIOHe14OJR\\/lSg4NJh5BRlIb0sky+z35OgjTYPvv7e89vvP5RPg4kHMMBej1NzmhOZa4UDrcZC5KylhzW7Ipcfp+HpJFZmsX1BltExArzuJlLnMeCiCEtxRaGXFfImdMn57o2xM8Xm6e\\/hZqUZIT5+5O\\/IZq+nDtUytxAJ53w0ICwrUCr631LqfgvdoGrMhJbRPQEpRKRb09H7smTCHp+IPJIgeXrNYj1cEOxrw9\\/SsH59kq0nC5VmJOcbreyD8LI52CgsJCIrcSm6Wia7Wvcb5WsJ1tBc5PjLU0yfRZLI3GbvP\\/Fb1jEJQa27qWi8\\/rLch\\/7+kJJlFnqGvh5LAox8ItX7f1\\/ncjUX\\/20ircvZGKI9ZpnXZJYb8Y89mgMX0+URkchZOIEVNJnm3P4nUL2Y6VW\\/fDcYduCXFzltRrlMf5j7GJSg\\/1id+b8uPFngbCmAamDn8XJ+e8hcfQI3hzzGv349h4qqSu1P29p1J1mVUhOqBiYe8jFMA0Wi5ic+kPb\\/v2az9PYZY63AKTfTy1Lx9CtY6DkDZ59+SqpOc\\/peDt0m14ws0cnebgj\\/9B+JG5YjyNTJiLo3RlI0ah4u9zvJYurQaXKinbS6x4ZELal6zStrikVN9kyBe4IypvxIroK9sAV1keLOONIlydwimZBZOtWvDCbHXdVJcPyZ7ViWGWhuGqpx5qBCM8Jl2bqgx3Hxzqsti4SojeeV5mDoV+NJd0nJraYTnnjVWdUO8mJK8SFm6zeKrVTeyQd2IeD275CQlwsyog7Ilq15MvabnOrlHPH33Ndtc\\/\\/Q2DYtmqNsIRY7afb0oXZEwvy35qKI5MnIff0aaRv2og4kpe1xBm3eFWKKCtr9QrMfl5PrC0mfBQ0On3SF0cST8Jsfvha4D9zWO3ZSdZBog7RpDMGf\\/Ea72zEOIOB8uJIZ2R6KogrmkkeuViRmNGiOWLI0Fk1awaKMjIQNHAAahQK6Vkmokgza1SHTnt5\\/HPdrlOcVU7kvWfZHpDCxFLS2NFoKClGLLEmW2FaTSzJOCaTbO5apfj0TR7pJP9kDjlMjMVtK5T8lnfB5rBtMJhreGT4cYPwy0FgWE04Q9aUTYHL+YQiMEa5IM5D4BWcd6T4FOMSqyDjj+8LIlegOj4OwdPf4Us5vpMrxJiVkj1yQ3ElV6\\/\\/55tgsq1YLzx9Q1B+zy7OiF2mFpDVqSPy9DoOAGv9l75hLQpPHEHkiNdQSjd2k7OoA3KcFHh7oDNcZnuJ3XvYqqslbTFuzzSynlivK1MTxf44xJgomixWsZN2cU0h+RkfwX95Vx6jYpNISxNqFImpEG8BeePHIYlEUQMXzzL+mvfiIMR26oAsEuUZPboiX6fh7sBt0issRMLig5VOmsm7nFX\\/ut69Bq18\\/neC7KcfpDww61LKCohjnHUI\\/vhDFObmIzQkBOWXg5Dp15wnYoqYyfzaK4idPh4fPOMC33c87Y+RYDOPrQXZHbmPL8ips8ef\\/mRRxvIh5LSa6k0IzAjCS1tGQL7IS4oM+8JpjhfmkH9VSTqjSqVA6ocfIGPnDsQ660lUiRIhdcY7KIkMw8VuXcSiBcmiEqPmLKKrPLjf0+df25g\\/zVmvs6qV8expnLZgIyucS\\/\\/gfXy6YB4Ki\\/NQUVSKbe3b83BBJcnP8\\/2eQlHoJQTRa65aifXdnNBqmoc9LMGGbnFrjNv5FhLL46Xqd9OfCwpNgqLaQh4o9PygvZRP8ectlzxnuWF1Xy2MOjlfDcB8iUh3V+QdO4yoFcuRrFKRSyDn4ITt3oWKqHBkqdVcMnwvld\\/eEBTGQr3a718Khm1L12u8G1SKEpv7b6XXsGFDUJGRhZQLF5ARFYb9U6fiLPkkJ9gTaaIjETLqNf6UnZCOHVCw8ytcaueByS\\/roJ\\/jaV9zzoKS+kVt8Obe6eQJX+RL0myVgWJGz3xPlaHVZpr+ogry3jC6pc7WlL8OtqpIi7TfbDYipigW844v5XkUHrea5yst\\/vckD9wFYS3JZFWJoXRbjoiJqHASWSUXLyJ00Xz+FFIWeM3YvAF5W7eggLjorlwUZzcF2Xe5rrrufwgYtq1Co3n2mkr+7V25+PAt9ryopHZtEOnpTk5hGyQdPozssHBkhAYhauECpLGnmqmUSPvyS8R9uhJFGoFmnAwHOrMnJLiJi0cX+UplQL5wf78DBm18FTsj96LKWk4mqElKCVuaOHL1nND3L4EQn5rQqIvsq2ktdTwoaCWTmxUknM8IwIhtE+G7oovUItZbalLgB68Znlj9lBqlbnI+w39gVpJSSj\\/wVbNib8WL3XuiIiYMmT178OLpQl9v5Dvp+YJONllvKR3\\/Wq0Tpv6hYNi2cq3qxZuC4gf2RDb+5AOl+Lwp1pg\\/0tUZSStXIGXFUiQSGMxzDZwygbz7Y4hw90QVKbpy8vBZQ+ZSVwXW9tai\\/VvuPHwvkxJHYjGaN9zeb4OXvnoDnwZ8jgtZl1BQk8tXQbEAn00JiwV6UsMxiyiCWESA5StYeWdRbSkicmOw8fJWvLF7KinrbrwgQWxYI3InS6z5vePOY3FJPgqynGRSpq+ZPQ\\/EiMyKFIrI96pUq3gfxTyagMVqJTdgmE79TinqjO8Ex5+q9Np3Y\\/z9\\/5yHG+9zc3ao0Glm3FTJ\\/z+xal5K9zJQWIBNo0EZgWGmfcEdSKfEx+L0C4NE89jfB8ZPVqCGZhOz5VnoIctThWX9Sb+87SHJcFt1o7c97crKS1kLP7bucOzeaZh3cik2B3+JveF7cTr9DM5mnsXXsQexOWQblp76CFP2zcRA4rT2K5+C54oneJ8UB3uTGR9u8bFAo\\/u7Hpj+gh6hrQR8qxZN+++FJkk4pfjK9AJrGV60bTPCBzyDWmZxsnX9Slv2VKxBuCnIfzJplVvCnN3\\/3AcaH3N1cqzQasZfF2T\\/dVchvye9y71SuSOfRVnsAcKpqfim\\/zNIIucx1N0FQa1bolpg7E8cRlx2TRAfaVfgIsPezkq8+poT76qjnuvbaADMb3wKmy2P4igFMWVSa1q+nEzyqB0X2vLn3vbHKDEQWC7GY5YXBox1wcYnyXz3lHE98b1S9LpFABybPJhSXL\\/BwucRA\\/rh8r59KAgMQIKHO0\\/W3VE0JuxIZ\\/xUq1V8GOuif\\/ievP\\/K7by7k2O1Rj3jliD74Y5kfdlTvrzE3gFx5MEmfrkZlalJOLd8KeL37ObrFSsEBdLpT14kkC45OyHM2Rkx5M8Uuuph1JLz6aPE5l5q3pi5xdvupGjdxSirlBRqfEpb4xCzfH485yGTwGFhffV8T3jN9ET\\/sc68xxdLtZr0Cr7W5Y6U02Hihi0xu0IT5KbQ7N4nTTPu8PHFvldexTt9+yIlNBQRXbvhW2Uzfv5fZCS2VfKfzFrVlzGujwkM27Zdr3Yo0emHXFUprtvMYVvaklXuXSWZmk3EDxw8CHnnzqGyoBg7XngRp\\/QaJKxdw5deZ5N3u236VAT374diDxfeL5g9dZP16mrQOMJAzmW8vwJfd1Fh6QAdJg51Jq\\/ZFX0muKP7RDd0meyKTlNc0WWSK56c6IrnyUIa+YoLJg3zxsIhbXCuBVlCrjJcU4uxtr9wTmiGu5J+YNWYTFGHt2yFWLIKaxXi0+UaAWmGZOLqtGPk+J49h\\/xTp5Ds3sghN5Wyv9aode9GO\\/0bPXe9WKd\\/rl6jNDDPVHy4pCSPlWLihjlQ0R4eCHx7CpLPHkPOxQCsnDQJc8eORVJEOLJjYhA4ZjRy1AJyWrdC6oRxSOjbByalnJuQtswk0zlXiINYMVqtkyOK3cjncSFl6+aISmeygJzlNPtlMGnliGnfEpWB5xDNGnZyr9lRUtKO0vI9lstxRCG7t5cGYcv8uSiOjES4Rs3buzZyuwNq6PyY7j0Q9frrSPD353mim7TvllLxXZVemHLJw+3xPuXz17YMrVPzKxpFNomvn22PYL0r\\/SFGTPZMJuY0XvTyRsTiRTBkZyEvJQWLJryJ2ZPGozAkFMmenijWqnHY3xeRc+cgX6vl4o8bD9KjXdkq1iv03sKe3szEhZLZ\\/o0i01acEe\\/mjuq0NFzw98N3MhHQ76Ryzls8z+1ADizphjkzcGb3buRmZfMmyLF9n+KR66aAsOAgS8Jd5a8s+i3HFbXclO2k7vm46f7ALVmrcanWaD67oVT8P5titFdbyEXzkImxMtY5ws8Xl8aNQXFMLG+OlkwibR+ZxoFkge1t2RzpO7YjR6+Wcgnitdj5FhbIfG4gwvsPQN6w53kN8ncKW0ZO7CLNzPB48n\\/Kw8MRPXwob6LDuoCGe3ghgSbABZ1GXCverRsKUxJgrKhA5rFjuPTaqzQJNLyGubFkxxYKEaO7t5Sy\\/zFqhMPZTlr\\/x03vh94KNE5DGwRlFRHzZ1tRXVPLhX1mypI9OTpcrca5F15GJDmOASuWw5Kfg7SoWOQfPMT7FH6vFJUvO4c9jz3Ozwen2rXDmVZtcHJgf0T264lyIi77nq0DzyFfqFivQw59Ttj2FSLmv4dwQcAZPy\\/EEsiFebkoSkxCFvlGZxYtQOpXW3CyRw+kKpQwCmLDmDvSJLDdN+dMzh3Kq+VazbQ9rh7\\/fiLq97Z4Z61HlUa77jrnFhkXK7ftoWtbnasDl9esYqOElH+cuxsu9X0akXNmI6F3H+5A2i0h8g+i9XpUxMVix6hRONarB3a9PgxFJ08gnQHH0wAy5B7ajaRRo3lwM2HZcmSnpCEnMAiVOZmoN5gRHBSIItJbp\\/v2QqKzHqWkC76Vi+a63XQXJD0j6Z1bCtnfjWrhcJZW3+aQl\\/u\\/z6O6H3VbomzmkKITupi06hCycv56pwmn2HwXtnjeVgfGRM+3SrFN7bdSE\\/u70vcsypzi6oKaoIsoycpCZXkZaspKkLd9KwoYsHRcJPkU2cHBiH1nBq+LSh5M\\/g9Zc0GTJ\\/Ds5jedOvJHioe3aMNXN30n6bfbUrLJtq7cFq8j3fGjVaVOz9SrBx\\/U6f4cz\\/vP2C4765VFWv1As0YVcUNw\\/JFX2UsEsHnGd5uIM04QedMSTBEwZt2wp9eceP55nFkwD0datUaalycP+rHQd9I701CUnoHkOXPY05txhZR5NXEAW\\/J9VS4+Q4uteWFFbbdtZbFK28Rw4NwoJp7kP9erlJlVamFErE776I8o+k\\/ZjjvrZLlO+n4WtRBwQ5DdvS0RQDSXmxaT3V\\/oLVpazOJiFlKZID7\\/qUEu+hGsT4uF9kW3a4\\/oieOQ6O7KHT2b\\/Ld51PcXkYsTQc6tJiZOSWH\\/V4NaEVno5PRakIvT43Xy\\/sxto6ebY46z9olqveqLaypZPc3Sn2\\/\\/Bhh24tkLvcVmLt9L720mLwuBMHO1jgc7xQWqNvFzz\\/IKZaMnflvKW1wT5DfNWsXX+U6qvid8XP7zFPa\\/cjvo4yYvcNF3M+rUW68IypLrguN\\/3ZZLHKFsur7C0S5e2JKxe+W9NPulIJ9N7PEFR5JRYDuWKWwC4W9XBHmNSS0cyNOrBxx11aseNx3+LbcAZ5WQ66TsWKkX5hm1yrAGQWGk2fs\\/bIXwXXmjbyCKnmbibG8KjKSc7WJKIbZHuq6S\\/XhVJbeaVfLYGo3mgzydumeUk6t2tiD851pMj2v72sdFm+Dq3KNEpxtV5Kz5qFqj2GXSKI5bVYrIb9Wq5CsaVcoVev1WpUyuU8vjjBr5aYNasa9Up1pTpFOPy9WqnjripHGd7dfs\\/4j\\/f9ujbf8\\/USPspNNgVT4AAAAASUVORK5CYII=\",\"socials\":{\"facebook\":\"https:\\/\\/facebook.com\",\"twitter\":\"https:\\/\\/twitter.com\",\"instagram\":\"https:\\/\\/instagram.com\",\"youtube\":\"https:\\/\\/youtube.com\"}}', NULL, '2025-11-30 07:34:59'),
(2, 'reports', '{\"show_header\":true,\"show_footer\":true,\"show_signature\":true,\"margin-top\":\"0\",\"margin-right\":\"20\",\"margin-bottom\":\"20\",\"margin-left\":\"20\",\"content-margin-top\":\"230\",\"content-margin-bottom\":\"220\",\"footer\":\"footer here\",\"branch_name\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"branch_info\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"patient_title\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"patient_data\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"test_title\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"test_name\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"test_head\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"result\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"unit\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"reference_range\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"status\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"comment\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"signature\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"antibiotic_name\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"sensitivity\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"commercial_name\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\"},\"report_footer\":{\"color\":\"#000000\",\"font-size\":\"12\",\"font-family\":\"sans-serif\",\"text-align\":\"center\"}}', NULL, NULL),
(3, 'emails', '{\"host\":\"\",\"port\":\"\",\"username\":\"\",\"password\":\"\",\"encryption\":\"\",\"from_address\":\"\",\"from_name\":\"\",\"header_color\":\"#c43e00\",\"footer_color\":\"#363636\",\"patient_code\":{\"active\":false,\"subject\":\"Patient Code\",\"body\":\"<p>Welcome , {patient_name}<\\/p><p>Your patient code is : {patient_code}&nbsp;<\\/p>\"},\"reset_password\":{\"active\":false,\"subject\":\"Reset Password\",\"body\":\"\"},\"tests_notification\":{\"active\":false,\"subject\":\"tests reports completed\",\"body\":\"welcome , {patient_name} <br>  your tests are ready now .. you can check tests by using your patient code : {patient_code}\"}}', NULL, NULL),
(4, 'sms', '{\"sid\":\"\",\"token\":\"\",\"from\":\"\",\"patient_code\":{\"active\":false,\"message\":\"welcome {patient_name} , your patient code is {patient_code}\"},\"tests_notification\":{\"active\":false,\"message\":\"welcome {patient_name} , your tests are ready now .. you can check tests by using your patient code : {patient_code}\"}}', NULL, NULL),
(5, 'whatsapp', '{\"receipt\":{\"active\":false,\"message\":\"welcome {patient_name} , receipt link is {receipt_link}\" },\"report\":{\"active\":false,\"message\":\"welcome {patient_name} , tests report link is {report_link}\"}}', NULL, NULL),
(6, 'api_keys', '{\"google_map\":\"\"}', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tests`
--

CREATE TABLE `tests` (
  `id` int(10) UNSIGNED NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `shortcut` varchar(191) DEFAULT NULL,
  `sample_type` varchar(191) DEFAULT NULL,
  `unit` varchar(191) DEFAULT NULL,
  `reference_range` text DEFAULT NULL,
  `type` text NOT NULL,
  `separated` tinyint(1) NOT NULL DEFAULT 0,
  `price` double NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `title` tinyint(1) DEFAULT 0,
  `precautions` text DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tests`
--

INSERT INTO `tests` (`id`, `parent_id`, `name`, `shortcut`, `sample_type`, `unit`, `reference_range`, `type`, `separated`, `price`, `status`, `title`, `precautions`, `deleted_at`) VALUES
(1, 0, 'Complete Blood Count', 'CBC', 'blood', NULL, NULL, '', 0, 30, 0, 0, NULL, NULL),
(2, 1, 'hgb-hemoglobin', NULL, 'blood', 'g/dl', '', 'text', 1, 0, 0, 0, NULL, NULL),
(3, 1, 'hct-hematocrit', NULL, 'blood', '%', '', 'text', 0, 0, 0, 0, NULL, NULL),
(4, 1, 'RBC-Erythrocytes', NULL, 'blood', 'million/µl', '', 'text', 0, 0, 0, 0, NULL, NULL),
(5, 1, 'MCV', NULL, 'blood', 'fl', '', 'text', 0, 0, 0, 0, NULL, NULL),
(6, 1, 'MCH', NULL, 'blood', 'pg', '', 'text', 0, 0, 0, 0, NULL, NULL),
(7, 1, 'MCHC', NULL, 'blood', 'g/dl', '', 'text', 0, 0, 0, 0, NULL, NULL),
(8, 1, 'RDW-CV', NULL, 'blood', '%', '', 'text', 0, 0, 0, 0, NULL, NULL),
(9, 1, 'pit-platelet', NULL, 'blood', '10^3/µ', '', 'text', 0, 0, 0, 0, NULL, NULL),
(10, 1, 'MPV', NULL, 'blood', 'fl', '', 'text', 0, 0, 0, 0, NULL, NULL),
(11, 1, 'PCT-PLATELETCRIT', NULL, 'blood', '%', '', 'text', 0, 0, 0, 0, NULL, NULL),
(12, 1, 'PDW', NULL, 'blood', '%', '', 'text', 0, 0, 0, 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `test_options`
--

CREATE TABLE `test_options` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `test_id` int(11) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `password` varchar(191) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `token` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `signature` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `token`, `created_at`, `updated_at`, `signature`) VALUES
(1, 'Super Admin', 'markdhel.villarama29@gmail.com', NULL, '$2y$10$DqHylz8d5OofIVCxENSTKOSKDJnWKjH9XjJ2F/CUr0g9.SDzuzgV.', NULL, 'KiEcRdSlwZ4wG6bEljNGN8vCOgSzWqhp', '2025-11-30 03:09:45', '2025-11-30 03:13:57', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`id`, `user_id`, `role_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2025-11-30 03:09:45', '2025-11-30 03:09:45');

-- --------------------------------------------------------

--
-- Table structure for table `visits`
--

CREATE TABLE `visits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `lat` double(8,2) DEFAULT NULL,
  `lng` double(8,2) DEFAULT NULL,
  `zoom_level` int(11) DEFAULT NULL,
  `visit_date` varchar(191) DEFAULT NULL,
  `attach` varchar(191) DEFAULT NULL,
  `read` tinyint(1) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject` (`subject_type`,`subject_id`),
  ADD KEY `causer` (`causer_type`,`causer_id`),
  ADD KEY `activity_log_log_name_index` (`log_name`);

--
-- Indexes for table `antibiotics`
--
ALTER TABLE `antibiotics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chats`
--
ALTER TABLE `chats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contracts`
--
ALTER TABLE `contracts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cultures`
--
ALTER TABLE `cultures`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `culture_options`
--
ALTER TABLE `culture_options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `expense_categories`
--
ALTER TABLE `expense_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `group_cultures`
--
ALTER TABLE `group_cultures`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `group_culture_options`
--
ALTER TABLE `group_culture_options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `group_culture_results`
--
ALTER TABLE `group_culture_results`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `group_tests`
--
ALTER TABLE `group_tests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `group_test_results`
--
ALTER TABLE `group_test_results`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_access_tokens`
--
ALTER TABLE `oauth_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_access_tokens_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_auth_codes`
--
ALTER TABLE `oauth_auth_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_auth_codes_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_clients_user_id_index` (`user_id`);

--
-- Indexes for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `oauth_refresh_tokens`
--
ALTER TABLE `oauth_refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tests`
--
ALTER TABLE `tests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `test_options`
--
ALTER TABLE `test_options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `visits`
--
ALTER TABLE `visits`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `antibiotics`
--
ALTER TABLE `antibiotics`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `chats`
--
ALTER TABLE `chats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contracts`
--
ALTER TABLE `contracts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cultures`
--
ALTER TABLE `cultures`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `culture_options`
--
ALTER TABLE `culture_options`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=165;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expense_categories`
--
ALTER TABLE `expense_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `groups`
--
ALTER TABLE `groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `group_cultures`
--
ALTER TABLE `group_cultures`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `group_culture_options`
--
ALTER TABLE `group_culture_options`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `group_culture_results`
--
ALTER TABLE `group_culture_results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `group_tests`
--
ALTER TABLE `group_tests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `group_test_results`
--
ALTER TABLE `group_test_results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `modules`
--
ALTER TABLE `modules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `oauth_clients`
--
ALTER TABLE `oauth_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `oauth_personal_access_clients`
--
ALTER TABLE `oauth_personal_access_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tests`
--
ALTER TABLE `tests`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `test_options`
--
ALTER TABLE `test_options`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_roles`
--
ALTER TABLE `user_roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `visits`
--
ALTER TABLE `visits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
