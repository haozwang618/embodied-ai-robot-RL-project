i=1;
for theta = 0:45:315
    S(i).angle = theta;
    S(i).committed = 0;
    S(i).terminal = false;
    S(i+1).angle = theta;
    S(i+1).committed = 1;
    if theta == 135
       S(i+1).terminal = true;
    else
       S(i+1).terminal = false;
    end
    i=i+2;
end


actionRewards = zeros(size(S,2));
punish = -2;
reward = 2;
actionRewards = actionRewards + punish;
%set rewards
%1 is to go back, 2 is to commit, 3 is to turn positive 45, 4 is negative
%45
actionRewards(3) = 2*punish;
actionRewards(4) = 40*punish;

actionRewards(5) = 2*punish;
actionRewards(6) = 40*punish;

actionRewards(7) = reward;
actionRewards(8) = 4 *reward;
