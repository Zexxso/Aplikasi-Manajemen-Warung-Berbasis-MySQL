-- Warungku SQL Dump (Updated)
-- Generated: 2026-12-02 13:20:28
-- Schema: Migrations 001..011 (Single-Store, Pesanan, Pemasok, Suplai, Notifikasi)

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET FOREIGN_KEY_CHECKS = 0;
SET NAMES utf8mb4;

-- --------------------------------------------------------
-- Struktur dari tabel `catatan_kas`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `catatan_kas`;
CREATE TABLE `catatan_kas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_pengguna` bigint(20) unsigned NOT NULL,
  `id_kategori_kas` bigint(20) unsigned NOT NULL,
  `id_mutasi_stok` bigint(20) unsigned DEFAULT NULL,
  `id_pesanan` bigint(20) unsigned DEFAULT NULL,
  `id_pelanggan` bigint(20) unsigned DEFAULT NULL,
  `jenis` enum('income','expense') NOT NULL,
  `nominal` decimal(14,0) NOT NULL,
  `tanggal_transaksi` datetime NOT NULL,
  `catatan` varchar(255) DEFAULT NULL,
  `dihapus_pada` timestamp NULL DEFAULT NULL,
  `dibuat_pada` timestamp NULL DEFAULT NULL,
  `diperbarui_pada` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `catatan_kas_id_kategori_kas_foreign` (`id_kategori_kas`),
  KEY `catatan_kas_id_mutasi_stok_foreign` (`id_mutasi_stok`),
  KEY `catatan_kas_id_pengguna_tanggal_transaksi_index` (`id_pengguna`,`tanggal_transaksi`),
  KEY `catatan_kas_id_pengguna_jenis_index` (`id_pengguna`,`jenis`),
  KEY `idx_ck_id_pelanggan` (`id_pelanggan`),
  KEY `idx_kas_id_pesanan` (`id_pesanan`),
  CONSTRAINT `catatan_kas_id_kategori_kas_foreign` FOREIGN KEY (`id_kategori_kas`) REFERENCES `kategori_kas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `catatan_kas_id_mutasi_stok_foreign` FOREIGN KEY (`id_mutasi_stok`) REFERENCES `mutasi_stok` (`id`) ON DELETE SET NULL,
  CONSTRAINT `catatan_kas_id_pengguna_foreign` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_kas_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_kas_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `catatan_kas` (`id`, `id_pengguna`, `id_kategori_kas`, `id_mutasi_stok`, `id_pesanan`, `id_pelanggan`, `jenis`, `nominal`, `tanggal_transaksi`, `catatan`, `dihapus_pada`, `dibuat_pada`, `diperbarui_pada`) VALUES
('1', '1', '1', '1', '1', NULL, 'income', '27000', '2026-10-17 11:20:00', 'Penjualan Telur Ayam 10 butir', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('2', '1', '4', NULL, NULL, NULL, 'expense', '50000', '2026-10-17 10:05:00', 'Token listrik', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('3', '1', '1', NULL, NULL, NULL, 'income', '25000', '2026-10-17 09:40:00', 'Jual pulsa', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('4', '1', '1', '2', '2', NULL, 'income', '12000', '2026-10-17 08:15:00', 'Penjualan Aqua 600ml 3 botol', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('5', '1', '1', '3', '3', NULL, 'income', '17500', '2026-10-17 07:30:00', 'Penjualan Indomie Goreng 5 bungkus', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('6', '1', '1', '4', '4', NULL, 'income', '28000', '2026-10-16 17:00:00', 'Penjualan Indomie Goreng 8 bungkus', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('7', '1', '1', '5', '5', NULL, 'income', '36000', '2026-10-16 15:30:00', 'Penjualan Teh Botol Sosro 6 botol', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('9', '1', '1', '7', '6', NULL, 'income', '60000', '2026-10-16 08:00:00', 'Penjualan Beras Premium 4 kg', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('10', '1', '1', '8', '7', NULL, 'income', '68000', '2026-10-15 11:14:00', 'Penjualan Gula Pasir 4 kg', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('12', '1', '1', '9', '8', NULL, 'income', '20000', '2026-10-14 12:21:00', 'Penjualan Aqua 600ml 5 botol', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('13', '1', '1', '10', '9', NULL, 'income', '12000', '2026-10-14 14:10:00', 'Penjualan Teh Botol Sosro 2 botol', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('14', '1', '1', '11', '10', NULL, 'income', '10500', '2026-10-14 16:45:00', 'Penjualan Indomie Goreng 3 bungkus', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('15', '1', '1', '12', '11', NULL, 'income', '16200', '2026-10-14 18:00:00', 'Penjualan Telur Ayam 6 butir', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('17', '1', '1', '14', '12', '4', 'income', '4000', '2026-10-26 03:01:36', 'Penjualan Kopi Kapal Api', NULL, '2026-10-26 09:01:36', '2026-10-26 09:01:36'),
('18', '1', '1', '15', '13', '6', 'income', '7000', '2026-10-27 04:02:13', 'Pelunasan Kasbon Ibu Siti (TRX-261027-0015) - Indomie Goreng', NULL, '2026-10-27 10:02:13', '2026-10-27 10:02:13'),
('19', '1', '1', '16', '14', NULL, 'income', '24000', '2026-10-27 08:02:24', 'Penjualan Chitato Snack 65 gr', NULL, '2026-10-27 14:02:24', '2026-10-27 14:02:24');

-- --------------------------------------------------------
-- Struktur dari tabel `detail_pesanan`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `detail_pesanan`;
CREATE TABLE `detail_pesanan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_pesanan` bigint(20) unsigned NOT NULL,
  `id_produk` bigint(20) unsigned NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` decimal(15,2) NOT NULL,
  `harga_modal` decimal(15,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(15,2) NOT NULL,
  `dihapus_pada` datetime DEFAULT NULL,
  `dibuat_pada` datetime DEFAULT NULL,
  `diperbarui_pada` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_dp_pesanan` (`id_pesanan`),
  KEY `idx_dp_produk` (`id_produk`),
  KEY `idx_dp_dihapus` (`dihapus_pada`),
  CONSTRAINT `fk_dp_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_dp_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `detail_pesanan` (`id`, `id_pesanan`, `id_produk`, `jumlah`, `harga_satuan`, `harga_modal`, `subtotal`, `dihapus_pada`, `dibuat_pada`, `diperbarui_pada`) VALUES
('1', '1', '7', '10', '2700.00', '2200.00', '27000.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('2', '2', '5', '3', '4000.00', '2800.00', '12000.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('3', '3', '1', '5', '3500.00', '2500.00', '17500.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('4', '4', '1', '8', '3500.00', '2500.00', '28000.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('5', '5', '9', '6', '6000.00', '4500.00', '36000.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('6', '6', '2', '4', '15000.00', '12500.00', '60000.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('7', '7', '4', '4', '17000.00', '14000.00', '68000.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('8', '8', '5', '5', '4000.00', '2800.00', '20000.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('9', '9', '9', '2', '6000.00', '4500.00', '12000.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('10', '10', '1', '3', '3500.00', '2500.00', '10500.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('11', '11', '7', '6', '2700.00', '2200.00', '16200.00', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('12', '12', '6', '2', '2000.00', '1400.00', '4000.00', NULL, '2026-10-26 09:01:36', '2026-10-26 09:01:36'),
('13', '13', '1', '2', '3500.00', '2500.00', '7000.00', NULL, '2026-10-27 09:57:39', '2026-10-27 10:02:13'),
('14', '14', '11', '2', '12000.00', '10000.00', '24000.00', NULL, '2026-10-27 14:02:24', '2026-10-27 14:02:24');

-- --------------------------------------------------------
-- Struktur dari tabel `kategori`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `kategori`;
CREATE TABLE `kategori` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(80) NOT NULL,
  `dibuat_pada` timestamp NULL DEFAULT NULL,
  `diperbarui_pada` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_kategori_nama` (`nama`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `kategori` (`id`, `nama`, `dibuat_pada`, `diperbarui_pada`) VALUES
('1', 'Sembako', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('2', 'Makanan', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('3', 'Minuman', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('4', 'Rokok', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('5', 'Kebersihan', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('6', 'Bumbu Dapur', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('7', 'Lain-lain', '2026-10-17 14:07:46', '2026-10-17 14:07:46');

-- --------------------------------------------------------
-- Struktur dari tabel `kategori_kas`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `kategori_kas`;
CREATE TABLE `kategori_kas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(80) NOT NULL,
  `jenis` enum('income','expense') NOT NULL,
  `dibuat_pada` timestamp NULL DEFAULT NULL,
  `diperbarui_pada` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_kategori_kas_jenis` (`jenis`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `kategori_kas` (`id`, `nama`, `jenis`, `dibuat_pada`, `diperbarui_pada`) VALUES
('1', 'Penjualan', 'income', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('2', 'Pendapatan Lain-lain', 'income', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('3', 'Kulakan', 'expense', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('4', 'Listrik', 'expense', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('5', 'Gas', 'expense', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('6', 'Gaji', 'expense', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('7', 'Operasional', 'expense', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('8', 'Keperluan Pribadi', 'expense', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('9', 'Pengeluaran Lain-lain', 'expense', '2026-10-17 14:07:46', '2026-10-17 14:07:46');

-- --------------------------------------------------------
-- Struktur dari tabel `mutasi_stok`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `mutasi_stok`;
CREATE TABLE `mutasi_stok` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_pengguna` bigint(20) unsigned NOT NULL,
  `no_faktur` varchar(50) DEFAULT NULL,
  `id_produk` bigint(20) unsigned NOT NULL,
  `id_pelanggan` bigint(20) unsigned DEFAULT NULL,
  `id_pesanan` bigint(20) unsigned DEFAULT NULL,
  `jenis` enum('in','out','adjust') NOT NULL,
  `alasan` enum('purchase','sale','personal','damaged','adjustment') NOT NULL,
  `status_pembayaran` varchar(20) NOT NULL DEFAULT 'paid',
  `jumlah` int(11) NOT NULL,
  `harga_satuan` decimal(12,0) NOT NULL DEFAULT 0,
  `harga_modal` decimal(12,0) NOT NULL DEFAULT 0,
  `tanggal_mutasi` datetime NOT NULL,
  `dibayar_pada` datetime DEFAULT NULL,
  `catatan` varchar(255) DEFAULT NULL,
  `dihapus_pada` timestamp NULL DEFAULT NULL,
  `dibuat_pada` timestamp NULL DEFAULT NULL,
  `diperbarui_pada` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mutasi_stok_id_pengguna_tanggal_mutasi_index` (`id_pengguna`,`tanggal_mutasi`),
  KEY `mutasi_stok_id_produk_tanggal_mutasi_index` (`id_produk`,`tanggal_mutasi`),
  KEY `idx_ms_id_pelanggan` (`id_pelanggan`),
  KEY `idx_ms_status_pembayaran` (`status_pembayaran`),
  KEY `idx_ms_no_faktur` (`no_faktur`),
  KEY `idx_mutasi_id_pesanan` (`id_pesanan`),
  CONSTRAINT `fk_mutasi_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_mutasi_pesanan` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `mutasi_stok_id_pengguna_foreign` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id`) ON DELETE CASCADE,
  CONSTRAINT `mutasi_stok_id_produk_foreign` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `mutasi_stok` (`id`, `id_pengguna`, `no_faktur`, `id_produk`, `id_pelanggan`, `id_pesanan`, `jenis`, `alasan`, `status_pembayaran`, `jumlah`, `harga_satuan`, `harga_modal`, `tanggal_mutasi`, `dibayar_pada`, `catatan`, `dihapus_pada`, `dibuat_pada`, `diperbarui_pada`) VALUES
('1', '1', 'TRX-261017-0001', '7', NULL, '1', 'out', 'sale', 'paid', '10', '2700', '2200', '2026-10-17 11:20:00', NULL, 'Penjualan toko', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('2', '1', 'TRX-261017-0002', '5', NULL, '2', 'out', 'sale', 'paid', '3', '4000', '2800', '2026-10-17 08:15:00', NULL, 'Penjualan toko', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('3', '1', 'TRX-261017-0003', '1', NULL, '3', 'out', 'sale', 'paid', '5', '3500', '2500', '2026-10-17 07:30:00', NULL, 'Penjualan toko', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('4', '1', 'TRX-261016-0004', '1', NULL, '4', 'out', 'sale', 'paid', '8', '3500', '2500', '2026-10-16 17:00:00', NULL, 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('5', '1', 'TRX-261016-0005', '9', NULL, '5', 'out', 'sale', 'paid', '6', '6000', '4500', '2026-10-16 15:30:00', NULL, 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('7', '1', 'TRX-261016-0007', '2', NULL, '6', 'out', 'sale', 'paid', '4', '15000', '12500', '2026-10-16 08:00:00', NULL, 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('8', '1', 'TRX-261015-0008', '4', NULL, '7', 'out', 'sale', 'paid', '4', '17000', '14000', '2026-10-15 11:14:00', NULL, 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('9', '1', 'TRX-261014-0009', '5', NULL, '8', 'out', 'sale', 'paid', '5', '4000', '2800', '2026-10-14 12:21:00', NULL, 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('10', '1', 'TRX-261014-0010', '9', NULL, '9', 'out', 'sale', 'paid', '2', '6000', '4500', '2026-10-14 14:10:00', NULL, 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('11', '1', 'TRX-261014-0011', '1', NULL, '10', 'out', 'sale', 'paid', '3', '3500', '2500', '2026-10-14 16:45:00', NULL, 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('12', '1', 'TRX-261014-0012', '7', NULL, '11', 'out', 'sale', 'paid', '6', '2700', '2200', '2026-10-14 18:00:00', NULL, 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('14', '1', 'TRX-261026-0014', '6', '4', '12', 'out', 'sale', 'paid', '2', '2000', '1400', '2026-10-26 03:01:36', NULL, 'Pembelian beras untuk syukuran', NULL, '2026-10-26 09:01:36', '2026-10-26 09:01:36'),
('15', '1', 'TRX-261027-0015', '1', '6', '13', 'out', 'sale', 'paid', '2', '3500', '2500', '2026-10-27 03:57:39', '2026-10-27 04:02:13', 'Penjualan Kasbon Indomie Goreng', NULL, '2026-10-27 09:57:39', '2026-10-27 10:02:13'),
('16', '1', 'TRX-261027-0016', '11', NULL, '14', 'out', 'sale', 'paid', '2', '12000', '10000', '2026-10-27 08:02:24', NULL, 'Penjualan Chitato Snack 65 gr', NULL, '2026-10-27 14:02:24', '2026-10-27 14:02:24');

-- --------------------------------------------------------
-- Struktur dari tabel `notifikasi`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `notifikasi`;
CREATE TABLE `notifikasi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_pengguna` bigint(20) unsigned DEFAULT NULL,
  `kategori` enum('stok','kasbon','keuangan','aktivitas') NOT NULL,
  `judul` varchar(100) NOT NULL,
  `pesan` text NOT NULL,
  `target_url` varchar(255) DEFAULT NULL,
  `tipe_referensi` varchar(50) DEFAULT NULL,
  `id_referensi` bigint(20) unsigned DEFAULT NULL,
  `sudah_dibaca` tinyint(1) NOT NULL DEFAULT 0,
  `dibuat_pada` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_notif_pengguna_dibaca` (`id_pengguna`,`sudah_dibaca`),
  KEY `idx_notif_ref` (`tipe_referensi`,`id_referensi`),
  KEY `idx_notif_dibuat` (`dibuat_pada`),
  CONSTRAINT `fk_notif_pengguna` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Struktur dari tabel `pelanggan`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `pelanggan`;
CREATE TABLE `pelanggan` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `kode` varchar(50) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `telepon` varchar(30) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `dibuat_pada` timestamp NULL DEFAULT current_timestamp(),
  `diperbarui_pada` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `dihapus_pada` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_pelanggan_kode` (`kode`),
  KEY `idx_pelanggan_nama` (`nama`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `pelanggan` (`id`, `kode`, `nama`, `telepon`, `alamat`, `catatan`, `dibuat_pada`, `diperbarui_pada`, `dihapus_pada`) VALUES
('4', 'CUST-004', 'Pak RT Bambang', '081234567899', NULL, NULL, '2026-10-26 09:01:19', '2026-10-26 09:01:19', NULL),
('6', 'CUST-005', 'Ibu Siti', NULL, NULL, NULL, '2026-10-27 09:57:39', '2026-10-27 09:57:39', NULL);

-- --------------------------------------------------------
-- Struktur dari tabel `pemasok`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `pemasok`;
CREATE TABLE `pemasok` (
  `id_pemasok` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama_pemasok` varchar(255) NOT NULL,
  `alamat_pemasok` text DEFAULT NULL,
  `no_hp_pemasok` varchar(20) DEFAULT NULL,
  `email_pemasok` varchar(255) DEFAULT NULL,
  `dihapus_pada` datetime DEFAULT NULL,
  `dibuat_pada` datetime DEFAULT NULL,
  `diperbarui_pada` datetime DEFAULT NULL,
  PRIMARY KEY (`id_pemasok`),
  KEY `idx_pemasok_nama` (`nama_pemasok`),
  KEY `idx_pemasok_dihapus` (`dihapus_pada`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Struktur dari tabel `pengguna`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `pengguna`;
CREATE TABLE `pengguna` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `kata_sandi` varchar(255) NOT NULL,
  `peran` varchar(20) NOT NULL DEFAULT 'owner',
  `status_aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dibuat_pada` timestamp NULL DEFAULT NULL,
  `diperbarui_pada` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pengguna_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `pengguna` (`id`, `nama`, `email`, `telepon`, `alamat`, `kata_sandi`, `peran`, `status_aktif`, `dibuat_pada`, `diperbarui_pada`) VALUES
('1', 'Bu Sari', 'busari@warungku.id', '081234567890', NULL, '$2y$12$JWxbeyOO8en8OSCMNb8Sn.rg7UwxuriferOO83ZXHQTsDVKRnE14S', 'owner', '1', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('2', 'Budi Penjaga', NULL, '081298765432', NULL, '$2y$12$GdqY3XoUQtS5/JRrJVepx.DW0oWuAE/i3PmjOuiaE4GCmnhGixvKO', 'staff', '1', '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('3', 'Dzaky Naufal', NULL, '085703027774', NULL, '$2y$12$LLxrCxLmi40j9/cIgHz16OwU20UkOOMq/5AceO.3t8fK9P1.7vvb.', 'staff', '1', '2026-10-17 14:12:15', '2026-10-17 14:12:15');

-- --------------------------------------------------------
-- Struktur dari tabel `pesanan`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `pesanan`;
CREATE TABLE `pesanan` (
  `id_pesanan` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `no_faktur` varchar(50) NOT NULL,
  `id_pelanggan` bigint(20) unsigned DEFAULT NULL,
  `id_pengguna` bigint(20) unsigned NOT NULL,
  `tanggal_pesanan` datetime NOT NULL,
  `total_harga` decimal(15,2) NOT NULL DEFAULT 0.00,
  `jumlah_bayar` decimal(15,2) NOT NULL DEFAULT 0.00,
  `kembalian` decimal(15,2) NOT NULL DEFAULT 0.00,
  `metode_pembayaran` varchar(20) NOT NULL DEFAULT 'cash',
  `status_pembayaran` varchar(20) NOT NULL DEFAULT 'paid',
  `catatan` text DEFAULT NULL,
  `dihapus_pada` datetime DEFAULT NULL,
  `dibuat_pada` datetime DEFAULT NULL,
  `diperbarui_pada` datetime DEFAULT NULL,
  PRIMARY KEY (`id_pesanan`),
  UNIQUE KEY `no_faktur` (`no_faktur`),
  KEY `idx_pesanan_faktur` (`no_faktur`),
  KEY `idx_pesanan_pelanggan` (`id_pelanggan`),
  KEY `idx_pesanan_pengguna` (`id_pengguna`),
  KEY `idx_pesanan_tanggal` (`tanggal_pesanan`),
  KEY `idx_pesanan_status` (`status_pembayaran`),
  KEY `idx_pesanan_dihapus` (`dihapus_pada`),
  CONSTRAINT `fk_pesanan_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_pesanan_pengguna` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `pesanan` (`id_pesanan`, `no_faktur`, `id_pelanggan`, `id_pengguna`, `tanggal_pesanan`, `total_harga`, `jumlah_bayar`, `kembalian`, `metode_pembayaran`, `status_pembayaran`, `catatan`, `dihapus_pada`, `dibuat_pada`, `diperbarui_pada`) VALUES
('1', 'TRX-261017-0001', NULL, '1', '2026-10-17 11:20:00', '27000.00', '27000.00', '0.00', 'cash', 'paid', 'Penjualan toko', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('2', 'TRX-261017-0002', NULL, '1', '2026-10-17 08:15:00', '12000.00', '12000.00', '0.00', 'cash', 'paid', 'Penjualan toko', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('3', 'TRX-261017-0003', NULL, '1', '2026-10-17 07:30:00', '17500.00', '17500.00', '0.00', 'cash', 'paid', 'Penjualan toko', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('4', 'TRX-261016-0004', NULL, '1', '2026-10-16 17:00:00', '28000.00', '28000.00', '0.00', 'cash', 'paid', 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('5', 'TRX-261016-0005', NULL, '1', '2026-10-16 15:30:00', '36000.00', '36000.00', '0.00', 'cash', 'paid', 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('6', 'TRX-261016-0007', NULL, '1', '2026-10-16 08:00:00', '60000.00', '60000.00', '0.00', 'cash', 'paid', 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('7', 'TRX-261015-0008', NULL, '1', '2026-10-15 11:14:00', '68000.00', '68000.00', '0.00', 'cash', 'paid', 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('8', 'TRX-261014-0009', NULL, '1', '2026-10-14 12:21:00', '20000.00', '20000.00', '0.00', 'cash', 'paid', 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('9', 'TRX-261014-0010', NULL, '1', '2026-10-14 14:10:00', '12000.00', '12000.00', '0.00', 'cash', 'paid', 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('10', 'TRX-261014-0011', NULL, '1', '2026-10-14 16:45:00', '10500.00', '10500.00', '0.00', 'cash', 'paid', 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('11', 'TRX-261014-0012', NULL, '1', '2026-10-14 18:00:00', '16200.00', '16200.00', '0.00', 'cash', 'paid', 'Penjualan warung', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('12', 'TRX-261026-0014', '4', '1', '2026-10-26 03:01:36', '4000.00', '4000.00', '0.00', 'cash', 'paid', 'Pembelian beras untuk syukuran', NULL, '2026-10-26 09:01:36', '2026-10-26 09:01:36'),
('13', 'TRX-261027-0015', '6', '1', '2026-10-27 03:57:39', '7000.00', '7000.00', '0.00', 'cash', 'paid', 'Penjualan Kasbon Indomie Goreng', NULL, '2026-10-27 09:57:39', '2026-10-27 10:02:13'),
('14', 'TRX-261027-0016', NULL, '1', '2026-10-27 08:02:24', '24000.00', '24000.00', '0.00', 'cash', 'paid', 'Penjualan Chitato Snack 65 gr', NULL, '2026-10-27 14:02:24', '2026-10-27 14:02:24');

-- --------------------------------------------------------
-- Struktur dari tabel `produk`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `produk`;
CREATE TABLE `produk` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_kategori` bigint(20) unsigned DEFAULT NULL,
  `nama` varchar(150) NOT NULL,
  `satuan` varchar(20) NOT NULL DEFAULT 'pcs',
  `gambar` varchar(255) DEFAULT NULL,
  `harga_beli` decimal(12,0) NOT NULL DEFAULT 0,
  `harga_jual` decimal(12,0) NOT NULL DEFAULT 0,
  `stok` int(11) NOT NULL DEFAULT 0,
  `stok_minimum` int(11) NOT NULL DEFAULT 5,
  `status_aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dihapus_pada` timestamp NULL DEFAULT NULL,
  `dibuat_pada` timestamp NULL DEFAULT NULL,
  `diperbarui_pada` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `produk_id_kategori_foreign` (`id_kategori`),
  KEY `idx_produk_nama` (`nama`),
  KEY `idx_produk_stok` (`stok`),
  CONSTRAINT `produk_id_kategori_foreign` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `produk` (`id`, `id_kategori`, `nama`, `satuan`, `gambar`, `harga_beli`, `harga_jual`, `stok`, `stok_minimum`, `status_aktif`, `dihapus_pada`, `dibuat_pada`, `diperbarui_pada`) VALUES
('1', '2', 'Indomie Goreng', 'bungkus', NULL, '2500', '3500', '38', '10', '1', NULL, '2026-10-17 14:07:46', '2026-10-27 09:57:39'),
('2', '1', 'Beras Premium', 'kg', NULL, '12500', '15000', '25', '5', '1', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('3', '1', 'Minyak Goreng 1L', 'botol', NULL, '15000', '18500', '4', '5', '1', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('4', '1', 'Gula Pasir', 'kg', NULL, '14000', '17000', '3', '5', '1', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('5', '3', 'Aqua 600ml', 'botol', NULL, '2800', '4000', '30', '10', '1', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('6', '3', 'Kopi Kapal Api', 'sachet', NULL, '1400', '2000', '6', '10', '1', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('7', '1', 'Telur Ayam', 'butir', NULL, '2200', '2700', '60', '20', '1', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('8', '5', 'Sabun Lifebuoy', 'buah', NULL, '3500', '4500', '2', '5', '1', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('9', '3', 'Teh Botol Sosro', 'botol', NULL, '4500', '6000', '18', '10', '1', NULL, '2026-10-17 14:07:46', '2026-10-17 14:07:46'),
('11', '2', 'Chitato Snack 65 gr', 'pcs', 'prod_20261027_080132_50666e5c.jpg', '10000', '12000', '18', '5', '1', NULL, '2026-10-27 14:01:32', '2026-10-27 14:02:24');

-- --------------------------------------------------------
-- Struktur dari tabel `riwayat_migrasi`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `riwayat_migrasi`;
CREATE TABLE `riwayat_migrasi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama_migrasi` varchar(255) NOT NULL,
  `dieksekusi_pada` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nama_migrasi` (`nama_migrasi`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `riwayat_migrasi` (`id`, `nama_migrasi`, `dieksekusi_pada`) VALUES
('1', '001_create_pemasok_table', '2026-12-02 19:18:10'),
('2', '002_create_pesanan_table', '2026-12-02 19:18:10'),
('3', '003_create_detail_pesanan_table', '2026-12-02 19:18:10'),
('4', '004_create_suplai_table', '2026-12-02 19:18:10'),
('5', '005_add_alamat_to_pengguna', '2026-12-02 19:18:10'),
('6', '006_add_id_pesanan_to_mutasi_and_catatan_kas', '2026-12-02 19:18:10'),
('7', '007_backfill_sales_to_pesanan', '2026-12-02 19:18:10'),
('8', '008_add_foreign_keys', '2026-12-02 19:18:10'),
('9', '009_drop_unused_laravel_tables_and_columns', '2026-12-02 19:18:10'),
('10', '010_add_fk_pelanggan_to_mutasi_and_catatan_kas', '2026-12-02 19:18:10'),
('11', '011_create_notifikasi_table', '2026-12-02 19:18:10');

-- --------------------------------------------------------
-- Struktur dari tabel `suplai`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `suplai`;
CREATE TABLE `suplai` (
  `id_suplai` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `id_pemasok` bigint(20) unsigned NOT NULL,
  `id_produk` bigint(20) unsigned NOT NULL,
  `id_pengguna` bigint(20) unsigned NOT NULL,
  `id_mutasi_stok` bigint(20) unsigned DEFAULT NULL,
  `tanggal_suplai` datetime NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_beli` decimal(15,2) NOT NULL,
  `total_harga` decimal(15,2) NOT NULL,
  `catatan` text DEFAULT NULL,
  `dihapus_pada` datetime DEFAULT NULL,
  `dibuat_pada` datetime DEFAULT NULL,
  `diperbarui_pada` datetime DEFAULT NULL,
  PRIMARY KEY (`id_suplai`),
  KEY `idx_suplai_pemasok` (`id_pemasok`),
  KEY `idx_suplai_produk` (`id_produk`),
  KEY `idx_suplai_pengguna` (`id_pengguna`),
  KEY `idx_suplai_tanggal` (`tanggal_suplai`),
  KEY `idx_suplai_dihapus` (`dihapus_pada`),
  CONSTRAINT `fk_suplai_pemasok` FOREIGN KEY (`id_pemasok`) REFERENCES `pemasok` (`id_pemasok`) ON UPDATE CASCADE,
  CONSTRAINT `fk_suplai_pengguna` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_suplai_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Struktur untuk view `muat`
-- --------------------------------------------------------

DROP TABLE IF EXISTS `muat`;
DROP VIEW IF EXISTS `muat`;
CREATE OR REPLACE VIEW `muat` AS SELECT * FROM `detail_pesanan`;

SET FOREIGN_KEY_CHECKS = 1;
