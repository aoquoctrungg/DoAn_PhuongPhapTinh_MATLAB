function [x1, n, ss, bang] = lap(f, g, a, b, e)
    x0 = (a + b) / 2;
    n = 0;
    bang = [];
    while true
        x1 = g(x0);
        n = n + 1;
        ss = abs(x1 - x0);
        if n > 1000 || ~isfinite(x1) || ~isreal(x1)
            break;
        end
        bang(n, :) = [n, x1, f(x1), ss];
        if ss < e
            break;
        end
        x0 = x1;
    end
end