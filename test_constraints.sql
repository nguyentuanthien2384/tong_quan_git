-- =====================================================================
-- KIỂM THỬ RÀNG BUỘC DỮ LIỆU: NOT NULL, UNIQUE, CHECK, DEFAULT
-- =====================================================================
-- Chuẩn bị : chạy create_tables.sql trước (database sprint_1 mới, chưa có dữ liệu).
-- Cách chạy:
--   - Phần 1 (dữ liệu mẫu) chạy một lần, tất cả phải thành công.
--   - Phần 2 chạy từng câu (đặt con trỏ vào câu, bấm Ctrl + Enter trong Workbench)
--     rồi so kết quả với dòng "Mong đợi" ở phía trên câu đó.
--   - Muốn chạy cả file một lần: trong Workbench bật nút "Continue on SQL Script
--     Error" trên thanh công cụ, hoặc dùng: mysql -u root -p --force < test_constraints.sql
--
-- Các mã lỗi sẽ gặp:
--   1048 Column '...' cannot be null          -> vi phạm NOT NULL (gán NULL)
--   1364 Field '...' doesn't have a default    -> vi phạm NOT NULL (bỏ qua cột bắt buộc)
--   1062 Duplicate entry '...'                 -> vi phạm UNIQUE / PRIMARY KEY
--   3819 Check constraint '...' is violated    -> vi phạm CHECK
--   1644 Ngày sinh không được sau hôm nay.     -> trigger chặn ngày sinh
-- =====================================================================

SET NAMES utf8mb4;
USE sprint_1;


-- =====================================================================
-- PHẦN 1. DỮ LIỆU MẪU HỢP LỆ (điền đủ tất cả các cột của 27 bảng)
-- Thêm theo thứ tự bảng cha trước, bảng con sau.
-- =====================================================================

INSERT INTO VAI_TRO (id, ten_vai_tro, mo_ta) VALUES
    (1, 'QUAN_TRI',      'Quản trị hệ thống'),
    (2, 'MENTOR',        'Người hướng dẫn'),
    (3, 'THUC_TAP_SINH', 'Sinh viên thực tập');

INSERT INTO QUYEN_HAN (id, ten_quyen, mo_ta) VALUES
    (1, 'XEM_HO_SO',   'Xem hồ sơ thực tập'),
    (2, 'DUYET_HO_SO', 'Duyệt hồ sơ thực tập');

INSERT INTO VAI_TRO_QUYEN_HAN (id_vai_tro, id_quyen_han) VALUES
    (1, 1), (1, 2), (2, 1);

INSERT INTO PHONG_BAN (id, ma_phong_ban, ten_phong_ban, mo_ta) VALUES
    (1, 'PB_IT', 'Công nghệ thông tin', 'Khối kỹ thuật');

INSERT INTO TRUONG_DAI_HOC (id, ma_truong, ten_truong, dia_chi) VALUES
    (1, 'BKHN', 'Đại học Bách khoa Hà Nội', '1 Đại Cồ Việt, Hà Nội');

INSERT INTO NGANH_HOC (id, ma_nganh, ten_nganh) VALUES
    (1, 'CNTT', 'Công nghệ thông tin');

INSERT INTO TRUONG_NGANH (id, id_truong, id_nganh) VALUES
    (1, 1, 1);

INSERT INTO LICH_LAM_VIEC (id, ten_lich, gio_bat_dau, hinh_thuc, gio_ket_thuc) VALUES
    (1, 'Ca hành chính', '08:00:00', 'TAI_VAN_PHONG', '17:00:00');

-- Làm từ thứ Hai (2) đến thứ Sáu (6).
INSERT INTO CAC_NGAY_LAM_VIEC (id_lich_lam_viec, thu_trong_tuan) VALUES
    (1, 2), (1, 3), (1, 4), (1, 5), (1, 6);

INSERT INTO TAI_KHOAN (id, email, mat_khau, ho_ten, so_dien_thoai, ngay_sinh, gioi_tinh, so_can_cuoc, trang_thai, ngay_tao, id_vai_tro) VALUES
    (1, 'admin@test.vn',  'mat_khau_da_ma_hoa', 'Nguyễn Văn Quản', '0901000001', '1990-05-20', 'NAM', '001090000001', 'HOAT_DONG', '2026-05-01 08:00:00', 1),
    (2, 'mentor@test.vn', 'mat_khau_da_ma_hoa', 'Ngô Minh Cường',  '0901000002', '1992-08-10', 'NAM', '001092000002', 'HOAT_DONG', '2026-05-01 08:00:00', 2),
    (3, 'tts@test.vn',    'mat_khau_da_ma_hoa', 'Vũ Thị Bình',     '0901000003', '2004-07-01', 'NU',  '001304000003', 'HOAT_DONG', '2026-05-01 08:00:00', 3);

