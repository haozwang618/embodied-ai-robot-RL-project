function h = visualizeBall(parent, center, radius, color)
    h = hgtransform('Parent', parent);
    i=1;
    for theta = 0:1:360
        x(i) = center(1) + radius*cos(deg2rad(theta));
        y(i) = center(2) + radius*sin(deg2rad(theta));
        i=i+1;
    end
    plt = fill(x,y,color);
    set(plt, 'Parent', h)
end