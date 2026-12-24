-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 24, 2026 at 01:03 PM
-- Server version: 8.4.3
-- PHP Version: 8.4.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pwd_2611500019`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kontak_2611500019`
--

CREATE TABLE `tbl_kontak_2611500019` (
  `id` int NOT NULL,
  `nama` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `semester` tinyint DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `jenis_pesan` varchar(20) DEFAULT NULL,
  `minat` varchar(50) DEFAULT NULL,
  `prodi` varchar(2) DEFAULT NULL,
  `pesan` varchar(300) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tbl_kontak_2611500019`
--

INSERT INTO `tbl_kontak_2611500019` (`id`, `nama`, `email`, `semester`, `tanggal`, `jenis_pesan`, `minat`, `prodi`, `pesan`) VALUES
(1, 'Yohanes Setiawan Japriadi', 'ysetiawanj@atmaluhur.ac.id', 2, '2026-11-15', 'saran', 'HTML, CSS', 'TI', 'rajin-rajin lah belajar, jangan sampai menyesal kemudian atau ngeribetin dosen'),
(2, 'Andi', 'andi@example.com', 2, '2026-11-15', 'pertanyaan', 'HTML, CSS', 'TI', 'Saya ingin belajar pemrograman web.'),
(3, 'Faza Aprilio', 'faza@gmail.com', 1, '2026-11-30', 'pertanyaan', 'HTML, CSS', 'TI', 'Info Divine'),
(4, 'Julian Hernandez', '2611500019@mahasiswa.atmaluhur.ac.id', 1, '2026-11-30', 'pertanyaan', 'HTML, CSS', 'TI', 'Tes\"'),
(5, 'Ivonny Herlien', 'ivonnyherlien6@gmail.com', 3, '2026-12-07', 'pertanyaan', 'HTML, CSS', 'SI', 'SEMANGAT GASKUH'),
(6, 'Padil Ikhsan', 'padil@gmail.com', 4, '2026-12-07', 'saran', 'HTML, CSS', 'SI', 'info\"'),
(7, 'Wafi', 'wafi@gmail.com', 4, '2026-12-14', 'pertanyaan', 'HTML, CSS', 'TI', 'lah selesai lom tugas punye ka'),
(8, 'regen imo', 'regen@gmail.com', 1, '2026-12-21', 'pertanyaan', 'HTML, CSS', 'TI', 'Izin immo'),
(9, 'raffa', 'raffa@gmail.com', 5, '2026-12-21', 'pertanyaan', 'HTML, CSS', 'SI', 'ayo ngepush smpe immo');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_kontak_2611500019`
--
ALTER TABLE `tbl_kontak_2611500019`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_kontak_2611500019`
--
ALTER TABLE `tbl_kontak_2611500019`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
