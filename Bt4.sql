CREATE TABLE orders (
    orderId INT PRIMARY KEY AUTO_INCREMENT,
    customerName VARCHAR(100),
    orderDate DATETIME,
    totalAmount DECIMAL(18,2),
    status VARCHAR(20),   -- Completed, Canceled, Pending
    isDeleted TINYINT(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO customers(fullname, email, city, lastPurchaseDate, status) VALUES
('Nguyễn Văn A', 'Hà Nội', '2025-09-01',500000, 'Completed'),
('Trần Thị B', 'Hà Nội', '2026-02-10',1200000, 'Canceles'),
('Trần Thị C', 'Hà Nội', '2025-08-15',300000, 'Canceled'),
('Trần Thị D', 'Hà Nội', '2025-07-01',850000, 'Completed'),
('Trần Thị E', 'TPHCM', '2025-06-01',900000, 'Completed');

update orders
set isDeleted = 1
where status ='Canceles'


-- | Tiêu chí        | Hard Delete | Soft Delete   |
-- | --------------- | ----------- | ------------- |
-- | Dung lượng      | ✅ Giảm mạnh | ❌ Không giảm  |
-- | Hiệu năng       | ✅ Nhanh     | ⚠️ Trung bình |
-- | Kiểm toán       | ❌ Không     | ✅ Có          |
-- | An toàn dữ liệu | ❌ Thấp      | ✅ Cao         |
