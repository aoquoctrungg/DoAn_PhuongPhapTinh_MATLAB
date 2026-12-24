# ĐỒ ÁN MÔN THỰC HÀNH PHƯƠNG PHÁP TÍNH - MATLAB

Ứng dụng giải các bài toán Phương pháp tính xây dựng trên **MATLAB App Designer**

## Thông tin chung
- **Lớp:** 24DTV_DKD2
- **Giảng viên hướng dẫn:** Huỳnh Quốc Thịnh

## Danh sách thành viên & Phân công

| Họ và Tên | MSSV | Nhiệm vụ chính |
| :--- | :--- | :--- |
| Lê Võ Thanh Tuyền | 24207048 | Tab Hồi quy & Đạo hàm |
| Ao Quốc Trung | 24207046 | Tab Tích phân, Thiết kế giao diện & Viết báo cáo |
| Nguyễn Thành Đạt | 24207052 | Hỗ trợ tính năng & Viết báo cáo |
| Nguyễn Bảo Quân | 24207081 | Tab Nghiệm & Nội suy |

## Các chức năng chính
1. **Tìm nghiệm phương trình:** Chia đôi, Lặp, Dây cung, Newton (Tiếp tuyến), xuất bảng sai số và vẽ đồ thị.
2. **Nội suy:** Đa thức nội suy Lagrange, Newton, tính giá trị dự đoán và vẽ đồ thị đối chiếu dữ liệu thực.
3. **Hồi quy:** Hồi quy Tuyến tính, Hàm mũ, Hàm lũy thừa / Logarit, tính R^2 và vẽ đường hồi quy.
4. **Đạo hàm số:** Xấp xỉ tiến, lùi, trung tâm từ dữ liệu rời rạc (x, y) hoặc hàm số f(x) với bậc sai số O(h), O(h^2).
5. **Tích phân số:** Hình thang (từ dữ liệu x, y và từ hàm số), Simpson 1/3, Simpson 3/8 và vẽ minh họa miền tích phân.

## Cấu trúc thư mục dự án
- `Giao_dien.mlapp`: File giao diện chính (MATLAB App Designer).
- **Tìm nghiệm:** `chiadoi.m`, `daycung.m`, `lap.m`, `tieptuyen.m`
- **Nội suy:** `noisuy_lagrange.m`, `noisuy_newton.m`
- **Hồi quy:** `HQ_TuyenTinh.m`, `HQ_Logarit.m`
- **Đạo hàm:** `DaoHam_Oh2.m`
- **Tích phân:** `TP_HinhThang_XY.m`, `TP_HinhThang_Ham.m`, `TP_Simpson13.m`, `TP_Simpson38.m`

## Hướng dẫn chạy ứng dụng
1. Tải toàn bộ mã nguồn về máy (nhấn **Code** -> **Download ZIP** và giải nén, hoặc dùng lệnh):
   ```bash
   git clone [https://github.com/aoquoctrungg/DoAn_PhuongPhapTinh_MATLAB.git](https://github.com/aoquoctrungg/DoAn_PhuongPhapTinh_MATLAB.git)
   ```
2. Mở **MATLAB**, chuyển thư mục làm việc (**Current Folder**) vào thư mục chứa dự án.
3. Nhấp đúp mở file `Giao_dien.mlapp` và nhấn **Run** để sử dụng.
