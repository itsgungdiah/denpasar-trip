-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 23, 2026 at 11:30 AM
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
-- Database: `denpasar-trip`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Nature', '2026-10-18 17:25:42', '2026-10-18 17:25:42'),
(2, 'Culture', '2026-10-18 17:25:42', '2026-10-18 17:25:42'),
(3, 'Art', '2026-10-18 17:25:42', '2026-10-18 17:25:42'),
(4, 'Culinary', '2026-10-18 17:25:42', '2026-10-18 17:25:42'),
(5, 'Shopping', '2026-10-18 17:25:42', '2026-10-18 17:25:42');

-- --------------------------------------------------------

--
-- Table structure for table `category_destination`
--

CREATE TABLE `category_destination` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `destination_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category_destination`
--

INSERT INTO `category_destination` (`id`, `category_id`, `destination_id`, `created_at`, `updated_at`) VALUES
(4, 2, 4, NULL, NULL),
(5, 3, 4, NULL, NULL),
(6, 4, 5, NULL, NULL),
(7, 5, 5, NULL, NULL),
(8, 2, 6, NULL, NULL),
(9, 3, 6, NULL, NULL),
(12, 3, 8, NULL, NULL),
(13, 2, 8, NULL, NULL),
(14, 5, 9, NULL, NULL),
(15, 4, 9, NULL, NULL),
(16, 2, 9, NULL, NULL),
(17, 5, 10, NULL, NULL),
(18, 3, 10, NULL, NULL),
(19, 2, 10, NULL, NULL),
(20, 1, 11, NULL, NULL),
(21, 2, 11, NULL, NULL),
(22, 1, 12, NULL, NULL),
(23, 2, 13, NULL, NULL),
(24, 3, 13, NULL, NULL),
(28, 1, 15, NULL, NULL),
(29, 2, 16, NULL, NULL),
(30, 3, 16, NULL, NULL),
(31, 1, 17, NULL, NULL),
(32, 4, 17, NULL, NULL),
(33, 1, 18, NULL, NULL),
(34, 3, 18, NULL, NULL),
(35, 5, 19, NULL, NULL),
(36, 4, 19, NULL, NULL),
(37, 2, 19, NULL, NULL),
(38, 2, 20, NULL, NULL),
(39, 3, 20, NULL, NULL),
(40, 2, 21, NULL, NULL),
(41, 3, 21, NULL, NULL),
(43, 3, 23, NULL, NULL),
(44, 2, 23, NULL, NULL),
(45, 3, 24, NULL, NULL),
(46, 2, 24, NULL, NULL),
(47, 3, 25, NULL, NULL),
(48, 2, 25, NULL, NULL),
(49, 3, 26, NULL, NULL),
(50, 4, 26, NULL, NULL),
(51, 2, 26, NULL, NULL),
(52, 3, 27, NULL, NULL),
(53, 2, 27, NULL, NULL),
(54, 2, 28, NULL, NULL),
(55, 1, 28, NULL, NULL),
(56, 3, 29, NULL, NULL),
(57, 2, 29, NULL, NULL),
(60, 3, 31, NULL, NULL),
(61, 4, 31, NULL, NULL),
(62, 2, 31, NULL, NULL),
(63, 1, 31, NULL, NULL),
(64, 5, 31, NULL, NULL),
(65, 3, 32, NULL, NULL),
(66, 2, 32, NULL, NULL),
(67, 1, 32, NULL, NULL),
(68, 3, 33, NULL, NULL),
(69, 2, 33, NULL, NULL),
(70, 5, 33, NULL, NULL),
(71, 3, 34, NULL, NULL),
(72, 2, 34, NULL, NULL),
(73, 3, 35, NULL, NULL),
(74, 4, 35, NULL, NULL),
(75, 5, 35, NULL, NULL),
(76, 4, 36, NULL, NULL),
(77, 5, 36, NULL, NULL),
(78, 4, 37, NULL, NULL),
(79, 5, 37, NULL, NULL),
(80, 4, 38, NULL, NULL),
(81, 5, 38, NULL, NULL),
(82, 2, 39, NULL, NULL),
(83, 1, 39, NULL, NULL),
(84, 4, 40, NULL, NULL),
(85, 2, 40, NULL, NULL),
(86, 1, 40, NULL, NULL),
(87, 4, 41, NULL, NULL),
(88, 2, 41, NULL, NULL),
(89, 1, 41, NULL, NULL),
(90, 4, 42, NULL, NULL),
(91, 2, 42, NULL, NULL),
(92, 1, 42, NULL, NULL),
(93, 4, 43, NULL, NULL),
(94, 2, 43, NULL, NULL),
(95, 1, 43, NULL, NULL),
(96, 1, 44, NULL, NULL),
(97, 1, 45, NULL, NULL),
(98, 1, 46, NULL, NULL),
(99, 1, 47, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `destinations`
--

CREATE TABLE `destinations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `opening_hours` text DEFAULT NULL,
  `entrance_fee` text DEFAULT NULL,
  `average_spending` text DEFAULT NULL,
  `google_maps_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `destinations`
--

INSERT INTO `destinations` (`id`, `name`, `description`, `image`, `opening_hours`, `entrance_fee`, `average_spending`, `google_maps_url`, `created_at`, `updated_at`) VALUES
(4, 'Monumen Bajra Sandhi', 'Monumen bersejarah untuk mengenang perjuangan rakyat Bali. Di dalamnya terdapat diorama perjalanan sejarah Bali dari masa prasejarah hingga perjuangan kemerdekaan, serta ruang peninjauan untuk melihat kawasan Renon dari ketinggian.', 'destinations/XVcG8Kpv3NNeg1bROFwLrPeNbcJZUOdvR6zKxjIq.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\"],\"hours\":\"08.00-17.00\"},{\"days\":[\"Sabtu\"],\"hours\":\"09.00-17.00\"},{\"days\":[\"Minggu\"],\"hours\":\"10.00-17.00\"}],\"notes\":\"Tutup pada hari libur nasional dan internasional.\"}', '{\"type\":\"range\",\"min\":5000,\"max\":100000,\"amount\":null,\"notes\":\"Harga tiket masuk dapat berbeda tergantung kategori wisatawan, seperti wisatawan domestik dewasa, pelajar\\/mahasiswa, anak-anak, maupun wisatawan mancanegara.\"}', '{\"type\":\"range\",\"min\":35000,\"max\":60000,\"amount\":null,\"notes\":\"Rentang pengeluaran dapat berbeda tergantung pilihan makanan, jumlah konsumsi, serta jenis kendaraan. Biaya tiket masuk, transportasi menuju lokasi, dan pengeluaran pribadi lainnya tidak termasuk dalam estimasi ini.\"}', 'https://maps.app.goo.gl/6mJ4rUTkoVs4SEPa8?g_st=ic', '2026-10-18 22:56:28', '2026-12-05 19:20:17'),
(5, 'Living World', 'Pusat perbelanjaan modern di Denpasar Utara dengan tenant fashion, kebutuhan rumah tangga, hiburan, supermarket, restoran, dan kafe. Cocok untuk wisata belanja, kuliner, serta rekreasi keluarga.', 'destinations/R2RcWUuBhsWUsj7ANlT9NjGjtkwOasBpXSYpIGlp.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"10.00-22.00\"}],\"notes\":\"\"}', '{\"type\":\"range\",\"min\":2000,\"max\":5000,\"amount\":null,\"notes\":\"Biaya yang tercantum merupakan tarif parkir kendaraan, yaitu sekitar Rp2.000 per jam untuk sepeda motor dan Rp5.000 per jam untuk mobil. Biaya parkir dihitung berdasarkan durasi kendaraan berada di area parkir dan dapat bertambah sesuai lama kunjungan.\"}', '{\"type\":\"range\",\"min\":50000,\"max\":100000,\"amount\":null,\"notes\":\"Perkiraan pengeluaran mencakup biaya makan, minum, dan camilan selama berkunjung. Besarnya pengeluaran dapat berbeda tergantung pilihan tenant, toko, dan lain-lain.\"}', 'https://maps.app.goo.gl/25jiz8npiTLxAq1t8?g_st=ic', '2026-10-18 23:12:52', '2026-12-05 19:24:27'),
(6, 'Museum Bali', 'Museum etnografi yang menyimpan koleksi arkeologi, benda seni, perlengkapan upacara, tekstil, dan artefak yang menggambarkan kehidupan serta perkembangan kebudayaan Bali. Kompleksnya juga menampilkan arsitektur tradisional Bali.', 'destinations/WHQ5DaK3fdjvlmx4AHVye29mdVnJj1dm2qoql7mP.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"08.00-17.00\"}],\"notes\":\"Tutup lebih awal pada hari jumat, pukul 14.30 WITA.\"}', '{\"type\":\"range\",\"min\":5000,\"max\":100000,\"amount\":null,\"notes\":\"Tarif tiket masuk berbeda sesuai kategori wisatawan (Mancanegara, Nusantara, serta Pelajar\\/Mahasiswa lokal maupun luar Bali) dan kelompok usia (Dewasa\\/Anak-anak).\"}', '{\"type\":\"range\",\"min\":35000,\"max\":60000,\"amount\":null,\"notes\":\"Estimasi berdasarkan tarif parkir resmi area Renon serta rata-rata harga konsumsi di gerai UMKM\\/kaki lima hingga rumah makan sekitar, tidak termasuk harga tiket masuk.\"}', 'https://maps.app.goo.gl/KdQjovxSduYrS8K38', '2026-10-19 00:43:19', '2026-12-05 20:38:11'),
(8, 'Taman Werdhi Budaya', 'Kompleks pusat seni dan budaya Bali yang memiliki gedung pertunjukan, ruang pamer, dan area terbuka. Tempat ini menjadi lokasi utama Pesta Kesenian Bali serta berbagai pementasan dan kegiatan seni tradisional.', 'destinations/0rPEJOw5XQIAQoJwbM7isD7IssYgMnhrunK6gaIM.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"07.30–15.30\"}],\"notes\":\"Area kompleks umumnya dapat dikunjungi pada siang hari, jadwal gedung mengikuti kegiatan. Jadwal dapat berubah saat persiapan atau penyelenggaraan Pesta Kesenian Bali.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":15000,\"max\":50000,\"amount\":null,\"notes\":\"Estimasi biaya minuman\\/camilan sederhana dan tarif parkir sekitar Rp2.000 - Rp5.000. Tidak memasukkan tiket pertunjukan khusus atau transportasi.\"}', 'https://www.google.com/maps/search/?api=1&query=Taman+Werdhi+Budaya+Art+Centre+Denpasar', '2026-12-05 17:50:16', '2026-12-05 20:39:03'),
(9, 'Pasar Badung', 'Pasar tradisional terbesar di pusat Denpasar yang menjual kebutuhan sehari-hari, buah, sayur, rempah, bahan upacara, serta aneka produk lokal. Pengunjung juga dapat mengamati aktivitas perdagangan khas masyarakat setempat.', 'destinations/CLc5FaVyqtGhzCrWNnruwabPaNQcUQYIdulWs3QE.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Aktivitas pasar paling ramai sejak dini hari hingga pagi dan sebagian area tetap aktif pada malam hari.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Gratis. Tidak ada tiket masuk, biaya yang dikeluarkan berasal dari belanja dan parkir.\"}', '{\"type\":\"range\",\"min\":30000,\"max\":100000,\"amount\":null,\"notes\":\"Anggaran ilustratif untuk satu porsi makanan\\/minuman atau pembelian bahan\\/produk lokal skala kecil, ditambah kemungkinan parkir. Bukan data transaksi rata-rata resmi.\"}', 'https://www.google.com/maps/search/?api=1&query=Pasar+Badung+Denpasar', '2026-12-05 17:50:16', '2026-12-05 18:24:27'),
(10, 'Pasar Seni Kumbasari', 'Pasar yang dikenal sebagai tempat mencari kerajinan, kain, pakaian, aksesori, dan cendera mata khas Bali. Lokasinya berseberangan dengan Pasar Badung dan cocok untuk wisata belanja produk lokal.', 'destinations/jse8jsr7Mhp7nu07XObwbnI8o8BZiIJiZF4tSULG.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Jam operasional kios dapat berbeda-beda dan sebagian besar aktivitas belanja berlangsung pada siang hari.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Gratis. Tidak ada tiket masuk, pembelian barang bersifat opsional.\"}', '{\"type\":\"range\",\"min\":40000,\"max\":150000,\"amount\":null,\"notes\":\"Estimasi pembelian satu atau beberapa suvenir kecil\\/kerajinan sederhana. Produk kain, lukisan, dan kerajinan berukuran besar dapat jauh lebih mahal. Harga sangat bergantung pada jenis barang, bahan, kualitas, dan negosiasi dengan pedagang.\"}', 'https://www.google.com/maps/search/?api=1&query=Pasar+Seni+Kumbasari+Denpasar', '2026-12-05 17:50:16', '2026-12-05 18:29:31'),
(11, 'Lapangan Puputan Badung', 'Ruang terbuka hijau di pusat kota yang menjadi tempat warga berolahraga, bersantai, dan berkumpul. Area ini juga memiliki nilai sejarah dan berada dekat Museum Bali serta Pura Agung Jagatnatha.', 'destinations/8EQw1oUPG1tmrktIu0XpWABZIu11YdCz5xpqQkAt.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Ruang publik, dapat dikunjungi setiap hari. Aktivitas warga umumnya ramai pada pagi dan sore hari.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":5000,\"max\":30000,\"amount\":null,\"notes\":\"Estimasi pembelian minuman\\/camilan dari pedagang sekitar dan tarif parkir sekitar Rp2.000 - Rp5.000. Tidak termasuk transportasi.\"}', 'https://www.google.com/maps/search/?api=1&query=Lapangan+Puputan+Badung+Denpasar', '2026-12-05 17:50:16', '2026-12-05 20:40:11'),
(12, 'Taman Kota Lumintang', 'Taman kota di Denpasar Utara yang menyediakan ruang terbuka untuk berjalan santai, berolahraga, dan menikmati suasana lingkungan. Area ini juga dikenal sebagai tempat berkumpul warga dan menikmati aktivitas rekreasi sederhana.', 'destinations/YdGDDTv51Bp2hUHPbE4RkYH5cBaImas3fynpqj7P.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Waktu yang lebih nyaman untuk berkunjung adalah pagi atau sore. Fasilitas dan aktivitas pedagang dapat berbeda menurut waktu kunjungan.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Gratis. Tidak ada tiket masuk, siapkan biaya parkir jika membawa kendaraan.\"}', '{\"type\":\"range\",\"min\":5000,\"max\":30000,\"amount\":null,\"notes\":\"Estimasi parkir serta minuman atau jajanan ringan dari pedagang sekitar taman.\"}', 'https://www.google.com/maps/search/?api=1&query=Taman+Kota+Lumintang+Denpasar', '2026-12-05 17:50:16', '2026-12-05 20:41:13'),
(13, 'Pura Agung Jagatnatha', 'Pura umum utama Kota Denpasar yang memiliki arsitektur khas Bali dan padmasana putih sebagai elemen utama di area pura. Tempat ini menjadi lokasi penting untuk kegiatan keagamaan sekaligus pengenalan budaya dan tradisi Bali.', 'destinations/naPovpCblrtf0NYJPfTQeeMJp3fDsIGzHjOLZ1QA.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Pengunjung wajib berpakaian sopan dan menghormati kegiatan persembahyangan. Area tertentu dapat dibatasi saat upacara.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":10000,\"max\":40000,\"amount\":null,\"notes\":\"Estimasi donasi\\/peminjaman sarung dan parkir. Tidak termasuk transportasi atau belanja di sekitar lokasi.\"}', 'https://www.google.com/maps/search/?api=1&query=Pura+Agung+Jagatnatha+Denpasar', '2026-12-05 17:50:16', '2026-12-05 20:42:42'),
(15, 'Hutan Mangrove Bali', 'Kawasan ekowisata mangrove yang menawarkan pengalaman berjalan di jalur kayu di antara vegetasi bakau. Pengunjung dapat mengenal ekosistem pesisir, mengamati tumbuhan dan satwa, serta menikmati suasana alam yang berbeda dari pusat kota.', 'destinations/1yXXawdcSiff0vDsp9wnqI3j6eFKvlQcRrO4pMqj.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"08.00–18.00 WITA\"}],\"notes\":\"\"}', '{\"type\":\"fixed\",\"min\":null,\"max\":null,\"amount\":10000,\"notes\":\"Sekitar Rp10.000\\/orang menurut publikasi Dinas Pariwisata Denpasar.  Aktivitas perahu dilaporkan sekitar Rp25.000\\/orang pada publikasi pariwisata.\"}', '{\"type\":\"range\",\"min\":15000,\"max\":60000,\"amount\":null,\"notes\":\"Estimasi tiket Rp10.000 ditambah parkir atau minuman, batas atas memasukkan opsi perahu sekitar Rp25.000\\/orang. Tidak termasuk transportasi.\"}', 'https://www.google.com/maps/search/?api=1&query=Hutan+Mangrove+Bali+Suwung+Kauh+Denpasar', '2026-12-05 17:50:16', '2026-12-05 20:46:55'),
(16, 'Pura Maospahit', 'Pura bersejarah di Denpasar yang menonjolkan bangunan bata merah dengan pengaruh arsitektur Majapahit. Kompleksnya memiliki gerbang, halaman, dan ornamen tradisional yang menarik untuk mengenal sejarah serta arsitektur pura Bali.', 'destinations/idSWHqg4NJVwckFjqZgi3zNI0QL8HSMA3TiGYQdy.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"09.00–16.00 WITA\"}],\"notes\":\"Merupakan tempat ibadah aktif; gunakan pakaian sopan dan ikuti arahan pengelola\\/pengempon.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":5000,\"max\":30000,\"amount\":null,\"notes\":\"Estimasi donasi sukarela dan parkir. Tidak termasuk transportasi.\"}', 'https://www.google.com/maps/search/?api=1&query=Pura+Maospahit+Denpasar', '2026-12-05 17:50:16', '2026-12-05 20:49:58'),
(17, 'Taman Wisata Tukad Bindu', 'Ruang rekreasi di tepi sungai yang dilengkapi jalur pedestrian, area duduk, gazebo, dan ruang bermain anak. Pengunjung dapat berjalan santai, berolahraga ringan, serta menikmati jajanan lokal di area sekitar.', 'destinations/WZygmeOz0rwvvrmjTYHmz0MlnMh1leRlfIXzDbFc.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Umumnya gratis, parkir dapat dikenakan biaya.\"}', '{\"type\":\"range\",\"min\":5000,\"max\":40000,\"amount\":null,\"notes\":\"Estimasi parkir dan satu porsi jajanan\\/minuman lokal. Aktivitas tambahan atau pembelian makanan lebih banyak akan meningkatkan biaya.\"}', 'https://www.google.com/maps/search/?api=1&query=Taman+Wisata+Tukad+Bindu+Denpasar', '2026-12-05 17:50:16', '2026-12-05 20:56:02'),
(18, 'Taman Kumbasari', 'Taman dan jalur pedestrian di sepanjang Tukad Badung yang berada di antara kawasan Pasar Badung dan Pasar Kumbasari. Area ini menarik untuk berjalan santai, menikmati suasana sungai, melihat ornamen kota, dan berfoto terutama pada sore hingga malam hari.', 'destinations/h6N40Ffz5BLv9zOdwYIXhDbQ10rHvMdArRX7DKNG.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":5000,\"max\":35000,\"amount\":null,\"notes\":\"Estimasi parkir dan jajanan\\/minuman di sekitar kawasan pasar.\"}', 'https://www.google.com/maps/search/?api=1&query=Taman+Kumbasari+Denpasar', '2026-12-05 17:50:16', '2026-12-05 20:56:52'),
(19, 'Pasar Kreneng', 'Pasar tradisional yang menyediakan kebutuhan sehari-hari, pakaian, perlengkapan rumah tangga, serta aneka makanan lokal. Kawasan ini juga dikenal dengan aktivitas pasar malam dan jajanan yang ramai dikunjungi masyarakat.', 'destinations/8yHBMBhCex9Oymtykwyo8Smp4QpmiJcQRzvYuWqf.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Jam setiap kios bisa berbeda.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":25000,\"max\":80000,\"amount\":null,\"notes\":\"Estimasi satu porsi makanan\\/minuman dan kemungkinan pembelian kecil di pasar.\"}', 'https://www.google.com/maps/search/?api=1&query=Pasar+Kreneng+Denpasar', '2026-12-05 17:50:16', '2026-12-05 20:58:38'),
(20, 'Puri Agung Jro Kuta', 'Kompleks puri bersejarah yang memperlihatkan tata ruang, gerbang, dan halaman khas kediaman bangsawan Bali. Puri ini masih memiliki fungsi budaya dan keagamaan sehingga pengunjung dapat mengenal warisan tradisi secara lebih dekat.', 'destinations/OnlEByIbRyIvUSJcxngEDusda5xSSc1RRKVWMao2.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"09.00–17.00\"}],\"notes\":\"\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":5000,\"max\":30000,\"amount\":null,\"notes\":\"Estimasi donasi sukarela dan parkir. Tidak termasuk transportasi.\"}', 'https://www.google.com/maps/search/?api=1&query=Puri+Agung+Jro+Kuta+Denpasar', '2026-12-05 17:50:16', '2026-12-05 20:59:20'),
(21, 'Museum Bung Karno', 'Museum sejarah yang didedikasikan untuk mengenang perjalanan hidup dan pemikiran Presiden pertama Indonesia. Koleksinya mencakup foto, dokumen, lukisan, serta benda-benda yang berkaitan dengan kehidupan dan sejarah Bung Karno.', 'destinations/M1VKnaxLPTrMxH4nEl8HdYxIPGVGXQPGybNySvvn.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\"],\"hours\":\"09.00–17.00\"}],\"notes\":\"\"}', '{\"type\":\"range\",\"min\":25000,\"max\":50000,\"amount\":null,\"notes\":\"Tarif tiket masuk berbeda sesuai kategori wisatawan (WNA & WNI).\"}', '{\"type\":\"range\",\"min\":35000,\"max\":75000,\"amount\":null,\"notes\":\"Estimasi makanan dan minumana di sekitar museum dan biaya parkir.\"}', 'https://www.google.com/maps/search/?api=1&query=Museum+Bung+Karno+Denpasar', '2026-12-05 17:50:16', '2026-12-05 21:02:09'),
(23, 'Museum Le Mayeur', 'Rumah sekaligus studio pelukis Belgia Adrien-Jean Le Mayeur di tepi Pantai Sanur, kini menjadi museum dengan sekitar 80-an lukisan impresionis tentang kehidupan Bali dan istrinya, penari legong Ni Pollok. Bangunan dan taman bergaya Bali membuat suasananya tenang.', 'destinations/7wVDAJ8pDpRvMMDczmQUKBKl8vh2J4yMM5bwBUYO.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"08:00-16:00\"}],\"notes\":\"Libur saat tanggal merah dan hari libur nasional.\"}', '{\"type\":\"range\",\"min\":5000,\"max\":10000,\"amount\":null,\"notes\":\"Rp10.000 untuk dewasa; Rp5.000 untuk anak-anak; tarif wisatawan mancanegara (tidak dipublikasikan secara daring).\"}', '{\"type\":\"fixed\",\"min\":null,\"max\":null,\"amount\":10000,\"notes\":\"Pengeluaran hanya tiket\"}', 'https://maps.app.goo.gl/mghpNSiooDbUvxLXA', '2026-12-19 06:17:38', '2026-12-19 06:17:38'),
(24, 'Denpasar Cinaplex', 'Bioskop ini terletak di tengah Kota Denpasar, dekat dengan Kawasan Heritage Gajah Mada ,Merupakan bioskop keluarga yang telah beridiri di Kota Denpasar sejak tahun 2015.', 'destinations/Hut0UWgZx9skkanx6a9h3yri5tr3uWXRygaZw7aN.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"12:00-22:00\"}],\"notes\":\"Denpasar Cineplex hanya tutup pada hari raya keagamaan besar tertentu di Bali seperti Hari Raya Nyepi (termasuk saat pengerupukan) serta penyesuaian jam buka pada hari raya Galungan atau Kuningan.\"}', '{\"type\":\"range\",\"min\":2000,\"max\":5000,\"amount\":null,\"notes\":\"Rentang tarif parkir Rp 2.000 untuk motor dan Rp.5000 untuk mobil\"}', '{\"type\":\"range\",\"min\":25000,\"max\":150000,\"amount\":null,\"notes\":\"Perkiraan Pengeluaran di hitung berdasarkan minimal tiket filem Rp 25.000 dengan parkir serta harga makanan di bioskop.\"}', 'https://www.google.com/maps/place/Denpasar+Cineplex/@-8.6563753,115.207472,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd240a2338dd4cb:0x5cf4aee004fcea78!8m2!3d-8.6563753!4d115.2100469!16s%2Fg%2F1pzs3j66r!5m2!1e4!1e2?entry=ttu&g_ep=EgoyMDI2MTIxNi4wIKXMDSoASAFQAw%3D%3D', '2026-12-19 06:40:00', '2026-12-19 06:40:00'),
(25, 'Perpustakaan Bank Indonesia', 'Perpustakaan Bank Indonesia terbuka untuk umum dan menyediakan koleksi ekonomi, keuangan, moneter, serta bacaan umum', 'destinations/spsEZek6lekaGO7WMaYB3zDAOyrB7JARlJZsnLYa.webp', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\"],\"hours\":\"08:00-16:00\"}],\"notes\":\"Tutup pada hari Sabtu, Minggu, hari libur nasional, serta cuti bersama.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":null,\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Tidak ada kantin atau warung makan yang dibuka untuk pengunjung umum di dalam Perpustakaan Bank Indonesia Bali, dan area dalam perpustakaan memang menerapkan aturan dilarang makan demi menjaga kebersihan koleksi buku\"}', 'https://www.google.com/maps/place/Perpustakaan+Bank+Indonesia/data=!4m2!3m1!1s0x0:0xb305270bb98311ec?sa=X&ved=1t:2428&ictx=111', '2026-12-19 06:50:07', '2026-12-19 06:50:07'),
(26, 'Taman Baca Kesiman', 'Taman Baca Kesiman (TBK) adalah perpustakaan independen, ruang kreatif komunitas, sekaligus kafe kebun yang berlokasi di Kesiman, Denpasar Timur, Bali.', 'destinations/VMf6fgmCO5pkVytqtx2GOU18YhC4z4nVkB79qWZS.webp', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Minggu\"],\"hours\":\"10:00-18:00\"}],\"notes\":\"\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":25000,\"max\":100000,\"amount\":null,\"notes\":\"Karna ini perpustakaan sekaligus cafe, perkiraan pengeluaran di hitung dari makanan.\"}', 'https://www.google.com/maps/dir//Jl.+Sedap+Malam+No.234,+Kesiman,+Kec.+Denpasar+Tim.,+Kota+Denpasar,+Bali+80237/data=!4m6!4m5!1m1!4e2!1m2!1m1!1s0x2dd24068253d71fd:0x4005adad9add1e06?entry=s&ved=1t:269504&ictx=111', '2026-12-19 06:56:47', '2026-12-19 06:56:47'),
(27, 'Perpustakaan Provinsi Bali', 'Perpustakaan Provinsi Bali (Dinas Kearsipan dan Perpustakaan Provinsi Bali) merupakan perpustakaan umum milik pemerintah daerah yang menyediakan akses bacaan gratis, layanan peminjaman buku.', 'destinations/PRVw4PYvOGbVcwv1QYn6HSORydebkz4ZxOfDJB2e.webp', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\"],\"hours\":\"08:00-16:00\"},{\"days\":[\"Jumat\"],\"hours\":\"08:00-14:00\"}],\"notes\":\"Tutup pada akhir pekan dan hari libur nasional.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Free parkir\"}', '{\"type\":\"range\",\"min\":5000,\"max\":50000,\"amount\":null,\"notes\":\"Terdapat kantin di dalam perpustakaan.\"}', 'https://maps.app.goo.gl/fsZkdC6TQ6Amyn8Y7', '2026-12-19 07:07:40', '2026-12-19 07:07:40'),
(28, 'Taman Jangan', 'Taman Janggan Renon Denpasar adalah ruang terbuka hijau dan taman bermain gratis ,dilengkapi perosotan, ayunan, jungkat-jungkit, dan lantai empuk/rubber pad yang berpaga.', 'destinations/wa7Hw0OPT47iQpcjjamAmG8T1ZIbuTQd3KvTXJ2E.webp', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"01:00-24:00\"}],\"notes\":\"Buka 24 jam\"}', '{\"type\":\"range\",\"min\":2000,\"max\":5000,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":15000,\"max\":100000,\"amount\":null,\"notes\":\"Perkiraan pengeluaran dihitung dari tiket parkir dan harga makanan sekitar lokasi.\"}', 'https://www.google.com/maps/search/?api=1&query=Taman%20Jangan%20Denpasar%20Bali', '2026-12-19 07:15:57', '2026-12-19 07:15:57'),
(29, 'Pura Petilan Pengerebongan', 'Pura Petilan Pengerebongan (sering disebut Pura Agung Petilan atau Pura Pangrebongan) adalah pura bersejarah di kawasan Kesiman, Denpasar Timur, yang paling dikenal sebagai pusat tradisi sakral Ngerebong.', 'destinations/yAJkACqOTWTV0KJB3AFlPYAhtY511LfIkzNxZVU5.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"08:00-17:00\"}],\"notes\":\"Pura buka 24 jam untuk persembahyangan umat hindu. Akses masuk bagi wisatawan atau pengunjung umum ke area utama pura akan ditutup atau dibatasi sementara saat berlangsungnya upacara besar yang bersifat tertutup serta pada saat Hari Raya Nyepi.\"}', '{\"type\":\"range\",\"min\":2000,\"max\":5000,\"amount\":null,\"notes\":\"Ini merupakan tarif parkir.\"}', '{\"type\":\"range\",\"min\":15000,\"max\":150000,\"amount\":null,\"notes\":\"Perkiraan Pengeluaran di hitung dari harga makanan di sekitar pura dan penyewaan kain kamen serta selendang.\"}', 'https://www.google.com/maps/search/?api=1&query=Pura%20Petilan%20Pengerebongan%20Denpasar%20Bali', '2026-12-19 07:40:56', '2026-12-19 07:40:56'),
(31, 'Desa Budaya Kertalangu', 'Desa Budaya Kertalangu adalah kawasan ekowisata dan ruang terbuka hijau seluas sekitar 80 hektar di kawasan Kesiman Kertalangu, Denpasar Timur, yang memadukan area persawahan, jalur jogging, kolam pancing, serta wahana rekreasi keluarga.Ada juga World Peace Gong , di area monumen terdapat patung tokoh yang dikenal memperjuangkan perdamaian, antara lain Soekarno, Mahatma Gandhi, Nelson Mandela, Mikhail Gorbachev, Willy Brandt, Mother Teresa of Calcutta, Martti Ahtisaari, Kofi Annan, dan Barack Obama.', 'destinations/yL5QRawphjPyt7dMA7UXfguqDEiEwiWv8sK7cFwT.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"08:00-17:00\"}],\"notes\":\"\"}', '{\"type\":\"range\",\"min\":2000,\"max\":30000,\"amount\":null,\"notes\":\"Akses ke area depan atau sekadar masuk untuk jogging dikenakan retribusi sangat terjangkau (sekitar Rp2.000 untuk masuk area sawah hingga Rp10.000 untuk akses wisata umum), ditambah biaya parkir kendaraan resmi.\"}', '{\"type\":\"range\",\"min\":30000,\"max\":300000,\"amount\":null,\"notes\":\"Perkiraan pengeluaran dihitung dari pengeluaran belanja sovenir dan pertanian lokal serta paket wisata yang di tawarkan seperti memancing, berenang, area kafe, restoran, serta wisata edukasi pertanian dan outbound (dengan tarif terpisah sesuai paket kegiatan).\"}', 'https://www.google.com/maps/search/?api=1&query=Desa%20Budaya%20Kertalangu%20Denpasar%20Bali', '2026-12-19 08:10:37', '2026-12-19 08:10:37'),
(32, 'Pura Sakenan', 'Pura Dalem Sakenan merupakan pura kahyangan jagat bersejarah di pesisir barat laut Pulau Serangan, Denpasar Selatan, yang menjadi tempat pemujaan Ida Hyang Baruna. Pembangunannya berkaitan erat dengan perjalanan spiritual Mpu Kuturan (Mpu Rajakretha) pada abad ke-11 hingga ke-12 Masehi serta persinggahan Dang Hyang Nirartha.', 'destinations/t7sRgBxI0p32ZJ4uRTB72iF3KJnmScpQSrErsnNZ.webp', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"08:00-18:00\"}],\"notes\":\"Setiap hari (Senin–Minggu) pukul 08.00 – 18.00 WITA untuk area pelataran luar (jaba). Akses wisata umum dapat ditutup sewaktu-waktu apabila sedang berlangsung upacara adat atau ritual keagamaan tertutup.\"}', '{\"type\":\"range\",\"min\":2000,\"max\":5000,\"amount\":null,\"notes\":\"Tarif parkir kendaraan di area luar pura berkisar Rp2.000 untuk sepeda motor dan Rp5.000 untuk mobil.\"}', '{\"type\":\"range\",\"min\":10000,\"max\":60000,\"amount\":null,\"notes\":\"Perkiraan pengeluaran dihitung dari makanan dan penyewaan kamen serta selendang\"}', 'https://www.google.com/maps/search/?api=1&query=Pura%20Sakenan%20Denpasar%20Bali', '2026-12-19 08:19:39', '2026-12-19 08:19:39'),
(33, 'Pasar Burung Satria', 'Pasar yang menjual aneka burung kicau, unggas, ikan hias, reptil, kelinci, kucing, anjing, serta perlengkapan seperti sangkar, akuarium, dan pakan ternak. Di area yang sama juga terdapat sentra kios batu permata (Pasar Batu Permata Satria) dan barang antik.', 'destinations/BdJRJQxXQ7rcAj3kNf8DsxLWaDWvAHeRkcti6i95.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"07:00-18:00\"}],\"notes\":\"\"}', '{\"type\":\"range\",\"min\":2000,\"max\":5000,\"amount\":null,\"notes\":\"Tidak ada tiket masuk, pengunjung cukup membayar biaya parkir sekitar Rp2.000\\u2013Rp5.000.\"}', '{\"type\":\"range\",\"min\":10000,\"max\":1000000,\"amount\":null,\"notes\":\"Perkiraan pengeluaran di hitung berdasarkan harga pakan dan komoditas hewan peliharaan . Harga yang anda keluarkan bisa jauh lebih tinggi tergantung kelangkaan hewan yang dibeli\"}', 'https://www.google.com/maps/search/?api=1&query=Pasar%20Burung%20Satria%20Denpasar%20Bali', '2026-12-19 08:32:05', '2026-12-19 08:32:05'),
(34, 'Museum Sidik Jari', 'Museum lukisan unik di Jalan Hayam Wuruk yang memajang karya I Gusti Ngurah Gede Pemecutan, dibuat seluruhnya dengan teknik sidik jari. Disebut sebagai satu-satunya museum di dunia dengan koleksi seperti ini; pengunjung kadang bisa bertemu langsung dengan sang seniman.', 'destinations/aWAZFQi5Q78UU8MI2jLyMmwhpoPvkWtq77fOdHio.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\"],\"hours\":\"08:00-16:00\"},{\"days\":[\"Sabtu\",\"Minggu\"],\"hours\":\"09:00-12:00\"}],\"notes\":\"jadwal akhir pekan dapat berubah sewaktu-waktu sehingga disarankan menghubungi pengelola di (0361) 235115 sebelum berkunjung.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Tiket masuk. Gratis untuk seluruh pengunjung, baik wisatawan domestik maupun mancanegara.Tersedia kotak donasi di area museum jika Anda ingin berpartisipasi mendukung pemeliharaan koleksi serta operasional Yayasan Kerti Budaya.\"}', '{\"type\":null,\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', 'https://www.google.com/maps/search/?api=1&query=Museum%20Lukisan%20Sidik%20Jari%20Denpasar%20Bali', '2026-12-19 08:44:22', '2026-12-19 08:44:22'),
(35, 'ICON BALI', 'Mall Baru di area sanur dengan pemandangan pantai dan laut dibelakangnya .Menampung lebih dari 200 tenant merek fesyen internasional seperti Uniqlo dan Marks & Spencer, serta restoran tepi pantai, Jaje Bali Floating Market.Dilengkapi Vertical Forest 4 lantai, taman kupu-kupu (Butterfly Park), Edible Garden, serta area pet-friendly yang terhubung langsung dengan jalur jogging dan sepeda tepi pantai Sanur. Menyajikan tarian Bali seperti Ramayana Ballet dan Parade of the Goddesses setiap hari. Menghadirkan studio IMAX with Laser 4K pertama dan satu-satunya di Bali, dilengkapi studio The Premiere dan Deluxe.', 'destinations/r3wehshwm82duHOP71M9H7C79b0gUP8Jxs5GfcYv.webp', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"07:00-22:00\"}],\"notes\":\"Beberapa gerai kopi dan tempat makan tertentu di area tepi pantai maupun lantai dasar sudah mulai melayani pengunjung sejak pukul 07.00–09.00 WITA bagi pengunjung yang habis berolahraga pagi di Pantai Sanur.\"}', '{\"type\":\"range\",\"min\":2000,\"max\":24000,\"amount\":null,\"notes\":\"Tarif parkir sekitar Rp2.000\\/jam\"}', '{\"type\":\"range\",\"min\":50000,\"max\":50000,\"amount\":null,\"notes\":\"Perkiraan pengeluaran dihitung bedasarkan biaya makanan , tiket film, pakaian yang di jual pada area mall.\"}', 'https://maps.app.goo.gl/LnVHUneR1zdkr9Qi7', '2026-12-19 09:05:53', '2026-12-19 09:05:53'),
(36, 'Trans Studio Mall Bali', 'Trans Studio Mall Bali adalah pusat perbelanjaan dan hiburan keluarga terpadu di Jalan Imam Bonjol, Denpasar Barat, yang menyatu langsung dengan taman hiburan dalam ruangan (indoor theme park) seluas 3 hektare.Area Bermain Anak & Komunitas. Dilengkapi arena permainan arkade Timezone, taman bermain anak Mainia, instalasi foto Pop Joy, serta arena permainan sosial Piggy Pong Mahjong, bioskop di lantai atas.', 'destinations/ydkkXWCk60YiP9rwyI3IG5L4ueGTieQgqESxX74D.webp', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\"],\"hours\":\"11:00-18:00\"},{\"days\":[\"Sabtu\",\"Minggu\"],\"hours\":\"11:00-19:00\"}],\"notes\":\"Tutup pada hari raya nyepi.\"}', '{\"type\":\"range\",\"min\":150000,\"max\":599958,\"amount\":null,\"notes\":\"Harga tiket mengacu pada kartu indentitas yang dimiliki.\"}', '{\"type\":\"range\",\"min\":150000,\"max\":800000,\"amount\":null,\"notes\":\"Perkiraan Pengeluaran di hitung berdasarkan pada makanan dan jalan-jalan, menonton bioskop, belanja ritel, atau bermain di wahana theme park\"}', NULL, '2026-12-19 09:23:32', '2026-12-19 09:23:32'),
(37, 'Plaza Renon', 'Plaza Renon terletak di kawasan Renon yang menjadi jantung Kota Denpasar. Mal ini menyediakan beragam toko, restoran, supermarket, dan bioskop dengan jam operasional lebih panjang di akhir pekan', 'destinations/WMw9DfGQYxsiWYJ97vvM2SqbNPlkCZX3z0JRdNQl.png', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\"],\"hours\":\"10:00-22:00\"},{\"days\":[\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"10:00-23:00\"}],\"notes\":\"\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":20000,\"max\":500000,\"amount\":null,\"notes\":\"pengeluaran bergantung pada barang, makanan dan minuman yang di beli.\"}', 'https://maps.app.goo.gl/Ee73iVB3i69EXWAc6', '2026-12-23 00:16:42', '2026-12-23 00:16:42'),
(38, 'Matahari Duta Plaza', 'Matahari Duta Plaza adalah mal tertua di Denpasar yang telah beroperasi sejak tahun 1989. Tempat ini berfokus pada kebutuhan fesyen, produk kecantikan, toko buku, hingga perlengkapan olahraga.', 'destinations/w4QI9YzNqLJBo69wXjot2mSKZukhIsfkjwCc64D5.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"10:00-22:00\"}],\"notes\":\"\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":25000,\"max\":400000,\"amount\":null,\"notes\":\"Pengeluaran pada barang , makanan dan minuman yang dibeli.\"}', 'https://maps.app.goo.gl/qz8MSKMFxFoW93bKA', '2026-12-23 00:22:25', '2026-12-23 00:22:25'),
(39, 'Pantai Padang Galak', 'Pantai ini berkarakter pasir hitam vulkanik dengan hamparan ruang terbuka yang luas dan berdekatan dengan Pura Campuhan Windhu Segara.Sering dijadikan lokasi upacara keagamaan (melasti) sekaligus arena utama untuk menerbangkan layang-layang tradisional Bali.', 'destinations/fESNLtKho4OeDEWkarNfhTN7hRYkjwWectalqdV4.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"01:00-23:00\"}],\"notes\":\"Buka setiap hari 24 jam (waktu terbaik pagi sebelum pukul 09.00 WITA atau sore pukul 16.00–18.00 WITA).\"}', '{\"type\":\"range\",\"min\":2000,\"max\":5000,\"amount\":null,\"notes\":\"Gratis untuk akses masuk pantai (di beberapa sumber\\/titik tertentu dicatat kontribusi perawatan Rp2.000\\u2013Rp5.000); biaya parkir kendaraan mulai dari Rp2.000 untuk sepeda motor dan Rp5.000 untuk mobil.\"}', '{\"type\":\"range\",\"min\":5000,\"max\":50000,\"amount\":null,\"notes\":\"Pengeluaran bergantung pada pembelian makanan dan minuman, serta cendramata pantai\"}', 'https://maps.app.goo.gl/TWJ1zHqpSMPm3nCG8', '2026-12-23 00:30:18', '2026-12-23 00:30:18'),
(40, 'Pantai Sindhu', 'Pantai ini memiliki suasana yang lebih rileks dan dikelilingi deretan warung lokal, kafe, serta toko-toko kecil di sepanjang pesisir. Cocok untuk berenang ringan dan menikmati matahari terbit dengan suasana santai, sekaligus mudah dijangkau dari area kuliner dan Pasar Sindhu.', 'destinations/X6mV15rlQKsPj5Fh3dUFoxsqdW3952G6l7ZDRdOd.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"01:00-23:00\"}],\"notes\":\"Buka setiap hari selama 24 jam.\"}', '{\"type\":\"range\",\"min\":2000,\"max\":5000,\"amount\":null,\"notes\":\"Gratis (tanpa tiket masuk); biaya parkir kendaraan mulai dari Rp2.000.\"}', '{\"type\":\"range\",\"min\":25000,\"max\":300000,\"amount\":null,\"notes\":\"Pengeluaran pada makanan, minuman yang dibeli serta cendramata pantai.\"}', 'https://maps.app.goo.gl/J1TSMx8n6WoL6bqH9', '2026-12-23 00:36:20', '2026-12-23 00:36:20'),
(41, 'Pantai Segara Ayu', 'Pantai ini terhubung langsung dengan jalur pedestrian pesisir yang tertata rapi.Nyaman untuk bersepeda atau jalan pagi menyusuri tepi laut, serta dekat dengan kuliner legendaris lokal seperti Warung Men Weti.', 'destinations/6mKIwE0tEtunOpQahT5nJ5Y1NmAKTA0nYOv31cdA.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"01:00-23:00\"}],\"notes\":\"Buka setiap hari selama 24 jam.\"}', '{\"type\":\"range\",\"min\":2000,\"max\":5000,\"amount\":null,\"notes\":\"tarif parkir kendaraan umumnya mulai dari 2000\"}', '{\"type\":\"range\",\"min\":5000,\"max\":100000,\"amount\":null,\"notes\":\"Pengeluaran berdasarkan pembelian makanan, minuman serta cendramata .\"}', 'https://maps.app.goo.gl/JPQnkdTheSQnKEiUA', '2026-12-23 00:42:48', '2026-12-23 00:42:48'),
(42, 'Pantai Serangan', 'Pantai Serangan berlokasi di Pulau Serangan, Kec. Denpasar Selatan, Kota Denpasar. Kawasan pesisir ini berada terpisah di pulau kecil bagian selatan Denpasar. Dikenal dengan suasana desa nelayan, dekat dengan area dermaga penyeberangan serta pusat konservasi penyu.', 'destinations/YHCq0TbuzACICJj44bmEpQmCWrkMpMjntTvALG1L.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"01:00-23:00\"}],\"notes\":\"\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":5000,\"max\":50000,\"amount\":null,\"notes\":\"Pengeluaran bergantung pada makanan dan minuman yang dibeli\"}', 'https://maps.app.goo.gl/JPQnkdTheSQnKEiUA', '2026-12-23 00:52:49', '2026-12-23 00:52:49'),
(43, 'Ekowisata Subak Sembung', 'Ekowisata Subak Sembung merupakan kawasan ekowisata berbasis pertanian yang terletak di Jl. Ahmad Yani Utara, Peguyangan, Kec. Denpasar Utara, Kota Denpasar. Dirintis sejak tahun 2014 oleh kelompok pengelola irigasi (subak) bersama pemerintah, lembaga penelitian, dan komunitas setempat, hamparan sawah seluas sekitar 103–115 hektare ini dipertahankan sebagai ruang terbuka hijau sekaligus daerah resapan air untuk mencegah banjir di tengah Kota Denpasar. Terdapat Jogging track & bale bengong,Pertanian organik & awig-awig, Peken carik (Pasar sawah)', 'destinations/ZmVPZbdmjXCVZGb3icI1nrW8Dp51IkR8OyHudSLb.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"06.00–19.00\"}],\"notes\":\"\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":30000,\"max\":300000,\"amount\":null,\"notes\":\"Pengeluaran bergantung pembelian makanan , minuman , serta paket wisata  yang disediakan.\"}', 'https://maps.app.goo.gl/cjPuEUdedyu2EfmNA', '2026-12-23 01:08:53', '2026-12-23 01:08:53'),
(44, 'Agrowisata Tupai Emas', 'Agrowisata Tupai Emas adalah destinasi wisata edukasi berbasis flora dan fauna yang berada di dalam kawasan Ekowisata Subak Sembung (Uma Palak), Peguyangan, Kec. Denpasar Utara, Kota Denpasar.  Tempat ini mengusung konsep Tri Hita Karana untuk mengenalkan anak-anak pada alam, hewan, dan pertanian—sekaligus menjadi alternatif bermain di luar ruangan agar tidak terpaku pada gawai', 'destinations/cNGVsduvm9kHkEHowVrihz198kCbwEq6P2uZN87F.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"08:00-19:00\"}],\"notes\":\"\"}', '{\"type\":\"range\",\"min\":2000,\"max\":15000,\"amount\":null,\"notes\":\"Untuk konfirmasi jadwal atau reservasi kunjungan rombongan sekolah, pengelola dapat dihubungi melalui nomor 0821-4645-8836.\"}', '{\"type\":\"range\",\"min\":10000,\"max\":150000,\"amount\":null,\"notes\":\"Pengeluaran bergantung pada add on tambahan seperti pembelian pakan hewan,bibit,edukasi daur ulang serta animal safari & feeding. Pemesanan makanan atau minuman ringan di warung\\/kafe kecil (harga sekitar Rp1.000\\u2013Rp20.000).\"}', 'https://maps.app.goo.gl/UjcoX7WfpRuWeBdz6', '2026-12-23 01:23:09', '2026-12-23 01:23:09'),
(45, 'Embung Sanur Park and Jogging Path', 'Embung Sanur Park and Jogging Path berlokasi di Jl. Bypass Ngurah Rai No.46e, Semawang, Sidakarya, Denpasar Selatan, Kota Denpasar. Tempat ini memanfaatkan area tampungan air (embung) yang dikelilingi taman dan jalur lari.Alternatif suasana tepi air yang lebih tenang untuk jalan pagi atau jogging sore.', 'destinations/wsgZVbVAzpL1sFhad08Vj22hJnJthXm6ZfXvewhU.webp', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"06:00-19:00\"}],\"notes\":\"\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":3000,\"max\":30000,\"amount\":null,\"notes\":\"Pengeluaran bergantung pada makanan dan minuman yang dibeli disekitar tempat wisata\"}', 'https://maps.app.goo.gl/Kn2yKBewG1ZbkJns9', '2026-12-23 01:36:43', '2026-12-23 01:36:43'),
(46, 'Taman Pancing', 'Taman Pancing berada di Jl. Taman Pancing, Pemogan, Denpasar Selatan, Kota Denpasar. Area tepi aliran Sungai Tukad Badung ini menjadi ruang publik populer untuk bersantai dan beraktivitas sore. Suasana tepi sungai terbuka yang sering dimanfaatkan untuk piknik santai, duduk menikmati matahari terbenam (golden hour), maupun memancing.', 'destinations/W4TF05iDi7uR5GMPuvoLboccI7gEixdKIybK19M8.jpg', '{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"01:00-23:00\"}],\"notes\":\"Buka setiap hari selama 24 jam.\"}', '{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":10000,\"max\":50000,\"amount\":null,\"notes\":\"Pengeluaran bergantung pada makanan dan minuman yang dibeli di sekitar tempat wisata.\"}', 'https://maps.app.goo.gl/e93XfqZmwrhbFJDX6', '2026-12-23 01:41:23', '2026-12-23 01:41:23'),
(47, 'Kolam renang Citraland', 'Kolam renang Citraland (dikenal juga sebagai CitraLand Waterpark Denpasar) adalah taman rekreasi air keluarga yang berada di dalam kawasan perumahan CitraLand Denpasar Bali, Jl. Cargo Permai, Ubung Kaja, Kec. Denpasar Utara, Kota Denpasar. Meski berlokasi di kompleks hunian, tempat ini dirancang lengkap dengan wahana permainan air untuk anak-anak maupun orang dewasa. Setiap sudut area kolam didesain dengan nuansa petualangan bajak laut yang menarik bagi anak-anak.', 'destinations/F6zaaYngu5yQem2vNM7tuIETxOqeOFA4e9re84XF.jpg', '{\"schedules\":[{\"days\":[\"Sabtu\",\"Minggu\"],\"hours\":\"09:00-18:00\"}],\"notes\":\"\"}', '{\"type\":\"fixed\",\"min\":null,\"max\":null,\"amount\":50000,\"notes\":\"\"}', '{\"type\":\"range\",\"min\":50000,\"max\":300000,\"amount\":null,\"notes\":\"Pengeluaran dipengaruhi harga pembelian makanan, minuman serta pengewaan gazebo.\"}', 'https://maps.app.goo.gl/SEk7LMzyJGdySzAg6', '2026-12-23 01:54:22', '2026-12-23 01:54:22');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `itineraries`
--

CREATE TABLE `itineraries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `trip_id` bigint(20) UNSIGNED NOT NULL,
  `destination_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `duration` int(10) UNSIGNED DEFAULT NULL,
  `note` text DEFAULT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `itineraries`
--

INSERT INTO `itineraries` (`id`, `trip_id`, `destination_id`, `date`, `start_time`, `duration`, `note`, `sort_order`, `created_at`, `updated_at`) VALUES
(3, 9, 4, '2026-11-25', '22:30:00', 120, NULL, 1, '2026-11-16 02:01:00', '2026-11-27 01:53:04'),
(6, 12, 5, '2026-11-16', '08:00:00', 120, NULL, 1, '2026-11-16 05:50:11', '2026-11-16 05:50:11'),
(7, 13, 4, '2026-11-18', '08:00:00', 120, NULL, 1, '2026-11-16 06:05:06', '2026-11-16 06:05:06'),
(9, 19, 5, '2026-11-18', '08:00:00', 120, NULL, 1, '2026-11-27 02:48:28', '2026-11-27 02:48:28'),
(10, 19, 6, '2026-11-18', '10:00:00', 120, NULL, 2, '2026-11-27 02:53:35', '2026-11-27 02:53:35'),
(14, 21, 5, '2026-12-31', '08:00:00', 120, NULL, 1, '2026-12-05 06:02:56', '2026-12-05 06:14:12'),
(15, 21, 4, '2026-12-31', '10:00:00', 120, NULL, 2, '2026-12-05 06:04:58', '2026-12-05 06:14:12'),
(16, 21, 5, '2027-01-01', '08:00:00', 120, NULL, 1, '2026-12-05 06:19:28', '2026-12-05 06:19:28'),
(17, 22, 5, '2026-12-31', '08:00:00', 120, NULL, 1, '2026-12-05 06:22:40', '2026-12-05 06:22:40'),
(18, 23, 24, '2026-12-31', '08:00:00', 120, NULL, 1, '2026-12-20 03:35:48', '2026-12-20 03:35:48'),
(19, 24, 44, '2026-12-01', '08:00:00', 120, NULL, 1, '2026-12-23 02:06:35', '2026-12-23 02:06:35'),
(20, 24, 31, '2026-12-01', '10:00:00', 120, NULL, 2, '2026-12-23 02:06:48', '2026-12-23 02:06:48'),
(21, 24, 43, '2026-12-01', '12:00:00', 120, NULL, 3, '2026-12-23 02:07:16', '2026-12-23 02:07:16'),
(22, 24, 24, '2026-12-01', '14:00:00', 120, NULL, 4, '2026-12-23 02:07:34', '2026-12-23 02:07:34'),
(23, 24, 47, '2026-12-02', '08:00:00', 120, NULL, 1, '2026-12-23 02:08:01', '2026-12-23 02:08:01');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_10_13_110322_create_categories_table', 1),
(5, '2026_10_13_110336_create_destinations_table', 1),
(6, '2026_10_13_110349_create_trips_table', 1),
(7, '2026_10_13_110417_create_trip_preferences_table', 1),
(8, '2026_10_13_110429_create_itineraries_table', 1),
(9, '2026_10_13_110557_create_category_destination_table', 1),
(10, '2026_10_28_132406_create_reviews_table', 2),
(11, '2026_11_16_000000_allow_multiple_destination_reviews_per_user', 3),
(12, '2026_11_27_000000_add_auth_provider_and_has_password_to_users_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('alexazyneta@gmail.com', '$2y$12$lwGKSQlYXs18h9ihI4eYQOKvQcAeQRlNb3lQv8QrMV4ckCrrap9yO', '2026-12-05 05:18:45'),
('gungdiahparwati@gmail.com', '$2y$12$vsKIrNOO6prQGkWc4h2Bde5rsMtzZqWDmJmFe/3rRuaeWpXg9.gR.', '2026-12-05 06:15:39'),
('gungdiahparwati20@gmail.com', '$2y$12$pv9Jqy5G4IBLFwx6x9QjV.KLZpthYkVYfrg2GFQww/N08QXDxufhq', '2026-12-05 05:58:22');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `destination_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `review` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `destination_id`, `rating`, `review`, `created_at`, `updated_at`) VALUES
(1, 6, 5, 4, 'Buaguss', '2026-11-14 20:50:53', '2026-11-27 02:47:02'),
(2, 6, 4, 5, 'mantap', '2026-11-15 22:22:03', '2026-11-15 22:22:03'),
(5, 10, 4, 5, 'mantap', '2026-12-05 05:46:51', '2026-12-05 05:46:51'),
(6, 11, 24, 5, 'Murahh, bioskop termurah  sebalii, recomended', '2026-12-23 02:11:52', '2026-12-23 02:11:52'),
(7, 11, 31, 4, 'Sawahnya bersih, udaranya sejuk. Tolong buat pemotor lebih sloww bawa motor di area jogging tracknya, penjualnya ramah', '2026-12-23 02:13:12', '2026-12-23 02:13:12'),
(8, 11, 45, 5, 'Selalu suka kalau joogging ke sini, tempat bersih dan rapi.', '2026-12-23 02:13:57', '2026-12-23 02:13:57'),
(9, 11, 27, 3, 'Luamayan nyaman buat baca buku dan ngerjain tugas kuliah. sayang banget bukunya lama dan kurang up date.', '2026-12-23 02:15:11', '2026-12-23 02:15:11'),
(10, 11, 25, 4, 'Bukunya update dan bersih, tempatnya free wifi. tolong jangan di batasi pengunjunganya, saya kesana waktu itu sudah penuh katanya.', '2026-12-23 02:17:02', '2026-12-23 02:17:02'),
(11, 11, 46, 2, 'enak banget buat piknik, tapi tolong nih ya sampahnya banyak di area sekitar dan bikin risih, berharap banget bisa bersaing kyak sungai di jepang yang bersih', '2026-12-23 02:18:32', '2026-12-23 02:18:32'),
(12, 11, 8, 5, 'Tidak pernah absen kesini tiap taun baut nonton pertunjukan, tampanya bersih dan luas. banyak acara seru dan ada biang lala kesukaan saya', '2026-12-23 02:19:52', '2026-12-23 02:19:52');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('EtqrvFIz8MMPUUUjQlNmwvxERVU9qi4ZiBiOqoBs', 11, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiIzMmczbkx3Y3ZtZDk4SlFGZ3d4eVdPNzRMTWJxSVp2TTdMTWJ0b05HIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL3VzZXJcL2V4cGxvcmU/cGFnZT0zIiwicm91dGUiOiJleHBsb3JlLmluZGV4In0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxMSwicGFzc3dvcmRfaGFzaF93ZWIiOiIzMjc4MDI5YTgyMzVlMmQyNTM4ODcyNTc1OWRlM2MwYjc4MDVkMWI2YWMyZGM3NzU2ODA4ZjlkODYzZmYzYTQyIn0=', 1798021203);

-- --------------------------------------------------------

--
-- Table structure for table `trips`
--

CREATE TABLE `trips` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `trip_name` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trips`
--

INSERT INTO `trips` (`id`, `user_id`, `trip_name`, `start_date`, `end_date`, `created_at`, `updated_at`) VALUES
(9, 6, 'Example', '2026-11-25', '2026-11-26', '2026-11-16 00:21:26', '2026-11-16 00:21:26'),
(12, 7, 'gung diah', '2026-11-16', '2026-11-16', '2026-11-16 05:33:26', '2026-11-16 05:33:35'),
(13, 7, 'bbbb', '2026-11-18', '2026-11-19', '2026-11-16 06:04:51', '2026-11-16 06:04:51'),
(19, 6, 'My First Trip to Denpasar', '2026-11-18', '2026-11-20', '2026-11-27 02:48:03', '2026-11-27 02:48:03'),
(21, 10, 'Example#1', '2026-12-31', '2027-01-01', '2026-12-05 06:02:01', '2026-12-05 06:02:01'),
(22, 9, 'gu', '2026-12-31', '2027-01-01', '2026-12-05 06:22:28', '2026-12-05 06:22:28'),
(23, 11, 'Trip Tahun Baru', '2026-12-31', '2027-01-03', '2026-12-20 03:32:41', '2026-12-20 03:32:41'),
(24, 11, 'Trip Tahun Baru1', '2026-12-01', '2026-12-03', '2026-12-23 02:05:57', '2026-12-23 02:05:57');

-- --------------------------------------------------------

--
-- Table structure for table `trip_preferences`
--

CREATE TABLE `trip_preferences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `trip_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trip_preferences`
--

INSERT INTO `trip_preferences` (`id`, `trip_id`, `category_id`, `created_at`, `updated_at`) VALUES
(13, 9, 1, '2026-11-16 00:22:17', '2026-11-16 00:22:17'),
(20, 12, 1, '2026-11-16 05:49:53', '2026-11-16 05:49:53'),
(21, 12, 5, '2026-11-16 05:49:53', '2026-11-16 05:49:53'),
(22, 13, 1, '2026-11-16 06:04:57', '2026-11-16 06:04:57'),
(23, 13, 3, '2026-11-16 06:04:57', '2026-11-16 06:04:57'),
(30, 19, 1, '2026-11-27 02:48:10', '2026-11-27 02:48:10'),
(31, 19, 5, '2026-11-27 02:48:10', '2026-11-27 02:48:10'),
(33, 21, 5, '2026-12-05 06:02:35', '2026-12-05 06:02:35'),
(34, 21, 1, '2026-12-05 06:16:49', '2026-12-05 06:16:49'),
(35, 22, 5, '2026-12-05 06:22:31', '2026-12-05 06:22:31'),
(36, 23, 2, '2026-12-20 03:33:15', '2026-12-20 03:33:15'),
(37, 23, 1, '2026-12-20 03:33:15', '2026-12-20 03:33:15'),
(38, 24, 3, '2026-12-23 02:06:21', '2026-12-23 02:06:21'),
(39, 24, 1, '2026-12-23 02:06:21', '2026-12-23 02:06:21');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `auth_provider` varchar(255) DEFAULT NULL,
  `has_password` tinyint(1) NOT NULL DEFAULT 1,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `auth_provider`, `has_password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Gung Diah', 'agungparwati20@gmail.com', '2026-11-14 00:57:47', '$2y$12$vvC7uKt0OLGHjLtajWIy/O.RJV1MyH.7xk/IlProaukWzzfhBuANu', 'admin', NULL, 1, NULL, '2026-10-18 23:46:57', '2026-11-14 00:57:47'),
(2, 'Reva', 'putureva28@gmail.com', NULL, '$2y$12$xMcKRkCuVIHWuJ/g4CUGB.Ma1QuHQSWWTrk29XxmFw1S6yDyFj/26', 'admin', NULL, 1, NULL, '2026-10-18 23:46:58', '2026-10-18 23:46:58'),
(3, 'Rere', 'revalinagirsang54@gmail.com', NULL, '$2y$12$hKREOhwu9MHqkANxqZkVuOhfNVj3FUZQVrGShdX2hPkSiYuGL3e86', 'admin', NULL, 1, NULL, '2026-10-18 23:46:58', '2026-10-18 23:46:58'),
(4, 'Febri', 'niputufebriantitrpl@gmail.com', NULL, '$2y$12$PCUCyWomxNuiFyWP.5cDfu9g6q7CvuvDjLLdUPEgtEAwgfxKhrMk6', 'admin', NULL, 1, NULL, '2026-10-18 23:46:58', '2026-10-18 23:46:58'),
(5, 'Natania', 'taniatasya252@gmail.com', NULL, '$2y$12$TI8MyW/U60oF61juLKMCMOOUB1OBTgOl3ZLacjope80ZuqssOz01e', 'admin', NULL, 1, NULL, '2026-10-18 23:46:58', '2026-10-18 23:46:58'),
(6, 'Victoria Moriarty', 'victoriamoriarty20@gmail.com', '2026-11-14 02:13:20', '$2y$12$xURitZ6QgWVZpbIGHatswOODjQw9AY9.M5gIDrgZyr4tibl3mbrBu', 'user', 'google', 1, '4Qq3wO8uOOE6EHvDISyaDC61RGhQk7UwCj9Nn49Xo4uM0aXbwBRPSCtV4zkt', '2026-11-14 02:13:20', '2026-12-01 23:58:39'),
(7, 'ANAK AGUNG ISTRI DIAH PARWATI', '2515354015@pnb.ac.id', '2026-11-16 05:32:38', '$2y$12$e3veAKgNPRhcA3BC1se2gOnM1rIUqT6rLW/IOkNmS1E0QFI4YU5Iu', 'user', NULL, 1, NULL, '2026-11-16 05:32:38', '2026-11-16 05:32:38'),
(8, 'User1', 'gungdiahparwati20@gmail.com', NULL, '$2y$12$Mzi/HCg8.3wRF1DQMv0UGuHP12dXisoN4U8BNfOPHBNMz/WrdnYzW', 'user', NULL, 1, NULL, '2026-12-05 05:07:20', '2026-12-05 05:07:20'),
(9, 'Gung Diah Parwati', 'gungdiahparwati@gmail.com', '2026-12-05 05:10:57', '$2y$12$PWNYXVu1GHpEO00tYCX7ROwtcbeY2vC1Zc5Vwmu5VvaxiINXbSZBO', 'user', 'google', 1, '8K1lWIygwUzi0RWRLHyAoNmRoSnJOel6CZizOyQBY3voqsgiPnBt9m8rDdm5', '2026-12-05 05:10:57', '2026-12-05 05:17:21'),
(10, 'gungdiahh_1', 'alexazyneta@gmail.com', '2026-12-05 05:11:33', '$2y$12$bmVO.F9nherDrBSv28bVVu5cJExQqlTqX8i4ZJxKUMyYUqmhlgZFa', 'user', 'google', 0, NULL, '2026-12-05 05:11:33', '2026-12-05 05:11:33'),
(11, 'Bria', 'briaaa28@gmail.com', NULL, '$2y$12$MzigTEJ3T1yj8w7mOAUwXOfS.HkpsCZRchUhaNB3nKlXzTirmkkLm', 'user', NULL, 1, NULL, '2026-12-20 03:29:35', '2026-12-20 03:29:35'),
(12, 'Febrianti', 'febriantitrpl123@gmail.com', NULL, '$2y$12$ggx5tRMZpKSHKFqCtCLl6u8dedO0Pgd0mQzjt120/Lq48fWL9KiE2', 'user', NULL, 1, NULL, '2026-12-23 01:58:32', '2026-12-23 01:58:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`);

--
-- Indexes for table `category_destination`
--
ALTER TABLE `category_destination`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category_destination_category_id_destination_id_unique` (`category_id`,`destination_id`),
  ADD KEY `category_destination_destination_id_foreign` (`destination_id`);

--
-- Indexes for table `destinations`
--
ALTER TABLE `destinations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `itineraries`
--
ALTER TABLE `itineraries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `itineraries_trip_id_foreign` (`trip_id`),
  ADD KEY `itineraries_destination_id_foreign` (`destination_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_destination_id_foreign` (`destination_id`),
  ADD KEY `reviews_user_id_index` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `trips`
--
ALTER TABLE `trips`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trips_user_id_foreign` (`user_id`);

--
-- Indexes for table `trip_preferences`
--
ALTER TABLE `trip_preferences`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `trip_preferences_trip_id_category_id_unique` (`trip_id`,`category_id`),
  ADD KEY `trip_preferences_category_id_foreign` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `category_destination`
--
ALTER TABLE `category_destination`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `destinations`
--
ALTER TABLE `destinations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `itineraries`
--
ALTER TABLE `itineraries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `trips`
--
ALTER TABLE `trips`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `trip_preferences`
--
ALTER TABLE `trip_preferences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `category_destination`
--
ALTER TABLE `category_destination`
  ADD CONSTRAINT `category_destination_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `category_destination_destination_id_foreign` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `itineraries`
--
ALTER TABLE `itineraries`
  ADD CONSTRAINT `itineraries_destination_id_foreign` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `itineraries_trip_id_foreign` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_destination_id_foreign` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `trips`
--
ALTER TABLE `trips`
  ADD CONSTRAINT `trips_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `trip_preferences`
--
ALTER TABLE `trip_preferences`
  ADD CONSTRAINT `trip_preferences_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `trip_preferences_trip_id_foreign` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
