-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 23, 2026 at 05:54 AM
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
-- Database: `fogmap`
--

-- --------------------------------------------------------

--
-- Table structure for table `analysis_runs`
--

CREATE TABLE `analysis_runs` (
  `id` int(11) NOT NULL,
  `algorithm` varchar(40) NOT NULL,
  `k_clusters` int(11) NOT NULL,
  `iterations` int(11) NOT NULL,
  `filters_json` text DEFAULT NULL,
  `result_json` longtext DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `analysis_runs`
--

INSERT INTO `analysis_runs` (`id`, `algorithm`, `k_clusters`, `iterations`, `filters_json`, `result_json`, `created_by`, `created_at`) VALUES
(1, 'K-Means', 3, 4, '[]', '{\"k\":3,\"iterations\":4,\"algorithm\":\"K-Means Clustering\",\"description\":\"K-Means groups geo-tagged disease cases by location so areas with consistently high case counts can be classified as disease hotspots.\",\"clusters\":[{\"id\":2,\"centroid\":{\"lat\":9.412671666666665,\"lng\":125.92462000000002},\"case_count\":60,\"barangays\":{\"Adlay\":25,\"Tag-anito\":23,\"Bon-ot\":8,\"Babuyan\":4},\"diseases\":{\"Dengue\":38,\"Malaria\":15,\"Leptospirosis\":7},\"members\":[{\"id\":1,\"lat\":9.4057,\"lng\":125.9192,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":2,\"lat\":9.4106,\"lng\":125.9221,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":3,\"lat\":9.4079,\"lng\":125.9198,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":4,\"lat\":9.404,\"lng\":125.921,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":5,\"lat\":9.404,\"lng\":125.919,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":6,\"lat\":9.4048,\"lng\":125.9176,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":7,\"lat\":9.4083,\"lng\":125.9228,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":8,\"lat\":9.4086,\"lng\":125.9229,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":9,\"lat\":9.4062,\"lng\":125.9172,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":10,\"lat\":9.4108,\"lng\":125.92,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":11,\"lat\":9.404,\"lng\":125.9174,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":12,\"lat\":9.4098,\"lng\":125.9226,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":13,\"lat\":9.4057,\"lng\":125.922,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":14,\"lat\":9.4111,\"lng\":125.9169,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":15,\"lat\":9.4116,\"lng\":125.9173,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":16,\"lat\":9.4065,\"lng\":125.9148,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":17,\"lat\":9.4059,\"lng\":125.9195,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":18,\"lat\":9.4098,\"lng\":125.9199,\"barangay\":\"Adlay\",\"disease\":\"Dengue\"},{\"id\":19,\"lat\":9.4098,\"lng\":125.9163,\"barangay\":\"Adlay\",\"disease\":\"Malaria\"},{\"id\":20,\"lat\":9.4115,\"lng\":125.918,\"barangay\":\"Adlay\",\"disease\":\"Malaria\"},{\"id\":21,\"lat\":9.4084,\"lng\":125.9213,\"barangay\":\"Adlay\",\"disease\":\"Malaria\"},{\"id\":22,\"lat\":9.412,\"lng\":125.9156,\"barangay\":\"Adlay\",\"disease\":\"Malaria\"},{\"id\":23,\"lat\":9.4086,\"lng\":125.9168,\"barangay\":\"Adlay\",\"disease\":\"Leptospirosis\"},{\"id\":24,\"lat\":9.4099,\"lng\":125.9223,\"barangay\":\"Adlay\",\"disease\":\"Leptospirosis\"},{\"id\":25,\"lat\":9.4098,\"lng\":125.9224,\"barangay\":\"Adlay\",\"disease\":\"Leptospirosis\"},{\"id\":109,\"lat\":9.3964,\"lng\":125.9364,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\"},{\"id\":111,\"lat\":9.3955,\"lng\":125.9339,\"barangay\":\"Babuyan\",\"disease\":\"Malaria\"},{\"id\":113,\"lat\":9.3935,\"lng\":125.9359,\"barangay\":\"Babuyan\",\"disease\":\"Malaria\"},{\"id\":114,\"lat\":9.3945,\"lng\":125.9364,\"barangay\":\"Babuyan\",\"disease\":\"Leptospirosis\"},{\"id\":115,\"lat\":9.3838,\"lng\":125.9071,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\"},{\"id\":116,\"lat\":9.3828,\"lng\":125.9023,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\"},{\"id\":117,\"lat\":9.3853,\"lng\":125.903,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\"},{\"id\":118,\"lat\":9.3823,\"lng\":125.9053,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\"},{\"id\":119,\"lat\":9.3876,\"lng\":125.9029,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\"},{\"id\":120,\"lat\":9.3827,\"lng\":125.9095,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\"},{\"id\":121,\"lat\":9.3877,\"lng\":125.9029,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\"},{\"id\":122,\"lat\":9.3839,\"lng\":125.9095,\"barangay\":\"Bon-ot\",\"disease\":\"Leptospirosis\"},{\"id\":26,\"lat\":9.4279,\"lng\":125.9333,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":27,\"lat\":9.4318,\"lng\":125.9348,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":28,\"lat\":9.4339,\"lng\":125.9345,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":29,\"lat\":9.431,\"lng\":125.9395,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":30,\"lat\":9.4327,\"lng\":125.933,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":31,\"lat\":9.4345,\"lng\":125.9377,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":32,\"lat\":9.429,\"lng\":125.9354,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":33,\"lat\":9.4315,\"lng\":125.9339,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":34,\"lat\":9.4338,\"lng\":125.9363,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":35,\"lat\":9.4293,\"lng\":125.9387,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":36,\"lat\":9.4257,\"lng\":125.936,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":37,\"lat\":9.4286,\"lng\":125.9336,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":38,\"lat\":9.4293,\"lng\":125.9334,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":39,\"lat\":9.429,\"lng\":125.9331,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":40,\"lat\":9.4311,\"lng\":125.9344,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":41,\"lat\":9.4324,\"lng\":125.9331,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\"},{\"id\":42,\"lat\":9.431,\"lng\":125.9324,\"barangay\":\"Tag-anito\",\"disease\":\"Malaria\"},{\"id\":43,\"lat\":9.4267,\"lng\":125.938,\"barangay\":\"Tag-anito\",\"disease\":\"Malaria\"},{\"id\":44,\"lat\":9.4271,\"lng\":125.9376,\"barangay\":\"Tag-anito\",\"disease\":\"Malaria\"},{\"id\":45,\"lat\":9.4299,\"lng\":125.9326,\"barangay\":\"Tag-anito\",\"disease\":\"Malaria\"},{\"id\":46,\"lat\":9.4311,\"lng\":125.9338,\"barangay\":\"Tag-anito\",\"disease\":\"Malaria\"},{\"id\":47,\"lat\":9.4296,\"lng\":125.9366,\"barangay\":\"Tag-anito\",\"disease\":\"Leptospirosis\"},{\"id\":48,\"lat\":9.4321,\"lng\":125.9357,\"barangay\":\"Tag-anito\",\"disease\":\"Leptospirosis\"}],\"risk\":\"High\",\"label\":\"Cluster 1\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Adlay\",\"primary_disease\":\"Dengue\"},{\"id\":3,\"centroid\":{\"lat\":9.354616071428572,\"lng\":125.96039464285708},\"case_count\":56,\"barangays\":{\"Dahican\":11,\"Embarcadero\":9,\"Bacolod\":8,\"Caglayag\":6,\"Doyos\":6,\"Gamot\":6,\"Bayogo\":5,\"Saca\":5},\"diseases\":{\"Dengue\":26,\"Leptospirosis\":20,\"Malaria\":10},\"members\":[{\"id\":99,\"lat\":9.3643,\"lng\":125.9599,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\"},{\"id\":100,\"lat\":9.3569,\"lng\":125.9576,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\"},{\"id\":101,\"lat\":9.3619,\"lng\":125.9605,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\"},{\"id\":102,\"lat\":9.3596,\"lng\":125.9626,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\"},{\"id\":103,\"lat\":9.3619,\"lng\":125.9646,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\"},{\"id\":104,\"lat\":9.3628,\"lng\":125.9621,\"barangay\":\"Bacolod\",\"disease\":\"Malaria\"},{\"id\":105,\"lat\":9.3588,\"lng\":125.9607,\"barangay\":\"Bacolod\",\"disease\":\"Leptospirosis\"},{\"id\":106,\"lat\":9.3641,\"lng\":125.9629,\"barangay\":\"Bacolod\",\"disease\":\"Leptospirosis\"},{\"id\":140,\"lat\":9.3426,\"lng\":125.9359,\"barangay\":\"Bayogo\",\"disease\":\"Dengue\"},{\"id\":141,\"lat\":9.3429,\"lng\":125.9326,\"barangay\":\"Bayogo\",\"disease\":\"Dengue\"},{\"id\":142,\"lat\":9.348,\"lng\":125.9297,\"barangay\":\"Bayogo\",\"disease\":\"Malaria\"},{\"id\":143,\"lat\":9.3442,\"lng\":125.9326,\"barangay\":\"Bayogo\",\"disease\":\"Malaria\"},{\"id\":144,\"lat\":9.3494,\"lng\":125.9306,\"barangay\":\"Bayogo\",\"disease\":\"Leptospirosis\"},{\"id\":145,\"lat\":9.325,\"lng\":125.96,\"barangay\":\"Caglayag\",\"disease\":\"Dengue\"},{\"id\":146,\"lat\":9.3278,\"lng\":125.9536,\"barangay\":\"Caglayag\",\"disease\":\"Dengue\"},{\"id\":147,\"lat\":9.3242,\"lng\":125.9575,\"barangay\":\"Caglayag\",\"disease\":\"Malaria\"},{\"id\":148,\"lat\":9.331,\"lng\":125.9561,\"barangay\":\"Caglayag\",\"disease\":\"Leptospirosis\"},{\"id\":149,\"lat\":9.3282,\"lng\":125.9606,\"barangay\":\"Caglayag\",\"disease\":\"Leptospirosis\"},{\"id\":150,\"lat\":9.3268,\"lng\":125.9595,\"barangay\":\"Caglayag\",\"disease\":\"Leptospirosis\"},{\"id\":88,\"lat\":9.3524,\"lng\":125.9867,\"barangay\":\"Dahican\",\"disease\":\"Dengue\"},{\"id\":89,\"lat\":9.3539,\"lng\":125.9858,\"barangay\":\"Dahican\",\"disease\":\"Dengue\"},{\"id\":90,\"lat\":9.3486,\"lng\":125.9887,\"barangay\":\"Dahican\",\"disease\":\"Dengue\"},{\"id\":91,\"lat\":9.3494,\"lng\":125.9905,\"barangay\":\"Dahican\",\"disease\":\"Dengue\"},{\"id\":92,\"lat\":9.3545,\"lng\":125.9875,\"barangay\":\"Dahican\",\"disease\":\"Malaria\"},{\"id\":93,\"lat\":9.3499,\"lng\":125.9839,\"barangay\":\"Dahican\",\"disease\":\"Malaria\"},{\"id\":94,\"lat\":9.3479,\"lng\":125.9913,\"barangay\":\"Dahican\",\"disease\":\"Leptospirosis\"},{\"id\":95,\"lat\":9.3526,\"lng\":125.9864,\"barangay\":\"Dahican\",\"disease\":\"Leptospirosis\"},{\"id\":96,\"lat\":9.3525,\"lng\":125.9889,\"barangay\":\"Dahican\",\"disease\":\"Leptospirosis\"},{\"id\":97,\"lat\":9.3489,\"lng\":125.9896,\"barangay\":\"Dahican\",\"disease\":\"Leptospirosis\"},{\"id\":98,\"lat\":9.3524,\"lng\":125.9882,\"barangay\":\"Dahican\",\"disease\":\"Leptospirosis\"},{\"id\":123,\"lat\":9.377,\"lng\":125.9757,\"barangay\":\"Doyos\",\"disease\":\"Dengue\"},{\"id\":124,\"lat\":9.3749,\"lng\":125.9721,\"barangay\":\"Doyos\",\"disease\":\"Dengue\"},{\"id\":125,\"lat\":9.3772,\"lng\":125.9685,\"barangay\":\"Doyos\",\"disease\":\"Dengue\"},{\"id\":126,\"lat\":9.3759,\"lng\":125.9734,\"barangay\":\"Doyos\",\"disease\":\"Malaria\"},{\"id\":127,\"lat\":9.3793,\"lng\":125.9739,\"barangay\":\"Doyos\",\"disease\":\"Leptospirosis\"},{\"id\":128,\"lat\":9.3776,\"lng\":125.9755,\"barangay\":\"Doyos\",\"disease\":\"Leptospirosis\"},{\"id\":68,\"lat\":9.3666,\"lng\":125.9537,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\"},{\"id\":69,\"lat\":9.367,\"lng\":125.9495,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\"},{\"id\":70,\"lat\":9.3723,\"lng\":125.95,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\"},{\"id\":71,\"lat\":9.3726,\"lng\":125.9498,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\"},{\"id\":72,\"lat\":9.3748,\"lng\":125.9504,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\"},{\"id\":73,\"lat\":9.3715,\"lng\":125.9487,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\"},{\"id\":74,\"lat\":9.3699,\"lng\":125.9528,\"barangay\":\"Embarcadero\",\"disease\":\"Malaria\"},{\"id\":75,\"lat\":9.3728,\"lng\":125.95,\"barangay\":\"Embarcadero\",\"disease\":\"Leptospirosis\"},{\"id\":76,\"lat\":9.3699,\"lng\":125.9508,\"barangay\":\"Embarcadero\",\"disease\":\"Leptospirosis\"},{\"id\":129,\"lat\":9.3401,\"lng\":125.9721,\"barangay\":\"Gamot\",\"disease\":\"Dengue\"},{\"id\":130,\"lat\":9.3396,\"lng\":125.9689,\"barangay\":\"Gamot\",\"disease\":\"Dengue\"},{\"id\":131,\"lat\":9.3403,\"lng\":125.9679,\"barangay\":\"Gamot\",\"disease\":\"Malaria\"},{\"id\":132,\"lat\":9.3351,\"lng\":125.9739,\"barangay\":\"Gamot\",\"disease\":\"Leptospirosis\"},{\"id\":133,\"lat\":9.3371,\"lng\":125.9736,\"barangay\":\"Gamot\",\"disease\":\"Leptospirosis\"},{\"id\":134,\"lat\":9.337,\"lng\":125.9688,\"barangay\":\"Gamot\",\"disease\":\"Leptospirosis\"},{\"id\":135,\"lat\":9.3539,\"lng\":125.922,\"barangay\":\"Saca\",\"disease\":\"Dengue\"},{\"id\":136,\"lat\":9.361,\"lng\":125.9163,\"barangay\":\"Saca\",\"disease\":\"Dengue\"},{\"id\":137,\"lat\":9.3553,\"lng\":125.9212,\"barangay\":\"Saca\",\"disease\":\"Malaria\"},{\"id\":138,\"lat\":9.3609,\"lng\":125.919,\"barangay\":\"Saca\",\"disease\":\"Leptospirosis\"},{\"id\":139,\"lat\":9.3555,\"lng\":125.9165,\"barangay\":\"Saca\",\"disease\":\"Leptospirosis\"}],\"risk\":\"High\",\"label\":\"Cluster 2\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Dahican\",\"primary_disease\":\"Dengue\"},{\"id\":1,\"centroid\":{\"lat\":9.404217647058823,\"lng\":125.95578529411766},\"case_count\":34,\"barangays\":{\"Panikian\":19,\"Sabang\":11,\"Babuyan\":4},\"diseases\":{\"Dengue\":22,\"Malaria\":6,\"Leptospirosis\":6},\"members\":[{\"id\":107,\"lat\":9.3926,\"lng\":125.9423,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\"},{\"id\":108,\"lat\":9.395,\"lng\":125.9391,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\"},{\"id\":110,\"lat\":9.3955,\"lng\":125.9404,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\"},{\"id\":112,\"lat\":9.3959,\"lng\":125.9395,\"barangay\":\"Babuyan\",\"disease\":\"Malaria\"},{\"id\":49,\"lat\":9.4156,\"lng\":125.9517,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":50,\"lat\":9.4075,\"lng\":125.951,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":51,\"lat\":9.4158,\"lng\":125.9554,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":52,\"lat\":9.4141,\"lng\":125.9517,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":53,\"lat\":9.41,\"lng\":125.952,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":54,\"lat\":9.416,\"lng\":125.9545,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":55,\"lat\":9.4136,\"lng\":125.9553,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":56,\"lat\":9.4125,\"lng\":125.9505,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":57,\"lat\":9.413,\"lng\":125.949,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":58,\"lat\":9.4111,\"lng\":125.9509,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":59,\"lat\":9.4075,\"lng\":125.9563,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":60,\"lat\":9.4085,\"lng\":125.9544,\"barangay\":\"Panikian\",\"disease\":\"Dengue\"},{\"id\":61,\"lat\":9.4077,\"lng\":125.9502,\"barangay\":\"Panikian\",\"disease\":\"Malaria\"},{\"id\":62,\"lat\":9.4152,\"lng\":125.9542,\"barangay\":\"Panikian\",\"disease\":\"Malaria\"},{\"id\":63,\"lat\":9.4126,\"lng\":125.9501,\"barangay\":\"Panikian\",\"disease\":\"Malaria\"},{\"id\":64,\"lat\":9.4155,\"lng\":125.9527,\"barangay\":\"Panikian\",\"disease\":\"Leptospirosis\"},{\"id\":65,\"lat\":9.4164,\"lng\":125.9497,\"barangay\":\"Panikian\",\"disease\":\"Leptospirosis\"},{\"id\":66,\"lat\":9.4089,\"lng\":125.9499,\"barangay\":\"Panikian\",\"disease\":\"Leptospirosis\"},{\"id\":67,\"lat\":9.4121,\"lng\":125.9553,\"barangay\":\"Panikian\",\"disease\":\"Leptospirosis\"},{\"id\":77,\"lat\":9.3969,\"lng\":125.965,\"barangay\":\"Sabang\",\"disease\":\"Dengue\"},{\"id\":78,\"lat\":9.3927,\"lng\":125.9645,\"barangay\":\"Sabang\",\"disease\":\"Dengue\"},{\"id\":79,\"lat\":9.395,\"lng\":125.9643,\"barangay\":\"Sabang\",\"disease\":\"Dengue\"},{\"id\":80,\"lat\":9.393,\"lng\":125.9696,\"barangay\":\"Sabang\",\"disease\":\"Dengue\"},{\"id\":81,\"lat\":9.3959,\"lng\":125.9694,\"barangay\":\"Sabang\",\"disease\":\"Dengue\"},{\"id\":82,\"lat\":9.396,\"lng\":125.9709,\"barangay\":\"Sabang\",\"disease\":\"Dengue\"},{\"id\":83,\"lat\":9.3929,\"lng\":125.9692,\"barangay\":\"Sabang\",\"disease\":\"Dengue\"},{\"id\":84,\"lat\":9.3943,\"lng\":125.9645,\"barangay\":\"Sabang\",\"disease\":\"Malaria\"},{\"id\":85,\"lat\":9.3903,\"lng\":125.9654,\"barangay\":\"Sabang\",\"disease\":\"Malaria\"},{\"id\":86,\"lat\":9.3939,\"lng\":125.9682,\"barangay\":\"Sabang\",\"disease\":\"Leptospirosis\"},{\"id\":87,\"lat\":9.3899,\"lng\":125.9696,\"barangay\":\"Sabang\",\"disease\":\"Leptospirosis\"}],\"risk\":\"Moderate\",\"label\":\"Cluster 3\",\"recommended_action\":\"Schedule fogging this week and continue case monitoring.\",\"primary_barangay\":\"Panikian\",\"primary_disease\":\"Dengue\"}],\"high_risk_count\":2}', 1, '2026-10-07 13:24:58'),
(2, 'K-Means', 3, 5, '{\"disease\":\"Dengue\",\"k\":3}', '{\"k\":3,\"iterations\":5,\"algorithm\":\"K-Means Clustering\",\"description\":\"K-Means groups geo-tagged disease cases by location so areas with consistently high case counts can be classified as disease hotspots.\",\"clusters\":[{\"id\":3,\"centroid\":{\"lat\":9.365534375,\"lng\":125.96229062499998},\"case_count\":32,\"barangays\":{\"Sabang\":7,\"Embarcadero\":6,\"Bacolod\":5,\"Dahican\":4,\"Doyos\":3,\"Bayogo\":2,\"Caglayag\":2,\"Gamot\":2,\"Saca\":1},\"diseases\":{\"Dengue\":32},\"members\":[{\"id\":99,\"lat\":9.3643,\"lng\":125.9599,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0099\"},{\"id\":100,\"lat\":9.3569,\"lng\":125.9576,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0100\"},{\"id\":101,\"lat\":9.3619,\"lng\":125.9605,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0101\"},{\"id\":102,\"lat\":9.3596,\"lng\":125.9626,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0102\"},{\"id\":103,\"lat\":9.3619,\"lng\":125.9646,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0103\"},{\"id\":140,\"lat\":9.3426,\"lng\":125.9359,\"barangay\":\"Bayogo\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0140\"},{\"id\":141,\"lat\":9.3429,\"lng\":125.9326,\"barangay\":\"Bayogo\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0141\"},{\"id\":145,\"lat\":9.325,\"lng\":125.96,\"barangay\":\"Caglayag\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0145\"},{\"id\":146,\"lat\":9.3278,\"lng\":125.9536,\"barangay\":\"Caglayag\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0146\"},{\"id\":88,\"lat\":9.3524,\"lng\":125.9867,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0088\"},{\"id\":89,\"lat\":9.3539,\"lng\":125.9858,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0089\"},{\"id\":90,\"lat\":9.3486,\"lng\":125.9887,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0090\"},{\"id\":91,\"lat\":9.3494,\"lng\":125.9905,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0091\"},{\"id\":123,\"lat\":9.377,\"lng\":125.9757,\"barangay\":\"Doyos\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0123\"},{\"id\":124,\"lat\":9.3749,\"lng\":125.9721,\"barangay\":\"Doyos\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0124\"},{\"id\":125,\"lat\":9.3772,\"lng\":125.9685,\"barangay\":\"Doyos\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0125\"},{\"id\":68,\"lat\":9.3666,\"lng\":125.9537,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0068\"},{\"id\":69,\"lat\":9.367,\"lng\":125.9495,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0069\"},{\"id\":70,\"lat\":9.3723,\"lng\":125.95,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0070\"},{\"id\":71,\"lat\":9.3726,\"lng\":125.9498,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0071\"},{\"id\":72,\"lat\":9.3748,\"lng\":125.9504,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0072\"},{\"id\":73,\"lat\":9.3715,\"lng\":125.9487,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0073\"},{\"id\":129,\"lat\":9.3401,\"lng\":125.9721,\"barangay\":\"Gamot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0129\"},{\"id\":130,\"lat\":9.3396,\"lng\":125.9689,\"barangay\":\"Gamot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0130\"},{\"id\":77,\"lat\":9.3969,\"lng\":125.965,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0077\"},{\"id\":78,\"lat\":9.3927,\"lng\":125.9645,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0078\"},{\"id\":79,\"lat\":9.395,\"lng\":125.9643,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0079\"},{\"id\":80,\"lat\":9.393,\"lng\":125.9696,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0080\"},{\"id\":81,\"lat\":9.3959,\"lng\":125.9694,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0081\"},{\"id\":82,\"lat\":9.396,\"lng\":125.9709,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0082\"},{\"id\":83,\"lat\":9.3929,\"lng\":125.9692,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0083\"},{\"id\":135,\"lat\":9.3539,\"lng\":125.922,\"barangay\":\"Saca\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0135\"}],\"risk\":\"High\",\"label\":\"Cluster 1\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Sabang\",\"primary_disease\":\"Dengue\"},{\"id\":1,\"centroid\":{\"lat\":9.422739285714286,\"lng\":125.94262142857144},\"case_count\":28,\"barangays\":{\"Tag-anito\":16,\"Panikian\":12},\"diseases\":{\"Dengue\":28},\"members\":[{\"id\":49,\"lat\":9.4156,\"lng\":125.9517,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0049\"},{\"id\":50,\"lat\":9.4075,\"lng\":125.951,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0050\"},{\"id\":51,\"lat\":9.4158,\"lng\":125.9554,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0051\"},{\"id\":52,\"lat\":9.4141,\"lng\":125.9517,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0052\"},{\"id\":53,\"lat\":9.41,\"lng\":125.952,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0053\"},{\"id\":54,\"lat\":9.416,\"lng\":125.9545,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0054\"},{\"id\":55,\"lat\":9.4136,\"lng\":125.9553,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0055\"},{\"id\":56,\"lat\":9.4125,\"lng\":125.9505,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0056\"},{\"id\":57,\"lat\":9.413,\"lng\":125.949,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0057\"},{\"id\":58,\"lat\":9.4111,\"lng\":125.9509,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0058\"},{\"id\":59,\"lat\":9.4075,\"lng\":125.9563,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0059\"},{\"id\":60,\"lat\":9.4085,\"lng\":125.9544,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0060\"},{\"id\":26,\"lat\":9.4279,\"lng\":125.9333,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0026\"},{\"id\":27,\"lat\":9.4318,\"lng\":125.9348,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0027\"},{\"id\":28,\"lat\":9.4339,\"lng\":125.9345,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0028\"},{\"id\":29,\"lat\":9.431,\"lng\":125.9395,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0029\"},{\"id\":30,\"lat\":9.4327,\"lng\":125.933,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0030\"},{\"id\":31,\"lat\":9.4345,\"lng\":125.9377,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0031\"},{\"id\":32,\"lat\":9.429,\"lng\":125.9354,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0032\"},{\"id\":33,\"lat\":9.4315,\"lng\":125.9339,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0033\"},{\"id\":34,\"lat\":9.4338,\"lng\":125.9363,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0034\"},{\"id\":35,\"lat\":9.4293,\"lng\":125.9387,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0035\"},{\"id\":36,\"lat\":9.4257,\"lng\":125.936,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0036\"},{\"id\":37,\"lat\":9.4286,\"lng\":125.9336,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0037\"},{\"id\":38,\"lat\":9.4293,\"lng\":125.9334,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0038\"},{\"id\":39,\"lat\":9.429,\"lng\":125.9331,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0039\"},{\"id\":40,\"lat\":9.4311,\"lng\":125.9344,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0040\"},{\"id\":41,\"lat\":9.4324,\"lng\":125.9331,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0041\"}],\"risk\":\"High\",\"label\":\"Cluster 2\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Tag-anito\",\"primary_disease\":\"Dengue\"},{\"id\":2,\"centroid\":{\"lat\":9.401065384615382,\"lng\":125.92072692307693},\"case_count\":26,\"barangays\":{\"Adlay\":18,\"Babuyan\":4,\"Bon-ot\":3,\"Saca\":1},\"diseases\":{\"Dengue\":26},\"members\":[{\"id\":1,\"lat\":9.4057,\"lng\":125.9192,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0001\"},{\"id\":2,\"lat\":9.4106,\"lng\":125.9221,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0002\"},{\"id\":3,\"lat\":9.4079,\"lng\":125.9198,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0003\"},{\"id\":4,\"lat\":9.404,\"lng\":125.921,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0004\"},{\"id\":5,\"lat\":9.404,\"lng\":125.919,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0005\"},{\"id\":6,\"lat\":9.4048,\"lng\":125.9176,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0006\"},{\"id\":7,\"lat\":9.4083,\"lng\":125.9228,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0007\"},{\"id\":8,\"lat\":9.4086,\"lng\":125.9229,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0008\"},{\"id\":9,\"lat\":9.4062,\"lng\":125.9172,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0009\"},{\"id\":10,\"lat\":9.4108,\"lng\":125.92,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0010\"},{\"id\":11,\"lat\":9.404,\"lng\":125.9174,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0011\"},{\"id\":12,\"lat\":9.4098,\"lng\":125.9226,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0012\"},{\"id\":13,\"lat\":9.4057,\"lng\":125.922,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0013\"},{\"id\":14,\"lat\":9.4111,\"lng\":125.9169,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0014\"},{\"id\":15,\"lat\":9.4116,\"lng\":125.9173,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0015\"},{\"id\":16,\"lat\":9.4065,\"lng\":125.9148,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0016\"},{\"id\":17,\"lat\":9.4059,\"lng\":125.9195,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0017\"},{\"id\":18,\"lat\":9.4098,\"lng\":125.9199,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0018\"},{\"id\":107,\"lat\":9.3926,\"lng\":125.9423,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0107\"},{\"id\":108,\"lat\":9.395,\"lng\":125.9391,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0108\"},{\"id\":109,\"lat\":9.3964,\"lng\":125.9364,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0109\"},{\"id\":110,\"lat\":9.3955,\"lng\":125.9404,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0110\"},{\"id\":115,\"lat\":9.3838,\"lng\":125.9071,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0115\"},{\"id\":116,\"lat\":9.3828,\"lng\":125.9023,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0116\"},{\"id\":117,\"lat\":9.3853,\"lng\":125.903,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0117\"},{\"id\":136,\"lat\":9.361,\"lng\":125.9163,\"barangay\":\"Saca\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0136\"}],\"risk\":\"High\",\"label\":\"Cluster 3\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Adlay\",\"primary_disease\":\"Dengue\"}],\"high_risk_count\":3}', 1, '2026-10-07 13:45:31'),
(3, 'K-Means', 2, 4, '{\"disease\":\"Dengue\",\"k\":2}', '{\"k\":2,\"iterations\":4,\"algorithm\":\"K-Means Clustering\",\"description\":\"K-Means groups geo-tagged disease cases by location so areas with consistently high case counts can be classified as disease hotspots.\",\"clusters\":[{\"id\":1,\"centroid\":{\"lat\":9.413271698113208,\"lng\":125.93237735849058},\"case_count\":53,\"barangays\":{\"Adlay\":18,\"Tag-anito\":16,\"Panikian\":12,\"Babuyan\":4,\"Bon-ot\":3},\"diseases\":{\"Dengue\":53},\"members\":[{\"id\":1,\"lat\":9.4057,\"lng\":125.9192,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0001\"},{\"id\":2,\"lat\":9.4106,\"lng\":125.9221,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0002\"},{\"id\":3,\"lat\":9.4079,\"lng\":125.9198,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0003\"},{\"id\":4,\"lat\":9.404,\"lng\":125.921,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0004\"},{\"id\":5,\"lat\":9.404,\"lng\":125.919,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0005\"},{\"id\":6,\"lat\":9.4048,\"lng\":125.9176,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0006\"},{\"id\":7,\"lat\":9.4083,\"lng\":125.9228,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0007\"},{\"id\":8,\"lat\":9.4086,\"lng\":125.9229,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0008\"},{\"id\":9,\"lat\":9.4062,\"lng\":125.9172,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0009\"},{\"id\":10,\"lat\":9.4108,\"lng\":125.92,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0010\"},{\"id\":11,\"lat\":9.404,\"lng\":125.9174,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0011\"},{\"id\":12,\"lat\":9.4098,\"lng\":125.9226,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0012\"},{\"id\":13,\"lat\":9.4057,\"lng\":125.922,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0013\"},{\"id\":14,\"lat\":9.4111,\"lng\":125.9169,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0014\"},{\"id\":15,\"lat\":9.4116,\"lng\":125.9173,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0015\"},{\"id\":16,\"lat\":9.4065,\"lng\":125.9148,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0016\"},{\"id\":17,\"lat\":9.4059,\"lng\":125.9195,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0017\"},{\"id\":18,\"lat\":9.4098,\"lng\":125.9199,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0018\"},{\"id\":107,\"lat\":9.3926,\"lng\":125.9423,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0107\"},{\"id\":108,\"lat\":9.395,\"lng\":125.9391,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0108\"},{\"id\":109,\"lat\":9.3964,\"lng\":125.9364,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0109\"},{\"id\":110,\"lat\":9.3955,\"lng\":125.9404,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0110\"},{\"id\":115,\"lat\":9.3838,\"lng\":125.9071,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0115\"},{\"id\":116,\"lat\":9.3828,\"lng\":125.9023,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0116\"},{\"id\":117,\"lat\":9.3853,\"lng\":125.903,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0117\"},{\"id\":49,\"lat\":9.4156,\"lng\":125.9517,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0049\"},{\"id\":50,\"lat\":9.4075,\"lng\":125.951,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0050\"},{\"id\":51,\"lat\":9.4158,\"lng\":125.9554,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0051\"},{\"id\":52,\"lat\":9.4141,\"lng\":125.9517,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0052\"},{\"id\":53,\"lat\":9.41,\"lng\":125.952,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0053\"},{\"id\":54,\"lat\":9.416,\"lng\":125.9545,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0054\"},{\"id\":55,\"lat\":9.4136,\"lng\":125.9553,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0055\"},{\"id\":56,\"lat\":9.4125,\"lng\":125.9505,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0056\"},{\"id\":57,\"lat\":9.413,\"lng\":125.949,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0057\"},{\"id\":58,\"lat\":9.4111,\"lng\":125.9509,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0058\"},{\"id\":59,\"lat\":9.4075,\"lng\":125.9563,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0059\"},{\"id\":60,\"lat\":9.4085,\"lng\":125.9544,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0060\"},{\"id\":26,\"lat\":9.4279,\"lng\":125.9333,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0026\"},{\"id\":27,\"lat\":9.4318,\"lng\":125.9348,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0027\"},{\"id\":28,\"lat\":9.4339,\"lng\":125.9345,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0028\"},{\"id\":29,\"lat\":9.431,\"lng\":125.9395,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0029\"},{\"id\":30,\"lat\":9.4327,\"lng\":125.933,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0030\"},{\"id\":31,\"lat\":9.4345,\"lng\":125.9377,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0031\"},{\"id\":32,\"lat\":9.429,\"lng\":125.9354,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0032\"},{\"id\":33,\"lat\":9.4315,\"lng\":125.9339,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0033\"},{\"id\":34,\"lat\":9.4338,\"lng\":125.9363,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0034\"},{\"id\":35,\"lat\":9.4293,\"lng\":125.9387,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0035\"},{\"id\":36,\"lat\":9.4257,\"lng\":125.936,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0036\"},{\"id\":37,\"lat\":9.4286,\"lng\":125.9336,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0037\"},{\"id\":38,\"lat\":9.4293,\"lng\":125.9334,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0038\"},{\"id\":39,\"lat\":9.429,\"lng\":125.9331,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0039\"},{\"id\":40,\"lat\":9.4311,\"lng\":125.9344,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0040\"},{\"id\":41,\"lat\":9.4324,\"lng\":125.9331,\"barangay\":\"Tag-anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0041\"}],\"risk\":\"High\",\"label\":\"Cluster 1\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Adlay\",\"primary_disease\":\"Dengue\"},{\"id\":2,\"centroid\":{\"lat\":9.365396969696969,\"lng\":125.96089696969695},\"case_count\":33,\"barangays\":{\"Sabang\":7,\"Embarcadero\":6,\"Bacolod\":5,\"Dahican\":4,\"Doyos\":3,\"Bayogo\":2,\"Caglayag\":2,\"Gamot\":2,\"Saca\":2},\"diseases\":{\"Dengue\":33},\"members\":[{\"id\":99,\"lat\":9.3643,\"lng\":125.9599,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0099\"},{\"id\":100,\"lat\":9.3569,\"lng\":125.9576,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0100\"},{\"id\":101,\"lat\":9.3619,\"lng\":125.9605,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0101\"},{\"id\":102,\"lat\":9.3596,\"lng\":125.9626,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0102\"},{\"id\":103,\"lat\":9.3619,\"lng\":125.9646,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0103\"},{\"id\":140,\"lat\":9.3426,\"lng\":125.9359,\"barangay\":\"Bayogo\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0140\"},{\"id\":141,\"lat\":9.3429,\"lng\":125.9326,\"barangay\":\"Bayogo\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0141\"},{\"id\":145,\"lat\":9.325,\"lng\":125.96,\"barangay\":\"Caglayag\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0145\"},{\"id\":146,\"lat\":9.3278,\"lng\":125.9536,\"barangay\":\"Caglayag\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0146\"},{\"id\":88,\"lat\":9.3524,\"lng\":125.9867,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0088\"},{\"id\":89,\"lat\":9.3539,\"lng\":125.9858,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0089\"},{\"id\":90,\"lat\":9.3486,\"lng\":125.9887,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0090\"},{\"id\":91,\"lat\":9.3494,\"lng\":125.9905,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0091\"},{\"id\":123,\"lat\":9.377,\"lng\":125.9757,\"barangay\":\"Doyos\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0123\"},{\"id\":124,\"lat\":9.3749,\"lng\":125.9721,\"barangay\":\"Doyos\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0124\"},{\"id\":125,\"lat\":9.3772,\"lng\":125.9685,\"barangay\":\"Doyos\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0125\"},{\"id\":68,\"lat\":9.3666,\"lng\":125.9537,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0068\"},{\"id\":69,\"lat\":9.367,\"lng\":125.9495,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0069\"},{\"id\":70,\"lat\":9.3723,\"lng\":125.95,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0070\"},{\"id\":71,\"lat\":9.3726,\"lng\":125.9498,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0071\"},{\"id\":72,\"lat\":9.3748,\"lng\":125.9504,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0072\"},{\"id\":73,\"lat\":9.3715,\"lng\":125.9487,\"barangay\":\"Embarcadero\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0073\"},{\"id\":129,\"lat\":9.3401,\"lng\":125.9721,\"barangay\":\"Gamot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0129\"},{\"id\":130,\"lat\":9.3396,\"lng\":125.9689,\"barangay\":\"Gamot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0130\"},{\"id\":77,\"lat\":9.3969,\"lng\":125.965,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0077\"},{\"id\":78,\"lat\":9.3927,\"lng\":125.9645,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0078\"},{\"id\":79,\"lat\":9.395,\"lng\":125.9643,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0079\"},{\"id\":80,\"lat\":9.393,\"lng\":125.9696,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0080\"},{\"id\":81,\"lat\":9.3959,\"lng\":125.9694,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0081\"},{\"id\":82,\"lat\":9.396,\"lng\":125.9709,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0082\"},{\"id\":83,\"lat\":9.3929,\"lng\":125.9692,\"barangay\":\"Sabang\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0083\"},{\"id\":135,\"lat\":9.3539,\"lng\":125.922,\"barangay\":\"Saca\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0135\"},{\"id\":136,\"lat\":9.361,\"lng\":125.9163,\"barangay\":\"Saca\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0136\"}],\"risk\":\"High\",\"label\":\"Cluster 2\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Sabang\",\"primary_disease\":\"Dengue\"}],\"high_risk_count\":2}', 1, '2026-10-07 13:45:54'),
(4, 'K-Means', 2, 5, '{\"disease\":\"Malaria\",\"k\":2}', '{\"k\":2,\"iterations\":5,\"algorithm\":\"K-Means Clustering\",\"description\":\"K-Means groups geo-tagged disease cases by location so areas with consistently high case counts can be classified as disease hotspots.\",\"clusters\":[{\"id\":2,\"centroid\":{\"lat\":9.407800000000003,\"lng\":125.92789473684209},\"case_count\":19,\"barangays\":{\"Tag-anito\":5,\"Adlay\":4,\"Bon-ot\":4,\"Babuyan\":3,\"Panikian\":3},\"diseases\":{\"Malaria\":19},\"members\":[{\"id\":19,\"lat\":9.4098,\"lng\":125.9163,\"barangay\":\"Adlay\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0019\"},{\"id\":20,\"lat\":9.4115,\"lng\":125.918,\"barangay\":\"Adlay\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0020\"},{\"id\":21,\"lat\":9.4084,\"lng\":125.9213,\"barangay\":\"Adlay\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0021\"},{\"id\":22,\"lat\":9.412,\"lng\":125.9156,\"barangay\":\"Adlay\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0022\"},{\"id\":111,\"lat\":9.3955,\"lng\":125.9339,\"barangay\":\"Babuyan\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0111\"},{\"id\":112,\"lat\":9.3959,\"lng\":125.9395,\"barangay\":\"Babuyan\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0112\"},{\"id\":113,\"lat\":9.3935,\"lng\":125.9359,\"barangay\":\"Babuyan\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0113\"},{\"id\":118,\"lat\":9.3823,\"lng\":125.9053,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0118\"},{\"id\":119,\"lat\":9.3876,\"lng\":125.9029,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0119\"},{\"id\":120,\"lat\":9.3827,\"lng\":125.9095,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0120\"},{\"id\":121,\"lat\":9.3877,\"lng\":125.9029,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0121\"},{\"id\":61,\"lat\":9.4077,\"lng\":125.9502,\"barangay\":\"Panikian\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0061\"},{\"id\":62,\"lat\":9.4152,\"lng\":125.9542,\"barangay\":\"Panikian\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0062\"},{\"id\":63,\"lat\":9.4126,\"lng\":125.9501,\"barangay\":\"Panikian\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0063\"},{\"id\":42,\"lat\":9.431,\"lng\":125.9324,\"barangay\":\"Tag-anito\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0042\"},{\"id\":43,\"lat\":9.4267,\"lng\":125.938,\"barangay\":\"Tag-anito\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0043\"},{\"id\":44,\"lat\":9.4271,\"lng\":125.9376,\"barangay\":\"Tag-anito\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0044\"},{\"id\":45,\"lat\":9.4299,\"lng\":125.9326,\"barangay\":\"Tag-anito\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0045\"},{\"id\":46,\"lat\":9.4311,\"lng\":125.9338,\"barangay\":\"Tag-anito\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0046\"}],\"risk\":\"High\",\"label\":\"Cluster 1\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Tag-anito\",\"primary_disease\":\"Malaria\"},{\"id\":1,\"centroid\":{\"lat\":9.359133333333332,\"lng\":125.95820833333333},\"case_count\":12,\"barangays\":{\"Bayogo\":2,\"Dahican\":2,\"Sabang\":2,\"Bacolod\":1,\"Caglayag\":1,\"Doyos\":1,\"Embarcadero\":1,\"Gamot\":1,\"Saca\":1},\"diseases\":{\"Malaria\":12},\"members\":[{\"id\":104,\"lat\":9.3628,\"lng\":125.9621,\"barangay\":\"Bacolod\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0104\"},{\"id\":142,\"lat\":9.348,\"lng\":125.9297,\"barangay\":\"Bayogo\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0142\"},{\"id\":143,\"lat\":9.3442,\"lng\":125.9326,\"barangay\":\"Bayogo\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0143\"},{\"id\":147,\"lat\":9.3242,\"lng\":125.9575,\"barangay\":\"Caglayag\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0147\"},{\"id\":92,\"lat\":9.3545,\"lng\":125.9875,\"barangay\":\"Dahican\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0092\"},{\"id\":93,\"lat\":9.3499,\"lng\":125.9839,\"barangay\":\"Dahican\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0093\"},{\"id\":126,\"lat\":9.3759,\"lng\":125.9734,\"barangay\":\"Doyos\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0126\"},{\"id\":74,\"lat\":9.3699,\"lng\":125.9528,\"barangay\":\"Embarcadero\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0074\"},{\"id\":131,\"lat\":9.3403,\"lng\":125.9679,\"barangay\":\"Gamot\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0131\"},{\"id\":84,\"lat\":9.3943,\"lng\":125.9645,\"barangay\":\"Sabang\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0084\"},{\"id\":85,\"lat\":9.3903,\"lng\":125.9654,\"barangay\":\"Sabang\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0085\"},{\"id\":137,\"lat\":9.3553,\"lng\":125.9212,\"barangay\":\"Saca\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0137\"}],\"risk\":\"High\",\"label\":\"Cluster 2\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Bayogo\",\"primary_disease\":\"Malaria\"}],\"high_risk_count\":2}', 1, '2026-10-07 13:46:00');
INSERT INTO `analysis_runs` (`id`, `algorithm`, `k_clusters`, `iterations`, `filters_json`, `result_json`, `created_by`, `created_at`) VALUES
(5, 'K-Means', 5, 4, '{\"disease\":\"\",\"k\":5}', '{\"k\":5,\"iterations\":4,\"algorithm\":\"K-Means Clustering\",\"description\":\"K-Means groups geo-tagged disease cases by location so areas with consistently high case counts can be classified as disease hotspots.\",\"clusters\":[{\"id\":1,\"centroid\":{\"lat\":9.422204761904762,\"lng\":125.94290952380953},\"case_count\":42,\"barangays\":{\"Tag-Anito\":23,\"Panikian\":19},\"diseases\":{\"Dengue\":28,\"Malaria\":8,\"Leptospirosis\":6},\"members\":[{\"id\":49,\"lat\":9.4156,\"lng\":125.9517,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0049\"},{\"id\":50,\"lat\":9.4075,\"lng\":125.951,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0050\"},{\"id\":51,\"lat\":9.4158,\"lng\":125.9554,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0051\"},{\"id\":52,\"lat\":9.4141,\"lng\":125.9517,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0052\"},{\"id\":53,\"lat\":9.41,\"lng\":125.952,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0053\"},{\"id\":54,\"lat\":9.416,\"lng\":125.9545,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0054\"},{\"id\":55,\"lat\":9.4136,\"lng\":125.9553,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0055\"},{\"id\":56,\"lat\":9.4125,\"lng\":125.9505,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0056\"},{\"id\":57,\"lat\":9.413,\"lng\":125.949,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0057\"},{\"id\":58,\"lat\":9.4111,\"lng\":125.9509,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0058\"},{\"id\":59,\"lat\":9.4075,\"lng\":125.9563,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0059\"},{\"id\":60,\"lat\":9.4085,\"lng\":125.9544,\"barangay\":\"Panikian\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0060\"},{\"id\":61,\"lat\":9.4077,\"lng\":125.9502,\"barangay\":\"Panikian\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0061\"},{\"id\":62,\"lat\":9.4152,\"lng\":125.9542,\"barangay\":\"Panikian\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0062\"},{\"id\":63,\"lat\":9.4126,\"lng\":125.9501,\"barangay\":\"Panikian\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0063\"},{\"id\":64,\"lat\":9.4155,\"lng\":125.9527,\"barangay\":\"Panikian\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0064\"},{\"id\":65,\"lat\":9.4164,\"lng\":125.9497,\"barangay\":\"Panikian\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0065\"},{\"id\":66,\"lat\":9.4089,\"lng\":125.9499,\"barangay\":\"Panikian\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0066\"},{\"id\":67,\"lat\":9.4121,\"lng\":125.9553,\"barangay\":\"Panikian\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0067\"},{\"id\":26,\"lat\":9.4279,\"lng\":125.9333,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0026\"},{\"id\":27,\"lat\":9.4318,\"lng\":125.9348,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0027\"},{\"id\":28,\"lat\":9.4339,\"lng\":125.9345,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0028\"},{\"id\":29,\"lat\":9.431,\"lng\":125.9395,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0029\"},{\"id\":30,\"lat\":9.4327,\"lng\":125.933,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0030\"},{\"id\":31,\"lat\":9.4345,\"lng\":125.9377,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0031\"},{\"id\":32,\"lat\":9.429,\"lng\":125.9354,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0032\"},{\"id\":33,\"lat\":9.4315,\"lng\":125.9339,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0033\"},{\"id\":34,\"lat\":9.4338,\"lng\":125.9363,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0034\"},{\"id\":35,\"lat\":9.4293,\"lng\":125.9387,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0035\"},{\"id\":36,\"lat\":9.4257,\"lng\":125.936,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0036\"},{\"id\":37,\"lat\":9.4286,\"lng\":125.9336,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0037\"},{\"id\":38,\"lat\":9.4293,\"lng\":125.9334,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0038\"},{\"id\":39,\"lat\":9.429,\"lng\":125.9331,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0039\"},{\"id\":40,\"lat\":9.4311,\"lng\":125.9344,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0040\"},{\"id\":41,\"lat\":9.4324,\"lng\":125.9331,\"barangay\":\"Tag-Anito\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0041\"},{\"id\":42,\"lat\":9.431,\"lng\":125.9324,\"barangay\":\"Tag-Anito\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0042\"},{\"id\":43,\"lat\":9.4267,\"lng\":125.938,\"barangay\":\"Tag-Anito\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0043\"},{\"id\":44,\"lat\":9.4271,\"lng\":125.9376,\"barangay\":\"Tag-Anito\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0044\"},{\"id\":45,\"lat\":9.4299,\"lng\":125.9326,\"barangay\":\"Tag-Anito\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0045\"},{\"id\":46,\"lat\":9.4311,\"lng\":125.9338,\"barangay\":\"Tag-Anito\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0046\"},{\"id\":47,\"lat\":9.4296,\"lng\":125.9366,\"barangay\":\"Tag-Anito\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0047\"},{\"id\":48,\"lat\":9.4321,\"lng\":125.9357,\"barangay\":\"Tag-Anito\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0048\"}],\"risk\":\"High\",\"label\":\"Cluster 1\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Tag-Anito\",\"primary_disease\":\"Dengue\"},{\"id\":5,\"centroid\":{\"lat\":9.400982926829267,\"lng\":125.92027073170732},\"case_count\":41,\"barangays\":{\"Adlay\":25,\"Babuyan\":8,\"Bon-ot\":8},\"diseases\":{\"Dengue\":25,\"Malaria\":11,\"Leptospirosis\":5},\"members\":[{\"id\":1,\"lat\":9.4057,\"lng\":125.9192,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0001\"},{\"id\":2,\"lat\":9.4106,\"lng\":125.9221,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0002\"},{\"id\":3,\"lat\":9.4079,\"lng\":125.9198,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0003\"},{\"id\":4,\"lat\":9.404,\"lng\":125.921,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0004\"},{\"id\":5,\"lat\":9.404,\"lng\":125.919,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0005\"},{\"id\":6,\"lat\":9.4048,\"lng\":125.9176,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0006\"},{\"id\":7,\"lat\":9.4083,\"lng\":125.9228,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0007\"},{\"id\":8,\"lat\":9.4086,\"lng\":125.9229,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0008\"},{\"id\":9,\"lat\":9.4062,\"lng\":125.9172,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0009\"},{\"id\":10,\"lat\":9.4108,\"lng\":125.92,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0010\"},{\"id\":11,\"lat\":9.404,\"lng\":125.9174,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0011\"},{\"id\":12,\"lat\":9.4098,\"lng\":125.9226,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0012\"},{\"id\":13,\"lat\":9.4057,\"lng\":125.922,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0013\"},{\"id\":14,\"lat\":9.4111,\"lng\":125.9169,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0014\"},{\"id\":15,\"lat\":9.4116,\"lng\":125.9173,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0015\"},{\"id\":16,\"lat\":9.4065,\"lng\":125.9148,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0016\"},{\"id\":17,\"lat\":9.4059,\"lng\":125.9195,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0017\"},{\"id\":18,\"lat\":9.4098,\"lng\":125.9199,\"barangay\":\"Adlay\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0018\"},{\"id\":19,\"lat\":9.4098,\"lng\":125.9163,\"barangay\":\"Adlay\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0019\"},{\"id\":20,\"lat\":9.4115,\"lng\":125.918,\"barangay\":\"Adlay\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0020\"},{\"id\":21,\"lat\":9.4084,\"lng\":125.9213,\"barangay\":\"Adlay\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0021\"},{\"id\":22,\"lat\":9.412,\"lng\":125.9156,\"barangay\":\"Adlay\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0022\"},{\"id\":23,\"lat\":9.4086,\"lng\":125.9168,\"barangay\":\"Adlay\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0023\"},{\"id\":24,\"lat\":9.4099,\"lng\":125.9223,\"barangay\":\"Adlay\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0024\"},{\"id\":25,\"lat\":9.4098,\"lng\":125.9224,\"barangay\":\"Adlay\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0025\"},{\"id\":107,\"lat\":9.3926,\"lng\":125.9423,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0107\"},{\"id\":108,\"lat\":9.395,\"lng\":125.9391,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0108\"},{\"id\":109,\"lat\":9.3964,\"lng\":125.9364,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0109\"},{\"id\":110,\"lat\":9.3955,\"lng\":125.9404,\"barangay\":\"Babuyan\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0110\"},{\"id\":111,\"lat\":9.3955,\"lng\":125.9339,\"barangay\":\"Babuyan\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0111\"},{\"id\":112,\"lat\":9.3959,\"lng\":125.9395,\"barangay\":\"Babuyan\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0112\"},{\"id\":113,\"lat\":9.3935,\"lng\":125.9359,\"barangay\":\"Babuyan\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0113\"},{\"id\":114,\"lat\":9.3945,\"lng\":125.9364,\"barangay\":\"Babuyan\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0114\"},{\"id\":115,\"lat\":9.3838,\"lng\":125.9071,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0115\"},{\"id\":116,\"lat\":9.3828,\"lng\":125.9023,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0116\"},{\"id\":117,\"lat\":9.3853,\"lng\":125.903,\"barangay\":\"Bon-ot\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0117\"},{\"id\":118,\"lat\":9.3823,\"lng\":125.9053,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0118\"},{\"id\":119,\"lat\":9.3876,\"lng\":125.9029,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0119\"},{\"id\":120,\"lat\":9.3827,\"lng\":125.9095,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0120\"},{\"id\":121,\"lat\":9.3877,\"lng\":125.9029,\"barangay\":\"Bon-ot\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0121\"},{\"id\":122,\"lat\":9.3839,\"lng\":125.9095,\"barangay\":\"Bon-ot\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0122\"}],\"risk\":\"High\",\"label\":\"Cluster 2\",\"recommended_action\":\"Priority fogging and intensified surveillance within 24\\u201348 hours.\",\"primary_barangay\":\"Adlay\",\"primary_disease\":\"Dengue\"},{\"id\":3,\"centroid\":{\"lat\":9.369113043478261,\"lng\":125.96024782608694},\"case_count\":23,\"barangays\":{\"Embarcadero (Poblacion)\":9,\"Bacolod\":8,\"Doyos (Poblacion)\":6},\"diseases\":{\"Dengue\":14,\"Leptospirosis\":6,\"Malaria\":3},\"members\":[{\"id\":99,\"lat\":9.3643,\"lng\":125.9599,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0099\"},{\"id\":100,\"lat\":9.3569,\"lng\":125.9576,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0100\"},{\"id\":101,\"lat\":9.3619,\"lng\":125.9605,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0101\"},{\"id\":102,\"lat\":9.3596,\"lng\":125.9626,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0102\"},{\"id\":103,\"lat\":9.3619,\"lng\":125.9646,\"barangay\":\"Bacolod\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0103\"},{\"id\":104,\"lat\":9.3628,\"lng\":125.9621,\"barangay\":\"Bacolod\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0104\"},{\"id\":105,\"lat\":9.3588,\"lng\":125.9607,\"barangay\":\"Bacolod\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0105\"},{\"id\":106,\"lat\":9.3641,\"lng\":125.9629,\"barangay\":\"Bacolod\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0106\"},{\"id\":123,\"lat\":9.377,\"lng\":125.9757,\"barangay\":\"Doyos (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0123\"},{\"id\":124,\"lat\":9.3749,\"lng\":125.9721,\"barangay\":\"Doyos (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0124\"},{\"id\":125,\"lat\":9.3772,\"lng\":125.9685,\"barangay\":\"Doyos (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0125\"},{\"id\":126,\"lat\":9.3759,\"lng\":125.9734,\"barangay\":\"Doyos (Poblacion)\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0126\"},{\"id\":127,\"lat\":9.3793,\"lng\":125.9739,\"barangay\":\"Doyos (Poblacion)\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0127\"},{\"id\":128,\"lat\":9.3776,\"lng\":125.9755,\"barangay\":\"Doyos (Poblacion)\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0128\"},{\"id\":68,\"lat\":9.3666,\"lng\":125.9537,\"barangay\":\"Embarcadero (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0068\"},{\"id\":69,\"lat\":9.367,\"lng\":125.9495,\"barangay\":\"Embarcadero (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0069\"},{\"id\":70,\"lat\":9.3723,\"lng\":125.95,\"barangay\":\"Embarcadero (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0070\"},{\"id\":71,\"lat\":9.3726,\"lng\":125.9498,\"barangay\":\"Embarcadero (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0071\"},{\"id\":72,\"lat\":9.3748,\"lng\":125.9504,\"barangay\":\"Embarcadero (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0072\"},{\"id\":73,\"lat\":9.3715,\"lng\":125.9487,\"barangay\":\"Embarcadero (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0073\"},{\"id\":74,\"lat\":9.3699,\"lng\":125.9528,\"barangay\":\"Embarcadero (Poblacion)\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0074\"},{\"id\":75,\"lat\":9.3728,\"lng\":125.95,\"barangay\":\"Embarcadero (Poblacion)\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0075\"},{\"id\":76,\"lat\":9.3699,\"lng\":125.9508,\"barangay\":\"Embarcadero (Poblacion)\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0076\"}],\"risk\":\"Moderate\",\"label\":\"Cluster 3\",\"recommended_action\":\"Schedule fogging this week and continue case monitoring.\",\"primary_barangay\":\"Embarcadero (Poblacion)\",\"primary_disease\":\"Dengue\"},{\"id\":4,\"centroid\":{\"lat\":9.341530434782607,\"lng\":125.97565217391305},\"case_count\":23,\"barangays\":{\"Dahican\":11,\"Caglayag\":6,\"Gamuton\":6},\"diseases\":{\"Leptospirosis\":11,\"Dengue\":8,\"Malaria\":4},\"members\":[{\"id\":145,\"lat\":9.325,\"lng\":125.96,\"barangay\":\"Caglayag\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0145\"},{\"id\":146,\"lat\":9.3278,\"lng\":125.9536,\"barangay\":\"Caglayag\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0146\"},{\"id\":147,\"lat\":9.3242,\"lng\":125.9575,\"barangay\":\"Caglayag\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0147\"},{\"id\":148,\"lat\":9.331,\"lng\":125.9561,\"barangay\":\"Caglayag\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0148\"},{\"id\":149,\"lat\":9.3282,\"lng\":125.9606,\"barangay\":\"Caglayag\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0149\"},{\"id\":150,\"lat\":9.3268,\"lng\":125.9595,\"barangay\":\"Caglayag\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0150\"},{\"id\":88,\"lat\":9.3524,\"lng\":125.9867,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0088\"},{\"id\":89,\"lat\":9.3539,\"lng\":125.9858,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0089\"},{\"id\":90,\"lat\":9.3486,\"lng\":125.9887,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0090\"},{\"id\":91,\"lat\":9.3494,\"lng\":125.9905,\"barangay\":\"Dahican\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0091\"},{\"id\":92,\"lat\":9.3545,\"lng\":125.9875,\"barangay\":\"Dahican\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0092\"},{\"id\":93,\"lat\":9.3499,\"lng\":125.9839,\"barangay\":\"Dahican\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0093\"},{\"id\":94,\"lat\":9.3479,\"lng\":125.9913,\"barangay\":\"Dahican\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0094\"},{\"id\":95,\"lat\":9.3526,\"lng\":125.9864,\"barangay\":\"Dahican\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0095\"},{\"id\":96,\"lat\":9.3525,\"lng\":125.9889,\"barangay\":\"Dahican\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0096\"},{\"id\":97,\"lat\":9.3489,\"lng\":125.9896,\"barangay\":\"Dahican\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0097\"},{\"id\":98,\"lat\":9.3524,\"lng\":125.9882,\"barangay\":\"Dahican\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0098\"},{\"id\":129,\"lat\":9.3401,\"lng\":125.9721,\"barangay\":\"Gamuton\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0129\"},{\"id\":130,\"lat\":9.3396,\"lng\":125.9689,\"barangay\":\"Gamuton\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0130\"},{\"id\":131,\"lat\":9.3403,\"lng\":125.9679,\"barangay\":\"Gamuton\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0131\"},{\"id\":132,\"lat\":9.3351,\"lng\":125.9739,\"barangay\":\"Gamuton\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0132\"},{\"id\":133,\"lat\":9.3371,\"lng\":125.9736,\"barangay\":\"Gamuton\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0133\"},{\"id\":134,\"lat\":9.337,\"lng\":125.9688,\"barangay\":\"Gamuton\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0134\"}],\"risk\":\"Moderate\",\"label\":\"Cluster 4\",\"recommended_action\":\"Schedule fogging this week and continue case monitoring.\",\"primary_barangay\":\"Dahican\",\"primary_disease\":\"Leptospirosis\"},{\"id\":2,\"centroid\":{\"lat\":9.35137,\"lng\":125.92564},\"case_count\":10,\"barangays\":{\"Baybay (Poblacion)\":5,\"Saca (Poblacion)\":5},\"diseases\":{\"Dengue\":4,\"Malaria\":3,\"Leptospirosis\":3},\"members\":[{\"id\":140,\"lat\":9.3426,\"lng\":125.9359,\"barangay\":\"Baybay (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0140\"},{\"id\":141,\"lat\":9.3429,\"lng\":125.9326,\"barangay\":\"Baybay (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0141\"},{\"id\":142,\"lat\":9.348,\"lng\":125.9297,\"barangay\":\"Baybay (Poblacion)\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0142\"},{\"id\":143,\"lat\":9.3442,\"lng\":125.9326,\"barangay\":\"Baybay (Poblacion)\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0143\"},{\"id\":144,\"lat\":9.3494,\"lng\":125.9306,\"barangay\":\"Baybay (Poblacion)\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0144\"},{\"id\":135,\"lat\":9.3539,\"lng\":125.922,\"barangay\":\"Saca (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0135\"},{\"id\":136,\"lat\":9.361,\"lng\":125.9163,\"barangay\":\"Saca (Poblacion)\",\"disease\":\"Dengue\",\"code\":\"FM-2026-0136\"},{\"id\":137,\"lat\":9.3553,\"lng\":125.9212,\"barangay\":\"Saca (Poblacion)\",\"disease\":\"Malaria\",\"code\":\"FM-2026-0137\"},{\"id\":138,\"lat\":9.3609,\"lng\":125.919,\"barangay\":\"Saca (Poblacion)\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0138\"},{\"id\":139,\"lat\":9.3555,\"lng\":125.9165,\"barangay\":\"Saca (Poblacion)\",\"disease\":\"Leptospirosis\",\"code\":\"FM-2026-0139\"}],\"risk\":\"Low\",\"label\":\"Cluster 5\",\"recommended_action\":\"Routine vector control and community information drive.\",\"primary_barangay\":\"Baybay (Poblacion)\",\"primary_disease\":\"Dengue\"}],\"high_risk_count\":2}', 5, '2026-10-07 23:56:43');

-- --------------------------------------------------------

--
-- Table structure for table `barangays`
--

CREATE TABLE `barangays` (
  `id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL,
  `lat` decimal(10,7) NOT NULL,
  `lng` decimal(10,7) NOT NULL,
  `population` int(11) DEFAULT 0,
  `boundary_json` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `barangays`
--

INSERT INTO `barangays` (`id`, `name`, `lat`, `lng`, `population`, `boundary_json`) VALUES
(1, 'Adlay', 9.4082000, 125.9186000, 4200, '[[9.418,125.908],[9.418,125.93],[9.398,125.93],[9.398,125.908]]'),
(2, 'Babuyan', 9.3920000, 125.9380000, 2100, '[[9.4,125.928],[9.4,125.948],[9.384,125.948],[9.384,125.928]]'),
(3, 'Bacolod', 9.3610000, 125.9620000, 2800, '[[9.37,125.952],[9.37,125.972],[9.352,125.972],[9.352,125.952]]'),
(4, 'Baybay (Poblacion)', 9.3450000, 125.9340000, 1900, '[[9.354,125.924],[9.354,125.944],[9.336,125.944],[9.336,125.924]]'),
(5, 'Bon-ot', 9.3850000, 125.9050000, 1600, '[[9.394,125.895],[9.394,125.915],[9.376,125.915],[9.376,125.895]]'),
(6, 'Caglayag', 9.3280000, 125.9580000, 1750, '[[9.337,125.948],[9.337,125.968],[9.319,125.968],[9.319,125.948]]'),
(7, 'Dahican', 9.3520000, 125.9880000, 2300, '[[9.361,125.978],[9.361,125.998],[9.343,125.998],[9.343,125.978]]'),
(8, 'Doyos (Poblacion)', 9.3755000, 125.9720000, 2050, '[[9.384,125.962],[9.384,125.982],[9.366,125.982],[9.366,125.962]]'),
(9, 'Embarcadero (Poblacion)', 9.3708000, 125.9492000, 3100, '[[9.378,125.94],[9.378,125.958],[9.363,125.958],[9.363,125.94]]'),
(10, 'Gamuton', 9.3370000, 125.9720000, 1450, '[[9.346,125.962],[9.346,125.982],[9.328,125.982],[9.328,125.962]]'),
(11, 'Panikian', 9.4120000, 125.9520000, 3600, '[[9.422,125.942],[9.422,125.962],[9.402,125.962],[9.402,125.942]]'),
(12, 'Saca (Poblacion)', 9.3580000, 125.9180000, 1800, '[[9.367,125.908],[9.367,125.928],[9.349,125.928],[9.349,125.908]]'),
(14, 'Tag-Anito', 9.4300000, 125.9350000, 4800, '[[9.442,125.922],[9.442,125.948],[9.418,125.948],[9.418,125.922]]'),
(15, 'Pantukan', 9.4200000, 125.9600000, 3000, '[[9.430,125.950],[9.430,125.970],[9.410,125.970],[9.410,125.950]]');

-- --------------------------------------------------------

--
-- Table structure for table `disease_cases`
--

CREATE TABLE `disease_cases` (
  `id` int(11) NOT NULL,
  `case_code` varchar(32) NOT NULL,
  `disease_type` enum('Dengue','Malaria','Leptospirosis') NOT NULL,
  `patient_ref` varchar(120) NOT NULL,
  `barangay_id` int(11) NOT NULL,
  `location_detail` varchar(180) DEFAULT '',
  `date_reported` date NOT NULL,
  `lat` decimal(10,7) NOT NULL,
  `lng` decimal(10,7) NOT NULL,
  `status` enum('Active','Under Treatment','Recovered','Referred') NOT NULL DEFAULT 'Active',
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `disease_cases`
--

INSERT INTO `disease_cases` (`id`, `case_code`, `disease_type`, `patient_ref`, `barangay_id`, `location_detail`, `date_reported`, `lat`, `lng`, `status`, `notes`, `created_by`, `created_at`) VALUES
(1, 'FM-2026-0001', 'Dengue', 'CRR-01001', 1, 'Adlay sitio A', '2026-02-23', 9.4057000, 125.9192000, 'Referred', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(2, 'FM-2026-0002', 'Dengue', 'CRR-01002', 1, 'Adlay sitio B', '2026-06-12', 9.4106000, 125.9221000, 'Recovered', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(3, 'FM-2026-0003', 'Dengue', 'CRR-01003', 1, 'Adlay sitio C', '2026-09-17', 9.4079000, 125.9198000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(4, 'FM-2026-0004', 'Dengue', 'CRR-01004', 1, 'Adlay sitio D', '2026-02-10', 9.4040000, 125.9210000, 'Recovered', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(5, 'FM-2026-0005', 'Dengue', 'CRR-01005', 1, 'Adlay sitio E', '2026-01-25', 9.4040000, 125.9190000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(6, 'FM-2026-0006', 'Dengue', 'CRR-01006', 1, 'Adlay sitio F', '2026-07-12', 9.4048000, 125.9176000, 'Active', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(7, 'FM-2026-0007', 'Dengue', 'CRR-01007', 1, 'Adlay sitio A', '2026-01-26', 9.4083000, 125.9228000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(8, 'FM-2026-0008', 'Dengue', 'CRR-01008', 1, 'Adlay sitio B', '2026-08-21', 9.4086000, 125.9229000, 'Recovered', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(9, 'FM-2026-0009', 'Dengue', 'CRR-01009', 1, 'Adlay sitio C', '2026-05-07', 9.4062000, 125.9172000, 'Recovered', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(10, 'FM-2026-0010', 'Dengue', 'CRR-01010', 1, 'Adlay sitio D', '2026-07-10', 9.4108000, 125.9200000, 'Active', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(11, 'FM-2026-0011', 'Dengue', 'CRR-01011', 1, 'Adlay sitio E', '2026-05-28', 9.4040000, 125.9174000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(12, 'FM-2026-0012', 'Dengue', 'CRR-01012', 1, 'Adlay sitio F', '2026-08-18', 9.4098000, 125.9226000, 'Active', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(13, 'FM-2026-0013', 'Dengue', 'CRR-01013', 1, 'Adlay sitio A', '2026-04-15', 9.4057000, 125.9220000, 'Active', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(14, 'FM-2026-0014', 'Dengue', 'CRR-01014', 1, 'Adlay sitio B', '2026-03-28', 9.4111000, 125.9169000, 'Referred', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(15, 'FM-2026-0015', 'Dengue', 'CRR-01015', 1, 'Adlay sitio C', '2026-06-24', 9.4116000, 125.9173000, 'Recovered', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(16, 'FM-2026-0016', 'Dengue', 'CRR-01016', 1, 'Adlay sitio D', '2026-03-05', 9.4065000, 125.9148000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(17, 'FM-2026-0017', 'Dengue', 'CRR-01017', 1, 'Adlay sitio E', '2026-06-23', 9.4059000, 125.9195000, 'Recovered', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(18, 'FM-2026-0018', 'Dengue', 'CRR-01018', 1, 'Adlay sitio F', '2026-05-10', 9.4098000, 125.9199000, 'Recovered', 'Dengue case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(19, 'FM-2026-0019', 'Malaria', 'CRR-01019', 1, 'Adlay sitio A', '2026-06-29', 9.4098000, 125.9163000, 'Referred', 'Malaria case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(20, 'FM-2026-0020', 'Malaria', 'CRR-01020', 1, 'Adlay sitio B', '2026-04-24', 9.4115000, 125.9180000, 'Active', 'Malaria case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(21, 'FM-2026-0021', 'Malaria', 'CRR-01021', 1, 'Adlay sitio C', '2026-01-24', 9.4084000, 125.9213000, 'Under Treatment', 'Malaria case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(22, 'FM-2026-0022', 'Malaria', 'CRR-01022', 1, 'Adlay sitio D', '2026-02-22', 9.4120000, 125.9156000, 'Recovered', 'Malaria case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(23, 'FM-2026-0023', 'Leptospirosis', 'CRR-01023', 1, 'Adlay sitio A', '2026-06-18', 9.4086000, 125.9168000, 'Referred', 'Leptospirosis case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(24, 'FM-2026-0024', 'Leptospirosis', 'CRR-01024', 1, 'Adlay sitio B', '2026-05-02', 9.4099000, 125.9223000, 'Referred', 'Leptospirosis case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(25, 'FM-2026-0025', 'Leptospirosis', 'CRR-01025', 1, 'Adlay sitio C', '2026-02-08', 9.4098000, 125.9224000, 'Recovered', 'Leptospirosis case recorded during RHU surveillance in Adlay.', 1, '2026-10-07 12:29:31'),
(26, 'FM-2026-0026', 'Dengue', 'CRR-01026', 14, 'Tag-anito sitio A', '2026-04-13', 9.4279000, 125.9333000, 'Recovered', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(27, 'FM-2026-0027', 'Dengue', 'CRR-01027', 14, 'Tag-anito sitio B', '2026-07-11', 9.4318000, 125.9348000, 'Referred', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(28, 'FM-2026-0028', 'Dengue', 'CRR-01028', 14, 'Tag-anito sitio C', '2026-04-08', 9.4339000, 125.9345000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(29, 'FM-2026-0029', 'Dengue', 'CRR-01029', 14, 'Tag-anito sitio D', '2026-08-21', 9.4310000, 125.9395000, 'Recovered', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(30, 'FM-2026-0030', 'Dengue', 'CRR-01030', 14, 'Tag-anito sitio E', '2026-05-04', 9.4327000, 125.9330000, 'Recovered', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(31, 'FM-2026-0031', 'Dengue', 'CRR-01031', 14, 'Tag-anito sitio F', '2026-02-20', 9.4345000, 125.9377000, 'Referred', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(32, 'FM-2026-0032', 'Dengue', 'CRR-01032', 14, 'Tag-anito sitio A', '2026-03-01', 9.4290000, 125.9354000, 'Recovered', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(33, 'FM-2026-0033', 'Dengue', 'CRR-01033', 14, 'Tag-anito sitio B', '2026-04-08', 9.4315000, 125.9339000, 'Referred', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(34, 'FM-2026-0034', 'Dengue', 'CRR-01034', 14, 'Tag-anito sitio C', '2026-03-10', 9.4338000, 125.9363000, 'Active', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(35, 'FM-2026-0035', 'Dengue', 'CRR-01035', 14, 'Tag-anito sitio D', '2026-02-15', 9.4293000, 125.9387000, 'Referred', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(36, 'FM-2026-0036', 'Dengue', 'CRR-01036', 14, 'Tag-anito sitio E', '2026-04-27', 9.4257000, 125.9360000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(37, 'FM-2026-0037', 'Dengue', 'CRR-01037', 14, 'Tag-anito sitio F', '2026-03-24', 9.4286000, 125.9336000, 'Referred', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(38, 'FM-2026-0038', 'Dengue', 'CRR-01038', 14, 'Tag-anito sitio A', '2026-02-25', 9.4293000, 125.9334000, 'Referred', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(39, 'FM-2026-0039', 'Dengue', 'CRR-01039', 14, 'Tag-anito sitio B', '2026-05-13', 9.4290000, 125.9331000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(40, 'FM-2026-0040', 'Dengue', 'CRR-01040', 14, 'Tag-anito sitio C', '2026-07-19', 9.4311000, 125.9344000, 'Active', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(41, 'FM-2026-0041', 'Dengue', 'CRR-01041', 14, 'Tag-anito sitio D', '2026-05-07', 9.4324000, 125.9331000, 'Referred', 'Dengue case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(42, 'FM-2026-0042', 'Malaria', 'CRR-01042', 14, 'Tag-anito sitio A', '2026-06-27', 9.4310000, 125.9324000, 'Under Treatment', 'Malaria case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(43, 'FM-2026-0043', 'Malaria', 'CRR-01043', 14, 'Tag-anito sitio B', '2026-01-17', 9.4267000, 125.9380000, 'Active', 'Malaria case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(44, 'FM-2026-0044', 'Malaria', 'CRR-01044', 14, 'Tag-anito sitio C', '2026-03-20', 9.4271000, 125.9376000, 'Recovered', 'Malaria case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(45, 'FM-2026-0045', 'Malaria', 'CRR-01045', 14, 'Tag-anito sitio D', '2026-03-31', 9.4299000, 125.9326000, 'Referred', 'Malaria case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(46, 'FM-2026-0046', 'Malaria', 'CRR-01046', 14, 'Tag-anito sitio E', '2026-06-28', 9.4311000, 125.9338000, 'Active', 'Malaria case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(47, 'FM-2026-0047', 'Leptospirosis', 'CRR-01047', 14, 'Tag-anito sitio A', '2026-07-20', 9.4296000, 125.9366000, 'Active', 'Leptospirosis case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(48, 'FM-2026-0048', 'Leptospirosis', 'CRR-01048', 14, 'Tag-anito sitio B', '2026-02-28', 9.4321000, 125.9357000, 'Under Treatment', 'Leptospirosis case recorded during RHU surveillance in Tag-anito.', 1, '2026-10-07 12:29:31'),
(49, 'FM-2026-0049', 'Dengue', 'CRR-01049', 11, 'Panikian sitio A', '2026-06-11', 9.4156000, 125.9517000, 'Referred', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(50, 'FM-2026-0050', 'Dengue', 'CRR-01050', 11, 'Panikian sitio B', '2026-02-20', 9.4075000, 125.9510000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(51, 'FM-2026-0051', 'Dengue', 'CRR-01051', 11, 'Panikian sitio C', '2026-04-05', 9.4158000, 125.9554000, 'Referred', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(52, 'FM-2026-0052', 'Dengue', 'CRR-01052', 11, 'Panikian sitio D', '2026-03-19', 9.4141000, 125.9517000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(53, 'FM-2026-0053', 'Dengue', 'CRR-01053', 11, 'Panikian sitio E', '2026-01-30', 9.4100000, 125.9520000, 'Recovered', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(54, 'FM-2026-0054', 'Dengue', 'CRR-01054', 11, 'Panikian sitio F', '2026-06-30', 9.4160000, 125.9545000, 'Recovered', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(55, 'FM-2026-0055', 'Dengue', 'CRR-01055', 11, 'Panikian sitio A', '2026-01-11', 9.4136000, 125.9553000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(56, 'FM-2026-0056', 'Dengue', 'CRR-01056', 11, 'Panikian sitio B', '2026-07-21', 9.4125000, 125.9505000, 'Active', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(57, 'FM-2026-0057', 'Dengue', 'CRR-01057', 11, 'Panikian sitio C', '2026-06-30', 9.4130000, 125.9490000, 'Recovered', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(58, 'FM-2026-0058', 'Dengue', 'CRR-01058', 11, 'Panikian sitio D', '2026-02-19', 9.4111000, 125.9509000, 'Recovered', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(59, 'FM-2026-0059', 'Dengue', 'CRR-01059', 11, 'Panikian sitio E', '2026-01-17', 9.4075000, 125.9563000, 'Recovered', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(60, 'FM-2026-0060', 'Dengue', 'CRR-01060', 11, 'Panikian sitio F', '2026-06-07', 9.4085000, 125.9544000, 'Referred', 'Dengue case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(61, 'FM-2026-0061', 'Malaria', 'CRR-01061', 11, 'Panikian sitio A', '2026-03-21', 9.4077000, 125.9502000, 'Under Treatment', 'Malaria case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(62, 'FM-2026-0062', 'Malaria', 'CRR-01062', 11, 'Panikian sitio B', '2026-07-09', 9.4152000, 125.9542000, 'Recovered', 'Malaria case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(63, 'FM-2026-0063', 'Malaria', 'CRR-01063', 11, 'Panikian sitio C', '2026-05-10', 9.4126000, 125.9501000, 'Active', 'Malaria case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(64, 'FM-2026-0064', 'Leptospirosis', 'CRR-01064', 11, 'Panikian sitio A', '2026-03-10', 9.4155000, 125.9527000, 'Under Treatment', 'Leptospirosis case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(65, 'FM-2026-0065', 'Leptospirosis', 'CRR-01065', 11, 'Panikian sitio B', '2026-01-19', 9.4164000, 125.9497000, 'Recovered', 'Leptospirosis case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(66, 'FM-2026-0066', 'Leptospirosis', 'CRR-01066', 11, 'Panikian sitio C', '2026-08-24', 9.4089000, 125.9499000, 'Active', 'Leptospirosis case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(67, 'FM-2026-0067', 'Leptospirosis', 'CRR-01067', 11, 'Panikian sitio D', '2026-02-21', 9.4121000, 125.9553000, 'Referred', 'Leptospirosis case recorded during RHU surveillance in Panikian.', 1, '2026-10-07 12:29:31'),
(68, 'FM-2026-0068', 'Dengue', 'CRR-01068', 9, 'Embarcadero sitio A', '2026-05-26', 9.3666000, 125.9537000, 'Referred', 'Dengue case recorded during RHU surveillance in Embarcadero.', 1, '2026-10-07 12:29:31'),
(69, 'FM-2026-0069', 'Dengue', 'CRR-01069', 9, 'Embarcadero sitio B', '2026-06-29', 9.3670000, 125.9495000, 'Active', 'Dengue case recorded during RHU surveillance in Embarcadero.', 1, '2026-10-07 12:29:31'),
(70, 'FM-2026-0070', 'Dengue', 'CRR-01070', 9, 'Embarcadero sitio C', '2026-08-24', 9.3723000, 125.9500000, 'Active', 'Dengue case recorded during RHU surveillance in Embarcadero.', 1, '2026-10-07 12:29:31'),
(71, 'FM-2026-0071', 'Dengue', 'CRR-01071', 9, 'Embarcadero sitio D', '2026-01-26', 9.3726000, 125.9498000, 'Active', 'Dengue case recorded during RHU surveillance in Embarcadero.', 1, '2026-10-07 12:29:31'),
(72, 'FM-2026-0072', 'Dengue', 'CRR-01072', 9, 'Embarcadero sitio E', '2026-06-25', 9.3748000, 125.9504000, 'Recovered', 'Dengue case recorded during RHU surveillance in Embarcadero.', 1, '2026-10-07 12:29:31'),
(73, 'FM-2026-0073', 'Dengue', 'CRR-01073', 9, 'Embarcadero sitio F', '2026-02-04', 9.3715000, 125.9487000, 'Recovered', 'Dengue case recorded during RHU surveillance in Embarcadero.', 1, '2026-10-07 12:29:31'),
(74, 'FM-2026-0074', 'Malaria', 'CRR-01074', 9, 'Embarcadero sitio A', '2026-03-02', 9.3699000, 125.9528000, 'Referred', 'Malaria case recorded during RHU surveillance in Embarcadero.', 1, '2026-10-07 12:29:31'),
(75, 'FM-2026-0075', 'Leptospirosis', 'CRR-01075', 9, 'Embarcadero sitio A', '2026-09-08', 9.3728000, 125.9500000, 'Active', 'Leptospirosis case recorded during RHU surveillance in Embarcadero.', 1, '2026-10-07 12:29:31'),
(76, 'FM-2026-0076', 'Leptospirosis', 'CRR-01076', 9, 'Embarcadero sitio B', '2026-06-05', 9.3699000, 125.9508000, 'Under Treatment', 'Leptospirosis case recorded during RHU surveillance in Embarcadero.', 1, '2026-10-07 12:29:31'),
(88, 'FM-2026-0088', 'Dengue', 'CRR-01088', 7, 'Dahican sitio A', '2026-05-23', 9.3524000, 125.9867000, 'Active', 'Dengue case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(89, 'FM-2026-0089', 'Dengue', 'CRR-01089', 7, 'Dahican sitio B', '2026-08-26', 9.3539000, 125.9858000, 'Recovered', 'Dengue case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(90, 'FM-2026-0090', 'Dengue', 'CRR-01090', 7, 'Dahican sitio C', '2026-08-31', 9.3486000, 125.9887000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(91, 'FM-2026-0091', 'Dengue', 'CRR-01091', 7, 'Dahican sitio D', '2026-01-10', 9.3494000, 125.9905000, 'Active', 'Dengue case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(92, 'FM-2026-0092', 'Malaria', 'CRR-01092', 7, 'Dahican sitio A', '2026-05-25', 9.3545000, 125.9875000, 'Recovered', 'Malaria case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(93, 'FM-2026-0093', 'Malaria', 'CRR-01093', 7, 'Dahican sitio B', '2026-08-24', 9.3499000, 125.9839000, 'Active', 'Malaria case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(94, 'FM-2026-0094', 'Leptospirosis', 'CRR-01094', 7, 'Dahican sitio A', '2026-05-12', 9.3479000, 125.9913000, 'Under Treatment', 'Leptospirosis case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(95, 'FM-2026-0095', 'Leptospirosis', 'CRR-01095', 7, 'Dahican sitio B', '2026-05-09', 9.3526000, 125.9864000, 'Recovered', 'Leptospirosis case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(96, 'FM-2026-0096', 'Leptospirosis', 'CRR-01096', 7, 'Dahican sitio C', '2026-06-14', 9.3525000, 125.9889000, 'Under Treatment', 'Leptospirosis case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(97, 'FM-2026-0097', 'Leptospirosis', 'CRR-01097', 7, 'Dahican sitio D', '2026-05-14', 9.3489000, 125.9896000, 'Under Treatment', 'Leptospirosis case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(98, 'FM-2026-0098', 'Leptospirosis', 'CRR-01098', 7, 'Dahican sitio E', '2026-01-16', 9.3524000, 125.9882000, 'Referred', 'Leptospirosis case recorded during RHU surveillance in Dahican.', 1, '2026-10-07 12:29:31'),
(99, 'FM-2026-0099', 'Dengue', 'CRR-01099', 3, 'Bacolod sitio A', '2026-05-06', 9.3643000, 125.9599000, 'Recovered', 'Dengue case recorded during RHU surveillance in Bacolod.', 1, '2026-10-07 12:29:31'),
(100, 'FM-2026-0100', 'Dengue', 'CRR-01100', 3, 'Bacolod sitio B', '2026-06-03', 9.3569000, 125.9576000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Bacolod.', 1, '2026-10-07 12:29:31'),
(101, 'FM-2026-0101', 'Dengue', 'CRR-01101', 3, 'Bacolod sitio C', '2026-04-13', 9.3619000, 125.9605000, 'Recovered', 'Dengue case recorded during RHU surveillance in Bacolod.', 1, '2026-10-07 12:29:31'),
(102, 'FM-2026-0102', 'Dengue', 'CRR-01102', 3, 'Bacolod sitio D', '2026-05-31', 9.3596000, 125.9626000, 'Active', 'Dengue case recorded during RHU surveillance in Bacolod.', 1, '2026-10-07 12:29:31'),
(103, 'FM-2026-0103', 'Dengue', 'CRR-01103', 3, 'Bacolod sitio E', '2026-09-23', 9.3619000, 125.9646000, 'Active', 'Dengue case recorded during RHU surveillance in Bacolod.', 1, '2026-10-07 12:29:31'),
(104, 'FM-2026-0104', 'Malaria', 'CRR-01104', 3, 'Bacolod sitio A', '2026-04-14', 9.3628000, 125.9621000, 'Active', 'Malaria case recorded during RHU surveillance in Bacolod.', 1, '2026-10-07 12:29:31'),
(105, 'FM-2026-0105', 'Leptospirosis', 'CRR-01105', 3, 'Bacolod sitio A', '2026-07-10', 9.3588000, 125.9607000, 'Referred', 'Leptospirosis case recorded during RHU surveillance in Bacolod.', 1, '2026-10-07 12:29:31'),
(106, 'FM-2026-0106', 'Leptospirosis', 'CRR-01106', 3, 'Bacolod sitio B', '2026-08-10', 9.3641000, 125.9629000, 'Active', 'Leptospirosis case recorded during RHU surveillance in Bacolod.', 1, '2026-10-07 12:29:31'),
(107, 'FM-2026-0107', 'Dengue', 'CRR-01107', 2, 'Babuyan sitio A', '2026-02-04', 9.3926000, 125.9423000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Babuyan.', 1, '2026-10-07 12:29:31'),
(108, 'FM-2026-0108', 'Dengue', 'CRR-01108', 2, 'Babuyan sitio B', '2026-03-16', 9.3950000, 125.9391000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Babuyan.', 1, '2026-10-07 12:29:31'),
(109, 'FM-2026-0109', 'Dengue', 'CRR-01109', 2, 'Babuyan sitio C', '2026-06-03', 9.3964000, 125.9364000, 'Referred', 'Dengue case recorded during RHU surveillance in Babuyan.', 1, '2026-10-07 12:29:31'),
(110, 'FM-2026-0110', 'Dengue', 'CRR-01110', 2, 'Babuyan sitio D', '2026-09-12', 9.3955000, 125.9404000, 'Active', 'Dengue case recorded during RHU surveillance in Babuyan.', 1, '2026-10-07 12:29:31'),
(111, 'FM-2026-0111', 'Malaria', 'CRR-01111', 2, 'Babuyan sitio A', '2026-01-18', 9.3955000, 125.9339000, 'Recovered', 'Malaria case recorded during RHU surveillance in Babuyan.', 1, '2026-10-07 12:29:31'),
(112, 'FM-2026-0112', 'Malaria', 'CRR-01112', 2, 'Babuyan sitio B', '2026-01-15', 9.3959000, 125.9395000, 'Recovered', 'Malaria case recorded during RHU surveillance in Babuyan.', 1, '2026-10-07 12:29:31'),
(113, 'FM-2026-0113', 'Malaria', 'CRR-01113', 2, 'Babuyan sitio C', '2026-08-29', 9.3935000, 125.9359000, 'Recovered', 'Malaria case recorded during RHU surveillance in Babuyan.', 1, '2026-10-07 12:29:31'),
(114, 'FM-2026-0114', 'Leptospirosis', 'CRR-01114', 2, 'Babuyan sitio A', '2026-06-10', 9.3945000, 125.9364000, 'Active', 'Leptospirosis case recorded during RHU surveillance in Babuyan.', 1, '2026-10-07 12:29:31'),
(115, 'FM-2026-0115', 'Dengue', 'CRR-01115', 5, 'Bon-ot sitio A', '2026-06-16', 9.3838000, 125.9071000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Bon-ot.', 1, '2026-10-07 12:29:31'),
(116, 'FM-2026-0116', 'Dengue', 'CRR-01116', 5, 'Bon-ot sitio B', '2026-01-28', 9.3828000, 125.9023000, 'Active', 'Dengue case recorded during RHU surveillance in Bon-ot.', 1, '2026-10-07 12:29:31'),
(117, 'FM-2026-0117', 'Dengue', 'CRR-01117', 5, 'Bon-ot sitio C', '2026-06-04', 9.3853000, 125.9030000, 'Recovered', 'Dengue case recorded during RHU surveillance in Bon-ot.', 1, '2026-10-07 12:29:31'),
(118, 'FM-2026-0118', 'Malaria', 'CRR-01118', 5, 'Bon-ot sitio A', '2026-07-01', 9.3823000, 125.9053000, 'Under Treatment', 'Malaria case recorded during RHU surveillance in Bon-ot.', 1, '2026-10-07 12:29:31'),
(119, 'FM-2026-0119', 'Malaria', 'CRR-01119', 5, 'Bon-ot sitio B', '2026-05-24', 9.3876000, 125.9029000, 'Under Treatment', 'Malaria case recorded during RHU surveillance in Bon-ot.', 1, '2026-10-07 12:29:31'),
(120, 'FM-2026-0120', 'Malaria', 'CRR-01120', 5, 'Bon-ot sitio C', '2026-04-30', 9.3827000, 125.9095000, 'Referred', 'Malaria case recorded during RHU surveillance in Bon-ot.', 1, '2026-10-07 12:29:31'),
(121, 'FM-2026-0121', 'Malaria', 'CRR-01121', 5, 'Bon-ot sitio D', '2026-09-15', 9.3877000, 125.9029000, 'Under Treatment', 'Malaria case recorded during RHU surveillance in Bon-ot.', 1, '2026-10-07 12:29:31'),
(122, 'FM-2026-0122', 'Leptospirosis', 'CRR-01122', 5, 'Bon-ot sitio A', '2026-07-23', 9.3839000, 125.9095000, 'Active', 'Leptospirosis case recorded during RHU surveillance in Bon-ot.', 1, '2026-10-07 12:29:31'),
(123, 'FM-2026-0123', 'Dengue', 'CRR-01123', 8, 'Doyos sitio A', '2026-01-11', 9.3770000, 125.9757000, 'Referred', 'Dengue case recorded during RHU surveillance in Doyos.', 1, '2026-10-07 12:29:31'),
(124, 'FM-2026-0124', 'Dengue', 'CRR-01124', 8, 'Doyos sitio B', '2026-02-24', 9.3749000, 125.9721000, 'Referred', 'Dengue case recorded during RHU surveillance in Doyos.', 1, '2026-10-07 12:29:31'),
(125, 'FM-2026-0125', 'Dengue', 'CRR-01125', 8, 'Doyos sitio C', '2026-02-04', 9.3772000, 125.9685000, 'Active', 'Dengue case recorded during RHU surveillance in Doyos.', 1, '2026-10-07 12:29:31'),
(126, 'FM-2026-0126', 'Malaria', 'CRR-01126', 8, 'Doyos sitio A', '2026-04-29', 9.3759000, 125.9734000, 'Active', 'Malaria case recorded during RHU surveillance in Doyos.', 1, '2026-10-07 12:29:31'),
(127, 'FM-2026-0127', 'Leptospirosis', 'CRR-01127', 8, 'Doyos sitio A', '2026-05-13', 9.3793000, 125.9739000, 'Referred', 'Leptospirosis case recorded during RHU surveillance in Doyos.', 1, '2026-10-07 12:29:31'),
(128, 'FM-2026-0128', 'Leptospirosis', 'CRR-01128', 8, 'Doyos sitio B', '2026-02-19', 9.3776000, 125.9755000, 'Recovered', 'Leptospirosis case recorded during RHU surveillance in Doyos.', 1, '2026-10-07 12:29:31'),
(129, 'FM-2026-0129', 'Dengue', 'CRR-01129', 10, 'Gamot sitio A', '2026-01-15', 9.3401000, 125.9721000, 'Under Treatment', 'Dengue case recorded during RHU surveillance in Gamot.', 1, '2026-10-07 12:29:31'),
(130, 'FM-2026-0130', 'Dengue', 'CRR-01130', 10, 'Gamot sitio B', '2026-04-10', 9.3396000, 125.9689000, 'Recovered', 'Dengue case recorded during RHU surveillance in Gamot.', 1, '2026-10-07 12:29:31'),
(131, 'FM-2026-0131', 'Malaria', 'CRR-01131', 10, 'Gamot sitio A', '2026-03-20', 9.3403000, 125.9679000, 'Referred', 'Malaria case recorded during RHU surveillance in Gamot.', 1, '2026-10-07 12:29:31'),
(132, 'FM-2026-0132', 'Leptospirosis', 'CRR-01132', 10, 'Gamot sitio A', '2026-02-22', 9.3351000, 125.9739000, 'Referred', 'Leptospirosis case recorded during RHU surveillance in Gamot.', 1, '2026-10-07 12:29:31'),
(133, 'FM-2026-0133', 'Leptospirosis', 'CRR-01133', 10, 'Gamot sitio B', '2026-01-16', 9.3371000, 125.9736000, 'Referred', 'Leptospirosis case recorded during RHU surveillance in Gamot.', 1, '2026-10-07 12:29:31'),
(134, 'FM-2026-0134', 'Leptospirosis', 'CRR-01134', 10, 'Gamot sitio C', '2026-07-08', 9.3370000, 125.9688000, 'Under Treatment', 'Leptospirosis case recorded during RHU surveillance in Gamot.', 1, '2026-10-07 12:29:31'),
(135, 'FM-2026-0135', 'Dengue', 'CRR-01135', 12, 'Saca sitio A', '2026-04-09', 9.3539000, 125.9220000, 'Active', 'Dengue case recorded during RHU surveillance in Saca.', 1, '2026-10-07 12:29:31'),
(136, 'FM-2026-0136', 'Dengue', 'CRR-01136', 12, 'Saca sitio B', '2026-05-20', 9.3610000, 125.9163000, 'Recovered', 'Dengue case recorded during RHU surveillance in Saca.', 1, '2026-10-07 12:29:31'),
(137, 'FM-2026-0137', 'Malaria', 'CRR-01137', 12, 'Saca sitio A', '2026-07-21', 9.3553000, 125.9212000, 'Recovered', 'Malaria case recorded during RHU surveillance in Saca.', 1, '2026-10-07 12:29:31'),
(138, 'FM-2026-0138', 'Leptospirosis', 'CRR-01138', 12, 'Saca sitio A', '2026-09-07', 9.3609000, 125.9190000, 'Under Treatment', 'Leptospirosis case recorded during RHU surveillance in Saca.', 1, '2026-10-07 12:29:31'),
(139, 'FM-2026-0139', 'Leptospirosis', 'CRR-01139', 12, 'Saca sitio B', '2026-08-01', 9.3555000, 125.9165000, 'Referred', 'Leptospirosis case recorded during RHU surveillance in Saca.', 1, '2026-10-07 12:29:31'),
(140, 'FM-2026-0140', 'Dengue', 'CRR-01140', 4, 'Bayogo sitio A', '2026-05-28', 9.3426000, 125.9359000, 'Active', 'Dengue case recorded during RHU surveillance in Bayogo.', 1, '2026-10-07 12:29:31'),
(141, 'FM-2026-0141', 'Dengue', 'CRR-01141', 4, 'Bayogo sitio B', '2026-06-12', 9.3429000, 125.9326000, 'Referred', 'Dengue case recorded during RHU surveillance in Bayogo.', 1, '2026-10-07 12:29:31'),
(142, 'FM-2026-0142', 'Malaria', 'CRR-01142', 4, 'Bayogo sitio A', '2026-09-10', 9.3480000, 125.9297000, 'Referred', 'Malaria case recorded during RHU surveillance in Bayogo.', 1, '2026-10-07 12:29:32'),
(143, 'FM-2026-0143', 'Malaria', 'CRR-01143', 4, 'Bayogo sitio B', '2026-03-19', 9.3442000, 125.9326000, 'Active', 'Malaria case recorded during RHU surveillance in Bayogo.', 1, '2026-10-07 12:29:32'),
(144, 'FM-2026-0144', 'Leptospirosis', 'CRR-01144', 4, 'Bayogo sitio A', '2026-02-28', 9.3494000, 125.9306000, 'Referred', 'Leptospirosis case recorded during RHU surveillance in Bayogo.', 1, '2026-10-07 12:29:32'),
(145, 'FM-2026-0145', 'Dengue', 'CRR-01145', 6, 'Caglayag sitio A', '2026-08-15', 9.3250000, 125.9600000, 'Active', 'Dengue case recorded during RHU surveillance in Caglayag.', 1, '2026-10-07 12:29:32'),
(146, 'FM-2026-0146', 'Dengue', 'CRR-01146', 6, 'Caglayag sitio B', '2026-08-17', 9.3278000, 125.9536000, 'Recovered', 'Dengue case recorded during RHU surveillance in Caglayag.', 1, '2026-10-07 12:29:32'),
(147, 'FM-2026-0147', 'Malaria', 'CRR-01147', 6, 'Caglayag sitio A', '2026-06-20', 9.3242000, 125.9575000, 'Active', 'Malaria case recorded during RHU surveillance in Caglayag.', 1, '2026-10-07 12:29:32'),
(148, 'FM-2026-0148', 'Leptospirosis', 'CRR-01148', 6, 'Caglayag sitio A', '2026-08-14', 9.3310000, 125.9561000, 'Under Treatment', 'Leptospirosis case recorded during RHU surveillance in Caglayag.', 1, '2026-10-07 12:29:32'),
(149, 'FM-2026-0149', 'Leptospirosis', 'CRR-01149', 6, 'Caglayag sitio B', '2026-04-29', 9.3282000, 125.9606000, 'Recovered', 'Leptospirosis case recorded during RHU surveillance in Caglayag.', 1, '2026-10-07 12:29:32'),
(150, 'FM-2026-0150', 'Leptospirosis', 'CRR-01150', 6, 'Caglayag sitio C', '2026-09-12', 9.3268000, 125.9595000, 'Active', 'Leptospirosis case recorded during RHU surveillance in Caglayag.', 1, '2026-10-07 12:29:32');

-- --------------------------------------------------------

--
-- Table structure for table `hotspots`
--

CREATE TABLE `hotspots` (
  `id` int(11) NOT NULL,
  `cluster_label` varchar(40) NOT NULL,
  `barangay` varchar(80) NOT NULL,
  `disease` varchar(40) NOT NULL,
  `case_count` int(11) NOT NULL,
  `risk_level` enum('Low','Moderate','High') NOT NULL,
  `lat` decimal(10,7) NOT NULL,
  `lng` decimal(10,7) NOT NULL,
  `recommended_action` varchar(255) DEFAULT '',
  `analysis_run_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hotspots`
--

INSERT INTO `hotspots` (`id`, `cluster_label`, `barangay`, `disease`, `case_count`, `risk_level`, `lat`, `lng`, `recommended_action`, `analysis_run_id`) VALUES
(11, 'Cluster 1', 'Tag-Anito', 'Dengue', 42, 'High', 9.4222048, 125.9429095, 'Priority fogging and intensified surveillance within 24–48 hours.', 5),
(12, 'Cluster 2', 'Adlay', 'Dengue', 41, 'High', 9.4009829, 125.9202707, 'Priority fogging and intensified surveillance within 24–48 hours.', 5),
(13, 'Cluster 3', 'Embarcadero (Poblacion)', 'Dengue', 23, 'Moderate', 9.3691130, 125.9602478, 'Schedule fogging this week and continue case monitoring.', 5),
(14, 'Cluster 4', 'Dahican', 'Leptospirosis', 23, 'Moderate', 9.3415304, 125.9756522, 'Schedule fogging this week and continue case monitoring.', 5),
(15, 'Cluster 5', 'Baybay (Poblacion)', 'Dengue', 10, 'Low', 9.3513700, 125.9256400, 'Routine vector control and community information drive.', 5);

-- --------------------------------------------------------

--
-- Table structure for table `network_nodes`
--

CREATE TABLE `network_nodes` (
  `id` int(11) NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(160) NOT NULL,
  `kind` enum('facility','barangay','junction') NOT NULL DEFAULT 'barangay',
  `lat` decimal(10,7) NOT NULL,
  `lng` decimal(10,7) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `network_nodes`
--

INSERT INTO `network_nodes` (`id`, `code`, `name`, `kind`, `lat`, `lng`) VALUES
(1, 'MHO', 'Municipal Health Office', 'facility', 9.3712000, 125.9486000),
(2, 'ADLAY', 'Adlay Barangay Hall / Access Point', 'barangay', 9.4082000, 125.9186000),
(3, 'BABUYAN', 'Babuyan Barangay Hall / Access Point', 'barangay', 9.3920000, 125.9380000),
(4, 'BACOLOD', 'Bacolod Barangay Hall / Access Point', 'barangay', 9.3610000, 125.9620000),
(5, 'BAYOGO', 'Bayogo Barangay Hall / Access Point', 'barangay', 9.3450000, 125.9340000),
(6, 'BONOT', 'Bon-ot Barangay Hall / Access Point', 'barangay', 9.3850000, 125.9050000),
(7, 'CAGLAYAG', 'Caglayag Barangay Hall / Access Point', 'barangay', 9.3280000, 125.9580000),
(8, 'DAHICAN', 'Dahican Barangay Hall / Access Point', 'barangay', 9.3520000, 125.9880000),
(9, 'DOYOS', 'Doyos Barangay Hall / Access Point', 'barangay', 9.3755000, 125.9720000),
(10, 'EMBARCADERO', 'Embarcadero Barangay Hall / Access Point', 'barangay', 9.3708000, 125.9492000),
(11, 'GAMOT', 'Gamot Barangay Hall / Access Point', 'barangay', 9.3370000, 125.9720000),
(12, 'PANIKIAN', 'Panikian Barangay Hall / Access Point', 'barangay', 9.4120000, 125.9520000),
(13, 'SACA', 'Saca Barangay Hall / Access Point', 'barangay', 9.3580000, 125.9180000),
(14, 'SABANG', 'Sabang Barangay Hall / Access Point', 'barangay', 9.3940000, 125.9680000),
(15, 'TAGANITO', 'Tag-anito Barangay Hall / Access Point', 'barangay', 9.4300000, 125.9350000);

-- --------------------------------------------------------

--
-- Table structure for table `road_edges`
--

CREATE TABLE `road_edges` (
  `id` int(11) NOT NULL,
  `from_node` int(11) NOT NULL,
  `to_node` int(11) NOT NULL,
  `road_name` varchar(160) DEFAULT '',
  `distance_km` decimal(8,3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `road_edges`
--

INSERT INTO `road_edges` (`id`, `from_node`, `to_node`, `road_name`, `distance_km`) VALUES
(1, 1, 10, 'National Highway / Poblacion', 0.450),
(2, 1, 9, 'Carrascal Poblacion Road', 2.400),
(3, 1, 4, 'Coastal Road', 1.850),
(4, 1, 13, 'Interior Access Road', 3.100),
(5, 10, 14, 'Coastal Road North', 3.200),
(6, 10, 5, 'Interior Farm-to-Market Road', 3.600),
(7, 9, 8, 'Dahican Access Road', 2.700),
(8, 9, 14, 'North Coastal Connector', 2.550),
(9, 4, 11, 'South Coastal Road', 2.900),
(10, 4, 7, 'Caglayag Road', 4.100),
(11, 11, 7, 'Southern Loop Road', 2.200),
(12, 11, 8, 'Shoreline Access', 2.400),
(13, 5, 13, 'Western Interior Road', 2.050),
(14, 13, 6, 'Bon-ot Access Road', 3.400),
(15, 6, 2, 'Mining Access / Adlay Road', 3.150),
(16, 2, 3, 'Adlay–Babuyan Road', 2.550),
(17, 2, 15, 'Tag-anito Road', 3.050),
(18, 3, 12, 'Panikian Connector', 2.700),
(19, 3, 10, 'Babuyan–Poblacion Road', 3.400),
(20, 12, 15, 'Northern Mining Road', 2.850),
(21, 12, 14, 'Panikian–Sabang Road', 2.950),
(22, 15, 14, 'North Ridge Road', 4.200),
(23, 8, 7, 'Southeast Coastal Road', 3.500),
(24, 5, 7, 'South Interior Link', 3.800);

-- --------------------------------------------------------

--
-- Table structure for table `routes`
--

CREATE TABLE `routes` (
  `id` int(11) NOT NULL,
  `route_code` varchar(40) NOT NULL,
  `start_node_id` int(11) NOT NULL,
  `priority` varchar(20) NOT NULL,
  `total_distance_km` decimal(8,2) NOT NULL,
  `hotspots_covered` int(11) NOT NULL,
  `efficiency` decimal(5,1) NOT NULL,
  `algorithm` varchar(40) NOT NULL DEFAULT 'Floyd-Warshall',
  `summary_json` longtext DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `route_stops`
--

CREATE TABLE `route_stops` (
  `id` int(11) NOT NULL,
  `route_id` int(11) NOT NULL,
  `seq` int(11) NOT NULL,
  `node_id` int(11) NOT NULL,
  `stop_label` varchar(160) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `username` varchar(80) NOT NULL,
  `email` varchar(160) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('Administrator','MHO','RHU') NOT NULL,
  `office` varchar(160) DEFAULT 'Municipal Health Office',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Table structure for table `barangay_risk_status`
--

CREATE TABLE `barangay_risk_status` (
  `barangay_id` int(11) NOT NULL,
  `status` enum('Safe','Risky') NOT NULL,
  `notes` varchar(500) NOT NULL DEFAULT '',
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`barangay_id`),
  KEY `idx_barangay_risk_status_updated_by` (`updated_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Table structure for table `user_profiles`
--

CREATE TABLE `user_profiles` (
  `user_id` int(11) NOT NULL,
  `professional_title` varchar(120) NOT NULL DEFAULT '',
  `background_info` text NOT NULL,
  `interests` text NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Table structure for table `user_profile_photos`
--

CREATE TABLE `user_profile_photos` (
  `user_id` int(11) NOT NULL,
  `mime_type` varchar(32) NOT NULL,
  `photo_data` mediumblob NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `username`, `email`, `password_hash`, `role`, `office`, `is_active`, `last_login`, `created_at`) VALUES
(1, 'Dr. Elena C. Ramirez', 'admin', 'admin@mho.carrascal.gov.ph', '$2y$10$h4.pTyb8htzvs7wfYt0.2uLvjMXNvb2KNlts.osmdiJK70rqv0Dom', 'Administrator', 'Municipal Health Office', 1, '2026-10-07 13:42:25', '2026-10-07 12:29:30'),
(2, 'Nurse Marco D. Villanueva', 'mho', 'mho@carrascal.gov.ph', '$2y$10$h4.pTyb8htzvs7wfYt0.2uLvjMXNvb2KNlts.osmdiJK70rqv0Dom', 'MHO', 'Municipal Health Office', 1, NULL, '2026-10-07 12:29:30'),
(3, 'Midwife Ana L. Sison', 'rhu', 'rhu@carrascal.gov.ph', '$2y$10$h4.pTyb8htzvs7wfYt0.2uLvjMXNvb2KNlts.osmdiJK70rqv0Dom', 'RHU', 'Rural Health Unit', 1, NULL, '2026-10-07 12:29:30'),
(5, 'Jessa Erezo Calda', 'jessa', 'jessa@gmail.com', '$2y$10$3HzIKKjdZZ50ZE380d5GceKVPZoqD2WadUlgWp9/8uBULFdmv/z9m', 'Administrator', 'Municipal Health Office', 1, '2026-11-23 12:53:02', '2026-10-07 14:00:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `analysis_runs`
--
ALTER TABLE `analysis_runs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `barangays`
--
ALTER TABLE `barangays`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `disease_cases`
--
ALTER TABLE `disease_cases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `case_code` (`case_code`),
  ADD KEY `barangay_id` (`barangay_id`);

--
-- Indexes for table `hotspots`
--
ALTER TABLE `hotspots`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `network_nodes`
--
ALTER TABLE `network_nodes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `road_edges`
--
ALTER TABLE `road_edges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `from_node` (`from_node`),
  ADD KEY `to_node` (`to_node`);

--
-- Indexes for table `routes`
--
ALTER TABLE `routes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `route_code` (`route_code`);

--
-- Indexes for table `route_stops`
--
ALTER TABLE `route_stops`
  ADD PRIMARY KEY (`id`),
  ADD KEY `route_id` (`route_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `analysis_runs`
--
ALTER TABLE `analysis_runs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `barangays`
--
ALTER TABLE `barangays`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `disease_cases`
--
ALTER TABLE `disease_cases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT for table `hotspots`
--
ALTER TABLE `hotspots`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `network_nodes`
--
ALTER TABLE `network_nodes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `road_edges`
--
ALTER TABLE `road_edges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `routes`
--
ALTER TABLE `routes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `route_stops`
--
ALTER TABLE `route_stops`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `disease_cases`
--
ALTER TABLE `disease_cases`
  ADD CONSTRAINT `disease_cases_ibfk_1` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`);

--
-- Constraints for table `road_edges`
--
ALTER TABLE `road_edges`
  ADD CONSTRAINT `road_edges_ibfk_1` FOREIGN KEY (`from_node`) REFERENCES `network_nodes` (`id`),
  ADD CONSTRAINT `road_edges_ibfk_2` FOREIGN KEY (`to_node`) REFERENCES `network_nodes` (`id`);

--
-- Constraints for table `route_stops`
--
ALTER TABLE `route_stops`
  ADD CONSTRAINT `route_stops_ibfk_1` FOREIGN KEY (`route_id`) REFERENCES `routes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD CONSTRAINT `fk_user_profiles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_profile_photos`
--
ALTER TABLE `user_profile_photos`
  ADD CONSTRAINT `fk_user_profile_photos_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `barangay_risk_status`
--
ALTER TABLE `barangay_risk_status`
  ADD CONSTRAINT `fk_barangay_risk_status_barangay` FOREIGN KEY (`barangay_id`) REFERENCES `barangays` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_barangay_risk_status_user` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
