# Chạy lại DDL, xuất Database Diagram và so với ERD

Nguồn so sánh:

- ERD / thiết kế: `Data-Dictionary` (165 cột, 27 bảng, 38 khóa ngoại, 34 CHECK).
- Schema thực tế: `create_tables.sql` (MySQL 8.0, InnoDB, utf8mb4).
- Database Diagram: `create_table.png` (MySQL Workbench Reverse Engineer từ `sprint_1`).

## 1. Chạy lại DDL từ đầu

Yêu cầu MySQL **8.0.16 trở lên** (bản thấp hơn không kiểm tra CHECK).

1. Mở MySQL Workbench, kết nối server.
2. Mở `create_tables.sql`, chạy toàn bộ file (Ctrl + Shift + Enter).
   Hoặc dùng dòng lệnh: `mysql -u root -p < create_tables.sql`
3. Mở `verify_schema.sql`, chạy toàn bộ. Truy vấn `[V-02]` phải ra:

   | so_bang | so_cot | so_fk | so_check | so_trigger |
   |---|---|---|---|---|
   | 27 | 165 | 38 | 34 | 2 |

4. (Tùy chọn) Chạy `test_constraints.sql` để kiểm thử ràng buộc.

**Đã sửa trong lần này:** file DDL cũ không chạy lại được.

- `CREATE DATABASE sprint_1` không có `DROP`/`IF NOT EXISTS` nên lần chạy thứ hai báo lỗi
  `1007 Can't create database 'sprint_1'; database exists`.
- Các lệnh `DROP TABLE` nằm sau `CREATE DATABASE`, viết chữ thường (`sprint_1.ho_so`), trong khi bảng tạo bằng
  chữ hoa (`HO_SO`). Trên MySQL Linux (`lower_case_table_names = 0`) hai tên này khác nhau nên lệnh xóa không có tác dụng.

Đã thay khối này bằng `DROP DATABASE IF EXISTS sprint_1;` rồi `CREATE DATABASE`. Lệnh này xóa cả bảng, dữ liệu và trigger cũ,
nên mỗi lần chạy đều bắt đầu từ database rỗng.

## 2. Xuất Database Diagram

1. Workbench: **Database → Reverse Engineer...** → chọn kết nối → chọn schema `sprint_1` → Next đến hết → Execute.
2. Sắp xếp lại bảng nếu cần: **Arrange → Autolayout**.
3. **File → Export → Export as PNG...** → lưu đè `create_table.png`.
4. (Nên làm) **File → Save Model As...** để lưu file `.mwb` cùng thư mục.

Bản sơ đồ dạng văn bản sinh từ `create_tables.sql` nằm ở mục 5 (GitHub tự vẽ sơ đồ Mermaid).

## 3. Kết quả so sánh tổng quát

| Hạng mục | ERD / Data Dictionary | DDL | Diagram (`create_table.png`) | Kết quả |
|---|---|---|---|---|
| Số bảng | 27 | 27 | 27 | Khớp |
| Số cột | 165 | 165 | 165 | Khớp |
| Khóa chính | 27 bảng (2 bảng PK ghép) | 27 | 27 | Khớp |
| Khóa ngoại | 38 | 38 | Có đủ đường nối giữa các cặp bảng (đối chiếu bằng mắt) | Khớp (1 FK đổi thành FK ghép, xem D4) |
| CHECK | 34 | 34 | (Workbench không hiển thị CHECK) | Cùng số lượng nhưng khác nội dung, xem D1, D6, D7 |
| Tên cột, kiểu dữ liệu | | | | Khớp, trừ D3 |
| NOT NULL | | | | Khác 1 chỗ, xem D2 |

Số cột theo từng bảng (Data Dictionary = DDL = Diagram):

