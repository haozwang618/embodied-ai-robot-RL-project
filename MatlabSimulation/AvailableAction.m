%returns the index of the action, the action set is [1 2 3 4]
%1 is to go back, 2 is to commit, 3 is to turn positive 45, 4 is negative
%45
function action = AvailableAction(state)
    if state.committed == 1
        action = 1;
    else
        action = [2 3 4];
    end
end