INSERT INTO CHUONG_TRINH_THUC_TAP (id, ma_chuong_trinh, ten_chuong_trinh, ngay_bat_dau, ngay_ket_thuc, mo_ta, trang_thai, id_phong_ban) VALUES
    (1, 'CT_HE_2026', 'Thực tập hè 2026', '2026-06-01', '2026-08-31', 'Chương trình hè', 'DANG_MO', 1);

INSERT INTO THONG_BAO (id, id_nguoi_nhan, tieu_de, noi_dung, kenh_gui, da_doc, ngay_gui) VALUES
    (1, 3, 'Hồ sơ đã nhận', 'Hồ sơ của bạn đã được tiếp nhận.', 'EMAIL', 1, '2026-05-02 09:00:00');

INSERT INTO NHAT_KY_HOAT_DONG (id, id_tai_khoan, hanh_dong, chi_tiet, thoi_gian) VALUES
    (1, 1, 'DANG_NHAP', 'Đăng nhập từ trình duyệt', '2026-05-02 08:00:00');

INSERT INTO THUC_TAP_SINH (id, ma_sv, id_tai_khoan, id_truong_nganh) VALUES
    (1, 'SV2022001', 3, 1);

INSERT INTO MENTOR (id, ma_nhan_vien, chuc_danh, chuyen_mon, so_tts_toi_da, id_tai_khoan, id_phong_ban) VALUES
    (1, 'NV001', 'Trưởng nhóm', 'Backend Java', 5, 2, 1);

INSERT INTO NHOM (id, ten_nhom, mo_ta, id_chuong_trinh) VALUES
    (1, 'Nhóm Backend', 'Nhóm lập trình Java', 1);

INSERT INTO NHOM_LICH_LAM_VIEC (id, id_nhom, id_lich_lam_viec, ngay_bat_dau, ngay_ket_thuc) VALUES
    (1, 1, 1, '2026-06-01', '2026-08-31');

INSERT INTO HO_SO (id, ngay_nop, ngay_duyet, trang_thai, ghi_chu, id_thuc_tap_sinh, id_nhom, id_chuong_trinh, id_nguoi_duyet, id_mentor) VALUES
    (1, '2026-05-02 08:00:00', '2026-05-03 10:00:00', 'DA_DUYET', 'Hồ sơ đầy đủ', 1, 1, 1, 1, 1);

INSERT INTO TAI_LIEU (id, loai_tai_lieu, ten_tep, duong_dan_tep, trang_thai_duyet, ngay_tai_len, id_ho_so, id_nguoi_duyet) VALUES
    (1, 'CV', 'cv_binh.pdf', '/uploads/cv_binh.pdf', 'DA_DUYET', '2026-05-02 08:30:00', 1, 1);

INSERT INTO HOP_DONG (id, ngay_tao, ngay_bat_dau, ngay_ket_thuc, file_hop_dong, trang_thai, ngay_xac_nhan, id_ho_so, id_nguoi_tai_len) VALUES
    (1, '2026-05-05 08:00:00', '2026-06-01', '2026-08-31', '/hop_dong/hd_binh.pdf', 'HIEU_LUC', '2026-05-06 08:00:00', 1, 1);

INSERT INTO NHIEM_VU (id, tieu_de, mo_ta, tien_do, ngay_giao, han_hoan_thanh, trang_thai, id_ho_so, id_nguoi_giao) VALUES
    (1, 'Viết API đăng nhập', 'Dùng JWT', 50, '2026-06-02 08:00:00', '2026-06-09 17:00:00', 'DANG_LAM', 1, 1);

INSERT INTO BAO_CAO_TUAN (id, tuan_thu, noi_dung, nhan_xet_cua_mentor, ngay_nop, ngay_phan_hoi, id_ho_so, id_nguoi_phan_hoi) VALUES
    (1, 1, 'Tuần 1: làm quen dự án', 'Tốt', '2026-06-07 17:00:00', '2026-06-08 09:00:00', 1, 1);

INSERT INTO DANH_GIA (id, ky_danh_gia, diem_ky_nang, diem_thai_do, ket_qua, nhan_xet, ngay_danh_gia, id_ho_so, id_mentor) VALUES
    (1, 'GIUA_KY', 8.50, 9.00, 'DAT', 'Tiến bộ nhanh', '2026-07-15 10:00:00', 1, 1);

