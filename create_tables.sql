
SET NAMES utf8mb4;

CREATE DATABASE sprint_1
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE sprint_1;

-- Xóa các bảng tham chiếu ho_so trước, sau đó xóa ho_so.
DROP TABLE IF EXISTS sprint_1.danh_gia;
DROP TABLE IF EXISTS sprint_1.bao_cao_tuan;
DROP TABLE IF EXISTS sprint_1.nhiem_vu;
DROP TABLE IF EXISTS sprint_1.hop_dong;
DROP TABLE IF EXISTS sprint_1.tai_lieu;
DROP TABLE IF EXISTS sprint_1.cham_cong;
DROP TABLE IF EXISTS sprint_1.don_nghi_phep;
DROP TABLE IF EXISTS sprint_1.phu_cap;
DROP TABLE IF EXISTS sprint_1.yeu_cau_ho_tro;
DROP TABLE IF EXISTS sprint_1.ho_so;

-- nhom_lich_lam_viec tham chiếu cả nhom và lich_lam_viec nên phải xóa trước hai bảng này.
DROP TABLE IF EXISTS sprint_1.nhom_lich_lam_viec;
DROP TABLE IF EXISTS sprint_1.nhom;
DROP TABLE IF EXISTS sprint_1.cac_ngay_lam_viec;
DROP TABLE IF EXISTS sprint_1.lich_lam_viec;
DROP TABLE IF EXISTS sprint_1.chuong_trinh_thuc_tap;

-- Xóa thực tập sinh và mentor trước các bảng danh mục liên quan.
DROP TABLE IF EXISTS sprint_1.thuc_tap_sinh;
DROP TABLE IF EXISTS sprint_1.mentor;
DROP TABLE IF EXISTS sprint_1.truong_nganh;
DROP TABLE IF EXISTS sprint_1.nganh_hoc;
DROP TABLE IF EXISTS sprint_1.truong_dai_hoc;
DROP TABLE IF EXISTS sprint_1.phong_ban;

-- Xóa các bảng tham chiếu tài khoản, sau đó xóa tài khoản và các bảng phân quyền.
DROP TABLE IF EXISTS sprint_1.nhat_ky_hoat_dong;
DROP TABLE IF EXISTS sprint_1.thong_bao;
DROP TABLE IF EXISTS sprint_1.tai_khoan;
DROP TABLE IF EXISTS sprint_1.vai_tro_quyen_han;
DROP TABLE IF EXISTS sprint_1.quyen_han;
DROP TABLE IF EXISTS sprint_1.vai_tro;

-- Xem các bảng còn lại. Kết quả trống nếu sprint_1 chỉ chứa các bảng dự án.
SHOW TABLES FROM sprint_1;


-- PRIMARY KEY xác định từng dòng. FOREIGN KEY liên kết đến bảng khác.
-- NOT NULL bắt buộc có dữ liệu. NULL cho phép bỏ trống.
-- UNIQUE ngăn trùng. CHECK giới hạn giá trị. DEFAULT điền giá trị khi bỏ qua cột.
-- AUTO_INCREMENT tự tăng mã. CURRENT_TIMESTAMP lấy thời điểm thêm dòng

-- Các bảng độc lập

-- 01. Quyền hạn
CREATE TABLE QUYEN_HAN (
    id         INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ten_quyen  VARCHAR(150)  NOT NULL UNIQUE,
    mo_ta      VARCHAR(500)  NULL
) ENGINE=InnoDB;

-- 02. Vai trò
CREATE TABLE VAI_TRO (
    id           INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ten_vai_tro  VARCHAR(150)  NOT NULL UNIQUE,
    mo_ta        VARCHAR(500)  NULL
) ENGINE=InnoDB;

-- 03. Phòng ban
CREATE TABLE PHONG_BAN (
    id             INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ma_phong_ban   VARCHAR(20)   NOT NULL UNIQUE,
    ten_phong_ban  VARCHAR(150)  NOT NULL UNIQUE,
    mo_ta          VARCHAR(500)  NULL
) ENGINE=InnoDB;

-- 04. Trường đại học
CREATE TABLE TRUONG_DAI_HOC (
    id          INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ma_truong   VARCHAR(20)   NOT NULL UNIQUE,
    ten_truong  VARCHAR(200)  NOT NULL UNIQUE,
    dia_chi     VARCHAR(255)  NULL
) ENGINE=InnoDB;

