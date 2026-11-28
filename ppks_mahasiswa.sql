-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 28 Nov 2026 pada 11.26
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
-- Database: `ppks_mahasiswa`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `aksi` varchar(100) NOT NULL,
  `detail` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `audit_log`
--

INSERT INTO `audit_log` (`id`, `user_id`, `aksi`, `detail`, `ip_address`, `created_at`) VALUES
(1, 3, 'login', 'admin@gmail.com (admin)', '::1', '2026-11-13 12:53:19'),
(2, 3, 'logout', 'Admin Utama', '::1', '2026-11-13 12:53:25'),
(3, NULL, 'register_mahasiswa', 'angie@gmail.com', '::1', '2026-11-13 12:56:39'),
(4, 4, 'login', 'angie@gmail.com ()', '::1', '2026-11-13 12:57:10'),
(5, 4, 'buat_laporan', 'Kode: PPKS-D068608E', '::1', '2026-11-13 12:57:45'),
(6, 4, 'logout', 'angie', '::1', '2026-11-13 12:58:04'),
(7, 3, 'login', 'admin@gmail.com (admin)', '::1', '2026-11-13 12:58:13'),
(8, 3, 'logout', 'Admin Utama', '::1', '2026-11-13 13:00:15'),
(9, 4, 'login', 'angie@gmail.com ()', '::1', '2026-11-26 19:10:00'),
(10, 4, 'logout', 'angie', '::1', '2026-11-26 19:10:04'),
(11, 3, 'login', 'admin@gmail.com (admin)', '::1', '2026-11-26 19:10:20'),
(12, 3, 'logout', 'Admin Utama', '::1', '2026-11-26 19:10:40'),
(13, NULL, 'register_mahasiswa', 'haga@gmail.com', '::1', '2026-11-26 19:11:16'),
(14, 5, 'login', 'haga@gmail.com ()', '::1', '2026-11-26 19:11:26'),
(15, 5, 'logout', 'haga', '::1', '2026-11-26 19:20:15'),
(16, 5, 'login', 'haga@gmail.com ()', '::1', '2026-11-26 19:21:16'),
(17, 5, 'buat_laporan', 'Kode: PPKS-D5505CCA', '::1', '2026-11-26 19:21:42'),
(18, 5, 'logout', 'haga', '::1', '2026-11-26 19:22:22'),
(19, 3, 'login', 'admin@gmail.com (admin)', '::1', '2026-11-26 19:22:31'),
(20, 3, 'logout', 'Admin Utama', '::1', '2026-11-26 19:31:11'),
(21, 5, 'login', 'haga@gmail.com ()', '::1', '2026-11-26 19:37:34'),
(22, 5, 'buat_laporan', 'Kode: PPKS-F53D52B7', '::1', '2026-11-26 19:38:51'),
(23, 5, 'logout', 'haga', '::1', '2026-11-26 19:39:07'),
(24, 3, 'login', 'admin@gmail.com (admin)', '::1', '2026-11-26 19:39:26'),
(25, 3, 'update_status', 'Laporan #3 -> diverifikasi', '::1', '2026-11-26 19:40:03'),
(26, 3, 'logout', 'Admin Utama', '::1', '2026-11-26 19:41:46'),
(27, 3, 'login', 'admin@gmail.com (admin)', '::1', '2026-11-26 19:46:01'),
(28, 3, 'logout', 'Admin Utama', '::1', '2026-11-26 19:47:02'),
(29, 5, 'login', 'haga@gmail.com ()', '::1', '2026-11-26 19:47:12'),
(30, 5, 'logout', 'haga', '::1', '2026-11-26 19:47:43'),
(31, 5, 'login', 'haga@gmail.com ()', '::1', '2026-11-26 19:47:55'),
(32, 5, 'logout', 'haga', '::1', '2026-11-26 19:48:29'),
(33, 3, 'login', 'admin@gmail.com (admin)', '::1', '2026-11-26 19:48:39'),
(34, 3, 'logout', 'Admin Utama', '::1', '2026-11-26 19:50:09'),
(35, 5, 'login', 'haga@gmail.com ()', '::1', '2026-11-26 19:50:23'),
(36, 5, 'logout', 'haga', '::1', '2026-11-26 19:52:55'),
(37, 3, 'login', 'admin@gmail.com (admin)', '::1', '2026-11-26 20:03:39'),
(38, 5, 'login', 'haga@gmail.com ()', '::1', '2026-11-28 17:02:57'),
(39, 5, 'logout', 'haga', '::1', '2026-11-28 17:03:37'),
(40, 3, 'login', 'admin@gmail.com (admin)', '::1', '2026-11-28 17:04:11'),
(41, 3, 'update_status', 'Laporan #3 -> proses', '::1', '2026-11-28 17:10:58'),
(42, 3, 'logout', 'Admin Utama', '::1', '2026-11-28 17:17:21');

