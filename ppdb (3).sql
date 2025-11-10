-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 01 Jun 2025 pada 19.30
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ppdb`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `calonsiswa`
--

CREATE TABLE `calonsiswa` (
  `ID` int(11) NOT NULL,
  `NamaLengkap` varchar(100) DEFAULT NULL,
  `JenisKelamin` enum('laki-laki','perempuan') DEFAULT NULL,
  `TempatLahir` varchar(50) DEFAULT NULL,
  `TanggalLahir` datetime DEFAULT NULL,
  `Agama` varchar(20) DEFAULT NULL,
  `AlamatRT` varchar(5) DEFAULT NULL,
  `AlamatRW` varchar(5) DEFAULT NULL,
  `AlamatDusun` varchar(50) DEFAULT NULL,
  `AlamatDesa` varchar(50) DEFAULT NULL,
  `AlamatKecamatan` varchar(50) DEFAULT NULL,
  `AlamatKabKota` varchar(50) DEFAULT NULL,
  `TinggalBersama` varchar(20) DEFAULT NULL,
  `JumlahSaudara` int(11) DEFAULT NULL,
  `PenggunaID` int(11) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `nomorPendaftaran` varchar(20) DEFAULT NULL,
  `akta` varchar(255) DEFAULT NULL,
  `kk` varchar(255) DEFAULT NULL,
  `ktp_ayah` varchar(255) DEFAULT NULL,
  `ktp_ibu` varchar(255) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `status_pendaftaran` enum('menunggu','diproses','diterima','lulus','tidak_lulus','lengkapi_berkas') DEFAULT 'menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `calonsiswa`
--

INSERT INTO `calonsiswa` (`ID`, `NamaLengkap`, `JenisKelamin`, `TempatLahir`, `TanggalLahir`, `Agama`, `AlamatRT`, `AlamatRW`, `AlamatDusun`, `AlamatDesa`, `AlamatKecamatan`, `AlamatKabKota`, `TinggalBersama`, `JumlahSaudara`, `PenggunaID`, `createdAt`, `updatedAt`, `nomorPendaftaran`, `akta`, `kk`, `ktp_ayah`, `ktp_ibu`, `foto`, `status_pendaftaran`) VALUES
(1, 'Panji Restu', 'laki-laki', 'aaaaa', '2013-06-09 00:00:00', 'islam', '03', '02', 'Abc', 'Viktor', 'Tangerang', 'Tangerang', 'Orang Tua', 3, 4, '2025-06-01 12:17:20', '2025-06-01 16:07:24', 'PSB-2025-0001', 'akta-1748780240241-575686502.jpg', 'kk-1748780240242-330306877.jpg', 'ktp_ayah-1748780240243-985685496.jpg', 'ktp_ibu-1748780240244-449132782.jpg', NULL, 'diterima');

-- --------------------------------------------------------

--
-- Struktur dari tabel `catatan`
--

CREATE TABLE `catatan` (
  `id_catatan` int(11) NOT NULL,
  `judul_catatan` varchar(255) NOT NULL,
  `isi_catatan` text NOT NULL,
  `id_pengguna` int(11) NOT NULL,
  `CalonSiswaID` int(11) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `content`
--

CREATE TABLE `content` (
  `id` int(11) NOT NULL,
  `content_type` enum('program_pembelajaran','special_program','intrakurikuler','fasilitas','keunggulan','ekstrakurikuler','jam_belajar','informasi_pendaftaran','mukadimah','kurikulum','visi','misi') NOT NULL,
  `title` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `schedule_days` varchar(50) DEFAULT NULL,
  `schedule_time` varchar(50) DEFAULT NULL,
  `additional_info` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`additional_info`)),
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `content`
--

INSERT INTO `content` (`id`, `content_type`, `title`, `description`, `schedule_days`, `schedule_time`, `additional_info`, `createdAt`, `updatedAt`) VALUES
(1, 'program_pembelajaran', 'Program Pembelajaran', 'Moral dan nilai-nilai Agama, Sosial, emosional dan kemandirian, Bahasa, Kognitif, Fisik/Motorik, Seni', NULL, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(2, 'special_program', 'Special Program', 'Special Event, Special Day, Fieldtrip', NULL, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(3, 'intrakurikuler', 'Kegiatan Intrakurikuler', 'Berenang, Outbound, Market Day, Kidzania, Cooking Class, Pemantapan Persiapan Sekolah Dasar', NULL, NULL, NULL, '0000-00-00 00:00:00', '2025-05-25 09:36:17'),
(4, 'fasilitas', 'Fasilitas Kami', 'Gedung milik sendiri, Alat Drumband, Perpustakaan, Ruang multimedia, Alat permainan edukatif indoor/outdoor, Area Permainan Anak, Mandi Bola', NULL, NULL, NULL, '0000-00-00 00:00:00', '2025-05-25 09:37:21'),
(5, 'keunggulan', 'Keunggulan Kami', 'Kurikulum terpadu Depag dan Diknas, Ruang belajar nyaman, Lokasi aman dan nyaman', NULL, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(6, 'informasi_pendaftaran', 'Informasi Pendaftaran', 'PAUD KB NURUL IZZAH', NULL, NULL, '{\n  \"tempat\": [\n    \"Grand Depok City, Cluster Alamanda Blok C6 No. 9\"\n  ],\n  \"kontak\": [\n    \"Bunda Aminah : 0819-3212-1119\"\n  ],\n  \"biaya_spp\": \"Rp 265.000 per bulan\",\n  \"paket_pendaftaran\": \"Rp 5.685.000\",\n  \"catatan\": \"Copyright © 2020 PKBM Nurul Izzah Depok\"\n}\n', '0000-00-00 00:00:00', '2025-05-25 18:39:49'),
(7, 'ekstrakurikuler', 'Ekstrakurikuler', 'Drumband, Seni Tari', NULL, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(8, 'jam_belajar', 'Jam Belajar Toddler', NULL, 'Senin, Rabu, Jum\'at', '08.15 - 10.00 WIB', NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(9, 'jam_belajar', 'Jam Belajar TK A & B', ' ', 'Senin s.d Jum\'at', '09.00 - 10.30 WIB', NULL, '0000-00-00 00:00:00', '2025-05-25 09:40:47'),
(10, 'mukadimah', 'Mukadimah', 'Perkembangan dunia teknologi dan informasi begitu cepat dan tanpa batas, sehingga begitu mudah diserap segala informasi yang ada oleh semua usia kecuali anak-anak usia dini. Oleh karena itu dibutuhkan sebuah tempat yang dapat memberikan pendidikan yang berlandaskan akhlaq dan budipekerti yang baik sejak usia dini Kami meyakini pendidikan agama yang ditanamkan sejak dini akan berpengaruh kepada anak sampai dewasa. Orangtua jamgan sampai salah memilih tempat untuk menitipkan anaknya. Pilihlah tempat atau lembaga yang memberikan penekanan agama sejak dini yang tentunya juga tidak menyampingkan aspek pendidikan secara formal, karena kecerdasan anak tidak dilihat dari segi IQ nya saja tetapi segi emosional dan spiritual. Jadi salah satu unsur kecerdasan yang tidak boleh diabaikan adalah kecerdasan spiritual. Para ahli sepakat bahwa kecerdasan seseorang anak tidak selalu dari score nilai Intelegensi Quotient (IQ)-nya saja, namun juga dilihat dari Emotional Quotient (EQ) dan Spiritual Quotient (SQ)-an juga penggabungan antara keduanya Emotional Spiritual Quotient (ESQ). Karena anak sejak dalam rahim sudah mempunyai potensi cerdas spiritual. Jika tidak dikembangkan sejak dini maka anak-anak tidak berkembang secara optimal, masa kanak-kanak adalah saat yang paling tepat untuk memupuk kecerdasan spiritual seseorang ', NULL, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(11, 'kurikulum', 'Kurikulum Kami', 'Kurikulum nasional (Diknas), kurikulum kementerian agama (Kemenag), dan kurikulum dengan kegiatan menyenangkan (50% indoor & 50% outdoor)', NULL, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(12, 'visi', 'Visi', 'Membentuk Anak Yang Cerdas, baik, Terampil, Berakhlak Mulia Serta Sholeh Dan Sholikha Sehingga Terwujud Anak Yang Kreatif Dan Mandiri', NULL, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(13, 'misi', 'Misi', '1. Melaksanakan Pembelajaran aktif, Kreatif, Efektif Dan Inovatif\n2. Mendidik Anak Secara Optimal Sesuai Dengan Kemampuan Anak\n3. Menyiapkan Anak Didik Kejenjang Pendidikan Dasar Dengan Ketercapaian Kompetensi Dasar Sesuai Tahapan Perkembangan Anak', NULL, NULL, NULL, '0000-00-00 00:00:00', '0000-00-00 00:00:00'),
(14, 'informasi_pendaftaran', 'Alur Pendaftaran Online', '## Tata Cara Pendaftaran Online Peserta Didik Baru\n\n1. **Daftar akun di website ini\n2. **Siapkan Berkas Untuk Mengisi Formulir**\n   a. Akta Kelahiran\n   b. KTP\n   c. Kartu Keluarga\n   d. KTP Ayah dan ibu\n   e. Ijazah\n\n2. **Mengisi Formulir Pendaftaran Online**\n   Silahkan buka formulir pendaftaran melalui menu **daftar**, dan isikan identitas sesuai dengan berkas yang telah anda siapkan pada poin 1, kemudian klik tombol Daftar.\n\n3. **Konfirmasi Pendaftaran**\n   Setelah melakukan pengisian Formulir secara online, harap melakukan konfirmasi pendaftaran ke nomor :', NULL, NULL, '{\"kontak\":[\"Bunda Aminah : 0819-3212-1119\"],\"catatan\":\"Copyright © 2020 PKBM Nurul Izzah Depok\"}', '2025-05-16 23:51:03', '2025-05-16 23:51:03');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jadwalwawancara`
--

