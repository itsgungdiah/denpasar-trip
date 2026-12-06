-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: denpasar_trip
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Nature','2026-10-18 17:25:42','2026-10-18 17:25:42'),(2,'Culture','2026-10-18 17:25:42','2026-10-18 17:25:42'),(3,'Art','2026-10-18 17:25:42','2026-10-18 17:25:42'),(4,'Culinary','2026-10-18 17:25:42','2026-10-18 17:25:42'),(5,'Shopping','2026-10-18 17:25:42','2026-10-18 17:25:42');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category_destination`
--

DROP TABLE IF EXISTS `category_destination`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category_destination` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint unsigned NOT NULL,
  `destination_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `category_destination_category_id_destination_id_unique` (`category_id`,`destination_id`),
  KEY `category_destination_destination_id_foreign` (`destination_id`),
  CONSTRAINT `category_destination_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `category_destination_destination_id_foreign` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category_destination`
--

LOCK TABLES `category_destination` WRITE;
/*!40000 ALTER TABLE `category_destination` DISABLE KEYS */;
INSERT INTO `category_destination` VALUES (4,2,4,NULL,NULL),(5,3,4,NULL,NULL),(6,4,5,NULL,NULL),(7,5,5,NULL,NULL),(8,2,6,NULL,NULL),(9,3,6,NULL,NULL),(12,3,8,NULL,NULL),(13,2,8,NULL,NULL),(14,5,9,NULL,NULL),(15,4,9,NULL,NULL),(16,2,9,NULL,NULL),(17,5,10,NULL,NULL),(18,3,10,NULL,NULL),(19,2,10,NULL,NULL),(20,1,11,NULL,NULL),(21,2,11,NULL,NULL),(22,1,12,NULL,NULL),(23,2,13,NULL,NULL),(24,3,13,NULL,NULL),(25,1,14,NULL,NULL),(26,2,14,NULL,NULL),(27,3,14,NULL,NULL),(28,1,15,NULL,NULL),(29,2,16,NULL,NULL),(30,3,16,NULL,NULL),(31,1,17,NULL,NULL),(32,4,17,NULL,NULL),(33,1,18,NULL,NULL),(34,3,18,NULL,NULL),(35,5,19,NULL,NULL),(36,4,19,NULL,NULL),(37,2,19,NULL,NULL),(38,2,20,NULL,NULL),(39,3,20,NULL,NULL),(40,2,21,NULL,NULL),(41,3,21,NULL,NULL);
/*!40000 ALTER TABLE `category_destination` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `destinations`
--

DROP TABLE IF EXISTS `destinations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `destinations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opening_hours` text COLLATE utf8mb4_unicode_ci,
  `entrance_fee` text COLLATE utf8mb4_unicode_ci,
  `average_spending` text COLLATE utf8mb4_unicode_ci,
  `google_maps_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `destinations`
--

LOCK TABLES `destinations` WRITE;
/*!40000 ALTER TABLE `destinations` DISABLE KEYS */;
INSERT INTO `destinations` VALUES (4,'Monumen Bajra Sandhi','Monumen bersejarah untuk mengenang perjuangan rakyat Bali. Di dalamnya terdapat diorama perjalanan sejarah Bali dari masa prasejarah hingga perjuangan kemerdekaan, serta ruang peninjauan untuk melihat kawasan Renon dari ketinggian.','destinations/XVcG8Kpv3NNeg1bROFwLrPeNbcJZUOdvR6zKxjIq.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\"],\"hours\":\"08.00-17.00\"},{\"days\":[\"Sabtu\"],\"hours\":\"09.00-17.00\"},{\"days\":[\"Minggu\"],\"hours\":\"10.00-17.00\"}],\"notes\":\"Tutup pada hari libur nasional dan internasional.\"}','{\"type\":\"range\",\"min\":5000,\"max\":100000,\"amount\":null,\"notes\":\"Harga tiket masuk dapat berbeda tergantung kategori wisatawan, seperti wisatawan domestik dewasa, pelajar\\/mahasiswa, anak-anak, maupun wisatawan mancanegara.\"}','{\"type\":\"range\",\"min\":35000,\"max\":60000,\"amount\":null,\"notes\":\"Rentang pengeluaran dapat berbeda tergantung pilihan makanan, jumlah konsumsi, serta jenis kendaraan. Biaya tiket masuk, transportasi menuju lokasi, dan pengeluaran pribadi lainnya tidak termasuk dalam estimasi ini.\"}','https://maps.app.goo.gl/6mJ4rUTkoVs4SEPa8?g_st=ic','2026-10-18 22:56:28','2026-12-05 19:20:17'),(5,'Living World','Pusat perbelanjaan modern di Denpasar Utara dengan tenant fashion, kebutuhan rumah tangga, hiburan, supermarket, restoran, dan kafe. Cocok untuk wisata belanja, kuliner, serta rekreasi keluarga.','destinations/R2RcWUuBhsWUsj7ANlT9NjGjtkwOasBpXSYpIGlp.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"10.00-22.00\"}],\"notes\":\"\"}','{\"type\":\"range\",\"min\":2000,\"max\":5000,\"amount\":null,\"notes\":\"Biaya yang tercantum merupakan tarif parkir kendaraan, yaitu sekitar Rp2.000 per jam untuk sepeda motor dan Rp5.000 per jam untuk mobil. Biaya parkir dihitung berdasarkan durasi kendaraan berada di area parkir dan dapat bertambah sesuai lama kunjungan.\"}','{\"type\":\"range\",\"min\":50000,\"max\":100000,\"amount\":null,\"notes\":\"Perkiraan pengeluaran mencakup biaya makan, minum, dan camilan selama berkunjung. Besarnya pengeluaran dapat berbeda tergantung pilihan tenant, toko, dan lain-lain.\"}','https://maps.app.goo.gl/25jiz8npiTLxAq1t8?g_st=ic','2026-10-18 23:12:52','2026-12-05 19:24:27'),(6,'Museum Bali','Museum etnografi yang menyimpan koleksi arkeologi, benda seni, perlengkapan upacara, tekstil, dan artefak yang menggambarkan kehidupan serta perkembangan kebudayaan Bali. Kompleksnya juga menampilkan arsitektur tradisional Bali.','destinations/WHQ5DaK3fdjvlmx4AHVye29mdVnJj1dm2qoql7mP.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"08.00-17.00\"}],\"notes\":\"Tutup lebih awal pada hari jumat, pukul 14.30 WITA.\"}','{\"type\":\"range\",\"min\":5000,\"max\":100000,\"amount\":null,\"notes\":\"Tarif tiket masuk berbeda sesuai kategori wisatawan (Mancanegara, Nusantara, serta Pelajar\\/Mahasiswa lokal maupun luar Bali) dan kelompok usia (Dewasa\\/Anak-anak).\"}','{\"type\":\"range\",\"min\":35000,\"max\":60000,\"amount\":null,\"notes\":\"Estimasi berdasarkan tarif parkir resmi area Renon serta rata-rata harga konsumsi di gerai UMKM\\/kaki lima hingga rumah makan sekitar, tidak termasuk harga tiket masuk.\"}','https://maps.app.goo.gl/KdQjovxSduYrS8K38','2026-10-19 00:43:19','2026-12-05 20:38:11'),(8,'Taman Werdhi Budaya','Kompleks pusat seni dan budaya Bali yang memiliki gedung pertunjukan, ruang pamer, dan area terbuka. Tempat ini menjadi lokasi utama Pesta Kesenian Bali serta berbagai pementasan dan kegiatan seni tradisional.','destinations/0rPEJOw5XQIAQoJwbM7isD7IssYgMnhrunK6gaIM.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"07.30–15.30\"}],\"notes\":\"Area kompleks umumnya dapat dikunjungi pada siang hari, jadwal gedung mengikuti kegiatan. Jadwal dapat berubah saat persiapan atau penyelenggaraan Pesta Kesenian Bali.\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}','{\"type\":\"range\",\"min\":15000,\"max\":50000,\"amount\":null,\"notes\":\"Estimasi biaya minuman\\/camilan sederhana dan tarif parkir sekitar Rp2.000 - Rp5.000. Tidak memasukkan tiket pertunjukan khusus atau transportasi.\"}','https://www.google.com/maps/search/?api=1&query=Taman+Werdhi+Budaya+Art+Centre+Denpasar','2026-12-05 17:50:16','2026-12-05 20:39:03'),(9,'Pasar Badung','Pasar tradisional terbesar di pusat Denpasar yang menjual kebutuhan sehari-hari, buah, sayur, rempah, bahan upacara, serta aneka produk lokal. Pengunjung juga dapat mengamati aktivitas perdagangan khas masyarakat setempat.','destinations/CLc5FaVyqtGhzCrWNnruwabPaNQcUQYIdulWs3QE.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Aktivitas pasar paling ramai sejak dini hari hingga pagi dan sebagian area tetap aktif pada malam hari.\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Gratis. Tidak ada tiket masuk, biaya yang dikeluarkan berasal dari belanja dan parkir.\"}','{\"type\":\"range\",\"min\":30000,\"max\":100000,\"amount\":null,\"notes\":\"Anggaran ilustratif untuk satu porsi makanan\\/minuman atau pembelian bahan\\/produk lokal skala kecil, ditambah kemungkinan parkir. Bukan data transaksi rata-rata resmi.\"}','https://www.google.com/maps/search/?api=1&query=Pasar+Badung+Denpasar','2026-12-05 17:50:16','2026-12-05 18:24:27'),(10,'Pasar Seni Kumbasari','Pasar yang dikenal sebagai tempat mencari kerajinan, kain, pakaian, aksesori, dan cendera mata khas Bali. Lokasinya berseberangan dengan Pasar Badung dan cocok untuk wisata belanja produk lokal.','destinations/jse8jsr7Mhp7nu07XObwbnI8o8BZiIJiZF4tSULG.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Jam operasional kios dapat berbeda-beda dan sebagian besar aktivitas belanja berlangsung pada siang hari.\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Gratis. Tidak ada tiket masuk, pembelian barang bersifat opsional.\"}','{\"type\":\"range\",\"min\":40000,\"max\":150000,\"amount\":null,\"notes\":\"Estimasi pembelian satu atau beberapa suvenir kecil\\/kerajinan sederhana. Produk kain, lukisan, dan kerajinan berukuran besar dapat jauh lebih mahal. Harga sangat bergantung pada jenis barang, bahan, kualitas, dan negosiasi dengan pedagang.\"}','https://www.google.com/maps/search/?api=1&query=Pasar+Seni+Kumbasari+Denpasar','2026-12-05 17:50:16','2026-12-05 18:29:31'),(11,'Lapangan Puputan Badung','Ruang terbuka hijau di pusat kota yang menjadi tempat warga berolahraga, bersantai, dan berkumpul. Area ini juga memiliki nilai sejarah dan berada dekat Museum Bali serta Pura Agung Jagatnatha.','destinations/8EQw1oUPG1tmrktIu0XpWABZIu11YdCz5xpqQkAt.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Ruang publik, dapat dikunjungi setiap hari. Aktivitas warga umumnya ramai pada pagi dan sore hari.\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}','{\"type\":\"range\",\"min\":5000,\"max\":30000,\"amount\":null,\"notes\":\"Estimasi pembelian minuman\\/camilan dari pedagang sekitar dan tarif parkir sekitar Rp2.000 - Rp5.000. Tidak termasuk transportasi.\"}','https://www.google.com/maps/search/?api=1&query=Lapangan+Puputan+Badung+Denpasar','2026-12-05 17:50:16','2026-12-05 20:40:11'),(12,'Taman Kota Lumintang','Taman kota di Denpasar Utara yang menyediakan ruang terbuka untuk berjalan santai, berolahraga, dan menikmati suasana lingkungan. Area ini juga dikenal sebagai tempat berkumpul warga dan menikmati aktivitas rekreasi sederhana.','destinations/YdGDDTv51Bp2hUHPbE4RkYH5cBaImas3fynpqj7P.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Waktu yang lebih nyaman untuk berkunjung adalah pagi atau sore. Fasilitas dan aktivitas pedagang dapat berbeda menurut waktu kunjungan.\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Gratis. Tidak ada tiket masuk, siapkan biaya parkir jika membawa kendaraan.\"}','{\"type\":\"range\",\"min\":5000,\"max\":30000,\"amount\":null,\"notes\":\"Estimasi parkir serta minuman atau jajanan ringan dari pedagang sekitar taman.\"}','https://www.google.com/maps/search/?api=1&query=Taman+Kota+Lumintang+Denpasar','2026-12-05 17:50:16','2026-12-05 20:41:13'),(13,'Pura Agung Jagatnatha','Pura umum utama Kota Denpasar yang memiliki arsitektur khas Bali dan padmasana putih sebagai elemen utama di area pura. Tempat ini menjadi lokasi penting untuk kegiatan keagamaan sekaligus pengenalan budaya dan tradisi Bali.','destinations/naPovpCblrtf0NYJPfTQeeMJp3fDsIGzHjOLZ1QA.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Pengunjung wajib berpakaian sopan dan menghormati kegiatan persembahyangan. Area tertentu dapat dibatasi saat upacara.\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}','{\"type\":\"range\",\"min\":10000,\"max\":40000,\"amount\":null,\"notes\":\"Estimasi donasi\\/peminjaman sarung dan parkir. Tidak termasuk transportasi atau belanja di sekitar lokasi.\"}','https://www.google.com/maps/search/?api=1&query=Pura+Agung+Jagatnatha+Denpasar','2026-12-05 17:50:16','2026-12-05 20:42:42'),(14,'Desa Budaya Kertalangu','Kawasan wisata budaya dan rekreasi yang memiliki hamparan persawahan, jalur berjalan kaki, serta Gong Perdamaian Dunia. Pengunjung dapat menikmati suasana hijau, berolahraga ringan, dan mengikuti aktivitas edukasi atau rekreasi yang tersedia.','destinations/brw9pxMrtTOnSvwEDpJkgRLydywpFmsUdEDX2TEa.png','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"08.00–22.00 WITA\"}],\"notes\":\"Aktivitas seperti berkuda, memancing, outbound, atau workshop bergantung pada operator dan ketersediaan.\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}','{\"type\":\"range\",\"min\":10000,\"max\":75000,\"amount\":null,\"notes\":\"Estimasi parkir, minuman\\/makanan ringan, dan kemungkinan satu aktivitas berbayar sederhana. Tidak termasuk paket aktivitas khusus.\"}','https://www.google.com/maps/search/?api=1&query=Desa+Budaya+Kertalangu+Denpasar','2026-12-05 17:50:16','2026-12-05 20:43:39'),(15,'Hutan Mangrove Bali','Kawasan ekowisata mangrove yang menawarkan pengalaman berjalan di jalur kayu di antara vegetasi bakau. Pengunjung dapat mengenal ekosistem pesisir, mengamati tumbuhan dan satwa, serta menikmati suasana alam yang berbeda dari pusat kota.','destinations/1yXXawdcSiff0vDsp9wnqI3j6eFKvlQcRrO4pMqj.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"08.00–18.00 WITA\"}],\"notes\":\"\"}','{\"type\":\"fixed\",\"min\":null,\"max\":null,\"amount\":10000,\"notes\":\"Sekitar Rp10.000\\/orang menurut publikasi Dinas Pariwisata Denpasar.  Aktivitas perahu dilaporkan sekitar Rp25.000\\/orang pada publikasi pariwisata.\"}','{\"type\":\"range\",\"min\":15000,\"max\":60000,\"amount\":null,\"notes\":\"Estimasi tiket Rp10.000 ditambah parkir atau minuman, batas atas memasukkan opsi perahu sekitar Rp25.000\\/orang. Tidak termasuk transportasi.\"}','https://www.google.com/maps/search/?api=1&query=Hutan+Mangrove+Bali+Suwung+Kauh+Denpasar','2026-12-05 17:50:16','2026-12-05 20:46:55'),(16,'Pura Maospahit','Pura bersejarah di Denpasar yang menonjolkan bangunan bata merah dengan pengaruh arsitektur Majapahit. Kompleksnya memiliki gerbang, halaman, dan ornamen tradisional yang menarik untuk mengenal sejarah serta arsitektur pura Bali.','destinations/idSWHqg4NJVwckFjqZgi3zNI0QL8HSMA3TiGYQdy.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"09.00–16.00 WITA\"}],\"notes\":\"Merupakan tempat ibadah aktif; gunakan pakaian sopan dan ikuti arahan pengelola\\/pengempon.\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}','{\"type\":\"range\",\"min\":5000,\"max\":30000,\"amount\":null,\"notes\":\"Estimasi donasi sukarela dan parkir. Tidak termasuk transportasi.\"}','https://www.google.com/maps/search/?api=1&query=Pura+Maospahit+Denpasar','2026-12-05 17:50:16','2026-12-05 20:49:58'),(17,'Taman Wisata Tukad Bindu','Ruang rekreasi di tepi sungai yang dilengkapi jalur pedestrian, area duduk, gazebo, dan ruang bermain anak. Pengunjung dapat berjalan santai, berolahraga ringan, serta menikmati jajanan lokal di area sekitar.','destinations/WZygmeOz0rwvvrmjTYHmz0MlnMh1leRlfIXzDbFc.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"Umumnya gratis, parkir dapat dikenakan biaya.\"}','{\"type\":\"range\",\"min\":5000,\"max\":40000,\"amount\":null,\"notes\":\"Estimasi parkir dan satu porsi jajanan\\/minuman lokal. Aktivitas tambahan atau pembelian makanan lebih banyak akan meningkatkan biaya.\"}','https://www.google.com/maps/search/?api=1&query=Taman+Wisata+Tukad+Bindu+Denpasar','2026-12-05 17:50:16','2026-12-05 20:56:02'),(18,'Taman Kumbasari','Taman dan jalur pedestrian di sepanjang Tukad Badung yang berada di antara kawasan Pasar Badung dan Pasar Kumbasari. Area ini menarik untuk berjalan santai, menikmati suasana sungai, melihat ornamen kota, dan berfoto terutama pada sore hingga malam hari.','destinations/h6N40Ffz5BLv9zOdwYIXhDbQ10rHvMdArRX7DKNG.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}','{\"type\":\"range\",\"min\":5000,\"max\":35000,\"amount\":null,\"notes\":\"Estimasi parkir dan jajanan\\/minuman di sekitar kawasan pasar.\"}','https://www.google.com/maps/search/?api=1&query=Taman+Kumbasari+Denpasar','2026-12-05 17:50:16','2026-12-05 20:56:52'),(19,'Pasar Kreneng','Pasar tradisional yang menyediakan kebutuhan sehari-hari, pakaian, perlengkapan rumah tangga, serta aneka makanan lokal. Kawasan ini juga dikenal dengan aktivitas pasar malam dan jajanan yang ramai dikunjungi masyarakat.','destinations/8yHBMBhCex9Oymtykwyo8Smp4QpmiJcQRzvYuWqf.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"24 Jam\"}],\"notes\":\"Jam setiap kios bisa berbeda.\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}','{\"type\":\"range\",\"min\":25000,\"max\":80000,\"amount\":null,\"notes\":\"Estimasi satu porsi makanan\\/minuman dan kemungkinan pembelian kecil di pasar.\"}','https://www.google.com/maps/search/?api=1&query=Pasar+Kreneng+Denpasar','2026-12-05 17:50:16','2026-12-05 20:58:38'),(20,'Puri Agung Jro Kuta','Kompleks puri bersejarah yang memperlihatkan tata ruang, gerbang, dan halaman khas kediaman bangsawan Bali. Puri ini masih memiliki fungsi budaya dan keagamaan sehingga pengunjung dapat mengenal warisan tradisi secara lebih dekat.','destinations/OnlEByIbRyIvUSJcxngEDusda5xSSc1RRKVWMao2.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\",\"Minggu\"],\"hours\":\"09.00–17.00\"}],\"notes\":\"\"}','{\"type\":\"free\",\"min\":null,\"max\":null,\"amount\":null,\"notes\":\"\"}','{\"type\":\"range\",\"min\":5000,\"max\":30000,\"amount\":null,\"notes\":\"Estimasi donasi sukarela dan parkir. Tidak termasuk transportasi.\"}','https://www.google.com/maps/search/?api=1&query=Puri+Agung+Jro+Kuta+Denpasar','2026-12-05 17:50:16','2026-12-05 20:59:20'),(21,'Museum Bung Karno','Museum sejarah yang didedikasikan untuk mengenang perjalanan hidup dan pemikiran Presiden pertama Indonesia. Koleksinya mencakup foto, dokumen, lukisan, serta benda-benda yang berkaitan dengan kehidupan dan sejarah Bung Karno.','destinations/M1VKnaxLPTrMxH4nEl8HdYxIPGVGXQPGybNySvvn.jpg','{\"schedules\":[{\"days\":[\"Senin\",\"Selasa\",\"Rabu\",\"Kamis\",\"Jumat\",\"Sabtu\"],\"hours\":\"09.00–17.00\"}],\"notes\":\"\"}','{\"type\":\"range\",\"min\":25000,\"max\":50000,\"amount\":null,\"notes\":\"Tarif tiket masuk berbeda sesuai kategori wisatawan (WNA & WNI).\"}','{\"type\":\"range\",\"min\":35000,\"max\":75000,\"amount\":null,\"notes\":\"Estimasi makanan dan minumana di sekitar museum dan biaya parkir.\"}','https://www.google.com/maps/search/?api=1&query=Museum+Bung+Karno+Denpasar','2026-12-05 17:50:16','2026-12-05 21:02:09');
/*!40000 ALTER TABLE `destinations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `itineraries`
--

DROP TABLE IF EXISTS `itineraries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `itineraries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `trip_id` bigint unsigned NOT NULL,
  `destination_id` bigint unsigned NOT NULL,
  `date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `duration` int unsigned DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `itineraries_trip_id_foreign` (`trip_id`),
  KEY `itineraries_destination_id_foreign` (`destination_id`),
  CONSTRAINT `itineraries_destination_id_foreign` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `itineraries_trip_id_foreign` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `itineraries`
--

LOCK TABLES `itineraries` WRITE;
/*!40000 ALTER TABLE `itineraries` DISABLE KEYS */;
INSERT INTO `itineraries` VALUES (3,9,4,'2026-11-25','22:30:00',120,NULL,1,'2026-11-16 02:01:00','2026-11-27 01:53:04'),(6,12,5,'2026-11-16','08:00:00',120,NULL,1,'2026-11-16 05:50:11','2026-11-16 05:50:11'),(7,13,4,'2026-11-18','08:00:00',120,NULL,1,'2026-11-16 06:05:06','2026-11-16 06:05:06'),(9,19,5,'2026-11-18','08:00:00',120,NULL,1,'2026-11-27 02:48:28','2026-11-27 02:48:28'),(10,19,6,'2026-11-18','10:00:00',120,NULL,2,'2026-11-27 02:53:35','2026-11-27 02:53:35'),(14,21,5,'2026-12-31','08:00:00',120,NULL,1,'2026-12-05 06:02:56','2026-12-05 06:14:12'),(15,21,4,'2026-12-31','10:00:00',120,NULL,2,'2026-12-05 06:04:58','2026-12-05 06:14:12'),(16,21,5,'2027-01-01','08:00:00',120,NULL,1,'2026-12-05 06:19:28','2026-12-05 06:19:28'),(17,22,5,'2026-12-31','08:00:00',120,NULL,1,'2026-12-05 06:22:40','2026-12-05 06:22:40');
/*!40000 ALTER TABLE `itineraries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_10_13_110322_create_categories_table',1),(5,'2026_10_13_110336_create_destinations_table',1),(6,'2026_10_13_110349_create_trips_table',1),(7,'2026_10_13_110417_create_trip_preferences_table',1),(8,'2026_10_13_110429_create_itineraries_table',1),(9,'2026_10_13_110557_create_category_destination_table',1),(10,'2026_10_28_132406_create_reviews_table',2),(11,'2026_11_16_000000_allow_multiple_destination_reviews_per_user',3),(12,'2026_11_27_000000_add_auth_provider_and_has_password_to_users_table',4);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
INSERT INTO `password_reset_tokens` VALUES ('alexazyneta@gmail.com','$2y$12$lwGKSQlYXs18h9ihI4eYQOKvQcAeQRlNb3lQv8QrMV4ckCrrap9yO','2026-12-05 05:18:45'),('gungdiahparwati@gmail.com','$2y$12$vsKIrNOO6prQGkWc4h2Bde5rsMtzZqWDmJmFe/3rRuaeWpXg9.gR.','2026-12-05 06:15:39'),('gungdiahparwati20@gmail.com','$2y$12$pv9Jqy5G4IBLFwx6x9QjV.KLZpthYkVYfrg2GFQww/N08QXDxufhq','2026-12-05 05:58:22');
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `destination_id` bigint unsigned NOT NULL,
  `rating` tinyint unsigned NOT NULL,
  `review` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `reviews_destination_id_foreign` (`destination_id`),
  KEY `reviews_user_id_index` (`user_id`),
  CONSTRAINT `reviews_destination_id_foreign` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,6,5,4,'Buaguss','2026-11-14 20:50:53','2026-11-27 02:47:02'),(2,6,4,5,'mantap','2026-11-15 22:22:03','2026-11-15 22:22:03'),(5,10,4,5,'mantap','2026-12-05 05:46:51','2026-12-05 05:46:51');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('BDcgJSu3ksl25Vgb1kDYu5p8A0WMedPku89Ea8O5',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJ4S3ZCeGRrMHJoS0tQbnVuR1l1M3N4UFUyWHpyVHZvYURkVXpaRHVpIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1796533877),('bPbyP8HLxb7rvhOJd2YByADK6KUV5vzKmW0gU0os',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJTeUlqWkVHTEhvdUhJOHFIWmpQeXM4cGdJcnNjQXE4YmFkVHVqMnJaIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hdXRoXC9nb29nbGVcL3JlZGlyZWN0Iiwicm91dGUiOiJvYXV0aC5yZWRpcmVjdCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1796533883),('e483mqS31ocJgRKjI4pmWm9AuEOoAVneq9zLAUbU',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJ6cW53dm1sZlFVcmkxTDZCM0R5ZjlrV2k1NllsRUN0YnpWa2t5ZHJVIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2F1dGhcL2dvb2dsZVwvcmVkaXJlY3QiLCJyb3V0ZSI6Im9hdXRoLnJlZGlyZWN0In19',1796534010),('Nr5Sbcb7uRefRHkIzcquUJjZdtL4jSXdnGoiIFzZ',10,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJXQml2UHhTWnpDWEhwdWwyTDNRNFd3TmM5a2dvb0JTODB5dU81S0Y3IiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvbG9jYWxob3N0OjgwMDBcL3VzZXJcL2V4cGxvcmUiLCJyb3V0ZSI6ImV4cGxvcmUuaW5kZXgifSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjEwLCJwYXNzd29yZF9oYXNoX3dlYiI6IjQyYWQ3NjAyNDE1ZTgzZjJhODkwOTFkYzViMTYzNDM2MGU4NDhhMDI4YjE4MzgyMDFlYmYyNGFiNTBmNDNiNGUifQ==',1796534422),('QrON3m7Slc99XjXmxO2pNlKeKSjHOpZXseIH0y3O',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','eyJfdG9rZW4iOiI2S2tsZThLNHhrTjJYOVJMRlphSDJjUHlBN2dTM0Q3N1RBYTUzY3NCIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvbG9jYWxob3N0OjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9fQ==',1796533975);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trip_preferences`
--

DROP TABLE IF EXISTS `trip_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trip_preferences` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `trip_id` bigint unsigned NOT NULL,
  `category_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trip_preferences_trip_id_category_id_unique` (`trip_id`,`category_id`),
  KEY `trip_preferences_category_id_foreign` (`category_id`),
  CONSTRAINT `trip_preferences_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `trip_preferences_trip_id_foreign` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trip_preferences`
--

LOCK TABLES `trip_preferences` WRITE;
/*!40000 ALTER TABLE `trip_preferences` DISABLE KEYS */;
INSERT INTO `trip_preferences` VALUES (13,9,1,'2026-11-16 00:22:17','2026-11-16 00:22:17'),(20,12,1,'2026-11-16 05:49:53','2026-11-16 05:49:53'),(21,12,5,'2026-11-16 05:49:53','2026-11-16 05:49:53'),(22,13,1,'2026-11-16 06:04:57','2026-11-16 06:04:57'),(23,13,3,'2026-11-16 06:04:57','2026-11-16 06:04:57'),(30,19,1,'2026-11-27 02:48:10','2026-11-27 02:48:10'),(31,19,5,'2026-11-27 02:48:10','2026-11-27 02:48:10'),(33,21,5,'2026-12-05 06:02:35','2026-12-05 06:02:35'),(34,21,1,'2026-12-05 06:16:49','2026-12-05 06:16:49'),(35,22,5,'2026-12-05 06:22:31','2026-12-05 06:22:31');
/*!40000 ALTER TABLE `trip_preferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trips`
--

DROP TABLE IF EXISTS `trips`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trips` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `trip_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `trips_user_id_foreign` (`user_id`),
  CONSTRAINT `trips_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trips`
--

LOCK TABLES `trips` WRITE;
/*!40000 ALTER TABLE `trips` DISABLE KEYS */;
INSERT INTO `trips` VALUES (9,6,'Example','2026-11-25','2026-11-26','2026-11-16 00:21:26','2026-11-16 00:21:26'),(12,7,'gung diah','2026-11-16','2026-11-16','2026-11-16 05:33:26','2026-11-16 05:33:35'),(13,7,'bbbb','2026-11-18','2026-11-19','2026-11-16 06:04:51','2026-11-16 06:04:51'),(19,6,'My First Trip to Denpasar','2026-11-18','2026-11-20','2026-11-27 02:48:03','2026-11-27 02:48:03'),(21,10,'Example#1','2026-12-31','2027-01-01','2026-12-05 06:02:01','2026-12-05 06:02:01'),(22,9,'gu','2026-12-31','2027-01-01','2026-12-05 06:22:28','2026-12-05 06:22:28');
/*!40000 ALTER TABLE `trips` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `auth_provider` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `has_password` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Gung Diah','agungparwati20@gmail.com','2026-11-14 00:57:47','$2y$12$vvC7uKt0OLGHjLtajWIy/O.RJV1MyH.7xk/IlProaukWzzfhBuANu','admin',NULL,1,NULL,'2026-10-18 23:46:57','2026-11-14 00:57:47'),(2,'Reva','putureva28@gmail.com',NULL,'$2y$12$xMcKRkCuVIHWuJ/g4CUGB.Ma1QuHQSWWTrk29XxmFw1S6yDyFj/26','admin',NULL,1,NULL,'2026-10-18 23:46:58','2026-10-18 23:46:58'),(3,'Rere','revalinagirsang54@gmail.com',NULL,'$2y$12$hKREOhwu9MHqkANxqZkVuOhfNVj3FUZQVrGShdX2hPkSiYuGL3e86','admin',NULL,1,NULL,'2026-10-18 23:46:58','2026-10-18 23:46:58'),(4,'Febri','niputufebriantitrpl@gmail.com',NULL,'$2y$12$PCUCyWomxNuiFyWP.5cDfu9g6q7CvuvDjLLdUPEgtEAwgfxKhrMk6','admin',NULL,1,NULL,'2026-10-18 23:46:58','2026-10-18 23:46:58'),(5,'Natania','taniatasya252@gmail.com',NULL,'$2y$12$TI8MyW/U60oF61juLKMCMOOUB1OBTgOl3ZLacjope80ZuqssOz01e','admin',NULL,1,NULL,'2026-10-18 23:46:58','2026-10-18 23:46:58'),(6,'Victoria Moriarty','victoriamoriarty20@gmail.com','2026-11-14 02:13:20','$2y$12$xURitZ6QgWVZpbIGHatswOODjQw9AY9.M5gIDrgZyr4tibl3mbrBu','user','google',1,'4Qq3wO8uOOE6EHvDISyaDC61RGhQk7UwCj9Nn49Xo4uM0aXbwBRPSCtV4zkt','2026-11-14 02:13:20','2026-12-01 23:58:39'),(7,'ANAK AGUNG ISTRI DIAH PARWATI','2515354015@pnb.ac.id','2026-11-16 05:32:38','$2y$12$e3veAKgNPRhcA3BC1se2gOnM1rIUqT6rLW/IOkNmS1E0QFI4YU5Iu','user',NULL,1,NULL,'2026-11-16 05:32:38','2026-11-16 05:32:38'),(8,'User1','gungdiahparwati20@gmail.com',NULL,'$2y$12$Mzi/HCg8.3wRF1DQMv0UGuHP12dXisoN4U8BNfOPHBNMz/WrdnYzW','user',NULL,1,NULL,'2026-12-05 05:07:20','2026-12-05 05:07:20'),(9,'Gung Diah Parwati','gungdiahparwati@gmail.com','2026-12-05 05:10:57','$2y$12$PWNYXVu1GHpEO00tYCX7ROwtcbeY2vC1Zc5Vwmu5VvaxiINXbSZBO','user','google',1,'8K1lWIygwUzi0RWRLHyAoNmRoSnJOel6CZizOyQBY3voqsgiPnBt9m8rDdm5','2026-12-05 05:10:57','2026-12-05 05:17:21'),(10,'gungdiahh_1','alexazyneta@gmail.com','2026-12-05 05:11:33','$2y$12$bmVO.F9nherDrBSv28bVVu5cJExQqlTqX8i4ZJxKUMyYUqmhlgZFa','user','google',0,NULL,'2026-12-05 05:11:33','2026-12-05 05:11:33');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-06 13:24:24
