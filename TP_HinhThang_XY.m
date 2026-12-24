function [I, x, y] = TP_HinhThang_XY(x, y)
    if length(x) ~= length(y) || length(x) < 2
        error('Dữ liệu x và y phải có cùng độ dài và ít nhất 2 điểm.');
    end
    I = 0;
    for i = 1:length(x) - 1
        h = x(i + 1) - x(i);
        I = I + (h / 2) * (y(i) + y(i + 1));
    end
end