-- 05. Ngành học
CREATE TABLE NGANH_HOC (
    id         INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ma_nganh   VARCHAR(20)   NOT NULL UNIQUE,
    ten_nganh  VARCHAR(150)  NOT NULL UNIQUE
) ENGINE=InnoDB;

-- 06. Lịch làm việc
CREATE TABLE LICH_LAM_VIEC (
    id            INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ten_lich      VARCHAR(150)  NOT NULL,
    gio_bat_dau   TIME          NOT NULL,
    hinh_thuc     VARCHAR(30)   NULL,  -- CSV chưa quy định danh sách giá trị.
    gio_ket_thuc  TIME          NOT NULL,

    CHECK (gio_ket_thuc > gio_bat_dau)
) ENGINE=InnoDB;

-- Phân quyền, tài khoản và các danh mục liên kết

-- 07. Mỗi cặp vai trò và quyền chỉ xuất hiện một lần
CREATE TABLE VAI_TRO_QUYEN_HAN (
    id_vai_tro    INT  NOT NULL,
    id_quyen_han  INT  NOT NULL,

    PRIMARY KEY (id_vai_tro, id_quyen_han),
    FOREIGN KEY (id_vai_tro) REFERENCES VAI_TRO (id),
    FOREIGN KEY (id_quyen_han) REFERENCES QUYEN_HAN (id)
) ENGINE=InnoDB;

-- 08. Tài khoản người dùng
CREATE TABLE TAI_KHOAN (
    id             INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    email          VARCHAR(150)  NOT NULL UNIQUE,
    mat_khau       VARCHAR(255)  NOT NULL,
    ho_ten         VARCHAR(150)  NOT NULL,
    so_dien_thoai  VARCHAR(15)   NULL,
    ngay_sinh      DATE          NULL,
    gioi_tinh      VARCHAR(10)   NULL,
    so_can_cuoc    VARCHAR(20)   NULL UNIQUE,
    trang_thai     VARCHAR(20)   NOT NULL DEFAULT 'HOAT_DONG',
    ngay_tao       DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_vai_tro     INT           NULL,

    CHECK (gioi_tinh IN ('NAM', 'NU', 'KHAC')),
    CHECK (trang_thai IN ('HOAT_DONG', 'KHOA')),
    FOREIGN KEY (id_vai_tro) REFERENCES VAI_TRO (id)
) ENGINE=InnoDB;

-- 09. Một trường có thể có nhiều ngành, nhưng mỗi cặp trường và ngành là duy nhất
CREATE TABLE TRUONG_NGANH (
    id         INT  NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_truong  INT  NOT NULL,
    id_nganh   INT  NOT NULL,

    UNIQUE (id_truong, id_nganh),
    FOREIGN KEY (id_truong) REFERENCES TRUONG_DAI_HOC (id),
    FOREIGN KEY (id_nganh) REFERENCES NGANH_HOC (id)
) ENGINE=InnoDB;

-- 10. Chương trình thực tập
CREATE TABLE CHUONG_TRINH_THUC_TAP (
    id                INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ma_chuong_trinh   VARCHAR(20)   NOT NULL UNIQUE,
    ten_chuong_trinh  VARCHAR(200)  NOT NULL,
    ngay_bat_dau      DATE          NOT NULL,
    ngay_ket_thuc     DATE          NOT NULL,
    mo_ta             VARCHAR(500)  NULL,
    trang_thai        VARCHAR(20)   NOT NULL DEFAULT 'NHAP',
    id_phong_ban      INT           NOT NULL,

    CHECK (ngay_ket_thuc > ngay_bat_dau),
    CHECK (trang_thai IN ('NHAP', 'DANG_MO', 'DA_KET_THUC')),
    FOREIGN KEY (id_phong_ban) REFERENCES PHONG_BAN (id)
) ENGINE=InnoDB;

