-- nhiệm vụ 1
SELECT film_id, title, rating, length, rental_rate
FROM film
WHERE rating IN ('PG', 'G')
  AND length > 100
  AND rental_rate >= 2.99
ORDER BY rental_rate DESC;

-- nhiệm vụ 2
UPDATE film
SET rental_rate = rental_rate / 2
WHERE rating IN ('PG', 'G')
  AND length > 100
  AND rental_rate >= 2.99;

-- nhiệm vụ 3
/*
Rủi ro:
- Nếu UPDATE không có WHERE hoặc sai WHERE → toàn bộ phim bị giảm giá → thất thoát doanh thu lớn.

Rollback (khôi phục):
UPDATE film
SET rental_rate = rental_rate * 2
WHERE rating IN ('PG','G')
  AND length > 100
  AND rental_rate < 2.99;  -- giá đã bị giảm 1/2

Tầm quan trọng:
- Luôn cần kế hoạch hoàn tác để tránh mất dữ liệu và giảm thiểu thiệt hại khi thao tác nhầm.

Đề xuất:
- Thêm cột original_rental_rate để lưu giá gốc trước khuyến mãi.
- Thực hiện UPDATE trong transaction để có thể ROLLBACK nhanh.
*/