| # | Bảng | Số cột | Số FK |
|---|---|---|---|
| 1 | QUYEN_HAN | 3 | 0 |
| 2 | VAI_TRO | 3 | 0 |
| 3 | VAI_TRO_QUYEN_HAN | 2 | 2 |
| 4 | TAI_KHOAN | 11 | 1 |
| 5 | THONG_BAO | 7 | 1 |
| 6 | NHAT_KY_HOAT_DONG | 5 | 1 |
| 7 | PHONG_BAN | 4 | 0 |
| 8 | TRUONG_DAI_HOC | 4 | 0 |
| 9 | NGANH_HOC | 3 | 0 |
| 10 | TRUONG_NGANH | 3 | 2 |
| 11 | THUC_TAP_SINH | 4 | 2 |
| 12 | TAI_LIEU | 8 | 2 |
| 13 | MENTOR | 7 | 2 |
| 14 | CHUONG_TRINH_THUC_TAP | 8 | 1 |
| 15 | LICH_LAM_VIEC | 5 | 0 |
| 16 | CAC_NGAY_LAM_VIEC | 2 | 1 |
| 17 | NHOM | 4 | 1 |
| 18 | NHOM_LICH_LAM_VIEC | 5 | 2 |
| 19 | HO_SO | 10 | 5 |
| 20 | HOP_DONG | 9 | 2 |
| 21 | NHIEM_VU | 9 | 2 |
| 22 | BAO_CAO_TUAN | 8 | 2 |
| 23 | DANH_GIA | 9 | 2 |
| 24 | CHAM_CONG | 7 | 1 |
| 25 | DON_NGHI_PHEP | 9 | 2 |
| 26 | YEU_CAU_HO_TRO | 9 | 2 |
| 27 | PHU_CAP | 7 | 2 |
| | **Tổng** | **165** | **38** |

## 4. Các điểm khác nhau

| # | Bảng.cột | ERD / Data Dictionary | DDL và Diagram | Đánh giá |
|---|---|---|---|---|
| D1 | TAI_KHOAN.ngay_sinh | `CHECK (ngay_sinh <= GETDATE())` | 2 trigger `kiem_tra_ngay_sinh_khi_them` / `_khi_sua` | Chấp nhận. MySQL không cho dùng `CURDATE()` trong CHECK (lỗi 3814), trigger cho cùng kết quả. |
| D2 | TAI_KHOAN.id_vai_tro | NOT NULL | NULL (Diagram vẽ quan hệ `VAI_TRO` – `TAI_KHOAN` là 0..1) | **Cần quyết định.** Xem ghi chú bên dưới. |
| D3 | MENTOR.so_tts_toi_da | TINYINT | TINYINT UNSIGNED | Chấp nhận. Miền giá trị 0–255, chặt hơn nhưng không trái thiết kế. |
| D4 | HO_SO.id_nhom | FK → NHOM.id | FK ghép (id_nhom, id_chuong_trinh) → NHOM(id, id_chuong_trinh); thêm UNIQUE (id, id_chuong_trinh) ở NHOM | Chấp nhận, nên cập nhật ERD. Bảo đảm nhóm của hồ sơ thuộc đúng chương trình của hồ sơ. |
| D5 | CHAM_CONG.tong_gio_lam | Cột thường, "tính tự động" | Cột tính toán `GENERATED ... STORED` = giây giữa check-in và check-out / 3600 | Chấp nhận. Đúng mô tả "tính tự động". |
| D6 | CHAM_CONG.gio_check_out | `gio_check_out IS NULL OR gio_check_out > gio_check_in` | thêm điều kiện `gio_check_in IS NOT NULL` | Chấp nhận. Chặn trường hợp có giờ ra mà không có giờ vào. |
| D7 | DON_NGHI_PHEP.ngay_duyet | Không có CHECK | `CHECK (ngay_duyet IS NULL OR ngay_duyet >= ngay_gui)` | Chấp nhận, nên bổ sung vào Data Dictionary cho thống nhất với HO_SO, BAO_CAO_TUAN. |
| D8 | Các cột NVARCHAR | NVARCHAR(n), NVARCHAR(MAX) | VARCHAR(n), LONGTEXT với utf8mb4 | Tương đương. MySQL không có NVARCHAR; utf8mb4 lưu được tiếng Việt. |
| D9 | Mặc định thời gian, tự tăng | `SYSDATETIME()`, `IDENTITY(1,1)` | `CURRENT_TIMESTAMP`, `AUTO_INCREMENT` | Tương đương (cú pháp SQL Server đổi sang MySQL). |

**Ghi chú D2.** Data Dictionary ghi `id_vai_tro` NOT NULL ("Xem Rà soát #4"), nhưng DDL để NULL và `test_constraints.sql`
có nhiều câu INSERT hợp lệ không truyền `id_vai_tro` (NN-01, UQ-03, CK-01, DF-01...). Có hai hướng:

- Giữ ERD (mỗi tài khoản bắt buộc có vai trò): đổi DDL thành `id_vai_tro INT NOT NULL` và thêm `id_vai_tro` vào các câu INSERT đó.
- Giữ DDL (cho phép tài khoản chưa gán vai trò): sửa Data Dictionary và ERD sang NULL, quan hệ 0..1.

Lần này chưa sửa vì cần nhóm chốt kết quả Rà soát #4.

## 5. Sơ đồ sinh từ DDL (Mermaid)

Ký hiệu: `||` bắt buộc 1, `|o` 0 hoặc 1, `o{` 0 hoặc nhiều. Kiểu `VARCHAR_150` nghĩa là `VARCHAR(150)`.