-- tong_gio_lam là cột tự tính nên KHÔNG ghi vào câu INSERT.
INSERT INTO CHAM_CONG (id, ngay, gio_check_in, gio_check_out, trang_thai, id_ho_so) VALUES
    (1, '2026-06-01', '2026-06-01 08:00:00', '2026-06-01 16:30:00', 'DUNG_GIO', 1);

INSERT INTO DON_NGHI_PHEP (id, ngay_bat_dau, ngay_ket_thuc, ly_do, trang_thai, ngay_gui, ngay_duyet, id_ho_so, id_nguoi_duyet) VALUES
    (1, '2026-06-15', '2026-06-16', 'Thi học kỳ', 'DA_DUYET', '2026-06-10 08:00:00', '2026-06-11 08:00:00', 1, 2);

INSERT INTO YEU_CAU_HO_TRO (id, loai_yeu_cau, tieu_de, noi_dung, trang_thai, ngay_tao, ngay_phan_hoi, id_ho_so, id_nguoi_xu_ly) VALUES
    (1, 'TAI_KHOAN', 'Quên mật khẩu', 'Không đăng nhập được', 'DA_XU_LY', '2026-06-05 08:00:00', '2026-06-05 10:00:00', 1, 1);

INSERT INTO PHU_CAP (id, thang_nam, so_tien, ngay_chi, trang_thai, id_ho_so, id_nguoi_ghi_nhan) VALUES
    (1, '06/2026', 3000000, '2026-07-05', 'DA_CHI', 1, 1);

-- Kiểm tra: tong_gio_lam tự tính từ 08:00 đến 16:30. Mong đợi: 8.50
SELECT ngay, gio_check_in, gio_check_out, tong_gio_lam FROM CHAM_CONG WHERE id = 1;


-- =====================================================================
-- PHẦN 2. KIỂM THỬ TỪNG LOẠI RÀNG BUỘC
-- =====================================================================


-- ---------------------------------------------------------------------
-- 2.1. NOT NULL: cột bắt buộc phải có dữ liệu
-- ---------------------------------------------------------------------

-- [NN-01] Hợp lệ: chỉ nhập 4 cột bắt buộc (email, mat_khau, ho_ten, id_vai_tro), các cột cho phép NULL được bỏ trống.
-- Mong đợi: OK
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, id_vai_tro)
VALUES ('nn01@test.vn', 'mat_khau_da_ma_hoa', 'Trần Văn A', 3);

-- [NN-02] Không hợp lệ: email = NULL.
-- Mong đợi: Lỗi 1048 Column 'email' cannot be null
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, id_vai_tro)
VALUES (NULL, 'mat_khau_da_ma_hoa', 'Trần Văn B', 3);

-- [NN-03] Không hợp lệ: ho_ten = NULL.
-- Mong đợi: Lỗi 1048 Column 'ho_ten' cannot be null
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, id_vai_tro)
VALUES ('nn03@test.vn', 'mat_khau_da_ma_hoa', NULL, 3);

-- [NN-04] Không hợp lệ: bỏ qua cột mat_khau (cột bắt buộc, không có DEFAULT).
-- Mong đợi: Lỗi 1364 Field 'mat_khau' doesn't have a default value
INSERT INTO TAI_KHOAN (email, ho_ten, id_vai_tro)
VALUES ('nn04@test.vn', 'Trần Văn C', 3);

-- [NN-04b] Không hợp lệ: tài khoản không có vai trò (id_vai_tro = NULL).
-- Mong đợi: Lỗi 1048 Column 'id_vai_tro' cannot be null
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, id_vai_tro)
VALUES ('nn04b@test.vn', 'mat_khau_da_ma_hoa', 'Trần Văn K', NULL);

-- [NN-05] Không hợp lệ: sửa ho_ten thành NULL.
-- Mong đợi: Lỗi 1048 Column 'ho_ten' cannot be null
UPDATE TAI_KHOAN SET ho_ten = NULL WHERE id = 1;

-- [NN-06] Không hợp lệ: tên phòng ban = NULL.
-- Mong đợi: Lỗi 1048 Column 'ten_phong_ban' cannot be null
INSERT INTO PHONG_BAN (ma_phong_ban, ten_phong_ban) VALUES ('PB_KT', NULL);

-- [NN-07] Không hợp lệ: giờ bắt đầu của lịch làm việc = NULL.
-- Mong đợi: Lỗi 1048 Column 'gio_bat_dau' cannot be null
INSERT INTO LICH_LAM_VIEC (ten_lich, gio_bat_dau, gio_ket_thuc) VALUES ('Ca sáng', NULL, '12:00:00');

