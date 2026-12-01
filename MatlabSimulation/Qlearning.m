function Q = Qlearning(states, rewards)
    Q = zeros(size(states,2), 4);
    episodes = 5000;
    alpha = 0.5;
    gamma = 0.9;
    for ep = 1:episodes
        state_idx = 1;
        current_state = states(state_idx);
        while current_state.terminal == false
            action= chooseAction(current_state, Q(state_idx,:));
            next_idx = TakeAction(action, state_idx, size(states,2));
            

            Q(state_idx, action) = Q(state_idx, action) + alpha*(rewards(next_idx) + ...
                gamma*max(Q(next_idx, AvailableAction(states(next_idx)))) - Q(state_idx, action));

             if next_idx == 8
                %disp('here')
            end

            state_idx = next_idx;
            current_state = states(state_idx);
           
        end
    end
end