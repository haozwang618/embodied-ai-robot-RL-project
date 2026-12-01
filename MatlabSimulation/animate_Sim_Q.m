function animate_Sim_Q(states,Q)
    fig = figure;
   
    axs = axes("Parent",fig,"DataAspectRatio",[1 1 1], "NextPlot","add");
    init_robot = visualizeRobotView(axs);
    length = 1.65;
    init_angle = visualizeStateAngle(axs, length);

    %place objects in environment
    original = [1.5 0];
    radius = 0.045;
    red1_loc = R(deg2rad(45))*original'; 
    red1 = visualizeBall(axs, red1_loc, radius, 'red');
    red2_loc = R(deg2rad(90))*original';
    red2 = visualizeBall(axs, red2_loc, radius, 'red');
    blue_loc = R(deg2rad(135))*original';
    blue = visualizeBall(axs, blue_loc, radius, 'blue');

    current_idx = 1;
    current_state = states(current_idx);
    while current_state.terminal == false
        action = chooseAction(current_state, Q(current_idx, :));
        next_idx = TakeAction(action, current_idx, size(states,2));
        next_state = states(next_idx);
        fprintf('current state is %f, next state is %f \n', current_idx, next_idx)

        current_se2 = makeSE3(current_state);
        next_se2 = makeSE3(next_state);

        points= 500;
        path = SEPathHW(current_se2, next_se2, points);
        hmat = eye(4);
        for i = 1:points
            loc = path(:,i);
            trans =  makehgtform('translate', loc(1:3));
            rmat = expm(wedgeHW(loc(4:6)'));
            hmat(1:3, 1:3) = rmat;
            set(init_robot,'Matrix', trans*hmat);
            pause(0.01)
            drawnow
        end
        current_state = next_state;
        current_idx = next_idx;
    end
    
end