-- [NN-08] Không hợp lệ: hồ sơ không có thực tập sinh.
-- Mong đợi: Lỗi 1048 Column 'id_thuc_tap_sinh' cannot be null
INSERT INTO HO_SO (id_thuc_tap_sinh, id_nhom, id_chuong_trinh) VALUES (NULL, 1, 1);

-- [NN-09] Không hợp lệ: nhiệm vụ không có tiêu đề.
-- Mong đợi: Lỗi 1048 Column 'tieu_de' cannot be null
INSERT INTO NHIEM_VU (tieu_de, id_ho_so, id_nguoi_giao) VALUES (NULL, 1, 1);

-- [NN-10] Không hợp lệ: chấm công bỏ qua trang_thai (bắt buộc, không có DEFAULT).
-- Mong đợi: Lỗi 1364 Field 'trang_thai' doesn't have a default value
INSERT INTO CHAM_CONG (ngay, id_ho_so) VALUES ('2026-06-02', 1);

-- [NN-11] Không hợp lệ: phụ cấp không có số tiền.
-- Mong đợi: Lỗi 1048 Column 'so_tien' cannot be null
INSERT INTO PHU_CAP (thang_nam, so_tien, id_ho_so, id_nguoi_ghi_nhan) VALUES ('07/2026', NULL, 1, 1);

-- [NN-12] Hợp lệ: điểm và kết quả đánh giá được phép bỏ trống (NULL).
-- Mong đợi: OK
INSERT INTO DANH_GIA (ky_danh_gia, diem_ky_nang, diem_thai_do, ket_qua, id_ho_so, id_mentor)
VALUES ('CUOI_KY', NULL, NULL, NULL, 1, 1);


-- ---------------------------------------------------------------------
-- 2.2. UNIQUE: giá trị không được trùng
-- ---------------------------------------------------------------------

-- [UQ-01] Không hợp lệ: trùng email với tài khoản id = 1.
-- Mong đợi: Lỗi 1062 Duplicate entry 'admin@test.vn'
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, id_vai_tro)
VALUES ('admin@test.vn', 'mat_khau_da_ma_hoa', 'Người Trùng Email', 3);

-- [UQ-02] Không hợp lệ: trùng số căn cước.
-- Mong đợi: Lỗi 1062 Duplicate entry '001090000001'
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, so_can_cuoc, id_vai_tro)
VALUES ('uq02@test.vn', 'mat_khau_da_ma_hoa', 'Người Trùng CCCD', '001090000001', 3);

-- [UQ-03] Hợp lệ: nhiều tài khoản cùng để trống số căn cước (NULL không tính là trùng).
-- Mong đợi: OK (tài khoản nn01@test.vn ở NN-01 cũng có so_can_cuoc = NULL)
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, id_vai_tro)
VALUES ('uq03@test.vn', 'mat_khau_da_ma_hoa', 'Lê Thị D', 3);

-- [UQ-04] Không hợp lệ: trùng mã phòng ban.
-- Mong đợi: Lỗi 1062 Duplicate entry 'PB_IT'
INSERT INTO PHONG_BAN (ma_phong_ban, ten_phong_ban) VALUES ('PB_IT', 'Phòng mới');

-- [UQ-05] Không hợp lệ: trùng tên phòng ban.
-- Mong đợi: Lỗi 1062 Duplicate entry 'Công nghệ thông tin'
INSERT INTO PHONG_BAN (ma_phong_ban, ten_phong_ban) VALUES ('PB_MOI', 'Công nghệ thông tin');

-- [UQ-06] Hợp lệ: mã và tên phòng ban đều mới.
-- Mong đợi: OK
INSERT INTO PHONG_BAN (ma_phong_ban, ten_phong_ban) VALUES ('PB_HR', 'Nhân sự');

-- [UQ-07] Không hợp lệ: trùng mã sinh viên.
-- Mong đợi: Lỗi 1062 Duplicate entry 'SV2022001'
INSERT INTO THUC_TAP_SINH (ma_sv, id_tai_khoan, id_truong_nganh) VALUES ('SV2022001', 1, 1);

-- [UQ-08] Không hợp lệ: một tài khoản (id = 3) làm hai thực tập sinh.
-- Mong đợi: Lỗi 1062 Duplicate entry '3'
INSERT INTO THUC_TAP_SINH (ma_sv, id_tai_khoan, id_truong_nganh) VALUES ('SV2022999', 3, 1);

-- [UQ-09] Không hợp lệ: trùng mã nhân viên của mentor.
-- Mong đợi: Lỗi 1062 Duplicate entry 'NV001'
INSERT INTO MENTOR (ma_nhan_vien, id_tai_khoan, id_phong_ban) VALUES ('NV001', 1, 1);

