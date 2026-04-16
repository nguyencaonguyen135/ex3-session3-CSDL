-- 1. TẠO BẢNG CUSTOMERS (MÔ PHỎNG BẢNG LỚN)

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, 
    Status VARCHAR(20), 
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

-- 2. DỮ LIỆU MẪU (CÓ BẪY DỮ LIỆU)

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'), 
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'), 
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'), 
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'), 
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');


-- 3. PHÂN TÍCH BÀI TOÁN 
-- Yêu cầu Giám đốc:
-- Lấy Tên + Email khách hàng:
--   Ở Hà Nội
--   Không mua hàng > 6 tháng tính từ 01/04/2026
--   Phải có Email (tránh crash hệ thống gửi mail)
--   Tài khoản phải Active

-- Mốc thời gian:
-- 01/04/2026 lùi 6 tháng = 01/10/2025
-- => chỉ lấy khách có LastPurchaseDate < '2025-10-01'

-- Lưu ý tối ưu:
-- KHÔNG dùng SELECT *
-- Vì bảng có hàng triệu record + hàng chục cột
-- SELECT * sẽ gây:
--   Tốn RAM
--   Tốn I/O Disk
--   Tốn băng thông mạng
--   Làm chậm hệ thống (bottleneck)

-- Nguyên tắc:
-- CHỈ LẤY ĐÚNG CỘT CẦN DÙNG (FullName, Email)


-- 4. GIẢI PHÁP CHUẨN (QUERY ĐÚNG NGHIỆP VỤ)
SELECT 
    FullName,
    Email
FROM CUSTOMERS
WHERE City = N'Hà Nội'             
    AND LastPurchaseDate < '2025-10-01' 
    AND Email IS NOT NULL             
    AND Status = 'Active';       
