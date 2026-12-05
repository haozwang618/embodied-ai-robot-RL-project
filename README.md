# embodied-ai-robot-RL-project
Haozhu Wang
Putting a reinforcement learning algorithm on robot hardware. Controlled via ROSA interface in LLM. The Robot will look for blue objects and avoid red objects.  
Will implement on-policy Sarsa and off policy Q-Learning exploration  

MatlabSimulation is first written to dicretize the states and rewards. Creating the Q-Learning and Sarsa Q values (action value functions)  

instructions for people not from the Fall 2026 class:  
First and foremost, be sure to have Docker Desktop and latest WSL 2 integration running!  
And Enable Host networking!

Build micro-ROS library used by the firmware first. using VSCode, open micro-ros-builder folder  
Use VSCode command Dev Containers: ReOpen in Container  
in the container, open terminal.  
run command "grep RMW_UXRCE_MAX_PUBLISHERS colcon.meta"  
you should see the output "-DRMW_UXRCE_MAX_PUBLISHERS=3"
if you are using windows host machine, run "bash build-library2.sh"  
else, run "bash build-library.sh"  
this will create "libmicroros" in the firmware/pico_fusion directory. inside will have    
libmicroros.a and "include" folders   


I am using the pico firmware from the sensor fusion lab.  
To compile the Pico 2w firmware be sure in the firmware/pico_fusion folder create a file named "wifi_config.h" that follows the format of "wifi_config.example.h"  
where:  
WIFI_SSID is the name of your wifi network  
WIFI_PASSWORD is your own network password (do not share)  
ROS_AGENT_IP is the ip address of your machine your are running the scripts on  
ROS_AGENT_PORT  is port number 8888 stays the same  

the firmware is for raspberry pi PICO 2W  
it is compiled in VS Code and raspberry pi PICO sdk extensions  
Installs the extensions and there should be an option to compile the project   
(be sure the open folder is the firmware/pico_fusion) on the command pallate  

After compiling the firmware, there should be a "build" directory made "pico_fusion.uf2" file in it.  
with  to flash the PICO 2W, plug in the USB while holding the BOOTSEL button.  
This will open a USB drive partition. drop the uf2 file in the partition, the partition will  
disappear and flash the PICO 2W. In the VS Code serial monitor you should see message  
"Waiting for micro-ROS Agent..."  

To flash camera, be sure to past the same "wifi_config.h" file in the esp32cam_camera  
directory. Use the PlatformIO extension in VS code to build, then PlatformIO: Upload  
command to flash the camera (ESP32-CAM with pins seated on the ESP32-CAM-MB)  

After loading the camera firmware, in the serial monitor, be sure to write down the  
IP address of the camera capture, which you can view on your web browser  

"wiring" directory is for people outside of the class to get an idea of the wiring  
on Fritz in the hardware setup that we did  

Again, you must have ollama and Docker desktop installed

to run the ROS nodes. in the top directory, have Docker desktop running  
```bash  
docker compose up -d --build  
```  
this will build the docker linux container. in a seperate terminal:  
```bash  
docker compose exec final-rl bash  
```  
this will take you into the container  
```bash  
 ros2 launch /workspace/launch/vision.launch.py camera_url:=http://CAMERA_IP/capture  
```  
this command will run the vision node  
```bash  
ros2 launch /workspace/launch/sensor_fusion.launch.py wheel_diameter:=0.0629 wheel_separation:=0.1291 imu_x:=-0.051 imu_y:=-0.019 imu_z:=0.025  
```  
this will launch the sensor_fusion nodes (Odometry, imu offets, and EKF localization nodes)  
  
```bash  
python3 python3 reinforcementLearning/rl_agent.py  
```  
this command will run the agent that reads the action value function matrix and run the script live  
Be sure to launch vision and sensor fusion (in seperate terminals) prior to running the agent script 