CREATE TABLE `jadwalwawancara` (
  `ID` int(11) NOT NULL,
  `CalonSiswaID` int(11) NOT NULL,
  `tanggal` datetime DEFAULT NULL,
  `link_zoom` varchar(255) DEFAULT NULL,
  `status` enum('terjadwal','selesai','dibatalkan') DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `jadwalwawancara`
--

INSERT INTO `jadwalwawancara` (`ID`, `CalonSiswaID`, `tanggal`, `link_zoom`, `status`, `createdAt`, `updatedAt`) VALUES
(1, 1, '2025-06-04 15:26:12', 'https://zoom.us/j/123456789', 'terjadwal', '2025-06-01 15:26:12', '2025-06-01 15:26:12'),
(2, 1, '2025-06-04 15:28:20', 'https://zoom.us/j/123456789', 'terjadwal', '2025-06-01 15:28:20', '2025-06-01 15:28:20'),
(3, 1, '2025-06-04 15:30:35', 'https://zoom.us/j/123456789', 'terjadwal', '2025-06-01 15:30:35', '2025-06-01 15:30:35'),
(4, 1, '2025-06-04 15:30:39', 'https://zoom.us/j/123456789', 'terjadwal', '2025-06-01 15:30:39', '2025-06-01 15:30:39'),
(5, 1, '2025-06-04 15:30:43', 'https://zoom.us/j/123456789', 'terjadwal', '2025-06-01 15:30:43', '2025-06-01 15:30:43'),
(6, 1, '2025-06-04 15:53:51', 'https://zoom.us/j/123456789', 'terjadwal', '2025-06-01 15:53:51', '2025-06-01 15:53:51'),
(7, 1, '2025-06-04 15:54:58', 'https://zoom.us/j/123456789', 'terjadwal', '2025-06-01 15:54:58', '2025-06-01 15:54:58'),
(8, 1, '2025-06-04 16:12:59', 'https://zoom.us/j/123456789', 'terjadwal', '2025-06-01 16:12:59', '2025-06-01 16:12:59'),
(9, 1, '2025-06-04 16:16:57', 'https://zoom.us/j/123456789', 'terjadwal', '2025-06-01 16:16:57', '2025-06-01 16:16:57');

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id_notifikasi` int(11) NOT NULL,
  `pesan` text NOT NULL,
  `status` enum('dibaca','belum_dibaca') DEFAULT 'belum_dibaca',
  `id_pengguna` int(11) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `deletedAt` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `notifikasi`
--

INSERT INTO `notifikasi` (`id_notifikasi`, `pesan`, `status`, `id_pengguna`, `createdAt`, `updatedAt`, `deletedAt`) VALUES
(1, 'Pendaftaran atas nama Panji Pangestu berhasil didaftarkan', 'belum_dibaca', 4, '2025-06-01 09:36:59', '2025-06-01 09:36:59', NULL),
(2, 'Pendaftaran atas nama Ardelia berhasil didaftarkan', 'belum_dibaca', 4, '2025-06-01 11:50:37', '2025-06-01 11:50:37', NULL),
(3, 'Pendaftaran atas nama Panji Restu berhasil didaftarkan', 'belum_dibaca', 4, '2025-06-01 12:17:20', '2025-06-01 12:17:20', NULL),
(4, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 13:00:38', '2025-06-01 13:00:38', NULL),
(5, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 13:07:37', '2025-06-01 13:07:37', NULL),
(6, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 13:08:51', '2025-06-01 13:08:51', NULL),
(7, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 13:12:43', '2025-06-01 13:12:43', NULL),
(8, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 13:16:47', '2025-06-01 13:16:47', NULL),
(9, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 13:22:17', '2025-06-01 13:22:17', NULL),
(10, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 13:26:56', '2025-06-01 13:26:56', NULL),
(11, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 13:27:56', '2025-06-01 13:27:56', NULL),
(12, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 13:34:16', '2025-06-01 13:34:16', NULL),
(13, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 13:37:43', '2025-06-01 13:37:43', NULL),
(14, 'Hai Panji Restu, pembayaran Anda telah dikirim kepada admin dan menunggu verifikasi ulang.', 'belum_dibaca', 4, '2025-06-01 13:37:43', '2025-06-01 13:37:43', NULL),
(15, 'Pembayaran Anda telah diverifikasi. Jadwal wawancara: 4/6/2025, 22.26.12. Link: https://zoom.us/j/123456789', 'belum_dibaca', 4, '2025-06-01 15:26:12', '2025-06-01 15:26:12', NULL),
(16, 'Pembayaran Anda telah diverifikasi. Jadwal wawancara: 4/6/2025, 22.28.20. Link: https://zoom.us/j/123456789', 'belum_dibaca', 4, '2025-06-01 15:28:20', '2025-06-01 15:28:20', NULL),
(17, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 15:29:38', '2025-06-01 15:29:38', NULL),
(18, 'Hai Pendaftaran atas nama Panji Restu telah dikirim kepada admin dan menunggu verifikasi ulang.', 'belum_dibaca', 4, '2025-06-01 15:29:38', '2025-06-01 15:29:38', NULL),
(19, 'Pembayaran dari Panji Restu (ID: 1) telah diperbarui dan menunggu verifikasi ulang.', 'belum_dibaca', 1, '2025-06-01 15:30:31', '2025-06-01 15:30:31', NULL),
(20, 'Hai Pendaftaran atas nama Panji Restu telah dikirim kepada admin dan menunggu verifikasi ulang.', 'belum_dibaca', 4, '2025-06-01 15:30:31', '2025-06-01 15:30:31', NULL),
(21, 'Pembayaran Anda telah diverifikasi. Jadwal wawancara: 4/6/2025, 22.30.35. Link: https://zoom.us/j/123456789', 'belum_dibaca', 4, '2025-06-01 15:30:35', '2025-06-01 15:30:35', NULL),
(22, 'Pembayaran Anda telah diverifikasi. Jadwal wawancara: 4/6/2025, 22.30.39. Link: https://zoom.us/j/123456789', 'belum_dibaca', 4, '2025-06-01 15:30:39', '2025-06-01 15:30:39', NULL),
(23, 'Pembayaran Anda telah diverifikasi. Jadwal wawancara: 4/6/2025, 22.30.43. Link: https://zoom.us/j/123456789', 'belum_dibaca', 4, '2025-06-01 15:30:43', '2025-06-01 15:30:43', NULL),
(24, 'Pembayaran Anda telah diverifikasi. Jadwal wawancara: 4/6/2025, 22.53.51. Link: https://zoom.us/j/123456789', 'belum_dibaca', 4, '2025-06-01 15:53:51', '2025-06-01 15:53:51', NULL),
(25, 'Pembayaran Anda telah diverifikasi. Jadwal wawancara: 4/6/2025, 22.54.58. Link: https://zoom.us/j/123456789', 'belum_dibaca', 4, '2025-06-01 15:54:58', '2025-06-01 15:54:58', NULL),
(26, 'Pembayaran Anda telah diverifikasi. Jadwal wawancara: 4/6/2025, 23.12.59. Link: https://zoom.us/j/123456789', 'belum_dibaca', 4, '2025-06-01 16:12:59', '2025-06-01 16:12:59', NULL),
(27, 'Pembayaran Anda telah diverifikasi. Jadwal wawancara: 4/6/2025, 23.16.57. Link: https://zoom.us/j/123456789', 'belum_dibaca', 4, '2025-06-01 16:16:57', '2025-06-01 16:16:57', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `orangtua`
--

CREATE TABLE `orangtua` (
  `ID` int(11) NOT NULL,
  `Peran` enum('Ayah','Ibu','Wali') DEFAULT NULL,
  `Nama` varchar(100) DEFAULT NULL,
  `TempatLahir` varchar(50) DEFAULT NULL,
  `TanggalLahir` date DEFAULT NULL,
  `PendidikanTerakhir` varchar(20) DEFAULT NULL,
  `Pekerjaan` varchar(50) DEFAULT NULL,
  `AlamatRT` varchar(5) DEFAULT NULL,
  `AlamatRW` varchar(5) DEFAULT NULL,
  `AlamatDusun` varchar(50) DEFAULT NULL,
  `AlamatDesa` varchar(50) DEFAULT NULL,
  `AlamatKecamatan` varchar(50) DEFAULT NULL,
  `AlamatKabKota` varchar(50) DEFAULT NULL,
  `CalonSiswaID` int(11) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `Telepon` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `orangtua`
--

INSERT INTO `orangtua` (`ID`, `Peran`, `Nama`, `TempatLahir`, `TanggalLahir`, `PendidikanTerakhir`, `Pekerjaan`, `AlamatRT`, `AlamatRW`, `AlamatDusun`, `AlamatDesa`, `AlamatKecamatan`, `AlamatKabKota`, `CalonSiswaID`, `createdAt`, `updatedAt`, `Telepon`, `email`) VALUES
(1, 'Ayah', 'budi', 'Jakarta', '2005-03-20', 'SMP', 'Buruh', '03', '02', 'abc', 'Kota Tua', 'Kota tua', 'Jakarta', 1, '2025-06-01 12:17:20', '2025-06-01 12:17:20', '0818020301', 'budiman@gmail.com'),
(2, 'Ibu', 'Susi', 'Jakarta', '2025-06-01', 'Sarjana', 'Usahawan', '02', '01', 'abc', 'abc', 'abc', 'abc', 1, '2025-06-01 12:17:20', '2025-06-01 12:17:20', '0815521301', 'susi@gmail.com');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran`
--

CREATE TABLE `pembayaran` (
  `ID` int(11) NOT NULL,
  `CalonSiswaID` int(11) NOT NULL,
  `metode` varchar(255) DEFAULT NULL,
  `jumlah` decimal(10,2) DEFAULT NULL,
  `bukti_transfer` varchar(255) DEFAULT NULL,
  `status` enum('pending','verified','rejected') DEFAULT 'pending',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `Jenis` varchar(50) DEFAULT NULL,
  `TanggalJatuhTempo` datetime DEFAULT NULL,
  `TanggalPembayaran` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `pembayaran`
--

INSERT INTO `pembayaran` (`ID`, `CalonSiswaID`, `metode`, `jumlah`, `bukti_transfer`, `status`, `createdAt`, `updatedAt`, `Jenis`, `TanggalJatuhTempo`, `TanggalPembayaran`) VALUES
(1, 1, 'Mandiri', 200000.00, 'bukti_transfer-1748784476297-758342615.pdf', 'verified', '2025-06-01 12:17:20', '2025-06-01 15:54:58', 'Biaya Pendaftaran', '2025-06-08 12:17:20', '2025-06-01 13:27:56'),
(2, 1, 'Mandiri', 2900000.00, 'bukti_transfer-1748785063823-694334191.pdf', 'verified', '2025-06-01 12:17:20', '2025-06-01 16:16:57', 'Biaya Uang Gedung', '2025-06-15 12:17:20', '2025-06-01 13:37:43'),
(3, 1, 'BCA', 250000.00, 'bukti_transfer-1748791778768-259413711.pdf', 'verified', '2025-06-01 12:17:20', '2025-06-01 16:12:59', 'Biaya SPP', '2025-07-01 12:17:20', '2025-06-01 15:29:38'),
(4, 1, 'Mandiri', 250000.00, 'bukti_transfer-1748791830984-215484139.pdf', 'verified', '2025-06-01 12:17:20', '2025-06-01 15:30:35', 'Biaya KBM 1 Tahun', '2026-06-01 12:17:20', '2025-06-01 15:30:30');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pendaftaran`
--

CREATE TABLE `pendaftaran` (
  `ID` int(11) NOT NULL,
  `CalonSiswaID` int(11) NOT NULL,
  `status` enum('menunggu','diterima','ditolak') DEFAULT 'menunggu',
  `tanggal_pendaftaran` datetime DEFAULT NULL,
  `status_daftar_ulang` enum('pending','completed') DEFAULT 'pending',
  `tanggal_daftar_ulang` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengguna`
--

CREATE TABLE `pengguna` (
  `id_pengguna` int(11) NOT NULL,
  `nama_pengguna` varchar(100) NOT NULL,
  `username` varchar(40) NOT NULL,
  `password` varchar(100) NOT NULL,
  `role` enum('admin','orang tua','guru piket','kepala sekolah') NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data untuk tabel `pengguna`
--

INSERT INTO `pengguna` (`id_pengguna`, `nama_pengguna`, `username`, `password`, `role`, `createdAt`, `updatedAt`) VALUES
(1, 'admin admin', 'admin', '$2b$10$tPER5AthmcDmapzXaOMK5OyK7imwxPv3RtUwFAHXmgQ5By0b7JPXK', 'admin', '2025-05-16 17:22:11', '2025-05-16 17:22:11'),
(3, 'guru piket ppdb', 'guru', '$2b$10$88uM7O59/nHSshPikzeVZu7/UWtG72w7vCGCwxGgYXzS4H1RA1bX2', 'guru piket', '2025-05-19 12:42:02', '2025-05-19 12:42:02'),
(4, 'Budi', 'ortu', '$2b$10$DgpHRfvBAT2fJaUBBX/e4Ob5oXFXngOx91HtR1FbqPLxBgJI9sRiW', 'orang tua', '2025-05-19 14:48:44', '2025-05-19 14:48:44'),
(5, 'robi', 'robi', '$2b$10$fBC/1peHw7PJpXh9lBJXL.G6mrpz1Q4Knk03SyCkpCU2H1P.y6FDO', 'orang tua', '2025-05-30 00:17:27', '2025-05-30 00:17:27');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengumuman`
--

CREATE TABLE `pengumuman` (
  `ID` int(11) NOT NULL,
  `CalonSiswaID` int(11) NOT NULL,
  `status` enum('diterima','ditolak') DEFAULT NULL,
  `metode_pengiriman` enum('email','sms','whatsapp') DEFAULT NULL,
  `tanggal_kirim` datetime DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `persyaratan`
--

CREATE TABLE `persyaratan` (
  `ID` int(11) NOT NULL,
  `AktaKelahiran` varchar(255) DEFAULT NULL,
  `KartuKeluarga` varchar(255) DEFAULT NULL,
  `CalonSiswaID` int(11) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `calonsiswa`
--
ALTER TABLE `calonsiswa`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `nomorPendaftaran` (`nomorPendaftaran`),
  ADD UNIQUE KEY `nomorPendaftaran_2` (`nomorPendaftaran`),
  ADD UNIQUE KEY `nomorPendaftaran_3` (`nomorPendaftaran`),
  ADD UNIQUE KEY `nomorPendaftaran_4` (`nomorPendaftaran`),
  ADD UNIQUE KEY `nomorPendaftaran_5` (`nomorPendaftaran`),
  ADD UNIQUE KEY `nomorPendaftaran_6` (`nomorPendaftaran`),
  ADD UNIQUE KEY `nomorPendaftaran_7` (`nomorPendaftaran`),
  ADD UNIQUE KEY `nomorPendaftaran_8` (`nomorPendaftaran`),
  ADD KEY `PenggunaID` (`PenggunaID`);

--
-- Indeks untuk tabel `catatan`
--
ALTER TABLE `catatan`
  ADD PRIMARY KEY (`id_catatan`),
  ADD KEY `id_pengguna` (`id_pengguna`),
  ADD KEY `CalonSiswaID` (`CalonSiswaID`);

--
-- Indeks untuk tabel `content`
--
ALTER TABLE `content`
  ADD PRIMARY KEY (`id`),
  ADD KEY `content_content_type` (`content_type`);

--
-- Indeks untuk tabel `jadwalwawancara`
--
ALTER TABLE `jadwalwawancara`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CalonSiswaID` (`CalonSiswaID`);

--
-- Indeks untuk tabel `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id_notifikasi`),
  ADD KEY `id_pengguna` (`id_pengguna`);

--
-- Indeks untuk tabel `orangtua`
--
ALTER TABLE `orangtua`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CalonSiswaID` (`CalonSiswaID`);

--
-- Indeks untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CalonSiswaID` (`CalonSiswaID`);

--
-- Indeks untuk tabel `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CalonSiswaID` (`CalonSiswaID`);

--
-- Indeks untuk tabel `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id_pengguna`);

--
-- Indeks untuk tabel `pengumuman`
--
ALTER TABLE `pengumuman`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CalonSiswaID` (`CalonSiswaID`);

--
-- Indeks untuk tabel `persyaratan`
--
ALTER TABLE `persyaratan`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `CalonSiswaID` (`CalonSiswaID`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `calonsiswa`
--
ALTER TABLE `calonsiswa`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `catatan`
--
ALTER TABLE `catatan`
  MODIFY `id_catatan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `content`
--
ALTER TABLE `content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `jadwalwawancara`
--
ALTER TABLE `jadwalwawancara`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id_notifikasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT untuk tabel `orangtua`
--
ALTER TABLE `orangtua`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `pendaftaran`
--
ALTER TABLE `pendaftaran`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id_pengguna` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `pengumuman`
--
ALTER TABLE `pengumuman`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `persyaratan`
--
ALTER TABLE `persyaratan`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `calonsiswa`
--
ALTER TABLE `calonsiswa`
  ADD CONSTRAINT `calonsiswa_ibfk_1` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_10` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_11` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_12` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_2` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_3` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_4` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_5` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_6` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_7` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_8` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `calonsiswa_ibfk_9` FOREIGN KEY (`PenggunaID`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `catatan`
--
ALTER TABLE `catatan`
  ADD CONSTRAINT `catatan_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_10` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_11` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_12` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_13` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_14` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_15` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_16` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_17` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_18` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_2` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_3` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_4` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_5` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_6` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_7` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_8` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `catatan_ibfk_9` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `jadwalwawancara`
--
ALTER TABLE `jadwalwawancara`
  ADD CONSTRAINT `jadwalwawancara_ibfk_1` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwalwawancara_ibfk_2` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwalwawancara_ibfk_3` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jadwalwawancara_ibfk_4` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD CONSTRAINT `notifikasi_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notifikasi_ibfk_2` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notifikasi_ibfk_3` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notifikasi_ibfk_4` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `notifikasi_ibfk_5` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `orangtua`
--
ALTER TABLE `orangtua`
  ADD CONSTRAINT `orangtua_ibfk_1` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_10` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_11` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_12` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_2` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_3` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_4` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_5` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_6` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_7` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_8` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `orangtua_ibfk_9` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pembayaran_ibfk_2` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pembayaran_ibfk_3` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pembayaran_ibfk_4` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD CONSTRAINT `pendaftaran_ibfk_1` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pendaftaran_ibfk_2` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pendaftaran_ibfk_3` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pendaftaran_ibfk_4` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pendaftaran_ibfk_5` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pengumuman`
--
ALTER TABLE `pengumuman`
  ADD CONSTRAINT `pengumuman_ibfk_1` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pengumuman_ibfk_2` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pengumuman_ibfk_3` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pengumuman_ibfk_4` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `persyaratan`
--
ALTER TABLE `persyaratan`
  ADD CONSTRAINT `persyaratan_ibfk_1` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `persyaratan_ibfk_2` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `persyaratan_ibfk_3` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `persyaratan_ibfk_4` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `persyaratan_ibfk_5` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `persyaratan_ibfk_6` FOREIGN KEY (`CalonSiswaID`) REFERENCES `calonsiswa` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
