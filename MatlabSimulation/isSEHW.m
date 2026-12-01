%@author: Haozhu Wang
function result = isSEHW(r)
    rc = size(r);
    result = 0;
    if correctDim(rc) 
        if lastRowCorrect(r,rc(1))
            result = isSOHW(r(1:rc(1)-1, 1:rc(1)-1));
        end
    end
end

function result = correctDim(s)
    result = 0;
    if(s(1) == s(2))
        if s(1) == 3 || s(2) == 4
             result = 1;
        end
    end
    
end

function result = lastRowCorrect(r, lastrow)
    result =0;
    if lastrow == 3
        if ismembertol(r(lastrow,:), [0 0 1], 1e-7)
            result = 1;
        end
    else
        if ismembertol(r(lastrow,:), [0 0 0 1], 1e-7)
            result = 1;
        end
    end

end