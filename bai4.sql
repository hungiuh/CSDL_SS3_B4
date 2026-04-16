create database orders_db;

use orders_db;

-- 1. Cầu trúc bảng đơn hàng hiện tại
CREATE TABLE ORDERS (
OrderID INT PRIMARY KEY AUTO_INCREMENT,
CustomerName VARCHAR(100),
OrderDate DATETIME,
TotalAmount DECIMAL(18, 2),
Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
-- Giải pháp Soft Delete thường yêu cầu thêm cột này:
IsDeleted BIT DEFAULT 0
) ;

-- 2. Dữ liệu thực tế: Hôn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
(N'Nguyen Văn A', '2023-01-10', 500000, 'Completed' ),
(N'Khách hàng vng lai', '2023-02-15', 1200000, 'Canceled' ), -- "Rác" cần xử lý
(N'Trần Thị B', '2023-05-20', 300000, 'Canceled' ), -- "Rác" cần xử lý
(N'Lê Văn C', '2024-01-05', 850000, 'Completed'); 

-- 3. Vẫn để truy vẫn chậm:
-- Mỗi khi tìm đơn hàng "Sống", hệ thong van phải quet qua đồng đơn "Hủy"
SELECT * FROM ORDERS WHERE Status = 'Completed';

-- Phân tích & đề xuất: 
-- Giải pháp 1: Xóa cứng (Hard Delete)  DELETE FROM ORDERS WHERE Status = 'Canceled';
-- Giải pháp 2: Đánh dấu xóa (Soft Delete) UPDATE ORDERSSET IsDeleted = 1 WHERE Status = 'Canceled';

-- So sánh: Tiêu chí	          Hard Delete     Soft Delete
--          Dung lượng ổ cứng	  Giảm mạnh	     Không giảm
--           Tốc độ truy vấn	     Nhanh hơn	  Phải lọc thêm
-- 			Lịch sử kế toán	     Mất dữ liệu	 Giữ nguyên
--           Khôi phục	         Không thể	     Có thể
-- 			Audit	             Không đáp ứng   Đáp ứng

-- Lựa chọn: theo em thì nên dùng soft delete

-- Thiết kế & triển khai 
-- 1. Đánh dấu các đơn bị hủy
-- UPDATE ORDERS
-- SET IsDeleted = 1
-- WHERE Status = 'Canceled';
