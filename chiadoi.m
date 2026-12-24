function [c, n, ss, bang] = chiadoi(f, a, b, e)
    n = 0;
    bang = [];
    while true
        c = (a + b) / 2;
        n = n + 1;
        fc = f(c);
        if fc == 0
            a = c; b = c;
        elseif f(a) * fc <= 0
            b = c;
        else
            a = c;
        end
        ss = abs(b - a);
        bang(n, :) = [n, c, fc, ss];
        if ss < e
            break;
        end
    end
end