-- [UQ-10] Không hợp lệ: cặp (trường, ngành) đã tồn tại.
-- Mong đợi: Lỗi 1062 Duplicate entry '1-1'
INSERT INTO TRUONG_NGANH (id_truong, id_nganh) VALUES (1, 1);

-- [UQ-11] Không hợp lệ: hồ sơ id = 1 đã có hợp đồng (mỗi hồ sơ tối đa một hợp đồng).
-- Mong đợi: Lỗi 1062 Duplicate entry '1'
INSERT INTO HOP_DONG (ngay_bat_dau, ngay_ket_thuc, file_hop_dong, id_ho_so, id_nguoi_tai_len)
VALUES ('2026-06-01', '2026-08-31', '/hop_dong/hd_2.pdf', 1, 1);

-- [UQ-12] Không hợp lệ: chấm công hai lần cho cùng hồ sơ trong cùng ngày.
-- Mong đợi: Lỗi 1062 Duplicate entry '1-2026-06-01'
INSERT INTO CHAM_CONG (ngay, trang_thai, id_ho_so) VALUES ('2026-06-01', 'VANG', 1);

-- [UQ-13] Không hợp lệ: gán lại quyền đã có cho vai trò (khoá chính ghép).
-- Mong đợi: Lỗi 1062 Duplicate entry '1-1'
INSERT INTO VAI_TRO_QUYEN_HAN (id_vai_tro, id_quyen_han) VALUES (1, 1);


-- ---------------------------------------------------------------------
-- 2.3. CHECK: giá trị phải nằm trong giới hạn cho phép
-- ---------------------------------------------------------------------

-- [CK-01] Hợp lệ: gioi_tinh nằm trong danh sách ('NAM', 'NU', 'KHAC').
-- Mong đợi: OK
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, gioi_tinh, id_vai_tro)
VALUES ('ck01@test.vn', 'mat_khau_da_ma_hoa', 'Đỗ Văn E', 'KHAC', 3);

-- [CK-02] Không hợp lệ: gioi_tinh ngoài danh sách.
-- Mong đợi: Lỗi 3819 Check constraint ... is violated
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, gioi_tinh, id_vai_tro)
VALUES ('ck02@test.vn', 'mat_khau_da_ma_hoa', 'Đỗ Văn F', 'X', 3);

-- [CK-03] Không hợp lệ: trang_thai tài khoản ngoài danh sách ('HOAT_DONG', 'KHOA').
-- Mong đợi: Lỗi 3819
UPDATE TAI_KHOAN SET trang_thai = 'DA_XOA' WHERE id = 1;

-- [CK-04] Không hợp lệ: giờ kết thúc trước giờ bắt đầu.
-- Mong đợi: Lỗi 3819
INSERT INTO LICH_LAM_VIEC (ten_lich, gio_bat_dau, gio_ket_thuc) VALUES ('Ca lỗi', '17:00:00', '08:00:00');

-- [CK-05] Không hợp lệ: chương trình kết thúc cùng ngày bắt đầu (phải sau ngày bắt đầu).
-- Mong đợi: Lỗi 3819
INSERT INTO CHUONG_TRINH_THUC_TAP (ma_chuong_trinh, ten_chuong_trinh, ngay_bat_dau, ngay_ket_thuc, id_phong_ban)
VALUES ('CT_LOI', 'Chương trình lỗi', '2026-06-01', '2026-06-01', 1);

-- [CK-06] Hợp lệ: thứ trong tuần = 8 (Chủ nhật, giá trị lớn nhất).
-- Mong đợi: OK
INSERT INTO CAC_NGAY_LAM_VIEC (id_lich_lam_viec, thu_trong_tuan) VALUES (1, 8);

-- [CK-07] Không hợp lệ: thứ trong tuần = 9 (chỉ cho phép từ 2 đến 8).
-- Mong đợi: Lỗi 3819
INSERT INTO CAC_NGAY_LAM_VIEC (id_lich_lam_viec, thu_trong_tuan) VALUES (1, 9);

-- [CK-08] Không hợp lệ: kênh gửi thông báo ngoài danh sách ('EMAIL', 'UNG_DUNG').
-- Mong đợi: Lỗi 3819
INSERT INTO THONG_BAO (id_nguoi_nhan, tieu_de, noi_dung, kenh_gui) VALUES (3, 'Nhắc lịch', 'Mai đi làm', 'SMS');

-- [CK-09] Không hợp lệ: trạng thái hồ sơ ngoài danh sách.
-- Mong đợi: Lỗi 3819
UPDATE HO_SO SET trang_thai = 'HUY' WHERE id = 1;

