# Description
The EmotiBit is open-source hardware that democratizes biometric data by giving users access to 16+ research-grade biometric signals capable of being sent over open sound control (OSC). Sonic Pi is an open-source software developed by Sam Aaron, allowing users to program music. Using Sonic Pi and the EmotiBit, EmotiBeats was created: it is an open-source project integrating Sonic Pi and the EmotiBit so that users may not only visualize their biometric data through the EmotiBit oscilloscope, but also hear it through Sonic Pi. The [biometrically generated harmonious soundscape]() has 3 musical elements derived from biometric data:
1) A changing base heartbeat rhythm based off the user's heartrate
2) A base harmony with an amplitude controlled by acceleration data
3) Harmonious chimes synced with EDA spikes that have an amplitude based off SCR:AMP data, and attack and release based off SCR:RIS data

# Setup
Use of the EmotiBeats software assumes all EmotiBit software is up-to-date and the user is able to visualize their data through the EmotiBit oscilloscope. If unable to see data, please follow all Setup Steps (and troubleshooting) in EmotiBit (https://github.com/EmotiBit/EmotiBit_Docs/blob/master/Getting_Started.md)

The following steps involve modifying some of the base files from the EmotiBit software package. 

## Setting up the EmotiBit
EmotiBeats extracts another derivative biometric data stream known as beat intervals, not included in the initial software bundle. A small and easy amount of file editing is required to view this data stream. Please follow the steps below:

> [!NOTE] 3 files need to be added to: on Windows, this is accomplished by going to Notepad > Options > Run as Administrator > Yes
1. Toggle the dropdown to view “All Files”
2. Open the following in Notepad by going to EmotiBit > EmotiBit Oscilloscope > data and make the following edits, make sure to save after each edit by going to File > Save

| File to Edit | Changes |
| :---: | :---: |
| `inputSettings.xml` | <img src="./assets/inputSettings Update.png"/> |
| `ofxOscilloscopeSettings.xml` | <img src="./assets/ofxOscilloscopeSettings Update.png"/> |
| `oscOutputSettings.xml` | <img src="./assets/oscOutputSettings Update.png"/> |
3. Once all the Files are updated, move onto [Setting up Sonic Pi](#setting-up-sonic-pi)

## Setting up Sonic Pi
1. Please download the appropriate version of [Sonic Pi] (https://sonic-pi.net/index.html#windows) for your operating system.

> [!NOTE]
> **This software will not operate on the web version**
> **This was developed on ver 5.0.0 of Sonic Pi**
2. In the Prefs tab on the rightmost side of the software, ensure “Allow incoming OSC” is ticked
3. Download [EmotiBeats.sonicpi](EmotiBit/EmotiBit_Accessory_Apps/Sonic_Pi_Examples/EmotiBeats.sonicpi) and open it in Sonic Pi


To learn more about the EmotiBit and Sonic-Pi visit:
- [EmotiBit](https://github.com/EmotiBit/EmotiBit_Docs/blob/master/Getting_Started.md)
- [Sonic Pi](https://sonic-pi.net/tutorial.html)