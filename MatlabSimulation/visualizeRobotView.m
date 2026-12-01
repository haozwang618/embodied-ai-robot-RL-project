function h = visualizeRobotView(parent)
    h = hgtransform('Parent', parent);
    
    green = R(deg2rad(21))*[1;0];
    red = R(deg2rad(-21))*[1;0];

    plt(1) = plot(h, [0,1], [0,0], 'r');
    plt(2) = plot(h, [0, green(1)], [0,green(2)], 'g');
    plt(3) = plot(h, [0,red(1)], [0,red(2)], 'b');
    set(plt, 'Parent', h)
    
end