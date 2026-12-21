-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 21, 2026 at 03:17 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_toko_kelontong`
--

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id_barang` int NOT NULL,
  `id_kategori` int NOT NULL,
  `kode_barang` varchar(30) NOT NULL,
  `nama_barang` varchar(150) NOT NULL,
  `satuan` varchar(30) NOT NULL,
  `harga_jual` decimal(12,2) NOT NULL,
  `stok` int NOT NULL DEFAULT '0',
  `status_barang` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id_barang`, `id_kategori`, `kode_barang`, `nama_barang`, `satuan`, `harga_jual`, `stok`, `status_barang`) VALUES
(1, 1, '8109004', 'Bear Brand RTD Milk Tea 169ml', 'Pcs', 11000.00, 20, 'aktif'),
(2, 1, '12578312', 'Nescafe Gula Aren 220ml', 'Pcs', 9000.00, 20, 'aktif'),
(3, 3, '12578437', 'Milo Milk Biscuit 104g', 'Pcs', 9000.00, 15, 'aktif'),
(4, 3, '12578453', 'Milo Original Biscuit 104g', 'Pcs', 9000.00, 15, 'aktif'),
(5, 1, '12580991', 'Milo RTD BoostUp Extra Choco 220ml', 'Pcs', 13000.00, 20, 'aktif'),
(6, 1, '12000876', 'NCF Premium Original Can 220ml', 'Pcs', 8000.00, 20, 'aktif'),
(7, 1, '12510293', 'NCF Ice Black 220ml', 'Pcs', 7000.00, 20, 'aktif'),
(8, 1, '12542023', 'Milo ACTIV-GO UHT 180ml', 'Pcs', 6000.00, 20, 'aktif'),
(9, 3, '12573226', 'Honey Stars Combo Pack', 'Pcs', 4000.00, 15, 'aktif'),
(10, 3, '12573244', 'Milo Cereal Combo Pack', 'Pcs', 4000.00, 15, 'aktif'),
(11, 3, '12573245', 'Koko Krunch Combo Pack', 'Pcs', 4000.00, 15, 'aktif'),
(12, 4, '850071', 'New Pristine 600ml', 'Botol', 7000.00, 30, 'aktif'),
(13, 4, '850072', 'New Pristine 1500ml', 'Botol', 12000.00, 30, 'aktif'),
(14, 5, 'LLPLM', 'Larutan BTL 500ml Dasa Windu', 'Botol', 9000.00, 20, 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `detail_pembelian`
--

CREATE TABLE `detail_pembelian` (
  `id_detail_pembelian` int NOT NULL,
  `id_pembelian` int NOT NULL,
  `id_barang` int NOT NULL,
  `jumlah` int NOT NULL,
  `harga_beli` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `detail_pembelian`
--

INSERT INTO `detail_pembelian` (`id_detail_pembelian`, `id_pembelian`, `id_barang`, `jumlah`, `harga_beli`, `subtotal`) VALUES
(1, 1, 1, 30, 9507.62, 285228.60),
(2, 1, 2, 12, 5557.30, 66687.57),
(3, 1, 3, 3, 8550.01, 25650.02),
(4, 1, 4, 3, 8550.01, 25650.02),
(5, 1, 5, 24, 8544.69, 205072.50),
(6, 1, 6, 24, 8256.04, 198144.99),
(7, 1, 7, 12, 5557.30, 66687.57),
(8, 1, 8, 36, 4757.55, 171271.75),
(9, 1, 9, 3, 7804.60, 23413.79),
(10, 1, 10, 3, 7804.60, 23413.79),
(11, 1, 11, 3, 7804.60, 23413.79),
(12, 2, 12, 48, 3427.19, 164505.00),
(13, 2, 13, 36, 7057.06, 254054.00),
(14, 3, 14, 8, 6486.50, 51892.00);

-- --------------------------------------------------------

--
-- Table structure for table `detail_penjualan`
--

CREATE TABLE `detail_penjualan` (
  `id_detail_penjualan` int NOT NULL,
  `id_penjualan` int NOT NULL,
  `id_barang` int NOT NULL,
  `jumlah` int NOT NULL,
  `harga_jual` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `detail_penjualan`
--

INSERT INTO `detail_penjualan` (`id_detail_penjualan`, `id_penjualan`, `id_barang`, `jumlah`, `harga_jual`, `subtotal`) VALUES
(1, 1, 1, 3, 11000.00, 33000.00),
(2, 2, 2, 3, 9000.00, 27000.00),
(3, 3, 3, 5, 9000.00, 45000.00),
(4, 4, 4, 1, 9000.00, 9000.00),
(5, 4, 8, 2, 6000.00, 12000.00),
(6, 5, 5, 2, 13000.00, 26000.00),
(7, 5, 7, 1, 7000.00, 7000.00),
(8, 5, 8, 1, 6000.00, 6000.00),
(9, 6, 9, 2, 4000.00, 8000.00),
(10, 6, 10, 4, 4000.00, 16000.00),
(11, 7, 11, 3, 4000.00, 12000.00),
(12, 7, 12, 3, 7000.00, 21000.00),
(13, 7, 13, 1, 9000.00, 9000.00),
(14, 8, 14, 5, 7000.00, 35000.00),
(15, 9, 1, 2, 11000.00, 22000.00),
(16, 9, 2, 2, 9000.00, 18000.00),
(17, 9, 8, 1, 6000.00, 6000.00),
(18, 10, 12, 4, 7000.00, 28000.00);

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(80) NOT NULL,
  `keterangan` varchar(225) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`, `keterangan`) VALUES
