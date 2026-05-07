-- WHERE chạy ở bước 2 với SUM() chỉ tồn tại sau bước GROUP BY (bước 3)
-- Nghĩa là tại thời điểm WHERE chạy -> SUM chưa tồn tại Suy ra Database không hiểu SUM(total_price) là cái gì và sẽ báo lỗi cú pháp

-- Sửa:
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;