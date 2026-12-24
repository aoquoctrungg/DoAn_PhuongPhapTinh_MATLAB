function [x1, n, ss, bang] = tieptuyen(fx, a, b, saiso)
    h = 1e-5; %mặc định bước nhảy nhỏ
    x0 = (a + b) / 2;
    bang = [];
    for n = 1:1000
        df = (fx(x0 + h) - fx(x0 - h)) / (2 * h);
        if df == 0  %đạo hàm bằng không sẽ không chia được 
            x1 = NaN; ss = NaN;
            break;
        end
        x1 = x0 - fx(x0) / df;
        ss = abs(x1 - x0);
        bang(n, :) = [n, x1, fx(x1), ss];
        if ss < saiso
            break;
        end
        x0 = x1;
    end
end