/*
	Lỗi vì where không sử dụng được các hàm tổ hợp, vì vậy nếu muốn lọc sum thì nên dùng trong having
*/

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' 
GROUP BY city
HAVING SUM(total_price) > 0;