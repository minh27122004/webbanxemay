-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th4 30, 2026 lúc 11:52 AM
-- Phiên bản máy phục vụ: 10.4.22-MariaDB
-- Phiên bản PHP: 7.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `webbanhang4`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `banners`
--

CREATE TABLE `banners` (
  `banner_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position_code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile_image_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `button_text` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `start_at` datetime(6) DEFAULT NULL,
  `end_at` datetime(6) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) DEFAULT NULL,
  `content_page_id` bigint(20) DEFAULT NULL,
  `page_position` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'MIDDLE',
  `updated_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `banners`
--

INSERT INTO `banners` (`banner_id`, `created_date`, `last_modified_date`, `title`, `position_code`, `image_url`, `mobile_image_url`, `target_url`, `button_text`, `sort_order`, `start_at`, `end_at`, `is_active`, `created_by`, `content_page_id`, `page_position`, `updated_by`) VALUES
(1, '2026-04-10 16:20:00.000000', '2026-04-10 16:20:00.000000', 'Mở bán Honda Vision 2026', 'HOME_HERO', '/images/products/honda-vision-2026.png', '/images/products/honda-vision-2026.png', '/product/1', 'Xem Vision', 1, '2026-04-10 00:00:00.000000', '2026-06-30 23:59:59.000000', 1, 1, NULL, 'MIDDLE', 1),
(2, '2026-04-10 16:21:00.000000', '2026-04-10 16:21:00.000000', 'Ưu đãi Yamaha Exciter 155', 'HOME_HERO', '/images/products/yamaha-exciter-155-cyan.png', '/images/products/yamaha-exciter-155-cyan.png', '/product/5', 'Xem Exciter', 2, '2026-04-10 00:00:00.000000', '2026-06-30 23:59:59.000000', 1, 1, NULL, 'MIDDLE', 1),
(3, '2026-04-10 16:22:00.000000', '2026-04-10 16:22:00.000000', 'VinFast Evo200 giao nhanh', 'HOME_MIDDLE', '/images/products/vinfast-evo200-yellow.png', '/images/products/vinfast-evo200-yellow.png', '/product/7', 'Xem Evo200', 1, '2026-04-10 00:00:00.000000', '2026-05-31 23:59:59.000000', 1, 1, NULL, 'MIDDLE', 1),
(4, '2026-04-10 16:23:00.000000', '2026-04-10 16:23:00.000000', 'Honda ADV 160 cho hành trình dài', 'HOME_MIDDLE', '/images/products/honda-adv-160-brown.png', '/images/products/honda-adv-160-brown.png', '/product/11', 'Xem ADV 160', 2, '2026-04-10 00:00:00.000000', '2026-06-15 23:59:59.000000', 1, 1, NULL, 'MIDDLE', 1),
(5, '2026-04-10 16:24:00.000000', '2026-04-10 16:24:00.000000', 'Yamaha PG-1 phong cách địa hình nhẹ', 'HOME_FOOTER', '/images/products/yamaha-pg1-camo.png', '/images/products/yamaha-pg1-camo.png', '/product/12', 'Xem PG-1', 1, '2026-04-10 00:00:00.000000', '2026-05-20 23:59:59.000000', 1, 1, NULL, 'MIDDLE', 1),
(6, '2026-04-11 14:00:00.000000', '2026-04-11 14:00:00.000000', 'Banner Đầu - Chính sách bảo hành', 'PAGE', '/images/products/warranty-top-banner.png', '/images/products/warranty-top-banner-mobile.png', '/admin/content', 'Chi tiết', 1, '2026-04-11 00:00:00.000000', '2026-12-31 23:59:59.000000', 1, 1, 1, 'TOP', 1),
(7, '2026-04-11 14:05:00.000000', '2026-04-11 14:05:00.000000', 'Banner Giữa - Hướng dẫn trả góp', 'PAGE', '/images/products/installment-middle-banner.png', '/images/products/installment-middle-banner-mobile.png', '/admin/content', 'Xem hướng dẫn', 1, '2026-04-11 00:00:00.000000', '2026-12-31 23:59:59.000000', 1, 1, 2, 'MIDDLE', 1),
(8, '2026-04-11 14:10:00.000000', '2026-04-11 14:10:00.000000', 'Banner Cuối - Thủ tục nhận xe', 'PAGE', '/images/products/delivery-bottom-banner.png', '/images/products/delivery-bottom-banner-mobile.png', '/admin/content', 'Tìm hiểu', 1, '2026-04-11 00:00:00.000000', '2026-12-31 23:59:59.000000', 1, 1, 3, 'BOTTOM', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `bills`
--

CREATE TABLE `bills` (
  `bill_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `fee_ship` bigint(20) NOT NULL DEFAULT 0,
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `momo_order_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `momo_request_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `momo_trans_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `momo_result_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `momo_message` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `momo_pay_url` varchar(1024) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_at` datetime(6) DEFAULT NULL,
  `receiver_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `receiver_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `receiver_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL CHECK (`status` in ('PAYMENT_PENDING','WAITING','CONFIRMED','PENDING','COMPLETED','CANCELLED','REJECTED')),
  `total` bigint(20) NOT NULL DEFAULT 0,
  `customer_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `bills`
--

INSERT INTO `bills` (`bill_id`, `created_date`, `last_modified_date`, `fee_ship`, `payment_method`, `momo_order_id`, `momo_request_id`, `momo_trans_id`, `momo_result_code`, `momo_message`, `momo_pay_url`, `paid_at`, `receiver_address`, `receiver_name`, `receiver_phone`, `status`, `total`, `customer_id`) VALUES
(1, '2026-03-13 15:41:10.155497', '2026-03-15 15:41:10.155497', 30000, 'COD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '12 Nguyễn Trãi, Hà Nội', 'Nguyễn Văn A', '0901111111', 'COMPLETED', 36605000, 1),
(2, '2026-03-23 15:41:10.155497', '2026-03-25 15:41:10.155497', 30000, 'BANK', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '88 Lê Lợi, Đà Nẵng', 'Trần Thị B', '0902222222', 'CONFIRMED', 51542000, 1),
(3, '2026-04-01 15:41:10.155497', '2026-04-03 15:41:10.000000', 30000, 'COD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '45 Võ Thị Sáu, TP. Hồ Chí Minh', 'Lê Minh K', '0903333333', 'COMPLETED', 24030000, 1),
(4, '2026-04-07 15:41:10.155497', '2026-04-08 15:41:10.155497', 30000, 'BANK', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '22 Hai Bà Trưng, Hải Phòng', 'Phạm Thu H', '0904444444', 'WAITING', 163230000, 1),
(5, '2026-04-09 15:41:10.155497', '2026-04-09 15:41:10.155497', 30000, 'COD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '09 Trần Phú, Nha Trang', 'Đoàn Quang P', '0905555555', 'CANCELLED', 30100000, 1),
(6, '2026-04-13 15:51:23.000000', '2026-04-13 15:51:23.000000', 30000, 'COD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '78 Nguyen Trai Ha Noi', 'Trang', '0987654334', 'CONFIRMED', 51542000, 3);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `bill_detail`
--

CREATE TABLE `bill_detail` (
  `id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `feedback` tinyint(1) NOT NULL DEFAULT 0,
  `price` bigint(20) NOT NULL DEFAULT 0,
  `quantity` bigint(20) NOT NULL DEFAULT 0,
  `bill_id` bigint(20) DEFAULT NULL,
  `product_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `bill_detail`
--

INSERT INTO `bill_detail` (`id`, `created_date`, `last_modified_date`, `feedback`, `price`, `quantity`, `bill_id`, `product_id`) VALUES
(1, '2026-03-13 15:41:10.225808', '2026-03-15 15:41:10.225808', 1, 36575000, 1, 1, 1),
(2, '2026-03-23 15:41:10.225808', '2026-03-25 15:41:10.225808', 0, 51512000, 1, 2, 5),
(3, '2026-04-01 15:41:10.225808', '2026-04-03 15:41:10.225808', 0, 24000000, 1, 3, 7),
(4, '2026-04-07 15:41:10.225808', '2026-04-08 15:41:10.225808', 0, 81600000, 2, 4, 11),
(5, '2026-04-09 15:41:10.225808', '2026-04-09 15:41:10.225808', 0, 30070000, 1, 5, 12),
(6, '2026-04-13 15:51:23.000000', '2026-04-13 15:51:23.000000', 0, 51512000, 1, 6, 5);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `brands`
--

CREATE TABLE `brands` (
  `brand_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `brands`
--

INSERT INTO `brands` (`brand_id`, `created_date`, `last_modified_date`, `name`, `code`, `logo_url`, `description`, `is_active`) VALUES
(1, '2026-04-10 16:25:00.000000', '2026-04-10 16:25:00.000000', 'Honda', 'HONDA', '/logos/honda.svg', 'Thương hiệu xe máy phổ biến với các dòng xe tay ga, xe số và xe đa dụng.', 1),
(2, '2026-04-10 16:26:00.000000', '2026-04-10 16:26:00.000000', 'Yamaha', 'YAMAHA', '/logos/yamaha.svg', 'Thương hiệu mạnh về xe số, xe tay ga trẻ trung và xe côn tay thể thao.', 1),
(3, '2026-04-10 16:27:00.000000', '2026-04-10 16:27:00.000000', 'Suzuki', 'SUZUKI', '/logos/suzuki.svg', 'Đối tác xe máy và xe côn tay có chi phí vận hành hợp lý.', 1),
(4, '2026-04-10 16:28:00.000000', '2026-04-10 16:28:00.000000', 'Kawasaki', 'KAWASAKI', '/logos/kawasaki.svg', 'Thương hiệu mô tô tầm trung và phân khối lớn cho khách thích trải nghiệm lái.', 1),
(5, '2026-04-10 16:29:00.000000', '2026-04-10 16:29:00.000000', 'VinFast', 'VINFAST', '/logos/vinfast.svg', 'Thương hiệu xe điện Việt Nam với nhiều mẫu xe đô thị hiện đại.', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `carts`
--

CREATE TABLE `carts` (
  `cart_id` bigint(20) NOT NULL,
  `sum` int(11) NOT NULL DEFAULT 0,
  `customer_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `carts`
--

INSERT INTO `carts` (`cart_id`, `sum`, `customer_id`) VALUES
(1, 5, 1),
(2, 0, 2),
(3, 1, 3);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cart_detail`
--

CREATE TABLE `cart_detail` (
  `id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `quantity` bigint(20) NOT NULL DEFAULT 0,
  `cart_id` bigint(20) DEFAULT NULL,
  `product_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `cart_detail`
--

INSERT INTO `cart_detail` (`id`, `created_date`, `last_modified_date`, `quantity`, `cart_id`, `product_id`) VALUES
(1, '2026-04-06 15:41:10.190739', '2026-04-06 15:41:10.190739', 1, 1, 2),
(2, '2026-04-06 15:41:10.190739', '2026-04-07 15:41:10.190739', 1, 1, 3),
(3, '2026-04-07 15:41:10.190739', '2026-04-07 15:41:10.190739', 1, 1, 6),
(4, '2026-04-08 15:41:10.190739', '2026-04-08 15:41:10.190739', 2, 1, 9),
(5, '2026-04-09 15:41:10.190739', '2026-04-09 15:41:10.190739', 1, 1, 11);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `category_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`category_id`, `created_date`, `last_modified_date`, `name`) VALUES
(1, '2026-04-10 15:41:09.974237', '2026-04-10 15:41:09.974237', 'Xe tay ga'),
(2, '2026-04-10 15:41:09.974237', '2026-04-10 15:41:09.974237', 'Xe số'),
(3, '2026-04-10 15:41:09.974237', '2026-04-10 15:41:09.974237', 'Xe côn tay'),
(4, '2026-04-10 15:41:09.974237', '2026-04-10 15:41:09.974237', 'Xe điện'),
(5, '2026-04-10 15:41:09.974237', '2026-04-10 15:41:09.974237', 'Xe mô tô'),
(6, '2026-04-10 15:41:09.974237', '2026-04-10 15:41:09.974237', 'Xe đa dụng');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `content_pages`
--

CREATE TABLE `content_pages` (
  `content_page_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `page_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PAGE',
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content_html` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_description` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `published_at` datetime(6) DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `content_pages`
--

INSERT INTO `content_pages` (`content_page_id`, `created_date`, `last_modified_date`, `page_type`, `slug`, `title`, `summary`, `content_html`, `seo_title`, `seo_description`, `is_published`, `published_at`, `created_by`, `updated_by`) VALUES
(1, '2026-04-10 16:30:00.000000', '2026-04-10 16:30:00.000000', 'PAGE', 'chinh-sach-bao-hanh', 'Chính sách bảo hành', 'Thông tin về thời hạn bảo hành và điều kiện áp dụng cho xe máy tại showroom.', '<p>An Tâm Moto áp dụng chính sách bảo hành chính hãng theo từng dòng xe và từng nhà sản xuất.</p>', 'Chính sách bảo hành xe máy', 'Chi tiết bảo hành xe máy tại An Tâm Moto.', 1, '2026-04-10 16:30:00.000000', 1, 1),
(2, '2026-04-10 16:31:00.000000', '2026-04-10 16:31:00.000000', 'PAGE', 'huong-dan-tra-gop', 'Hướng dẫn trả góp', 'Các bước làm hồ sơ trả góp và giấy tờ cần chuẩn bị.', '<p>Khách hàng có thể lựa chọn trả góp qua thẻ tín dụng hoặc đối tác tài chính liên kết.</p>', 'Hướng dẫn trả góp xe máy', 'Quy trình trả góp xe máy rõ ràng và nhanh gọn.', 1, '2026-04-10 16:31:00.000000', 1, 1),
(3, '2026-04-10 16:32:00.000000', '2026-04-10 16:32:00.000000', 'PAGE', 'thu-tuc-nhan-xe', 'Thủ tục nhận xe', 'Hướng dẫn các giấy tờ cần có khi nhận xe hoặc nhận bàn giao tại địa chỉ.', '<p>Khách cần kiểm tra giấy tờ xe, hóa đơn và biên bản bàn giao trước khi hoàn tất nhận xe.</p>', 'Thủ tục nhận xe máy', 'Chuẩn bị giấy tờ cần thiết khi nhận xe máy mới.', 1, '2026-04-10 16:32:00.000000', 1, 1),
(4, '2026-04-10 16:33:00.000000', '2026-04-10 16:33:00.000000', 'PAGE', 'bao-duong-dinh-ky', 'Bảo dưỡng định kỳ', 'Lịch bảo dưỡng gợi ý giúp xe vận hành ổn định và bền bỉ.', '<p>Bảo dưỡng định kỳ giúp kiểm tra nhớt, lốp, phanh và các chi tiết hao mòn của xe.</p>', 'Bảo dưỡng xe máy định kỳ', 'Lịch bảo dưỡng xe máy tại An Tâm Moto.', 1, '2026-04-10 16:33:00.000000', 1, 1),
(5, '2026-04-10 16:34:00.000000', '2026-04-10 16:34:00.000000', 'PAGE', 'cau-hoi-thuong-gap', 'Câu hỏi thường gặp', 'Tổng hợp các câu hỏi phổ biến khi mua xe máy tại showroom.', '<p>Danh sách câu hỏi thường gặp giúp khách nắm rõ quy trình mua xe, nhận xe và hậu mãi.</p>', 'FAQ mua xe máy', 'Giải đáp nhanh các câu hỏi khi mua xe máy.', 1, '2026-04-10 16:34:00.000000', 1, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `customers`
--

CREATE TABLE `customers` (
  `customer_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dob` datetime(6) DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `customers`
--

INSERT INTO `customers` (`customer_id`, `created_date`, `last_modified_date`, `address`, `dob`, `email`, `is_deleted`, `name`, `password`, `phone`, `role_id`) VALUES
(1, '2026-04-10 15:41:09.858804', '2026-04-10 15:41:09.858804', 'Hà Nội', NULL, 'admin@gmail.com', 0, 'Administrator', '$2a$10$Gsd.bwV./bY004bkX4/EiuKxSpoQn1CoDSPV1jjtVdBCJBXPqwTcW', '0900000000', 1),
(2, '2026-04-10 15:45:40.000000', '2026-04-10 15:45:40.000000', '11 Hà Nội', '1999-04-10 00:00:00.000000', 'huyen@gmail.com', 0, 'Huyền', '$2a$10$2JSG4uNWQKIBd4ZfKnmHveASEwLk53szP1oe5cfq63y8JPsG6BmEy', '0987654324', 2),
(3, '2026-04-13 15:47:33.000000', '2026-04-13 15:47:33.000000', NULL, NULL, 'trang@gmail.com', 0, 'Trang', '$2a$10$pYKrSW0VWZfrkFV1P/Z8Au6ylc50XGDkkXb0lKFsEkdUKgKcWLyIS', '0987654323', 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `dashboard_alerts`
--

CREATE TABLE `dashboard_alerts` (
  `dashboard_alert_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `alert_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `severity` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'MEDIUM',
  `entity_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_id` bigint(20) DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alert_status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'OPEN',
  `detected_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `resolved_at` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `dashboard_alerts`
--

INSERT INTO `dashboard_alerts` (`dashboard_alert_id`, `created_date`, `last_modified_date`, `alert_type`, `severity`, `entity_type`, `entity_id`, `title`, `description`, `alert_status`, `detected_at`, `resolved_at`) VALUES
(1, '2026-04-10 08:15:00.000000', '2026-04-10 08:15:00.000000', 'LOW_STOCK', 'HIGH', 'PRODUCT', 9, 'Kawasaki Z650 ABS sắp chạm ngưỡng tồn kho', 'Tồn kho khả dụng của Kawasaki Z650 ABS đang thấp hơn điểm đặt hàng lại tại kho trung tâm.', 'OPEN', '2026-04-10 08:15:00.000000', NULL),
(2, '2026-04-10 08:40:00.000000', '2026-04-10 08:40:00.000000', 'PAYMENT_RISK', 'MEDIUM', 'ORDER', 4, 'Giao dịch chuyển khoản bill #4 chưa đối soát', 'Cần kiểm tra chứng từ ngân hàng trước khi xác nhận bàn giao xe cho đơn hàng #4.', 'OPEN', '2026-04-10 08:40:00.000000', NULL),
(3, '2026-04-10 09:05:00.000000', '2026-04-10 09:20:00.000000', 'DELIVERY_DELAY', 'MEDIUM', 'ORDER', 2, 'Đơn #2 đã xuất kho nhưng chưa cập nhật bàn giao', 'Trạng thái vận chuyển của đơn #2 cần được cập nhật với đơn vị giao xe.', 'ACKNOWLEDGED', '2026-04-10 09:05:00.000000', NULL),
(4, '2026-04-10 09:35:00.000000', '2026-04-10 10:10:00.000000', 'DEMAND_SPIKE', 'LOW', 'CATEGORY', 1, 'Nhu cầu xe tay ga tăng mạnh trong tuần', 'Số lượng đơn xe tay ga tăng cao, cần chuẩn bị thêm hàng sẵn kho cho nhóm xe này.', 'RESOLVED', '2026-04-10 09:35:00.000000', '2026-04-10 10:10:00.000000'),
(5, '2026-04-10 10:20:00.000000', '2026-04-10 10:20:00.000000', 'RETURN_MONITOR', 'HIGH', 'ORDER', 5, 'Đơn #5 có nguy cơ hủy cao', 'Khách đã yêu cầu đổi lịch nhận xe nhiều lần, cần đội chăm sóc khách hàng theo dõi sát.', 'OPEN', '2026-04-10 10:20:00.000000', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `dashboard_daily_metrics`
--

CREATE TABLE `dashboard_daily_metrics` (
  `report_date` date NOT NULL,
  `total_revenue` bigint(20) NOT NULL DEFAULT 0,
  `orders_total` bigint(20) NOT NULL DEFAULT 0,
  `orders_waiting_confirmation` bigint(20) NOT NULL DEFAULT 0,
  `cancel_rate` decimal(10,4) NOT NULL DEFAULT 0.0000,
  `top_product_id` bigint(20) DEFAULT NULL,
  `low_stock_product_count` bigint(20) NOT NULL DEFAULT 0,
  `out_of_stock_product_count` bigint(20) NOT NULL DEFAULT 0,
  `new_customer_count` bigint(20) NOT NULL DEFAULT 0,
  `returning_customer_count` bigint(20) NOT NULL DEFAULT 0,
  `abnormal_order_spike` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `dashboard_daily_metrics`
--

INSERT INTO `dashboard_daily_metrics` (`report_date`, `total_revenue`, `orders_total`, `orders_waiting_confirmation`, `cancel_rate`, `top_product_id`, `low_stock_product_count`, `out_of_stock_product_count`, `new_customer_count`, `returning_customer_count`, `abnormal_order_spike`) VALUES
('2026-04-06', 98000000, 3, 1, '0.0000', 1, 2, 0, 1, 1, 0),
('2026-04-07', 145000000, 4, 1, '0.0500', 5, 2, 0, 1, 2, 0),
('2026-04-08', 187500000, 5, 1, '0.0400', 11, 1, 0, 2, 2, 1),
('2026-04-09', 163230000, 2, 1, '0.0800', 12, 1, 1, 0, 2, 0),
('2026-04-10', 214800000, 6, 2, '0.0200', 1, 1, 0, 3, 3, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `data_jobs`
--

CREATE TABLE `data_jobs` (
  `data_job_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `job_type` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_name` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_path` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `filters_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`filters_json`)),
  `status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_rows` int(11) NOT NULL DEFAULT 0,
  `success_rows` int(11) NOT NULL DEFAULT 0,
  `failed_rows` int(11) NOT NULL DEFAULT 0,
  `result_message` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `requested_by` bigint(20) DEFAULT NULL,
  `started_at` datetime(6) DEFAULT NULL,
  `finished_at` datetime(6) DEFAULT NULL,
  `created_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data_type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `error_rows` int(11) NOT NULL,
  `message` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `data_jobs`
--

INSERT INTO `data_jobs` (`data_job_id`, `created_date`, `last_modified_date`, `job_type`, `entity_name`, `file_name`, `file_path`, `filters_json`, `status`, `total_rows`, `success_rows`, `failed_rows`, `result_message`, `requested_by`, `started_at`, `finished_at`, `created_by`, `data_type`, `error_rows`, `message`) VALUES
(1, '2026-04-10 11:00:00.000000', '2026-04-10 11:05:00.000000', 'EXPORT', 'PRODUCT', 'products-apr.xlsx', '/exports/products-apr.xlsx', '{\"category\":\"Xe tay ga\"}', 'SUCCESS', 12, 12, 0, 'Xuất dữ liệu sản phẩm thành công.', 1, '2026-04-10 11:00:00.000000', '2026-04-10 11:05:00.000000', NULL, '', 0, NULL),
(2, '2026-04-10 11:10:00.000000', '2026-04-10 11:18:00.000000', 'IMPORT', 'SUPPLIER', 'supplier-sync.xlsx', '/imports/supplier-sync.xlsx', '{}', 'FAILED', 8, 6, 2, 'Có 2 dòng nhà cung cấp lỗi cần xử lý.', 1, '2026-04-10 11:10:00.000000', '2026-04-10 11:18:00.000000', NULL, '', 0, NULL),
(3, '2026-04-10 11:30:00.000000', '2026-04-10 11:34:00.000000', 'EXPORT', 'ORDER', 'orders-w14.csv', '/exports/orders-w14.csv', '{\"status\":\"CONFIRMED\"}', 'SUCCESS', 5, 5, 0, 'Xuất dữ liệu đơn hàng thành công.', 1, '2026-04-10 11:30:00.000000', '2026-04-10 11:34:00.000000', NULL, '', 0, NULL),
(4, '2026-04-10 11:45:00.000000', '2026-04-10 12:02:00.000000', 'IMPORT', 'INVENTORY', 'inventory-opening.xlsx', '/imports/inventory-opening.xlsx', '{\"warehouse\":\"WH-HN-01\"}', 'PROCESSING', 20, 14, 0, 'Đang nhập tồn đầu kỳ cho kho trung tâm.', 1, '2026-04-10 11:45:00.000000', NULL, NULL, '', 0, NULL),
(5, '2026-04-10 12:10:00.000000', '2026-04-10 12:13:00.000000', 'EXPORT', 'CUSTOMER', 'customers-q2.csv', '/exports/customers-q2.csv', '{\"segment\":\"returning\"}', 'SUCCESS', 2, 2, 0, 'Xuất dữ liệu khách hàng thành công.', 1, '2026-04-10 12:10:00.000000', '2026-04-10 12:13:00.000000', NULL, '', 0, NULL),
(6, '2026-04-13 10:14:49.000000', '2026-04-13 10:14:51.000000', 'EXPORT', 'CUSTOMER', 'customers-20260413-101451.xlsx', NULL, NULL, 'SUCCESS', 2, 2, 0, NULL, NULL, '2026-04-13 10:14:49.000000', '2026-04-13 10:14:51.000000', 'admin@gmail.com', 'CUSTOMER', 0, 'Export thanh cong 2 dong.'),
(7, '2026-04-13 10:15:02.000000', '2026-04-13 10:15:02.000000', 'EXPORT', 'ORDER', 'orders-20260413-101502.xlsx', NULL, NULL, 'SUCCESS', 5, 5, 0, NULL, NULL, '2026-04-13 10:15:02.000000', '2026-04-13 10:15:02.000000', 'admin@gmail.com', 'ORDER', 0, 'Export thanh cong 5 dong.'),
(8, '2026-04-13 10:15:02.000000', '2026-04-13 10:15:02.000000', 'EXPORT', 'CUSTOMER', 'customers-20260413-101502.xlsx', NULL, NULL, 'SUCCESS', 2, 2, 0, NULL, NULL, '2026-04-13 10:15:02.000000', '2026-04-13 10:15:02.000000', 'admin@gmail.com', 'CUSTOMER', 0, 'Export thanh cong 2 dong.'),
(9, '2026-04-13 10:15:02.000000', '2026-04-13 10:15:02.000000', 'EXPORT', 'INVENTORY', 'inventory-20260413-101502.xlsx', NULL, NULL, 'SUCCESS', 5, 5, 0, NULL, NULL, '2026-04-13 10:15:02.000000', '2026-04-13 10:15:02.000000', 'admin@gmail.com', 'INVENTORY', 0, 'Export thanh cong 5 dong.'),
(10, '2026-04-13 10:16:45.000000', '2026-04-13 10:16:46.000000', 'EXPORT', 'ORDER', 'orders-20260413-101646.xlsx', NULL, NULL, 'SUCCESS', 5, 5, 0, NULL, NULL, '2026-04-13 10:16:45.000000', '2026-04-13 10:16:46.000000', 'admin@gmail.com', 'ORDER', 0, 'Export thanh cong 5 dong.'),
(11, '2026-04-13 10:17:28.000000', '2026-04-13 10:17:28.000000', 'EXPORT', 'INVENTORY', 'inventory-20260413-101728.xlsx', NULL, NULL, 'SUCCESS', 5, 5, 0, NULL, NULL, '2026-04-13 10:17:28.000000', '2026-04-13 10:17:28.000000', 'admin@gmail.com', 'INVENTORY', 0, 'Export thanh cong 5 dong.'),
(12, '2026-04-13 16:01:46.000000', '2026-04-13 16:01:48.000000', 'EXPORT', 'ORDER', 'orders-20260413-160148.xlsx', NULL, NULL, 'SUCCESS', 6, 6, 0, NULL, NULL, '2026-04-13 16:01:46.000000', '2026-04-13 16:01:48.000000', 'admin@gmail.com', 'ORDER', 0, 'Export thanh cong 6 dong.');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `data_job_errors`
--

CREATE TABLE `data_job_errors` (
  `data_job_error_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `data_job_id` bigint(20) NOT NULL,
  `row_number` int(11) NOT NULL DEFAULT 0,
  `field_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `error_message` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `raw_data_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`raw_data_json`)),
  `raw_data` text COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `data_job_errors`
--

INSERT INTO `data_job_errors` (`data_job_error_id`, `created_date`, `last_modified_date`, `data_job_id`, `row_number`, `field_name`, `error_message`, `raw_data_json`, `raw_data`) VALUES
(1, '2026-04-10 11:18:00.000000', '2026-04-10 11:18:00.000000', 2, 3, 'phone', 'Số điện thoại không hợp lệ.', '{\"phone\":\"09A1234567\"}', NULL),
(2, '2026-04-10 11:18:00.000000', '2026-04-10 11:18:00.000000', 2, 5, 'email', 'Email bị trùng với nhà cung cấp hiện có.', '{\"email\":\"honda@supplier.vn\"}', NULL),
(3, '2026-04-10 12:02:00.000000', '2026-04-10 12:02:00.000000', 4, 2, 'productId', 'Không tìm thấy sản phẩm tương ứng.', '{\"productId\":99}', NULL),
(4, '2026-04-10 12:02:00.000000', '2026-04-10 12:02:00.000000', 4, 4, 'warehouseCode', 'Mã kho không tồn tại.', '{\"warehouseCode\":\"WH-DN-99\"}', NULL),
(5, '2026-04-10 11:18:00.000000', '2026-04-10 11:18:00.000000', 2, 7, 'supplierCode', 'Mã nhà cung cấp bị bỏ trống.', '{\"supplierCode\":\"\"}', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `faq_items`
--

CREATE TABLE `faq_items` (
  `faq_item_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `content_page_id` bigint(20) DEFAULT NULL,
  `question` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer_html` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `faq_items`
--

INSERT INTO `faq_items` (`faq_item_id`, `created_date`, `last_modified_date`, `content_page_id`, `question`, `answer_html`, `sort_order`, `is_active`) VALUES
(1, '2026-04-10 16:35:00.000000', '2026-04-10 16:35:00.000000', 5, 'Showroom có hỗ trợ trả góp không?', '<p>Có. Khách có thể làm hồ sơ trả góp trực tiếp tại showroom hoặc qua đối tác liên kết.</p>', 1, 1),
(2, '2026-04-10 16:36:00.000000', '2026-04-10 16:36:00.000000', 5, 'Thời gian giao xe thông thường là bao lâu?', '<p>Thời gian giao xe phụ thuộc vào khu vực nhận hàng và tình trạng sẵn kho, thường từ 1 đến 3 ngày.</p>', 2, 1),
(3, '2026-04-10 16:37:00.000000', '2026-04-10 16:37:00.000000', 5, 'Khi nhận xe cần mang theo giấy tờ gì?', '<p>Khách cần mang căn cước công dân, giấy hẹn hoặc chứng từ liên quan đến đơn hàng và thanh toán.</p>', 3, 1),
(4, '2026-04-10 16:38:00.000000', '2026-04-10 16:38:00.000000', 5, 'Có thể đặt cọc online để giữ xe không?', '<p>Có. Showroom hỗ trợ đặt cọc online để giữ mẫu xe và màu xe trong thời gian ngắn.</p>', 4, 1),
(5, '2026-04-10 16:39:00.000000', '2026-04-10 16:39:00.000000', 5, 'Xe mua tại showroom bảo hành ở đâu?', '<p>Khách có thể bảo hành tại showroom hoặc hệ thống trạm bảo hành chính hãng theo từng thương hiệu.</p>', 5, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `feedback`
--

CREATE TABLE `feedback` (
  `feedback_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `content` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `create_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rate` int(11) NOT NULL DEFAULT 0,
  `product_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `feedback`
--

INSERT INTO `feedback` (`feedback_id`, `created_date`, `last_modified_date`, `content`, `create_by`, `rate`, `product_id`) VALUES
(1, '2026-03-14 15:41:10.118854', '2026-03-14 15:41:10.118854', 'Xe ga nhẹ, cốp rộng và đề nổ rất êm.', 'Nguyễn Văn A', 5, 1),
(2, '2026-03-16 15:41:10.118854', '2026-03-16 15:41:10.118854', 'Ngồi thoải mái, chạy phố linh hoạt, màu sơn đẹp.', 'Trần Thị B', 4, 1),
(3, '2026-03-24 15:41:10.118854', '2026-03-24 15:41:10.118854', 'Exciter tăng tốc tốt, côn số mượt và giao xe đúng hẹn.', 'Lê Minh K', 5, 5),
(4, '2026-04-02 15:41:10.118854', '2026-04-02 15:41:10.118854', 'Xe điện tăng tốc ổn, sạc tiện và chi phí vận hành dễ chịu.', 'Phạm Thu H', 4, 7),
(5, '2026-04-08 15:41:10.118854', '2026-04-08 15:41:10.118854', 'ADV ngồi đầm, đi xa thoải mái và phuộc hoạt động tốt.', 'Đoàn Quang P', 5, 11);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `images`
--

CREATE TABLE `images` (
  `image_id` bigint(20) NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `images`
--

INSERT INTO `images` (`image_id`, `url`, `product_id`) VALUES
(1, 'honda-vision-2026.png', 1),
(2, 'yamaha-janus-red.png', 2),
(3, 'honda-wave-alpha-black.png', 3),
(4, 'yamaha-sirius-fi-silver.png', 4),
(5, 'yamaha-exciter-155-cyan.png', 5),
(6, 'honda-winner-x-red.png', 6),
(7, 'vinfast-evo200-yellow.png', 7),
(8, 'yadea-orla-p-white.png', 8),
(9, 'kawasaki-z650-gray.jpg', 9),
(10, 'honda-cb350-hness-gray-black.png', 10),
(11, 'honda-adv-160-brown.png', 11),
(12, 'yamaha-pg1-camo.png', 12);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `inventory_reservations`
--

CREATE TABLE `inventory_reservations` (
  `inventory_reservation_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `bill_id` bigint(20) DEFAULT NULL,
  `product_id` bigint(20) NOT NULL,
  `warehouse_id` bigint(20) NOT NULL,
  `quantity_reserved` bigint(20) NOT NULL DEFAULT 0,
  `reservation_status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE' CHECK (`reservation_status` in ('ACTIVE','RELEASED','EXPIRED','COMPLETED')),
  `expires_at` datetime(6) DEFAULT NULL,
  `released_at` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `inventory_reservations`
--

INSERT INTO `inventory_reservations` (`inventory_reservation_id`, `created_date`, `last_modified_date`, `bill_id`, `product_id`, `warehouse_id`, `quantity_reserved`, `reservation_status`, `expires_at`, `released_at`) VALUES
(1, '2026-03-13 16:00:00.000000', '2026-03-15 17:00:00.000000', 1, 1, 1, 1, 'RELEASED', '2026-03-15 12:00:00.000000', '2026-03-15 17:00:00.000000'),
(2, '2026-03-23 16:00:00.000000', '2026-03-23 16:00:00.000000', 2, 5, 1, 1, 'ACTIVE', '2026-04-15 18:00:00.000000', NULL),
(3, '2026-04-01 16:00:00.000000', '2026-04-01 16:00:00.000000', 3, 7, 1, 1, 'ACTIVE', '2026-04-16 18:00:00.000000', NULL),
(4, '2026-04-07 16:00:00.000000', '2026-04-07 16:00:00.000000', 4, 11, 1, 2, 'ACTIVE', '2026-04-17 18:00:00.000000', NULL),
(5, '2026-04-09 10:00:00.000000', '2026-04-09 18:00:00.000000', 5, 12, 1, 1, 'EXPIRED', '2026-04-09 18:00:00.000000', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `inventory_stock`
--

CREATE TABLE `inventory_stock` (
  `inventory_stock_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `warehouse_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `on_hand_qty` bigint(20) NOT NULL DEFAULT 0,
  `reserved_qty` bigint(20) NOT NULL DEFAULT 0,
  `available_qty` bigint(20) GENERATED ALWAYS AS (`on_hand_qty` - `reserved_qty`) STORED,
  `low_stock_threshold` bigint(20) NOT NULL DEFAULT 5,
  `reorder_point` bigint(20) NOT NULL DEFAULT 10,
  `is_allow_backorder` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `inventory_stock`
--

INSERT INTO `inventory_stock` (`inventory_stock_id`, `created_date`, `last_modified_date`, `warehouse_id`, `product_id`, `on_hand_qty`, `reserved_qty`, `low_stock_threshold`, `reorder_point`, `is_allow_backorder`) VALUES
(1, '2026-04-10 12:20:00.000000', '2026-04-10 12:20:00.000000', 1, 1, 25, 1, 5, 10, 0),
(2, '2026-04-10 12:21:00.000000', '2026-04-10 12:21:00.000000', 1, 5, 12, 1, 4, 8, 0),
(3, '2026-04-10 12:22:00.000000', '2026-04-10 12:22:00.000000', 1, 7, 20, 1, 5, 10, 1),
(4, '2026-04-10 12:23:00.000000', '2026-04-10 12:23:00.000000', 1, 9, 6, 1, 3, 6, 0),
(5, '2026-04-10 12:24:00.000000', '2026-04-10 12:24:00.000000', 1, 11, 10, 2, 4, 8, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `inventory_transactions`
--

CREATE TABLE `inventory_transactions` (
  `inventory_transaction_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `warehouse_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `transaction_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL CHECK (`transaction_type` in ('RECEIPT','ISSUE','RESERVE','RELEASE','ADJUSTMENT')),
  `reference_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_id` bigint(20) DEFAULT NULL,
  `before_on_hand` bigint(20) NOT NULL DEFAULT 0,
  `change_on_hand` bigint(20) NOT NULL DEFAULT 0,
  `after_on_hand` bigint(20) NOT NULL DEFAULT 0,
  `before_reserved` bigint(20) NOT NULL DEFAULT 0,
  `change_reserved` bigint(20) NOT NULL DEFAULT 0,
  `after_reserved` bigint(20) NOT NULL DEFAULT 0,
  `note` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `inventory_transactions`
--

INSERT INTO `inventory_transactions` (`inventory_transaction_id`, `created_date`, `last_modified_date`, `warehouse_id`, `product_id`, `transaction_type`, `reference_type`, `reference_id`, `before_on_hand`, `change_on_hand`, `after_on_hand`, `before_reserved`, `change_reserved`, `after_reserved`, `note`, `created_by`) VALUES
(1, '2026-04-10 12:30:00.000000', '2026-04-10 12:30:00.000000', 1, 1, 'RECEIPT', 'STOCK_RECEIPT', 1, 20, 5, 25, 0, 0, 0, 'Nhập lô Honda Vision tháng 4.', 1),
(2, '2026-04-10 12:31:00.000000', '2026-04-10 12:31:00.000000', 1, 5, 'RECEIPT', 'STOCK_RECEIPT', 3, 9, 3, 12, 0, 0, 0, 'Nhập lô Yamaha Exciter mới.', 1),
(3, '2026-04-10 12:32:00.000000', '2026-04-10 12:32:00.000000', 1, 7, 'RESERVE', 'BILL', 3, 20, 0, 20, 0, 1, 1, 'Giữ hàng cho đơn VinFast Evo200.', 1),
(4, '2026-04-10 12:33:00.000000', '2026-04-10 12:33:00.000000', 1, 9, 'RECEIPT', 'STOCK_RECEIPT', 5, 4, 2, 6, 0, 0, 0, 'Nhập thêm Kawasaki Z650 ABS.', 1),
(5, '2026-04-10 12:34:00.000000', '2026-04-10 12:34:00.000000', 1, 11, 'ISSUE', 'STOCK_ISSUE', 4, 12, -2, 10, 2, 0, 2, 'Xuất kho cho đơn Honda ADV 160.', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `product_id` bigint(20) NOT NULL,
  `sku` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount` double NOT NULL DEFAULT 0,
  `final_price` bigint(20) NOT NULL DEFAULT 0,
  `unit_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `is_track_inventory` tinyint(1) NOT NULL DEFAULT 1,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` bigint(20) NOT NULL DEFAULT 0,
  `quantity` bigint(20) NOT NULL DEFAULT 0,
  `category_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`product_id`, `sku`, `created_date`, `last_modified_date`, `description`, `discount`, `final_price`, `unit_name`, `is_deleted`, `is_track_inventory`, `name`, `price`, `quantity`, `category_id`) VALUES
(1, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Xe tay ga phổ thông, cốp rộng, tiết kiệm nhiên liệu và dễ điều khiển trong phố.', 5, 36575000, 'item', 0, 1, 'Honda Vision Cao cấp 2026', 38500000, 20, 1),
(2, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Thiết kế gọn nhẹ, yên thấp và phù hợp người cần mẫu xe linh hoạt hằng ngày.', 4, 30720000, 'item', 0, 1, 'Yamaha Janus Tiêu chuẩn 2026', 32000000, 15, 1),
(3, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Xe số bền bỉ, máy êm và chi phí sử dụng thấp cho sinh viên hoặc người đi làm.', 3, 18624000, 'item', 0, 1, 'Honda Wave Alpha 2026', 19200000, 25, 2),
(4, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Mẫu xe số phun xăng điện tử, vận hành ổn định và phù hợp di chuyển liên tục.', 4, 22560000, 'item', 0, 1, 'Yamaha Sirius FI 2026', 23500000, 18, 2),
(5, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.000000', 'Xe côn tay 155cc, thiết kế thể thao, tăng tốc tốt và nhiều công nghệ hỗ trợ lái.', 6, 51512000, 'item', 0, 1, 'Yamaha Exciter 155 VVA', 54800000, 11, 3),
(6, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Dáng thể thao, động cơ mạnh và phù hợp khách cần xe côn tay chạy phố lẫn đi xa.', 5, 47975000, 'item', 0, 1, 'Honda Winner X Thể thao', 50500000, 10, 3),
(7, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Xe điện quãng đường dài, sạc tiện, tăng tốc mượt và chi phí vận hành dễ chịu.', 4, 24000000, 'item', 0, 1, 'VinFast Evo200', 25000000, 16, 4),
(8, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Thiết kế retro nhỏ gọn, phù hợp khách cần xe điện thời trang để đi lại đô thị.', 5, 29450000, 'item', 0, 1, 'Yadea Orla P 2026', 31000000, 11, 4),
(9, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Mô tô tầm trung 650cc, tư thế lái dễ làm quen và phù hợp chạy phố lẫn touring nhẹ.', 7, 173910000, 'item', 0, 1, 'Kawasaki Z650 ABS', 187000000, 6, 5),
(10, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Mô tô cổ điển hiện đại, máy êm, đầm xe và phù hợp khách thích phong cách retro.', 5, 122550000, 'item', 0, 1, 'Honda CB350 H\'ness', 129000000, 7, 5),
(11, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Xe đa dụng yên cao, phuộc tốt và tư thế lái thoải mái cho cả đi phố lẫn đi xa.', 4, 81600000, 'item', 0, 1, 'Honda ADV 160', 85000000, 8, 6),
(12, NULL, '2026-04-10 15:41:10.029805', '2026-04-10 15:41:10.029805', 'Mẫu xe đa dụng nhỏ gọn, phong cách địa hình nhẹ và phù hợp khách thích sự khác biệt.', 3, 30070000, 'item', 0, 1, 'Yamaha PG-1', 31000000, 13, 6);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_brand`
--

CREATE TABLE `product_brand` (
  `product_brand_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `brand_id` bigint(20) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_brand`
--

INSERT INTO `product_brand` (`product_brand_id`, `product_id`, `brand_id`, `is_primary`) VALUES
(1, 1, 1, 1),
(2, 2, 2, 1),
(3, 5, 2, 1),
(4, 7, 5, 1),
(5, 9, 4, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_supplier`
--

CREATE TABLE `product_supplier` (
  `product_supplier_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `supplier_id` bigint(20) NOT NULL,
  `supplier_sku` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cost_price` bigint(20) NOT NULL DEFAULT 0,
  `min_order_qty` bigint(20) NOT NULL DEFAULT 1,
  `lead_time_days` int(11) NOT NULL DEFAULT 0,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_supplier`
--

INSERT INTO `product_supplier` (`product_supplier_id`, `product_id`, `supplier_id`, `supplier_sku`, `cost_price`, `min_order_qty`, `lead_time_days`, `is_primary`) VALUES
(1, 1, 1, 'HVN-VISION-2026', 34000000, 1, 7, 1),
(2, 2, 2, 'YMVN-JANUS-2026', 28600000, 1, 6, 1),
(3, 5, 2, 'YMVN-EX155-2026', 47000000, 1, 10, 1),
(4, 7, 5, 'VFS-EVO200-2026', 21500000, 1, 5, 1),
(5, 9, 4, 'KWSK-Z650-2026', 160000000, 1, 14, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `roles`
--

CREATE TABLE `roles` (
  `role_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `role_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `roles`
--

INSERT INTO `roles` (`role_id`, `created_date`, `last_modified_date`, `role_name`) VALUES
(1, '2026-04-10 15:41:09.814482', '2026-04-10 15:41:09.814482', 'ROLE_ADMIN'),
(2, '2026-04-10 15:41:09.814482', '2026-04-10 15:41:09.814482', 'ROLE_USER');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `spring_session`
--

CREATE TABLE `spring_session` (
  `PRIMARY_ID` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `SESSION_ID` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `CREATION_TIME` bigint(20) NOT NULL,
  `LAST_ACCESS_TIME` bigint(20) NOT NULL,
  `MAX_INACTIVE_INTERVAL` int(11) NOT NULL,
  `EXPIRY_TIME` bigint(20) NOT NULL,
  `PRINCIPAL_NAME` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `spring_session`
--

INSERT INTO `spring_session` (`PRIMARY_ID`, `SESSION_ID`, `CREATION_TIME`, `LAST_ACCESS_TIME`, `MAX_INACTIVE_INTERVAL`, `EXPIRY_TIME`, `PRINCIPAL_NAME`) VALUES
('11111111-1111-1111-1111-111111111111', 'aaaaaaa1-aaaa-4aaa-8aaa-aaaaaaaaaaa1', 1775800000000, 1775800300000, 1800, 1775801800000, 'admin@gmail.com'),
('22222222-2222-2222-2222-222222222222', 'bbbbbbb2-bbbb-4bbb-8bbb-bbbbbbbbbbb2', 1775801000000, 1775801100000, 1800, 1775802800000, 'huyen@gmail.com'),
('33333333-3333-3333-3333-333333333333', 'ccccccc3-cccc-4ccc-8ccc-ccccccccccc3', 1775802000000, 1775802300000, 1800, 1775803800000, 'admin@gmail.com'),
('44444444-4444-4444-4444-444444444444', 'ddddddd4-dddd-4ddd-8ddd-ddddddddddd4', 1775803000000, 1775803200000, 1800, 1775804800000, 'huyen@gmail.com'),
('55555555-5555-5555-5555-555555555555', 'eeeeeee5-eeee-4eee-8eee-eeeeeeeeeee5', 1775804000000, 1775804300000, 1800, 1775805800000, 'admin@gmail.com');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `spring_session_attributes`
--

CREATE TABLE `spring_session_attributes` (
  `SESSION_PRIMARY_ID` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ATTRIBUTE_NAME` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ATTRIBUTE_BYTES` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `spring_session_attributes`
--

INSERT INTO `spring_session_attributes` (`SESSION_PRIMARY_ID`, `ATTRIBUTE_NAME`, `ATTRIBUTE_BYTES`) VALUES
('11111111-1111-1111-1111-111111111111', 'SPRING_SECURITY_CONTEXT', 0x01020304),
('22222222-2222-2222-2222-222222222222', 'SPRING_SECURITY_CONTEXT', 0x02030405),
('33333333-3333-3333-3333-333333333333', 'SPRING_SECURITY_CONTEXT', 0x03040506),
('44444444-4444-4444-4444-444444444444', 'SPRING_SECURITY_CONTEXT', 0x04050607),
('55555555-5555-5555-5555-555555555555', 'SPRING_SECURITY_CONTEXT', 0x05060708);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `stock_issues`
--

CREATE TABLE `stock_issues` (
  `stock_issue_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `issue_code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `warehouse_id` bigint(20) NOT NULL,
  `bill_id` bigint(20) DEFAULT NULL,
  `issue_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SALE' CHECK (`issue_type` in ('SALE','RETURN','ADJUSTMENT')),
  `issue_status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DRAFT' CHECK (`issue_status` in ('DRAFT','CONFIRMED','CANCELLED')),
  `confirmed_at` datetime(6) DEFAULT NULL,
  `note` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `stock_issues`
--

INSERT INTO `stock_issues` (`stock_issue_id`, `created_date`, `last_modified_date`, `issue_code`, `warehouse_id`, `bill_id`, `issue_type`, `issue_status`, `confirmed_at`, `note`, `created_by`) VALUES
(1, '2026-03-14 08:30:00.000000', '2026-03-14 09:00:00.000000', 'SI-20260314-001', 1, 1, 'SALE', 'CONFIRMED', '2026-03-14 09:00:00.000000', 'Xuất kho Honda Vision cho đơn #1.', 1),
(2, '2026-03-24 09:15:00.000000', '2026-03-24 09:30:00.000000', 'SI-20260324-002', 1, 2, 'SALE', 'CONFIRMED', '2026-03-24 09:30:00.000000', 'Xuất kho Yamaha Exciter cho đơn #2.', 1),
(3, '2026-04-02 09:00:00.000000', '2026-04-02 09:10:00.000000', 'SI-20260402-003', 1, 3, 'SALE', 'CONFIRMED', '2026-04-02 09:10:00.000000', 'Xuất kho VinFast Evo200 cho đơn #3.', 1),
(4, '2026-04-08 09:30:00.000000', '2026-04-08 09:30:00.000000', 'SI-20260408-004', 1, 4, 'SALE', 'DRAFT', NULL, 'Phiếu xuất kho chờ xác nhận cho đơn #4.', 1),
(5, '2026-04-09 13:30:00.000000', '2026-04-09 14:00:00.000000', 'SI-20260409-005', 1, 5, 'SALE', 'CONFIRMED', '2026-04-09 14:00:00.000000', 'Xuất kho Yamaha PG-1 cho đơn #5.', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `stock_issue_item`
--

CREATE TABLE `stock_issue_item` (
  `stock_issue_item_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `stock_issue_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `quantity` bigint(20) NOT NULL DEFAULT 0,
  `note` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `stock_issue_item`
--

INSERT INTO `stock_issue_item` (`stock_issue_item_id`, `created_date`, `last_modified_date`, `stock_issue_id`, `product_id`, `quantity`, `note`) VALUES
(1, '2026-03-14 09:00:00.000000', '2026-03-14 09:00:00.000000', 1, 1, 1, 'Xuất 1 xe Honda Vision.'),
(2, '2026-03-24 09:30:00.000000', '2026-03-24 09:30:00.000000', 2, 5, 1, 'Xuất 1 xe Yamaha Exciter 155.'),
(3, '2026-04-02 09:10:00.000000', '2026-04-02 09:10:00.000000', 3, 7, 1, 'Xuất 1 xe VinFast Evo200.'),
(4, '2026-04-08 09:30:00.000000', '2026-04-08 09:30:00.000000', 4, 11, 2, 'Dự kiến xuất 2 xe Honda ADV 160.'),
(5, '2026-04-09 14:00:00.000000', '2026-04-09 14:00:00.000000', 5, 12, 1, 'Xuất 1 xe Yamaha PG-1.');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `stock_receipts`
--

CREATE TABLE `stock_receipts` (
  `stock_receipt_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `receipt_code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_id` bigint(20) DEFAULT NULL,
  `warehouse_id` bigint(20) NOT NULL,
  `receipt_status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DRAFT' CHECK (`receipt_status` in ('DRAFT','CONFIRMED','CANCELLED')),
  `expected_at` datetime(6) DEFAULT NULL,
  `confirmed_at` datetime(6) DEFAULT NULL,
  `note` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `stock_receipts`
--

INSERT INTO `stock_receipts` (`stock_receipt_id`, `created_date`, `last_modified_date`, `receipt_code`, `supplier_id`, `warehouse_id`, `receipt_status`, `expected_at`, `confirmed_at`, `note`, `created_by`) VALUES
(1, '2026-04-10 13:00:00.000000', '2026-04-10 13:15:00.000000', 'SR-20260410-001', 1, 1, 'CONFIRMED', '2026-04-10 13:00:00.000000', '2026-04-10 13:15:00.000000', 'Nhập lô Honda Vision tháng 4.', 1),
(2, '2026-04-10 13:05:00.000000', '2026-04-10 13:20:00.000000', 'SR-20260410-002', 2, 1, 'CONFIRMED', '2026-04-10 13:05:00.000000', '2026-04-10 13:20:00.000000', 'Nhập lô Yamaha Janus mới.', 1),
(3, '2026-04-10 13:10:00.000000', '2026-04-10 13:30:00.000000', 'SR-20260410-003', 2, 1, 'CONFIRMED', '2026-04-10 13:10:00.000000', '2026-04-10 13:30:00.000000', 'Nhập lô Exciter 155 VVA.', 1),
(4, '2026-04-10 13:15:00.000000', '2026-04-10 13:15:00.000000', 'SR-20260410-004', 5, 1, 'DRAFT', '2026-04-11 09:00:00.000000', NULL, 'Phiếu nhập dự kiến cho VinFast Evo200.', 1),
(5, '2026-04-10 13:20:00.000000', '2026-04-10 13:40:00.000000', 'SR-20260410-005', 4, 1, 'CONFIRMED', '2026-04-10 13:20:00.000000', '2026-04-10 13:40:00.000000', 'Nhập thêm Kawasaki Z650 ABS.', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `stock_receipt_item`
--

CREATE TABLE `stock_receipt_item` (
  `stock_receipt_item_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `stock_receipt_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `quantity` bigint(20) NOT NULL DEFAULT 0,
  `unit_cost` bigint(20) NOT NULL DEFAULT 0,
  `line_total` bigint(20) GENERATED ALWAYS AS (`quantity` * `unit_cost`) STORED,
  `note` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `stock_receipt_item`
--

INSERT INTO `stock_receipt_item` (`stock_receipt_item_id`, `created_date`, `last_modified_date`, `stock_receipt_id`, `product_id`, `quantity`, `unit_cost`, `note`) VALUES
(1, '2026-04-10 13:16:00.000000', '2026-04-10 13:16:00.000000', 1, 1, 5, 34000000, 'Lô Vision màu đen và trắng.'),
(2, '2026-04-10 13:21:00.000000', '2026-04-10 13:21:00.000000', 2, 2, 4, 28600000, 'Lô Janus tiêu chuẩn.'),
(3, '2026-04-10 13:31:00.000000', '2026-04-10 13:31:00.000000', 3, 5, 3, 47000000, 'Lô Exciter 155 phục vụ đơn mới.'),
(4, '2026-04-10 13:32:00.000000', '2026-04-10 13:32:00.000000', 4, 7, 6, 21500000, 'Lô VinFast Evo200 chờ xác nhận.'),
(5, '2026-04-10 13:41:00.000000', '2026-04-10 13:41:00.000000', 5, 9, 2, 160000000, 'Lô Kawasaki Z650 ABS bổ sung cho kho.');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `suppliers`
--

CREATE TABLE `suppliers` (
  `supplier_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `supplier_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `supplier_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `suppliers`
--

INSERT INTO `suppliers` (`supplier_id`, `created_date`, `last_modified_date`, `supplier_code`, `supplier_name`, `contact_name`, `phone`, `email`, `address`, `tax_code`, `note`, `is_active`) VALUES
(1, '2026-04-10 16:40:00.000000', '2026-04-10 16:40:00.000000', 'SUP-HONDA', 'Honda Việt Nam', 'Nguyễn Đức Hòa', '0901000001', 'honda@supplier.vn', 'Phúc Thắng, Phúc Yên, Vĩnh Phúc', '0100100001', 'Đối tác cung ứng xe tay ga và xe số Honda.', 1),
(2, '2026-04-10 16:41:00.000000', '2026-04-10 16:41:00.000000', 'SUP-YAMAHA', 'Yamaha Motor Việt Nam', 'Trần Gia An', '0901000002', 'yamaha@supplier.vn', 'Nội Bài, Sóc Sơn, Hà Nội', '0100100002', 'Đối tác cung ứng xe Yamaha cho showroom.', 1),
(3, '2026-04-10 16:42:00.000000', '2026-04-10 16:42:00.000000', 'SUP-SUZUKI', 'Suzuki Việt Nam', 'Lê Quốc Minh', '0901000003', 'suzuki@supplier.vn', 'Biên Hòa, Đồng Nai', '0100100003', 'Đối tác cung ứng xe Suzuki và phụ tùng bảo dưỡng.', 1),
(4, '2026-04-10 16:43:00.000000', '2026-04-10 16:43:00.000000', 'SUP-KAWASAKI', 'Kawasaki Motors Việt Nam', 'Phạm Hoàng Long', '0901000004', 'kawasaki@supplier.vn', 'Quận 7, TP. Hồ Chí Minh', '0100100004', 'Đối tác cung ứng các dòng mô tô tầm trung.', 1),
(5, '2026-04-10 16:44:00.000000', '2026-04-10 16:44:00.000000', 'SUP-VINFAST', 'VinFast Trading', 'Đặng Huy Nam', '0901000005', 'vinfast@supplier.vn', 'Hải Phòng', '0100100005', 'Đối tác xe điện và dịch vụ hậu mãi VinFast.', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `warehouses`
--

CREATE TABLE `warehouses` (
  `warehouse_id` bigint(20) NOT NULL,
  `created_date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `last_modified_date` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `warehouse_code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `warehouse_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `manager_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `warehouses`
--

INSERT INTO `warehouses` (`warehouse_id`, `created_date`, `last_modified_date`, `warehouse_code`, `warehouse_name`, `address`, `manager_name`, `phone`, `is_default`, `is_active`) VALUES
(1, '2026-04-10 16:10:13.853786', '2026-04-10 16:10:13.853786', 'WH-HN-01', 'Kho trung tâm Hà Nội', 'Hà Nội', 'Kho mặc định', '0900000000', 1, 1);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`banner_id`),
  ADD KEY `idx_banners_position_code` (`position_code`),
  ADD KEY `idx_banners_active_range` (`is_active`,`start_at`,`end_at`),
  ADD KEY `fk_banners_created_by` (`created_by`),
  ADD KEY `FKrasb0fhgrguqgcllkxjw1vois` (`content_page_id`),
  ADD KEY `FK8dby9grri4if46ufkjw83irph` (`updated_by`);

--
-- Chỉ mục cho bảng `bills`
--
ALTER TABLE `bills`
  ADD PRIMARY KEY (`bill_id`),
  ADD KEY `idx_bills_customer_id` (`customer_id`),
  ADD KEY `idx_bills_status` (`status`),
  ADD KEY `idx_bills_created_date` (`created_date`);

--
-- Chỉ mục cho bảng `bill_detail`
--
ALTER TABLE `bill_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_bill_detail_bill_id` (`bill_id`),
  ADD KEY `idx_bill_detail_product_id` (`product_id`),
  ADD KEY `idx_bill_detail_created_date` (`created_date`);

--
-- Chỉ mục cho bảng `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`brand_id`),
  ADD UNIQUE KEY `uk_brands_name` (`name`),
  ADD UNIQUE KEY `uk_brands_code` (`code`);

--
-- Chỉ mục cho bảng `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`cart_id`),
  ADD UNIQUE KEY `uk_carts_customer_id` (`customer_id`);

--
-- Chỉ mục cho bảng `cart_detail`
--
ALTER TABLE `cart_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cart_detail_cart_id` (`cart_id`),
  ADD KEY `idx_cart_detail_product_id` (`product_id`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `uk_categories_name` (`name`);

--
-- Chỉ mục cho bảng `content_pages`
--
ALTER TABLE `content_pages`
  ADD PRIMARY KEY (`content_page_id`),
  ADD UNIQUE KEY `uk_content_pages_slug` (`slug`),
  ADD KEY `idx_content_pages_type_published` (`page_type`,`is_published`),
  ADD KEY `fk_content_pages_created_by` (`created_by`),
  ADD KEY `fk_content_pages_updated_by` (`updated_by`);

--
-- Chỉ mục cho bảng `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `uk_customers_email` (`email`),
  ADD UNIQUE KEY `uk_customers_phone` (`phone`),
  ADD KEY `idx_customers_role_id` (`role_id`);

--
-- Chỉ mục cho bảng `dashboard_alerts`
--
ALTER TABLE `dashboard_alerts`
  ADD PRIMARY KEY (`dashboard_alert_id`),
  ADD KEY `idx_dashboard_alerts_type_status` (`alert_type`,`alert_status`),
  ADD KEY `idx_dashboard_alerts_detected_at` (`detected_at`);

--
-- Chỉ mục cho bảng `dashboard_daily_metrics`
--
ALTER TABLE `dashboard_daily_metrics`
  ADD PRIMARY KEY (`report_date`),
  ADD KEY `idx_dashboard_daily_metrics_top_product_id` (`top_product_id`);

--
-- Chỉ mục cho bảng `data_jobs`
--
ALTER TABLE `data_jobs`
  ADD PRIMARY KEY (`data_job_id`),
  ADD KEY `idx_data_jobs_type_entity_status` (`job_type`,`entity_name`,`status`),
  ADD KEY `fk_data_jobs_requested_by` (`requested_by`);

--
-- Chỉ mục cho bảng `data_job_errors`
--
ALTER TABLE `data_job_errors`
  ADD PRIMARY KEY (`data_job_error_id`),
  ADD KEY `idx_data_job_errors_job_id` (`data_job_id`);

--
-- Chỉ mục cho bảng `faq_items`
--
ALTER TABLE `faq_items`
  ADD PRIMARY KEY (`faq_item_id`),
  ADD KEY `idx_faq_items_page_id` (`content_page_id`);

--
-- Chỉ mục cho bảng `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`feedback_id`),
  ADD KEY `idx_feedback_product_id` (`product_id`),
  ADD KEY `idx_feedback_created_date` (`created_date`);

--
-- Chỉ mục cho bảng `images`
--
ALTER TABLE `images`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `idx_images_product_id` (`product_id`);

--
-- Chỉ mục cho bảng `inventory_reservations`
--
ALTER TABLE `inventory_reservations`
  ADD PRIMARY KEY (`inventory_reservation_id`),
  ADD KEY `idx_inventory_reservations_bill_id` (`bill_id`),
  ADD KEY `idx_inventory_reservations_product_id` (`product_id`),
  ADD KEY `idx_inventory_reservations_status` (`reservation_status`),
  ADD KEY `fk_inventory_reservations_warehouse` (`warehouse_id`);

--
-- Chỉ mục cho bảng `inventory_stock`
--
ALTER TABLE `inventory_stock`
  ADD PRIMARY KEY (`inventory_stock_id`),
  ADD UNIQUE KEY `uk_inventory_stock_warehouse_product` (`warehouse_id`,`product_id`),
  ADD KEY `idx_inventory_stock_product_id` (`product_id`),
  ADD KEY `idx_inventory_stock_available_qty` (`available_qty`),
  ADD KEY `idx_inventory_stock_low_stock` (`available_qty`,`low_stock_threshold`);

--
-- Chỉ mục cho bảng `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  ADD PRIMARY KEY (`inventory_transaction_id`),
  ADD KEY `idx_inventory_transactions_warehouse_product` (`warehouse_id`,`product_id`),
  ADD KEY `idx_inventory_transactions_reference` (`reference_type`,`reference_id`),
  ADD KEY `idx_inventory_transactions_created_date` (`created_date`),
  ADD KEY `fk_inventory_transactions_product` (`product_id`),
  ADD KEY `fk_inventory_transactions_created_by` (`created_by`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD UNIQUE KEY `uk_products_name` (`name`),
  ADD UNIQUE KEY `uk_products_sku` (`sku`),
  ADD KEY `idx_products_category_id` (`category_id`),
  ADD KEY `idx_products_is_deleted` (`is_deleted`),
  ADD KEY `idx_products_final_price` (`final_price`);

--
-- Chỉ mục cho bảng `product_brand`
--
ALTER TABLE `product_brand`
  ADD PRIMARY KEY (`product_brand_id`),
  ADD UNIQUE KEY `uk_product_brand_product_brand` (`product_id`,`brand_id`),
  ADD KEY `idx_product_brand_brand_id` (`brand_id`);

--
-- Chỉ mục cho bảng `product_supplier`
--
ALTER TABLE `product_supplier`
  ADD PRIMARY KEY (`product_supplier_id`),
  ADD UNIQUE KEY `uk_product_supplier_product_supplier` (`product_id`,`supplier_id`),
  ADD KEY `idx_product_supplier_supplier_id` (`supplier_id`);

--
-- Chỉ mục cho bảng `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `uk_roles_role_name` (`role_name`);

--
-- Chỉ mục cho bảng `spring_session`
--
ALTER TABLE `spring_session`
  ADD PRIMARY KEY (`PRIMARY_ID`),
  ADD UNIQUE KEY `SPRING_SESSION_IX1` (`SESSION_ID`),
  ADD KEY `SPRING_SESSION_IX2` (`EXPIRY_TIME`),
  ADD KEY `SPRING_SESSION_IX3` (`PRINCIPAL_NAME`);

--
-- Chỉ mục cho bảng `spring_session_attributes`
--
ALTER TABLE `spring_session_attributes`
  ADD PRIMARY KEY (`SESSION_PRIMARY_ID`,`ATTRIBUTE_NAME`);

--
-- Chỉ mục cho bảng `stock_issues`
--
ALTER TABLE `stock_issues`
  ADD PRIMARY KEY (`stock_issue_id`),
  ADD UNIQUE KEY `uk_stock_issues_code` (`issue_code`),
  ADD KEY `idx_stock_issues_warehouse_id` (`warehouse_id`),
  ADD KEY `idx_stock_issues_bill_id` (`bill_id`),
  ADD KEY `fk_stock_issues_created_by` (`created_by`);

--
-- Chỉ mục cho bảng `stock_issue_item`
--
ALTER TABLE `stock_issue_item`
  ADD PRIMARY KEY (`stock_issue_item_id`),
  ADD KEY `idx_stock_issue_item_issue_id` (`stock_issue_id`),
  ADD KEY `idx_stock_issue_item_product_id` (`product_id`);

--
-- Chỉ mục cho bảng `stock_receipts`
--
ALTER TABLE `stock_receipts`
  ADD PRIMARY KEY (`stock_receipt_id`),
  ADD UNIQUE KEY `uk_stock_receipts_code` (`receipt_code`),
  ADD KEY `idx_stock_receipts_supplier_id` (`supplier_id`),
  ADD KEY `idx_stock_receipts_warehouse_id` (`warehouse_id`),
  ADD KEY `fk_stock_receipts_created_by` (`created_by`);

--
-- Chỉ mục cho bảng `stock_receipt_item`
--
ALTER TABLE `stock_receipt_item`
  ADD PRIMARY KEY (`stock_receipt_item_id`),
  ADD KEY `idx_stock_receipt_item_receipt_id` (`stock_receipt_id`),
  ADD KEY `idx_stock_receipt_item_product_id` (`product_id`);

--
-- Chỉ mục cho bảng `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`supplier_id`),
  ADD UNIQUE KEY `uk_suppliers_code` (`supplier_code`),
  ADD UNIQUE KEY `uk_suppliers_email` (`email`);

--
-- Chỉ mục cho bảng `warehouses`
--
ALTER TABLE `warehouses`
  ADD PRIMARY KEY (`warehouse_id`),
  ADD UNIQUE KEY `uk_warehouses_code` (`warehouse_code`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `banners`
--
ALTER TABLE `banners`
  MODIFY `banner_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `bills`
--
ALTER TABLE `bills`
  MODIFY `bill_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `bill_detail`
--
ALTER TABLE `bill_detail`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `brands`
--
ALTER TABLE `brands`
  MODIFY `brand_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `carts`
--
ALTER TABLE `carts`
  MODIFY `cart_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `cart_detail`
--
ALTER TABLE `cart_detail`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `content_pages`
--
ALTER TABLE `content_pages`
  MODIFY `content_page_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `dashboard_alerts`
--
ALTER TABLE `dashboard_alerts`
  MODIFY `dashboard_alert_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `data_jobs`
--
ALTER TABLE `data_jobs`
  MODIFY `data_job_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT cho bảng `data_job_errors`
--
ALTER TABLE `data_job_errors`
  MODIFY `data_job_error_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `faq_items`
--
ALTER TABLE `faq_items`
  MODIFY `faq_item_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `feedback`
--
ALTER TABLE `feedback`
  MODIFY `feedback_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `images`
--
ALTER TABLE `images`
  MODIFY `image_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `inventory_reservations`
--
ALTER TABLE `inventory_reservations`
  MODIFY `inventory_reservation_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `inventory_stock`
--
ALTER TABLE `inventory_stock`
  MODIFY `inventory_stock_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  MODIFY `inventory_transaction_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `product_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `product_brand`
--
ALTER TABLE `product_brand`
  MODIFY `product_brand_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `product_supplier`
--
ALTER TABLE `product_supplier`
  MODIFY `product_supplier_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `stock_issues`
--
ALTER TABLE `stock_issues`
  MODIFY `stock_issue_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `stock_issue_item`
--
ALTER TABLE `stock_issue_item`
  MODIFY `stock_issue_item_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `stock_receipts`
--
ALTER TABLE `stock_receipts`
  MODIFY `stock_receipt_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `stock_receipt_item`
--
ALTER TABLE `stock_receipt_item`
  MODIFY `stock_receipt_item_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `supplier_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `warehouses`
--
ALTER TABLE `warehouses`
  MODIFY `warehouse_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `banners`
--
ALTER TABLE `banners`
  ADD CONSTRAINT `FK8dby9grri4if46ufkjw83irph` FOREIGN KEY (`updated_by`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `FKrasb0fhgrguqgcllkxjw1vois` FOREIGN KEY (`content_page_id`) REFERENCES `content_pages` (`content_page_id`),
  ADD CONSTRAINT `fk_banners_created_by` FOREIGN KEY (`created_by`) REFERENCES `customers` (`customer_id`);

--
-- Các ràng buộc cho bảng `bills`
--
ALTER TABLE `bills`
  ADD CONSTRAINT `fk_bills_customers` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

--
-- Các ràng buộc cho bảng `bill_detail`
--
ALTER TABLE `bill_detail`
  ADD CONSTRAINT `fk_bill_detail_bills` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`bill_id`),
  ADD CONSTRAINT `fk_bill_detail_products` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `fk_carts_customers` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

--
-- Các ràng buộc cho bảng `cart_detail`
--
ALTER TABLE `cart_detail`
  ADD CONSTRAINT `fk_cart_detail_carts` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`cart_id`),
  ADD CONSTRAINT `fk_cart_detail_products` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `content_pages`
--
ALTER TABLE `content_pages`
  ADD CONSTRAINT `fk_content_pages_created_by` FOREIGN KEY (`created_by`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `fk_content_pages_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `customers` (`customer_id`);

--
-- Các ràng buộc cho bảng `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `fk_customers_roles` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`);

--
-- Các ràng buộc cho bảng `dashboard_daily_metrics`
--
ALTER TABLE `dashboard_daily_metrics`
  ADD CONSTRAINT `fk_dashboard_daily_metrics_top_product` FOREIGN KEY (`top_product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `data_jobs`
--
ALTER TABLE `data_jobs`
  ADD CONSTRAINT `fk_data_jobs_requested_by` FOREIGN KEY (`requested_by`) REFERENCES `customers` (`customer_id`);

--
-- Các ràng buộc cho bảng `data_job_errors`
--
ALTER TABLE `data_job_errors`
  ADD CONSTRAINT `fk_data_job_errors_job` FOREIGN KEY (`data_job_id`) REFERENCES `data_jobs` (`data_job_id`);

--
-- Các ràng buộc cho bảng `faq_items`
--
ALTER TABLE `faq_items`
  ADD CONSTRAINT `fk_faq_items_page` FOREIGN KEY (`content_page_id`) REFERENCES `content_pages` (`content_page_id`);

--
-- Các ràng buộc cho bảng `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `fk_feedback_products` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `images`
--
ALTER TABLE `images`
  ADD CONSTRAINT `fk_images_products` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `inventory_reservations`
--
ALTER TABLE `inventory_reservations`
  ADD CONSTRAINT `fk_inventory_reservations_bill` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`bill_id`),
  ADD CONSTRAINT `fk_inventory_reservations_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  ADD CONSTRAINT `fk_inventory_reservations_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`);

--
-- Các ràng buộc cho bảng `inventory_stock`
--
ALTER TABLE `inventory_stock`
  ADD CONSTRAINT `fk_inventory_stock_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  ADD CONSTRAINT `fk_inventory_stock_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`);

--
-- Các ràng buộc cho bảng `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  ADD CONSTRAINT `fk_inventory_transactions_created_by` FOREIGN KEY (`created_by`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `fk_inventory_transactions_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  ADD CONSTRAINT `fk_inventory_transactions_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`);

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_categories` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);

--
-- Các ràng buộc cho bảng `product_brand`
--
ALTER TABLE `product_brand`
  ADD CONSTRAINT `fk_product_brand_brand` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`brand_id`),
  ADD CONSTRAINT `fk_product_brand_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `product_supplier`
--
ALTER TABLE `product_supplier`
  ADD CONSTRAINT `fk_product_supplier_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  ADD CONSTRAINT `fk_product_supplier_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`);

--
-- Các ràng buộc cho bảng `spring_session_attributes`
--
ALTER TABLE `spring_session_attributes`
  ADD CONSTRAINT `SPRING_SESSION_ATTRIBUTES_FK` FOREIGN KEY (`SESSION_PRIMARY_ID`) REFERENCES `spring_session` (`PRIMARY_ID`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `stock_issues`
--
ALTER TABLE `stock_issues`
  ADD CONSTRAINT `fk_stock_issues_bill` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`bill_id`),
  ADD CONSTRAINT `fk_stock_issues_created_by` FOREIGN KEY (`created_by`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `fk_stock_issues_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`);

--
-- Các ràng buộc cho bảng `stock_issue_item`
--
ALTER TABLE `stock_issue_item`
  ADD CONSTRAINT `fk_stock_issue_item_issue` FOREIGN KEY (`stock_issue_id`) REFERENCES `stock_issues` (`stock_issue_id`),
  ADD CONSTRAINT `fk_stock_issue_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `stock_receipts`
--
ALTER TABLE `stock_receipts`
  ADD CONSTRAINT `fk_stock_receipts_created_by` FOREIGN KEY (`created_by`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `fk_stock_receipts_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`),
  ADD CONSTRAINT `fk_stock_receipts_warehouse` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`warehouse_id`);

--
-- Các ràng buộc cho bảng `stock_receipt_item`
--
ALTER TABLE `stock_receipt_item`
  ADD CONSTRAINT `fk_stock_receipt_item_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  ADD CONSTRAINT `fk_stock_receipt_item_receipt` FOREIGN KEY (`stock_receipt_id`) REFERENCES `stock_receipts` (`stock_receipt_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
