%@author Haozhu Wang
%problem3
%n is the number of points
%h1 and h2 are two input matrices, should work for both SE(2) and SE(3)
%return value is vertical, first rows are the translate value, bottom is
%rotation
function result = SEPathHW(h1, h2, n)
    if isSEHW(h1) && isSEHW(h2)
        if size(h1) ~= size(h2)
            error("the sizes of the matrices have to be equal")
        end
        points = linspace(0,1,n);
        [first_r, first_t] = extract(h1);
        [second_r, second_t] = extract(h2);
        k1 = veeHW(logm(first_r));
        k2 = veeHW(logm(second_r));
        for i = 1:length(points)
             percent = points(i);
             translate = first_t*(1-percent) + percent*second_t;
             kvec = k1*(1-percent) + k2*(percent);
             result(:,i) = [translate; kvec'];
        end
    else
        error("both inputs has to be either SE(2) or SE(3)")
    end
end

%extracts the rotation and translation from H
function [r, t] = extract(H)
    t = H(1:end-1,end);
    r = H(1:end-1, 1:end-1);
end