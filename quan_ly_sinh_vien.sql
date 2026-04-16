-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1:3307
-- Thời gian đã tạo: Th4 16, 2026 lúc 05:57 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `quan_ly_sinh_vien`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lop`
--

CREATE TABLE `lop` (
  `id` int(11) NOT NULL,
  `ten` varchar(100) DEFAULT NULL,
  `quantity` smallint(6) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `lop`
--

INSERT INTO `lop` (`id`, `ten`, `quantity`, `created_at`) VALUES
(1, 'CNTT1', 30, '2026-04-16 02:46:45'),
(2, 'CNTT2', 25, '2026-04-16 02:46:45'),
(3, 'CNTT3', 20, '2026-04-16 02:46:45');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `mon_hoc`
--

CREATE TABLE `mon_hoc` (
  `id` int(11) NOT NULL,
  `ten_mon` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `mon_hoc`
--

INSERT INTO `mon_hoc` (`id`, `ten_mon`) VALUES
(1, 'Toan'),
(2, 'Ly'),
(3, 'Hoa');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sinh_vien`
--

CREATE TABLE `sinh_vien` (
  `id` int(11) NOT NULL,
  `ho_ten` varchar(255) DEFAULT NULL,
  `ngay_sinh` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `email` varchar(255) DEFAULT NULL,
  `mon_hoc_id` int(11) DEFAULT NULL,
  `lop_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `sinh_vien`
--

INSERT INTO `sinh_vien` (`id`, `ho_ten`, `ngay_sinh`, `created_at`, `email`, `mon_hoc_id`, `lop_id`) VALUES
(1, 'Nguyễn Văn Anh', '2003-05-15', '2026-04-16 02:46:45', 'anhnv@gmail.com', 1, 1),
(2, 'Trần Thị Bích', '2003-02-12', '2026-04-16 02:46:45', 'bichtv@gmail.com', 2, 1),
(3, 'Lê Văn Cường', '2003-03-20', '2026-04-16 02:46:45', 'cuonglv@gmail.com', 3, 2),
(4, 'Phạm Thị Diệp', '2003-04-10', '2026-04-16 02:46:45', 'dieppt@gmail.com', 1, 2),
(5, 'Hoàng Văn Em', '2003-08-05', '2026-04-16 02:46:45', 'emhv@gmail.com', 2, 3),
(6, 'Nguyễn Thị Phương', '2003-06-25', '2026-04-16 02:46:45', 'phuongnt@gmail.com', 3, 3),
(7, 'Trần Văn Giang', '2003-07-14', '2026-04-16 02:46:45', 'giangtv@gmail.com', 1, 1),
(8, 'Lê Thị Hoa', '2003-09-08', '2026-04-16 02:46:45', 'hoalt@gmail.com', 2, 2),
(9, 'Phạm Văn Hùng', '2003-11-09', '2026-04-16 02:46:45', 'hungpv@gmail.com', 3, 3),
(10, 'Hoàng Thị Jasmine', '2003-10-22', '2026-04-16 02:46:45', 'jasmineht@gmail.com', 1, 1),
(11, 'Nguyễn Văn Khánh', '2003-01-11', '2026-04-16 02:46:45', 'khanhnv@gmail.com', 2, 2),
(12, 'Trần Thị Linh', '2003-12-18', '2026-04-16 02:46:45', 'linhtt@gmail.com', 3, 3),
(13, 'Lê Văn Minh', '2003-05-13', '2026-04-16 02:46:45', 'minhlv@gmail.com', 1, 1),
(14, 'Phạm Thị Nga', '2003-02-24', '2026-04-16 02:46:45', 'ngapt@gmail.com', 2, 2),
(15, 'Hoàng Văn Oai', '2003-03-30', '2026-04-16 02:46:45', 'oaihv@gmail.com', 3, 3),
(16, 'Nguyễn Thị Phượng', '2003-04-16', '2026-04-16 02:46:45', 'phuongnt2@gmail.com', 1, 1),
(17, 'Trần Văn Quân', '2003-05-17', '2026-04-16 02:46:45', 'quantv@gmail.com', 2, 2),
(18, 'Lê Thị Rose', '2003-06-18', '2026-04-16 02:46:45', 'roselt@gmail.com', 3, 3),
(19, 'Phạm Văn Sang', '2003-07-19', '2026-04-16 02:46:45', 'sangpv@gmail.com', 1, 1),
(20, 'Hoàng Thị Tâm', '2003-08-20', '2026-04-16 02:46:45', 'tamht@gmail.com', 2, 2);


--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `lop`
--
ALTER TABLE `lop`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `mon_hoc`
--
ALTER TABLE `mon_hoc`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `sinh_vien`
--
ALTER TABLE `sinh_vien`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mon_hoc_id` (`mon_hoc_id`),
  ADD KEY `lop_id` (`lop_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `lop`
--
ALTER TABLE `lop`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `mon_hoc`
--
ALTER TABLE `mon_hoc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `sinh_vien`
--
ALTER TABLE `sinh_vien`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `sinh_vien`
--
ALTER TABLE `sinh_vien`
  ADD CONSTRAINT `sinh_vien_ibfk_1` FOREIGN KEY (`mon_hoc_id`) REFERENCES `mon_hoc` (`id`),
  ADD CONSTRAINT `sinh_vien_ibfk_2` FOREIGN KEY (`lop_id`) REFERENCES `lop` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;