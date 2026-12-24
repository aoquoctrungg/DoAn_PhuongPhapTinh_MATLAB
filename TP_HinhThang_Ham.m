function [I, x, y] = TP_HinhThang_Ham(f, a, b, N)
if N < 1 || N ~= floor(N)
    error('Số đoạn N phải là số nguyên dương.');
end
h = (b - a) / N;
x = linspace(a, b, N + 1);
y = arrayfun(f, x);

tong = y(1) + y(end);
for i = 2:N
    tong = tong + 2 * y(i);
end
I = (h / 2) * tong;
end