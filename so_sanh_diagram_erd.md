# Chạy lại DDL, xuất Database Diagram và so với ERD

## Bước 1. Chạy lại DDL từ đầu

1. Mở MySQL Workbench, kết nối vào server.
2. Mở file `create_tables.sql`, bấm biểu tượng tia sét (chạy cả file).
   - Đầu file có lệnh `DROP DATABASE IF EXISTS sprint_1;` nên database cũ bị xóa và tạo lại từ đầu.
   - Lưu ý: dữ liệu cũ trong `sprint_1` sẽ mất.
3. Mở file `verify_schema.sql` và chạy. Kết quả đúng là: 27 bảng, 165 cột, 38 khóa ngoại.

## Bước 2. Xuất Database Diagram

1. Vào menu **Database → Reverse Engineer...**
2. Chọn kết nối, bấm Next, tick schema `sprint_1`, bấm Next đến khi xong (Execute → Finish).
3. Workbench vẽ ra sơ đồ. Nếu các bảng chồng lên nhau, chọn **Arrange → Autolayout**.
4. Vào **File → Export → Export as PNG...**, lưu thành `create_table.png`.

## Bước 3. So Diagram với ERD (Data Dictionary)

| Nội dung | ERD / Data Dictionary | Diagram | Kết quả |
|---|---|---|---|
| Số bảng | 27 | 27 | Khớp |
| Số cột | 165 | 165 | Khớp |
| Số khóa ngoại | 38 | 38 | Khớp |

Những chỗ khác nhau:

| Bảng.cột | ERD | DDL / Diagram | Ghi chú |
|---|---|---|---|
| TAI_KHOAN.id_vai_tro | NOT NULL | NULL | **Cần nhóm thống nhất** rồi sửa ERD hoặc DDL cho giống nhau. |
| TAI_KHOAN.ngay_sinh | `CHECK (ngay_sinh <= GETDATE())` | Dùng trigger | MySQL không cho dùng ngày hiện tại trong CHECK, nên dùng trigger thay thế. |
| MENTOR.so_tts_toi_da | TINYINT | TINYINT UNSIGNED | Chỉ nhận số không âm, không ảnh hưởng thiết kế. |
| HO_SO.id_nhom | FK → NHOM.id | FK → NHOM(id, id_chuong_trinh) | Để nhóm của hồ sơ thuộc đúng chương trình. Nên ghi thêm vào ERD. |
| DON_NGHI_PHEP.ngay_duyet | Không có CHECK | Có CHECK `ngay_duyet >= ngay_gui` | Nên ghi thêm vào Data Dictionary. |
| Cột NVARCHAR | NVARCHAR | VARCHAR (utf8mb4) | MySQL không có NVARCHAR. utf8mb4 vẫn lưu được tiếng Việt. |
| Mặc định | `IDENTITY(1,1)`, `SYSDATETIME()` | `AUTO_INCREMENT`, `CURRENT_TIMESTAMP` | Cú pháp SQL Server đổi sang MySQL, ý nghĩa giống nhau. |

## Kết luận

Diagram khớp với ERD về số bảng, số cột và quan hệ. Chỉ còn `TAI_KHOAN.id_vai_tro` cần nhóm chốt là bắt buộc hay không.
