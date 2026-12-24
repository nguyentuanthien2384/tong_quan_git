-- Kiểm tra nhanh sau khi chạy create_tables.sql
-- Chạy từng câu, so kết quả với dòng "Mong đợi".

USE sprint_1;

-- 1. Liệt kê bảng. Mong đợi: 27 bảng.
SHOW TABLES;

-- 2. Đếm số cột. Mong đợi: 165 (bằng số dòng trong Data Dictionary).
SELECT COUNT(*) AS so_cot
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'sprint_1';

-- 3. Đếm số khóa ngoại. Mong đợi: 38 (bằng số dòng có cột "Tham chiếu (FK)").
SELECT COUNT(*) AS so_khoa_ngoai
FROM information_schema.REFERENTIAL_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'sprint_1';

-- 4. Xem chi tiết một bảng khi cần so với Data Dictionary.
DESCRIBE TAI_KHOAN;
