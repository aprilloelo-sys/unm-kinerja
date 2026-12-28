-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Dec 28, 2026 at 08:46 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.3.32

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `unm_kinerja_demo`
--

-- --------------------------------------------------------

--
-- Table structure for table `indicators`
--

CREATE TABLE `indicators` (
  `indicator_id` bigint(20) UNSIGNED NOT NULL,
  `scope_pillar_id` bigint(20) UNSIGNED NOT NULL,
  `indicator_code` varchar(70) NOT NULL,
  `indicator_name` varchar(255) NOT NULL,
  `operational_definition` text NOT NULL,
  `calculation_formula` text DEFAULT NULL,
  `unit_label` varchar(50) NOT NULL,
  `measurement_type` enum('PERIODIC','CUMULATIVE','SNAPSHOT') NOT NULL,
  `annual_aggregation` enum('SUM','LAST_VALUE','AVERAGE') NOT NULL,
  `direction` enum('HIGHER_BETTER','LOWER_BETTER') NOT NULL DEFAULT 'HIGHER_BETTER',
  `data_source` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `indicators`
--

INSERT INTO `indicators` (`indicator_id`, `scope_pillar_id`, `indicator_code`, `indicator_name`, `operational_definition`, `calculation_formula`, `unit_label`, `measurement_type`, `annual_aggregation`, `direction`, `data_source`, `is_active`, `created_at`) VALUES
(1, 1, 'UNM-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Contoh indikator tingkat universitas: Peningkatan Mutu Pendidikan', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(2, 6, 'FT-P1-001', 'Persentase mata kuliah teknik menerapkan OBE', 'Contoh indikator Fakultas Teknik: Peningkatan Mutu Pendidikan', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(3, 11, 'FEB-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(4, 16, 'FIK-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(5, 21, 'FKIP-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(6, 26, 'FPS-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(7, 31, 'FT-SIP-P1-001', 'Persentase CPMK Teknik Sipil mencapai target', 'Contoh indikator Prodi Teknik Sipil: Peningkatan Mutu Pendidikan', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(8, 36, 'FT-MSN-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(9, 41, 'FT-ELK-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(10, 46, 'FT-INF-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(11, 51, 'FEB-MNJ-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(12, 56, 'FEB-AKT-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(13, 61, 'FEB-EKP-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(14, 66, 'FIK-KPR-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(15, 71, 'FIK-KBD-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(16, 76, 'FIK-KMS-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(17, 81, 'FIK-ARS-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(18, 86, 'FKIP-PBI-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(19, 91, 'FKIP-PBIG-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(20, 96, 'FKIP-PMT-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(21, 101, 'FKIP-PGSD-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(22, 106, 'FKIP-PBIO-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(23, 111, 'FPS-AGT-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(24, 116, 'FPS-AGR-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(25, 121, 'FPS-THP-P1-001', 'Persentase mata kuliah yang menerapkan OBE', 'Proporsi mata kuliah atau aktivitas pendidikan yang memenuhi standar pembelajaran berbasis capaian.', '(Mata kuliah memenuhi kriteria OBE / mata kuliah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data kurikulum, RPS, dan evaluasi pembelajaran', 1, '2026-12-16 03:52:20'),
(26, 2, 'UNM-P2-001', 'Jumlah publikasi ilmiah universitas', 'Contoh indikator tingkat universitas: Peningkatan Kualitas Penelitian', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(27, 7, 'FT-P2-001', 'Jumlah prototipe atau produk inovasi yang dihasilkan', 'Contoh indikator Fakultas Teknik: Peningkatan Kualitas Penelitian', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(28, 12, 'FEB-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(29, 17, 'FIK-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(30, 22, 'FKIP-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(31, 27, 'FPS-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(32, 32, 'FT-SIP-P2-001', 'Jumlah luaran penelitian Teknik Sipil', 'Contoh indikator Prodi Teknik Sipil: Peningkatan Kualitas Penelitian', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(33, 37, 'FT-MSN-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(34, 42, 'FT-ELK-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(35, 47, 'FT-INF-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(36, 52, 'FEB-MNJ-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(37, 57, 'FEB-AKT-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(38, 62, 'FEB-EKP-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(39, 67, 'FIK-KPR-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(40, 72, 'FIK-KBD-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(41, 77, 'FIK-KMS-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(42, 82, 'FIK-ARS-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(43, 87, 'FKIP-PBI-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(44, 92, 'FKIP-PBIG-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(45, 97, 'FKIP-PMT-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(46, 102, 'FKIP-PGSD-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(47, 107, 'FKIP-PBIO-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(48, 112, 'FPS-AGT-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(49, 117, 'FPS-AGR-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(50, 122, 'FPS-THP-P2-001', 'Jumlah luaran penelitian', 'Jumlah luaran penelitian yang dihasilkan dalam periode pengukuran.', 'Jumlah luaran penelitian pada periode pengukuran', 'luaran', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan penelitian dan repositori publikasi', 1, '2026-12-16 03:52:20'),
(51, 3, 'UNM-P3-001', 'Jumlah program PkM universitas', 'Contoh indikator tingkat universitas: Peningkatan Kualitas Pengabdian kepada Masyarakat', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(52, 8, 'FT-P3-001', 'Jumlah program PkM berbasis teknologi tepat guna', 'Contoh indikator Fakultas Teknik: Peningkatan Kualitas Pengabdian kepada Masyarakat', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(53, 13, 'FEB-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(54, 18, 'FIK-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(55, 23, 'FKIP-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(56, 28, 'FPS-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(57, 33, 'FT-SIP-P3-001', 'Jumlah program PkM bidang konstruksi dan infrastruktur', 'Contoh indikator Prodi Teknik Sipil: Peningkatan Kualitas Pengabdian kepada Masyarakat', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(58, 38, 'FT-MSN-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(59, 43, 'FT-ELK-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(60, 48, 'FT-INF-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(61, 53, 'FEB-MNJ-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(62, 58, 'FEB-AKT-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(63, 63, 'FEB-EKP-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(64, 68, 'FIK-KPR-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(65, 73, 'FIK-KBD-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(66, 78, 'FIK-KMS-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(67, 83, 'FIK-ARS-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(68, 88, 'FKIP-PBI-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(69, 93, 'FKIP-PBIG-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(70, 98, 'FKIP-PMT-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(71, 103, 'FKIP-PGSD-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(72, 108, 'FKIP-PBIO-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(73, 113, 'FPS-AGT-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(74, 118, 'FPS-AGR-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(75, 123, 'FPS-THP-P3-001', 'Jumlah kegiatan pengabdian kepada masyarakat', 'Jumlah kegiatan pengabdian kepada masyarakat yang dilaksanakan dalam periode pengukuran.', 'Jumlah kegiatan PkM pada periode pengukuran', 'kegiatan', 'PERIODIC', 'SUM', 'HIGHER_BETTER', 'Laporan pengabdian kepada masyarakat', 1, '2026-12-16 03:52:20'),
(76, 4, 'UNM-P4-001', 'Persentase dosen mengikuti pengembangan kompetensi', 'Contoh indikator tingkat universitas: Penguatan SDM dan Kelembagaan', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(77, 9, 'FT-P4-001', 'Persentase laboratorium memenuhi SOP dan K3', 'Contoh indikator Fakultas Teknik: Penguatan SDM dan Kelembagaan', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(78, 14, 'FEB-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(79, 19, 'FIK-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(80, 24, 'FKIP-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(81, 29, 'FPS-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(82, 34, 'FT-SIP-P4-001', 'Persentase dosen memiliki sertifikasi kompetensi konstruksi', 'Contoh indikator Prodi Teknik Sipil: Penguatan SDM dan Kelembagaan', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(83, 39, 'FT-MSN-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(84, 44, 'FT-ELK-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(85, 49, 'FT-INF-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(86, 54, 'FEB-MNJ-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(87, 59, 'FEB-AKT-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(88, 64, 'FEB-EKP-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(89, 69, 'FIK-KPR-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(90, 74, 'FIK-KBD-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(91, 79, 'FIK-KMS-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(92, 84, 'FIK-ARS-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(93, 89, 'FKIP-PBI-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(94, 94, 'FKIP-PBIG-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(95, 99, 'FKIP-PMT-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(96, 104, 'FKIP-PGSD-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(97, 109, 'FKIP-PBIO-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(98, 114, 'FPS-AGT-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(99, 119, 'FPS-AGR-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(100, 124, 'FPS-THP-P4-001', 'Persentase pemenuhan pengembangan SDM dan kelembagaan', 'Pemenuhan pengembangan kompetensi SDM atau standar kelembagaan yang relevan.', '(SDM/unsur kelembagaan memenuhi kriteria / jumlah yang dievaluasi) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data SDM, sertifikasi, dan sarana kelembagaan', 1, '2026-12-16 03:52:20'),
(101, 5, 'UNM-P5-001', 'Persentase program kerja universitas yang terlaksana', 'Contoh indikator tingkat universitas: Penguatan Tata Kelola dan Kerja Sama', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(102, 10, 'FT-P5-001', 'Persentase kerja sama industri yang menghasilkan kegiatan', 'Contoh indikator Fakultas Teknik: Penguatan Tata Kelola dan Kerja Sama', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(103, 15, 'FEB-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(104, 20, 'FIK-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(105, 25, 'FKIP-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(106, 30, 'FPS-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(107, 35, 'FT-SIP-P5-001', 'Persentase kerja sama industri konstruksi yang terlaksana', 'Contoh indikator Prodi Teknik Sipil: Penguatan Tata Kelola dan Kerja Sama', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(108, 40, 'FT-MSN-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(109, 45, 'FT-ELK-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(110, 50, 'FT-INF-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(111, 55, 'FEB-MNJ-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(112, 60, 'FEB-AKT-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(113, 65, 'FEB-EKP-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(114, 70, 'FIK-KPR-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(115, 75, 'FIK-KBD-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(116, 80, 'FIK-KMS-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(117, 85, 'FIK-ARS-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(118, 90, 'FKIP-PBI-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(119, 95, 'FKIP-PBIG-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(120, 100, 'FKIP-PMT-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(121, 105, 'FKIP-PGSD-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(122, 110, 'FKIP-PBIO-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(123, 115, 'FPS-AGT-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(124, 120, 'FPS-AGR-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(125, 125, 'FPS-THP-P5-001', 'Persentase program tata kelola dan kerja sama terlaksana', 'Proporsi program tata kelola dan/atau kerja sama yang terlaksana sesuai rencana.', '(Program terlaksana / program direncanakan) x 100%', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Laporan program kerja dan kerja sama', 1, '2026-12-16 03:52:20'),
(127, 1, 'UNM-P1-002', 'Indikator Uji Coba Pemetaan', 'Indikator percobaan untuk menguji hubungan indikator induk dan turunan.', 'Jumlah indikator yang mendukung pencapaian.', '%', 'SNAPSHOT', 'LAST_VALUE', 'HIGHER_BETTER', 'Data pengujian', 1, '2026-12-25 08:12:49');

-- --------------------------------------------------------

--
-- Table structure for table `indicator_alignments`
--

CREATE TABLE `indicator_alignments` (
  `alignment_id` bigint(20) UNSIGNED NOT NULL,
  `parent_indicator_id` bigint(20) UNSIGNED NOT NULL,
  `child_indicator_id` bigint(20) UNSIGNED NOT NULL,
  `alignment_note` varchar(500) DEFAULT NULL,
  `contribution_weight` decimal(5,2) DEFAULT NULL
) ;

--
-- Dumping data for table `indicator_alignments`
--

INSERT INTO `indicator_alignments` (`alignment_id`, `parent_indicator_id`, `child_indicator_id`, `alignment_note`, `contribution_weight`) VALUES
(1, 1, 2, 'Indikator Fakultas Teknik mendukung indikator Universitas Nusantara Mandiri', 100.00),
(2, 26, 27, 'Indikator Fakultas Teknik mendukung indikator Universitas Nusantara Mandiri', 100.00),
(3, 51, 52, 'Indikator Fakultas Teknik mendukung indikator Universitas Nusantara Mandiri', 100.00),
(4, 76, 77, 'Indikator Fakultas Teknik mendukung indikator Universitas Nusantara Mandiri', 100.00),
(5, 101, 102, 'Indikator Fakultas Teknik mendukung indikator Universitas Nusantara Mandiri', 100.00),
(6, 1, 3, 'Indikator Fakultas Ekonomi dan Bisnis mendukung indikator Universitas Nusantara Mandiri', 100.00),
(7, 26, 28, 'Indikator Fakultas Ekonomi dan Bisnis mendukung indikator Universitas Nusantara Mandiri', 100.00),
(8, 51, 53, 'Indikator Fakultas Ekonomi dan Bisnis mendukung indikator Universitas Nusantara Mandiri', 100.00),
(9, 76, 78, 'Indikator Fakultas Ekonomi dan Bisnis mendukung indikator Universitas Nusantara Mandiri', 100.00),
(10, 101, 103, 'Indikator Fakultas Ekonomi dan Bisnis mendukung indikator Universitas Nusantara Mandiri', 100.00),
(11, 1, 4, 'Indikator Fakultas Ilmu Kesehatan mendukung indikator Universitas Nusantara Mandiri', 100.00),
(12, 26, 29, 'Indikator Fakultas Ilmu Kesehatan mendukung indikator Universitas Nusantara Mandiri', 100.00),
(13, 51, 54, 'Indikator Fakultas Ilmu Kesehatan mendukung indikator Universitas Nusantara Mandiri', 100.00),
(14, 76, 79, 'Indikator Fakultas Ilmu Kesehatan mendukung indikator Universitas Nusantara Mandiri', 100.00),
(15, 101, 104, 'Indikator Fakultas Ilmu Kesehatan mendukung indikator Universitas Nusantara Mandiri', 100.00),
(16, 1, 5, 'Indikator Fakultas Keguruan dan Ilmu Pendidikan mendukung indikator Universitas Nusantara Mandiri', 100.00),
(17, 26, 30, 'Indikator Fakultas Keguruan dan Ilmu Pendidikan mendukung indikator Universitas Nusantara Mandiri', 100.00),
(18, 51, 55, 'Indikator Fakultas Keguruan dan Ilmu Pendidikan mendukung indikator Universitas Nusantara Mandiri', 100.00),
(19, 76, 80, 'Indikator Fakultas Keguruan dan Ilmu Pendidikan mendukung indikator Universitas Nusantara Mandiri', 100.00),
(20, 101, 105, 'Indikator Fakultas Keguruan dan Ilmu Pendidikan mendukung indikator Universitas Nusantara Mandiri', 100.00),
(21, 1, 6, 'Indikator Fakultas Pertanian dan Sains mendukung indikator Universitas Nusantara Mandiri', 100.00),
(22, 26, 31, 'Indikator Fakultas Pertanian dan Sains mendukung indikator Universitas Nusantara Mandiri', 100.00),
(23, 51, 56, 'Indikator Fakultas Pertanian dan Sains mendukung indikator Universitas Nusantara Mandiri', 100.00),
(24, 76, 81, 'Indikator Fakultas Pertanian dan Sains mendukung indikator Universitas Nusantara Mandiri', 100.00),
(25, 101, 106, 'Indikator Fakultas Pertanian dan Sains mendukung indikator Universitas Nusantara Mandiri', 100.00),
(26, 2, 7, 'Indikator Teknik Sipil mendukung indikator Fakultas Teknik', 100.00),
(27, 27, 32, 'Indikator Teknik Sipil mendukung indikator Fakultas Teknik', 100.00),
(28, 52, 57, 'Indikator Teknik Sipil mendukung indikator Fakultas Teknik', 100.00),
(29, 77, 82, 'Indikator Teknik Sipil mendukung indikator Fakultas Teknik', 100.00),
(30, 102, 107, 'Indikator Teknik Sipil mendukung indikator Fakultas Teknik', 100.00),
(31, 2, 8, 'Indikator Teknik Mesin mendukung indikator Fakultas Teknik', 100.00),
(32, 27, 33, 'Indikator Teknik Mesin mendukung indikator Fakultas Teknik', 100.00),
(33, 52, 58, 'Indikator Teknik Mesin mendukung indikator Fakultas Teknik', 100.00),
(34, 77, 83, 'Indikator Teknik Mesin mendukung indikator Fakultas Teknik', 100.00),
(35, 102, 108, 'Indikator Teknik Mesin mendukung indikator Fakultas Teknik', 100.00),
(36, 2, 9, 'Indikator Teknik Elektro mendukung indikator Fakultas Teknik', 100.00),
(37, 27, 34, 'Indikator Teknik Elektro mendukung indikator Fakultas Teknik', 100.00),
(38, 52, 59, 'Indikator Teknik Elektro mendukung indikator Fakultas Teknik', 100.00),
(39, 77, 84, 'Indikator Teknik Elektro mendukung indikator Fakultas Teknik', 100.00),
(40, 102, 109, 'Indikator Teknik Elektro mendukung indikator Fakultas Teknik', 100.00),
(41, 2, 10, 'Indikator Informatika mendukung indikator Fakultas Teknik', 100.00),
(42, 27, 35, 'Indikator Informatika mendukung indikator Fakultas Teknik', 100.00),
(43, 52, 60, 'Indikator Informatika mendukung indikator Fakultas Teknik', 100.00),
(44, 77, 85, 'Indikator Informatika mendukung indikator Fakultas Teknik', 100.00),
(45, 102, 110, 'Indikator Informatika mendukung indikator Fakultas Teknik', 100.00),
(46, 3, 11, 'Indikator Manajemen mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(47, 28, 36, 'Indikator Manajemen mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(48, 53, 61, 'Indikator Manajemen mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(49, 78, 86, 'Indikator Manajemen mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(50, 103, 111, 'Indikator Manajemen mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(51, 3, 12, 'Indikator Akuntansi mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(52, 28, 37, 'Indikator Akuntansi mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(53, 53, 62, 'Indikator Akuntansi mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(54, 78, 87, 'Indikator Akuntansi mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(55, 103, 112, 'Indikator Akuntansi mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(56, 3, 13, 'Indikator Ekonomi Pembangunan mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(57, 28, 38, 'Indikator Ekonomi Pembangunan mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(58, 53, 63, 'Indikator Ekonomi Pembangunan mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(59, 78, 88, 'Indikator Ekonomi Pembangunan mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(60, 103, 113, 'Indikator Ekonomi Pembangunan mendukung indikator Fakultas Ekonomi dan Bisnis', 100.00),
(61, 4, 14, 'Indikator Keperawatan mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(62, 29, 39, 'Indikator Keperawatan mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(63, 54, 64, 'Indikator Keperawatan mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(64, 79, 89, 'Indikator Keperawatan mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(65, 104, 114, 'Indikator Keperawatan mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(66, 4, 15, 'Indikator Kebidanan mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(67, 29, 40, 'Indikator Kebidanan mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(68, 54, 65, 'Indikator Kebidanan mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(69, 79, 90, 'Indikator Kebidanan mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(70, 104, 115, 'Indikator Kebidanan mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(71, 4, 16, 'Indikator Kesehatan Masyarakat mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(72, 29, 41, 'Indikator Kesehatan Masyarakat mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(73, 54, 66, 'Indikator Kesehatan Masyarakat mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(74, 79, 91, 'Indikator Kesehatan Masyarakat mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(75, 104, 116, 'Indikator Kesehatan Masyarakat mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(76, 4, 17, 'Indikator Administrasi Rumah Sakit mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(77, 29, 42, 'Indikator Administrasi Rumah Sakit mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(78, 54, 67, 'Indikator Administrasi Rumah Sakit mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(79, 79, 92, 'Indikator Administrasi Rumah Sakit mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(80, 104, 117, 'Indikator Administrasi Rumah Sakit mendukung indikator Fakultas Ilmu Kesehatan', 100.00),
(81, 5, 18, 'Indikator Pendidikan Bahasa Indonesia mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(82, 30, 43, 'Indikator Pendidikan Bahasa Indonesia mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(83, 55, 68, 'Indikator Pendidikan Bahasa Indonesia mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(84, 80, 93, 'Indikator Pendidikan Bahasa Indonesia mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(85, 105, 118, 'Indikator Pendidikan Bahasa Indonesia mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(86, 5, 19, 'Indikator Pendidikan Bahasa Inggris mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(87, 30, 44, 'Indikator Pendidikan Bahasa Inggris mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(88, 55, 69, 'Indikator Pendidikan Bahasa Inggris mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(89, 80, 94, 'Indikator Pendidikan Bahasa Inggris mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(90, 105, 119, 'Indikator Pendidikan Bahasa Inggris mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(91, 5, 20, 'Indikator Pendidikan Matematika mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(92, 30, 45, 'Indikator Pendidikan Matematika mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(93, 55, 70, 'Indikator Pendidikan Matematika mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(94, 80, 95, 'Indikator Pendidikan Matematika mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(95, 105, 120, 'Indikator Pendidikan Matematika mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(96, 5, 21, 'Indikator Pendidikan Guru Sekolah Dasar mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(97, 30, 46, 'Indikator Pendidikan Guru Sekolah Dasar mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(98, 55, 71, 'Indikator Pendidikan Guru Sekolah Dasar mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(99, 80, 96, 'Indikator Pendidikan Guru Sekolah Dasar mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(100, 105, 121, 'Indikator Pendidikan Guru Sekolah Dasar mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(101, 5, 22, 'Indikator Pendidikan Biologi mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(102, 30, 47, 'Indikator Pendidikan Biologi mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(103, 55, 72, 'Indikator Pendidikan Biologi mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(104, 80, 97, 'Indikator Pendidikan Biologi mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(105, 105, 122, 'Indikator Pendidikan Biologi mendukung indikator Fakultas Keguruan dan Ilmu Pendidikan', 100.00),
(106, 6, 23, 'Indikator Agroteknologi mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(107, 31, 48, 'Indikator Agroteknologi mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(108, 56, 73, 'Indikator Agroteknologi mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(109, 81, 98, 'Indikator Agroteknologi mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(110, 106, 123, 'Indikator Agroteknologi mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(111, 6, 24, 'Indikator Agribisnis mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(112, 31, 49, 'Indikator Agribisnis mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(113, 56, 74, 'Indikator Agribisnis mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(114, 81, 99, 'Indikator Agribisnis mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(115, 106, 124, 'Indikator Agribisnis mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(116, 6, 25, 'Indikator Teknologi Hasil Pertanian mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(117, 31, 50, 'Indikator Teknologi Hasil Pertanian mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(118, 56, 75, 'Indikator Teknologi Hasil Pertanian mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(119, 81, 100, 'Indikator Teknologi Hasil Pertanian mendukung indikator Fakultas Pertanian dan Sains', 100.00),
(120, 106, 125, 'Indikator Teknologi Hasil Pertanian mendukung indikator Fakultas Pertanian dan Sains', 100.00);

-- --------------------------------------------------------

--
-- Table structure for table `indicator_measurements`
--

CREATE TABLE `indicator_measurements` (
  `measurement_id` bigint(20) UNSIGNED NOT NULL,
  `indicator_id` bigint(20) UNSIGNED NOT NULL,
  `reporting_period_id` smallint(5) UNSIGNED NOT NULL,
  `actual_value` decimal(18,4) NOT NULL,
  `measurement_note` text DEFAULT NULL,
  `report_status` enum('DRAFT','SUBMITTED','VERIFIED','RETURNED') NOT NULL DEFAULT 'DRAFT',
  `reported_by` varchar(150) DEFAULT NULL,
  `reported_at` datetime DEFAULT NULL,
  `verified_by` varchar(150) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `indicator_measurements`
--

INSERT INTO `indicator_measurements` (`measurement_id`, `indicator_id`, `reporting_period_id`, `actual_value`, `measurement_note`, `report_status`, `reported_by`, `reported_at`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES
(1, 2, 2, 88.0000, 'Contoh realisasi Semester I 2027 untuk Fakultas Teknik', 'VERIFIED', 'Operator Fakultas Teknik', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(2, 7, 2, 80.0000, 'Contoh realisasi Semester I 2027 untuk Teknik Sipil', 'VERIFIED', 'Operator Teknik Sipil', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(3, 1, 2, 82.0000, 'Contoh realisasi Semester I 2027 untuk Universitas Nusantara Mandiri', 'VERIFIED', 'Operator Universitas Nusantara Mandiri', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(4, 2, 3, 94.0000, 'Contoh realisasi Semester II 2027 untuk Fakultas Teknik', 'SUBMITTED', 'Operator Fakultas Teknik', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(5, 7, 3, 88.0000, 'Contoh realisasi Semester II 2027 untuk Teknik Sipil', 'SUBMITTED', 'Operator Teknik Sipil', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(6, 1, 3, 91.0000, 'Contoh realisasi Semester II 2027 untuk Universitas Nusantara Mandiri', 'SUBMITTED', 'Operator Universitas Nusantara Mandiri', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(7, 27, 2, 2.0000, 'Contoh realisasi Semester I 2027 untuk Fakultas Teknik', 'VERIFIED', 'Operator Fakultas Teknik', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(8, 32, 2, 0.0000, 'Contoh realisasi Semester I 2027 untuk Teknik Sipil', 'VERIFIED', 'Operator Teknik Sipil', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(9, 26, 2, 11.0000, 'Contoh realisasi Semester I 2027 untuk Universitas Nusantara Mandiri', 'VERIFIED', 'Operator Universitas Nusantara Mandiri', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(10, 27, 3, 3.0000, 'Contoh realisasi Semester II 2027 untuk Fakultas Teknik', 'SUBMITTED', 'Operator Fakultas Teknik', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(11, 32, 3, 1.0000, 'Contoh realisasi Semester II 2027 untuk Teknik Sipil', 'SUBMITTED', 'Operator Teknik Sipil', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(12, 26, 3, 15.0000, 'Contoh realisasi Semester II 2027 untuk Universitas Nusantara Mandiri', 'SUBMITTED', 'Operator Universitas Nusantara Mandiri', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(13, 52, 2, 2.0000, 'Contoh realisasi Semester I 2027 untuk Fakultas Teknik', 'VERIFIED', 'Operator Fakultas Teknik', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(14, 57, 2, 1.0000, 'Contoh realisasi Semester I 2027 untuk Teknik Sipil', 'VERIFIED', 'Operator Teknik Sipil', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(15, 51, 2, 9.0000, 'Contoh realisasi Semester I 2027 untuk Universitas Nusantara Mandiri', 'VERIFIED', 'Operator Universitas Nusantara Mandiri', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(16, 52, 3, 3.0000, 'Contoh realisasi Semester II 2027 untuk Fakultas Teknik', 'SUBMITTED', 'Operator Fakultas Teknik', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(17, 57, 3, 1.0000, 'Contoh realisasi Semester II 2027 untuk Teknik Sipil', 'SUBMITTED', 'Operator Teknik Sipil', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(18, 51, 3, 12.0000, 'Contoh realisasi Semester II 2027 untuk Universitas Nusantara Mandiri', 'SUBMITTED', 'Operator Universitas Nusantara Mandiri', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(19, 77, 2, 80.0000, 'Contoh realisasi Semester I 2027 untuk Fakultas Teknik', 'VERIFIED', 'Operator Fakultas Teknik', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(20, 82, 2, 65.0000, 'Contoh realisasi Semester I 2027 untuk Teknik Sipil', 'VERIFIED', 'Operator Teknik Sipil', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(21, 76, 2, 72.0000, 'Contoh realisasi Semester I 2027 untuk Universitas Nusantara Mandiri', 'VERIFIED', 'Operator Universitas Nusantara Mandiri', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(22, 77, 3, 92.0000, 'Contoh realisasi Semester II 2027 untuk Fakultas Teknik', 'SUBMITTED', 'Operator Fakultas Teknik', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(23, 82, 3, 75.0000, 'Contoh realisasi Semester II 2027 untuk Teknik Sipil', 'SUBMITTED', 'Operator Teknik Sipil', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(24, 76, 3, 84.0000, 'Contoh realisasi Semester II 2027 untuk Universitas Nusantara Mandiri', 'SUBMITTED', 'Operator Universitas Nusantara Mandiri', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(25, 102, 2, 70.0000, 'Contoh realisasi Semester I 2027 untuk Fakultas Teknik', 'VERIFIED', 'Operator Fakultas Teknik', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(26, 107, 2, 60.0000, 'Contoh realisasi Semester I 2027 untuk Teknik Sipil', 'VERIFIED', 'Operator Teknik Sipil', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(27, 101, 2, 78.0000, 'Contoh realisasi Semester I 2027 untuk Universitas Nusantara Mandiri', 'VERIFIED', 'Operator Universitas Nusantara Mandiri', '2027-07-10 09:00:00', 'Lembaga Penjaminan Mutu', '2027-07-15 14:00:00', '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(28, 102, 3, 85.0000, 'Contoh realisasi Semester II 2027 untuk Fakultas Teknik', 'SUBMITTED', 'Operator Fakultas Teknik', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(29, 107, 3, 80.0000, 'Contoh realisasi Semester II 2027 untuk Teknik Sipil', 'SUBMITTED', 'Operator Teknik Sipil', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20'),
(30, 101, 3, 92.0000, 'Contoh realisasi Semester II 2027 untuk Universitas Nusantara Mandiri', 'SUBMITTED', 'Operator Universitas Nusantara Mandiri', '2028-01-10 09:00:00', NULL, NULL, '2026-12-16 03:52:20', '2026-12-16 03:52:20');

-- --------------------------------------------------------

--
-- Table structure for table `indicator_responsibilities`
--

CREATE TABLE `indicator_responsibilities` (
  `responsibility_id` bigint(20) UNSIGNED NOT NULL,
  `indicator_id` bigint(20) UNSIGNED NOT NULL,
  `org_unit_id` bigint(20) UNSIGNED NOT NULL,
  `responsibility_role` enum('OWNER','SUPPORT','DATA_PROVIDER','VERIFIER') NOT NULL,
  `responsibility_note` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `indicator_responsibilities`
--

INSERT INTO `indicator_responsibilities` (`responsibility_id`, `indicator_id`, `org_unit_id`, `responsibility_role`, `responsibility_note`) VALUES
(1, 1, 1, 'OWNER', 'Pemilik capaian indikator pada unit Universitas Nusantara Mandiri'),
(2, 26, 1, 'OWNER', 'Pemilik capaian indikator pada unit Universitas Nusantara Mandiri'),
(3, 51, 1, 'OWNER', 'Pemilik capaian indikator pada unit Universitas Nusantara Mandiri'),
(4, 76, 1, 'OWNER', 'Pemilik capaian indikator pada unit Universitas Nusantara Mandiri'),
(5, 101, 1, 'OWNER', 'Pemilik capaian indikator pada unit Universitas Nusantara Mandiri'),
(6, 2, 10, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Teknik'),
(7, 27, 10, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Teknik'),
(8, 52, 10, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Teknik'),
(9, 77, 10, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Teknik'),
(10, 102, 10, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Teknik'),
(11, 3, 11, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Ekonomi dan Bisnis'),
(12, 28, 11, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Ekonomi dan Bisnis'),
(13, 53, 11, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Ekonomi dan Bisnis'),
(14, 78, 11, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Ekonomi dan Bisnis'),
(15, 103, 11, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Ekonomi dan Bisnis'),
(16, 4, 12, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Ilmu Kesehatan'),
(17, 29, 12, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Ilmu Kesehatan'),
(18, 54, 12, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Ilmu Kesehatan'),
(19, 79, 12, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Ilmu Kesehatan'),
(20, 104, 12, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Ilmu Kesehatan'),
(21, 5, 13, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Keguruan dan Ilmu Pendidikan'),
(22, 30, 13, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Keguruan dan Ilmu Pendidikan'),
(23, 55, 13, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Keguruan dan Ilmu Pendidikan'),
(24, 80, 13, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Keguruan dan Ilmu Pendidikan'),
(25, 105, 13, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Keguruan dan Ilmu Pendidikan'),
(26, 6, 14, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Pertanian dan Sains'),
(27, 31, 14, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Pertanian dan Sains'),
(28, 56, 14, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Pertanian dan Sains'),
(29, 81, 14, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Pertanian dan Sains'),
(30, 106, 14, 'OWNER', 'Pemilik capaian indikator pada unit Fakultas Pertanian dan Sains'),
(31, 7, 101, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Sipil'),
(32, 32, 101, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Sipil'),
(33, 57, 101, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Sipil'),
(34, 82, 101, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Sipil'),
(35, 107, 101, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Sipil'),
(36, 8, 102, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Mesin'),
(37, 33, 102, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Mesin'),
(38, 58, 102, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Mesin'),
(39, 83, 102, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Mesin'),
(40, 108, 102, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Mesin'),
(41, 9, 103, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Elektro'),
(42, 34, 103, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Elektro'),
(43, 59, 103, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Elektro'),
(44, 84, 103, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Elektro'),
(45, 109, 103, 'OWNER', 'Pemilik capaian indikator pada unit Teknik Elektro'),
(46, 10, 104, 'OWNER', 'Pemilik capaian indikator pada unit Informatika'),
(47, 35, 104, 'OWNER', 'Pemilik capaian indikator pada unit Informatika'),
(48, 60, 104, 'OWNER', 'Pemilik capaian indikator pada unit Informatika'),
(49, 85, 104, 'OWNER', 'Pemilik capaian indikator pada unit Informatika'),
(50, 110, 104, 'OWNER', 'Pemilik capaian indikator pada unit Informatika'),
(51, 11, 111, 'OWNER', 'Pemilik capaian indikator pada unit Manajemen'),
(52, 36, 111, 'OWNER', 'Pemilik capaian indikator pada unit Manajemen'),
(53, 61, 111, 'OWNER', 'Pemilik capaian indikator pada unit Manajemen'),
(54, 86, 111, 'OWNER', 'Pemilik capaian indikator pada unit Manajemen'),
(55, 111, 111, 'OWNER', 'Pemilik capaian indikator pada unit Manajemen'),
(56, 12, 112, 'OWNER', 'Pemilik capaian indikator pada unit Akuntansi'),
(57, 37, 112, 'OWNER', 'Pemilik capaian indikator pada unit Akuntansi'),
(58, 62, 112, 'OWNER', 'Pemilik capaian indikator pada unit Akuntansi'),
(59, 87, 112, 'OWNER', 'Pemilik capaian indikator pada unit Akuntansi'),
(60, 112, 112, 'OWNER', 'Pemilik capaian indikator pada unit Akuntansi'),
(61, 13, 113, 'OWNER', 'Pemilik capaian indikator pada unit Ekonomi Pembangunan'),
(62, 38, 113, 'OWNER', 'Pemilik capaian indikator pada unit Ekonomi Pembangunan'),
(63, 63, 113, 'OWNER', 'Pemilik capaian indikator pada unit Ekonomi Pembangunan'),
(64, 88, 113, 'OWNER', 'Pemilik capaian indikator pada unit Ekonomi Pembangunan'),
(65, 113, 113, 'OWNER', 'Pemilik capaian indikator pada unit Ekonomi Pembangunan'),
(66, 14, 121, 'OWNER', 'Pemilik capaian indikator pada unit Keperawatan'),
(67, 39, 121, 'OWNER', 'Pemilik capaian indikator pada unit Keperawatan'),
(68, 64, 121, 'OWNER', 'Pemilik capaian indikator pada unit Keperawatan'),
(69, 89, 121, 'OWNER', 'Pemilik capaian indikator pada unit Keperawatan'),
(70, 114, 121, 'OWNER', 'Pemilik capaian indikator pada unit Keperawatan'),
(71, 15, 122, 'OWNER', 'Pemilik capaian indikator pada unit Kebidanan'),
(72, 40, 122, 'OWNER', 'Pemilik capaian indikator pada unit Kebidanan'),
(73, 65, 122, 'OWNER', 'Pemilik capaian indikator pada unit Kebidanan'),
(74, 90, 122, 'OWNER', 'Pemilik capaian indikator pada unit Kebidanan'),
(75, 115, 122, 'OWNER', 'Pemilik capaian indikator pada unit Kebidanan'),
(76, 16, 123, 'OWNER', 'Pemilik capaian indikator pada unit Kesehatan Masyarakat'),
(77, 41, 123, 'OWNER', 'Pemilik capaian indikator pada unit Kesehatan Masyarakat'),
(78, 66, 123, 'OWNER', 'Pemilik capaian indikator pada unit Kesehatan Masyarakat'),
(79, 91, 123, 'OWNER', 'Pemilik capaian indikator pada unit Kesehatan Masyarakat'),
(80, 116, 123, 'OWNER', 'Pemilik capaian indikator pada unit Kesehatan Masyarakat'),
(81, 17, 124, 'OWNER', 'Pemilik capaian indikator pada unit Administrasi Rumah Sakit'),
(82, 42, 124, 'OWNER', 'Pemilik capaian indikator pada unit Administrasi Rumah Sakit'),
(83, 67, 124, 'OWNER', 'Pemilik capaian indikator pada unit Administrasi Rumah Sakit'),
(84, 92, 124, 'OWNER', 'Pemilik capaian indikator pada unit Administrasi Rumah Sakit'),
(85, 117, 124, 'OWNER', 'Pemilik capaian indikator pada unit Administrasi Rumah Sakit'),
(86, 18, 131, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Bahasa Indonesia'),
(87, 43, 131, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Bahasa Indonesia'),
(88, 68, 131, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Bahasa Indonesia'),
(89, 93, 131, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Bahasa Indonesia'),
(90, 118, 131, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Bahasa Indonesia'),
(91, 19, 132, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Bahasa Inggris'),
(92, 44, 132, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Bahasa Inggris'),
(93, 69, 132, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Bahasa Inggris'),
(94, 94, 132, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Bahasa Inggris'),
(95, 119, 132, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Bahasa Inggris'),
(96, 20, 133, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Matematika'),
(97, 45, 133, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Matematika'),
(98, 70, 133, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Matematika'),
(99, 95, 133, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Matematika'),
(100, 120, 133, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Matematika'),
(101, 21, 134, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Guru Sekolah Dasar'),
(102, 46, 134, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Guru Sekolah Dasar'),
(103, 71, 134, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Guru Sekolah Dasar'),
(104, 96, 134, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Guru Sekolah Dasar'),
(105, 121, 134, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Guru Sekolah Dasar'),
(106, 22, 135, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Biologi'),
(107, 47, 135, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Biologi'),
(108, 72, 135, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Biologi'),
(109, 97, 135, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Biologi'),
(110, 122, 135, 'OWNER', 'Pemilik capaian indikator pada unit Pendidikan Biologi'),
(111, 23, 141, 'OWNER', 'Pemilik capaian indikator pada unit Agroteknologi'),
(112, 48, 141, 'OWNER', 'Pemilik capaian indikator pada unit Agroteknologi'),
(113, 73, 141, 'OWNER', 'Pemilik capaian indikator pada unit Agroteknologi'),
(114, 98, 141, 'OWNER', 'Pemilik capaian indikator pada unit Agroteknologi'),
(115, 123, 141, 'OWNER', 'Pemilik capaian indikator pada unit Agroteknologi'),
(116, 24, 142, 'OWNER', 'Pemilik capaian indikator pada unit Agribisnis'),
(117, 49, 142, 'OWNER', 'Pemilik capaian indikator pada unit Agribisnis'),
(118, 74, 142, 'OWNER', 'Pemilik capaian indikator pada unit Agribisnis'),
(119, 99, 142, 'OWNER', 'Pemilik capaian indikator pada unit Agribisnis'),
(120, 124, 142, 'OWNER', 'Pemilik capaian indikator pada unit Agribisnis'),
(121, 25, 143, 'OWNER', 'Pemilik capaian indikator pada unit Teknologi Hasil Pertanian'),
(122, 50, 143, 'OWNER', 'Pemilik capaian indikator pada unit Teknologi Hasil Pertanian'),
(123, 75, 143, 'OWNER', 'Pemilik capaian indikator pada unit Teknologi Hasil Pertanian'),
(124, 100, 143, 'OWNER', 'Pemilik capaian indikator pada unit Teknologi Hasil Pertanian'),
(125, 125, 143, 'OWNER', 'Pemilik capaian indikator pada unit Teknologi Hasil Pertanian'),
(128, 2, 203, 'DATA_PROVIDER', 'Biro Administrasi Akademik dan Kemahasiswaan menyediakan/mengompilasi data indikator.'),
(129, 27, 202, 'DATA_PROVIDER', 'Lembaga Penelitian dan Pengabdian kepada Masyarakat menyediakan/mengompilasi data indikator.'),
(130, 52, 202, 'DATA_PROVIDER', 'Lembaga Penelitian dan Pengabdian kepada Masyarakat menyediakan/mengompilasi data indikator.'),
(131, 77, 204, 'DATA_PROVIDER', 'Biro Keuangan dan Sumber Daya Manusia menyediakan/mengompilasi data indikator.'),
(132, 102, 201, 'DATA_PROVIDER', 'Lembaga Penjaminan Mutu menyediakan/mengompilasi data indikator.'),
(133, 7, 203, 'DATA_PROVIDER', 'Biro Administrasi Akademik dan Kemahasiswaan menyediakan/mengompilasi data indikator.'),
(134, 32, 202, 'DATA_PROVIDER', 'Lembaga Penelitian dan Pengabdian kepada Masyarakat menyediakan/mengompilasi data indikator.'),
(135, 57, 202, 'DATA_PROVIDER', 'Lembaga Penelitian dan Pengabdian kepada Masyarakat menyediakan/mengompilasi data indikator.'),
(136, 82, 204, 'DATA_PROVIDER', 'Biro Keuangan dan Sumber Daya Manusia menyediakan/mengompilasi data indikator.'),
(137, 107, 201, 'DATA_PROVIDER', 'Lembaga Penjaminan Mutu menyediakan/mengompilasi data indikator.'),
(138, 1, 203, 'DATA_PROVIDER', 'Biro Administrasi Akademik dan Kemahasiswaan menyediakan/mengompilasi data indikator.'),
(139, 26, 202, 'DATA_PROVIDER', 'Lembaga Penelitian dan Pengabdian kepada Masyarakat menyediakan/mengompilasi data indikator.'),
(140, 51, 202, 'DATA_PROVIDER', 'Lembaga Penelitian dan Pengabdian kepada Masyarakat menyediakan/mengompilasi data indikator.'),
(141, 76, 204, 'DATA_PROVIDER', 'Biro Keuangan dan Sumber Daya Manusia menyediakan/mengompilasi data indikator.'),
(142, 101, 201, 'DATA_PROVIDER', 'Lembaga Penjaminan Mutu menyediakan/mengompilasi data indikator.');

-- --------------------------------------------------------

--
-- Table structure for table `indicator_targets`
--

CREATE TABLE `indicator_targets` (
  `target_id` bigint(20) UNSIGNED NOT NULL,
  `indicator_id` bigint(20) UNSIGNED NOT NULL,
  `reporting_period_id` smallint(5) UNSIGNED NOT NULL,
  `target_value` decimal(18,4) NOT NULL,
  `target_note` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `indicator_targets`
--

INSERT INTO `indicator_targets` (`target_id`, `indicator_id`, `reporting_period_id`, `target_value`, `target_note`, `created_at`) VALUES
(1, 1, 1, 90.0000, 'Target contoh Universitas Nusantara Mandiri / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(2, 1, 2, 85.0000, 'Target contoh Universitas Nusantara Mandiri / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(3, 1, 3, 90.0000, 'Target contoh Universitas Nusantara Mandiri / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(4, 26, 1, 25.0000, 'Target contoh Universitas Nusantara Mandiri / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(5, 26, 2, 12.0000, 'Target contoh Universitas Nusantara Mandiri / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(6, 26, 3, 13.0000, 'Target contoh Universitas Nusantara Mandiri / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(7, 51, 1, 20.0000, 'Target contoh Universitas Nusantara Mandiri / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(8, 51, 2, 10.0000, 'Target contoh Universitas Nusantara Mandiri / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(9, 51, 3, 10.0000, 'Target contoh Universitas Nusantara Mandiri / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(10, 76, 1, 80.0000, 'Target contoh Universitas Nusantara Mandiri / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(11, 76, 2, 75.0000, 'Target contoh Universitas Nusantara Mandiri / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(12, 76, 3, 80.0000, 'Target contoh Universitas Nusantara Mandiri / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(13, 101, 1, 90.0000, 'Target contoh Universitas Nusantara Mandiri / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(14, 101, 2, 80.0000, 'Target contoh Universitas Nusantara Mandiri / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(15, 101, 3, 90.0000, 'Target contoh Universitas Nusantara Mandiri / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(16, 2, 1, 90.0000, 'Target contoh Fakultas Teknik / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(17, 2, 2, 85.0000, 'Target contoh Fakultas Teknik / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(18, 2, 3, 90.0000, 'Target contoh Fakultas Teknik / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(19, 27, 1, 5.0000, 'Target contoh Fakultas Teknik / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(20, 27, 2, 2.0000, 'Target contoh Fakultas Teknik / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(21, 27, 3, 3.0000, 'Target contoh Fakultas Teknik / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(22, 52, 1, 4.0000, 'Target contoh Fakultas Teknik / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(23, 52, 2, 2.0000, 'Target contoh Fakultas Teknik / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(24, 52, 3, 2.0000, 'Target contoh Fakultas Teknik / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(25, 77, 1, 80.0000, 'Target contoh Fakultas Teknik / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(26, 77, 2, 75.0000, 'Target contoh Fakultas Teknik / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(27, 77, 3, 80.0000, 'Target contoh Fakultas Teknik / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(28, 102, 1, 90.0000, 'Target contoh Fakultas Teknik / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(29, 102, 2, 80.0000, 'Target contoh Fakultas Teknik / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(30, 102, 3, 90.0000, 'Target contoh Fakultas Teknik / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(31, 3, 1, 90.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(32, 3, 2, 85.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(33, 3, 3, 90.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(34, 28, 1, 5.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(35, 28, 2, 2.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(36, 28, 3, 3.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(37, 53, 1, 4.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(38, 53, 2, 2.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(39, 53, 3, 2.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(40, 78, 1, 80.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(41, 78, 2, 75.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(42, 78, 3, 80.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(43, 103, 1, 90.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(44, 103, 2, 80.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(45, 103, 3, 90.0000, 'Target contoh Fakultas Ekonomi dan Bisnis / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(46, 4, 1, 90.0000, 'Target contoh Fakultas Ilmu Kesehatan / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(47, 4, 2, 85.0000, 'Target contoh Fakultas Ilmu Kesehatan / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(48, 4, 3, 90.0000, 'Target contoh Fakultas Ilmu Kesehatan / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(49, 29, 1, 5.0000, 'Target contoh Fakultas Ilmu Kesehatan / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(50, 29, 2, 2.0000, 'Target contoh Fakultas Ilmu Kesehatan / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(51, 29, 3, 3.0000, 'Target contoh Fakultas Ilmu Kesehatan / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(52, 54, 1, 4.0000, 'Target contoh Fakultas Ilmu Kesehatan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(53, 54, 2, 2.0000, 'Target contoh Fakultas Ilmu Kesehatan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(54, 54, 3, 2.0000, 'Target contoh Fakultas Ilmu Kesehatan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(55, 79, 1, 80.0000, 'Target contoh Fakultas Ilmu Kesehatan / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(56, 79, 2, 75.0000, 'Target contoh Fakultas Ilmu Kesehatan / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(57, 79, 3, 80.0000, 'Target contoh Fakultas Ilmu Kesehatan / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(58, 104, 1, 90.0000, 'Target contoh Fakultas Ilmu Kesehatan / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(59, 104, 2, 80.0000, 'Target contoh Fakultas Ilmu Kesehatan / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(60, 104, 3, 90.0000, 'Target contoh Fakultas Ilmu Kesehatan / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(61, 5, 1, 90.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(62, 5, 2, 85.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(63, 5, 3, 90.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(64, 30, 1, 5.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(65, 30, 2, 2.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(66, 30, 3, 3.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(67, 55, 1, 4.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(68, 55, 2, 2.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(69, 55, 3, 2.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(70, 80, 1, 80.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(71, 80, 2, 75.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(72, 80, 3, 80.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(73, 105, 1, 90.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(74, 105, 2, 80.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(75, 105, 3, 90.0000, 'Target contoh Fakultas Keguruan dan Ilmu Pendidikan / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(76, 6, 1, 90.0000, 'Target contoh Fakultas Pertanian dan Sains / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(77, 6, 2, 85.0000, 'Target contoh Fakultas Pertanian dan Sains / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(78, 6, 3, 90.0000, 'Target contoh Fakultas Pertanian dan Sains / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(79, 31, 1, 5.0000, 'Target contoh Fakultas Pertanian dan Sains / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(80, 31, 2, 2.0000, 'Target contoh Fakultas Pertanian dan Sains / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(81, 31, 3, 3.0000, 'Target contoh Fakultas Pertanian dan Sains / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(82, 56, 1, 4.0000, 'Target contoh Fakultas Pertanian dan Sains / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(83, 56, 2, 2.0000, 'Target contoh Fakultas Pertanian dan Sains / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(84, 56, 3, 2.0000, 'Target contoh Fakultas Pertanian dan Sains / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(85, 81, 1, 80.0000, 'Target contoh Fakultas Pertanian dan Sains / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(86, 81, 2, 75.0000, 'Target contoh Fakultas Pertanian dan Sains / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(87, 81, 3, 80.0000, 'Target contoh Fakultas Pertanian dan Sains / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(88, 106, 1, 90.0000, 'Target contoh Fakultas Pertanian dan Sains / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(89, 106, 2, 80.0000, 'Target contoh Fakultas Pertanian dan Sains / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(90, 106, 3, 90.0000, 'Target contoh Fakultas Pertanian dan Sains / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(91, 7, 1, 90.0000, 'Target contoh Teknik Sipil / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(92, 7, 2, 85.0000, 'Target contoh Teknik Sipil / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(93, 7, 3, 90.0000, 'Target contoh Teknik Sipil / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(94, 32, 1, 1.0000, 'Target contoh Teknik Sipil / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(95, 32, 2, 0.0000, 'Target contoh Teknik Sipil / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(96, 32, 3, 1.0000, 'Target contoh Teknik Sipil / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(97, 57, 1, 1.0000, 'Target contoh Teknik Sipil / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(98, 57, 2, 0.0000, 'Target contoh Teknik Sipil / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(99, 57, 3, 1.0000, 'Target contoh Teknik Sipil / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(100, 82, 1, 80.0000, 'Target contoh Teknik Sipil / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(101, 82, 2, 75.0000, 'Target contoh Teknik Sipil / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(102, 82, 3, 80.0000, 'Target contoh Teknik Sipil / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(103, 107, 1, 90.0000, 'Target contoh Teknik Sipil / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(104, 107, 2, 80.0000, 'Target contoh Teknik Sipil / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(105, 107, 3, 90.0000, 'Target contoh Teknik Sipil / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(106, 8, 1, 90.0000, 'Target contoh Teknik Mesin / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(107, 8, 2, 85.0000, 'Target contoh Teknik Mesin / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(108, 8, 3, 90.0000, 'Target contoh Teknik Mesin / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(109, 33, 1, 1.0000, 'Target contoh Teknik Mesin / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(110, 33, 2, 0.0000, 'Target contoh Teknik Mesin / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(111, 33, 3, 1.0000, 'Target contoh Teknik Mesin / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(112, 58, 1, 1.0000, 'Target contoh Teknik Mesin / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(113, 58, 2, 0.0000, 'Target contoh Teknik Mesin / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(114, 58, 3, 1.0000, 'Target contoh Teknik Mesin / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(115, 83, 1, 80.0000, 'Target contoh Teknik Mesin / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(116, 83, 2, 75.0000, 'Target contoh Teknik Mesin / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(117, 83, 3, 80.0000, 'Target contoh Teknik Mesin / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(118, 108, 1, 90.0000, 'Target contoh Teknik Mesin / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(119, 108, 2, 80.0000, 'Target contoh Teknik Mesin / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(120, 108, 3, 90.0000, 'Target contoh Teknik Mesin / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(121, 9, 1, 90.0000, 'Target contoh Teknik Elektro / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(122, 9, 2, 85.0000, 'Target contoh Teknik Elektro / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(123, 9, 3, 90.0000, 'Target contoh Teknik Elektro / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(124, 34, 1, 1.0000, 'Target contoh Teknik Elektro / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(125, 34, 2, 0.0000, 'Target contoh Teknik Elektro / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(126, 34, 3, 1.0000, 'Target contoh Teknik Elektro / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(127, 59, 1, 1.0000, 'Target contoh Teknik Elektro / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(128, 59, 2, 0.0000, 'Target contoh Teknik Elektro / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(129, 59, 3, 1.0000, 'Target contoh Teknik Elektro / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(130, 84, 1, 80.0000, 'Target contoh Teknik Elektro / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(131, 84, 2, 75.0000, 'Target contoh Teknik Elektro / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(132, 84, 3, 80.0000, 'Target contoh Teknik Elektro / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(133, 109, 1, 90.0000, 'Target contoh Teknik Elektro / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(134, 109, 2, 80.0000, 'Target contoh Teknik Elektro / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(135, 109, 3, 90.0000, 'Target contoh Teknik Elektro / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(136, 10, 1, 90.0000, 'Target contoh Informatika / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(137, 10, 2, 85.0000, 'Target contoh Informatika / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(138, 10, 3, 90.0000, 'Target contoh Informatika / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(139, 35, 1, 1.0000, 'Target contoh Informatika / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(140, 35, 2, 0.0000, 'Target contoh Informatika / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(141, 35, 3, 1.0000, 'Target contoh Informatika / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(142, 60, 1, 1.0000, 'Target contoh Informatika / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(143, 60, 2, 0.0000, 'Target contoh Informatika / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(144, 60, 3, 1.0000, 'Target contoh Informatika / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(145, 85, 1, 80.0000, 'Target contoh Informatika / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(146, 85, 2, 75.0000, 'Target contoh Informatika / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(147, 85, 3, 80.0000, 'Target contoh Informatika / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(148, 110, 1, 90.0000, 'Target contoh Informatika / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(149, 110, 2, 80.0000, 'Target contoh Informatika / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(150, 110, 3, 90.0000, 'Target contoh Informatika / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(151, 11, 1, 90.0000, 'Target contoh Manajemen / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(152, 11, 2, 85.0000, 'Target contoh Manajemen / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(153, 11, 3, 90.0000, 'Target contoh Manajemen / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(154, 36, 1, 1.0000, 'Target contoh Manajemen / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(155, 36, 2, 0.0000, 'Target contoh Manajemen / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(156, 36, 3, 1.0000, 'Target contoh Manajemen / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(157, 61, 1, 1.0000, 'Target contoh Manajemen / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(158, 61, 2, 0.0000, 'Target contoh Manajemen / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(159, 61, 3, 1.0000, 'Target contoh Manajemen / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(160, 86, 1, 80.0000, 'Target contoh Manajemen / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(161, 86, 2, 75.0000, 'Target contoh Manajemen / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(162, 86, 3, 80.0000, 'Target contoh Manajemen / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(163, 111, 1, 90.0000, 'Target contoh Manajemen / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(164, 111, 2, 80.0000, 'Target contoh Manajemen / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(165, 111, 3, 90.0000, 'Target contoh Manajemen / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(166, 12, 1, 90.0000, 'Target contoh Akuntansi / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(167, 12, 2, 85.0000, 'Target contoh Akuntansi / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(168, 12, 3, 90.0000, 'Target contoh Akuntansi / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(169, 37, 1, 1.0000, 'Target contoh Akuntansi / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(170, 37, 2, 0.0000, 'Target contoh Akuntansi / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(171, 37, 3, 1.0000, 'Target contoh Akuntansi / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(172, 62, 1, 1.0000, 'Target contoh Akuntansi / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(173, 62, 2, 0.0000, 'Target contoh Akuntansi / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(174, 62, 3, 1.0000, 'Target contoh Akuntansi / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(175, 87, 1, 80.0000, 'Target contoh Akuntansi / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(176, 87, 2, 75.0000, 'Target contoh Akuntansi / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(177, 87, 3, 80.0000, 'Target contoh Akuntansi / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(178, 112, 1, 90.0000, 'Target contoh Akuntansi / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(179, 112, 2, 80.0000, 'Target contoh Akuntansi / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(180, 112, 3, 90.0000, 'Target contoh Akuntansi / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(181, 13, 1, 90.0000, 'Target contoh Ekonomi Pembangunan / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(182, 13, 2, 85.0000, 'Target contoh Ekonomi Pembangunan / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(183, 13, 3, 90.0000, 'Target contoh Ekonomi Pembangunan / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(184, 38, 1, 1.0000, 'Target contoh Ekonomi Pembangunan / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(185, 38, 2, 0.0000, 'Target contoh Ekonomi Pembangunan / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(186, 38, 3, 1.0000, 'Target contoh Ekonomi Pembangunan / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(187, 63, 1, 1.0000, 'Target contoh Ekonomi Pembangunan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(188, 63, 2, 0.0000, 'Target contoh Ekonomi Pembangunan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(189, 63, 3, 1.0000, 'Target contoh Ekonomi Pembangunan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(190, 88, 1, 80.0000, 'Target contoh Ekonomi Pembangunan / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(191, 88, 2, 75.0000, 'Target contoh Ekonomi Pembangunan / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(192, 88, 3, 80.0000, 'Target contoh Ekonomi Pembangunan / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(193, 113, 1, 90.0000, 'Target contoh Ekonomi Pembangunan / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(194, 113, 2, 80.0000, 'Target contoh Ekonomi Pembangunan / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(195, 113, 3, 90.0000, 'Target contoh Ekonomi Pembangunan / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(196, 14, 1, 90.0000, 'Target contoh Keperawatan / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(197, 14, 2, 85.0000, 'Target contoh Keperawatan / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(198, 14, 3, 90.0000, 'Target contoh Keperawatan / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(199, 39, 1, 1.0000, 'Target contoh Keperawatan / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(200, 39, 2, 0.0000, 'Target contoh Keperawatan / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(201, 39, 3, 1.0000, 'Target contoh Keperawatan / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(202, 64, 1, 1.0000, 'Target contoh Keperawatan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(203, 64, 2, 0.0000, 'Target contoh Keperawatan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(204, 64, 3, 1.0000, 'Target contoh Keperawatan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(205, 89, 1, 80.0000, 'Target contoh Keperawatan / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(206, 89, 2, 75.0000, 'Target contoh Keperawatan / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(207, 89, 3, 80.0000, 'Target contoh Keperawatan / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(208, 114, 1, 90.0000, 'Target contoh Keperawatan / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(209, 114, 2, 80.0000, 'Target contoh Keperawatan / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(210, 114, 3, 90.0000, 'Target contoh Keperawatan / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(211, 15, 1, 90.0000, 'Target contoh Kebidanan / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(212, 15, 2, 85.0000, 'Target contoh Kebidanan / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(213, 15, 3, 90.0000, 'Target contoh Kebidanan / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(214, 40, 1, 1.0000, 'Target contoh Kebidanan / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(215, 40, 2, 0.0000, 'Target contoh Kebidanan / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(216, 40, 3, 1.0000, 'Target contoh Kebidanan / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(217, 65, 1, 1.0000, 'Target contoh Kebidanan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(218, 65, 2, 0.0000, 'Target contoh Kebidanan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(219, 65, 3, 1.0000, 'Target contoh Kebidanan / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(220, 90, 1, 80.0000, 'Target contoh Kebidanan / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(221, 90, 2, 75.0000, 'Target contoh Kebidanan / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(222, 90, 3, 80.0000, 'Target contoh Kebidanan / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(223, 115, 1, 90.0000, 'Target contoh Kebidanan / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(224, 115, 2, 80.0000, 'Target contoh Kebidanan / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(225, 115, 3, 90.0000, 'Target contoh Kebidanan / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(226, 16, 1, 90.0000, 'Target contoh Kesehatan Masyarakat / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(227, 16, 2, 85.0000, 'Target contoh Kesehatan Masyarakat / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(228, 16, 3, 90.0000, 'Target contoh Kesehatan Masyarakat / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(229, 41, 1, 1.0000, 'Target contoh Kesehatan Masyarakat / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(230, 41, 2, 0.0000, 'Target contoh Kesehatan Masyarakat / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(231, 41, 3, 1.0000, 'Target contoh Kesehatan Masyarakat / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(232, 66, 1, 1.0000, 'Target contoh Kesehatan Masyarakat / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(233, 66, 2, 0.0000, 'Target contoh Kesehatan Masyarakat / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(234, 66, 3, 1.0000, 'Target contoh Kesehatan Masyarakat / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(235, 91, 1, 80.0000, 'Target contoh Kesehatan Masyarakat / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(236, 91, 2, 75.0000, 'Target contoh Kesehatan Masyarakat / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(237, 91, 3, 80.0000, 'Target contoh Kesehatan Masyarakat / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(238, 116, 1, 90.0000, 'Target contoh Kesehatan Masyarakat / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(239, 116, 2, 80.0000, 'Target contoh Kesehatan Masyarakat / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(240, 116, 3, 90.0000, 'Target contoh Kesehatan Masyarakat / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(241, 17, 1, 90.0000, 'Target contoh Administrasi Rumah Sakit / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(242, 17, 2, 85.0000, 'Target contoh Administrasi Rumah Sakit / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(243, 17, 3, 90.0000, 'Target contoh Administrasi Rumah Sakit / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(244, 42, 1, 1.0000, 'Target contoh Administrasi Rumah Sakit / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(245, 42, 2, 0.0000, 'Target contoh Administrasi Rumah Sakit / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(246, 42, 3, 1.0000, 'Target contoh Administrasi Rumah Sakit / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(247, 67, 1, 1.0000, 'Target contoh Administrasi Rumah Sakit / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(248, 67, 2, 0.0000, 'Target contoh Administrasi Rumah Sakit / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(249, 67, 3, 1.0000, 'Target contoh Administrasi Rumah Sakit / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(250, 92, 1, 80.0000, 'Target contoh Administrasi Rumah Sakit / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(251, 92, 2, 75.0000, 'Target contoh Administrasi Rumah Sakit / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(252, 92, 3, 80.0000, 'Target contoh Administrasi Rumah Sakit / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(253, 117, 1, 90.0000, 'Target contoh Administrasi Rumah Sakit / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(254, 117, 2, 80.0000, 'Target contoh Administrasi Rumah Sakit / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(255, 117, 3, 90.0000, 'Target contoh Administrasi Rumah Sakit / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(256, 18, 1, 90.0000, 'Target contoh Pendidikan Bahasa Indonesia / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(257, 18, 2, 85.0000, 'Target contoh Pendidikan Bahasa Indonesia / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(258, 18, 3, 90.0000, 'Target contoh Pendidikan Bahasa Indonesia / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(259, 43, 1, 1.0000, 'Target contoh Pendidikan Bahasa Indonesia / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(260, 43, 2, 0.0000, 'Target contoh Pendidikan Bahasa Indonesia / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(261, 43, 3, 1.0000, 'Target contoh Pendidikan Bahasa Indonesia / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(262, 68, 1, 1.0000, 'Target contoh Pendidikan Bahasa Indonesia / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(263, 68, 2, 0.0000, 'Target contoh Pendidikan Bahasa Indonesia / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(264, 68, 3, 1.0000, 'Target contoh Pendidikan Bahasa Indonesia / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(265, 93, 1, 80.0000, 'Target contoh Pendidikan Bahasa Indonesia / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(266, 93, 2, 75.0000, 'Target contoh Pendidikan Bahasa Indonesia / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(267, 93, 3, 80.0000, 'Target contoh Pendidikan Bahasa Indonesia / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(268, 118, 1, 90.0000, 'Target contoh Pendidikan Bahasa Indonesia / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(269, 118, 2, 80.0000, 'Target contoh Pendidikan Bahasa Indonesia / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(270, 118, 3, 90.0000, 'Target contoh Pendidikan Bahasa Indonesia / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(271, 19, 1, 90.0000, 'Target contoh Pendidikan Bahasa Inggris / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(272, 19, 2, 85.0000, 'Target contoh Pendidikan Bahasa Inggris / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(273, 19, 3, 90.0000, 'Target contoh Pendidikan Bahasa Inggris / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(274, 44, 1, 1.0000, 'Target contoh Pendidikan Bahasa Inggris / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(275, 44, 2, 0.0000, 'Target contoh Pendidikan Bahasa Inggris / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(276, 44, 3, 1.0000, 'Target contoh Pendidikan Bahasa Inggris / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(277, 69, 1, 1.0000, 'Target contoh Pendidikan Bahasa Inggris / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(278, 69, 2, 0.0000, 'Target contoh Pendidikan Bahasa Inggris / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(279, 69, 3, 1.0000, 'Target contoh Pendidikan Bahasa Inggris / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(280, 94, 1, 80.0000, 'Target contoh Pendidikan Bahasa Inggris / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(281, 94, 2, 75.0000, 'Target contoh Pendidikan Bahasa Inggris / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(282, 94, 3, 80.0000, 'Target contoh Pendidikan Bahasa Inggris / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(283, 119, 1, 90.0000, 'Target contoh Pendidikan Bahasa Inggris / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(284, 119, 2, 80.0000, 'Target contoh Pendidikan Bahasa Inggris / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(285, 119, 3, 90.0000, 'Target contoh Pendidikan Bahasa Inggris / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(286, 20, 1, 90.0000, 'Target contoh Pendidikan Matematika / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(287, 20, 2, 85.0000, 'Target contoh Pendidikan Matematika / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(288, 20, 3, 90.0000, 'Target contoh Pendidikan Matematika / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(289, 45, 1, 1.0000, 'Target contoh Pendidikan Matematika / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(290, 45, 2, 0.0000, 'Target contoh Pendidikan Matematika / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(291, 45, 3, 1.0000, 'Target contoh Pendidikan Matematika / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(292, 70, 1, 1.0000, 'Target contoh Pendidikan Matematika / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(293, 70, 2, 0.0000, 'Target contoh Pendidikan Matematika / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(294, 70, 3, 1.0000, 'Target contoh Pendidikan Matematika / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(295, 95, 1, 80.0000, 'Target contoh Pendidikan Matematika / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(296, 95, 2, 75.0000, 'Target contoh Pendidikan Matematika / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(297, 95, 3, 80.0000, 'Target contoh Pendidikan Matematika / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20');
INSERT INTO `indicator_targets` (`target_id`, `indicator_id`, `reporting_period_id`, `target_value`, `target_note`, `created_at`) VALUES
(298, 120, 1, 90.0000, 'Target contoh Pendidikan Matematika / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(299, 120, 2, 80.0000, 'Target contoh Pendidikan Matematika / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(300, 120, 3, 90.0000, 'Target contoh Pendidikan Matematika / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(301, 21, 1, 90.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(302, 21, 2, 85.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(303, 21, 3, 90.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(304, 46, 1, 1.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(305, 46, 2, 0.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(306, 46, 3, 1.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(307, 71, 1, 1.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(308, 71, 2, 0.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(309, 71, 3, 1.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(310, 96, 1, 80.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(311, 96, 2, 75.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(312, 96, 3, 80.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(313, 121, 1, 90.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(314, 121, 2, 80.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(315, 121, 3, 90.0000, 'Target contoh Pendidikan Guru Sekolah Dasar / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(316, 22, 1, 90.0000, 'Target contoh Pendidikan Biologi / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(317, 22, 2, 85.0000, 'Target contoh Pendidikan Biologi / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(318, 22, 3, 90.0000, 'Target contoh Pendidikan Biologi / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(319, 47, 1, 1.0000, 'Target contoh Pendidikan Biologi / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(320, 47, 2, 0.0000, 'Target contoh Pendidikan Biologi / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(321, 47, 3, 1.0000, 'Target contoh Pendidikan Biologi / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(322, 72, 1, 1.0000, 'Target contoh Pendidikan Biologi / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(323, 72, 2, 0.0000, 'Target contoh Pendidikan Biologi / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(324, 72, 3, 1.0000, 'Target contoh Pendidikan Biologi / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(325, 97, 1, 80.0000, 'Target contoh Pendidikan Biologi / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(326, 97, 2, 75.0000, 'Target contoh Pendidikan Biologi / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(327, 97, 3, 80.0000, 'Target contoh Pendidikan Biologi / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(328, 122, 1, 90.0000, 'Target contoh Pendidikan Biologi / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(329, 122, 2, 80.0000, 'Target contoh Pendidikan Biologi / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(330, 122, 3, 90.0000, 'Target contoh Pendidikan Biologi / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(331, 23, 1, 90.0000, 'Target contoh Agroteknologi / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(332, 23, 2, 85.0000, 'Target contoh Agroteknologi / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(333, 23, 3, 90.0000, 'Target contoh Agroteknologi / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(334, 48, 1, 1.0000, 'Target contoh Agroteknologi / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(335, 48, 2, 0.0000, 'Target contoh Agroteknologi / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(336, 48, 3, 1.0000, 'Target contoh Agroteknologi / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(337, 73, 1, 1.0000, 'Target contoh Agroteknologi / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(338, 73, 2, 0.0000, 'Target contoh Agroteknologi / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(339, 73, 3, 1.0000, 'Target contoh Agroteknologi / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(340, 98, 1, 80.0000, 'Target contoh Agroteknologi / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(341, 98, 2, 75.0000, 'Target contoh Agroteknologi / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(342, 98, 3, 80.0000, 'Target contoh Agroteknologi / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(343, 123, 1, 90.0000, 'Target contoh Agroteknologi / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(344, 123, 2, 80.0000, 'Target contoh Agroteknologi / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(345, 123, 3, 90.0000, 'Target contoh Agroteknologi / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(346, 24, 1, 90.0000, 'Target contoh Agribisnis / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(347, 24, 2, 85.0000, 'Target contoh Agribisnis / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(348, 24, 3, 90.0000, 'Target contoh Agribisnis / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(349, 49, 1, 1.0000, 'Target contoh Agribisnis / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(350, 49, 2, 0.0000, 'Target contoh Agribisnis / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(351, 49, 3, 1.0000, 'Target contoh Agribisnis / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(352, 74, 1, 1.0000, 'Target contoh Agribisnis / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(353, 74, 2, 0.0000, 'Target contoh Agribisnis / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(354, 74, 3, 1.0000, 'Target contoh Agribisnis / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(355, 99, 1, 80.0000, 'Target contoh Agribisnis / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(356, 99, 2, 75.0000, 'Target contoh Agribisnis / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(357, 99, 3, 80.0000, 'Target contoh Agribisnis / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(358, 124, 1, 90.0000, 'Target contoh Agribisnis / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(359, 124, 2, 80.0000, 'Target contoh Agribisnis / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(360, 124, 3, 90.0000, 'Target contoh Agribisnis / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(361, 25, 1, 90.0000, 'Target contoh Teknologi Hasil Pertanian / Peningkatan Mutu Pendidikan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(362, 25, 2, 85.0000, 'Target contoh Teknologi Hasil Pertanian / Peningkatan Mutu Pendidikan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(363, 25, 3, 90.0000, 'Target contoh Teknologi Hasil Pertanian / Peningkatan Mutu Pendidikan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(364, 50, 1, 1.0000, 'Target contoh Teknologi Hasil Pertanian / Peningkatan Kualitas Penelitian / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(365, 50, 2, 0.0000, 'Target contoh Teknologi Hasil Pertanian / Peningkatan Kualitas Penelitian / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(366, 50, 3, 1.0000, 'Target contoh Teknologi Hasil Pertanian / Peningkatan Kualitas Penelitian / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(367, 75, 1, 1.0000, 'Target contoh Teknologi Hasil Pertanian / Peningkatan Kualitas Pengabdian kepada Masyarakat / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(368, 75, 2, 0.0000, 'Target contoh Teknologi Hasil Pertanian / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(369, 75, 3, 1.0000, 'Target contoh Teknologi Hasil Pertanian / Peningkatan Kualitas Pengabdian kepada Masyarakat / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(370, 100, 1, 80.0000, 'Target contoh Teknologi Hasil Pertanian / Penguatan SDM dan Kelembagaan / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(371, 100, 2, 75.0000, 'Target contoh Teknologi Hasil Pertanian / Penguatan SDM dan Kelembagaan / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(372, 100, 3, 80.0000, 'Target contoh Teknologi Hasil Pertanian / Penguatan SDM dan Kelembagaan / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(373, 125, 1, 90.0000, 'Target contoh Teknologi Hasil Pertanian / Penguatan Tata Kelola dan Kerja Sama / Tahun 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(374, 125, 2, 80.0000, 'Target contoh Teknologi Hasil Pertanian / Penguatan Tata Kelola dan Kerja Sama / Semester I 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20'),
(375, 125, 3, 90.0000, 'Target contoh Teknologi Hasil Pertanian / Penguatan Tata Kelola dan Kerja Sama / Semester II 2027. Sesuaikan berdasarkan baseline.', '2026-12-16 03:52:20');

-- --------------------------------------------------------

--
-- Table structure for table `measurement_evidence`
--

CREATE TABLE `measurement_evidence` (
  `evidence_id` bigint(20) UNSIGNED NOT NULL,
  `measurement_id` bigint(20) UNSIGNED NOT NULL,
  `evidence_title` varchar(255) NOT NULL,
  `evidence_type` varchar(80) DEFAULT NULL,
  `evidence_url` varchar(1000) NOT NULL,
  `evidence_description` text DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `measurement_evidence`
--

INSERT INTO `measurement_evidence` (`evidence_id`, `measurement_id`, `evidence_title`, `evidence_type`, `evidence_url`, `evidence_description`, `uploaded_at`) VALUES
(1, 3, 'Rekap penerapan OBE Universitas Semester I 2027', 'PDF', 'https://example.com/bukti/rekap-obe-universitas-2027-s1.pdf', 'Placeholder bukti rekap mata kuliah yang menerapkan OBE.', '2026-12-16 03:52:20'),
(2, 9, 'Daftar publikasi ilmiah Universitas Semester I 2027', 'XLSX', 'https://example.com/bukti/publikasi-universitas-2027-s1.xlsx', 'Placeholder daftar publikasi ilmiah.', '2026-12-16 03:52:20'),
(3, 19, 'Checklist SOP dan K3 Laboratorium FT Semester I 2027', 'PDF', 'https://example.com/bukti/checklist-lab-ft-2027-s1.pdf', 'Placeholder hasil pemeriksaan laboratorium.', '2026-12-16 03:52:20'),
(4, 2, 'Rekap pencapaian CPMK Teknik Sipil Semester I 2027', 'PDF', 'https://example.com/bukti/rekap-cpmk-sipil-2027-s1.pdf', 'Placeholder hasil evaluasi CPMK.', '2026-12-16 03:52:20');

-- --------------------------------------------------------

--
-- Table structure for table `org_units`
--

CREATE TABLE `org_units` (
  `org_unit_id` bigint(20) UNSIGNED NOT NULL,
  `parent_org_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_type` enum('UNIVERSITY','FACULTY','STUDY_PROGRAM','SUPPORT_UNIT') NOT NULL,
  `unit_code` varchar(40) NOT NULL,
  `unit_name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Dumping data for table `org_units`
--

INSERT INTO `org_units` (`org_unit_id`, `parent_org_unit_id`, `unit_type`, `unit_code`, `unit_name`, `description`, `is_active`, `created_at`) VALUES
(1, NULL, 'UNIVERSITY', 'UNM', 'Universitas Nusantara Mandiri', 'Universitas simulasi untuk contoh sistem lima pilar', 1, '2026-12-16 03:52:19'),
(10, 1, 'FACULTY', 'FT', 'Fakultas Teknik', 'Fakultas bidang rekayasa dan teknologi', 1, '2026-12-16 03:52:19'),
(11, 1, 'FACULTY', 'FEB', 'Fakultas Ekonomi dan Bisnis', 'Fakultas bidang ekonomi dan bisnis', 1, '2026-12-16 03:52:19'),
(12, 1, 'FACULTY', 'FIK', 'Fakultas Ilmu Kesehatan', 'Fakultas bidang kesehatan', 1, '2026-12-16 03:52:19'),
(13, 1, 'FACULTY', 'FKIP', 'Fakultas Keguruan dan Ilmu Pendidikan', 'Fakultas bidang pendidikan', 1, '2026-12-16 03:52:19'),
(14, 1, 'FACULTY', 'FPS', 'Fakultas Pertanian dan Sains', 'Fakultas bidang pertanian dan sains', 1, '2026-12-16 03:52:19'),
(101, 10, 'STUDY_PROGRAM', 'FT-SIP', 'Teknik Sipil', 'Konstruksi dan infrastruktur', 1, '2026-12-16 03:52:19'),
(102, 10, 'STUDY_PROGRAM', 'FT-MSN', 'Teknik Mesin', 'Mesin dan manufaktur', 1, '2026-12-16 03:52:19'),
(103, 10, 'STUDY_PROGRAM', 'FT-ELK', 'Teknik Elektro', 'Kelistrikan dan elektronika', 1, '2026-12-16 03:52:19'),
(104, 10, 'STUDY_PROGRAM', 'FT-INF', 'Informatika', 'Komputasi dan perangkat lunak', 1, '2026-12-16 03:52:19'),
(111, 11, 'STUDY_PROGRAM', 'FEB-MNJ', 'Manajemen', 'Manajemen', 1, '2026-12-16 03:52:19'),
(112, 11, 'STUDY_PROGRAM', 'FEB-AKT', 'Akuntansi', 'Akuntansi', 1, '2026-12-16 03:52:19'),
(113, 11, 'STUDY_PROGRAM', 'FEB-EKP', 'Ekonomi Pembangunan', 'Ekonomi pembangunan', 1, '2026-12-16 03:52:19'),
(121, 12, 'STUDY_PROGRAM', 'FIK-KPR', 'Keperawatan', 'Keperawatan', 1, '2026-12-16 03:52:19'),
(122, 12, 'STUDY_PROGRAM', 'FIK-KBD', 'Kebidanan', 'Kebidanan', 1, '2026-12-16 03:52:19'),
(123, 12, 'STUDY_PROGRAM', 'FIK-KMS', 'Kesehatan Masyarakat', 'Kesehatan masyarakat', 1, '2026-12-16 03:52:19'),
(124, 12, 'STUDY_PROGRAM', 'FIK-ARS', 'Administrasi Rumah Sakit', 'Administrasi rumah sakit', 1, '2026-12-16 03:52:19'),
(131, 13, 'STUDY_PROGRAM', 'FKIP-PBI', 'Pendidikan Bahasa Indonesia', 'Pendidikan bahasa Indonesia', 1, '2026-12-16 03:52:19'),
(132, 13, 'STUDY_PROGRAM', 'FKIP-PBIG', 'Pendidikan Bahasa Inggris', 'Pendidikan bahasa Inggris', 1, '2026-12-16 03:52:19'),
(133, 13, 'STUDY_PROGRAM', 'FKIP-PMT', 'Pendidikan Matematika', 'Pendidikan matematika', 1, '2026-12-16 03:52:19'),
(134, 13, 'STUDY_PROGRAM', 'FKIP-PGSD', 'Pendidikan Guru Sekolah Dasar', 'Pendidikan guru sekolah dasar', 1, '2026-12-16 03:52:19'),
(135, 13, 'STUDY_PROGRAM', 'FKIP-PBIO', 'Pendidikan Biologi', 'Pendidikan biologi', 1, '2026-12-16 03:52:19'),
(141, 14, 'STUDY_PROGRAM', 'FPS-AGT', 'Agroteknologi', 'Agroteknologi', 1, '2026-12-16 03:52:19'),
(142, 14, 'STUDY_PROGRAM', 'FPS-AGR', 'Agribisnis', 'Agribisnis', 1, '2026-12-16 03:52:19'),
(143, 14, 'STUDY_PROGRAM', 'FPS-THP', 'Teknologi Hasil Pertanian', 'Teknologi hasil pertanian', 1, '2026-12-16 03:52:19'),
(201, 1, 'SUPPORT_UNIT', 'SUP-LPM', 'Lembaga Penjaminan Mutu', 'Penjaminan mutu internal', 1, '2026-12-16 03:52:19'),
(202, 1, 'SUPPORT_UNIT', 'SUP-LPPM', 'Lembaga Penelitian dan Pengabdian kepada Masyarakat', 'Penelitian dan pengabdian', 1, '2026-12-16 03:52:19'),
(203, 1, 'SUPPORT_UNIT', 'SUP-BAAK', 'Biro Administrasi Akademik dan Kemahasiswaan', 'Administrasi akademik', 1, '2026-12-16 03:52:19'),
(204, 1, 'SUPPORT_UNIT', 'SUP-BKSDM', 'Biro Keuangan dan Sumber Daya Manusia', 'Keuangan dan SDM', 1, '2026-12-16 03:52:19'),
(205, 1, 'SUPPORT_UNIT', 'SUP-BAU', 'Biro Administrasi Umum', 'Administrasi umum dan kerja sama', 1, '2026-12-16 03:52:19'),
(206, 1, 'SUPPORT_UNIT', 'SUP-UTI', 'UPT Teknologi Informasi', 'Teknologi informasi', 1, '2026-12-16 03:52:19'),
(207, 1, 'SUPPORT_UNIT', 'SUP-PERPUS', 'UPT Perpustakaan', 'Perpustakaan', 1, '2026-12-16 03:52:19'),
(208, 1, 'SUPPORT_UNIT', 'SUP-LAB', 'UPT Laboratorium Terpadu', 'Laboratorium terpadu', 1, '2026-12-16 03:52:19'),
(209, 1, 'SUPPORT_UNIT', 'SUP-BAHASA', 'UPT Bahasa', 'Layanan bahasa', 1, '2026-12-16 03:52:19'),
(210, 1, 'SUPPORT_UNIT', 'SUP-CDC', 'Career Development Center', 'Pengembangan karier', 1, '2026-12-16 03:52:19'),
(211, 10, 'STUDY_PROGRAM', 'UJI-ORG-01', 'Unit Uji Coba - Revisi', 'dfsadadasda', 1, '2026-12-24 05:00:17'),
(212, 1, 'FACULTY', 'UJI-FK-01', 'Fakultas Uji Coba', 'Unit pengujian pemetaan pilar', 1, '2026-12-24 05:57:38');

-- --------------------------------------------------------

--
-- Table structure for table `pillars`
--

CREATE TABLE `pillars` (
  `pillar_id` smallint(5) UNSIGNED NOT NULL,
  `pillar_code` varchar(10) NOT NULL,
  `pillar_name` varchar(200) NOT NULL,
  `pillar_description` text DEFAULT NULL,
  `display_order` tinyint(3) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pillars`
--

INSERT INTO `pillars` (`pillar_id`, `pillar_code`, `pillar_name`, `pillar_description`, `display_order`) VALUES
(1, 'P1', 'Peningkatan Mutu Pendidikan', 'Kualitas kurikulum, pembelajaran, kompetensi, dan lulusan.', 1),
(2, 'P2', 'Peningkatan Kualitas Penelitian', 'Produktivitas, kualitas, publikasi, dan luaran penelitian.', 2),
(3, 'P3', 'Peningkatan Kualitas Pengabdian kepada Masyarakat', 'Penerapan ilmu pengetahuan dan teknologi untuk masyarakat.', 3),
(4, 'P4', 'Penguatan SDM dan Kelembagaan', 'Kompetensi SDM, fasilitas, dan kapasitas kelembagaan.', 4),
(5, 'P5', 'Penguatan Tata Kelola dan Kerja Sama', 'Tata kelola, akuntabilitas, efektivitas, dan kemitraan.', 5);

-- --------------------------------------------------------

--
-- Table structure for table `reporting_periods`
--

CREATE TABLE `reporting_periods` (
  `reporting_period_id` smallint(5) UNSIGNED NOT NULL,
  `period_code` varchar(20) NOT NULL,
  `calendar_year` smallint(5) UNSIGNED NOT NULL,
  `period_type` enum('ANNUAL','SEMESTER') NOT NULL,
  `semester_no` tinyint(3) UNSIGNED DEFAULT NULL,
  `period_name` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL
) ;

--
-- Dumping data for table `reporting_periods`
--

INSERT INTO `reporting_periods` (`reporting_period_id`, `period_code`, `calendar_year`, `period_type`, `semester_no`, `period_name`, `start_date`, `end_date`) VALUES
(1, '2027', 2027, 'ANNUAL', NULL, 'Tahun 2027', '2027-01-01', '2027-12-31'),
(2, '2027-S1', 2027, 'SEMESTER', 1, 'Semester I 2027', '2027-01-01', '2027-06-30'),
(3, '2027-S2', 2027, 'SEMESTER', 2, 'Semester II 2027', '2027-07-01', '2027-12-31');

-- --------------------------------------------------------

--
-- Table structure for table `scope_pillars`
--

CREATE TABLE `scope_pillars` (
  `scope_pillar_id` bigint(20) UNSIGNED NOT NULL,
  `org_unit_id` bigint(20) UNSIGNED NOT NULL,
  `pillar_id` smallint(5) UNSIGNED NOT NULL,
  `strategic_focus` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `scope_pillars`
--

INSERT INTO `scope_pillars` (`scope_pillar_id`, `org_unit_id`, `pillar_id`, `strategic_focus`, `created_at`) VALUES
(1, 1, 1, 'Fokus Peningkatan Mutu Pendidikan pada Universitas Nusantara Mandiri', '2026-12-16 03:52:20'),
(2, 1, 2, 'Fokus Peningkatan Kualitas Penelitian pada Universitas Nusantara Mandiri', '2026-12-16 03:52:20'),
(3, 1, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Universitas Nusantara Mandiri', '2026-12-16 03:52:20'),
(4, 1, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Universitas Nusantara Mandiri', '2026-12-16 03:52:20'),
(5, 1, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Universitas Nusantara Mandiri', '2026-12-16 03:52:20'),
(6, 10, 1, 'Fokus Peningkatan Mutu Pendidikan pada Fakultas Teknik', '2026-12-16 03:52:20'),
(7, 10, 2, 'Fokus Peningkatan Kualitas Penelitian pada Fakultas Teknik', '2026-12-16 03:52:20'),
(8, 10, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Fakultas Teknik', '2026-12-16 03:52:20'),
(9, 10, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Fakultas Teknik', '2026-12-16 03:52:20'),
(10, 10, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Fakultas Teknik', '2026-12-16 03:52:20'),
(11, 11, 1, 'Fokus Peningkatan Mutu Pendidikan pada Fakultas Ekonomi dan Bisnis', '2026-12-16 03:52:20'),
(12, 11, 2, 'Fokus Peningkatan Kualitas Penelitian pada Fakultas Ekonomi dan Bisnis', '2026-12-16 03:52:20'),
(13, 11, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Fakultas Ekonomi dan Bisnis', '2026-12-16 03:52:20'),
(14, 11, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Fakultas Ekonomi dan Bisnis', '2026-12-16 03:52:20'),
(15, 11, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Fakultas Ekonomi dan Bisnis', '2026-12-16 03:52:20'),
(16, 12, 1, 'Fokus Peningkatan Mutu Pendidikan pada Fakultas Ilmu Kesehatan', '2026-12-16 03:52:20'),
(17, 12, 2, 'Fokus Peningkatan Kualitas Penelitian pada Fakultas Ilmu Kesehatan', '2026-12-16 03:52:20'),
(18, 12, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Fakultas Ilmu Kesehatan', '2026-12-16 03:52:20'),
(19, 12, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Fakultas Ilmu Kesehatan', '2026-12-16 03:52:20'),
(20, 12, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Fakultas Ilmu Kesehatan', '2026-12-16 03:52:20'),
(21, 13, 1, 'Fokus Peningkatan Mutu Pendidikan pada Fakultas Keguruan dan Ilmu Pendidikan', '2026-12-16 03:52:20'),
(22, 13, 2, 'Fokus Peningkatan Kualitas Penelitian pada Fakultas Keguruan dan Ilmu Pendidikan', '2026-12-16 03:52:20'),
(23, 13, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Fakultas Keguruan dan Ilmu Pendidikan', '2026-12-16 03:52:20'),
(24, 13, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Fakultas Keguruan dan Ilmu Pendidikan', '2026-12-16 03:52:20'),
(25, 13, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Fakultas Keguruan dan Ilmu Pendidikan', '2026-12-16 03:52:20'),
(26, 14, 1, 'Fokus Peningkatan Mutu Pendidikan pada Fakultas Pertanian dan Sains', '2026-12-16 03:52:20'),
(27, 14, 2, 'Fokus Peningkatan Kualitas Penelitian pada Fakultas Pertanian dan Sains', '2026-12-16 03:52:20'),
(28, 14, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Fakultas Pertanian dan Sains', '2026-12-16 03:52:20'),
(29, 14, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Fakultas Pertanian dan Sains', '2026-12-16 03:52:20'),
(30, 14, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Fakultas Pertanian dan Sains', '2026-12-16 03:52:20'),
(31, 101, 1, 'Fokus Peningkatan Mutu Pendidikan pada Teknik Sipil', '2026-12-16 03:52:20'),
(32, 101, 2, 'Fokus Peningkatan Kualitas Penelitian pada Teknik Sipil', '2026-12-16 03:52:20'),
(33, 101, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Teknik Sipil', '2026-12-16 03:52:20'),
(34, 101, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Teknik Sipil', '2026-12-16 03:52:20'),
(35, 101, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Teknik Sipil', '2026-12-16 03:52:20'),
(36, 102, 1, 'Fokus Peningkatan Mutu Pendidikan pada Teknik Mesin', '2026-12-16 03:52:20'),
(37, 102, 2, 'Fokus Peningkatan Kualitas Penelitian pada Teknik Mesin', '2026-12-16 03:52:20'),
(38, 102, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Teknik Mesin', '2026-12-16 03:52:20'),
(39, 102, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Teknik Mesin', '2026-12-16 03:52:20'),
(40, 102, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Teknik Mesin', '2026-12-16 03:52:20'),
(41, 103, 1, 'Fokus Peningkatan Mutu Pendidikan pada Teknik Elektro', '2026-12-16 03:52:20'),
(42, 103, 2, 'Fokus Peningkatan Kualitas Penelitian pada Teknik Elektro', '2026-12-16 03:52:20'),
(43, 103, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Teknik Elektro', '2026-12-16 03:52:20'),
(44, 103, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Teknik Elektro', '2026-12-16 03:52:20'),
(45, 103, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Teknik Elektro', '2026-12-16 03:52:20'),
(46, 104, 1, 'Fokus Peningkatan Mutu Pendidikan pada Informatika', '2026-12-16 03:52:20'),
(47, 104, 2, 'Fokus Peningkatan Kualitas Penelitian pada Informatika', '2026-12-16 03:52:20'),
(48, 104, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Informatika', '2026-12-16 03:52:20'),
(49, 104, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Informatika', '2026-12-16 03:52:20'),
(50, 104, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Informatika', '2026-12-16 03:52:20'),
(51, 111, 1, 'Fokus Peningkatan Mutu Pendidikan pada Manajemen', '2026-12-16 03:52:20'),
(52, 111, 2, 'Fokus Peningkatan Kualitas Penelitian pada Manajemen', '2026-12-16 03:52:20'),
(53, 111, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Manajemen', '2026-12-16 03:52:20'),
(54, 111, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Manajemen', '2026-12-16 03:52:20'),
(55, 111, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Manajemen', '2026-12-16 03:52:20'),
(56, 112, 1, 'Fokus Peningkatan Mutu Pendidikan pada Akuntansi', '2026-12-16 03:52:20'),
(57, 112, 2, 'Fokus Peningkatan Kualitas Penelitian pada Akuntansi', '2026-12-16 03:52:20'),
(58, 112, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Akuntansi', '2026-12-16 03:52:20'),
(59, 112, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Akuntansi', '2026-12-16 03:52:20'),
(60, 112, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Akuntansi', '2026-12-16 03:52:20'),
(61, 113, 1, 'Fokus Peningkatan Mutu Pendidikan pada Ekonomi Pembangunan', '2026-12-16 03:52:20'),
(62, 113, 2, 'Fokus Peningkatan Kualitas Penelitian pada Ekonomi Pembangunan', '2026-12-16 03:52:20'),
(63, 113, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Ekonomi Pembangunan', '2026-12-16 03:52:20'),
(64, 113, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Ekonomi Pembangunan', '2026-12-16 03:52:20'),
(65, 113, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Ekonomi Pembangunan', '2026-12-16 03:52:20'),
(66, 121, 1, 'Fokus Peningkatan Mutu Pendidikan pada Keperawatan', '2026-12-16 03:52:20'),
(67, 121, 2, 'Fokus Peningkatan Kualitas Penelitian pada Keperawatan', '2026-12-16 03:52:20'),
(68, 121, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Keperawatan', '2026-12-16 03:52:20'),
(69, 121, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Keperawatan', '2026-12-16 03:52:20'),
(70, 121, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Keperawatan', '2026-12-16 03:52:20'),
(71, 122, 1, 'Fokus Peningkatan Mutu Pendidikan pada Kebidanan', '2026-12-16 03:52:20'),
(72, 122, 2, 'Fokus Peningkatan Kualitas Penelitian pada Kebidanan', '2026-12-16 03:52:20'),
(73, 122, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Kebidanan', '2026-12-16 03:52:20'),
(74, 122, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Kebidanan', '2026-12-16 03:52:20'),
(75, 122, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Kebidanan', '2026-12-16 03:52:20'),
(76, 123, 1, 'Fokus Peningkatan Mutu Pendidikan pada Kesehatan Masyarakat', '2026-12-16 03:52:20'),
(77, 123, 2, 'Fokus Peningkatan Kualitas Penelitian pada Kesehatan Masyarakat', '2026-12-16 03:52:20'),
(78, 123, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Kesehatan Masyarakat', '2026-12-16 03:52:20'),
(79, 123, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Kesehatan Masyarakat', '2026-12-16 03:52:20'),
(80, 123, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Kesehatan Masyarakat', '2026-12-16 03:52:20'),
(81, 124, 1, 'Fokus Peningkatan Mutu Pendidikan pada Administrasi Rumah Sakit', '2026-12-16 03:52:20'),
(82, 124, 2, 'Fokus Peningkatan Kualitas Penelitian pada Administrasi Rumah Sakit', '2026-12-16 03:52:20'),
(83, 124, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Administrasi Rumah Sakit', '2026-12-16 03:52:20'),
(84, 124, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Administrasi Rumah Sakit', '2026-12-16 03:52:20'),
(85, 124, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Administrasi Rumah Sakit', '2026-12-16 03:52:20'),
(86, 131, 1, 'Fokus Peningkatan Mutu Pendidikan pada Pendidikan Bahasa Indonesia', '2026-12-16 03:52:20'),
(87, 131, 2, 'Fokus Peningkatan Kualitas Penelitian pada Pendidikan Bahasa Indonesia', '2026-12-16 03:52:20'),
(88, 131, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Pendidikan Bahasa Indonesia', '2026-12-16 03:52:20'),
(89, 131, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Pendidikan Bahasa Indonesia', '2026-12-16 03:52:20'),
(90, 131, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Pendidikan Bahasa Indonesia', '2026-12-16 03:52:20'),
(91, 132, 1, 'Fokus Peningkatan Mutu Pendidikan pada Pendidikan Bahasa Inggris', '2026-12-16 03:52:20'),
(92, 132, 2, 'Fokus Peningkatan Kualitas Penelitian pada Pendidikan Bahasa Inggris', '2026-12-16 03:52:20'),
(93, 132, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Pendidikan Bahasa Inggris', '2026-12-16 03:52:20'),
(94, 132, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Pendidikan Bahasa Inggris', '2026-12-16 03:52:20'),
(95, 132, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Pendidikan Bahasa Inggris', '2026-12-16 03:52:20'),
(96, 133, 1, 'Fokus Peningkatan Mutu Pendidikan pada Pendidikan Matematika', '2026-12-16 03:52:20'),
(97, 133, 2, 'Fokus Peningkatan Kualitas Penelitian pada Pendidikan Matematika', '2026-12-16 03:52:20'),
(98, 133, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Pendidikan Matematika', '2026-12-16 03:52:20'),
(99, 133, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Pendidikan Matematika', '2026-12-16 03:52:20'),
(100, 133, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Pendidikan Matematika', '2026-12-16 03:52:20'),
(101, 134, 1, 'Fokus Peningkatan Mutu Pendidikan pada Pendidikan Guru Sekolah Dasar', '2026-12-16 03:52:20'),
(102, 134, 2, 'Fokus Peningkatan Kualitas Penelitian pada Pendidikan Guru Sekolah Dasar', '2026-12-16 03:52:20'),
(103, 134, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Pendidikan Guru Sekolah Dasar', '2026-12-16 03:52:20'),
(104, 134, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Pendidikan Guru Sekolah Dasar', '2026-12-16 03:52:20'),
(105, 134, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Pendidikan Guru Sekolah Dasar', '2026-12-16 03:52:20'),
(106, 135, 1, 'Fokus Peningkatan Mutu Pendidikan pada Pendidikan Biologi', '2026-12-16 03:52:20'),
(107, 135, 2, 'Fokus Peningkatan Kualitas Penelitian pada Pendidikan Biologi', '2026-12-16 03:52:20'),
(108, 135, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Pendidikan Biologi', '2026-12-16 03:52:20'),
(109, 135, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Pendidikan Biologi', '2026-12-16 03:52:20'),
(110, 135, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Pendidikan Biologi', '2026-12-16 03:52:20'),
(111, 141, 1, 'Fokus Peningkatan Mutu Pendidikan pada Agroteknologi', '2026-12-16 03:52:20'),
(112, 141, 2, 'Fokus Peningkatan Kualitas Penelitian pada Agroteknologi', '2026-12-16 03:52:20'),
(113, 141, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Agroteknologi', '2026-12-16 03:52:20'),
(114, 141, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Agroteknologi', '2026-12-16 03:52:20'),
(115, 141, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Agroteknologi', '2026-12-16 03:52:20'),
(116, 142, 1, 'Fokus Peningkatan Mutu Pendidikan pada Agribisnis', '2026-12-16 03:52:20'),
(117, 142, 2, 'Fokus Peningkatan Kualitas Penelitian pada Agribisnis', '2026-12-16 03:52:20'),
(118, 142, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Agribisnis', '2026-12-16 03:52:20'),
(119, 142, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Agribisnis', '2026-12-16 03:52:20'),
(120, 142, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Agribisnis', '2026-12-16 03:52:20'),
(121, 143, 1, 'Fokus Peningkatan Mutu Pendidikan pada Teknologi Hasil Pertanian', '2026-12-16 03:52:20'),
(122, 143, 2, 'Fokus Peningkatan Kualitas Penelitian pada Teknologi Hasil Pertanian', '2026-12-16 03:52:20'),
(123, 143, 3, 'Fokus Peningkatan Kualitas Pengabdian kepada Masyarakat pada Teknologi Hasil Pertanian', '2026-12-16 03:52:20'),
(124, 143, 4, 'Fokus Penguatan SDM dan Kelembagaan pada Teknologi Hasil Pertanian', '2026-12-16 03:52:20'),
(125, 143, 5, 'Fokus Penguatan Tata Kelola dan Kerja Sama pada Teknologi Hasil Pertanian', '2026-12-16 03:52:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `indicators`
--
ALTER TABLE `indicators`
  ADD PRIMARY KEY (`indicator_id`),
  ADD UNIQUE KEY `uq_indicator_code_scope` (`scope_pillar_id`,`indicator_code`);

--
-- Indexes for table `indicator_alignments`
--
ALTER TABLE `indicator_alignments`
  ADD PRIMARY KEY (`alignment_id`),
  ADD UNIQUE KEY `uq_alignment` (`parent_indicator_id`,`child_indicator_id`),
  ADD KEY `fk_alignment_child` (`child_indicator_id`);

--
-- Indexes for table `indicator_measurements`
--
ALTER TABLE `indicator_measurements`
  ADD PRIMARY KEY (`measurement_id`),
  ADD UNIQUE KEY `uq_measurement_indicator_period` (`indicator_id`,`reporting_period_id`),
  ADD KEY `fk_measure_period` (`reporting_period_id`);

--
-- Indexes for table `indicator_responsibilities`
--
ALTER TABLE `indicator_responsibilities`
  ADD PRIMARY KEY (`responsibility_id`),
  ADD UNIQUE KEY `uq_indicator_role` (`indicator_id`,`org_unit_id`,`responsibility_role`),
  ADD KEY `fk_resp_org` (`org_unit_id`);

--
-- Indexes for table `indicator_targets`
--
ALTER TABLE `indicator_targets`
  ADD PRIMARY KEY (`target_id`),
  ADD UNIQUE KEY `uq_target_indicator_period` (`indicator_id`,`reporting_period_id`),
  ADD KEY `fk_target_period` (`reporting_period_id`);

--
-- Indexes for table `measurement_evidence`
--
ALTER TABLE `measurement_evidence`
  ADD PRIMARY KEY (`evidence_id`),
  ADD KEY `idx_evidence_measurement` (`measurement_id`);

--
-- Indexes for table `org_units`
--
ALTER TABLE `org_units`
  ADD PRIMARY KEY (`org_unit_id`),
  ADD UNIQUE KEY `unit_code` (`unit_code`),
  ADD KEY `idx_org_parent` (`parent_org_unit_id`);

--
-- Indexes for table `pillars`
--
ALTER TABLE `pillars`
  ADD PRIMARY KEY (`pillar_id`),
  ADD UNIQUE KEY `pillar_code` (`pillar_code`),
  ADD UNIQUE KEY `display_order` (`display_order`);

--
-- Indexes for table `reporting_periods`
--
ALTER TABLE `reporting_periods`
  ADD PRIMARY KEY (`reporting_period_id`),
  ADD UNIQUE KEY `period_code` (`period_code`),
  ADD UNIQUE KEY `uq_period_year_type_sem` (`calendar_year`,`period_type`,`semester_no`);

--
-- Indexes for table `scope_pillars`
--
ALTER TABLE `scope_pillars`
  ADD PRIMARY KEY (`scope_pillar_id`),
  ADD UNIQUE KEY `uq_scope_pillar` (`org_unit_id`,`pillar_id`),
  ADD KEY `fk_sp_pillar` (`pillar_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `indicators`
--
ALTER TABLE `indicators`
  MODIFY `indicator_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=128;

--
-- AUTO_INCREMENT for table `indicator_alignments`
--
ALTER TABLE `indicator_alignments`
  MODIFY `alignment_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `indicator_measurements`
--
ALTER TABLE `indicator_measurements`
  MODIFY `measurement_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `indicator_responsibilities`
--
ALTER TABLE `indicator_responsibilities`
  MODIFY `responsibility_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=144;

--
-- AUTO_INCREMENT for table `indicator_targets`
--
ALTER TABLE `indicator_targets`
  MODIFY `target_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=377;

--
-- AUTO_INCREMENT for table `measurement_evidence`
--
ALTER TABLE `measurement_evidence`
  MODIFY `evidence_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `org_units`
--
ALTER TABLE `org_units`
  MODIFY `org_unit_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pillars`
--
ALTER TABLE `pillars`
  MODIFY `pillar_id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `reporting_periods`
--
ALTER TABLE `reporting_periods`
  MODIFY `reporting_period_id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `scope_pillars`
--
ALTER TABLE `scope_pillars`
  MODIFY `scope_pillar_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=127;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `indicators`
--
ALTER TABLE `indicators`
  ADD CONSTRAINT `fk_indicator_scope` FOREIGN KEY (`scope_pillar_id`) REFERENCES `scope_pillars` (`scope_pillar_id`) ON UPDATE CASCADE;

--
-- Constraints for table `indicator_alignments`
--
ALTER TABLE `indicator_alignments`
  ADD CONSTRAINT `fk_alignment_child` FOREIGN KEY (`child_indicator_id`) REFERENCES `indicators` (`indicator_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_alignment_parent` FOREIGN KEY (`parent_indicator_id`) REFERENCES `indicators` (`indicator_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `indicator_measurements`
--
ALTER TABLE `indicator_measurements`
  ADD CONSTRAINT `fk_measure_indicator` FOREIGN KEY (`indicator_id`) REFERENCES `indicators` (`indicator_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_measure_period` FOREIGN KEY (`reporting_period_id`) REFERENCES `reporting_periods` (`reporting_period_id`) ON UPDATE CASCADE;

--
-- Constraints for table `indicator_responsibilities`
--
ALTER TABLE `indicator_responsibilities`
  ADD CONSTRAINT `fk_resp_indicator` FOREIGN KEY (`indicator_id`) REFERENCES `indicators` (`indicator_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_resp_org` FOREIGN KEY (`org_unit_id`) REFERENCES `org_units` (`org_unit_id`) ON UPDATE CASCADE;

--
-- Constraints for table `indicator_targets`
--
ALTER TABLE `indicator_targets`
  ADD CONSTRAINT `fk_target_indicator` FOREIGN KEY (`indicator_id`) REFERENCES `indicators` (`indicator_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_target_period` FOREIGN KEY (`reporting_period_id`) REFERENCES `reporting_periods` (`reporting_period_id`) ON UPDATE CASCADE;

--
-- Constraints for table `measurement_evidence`
--
ALTER TABLE `measurement_evidence`
  ADD CONSTRAINT `fk_evidence_measurement` FOREIGN KEY (`measurement_id`) REFERENCES `indicator_measurements` (`measurement_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `org_units`
--
ALTER TABLE `org_units`
  ADD CONSTRAINT `fk_org_parent` FOREIGN KEY (`parent_org_unit_id`) REFERENCES `org_units` (`org_unit_id`) ON UPDATE CASCADE;

--
-- Constraints for table `scope_pillars`
--
ALTER TABLE `scope_pillars`
  ADD CONSTRAINT `fk_sp_org` FOREIGN KEY (`org_unit_id`) REFERENCES `org_units` (`org_unit_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_sp_pillar` FOREIGN KEY (`pillar_id`) REFERENCES `pillars` (`pillar_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
