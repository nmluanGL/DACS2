-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost:3307
-- Thời gian đã tạo: Th12 24, 2024 lúc 02:49 PM
-- Phiên bản máy phục vụ: 8.0.30
-- Phiên bản PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `doan_web`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chitiet_donhang`
--

CREATE TABLE `chitiet_donhang` (
  `id` int NOT NULL,
  `ma_donhang` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `ten_san_pham` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `so_luong` int DEFAULT NULL,
  `gia` decimal(10,2) DEFAULT NULL,
  `tong` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chitiet_donhang`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `dangnhap`
--

CREATE TABLE `dangnhap` (
  `id` int NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nguoi_dung` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mat_khau` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `vai_tro` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `dangnhap`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danhmuc`
--

CREATE TABLE `danhmuc` (
  `MaDM` int NOT NULL,
  `TenDM` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `danhmuc`
--

INSERT INTO `danhmuc` (`MaDM`, `TenDM`) VALUES
(1, 'Điện Thoại'),
(2, 'Ốp lưng'),
(3, ' Phụ kiện');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `donhang`
--

CREATE TABLE `donhang` (
  `ma_donhang` int NOT NULL,
  `ho_ten` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dia_chi` text COLLATE utf8mb4_unicode_ci,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dien_thoai` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tong_tien` decimal(10,2) NOT NULL,
  `trang_thai` enum('Chờ xử lý','Đã xác nhận','Đang giao','Đã giao','Đã hủy') COLLATE utf8mb4_unicode_ci DEFAULT 'Chờ xử lý',
  `ngay_tao` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `donhang`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `giohang`
--

CREATE TABLE `giohang` (
  `id` int NOT NULL,
  `dangnhap_id` int NOT NULL,
  `maytinh_id` int NOT NULL,
  `so_luong` int NOT NULL DEFAULT '1',
  `ngay_them` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `giohang`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khachhang`
--

CREATE TABLE `khachhang` (
  `id` int NOT NULL,
  `ten` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dia_chi` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `so_dien_thoai` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ngay_tao` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `dangnhap_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int DEFAULT '0',
  `price` decimal(10,2) NOT NULL,
  `man_hinh` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cpu` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ram` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `luu_tru` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pin` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `image`, `name`, `category`, `stock`, `price`, `man_hinh`, `cpu`, `ram`, `luu_tru`, `pin`, `created_at`) VALUES
(43, 'upload/Acer Aspire 3.webp', 'Acer Aspire 3', 'Acer', 120, 1320.00, '15.6 inch', 'Ryzen 7', '16GB', ' 512GB SSD', ' 45Wh', '2024-12-22 13:45:35'),
(44, 'upload/Acer Aspire 5 m.jpg', 'Acer Aspire 5', 'Acer', 122, 1370.00, ' 15.6 inch', 'Core i5', '16GB', '512GB', '50Kw', '2024-12-22 13:48:26'),
(45, 'upload/Acer Aspire 7.webp', 'Acer Aspire 7', 'Acer', 133, 1570.00, ' 15.6 inch', 'Core i5', '16GB', ' 512GB SSD', ' 45Wh', '2024-12-22 13:49:38'),
(46, 'upload/Acer Aspire Lite - AL15-51M-75E2(i7-1165G7).webp', 'Acer Aspire Lite', 'Acer', 223, 1400.00, '14 inch HD', 'i7-1165G7', '16GB', '512GB', '50Kw', '2024-12-22 13:53:45'),
(47, 'upload/Acer Gaming Nitro 16 Phoneix.webp', 'Acer Gaming Nitro 16 Phoniex', 'Acer', 222, 2500.00, '16 inch', 'Ryzen 5', '16GB', ' 512GB SSD', '50Kw', '2024-12-22 14:16:19'),
(48, 'upload/Acer Gaming Predator Helios 16.jpg', 'Acer Gaming Peradox Helios 16', 'Acer', 333, 2500.00, '15.6 inch', 'Core i9', '16GB', ' 512GB SSD', '50Kw', '2024-12-22 14:17:37'),
(49, 'uploads/Apple Macbook Pro 16 M3.webp', 'Apple Macbook Pro 16 ', 'Apple', 111, 4500.00, ' 16.2 inch', 'M3 Max', '48GB', '512GB', '50Kw', '2024-12-22 14:20:17'),
(50, 'upload/Apple Macbook Air M2.webp', 'Apple Macbook Air M2', 'Apple', 50, 1700.00, ' 13.6 inch', 'M2', '16GB', '512GB', ' 45Wh', '2024-12-22 14:22:18'),
(51, 'upload/Apple Macbook Mini M2 PRO.webp', 'Apple Macbook mini M2 Pro', 'Apple', 122, 1790.00, '14 inch HD', 'M2', '16GB', ' 512GB SSD', ' 45Wh', '2024-12-22 14:26:08'),
(52, 'upload/MacBook Pro 14 2023.jpg', 'Apple MacBook Pro 14', 'Apple', 23, 2500.00, '14.2 inch', 'M2 Pro', '48GB', '512GB', '50Kw', '2024-12-22 14:27:50'),
(53, 'upload/Apple Macbook Pro 16.webp', 'Apple Macbook Pro 16', 'Apple', 25, 2000.00, '14 inch HD', 'M2', '32GB', ' 512GB SSD', ' 45Wh', '2024-12-22 14:29:41'),
(54, 'upload/Apple Macbook Mini.webp', 'Macbook Mini', 'Apple', 23, 2000.00, '14 inch HD', 'M2', '32GB', ' 512GB SSD', ' 45Wh', '2024-12-23 01:52:37'),
(55, 'upload/Air M2.jpg', 'Macbook Air', 'Apple', 11, 2500.00, '14 inch HD', 'M2', '48GB', '512GB', ' 45Wh', '2024-12-23 01:55:48'),
(56, 'upload/Asus Gaming ROG Zephyrus Duo 16.jpg', 'Asus Gaming ROG Zephyrus Duo 16', 'Asus', 22, 2300.00, '14 inch kết hợp độ phủ màu DCI-P3', 'AMD Ryzen 9 7945HX (64MB L3 cache, up to 5.4GHz, 16 lõi / 32 luồng)', 'DDR5-32GB', 'SSD 512GB', '90WHrs, 4S1P, 4-cell Li-ion', '2024-12-23 02:00:05'),
(57, 'upload/Asus Gaming ROG Strix G16.jpg', 'Asus Gaming Strix G16', 'Asus', 1, 3500.00, '16 inches', 'Intel Raptor Lake i9-14900HX', 'DDR5-5600 SO-DIMM  64GB', '2TB SSD', '90WHrs, 4S1P, 4-cell Li-ion', '2024-12-23 02:03:05'),
(58, 'upload/Asus TUF Gaming F15.jpg', 'Asus TUF F15', 'Asus', 25, 746.00, '15.6 inches', 'Intel Core i5-12500H 2.5 GHz (18M Cache, up to 4.5 GHz, 12 lõi: 4 P-cores và 8 E-cores)', 'DDR4-3200 16GB', ' 512GB SSD', '56WHrs, 4S1P, 4-cell Li-ion', '2024-12-23 02:10:19'),
(59, 'upload/Rog g16.webp', 'Asus ROG Zephyrus G16', 'Asus', 33, 3103.00, '16 inches', 'AMD Ryzen AI 9 HX 370 2.0GHz (36MB Cache, up to 5.1GHz, 12 lõi, 24 luồng) AMD Ryzen AI up to 81 TOPs', 'LPDDR5X Onboard  32GB', 'SSD 1TB', '90WHrs, 4S1P, 4-cell Li-ion', '2024-12-23 02:15:33'),
(60, 'upload/Asus Vivobook S14 OLED.jpg', 'Asus Vivobook S14 OLED', 'Asus', 22, 2100.00, ' 14 inches', 'Intel Core Ultra 5 226V 16GB 2.1 GHz (8MB Cache, up to 4.5 GHz, 8 lõi, 8 luồng)', ' LPDDR5X 16GB', '512GB Pcle', '75WHrs, 4S1P, 4-cell Li-ion', '2024-12-23 02:19:28'),
(61, 'upload/Asus Zenbook S 13 OLED.jpg', 'Asus Zenbook S 13 OLED', 'Asus', 44, 1572.00, '13.3 inches', 'Intel Core Ultra 7 155U 1.7 GHz (12MB Cache, up to 4.8 GHz, 12 lõi, 14 luồng)', 'LPDDR5X on board 32GB', '1TB M.2 NVMe PCIe 4.0 SSD', '63WHrs, 2S2P, 4-cell Li-ion', '2024-12-23 02:21:46'),
(62, 'upload/laptop_lenovo_legion_s7_8.jpg', 'Lenovo Legion Slim 5', 'Lenovo', 33, 1336.00, '16 inches', 'Intel Core i7-13700H 2.4 GHz (Up to 5.0 GHz, 14 lõi / 20 luồng, 24 MB Cache)', ' GDDR5 5200MHz 16GB', 'SSD 512GB', ' 80Wh', '2024-12-23 02:27:47'),
(63, 'upload/Lenovo IdeaPad Gaming 3.png', 'Lenovo IdeaPad Gaming 3', 'Lenovo', 33, 1300.00, 'IPS 250nits Anti-glare, 45% NTSC, DC dimmer', ' AMD Ryzen 5 5600H', 'DDR4 Bus 3200', ' 512GB SSD', ' 3Cell 45WH', '2024-12-23 02:29:51'),
(64, 'upload/Lenovo LOQ 15IAX9.png', 'Lenovo LOQ', 'Lenovo', 55, 1250.00, ' 15.6 inches', 'Intel Core i5-12450HX (8 lõi (4P + 4E) / 12 luồng, P-core up to 4.4GHz, E-core up to 3.1GHz, 12MB)', ' 12GB', 'SSD 512GB', '60Wh', '2024-12-23 02:32:28'),
(65, 'upload/Lenovo Yoga Slim 7.png', 'Lenovo Yoga Slim 7', 'Lenovo', 66, 1650.00, 'Độ sáng 500nits / Chống vân tay Độ phủ màu 100% DCI-P3, 100% sRGB Eyesafe Dolby Vision DisplayHDR 400', 'Intel Core Ultra 7 258V, 8C (4P + 4LPE) / 8T, Max Turbo up to 4.8GHz, 12MB', ' LPDDR5x-8533  32GB', '1TB SSD M.2 2242 PCIe 4.0x4 NVMe (1 ổ đĩa, tối đa 1TB)', '70Wh 65W USB-C (3-pin)', '2024-12-23 02:35:14'),
(66, 'upload/Lenovo Legion 7.png', 'Lenovo Legion 7', 'Lenovo', 113, 2476.00, 'Độ sáng tối đa 430 nits Màn hình chống chói Độ phủ màu 100% DCI-P3 Ánh sáng xanh thấp Dolby Vision G-SYNC', 'Intel core i9-14900HX (24 nhân / 32 luồng, up to 5.8 GHz, 36MB cache)', 'DDR5-5600 32GB', 'SSD 1TB', ' 99.9Wh', '2024-12-23 02:38:55'),
(67, 'upload/Lenovo ThinkBook 13s.png', 'Lenovo ThinkBook 13s', 'Lenovo', 33, 629.00, 'Độ sáng 300nits Màn hình chống chói Độ phủ màu 100% sRGB Dolby Vision', 'AMD Ryzen 7 5800U (8 lõi / 16 luồng, 1.9 / 4.4GHz, 4MB L2 / 16MB L3)', 'LPDDR4x-4266 Onboard 8GB', ' 512GB SSD M.2 2242 PCIe 3.0x4 NVMe (One drive, hỗ trợ nâng cấp tối đa 1TB M.2 2242 SSD)', ' 56Wh', '2024-12-23 03:07:59'),
(68, 'upload/HP Envy X360 14.webp', 'HP Envy X360', 'HP', 12, 1250.00, '16 inches', 'Intel Core i7-13620H', ' 8GB', 'SSD 1TB', '11', '2024-12-23 06:36:05');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `chitiet_donhang`
--
ALTER TABLE `chitiet_donhang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ma_donhang` (`ma_donhang`);

--
-- Chỉ mục cho bảng `dangnhap`
--
ALTER TABLE `dangnhap`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Chỉ mục cho bảng `danhmuc`
--
ALTER TABLE `danhmuc`
  ADD PRIMARY KEY (`MaDM`) USING BTREE;

--
-- Chỉ mục cho bảng `donhang`
--
ALTER TABLE `donhang`
  ADD PRIMARY KEY (`ma_donhang`);

--
-- Chỉ mục cho bảng `giohang`
--
ALTER TABLE `giohang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dangnhap_id` (`dangnhap_id`),
  ADD KEY `maytinh_id` (`maytinh_id`);

--
-- Chỉ mục cho bảng `khachhang`
--
ALTER TABLE `khachhang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dangnhap_id` (`dangnhap_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `chitiet_donhang`
--
ALTER TABLE `chitiet_donhang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT cho bảng `dangnhap`
--
ALTER TABLE `dangnhap`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `donhang`
--
ALTER TABLE `donhang`
  MODIFY `ma_donhang` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT cho bảng `giohang`
--
ALTER TABLE `giohang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT cho bảng `khachhang`
--
ALTER TABLE `khachhang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `chitiet_donhang`
--
ALTER TABLE `chitiet_donhang`
  ADD CONSTRAINT `chitiet_donhang_ibfk_1` FOREIGN KEY (`ma_donhang`) REFERENCES `donhang` (`ma_donhang`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `giohang`
--
ALTER TABLE `giohang`
  ADD CONSTRAINT `giohang_ibfk_1` FOREIGN KEY (`dangnhap_id`) REFERENCES `dangnhap` (`id`),
  ADD CONSTRAINT `giohang_ibfk_2` FOREIGN KEY (`maytinh_id`) REFERENCES `products` (`id`);

--
-- Các ràng buộc cho bảng `khachhang`
--
ALTER TABLE `khachhang`
  ADD CONSTRAINT `khachhang_ibfk_1` FOREIGN KEY (`dangnhap_id`) REFERENCES `dangnhap` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
