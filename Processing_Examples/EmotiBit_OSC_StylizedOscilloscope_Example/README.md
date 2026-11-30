# Stylized Oscilloscope
Processing Script to read EmotiBit data from an OSC stream and visualize the data on-screen in a stylized and digital shifting window oscilloscope. Three Processing scripts are provided: 
1) The [EDA] (https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_StylizedOscilloscope_EDA) streams EDA data from the EmotiBit and flashes a lightning bolt whenever EDA spikes. 

<img src="./assets/Stylized EDA Oscilloscope.gif">

2) The [PPG] (https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_StylizedOscilloscope_PPG_and_Heartbeat) streams PPG:IR data from the EmotiBit and displays a beating heart based off the user's PPG:IR data. 

<img src="./assets/Stylized PPG Oscilloscope.gif">

3) The base [Stylized Oscilloscope] (https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/feature/fullscreen-and-window-scaling-Processing-Script/Processing_Examples/EmotiBit_OSC_StylizedOscilloscope_Example/EmotiBit_OSC_StylizedOscilloscope) allows streaming of any EmotiBit datastream by changing the dataStream variable. The display settings can be changed by changing the values of the display variables in the script. 
<img src="./assets/Stylized EmotiBit Oscilloscope PPG_IR.gif">

# Dependencies
- Processing libraries
  - `oscP5`
  - To download the oscP5 Process library, in the Processing application go to New Sketch > Tools > Manage Tools > Libraries
  - Then, Type "oscP5" in the "Filter" box and install the oscP5 library by Andreas Schlegel.

  <img src= "./assets/Downloading oscP5.gif" width = "50%">
  

# Instructions
- Install dependencies (see: "Adding Libraries, Tools, and Modes" section in: https://processing.org/environment/#adding-libraries-tools-and-modes)
- Download `EmotiBit_OSC_StylizedOscilloscope_Example.pde`, `EmotiBit_OSC_StylizedOscilloscope_EDA`, and/or `EmotiBit_OSC_StylizedOscilloscope_PPG_and_Heartbeat` above!
- Optionally adjust the Display variables to change how the signal is viewed

# Working with live EmotiBit data
- Run [EmotiBit Oscilloscope](https://github.com/EmotiBit/EmotiBit_Docs/blob/master/EmotiBitOscilloscope_reference_manual.md) 
- Select `OSC` from the `Output List` dropdown on the right side once data is streaming
- Run one of the three Processing scripts provided: 
- Change the `dataStream` variable in the Processing Script to visualize different signals. Look in `EmotiBit Oscilloscope/data/oscOutputSettings.xml` for default EmotiBit OSC port and addresses. 
- Change the code to turn biometrics into new forms of self-expression or digital drugs in the metaverse! Biometrics without borders!