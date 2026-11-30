# Stylized Oscilloscope
Processing Script to read EmotiBit data from an OSC stream and visualize the data on-screen in a stylized and digital shifting window oscilloscope. Three Processing scripts are provided: 
1) The [EDA](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope_EDA.pde) streams EDA data from the EmotiBit and flashes a lightning bolt whenever EDA spikes. 
<img src="./assets/Stylized EDA Oscilloscope.gif">

2) The [PPG](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope_PPG_and_Heartbeat.pde) streams PPG:IR data from the EmotiBit and displays a beating heart based off the user's PPG:IR data. 
<img src="./assets/Stylized PPG Oscilloscope.gif">

3) The base [Stylized Oscilloscope](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope.pde) allows streaming of any EmotiBit datastream by changing the dataStream variable. The display settings can be changed by changing the values of the display variables in the script. 
<img src="./assets/Stylized EmotiBit Oscilloscope PPG_IR.gif">

# Instructions
  
1) Install [Processing](https://processing.org/download) if not already installed 
2) Install dependencies [Adding Libraries, Tools, and Modes](https://processing.org/environment/#adding-libraries-tools-and-modes)

## Dependencies
- Processing libraries
  - `oscP5`
  - To download the oscP5 Process library, in the Processing application go to New Sketch > Tools > Manage Tools > Libraries
  - Then, Type "oscP5" in the "Filter" box and install the oscP5 library by Andreas Schlegel.

  <img src= "./assets/Downloading oscP5.gif" width = "50%">

3) Download [EmotiBit_OSC_StylizedOscilloscope_EDA.pde](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope_EDA.pde), [EmotiBit_OSC_StylizedOscilloscope_PPG_and_Heartbeat.pde](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope_PPG_and_Heartbeat.pde), and/or [EmotiBit_OSC_StylizedOscilloscope.pde](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope.pde) above!
4) Optionally adjust the display variables in the Processing Script to change how the signal is viewed
5) Run [EmotiBit Oscilloscope](https://github.com/EmotiBit/EmotiBit_Docs/blob/master/EmotiBitOscilloscope_reference_manual.md) 
6) Select `OSC` from the `Output List` dropdown on the right side once data is streaming
7) Open the downloaded Processing Script and Run it!
8) If using the [EmotiBit_OSC_StylizedOscilloscope_Example.pde](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_Stylized_Oscilloscope.pde) Change the `dataStream` variable in the Processing Script to visualize different signals. Look in `EmotiBit Oscilloscope/data/oscOutputSettings.xml` for default EmotiBit OSC port and addresses. 