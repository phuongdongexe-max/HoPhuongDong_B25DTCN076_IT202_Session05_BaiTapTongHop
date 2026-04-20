CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT ,
    total_amount DECIMAL(15, 2),
    status VARCHAR(20),
    note TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Orders (user_id, total_amount, status, note) 
    VALUES
        (101, 2500000, 'SUCCESS', 'Giao hàng gấp cho khách'),
        (NULL, 3000000, 'PENDING', 'Đơn ảo hệ thống'),
        (102, 4500000, 'PROCESSING', 'Kiểm tra kỹ'),
        (103, 5500000, 'SUCCESS', 'Đơn hàng gấp'),
        (104, 3000000, 'CANCELLED', 'Giao gấp'),
        (NULL, 1500000, 'PENDING', 'Đơn ảo'),
        (105, 2200000, 'SUCCESS', 'Bình thường');

SELECT order_id, user_id, total_amount, status, note,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders
WHERE 
    (total_amount BETWEEN 2000000 AND 5000000)
    AND (status <> 'CANCELLED')    
    AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;

-- Câu hỏi trong đề bài và câu trả lời:

-- SAI: SQL sẽ thực hiện AND trước, OR sau
WHERE total_amount BETWEEN 2000000 AND 5000000 
  AND status <> 'CANCELLED' 
  AND note LIKE '%gấp%' 
  OR user_id IS NULL -- Đây là dòng bị lỗi.

-- Sửa lại:
WHERE 
    -- Điều kiện bắt buộc 1: Khoảng giá
    (total_amount BETWEEN 2000000 AND 5000000) 
    
    -- Điều kiện bắt buộc 2: Trạng thái sạch
    AND (status <> 'CANCELLED') 
    
    -- Điều kiện "Hoặc": Phải nằm trong ngoặc để bảo vệ 2 điều kiện trên
    AND (
        note LIKE '%gấp%' 
        OR user_id IS NULL
    );

ORDER BY total_amount DESC
LIMIT 20 OFFSET 40; 
-- OFFSET 40 = (Trang 3 - 1) * 20 dòng mỗi trang