-- 11. Các ngày làm việc của một lịch, từ 2 (thứ Hai) đến 8 (Chủ nhật)
CREATE TABLE CAC_NGAY_LAM_VIEC (
    id_lich_lam_viec  INT      NOT NULL,
    thu_trong_tuan    TINYINT  NOT NULL,

    PRIMARY KEY (id_lich_lam_viec, thu_trong_tuan),
    CHECK (thu_trong_tuan BETWEEN 2 AND 8),
    FOREIGN KEY (id_lich_lam_viec) REFERENCES LICH_LAM_VIEC (id)
) ENGINE=InnoDB;

-- Hoạt động, thực tập sinh, mentor và nhóm

-- 12. Thông báo
CREATE TABLE THONG_BAO (
    id             INT            NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_nguoi_nhan  INT            NOT NULL,
    tieu_de        VARCHAR(200)   NOT NULL,
    noi_dung       VARCHAR(2000)  NOT NULL,
    kenh_gui       VARCHAR(20)    NOT NULL,
    da_doc         BIT            NOT NULL DEFAULT 0,  -- 0 là chưa đọc, 1 là đã đọc.
    ngay_gui       DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CHECK (kenh_gui IN ('EMAIL', 'UNG_DUNG')),
    FOREIGN KEY (id_nguoi_nhan) REFERENCES TAI_KHOAN (id)
) ENGINE=InnoDB;

-- 13. Nhật ký hoạt động
CREATE TABLE NHAT_KY_HOAT_DONG (
    id            BIGINT       NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_tai_khoan  INT          NOT NULL,
    hanh_dong     VARCHAR(50)  NOT NULL,
    chi_tiet      LONGTEXT     NULL,
    thoi_gian     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_tai_khoan) REFERENCES TAI_KHOAN (id)
) ENGINE=InnoDB;

-- 14. Thực tập sinh
-- Mã sinh viên là duy nhất 
CREATE TABLE THUC_TAP_SINH (
    id               INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ma_sv            VARCHAR(20)  NOT NULL UNIQUE,
    id_tai_khoan     INT          NOT NULL UNIQUE,
    id_truong_nganh  INT          NOT NULL,

    FOREIGN KEY (id_tai_khoan) REFERENCES TAI_KHOAN (id),
    FOREIGN KEY (id_truong_nganh) REFERENCES TRUONG_NGANH (id)
) ENGINE=InnoDB;

-- 15. Người hướng dẫn
CREATE TABLE MENTOR (
    id             INT               NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ma_nhan_vien   VARCHAR(20)       NOT NULL UNIQUE,
    chuc_danh      VARCHAR(100)      NULL,
    chuyen_mon     VARCHAR(150)      NULL,
    so_tts_toi_da  TINYINT UNSIGNED  NOT NULL DEFAULT 0,  -- UNSIGNED cho phép từ 0 đến 255.
    id_tai_khoan   INT               NOT NULL UNIQUE,
    id_phong_ban   INT               NOT NULL,

    CHECK (so_tts_toi_da >= 0),
    FOREIGN KEY (id_tai_khoan) REFERENCES TAI_KHOAN (id),
    FOREIGN KEY (id_phong_ban) REFERENCES PHONG_BAN (id)
) ENGINE=InnoDB;

-- 16. Nhóm thực tập
-- Một chương trình vẫn có thể chứa nhiều nhóm.
CREATE TABLE NHOM (
    id               INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ten_nhom         VARCHAR(150)  NOT NULL,
    mo_ta            VARCHAR(500)  NULL,
    id_chuong_trinh  INT           NOT NULL,

    CONSTRAINT uq_nhom_chuong_trinh UNIQUE (id, id_chuong_trinh),
    FOREIGN KEY (id_chuong_trinh) REFERENCES CHUONG_TRINH_THUC_TAP (id)
) ENGINE=InnoDB;

-- Phân lịch và tiếp nhận hồ sơ

-- 17. Lịch áp dụng cho nhóm trong một khoảng ngày
CREATE TABLE NHOM_LICH_LAM_VIEC (
    id                INT   NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_nhom           INT   NOT NULL,
    id_lich_lam_viec  INT   NOT NULL,
    ngay_bat_dau      DATE  NOT NULL,
    ngay_ket_thuc     DATE  NOT NULL,

    CHECK (ngay_ket_thuc >= ngay_bat_dau),
    FOREIGN KEY (id_nhom) REFERENCES NHOM (id),
    FOREIGN KEY (id_lich_lam_viec) REFERENCES LICH_LAM_VIEC (id)
) ENGINE=InnoDB;

