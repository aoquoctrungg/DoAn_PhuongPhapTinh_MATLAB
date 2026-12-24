function kq = DaoHam_Oh2(che_do, phuong_phap, x_val, tham_so1, tham_so2, sai_so)
if nargin < 6 || isempty(sai_so)
    sai_so = 'O(h^2)';
end
pp = strtrim(phuong_phap);
la_Oh = strcmp(strtrim(sai_so), 'O(h)');

if strcmp(che_do, 'ham')
    f = tham_so1;
    h = tham_so2;
    if h <= 0
        error('Bước h phải lớn hơn 0.');
    end

    if contains(pp, 'tiến', 'IgnoreCase', true)
        if la_Oh
            kq = (f(x_val + h) - f(x_val)) / h;
        else
            kq = (-f(x_val + 2*h) + 4*f(x_val + h) - 3*f(x_val)) / (2*h);
        end

    elseif contains(pp, 'lùi', 'IgnoreCase', true)
        if la_Oh
            kq = (f(x_val) - f(x_val - h)) / h;
        else
            kq = (3*f(x_val) - 4*f(x_val - h) + f(x_val - 2*h)) / (2*h);
        end

    elseif contains(pp, 'trung tâm', 'IgnoreCase', true)
        kq = (f(x_val + h) - f(x_val - h)) / (2*h);

    else
        error('Phương pháp không hợp lệ: "%s".', phuong_phap);
    end

elseif strcmp(che_do, 'dulieu')
    x = tham_so1(:)';
    y = tham_so2(:)';

    if length(x) ~= length(y) || length(x) < 2
        error('Dữ liệu x và y phải cùng độ dài và có ít nhất 2 điểm.');
    end

    ds_h = diff(x);
    if any(abs(ds_h - ds_h(1)) > 1e-6)
        error('Dữ liệu x phải có bước h cách đều nhau.');
    end
    h = ds_h(1);

    idx = find(abs(x - x_val) < 1e-9, 1);
    if isempty(idx)
        error('Giá trị X cần tính phải nằm trong mảng dữ liệu x.');
    end

    if contains(pp, 'tiến', 'IgnoreCase', true)
        if la_Oh
            if idx + 1 > length(x)
                error('Không đủ điểm phía sau (x_{i+1}) để tính xấp xỉ tiến O(h).');
            end
            kq = (y(idx + 1) - y(idx)) / h;
        else
            if idx + 2 > length(x)
                error('Không đủ 2 điểm phía sau (x_{i+1}, x_{i+2}) để tính xấp xỉ tiến O(h^2).');
            end
            kq = (-y(idx + 2) + 4*y(idx + 1) - 3*y(idx)) / (2*h);
        end

    elseif contains(pp, 'lùi', 'IgnoreCase', true)
        if la_Oh
            if idx - 1 < 1
                error('Không đủ điểm phía trước (x_{i-1}) để tính xấp xỉ lùi O(h).');
            end
            kq = (y(idx) - y(idx - 1)) / h;
        else
            if idx - 2 < 1
                error('Không đủ 2 điểm phía trước (x_{i-1}, x_{i-2}) để tính xấp xỉ lùi O(h^2).');
            end
            kq = (3*y(idx) - 4*y(idx - 1) + y(idx - 2)) / (2*h);
        end

    elseif contains(pp, 'trung tâm', 'IgnoreCase', true)
        if idx - 1 < 1 || idx + 1 > length(x)
            error('Cần có đủ cả điểm trước (x_{i-1}) và điểm sau (x_{i+1}) để tính trung tâm.');
        end
        kq = (y(idx + 1) - y(idx - 1)) / (2*h);

    else
        error('Phương pháp không hợp lệ: "%s".', phuong_phap);
    end
else
    error('Chế độ nhập không hợp lệ.');
end
end
    