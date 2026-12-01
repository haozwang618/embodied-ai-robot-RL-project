function h = visualizeStateAngle(parent, length)
    h = hgtransform('Parent', parent);
    i = 1;
    for a = 0:45:360
        endPoint = R(deg2rad(a))*[length; 0];
        plt(i) = plot(h, [0, endPoint(1)], [0, endPoint(2)], '--k');
        i=i+1;
    end
    
    set(plt, 'Parent', h)
end