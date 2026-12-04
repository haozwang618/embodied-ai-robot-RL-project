import numpy as np

class State():
   def __init__(self, angle, committed):
      self.angle = angle
      self.committed = committed
      self.terminal = False

def init_states():
   number = 16
   all_states = []
   angle = 0
   committed = False
   for i in range(number):
        current_state = State(angle, committed)
        if current_state.angle == 135 and current_state.committed == True:
            current_state.terminal = True
        all_states.append(current_state)

    #logic of the next round
        if i % 2 == 0:
            committed = True
        else:
            angle = angle + 45
            committed = False



   return all_states       

def AvailableAction(state):
    actions = []
    if state.committed is True:
        actions = [0]
    else:
        actions = [1, 2, 3]

    return actions

rng = np.random.default_rng(seed=42)

#epsilon greedy exploration!
def chooseAction(state, Qrow):
    avail= AvailableAction(state)
    if len(avail) == 1:
        return avail[0]
    else:
        epsilon = 0.01
        prob_best = 1 - epsilon
        probs = np.zeros(len(avail)) + (epsilon/len(avail))
        max_idx = np.argmax(Qrow[avail])
        probs[max_idx] = probs[max_idx]+ prob_best
        return rng.choice(avail, p=probs)

def actionToWords(action):
    words = ""
    if action == 0:
        words = "drive backward for 0.35 meters, velocity set at -0.1m/s "
    elif action == 1:
        words = "drive forward for 0.35 meters, velocity set at 0.1m/s"
    elif action == 2:
        words = "turn left 45 degrees"
    elif action == 3:
        words = "turn right 45 degrees"
    return words

def stateActionTransition(action, current_idx, statesSize):
    idx = current_idx
    if action == 0:
        idx = idx - 1
    elif action == 1:
        idx = idx + 1
    else:
        if action == 2:
            idx = (idx + 2) % statesSize
        else:
            idx = (idx - 2) % statesSize 
    return idx