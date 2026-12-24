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
| TAI_KHOAN.id_vai_tro | NOT NULL | NULL (đã sửa thành NOT NULL) | **Đã thống nhất: NOT NULL.** Xem mục Quyết định bên dưới. |
| TAI_KHOAN.ngay_sinh | `CHECK (ngay_sinh <= GETDATE())` | Dùng trigger | MySQL không cho dùng ngày hiện tại trong CHECK, nên dùng trigger thay thế. |
| MENTOR.so_tts_toi_da | TINYINT | TINYINT UNSIGNED | Chỉ nhận số không âm, không ảnh hưởng thiết kế. |
| HO_SO.id_nhom | FK → NHOM.id | FK → NHOM(id, id_chuong_trinh) | Để nhóm của hồ sơ thuộc đúng chương trình. Nên ghi thêm vào ERD. |
| DON_NGHI_PHEP.ngay_duyet | Không có CHECK | Có CHECK `ngay_duyet >= ngay_gui` | Nên ghi thêm vào Data Dictionary. |
| Cột NVARCHAR | NVARCHAR | VARCHAR (utf8mb4) | MySQL không có NVARCHAR. utf8mb4 vẫn lưu được tiếng Việt. |
| Mặc định | `IDENTITY(1,1)`, `SYSDATETIME()` | `AUTO_INCREMENT`, `CURRENT_TIMESTAMP` | Cú pháp SQL Server đổi sang MySQL, ý nghĩa giống nhau. |

## Quyết định: id_vai_tro là NOT NULL

Lý do: hệ thống phân quyền theo vai trò (VAI_TRO → VAI_TRO_QUYEN_HAN → QUYEN_HAN).
Tài khoản không có vai trò thì không có quyền nào, không biết là quản trị, mentor hay thực tập sinh.

Đã sửa:

- ERD / Data Dictionary: giữ nguyên, vốn đã ghi NOT NULL.
- `create_tables.sql`: đổi `id_vai_tro INT NULL` thành `id_vai_tro INT NOT NULL`.
- `test_constraints.sql`: thêm `id_vai_tro = 3` (THUC_TAP_SINH) vào các câu INSERT tài khoản,
  và thêm ca kiểm thử NN-04b: thêm tài khoản với `id_vai_tro = NULL` phải báo lỗi 1048.
- `create_table.png`: cần chạy lại DDL và xuất lại diagram (Bước 1, Bước 2).
  Sau khi xuất lại, cột `id_vai_tro` trong bảng `tai_khoan` không còn là cột cho phép NULL.

## Kết luận

Sau khi sửa, DDL khớp với ERD về số bảng, số cột, quan hệ và NOT NULL.
Các điểm còn lại trong bảng trên là do khác biệt cú pháp giữa SQL Server và MySQL, không làm sai thiết kế.
