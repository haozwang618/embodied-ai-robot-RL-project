%@author: Haozhu Wang
function result =isSOHW(mat)
    s = size(mat);
    %check dimensions
    if s(1) ~= s(2) || (s(1) ~= 2 && s(1) ~= 3)
        
        result = 0 ;
        return
    end

    tol = 0.0001;
    %check determinant
    if abs(det(mat)-1) > tol
        
        result = 0;
        return
    end

    %check if columns are unit vector
    for i = 1:s(1)
        col = mat(:,i);
        if abs(dot(col, col) -1) > tol
            result = 0;
            return
        end
    end

    %check if mutually orthogonal
    for i = 1:s(1)-1
        for j = i+1:s(1)
            if abs(dot(mat(:, i),mat(:, j))) > tol
                result = 0;
                return
            end
        end
    end

    result = 1;
end

