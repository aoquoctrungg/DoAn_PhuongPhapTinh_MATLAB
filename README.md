# ĐỒ ÁN MÔN THỰC HÀNH PHƯƠNG PHÁP TÍNH - MATLAB

Ứng dụng giải các bài toán Phương pháp tính xây dựng trên **MATLAB App Designer**

## Thông tin chung
- **Lớp:** 24DTV_DKD2
- **Giảng viên hướng dẫn:** Huỳnh Quốc Thịnh

## Danh sách thành viên & Phân công

| Họ và Tên | MSSV | Nhiệm vụ chính |
| :--- | :--- | :--- |
| Lê Võ Thanh Tuyền | 24207048 | Tab Hồi quy & Đạo hàm & Viết báo cáo |
| Ao Quốc Trung | 24207046 | Tab Tích phân, Thiết kế giao diện & Viết báo cáo |
| Nguyễn Thành Đạt | 24207052 | Thiết kế giao diện & Hỗ trợ tính năng & Viết báo cáo |
| Nguyễn Bảo Quân | 24207081 | Tab Nghiệm & Nội suy & Viết báo cáo |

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
- **Hồi quy:** `HQ_TuyenTinh.m`, `HQ_HamMu.m`, `HQ_HamMu_e.m`
- **Đạo hàm:** `DaoHam.m`
- **Tích phân:** `TP_HinhThang_XY.m`, `TP_HinhThang_Ham.m`, `TP_Simpson13.m`, `TP_Simpson38.m`
