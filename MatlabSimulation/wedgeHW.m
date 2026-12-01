%@author: Haozhu Wang
%problem 2
function result = wedgeHW(k)
    s = size(k,2);
    if s ==1 || s ==3
        if s ==1
            result = [0 -k; k 0];
        else
            result = [0 -k(3) k(2); k(3) 0 -k(1);-k(2) k(1) 0];
        end
    else
        error("input has to be a scalar or a 3 element vector")
    end
end