clear
clc
fig = figure;
colors = 'rgb';

axs = axes("Parent",fig,"DataAspectRatio",[1 1 1], "NextPlot","add");
init_robot = visualizeRobotView(axs);
length = 1.65;
init_angle = visualizeStateAngle(axs, length);

original = [1.5 0];
radius = 0.045;
red1_loc = R(deg2rad(45))*original'; 
red1 = visualizeBall(axs, red1_loc, radius, 'red');
red2_loc = R(deg2rad(90))*original';
red2 = visualizeBall(axs, red2_loc, radius, 'red');
blue_loc = R(deg2rad(135))*original';
blue = visualizeBall(axs, blue_loc, radius, 'blue');

Mat = makehgtform('zrotate', deg2rad(45)); 
set(init_robot,'Matrix', Mat);
drawnow