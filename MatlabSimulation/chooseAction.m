%will only look at the action-value of the state, the Qrow
%this action is epsilon greedy
function a = chooseAction(state, Qrow)
    avail= AvailableAction(state);
    if isscalar(avail)
        a = avail;
    else
        epsilon = 0.01;
        prob_best = 1 - epsilon;
        probs = zeros(size(avail)) + (epsilon/size(avail,2));
        [~, max_idx] = max(Qrow(avail));
        probs(max_idx) = probs(max_idx)+ prob_best;
        a = avail(find(rand < cumsum(probs), 1));
    end
end