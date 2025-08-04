-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 29, 2025 at 11:20 AM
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
-- Database: `listrik_pascabayar`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(5) NOT NULL,
  `nama` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `noPegawai` int(5) NOT NULL,
  `username` varchar(15) NOT NULL,
  `password` varchar(32) NOT NULL,
  `status` enum('1') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `nama`, `email`, `noPegawai`, `username`, `password`, `status`) VALUES
(1, 'admin', 'admin@email.com', 0, 'admin', '21232f297a57a5a743894a0e4a801fc3', '1'),
(12, 'admin1', 'admin1@gmail.com', 11111, 'admin1', 'e00cf25ad42683b3df678c61f42c6bda', '1');

-- --------------------------------------------------------

--
-- Table structure for table `bulan`
--

CREATE TABLE `bulan` (
  `id_bulan` int(2) NOT NULL,
  `bulan` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `bulan`
--

INSERT INTO `bulan` (`id_bulan`, `bulan`) VALUES
(1, 'Januari'),
(2, 'Februari'),
(3, 'Maret'),
(4, 'April'),
(5, 'Mei'),
(6, 'Juni'),
(7, 'Juli'),
(8, 'Agustus'),
(9, 'September'),
(10, 'Oktober'),
(11, 'November'),
(12, 'Desember');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` int(11) NOT NULL,
  `username` varchar(25) NOT NULL,
  `password` varchar(32) NOT NULL,
  `nama` varchar(20) NOT NULL,
  `email` varchar(30) NOT NULL,
  `alamat` text NOT NULL,
  `nomor_kwh` int(6) NOT NULL,
  `id_tarif` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id_pelanggan`, `username`, `password`, `nama`, `email`, `alamat`, `nomor_kwh`, `id_tarif`) VALUES
