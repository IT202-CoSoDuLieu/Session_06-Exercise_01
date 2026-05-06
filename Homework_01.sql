-- 1. Phân tích lỗi

--  đề WHERE được thực thi trước khi việc gom nhóm (GROUP BY) diễn ra. 
-- Tại thời điểm WHERE chạy, Database Engine chỉ nhìn thấy từng dòng dữ liệu riêng lẻ, nó chưa biết "tổng doanh thu" (SUM(total_price)) của từng thành phố là bao nhiêu. 
-- Do đó, việc đặt điều kiện SUM(total_price) > 0 ở WHERE là sai cú pháp và gây ra lỗi "không thể thực hiện hàm gộp trong WHERE".

-- 2. Fixx code

SELECT 
    city, 
    SUM(total_price) AS revenue
FROM 
    Bookings
WHERE 
    status = 'COMPLETED'
GROUP BY 
    city
HAVING 
    SUM(total_price) > 0;