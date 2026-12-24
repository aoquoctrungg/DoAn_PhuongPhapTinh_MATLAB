function [a, b, r2] = HQ_HamMu_e(x, y)
    if length(x) ~= length(y) || length(x) < 2
        error('x và y phải cùng độ dài và có ít nhất 2 điểm dữ liệu.');
    end
    if any(y <= 0)
        error('Tất cả giá trị y phải lớn hơn 0 để lấy log10(y).');
    end

    % Tuyến tính hóa: Y = A*X + B với X = x, Y = log10(y)
    X = x;
    Y = log10(y);
    [A, B, ~] = HQ_TuyenTinh(X, Y);

    b = A / log10(exp(1));
    a = 10^B;

    % Tính hệ số xác định R^2 theo dữ liệu gốc (x, y)
    y_du_doan = a * exp(b * x);
    ym = sum(y) / length(y);
    st = sum((y - ym).^2);
    sr = sum((y - y_du_doan).^2);
    if st == 0
        r2 = 1;
    else
        r2 = (st - sr) / st;
    end
end