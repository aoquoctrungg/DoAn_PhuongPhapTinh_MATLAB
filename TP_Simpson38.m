function [I, x, y] = TP_Simpson38(varargin)
if nargin == 4
    % Nhập hàm số: TP_Simpson38(f, a, b, N)
    f = varargin{1};
    a = varargin{2};
    b = varargin{3};
    N = varargin{4};
    if N < 3 || N ~= floor(N) || mod(N, 3) ~= 0
        error('Simpson 3/8 yêu cầu N là số nguyên dương chia hết cho 3 (3, 6, 9...).');
    end
    h = (b - a) / N;
    x = linspace(a, b, N + 1);
    y = arrayfun(f, x);
elseif nargin == 2
    % Nhập dữ liệu rời rạc: TP_Simpson38(x, y)
    x = varargin{1};
    y = varargin{2};
    N = length(x) - 1;
    if length(x) ~= length(y) || N < 3 || mod(N, 3) ~= 0
        error('Simpson 3/8 yêu cầu x, y cùng độ dài và số đoạn N = length(x) - 1 phải chia hết cho 3.');
    end
    dx = diff(x);
    if max(abs(dx - dx(1))) > 1e-6
        error('Simpson 3/8 yêu cầu các giá trị x phải cách đều nhau.');
    end
    h = dx(1);
else
    error('Sai số lượng tham số đầu vào.');
end

tong = y(1) + y(end);
for k = 1:N - 1
    if mod(k, 3) == 0
        tong = tong + 2 * y(k + 1);
    else
        tong = tong + 3 * y(k + 1);
    end
end
I = (3 * h / 8) * tong;
end