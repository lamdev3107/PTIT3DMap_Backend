-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 20, 2025 at 12:04 PM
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
-- Database: `ptit3dmap`
--

-- --------------------------------------------------------

--
-- Table structure for table `Buildings`
--

CREATE TABLE `Buildings` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `modelURL` varchar(255) DEFAULT NULL,
  `modelPublicId` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL DEFAULT current_timestamp(),
  `updatedAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Buildings`
--

INSERT INTO `Buildings` (`id`, `name`, `description`, `modelURL`, `modelPublicId`, `createdAt`, `updatedAt`) VALUES
(3, 'Tòa nhà A2', '', 'https://res.cloudinary.com/dvpbg6p52/image/upload/v1746600349/PTIT3DMap/ub9gntb9gv0fpg2xu62w.glb', 'PTIT3DMap/ub9gntb9gv0fpg2xu62w', '2025-03-23 06:55:15', '2025-05-07 06:45:55'),
(4, 'Tòa nhà A1', '', 'https://res.cloudinary.com/dvpbg6p52/image/upload/v1746600331/PTIT3DMap/vjlmjv5ikcqigwk4oe1w.glb', 'PTIT3DMap/vjlmjv5ikcqigwk4oe1w', '2025-03-23 07:58:37', '2025-05-07 06:45:33'),
(5, 'Văn phòng một cửa', '', 'https://res.cloudinary.com/dvpbg6p52/image/upload/v1746605919/PTIT3DMap/ucxttjeqsi8rppdukuig.glb', 'PTIT3DMap/ucxttjeqsi8rppdukuig', '2025-03-23 13:04:42', '2025-05-07 08:18:47'),
(6, 'Hội trường A1', NULL, NULL, NULL, '2025-03-25 12:32:58', '2025-03-25 12:32:58'),
(7, 'Tòa nhà A3', '', 'https://res.cloudinary.com/dvpbg6p52/image/upload/v1748753575/PTIT3DMap/hiqwklfn2uwdb7ksgl0f.glb', 'PTIT3DMap/hiqwklfn2uwdb7ksgl0f', '2025-03-25 12:33:12', '2025-06-01 04:52:57'),
(8, 'Căn tin Học viện', '', 'https://res.cloudinary.com/dvpbg6p52/image/upload/v1748422533/PTIT3DMap/t53u8tubpq3ohurvhm5j.glb', 'PTIT3DMap/t53u8tubpq3ohurvhm5j', '2025-03-25 12:33:23', '2025-05-28 08:55:35'),
(9, 'Kí túc xá B5', NULL, NULL, NULL, '2025-03-25 12:34:52', '2025-03-25 12:34:52'),
(10, 'Kí túc xá B1', NULL, NULL, NULL, '2025-03-25 12:35:00', '2025-03-25 12:35:00'),
(11, 'Trung tâm đổi mới sáng tạo', '', NULL, NULL, '2025-03-25 12:35:09', '2025-04-09 20:33:59'),
(30, 'Kí túc xá B2', NULL, NULL, NULL, '2025-05-07 11:40:41', '2025-05-07 11:40:41');

-- --------------------------------------------------------

--
-- Table structure for table `Floors`
--