```mermaid
erDiagram
    QUYEN_HAN {
    INT id PK "NOT NULL"
    VARCHAR_150 ten_quyen UK "NOT NULL"
    VARCHAR_500 mo_ta "NULL"
    }
    VAI_TRO {
    INT id PK "NOT NULL"
    VARCHAR_150 ten_vai_tro UK "NOT NULL"
    VARCHAR_500 mo_ta "NULL"
    }
    PHONG_BAN {
    INT id PK "NOT NULL"
    VARCHAR_20 ma_phong_ban UK "NOT NULL"
    VARCHAR_150 ten_phong_ban UK "NOT NULL"
    VARCHAR_500 mo_ta "NULL"
    }
    TRUONG_DAI_HOC {
    INT id PK "NOT NULL"
    VARCHAR_20 ma_truong UK "NOT NULL"
    VARCHAR_200 ten_truong UK "NOT NULL"
    VARCHAR_255 dia_chi "NULL"
    }
    NGANH_HOC {
    INT id PK "NOT NULL"
    VARCHAR_20 ma_nganh UK "NOT NULL"
    VARCHAR_150 ten_nganh UK "NOT NULL"
    }
    LICH_LAM_VIEC {
    INT id PK "NOT NULL"
    VARCHAR_150 ten_lich "NOT NULL"
    TIME gio_bat_dau "NOT NULL"
    VARCHAR_30 hinh_thuc "NULL"
    TIME gio_ket_thuc "NOT NULL"
    }
    VAI_TRO_QUYEN_HAN {
    INT id_vai_tro PK,FK "NOT NULL"
    INT id_quyen_han PK,FK "NOT NULL"
    }
    TAI_KHOAN {
    INT id PK "NOT NULL"
    VARCHAR_150 email UK "NOT NULL"
    VARCHAR_255 mat_khau "NOT NULL"
    VARCHAR_150 ho_ten "NOT NULL"
    VARCHAR_15 so_dien_thoai "NULL"
    DATE ngay_sinh "NULL"
    VARCHAR_10 gioi_tinh "NULL"
    VARCHAR_20 so_can_cuoc UK "NULL"
    VARCHAR_20 trang_thai "NOT NULL"
    DATETIME ngay_tao "NOT NULL"
    INT id_vai_tro FK "NULL"
    }
    TRUONG_NGANH {
    INT id PK "NOT NULL"
    INT id_truong FK,UK "NOT NULL"
    INT id_nganh FK,UK "NOT NULL"
    }
    CHUONG_TRINH_THUC_TAP {
    INT id PK "NOT NULL"
    VARCHAR_20 ma_chuong_trinh UK "NOT NULL"
    VARCHAR_200 ten_chuong_trinh "NOT NULL"
    DATE ngay_bat_dau "NOT NULL"
    DATE ngay_ket_thuc "NOT NULL"
    VARCHAR_500 mo_ta "NULL"
    VARCHAR_20 trang_thai "NOT NULL"
    INT id_phong_ban FK "NOT NULL"
    }
    CAC_NGAY_LAM_VIEC {
    INT id_lich_lam_viec PK,FK "NOT NULL"
    TINYINT thu_trong_tuan PK "NOT NULL"
    }
    THONG_BAO {
    INT id PK "NOT NULL"
    INT id_nguoi_nhan FK "NOT NULL"
    VARCHAR_200 tieu_de "NOT NULL"
    VARCHAR_2000 noi_dung "NOT NULL"
    VARCHAR_20 kenh_gui "NOT NULL"
    BIT da_doc "NOT NULL"
    DATETIME ngay_gui "NOT NULL"
    }
    NHAT_KY_HOAT_DONG {
    BIGINT id PK "NOT NULL"
    INT id_tai_khoan FK "NOT NULL"
    VARCHAR_50 hanh_dong "NOT NULL"
    LONGTEXT chi_tiet "NULL"
    DATETIME thoi_gian "NOT NULL"
    }
    THUC_TAP_SINH {
    INT id PK "NOT NULL"
    VARCHAR_20 ma_sv UK "NOT NULL"
    INT id_tai_khoan FK,UK "NOT NULL"
    INT id_truong_nganh FK "NOT NULL"
    }
    MENTOR {
    INT id PK "NOT NULL"
    VARCHAR_20 ma_nhan_vien UK "NOT NULL"
    VARCHAR_100 chuc_danh "NULL"
    VARCHAR_150 chuyen_mon "NULL"
    TINYINT_UNSIGNED so_tts_toi_da "NOT NULL"
    INT id_tai_khoan FK,UK "NOT NULL"
    INT id_phong_ban FK "NOT NULL"
    }
    NHOM {
    INT id PK,UK "NOT NULL"
    VARCHAR_150 ten_nhom "NOT NULL"
    VARCHAR_500 mo_ta "NULL"
    INT id_chuong_trinh FK,UK "NOT NULL"
    }
    NHOM_LICH_LAM_VIEC {
    INT id PK "NOT NULL"
    INT id_nhom FK "NOT NULL"
    INT id_lich_lam_viec FK "NOT NULL"
    DATE ngay_bat_dau "NOT NULL"
    DATE ngay_ket_thuc "NOT NULL"
    }
    HO_SO {
    INT id PK "NOT NULL"
    DATETIME ngay_nop "NOT NULL"
    DATETIME ngay_duyet "NULL"
    VARCHAR_20 trang_thai "NOT NULL"
    VARCHAR_500 ghi_chu "NULL"
    INT id_thuc_tap_sinh FK,UK "NOT NULL"
    INT id_nhom FK,UK "NOT NULL"
    INT id_chuong_trinh FK,UK "NOT NULL"
    INT id_nguoi_duyet FK "NULL"
    INT id_mentor FK "NULL"
    }
    TAI_LIEU {
    INT id PK "NOT NULL"
    VARCHAR_30 loai_tai_lieu "NOT NULL"
    VARCHAR_255 ten_tep "NOT NULL"
    VARCHAR_500 duong_dan_tep "NOT NULL"
    VARCHAR_20 trang_thai_duyet "NOT NULL"
    DATETIME ngay_tai_len "NOT NULL"
    INT id_ho_so FK "NOT NULL"
    INT id_nguoi_duyet FK "NULL"
    }
    HOP_DONG {
    INT id PK "NOT NULL"
    DATETIME ngay_tao "NOT NULL"
    DATE ngay_bat_dau "NOT NULL"
    DATE ngay_ket_thuc "NOT NULL"
    VARCHAR_500 file_hop_dong "NOT NULL"
    VARCHAR_20 trang_thai "NOT NULL"
    DATETIME ngay_xac_nhan "NULL"
    INT id_ho_so FK,UK "NOT NULL"
    INT id_nguoi_tai_len FK "NOT NULL"
    }
    NHIEM_VU {
    INT id PK "NOT NULL"
    VARCHAR_200 tieu_de "NOT NULL"
    VARCHAR_1000 mo_ta "NULL"
    TINYINT tien_do "NOT NULL"
    DATETIME ngay_giao "NOT NULL"
    DATETIME han_hoan_thanh "NULL"
    VARCHAR_20 trang_thai "NOT NULL"
    INT id_ho_so FK "NOT NULL"
    INT id_nguoi_giao FK "NOT NULL"
    }
    BAO_CAO_TUAN {
    INT id PK "NOT NULL"
    INT tuan_thu "NOT NULL"
    LONGTEXT noi_dung "NOT NULL"
    VARCHAR_2000 nhan_xet_cua_mentor "NULL"
    DATETIME ngay_nop "NOT NULL"
    DATETIME ngay_phan_hoi "NULL"
    INT id_ho_so FK "NOT NULL"
    INT id_nguoi_phan_hoi FK "NULL"
    }
    DANH_GIA {
    INT id PK "NOT NULL"
    VARCHAR_30 ky_danh_gia "NOT NULL"
    DECIMAL_4_2 diem_ky_nang "NULL"
    DECIMAL_4_2 diem_thai_do "NULL"
    VARCHAR_20 ket_qua "NULL"
    VARCHAR_2000 nhan_xet "NULL"
    DATETIME ngay_danh_gia "NOT NULL"
    INT id_ho_so FK "NOT NULL"
    INT id_mentor FK "NOT NULL"
    }
    CHAM_CONG {
    BIGINT id PK "NOT NULL"
    DATE ngay UK "NOT NULL"
    DATETIME gio_check_in "NULL"
    DATETIME gio_check_out "NULL"
    DECIMAL_4_2 tong_gio_lam "GENERATED STORED"
    VARCHAR_20 trang_thai "NOT NULL"
    INT id_ho_so FK,UK "NOT NULL"
    }
    DON_NGHI_PHEP {
    INT id PK "NOT NULL"
    DATE ngay_bat_dau "NOT NULL"
    DATE ngay_ket_thuc "NOT NULL"
    VARCHAR_500 ly_do "NOT NULL"
    VARCHAR_20 trang_thai "NOT NULL"
    DATETIME ngay_gui "NOT NULL"
    DATETIME ngay_duyet "NULL"
    INT id_ho_so FK "NOT NULL"
    INT id_nguoi_duyet FK "NULL"
    }
    YEU_CAU_HO_TRO {
    INT id PK "NOT NULL"
    VARCHAR_50 loai_yeu_cau "NOT NULL"
    VARCHAR_200 tieu_de "NOT NULL"
    VARCHAR_2000 noi_dung "NOT NULL"
    VARCHAR_20 trang_thai "NOT NULL"
    DATETIME ngay_tao "NOT NULL"
    DATETIME ngay_phan_hoi "NULL"
    INT id_ho_so FK "NOT NULL"
    INT id_nguoi_xu_ly FK "NULL"
    }
    PHU_CAP {
    INT id PK "NOT NULL"
    CHAR_7 thang_nam "NOT NULL"
    DECIMAL_15_0 so_tien "NOT NULL"
    DATE ngay_chi "NULL"
    VARCHAR_20 trang_thai "NOT NULL"
    INT id_ho_so FK "NOT NULL"
    INT id_nguoi_ghi_nhan FK "NOT NULL"
    }
    VAI_TRO ||--o{ VAI_TRO_QUYEN_HAN : "id_vai_tro"
    QUYEN_HAN ||--o{ VAI_TRO_QUYEN_HAN : "id_quyen_han"
    VAI_TRO |o--o{ TAI_KHOAN : "id_vai_tro"
    TRUONG_DAI_HOC ||--o{ TRUONG_NGANH : "id_truong"
    NGANH_HOC ||--o{ TRUONG_NGANH : "id_nganh"
    PHONG_BAN ||--o{ CHUONG_TRINH_THUC_TAP : "id_phong_ban"
    LICH_LAM_VIEC ||--o{ CAC_NGAY_LAM_VIEC : "id_lich_lam_viec"
    TAI_KHOAN ||--o{ THONG_BAO : "id_nguoi_nhan"
    TAI_KHOAN ||--o{ NHAT_KY_HOAT_DONG : "id_tai_khoan"
    TAI_KHOAN ||--o| THUC_TAP_SINH : "id_tai_khoan"
    TRUONG_NGANH ||--o{ THUC_TAP_SINH : "id_truong_nganh"
    TAI_KHOAN ||--o| MENTOR : "id_tai_khoan"
    PHONG_BAN ||--o{ MENTOR : "id_phong_ban"
    CHUONG_TRINH_THUC_TAP ||--o{ NHOM : "id_chuong_trinh"
    NHOM ||--o{ NHOM_LICH_LAM_VIEC : "id_nhom"
    LICH_LAM_VIEC ||--o{ NHOM_LICH_LAM_VIEC : "id_lich_lam_viec"
    THUC_TAP_SINH ||--o{ HO_SO : "id_thuc_tap_sinh"
    NHOM ||--o{ HO_SO : "id_nhom,id_chuong_trinh"
    CHUONG_TRINH_THUC_TAP ||--o{ HO_SO : "id_chuong_trinh"
    TAI_KHOAN |o--o{ HO_SO : "id_nguoi_duyet"
    MENTOR |o--o{ HO_SO : "id_mentor"
    HO_SO ||--o{ TAI_LIEU : "id_ho_so"
    TAI_KHOAN |o--o{ TAI_LIEU : "id_nguoi_duyet"
    HO_SO ||--o| HOP_DONG : "id_ho_so"
    TAI_KHOAN ||--o{ HOP_DONG : "id_nguoi_tai_len"
    HO_SO ||--o{ NHIEM_VU : "id_ho_so"
    MENTOR ||--o{ NHIEM_VU : "id_nguoi_giao"
    HO_SO ||--o{ BAO_CAO_TUAN : "id_ho_so"
    MENTOR |o--o{ BAO_CAO_TUAN : "id_nguoi_phan_hoi"
    HO_SO ||--o{ DANH_GIA : "id_ho_so"
    MENTOR ||--o{ DANH_GIA : "id_mentor"
    HO_SO ||--o{ CHAM_CONG : "id_ho_so"
    HO_SO ||--o{ DON_NGHI_PHEP : "id_ho_so"
    TAI_KHOAN |o--o{ DON_NGHI_PHEP : "id_nguoi_duyet"
    HO_SO ||--o{ YEU_CAU_HO_TRO : "id_ho_so"
    TAI_KHOAN |o--o{ YEU_CAU_HO_TRO : "id_nguoi_xu_ly"
    HO_SO ||--o{ PHU_CAP : "id_ho_so"
    TAI_KHOAN ||--o{ PHU_CAP : "id_nguoi_ghi_nhan"
```
