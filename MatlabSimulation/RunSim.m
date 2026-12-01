clc
clear
stateRInit
Qsarsa = Sarsa(S, actionRewards);
Qqlearning = Qlearning(S,actionRewards);
animate_Sim_Q(S, Qsarsa)
animate_Sim_Q(S, Qqlearning)