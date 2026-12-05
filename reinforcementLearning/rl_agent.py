import os
import sys
import numpy as np

from langchain_ollama import ChatOllama
from rosa import ROSA, RobotSystemPrompts
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "odometry"))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "vision"))


import odom_tools  # noqa: E402
import vision_tools  # noqa: E402
from rl_functions import *
from pathlib import Path
"""
the following is to load the action-value functions from simulation performed
by matlab. 
"""
MatlabPath = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "MatlabSimulation")
SARSA_File = MatlabPath + '/qsarsa.csv'
QLEARNING_File = MatlabPath + '/qqlearning.csv'
LIVE_SARSA_File = Path('live_sarsa.csv')
LIVE_QLearning_File = Path('live_QLearning.csv')
alpha = 0.5
gamma = 0.9


OLLAMA_MODEL = os.environ.get("OLLAMA_MODEL", "llama3.2")
OLLAMA_URL = os.environ.get("OLLAMA_URL", "http://host.docker.internal:11434")

PERSONA = (
    "You drive a small two-wheel robot car with a forward-facing camera. It knows its "
    "position from an EKF that fuses wheel odometry with its IMU: x is meters forward of "
    "the start point, y is meters to the left of it, and the heading is in degrees "
    "(+ = turned left).")

BASIC = {
    "tools": [vision_tools.look, vision_tools.describe_scene, odom_tools.get_pose,
              odom_tools.drive_distance, odom_tools.turn, odom_tools.go_to,
              odom_tools.stop_robot],
    "capabilities": (
        "look(target) takes a photo and reports whether an object is visible, where it is "
        "(left, center, right), how big it looks (small, medium, large), "
        "describe_scene() takes a photo and describes it. get_pose() "
        "reports the position. drive_distance(direction, meters) drives forward or backward. "
        "turn(direction, degrees) turns in place. go_to(x, y) drives to a point. "
        "stop_robot() stops."),
    "instructions": (
        "Call one tool at a time and wait for its result. "
        "To find an object: 1. Call look with the object's name. "
        "2. red ball is VERY VERY BAD "
        "3. blue ball is VERY good, it is the goal "
        "Base every statement only "
        "on what the tools returned; never invent what the camera sees."),
}

def build_agent():
    config = BASIC
    llm = ChatOllama(model=OLLAMA_MODEL, temperature=0, num_ctx=16384, base_url=OLLAMA_URL)
    prompts = RobotSystemPrompts(
        embodiment_and_persona=PERSONA,
        about_your_capabilities=config["capabilities"],
        critical_instructions=(
            "Use the words 'left', 'right', 'forward', 'backward' for directions and "
            "positive numbers for sizes. " + config["instructions"]),
    )
    return ROSA(ros_version=2, llm=llm, tools=config["tools"], prompts=prompts,
                verbose=True, streaming=False, accumulate_chat_history=False,
                max_iterations=40)


def main():
    odom_tools.get_robot()
    vision_tools.get_client()
    agent = build_agent()
    print(f"Vision robot agent ready (planner: {OLLAMA_MODEL}, vision: "
          f"{os.environ.get('VISION_MODEL', 'gemma4')}). "
          "Type 'quit' to exit.")

    #load the action value functions trained in matlab
    Q_SARSA = np.loadtxt(SARSA_File, delimiter=",")
    Q_QLEARNING = np.loadtxt(QLEARNING_File, delimiter=",")

    states = init_states()
    Q = np.zeros((len(states), 4))
    choice = int(input("Enter 0 for Sarsa or 1 for Q-Learning, 2 for live Sarsa, 3 for live Q Learning: "))
    if choice == 0:
        Q = Q_SARSA
    elif choice == 1:
        Q = Q_QLEARNING
    elif choice == 2 and LIVE_SARSA_File.is_file():
        try:
            Q = np.loadtxt(LIVE_SARSA_File)
        except FileNotFoundError:
            print("could not find the Live_Sarsa file")
            exit(1)
    elif choice == 3 and LIVE_QLearning_File.is_file():
        try:
            Q = np.loadtxt(LIVE_QLearning_File)
        except FileNotFoundError:
            print("could not find the LIVE_QLearning file")
            exit(1)
    else:
        print("choice is not valid, exiting program")
        exit(1)

    try:
        state_idx = 0
        current_state = states[state_idx]
        ask_blue = "do you see a blue ball? answer in yes or no only!"
        ask_red ="do you see a pink ball? answer in yes or no only!"
        while not current_state.terminal:
            try:
                print(ask_blue)
                ans_blue = agent.invoke(ask_blue)
                print(f"ROSA> {ans_blue}")

                print(ask_red)
                ans_red = agent.invoke(ask_red)
                print(f"ROSA> {ans_red}")
                R = 0
            except (EOFError, KeyboardInterrupt):
                print()
                break

            try:
                
                action = chooseAction(current_state, Q[state_idx, :])

                if "Yes," in ans_blue or "yes," in ans_blue or "Yes" in ans_blue or "yes" in ans_blue:
                    R =  2
                    print("goal found!")
                    if current_state.committed is False:
                        action = 1
                    else:
                        current_state.terminal = True
                        break
                elif "Yes," in ans_red or "yes," in ans_red or "Yes" in ans_red or "yes" in ans_red:
                    print("red ball! very bad!")
                    R = -4
                elif state_idx != 0:
                    print("neither, business as usual")
                    R = -2

                request = actionToWords(action)
                print(f"current state is : {state_idx} angle: {current_state.angle}")
                print(request)
            except (EOFError, KeyboardInterrupt):
                print()
                break
            
            if request:
                try:
                    print(f"ROSA> {agent.invoke(request)}")

                    
                except KeyboardInterrupt:
                    odom_tools.get_robot().stop()
                    print("\nInterrupted. The robot was stopped.")

            #update Q
           
            next_idx = stateActionTransition(action, state_idx, len(states))

            #if its on-policy TD Sarsa
            if choice ==0 or choice ==2:
                next_action = chooseAction(states[next_idx], Q[next_idx, :])
                Q[state_idx, action] = Q[state_idx, action] + alpha*(R +gamma*Q[next_idx, next_action] - Q[state_idx, action])
            elif choice ==1 or choice ==3:
                Q[state_idx, action] = Q[state_idx, action] + alpha*(R + gamma*max(Q[next_idx, AvailableAction(states[next_idx])]) - Q[state_idx, action])

            state_idx = next_idx
            current_state = states[state_idx]
            
            
    finally:
        if choice == 0 or choice == 2:
            np.savetxt(LIVE_SARSA_File, Q, delimiter=",")
        elif choice == 1 or choice == 3:
            np.savetxt(LIVE_QLearning_File, Q, delimiter=",")
        vision_tools.close_client()
        odom_tools.close_robot()

if __name__ == "__main__":
    main()