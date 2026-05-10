create database session05_ex5;
use session05_ex5;
   
--  So sánh
/*
| Tiêu chí | Dùng OR | Dùng IN |
| Mức độ code sạch | Code dài, khó đọc | Code ngắn gọn, dễ đọc |
| Khả năng mở rộng | Nếu có 20 nguyên nhân sẽ phải viết rất nhiều OR | Chỉ cần thêm giá trị vào danh sách IN |
| Hiệu năng biên dịch SQL Engine | Phân tích nhiều điều kiện riêng lẻ | SQL Engine tối ưu tốt hơn |
| Khả năng bảo trì | Dễ sai sót khi viết nhiều OR | Dễ bảo trì hơn |
*/

/* NULL không hoạt động trong IN vì:
- NULL = NULL trả về UNKNOWN
- WHERE chỉ lấy TRUE
Phải dùng:
cancel_reason IS NULL
*/

-- Truy vấn tốt nhất

SELECT *
FROM Orders
WHERE cancel_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
)
OR cancel_reason IS NULL;
