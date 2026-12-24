function result = noisuy_newton(xa, ya, x)
n = length(xa);

% 1. Tính tỷ hiệu các cấp
d = ya;
for i = 1:n
    for j = 1:i-1
        d(i) = (d(j) - d(i)) / (xa(j) - xa(i));
    end
end

% 2. Dựng kết quả theo dạng Newton
result = d(n);
for i = n-1:-1:1
    result = result .* (x - xa(i)) + d(i);
end
end