-- [CK-10] Không hợp lệ: ngày duyệt hồ sơ trước ngày nộp (nộp ngày 02/05/2026).
-- Mong đợi: Lỗi 3819
UPDATE HO_SO SET ngay_duyet = '2026-05-01 08:00:00' WHERE id = 1;

-- [CK-11] Không hợp lệ: loại tài liệu ngoài danh sách ('CV', 'DON_XIN_THUC_TAP', 'KHAC').
-- Mong đợi: Lỗi 3819
INSERT INTO TAI_LIEU (loai_tai_lieu, ten_tep, duong_dan_tep, id_ho_so) VALUES ('ANH_THE', 'anh.jpg', '/uploads/anh.jpg', 1);

-- [CK-12] Không hợp lệ: hợp đồng có ngày kết thúc trước ngày bắt đầu.
-- Mong đợi: Lỗi 3819
UPDATE HOP_DONG SET ngay_ket_thuc = '2026-05-01' WHERE id = 1;

-- [CK-13] Hợp lệ: tiến độ nhiệm vụ = 100 (giá trị lớn nhất).
-- Mong đợi: OK
UPDATE NHIEM_VU SET tien_do = 100 WHERE id = 1;

-- [CK-14] Không hợp lệ: tiến độ = 101 (chỉ cho phép từ 0 đến 100).
-- Mong đợi: Lỗi 3819
UPDATE NHIEM_VU SET tien_do = 101 WHERE id = 1;

-- [CK-15] Không hợp lệ: báo cáo tuần thứ 0 (phải lớn hơn 0).
-- Mong đợi: Lỗi 3819
INSERT INTO BAO_CAO_TUAN (tuan_thu, noi_dung, id_ho_so) VALUES (0, 'Báo cáo lỗi', 1);

-- [CK-16] Hợp lệ: điểm = 10 (giá trị lớn nhất).
-- Mong đợi: OK
INSERT INTO DANH_GIA (ky_danh_gia, diem_ky_nang, diem_thai_do, ket_qua, id_ho_so, id_mentor)
VALUES ('CUOI_KY', 10, 10, 'DAT', 1, 1);

-- [CK-17] Không hợp lệ: điểm kỹ năng = 10.5 (chỉ cho phép từ 0 đến 10).
-- Mong đợi: Lỗi 3819
INSERT INTO DANH_GIA (ky_danh_gia, diem_ky_nang, id_ho_so, id_mentor) VALUES ('CUOI_KY', 10.5, 1, 1);

-- [CK-18] Không hợp lệ: kỳ đánh giá ngoài danh sách ('GIUA_KY', 'CUOI_KY').
-- Mong đợi: Lỗi 3819
INSERT INTO DANH_GIA (ky_danh_gia, id_ho_so, id_mentor) VALUES ('DAU_KY', 1, 1);

-- [CK-19] Không hợp lệ: giờ check-out trước giờ check-in.
-- Mong đợi: Lỗi 3819
INSERT INTO CHAM_CONG (ngay, gio_check_in, gio_check_out, trang_thai, id_ho_so)
VALUES ('2026-06-02', '2026-06-02 17:00:00', '2026-06-02 08:00:00', 'DUNG_GIO', 1);

-- [CK-20] Không hợp lệ: có giờ check-out nhưng chưa có giờ check-in.
-- Mong đợi: Lỗi 3819
INSERT INTO CHAM_CONG (ngay, gio_check_out, trang_thai, id_ho_so)
VALUES ('2026-06-02', '2026-06-02 17:00:00', 'DUNG_GIO', 1);

-- [CK-21] Không hợp lệ: đơn nghỉ phép có ngày kết thúc trước ngày bắt đầu.
-- Mong đợi: Lỗi 3819
INSERT INTO DON_NGHI_PHEP (ngay_bat_dau, ngay_ket_thuc, ly_do, id_ho_so) VALUES ('2026-06-20', '2026-06-19', 'Việc riêng', 1);

-- [CK-22] Không hợp lệ: trạng thái yêu cầu hỗ trợ ngoài danh sách ('MOI', 'DANG_XU_LY', 'DA_XU_LY').
-- Mong đợi: Lỗi 3819
INSERT INTO YEU_CAU_HO_TRO (loai_yeu_cau, tieu_de, noi_dung, trang_thai, id_ho_so)
VALUES ('THIET_BI', 'Cấp laptop', 'Cần máy làm việc', 'DONG', 1);

-- [CK-23] Không hợp lệ: số tiền phụ cấp âm.
-- Mong đợi: Lỗi 3819
INSERT INTO PHU_CAP (thang_nam, so_tien, id_ho_so, id_nguoi_ghi_nhan) VALUES ('07/2026', -1, 1, 1);

