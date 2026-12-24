function [a, b, r2] = HQ_HamMu(x, y)
if length(x) ~= length(y) || length(x) < 2
    error('x và y phải cùng độ dài và có ít nhất 2 điểm dữ liệu.');
end
if any(x <= 0) || any(y <= 0)
    error('Tất cả giá trị x và y phải lớn hơn 0 để lấy log10.');
end

% Tuyến tính hóa: Y = A*X + B với X = log10(x), Y = log10(y)
X = log10(x);
Y = log10(y);
[A, B, ~] = HQ_TuyenTinh(X, Y);

b = A;
a = 10^B;

% Tính hệ số xác định R^2 theo dữ liệu gốc (x, y)
y_du_doan = a * (x.^b);
ym = sum(y) / length(y);
st = sum((y - ym).^2);
sr = sum((y - y_du_doan).^2);
if st == 0
    r2 = 1;
else
    r2 = (st - sr) / st;
end
end