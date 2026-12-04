# Stylized Oscilloscope
Three Processing Scripts to read EmotiBit data from an OSC stream and visualize the data on-screen in a stylized and digital shifting window oscilloscope:

| Script | Description | Preview |
| :---: | :---: | :---: |
| [EDA](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope_EDA) | Streams EDA data from the EmotiBit and flashes a lightning bolt whenever EDA spikes. | <img src="./assets/Stylized EDA Oscilloscope.gif"> |
| [PPG](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope_PPG_and_Heartbeat) | Streams PPG:IR data from the EmotiBit and displays a beating heart based off the user's PPG:IR data. | <img src="./assets/Stylized PPG Oscilloscope.gif"> |
| [Stylized Oscilloscope](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope) | Base script that allows streaming of any EmotiBit datastream by changing the `dataStream` variable (see notes in [Instructions](#instructions) to learn more) Display settings can be adjusted via variables in the script. Use this script to develop your own Processing applications that read biometric data and produce a cool visual output! | <img src="./assets/Stylized EmotiBit Oscilloscope PPG_IR.gif"> |

# Dependencies
- Processing libraries
  - `oscP5`
  - To download the oscP5 Processing library, in the Processing application go to New Sketch > Tools > Manage Tools > Libraries. Then, Type "oscP5" in the "Filter" box and install the oscP5 library by Andreas Schlegel.

<p align="center">
  <img src="./assets/Downloading oscP5.gif" width="50%" alt="Downloading oscP5" />
</p>

# Instructions
1) Install [Processing](https://processing.org/download) if not already installed 
2) Install [Dependencies](#dependencies) (above)
3) Download [EmotiBit_OSC_StylizedOscilloscope_EDA.pde](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope_EDA, [EmotiBit_OSC_StylizedOscilloscope_PPG_and_Heartbeat.pde](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope_PPG_and_Heartbeat), and/or [EmotiBit_OSC_StylizedOscilloscope.pde](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope) from the [EmotiBit_OSC_StylizedOscilloscope_Example](./) as separate folders!
> [!WARNING]
> The Processing code must be run as independent sketches in separate Processing windows. 

> [!TIP] 
> Optionally adjust the display variables in the Processing Script to change how the signal is viewed
5) Run [EmotiBit Oscilloscope](https://github.com/EmotiBit/EmotiBit_Docs/blob/master/EmotiBitOscilloscope_reference_manual.md) 
6) Tick `OSC` from the `Output List` dropdown on the right side once data is streaming
7) Open the downloaded Processing Script and run it by pressing the play button on the top left corner of the coding environment. A fullscreen stylized oscilloscope should appear showing the selected biometric data stream!
> [!TIP]
> If using the [EmotiBit_OSC_StylizedOscilloscope_Example.pde](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope), feel free to change the String passed to the `dataStream` variable in the Processing Script to visualize different signals. The following can be inputted: `"PPG:RED"`, `"PPG:IR"`, `"PPG:GRN"`, `"EDA"`, `"ACC:X"`, `"ACC:Y"`, `"ACC:Z"`, `"GYRO:X"`, `"GYRO:Y"`, `"GYRO:Z"`, `"MAG:X"`, `"MAG:Y"`, `"MAG:Z"`, `"THERM"`
>
> The script can't run the following type tags as data streams: `"SCR:AMP"`, `"SCR:FREQ"`, `"HR"`, `"TEMP1"` due to their derivative biometric nature. You can still read the data streams over OSC and turn them into visuals.