-- [CK-24] Không hợp lệ: ngày sinh sau hôm nay (kiểm tra bằng trigger, không phải CHECK).
-- Mong đợi: Lỗi 1644 Ngày sinh không được sau hôm nay.
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, ngay_sinh, id_vai_tro)
VALUES ('ck24@test.vn', 'mat_khau_da_ma_hoa', 'Sinh Ngày Mai', CURDATE() + INTERVAL 1 DAY, 3);


-- ---------------------------------------------------------------------
-- 2.4. DEFAULT: bỏ qua cột thì MySQL tự điền giá trị mặc định
-- Mỗi ca gồm một câu INSERT bỏ qua cột có DEFAULT và một câu SELECT để xem kết quả.
-- ---------------------------------------------------------------------

-- [DF-01] Tài khoản: trang_thai mặc định 'HOAT_DONG', ngay_tao mặc định là thời điểm thêm.
-- Mong đợi: OK, SELECT trả về trang_thai = HOAT_DONG, ngay_tao = thời điểm vừa chạy
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, id_vai_tro) VALUES ('df01@test.vn', 'mat_khau_da_ma_hoa', 'Phan Văn G', 3);
SELECT email, trang_thai, ngay_tao FROM TAI_KHOAN WHERE email = 'df01@test.vn';

-- [DF-02] Chương trình thực tập: trang_thai mặc định 'NHAP'.
-- Mong đợi: OK, SELECT trả về trang_thai = NHAP
INSERT INTO CHUONG_TRINH_THUC_TAP (ma_chuong_trinh, ten_chuong_trinh, ngay_bat_dau, ngay_ket_thuc, id_phong_ban)
VALUES ('CT_DONG_2026', 'Thực tập đông 2026', '2026-11-01', '2027-01-31', 1);
SELECT ma_chuong_trinh, trang_thai FROM CHUONG_TRINH_THUC_TAP WHERE ma_chuong_trinh = 'CT_DONG_2026';

-- [DF-03] Thông báo: da_doc mặc định 0 (chưa đọc), ngay_gui mặc định là thời điểm gửi.
-- Mong đợi: OK, SELECT trả về da_doc = 0
INSERT INTO THONG_BAO (id_nguoi_nhan, tieu_de, noi_dung, kenh_gui) VALUES (3, 'Lịch họp', 'Họp lúc 9 giờ', 'UNG_DUNG');
SELECT tieu_de, da_doc + 0 AS da_doc, ngay_gui FROM THONG_BAO WHERE tieu_de = 'Lịch họp';

-- [DF-04] Nhật ký: thoi_gian mặc định là thời điểm ghi.
-- Mong đợi: OK, SELECT trả về thoi_gian = thời điểm vừa chạy
INSERT INTO NHAT_KY_HOAT_DONG (id_tai_khoan, hanh_dong) VALUES (3, 'NOP_BAO_CAO');
SELECT hanh_dong, thoi_gian FROM NHAT_KY_HOAT_DONG WHERE hanh_dong = 'NOP_BAO_CAO';

-- [DF-05] Mentor: so_tts_toi_da mặc định 0. Dùng tài khoản id = 1 làm mentor thứ hai.
-- Mong đợi: OK, SELECT trả về so_tts_toi_da = 0
INSERT INTO MENTOR (ma_nhan_vien, id_tai_khoan, id_phong_ban) VALUES ('NV002', 1, 1);
SELECT ma_nhan_vien, so_tts_toi_da FROM MENTOR WHERE ma_nhan_vien = 'NV002';

-- [DF-06] Tài liệu: trang_thai_duyet mặc định 'CHO_DUYET', ngay_tai_len mặc định là thời điểm tải lên.
-- Mong đợi: OK, SELECT trả về trang_thai_duyet = CHO_DUYET
INSERT INTO TAI_LIEU (loai_tai_lieu, ten_tep, duong_dan_tep, id_ho_so) VALUES ('DON_XIN_THUC_TAP', 'don.pdf', '/uploads/don.pdf', 1);
SELECT ten_tep, trang_thai_duyet, ngay_tai_len FROM TAI_LIEU WHERE ten_tep = 'don.pdf';

-- [DF-07] Nhiệm vụ: tien_do mặc định 0, trang_thai mặc định 'CHUA_LAM', ngay_giao mặc định là thời điểm giao.
-- Mong đợi: OK, SELECT trả về tien_do = 0, trang_thai = CHUA_LAM
INSERT INTO NHIEM_VU (tieu_de, id_ho_so, id_nguoi_giao) VALUES ('Đọc tài liệu dự án', 1, 1);
SELECT tieu_de, tien_do, trang_thai, ngay_giao FROM NHIEM_VU WHERE tieu_de = 'Đọc tài liệu dự án';

