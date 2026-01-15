-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 12 Jan 2026 pada 19.08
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
-- Database: `db_tambang`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang`
--

CREATE TABLE `barang` (
  `id_barang` varchar(50) NOT NULL,
  `nama_barang` varchar(100) DEFAULT NULL,
  `spesifikasi` text DEFAULT NULL,
  `harga_satuan` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `barang`
--

INSERT INTO `barang` (`id_barang`, `nama_barang`, `spesifikasi`, `harga_satuan`) VALUES
('BRG001', 'Excavator PC200', 'Unit Komatsu PC200-8, Standar Tambang', '1500000000'),
('BRG002', 'Dump Truck DT-10', 'Hino 500 FM 260 JD, Kapasitas 20 Ton', '950000000'),
('BRG003', 'Pelumas Meditran S', 'Drum 200L, Oli Mesin Diesel Berat', '4500000');

-- --------------------------------------------------------

--
-- Struktur dari tabel `invoice`
--

CREATE TABLE `invoice` (
  `no_invoice` varchar(50) NOT NULL,
  `no_po` varchar(50) DEFAULT NULL,
  `tgl_invoice` varchar(50) DEFAULT NULL,
  `tgl_jth_tempo` varchar(50) DEFAULT NULL,
  `diskon` varchar(50) DEFAULT NULL,
  `total_tagihan` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `invoice`
--

INSERT INTO `invoice` (`no_invoice`, `no_po`, `tgl_invoice`, `tgl_jth_tempo`, `diskon`, `total_tagihan`) VALUES
('INV-2511-01', 'PO-2025-001', '2025-11-02', '2025-12-02', '50000000', '2950000000'),
('INV-2511-02', 'PO-2025-003', '2025-11-06', '2025-12-06', '0', '4750000000'),
('INV-2511-03', 'PO-2025-002', '2025-11-07', '2025-12-07', '2000000', '43000000');

-- --------------------------------------------------------

--
-- Struktur dari tabel `klien`
--

CREATE TABLE `klien` (
  `id_klien` varchar(50) NOT NULL,
  `nama_klien` varchar(100) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `telp` varchar(50) DEFAULT NULL,
  `kodepos` varchar(50) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `klien`
--

INSERT INTO `klien` (`id_klien`, `nama_klien`, `alamat`, `telp`, `kodepos`, `status`) VALUES
('KLN001', 'PT. Tambang Maju Jaya', 'Jl. Trans Kalimantan No. 10, Banjarmasin', '081122334455', '70111', 'Aktif'),
('KLN002', 'CV. Sumber Energi Nusantara', 'Kawasan Industri Kariangau, Balikpapan', '081255667788', '76111', 'Aktif'),
('KLN003', 'Koperasi Karya Borneo', 'Jl. Ahmad Yani KM 5, Samarinda', '085299001122', '75111', 'Tidak Aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `purchase_order`
--

CREATE TABLE `purchase_order` (
  `no_po` varchar(50) NOT NULL,
  `tgl_po` varchar(50) DEFAULT NULL,
  `id_klien` varchar(50) DEFAULT NULL,
  `status_po` varchar(50) DEFAULT NULL,
  `id_barang` varchar(50) DEFAULT NULL,
  `qty` varchar(50) DEFAULT NULL,
  `harga` varchar(50) DEFAULT NULL,
  `UoM` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `purchase_order`
--

INSERT INTO `purchase_order` (`no_po`, `tgl_po`, `id_klien`, `status_po`, `id_barang`, `qty`, `harga`, `UoM`) VALUES
('1234', 'asda', 'asda', 'asda', 'asda', 'asda', 'asda', 'asda'),
('PO-2025-001', '2025-11-01', 'KLN001', 'Approved', 'BRG001', '2', '3000000000', 'Unit'),
('PO-2025-002', '2025-11-03', 'KLN002', 'Pending', 'BRG003', '10', '45000000', 'Drum'),
('PO-2025-003', '2025-11-05', 'KLN001', 'Shipped', 'BRG002', '5', '4750000000', 'Unit');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`);

--
-- Indeks untuk tabel `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`no_invoice`);

--
-- Indeks untuk tabel `klien`
--
ALTER TABLE `klien`
  ADD PRIMARY KEY (`id_klien`);

--
-- Indeks untuk tabel `purchase_order`
--
ALTER TABLE `purchase_order`
  ADD PRIMARY KEY (`no_po`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