-- 18. Hồ sơ thực tập
CREATE TABLE HO_SO (
    id                INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ngay_nop          DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ngay_duyet        DATETIME      NULL,
    trang_thai        VARCHAR(20)   NOT NULL DEFAULT 'CHO_DUYET',
    ghi_chu           VARCHAR(500)  NULL,
    id_thuc_tap_sinh  INT           NOT NULL,
    id_nhom           INT           NOT NULL,
    id_chuong_trinh   INT           NOT NULL,
    id_nguoi_duyet    INT           NULL,
    id_mentor         INT           NULL,

    UNIQUE (id_thuc_tap_sinh, id_nhom, id_chuong_trinh),
    CHECK (ngay_duyet IS NULL OR ngay_duyet >= ngay_nop),
    CHECK (trang_thai IN ('CHO_DUYET', 'DA_DUYET', 'TU_CHOI')),
    FOREIGN KEY (id_thuc_tap_sinh) REFERENCES THUC_TAP_SINH (id),
    CONSTRAINT fk_ho_so_nhom_chuong_trinh
        FOREIGN KEY (id_nhom, id_chuong_trinh)
        REFERENCES NHOM (id, id_chuong_trinh),
    FOREIGN KEY (id_chuong_trinh) REFERENCES CHUONG_TRINH_THUC_TAP (id),
    FOREIGN KEY (id_nguoi_duyet) REFERENCES TAI_KHOAN (id),
    FOREIGN KEY (id_mentor) REFERENCES MENTOR (id)
) ENGINE=InnoDB;

-- Công việc và thủ tục theo hồ sơ

-- 19. Tài liệu đính kèm hồ sơ
CREATE TABLE TAI_LIEU (
    id                INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    loai_tai_lieu     VARCHAR(30)   NOT NULL,
    ten_tep           VARCHAR(255)  NOT NULL,
    duong_dan_tep     VARCHAR(500)  NOT NULL,
    trang_thai_duyet  VARCHAR(20)   NOT NULL DEFAULT 'CHO_DUYET',
    ngay_tai_len      DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_ho_so          INT           NOT NULL,
    id_nguoi_duyet    INT           NULL,

    CHECK (loai_tai_lieu IN ('CV', 'DON_XIN_THUC_TAP', 'KHAC')),
    CHECK (trang_thai_duyet IN ('CHO_DUYET', 'DA_DUYET', 'TU_CHOI')),
    FOREIGN KEY (id_ho_so) REFERENCES HO_SO (id),
    FOREIGN KEY (id_nguoi_duyet) REFERENCES TAI_KHOAN (id)
) ENGINE=InnoDB;

-- 20. Mỗi hồ sơ có tối đa một hợp đồng
CREATE TABLE HOP_DONG (
    id                INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ngay_tao          DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ngay_bat_dau      DATE          NOT NULL,
    ngay_ket_thuc     DATE          NOT NULL,
    file_hop_dong     VARCHAR(500)  NOT NULL,
    trang_thai        VARCHAR(20)   NOT NULL DEFAULT 'CHO_XAC_NHAN',
    ngay_xac_nhan     DATETIME      NULL,
    id_ho_so          INT           NOT NULL UNIQUE,
    id_nguoi_tai_len  INT           NOT NULL,

    CHECK (ngay_ket_thuc > ngay_bat_dau),
    CHECK (trang_thai IN ('CHO_XAC_NHAN', 'HIEU_LUC', 'HUY')),
    FOREIGN KEY (id_ho_so) REFERENCES HO_SO (id),
    FOREIGN KEY (id_nguoi_tai_len) REFERENCES TAI_KHOAN (id)
) ENGINE=InnoDB;