(4, 'tsani123', '43974281b49341e9a849169faffeb5cb', 'Affifatus', 'tsani@email.com', 'iugsdfgifgsdhgfifgsdhkgfksjdfskdjfsdfjlsdfksdjf', 555777, 2),
(5, 'bimasatriya', 'e4387043cd09837026150b9aa5c3fe2a', 'bima satriya', 'bima@email.com', 'trenggalek', 112321, 6),
(6, 'celvinabdul', 'f4aba05d423adbdbeda563148421490d', 'celvin abdul', 'celvin@email.com', 'fdshfjhsafdjdfasjdhsadsajdfjsahdfjsdhjsafjdfashjfdasfdhas', 652736, 1),
(7, 'mahendra', 'db6f6da1ce3437f3d38eb05a63402d41', 'mahendra', 'mahendra@email.com', 'gfdasfjshafdjsafdgasdjafsjdasjdjsafdjhsfdsaksfadgsajhaskdasdkshfdhsafdasfdha', 545372, 5),
(8, 'brilliano', 'aba76cc74f50f20d04ed1b8593a15fd5', 'Brilliano', 'brilliano@gmail.com', 'Jarakanrhserwtdyjyectjfuyctrytwt', 656452, 5),
(9, 'dimas123', '51947e3cf64ee746b6f2c73d174d525a', 'dimas', 'dimas@email.com', 'desa Njati Karangan', 234556, 1),
(10, 'daffa', '135a4e22cda0e0a68499e6d6e2a861aa', 'Daffa', 'daffa@gmail.com', 'kalipasir jakarata pusat', 200011, 2),
(11, 'wahyu', '32c9e71e866ecdbc93e497482aa6779f', 'wahyu', 'wahyu@gmail.com', 'kemayoran jakpus', 112233, 2);

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` int(4) NOT NULL,
  `id_tagihan` int(4) NOT NULL,
  `id_pelanggan` int(4) NOT NULL,
  `tanggal_pembayaran` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `bulan_bayar` int(2) NOT NULL,
  `tahun_bayar` int(4) NOT NULL,
  `biaya_admin` int(3) NOT NULL,
  `total_bayar` int(10) NOT NULL,
  `noVA` int(11) NOT NULL,
  `id_admin` int(2) NOT NULL,
  `bukti_pembayaran` varchar(255) NOT NULL,
  `status` enum('1','2') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `id_tagihan`, `id_pelanggan`, `tanggal_pembayaran`, `bulan_bayar`, `tahun_bayar`, `biaya_admin`, `total_bayar`, `noVA`, `id_admin`, `bukti_pembayaran`, `status`) VALUES
(23, 36, 10, '2025-07-15 05:52:03', 9, 2025, 2000, 482000, 0, 8, '', '2'),
(24, 37, 10, '2025-07-15 05:51:55', 2, 2025, 2000, 146000, 0, 8, '', '2'),
(25, 38, 10, '2025-07-16 07:38:14', 3, 2025, 2000, 122000, 0, 8, '', '2'),
(26, 39, 10, '2025-07-16 07:10:16', 8, 2025, 2000, 134000, 0, 8, 'bukti_1752648409.png', '2'),
(27, 40, 10, '2025-07-16 08:54:11', 11, 2025, 2000, 135200, 0, 1, 'bukti_1752656039.png', '2'),
(28, 41, 10, '2025-07-16 13:04:40', 4, 2025, 2000, 136400, 0, 1, 'bukti_1752671059.png', '2'),
(29, 42, 10, '2025-07-16 13:54:55', 10, 2025, 2000, 135200, 0, 1, 'bukti_1752673889.png', '2'),
(30, 43, 10, '2025-07-17 00:54:12', 10, 2025, 2000, 135200, 0, 1, 'bukti_1752674522.png', '2'),
(31, 42, 10, '2025-07-17 00:52:41', 10, 2025, 2000, 135200, 0, 1, 'bukti_1752674548.png', '2'),
(32, 44, 10, '2025-07-18 12:01:20', 12, 2025, 2000, 158000, 0, 1, 'bukti_1752840062.jpg', '2'),
(33, 45, 10, '2025-07-23 00:33:08', 8, 2025, 2000, 160400, 0, 1, 'bukti_1753230772.jpg', '2'),
(34, 46, 11, '2025-07-29 06:36:54', 9, 2025, 2000, 122000, 0, 1, 'bukti_1753770996.png', '2');

-- --------------------------------------------------------

--
-- Table structure for table `penggunaan`
--

CREATE TABLE `penggunaan` (
  `id_penggunaan` int(11) NOT NULL,
  `id_pelanggan` int(50) NOT NULL,
  `bulan` varchar(50) NOT NULL,
  `tahun` varchar(50) NOT NULL,
  `meter` int(50) NOT NULL,
  `event` enum('0','1') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `penggunaan`
--

INSERT INTO `penggunaan` (`id_penggunaan`, `id_pelanggan`, `bulan`, `tahun`, `meter`, `event`) VALUES
(43, 9, '3', '2025', 1222, '1'),
(44, 10, '9', '2025', 400, '1'),
(45, 10, '2', '2025', 120, '1'),
(46, 10, '3', '2025', 100, '1'),
(47, 10, '8', '2025', 110, '1'),
(48, 10, '11', '2025', 111, '1'),
(49, 10, '4', '2025', 112, '1'),
(50, 10, '10', '2025', 111, '1'),
(51, 10, '10', '2025', 111, '1'),
(52, 10, '12', '2025', 130, '1'),
(53, 10, '8', '2025', 132, '1'),
(54, 11, '9', '2025', 100, '1');

-- --------------------------------------------------------

--
-- Table structure for table `pesan`
--

CREATE TABLE `pesan` (
  `id_pesan` int(3) NOT NULL,
  `nama` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `subjek` varchar(30) NOT NULL,
  `pesan` text NOT NULL,
  `status` enum('0','1') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pesan`
--

INSERT INTO `pesan` (`id_pesan`, `nama`, `email`, `subjek`, `pesan`, `status`) VALUES
(1, 'mahendra', 'mahendra@email.com', 'tes', 'tes tes tes', '1'),
(2, 'celvin', 'celvin@email.com', 'tanya', 'tanya soal cara tes\r\n', '1'),
(3, 'sugap', 'sugap@email.com', 'tanya', 'tanya tanya apa aja', '1'),
(4, 'wahyu', 'wahyu@gmail.com', 'tes', '12345', '1');

-- --------------------------------------------------------

--
-- Table structure for table `tagihan`
--

