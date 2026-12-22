-- phpMyAdmin SQL Dump (disesuaikan untuk latihan_php4 - Dunia Nailong)
-- Host: 127.0.0.1
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

CREATE DATABASE IF NOT EXISTS `webdailyjournal` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `webdailyjournal`;

-- --------------------------------------------------------

--
-- Table structure for table `article`
--

DROP TABLE IF EXISTS `article`;
CREATE TABLE `article` (
  `id` int(11) NOT NULL,
  `judul` text NOT NULL,
  `isi` text NOT NULL,
  `gambar` text NOT NULL,
  `tanggal` datetime NOT NULL,
  `username` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `article`
--

INSERT INTO `article` (`id`, `judul`, `isi`, `gambar`, `tanggal`, `username`) VALUES
(1, 'Asal-Usul Nailong', 'Karakter naga kuning 3D bulat buatan Seventh Impression yang cepat viral karena ekspresinya.', 'nailong.jpg', '2026-12-09 07:43:22', 'admin'),
(2, 'Sahabat Xiao Qi', 'Dinamika Nailong dan Xiao Qi selalu menghadirkan komedi ringan di tiap episode.', 'nailong1.jpg', '2026-12-09 07:47:31', 'admin'),
(3, 'Keseharian Lucu', 'Mulai dari belajar naik sepeda sampai menahan godaan makanan saat diet.', 'nailong2.jpeg', '2026-12-09 07:49:00', 'admin'),
(4, 'Meme & Populer', 'Potongan adegan Nailong sering dipakai sebagai stiker dan reaksi di media sosial.', 'nailong3.jpeg', '2026-12-09 07:51:41', 'admin'),
(22, 'Koleksi Merchandise', 'Beragam figur, gantungan kunci, dan ilustrasi Nailong melengkapi daya tariknya.', 'nailong4.jpeg', '2026-12-09 07:52:46', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` text NOT NULL,
  `foto` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `foto`) VALUES
(1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '');

--
-- Indexes for dumped tables
--

ALTER TABLE `article`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

ALTER TABLE `article`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
