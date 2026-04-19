-- 1.Cấu trúc bảng đơn hàng hiện tại
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY identity(1,1),
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18 , 2 ),
    Status VARCHAR(20),
    IsDeleted BIT DEFAULT 0
);
-- 2. Hồn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyên Văn A', '2023-01-10', 500000, 'Completed' ),
('Khách hàng vang lai', '2023-02-15', 1200000, 'Canceled' ), -- "Rac" can xử lý
('Trần Thị B', '2023-05-20', 300000, 'Canceled' ),
('Lê Văn C', '2024-01-05', 850000, 'Completed' );

-- Môi khi tìm đơn hàng "Sống", hệ thong van phải quet qua đong đơn "Huy"
SELECT * FROM ORDERS WHERE Status = 'Completed';
-- 1. PHÂN TÍCH & ĐỀ XUẤT
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';
SELECT *
FROM ORDERS
WHERE IsDeleted = 0;
SELECT *
FROM ORDERS
WHERE Status = 'Canceled';