CREATE TABLE `Floors` (
  `id` int(11) NOT NULL,
  `buildingId` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL DEFAULT current_timestamp(),
  `updatedAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Floors`
--

INSERT INTO `Floors` (`id`, `buildingId`, `name`, `description`, `image`, `createdAt`, `updatedAt`) VALUES
(1, 4, 'Tầng 1', '', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1743842709739-tongquantang1.webp?alt=media&token=1d062f79-e985-448c-b00c-c23037c83abb', '2025-03-23 12:38:51', '2025-05-07 06:19:55'),
(3, 5, 'Văn phòng 1 cửa', '<p>Nhằm tạo sự thuận lợi cho thí sinh, sinh viên và các bậc phụ huynh đến liên hệ, giải quyết các thủ tục hành chính thông thường liên quan tới quá trình tuyển sinh và tổ chức đào tạo tại Cơ sở Hà Đông, Học viện Công nghệ Bưu chính Viễn thông tổ chức, bố trí Bộ phận “một cửa” để tiếp, làm việc với thí sinh, sinh viên (HSSV) theo “cơ chế một cửa”.</p><ul><li><strong>Địa điểm:</strong> Bộ phận giao dịch “Một cửa” – Cơ sở đào tạo Hà Đông</li><li><strong>Nội dung công việc: </strong>hướng dẫn thông tin; tư vấn và tuyển sinh; thu nộp học phí, lệ phí; cấp, chi học bổng và chế độ HSSV; cấp và xác nhận các loại giấy tờ, bảng điểm; giải quyết các thủ tục, chế độ HSSV; giải quyết các thủ tục về thi kết thúc học phần, thi tốt nghiệp; cấp trả hồ sơ HSSV, văn bằng tốt nghiệp</li><li><strong>Thời gian tiếp, làm việc</strong>:</li><li class=\"ql-indent-1\">Các ngày làm việc: buổi sáng từ 8h30 tới 11h30; Buổi chiều từ 14h00 tới 16h30</li><li class=\"ql-indent-1\">Ngoài giờ hành chính: 09h00 tới 11h00, ngày thứ 7 hàng tuần (bộ phận Kế toán)</li></ul>', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746302039031-tongquanvpmc.png?alt=media&token=ac4965da-d20b-4c86-9b10-479ddd5b6132', '2025-03-24 04:21:13', '2025-05-21 09:38:40'),
(12, 3, 'Tầng 2', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744278199885-tongquantang1.webp?alt=media&token=6e23a128-63d7-4c3f-a508-83f5df964aae', '2025-04-10 09:43:33', '2025-04-10 09:43:33'),
(13, 3, 'Tầng G', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744628666075-tongquantangg.png?alt=media&token=dd87c460-3186-4cc2-93d8-892b7fbc0c63', '2025-04-14 11:04:33', '2025-04-14 11:04:33'),
(14, 3, 'Tầng 1', '', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746604785486-tongquantang1.png?alt=media&token=aed9473d-2668-4af3-8e48-f1c69cc6d2f9', '2025-04-14 11:07:48', '2025-05-07 08:00:08'),
(15, 3, 'Tầng 2', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744629144966-tongquantang2.png?alt=media&token=019cd7f6-33e5-4656-b9de-19c629a7c3b8', '2025-04-14 11:12:30', '2025-04-14 11:12:30'),
(16, 3, 'Tầng 3', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744629193785-tongquantang3.png?alt=media&token=6454ce4b-e24e-4102-b60f-bf97c21358a9', '2025-04-14 11:13:19', '2025-04-14 11:13:19'),
(17, 3, 'Tầng 4', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744629212005-tongquantang4.png?alt=media&token=3a5520f2-7ee3-43ec-a86c-c963d19ca9ed', '2025-04-14 11:13:35', '2025-04-14 11:13:35'),
(18, 3, 'Tầng 5', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744629244743-tongquantang5.png?alt=media&token=cae5eae6-9de7-4308-a4eb-8c30a3fe8015', '2025-04-14 11:14:11', '2025-04-14 11:14:11'),
(19, 3, 'Tầng 6', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744629263503-tongquantang6.png?alt=media&token=4dc633e6-2edd-41d2-973d-5116b4ec923e', '2025-04-14 11:14:28', '2025-04-14 11:14:28'),
(20, 3, 'Tầng 7', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744629284289-tongquantang7.png?alt=media&token=23c68bab-1383-466e-9b4d-83be732863f8', '2025-04-14 11:14:48', '2025-04-14 11:14:48'),
(21, 3, 'Tầng 8', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744629565257-tongquantang8.png?alt=media&token=6560abac-a9f4-4da0-a258-7238e78a6965', '2025-04-14 11:19:30', '2025-04-14 11:19:30'),
(22, 3, 'Tầng 9', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744629583138-tongquantang9.png?alt=media&token=b9407194-b58e-4caa-9891-37a38765b1a5', '2025-04-14 11:19:48', '2025-04-14 11:19:48'),
(23, 3, 'Tầng 10', '', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1744629666294-tongquantang10.png?alt=media&token=c4871d7a-4348-4fc6-9d97-0de15a88400d', '2025-04-14 11:20:05', '2025-05-07 12:30:51'),
(24, 4, 'Tầng 3', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746299206403-a1t3.webp?alt=media&token=6b556271-c855-42b0-b324-ef8d42bb5918', '2025-05-03 19:06:50', '2025-05-03 19:06:50'),
(25, 4, 'Tầng 4', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746299257537-a1t4.webp?alt=media&token=7371e1e3-5b63-49d1-9ba1-06f861fff8cc', '2025-05-03 19:07:40', '2025-05-03 19:07:40'),
(26, 4, 'Tầng 5', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746299273479-a1t5.webp?alt=media&token=82a85e6e-7c8c-46ed-a6bb-7a0d6851782f', '2025-05-03 19:07:55', '2025-05-03 19:07:55'),
(28, 31, 'Tầng 1', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746623634647-803.png?alt=media&token=a3901656-2b5d-4c75-b0e6-ef79fe32b20f', '2025-05-07 13:14:01', '2025-05-07 13:14:01'),
(29, 31, 'Tầng 1', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746623660517-803.png?alt=media&token=9fa889e1-f55b-450e-9d00-f6d390ce745a', '2025-05-07 13:14:23', '2025-05-07 13:14:23'),
(30, 4, 'Tầng 6', '<p>Mô tả</p>', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746623766433-803.png?alt=media&token=806cdf89-1501-448f-9053-921e10767909', '2025-05-07 13:16:10', '2025-05-07 13:16:10'),
(31, 7, 'Tầng 1', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746892766375-tongquantang1.png?alt=media&token=052c9d1a-16f3-4ac6-bccb-6c1879c669c9', '2025-05-10 15:59:33', '2025-05-10 15:59:33'),
(32, 7, 'Tầng 2', '', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420335747-tongquantang2.png?alt=media&token=a7f6ca01-6c3f-4515-b7ba-67bee284fe64', '2025-05-25 06:36:49', '2025-05-28 08:18:59'),
(33, 7, 'Tầng 3', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420285296-tongquantang3.png?alt=media&token=b2f6d3d0-d51c-4d8e-b3f9-a10416fd04d0', '2025-05-28 08:18:12', '2025-05-28 08:18:12'),
(34, 7, 'Tầng 4', NULL, 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421134470-tongquantang4.png?alt=media&token=96094631-1ba7-464c-a110-9e09827c81fe', '2025-05-28 08:32:17', '2025-05-28 08:32:17'),
(35, 8, 'Căn tin học viện', '<p>	<strong>Căn tin của Học viện Công nghệ Bưu chính Viễn thông (PTIT) </strong>được bố trí trong khuôn viên trường với không gian rộng rãi, thoáng mát và thuận tiện cho việc di chuyển từ các tòa nhà học. Khu vực ăn uống được trang bị đầy đủ bàn ghế, bố trí gọn gàng và sạch sẽ, có thể phục vụ đồng thời cho hàng trăm sinh viên. Khu chế biến thực phẩm được tách biệt, đảm bảo vệ sinh an toàn thực phẩm, với đầy đủ thiết bị như bếp công nghiệp, tủ bảo quản và máy lọc nước. Với cơ sở vật chất đầy đủ và môi trường sạch sẽ, căn tin PTIT là không gian lý tưởng để sinh viên thư giãn, ăn uống và giao lưu sau giờ học.</p>', NULL, '2025-05-28 08:42:55', '2025-05-28 08:52:49'),
(40, 30, 'Tầng 2', '<p>Mô</p>', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1750472754220-khoa_qtdtsdh.png?alt=media&token=79cb1468-4841-493a-a3a9-a81231cb5b80', '2025-06-21 02:26:03', '2025-06-21 02:26:03');

-- --------------------------------------------------------

--
-- Table structure for table `Hotspots`
--

CREATE TABLE `Hotspots` (
  `id` int(11) NOT NULL,
  `scene` int(11) NOT NULL,
  `sceneId` varchar(255) NOT NULL,
  `text` varchar(255) NOT NULL,
  `pitch` float NOT NULL,
  `yaw` float NOT NULL,
  `type` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT current_timestamp(),
  `updatedAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Navigations`
--

CREATE TABLE `Navigations` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT current_timestamp(),
  `updatedAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Navigations`
--

INSERT INTO `Navigations` (`id`, `name`, `createdAt`, `updatedAt`) VALUES
(1, 'Khối phòng ban', '2025-03-26 09:59:26', '2025-03-26 09:59:26'),
(2, 'Đào tạo nghiên cứu', '2025-03-26 10:00:31', '2025-03-26 10:00:31');

-- --------------------------------------------------------

--
-- Table structure for table `Rooms`
--

CREATE TABLE `Rooms` (
  `id` int(11) NOT NULL,
  `roomId` varchar(255) NOT NULL,
  `floorId` int(11) NOT NULL,
  `navigationId` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `modelURL` varchar(255) DEFAULT NULL,
  `modelPublicId` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Rooms`
--

INSERT INTO `Rooms` (`id`, `roomId`, `floorId`, `navigationId`, `name`, `image`, `modelURL`, `modelPublicId`, `description`, `createdAt`, `updatedAt`) VALUES
(2, '1.0', 1, NULL, 'Sảnh tầng 1', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1743842657196-sanhtang1a1.webp?alt=media&token=4f50bb8e-8f0d-477b-9a8f-dc0b9897939e', '', '', '', '2025-03-26 04:15:18', '2025-05-02 14:30:03'),
(6, 'G1', 13, NULL, 'Phòng G01', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1745067261213-g01.png?alt=media&token=c0d0dcd7-bc93-4244-9a56-3f380a768751', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-04-19 12:55:53', '2025-05-17 16:41:08'),
(7, 'G3', 13, NULL, 'Phòng G03', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746300806964-a2g03.png?alt=media&token=6cf77680-00c0-4109-9eb3-7a40c6c2cf98', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-04-14 11:48:56', '2025-05-21 09:28:17'),
(8, 'G2', 13, NULL, 'Phòng G02', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746300762848-g02.png?alt=media&token=9322a327-d9c0-4b12-8281-0c53df19acbc', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-04-19 12:44:24', '2025-05-21 09:28:28'),
(10, '1.1', 1, 2, 'VP Khoa Đa phương tiện', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746297314551-khoa_dpt.webp?alt=media&token=e5357318-909e-43e3-94f7-bc6fa25be950', NULL, NULL, '<ul><li>Khoa Đa Phương tiện có chức năng đào tạo và nghiên cứu khoa học các chuyên ngành Công nghệ Đa phương tiện và Truyền thông Đa phương tiện theo mục tiêu, chương trình, nội dung, phương pháp đào tạo do Giám đốc Học viện phê duyệt.</li><li>Các bộ môn thuộc khoa:</li><li class=\"ql-indent-1\">Bộ môn Công nghệ đa phương tiện: TS. Vũ Hữu Tiến – Phụ trách bộ môn</li><li class=\"ql-indent-1\">Bộ môn Thiết kế Đa phương tiện: Ths. Trần Quốc Trung – Phụ trách bộ môn</li><li class=\"ql-indent-1\">Bộ môn Truyền thông đa phương tiện: TS. Lê Thị Hằng – Phụ trách bộ môn</li><li>Trợ lý khoa: Nguyễn Thị Huyền</li><li>Địa chỉ: Tầng 1, nhà A1, Km10, Nguyễn Trãi, Hà Đông, Hà Nội</li><li>Điện thoại: 024. 33525742 (0915 140 098)</li></ul>', '2025-05-03 14:19:29', '2025-05-07 12:46:14'),
(11, '1.2', 1, NULL, 'Studio khoa Đa phương tiện', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746298395025-studio_dpt.webp?alt=media&token=f9dbc55b-1a06-426a-8eb2-c29e304d5275', NULL, NULL, NULL, '2025-05-03 18:55:24', '2025-05-03 18:55:24'),
(12, '1.3', 1, NULL, 'Phòng nghiên cứu trí tuệ nhân tạo và dữ liệu ĐPT', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746298573966-phong_ncttnt.webp?alt=media&token=d489d22a-87b5-4a49-8452-31e07d87c1ab', NULL, NULL, NULL, '2025-05-03 18:56:17', '2025-05-03 18:56:17'),
(13, '1.4', 1, 1, 'Phòng Giáo vụ', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746298652822-phong_gv.webp?alt=media&token=fd711b29-9db0-4966-b05f-a8e4701e6ea7', NULL, NULL, '<ul><li>Chức năng nhiệm vụ: Giải quyết các vấn đề liên quan tới: danh sách lớp; kế hoạch học tập; thời khóa biểu; kết quả học tập học kỳ/năm học; đăng ký học lại; học 2 CTĐT đồng thời; xin miễn học-miễn thi; xin nghỉ học từ 3 ngày trở lên; xin chuyển trườ</li></ul>', '2025-05-03 18:57:58', '2025-05-07 12:40:15'),
(14, '1.5', 1, NULL, 'Văn phòng Đảng ủy Học viện', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746298726854-vpdu.webp?alt=media&token=06aae680-bb54-4e66-97ab-7fa9bee32fe4', NULL, NULL, NULL, '2025-05-03 18:58:49', '2025-05-03 18:58:49'),
(15, '1.6', 1, 1, 'Phòng Chính trị và Công tác Sinh viên', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746298789511-phong_ctctsv.webp?alt=media&token=6c4fe268-9d19-44cd-8d70-e0ce92a313c9', NULL, NULL, '<ul><li>Chức năng nhiệm vụ: Giải quyết các vấn đề liên quan đến các thủ tục hành chính, công tác sinh viên: chế độ, chính sách, quân sự, xác nhận sinh viên, học bổng,…</li><li>Chuyên viên: Bà Nguyễn Thu Hương</li><li>Lịch tiếp:</li></ul>', '2025-05-03 18:59:52', '2025-05-07 12:40:41'),
(16, '1.7', 1, NULL, 'Trung tâm khảo thí và đảm bảo CLGD', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746298842369-ttkt.webp?alt=media&token=2cab14d6-a183-458e-a207-14055beedffa', NULL, NULL, '<ul><li>Chức năng và nhiệm vụ: Giải quyết các vấn đề liên quan tới: danh sách dự thi; xin vắng thi; bảng điểm thành phần; bảng điểm môn học; xin dự thi (còn quyền dự thi do vắng thi có phép); xin phúc tra bài thi; thi tốt nghiệp.</li><li>Phó Trưởng TT – P', '2025-05-03 19:00:45', '2025-05-03 19:00:45'),
(17, '1.8', 1, 1, 'Phòng Tài chính Kế toán', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746298894838-phong_tckt.webp?alt=media&token=20ef81d5-c27a-490e-8f0c-cc4ad614c9cc', NULL, NULL, '<ul><li>Chức năng nhiệm vụ: Thực hiện thu học phí, lệ phí và các khoản thu khác; thanh toán các khoản chi theo chế độ quy định.</li><li>Trưởng phòng: Bà Nguyễn Thị Bích Liên</li><li>Điện thoại: 024.3754 0410</li><li>Địa chỉ: Tầng 1, nhà A1, Km10, Nguyễn T</li></ul>', '2025-05-03 19:01:51', '2025-05-07 12:42:03'),
(18, '2.1', 12, NULL, ' Khu vực làm việc của lãnh đạo và các khối phòng ban', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746298988541-khu_lvldhv.webp?alt=media&token=3e328b3c-2c78-481a-af75-465d3b174df7', NULL, NULL, NULL, '2025-05-03 19:03:12', '2025-05-03 19:03:12'),
(19, '2.1', 12, 1, 'Phòng Đào tạo', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746299056981-phong_dt.webp?alt=media&token=0c21b9cc-2068-4746-8511-1bf53c78d489', NULL, NULL, '<ul><li><span style=\"color: rgb(0, 0, 0);\">Phòng Đào tạo có chức năng:Tổ chức, quản lý, điều hành công tác mở&nbsp;ngành đào tạo;&nbsp;</span></li><li><span style=\"color: rgb(0, 0, 0);\">Xây dựng chương trình đào tạo; phương pháp tổ chức đào tạo; xây&nbsp;</span></li></ul>', '2025-05-03 19:04:22', '2025-05-07 12:39:28'),
(20, '2.3', 12, NULL, 'Phòng Phòng cấp bằng tốt nghiệp', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746299114904-capbang.webp?alt=media&token=d8cd344c-faae-451e-8cdf-7926edbc8af1', NULL, NULL, NULL, '2025-05-03 19:05:18', '2025-05-03 19:05:18'),
(21, '2.4', 12, NULL, 'Phòng Quản lý KHCN và Hợp tác Quốc tế', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746299157940-phong_qlkhcn.webp?alt=media&token=74164c4e-4f65-4eb8-be8c-d0b9ea7bb64e', NULL, NULL, '<ul><li>Chức năng nhiệm vụ: Thực hiện thu học phí, lệ phí và các khoản thu khác; thanh toán các khoản chi theo chế độ quy định.</li><li>Trưởng phòng: Bà Nguyễn Thị Bích Liên</li><li>Điện thoại: 024.3754 0410</li><li>Địa chỉ: Tầng 1, nhà A1, Km10, Nguyễn T', '2025-05-03 19:06:01', '2025-05-03 19:06:01'),
(22, '3.1', 24, NULL, 'Viện CNTT và Truyền thông', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746299319495-cdit.webp?alt=media&token=6f2c9e5c-500e-42c9-a1a4-39edef9fbd29', NULL, NULL, '<ul><li>Chức năng nhiệm vụ: Nghiên cứu, ứng dụng các thành tựu khoa học công nghệ vào các sản phẩm, dịch vụ và chương trình đào tạo nhằm góp phần thúc đẩy sự phát triển của đất nước.</li><li>Ban lãnh đạo:</li><li>TS. Nguyễn Trung Kiên - Viện trưởng</li><l', '2025-05-03 19:08:52', '2025-05-03 19:08:52'),
(23, '4.1', 25, NULL, 'TT Đào tạo BCVT 1', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746300384363-cdit.webp?alt=media&token=24ca4827-a1bd-46e0-9331-422ec6ecade7', NULL, NULL, '<ul><li>Chức năng và nhiệm vụ: của Trung tâm là khảo sát nhu cầu, xây dựng mục tiêu, kế hoạch, nội dung, chương trình đào tạo bồi dưỡng ngắn hạn tập trung và từ xa;</li><li>Ngoài ra, Trung tâm còn tổ chức đào tạo bồi dưỡng nâng cao, cập nhật các kiến thức', '2025-05-03 19:26:40', '2025-05-03 19:26:40'),
(24, '4.2', 25, NULL, 'Phòng làm việc', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746300418382-phong_lv4.webp?alt=media&token=e607b2a3-935a-49cb-af73-4f1aab93ec0f', NULL, NULL, NULL, '2025-05-03 19:27:13', '2025-05-03 19:27:13'),
(25, '5.1', 26, NULL, 'Trung tâm Đào tạo Quốc tế', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746300481449-cdit.webp?alt=media&token=36e834b3-355e-4153-bba0-e7a75e9aa453', NULL, NULL, '<ul><li>Chức năng và nhiệm vụ: Trung tâm có chức năng phát triển, tổ chức và quản lý các hoạt động, các chương trình: Đào tạo liên kết quốc tế; đào tạo tiên tiến; đào tạo chất lượng cao; Trao đổi học viên, sinh viên quốc tế (dưới đây gọi chung là sinh viê', '2025-05-03 19:28:22', '2025-05-03 19:28:22'),
(26, '5.2', 26, NULL, 'Phòng làm việc', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746300530307-phong_lv4.webp?alt=media&token=541a16a8-9907-4ea1-9d4e-b459c792dd32', NULL, NULL, NULL, '2025-05-03 19:28:52', '2025-05-03 19:28:52'),
(27, 'G4', 13, NULL, 'Phòng G04', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746300860916-g04.png?alt=media&token=b57bfdab-fe2c-4784-be6f-9aefca42f6f8', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-03 19:34:25', '2025-05-21 09:28:39'),
(28, 'G5', 13, NULL, 'Phòng G05', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746300929870-g05.png?alt=media&token=d7dcff52-81df-4c4b-b805-fa0859a70fb4', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-03 19:35:34', '2025-05-21 09:28:51'),
(29, 'G6', 13, NULL, 'Phòng G06', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746300971145-g06.png?alt=media&token=1d29785e-6873-4ae0-aae2-c984e082b725', NULL, NULL, '<p>	học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-03 19:36:14', '2025-05-21 09:33:05'),
(30, 'G7', 13, NULL, 'Phòng bảo vệ', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301008746-phong_bv.png?alt=media&token=5b33427f-09a4-46a3-91d6-80948d3a9b51', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-03 19:36:51', '2025-05-21 09:33:16'),
(31, 'G8', 13, 1, 'Trung tâm Khảo thí', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301054933-ttkt.png?alt=media&token=3ee6b28d-2549-4ca7-8b47-34f500cd3c18', NULL, NULL, '<ul><li>Chức năng và nhiệm vụ: Giải quyết các vấn đề liên quan tới: danh sách dự thi; xin vắng thi; bảng điểm thành phần; bảng điểm môn học; xin dự thi (còn quyền dự thi do vắng thi có phép); xin phúc tra bài thi; thi tốt nghiệp.</li><li>Phó Trưởng TT – Phụ trách TT: ThS. Trần Thị Mỹ Hạnh</li><li>Điện thoại: 0936 285 658</li><li>Thời gian: trong các ngày thứ 5 hàng tuần.</li><li class=\"ql-indent-1\">Buổi sáng: 08h30 đến 11h00,</li><li class=\"ql-indent-1\">Buổi chiều: 14h00 đến 16h30.</li><li>Địa điểm tiếp và làm việc: Tầng G - nhà A2-Cơ sở Hà Nội.</li></ul>', '2025-05-03 19:37:40', '2025-05-07 12:43:59'),
(32, 'G9', 13, NULL, 'Trung tâm Dịch vụ', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301111081-ttdv.png?alt=media&token=7c35cd59-4bd8-4940-a969-eab78b6ae92c', NULL, NULL, '<ul><li>Chức năng và nhiệm vụ: Trung tâm có chức năng tổ chức, quản lý, thực hiện các hoạt động dịch vụ, phục vụ cho các hoạt động của Học viện tại Cơ sở đào tạo phía Bắc của Học viện Công nghệ Bưu chính Viễn thông.</li><li>Địa chỉ: Tầng G - nhà A2, Km10, Nguyễn Trãi, Hà Đông, Hà Nội</li><li>Điện thoại: 024.38544256</li></ul><p><br></p>', '2025-05-03 19:38:36', '2025-05-04 04:07:21'),
(33, '1.1', 14, NULL, 'Phòng 101', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301177929-a2101.png?alt=media&token=f07c0c74-81a1-49cc-a770-e7f8c1e24f86', NULL, NULL, NULL, '2025-05-03 19:39:55', '2025-05-03 19:39:55'),
(34, '1.2', 14, NULL, 'Phòng 102', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301246235-a2102.png?alt=media&token=c05a4ca8-4277-46d4-941e-409b5b49c30a', NULL, NULL, NULL, '2025-05-03 19:40:50', '2025-05-03 19:40:50'),
(35, '1.3', 14, NULL, 'Samsung Lab', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301294520-a2103-sslab.png?alt=media&token=c94f9770-0d81-43a8-a646-8ad65d57275b', NULL, NULL, '<p>	<strong>Samsung Lab</strong> tại Học viện Công nghệ Bưu chính Viễn thông (PTIT) là một phòng thí nghiệm công nghệ hiện đại do Samsung Electronics Việt Nam tài trợ, nhằm hỗ trợ đào tạo và nghiên cứu trong lĩnh vực công nghệ thông tin và truyền thông. Phòng lab được trang bị đầy đủ thiết bị tiên tiến như máy tính xách tay, TV thông minh, máy chiếu và thiết bị di động, phục vụ hiệu quả cho việc giảng dạy và thực hành. Samsung Lab tổ chức các khóa học chuyên đề, thực hành lập trình Java, phát triển ứng dụng Android, an toàn thông tin và các công nghệ di động, đồng thời phối hợp tổ chức các cuộc thi, hội thảo và chương trình thực tập doanh nghiệp. Sự ra đời của phòng lab đã góp phần hiện đại hóa cơ sở vật chất, nâng cao chất lượng đào tạo tại PTIT và mở ra nhiều cơ hội cho sinh viên tiếp cận môi trường học tập chuyên nghiệp, cũng như cơ hội làm việc tại các công ty công nghệ hàng đầu. Đây là một phần trong chương trình hợp tác lâu dài giữa PTIT và Samsung.</p>', '2025-05-03 19:41:38', '2025-05-23 03:12:20'),
(36, '1.4', 14, NULL, 'Phòng 104', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301328040-a2104.png?alt=media&token=767d1977-c520-49d7-804f-1a208b61c2c7', NULL, NULL, NULL, '2025-05-03 19:42:12', '2025-05-03 19:42:12'),
(37, '1.5', 14, NULL, 'Phòng 105', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301362514-a2105.png?alt=media&token=a068b877-6bd2-46af-9d5b-8ba90353330b', NULL, NULL, NULL, '2025-05-03 19:42:46', '2025-05-03 19:42:46'),
(38, '1.6', 14, NULL, 'Phòng nghỉ giáo viên', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301410066-pngv1.png?alt=media&token=985390b9-8177-403a-b6dc-372c3036db1e', NULL, NULL, NULL, '2025-05-03 19:43:35', '2025-05-03 19:43:35'),
(39, '2.1', 15, NULL, 'Phòng 201', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301483335-a2201.png?alt=media&token=462296f4-0cbb-458a-b832-c975907e577e', NULL, NULL, NULL, '2025-05-03 19:44:47', '2025-05-03 19:44:47'),
(40, '2.2', 15, NULL, 'Phòng 202', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301686029-a2202.png?alt=media&token=8ec3cffb-8b45-4b16-b7be-91ed3d4831ff', NULL, NULL, '', '2025-05-03 19:45:22', '2025-05-03 19:48:09'),
(41, '2.3', 15, NULL, 'Phòng 203', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301707746-a2203.png?alt=media&token=057817a2-da9d-434a-b9d9-a82d0f64ebe5', NULL, NULL, '', '2025-05-03 19:46:10', '2025-05-03 19:48:31'),
(42, '2.4', 15, NULL, 'Phòng 204', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301744750-a2204.png?alt=media&token=89d69da7-0e10-46f1-9fbb-eac6c8f06570', NULL, NULL, '', '2025-05-03 19:46:34', '2025-05-03 19:49:07'),
(43, '2.5', 15, NULL, 'Phòng 205', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301641336-a2205.png?alt=media&token=8bbe040e-6133-4510-b48c-4f12f42ada2c', NULL, NULL, NULL, '2025-05-03 19:47:24', '2025-05-03 19:47:24'),
(44, '2.6', 15, NULL, 'Phòng 206', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301779938-a2206.png?alt=media&token=3f90615b-06ee-4c94-81c1-7ef3e706de4e', NULL, NULL, NULL, '2025-05-03 19:49:45', '2025-05-03 19:49:45'),
(45, '2.7', 15, NULL, 'Phòng Quản lý giáo dục', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746301816287-a2207.png?alt=media&token=74b5c0f0-b4b1-494a-9889-ae7bf0e26185', NULL, NULL, NULL, '2025-05-03 19:50:20', '2025-05-03 19:50:20'),
(46, '1.1', 3, NULL, 'Ô số 1', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746302549588-o1.png?alt=media&token=46a35726-9705-462c-847d-a675ee3c8b50', NULL, NULL, '<ul><li>Tư vấn, tuyển sinh</li><li>Tiếp nhận yêu cầu, thắc mắc, kiến nghị liên quan tới chứng chỉ, văn bằn</li></ul><p><br></p>', '2025-05-03 20:02:37', '2025-05-03 20:02:37'),
(47, '1.2', 3, NULL, 'Ô số 5', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746302590637-o5.png?alt=media&token=f3149d0e-22e5-49be-8672-c3243bb2d7ee', NULL, NULL, '<ul><li>Thủ tục hành chính, chế độ học tập đối với sinh viên (bảng điểm, ngừng học, thôi học, học lại, bảo lưu, kết quả học tập, rèn luyện, học bổng, học cải thiện điểm, đăng ký thi tốt nghiệp, xét tốt nghiệp; hoãn, chậm nộp học phí,….)</li></ul><p><br></', '2025-05-03 20:03:22', '2025-05-03 20:03:22'),
(48, '1.3', 3, NULL, 'Ô số 6', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746302636786-o6.png?alt=media&token=6b27f0a1-2974-42c0-a885-d9d06c78f19c', NULL, NULL, '<ul><li>Thủ tục hành chính, chế độ HSSV (giấy giới thiệu, giấy xác nhận, ưu tiên mua vé xe buýt, đơn xin cấp miễn giảm học phí, mượn phòng, các chế độ chính sách HSSV, học bổng, khen thưởng,…)</li></ul><p><br></p>', '2025-05-03 20:04:03', '2025-05-03 20:04:03'),
(49, '1.4', 3, NULL, 'Ô số 9, 10, 11', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746302703452-o91011.png?alt=media&token=e2d172be-b2ec-49bb-a582-900c524b65aa', NULL, NULL, '<ul><li>Thu nộp học phí, lệ phí; thanh toán chế độ học bổng, khen thưởng,…</li></ul>', '2025-05-03 20:04:53', '2025-05-03 20:05:10'),
(50, '3.1', 16, NULL, 'Phòng 301', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746619770722-301.png?alt=media&token=497ea36f-d2c4-44c9-a2ff-3e87f1c33531', NULL, NULL, NULL, '2025-05-07 12:09:34', '2025-05-07 12:09:34'),
(51, '3.2', 16, NULL, 'Phòng Nghỉ giáo viên', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746619820201-pngv3.png?alt=media&token=858bc8d6-1cf6-4dbe-b7b3-c0026b212d64', NULL, NULL, NULL, '2025-05-07 12:10:24', '2025-05-07 12:10:24'),
(52, '3.3', 16, NULL, 'Phòng 303', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746619844268-303.png?alt=media&token=84b81c92-e527-4879-9057-6e9d30a0bb9c', NULL, NULL, NULL, '2025-05-07 12:10:48', '2025-05-07 12:10:48'),
(53, '3.4', 16, NULL, 'Phòng 304', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746619874173-304.png?alt=media&token=d2f33e0e-629d-407e-8e22-de48a7f39a4c', NULL, NULL, NULL, '2025-05-07 12:11:18', '2025-05-07 12:11:18'),
(54, '3.5', 16, NULL, 'Phòng 305', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746619895028-305.png?alt=media&token=b598be75-c946-4e45-8159-3e44c1a38f81', NULL, NULL, NULL, '2025-05-07 12:11:46', '2025-05-07 12:11:46'),
(55, '4.1', 17, NULL, 'Phòng 401', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746619955024-401.png?alt=media&token=2c273bd6-c47c-4f26-8c6a-6df7fefc18f5', NULL, NULL, NULL, '2025-05-07 12:12:38', '2025-05-07 12:12:38'),
(56, '4.2', 17, NULL, 'Phòng 402', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620011935-pngv3.png?alt=media&token=9a4ccbfb-1761-4c52-95e7-f248bdf6b9aa', NULL, NULL, NULL, '2025-05-07 12:13:42', '2025-05-07 12:13:42'),
(57, '4.3', 17, NULL, 'Phòng 403', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620074764-303.png?alt=media&token=cf383615-2b71-4689-a9e9-ae869b248e69', NULL, NULL, NULL, '2025-05-07 12:14:39', '2025-05-07 12:14:39'),
(58, '4.4', 17, NULL, 'Phòng 404', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620106628-304.png?alt=media&token=d6c924f9-c193-4279-ab0d-be599755a4ab', NULL, NULL, NULL, '2025-05-07 12:15:10', '2025-05-07 12:15:10'),
(59, '4.5', 17, NULL, 'Phòng 405', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620128842-305.png?alt=media&token=7759e10d-730c-42c9-99f3-032294933aa4', NULL, NULL, NULL, '2025-05-07 12:15:32', '2025-05-07 12:15:32'),
(60, '5.1', 18, NULL, 'Phòng 501', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620164872-301.png?alt=media&token=05cf929e-e394-4c02-b384-75a4ceedaf23', NULL, NULL, NULL, '2025-05-07 12:16:08', '2025-05-07 12:16:08'),
(61, '5.2', 18, NULL, 'Phòng 502', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620194046-pngv3.png?alt=media&token=ca5370b2-2439-4306-8e38-159937d39b85', NULL, NULL, NULL, '2025-05-07 12:16:39', '2025-05-07 12:16:39'),
(62, '5.3', 18, NULL, 'Phòng 503', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620210476-303.png?alt=media&token=e8a03486-d749-4a4e-a80c-1f08bd72f45e', NULL, NULL, NULL, '2025-05-07 12:16:56', '2025-05-07 12:16:56'),
(63, '5.4', 18, NULL, 'Phòng 504', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620238377-304.png?alt=media&token=d841024a-54a3-437c-8b5d-fe48547d24bd', NULL, NULL, NULL, '2025-05-07 12:17:22', '2025-05-07 12:17:22'),
(64, '5.5', 18, NULL, 'Phòng 505', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620259760-305.png?alt=media&token=abbdfde9-216e-4d5f-8144-df405f50f9bf', NULL, NULL, NULL, '2025-05-07 12:17:43', '2025-05-07 12:17:43'),
(65, '6.1', 19, NULL, 'Phòng 601', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620304844-301.png?alt=media&token=00e776ef-dd88-4f42-8ae9-225671090a04', NULL, NULL, NULL, '2025-05-07 12:18:28', '2025-05-07 12:18:28'),
(66, '6.2', 19, NULL, 'Phòng 602', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620322865-pngv3.png?alt=media&token=9baf1813-697f-4da0-9920-37c9b8644854', NULL, NULL, NULL, '2025-05-07 12:18:46', '2025-05-07 12:18:46'),
(67, '6.3', 19, NULL, 'Phòng 603', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620343423-303.png?alt=media&token=48bf0985-464f-4a45-837d-9868a1fcafe5', NULL, NULL, NULL, '2025-05-07 12:19:06', '2025-05-07 12:19:06'),
(68, '6.4', 19, NULL, 'Phòng 604', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620358150-304.png?alt=media&token=d56a53be-efc3-4553-a4a2-54d9c7b088bc', NULL, NULL, NULL, '2025-05-07 12:19:21', '2025-05-07 12:19:21'),
(69, '6.5', 19, NULL, 'Phòng 605', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620371501-305.png?alt=media&token=526338a7-1c47-433b-90e3-98f3b82de5cd', NULL, NULL, NULL, '2025-05-07 12:19:35', '2025-05-07 12:19:35'),
(70, '7.1', 20, NULL, 'Phòng 701', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620403980-301.png?alt=media&token=476ab2a5-cc0f-4066-bbfa-4aa8efb0586c', NULL, NULL, NULL, '2025-05-07 12:20:06', '2025-05-07 12:20:06'),
(71, '7.2', 20, NULL, 'Phòng 702', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620424408-pngv3.png?alt=media&token=89580d17-47b3-45c8-a291-69674dc8b5b7', NULL, NULL, NULL, '2025-05-07 12:20:26', '2025-05-07 12:20:26'),
(72, '7.3', 20, NULL, 'Phòng 703', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620455623-303.png?alt=media&token=a9f46533-df51-4bba-8c40-1f3c9a2c88f0', NULL, NULL, NULL, '2025-05-07 12:20:57', '2025-05-07 12:20:57'),
(73, '7.4', 20, NULL, 'Phòng 704', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620471354-304.png?alt=media&token=36312927-90a5-472d-a0d2-698e38f09fbf', NULL, NULL, NULL, '2025-05-07 12:21:14', '2025-05-07 12:21:14'),
(74, '7.5', 20, NULL, 'Phòng 705', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620491810-305.png?alt=media&token=df915b0c-1365-4c0d-900e-1d8ecdbef6cf', NULL, NULL, NULL, '2025-05-07 12:21:35', '2025-05-07 12:21:35'),
(75, '8.1', 21, NULL, 'Phòng 801a', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620536539-801.png?alt=media&token=6dbb73f7-b054-4c10-b574-ab3464c0c7b0', NULL, NULL, NULL, '2025-05-07 12:22:20', '2025-05-07 12:22:20'),
(76, '8.2', 21, NULL, 'Phòng Nghiên cứu sinh/801', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620584768-phong_ncs.png?alt=media&token=3a8a5cda-7dd3-4951-8fa0-324131642325', NULL, NULL, NULL, '2025-05-07 12:23:08', '2025-05-07 12:23:08'),
(77, '8.3', 21, NULL, 'Phòng 803', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620622940-803.png?alt=media&token=d4ca3df7-46ad-494c-95fd-edc0c83cf5e7', NULL, NULL, NULL, '2025-05-07 12:23:45', '2025-05-07 12:23:45'),
(78, '8.4', 21, NULL, 'Phòng 804', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620648413-804.png?alt=media&token=6f13c5c2-0bd4-40be-b405-96c7f6123beb', NULL, NULL, NULL, '2025-05-07 12:24:12', '2025-05-07 12:24:12'),
(79, '8.5', 21, NULL, 'Phòng Lab Viettel', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620677733-phong_labvt.png?alt=media&token=fa376f72-50b1-4893-ae37-f1757e000843', NULL, NULL, NULL, '2025-05-07 12:24:40', '2025-05-07 12:24:40'),
(80, '8.6', 21, NULL, 'Phòng nghỉ giáo viên', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620705389-pngv8.png?alt=media&token=afb13f40-50cd-41ff-8d38-14c72081c850', NULL, NULL, NULL, '2025-05-07 12:25:08', '2025-05-07 12:25:08'),
(81, '9.1', 22, NULL, 'Bộ môn Hệ thống thông tin', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620750073-bomon_httt.png?alt=media&token=219554bf-3a6a-477d-9835-a27199ce2a7a', NULL, NULL, NULL, '2025-05-07 12:25:53', '2025-05-07 12:25:53'),
(82, '9.2', 22, NULL, 'Bộ môn Công nghệ phần mềm', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620787745-bomon_cnpm.png?alt=media&token=cb778366-48ab-4284-ac5f-090e5cab1ad0', NULL, NULL, NULL, '2025-05-07 12:26:32', '2025-05-07 12:26:32'),
(83, '9.3', 22, 2, 'Khoa Công nghệ thông tin', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620819525-khoa_cntt1.png?alt=media&token=f88526ad-3c67-4667-acb8-82efef5c9424', NULL, NULL, '<ul><li>Khoa Công nghệ thông tin 1 là đơn vị đào tạo trực thuộc Học viện Công nghệ Bưu chính Viễn thông (dưới đây gọi tắt là Học viện) có chức năng đào tạo và nghiên cứu khoa học thuộc lĩnh vực Công nghệ thông tin (Công nghệ thông tin, Công nghệ phần mềm, Hệ thống thông tin, Khoa học máy tính, Kỹ thuật máy tính và An toàn thông tin).</li><li>Các bộ môn thuộc khoa:</li><li class=\"ql-indent-1\">Bộ môn Công nghệ phần mềm: PGS.TS. Nguyễn Mạnh Hùng</li><li class=\"ql-indent-1\">Bộ môn Hệ thống thông tin: PGS.TS Phạm Văn Cường</li><li class=\"ql-indent-1\">Bộ môn Khoa học máy tính: PGS. TS Ngô Xuân Bách</li><li class=\"ql-indent-1\">Bộ môn An toàn thông tin: TS. Hoàng Xuân Dậu</li><li class=\"ql-indent-1\">Trợ lý khoa: Bà Đặng Thị Ngọc Phương</li><li class=\"ql-indent-1\">Địa chỉ: Tầng 9, nhà A2, CSHĐ. Điện thoại: 024.38545 604 (090 200 9078)</li></ul>', '2025-05-07 12:27:26', '2025-05-07 12:45:40'),
(84, '9.4', 22, 2, 'Khoa Quản trị Kinh doanh', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620894215-khoa_qtkd1.png?alt=media&token=7f9f5504-b529-49ea-98ad-a6f417df19ec', NULL, NULL, '<ul><li>Khoa Quản trị kinh doanh 1 là đơn vị đào tạo trực thuộc Học viện Công nghệ Bưu chính Viễn thông (dưới đây gọi tắt là Học viện) có chức năng đào tạo và nghiên cứu khoa học thuộc lĩnh vực quản trị kinh doanh.</li><li>Các bộ môn thuộc khoa:</li><li class=\"ql-indent-1\">Bộ môn Kinh tế: TS. Vũ Trọng Phong</li><li class=\"ql-indent-1\">Bộ môn Quản trị: TS. Trần Thị Thập</li><li>Trợ lý khoa: Bà Ngô Thị Lê Vân</li><li>Địa chỉ: Tầng 9, nhà A2, CSHĐ. Điện thoại: 024.38548 333 (091 242 7310)</li></ul>', '2025-05-07 12:28:17', '2025-05-07 12:45:45'),
(85, '9.6', 22, NULL, 'Bộ môn Kinh tế', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620915054-bomon_kt.png?alt=media&token=89cdc79c-a72a-44a3-8dd6-312cd14f7a8e', NULL, NULL, NULL, '2025-05-07 12:28:37', '2025-05-07 12:28:37'),
(86, '9.7', 22, NULL, 'Bộ môn Xử lý tín hiệu truyền thông', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620936037-bomon_xlthtt.png?alt=media&token=e333c061-597c-4f8d-89e7-1a2cf9f6a62d', NULL, NULL, NULL, '2025-05-07 12:28:59', '2025-05-07 12:28:59'),
(87, '9.8', 22, 2, 'Khoa Kỹ Thuật Điện Tử', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620955156-khoa_ktdt1.png?alt=media&token=69653542-1a64-4a8e-b348-3ff05d18c274', NULL, NULL, '<ul><li>Khoa Kỹ thuật Điện tử 1 là đơn vị đào tạo trực thuộc Học viện Công nghệ Bưu chính Viễn thông (dưới đây gọi tắt là Học viện) có chức năng đào tạo và nghiên cứu khoa học thuộc lĩnh vực Điện – Điện tử.</li><li>Các bộ môn thuộc khoa:</li><li class=\"ql-indent-1\">Bộ môn Điện tử máy tính: TS. Nguyễn Trung Hiếu</li><li class=\"ql-indent-1\">Bộ môn Xử lý tín hiệu và Truyền thông: TS. Ngô Đức Thiện</li></ul>', '2025-05-07 12:29:21', '2025-05-07 12:45:23'),
(88, '9.9', 22, NULL, 'Bộ môn Marketing', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746620988649-bomon_mkt.png?alt=media&token=508d4fb7-0df3-4e48-9f5d-4dc114528797', NULL, NULL, NULL, '2025-05-07 12:29:52', '2025-05-07 12:29:52'),
(89, '10.1', 23, NULL, 'Bộ môn chuyển mạch/ Bộ môn mạng viễn thông', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746621069936-bomon_cm_mvt.png?alt=media&token=5202216f-95d4-429a-ae1c-00d9d6fef123', NULL, NULL, NULL, '2025-05-07 12:31:12', '2025-05-07 12:31:12'),
(90, '10.2', 23, NULL, 'Văn phòng Khoa Viễn thông', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746621091025-vp_khoa_vt.png?alt=media&token=cd51788f-ef5d-4d62-8c9b-133b62301422', NULL, NULL, NULL, '2025-05-07 12:31:33', '2025-05-07 12:31:33'),
(91, '10.3', 23, 2, 'Khoa Viễn thông 1', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746621116201-khoa_vt1.png?alt=media&token=5fe3b6e9-9121-4800-8d46-9acd79de4a11', NULL, NULL, '<ul><li>Khoa Viễn thông 1 là đơn vị đào tạo trực thuộc Học viện Công nghệ Bưu chính Viễn thông (dưới đây gọi tắt là Học viện) có chức năng đào tạo và nghiên cứu khoa học thuộc lĩnh vực điện tử truyền thông.</li><li>Các bộ môn thuộc khoa:</li><li class=\"ql-indent-1\">Bộ môn Mạng viễn thông: TS. Hoàng Trọng Minh</li><li class=\"ql-indent-1\">Bộ môn Thông tin Vô tuyến: PGS.TS. Đặng Thế Ngọc</li><li class=\"ql-indent-1\">Bộ môn Tín hiệu và Hệ thống: PGS.TS. Lê Hải Châu – Phụ trách bộ môn</li><li>Trợ lý khoa: Bà Nguyễn Thị Phương Dung</li><li>Địa chỉ: Tầng 10, nhà A2, CSHĐ. Điện thoại: 024.38549 352</li></ul>', '2025-05-07 12:32:05', '2025-05-07 12:45:14'),
(92, '10.4', 23, 2, 'Khoa Tài chính Kế toán', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746621146596-khoa_tckt.png?alt=media&token=c2f0b75c-e216-4b09-b831-4da14c60cd51', NULL, NULL, '<ul><li>Khoa Tài chính Kế toán 1 là đơn vị đào tạo trực thuộc Học viện Công nghệ Bưu chính Viễn thông (dưới đây gọi tắt là Học viện) có chức năng đào tạo và nghiên cứu khoa học thuộc lĩnh vực tài chính, kế toán, kiểm toán.</li><li>Các bộ môn thuộc khoa:</li><li class=\"ql-indent-1\">Bộ môn Tài chính: TS. Vũ Quang Kết</li><li class=\"ql-indent-1\">Bộ môn Kế toán và Kiểm toán: TS. Lê Thị Ngọc Phương</li><li>Trợ lý khoa: Trần Thanh Ngọc</li><li>Địa chỉ: Tầng 10, nhà A2, CSHĐ. Điện thoại: 024.33512254 (0945 045 856)</li></ul>', '2025-05-07 12:32:31', '2025-05-07 12:45:02'),
(93, '10.5', 23, 2, 'Khoa An toàn thông tin', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746621172432-khoa_attt.png?alt=media&token=6667fc2f-cd77-468a-9e06-71824cdf9542', NULL, NULL, '<ul><li>Khoa An toàn thông tin là đơn vị đào tạo thuộc Học viện Công nghệ Bưu chính Viễn thông; có chức năng đào tạo và nghiên cứu khoa học trong lĩnh vực An toàn thông tin.</li><li>Trưởng khoa: PGS.TS Hoàng Xuân Dậu</li><li>Email: dauhx@ptit.edu.vn</li><li>Địa chỉ: Tầng 10, nhà A2</li></ul>', '2025-05-07 12:32:54', '2025-05-07 12:44:57'),
(94, '10.6', 23, 1, 'Khoa Quốc tế và Đào tạo sau Đại học', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746621203218-khoa_qtdtsdh.png?alt=media&token=581e52a6-6ec7-478d-970e-fdac7f9e2616', NULL, NULL, '<ul><li>Khoa QT&amp;ĐTSĐH có chức năng tổ chức đào tạo sau đại học cấp thạc sĩ và tiến sĩ;</li><li>Tổ chức các khóa học quốc tế chuyên đề nâng cao và dài hạn (bao gồm cấp chứng chỉ và cấp bằng các loại), đối tượng là sinh viên, học viên nước ngoài và Việt nam, giảng dạy bằng ngôn ngữ tiếng Anh.</li><li>Địa chỉ: Tầng 10, nhà A2. Điện thoại: 024.33512254</li></ul>', '2025-05-07 12:33:25', '2025-05-07 12:41:43'),
(95, '10.7', 23, 2, 'Khoa Cơ bản 1', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746621230379-khoa_cb1.png?alt=media&token=2ec5f572-b558-48d2-a94d-8ef4472410d6', NULL, NULL, '<ul><li>Khoa Cơ bản 1 là đơn vị đào tạo trực thuộc Học viện Công nghệ Bưu chính Viễn thông (dưới đây gọi tắt là Học viện) có chức năng đào tạo và nghiên cứu khoa học thuộc lĩnh vực khoa học cơ bản, Ngoại ngữ và Giáo dục thể chất – Quốc phòng.</li><li>Các bộ môn thuộc khoa:</li><li class=\"ql-indent-1\">Bộ môn Toán</li><li class=\"ql-indent-1\">Bộ môn Vật lý: TS. Lê Thị Minh Thanh</li><li class=\"ql-indent-1\">Bộ môn Lý luận chính trị: ThS. Đào Mạnh Ninh</li><li class=\"ql-indent-1\">Bộ môn Ngoại ngữ: TS. Nguyễn Thị Thiết (Quyền trưởng bộ môn)</li><li class=\"ql-indent-1\">Bộ môn Giáo dục thể chất – QP: ThS. Nguyễn Đức Thịnh</li><li>Trợ lý khoa: Bà Hoàng Hồng Hạnh</li><li>Địa chỉ: Tầng 10, nhà A2, CSHĐ. Điện thoại: 024.33820 856 (0914 571 616)</li></ul>', '2025-05-07 12:33:53', '2025-05-07 12:44:28'),
(96, '10.8', 23, NULL, 'Bộ môn Khoa cơ bản', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1746621262864-bomon_kcb.png?alt=media&token=5c2d9d0b-a15b-4bfd-b7bb-a770e8299d7c', NULL, NULL, '', '2025-05-07 12:34:27', '2025-05-07 12:53:57'),
(97, '1.0', 31, NULL, 'Data Center', NULL, NULL, NULL, NULL, '2025-05-25 06:39:35', '2025-05-25 06:39:35'),
(98, '1.1', 31, NULL, 'Sảnh tòa nhà A3', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748419430417-sanha3.png?alt=media&token=8d0ca859-da69-491d-931d-4e63b73bd0b7', NULL, NULL, NULL, '2025-05-28 08:03:59', '2025-05-28 08:03:59'),
(99, '1.2', 31, NULL, 'Phòng đọc', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748419463074-pdoc.png?alt=media&token=ed209bae-b761-4a0f-ae1b-eae676fc8a4f', NULL, NULL, NULL, '2025-05-28 08:04:26', '2025-05-28 08:04:26'),
(100, '1.3', 31, NULL, 'Trung tâm Thông tin Thư viện', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748419509651-tttttv.png?alt=media&token=f5a01cc0-266e-4237-8337-8ba2927090b4', NULL, NULL, '<ul><li>Chức năng và nhiệm vụ: Trung tâm có chức năng quản lý chuyên môn, nghiệp vụ về thông tin – thư viện trong toàn Học viện; tổ chức và quản lý công tác thông tin – thư viện phục vụ hoạt động đào tạo và nghiên cứu khoa học tại Cơ sở Hà Đông.</li><li>Quản lý, tổ chức khai thác, sử dụng trang thiết bị thí nghiệm – thực hành do Học viện giao phục vụ hoạt động đào tạo, nghiên cứu khoa học tại Cơ sở Hà Đông.</li><li>Xây dựng, quản lý và phát triển hệ thống mạng Internet, các ứng dụng công nghệ thông tin phục vụ cho công tác quản lý, đào tạo và nghiên cứu khoa học tại Khối Quản lý và Đào tạo phía Bắc (Khối).</li><li>Địa chỉ: Tầng 1, nhà A1,A3 CSHĐ. Điện thoại: 024.38549 352</li></ul><p><br></p>', '2025-05-28 08:05:13', '2025-05-28 08:05:13'),
(101, '2.1A', 32, NULL, 'Phòng 201A', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748419703140-201a.png?alt=media&token=9f635b45-9c9e-453e-aa0e-63f76c4cb389', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:09:44', '2025-05-28 08:10:55'),
(102, '2.1B', 32, NULL, 'Phòng 201B', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748419901564-201b.png?alt=media&token=fa73568d-e1de-422a-b10d-88c28e256ad6', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:11:56', '2025-05-28 08:11:56'),
(103, '2.2', 32, NULL, 'Phòng 202', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748419946975-202.png?alt=media&token=08da20a9-ace5-4ac1-89bb-956cde62e9a5', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:13:20', '2025-05-28 08:13:20'),
(104, '2.3', 32, NULL, 'Phòng nghỉ giáo viên Tầng 2 A3', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420048607-pngv.png?alt=media&token=513e93ad-6169-4213-8380-a5824a257b7c', NULL, NULL, NULL, '2025-05-28 08:14:14', '2025-05-28 08:14:14'),
(105, '2.4', 32, NULL, 'Phòng 204', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420073948-204.png?alt=media&token=5122f940-2ccd-4595-af98-2177e07ea25d', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:14:40', '2025-05-28 08:14:40'),
(106, '2.5', 32, NULL, 'Phòng 205', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420103397-205.png?alt=media&token=52f6f8e6-3955-435d-8baf-386618770526', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:15:14', '2025-05-28 08:15:14');
INSERT INTO `Rooms` (`id`, `roomId`, `floorId`, `navigationId`, `name`, `image`, `modelURL`, `modelPublicId`, `description`, `createdAt`, `updatedAt`) VALUES
(107, '2.6', 32, NULL, 'Phòng 206', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420131278-206.png?alt=media&token=0456ede8-b153-4d4c-bd8d-57a45d869cdb', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:15:36', '2025-05-28 08:15:36'),
(108, '2.7', 32, NULL, 'Phòng 207', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420160336-207.png?alt=media&token=8eac6f18-e166-4ef5-80c3-ea478241bea1', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:16:08', '2025-05-28 08:16:08'),
(109, '2.8', 32, NULL, 'Phòng 208', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420182517-208.png?alt=media&token=2f75f9ca-d466-422d-88f4-471427cf08c4', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:16:29', '2025-05-28 08:16:29'),
(110, '3.3', 33, NULL, 'Phòng 303', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420433518-303.png?alt=media&token=0175e3db-486f-476f-91ee-2ba0afc6bca6', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:20:39', '2025-05-28 08:20:39'),
(111, '3.4', 33, NULL, 'Phòng 304', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420452286-304.png?alt=media&token=1ca3f83f-f0eb-4203-a403-399b5450538a', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:27:42', '2025-05-28 08:27:42'),
(112, '3.5', 33, NULL, 'Phòng 305', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420893565-305.png?alt=media&token=86734fcc-607e-4a1f-8c83-9d1949c2353a', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:28:17', '2025-05-28 08:28:17'),
(113, '3.6', 33, NULL, 'Phòng 306', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420952115-306.png?alt=media&token=2e7f146f-7214-4a86-809a-2b9c68340bbf', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:29:17', '2025-05-28 08:29:17'),
(114, '3.8', 33, NULL, 'Phòng 308', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420983800-308.png?alt=media&token=b559452d-7fd3-4674-8b87-c6b0eb194ad1', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:29:46', '2025-05-28 08:29:46'),
(115, '3.9', 33, NULL, 'Phòng 309', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748420997576-309.png?alt=media&token=48b42d74-8bfa-47b2-ad3c-b0e2e18e466e', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:30:01', '2025-05-28 08:30:01'),
(116, '3.11', 33, NULL, 'Phòng 311', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421030186-311.png?alt=media&token=3fb9c092-ef30-4198-a8a4-8e3ca893b58b', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:30:33', '2025-05-28 08:30:33'),
(117, '4.1', 34, NULL, 'Phòng 401', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421162628-401.png?alt=media&token=c091a98f-8a2c-4ff8-b66b-b9d37381c594', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:32:46', '2025-05-28 08:32:46'),
(118, '4.2', 34, NULL, 'Phòng 402', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421176061-402.png?alt=media&token=beca71e3-b47e-409a-b5b6-1cc1ccb3bad9', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:33:01', '2025-05-28 08:33:01'),
(119, '4.3', 34, NULL, 'Phòng 403', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421189374-403.png?alt=media&token=c20e6fc8-1e02-4be3-97e0-fe3b83f3b7ff', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:33:19', '2025-05-28 08:33:19'),
(120, '4.4', 34, NULL, 'Phòng 404', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421211272-404.png?alt=media&token=586b8279-6b97-47b3-993f-fda7b47a3f68', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:33:34', '2025-05-28 08:33:34'),
(121, '4.5', 34, NULL, 'Phòng 405', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421233569-405.png?alt=media&token=808ce496-7206-45e3-b9a2-046fe60034d2', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:33:56', '2025-05-28 08:33:56'),
(122, '4.6', 34, NULL, 'Phòng 406', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421260915-406.png?alt=media&token=5536b762-38e1-48c0-92c4-5dc470acd941', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:34:24', '2025-05-28 08:34:24'),
(123, '4.7', 34, NULL, 'Phòng 407', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421277350-407.png?alt=media&token=f26d74b3-71b0-43ae-9fd8-64320abefc99', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:34:44', '2025-05-28 08:34:44'),
(124, '4.8', 34, NULL, 'Phòng 408', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421298436-408.png?alt=media&token=493d0d56-e7a5-4b4e-8c73-15b38218644e', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:35:01', '2025-05-28 08:35:01'),
(125, '4.9', 34, NULL, 'Phòng 409', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421315283-409.png?alt=media&token=7c3fdcea-34b0-4c03-9c65-90022d704e67', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:35:18', '2025-05-28 08:35:18'),
(126, '4.11', 34, NULL, 'Phòng 411', 'https://firebasestorage.googleapis.com/v0/b/whatapps-clone-c9c98.appspot.com/o/files%2F1748421332981-411.png?alt=media&token=71a06ec4-caf3-4b1d-9fb6-8358d7afc09b', NULL, NULL, '<p>	Phòng học tại PTIT mang nét thiết kế hiện đại, tối giản nhưng vẫn đảm bảo đầy đủ tiện nghi phục vụ học tập. Không gian rộng rãi, thoáng đãng với sức chứa từ 40 đến 80 sinh viên, được bố trí ghế bàn liền kề, sắp xếp ngay ngắn theo từng hàng, hướng về phía bục giảng.</p><p>	Một phòng học tiêu chuẩn có diện tích khoảng <strong>60 đến 80 mét vuông</strong>, với <strong>chiều dài dao động từ 10 đến 12 mét</strong>, <strong>chiều rộng từ 6 đến 7 mét</strong>. Tỷ lệ chiều dài – chiều rộng được thiết kế hợp lý để đảm bảo mọi sinh viên trong lớp đều có tầm nhìn tốt đến bảng giảng và màn chiếu. </p><p>	Mỗi phòng đều được trang bị máy chiếu, bảng trắng hoặc bảng đen, cùng micro và hệ thống loa hỗ trợ giảng dạy. Điều hòa hai chiều được lắp đặt để đảm bảo nhiệt độ ổn định, phù hợp với cả mùa hè và mùa đông. Một số phòng còn có Wi-Fi mạnh và ổ cắm điện tại từng dãy bàn, thuận tiện cho sinh viên sử dụng laptop trong các tiết học chuyên ngành.</p>', '2025-05-28 08:35:36', '2025-05-28 08:35:36');

-- --------------------------------------------------------

--
-- Table structure for table `Scenes`
--

CREATE TABLE `Scenes` (
  `id` int(11) NOT NULL,
  `floorId` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `panorama` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT current_timestamp(),
  `updatedAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Scenes`
--

INSERT INTO `Scenes` (`id`, `floorId`, `title`, `panorama`, `createdAt`, `updatedAt`) VALUES
(27, 35, 'can_tin', 'uploads/can_tin.jpg', '2025-05-28 20:06:33', '2025-05-28 20:06:33'),
(28, 12, 'A2105', '/uploads/A2105.jpg', '2025-06-01 04:56:39', '2025-06-01 04:56:39'),
(29, 12, 'A2G01', '/uploads/A2G01.jpg', '2025-06-01 04:56:39', '2025-06-01 04:56:39'),
(30, 24, 'A2105', '/uploads/A2105.jpg', '2025-06-21 00:41:47', '2025-06-21 00:41:47'),
(31, 24, 'A2G01', '/uploads/A2G01.jpg', '2025-06-21 00:41:47', '2025-06-21 00:41:47'),
(32, 24, 'can_tin', '/uploads/can_tin.jpg', '2025-06-21 00:41:47', '2025-06-21 00:41:47'),
(33, 24, 'A2105', '/uploads/A2105.jpg', '2025-06-21 00:41:56', '2025-06-21 00:41:56'),
(34, 24, 'A2G01', '/uploads/A2G01.jpg', '2025-06-21 00:41:56', '2025-06-21 00:41:56'),
(35, 24, 'can_tin', '/uploads/can_tin.jpg', '2025-06-21 00:41:56', '2025-06-21 00:41:56'),
(36, 24, 'cie', '/uploads/cie.jpg', '2025-06-21 00:42:30', '2025-06-21 00:42:30'),
(37, 24, 'hoi_truong_a2', '/uploads/hoi_truong_a2.jpg', '2025-06-21 00:42:30', '2025-06-21 00:42:30'),
(38, 3, 'vp1c', '/uploads/vp1c.jpg', '2025-06-21 00:57:53', '2025-06-21 00:57:53'),
(39, 40, 'phong_hoc_lon_a2', '/uploads/phong_hoc_lon_a2.jpg', '2025-06-21 02:28:29', '2025-06-21 02:28:29'),
(40, 40, 'sanh_a2_1', '/uploads/sanh_a2_1.jpg', '2025-06-21 02:28:29', '2025-06-21 02:28:29');

-- --------------------------------------------------------

--
-- Table structure for table `Sequelizemeta`
--

CREATE TABLE `Sequelizemeta` (
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `Sequelizemeta`
--

INSERT INTO `Sequelizemeta` (`name`) VALUES
('20250322024456-create-user.js');

-- --------------------------------------------------------

--
-- Table structure for table `Users`
--

CREATE TABLE `Users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL DEFAULT current_timestamp(),
  `updatedAt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Users`
--

INSERT INTO `Users` (`id`, `name`, `email`, `password`, `role`, `createdAt`, `updatedAt`) VALUES
(1, 'PTIT Admin', 'admin@ptit.edu.vn', '123456', 'admin', '0000-00-00 00:00:00', '0000-00-00 00:00:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Buildings`
--
ALTER TABLE `Buildings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Floors`
--
ALTER TABLE `Floors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Hotspots`
--
ALTER TABLE `Hotspots`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_hotspot_scene` (`scene`);

--
-- Indexes for table `Navigations`
--
ALTER TABLE `Navigations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Rooms`
--
ALTER TABLE `Rooms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `Scenes`
--
ALTER TABLE `Scenes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_scene_floor` (`floorId`);

--
-- Indexes for table `Sequelizemeta`
--
ALTER TABLE `Sequelizemeta`
  ADD PRIMARY KEY (`name`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `Users`
--
ALTER TABLE `Users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Buildings`
--
ALTER TABLE `Buildings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `Floors`
--
ALTER TABLE `Floors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `Hotspots`
--
ALTER TABLE `Hotspots`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Navigations`
--
ALTER TABLE `Navigations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `Rooms`
--
ALTER TABLE `Rooms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=128;

--
-- AUTO_INCREMENT for table `Scenes`
--
ALTER TABLE `Scenes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `Users`
--
ALTER TABLE `Users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Hotspots`
--
ALTER TABLE `Hotspots`
  ADD CONSTRAINT `fk_hotspot_scene` FOREIGN KEY (`scene`) REFERENCES `Scenes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `Scenes`
--
ALTER TABLE `Scenes`
  ADD CONSTRAINT `fk_scene_floor` FOREIGN KEY (`floorId`) REFERENCES `Floors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
