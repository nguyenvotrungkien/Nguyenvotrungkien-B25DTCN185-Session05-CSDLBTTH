-- dữ liệu mẫu em nhờ AI tạo ra nhằm test select
create database BTTH;
use BTTH;

CREATE TABLE orders(
	order_id INT,
	total_amount INT,
	note TEXT,
    user_id INT,
    status varchar(10)
);
--  dữ liệu mẫu để chạy thử 
INSERT INTO orders VALUES
(13, 2100000, 'Giao gấp', 201, 'SUCCESS'),
(14, 2200000, 'Đơn gấp cần xử lý', 202, 'SUCCESS'),
(15, 2300000, 'Auto system', NULL, 'SUCCESS'),
(16, 2400000, 'Gấp trong ngày', 203, 'PENDING'),
(17, 2600000, 'Xử lý gấp', 204, 'SUCCESS'),
(18, 2700000, 'Auto', NULL, 'SUCCESS'),
(19, 2800000, 'Giao hàng gấp', 205, 'SUCCESS'),
(20, 2900000, 'Auto', NULL, 'PENDING'),
(21, 3100000, 'Gấp nhẹ', 206, 'SUCCESS'),
(22, 3200000, 'Auto', NULL, 'SUCCESS'),
(23, 3300000, 'Gấp', 207, 'SUCCESS'),
(24, 3400000, 'Auto', NULL, 'SUCCESS'),
(25, 3600000, 'Giao gấp', 208, 'SUCCESS'),
(26, 3700000, 'Auto', NULL, 'SUCCESS'),
(27, 3800000, 'Gấp liền', 209, 'SUCCESS'),
(28, 3900000, 'Auto', NULL, 'SUCCESS'),
(29, 4100000, 'Giao gấp', 210, 'SUCCESS'),
(30, 4200000, 'Auto', NULL, 'SUCCESS'),
(31, 4300000, 'Gấp', 211, 'PENDING'),
(32, 4400000, 'Auto', NULL, 'SUCCESS'),
(33, 4500000, 'Giao gấp', 212, 'SUCCESS'),
(34, 4600000, 'Auto', NULL, 'SUCCESS'),
(35, 4700000, 'Gấp mạnh', 213, 'SUCCESS'),
(36, 4800000, 'Auto', NULL, 'SUCCESS'),
(37, 4900000, 'Giao gấp', 214, 'SUCCESS'),
(38, 2500000, 'Giao gấp', 215, 'CANCELLED'),
(39, 3000000, 'Auto', NULL, 'CANCELLED'),
(40, 4500000, 'Gấp', 216, 'CANCELLED'),
(41, 1000000, 'Giao gấp', 217, 'SUCCESS'),
(42, 1500000, 'Auto', NULL, 'SUCCESS'),
(43, 6000000, 'Giao gấp', 218, 'SUCCESS'),
(44, 7000000, 'Auto', NULL, 'SUCCESS'),
(45, 2500000, 'Bình thường', 219, 'SUCCESS'),
(46, 3000000, 'Không có gì', 220, 'SUCCESS'),
(47, 3500000, 'Test đơn', 221, 'SUCCESS'),
(48, 2600000, 'Giao gấp', 222, 'SUCCESS'),
(49, 2700000, 'Auto', NULL, 'SUCCESS'),
(50, 2800000, 'Gấp luôn', 223, 'SUCCESS'),
(51, 2900000, 'Auto', NULL, 'SUCCESS'),
(52, 3100000, 'Giao gấp', 224, 'SUCCESS'),
(53, 3200000, 'Auto', NULL, 'SUCCESS'),
(54, 3300000, 'Gấp', 225, 'SUCCESS'),
(55, 3400000, 'Auto', NULL, 'SUCCESS'),
(56, 3600000, 'Giao gấp', 226, 'SUCCESS'),
(57, 3700000, 'Auto', NULL, 'SUCCESS'),
(58, 3800000, 'Gấp', 227, 'SUCCESS'),
(59, 3900000, 'Auto', NULL, 'SUCCESS'),
(60, 4100000, 'Giao gấp', 228, 'SUCCESS'),
(61, 4200000, 'Auto', NULL, 'SUCCESS'),
(62, 4300000, 'Gấp', 229, 'SUCCESS'),
(63, 4400000, 'Auto', NULL, 'SUCCESS'),
(64, 4500000, 'Giao gấp', 230, 'SUCCESS'),
(65, 4600000, 'Auto', NULL, 'SUCCESS'),
(66, 4700000, 'Gấp', 231, 'SUCCESS'),
(67, 4800000, 'Auto', NULL, 'SUCCESS'),
(68, 4900000, 'Giao gấp', 232, 'SUCCESS'),
(69, 5000000, 'Auto', NULL, 'SUCCESS'),
(70, 2000000, 'Gấp', 233, 'SUCCESS'),
(71, 2100000, 'Auto', NULL, 'SUCCESS'),
(72, 2200000, 'Giao gấp', 234, 'SUCCESS');
select *, 
CASE 
	-- Khi đơn hàng > 4000000, in ra nguy hiểm
	WHEN total_amount > 4000000 THEN 'Nguy hiểm'
    -- còn lại in ra bình thường
	ELSE 'Bình thường'
    END AS Alert_Level
from orders 
-- Lấy những đơn hàng có giá trị thanh toán (total_amount) dao động từ 2.000.000đ đến 5.000.000đ 
where total_amount between 2000000 and 5000000 
	-- trang thái status ko đc là CANCELLED
	and status <> 'CANCELLED'
	-- ghi chú (note) có chứa từ khóa "gấp"
    and (note LIKE '%gấp%' 
    -- cột user_id bị NULL
    OR user_id IS NULL)
-- sắp xếp ưu tiên hiển thị các đơn đắt tiền nhất lên đầu
ORDER BY total_amount DESC
-- Mỗi trang giới hạn 20 dòng
LIMIT 20 
-- bỏ đi 40 bản ghi đầu để trả về trang thứ 3
OFFSET 40;