-- [DF-08] Báo cáo tuần: ngay_nop mặc định là thời điểm nộp.
-- Mong đợi: OK, SELECT trả về ngay_nop = thời điểm vừa chạy
INSERT INTO BAO_CAO_TUAN (tuan_thu, noi_dung, id_ho_so) VALUES (2, 'Tuần 2: viết API', 1);
SELECT tuan_thu, ngay_nop FROM BAO_CAO_TUAN WHERE tuan_thu = 2;

-- [DF-09] Đánh giá: ngay_danh_gia mặc định là thời điểm đánh giá.
-- Mong đợi: OK, SELECT trả về ngay_danh_gia = thời điểm vừa chạy
INSERT INTO DANH_GIA (ky_danh_gia, nhan_xet, id_ho_so, id_mentor) VALUES ('GIUA_KY', 'Đánh giá bổ sung', 1, 1);
SELECT ky_danh_gia, ngay_danh_gia FROM DANH_GIA WHERE nhan_xet = 'Đánh giá bổ sung';

-- [DF-10] Đơn nghỉ phép: trang_thai mặc định 'CHO_DUYET', ngay_gui mặc định là thời điểm gửi.
-- Mong đợi: OK, SELECT trả về trang_thai = CHO_DUYET
INSERT INTO DON_NGHI_PHEP (ngay_bat_dau, ngay_ket_thuc, ly_do, id_ho_so) VALUES ('2026-06-20', '2026-06-20', 'Việc gia đình', 1);
SELECT ly_do, trang_thai, ngay_gui FROM DON_NGHI_PHEP WHERE ly_do = 'Việc gia đình';

-- [DF-11] Yêu cầu hỗ trợ: trang_thai mặc định 'MOI', ngay_tao mặc định là thời điểm tạo.
-- Mong đợi: OK, SELECT trả về trang_thai = MOI
INSERT INTO YEU_CAU_HO_TRO (loai_yeu_cau, tieu_de, noi_dung, id_ho_so) VALUES ('THIET_BI', 'Cấp màn hình', 'Cần thêm màn hình', 1);
SELECT tieu_de, trang_thai, ngay_tao FROM YEU_CAU_HO_TRO WHERE tieu_de = 'Cấp màn hình';

-- [DF-12] Phụ cấp: trang_thai mặc định 'CHO_CHI'.
-- Mong đợi: OK, SELECT trả về trang_thai = CHO_CHI
INSERT INTO PHU_CAP (thang_nam, so_tien, id_ho_so, id_nguoi_ghi_nhan) VALUES ('07/2026', 3000000, 1, 1);
SELECT thang_nam, trang_thai FROM PHU_CAP WHERE thang_nam = '07/2026';

-- [DF-13] Dùng từ khoá DEFAULT thay vì bỏ qua cột.
-- Mong đợi: OK, SELECT trả về trang_thai = HOAT_DONG
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, trang_thai, id_vai_tro) VALUES ('df13@test.vn', 'mat_khau_da_ma_hoa', 'Hồ Văn H', DEFAULT, 3);
SELECT email, trang_thai FROM TAI_KHOAN WHERE email = 'df13@test.vn';

-- [DF-14] Không hợp lệ: ghi NULL vào cột có DEFAULT. DEFAULT chỉ dùng khi bỏ qua cột,
-- còn ghi NULL rõ ràng thì vẫn vi phạm NOT NULL.
-- Mong đợi: Lỗi 1048 Column 'trang_thai' cannot be null
INSERT INTO TAI_KHOAN (email, mat_khau, ho_ten, trang_thai, id_vai_tro) VALUES ('df14@test.vn', 'mat_khau_da_ma_hoa', 'Hồ Văn I', NULL, 3);

-- [DF-15] Không hợp lệ: ghi NULL vào ngay_gui (có DEFAULT CURRENT_TIMESTAMP).
-- Mong đợi: Lỗi 1048 Column 'ngay_gui' cannot be null
INSERT INTO THONG_BAO (id_nguoi_nhan, tieu_de, noi_dung, kenh_gui, ngay_gui) VALUES (3, 'Lỗi', 'Lỗi', 'EMAIL', NULL);


-- =====================================================================
-- Muốn chạy lại từ đầu: chạy DROP DATABASE sprint_1; rồi chạy lại
-- create_tables.sql và file này.
-- =====================================================================
