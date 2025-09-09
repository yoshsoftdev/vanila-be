SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+07:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

CREATE DATABASE IF NOT EXISTS ${PJVMS_MYSQL_DATABASE_NAME};
USE ${PJVMS_MYSQL_DATABASE_NAME};
-- Database: `pjvmsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `absensi`
--

DROP TABLE IF EXISTS `absensi`;
CREATE TABLE `absensi` (
  `id` int(11) NOT NULL,
  `nickname` varchar(100) NOT NULL,
  `tanggal` date NOT NULL,
  `jam_masuk` datetime NOT NULL,
  `jam_pulang` datetime DEFAULT NULL,
  `lapor` varchar(255) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_renstra` varchar(255) DEFAULT NULL,
  `lokasi` varchar(255) NOT NULL,
  `hasil` varchar(255) NOT NULL,
  `kendala` varchar(255) NOT NULL,
  `solusi` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='absensi table';

--
-- Dumping data for table `absensi`
--

INSERT INTO `absensi` (`id`, `nickname`, `tanggal`, `jam_masuk`, `jam_pulang`, `lapor`, `id_user`, `id_renstra`, `lokasi`, `hasil`, `kendala`, `solusi`, `status`) VALUES
(1, 'rbwahyu', '2024-01-28', '2024-01-28 20:41:15', NULL, '', 21, '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `access`
--

DROP TABLE IF EXISTS `access`;
CREATE TABLE `access` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Update time',
  `access_name` varchar(255) NOT NULL COMMENT 'Permission name',
  `parent_id` int(11) NOT NULL DEFAULT '0' COMMENT 'Parent ID',
  `scopes` varchar(255) NOT NULL COMMENT 'Permanent scope identification',
  `access_desc` varchar(255) DEFAULT NULL COMMENT 'Permissions description',
  `menu_icon` varchar(255) DEFAULT NULL COMMENT 'Menu icon',
  `is_check` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Whether to verify the permissions TRUE to verify that FALSE does not verify',
  `is_menu` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Whether it is the menu TRUE menu FALSE is not the menu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Permissions table';

--
-- Dumping data for table `access`
--

INSERT INTO `access` (`id`, `create_time`, `update_time`, `access_name`, `parent_id`, `scopes`, `access_desc`, `menu_icon`, `is_check`, `is_menu`) VALUES
(1, '2022-05-18 18:28:15.699736', '2023-10-19 09:18:12.254658', 'Semua Akses', 0, 'all', NULL, NULL, 1, 0),
(2, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Milestone', 1, 'milestone_m', NULL, NULL, 0, 1),
(3, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Milestone', 2, 'milestone_add', NULL, NULL, 1, 0),
(4, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Milestone', 2, 'milestone_update', NULL, NULL, 1, 0),
(5, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Milestone', 2, 'milestone_query', NULL, NULL, 1, 0),
(6, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Milestone', 2, 'milestone_delete', NULL, NULL, 1, 0),
(7, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:51.331392', 'Rencana Strategis', 1, 'renstra_m', NULL, NULL, 0, 1),
(8, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:47.793787', 'Fitur Tambah Rencana Strategis', 7, 'renstra_add', NULL, NULL, 1, 0),
(9, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:44.543770', 'Fitur Ubah Rencana Strategis', 7, 'renstra_update', NULL, NULL, 1, 0),
(10, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:41.543194', 'Fitur Lihat Rencana Strategis', 7, 'renstra_query', NULL, NULL, 1, 0),
(11, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Fitur Hapus Rencana Strategis', 7, 'renstra_delete', NULL, NULL, 1, 0),
(12, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Internal', 1, 'internal_m', NULL, NULL, 0, 1),
(13, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'TugasTA', 12, 'tugas_m', NULL, NULL, 0, 1),
(14, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah TugasTA', 13, 'tugas_add', NULL, NULL, 1, 0),
(15, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah TugasTA', 13, 'tugas_update', NULL, NULL, 1, 0),
(16, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat TugasTA', 13, 'tugas_query', NULL, NULL, 1, 0),
(17, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus TugasTA', 13, 'tugas_delete', NULL, NULL, 1, 0),
(18, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Kendala', 12, 'inkendala_m', NULL, NULL, 0, 1),
(19, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Kendala', 18, 'inkendala_add', NULL, NULL, 1, 0),
(20, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Kendala', 18, 'inkendala_update', NULL, NULL, 1, 0),
(21, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Kendala', 18, 'inkendala_query', NULL, NULL, 1, 0),
(22, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Kendala', 18, 'inkendala_delete', NULL, NULL, 1, 0),
(23, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Rencana Penyelesaian', 12, 'repen_m', NULL, NULL, 0, 1),
(24, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Rencana Penyelesaian', 23, 'repen_add', NULL, NULL, 1, 0),
(25, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Rencana Penyelesaian', 23, 'repen_update', NULL, NULL, 1, 0),
(26, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Rencana Penyelesaian', 23, 'repen_query', NULL, NULL, 1, 0),
(27, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Rencana Penyelesaian', 23, 'repen_delete', NULL, NULL, 1, 0),
(28, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Risalah', 12, 'risalah_m', NULL, NULL, 0, 1),
(29, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Risalah', 28, 'risalah_add', NULL, NULL, 1, 0),
(30, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Risalah', 28, 'risalah_update', NULL, NULL, 1, 0),
(31, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Risalah', 28, 'risalah_query', NULL, NULL, 1, 0),
(32, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Risalah', 28, 'risalah_delete', NULL, NULL, 1, 0),
(33, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Memo Lapangan', 12, 'memo_m', NULL, NULL, 0, 1),
(34, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Memo Lapangan', 33, 'memo_add', NULL, NULL, 1, 0),
(35, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Memo Lapangan', 33, 'memo_update', NULL, NULL, 1, 0),
(36, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Memo Lapangan', 33, 'memo_query', NULL, NULL, 1, 0),
(37, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Memo Lapangan', 33, 'memo_delete', NULL, NULL, 1, 0),
(38, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'External', 1, 'external_m', NULL, NULL, 0, 1),
(39, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Profile Proyek', 38, 'proyek_m', NULL, NULL, 0, 1),
(40, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Profile Proyek', 39, 'proyek_add', NULL, NULL, 1, 0),
(41, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Profile Proyek', 39, 'proyek_update', NULL, NULL, 1, 0),
(42, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Profile Proyek', 39, 'proyek_query', NULL, NULL, 1, 0),
(43, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Profile Proyek', 39, 'proyek_delete', NULL, NULL, 1, 0),
(44, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Ruang Lingkup', 38, 'lingkup_m', NULL, NULL, 0, 1),
(45, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Ruang Lingkup', 44, 'lingkup_add', NULL, NULL, 1, 0),
(46, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Ruang Lingkup', 44, 'lingkup_update', NULL, NULL, 1, 0),
(47, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Ruang Lingkup', 44, 'lingkup_query', NULL, NULL, 1, 0),
(48, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Ruang Lingkup', 44, 'lingkup_delete', NULL, NULL, 1, 0),
(49, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Pekerjaan', 38, 'pekerjaan_m', NULL, NULL, 0, 1),
(50, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Pekerjaan', 49, 'pekerjaan_add', NULL, NULL, 1, 0),
(51, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Pekerjaan', 49, 'pekerjaan_update', NULL, NULL, 1, 0),
(52, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Pekerjaan', 49, 'pekerjaan_query', NULL, NULL, 1, 0),
(53, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Pekerjaan', 49, 'pekerjaan_delete', NULL, NULL, 1, 0),
(54, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Hasil Tes', 38, 'hates_m', NULL, NULL, 0, 1),
(55, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Hasil Tes', 54, 'hates_add', NULL, NULL, 1, 0),
(56, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Hasil Tes', 54, 'hates_update', NULL, NULL, 1, 0),
(57, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Hasil Tes', 54, 'hates_query', NULL, NULL, 1, 0),
(58, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Hasil Tes', 54, 'hates_delete', NULL, NULL, 1, 0),
(59, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Kendala', 38, 'xkendala_m', NULL, NULL, 0, 1),
(60, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Kendala', 59, 'xkendala_add', NULL, NULL, 1, 0),
(61, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Kendala', 59, 'xkendala_update', NULL, NULL, 1, 0),
(62, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Kendala', 59, 'xkendala_query', NULL, NULL, 1, 0),
(63, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Kendala', 59, 'xkendala_delete', NULL, NULL, 1, 0),
(64, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Solusi', 38, 'solusi_m', NULL, NULL, 0, 1),
(65, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Solusi', 64, 'solusi_add', NULL, NULL, 1, 0),
(66, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Solusi', 64, 'solusi_update', NULL, NULL, 1, 0),
(67, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Solusi', 64, 'solusi_query', NULL, NULL, 1, 0),
(68, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Solusi', 64, 'solusi_delete', NULL, NULL, 1, 0),
(74, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Monitoring Utilisasi PDNS', 38, 'pdn_m', NULL, NULL, 0, 1),
(75, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Surat Menyurat', 1, 'surat_m', NULL, NULL, 0, 1),
(76, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Surat Menyurat', 75, 'surat_add', NULL, NULL, 1, 0),
(77, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Surat Menyurat', 75, 'surat_update', NULL, NULL, 1, 0),
(78, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Surat Menyurat', 75, 'surat_query', NULL, NULL, 1, 0),
(79, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Surat Menyurat', 75, 'surat_delete', NULL, NULL, 1, 0),
(80, '2022-05-18 18:28:55.162023', '2023-10-20 08:30:36.971602', 'Pencatatan Akses', 1, 'penakses_m', NULL, NULL, 0, 1),
(81, '2022-05-18 18:28:55.162023', '2023-10-20 08:36:46.985290', 'Pencatatan Akses', 80, 'penakses_query', NULL, NULL, 1, 0),
(82, '2022-05-18 18:28:55.162023', '2023-10-20 08:31:23.553332', 'Absensi', 1, 'absensi_m', NULL, NULL, 0, 1),
(83, '2022-05-18 18:28:55.162023', '2023-10-20 09:02:58.806500', 'Fitur Tambah Absensi', 82, 'absensi_add', NULL, NULL, 1, 0),
(84, '2022-05-18 18:28:55.162023', '2023-10-20 08:58:29.559065', 'Fitur Lihat Absensi', 82, 'absensi_query', NULL, NULL, 1, 0),
(85, '2022-05-18 18:28:55.162023', '2023-10-20 08:58:29.559065', 'Fitur Ubah Absensi', 82, 'absensi_update', NULL, NULL, 1, 0),
(86, '2022-05-18 18:28:55.162023', '2023-10-20 08:58:29.559065', 'Fitur Lihat Semua Absensi', 82, 'absensi_query_all', NULL, NULL, 1, 0),
(87, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Manajemen Pengguna', 1, 'mapen_m', NULL, NULL, 0, 1),
(93, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Manajemen Pengguna', 87, 'xmapen_m', NULL, NULL, 0, 1),
(94, '2022-05-18 18:28:55.162023', '2023-10-20 06:13:00.688821', 'Fitur Tambah Manajemen Pengguna', 93, 'mapen_add', NULL, NULL, 1, 0),
(95, '2022-05-18 18:28:55.162023', '2023-10-20 06:13:32.478575', 'Fitur Ubah Manajemen Pengguna', 93, 'mapen_update', NULL, NULL, 1, 0),
(96, '2022-05-18 18:28:55.162023', '2023-10-20 06:13:44.063758', 'Fitur Lihat Manajemen Pengguna', 93, 'user_query', NULL, NULL, 1, 0),
(97, '2022-05-18 18:28:55.162023', '2023-10-20 06:13:54.658738', 'Fitur Hapus Manajemen Pengguna', 93, 'mapen_delete', NULL, NULL, 1, 0),
(113, '2022-05-18 18:28:55.162023', '2023-10-20 06:13:54.658738', 'Fitur Peran', 93, 'user_role', NULL, NULL, 1, 0),
(114, '2022-05-18 18:28:55.162023', '2023-10-20 06:14:53.540659', 'Manajemen Peran', 87, 'peran_m', NULL, NULL, 0, 1),
(115, '2022-05-18 18:28:55.162023', '2023-10-20 06:21:55.173797', 'Fitur Tambah Manajemen Peran', 114, 'user_add', NULL, NULL, 1, 0),
(116, '2022-05-18 18:28:55.162023', '2023-10-20 06:22:02.395970', 'Fitur Ubah  Manajemen Peran', 114, 'user_update', NULL, NULL, 1, 0),
(117, '2022-05-18 18:28:55.162023', '2023-10-20 06:22:44.370825', 'Fitur Lihat Manajemen Peran', 114, 'role_query', NULL, NULL, 1, 0),
(118, '2022-05-18 18:28:55.162023', '2023-10-20 06:22:52.301968', 'Fitur Hapus Manajemen Peran', 114, 'user_delete', NULL, NULL, 1, 0),
(119, '2022-05-18 18:28:55.162023', '2023-10-20 06:21:55.173797', 'Fitur Akses', 114, 'role_access', NULL, NULL, 1, 0),
(120, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Regulasi', 151, 'regulasi_approve', NULL, NULL, 1, 0),
(121, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Catatan Kinerja', 69, 'cakin_approve', NULL, NULL, 1, 0),
(122, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Memo Lapangan', 33, 'memo_approve', NULL, NULL, 1, 0),
(123, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Hasil Test', 54, 'hates_approve', NULL, NULL, 1, 0),
(124, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve TugasTA', 13, 'tugas_approve', NULL, NULL, 1, 0),
(125, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Rencana Penyelesaian', 23, 'repen_approve', NULL, NULL, 1, 0),
(126, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Kendala', 59, 'xkendala_approve', NULL, NULL, 1, 0),
(127, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Solusi', 64, 'solusi_approve', NULL, NULL, 1, 0),
(128, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Ruang Lingkup', 44, 'lingkup_approve', NULL, NULL, 1, 0),
(129, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Pekerjaan', 49, 'pekerjaan_approve', NULL, NULL, 1, 0),
(130, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Kendala', 18, 'inkendala_approve', NULL, NULL, 1, 0),
(131, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Surat Menyurat', 75, 'surat_approve', NULL, NULL, 1, 0),
(132, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Risalah', 28, 'risalah_approve', NULL, NULL, 1, 0),
(133, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Profile Proyek', 39, 'proyek_approve', NULL, NULL, 1, 0),
(134, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Risiko', 38, 'risiko_m', NULL, NULL, 0, 1),
(135, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Risiko', 134, 'risiko_add', NULL, NULL, 1, 0),
(136, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Risiko', 134, 'risiko_update', NULL, NULL, 1, 0),
(137, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Risiko', 134, 'risiko_query', NULL, NULL, 1, 0),
(138, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Risiko', 134, 'risiko_delete', NULL, NULL, 1, 0),
(139, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Risiko', 134, 'risiko_approve', NULL, NULL, 1, 0),
(140, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Mitigasi', 38, 'mitigasi_m', NULL, NULL, 0, 1),
(141, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Mitigasi', 140, 'mitigasi_add', NULL, NULL, 1, 0),
(142, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Mitigasi', 140, 'mitigasi_update', NULL, NULL, 1, 0),
(143, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Mitigasi', 140, 'mitigasi_query', NULL, NULL, 1, 0),
(144, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Mitigasi', 140, 'mitigasi_delete', NULL, NULL, 1, 0),
(145, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Approve Mitigasi', 140, 'mitigasi_approve', NULL, NULL, 1, 0),
(146, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Rencana Kerja Anggaran', 1, 'rencana_anggaran_m', NULL, NULL, 0, 1),
(147, '2022-05-18 18:28:55.162023', '2024-01-25 08:05:08.551312', 'Fitur Tambah RKA', 146, 'rencana_anggaran_add', NULL, NULL, 1, 0),
(148, '2022-05-18 18:28:55.162023', '2024-01-25 08:05:11.050012', 'Fitur Ubah RKA', 146, 'rencana_anggaran_update', NULL, NULL, 1, 0),
(149, '2022-05-18 18:28:55.162023', '2024-01-25 08:05:13.894421', 'Fitur Lihat RKA', 146, 'rencana_anggaran_query', NULL, NULL, 1, 0),
(150, '2022-05-18 18:28:55.162023', '2024-01-25 08:05:16.632789', 'Fitur Hapus RKA', 146, 'rencana_anggaran_delete', NULL, NULL, 1, 0),
(151, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Regulasi', 1, 'regulasi_m', NULL, NULL, 0, 1),
(152, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Regulasi', 151, 'regulasi_add', NULL, NULL, 1, 0),
(153, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Regulasi', 151, 'regulasi_update', NULL, NULL, 1, 0),
(154, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Regulasi', 151, 'regulasi_query', NULL, NULL, 1, 0),
(155, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Regulasi', 151, 'regulasi_delete', NULL, NULL, 1, 0),
(156, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tab Kelola Rencana Strategis', 7, 'kelola_query', NULL, NULL, 1, 0),
(157, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tab Lihat Rencana Strategis', 7, 'lihat_query', NULL, NULL, 1, 0),
(158, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Fitur Tab Approve Rencana Strategis', 7, 'renstra_approve', NULL, NULL, 1, 0),
(159, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Loan', 1, 'loan_m', NULL, NULL, 0, 1),
(160, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Tambah Loan', 159, 'loan_add', NULL, NULL, 1, 0),
(161, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Ubah Loan', 159, 'loan_update', NULL, NULL, 1, 0),
(162, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Lihat Loan', 159, 'loan_query', NULL, NULL, 1, 0),
(163, '2022-05-18 18:28:55.162023', '2022-05-18 18:28:55.162070', 'Fitur Hapus Loan', 159, 'loan_delete', NULL, NULL, 1, 0),
(164, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Data Master', 1, 'data_master_m', NULL, NULL, 0, 1),
(165, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Status Penugasan', 164, 'status_penugasan_m', NULL, NULL, 0, 1),
(166, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Status Penugasan Tambah', 165, 'status_penugasan_add', NULL, NULL, 1, 0),
(167, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Status Penugasan Hapus', 165, 'status_penugasan_delete', NULL, NULL, 1, 0),
(168, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Status Penugasan Ubah', 165, 'status_penugasan_update', NULL, NULL, 1, 0),
(169, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Status Penugasan Lihat', 165, 'status_penugasan_query', NULL, NULL, 1, 0),
(170, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Lokasi', 164, 'lokasi_m', NULL, NULL, 0, 1),
(171, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Lokasi Tambah', 170, 'lokasi_add', NULL, NULL, 1, 0),
(172, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Lokasi Hapus', 170, 'lokasi_delete', NULL, NULL, 1, 0),
(173, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Lokasi Ubah', 170, 'lokasi_update', NULL, NULL, 1, 0),
(174, '2022-05-18 18:28:55.162023', '2023-10-19 10:18:38.308605', 'Lokasi Lihat', 170, 'lokasi_query', NULL, NULL, 1, 0),
(175, '2024-01-28 15:53:54.000000', '2024-01-28 15:53:54.000000', 'Auto Approve', 1, 'auto_approve', 'Auto approve untuk semua transaksi', NULL, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `access_log`
--

DROP TABLE IF EXISTS `access_log`;
CREATE TABLE `access_log` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Update time',
  `user_id` int(11) NOT NULL COMMENT 'User ID',
  `target_url` varchar(255) DEFAULT NULL COMMENT 'Access URL',
  `user_agent` varchar(255) DEFAULT NULL COMMENT 'Visit UA',
  `request_params` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT 'Request parameter get|post',
  `ip` varchar(32) DEFAULT NULL COMMENT 'Access IP',
  `note` varchar(255) DEFAULT NULL COMMENT 'Remark'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='User operation record table';

--
-- Dumping data for table `access_log`
--

INSERT INTO `access_log` (`id`, `create_time`, `update_time`, `user_id`, `target_url`, `user_agent`, `request_params`, `ip`, `note`) VALUES
(1, '2023-10-13 10:31:32.333839', '2023-10-13 10:31:32.333873', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(2, '2023-10-14 10:39:39.158907', '2023-10-14 10:39:39.158947', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(3, '2023-10-14 14:48:01.058919', '2023-10-14 14:48:01.058954', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/116.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(4, '2023-10-15 14:24:40.699455', '2023-10-15 14:24:40.699490', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(5, '2023-10-16 06:06:25.214968', '2023-10-16 06:06:25.215005', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(6, '2024-01-15 17:31:09.096034', '2024-01-15 17:31:09.096056', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"Pembuatan Peraturan / Kebijakan internal Ditjen Aptika\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-15T17:31:06.075Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":31,\\\"$s\\\":6,\\\"$ms\\\":75},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T17:31:06.075Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":0,\\\"$m\\\":31,\\\"$s\\\":6,\\\"$ms\\\":75}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(7, '2024-01-15 17:31:26.407626', '2024-01-15 17:31:26.407649', 1, '/api/v1/renstra/renstraapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"9\"},\"body\":\"\"}', NULL, 'Approve penambahan renstra!'),
(8, '2024-01-15 17:31:56.745348', '2024-01-15 17:31:56.745375', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"Kajian Konsultan Terkait Peraturan / Kebijakan\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-15T17:31:54.724Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":31,\\\"$s\\\":54,\\\"$ms\\\":724},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-26T17:31:54.724Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":27,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":31,\\\"$s\\\":54,\\\"$ms\\\":724}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-27\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(9, '2024-01-15 17:31:58.521838', '2024-01-15 17:31:58.521862', 1, '/api/v1/renstra/renstraapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"11\"},\"body\":\"\"}', NULL, 'Approve penambahan renstra!'),
(10, '2024-01-15 17:35:32.275395', '2024-01-15 17:35:32.275407', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"SOP, MOP, Manual Book dan setara\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-30T17:35:30.252Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":31,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":35,\\\"$s\\\":30,\\\"$ms\\\":252},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T17:35:30.252Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":0,\\\"$m\\\":35,\\\"$s\\\":30,\\\"$ms\\\":252}],\\\"mulai\\\":\\\"2024-01-31\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(11, '2024-01-15 17:36:06.373060', '2024-01-15 17:36:06.373083', 1, '/api/v1/renstra/renstraapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"13\"},\"body\":\"\"}', NULL, 'Approve penambahan renstra!'),
(12, '2024-01-15 19:31:39.982682', '2024-01-15 19:31:39.982689', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(13, '2024-01-15 19:47:05.357753', '2024-01-15 19:47:05.357776', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":2,\\\"nama\\\":\\\"Kajian Akademis Kelembagaan\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-15T19:47:03.041Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":2,\\\"$m\\\":47,\\\"$s\\\":3,\\\"$ms\\\":41},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T19:47:03.041Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":2,\\\"$m\\\":47,\\\"$s\\\":3,\\\"$ms\\\":41}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(14, '2024-01-15 19:47:14.957897', '2024-01-15 19:47:14.957922', 1, '/api/v1/renstra/renstraapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"15\"},\"body\":\"\"}', NULL, 'Approve penambahan renstra!'),
(15, '2024-01-15 19:51:44.038561', '2024-01-15 19:51:44.038585', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":2,\\\"nama\\\":\\\"Kajian baru untuk terkait perpres penyelenggaraan PDN (RKA 2024)\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-08T19:51:41.217Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":9,\\\"$W\\\":2,\\\"$H\\\":2,\\\"$m\\\":51,\\\"$s\\\":41,\\\"$ms\\\":217},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T19:51:41.217Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":2,\\\"$m\\\":51,\\\"$s\\\":41,\\\"$ms\\\":217}],\\\"mulai\\\":\\\"2024-01-09\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(16, '2024-01-15 19:57:43.337034', '2024-01-15 19:57:43.337064', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"Risk Management & BIA PDN Cikarang\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-15T19:57:36.849Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":2,\\\"$m\\\":57,\\\"$s\\\":36,\\\"$ms\\\":849},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-09-19T19:57:36.849Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":8,\\\"$D\\\":20,\\\"$W\\\":5,\\\"$H\\\":2,\\\"$m\\\":57,\\\"$s\\\":36,\\\"$ms\\\":849}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-09-20\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(17, '2024-01-15 19:59:53.207464', '2024-01-15 19:59:53.207487', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"Risk Management & BIA PDN Cikarang\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-08T19:59:51.086Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":9,\\\"$W\\\":2,\\\"$H\\\":2,\\\"$m\\\":59,\\\"$s\\\":51,\\\"$ms\\\":86},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-15T19:59:51.086Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":16,\\\"$W\\\":5,\\\"$H\\\":2,\\\"$m\\\":59,\\\"$s\\\":51,\\\"$ms\\\":86}],\\\"mulai\\\":\\\"2024-01-09\\\",\\\"selesai\\\":\\\"2024-02-16\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(18, '2024-01-15 20:00:14.077497', '2024-01-15 20:00:14.077573', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"Administrasi pelaksaan Loan Prancis untuk PDN Cikarang\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-08T20:00:11.928Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":9,\\\"$W\\\":2,\\\"$H\\\":3,\\\"$m\\\":0,\\\"$s\\\":11,\\\"$ms\\\":928},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T20:00:11.928Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":3,\\\"$m\\\":0,\\\"$s\\\":11,\\\"$ms\\\":928}],\\\"mulai\\\":\\\"2024-01-09\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(19, '2024-01-15 20:00:27.482984', '2024-01-15 20:00:27.483006', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"Monev Tata Kelola\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-15T20:00:25.473Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":3,\\\"$m\\\":0,\\\"$s\\\":25,\\\"$ms\\\":473},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-20T20:00:25.473Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":21,\\\"$W\\\":3,\\\"$H\\\":3,\\\"$m\\\":0,\\\"$s\\\":25,\\\"$ms\\\":473}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-21\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(20, '2024-01-15 20:00:47.558239', '2024-01-15 20:00:47.558263', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"Rantai Suplai\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-15T20:00:45.395Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":3,\\\"$m\\\":0,\\\"$s\\\":45,\\\"$ms\\\":395},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-20T20:00:45.395Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":21,\\\"$W\\\":3,\\\"$H\\\":3,\\\"$m\\\":0,\\\"$s\\\":45,\\\"$ms\\\":395}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-21\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(21, '2024-01-15 20:01:11.691723', '2024-01-15 20:01:11.691753', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":6,\\\"parent_id\\\":5,\\\"nama\\\":\\\"Pembuatan Peraturan / Kebijakan internal Ditjen Aptika\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-01T20:01:09.656Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":2,\\\"$W\\\":2,\\\"$H\\\":3,\\\"$m\\\":1,\\\"$s\\\":9,\\\"$ms\\\":656},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T20:01:09.656Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":3,\\\"$m\\\":1,\\\"$s\\\":9,\\\"$ms\\\":656}],\\\"mulai\\\":\\\"2024-01-02\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(22, '2024-01-16 04:34:27.426145', '2024-01-16 04:34:27.426162', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"Lengkapnya Peraturan Terkait PDN Cikarang\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-16T04:34:25.070Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":11,\\\"$m\\\":34,\\\"$s\\\":25,\\\"$ms\\\":70},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-27T04:34:25.070Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":27,\\\"$W\\\":2,\\\"$H\\\":11,\\\"$m\\\":34,\\\"$s\\\":25,\\\"$ms\\\":70}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-27\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(23, '2024-01-16 04:35:10.442840', '2024-01-16 04:35:10.442865', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"0\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(24, '2024-01-16 04:40:05.938925', '2024-01-16 04:40:05.938931', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(25, '2024-01-16 04:40:05.938244', '2024-01-16 04:40:05.938258', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(26, '2024-01-16 04:40:05.940922', '2024-01-16 04:40:05.940943', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(27, '2024-01-16 04:40:05.942564', '2024-01-16 04:40:05.942573', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(28, '2024-01-16 04:40:05.942090', '2024-01-16 04:40:05.942100', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(29, '2024-01-16 04:40:06.005556', '2024-01-16 04:40:06.005566', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(30, '2024-01-16 04:40:06.007601', '2024-01-16 04:40:06.007610', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(31, '2024-01-16 04:40:06.008146', '2024-01-16 04:40:06.008157', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(32, '2024-01-16 04:40:06.009027', '2024-01-16 04:40:06.009033', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(33, '2024-01-16 04:40:06.008753', '2024-01-16 04:40:06.008761', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(34, '2024-01-16 04:42:34.132224', '2024-01-16 04:42:34.132266', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(35, '2024-01-16 04:42:53.815505', '2024-01-16 04:42:53.815531', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(36, '2024-01-16 04:43:18.794514', '2024-01-16 04:43:18.794732', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(37, '2024-01-16 04:44:11.360458', '2024-01-16 04:44:11.360512', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(38, '2024-01-16 04:46:07.841648', '2024-01-16 04:46:07.841659', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(39, '2024-01-16 04:48:12.149117', '2024-01-16 04:48:12.149125', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(40, '2024-01-16 04:51:33.309414', '2024-01-16 04:51:33.309427', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(41, '2024-01-16 04:52:14.186415', '2024-01-16 04:52:14.186434', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"asf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-24T04:52:12.325Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":24,\\\"$W\\\":3,\\\"$H\\\":11,\\\"$m\\\":52,\\\"$s\\\":12,\\\"$ms\\\":325},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-21T04:52:12.325Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":21,\\\"$W\\\":3,\\\"$H\\\":11,\\\"$m\\\":52,\\\"$s\\\":12,\\\"$ms\\\":325}],\\\"mulai\\\":\\\"2024-01-24\\\",\\\"selesai\\\":\\\"2024-02-21\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(42, '2024-01-16 04:52:51.627296', '2024-01-16 04:52:51.627321', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"asdfasdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-31T04:52:49.142Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":31,\\\"$W\\\":3,\\\"$H\\\":11,\\\"$m\\\":52,\\\"$s\\\":49,\\\"$ms\\\":142},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T04:52:49.142Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":11,\\\"$m\\\":52,\\\"$s\\\":49,\\\"$ms\\\":142}],\\\"mulai\\\":\\\"2024-01-31\\\",\\\"selesai\\\":\\\"2024-02-28\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(43, '2024-01-16 04:53:18.468733', '2024-01-16 04:53:18.468747', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"23\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(44, '2024-01-16 04:53:58.063311', '2024-01-16 04:53:58.063322', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"23\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(45, '2024-01-16 04:54:39.287008', '2024-01-16 04:54:39.287015', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"23\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(46, '2024-01-16 04:54:46.179744', '2024-01-16 04:54:46.180770', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"22\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(47, '2024-01-16 04:55:23.332560', '2024-01-16 04:55:23.332606', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"ms_utama\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-02-26\\\",\\\"2024-08-28\\\"],\\\"mulai\\\":\\\"2024-02-26\\\",\\\"selesai\\\":\\\"2024-08-28\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(48, '2024-01-16 04:55:58.570544', '2024-01-16 04:55:58.570568', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"ms_utama\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-02-14\\\",\\\"2024-08-26\\\"],\\\"mulai\\\":\\\"2024-02-14\\\",\\\"selesai\\\":\\\"2024-08-26\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(49, '2024-01-16 04:56:24.613910', '2024-01-16 04:56:24.613935', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"ms_utama\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan ss\\\",\\\"progres\\\":0,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-15T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-08-13T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":7,\\\"$D\\\":14,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-08-14\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(50, '2024-01-16 04:59:31.857514', '2024-01-16 04:59:31.857528', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(51, '2024-01-16 04:59:37.277968', '2024-01-16 04:59:37.277978', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(52, '2024-01-16 05:09:39.635933', '2024-01-16 05:09:39.635953', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"Pembuatan Peraturan / Kebijakan internal Ditjen Aptika\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-16T05:09:37.268Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":12,\\\"$m\\\":9,\\\"$s\\\":37,\\\"$ms\\\":268},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-14T05:09:37.268Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":14,\\\"$W\\\":3,\\\"$H\\\":12,\\\"$m\\\":9,\\\"$s\\\":37,\\\"$ms\\\":268}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-14\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(53, '2024-01-16 05:20:18.324995', '2024-01-16 05:20:18.325018', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-07-15\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-07-15\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(54, '2024-01-16 05:20:39.745884', '2024-01-16 05:20:39.745916', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-07-31\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-07-31\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(55, '2024-01-16 05:22:30.169748', '2024-01-16 05:22:30.169767', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-07-31\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-07-31\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(56, '2024-01-16 05:27:19.634024', '2024-01-16 05:27:19.634041', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-07-26\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-07-26\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(57, '2024-01-16 05:27:45.308641', '2024-01-16 05:27:45.308665', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-07-31\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-07-31\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(58, '2024-01-16 05:31:57.207593', '2024-01-16 05:31:57.207622', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-07-10\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-07-10\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(59, '2024-01-16 05:33:40.165711', '2024-01-16 05:33:40.165715', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-07-31\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-07-31\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(60, '2024-01-16 05:35:21.529575', '2024-01-16 05:35:21.529591', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-07-31\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-07-31\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(61, '2024-01-16 05:37:14.499637', '2024-01-16 05:37:14.499654', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-08-25\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-08-25\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(62, '2024-01-16 05:40:42.893916', '2024-01-16 05:40:42.893937', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-07-03\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-07-03\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(63, '2024-01-16 05:41:35.401766', '2024-01-16 05:41:35.401790', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-07-05\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-07-05\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(64, '2024-01-16 05:45:57.599389', '2024-01-16 05:45:57.599646', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"id\\\":27,\\\"parent_id\\\":1,\\\"nomor\\\":\\\"1.1\\\",\\\"nama\\\":\\\"Pembuatan Peraturan / Kebijakan internal Ditjen Aptika 2\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-01-02\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-01-02\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(65, '2024-01-16 05:48:32.698651', '2024-01-16 05:48:32.698675', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":27,\\\"nama\\\":\\\"adsf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-16T05:47:24.790Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":12,\\\"$m\\\":47,\\\"$s\\\":24,\\\"$ms\\\":790},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-29T05:47:24.790Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":12,\\\"$m\\\":47,\\\"$s\\\":24,\\\"$ms\\\":790}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(66, '2024-01-16 05:48:43.963763', '2024-01-16 05:48:43.963787', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"id\\\":38,\\\"parent_id\\\":27,\\\"nomor\\\":\\\"1.1.1\\\",\\\"nama\\\":\\\"asdfasdfasdf\\\",\\\"progres\\\":0,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-15T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(67, '2024-01-16 05:48:52.168088', '2024-01-16 05:48:52.168120', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"id\\\":38,\\\"parent_id\\\":27,\\\"nomor\\\":\\\"1.1.1\\\",\\\"nama\\\":\\\"asdfasdfasdf\\\",\\\"progres\\\":0,\\\"tanggal\\\":[\\\"2024-01-01\\\",\\\"2024-01-03\\\"],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-01-03\\\"}\"}', NULL, 'Perubahan renstra pending!'),
(68, '2024-01-16 05:49:07.610487', '2024-01-16 05:49:07.610521', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"38\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(69, '2024-01-16 05:49:42.154683', '2024-01-16 05:49:42.154715', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"renstra\\\":\\\"Dimensi Kebijakan\\\",\\\"id_pengguna\\\":\\\"Wahyu\\\",\\\"judul\\\":\\\"Buatkan kajian\\\",\\\"rencana\\\":\\\"terkait asdfasdfasdf.\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-16T05:49:39.350Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":12,\\\"$m\\\":49,\\\"$s\\\":39,\\\"$ms\\\":350},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-26T05:49:39.350Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":26,\\\"$W\\\":1,\\\"$H\\\":12,\\\"$m\\\":49,\\\"$s\\\":39,\\\"$ms\\\":350}],\\\"tanggal_mulai\\\":\\\"2024-01-16\\\",\\\"tanggal_selesai\\\":\\\"2024-02-26\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(70, '2024-01-16 05:50:09.128527', '2024-01-16 05:50:09.128554', 1, '/api/v1/profile_proyek/profile_proyek', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":\\\"\\\",\\\"nama_kegiatan\\\":\\\"Konsultansi Kajian Kebijakan ...\\\",\\\"lokasi\\\":\\\"asdf\\\",\\\"nilai\\\":\\\"23.4252\\\",\\\"no_surat_perjanjian\\\":\\\"4asdf\\\",\\\"penyedia\\\":\\\"asdfasdf\\\",\\\"kategori\\\":\\\"Pengawas\\\",\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-16T05:50:06.420Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":12,\\\"$m\\\":50,\\\"$s\\\":6,\\\"$ms\\\":420},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-26T05:50:06.420Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":26,\\\"$W\\\":1,\\\"$H\\\":12,\\\"$m\\\":50,\\\"$s\\\":6,\\\"$ms\\\":420}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-26\\\",\\\"lampiran\\\":\\\"\\\",\\\"nilai_pekerjaan\\\":\\\"234252\\\",\\\"id_kegiatan_induk\\\":\\\"-\\\",\\\"adendum\\\":0}\"}', NULL, 'Penambahan profil proyek pending!'),
(71, '2024-01-16 06:40:40.464041', '2024-01-16 06:40:40.464068', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":6,\\\"parent_id\\\":7,\\\"nama\\\":\\\"Pembuatan FOC\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-16T06:40:36.725Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":13,\\\"$m\\\":40,\\\"$s\\\":36,\\\"$ms\\\":725},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-27T06:40:36.725Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":27,\\\"$W\\\":2,\\\"$H\\\":13,\\\"$m\\\":40,\\\"$s\\\":36,\\\"$ms\\\":725}],\\\"mulai\\\":\\\"2024-01-16\\\",\\\"selesai\\\":\\\"2024-02-27\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(72, '2024-01-16 07:06:22.573348', '2024-01-16 07:06:22.573373', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"1\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(73, '2024-01-16 08:20:06.133106', '2024-01-16 08:20:06.133128', 1, '/api/v1/profile_proyek/profile_proyekapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"1\"},\"body\":\"\"}', NULL, 'Approve penambahan profile proyek!'),
(74, '2024-01-16 09:34:25.621511', '2024-01-16 09:34:25.621535', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(75, '2024-01-26 10:15:28.333180', '2024-01-26 10:15:28.333187', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(76, '2024-01-26 11:33:13.473939', '2024-01-26 11:33:13.473946', 15, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"rbwahyu4\\\",\\\"password\\\":\\\"rahasia4\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(77, '2024-01-26 11:39:15.147148', '2024-01-26 11:39:15.147167', 16, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"username1\\\",\\\"password\\\":\\\"password1\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(78, '2024-01-26 11:43:54.463291', '2024-01-26 11:43:54.463298', 15, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"rbwahyu4\\\",\\\"password\\\":\\\"rahasia4\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(79, '2024-01-26 13:07:50.373388', '2024-01-26 13:07:50.373407', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(80, '2024-01-26 13:08:05.970386', '2024-01-26 13:08:05.970408', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(81, '2024-01-26 13:14:45.305680', '2024-01-26 13:14:45.305695', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(82, '2024-01-26 13:29:29.558666', '2024-01-26 13:29:29.558687', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":21,\\\"parent_id\\\":17,\\\"nama\\\":\\\"Contoh workplan kebijakan\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-01T13:29:26.968Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":1,\\\"$W\\\":1,\\\"$H\\\":20,\\\"$m\\\":29,\\\"$s\\\":26,\\\"$ms\\\":968},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-20T13:29:26.968Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":20,\\\"$W\\\":2,\\\"$H\\\":20,\\\"$m\\\":29,\\\"$s\\\":26,\\\"$ms\\\":968}],\\\"mulai\\\":\\\"2024-01-01\\\",\\\"selesai\\\":\\\"2024-02-20\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(83, '2024-01-26 15:58:28.406032', '2024-01-26 15:58:28.406057', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":21,\\\"id_pengguna\\\":\\\"susilawati\\\",\\\"judul\\\":\\\"Tugas 1\\\",\\\"rencana\\\":\\\"asdf\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-30T15:58:25.466Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":30,\\\"$W\\\":2,\\\"$H\\\":22,\\\"$m\\\":58,\\\"$s\\\":25,\\\"$ms\\\":466},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-22T15:58:25.466Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":22,\\\"$W\\\":4,\\\"$H\\\":22,\\\"$m\\\":58,\\\"$s\\\":25,\\\"$ms\\\":466}],\\\"tanggal_mulai\\\":\\\"2024-01-30\\\",\\\"tanggal_selesai\\\":\\\"2024-02-22\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(84, '2024-01-26 16:04:25.054124', '2024-01-26 16:04:25.054149', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(85, '2024-01-26 16:04:45.591017', '2024-01-26 16:04:45.591034', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(86, '2024-01-26 16:08:11.421277', '2024-01-26 16:08:11.421300', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":9,\\\"id_pengguna\\\":\\\"zulfikardahlan Tenaga Ahli Rantai Suplai Senior\\\",\\\"judul\\\":\\\"sadfas\\\",\\\"rencana\\\":\\\"asdf\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-30T16:08:08.588Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":30,\\\"$W\\\":2,\\\"$H\\\":23,\\\"$m\\\":8,\\\"$s\\\":8,\\\"$ms\\\":588},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-29T16:08:08.588Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":23,\\\"$m\\\":8,\\\"$s\\\":8,\\\"$ms\\\":588}],\\\"tanggal_mulai\\\":\\\"2024-01-30\\\",\\\"tanggal_selesai\\\":\\\"2024-02-29\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(87, '2024-01-26 16:14:11.852214', '2024-01-26 16:14:11.852237', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":1,\\\"id_pengguna\\\":\\\"totowidyanto\\\",\\\"judul\\\":\\\"asdfas2\\\",\\\"rencana\\\":\\\"asdfa\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-26T16:14:09.525Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":26,\\\"$W\\\":5,\\\"$H\\\":23,\\\"$m\\\":14,\\\"$s\\\":9,\\\"$ms\\\":525},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-29T16:14:09.525Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":23,\\\"$m\\\":14,\\\"$s\\\":9,\\\"$ms\\\":525}],\\\"tanggal_mulai\\\":\\\"2024-01-26\\\",\\\"tanggal_selesai\\\":\\\"2024-02-29\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(88, '2024-01-26 16:14:26.439970', '2024-01-26 16:14:26.439994', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"5\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(89, '2024-01-26 16:14:28.441064', '2024-01-26 16:14:28.441093', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"4\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(90, '2024-01-26 16:14:29.876345', '2024-01-26 16:14:29.876369', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"3\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!');
INSERT INTO `access_log` (`id`, `create_time`, `update_time`, `user_id`, `target_url`, `user_agent`, `request_params`, `ip`, `note`) VALUES
(91, '2024-01-26 16:15:24.247425', '2024-01-26 16:15:24.247449', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":5,\\\"id_pengguna\\\":\\\"25\\\",\\\"judul\\\":\\\"asdfasdf\\\",\\\"rencana\\\":\\\"asdfasdf\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-31T16:15:21.381Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":31,\\\"$W\\\":3,\\\"$H\\\":23,\\\"$m\\\":15,\\\"$s\\\":21,\\\"$ms\\\":381},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-29T16:15:21.381Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":23,\\\"$m\\\":15,\\\"$s\\\":21,\\\"$ms\\\":381}],\\\"tanggal_mulai\\\":\\\"2024-01-31\\\",\\\"tanggal_selesai\\\":\\\"2024-02-29\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(92, '2024-01-26 16:15:34.658954', '2024-01-26 16:15:34.658981', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"9\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(93, '2024-01-26 16:18:04.178792', '2024-01-26 16:18:04.178813', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":5,\\\"id_pengguna\\\":\\\"27\\\",\\\"judul\\\":\\\"asdfasdf\\\",\\\"rencana\\\":\\\"asdfa\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-25T16:18:01.776Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":25,\\\"$W\\\":4,\\\"$H\\\":23,\\\"$m\\\":18,\\\"$s\\\":1,\\\"$ms\\\":776},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-29T16:18:01.776Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":23,\\\"$m\\\":18,\\\"$s\\\":1,\\\"$ms\\\":776}],\\\"tanggal_mulai\\\":\\\"2024-01-25\\\",\\\"tanggal_selesai\\\":\\\"2024-02-29\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(94, '2024-01-26 16:19:58.023117', '2024-01-26 16:19:58.023171', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"11\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(95, '2024-01-26 17:14:58.723463', '2024-01-26 17:14:58.723472', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(96, '2024-01-26 18:29:09.681244', '2024-01-26 18:29:09.681254', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"1\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(97, '2024-01-26 18:29:27.022276', '2024-01-26 18:29:27.022304', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(98, '2024-01-26 18:32:54.929573', '2024-01-26 18:32:54.929605', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(99, '2024-01-26 18:34:39.605612', '2024-01-26 18:34:39.605644', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"21\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(100, '2024-01-26 18:36:50.324985', '2024-01-26 18:36:50.325017', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"2\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(101, '2024-01-26 18:37:04.204310', '2024-01-26 18:37:04.204334', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"1\"},\"body\":\"\"}', NULL, 'Delete renstra pending!'),
(102, '2024-01-26 19:24:17.151646', '2024-01-26 19:24:17.151663', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":21,\\\"nama\\\":\\\"awesfr\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-10T19:24:14.287Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":11,\\\"$W\\\":4,\\\"$H\\\":2,\\\"$m\\\":24,\\\"$s\\\":14,\\\"$ms\\\":287},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T19:24:14.287Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":2,\\\"$m\\\":24,\\\"$s\\\":14,\\\"$ms\\\":287}],\\\"mulai\\\":\\\"2024-01-11\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(103, '2024-01-26 19:39:05.280079', '2024-01-26 19:39:05.280099', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":2,\\\"nama\\\":\\\"sdfgsdfgsdfgsdfg\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-26T19:39:02.504Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":27,\\\"$W\\\":6,\\\"$H\\\":2,\\\"$m\\\":39,\\\"$s\\\":2,\\\"$ms\\\":504},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-23T19:39:02.504Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":24,\\\"$W\\\":6,\\\"$H\\\":2,\\\"$m\\\":39,\\\"$s\\\":2,\\\"$ms\\\":504}],\\\"mulai\\\":\\\"2024-01-27\\\",\\\"selesai\\\":\\\"2024-02-24\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(104, '2024-01-27 19:05:29.842442', '2024-01-27 19:05:29.842452', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(105, '2024-01-27 19:56:30.222678', '2024-01-27 19:56:30.222694', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"Pembuatan Peraturan / Kebijakan internal Ditjen Aptika\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T19:56:21.254Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":2,\\\"$m\\\":56,\\\"$s\\\":21,\\\"$ms\\\":254},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2025-01-30T19:56:21.254Z\\\",\\\"$x\\\":{},\\\"$y\\\":2025,\\\"$M\\\":0,\\\"$D\\\":31,\\\"$W\\\":5,\\\"$H\\\":2,\\\"$m\\\":56,\\\"$s\\\":21,\\\"$ms\\\":254}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2025-01-31\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(106, '2024-01-27 20:02:17.877457', '2024-01-27 20:02:17.877482', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":5,\\\"nama\\\":\\\"Penyiapan Kepmen penyelenggaraan PDN\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T20:02:15.433Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":29,\\\"$W\\\":1,\\\"$H\\\":3,\\\"$m\\\":2,\\\"$s\\\":15,\\\"$ms\\\":433},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T20:02:15.433Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":3,\\\"$m\\\":2,\\\"$s\\\":15,\\\"$ms\\\":433}],\\\"mulai\\\":\\\"2024-01-29\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(107, '2024-01-27 20:50:32.256936', '2024-01-27 20:50:32.256966', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":6,\\\"parent_id\\\":6,\\\"nama\\\":\\\"Pembuatan Surat Pengantar\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T20:50:29.711Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":3,\\\"$m\\\":50,\\\"$s\\\":29,\\\"$ms\\\":711},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-25T20:50:29.711Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":26,\\\"$W\\\":1,\\\"$H\\\":3,\\\"$m\\\":50,\\\"$s\\\":29,\\\"$ms\\\":711}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-26\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(108, '2024-01-27 20:52:21.095137', '2024-01-27 20:52:21.095160', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":6,\\\"parent_id\\\":6,\\\"nama\\\":\\\"Pembuatan Dokumen 2\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T20:52:18.975Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":3,\\\"$m\\\":52,\\\"$s\\\":18,\\\"$ms\\\":975},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-27T20:52:18.975Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":3,\\\"$m\\\":52,\\\"$s\\\":18,\\\"$ms\\\":975}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-28\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(109, '2024-01-27 20:53:17.581276', '2024-01-27 20:53:17.581299', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"parent_id\\\":6,\\\"nama\\\":\\\"Pembuatan dokumen 3\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-29T20:53:15.724Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":30,\\\"$W\\\":2,\\\"$H\\\":3,\\\"$m\\\":53,\\\"$s\\\":15,\\\"$ms\\\":724},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T20:53:15.724Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":3,\\\"$m\\\":53,\\\"$s\\\":15,\\\"$ms\\\":724}],\\\"mulai\\\":\\\"2024-01-30\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(110, '2024-01-27 20:55:31.395794', '2024-01-27 20:55:31.395811', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":2,\\\"nama\\\":\\\"asdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-29T20:55:29.960Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":30,\\\"$W\\\":2,\\\"$H\\\":3,\\\"$m\\\":55,\\\"$s\\\":29,\\\"$ms\\\":960},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-19T20:55:29.960Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":20,\\\"$W\\\":2,\\\"$H\\\":3,\\\"$m\\\":55,\\\"$s\\\":29,\\\"$ms\\\":960}],\\\"mulai\\\":\\\"2024-01-30\\\",\\\"selesai\\\":\\\"2024-02-20\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(111, '2024-01-27 20:55:40.798930', '2024-01-27 20:55:40.798955', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":10,\\\"nama\\\":\\\"asdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-24T20:55:38.949Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":25,\\\"$W\\\":4,\\\"$H\\\":3,\\\"$m\\\":55,\\\"$s\\\":38,\\\"$ms\\\":949},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T20:55:38.949Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":3,\\\"$m\\\":55,\\\"$s\\\":38,\\\"$ms\\\":949}],\\\"mulai\\\":\\\"2024-01-25\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(112, '2024-01-27 21:11:11.789770', '2024-01-27 21:11:11.789793', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":5,\\\"nama\\\":\\\"12 sadfasdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-30T21:11:09.783Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":31,\\\"$W\\\":3,\\\"$H\\\":4,\\\"$m\\\":11,\\\"$s\\\":9,\\\"$ms\\\":783},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-20T21:11:09.783Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":21,\\\"$W\\\":3,\\\"$H\\\":4,\\\"$m\\\":11,\\\"$s\\\":9,\\\"$ms\\\":783}],\\\"mulai\\\":\\\"2024-01-31\\\",\\\"selesai\\\":\\\"2024-02-21\\\"}\"}', NULL, 'Penambahan renstra pending!'),
(113, '2024-01-27 21:13:03.748619', '2024-01-27 21:13:03.748644', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"12 asdfasdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-22T21:13:01.768Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":23,\\\"$W\\\":2,\\\"$H\\\":4,\\\"$m\\\":13,\\\"$s\\\":1,\\\"$ms\\\":768},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T21:13:01.768Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":4,\\\"$m\\\":13,\\\"$s\\\":1,\\\"$ms\\\":768}],\\\"mulai\\\":\\\"2024-01-23\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(114, '2024-01-27 21:23:20.419276', '2024-01-27 21:23:20.419315', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"13\"},\"body\":\"\"}', NULL, 'Delete workplan pending!'),
(115, '2024-01-28 06:43:17.406824', '2024-01-28 06:43:17.406831', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(116, '2024-01-28 06:45:52.160990', '2024-01-28 06:45:52.161014', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":13,\\\"nama\\\":\\\"121 level ke tiga\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T06:45:50.288Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":13,\\\"$m\\\":45,\\\"$s\\\":50,\\\"$ms\\\":288},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-29T06:45:50.288Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":13,\\\"$m\\\":45,\\\"$s\\\":50,\\\"$ms\\\":288}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(117, '2024-01-28 07:42:35.748658', '2024-01-28 07:42:35.748690', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(118, '2024-01-28 08:22:52.141785', '2024-01-28 08:22:52.141811', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"5\"},\"body\":\"\"}', NULL, 'Delete workplan pending!'),
(119, '2024-01-28 08:26:08.465577', '2024-01-28 08:26:08.465602', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":6,\\\"id_pengguna\\\":\\\"25\\\",\\\"judul\\\":\\\"asdfasdf\\\",\\\"rencana\\\":\\\"asdf\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-23T08:26:06.097Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":23,\\\"$W\\\":2,\\\"$H\\\":15,\\\"$m\\\":26,\\\"$s\\\":6,\\\"$ms\\\":97},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-22T08:26:06.097Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":22,\\\"$W\\\":4,\\\"$H\\\":15,\\\"$m\\\":26,\\\"$s\\\":6,\\\"$ms\\\":97}],\\\"tanggal_mulai\\\":\\\"2024-01-23\\\",\\\"tanggal_selesai\\\":\\\"2024-02-22\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(120, '2024-01-28 08:47:01.857263', '2024-01-28 08:47:01.857284', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam dui tellus, vestibulum eget aliquet vitae, pellentesque ac lectus. Mauris et mauris leo. Aenean ullamcorper neque in malesuada lobortis. \\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-02T08:46:59.920Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":2,\\\"$W\\\":2,\\\"$H\\\":15,\\\"$m\\\":46,\\\"$s\\\":59,\\\"$ms\\\":920},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-23T08:46:59.920Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":23,\\\"$W\\\":5,\\\"$H\\\":15,\\\"$m\\\":46,\\\"$s\\\":59,\\\"$ms\\\":920}],\\\"mulai\\\":\\\"2024-01-02\\\",\\\"selesai\\\":\\\"2024-02-23\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(121, '2024-01-28 08:48:15.792221', '2024-01-28 08:48:15.792242', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":14,\\\"parent_id\\\":13,\\\"nomor\\\":\\\"1.2.1\\\",\\\"nama\\\":\\\"121 level ke tiga121 level ke tiga121 level ke tiga121 level ke tiga\\\",\\\"progres\\\":0,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-29\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(122, '2024-01-28 09:14:19.084254', '2024-01-28 09:14:19.084277', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"13\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(123, '2024-01-28 09:39:35.910827', '2024-01-28 09:39:35.910848', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(124, '2024-01-28 11:20:42.190476', '2024-01-28 11:20:42.190500', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(125, '2024-01-28 11:56:12.437150', '2024-01-28 11:56:12.437170', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"autoLogin\\\":true,\\\"mobile\\\":\\\"6281261849612\\\",\\\"captcha\\\":\\\"646787\\\"}\"}', NULL, 'Login the system through the mobile phone number!'),
(126, '2024-01-28 12:08:54.869666', '2024-01-28 12:08:54.869689', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":12,\\\"id_pengguna\\\":\\\"26\\\",\\\"judul\\\":\\\"asdf\\\",\\\"rencana\\\":\\\"asdf\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-30T12:08:51.991Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":30,\\\"$W\\\":2,\\\"$H\\\":19,\\\"$m\\\":8,\\\"$s\\\":51,\\\"$ms\\\":991},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-29T12:08:51.991Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":19,\\\"$m\\\":8,\\\"$s\\\":51,\\\"$ms\\\":991}],\\\"tanggal_mulai\\\":\\\"2024-01-30\\\",\\\"tanggal_selesai\\\":\\\"2024-02-29\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(127, '2024-01-28 12:14:51.451333', '2024-01-28 12:14:51.451356', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":4,\\\"id_pengguna\\\":\\\"27\\\",\\\"judul\\\":\\\"asdfasdf\\\",\\\"rencana\\\":\\\"asdfasdf\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-24T12:14:49.770Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":24,\\\"$W\\\":3,\\\"$H\\\":19,\\\"$m\\\":14,\\\"$s\\\":49,\\\"$ms\\\":770},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-22T12:14:49.770Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":22,\\\"$W\\\":4,\\\"$H\\\":19,\\\"$m\\\":14,\\\"$s\\\":49,\\\"$ms\\\":770}],\\\"tanggal_mulai\\\":\\\"2024-01-24\\\",\\\"tanggal_selesai\\\":\\\"2024-02-22\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(128, '2024-01-28 12:15:07.093481', '2024-01-28 12:15:07.093498', 1, '/api/v1/profile_proyek/profile_proyek', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":\\\"\\\",\\\"nama_kegiatan\\\":\\\"asdfasdf\\\",\\\"lokasi\\\":\\\"asdfasdf\\\",\\\"nilai\\\":\\\"2323\\\",\\\"no_surat_perjanjian\\\":\\\"asdf\\\",\\\"penyedia\\\":\\\"asdf\\\",\\\"kategori\\\":\\\"Integrasi (Pengawas & Perencana)\\\",\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-10T12:15:04.514Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":19,\\\"$m\\\":15,\\\"$s\\\":4,\\\"$ms\\\":514},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-21T12:15:04.514Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":21,\\\"$W\\\":3,\\\"$H\\\":19,\\\"$m\\\":15,\\\"$s\\\":4,\\\"$ms\\\":514}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-21\\\",\\\"lampiran\\\":\\\"\\\",\\\"nilai_pekerjaan\\\":\\\"2323\\\",\\\"id_kegiatan_induk\\\":\\\"-\\\",\\\"adendum\\\":0}\"}', NULL, 'Penambahan profil proyek pending!'),
(129, '2024-01-28 12:16:48.531310', '2024-01-28 12:16:48.531334', 1, '/api/v1/profile_proyek/profile_proyek', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":4,\\\"nama_kegiatan\\\":\\\"asdfa\\\",\\\"lokasi\\\":\\\"asdf\\\",\\\"nilai\\\":\\\"23.4223\\\",\\\"no_surat_perjanjian\\\":\\\"asdf\\\",\\\"penyedia\\\":\\\"asdf\\\",\\\"kategori\\\":\\\"Pengawas\\\",\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-23T12:16:45.853Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":23,\\\"$W\\\":2,\\\"$H\\\":19,\\\"$m\\\":16,\\\"$s\\\":45,\\\"$ms\\\":853},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-21T12:16:45.853Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":21,\\\"$W\\\":3,\\\"$H\\\":19,\\\"$m\\\":16,\\\"$s\\\":45,\\\"$ms\\\":853}],\\\"mulai\\\":\\\"2024-01-23\\\",\\\"selesai\\\":\\\"2024-02-21\\\",\\\"lampiran\\\":\\\"\\\",\\\"nilai_pekerjaan\\\":\\\"234223\\\",\\\"id_kegiatan_induk\\\":\\\"-\\\",\\\"adendum\\\":0}\"}', NULL, 'Penambahan profil proyek pending!'),
(130, '2024-01-28 12:17:25.969574', '2024-01-28 12:17:25.969598', 1, '/api/v1/profile_proyek/profile_proyek', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":4,\\\"nama_kegiatan\\\":\\\"asdfasdf\\\",\\\"lokasi\\\":\\\"asdf\\\",\\\"nilai\\\":\\\"234\\\",\\\"no_surat_perjanjian\\\":\\\"23asd\\\",\\\"penyedia\\\":\\\"asdf\\\",\\\"kategori\\\":\\\"Perencana\\\",\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-15T12:17:11.536Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":15,\\\"$W\\\":1,\\\"$H\\\":19,\\\"$m\\\":17,\\\"$s\\\":11,\\\"$ms\\\":536},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T12:17:11.536Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":19,\\\"$m\\\":17,\\\"$s\\\":11,\\\"$ms\\\":536}],\\\"mulai\\\":\\\"2024-01-15\\\",\\\"selesai\\\":\\\"2024-02-28\\\",\\\"lampiran\\\":\\\"\\\",\\\"nilai_pekerjaan\\\":\\\"234\\\",\\\"id_kegiatan_induk\\\":\\\"-\\\",\\\"adendum\\\":0}\"}', NULL, 'Penambahan profil proyek pending!'),
(131, '2024-01-28 12:33:53.762633', '2024-01-28 12:33:53.762655', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"16\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(132, '2024-01-28 12:33:55.358716', '2024-01-28 12:33:55.358742', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"15\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(133, '2024-01-28 12:54:32.720697', '2024-01-28 12:54:32.720710', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(134, '2024-01-28 12:56:03.014812', '2024-01-28 12:56:03.014830', 21, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"rbwahyu\\\",\\\"password\\\":\\\"rbwahyu\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(135, '2024-01-28 13:02:14.356061', '2024-01-28 13:02:14.356072', 21, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"rbwahyu\\\",\\\"password\\\":\\\"rbwahyu\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(136, '2024-01-28 13:06:33.170408', '2024-01-28 13:06:33.170425', 21, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"rbwahyu\\\",\\\"password\\\":\\\"rbwahyu\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(137, '2024-01-28 13:29:04.353568', '2024-01-28 13:29:04.353589', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(138, '2024-01-28 13:34:06.691248', '2024-01-28 13:34:06.691284', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(139, '2024-01-28 13:35:17.262127', '2024-01-28 13:35:17.262156', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":1,\\\"id_pengguna\\\":\\\"23\\\",\\\"judul\\\":\\\"Test TA\\\",\\\"rencana\\\":\\\"Test TA\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T13:35:11.407Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":20,\\\"$m\\\":35,\\\"$s\\\":11,\\\"$ms\\\":407},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-29T13:35:11.407Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":20,\\\"$m\\\":35,\\\"$s\\\":11,\\\"$ms\\\":407}],\\\"tanggal_mulai\\\":\\\"2024-01-28\\\",\\\"tanggal_selesai\\\":\\\"2024-02-29\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(140, '2024-01-28 13:40:18.833925', '2024-01-28 13:40:18.833956', 21, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"1\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(141, '2024-01-28 14:00:00.373415', '2024-01-28 14:00:00.373442', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":2,\\\"id_pengguna\\\":\\\"23\\\",\\\"judul\\\":\\\"Tugas baru\\\",\\\"rencana\\\":\\\"2asdasd\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-16T13:59:58.585Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":16,\\\"$W\\\":2,\\\"$H\\\":20,\\\"$m\\\":59,\\\"$s\\\":58,\\\"$ms\\\":585},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-13T13:59:58.585Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":13,\\\"$W\\\":2,\\\"$H\\\":20,\\\"$m\\\":59,\\\"$s\\\":58,\\\"$ms\\\":585}],\\\"tanggal_mulai\\\":\\\"2024-01-16\\\",\\\"tanggal_selesai\\\":\\\"2024-02-13\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(142, '2024-01-28 14:00:12.703556', '2024-01-28 14:00:12.703608', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"3\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(143, '2024-01-28 15:25:29.291082', '2024-01-28 15:25:29.291106', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"progres\\\":30,\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-28\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(144, '2024-01-28 15:26:08.858407', '2024-01-28 15:26:08.858457', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":20,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-28\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(145, '2024-01-28 15:32:54.878466', '2024-01-28 15:32:54.878486', 21, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"rbwahyu\\\",\\\"password\\\":\\\"rbwahyu\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(146, '2024-01-28 15:33:34.570698', '2024-01-28 15:33:34.570706', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(147, '2024-01-28 15:33:38.437598', '2024-01-28 15:33:38.437610', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(148, '2024-01-28 15:36:03.090555', '2024-01-28 15:36:03.090577', 1, '/api/v1/profile_proyek/profile_proyek', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":1,\\\"nama_kegiatan\\\":\\\"Test Proyek\\\",\\\"lokasi\\\":\\\"Padang\\\",\\\"nilai\\\":\\\"10.9000\\\",\\\"no_surat_perjanjian\\\":\\\"113\\\",\\\"penyedia\\\":\\\"Pete\\\",\\\"kategori\\\":\\\"Pelaksana\\\",\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T15:35:58.189Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":22,\\\"$m\\\":35,\\\"$s\\\":58,\\\"$ms\\\":189},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T15:35:58.189Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":22,\\\"$m\\\":35,\\\"$s\\\":58,\\\"$ms\\\":189}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-28\\\",\\\"lampiran\\\":\\\"\\\",\\\"nilai_pekerjaan\\\":\\\"109000\\\",\\\"id_kegiatan_induk\\\":\\\"-\\\",\\\"adendum\\\":0}\"}', NULL, 'Penambahan profil proyek pending!'),
(149, '2024-01-28 15:45:46.183525', '2024-01-28 15:45:46.183534', 1, '/api/v1/renstra/renstra', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"anak kebijakan\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T15:45:44.258Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":22,\\\"$m\\\":45,\\\"$s\\\":44,\\\"$ms\\\":258},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-20T15:45:44.258Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":20,\\\"$W\\\":2,\\\"$H\\\":22,\\\"$m\\\":45,\\\"$s\\\":44,\\\"$ms\\\":258}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-20\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(150, '2024-01-28 15:52:06.331451', '2024-01-28 15:52:06.331461', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(151, '2024-01-28 15:54:43.465203', '2024-01-28 15:54:43.465212', 21, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"rbwahyu\\\",\\\"password\\\":\\\"rbwahyu\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!'),
(152, '2024-01-28 15:54:45.200611', '2024-01-28 15:54:45.200637', 1, '/api/v1/profile_proyek/profile_proyek', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":1,\\\"nama_kegiatan\\\":\\\"Test Proyek\\\",\\\"lokasi\\\":\\\"Padang\\\",\\\"nilai\\\":\\\"124.0089\\\",\\\"no_surat_perjanjian\\\":\\\"231\\\",\\\"penyedia\\\":\\\"Pete\\\",\\\"kategori\\\":\\\"Pelaksana\\\",\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T15:54:40.678Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":22,\\\"$m\\\":54,\\\"$s\\\":40,\\\"$ms\\\":678},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T15:54:40.678Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":22,\\\"$m\\\":54,\\\"$s\\\":40,\\\"$ms\\\":678}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-28\\\",\\\"lampiran\\\":\\\"\\\",\\\"nilai_pekerjaan\\\":\\\"1240089\\\",\\\"id_kegiatan_induk\\\":\\\"-\\\",\\\"adendum\\\":0}\"}', NULL, 'Penambahan profil proyek pending!'),
(153, '2024-01-28 15:59:51.867651', '2024-01-28 15:59:51.867671', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":11,\\\"parent_id\\\":1,\\\"nomor\\\":\\\"1.1\\\",\\\"nama\\\":\\\"anak kebijakan\\\",\\\"progres\\\":45,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-19T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":20,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-20\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(154, '2024-01-28 16:01:03.448507', '2024-01-28 16:01:03.448516', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":2,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"2\\\",\\\"nama\\\":\\\"Dimensi Kelembagaan\\\",\\\"progres\\\":10,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-28\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(155, '2024-01-28 16:03:41.659796', '2024-01-28 16:03:41.659819', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":4,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"4\\\",\\\"nama\\\":\\\"Tata Kelola dan Manajemen Risiko\\\",\\\"progres\\\":99,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-28\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(156, '2024-01-28 16:05:55.516026', '2024-01-28 16:05:55.516056', 1, '/api/v1/profile_proyek/profile_proyek', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":1,\\\"nama_kegiatan\\\":\\\"Test Proyek\\\",\\\"lokasi\\\":\\\"Pdg\\\",\\\"nilai\\\":\\\"1.230.0009\\\",\\\"no_surat_perjanjian\\\":\\\"312\\\",\\\"penyedia\\\":\\\"Pete\\\",\\\"kategori\\\":\\\"Pelaksana\\\",\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T16:05:51.169Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":23,\\\"$m\\\":5,\\\"$s\\\":51,\\\"$ms\\\":169},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T16:05:51.169Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":23,\\\"$m\\\":5,\\\"$s\\\":51,\\\"$ms\\\":169}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-02-28\\\",\\\"lampiran\\\":\\\"\\\",\\\"nilai_pekerjaan\\\":\\\"12300009\\\",\\\"id_kegiatan_induk\\\":\\\"-\\\",\\\"adendum\\\":0}\"}', NULL, 'Penambahan profil proyek pending!'),
(157, '2024-01-28 16:09:01.135889', '2024-01-28 16:09:01.135898', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":15,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":33,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-09-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":8,\\\"$D\\\":28,\\\"$W\\\":6,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-09-28\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(158, '2024-01-28 16:16:50.587499', '2024-01-28 16:16:50.587520', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":16,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"2\\\",\\\"nama\\\":\\\"Dimensi Kelembagaan\\\",\\\"progres\\\":45,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-09-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":8,\\\"$D\\\":28,\\\"$W\\\":6,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-09-28\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(159, '2024-01-28 16:28:24.694725', '2024-01-28 16:28:24.694750', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":16,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"2\\\",\\\"nama\\\":\\\"Dimensi Kelembagaan\\\",\\\"progres\\\":46,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-09-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":8,\\\"$D\\\":28,\\\"$W\\\":6,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-09-28\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(160, '2024-01-28 16:36:26.751878', '2024-01-28 16:36:26.751903', 1, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":17,\\\"id_pengguna\\\":\\\"24\\\",\\\"judul\\\":\\\"LAksndlkamsd\\\",\\\"rencana\\\":\\\"LANSDLSANL\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-01T16:36:20.308Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":1,\\\"$W\\\":1,\\\"$H\\\":23,\\\"$m\\\":36,\\\"$s\\\":20,\\\"$ms\\\":308},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-24T16:36:20.308Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":24,\\\"$W\\\":3,\\\"$H\\\":23,\\\"$m\\\":36,\\\"$s\\\":20,\\\"$ms\\\":308}],\\\"tanggal_mulai\\\":\\\"2024-01-01\\\",\\\"tanggal_selesai\\\":\\\"2024-01-24\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(161, '2024-01-28 16:36:38.801595', '2024-01-28 16:36:38.801618', 1, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"5\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(162, '2024-01-28 16:39:28.761770', '2024-01-28 16:39:28.761778', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":1,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"1\\\",\\\"nama\\\":\\\"Dimensi Kebijakan\\\",\\\"progres\\\":11,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-08-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":7,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-08-28\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(163, '2024-01-28 16:44:28.944749', '2024-01-28 16:44:28.944775', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":2,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"2\\\",\\\"nama\\\":\\\"Dimensi Kelembagaan\\\",\\\"progres\\\":12,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-08-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":7,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-08-28\\\"}\"}', NULL, 'Perubahan workplan pending!');
INSERT INTO `access_log` (`id`, `create_time`, `update_time`, `user_id`, `target_url`, `user_agent`, `request_params`, `ip`, `note`) VALUES
(164, '2024-01-28 16:47:05.373555', '2024-01-28 16:47:05.373580', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":3,\\\"parent_id\\\":0,\\\"nomor\\\":\\\"3\\\",\\\"nama\\\":\\\"Dimensi Teknologi\\\",\\\"progres\\\":13,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":28,\\\"$W\\\":0,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-08-27T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":7,\\\"$D\\\":28,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-28\\\",\\\"selesai\\\":\\\"2024-08-28\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(165, '2024-01-28 16:59:36.714228', '2024-01-28 16:59:36.714278', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"11 asdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-10T16:58:19.866Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":23,\\\"$m\\\":58,\\\"$s\\\":19,\\\"$ms\\\":866},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-03-01T16:58:19.866Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":2,\\\"$D\\\":1,\\\"$W\\\":5,\\\"$H\\\":23,\\\"$m\\\":58,\\\"$s\\\":19,\\\"$ms\\\":866}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-03-01\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(166, '2024-01-28 16:59:36.726381', '2024-01-28 16:59:36.726407', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"11 asdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-10T16:58:19.866Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":23,\\\"$m\\\":58,\\\"$s\\\":19,\\\"$ms\\\":866},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-03-01T16:58:19.866Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":2,\\\"$D\\\":1,\\\"$W\\\":5,\\\"$H\\\":23,\\\"$m\\\":58,\\\"$s\\\":19,\\\"$ms\\\":866}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-03-01\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(167, '2024-01-28 17:00:37.224755', '2024-01-28 17:00:37.224779', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"41 asdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-18T17:00:35.687Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":19,\\\"$W\\\":5,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":35,\\\"$ms\\\":687},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-21T17:00:35.687Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":22,\\\"$W\\\":4,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":35,\\\"$ms\\\":687}],\\\"mulai\\\":\\\"2024-01-19\\\",\\\"selesai\\\":\\\"2024-02-22\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(168, '2024-01-28 17:00:37.233452', '2024-01-28 17:00:37.233469', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"41 asdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-18T17:00:35.687Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":19,\\\"$W\\\":5,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":35,\\\"$ms\\\":687},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-21T17:00:35.687Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":22,\\\"$W\\\":4,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":35,\\\"$ms\\\":687}],\\\"mulai\\\":\\\"2024-01-19\\\",\\\"selesai\\\":\\\"2024-02-22\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(169, '2024-01-28 17:06:21.528699', '2024-01-28 17:06:21.528720', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":2,\\\"nama\\\":\\\"2.1 basdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-02T17:06:19.751Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":3,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":6,\\\"$s\\\":19,\\\"$ms\\\":751},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-04T17:06:19.751Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":5,\\\"$W\\\":1,\\\"$H\\\":0,\\\"$m\\\":6,\\\"$s\\\":19,\\\"$ms\\\":751}],\\\"mulai\\\":\\\"2024-01-03\\\",\\\"selesai\\\":\\\"2024-02-05\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(170, '2024-01-28 17:06:21.533262', '2024-01-28 17:06:21.533274', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":2,\\\"nama\\\":\\\"2.1 basdf\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-02T17:06:19.751Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":3,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":6,\\\"$s\\\":19,\\\"$ms\\\":751},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-04T17:06:19.751Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":5,\\\"$W\\\":1,\\\"$H\\\":0,\\\"$m\\\":6,\\\"$s\\\":19,\\\"$ms\\\":751}],\\\"mulai\\\":\\\"2024-01-03\\\",\\\"selesai\\\":\\\"2024-02-05\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(171, '2024-01-28 17:13:20.966989', '2024-01-28 17:13:20.966999', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"1.1 \\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:12:19.040Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":12,\\\"$s\\\":19,\\\"$ms\\\":40},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-14T17:12:19.040Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":15,\\\"$W\\\":4,\\\"$H\\\":0,\\\"$m\\\":12,\\\"$s\\\":19,\\\"$ms\\\":40}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-15\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(172, '2024-01-28 17:13:20.973738', '2024-01-28 17:13:20.973753', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"1.1 \\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:12:19.040Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":12,\\\"$s\\\":19,\\\"$ms\\\":40},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-14T17:12:19.040Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":15,\\\"$W\\\":4,\\\"$H\\\":0,\\\"$m\\\":12,\\\"$s\\\":19,\\\"$ms\\\":40}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-15\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(173, '2024-01-28 17:15:11.870625', '2024-01-28 17:15:11.870643', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":2,\\\"nama\\\":\\\"21 AS\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:15:10.077Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":15,\\\"$s\\\":10,\\\"$ms\\\":77},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-26T17:15:10.077Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":27,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":15,\\\"$s\\\":10,\\\"$ms\\\":77}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-27\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(174, '2024-01-28 17:15:11.877520', '2024-01-28 17:15:11.877533', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":2,\\\"nama\\\":\\\"21 AS\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:15:10.077Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":15,\\\"$s\\\":10,\\\"$ms\\\":77},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-26T17:15:10.077Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":27,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":15,\\\"$s\\\":10,\\\"$ms\\\":77}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-27\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(175, '2024-01-28 17:19:10.354806', '2024-01-28 17:19:10.354840', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":8,\\\"parent_id\\\":2,\\\"nomor\\\":\\\"2.1\\\",\\\"nama\\\":\\\"21 ASasdfasdf\\\",\\\"progres\\\":0,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-26T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":27,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-27\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(176, '2024-01-28 17:22:15.132354', '2024-01-28 17:22:15.132366', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":3,\\\"nama\\\":\\\"31\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-23T17:22:13.344Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":24,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":22,\\\"$s\\\":13,\\\"$ms\\\":344},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-13T17:22:13.344Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":14,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":22,\\\"$s\\\":13,\\\"$ms\\\":344}],\\\"mulai\\\":\\\"2024-01-24\\\",\\\"selesai\\\":\\\"2024-02-14\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(177, '2024-01-28 17:22:15.140899', '2024-01-28 17:22:15.140917', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":3,\\\"nama\\\":\\\"31\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-23T17:22:13.344Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":24,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":22,\\\"$s\\\":13,\\\"$ms\\\":344},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-13T17:22:13.344Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":14,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":22,\\\"$s\\\":13,\\\"$ms\\\":344}],\\\"mulai\\\":\\\"2024-01-24\\\",\\\"selesai\\\":\\\"2024-02-14\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(178, '2024-01-28 17:22:25.805726', '2024-01-28 17:22:25.805738', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":11,\\\"parent_id\\\":3,\\\"nomor\\\":\\\"3.1\\\",\\\"nama\\\":\\\"31\\\",\\\"progres\\\":31,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-23T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":24,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-13T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":14,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-24\\\",\\\"selesai\\\":\\\"2024-02-14\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(179, '2024-01-28 17:22:45.692059', '2024-01-28 17:22:45.692079', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":11,\\\"parent_id\\\":3,\\\"nomor\\\":\\\"3.1\\\",\\\"nama\\\":\\\"31\\\",\\\"progres\\\":31,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-23T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":24,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-13T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":14,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-24\\\",\\\"selesai\\\":\\\"2024-02-14\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(180, '2024-01-28 17:23:26.437576', '2024-01-28 17:23:26.437606', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"41\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-01T17:23:24.592Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":2,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":23,\\\"$s\\\":24,\\\"$ms\\\":592},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-19T17:23:24.592Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":20,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":23,\\\"$s\\\":24,\\\"$ms\\\":592}],\\\"mulai\\\":\\\"2024-01-02\\\",\\\"selesai\\\":\\\"2024-02-20\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(181, '2024-01-28 17:23:26.447585', '2024-01-28 17:23:26.447601', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"41\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-01T17:23:24.592Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":2,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":23,\\\"$s\\\":24,\\\"$ms\\\":592},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-19T17:23:24.592Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":20,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":23,\\\"$s\\\":24,\\\"$ms\\\":592}],\\\"mulai\\\":\\\"2024-01-02\\\",\\\"selesai\\\":\\\"2024-02-20\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(182, '2024-01-28 17:23:34.191477', '2024-01-28 17:23:34.191605', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":15,\\\"parent_id\\\":4,\\\"nomor\\\":\\\"4.1\\\",\\\"nama\\\":\\\"41\\\",\\\"progres\\\":41,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-01T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":2,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-19T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":20,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-02\\\",\\\"selesai\\\":\\\"2024-02-20\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(183, '2024-01-28 17:29:56.167516', '2024-01-28 17:29:56.167536', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":6,\\\"parent_id\\\":17,\\\"nama\\\":\\\"11\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:29:54.459Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":29,\\\"$s\\\":54,\\\"$ms\\\":459},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-12T17:29:54.459Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":13,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":29,\\\"$s\\\":54,\\\"$ms\\\":459}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-13\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(184, '2024-01-28 17:29:56.180984', '2024-01-28 17:29:56.181133', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":6,\\\"parent_id\\\":17,\\\"nama\\\":\\\"11\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:29:54.459Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":29,\\\"$s\\\":54,\\\"$ms\\\":459},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-12T17:29:54.459Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":13,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":29,\\\"$s\\\":54,\\\"$ms\\\":459}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-13\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(185, '2024-01-28 17:30:58.581496', '2024-01-28 17:30:58.581506', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":22,\\\"parent_id\\\":17,\\\"nomor\\\":\\\"1.1\\\",\\\"nama\\\":\\\"11\\\",\\\"progres\\\":11,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-12T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":13,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-13\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(186, '2024-01-28 17:33:33.039278', '2024-01-28 17:33:33.039289', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"22\"},\"body\":\"\"}', NULL, 'Delete workplan pending!'),
(187, '2024-01-28 17:55:11.518185', '2024-01-28 17:55:11.518193', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"11\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-11T17:55:09.940Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":12,\\\"$W\\\":5,\\\"$H\\\":0,\\\"$m\\\":55,\\\"$s\\\":9,\\\"$ms\\\":940},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-11T17:55:09.940Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":12,\\\"$W\\\":1,\\\"$H\\\":0,\\\"$m\\\":55,\\\"$s\\\":9,\\\"$ms\\\":940}],\\\"mulai\\\":\\\"2024-01-12\\\",\\\"selesai\\\":\\\"2024-02-12\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(188, '2024-01-28 17:55:33.003825', '2024-01-28 17:55:33.003833', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"11\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-11T17:55:09.940Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":12,\\\"$W\\\":5,\\\"$H\\\":0,\\\"$m\\\":55,\\\"$s\\\":9,\\\"$ms\\\":940},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-11T17:55:09.940Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":12,\\\"$W\\\":1,\\\"$H\\\":0,\\\"$m\\\":55,\\\"$s\\\":9,\\\"$ms\\\":940}],\\\"mulai\\\":\\\"2024-01-12\\\",\\\"selesai\\\":\\\"2024-02-12\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(189, '2024-01-28 17:55:33.011495', '2024-01-28 17:55:33.011513', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"11\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-11T17:55:09.940Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":12,\\\"$W\\\":5,\\\"$H\\\":0,\\\"$m\\\":55,\\\"$s\\\":9,\\\"$ms\\\":940},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-11T17:55:09.940Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":12,\\\"$W\\\":1,\\\"$H\\\":0,\\\"$m\\\":55,\\\"$s\\\":9,\\\"$ms\\\":940}],\\\"mulai\\\":\\\"2024-01-12\\\",\\\"selesai\\\":\\\"2024-02-12\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(190, '2024-01-28 17:58:31.128402', '2024-01-28 17:58:31.128410', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"11\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:58:28.960Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":58,\\\"$s\\\":28,\\\"$ms\\\":960},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-22T17:58:28.960Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":23,\\\"$W\\\":5,\\\"$H\\\":0,\\\"$m\\\":58,\\\"$s\\\":28,\\\"$ms\\\":960}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-23\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(191, '2024-01-28 17:58:31.137298', '2024-01-28 17:58:31.137310', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"11\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:58:28.960Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":58,\\\"$s\\\":28,\\\"$ms\\\":960},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-22T17:58:28.960Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":23,\\\"$W\\\":5,\\\"$H\\\":0,\\\"$m\\\":58,\\\"$s\\\":28,\\\"$ms\\\":960}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-23\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(192, '2024-01-28 17:58:52.436339', '2024-01-28 17:58:52.436357', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":7,\\\"parent_id\\\":1,\\\"nomor\\\":\\\"1.1\\\",\\\"nama\\\":\\\"11\\\",\\\"progres\\\":11,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-22T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":23,\\\"$W\\\":5,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-23\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(193, '2024-01-28 18:00:11.833449', '2024-01-28 18:00:11.833459', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":7,\\\"parent_id\\\":1,\\\"nomor\\\":\\\"1.1\\\",\\\"nama\\\":\\\"11\\\",\\\"progres\\\":12,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-09T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":10,\\\"$W\\\":3,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-22T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":23,\\\"$W\\\":5,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-10\\\",\\\"selesai\\\":\\\"2024-02-23\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(194, '2024-01-28 18:06:25.475456', '2024-01-28 18:06:25.475468', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"7\"},\"body\":\"\"}', NULL, 'Delete workplan pending!'),
(195, '2024-01-28 18:07:19.105796', '2024-01-28 18:07:19.105812', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"41\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-18T18:07:17.588Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":19,\\\"$W\\\":5,\\\"$H\\\":1,\\\"$m\\\":7,\\\"$s\\\":17,\\\"$ms\\\":588},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-19T18:07:17.588Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":20,\\\"$W\\\":2,\\\"$H\\\":1,\\\"$m\\\":7,\\\"$s\\\":17,\\\"$ms\\\":588}],\\\"mulai\\\":\\\"2024-01-19\\\",\\\"selesai\\\":\\\"2024-02-20\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(196, '2024-01-28 18:07:19.120311', '2024-01-28 18:07:19.120338', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":4,\\\"nama\\\":\\\"41\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-18T18:07:17.588Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":19,\\\"$W\\\":5,\\\"$H\\\":1,\\\"$m\\\":7,\\\"$s\\\":17,\\\"$ms\\\":588},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-19T18:07:17.588Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":20,\\\"$W\\\":2,\\\"$H\\\":1,\\\"$m\\\":7,\\\"$s\\\":17,\\\"$ms\\\":588}],\\\"mulai\\\":\\\"2024-01-19\\\",\\\"selesai\\\":\\\"2024-02-20\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(197, '2024-01-28 18:07:35.618462', '2024-01-28 18:07:35.618472', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"DELETE\",\"params\":{\"id\":\"15\"},\"body\":\"\"}', NULL, 'Delete workplan pending!'),
(198, '2024-01-28 18:29:41.958459', '2024-01-28 18:29:41.958475', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"Persiapan Regulasi Terkait Penyelenggaraan PDN\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-08T18:29:39.822Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":9,\\\"$W\\\":2,\\\"$H\\\":1,\\\"$m\\\":29,\\\"$s\\\":39,\\\"$ms\\\":822},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-21T18:29:39.822Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":22,\\\"$W\\\":4,\\\"$H\\\":1,\\\"$m\\\":29,\\\"$s\\\":39,\\\"$ms\\\":822}],\\\"mulai\\\":\\\"2024-01-09\\\",\\\"selesai\\\":\\\"2024-02-22\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(199, '2024-01-28 18:29:41.966282', '2024-01-28 18:29:41.966295', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":1,\\\"nama\\\":\\\"Persiapan Regulasi Terkait Penyelenggaraan PDN\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-08T18:29:39.822Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":9,\\\"$W\\\":2,\\\"$H\\\":1,\\\"$m\\\":29,\\\"$s\\\":39,\\\"$ms\\\":822},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-21T18:29:39.822Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":22,\\\"$W\\\":4,\\\"$H\\\":1,\\\"$m\\\":29,\\\"$s\\\":39,\\\"$ms\\\":822}],\\\"mulai\\\":\\\"2024-01-09\\\",\\\"selesai\\\":\\\"2024-02-22\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(200, '2024-01-28 18:30:12.697251', '2024-01-28 18:30:12.697274', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":7,\\\"nama\\\":\\\"Pengumpulan Dokumen\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T18:30:09.810Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":29,\\\"$W\\\":1,\\\"$H\\\":1,\\\"$m\\\":30,\\\"$s\\\":9,\\\"$ms\\\":810},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-05T18:30:09.810Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":6,\\\"$W\\\":2,\\\"$H\\\":1,\\\"$m\\\":30,\\\"$s\\\":9,\\\"$ms\\\":810}],\\\"mulai\\\":\\\"2024-01-29\\\",\\\"selesai\\\":\\\"2024-02-06\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(201, '2024-01-28 18:30:12.704427', '2024-01-28 18:30:12.704437', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":7,\\\"nama\\\":\\\"Pengumpulan Dokumen\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T18:30:09.810Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":29,\\\"$W\\\":1,\\\"$H\\\":1,\\\"$m\\\":30,\\\"$s\\\":9,\\\"$ms\\\":810},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-05T18:30:09.810Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":6,\\\"$W\\\":2,\\\"$H\\\":1,\\\"$m\\\":30,\\\"$s\\\":9,\\\"$ms\\\":810}],\\\"mulai\\\":\\\"2024-01-29\\\",\\\"selesai\\\":\\\"2024-02-06\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(202, '2024-01-28 18:30:34.303155', '2024-01-28 18:30:34.303176', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":7,\\\"nama\\\":\\\"Analisis Dokumen Kebijakan\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-05T18:30:28.096Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":6,\\\"$W\\\":2,\\\"$H\\\":1,\\\"$m\\\":30,\\\"$s\\\":28,\\\"$ms\\\":96},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-14T18:30:28.096Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":15,\\\"$W\\\":4,\\\"$H\\\":1,\\\"$m\\\":30,\\\"$s\\\":28,\\\"$ms\\\":96}],\\\"mulai\\\":\\\"2024-02-06\\\",\\\"selesai\\\":\\\"2024-02-15\\\"}\"}', NULL, 'Penambahan workplan pending!'),
(203, '2024-01-28 18:30:34.310712', '2024-01-28 18:30:34.310808', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"ms_utama\\\":1,\\\"parent_id\\\":7,\\\"nama\\\":\\\"Analisis Dokumen Kebijakan\\\",\\\"progres\\\":0,\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-05T18:30:28.096Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":6,\\\"$W\\\":2,\\\"$H\\\":1,\\\"$m\\\":30,\\\"$s\\\":28,\\\"$ms\\\":96},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-14T18:30:28.096Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":15,\\\"$W\\\":4,\\\"$H\\\":1,\\\"$m\\\":30,\\\"$s\\\":28,\\\"$ms\\\":96}],\\\"mulai\\\":\\\"2024-02-06\\\",\\\"selesai\\\":\\\"2024-02-15\\\"}\"}', NULL, 'Penambahan workplan approved!'),
(204, '2024-01-28 18:32:20.983861', '2024-01-28 18:32:20.983887', 21, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":10,\\\"id_pengguna\\\":\\\"26\\\",\\\"judul\\\":\\\"Tolong Kumpulkan Dokumen Kebijakan\\\",\\\"rencana\\\":\\\"Yang terkait dengan penyelenggaraan PD Cikarang\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T18:32:08.571Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":29,\\\"$W\\\":1,\\\"$H\\\":1,\\\"$m\\\":32,\\\"$s\\\":8,\\\"$ms\\\":571},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-20T18:32:08.571Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":21,\\\"$W\\\":3,\\\"$H\\\":1,\\\"$m\\\":32,\\\"$s\\\":8,\\\"$ms\\\":571}],\\\"tanggal_mulai\\\":\\\"2024-01-29\\\",\\\"tanggal_selesai\\\":\\\"2024-02-21\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(205, '2024-01-28 18:34:54.260413', '2024-01-28 18:34:54.260426', 21, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":13,\\\"id_pengguna\\\":\\\"24\\\",\\\"judul\\\":\\\"Analisis Kebijakan\\\",\\\"rencana\\\":\\\"Dari perspektif penggunaan teknologi\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-13T18:34:50.384Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":14,\\\"$W\\\":3,\\\"$H\\\":1,\\\"$m\\\":34,\\\"$s\\\":50,\\\"$ms\\\":384},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T18:34:50.384Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":1,\\\"$m\\\":34,\\\"$s\\\":50,\\\"$ms\\\":384}],\\\"tanggal_mulai\\\":\\\"2024-02-14\\\",\\\"tanggal_selesai\\\":\\\"2024-02-29\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(206, '2024-01-28 18:35:24.080132', '2024-01-28 18:35:24.080156', 21, '/api/v1/pekerjaan_internal/pekerjaan', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":13,\\\"id_pengguna\\\":\\\"28\\\",\\\"judul\\\":\\\"Analisis Dokumen\\\",\\\"rencana\\\":\\\"Dari perspektif penyelenggaraan data center\\\",\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-19T18:35:21.992Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":20,\\\"$W\\\":2,\\\"$H\\\":1,\\\"$m\\\":35,\\\"$s\\\":21,\\\"$ms\\\":992},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-28T18:35:21.992Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":29,\\\"$W\\\":4,\\\"$H\\\":1,\\\"$m\\\":35,\\\"$s\\\":21,\\\"$ms\\\":992}],\\\"tanggal_mulai\\\":\\\"2024-02-20\\\",\\\"tanggal_selesai\\\":\\\"2024-02-29\\\",\\\"status\\\":\\\"0\\\"}\"}', NULL, 'Penambahan tugas pending!'),
(207, '2024-01-28 18:35:32.498101', '2024-01-28 18:35:32.498124', 21, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"3\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(208, '2024-01-28 18:35:34.093137', '2024-01-28 18:35:34.093147', 21, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"2\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(209, '2024-01-28 18:35:35.593344', '2024-01-28 18:35:35.593383', 21, '/api/v1/pekerjaan_internal/pekerjaanapprove', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{\"id\":\"1\"},\"body\":\"\"}', NULL, 'Approve penambahan tugas!'),
(210, '2024-01-28 18:36:51.978175', '2024-01-28 18:36:51.978200', 21, '/api/v1/profile_proyek/profile_proyek', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"id_renstra\\\":3,\\\"nama_kegiatan\\\":\\\"Pengadaan Teknologi ABC\\\",\\\"lokasi\\\":\\\"Jakarta\\\",\\\"nilai\\\":\\\"234.342.1342\\\",\\\"no_surat_perjanjian\\\":\\\"nomor-surat-\\\",\\\"penyedia\\\":\\\"PT ABC\\\",\\\"kategori\\\":\\\"Pelaksana\\\",\\\"masa_berlaku\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T18:36:44.180Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":29,\\\"$W\\\":1,\\\"$H\\\":1,\\\"$m\\\":36,\\\"$s\\\":44,\\\"$ms\\\":180},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-03-26T18:36:44.180Z\\\",\\\"$x\\\":{},\\\"$y\\\":2024,\\\"$M\\\":2,\\\"$D\\\":27,\\\"$W\\\":3,\\\"$H\\\":1,\\\"$m\\\":36,\\\"$s\\\":44,\\\"$ms\\\":180}],\\\"mulai\\\":\\\"2024-01-29\\\",\\\"selesai\\\":\\\"2024-03-27\\\",\\\"lampiran\\\":\\\"\\\",\\\"nilai_pekerjaan\\\":\\\"2343421342\\\",\\\"id_kegiatan_induk\\\":\\\"-\\\",\\\"adendum\\\":0}\"}', NULL, 'Penambahan profil proyek pending!'),
(211, '2024-01-28 18:41:16.335132', '2024-01-28 18:41:16.335159', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":10,\\\"parent_id\\\":7,\\\"nomor\\\":\\\"1.1.1\\\",\\\"nama\\\":\\\"Pengumpulan Dokumen\\\",\\\"progres\\\":100,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-01-28T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":0,\\\"$D\\\":29,\\\"$W\\\":1,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-05T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":6,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-01-29\\\",\\\"selesai\\\":\\\"2024-02-06\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(212, '2024-01-28 18:42:24.959685', '2024-01-28 18:42:24.959709', 21, '/api/v1/renstra/renstra', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"PUT\",\"params\":{},\"body\":\"{\\\"id\\\":13,\\\"parent_id\\\":7,\\\"nomor\\\":\\\"1.1.2\\\",\\\"nama\\\":\\\"Analisis Dokumen Kebijakan\\\",\\\"progres\\\":50,\\\"tanggal\\\":[{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-05T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":6,\\\"$W\\\":2,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0},{\\\"$L\\\":\\\"en\\\",\\\"$d\\\":\\\"2024-02-14T17:00:00.000Z\\\",\\\"$y\\\":2024,\\\"$M\\\":1,\\\"$D\\\":15,\\\"$W\\\":4,\\\"$H\\\":0,\\\"$m\\\":0,\\\"$s\\\":0,\\\"$ms\\\":0}],\\\"mulai\\\":\\\"2024-02-06\\\",\\\"selesai\\\":\\\"2024-02-15\\\"}\"}', NULL, 'Perubahan workplan pending!'),
(213, '2024-01-28 18:54:15.021468', '2024-01-28 18:54:15.021484', 1, '/api/v1/admin/user/account/login', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', '{\"method\":\"POST\",\"params\":{},\"body\":\"{\\\"username\\\":\\\"root\\\",\\\"password\\\":\\\"Rahasia!@#$%\\\",\\\"autoLogin\\\":true}\"}', NULL, 'Login the system through the username!');

-- --------------------------------------------------------

--
-- Table structure for table `adendum`
--

DROP TABLE IF EXISTS `adendum`;
CREATE TABLE `adendum` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `adendum` int(255) DEFAULT NULL,
  `id_renstra` varchar(255) DEFAULT NULL,
  `id_proyek` varchar(255) DEFAULT NULL,
  `nama_kegiatan` varchar(500) DEFAULT NULL,
  `lokasi` varchar(500) DEFAULT NULL,
  `nilai_pekerjaan` bigint(20) DEFAULT NULL,
  `penyedia` varchar(255) DEFAULT NULL,
  `kategori` varchar(255) DEFAULT NULL,
  `no_surat_perjanjian` varchar(255) DEFAULT NULL,
  `kontrak` varchar(255) DEFAULT NULL,
  `mulai` date DEFAULT NULL,
  `selesai` date DEFAULT NULL,
  `lampiran` varchar(500) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='adendum table';

--
-- Dumping data for table `adendum`
--

INSERT INTO `adendum` (`id`, `create_time`, `update_time`, `adendum`, `id_renstra`, `id_proyek`, `nama_kegiatan`, `lokasi`, `nilai_pekerjaan`, `penyedia`, `kategori`, `no_surat_perjanjian`, `kontrak`, `mulai`, `selesai`, `lampiran`, `status_approve`, `create_by`, `approve_by`, `tmp_id`) VALUES
(1, '2024-01-28 15:36:03.098490', '2024-01-28 15:36:03.098509', 0, '1', '1', 'Test Proyek', 'Padang', 109000, 'Pete', 'Pelaksana', '113', NULL, '2024-01-28', '2024-02-28', '', 1, 1, NULL, 0),
(2, '2024-01-28 15:54:45.207845', '2024-01-28 15:54:45.207864', 0, '1', '1', 'Test Proyek', 'Padang', 1240089, 'Pete', 'Pelaksana', '231', NULL, '2024-01-28', '2024-02-28', '', 1, 1, NULL, 0),
(3, '2024-01-28 16:05:55.524980', '2024-01-28 16:05:55.525011', 0, '1', '1', 'Test Proyek', 'Pdg', 12300009, 'Pete', 'Pelaksana', '312', NULL, '2024-01-28', '2024-02-28', '', 1, 1, NULL, 0),
(4, '2024-01-28 18:36:51.982497', '2024-01-28 18:36:51.982517', 0, '3', '1', 'Pengadaan Teknologi ABC', 'Jakarta', 2343421342, 'PT ABC', 'Pelaksana', 'nomor-surat-', NULL, '2024-01-29', '2024-03-27', '', 1, 21, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

DROP TABLE IF EXISTS `barang`;
CREATE TABLE `barang` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Update time',
  `id_pekerjaan` varchar(255) DEFAULT NULL,
  `nama_barang` varchar(255) DEFAULT NULL,
  `jumlah_barang` int(11) DEFAULT NULL,
  `satuan_barang` varchar(255) DEFAULT NULL,
  `status_barang` int(5) NOT NULL COMMENT '0: Proses Tender 1:Sedang Pengiriman 2:Sudah Tiba'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='barang table';

-- --------------------------------------------------------

--
-- Table structure for table `catatankinerja`
--

DROP TABLE IF EXISTS `catatankinerja`;
CREATE TABLE `catatankinerja` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `perihal` varchar(255) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `ditujukan_kepada` varchar(255) DEFAULT NULL,
  `dikirim_oleh` varchar(255) DEFAULT NULL,
  `dokumen` varchar(255) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='catatankinerja table';

-- --------------------------------------------------------

--
-- Table structure for table `hak_akses`
--

DROP TABLE IF EXISTS `hak_akses`;
CREATE TABLE `hak_akses` (
  `id` int(11) NOT NULL,
  `kelompok_akses` varchar(50) NOT NULL,
  `laporan` int(11) NOT NULL,
  `perencanaan` int(11) NOT NULL,
  `internalPMO` int(11) NOT NULL,
  `eksternalPMO` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='hak_akses table';

--
-- Dumping data for table `hak_akses`
--

INSERT INTO `hak_akses` (`id`, `kelompok_akses`, `laporan`, `perencanaan`, `internalPMO`, `eksternalPMO`, `create_time`, `update_time`) VALUES
(1, 'Admin', 1, 1, 1, 1, '2023-08-18 07:13:40.000000', '2023-08-18 07:13:40.000000'),
(2, 'Manajer', 1, 0, 1, 0, '2023-08-18 07:13:40.000000', '2023-08-18 07:13:40.000000'),
(3, 'Tenaga Ahli', 1, 0, 0, 1, '2023-08-18 07:13:40.000000', '2023-08-18 07:13:40.000000'),
(4, 'Staf Kominfo', 1, 1, 1, 1, '2023-08-18 07:13:40.000000', '2023-08-18 07:13:40.000000');

-- --------------------------------------------------------

--
-- Table structure for table `hasil_test`
--

DROP TABLE IF EXISTS `hasil_test`;
CREATE TABLE `hasil_test` (
  `id` int(11) NOT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_proyek` int(11) DEFAULT NULL,
  `id_lingkup` int(11) DEFAULT NULL,
  `pekerjaan` varchar(255) NOT NULL,
  `status` int(11) NOT NULL COMMENT '0: terima 1:tolak sebagian 2:tolak semua',
  `keterangan` varchar(255) NOT NULL,
  `hasil_uji` varchar(255) DEFAULT NULL,
  `bsat_uat` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='hasil_test table';

-- --------------------------------------------------------

--
-- Table structure for table `kelompok_akses`
--

DROP TABLE IF EXISTS `kelompok_akses`;
CREATE TABLE `kelompok_akses` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `name` varchar(255) DEFAULT NULL,
  `otorisasi_pembuatan` varchar(255) DEFAULT NULL,
  `otorisasi_pengubahan` varchar(255) DEFAULT NULL,
  `otorisasi_penghapusan` varchar(255) DEFAULT NULL,
  `otorisasi_pengambilan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='kelompok_akses table';

--
-- Dumping data for table `kelompok_akses`
--

INSERT INTO `kelompok_akses` (`id`, `create_time`, `update_time`, `name`, `otorisasi_pembuatan`, `otorisasi_pengubahan`, `otorisasi_penghapusan`, `otorisasi_pengambilan`) VALUES
(1, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Admin', '1', '1', '1', '1'),
(2, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Manajer', '1', '1', '2', '1'),
(3, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Tenaga Ahli', '1', '1', '2', '2'),
(4, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Staf Kominfo', '1', '1', '2', '2');

-- --------------------------------------------------------

--
-- Table structure for table `kendala`
--

DROP TABLE IF EXISTS `kendala`;
CREATE TABLE `kendala` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `kendala` varchar(255) DEFAULT NULL,
  `detail_kendala` varchar(255) DEFAULT NULL,
  `prioritas` varchar(255) DEFAULT NULL,
  `pekerjaan` varchar(255) DEFAULT NULL,
  `tanggal_laporan` date DEFAULT NULL,
  `nama_ta` varchar(255) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='kendala table';

-- --------------------------------------------------------

--
-- Table structure for table `kendalahadapi`
--

DROP TABLE IF EXISTS `kendalahadapi`;
CREATE TABLE `kendalahadapi` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `kendala` varchar(255) DEFAULT NULL,
  `nama_tenaga_ahli` varchar(255) DEFAULT NULL,
  `prioritas` varchar(255) DEFAULT NULL,
  `pekerjaan` varchar(255) DEFAULT NULL,
  `tanggal_laporan` date DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='kendalahadapi table';

-- --------------------------------------------------------

--
-- Table structure for table `lampiran`
--

DROP TABLE IF EXISTS `lampiran`;
CREATE TABLE `lampiran` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'updated at',
  `file` varchar(255) NOT NULL,
  `url` varchar(255) NOT NULL,
  `tipe_file` varchar(255) DEFAULT NULL,
  `uploader` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Lampiran Table';

-- --------------------------------------------------------

--
-- Table structure for table `loan`
--

DROP TABLE IF EXISTS `loan`;
CREATE TABLE `loan` (
  `id` int(11) NOT NULL,
  `id_renstra` varchar(255) DEFAULT NULL,
  `nomor_loan` varchar(255) DEFAULT NULL,
  `tgl_efektif_loan` datetime NOT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created at',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Updated at',
  `dokumen` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='loan table';

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

DROP TABLE IF EXISTS `logs`;
CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'updated at',
  `operation` varchar(255) NOT NULL,
  `device` varchar(255) DEFAULT NULL,
  `data` varchar(20) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `response_time` varchar(255) DEFAULT NULL,
  `operation_time` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Attendance Table';

-- --------------------------------------------------------

--
-- Table structure for table `lokasi`
--

DROP TABLE IF EXISTS `lokasi`;
CREATE TABLE `lokasi` (
  `id` int(11) NOT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `lokasi` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='barang lokasi';

-- --------------------------------------------------------

--
-- Table structure for table `masterplan`
--

DROP TABLE IF EXISTS `masterplan`;
CREATE TABLE `masterplan` (
  `id` int(11) NOT NULL,
  `id_renstra` int(11) DEFAULT NULL,
  `keterangan` varchar(500) DEFAULT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Created at',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Updated at'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='masterplan table';

-- --------------------------------------------------------

--
-- Table structure for table `memolapangan`
--

DROP TABLE IF EXISTS `memolapangan`;
CREATE TABLE `memolapangan` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `dikirim_oleh` varchar(255) DEFAULT NULL,
  `ditujukan_kepada` varchar(255) DEFAULT NULL,
  `perihal` varchar(255) DEFAULT NULL,
  `isi` varchar(255) DEFAULT NULL,
  `dokumen` varchar(255) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='memolapangan table';

-- --------------------------------------------------------

--
-- Table structure for table `milestone`
--

DROP TABLE IF EXISTS `milestone`;
CREATE TABLE `milestone` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `kode` varchar(255) DEFAULT NULL,
  `nama` varchar(255) DEFAULT NULL,
  `target_waktu` date DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='milestone table';

-- --------------------------------------------------------

--
-- Table structure for table `mitigasi`
--

DROP TABLE IF EXISTS `mitigasi`;
CREATE TABLE `mitigasi` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `id_risiko` int(11) NOT NULL,
  `prioritas_risiko` varchar(255) DEFAULT NULL,
  `opsi_penanganan` varchar(255) DEFAULT NULL,
  `rencana_penanganan` varchar(255) DEFAULT NULL,
  `output` varchar(255) DEFAULT NULL,
  `target` varchar(255) DEFAULT NULL,
  `jadwal_penanganan` datetime(6) DEFAULT NULL,
  `penanggung_jawab` varchar(255) DEFAULT NULL,
  `level_kemungkinan` varchar(255) DEFAULT NULL,
  `level_dampak` varchar(255) DEFAULT NULL,
  `level_risiko` varchar(255) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='mitigasi table';

-- --------------------------------------------------------

--
-- Table structure for table `pekerjaan`
--

DROP TABLE IF EXISTS `pekerjaan`;
CREATE TABLE `pekerjaan` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `id_proyek` int(11) NOT NULL,
  `id_ruang_lingkup` int(11) NOT NULL,
  `jenis_pekerjaan` varchar(255) DEFAULT NULL,
  `nama_pekerjaan` varchar(255) DEFAULT NULL,
  `jumlah_pekerja` varchar(255) DEFAULT NULL,
  `biaya` int(11) DEFAULT NULL,
  `lampiran` varchar(255) DEFAULT NULL,
  `mulai` date DEFAULT NULL,
  `selesai` date DEFAULT NULL,
  `pelaksanaan` int(11) NOT NULL DEFAULT '0',
  `po_kontrak` int(5) NOT NULL DEFAULT '0',
  `fat` int(5) NOT NULL DEFAULT '0',
  `bukti_kirim` int(5) NOT NULL DEFAULT '0',
  `bukti_terima` int(5) NOT NULL DEFAULT '0',
  `defect_list` int(5) NOT NULL DEFAULT '0',
  `dokumen_progress` varchar(255) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='pekerjaan table';

-- --------------------------------------------------------

--
-- Table structure for table `pekerjaan_internal`
--

DROP TABLE IF EXISTS `pekerjaan_internal`;
CREATE TABLE `pekerjaan_internal` (
  `id` int(11) NOT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_pengguna` varchar(255) DEFAULT NULL,
  `judul` varchar(255) NOT NULL,
  `rencana` varchar(255) NOT NULL,
  `tanggal_mulai` date DEFAULT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT '0' COMMENT '0: baru 1:dikerjakan 2:selesai 3: batal',
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0',
  `id_renstra` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='pekerjaan_internal table';

-- --------------------------------------------------------

--
-- Table structure for table `pencatatan_akses`
--

DROP TABLE IF EXISTS `pencatatan_akses`;
CREATE TABLE `pencatatan_akses` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'updated at',
  `nama` varchar(255) NOT NULL,
  `kegiatan` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Pencatatan Akses Table';

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

DROP TABLE IF EXISTS `pengguna`;
CREATE TABLE `pengguna` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `nama` varchar(25) DEFAULT NULL,
  `kelompok_akses` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='pengguna table';

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id`, `create_time`, `update_time`, `nama`, `kelompok_akses`) VALUES
(2, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Dian', 'Manajer'),
(3, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Wahyu', 'Tenaga Ahli'),
(4, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Agus', 'Staf Kominfo'),
(5, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Andi', 'Admin'),
(6, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Agung', 'Manajer'),
(7, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Ahmad', 'Tenaga Ahli'),
(8, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Kurniawan', 'Staf Kominfo'),
(9, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Ilham', 'Admin'),
(10, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Budi', 'Manajer'),
(11, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Adi', 'Tenaga Ahli'),
(12, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Eko', 'Staf Kominfo'),
(13, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Putra', 'Admin'),
(14, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Arif', 'Manajer'),
(15, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Ari', 'Tenaga Ahli'),
(16, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Indra', 'Staf Kominfo'),
(17, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Rizki', 'Admin'),
(18, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Fajar', 'Manajer'),
(19, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Bayu', 'Tenaga Ahli'),
(20, '2023-01-19 11:51:28.250339', '2023-01-20 11:35:52.184249', 'Aditya', 'Staf Kominfo'),
(21, '2023-10-14 02:57:45.494447', '2023-10-14 02:57:45.494504', 'Tri', 'Admin');

-- --------------------------------------------------------

--
-- Table structure for table `profile_proyek`
--

DROP TABLE IF EXISTS `profile_proyek`;
CREATE TABLE `profile_proyek` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `adendum` int(255) DEFAULT NULL,
  `id_renstra` varchar(255) DEFAULT NULL,
  `id_kegiatan_induk` varchar(255) DEFAULT NULL,
  `nama_kegiatan` varchar(500) DEFAULT NULL,
  `lokasi` varchar(500) DEFAULT NULL,
  `nilai_pekerjaan` bigint(20) DEFAULT NULL,
  `penyedia` varchar(255) DEFAULT NULL,
  `kategori` varchar(255) DEFAULT NULL,
  `no_surat_perjanjian` varchar(255) DEFAULT NULL,
  `kontrak` varchar(255) DEFAULT NULL,
  `mulai` date DEFAULT NULL,
  `selesai` date DEFAULT NULL,
  `lampiran` varchar(500) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='profile proyek table';

-- --------------------------------------------------------

--
-- Table structure for table `regulasi`
--

DROP TABLE IF EXISTS `regulasi`;
CREATE TABLE `regulasi` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'updated at',
  `jenis` varchar(255) NOT NULL,
  `no` varchar(255) NOT NULL,
  `regulasi` varchar(255) DEFAULT NULL,
  `nomor` varchar(255) DEFAULT NULL,
  `tahun` varchar(255) DEFAULT NULL,
  `tentang` varchar(255) NOT NULL,
  `status` varchar(255) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Regulasi Table';

-- --------------------------------------------------------

--
-- Table structure for table `rencanapenyelesaian`
--

DROP TABLE IF EXISTS `rencanapenyelesaian`;
CREATE TABLE `rencanapenyelesaian` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `tenaga_ahli` varchar(255) DEFAULT NULL,
  `kendala` varchar(255) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `solusi` varchar(255) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='rencanapenyelesaian table';

-- --------------------------------------------------------

--
-- Table structure for table `rencana_anggaran`
--

DROP TABLE IF EXISTS `rencana_anggaran`;
CREATE TABLE `rencana_anggaran` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `deskripsi` varchar(255) DEFAULT NULL,
  `anggaran` bigint(20) NOT NULL,
  `ms_utama` int(11) DEFAULT NULL,
  `id_renstra` int(11) DEFAULT NULL,
  `dokumen` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='renstra table';

-- --------------------------------------------------------

--
-- Table structure for table `rencana_strategis`
--

DROP TABLE IF EXISTS `rencana_strategis`;
CREATE TABLE `rencana_strategis` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  `id_ss_induk` varchar(255) DEFAULT NULL,
  `tahun` varchar(4) DEFAULT NULL,
  `progress` int(11) DEFAULT NULL,
  `ss` varchar(255) DEFAULT NULL,
  `kode_ss` varchar(255) DEFAULT NULL,
  `ikss` varchar(255) DEFAULT NULL,
  `kode_ikss` varchar(255) DEFAULT NULL,
  `indikator` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='rencana_strategis table';

-- --------------------------------------------------------

--
-- Table structure for table `renstra`
--

DROP TABLE IF EXISTS `renstra`;
CREATE TABLE `renstra` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `nomor` varchar(255) DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `nama` varchar(255) DEFAULT NULL,
  `progres` int(11) NOT NULL,
  `mulai` date DEFAULT NULL,
  `selesai` date DEFAULT NULL,
  `ms_utama` int(11) DEFAULT NULL,
  `ms_anak` int(11) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='renstra table';

-- --------------------------------------------------------

--
-- Table structure for table `repository`
--

DROP TABLE IF EXISTS `repository`;
CREATE TABLE `repository` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `repository` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='repository table';

-- --------------------------------------------------------

--
-- Table structure for table `risalah`
--

DROP TABLE IF EXISTS `risalah`;
CREATE TABLE `risalah` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Update time',
  `isi` longtext NOT NULL,
  `tanggal` date NOT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='risalah table';

-- --------------------------------------------------------

--
-- Table structure for table `risalah_rapat`
--

DROP TABLE IF EXISTS `risalah_rapat`;
CREATE TABLE `risalah_rapat` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `penyelenggara` varchar(255) DEFAULT NULL,
  `peserta` varchar(255) DEFAULT NULL,
  `agenda` varchar(255) DEFAULT NULL,
  `hasil_rapat` varchar(255) DEFAULT NULL,
  `waktu_mulai` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `waktu_selesai` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `lokasi` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='risalah_rapat table';

-- --------------------------------------------------------

--
-- Table structure for table `risiko`
--

DROP TABLE IF EXISTS `risiko`;
CREATE TABLE `risiko` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `id_proyek` int(11) NOT NULL DEFAULT '0',
  `id_lingkup` int(11) NOT NULL DEFAULT '0',
  `pekerjaan` varchar(255) DEFAULT NULL,
  `kejadian` varchar(255) DEFAULT NULL,
  `penyebab` varchar(255) DEFAULT NULL,
  `dampak` varchar(255) DEFAULT NULL,
  `kategori_risiko` varchar(255) DEFAULT NULL,
  `sistem_pengendalian` varchar(255) DEFAULT NULL,
  `kemungkinan_level` varchar(255) DEFAULT NULL,
  `kemungkinan_penjelasan` varchar(255) DEFAULT NULL,
  `dampak_level` varchar(255) DEFAULT NULL,
  `dampak_penjelasan` varchar(255) DEFAULT NULL,
  `level_risiko` varchar(255) DEFAULT NULL,
  `besaran_risiko` varchar(255) DEFAULT NULL,
  `prioritas_risiko` varchar(255) DEFAULT NULL,
  `keputusan_penanganan` varchar(255) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='risiko table';

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
CREATE TABLE `role` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Update time',
  `role_name` varchar(25) NOT NULL COMMENT 'Role Name',
  `role_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'True: Enable False: Disable',
  `role_desc` varchar(255) DEFAULT NULL COMMENT 'Character description'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Character table';

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `create_time`, `update_time`, `role_name`, `role_status`, `role_desc`) VALUES
(1, '2023-10-19 05:41:09.013876', '2023-10-26 04:57:12.405586', 'Admin', 1, 'admin'),
(2, '2023-10-26 04:57:33.538147', '2024-01-28 12:55:15.978739', 'Team Leader', 1, 'team leader'),
(3, '2023-10-26 04:58:13.721521', '2024-01-26 13:09:14.529470', 'Tenaga Ahli', 1, 'tenaga ahli'),
(4, '2023-10-26 04:59:31.981951', '2024-01-26 13:09:36.698792', 'Staff Kominfo', 1, 'staff kominfo'),
(5, '2023-10-26 05:01:13.948899', '2024-01-26 13:11:35.951737', 'Eksternal', 1, 'eksternal'),
(6, '2024-01-26 13:09:53.674410', '2024-01-28 12:55:13.912535', 'BPK', 1, 'Kelompok akses khusus auditor');

-- --------------------------------------------------------

--
-- Table structure for table `role_access`
--

DROP TABLE IF EXISTS `role_access`;
CREATE TABLE `role_access` (
  `role_id` int(11) NOT NULL,
  `access_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `role_access`
--

INSERT INTO `role_access` (`role_id`, `access_id`) VALUES
(3, 5),
(3, 10),
(3, 15),
(3, 16),
(3, 19),
(3, 20),
(3, 21),
(3, 22),
(3, 24),
(3, 25),
(3, 26),
(3, 27),
(3, 29),
(3, 30),
(3, 31),
(3, 32),
(3, 34),
(3, 35),
(3, 36),
(3, 37),
(3, 55),
(3, 56),
(3, 57),
(3, 58),
(3, 62),
(3, 65),
(3, 66),
(3, 67),
(3, 68),
(3, 116),
(3, 149),
(3, 154),
(3, 157),
(4, 5),
(4, 10),
(4, 16),
(4, 21),
(4, 26),
(4, 31),
(4, 36),
(4, 117),
(4, 119),
(4, 149),
(4, 154),
(4, 157),
(5, 5),
(5, 10),
(5, 45),
(5, 46),
(5, 47),
(5, 48),
(5, 50),
(5, 51),
(5, 52),
(5, 53),
(5, 55),
(5, 56),
(5, 57),
(5, 58),
(5, 60),
(5, 61),
(5, 62),
(5, 63),
(5, 65),
(5, 66),
(5, 67),
(5, 68),
(5, 135),
(5, 136),
(5, 137),
(5, 138),
(5, 141),
(5, 142),
(5, 143),
(5, 144),
(5, 149),
(5, 154),
(5, 157),
(6, 5),
(6, 10),
(6, 42),
(6, 47),
(6, 52),
(6, 57),
(6, 62),
(6, 67),
(6, 137),
(6, 143),
(6, 149),
(6, 154),
(6, 157),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 13),
(1, 14),
(1, 15),
(1, 16),
(1, 17),
(1, 39),
(1, 40),
(1, 41),
(1, 42),
(1, 43),
(1, 75),
(1, 76),
(1, 77),
(1, 78),
(1, 79),
(1, 80),
(1, 81),
(1, 82),
(1, 83),
(1, 84),
(1, 85),
(1, 86),
(1, 87),
(1, 93),
(1, 94),
(1, 95),
(1, 96),
(1, 97),
(1, 113),
(1, 114),
(1, 115),
(1, 116),
(1, 117),
(1, 118),
(1, 119),
(1, 120),
(1, 124),
(1, 131),
(1, 133),
(1, 146),
(1, 147),
(1, 148),
(1, 149),
(1, 150),
(1, 156),
(1, 157),
(1, 158),
(1, 175),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(2, 6),
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 11),
(2, 13),
(2, 14),
(2, 15),
(2, 16),
(2, 17),
(2, 39),
(2, 40),
(2, 41),
(2, 42),
(2, 43),
(2, 54),
(2, 55),
(2, 56),
(2, 57),
(2, 58),
(2, 74),
(2, 82),
(2, 83),
(2, 84),
(2, 85),
(2, 86),
(2, 120),
(2, 122),
(2, 123),
(2, 124),
(2, 125),
(2, 126),
(2, 127),
(2, 130),
(2, 131),
(2, 132),
(2, 133),
(2, 139),
(2, 145),
(2, 146),
(2, 147),
(2, 148),
(2, 149),
(2, 150),
(2, 151),
(2, 152),
(2, 153),
(2, 154),
(2, 155),
(2, 156),
(2, 157),
(2, 158),
(2, 159),
(2, 160),
(2, 161),
(2, 162),
(2, 163),
(2, 175);

-- --------------------------------------------------------

--
-- Table structure for table `ruanglingkup`
--

DROP TABLE IF EXISTS `ruanglingkup`;
CREATE TABLE `ruanglingkup` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'updated at',
  `proyek` varchar(255) DEFAULT NULL,
  `nama_kegiatan` varchar(255) DEFAULT NULL,
  `tanggal_mulai` date DEFAULT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `lampiran` varchar(500) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='RuangLingkup Table';

-- --------------------------------------------------------

--
-- Table structure for table `solusi`
--

DROP TABLE IF EXISTS `solusi`;
CREATE TABLE `solusi` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'updated at',
  `nama` varchar(255) NOT NULL,
  `kendala` varchar(255) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `pekerjaan` varchar(255) DEFAULT NULL,
  `solusi` varchar(255) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Solusi Table';

-- --------------------------------------------------------

--
-- Table structure for table `status_penugasan`
--

DROP TABLE IF EXISTS `status_penugasan`;
CREATE TABLE `status_penugasan` (
  `id` int(11) NOT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status_penugasan` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='status penugasan';

-- --------------------------------------------------------

--
-- Table structure for table `sub_tugas_internal`
--

DROP TABLE IF EXISTS `sub_tugas_internal`;
CREATE TABLE `sub_tugas_internal` (
  `id` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `id_pekerjaan` int(11) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='sub_tugas_internal Table';

-- --------------------------------------------------------

--
-- Table structure for table `surat`
--

DROP TABLE IF EXISTS `surat`;
CREATE TABLE `surat` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'updated at',
  `tanggal` date NOT NULL,
  `perihal` varchar(255) DEFAULT NULL,
  `ditujukan_kepada` varchar(255) DEFAULT NULL,
  `dikirim_oleh` varchar(255) DEFAULT NULL,
  `dokumen` varchar(500) DEFAULT NULL,
  `status_approve` int(2) NOT NULL,
  `create_by` int(11) DEFAULT NULL,
  `approve_by` int(11) DEFAULT NULL,
  `tmp_id` int(11) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Surat Table';

-- --------------------------------------------------------

--
-- Table structure for table `system_params`
--

DROP TABLE IF EXISTS `system_params`;
CREATE TABLE `system_params` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Update time',
  `params_name` varchar(255) NOT NULL COMMENT 'parameter name',
  `params` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT 'parameter'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='System parameter table';

--
-- Dumping data for table `system_params`
--

INSERT INTO `system_params` (`id`, `create_time`, `update_time`, `params_name`, `params`) VALUES
(1, '2022-06-04 18:03:00.648479', '2022-07-16 14:07:37.491553', 'wechat_auth', '{\"appid\":\"1\",\"secret\":\"1\",\"redirect_uri\":\"http://fastapi.binkuolo.com/api/v1/wechat/auth/call\",\"expire\":1}'),
(2, '2022-06-07 21:42:48.946171', '2022-07-16 14:07:45.691333', 'tencent_sms', '{\"secret_id\":\"1\",\"secret_key\":\"1\",\"region\":\"ap-guangzhou\",\"app_id\":\"1400440642\",\"sign\":\"贵州红帽网络\",\"template_id\":\"757896\",\"expire\":10}'),
(3, '2022-07-08 17:56:05.098642', '2022-07-16 14:07:54.795525', 'tencent_cos', '{\"duration_seconds\":1800,\"secret_id\":\"1\",\"secret_key\":\"1\",\"region\":\"ap-chongqing\"}');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Created at',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Updated at',
  `username` varchar(25) DEFAULT NULL,
  `user_type` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'True:SuperAdmin False:Admin',
  `password` varchar(255) DEFAULT NULL,
  `nickname` varchar(255) NOT NULL DEFAULT 'dgos',
  `user_phone` varchar(15) DEFAULT NULL COMMENT 'phone number',
  `user_email` varchar(255) DEFAULT NULL COMMENT 'Mail',
  `full_name` varchar(255) DEFAULT NULL COMMENT 'Name',
  `user_status` int(11) NOT NULL DEFAULT '2' COMMENT '0 No activation 1 Normal 2 Disable',
  `header_img` varchar(255) DEFAULT NULL COMMENT 'avatar',
  `sex` int(11) DEFAULT '0' COMMENT '0 Unknown 1 Men and 2 Women',
  `remarks` varchar(200) DEFAULT NULL COMMENT 'Remark',
  `client_host` varchar(19) DEFAULT NULL COMMENT 'Access IP',
  `codev` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='user table';

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `create_time`, `update_time`, `username`, `user_type`, `password`, `nickname`, `user_phone`, `user_email`, `full_name`, `user_status`, `header_img`, `sex`, `remarks`, `client_host`, `codev`) VALUES
(1, '2022-05-18 18:25:56.776176', '2024-01-28 11:56:12.426049', 'root', 1, '$pbkdf2-sha256$29000$f88ZgzDGeC8lJGSM0RpjzA$ZEKDz34TzG0b5Qhd1o1IS6rc63xj1rQV2/T1kohGw/0', 'dgosroot', '6281261849612', 'dev@dgos.id', NULL, 1, '', 0, 'string', NULL, '$pbkdf2-sha256$29000$Mub8/9.7F.I855xTCgGglA$CUz38gdj6XLo6jmD0yW1EDIvE6EC4V9j7R5kenmq4Yw'),
(21, '2024-01-26 13:11:05.279004', '2024-01-26 13:11:05.279030', 'rbwahyu', 0, '$pbkdf2-sha256$29000$dY5Rag2BUGpNqVWqdU5JyQ$UOSKtAL9YzSaWpuUHZMINFv3WnkDxw6lU0kgPyg.hhM', 'rbwahyu', '628161309104', NULL, 'Dr. R.B.Wahyu, M.Sc', 1, NULL, 0, 'Team Leader', NULL, NULL),
(22, '2024-01-26 13:11:58.444097', '2024-01-26 13:11:58.444120', 'dewanto', 0, '$pbkdf2-sha256$29000$hZBSCoEwptTaO8eYk9I6Bw$kDOqSJ9WnqPnE2TPsbHM/JI.pD5wlQqGtrJiXzGXFhI', 'dewanto', '628129320512', NULL, 'Ir. Dewanto, M.T.', 1, NULL, 0, 'Wakil Team Leader', NULL, NULL),
(23, '2024-01-26 13:13:42.736235', '2024-01-26 13:37:22.830117', 'susilawati', 0, '$pbkdf2-sha256$29000$ScmZ815LiTFmDCHEeK8Vgg$yLEbpUTsQUbuFMLWfKPWqT6rQyyteUFygzscZT.MsL0', 'susilawati', '6281382882993', NULL, 'Dr.Dra. Susilawati Muslimah, M.Si.', 1, NULL, 0, 'Tenaga Ahli Perencanaan, Keuangan, dan Anggaran Senior', NULL, NULL),
(24, '2024-01-26 13:17:10.431700', '2024-01-26 13:37:05.817402', 'bayuwaseso', 0, '$pbkdf2-sha256$29000$vFfqXev9nxPi3FvLGaP0ng$PBNHXnDT4IUyJ2Z3YAiKrT6vL2A4ePmz1Mbo7oNSD7s', 'bayuwaseso', '62811179901', NULL, 'Bayu Waseso, S.Kom, M.Kom', 1, NULL, 0, 'Tenaga Ahli Tata Kelola Teknologi Informasi Senior', NULL, NULL),
(25, '2024-01-26 13:17:58.525794', '2024-01-26 13:36:53.442353', 'muhammadnur', 0, '$pbkdf2-sha256$29000$3BtDKAUgxFgrJSQkBMCYsw$PMKl5kLA1Fbw6R47IxEBkFCEryWbkLEmnR4qwS8X3GE', 'muhammadnur', '628111904123', NULL, 'Ir. Muhamad Nur, MT.', 1, NULL, 0, 'Tenaga Ahli Manajemen Resiko Senior', NULL, NULL),
(26, '2024-01-26 13:18:34.350722', '2024-01-26 13:36:39.323244', 'veronica', 0, '$pbkdf2-sha256$29000$I4SQEuIcY4wRQgjBmPN.Tw$sxbDEdNRQCxmZluDe/R3AmOtu3X5/yqxreznm47sLB0', 'veronica', '62817190173', NULL, 'Veronica Situmorang, S.H., M.Kn.', 1, NULL, 0, 'Tenaga Ahli Kebijakan Publik dan Regulasi Senior', NULL, NULL),
(27, '2024-01-26 13:19:16.976575', '2024-01-26 13:36:15.021314', 'mridwan', 0, '$pbkdf2-sha256$29000$HkOIsRbiHANAKIVwDoFw7g$CpfAWfcy/2KUDbzqk7jvM2tOoYy8xbM6yhfn7JKYLZM', 'mridwan', '628111111353', NULL, 'Muhammad Ridwan, S.E., M.M.', 1, NULL, 0, 'Tenaga Ahli Manajemen dan Sumber Daya Manusia Senior', NULL, NULL),
(28, '2024-01-26 13:19:53.074574', '2024-01-26 13:35:57.039790', 'totowidyanto', 0, '$pbkdf2-sha256$29000$a00pxdi7915rTYlxjrHW2g$r8gbd1g3leSXc5czq2WfwY2tCJ76EWUeJ1.xZkjyC.o', 'totowidyanto', '62811179443', NULL, 'Dr. Ir. Toto Widyanto, M.Sc.', 1, NULL, 0, 'Tenaga Ahli Pusat Data Senior', NULL, NULL),
(29, '2024-01-26 13:20:30.197594', '2024-01-26 13:35:40.090285', 'zulfikardahlan', 0, '$pbkdf2-sha256$29000$2vt/T8lZ6723FuK8F0JojQ$oviA//gP0lx1g0pFKCLNZePJIYzgdrO3WiMSn4pAaNk', 'zulfikardahlan', '6287886190138', NULL, 'M. Zulfikar Dachlan, SE, MM', 1, NULL, 0, 'Tenaga Ahli Rantai Suplai Senior', NULL, NULL),
(30, '2024-01-26 13:21:05.827471', '2024-01-28 12:54:57.516549', 'ekoputranto', 0, '$pbkdf2-sha256$29000$e28Nwbj3fq91bk2plXLu/Q$85N6X3ItlwJ1hPzEec9exjA98mYgWnfTlzw2yLn9HK4', 'ekoputranto', '62817260295', NULL, 'Eko Putranto, ST, M.M', 1, NULL, 0, 'Tenaga Ahli Perencanaan, Keuangan dan Anggaran Junior bagian Keuangan', NULL, NULL),
(31, '2024-01-26 13:21:44.002708', '2024-01-28 12:54:55.105538', 'sardiharis', 0, '$pbkdf2-sha256$29000$pFSKUUoJ4XzPWStFKAWgVA$x2ukWmcq6SOq2/q.hA0B7931ERTGW2B..DE/EbPeH3o', 'sardiharis', '6287791131377', NULL, 'Sardi Haris Munandar, S.Kom.', 1, NULL, 0, 'Tenaga Ahli Perencanaan, Keuangan dan Anggaran Junior bagian Perencanaan', NULL, NULL),
(32, '2024-01-26 13:22:42.950841', '2024-01-28 12:54:52.314848', 'anwarsadat', 0, '$pbkdf2-sha256$29000$a03p/X8P4dw7ZwxBKGWsVQ$ruIrBCfuv7vnVek09/ejsqgGGZi.8IRfH6/aREVzHCM', 'anwarsadat', '628112008060', NULL, 'Anwar Sadat, S.T, M.T.', 1, NULL, 0, 'Tenaga Ahli Tata kelola Teknologi Informasi Junior', NULL, NULL),
(33, '2024-01-26 13:25:18.213059', '2024-01-28 12:54:50.297602', 'rieskiferdian', 0, '$pbkdf2-sha256$29000$nrPW.t/7f2/t/b9XqtXa.w$hY4JUlSL2a6xx/B3/FS8jFazDfVxSdiZe6guVMZ2X.Q', 'rieskiferdian', '628170049149', 'rieskiferdian@email.com', 'Rieski Ferdian Sjahwil, ST', 1, NULL, 0, 'Tenaga Ahli Manajemen Resiko Junior', NULL, NULL),
(34, '2024-01-26 13:28:33.917355', '2024-01-28 12:54:48.363350', 'sriistianah', 0, '$pbkdf2-sha256$29000$aK0VolSqldJ6b82Zc26NMQ$g3pa6.BwKNSEiN1vXPAMR4XbIN.yUYzhH1B/Yyv3X/M', 'sriistianah', '628129673920', NULL, 'Sri Istianah, S.E.', 1, NULL, 0, 'Tenaga Ahli Manajemen dan Sumber Daya Manusia Junior', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
CREATE TABLE `user_role` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `user_role`
--

INSERT INTO `user_role` (`id`, `user_id`, `role_id`) VALUES
(2, 9, 3),
(3, 5, 3),
(5, 15, 3),
(6, 16, 1),
(7, 21, 2),
(8, 22, 2),
(9, 23, 3),
(10, 39, 1),
(12, 40, 1),
(15, 35, 1),
(16, 29, 3),
(17, 28, 3),
(18, 27, 3),
(19, 26, 3),
(20, 24, 3),
(21, 25, 3);

-- --------------------------------------------------------

--
-- Table structure for table `user_wechat`
--

DROP TABLE IF EXISTS `user_wechat`;
CREATE TABLE `user_wechat` (
  `id` int(11) NOT NULL,
  `create_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) COMMENT 'Creation time',
  `update_time` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6) COMMENT 'Update time',
  `city` varchar(255) DEFAULT NULL COMMENT 'city',
  `country` varchar(255) DEFAULT NULL COMMENT 'nation',
  `headimgurl` varchar(255) DEFAULT NULL COMMENT 'WeChat avatar',
  `nickname` varchar(255) DEFAULT NULL COMMENT 'WeChat nickname',
  `openid` varchar(255) NOT NULL COMMENT 'openid',
  `unionid` varchar(255) DEFAULT NULL COMMENT 'unionid',
  `province` varchar(255) DEFAULT NULL COMMENT 'province',
  `sex` int(11) DEFAULT NULL COMMENT 'gender',
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='User WeChat';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `access`
--
ALTER TABLE `access`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `access_log`
--
ALTER TABLE `access_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `adendum`
--
ALTER TABLE `adendum`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `catatankinerja`
--
ALTER TABLE `catatankinerja`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hak_akses`
--
ALTER TABLE `hak_akses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hasil_test`
--
ALTER TABLE `hasil_test`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kelompok_akses`
--
ALTER TABLE `kelompok_akses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kendala`
--
ALTER TABLE `kendala`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kendalahadapi`
--
ALTER TABLE `kendalahadapi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lampiran`
--
ALTER TABLE `lampiran`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `loan`
--
ALTER TABLE `loan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lokasi`
--
ALTER TABLE `lokasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `masterplan`
--
ALTER TABLE `masterplan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `memolapangan`
--
ALTER TABLE `memolapangan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `milestone`
--
ALTER TABLE `milestone`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mitigasi`
--
ALTER TABLE `mitigasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pekerjaan`
--
ALTER TABLE `pekerjaan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pekerjaan_internal`
--
ALTER TABLE `pekerjaan_internal`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pencatatan_akses`
--
ALTER TABLE `pencatatan_akses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `profile_proyek`
--
ALTER TABLE `profile_proyek`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `regulasi`
--
ALTER TABLE `regulasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rencanapenyelesaian`
--
ALTER TABLE `rencanapenyelesaian`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rencana_anggaran`
--
ALTER TABLE `rencana_anggaran`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rencana_strategis`
--
ALTER TABLE `rencana_strategis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `renstra`
--
ALTER TABLE `renstra`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `repository`
--
ALTER TABLE `repository`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `risalah`
--
ALTER TABLE `risalah`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `risalah_rapat`
--
ALTER TABLE `risalah_rapat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `risiko`
--
ALTER TABLE `risiko`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ruanglingkup`
--
ALTER TABLE `ruanglingkup`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `solusi`
--
ALTER TABLE `solusi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `status_penugasan`
--
ALTER TABLE `status_penugasan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sub_tugas_internal`
--
ALTER TABLE `sub_tugas_internal`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `surat`
--
ALTER TABLE `surat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_params`
--
ALTER TABLE `system_params`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `params_name` (`params_name`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_role`
--
ALTER TABLE `user_role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_wechat`
--
ALTER TABLE `user_wechat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `openid` (`openid`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `unionid` (`unionid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absensi`
--
ALTER TABLE `absensi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `access`
--
ALTER TABLE `access`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=176;

--
-- AUTO_INCREMENT for table `access_log`
--
ALTER TABLE `access_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=214;

--
-- AUTO_INCREMENT for table `adendum`
--
ALTER TABLE `adendum`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `catatankinerja`
--
ALTER TABLE `catatankinerja`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hak_akses`
--
ALTER TABLE `hak_akses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `hasil_test`
--
ALTER TABLE `hasil_test`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kelompok_akses`
--
ALTER TABLE `kelompok_akses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `kendala`
--
ALTER TABLE `kendala`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kendalahadapi`
--
ALTER TABLE `kendalahadapi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lampiran`
--
ALTER TABLE `lampiran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loan`
--
ALTER TABLE `loan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lokasi`
--
ALTER TABLE `lokasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `masterplan`
--
ALTER TABLE `masterplan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `memolapangan`
--
ALTER TABLE `memolapangan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `milestone`
--
ALTER TABLE `milestone`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mitigasi`
--
ALTER TABLE `mitigasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pekerjaan`
--
ALTER TABLE `pekerjaan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pekerjaan_internal`
--
ALTER TABLE `pekerjaan_internal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pencatatan_akses`
--
ALTER TABLE `pencatatan_akses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `profile_proyek`
--
ALTER TABLE `profile_proyek`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `regulasi`
--
ALTER TABLE `regulasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rencanapenyelesaian`
--
ALTER TABLE `rencanapenyelesaian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rencana_anggaran`
--
ALTER TABLE `rencana_anggaran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rencana_strategis`
--
ALTER TABLE `rencana_strategis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `renstra`
--
ALTER TABLE `renstra`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `repository`
--
ALTER TABLE `repository`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `risalah`
--
ALTER TABLE `risalah`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `risalah_rapat`
--
ALTER TABLE `risalah_rapat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `risiko`
--
ALTER TABLE `risiko`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `ruanglingkup`
--
ALTER TABLE `ruanglingkup`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `solusi`
--
ALTER TABLE `solusi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `status_penugasan`
--
ALTER TABLE `status_penugasan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sub_tugas_internal`
--
ALTER TABLE `sub_tugas_internal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `surat`
--
ALTER TABLE `surat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `system_params`
--
ALTER TABLE `system_params`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `user_role`
--
ALTER TABLE `user_role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `user_wechat`
--
ALTER TABLE `user_wechat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `user_wechat`
--
ALTER TABLE `user_wechat`
  ADD CONSTRAINT `fk_user_wec_user_a1775abb` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