-- --------------------------------------------------------

--
-- Struktur dari tabel `bukti`
--

CREATE TABLE `bukti` (
  `id` int(11) NOT NULL,
  `laporan_id` int(11) NOT NULL,
  `nama_file_asli` varchar(255) NOT NULL,
  `nama_file_simpan` varchar(255) NOT NULL,
  `tipe_file` varchar(100) NOT NULL,
  `ukuran` int(11) NOT NULL,
  `uploaded_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `bukti`
--

INSERT INTO `bukti` (`id`, `laporan_id`, `nama_file_asli`, `nama_file_simpan`, `tipe_file`, `ukuran`, `uploaded_at`) VALUES
(1, 1, 'Screenshot 2026-09-05 140015.png', 'ev_6af6a6d9c8a291.97276133.png', 'image/png', 287516, '2026-11-13 12:57:45');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `aktif` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id`, `nama`, `deskripsi`, `aktif`) VALUES
(1, 'Kekerasan Seksual', 'Pelecehan, pemaksaan, atau tindakan seksual tanpa consent', 1),
(2, 'Perundungan', 'Bullying verbal, fisik, sosial, atau cyber', 1),
(3, 'Kekerasan Fisik', 'Pemukulan, penganiayaan, atau kekerasan fisik lainnya', 1),
(4, 'Kekerasan Psikis', 'Ancaman, intimidasi, tekanan mental', 1),
(5, 'Diskriminasi & Intoleransi', 'Perlakuan tidak adil berbasis SARA/gender', 1),
(6, 'Kekerasan Berbasis Relasi Kuasa', 'Penyalahgunaan wewenang/jabatan', 1),
(7, 'Lainnya', 'Kasus di luar kategori di atas', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `laporan`
--

CREATE TABLE `laporan` (
  `id` int(11) NOT NULL,
  `kode_tracking` varchar(20) NOT NULL,
  `anonim` tinyint(1) DEFAULT 1,
  `nama_pelapor` varchar(150) DEFAULT NULL,
  `nim` varchar(30) DEFAULT NULL,
  `email_pelapor` varchar(150) DEFAULT NULL,
  `telp_pelapor` varchar(30) DEFAULT NULL,
  `kategori_id` int(11) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `kronologi` text NOT NULL,
  `lokasi_kejadian` varchar(200) DEFAULT NULL,
  `waktu_kejadian` date DEFAULT NULL,
  `terlapor` varchar(200) DEFAULT NULL,
  `status` enum('diterima','diverifikasi','proses','selesai','ditolak','dialihkan') DEFAULT 'diterima',
  `prioritas` enum('rendah','sedang','tinggi') DEFAULT 'sedang',
  `catatan_admin` text DEFAULT NULL,
  `ditangani_oleh` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `laporan`
--

INSERT INTO `laporan` (`id`, `kode_tracking`, `anonim`, `nama_pelapor`, `nim`, `email_pelapor`, `telp_pelapor`, `kategori_id`, `judul`, `kronologi`, `lokasi_kejadian`, `waktu_kejadian`, `terlapor`, `status`, `prioritas`, `catatan_admin`, `ditangani_oleh`, `created_at`, `updated_at`) VALUES
(1, 'PPKS-D068608E', 1, NULL, NULL, NULL, NULL, 1, 'dipukul', 'aaekfanefoaefioegogsornsorsobgsbrgs', 'Gedung Polux', '2026-11-10', 'M', 'diterima', 'sedang', NULL, NULL, '2026-11-13 12:57:45', '2026-11-13 12:57:45'),
(2, 'PPKS-D5505CCA', 1, NULL, NULL, NULL, NULL, 2, 'jajjaj', 'asdfghjkl', 'ruang 1', '2026-11-12', 'H', 'diterima', 'sedang', NULL, NULL, '2026-11-26 19:21:42', '2026-11-26 19:21:42'),
(3, 'PPKS-F53D52B7', 1, NULL, NULL, NULL, NULL, 7, 'kekerasan', 'asdfghjklghjj', 'ruang 2', '2026-11-11', 'budi', 'proses', 'rendah', 'wertyuiowbfwkg', 3, '2026-11-26 19:38:51', '2026-11-28 17:10:58');

-- --------------------------------------------------------

--
-- Struktur dari tabel `riwayat_status`
--

CREATE TABLE `riwayat_status` (
  `id` int(11) NOT NULL,
  `laporan_id` int(11) NOT NULL,
  `status_lama` varchar(30) DEFAULT NULL,
  `status_baru` varchar(30) NOT NULL,
  `catatan` text DEFAULT NULL,
  `diubah_oleh` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `riwayat_status`
--

INSERT INTO `riwayat_status` (`id`, `laporan_id`, `status_lama`, `status_baru`, `catatan`, `diubah_oleh`, `created_at`) VALUES
(1, 1, NULL, 'diterima', 'Laporan diterima sistem', NULL, '2026-11-13 12:57:45'),
(2, 2, NULL, 'diterima', 'Laporan diterima sistem', NULL, '2026-11-26 19:21:42'),
(3, 3, NULL, 'diterima', 'Laporan diterima sistem', NULL, '2026-11-26 19:38:51'),
(4, 3, 'diterima', 'diverifikasi', 'ffghhhhhgggg', 3, '2026-11-26 19:40:03'),
(5, 3, 'diverifikasi', 'proses', 'wertyuiowbfwkg', 3, '2026-11-28 17:10:58');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `nim` varchar(20) DEFAULT NULL,
  `prodi` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `last_login` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `nim`, `prodi`, `password_hash`, `role`, `aktif`, `last_login`, `created_at`) VALUES
(2, 'Budi Santoso', 'budi@gmail.com', '2024001', 'Teknik Informatika', '$2y$10$WusSJTU2eJWJJBoww9kguJB.4Gh9ydku30dQjHkj/6uOAVE5orPK', '', 1, NULL, '2026-11-13 05:43:06'),
(3, 'Admin Utama', 'admin@gmail.com', '12345678', 'Administrator', '$2y$10$xkww/xRXRCrl0B8WJoohW.hwGqSB.OXbjrwffF4WeVnFezhhjTk02', 'admin', 1, '2026-11-28 17:04:11', '2026-11-13 05:45:42'),
(4, 'angie', 'angie@gmail.com', '3647288074', 'Teknik Mesin', '$2y$10$dA.UqU3iadr6Hj1tdj3cbuv7SbsJjxIrsDnDKzjVe4x4MVp.5r0JO', '', 1, '2026-11-26 19:10:00', '2026-11-13 05:56:39'),
(5, 'haga', 'haga@gmail.com', '5363617829', 'Teknik Elektro', '$2y$10$zB0aw3VZfzcPVEYPlWCOre3bMopqbzvj.g1qjbtCk3h7jIs/STS0K', '', 1, '2026-11-28 17:02:57', '2026-11-26 12:11:16');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `bukti`
--
ALTER TABLE `bukti`
  ADD PRIMARY KEY (`id`),
  ADD KEY `laporan_id` (`laporan_id`);

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `laporan`
--
ALTER TABLE `laporan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_tracking` (`kode_tracking`),
  ADD KEY `kategori_id` (`kategori_id`),
  ADD KEY `ditangani_oleh` (`ditangani_oleh`);

--
-- Indeks untuk tabel `riwayat_status`
--
ALTER TABLE `riwayat_status`
  ADD PRIMARY KEY (`id`),
  ADD KEY `laporan_id` (`laporan_id`),
  ADD KEY `diubah_oleh` (`diubah_oleh`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT untuk tabel `bukti`
--
ALTER TABLE `bukti`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `laporan`
--
ALTER TABLE `laporan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `riwayat_status`
--
ALTER TABLE `riwayat_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `audit_log`
--
ALTER TABLE `audit_log`
  ADD CONSTRAINT `audit_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `bukti`
--
ALTER TABLE `bukti`
  ADD CONSTRAINT `bukti_ibfk_1` FOREIGN KEY (`laporan_id`) REFERENCES `laporan` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `laporan`
--
ALTER TABLE `laporan`
  ADD CONSTRAINT `laporan_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`),
  ADD CONSTRAINT `laporan_ibfk_2` FOREIGN KEY (`ditangani_oleh`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `riwayat_status`
--
ALTER TABLE `riwayat_status`
  ADD CONSTRAINT `riwayat_status_ibfk_1` FOREIGN KEY (`laporan_id`) REFERENCES `laporan` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `riwayat_status_ibfk_2` FOREIGN KEY (`diubah_oleh`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
