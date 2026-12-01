%@author: Haozhu Wang
%problem 1
function result=veeHW(r)
    check = is_so(r);
    if check == 0
        error("input is not so(n) format. and n must be 2x2 or 3x3")
    elseif check == 2
        result = r(2,1);
    elseif check == 3    
        result(1) = r(3,2);
        result(2) = r(1,3);
        result(3) = r(2,1);
    end
end

function result = is_so(r)
    result = 0;
    tol = 0.00001;
    dim = size(r);
    if dim(1) ~= dim(2)
        result =0;
        return
    else
        for i = 1:dim(1)
            if abs(r(i,i)) >= tol
                
                return
            end
        end
    end

    if dim(1) == 2
        if abs(r(1,2) + r(2,1)) < tol
            result = 2;
        end
    elseif dim(1) ==3
        if abs(r(1,2) + r(2,1)) <tol && abs(r(1,3) + r(3,1)) < tol && abs(r(3,2) + r(2,3)) <tol
            result =3;
        end
    end
end