(1, 'Minuman', 'Produk minuman kemasan siap konsumsi'),
(2, 'Makanan Ringan', 'Produk makanan ringan dan camilan'),
(3, 'Biskuit dan Sereal', 'Produk biskuit dan sereal'),
(4, 'Air Mineral', 'Produk air minum kemasan'),
(5, 'Minuman Kesehatan', 'Produk minuman kesehatan'),
(6, 'Bahan Pokok', 'Produk kebutuhan pokok seperti beras dan telur'),
(7, 'Bumbu Dapur', 'Produk bumbu dan kebutuhan memasak'),
(8, 'Bahan Kue', 'Bahan untuk membuat kue dan makanan'),
(9, 'Perlengkapan Rumah Tangga', 'Produk kebutuhan rumah tangga'),
(10, 'Perawatan Diri', 'Produk perawatan tubuh dan kulit');

-- --------------------------------------------------------

--
-- Table structure for table `mutasi_stok`
--

CREATE TABLE `mutasi_stok` (
  `id_mutasi` int NOT NULL,
  `id_barang` int NOT NULL,
  `tanggal_mutasi` datetime NOT NULL,
  `jenis_mutasi` enum('masuk','keluar','penyesuaian') NOT NULL,
  `jumlah` int NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `referensi` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mutasi_stok`
--

INSERT INTO `mutasi_stok` (`id_mutasi`, `id_barang`, `tanggal_mutasi`, `jenis_mutasi`, `jumlah`, `keterangan`, `referensi`) VALUES
(1, 1, '2026-12-10 09:00:00', 'masuk', 20, 'Stok awal simulasi', 'SIM-001'),
(2, 2, '2026-12-10 09:00:00', 'masuk', 20, 'Stok awal simulasi', 'SIM-002'),
(3, 3, '2026-12-10 09:00:00', 'masuk', 15, 'Stok awal simulasi', 'SIM-003'),
(4, 4, '2026-12-10 09:00:00', 'masuk', 15, 'Stok awal simulasi', 'SIM-004'),
(5, 5, '2026-12-10 09:00:00', 'masuk', 20, 'Stok awal simulasi', 'SIM-005'),
(6, 6, '2026-12-10 09:00:00', 'keluar', 2, 'Penjualan barang', 'SIM-PJ-001'),
(7, 7, '2026-12-10 09:00:00', 'keluar', 1, 'Penjualan barang', 'SIM-PJ-002'),
(8, 8, '2026-12-10 09:00:00', 'keluar', 3, 'Penjualan barang', 'SIM-PJ-003'),
(9, 9, '2026-12-10 09:00:00', 'penyesuaian', 1, 'Penyesuaian stok simulasi', 'SIM-009'),
(10, 10, '2026-12-10 09:00:00', 'masuk', 10, 'Penambahan stok simulasi', 'SIM-010');

-- --------------------------------------------------------

--
-- Table structure for table `pembelian`
--

CREATE TABLE `pembelian` (
  `id_pembelian` int NOT NULL,
  `id_supplier` int NOT NULL,
  `no_invoice` varchar(50) DEFAULT NULL,
  `tanggal_pembelian` date NOT NULL,
  `jenis_pembayaran` enum('tunai','jatuh_tempo') NOT NULL,
  `tanggal_jatuh_tempo` date DEFAULT NULL,
  `status_pembayaran` enum('belum_lunas','lunas') NOT NULL,
  `total_pembelian` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pembelian`
--

INSERT INTO `pembelian` (`id_pembelian`, `id_supplier`, `no_invoice`, `tanggal_pembelian`, `jenis_pembayaran`, `tanggal_jatuh_tempo`, `status_pembayaran`, `total_pembelian`) VALUES
(1, 1, 'NS3260928748', '2026-03-21', 'tunai', NULL, 'lunas', 1114634.39),
(2, 2, 'BS261237705', '2026-12-09', 'tunai', NULL, 'lunas', 418559.00),
(3, 2, 'BS261237711', '2026-12-09', 'tunai', NULL, 'lunas', 51892.00),
(4, 3, 'SIM-PB-004', '2026-12-10', 'tunai', NULL, 'lunas', 350000.00),
(5, 4, 'SIM-PB-005', '2026-12-11', 'jatuh_tempo', '2026-12-18', 'lunas', 425000.00),
(6, 5, 'SIM-PB-006', '2026-12-12', 'tunai', NULL, 'lunas', 275000.00),
(7, 6, 'SIM-PB-007', '2026-12-13', 'jatuh_tempo', '2026-12-20', 'belum_lunas', 500000.00),
(8, 7, 'SIM-PB-008', '2026-12-14', 'tunai', NULL, 'lunas', 325000.00),
(9, 8, 'SIM-PB-009', '2026-12-15', 'tunai', NULL, 'lunas', 450000.00),
(10, 9, 'SIM-PB-010', '2026-12-16', 'tunai', NULL, 'lunas', 300000.00);

-- --------------------------------------------------------

--
-- Table structure for table `penjualan`
--

CREATE TABLE `penjualan` (
  `id_penjualan` int NOT NULL,
  `tanggal_penjualan` datetime NOT NULL,
  `metode_pembayaran` enum('tunai','transfer') NOT NULL,
  `total_penjualan` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `penjualan`
--

INSERT INTO `penjualan` (`id_penjualan`, `tanggal_penjualan`, `metode_pembayaran`, `total_penjualan`) VALUES
(1, '2026-12-10 09:15:00', 'tunai', 33000.00),
(2, '2026-12-10 10:20:00', 'transfer', 27000.00),
(3, '2026-12-11 08:30:00', 'tunai', 45000.00),
(4, '2026-12-11 13:45:00', 'tunai', 21000.00),
(5, '2026-12-12 09:10:00', 'transfer', 36000.00),
(6, '2026-12-12 15:20:00', 'tunai', 24000.00),
(7, '2026-12-13 10:00:00', 'tunai', 42000.00),
(8, '2026-12-14 11:30:00', 'transfer', 35000.00),
(9, '2026-12-15 14:00:00', 'tunai', 48000.00),
(10, '2026-12-16 16:15:00', 'tunai', 28000.00);

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `id_supplier` int NOT NULL,
  `nama_supplier` varchar(120) NOT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `no_telepon` varchar(20) DEFAULT NULL,
  `kontak_person` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`id_supplier`, `nama_supplier`, `alamat`, `no_telepon`, `kontak_person`) VALUES
(1, 'PT Sinar Terang Mulia Bersama', NULL, NULL, NULL),
(2, 'CV Semeru Jaya Abadi', NULL, NULL, NULL),
(3, 'Supplier Simulasi 01', NULL, NULL, NULL),
(4, 'Supplier Simulasi 02', NULL, NULL, NULL),
(5, 'Supplier Simulasi 03', NULL, NULL, NULL),
(6, 'Supplier Simulasi 04', NULL, NULL, NULL),
(7, 'Supplier Simulasi 05', NULL, NULL, NULL),
(8, 'Supplier Simulasi 06', NULL, NULL, NULL),
(9, 'Supplier Simulasi 07', NULL, NULL, NULL),
(11, 'Supplier Simulasi 08', NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD UNIQUE KEY `kode_barang` (`kode_barang`),
  ADD KEY `id_kategori` (`id_kategori`);

--
-- Indexes for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  ADD PRIMARY KEY (`id_detail_pembelian`),
  ADD KEY `id_pembelian` (`id_pembelian`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indexes for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD PRIMARY KEY (`id_detail_penjualan`),
  ADD KEY `id_penjualan` (`id_penjualan`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`),
  ADD UNIQUE KEY `nama_kategori` (`nama_kategori`);

--
-- Indexes for table `mutasi_stok`
--
ALTER TABLE `mutasi_stok`
  ADD PRIMARY KEY (`id_mutasi`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indexes for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD PRIMARY KEY (`id_pembelian`),
  ADD KEY `id_supplier` (`id_supplier`);

--
-- Indexes for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD PRIMARY KEY (`id_penjualan`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id_supplier`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id_barang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  MODIFY `id_detail_pembelian` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  MODIFY `id_detail_penjualan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `mutasi_stok`
--
ALTER TABLE `mutasi_stok`
  MODIFY `id_mutasi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pembelian`
--
ALTER TABLE `pembelian`
  MODIFY `id_pembelian` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `penjualan`
--
ALTER TABLE `penjualan`
  MODIFY `id_penjualan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id_supplier` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `barang`
--
ALTER TABLE `barang`
  ADD CONSTRAINT `barang_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`);

--
-- Constraints for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  ADD CONSTRAINT `detail_pembelian_ibfk_1` FOREIGN KEY (`id_pembelian`) REFERENCES `pembelian` (`id_pembelian`),
  ADD CONSTRAINT `detail_pembelian_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`);

--
-- Constraints for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD CONSTRAINT `detail_penjualan_ibfk_1` FOREIGN KEY (`id_penjualan`) REFERENCES `penjualan` (`id_penjualan`),
  ADD CONSTRAINT `detail_penjualan_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`);

--
-- Constraints for table `mutasi_stok`
--
ALTER TABLE `mutasi_stok`
  ADD CONSTRAINT `mutasi_stok_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`);

--
-- Constraints for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD CONSTRAINT `pembelian_ibfk_1` FOREIGN KEY (`id_supplier`) REFERENCES `supplier` (`id_supplier`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