-- 21. Nhiệm vụ do mentor giao
CREATE TABLE NHIEM_VU (
    id              INT            NOT NULL AUTO_INCREMENT PRIMARY KEY,
    tieu_de         VARCHAR(200)   NOT NULL,
    mo_ta           VARCHAR(1000)  NULL,
    tien_do         TINYINT        NOT NULL DEFAULT 0,  -- Phần trăm hoàn thành.
    ngay_giao       DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    han_hoan_thanh  DATETIME       NULL,
    trang_thai      VARCHAR(20)    NOT NULL DEFAULT 'CHUA_LAM',
    id_ho_so        INT            NOT NULL,
    id_nguoi_giao   INT            NOT NULL,

    CHECK (tien_do BETWEEN 0 AND 100),
    CHECK (han_hoan_thanh IS NULL OR han_hoan_thanh >= ngay_giao),
    CHECK (trang_thai IN ('CHUA_LAM', 'DANG_LAM', 'HOAN_THANH')),
    FOREIGN KEY (id_ho_so) REFERENCES HO_SO (id),
    FOREIGN KEY (id_nguoi_giao) REFERENCES MENTOR (id)
) ENGINE=InnoDB;

-- 22. Báo cáo tuần
CREATE TABLE BAO_CAO_TUAN (
    id                   INT            NOT NULL AUTO_INCREMENT PRIMARY KEY,
    tuan_thu             INT            NOT NULL,
    noi_dung             LONGTEXT       NOT NULL,
    nhan_xet_cua_mentor  VARCHAR(2000)  NULL,
    ngay_nop             DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ngay_phan_hoi        DATETIME       NULL,
    id_ho_so             INT            NOT NULL,
    id_nguoi_phan_hoi    INT            NULL,

    CHECK (tuan_thu > 0),
    CHECK (ngay_phan_hoi IS NULL OR ngay_phan_hoi >= ngay_nop),
    FOREIGN KEY (id_ho_so) REFERENCES HO_SO (id),
    FOREIGN KEY (id_nguoi_phan_hoi) REFERENCES MENTOR (id)
) ENGINE=InnoDB;

-- 23. Đánh giá thực tập
CREATE TABLE DANH_GIA (
    id             INT            NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ky_danh_gia    VARCHAR(30)    NOT NULL,
    diem_ky_nang   DECIMAL(4,2)   NULL,
    diem_thai_do   DECIMAL(4,2)   NULL,
    ket_qua        VARCHAR(20)    NULL,
    nhan_xet       VARCHAR(2000)  NULL,
    ngay_danh_gia  DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_ho_so       INT            NOT NULL,
    id_mentor      INT            NOT NULL,

    CHECK (ky_danh_gia IN ('GIUA_KY', 'CUOI_KY')),
    CHECK (diem_ky_nang BETWEEN 0 AND 10),
    CHECK (diem_thai_do BETWEEN 0 AND 10),
    CHECK (ket_qua IN ('DAT', 'KHONG_DAT')),
    FOREIGN KEY (id_ho_so) REFERENCES HO_SO (id),
    FOREIGN KEY (id_mentor) REFERENCES MENTOR (id)
) ENGINE=InnoDB;

-- 24. Mỗi hồ sơ có tối đa một bản ghi chấm công trong ngày
-- Tổng giờ bằng số giây giữa hai mốc chia cho 3600, làm tròn 2 chữ số.
-- Chưa có giờ ra thì tổng giờ là NULL. Từ 08:00 đến 16:30 được 8,50 giờ.
CREATE TABLE CHAM_CONG (
    id             BIGINT        NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ngay           DATE          NOT NULL,
    gio_check_in   DATETIME      NULL,
    gio_check_out  DATETIME      NULL,
    tong_gio_lam DECIMAL(4,2) AS (
    ROUND(TIMESTAMPDIFF(SECOND, gio_check_in, gio_check_out) / 3600, 2)
) STORED,
    trang_thai     VARCHAR(20)   NOT NULL,
    id_ho_so       INT           NOT NULL,

    UNIQUE (id_ho_so, ngay),
    CONSTRAINT ck_cham_cong_gio_ra CHECK (
        gio_check_out IS NULL
        OR (gio_check_in IS NOT NULL AND gio_check_out > gio_check_in)
    ),
    CHECK (tong_gio_lam IS NULL OR tong_gio_lam >= 0),
    CHECK (trang_thai IN ('DUNG_GIO', 'DI_MUON', 'VE_SOM', 'VANG')),
    FOREIGN KEY (id_ho_so) REFERENCES HO_SO (id)
) ENGINE=InnoDB;

