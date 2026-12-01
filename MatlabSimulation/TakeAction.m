%function that takes in the action index and returns the index of next
%state
function idx = TakeAction(action, current_idx, statesSize)
    if current_idx== 4 || current_idx ==6
        idx =1;
        return
    end

    if action == 1
        idx = current_idx -1;
    elseif action == 2
        idx = current_idx + 1;
    else
        if action == 3
            idx = mod(current_idx + 1, statesSize) + 1;
        else
            idx = mod(current_idx - 3, statesSize) + 1;
        end
    end
end