CREATE TABLE `tagihan` (
  `id_tagihan` int(11) NOT NULL,
  `id_pelanggan` int(11) NOT NULL,
  `id_penggunaan` int(11) NOT NULL,
  `bulan` varchar(50) NOT NULL,
  `tahun` int(50) NOT NULL,
  `meter` int(50) NOT NULL,
  `status` enum('0','1','2') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tagihan`
--

INSERT INTO `tagihan` (`id_tagihan`, `id_pelanggan`, `id_penggunaan`, `bulan`, `tahun`, `meter`, `status`) VALUES
(35, 9, 43, '3', 2025, 1222, '1'),
(36, 10, 44, '9', 2025, 400, '1'),
(37, 10, 45, '2', 2025, 120, '1'),
(38, 10, 46, '3', 2025, 100, '1'),
(39, 10, 47, '8', 2025, 110, '1'),
(40, 10, 48, '11', 2025, 111, '1'),
(41, 10, 49, '4', 2025, 112, '2'),
(42, 10, 50, '10', 2025, 111, '2'),
(43, 10, 51, '10', 2025, 111, '2'),
(44, 10, 52, '12', 2025, 130, '2'),
(45, 10, 53, '8', 2025, 132, '2'),
(46, 11, 54, '9', 2025, 100, '2');

-- --------------------------------------------------------

--
-- Table structure for table `tarif`
--

CREATE TABLE `tarif` (
  `id_tarif` int(11) NOT NULL,
  `daya` int(50) NOT NULL,
  `tarifperkwh` int(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tarif`
--

INSERT INTO `tarif` (`id_tarif`, `daya`, `tarifperkwh`) VALUES
(1, 450, 1000),
(2, 750, 1200),
(3, 900, 1352),
(4, 2200, 1467),
(5, 4400, 1567),
(6, 6600, 1599);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bulan`
--
ALTER TABLE `bulan`
  ADD PRIMARY KEY (`id_bulan`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`),
  ADD KEY `id_tarif` (`id_tarif`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD KEY `id_pelanggan` (`id_pelanggan`),
  ADD KEY `id_tagihan` (`id_tagihan`),
  ADD KEY `id_admin` (`id_admin`);

--
-- Indexes for table `penggunaan`
--
ALTER TABLE `penggunaan`
  ADD PRIMARY KEY (`id_penggunaan`),
  ADD KEY `id_pelanggan` (`id_pelanggan`);

--
-- Indexes for table `pesan`
--
ALTER TABLE `pesan`
  ADD PRIMARY KEY (`id_pesan`);

--
-- Indexes for table `tagihan`
--
ALTER TABLE `tagihan`
  ADD PRIMARY KEY (`id_tagihan`),
  ADD KEY `id_pelanggan` (`id_pelanggan`),
  ADD KEY `id_penggunaan` (`id_penggunaan`);

--
-- Indexes for table `tarif`
--
ALTER TABLE `tarif`
  ADD PRIMARY KEY (`id_tarif`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `bulan`
--
ALTER TABLE `bulan`
  MODIFY `id_bulan` int(2) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id_pelanggan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` int(4) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `penggunaan`
--
ALTER TABLE `penggunaan`
  MODIFY `id_penggunaan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `pesan`
--
ALTER TABLE `pesan`
  MODIFY `id_pesan` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tagihan`
--
ALTER TABLE `tagihan`
  MODIFY `id_tagihan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `tarif`
--
ALTER TABLE `tarif`
  MODIFY `id_tarif` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD CONSTRAINT `pelanggan_ibfk_1` FOREIGN KEY (`id_tarif`) REFERENCES `tarif` (`id_tarif`);

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`),
  ADD CONSTRAINT `pembayaran_ibfk_2` FOREIGN KEY (`id_tagihan`) REFERENCES `tagihan` (`id_tagihan`);

--
-- Constraints for table `penggunaan`
--
ALTER TABLE `penggunaan`
  ADD CONSTRAINT `penggunaan_ibfk_1` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`);

--
-- Constraints for table `tagihan`
--
ALTER TABLE `tagihan`
  ADD CONSTRAINT `tagihan_ibfk_1` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`),
  ADD CONSTRAINT `tagihan_ibfk_2` FOREIGN KEY (`id_penggunaan`) REFERENCES `penggunaan` (`id_penggunaan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
