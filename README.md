# embodied-ai-robot-RL-project
Haozhu Wang
Putting a reinforcement learning algorithm on robot hardware. Controlled via ROSA interface in LLM. The Robot will look for blue objects and avoid red objects.  
Will implement on-policy Sarsa and off policy Q-Learning exploration  

MatlabSimulation is first written to dicretize the states and rewards. Creating the Q-Learning and Sarsa Q values (action value functions)  

instructions for people not from the Fall 2026 class:  
I am using the pico firmware from the sensor fusion lab.  
To compile the Pico 2w firmware be sure in the firmware/pico_fusion folder create a file named "wifi_config.h" that follows the format of "wifi_config.example.h"  
where
WIFI_SSID is the name of your wifi network  
WIFI_PASSWORD is your own network password (do not share)  
ROS_AGENT_IP is the ip address of your machine your are running the scripts on  
ROS_AGENT_PORT  is 8888 stays the same  

the firmware is for raspberry pi PICO 2W  
it is compiled in VS Code and raspberry pi PICO sdk extensions  
Installs the extensions and there should be an option to compile the project  
(be sure the open folder is the firmware/pico_fusion) on the command pallate 