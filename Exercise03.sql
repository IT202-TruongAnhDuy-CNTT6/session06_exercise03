CREATE DATABASE ss06;
USE ss06;

SELECT user_id, COUNT(*) AS total_bookings,
    SUM(
        CASE 
            WHEN status = 'CANCELLED' THEN 1
            ELSE 0
        END
    ) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING COUNT(*) >= 10
   AND SUM(
        CASE 
            WHEN status = 'CANCELLED' THEN 1
            ELSE 0
        END
   ) > 5;

/*
📌 Ý tưởng logic
Ta cần gom dữ liệu theo từng:
user_id
Sau đó kiểm tra đồng thời:
Tổng số booking ≥ 10
Số booking bị hủy > 5
🔍 Làm sao chỉ đếm đơn CANCELLED?
Ta dùng:
CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END
👉 Ý nghĩa:
Nếu đơn bị hủy → trả về 1
Không hủy → trả về 0
Sau đó:
SUM(...)
sẽ cộng toàn bộ:
1 = đơn hủy
0 = đơn không hủy
➡️ Kết quả = tổng số đơn bị hủy trong mỗi nhóm user_id.
*/