function [a1, a0, r2] = HQ_TuyenTinh(x, y)
if length(x) ~= length(y) || length(x) < 2
    error('x và y phải có cùng độ dài và có ít nhất 2 điểm dữ liệu.');
end

n = length(x);
sumx = 0;
sumy = 0;
sumxy = 0;
sumx2 = 0;
st = 0;
sr = 0;

for i = 1:n
    sumx  = sumx + x(i);
    sumy  = sumy + y(i);
    sumxy = sumxy + x(i)*y(i);
    sumx2 = sumx2 + x(i)*x(i);
end

denom = n*sumx2 - sumx*sumx;
if denom == 0
    error('Các giá trị x không được trùng nhau hoàn toàn (mẫu số bằng 0).');
end

xm = sumx/n;
ym = sumy/n;
a1 = (n*sumxy - sumx*sumy) / denom;
a0 = ym - a1*xm;

for i = 1:n
    st = st + (y(i) - ym)^2;
    sr = sr + (y(i) - a1*x(i) - a0)^2;
end

if st == 0
    r2 = 1;
else
    r2 = (st - sr) / st;
end
end