-- 25. Đơn nghỉ phép
CREATE TABLE DON_NGHI_PHEP (
    id              INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    ngay_bat_dau    DATE          NOT NULL,
    ngay_ket_thuc   DATE          NOT NULL,
    ly_do           VARCHAR(500)  NOT NULL,
    trang_thai      VARCHAR(20)   NOT NULL DEFAULT 'CHO_DUYET',
    ngay_gui        DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ngay_duyet      DATETIME      NULL,
    id_ho_so        INT           NOT NULL,
    id_nguoi_duyet  INT           NULL,

    CHECK (ngay_ket_thuc >= ngay_bat_dau),
    CONSTRAINT ck_don_nghi_phep_ngay_duyet
        CHECK (ngay_duyet IS NULL OR ngay_duyet >= ngay_gui),
    CHECK (trang_thai IN ('CHO_DUYET', 'DA_DUYET', 'TU_CHOI')),
    FOREIGN KEY (id_ho_so) REFERENCES HO_SO (id),
    FOREIGN KEY (id_nguoi_duyet) REFERENCES TAI_KHOAN (id)
) ENGINE=InnoDB;

-- 26. Yêu cầu hỗ trợ
CREATE TABLE YEU_CAU_HO_TRO (
    id              INT            NOT NULL AUTO_INCREMENT PRIMARY KEY,
    loai_yeu_cau    VARCHAR(50)    NOT NULL,
    tieu_de         VARCHAR(200)   NOT NULL,
    noi_dung        VARCHAR(2000)  NOT NULL,
    trang_thai      VARCHAR(20)    NOT NULL DEFAULT 'MOI',
    ngay_tao        DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ngay_phan_hoi   DATETIME       NULL,
    id_ho_so        INT            NOT NULL,
    id_nguoi_xu_ly  INT            NULL,

    CHECK (trang_thai IN ('MOI', 'DANG_XU_LY', 'DA_XU_LY')),
    CHECK (ngay_phan_hoi IS NULL OR ngay_phan_hoi >= ngay_tao),
    FOREIGN KEY (id_ho_so) REFERENCES HO_SO (id),
    FOREIGN KEY (id_nguoi_xu_ly) REFERENCES TAI_KHOAN (id)
) ENGINE=InnoDB;

-- 27. Phụ cấp
-- Nhập thang_nam theo mẫu MM/YYYY, ví dụ 06/2026.
CREATE TABLE PHU_CAP (
    id                 INT            NOT NULL AUTO_INCREMENT PRIMARY KEY,
    thang_nam          CHAR(7)        NOT NULL,
    so_tien            DECIMAL(15,0)  NOT NULL,
    ngay_chi           DATE           NULL,
    trang_thai         VARCHAR(20)    NOT NULL DEFAULT 'CHO_CHI',
    id_ho_so           INT            NOT NULL,
    id_nguoi_ghi_nhan  INT            NOT NULL,

    CHECK (so_tien >= 0),
    CHECK (trang_thai IN ('CHO_CHI', 'DA_CHI')),
    FOREIGN KEY (id_ho_so) REFERENCES HO_SO (id),
    FOREIGN KEY (id_nguoi_ghi_nhan) REFERENCES TAI_KHOAN (id)
) ENGINE=InnoDB;

-- Kiểm tra ngày sinh khi thêm hoặc sửa tài khoản

DELIMITER $$

CREATE TRIGGER kiem_tra_ngay_sinh_khi_them
BEFORE INSERT ON TAI_KHOAN
FOR EACH ROW
BEGIN
    IF NEW.ngay_sinh > CURDATE() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ngày sinh không được sau hôm nay.';
    END IF;
END$$

CREATE TRIGGER kiem_tra_ngay_sinh_khi_sua
BEFORE UPDATE ON TAI_KHOAN
FOR EACH ROW
BEGIN
    IF NEW.ngay_sinh > CURDATE() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ngày sinh không được sau hôm nay.';
    END IF;
END$$

DELIMITER ;

-- Kiểm tra sau khi tạo
-- Lệnh này sẽ liệt kê 27 bảng.
SHOW TABLES;

-- Để xem chi tiết, bỏ dấu -- ở đầu lệnh bạn muốn chạy.
-- DESCRIBE THUC_TAP_SINH;
-- SHOW CREATE TABLE HO_SO;
-- SHOW CREATE TABLE CHAM_CONG;
-- SHOW TRIGGERS;
