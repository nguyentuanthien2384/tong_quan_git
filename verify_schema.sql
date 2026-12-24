-- =====================================================================
-- KIỂM TRA SCHEMA SAU KHI CHẠY LẠI DDL
-- =====================================================================
-- Chạy sau create_tables.sql, trước khi Reverse Engineer ra Database Diagram.
-- Mỗi truy vấn có dòng "Mong đợi" lấy từ Data Dictionary (165 cột, 27 bảng, 38 FK).
-- Chỉ đọc information_schema, không sửa dữ liệu.
-- =====================================================================

USE sprint_1;

-- [V-01] Phiên bản MySQL. Mong đợi: >= 8.0.16 (bản thấp hơn bỏ qua CHECK).
SELECT VERSION() AS phien_ban_mysql;

-- [V-02] Tổng số bảng, cột, khóa ngoại, CHECK, trigger.
-- Mong đợi: so_bang = 27, so_cot = 165, so_fk = 38, so_check = 34, so_trigger = 2.
-- so_check = 34: Data Dictionary có 34 CHECK, bỏ CHECK ngay_sinh (chuyển sang 2 trigger)
-- và thêm CHECK ngay_duyet >= ngay_gui của DON_NGHI_PHEP.
-- Nếu số CHECK lệch, xem chi tiết ở [V-06].
SELECT
    (SELECT COUNT(*) FROM information_schema.TABLES
      WHERE TABLE_SCHEMA = 'sprint_1' AND TABLE_TYPE = 'BASE TABLE')       AS so_bang,
    (SELECT COUNT(*) FROM information_schema.COLUMNS
      WHERE TABLE_SCHEMA = 'sprint_1')                                     AS so_cot,
    (SELECT COUNT(*) FROM information_schema.REFERENTIAL_CONSTRAINTS
      WHERE CONSTRAINT_SCHEMA = 'sprint_1')                                AS so_fk,
    (SELECT COUNT(*) FROM information_schema.CHECK_CONSTRAINTS
      WHERE CONSTRAINT_SCHEMA = 'sprint_1')                                AS so_check,
    (SELECT COUNT(*) FROM information_schema.TRIGGERS
      WHERE TRIGGER_SCHEMA = 'sprint_1')                                   AS so_trigger;

-- [V-03] Số cột theo bảng. So với số dòng của từng bảng trong Data Dictionary.
SELECT TABLE_NAME AS bang, COUNT(*) AS so_cot
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'sprint_1'
GROUP BY TABLE_NAME
ORDER BY TABLE_NAME;

-- [V-04] Chi tiết cột: kiểu, NULL, khóa, mặc định, cột tính toán.
-- COLUMN_KEY: PRI = khóa chính, UNI = unique 1 cột, MUL = có index (FK hoặc unique ghép).
SELECT TABLE_NAME AS bang, COLUMN_NAME AS cot, COLUMN_TYPE AS kieu,
       IS_NULLABLE AS cho_phep_null, COLUMN_KEY AS khoa,
       COLUMN_DEFAULT AS mac_dinh, EXTRA AS them
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'sprint_1'
ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- [V-05] Danh sách khóa ngoại. Mong đợi: 38 quan hệ, khớp cột "Tham chiếu (FK)".
-- fk_ho_so_nhom_chuong_trinh là FK ghép 2 cột nên hiện 2 dòng.
SELECT TABLE_NAME AS bang, COLUMN_NAME AS cot, CONSTRAINT_NAME AS ten_fk,
       REFERENCED_TABLE_NAME AS bang_cha, REFERENCED_COLUMN_NAME AS cot_cha
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'sprint_1' AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, CONSTRAINT_NAME, ORDINAL_POSITION;

-- [V-06] Danh sách CHECK.
SELECT tc.TABLE_NAME AS bang, cc.CONSTRAINT_NAME AS ten_check, cc.CHECK_CLAUSE AS dieu_kien
FROM information_schema.CHECK_CONSTRAINTS cc
JOIN information_schema.TABLE_CONSTRAINTS tc
  ON tc.CONSTRAINT_SCHEMA = cc.CONSTRAINT_SCHEMA
 AND tc.CONSTRAINT_NAME   = cc.CONSTRAINT_NAME
WHERE cc.CONSTRAINT_SCHEMA = 'sprint_1'
ORDER BY tc.TABLE_NAME, cc.CONSTRAINT_NAME;

-- [V-07] Unique ghép. Mong đợi 4 ràng buộc:
-- TRUONG_NGANH (id_truong, id_nganh), HO_SO (id_thuc_tap_sinh, id_nhom, id_chuong_trinh),
-- CHAM_CONG (id_ho_so, ngay), NHOM (id, id_chuong_trinh) (thêm để làm FK ghép từ HO_SO).
SELECT TABLE_NAME AS bang, INDEX_NAME AS ten_index,
       GROUP_CONCAT(COLUMN_NAME ORDER BY SEQ_IN_INDEX) AS cac_cot
FROM information_schema.STATISTICS
WHERE TABLE_SCHEMA = 'sprint_1' AND NON_UNIQUE = 0 AND INDEX_NAME <> 'PRIMARY'
GROUP BY TABLE_NAME, INDEX_NAME
HAVING COUNT(*) > 1
ORDER BY TABLE_NAME;
