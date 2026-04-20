/*
CHỈ LẤY ĐƠN HÀNG CÓ GIÁ TRỊ THANH TOÁN TOTAL_AMOUNT DAO ĐỘNG 2TR ĐẾN 5TR
TRẠNG THÁI ĐƠN HÀNG KO ĐC TRẠNG THÁI CANCELLED
Nếu đơn hàng > 4.000.000đ, in ra 'Nguy hiểm', còn lại in ra 'Bình thường'.
Ưu tiên hiển thị các đơn đắt tiền nhất lên đầu. Trả về dữ liệu cho Trang thứ 3 (Mỗi trang giới hạn 20 dòng).
CÔNG THỨC TÍNH OFFSET 
OFFSET = (CURENT_PAGE-1) * LIMIT : n là muốn hiển thị trang
 Nếu Client API bị lỗi và truyền xuống tham số Page = 0 hoặc Page = -5, bạn sẽ chặn bằng code ở tầng Backend (if/else) như thế nào trước khi gọi SQL?

*/
SELECT 
    order_detail.*,
    CASE 
        WHEN total_amount > 4000000 THEN 'NGUY HIỂM'
        ELSE 'BÌNH THƯỜNG'
    END AS alert_level
FROM order_detail
WHERE 
    total_amount BETWEEN 2000000 AND 5000000
    
    AND status <> 'CANCELLED'
    
    AND (note LIKE '%gấp%' OR user_id IS NULL)

ORDER BY total_amount DESC

LIMIT 20 OFFSET 40;