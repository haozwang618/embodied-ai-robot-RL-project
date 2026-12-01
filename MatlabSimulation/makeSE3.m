function mat = makeSE3(state)
    rotmat = eye(4);
    rot = R(deg2rad(state.angle));
    rotmat(1:2,1:2) = rot;

    if state.committed
        transmat = eye(4);
        transmat(1,4) = 1;
        mat = rotmat*transmat;
    else
        mat = rotmat;
    end

end