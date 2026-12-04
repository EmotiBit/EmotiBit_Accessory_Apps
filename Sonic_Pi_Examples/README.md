# Description
The EmotiBit is open-source hardware that democratizes biometric data by giving users access to 16+ research-grade biometric signals capable of being sent over open sound control (OSC). Sonic Pi is an open-source software developed by Sam Aaron, allowing users to program music. Using Sonic Pi and the EmotiBit, EmotiBeats was created: it is an open-source project integrating Sonic Pi and the EmotiBit so that users may not only visualize their biometric data through the EmotiBit oscilloscope, but also hear it through Sonic Pi. The [biometrically generated harmonious soundscape](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/EmotiBeats/Sonic_Pi_Examples/EmotiBeats) has 3 musical elements derived from biometric data:
1) A changing base heartbeat rhythm based off the user's heartrate
2) A base harmony with an amplitude controlled by acceleration data
3) Harmonious chimes synced with EDA spikes that have an amplitude based off SCR:AMP data, and attack and release based off SCR:RIS data

Hear: [EmotiBeats Sample](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/EmotiBeats/Sonic_Pi_Examples/assets/EmotiBeats%20Sample.mp4) to hear what your data could sound like.

# Setup
Use of the EmotiBeats software assumes all EmotiBit software is up-to-date and the user is able to visualize their data through the EmotiBit oscilloscope. If unable to see data, please follow all Setup Steps (and troubleshooting) in EmotiBit (https://github.com/EmotiBit/EmotiBit_Docs/blob/master/Getting_Started.md)

The following steps involve modifying some of the base files from the EmotiBit software package. 

## Setting up the EmotiBit Files: 
EmotiBeats extracts a derivative biometric data stream known as beat intervals, not included in the initial software bundle. A small and easy amount of file editing is required to view this data stream. Please follow the steps below:

> [!NOTE] 
> 3 files need to be added to: on Windows, this is accomplished by going to Notepad > Options > Run as Administrator > Yes
1. Toggle the dropdown near the bottom of the searchbar to view “All Files”
2. Open the following in Notepad by going to EmotiBit > EmotiBit Oscilloscope > data and make the following edits, make sure to save after each edit by going to File > Save

**Files to Edit**
> [!TIP]
> Find the following code from the respective files in your Notepad and add/edit the lines that are highlighted green (removing the "+").

<details><summary> inputSettings.xml </summary>

``` diff
<patch>
			<input>SF</input>
			<output>16</output>
		</patch>
		<patch>
			<input>SR</input>
			<output>17</output>
		</patch>
+		<patch>
+			<input>BI</input>
+			<output>18</output>
+		</patch>
	</patchcords>
</patchboard>	
```
</details>

<details><summary> ofxOscilloscopeSettings.xml </summary>

``` diff    
<scope>
        <samplingFrequency>15.000000000</samplingFrequency>
        <timeWindow>10.000000000</timeWindow>
        <yMin>0.000000000</yMin>
        <yMax>0.000000000</yMax>
        <minYSpan>1.000000000</minYSpan>
        <plot>
            <plotId>17</plotId>
            <plotName>SCR:RIS</plotName>
            <plotColor>
                <r>21</r>
                <g>73</g>
                <b>130</b>
            </plotColor>
        </plot>
    </scope>	
    **<scope>
+        <samplingFrequency>25.000000000</samplingFrequency>
+        <timeWindow>10.000000000</timeWindow>
+        <yMin>0.000000000</yMin>
+        <yMax>0.000000000</yMax>
+       <minYSpan>0.5</minYSpan>
+        <plot>
+            <plotId>18</plotId>
+            <plotName>BI</plotName>
+            <plotColor>
+                <r>255</r>
+                <g>0</g>
+                <b>0</b>
+            </plotColor>
+        </plot>
+     </scope>				
</multiScope>
```
</details>

<details><summary> oscOutputSettings.xml </summary>

``` diff
<patchboard>
	<settings>
		<input>
			<type>EmotiBit</type>
		</input>
		<output>
			<type>OSC</type>
			<ipAddress>localhost</ipAddress>
+			<port>4560</port>
		</output>
	</settings>
...
    <patchcords>
            <patch>
                <input>PR</input>
                <output>/EmotiBit/0/PPG:RED</output>
            </patch>		
            <patch>
                <input>PI</input>
                <output>/EmotiBit/0/PPG:IR</output>
            </patch>	
            <patch>
                <input>PG</input>
                <output>/EmotiBit/0/PPG:GRN</output>
            </patch>
            <patch>
                <input>HR</input>
                <output>/EmotiBit/0/HR</output>
            </patch>
+		    <patch>
+    			    <input>BI</input>
+    			    <output>/EmotiBit/0/BI</output>
+		    </patch>
```
</details>

## Setting up Sonic Pi and Playing EmotiBeats:
1. Please download the appropriate version of [Sonic Pi](https://sonic-pi.net/index.html#get-sonic-pi) for your operating system.

> [!NOTE]
> This software will not operate on the web version
>
> This was developed on ver 5.0.0 of Sonic Pi

2. In the `Prefs` tab on the rightmost side of the software, go to `IO` and ensure `Allow incoming OSC` is ticked
3. Ensure the `Incoming OSC Port` is `4560`. If not `4560`, change the port number in [`oscOutputSettings.xml`](#setting-up-the-emotibit-files) to match.
4. Download [EmotiBeats.sonicpi](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/EmotiBeats/Sonic_Pi_Examples/EmotiBeats) and open it in Sonic Pi by going to > Live > Load Set or copying the Raw code into the coding environment. 
5. Run [EmotiBit Oscilloscope](https://github.com/EmotiBit/EmotiBit_Docs/blob/master/EmotiBitOscilloscope_reference_manual.md) 
6. Tick `OSC` from the `Output List` dropdown on the right side of the EmotiBit Oscilloscope once data is streaming
7. The biometric soundscape will play once the EmotiBit is on. Orient the EmotiBit such that the EmotiBit is facing down at an angle (look at `Starting Orientations` below)
8. Put the EmotiBit it on any of the 4 fingers on your **right** hand (preferably the index finger) such that the electrodes are touching the pads of your index finger.
9. Run the Sonic Pi set by clicking the triangluar run button on the top left corner of the screen, and listen to your biometric data!
10. Convert other biometric signals into music!

| Side 1 | Side 2 | 
| :---: | :---: |
| <img src="./assets/EmotiBit Upright.jpeg"> | <img src="./assets/EmotiBit Upside Down.jpeg"> |

**Proper EmotiBit Orientation on Finger:**
<img src = "./assets/EmotiBit on Finger.jpeg" width = 50%>

> [!WARNING]
> If the music gets too loud, please press the "stop" button beside the "run" button.

To learn more about the EmotiBit and Sonic-Pi visit:
- [EmotiBit](https://github.com/EmotiBit/EmotiBit_Docs/blob/master/Getting_Started.md)
- [Sonic Pi](https://sonic-pi.net/tutorial.html)