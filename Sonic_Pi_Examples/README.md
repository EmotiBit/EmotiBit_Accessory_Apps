# Description
The EmotiBit is open-source hardware that democratizes biometric data by giving users access to 16+ research-grade biometric signals capable of being sent over open sound control (OSC). Sonic Pi is an open-source software developed by Sam Aaron, allowing users to program music. Using Sonic Pi and the EmotiBit, EmotiBeats was created: it is an open-source project integrating Sonic Pi and the EmotiBit so that users may not only visualize their biometric data through the EmotiBit oscilloscope, but also hear it through Sonic Pi. The [biometrically generated harmonious soundscape](https://github.com/EmotiBit/EmotiBit_Accessory_Apps/blob/EmotiBeats/Sonic_Pi_Examples/EmotiBeats.sonicpi) has 3 musical elements derived from biometric data:
1) A changing base heartbeat rhythm based off the user's heartrate
2) A base harmony with an amplitude controlled by acceleration data
3) Harmonious chimes synced with EDA spikes that have an amplitude based off SCR:AMP data, and attack and release based off SCR:RIS data

# Setup
Use of the EmotiBeats software assumes all EmotiBit software is up-to-date and the user is able to visualize their data through the EmotiBit oscilloscope. If unable to see data, please follow all Setup Steps (and troubleshooting) in EmotiBit (https://github.com/EmotiBit/EmotiBit_Docs/blob/master/Getting_Started.md)

The following steps involve modifying some of the base files from the EmotiBit software package. 

## Setting up the EmotiBit Files
EmotiBeats extracts another derivative biometric data stream known as beat intervals, not included in the initial software bundle. A small and easy amount of file editing is required to view this data stream. Please follow the steps below:

> [!NOTE] 3 files need to be added to: on Windows, this is accomplished by going to Notepad > Options > Run as Administrator > Yes
1. Toggle the dropdown to view “All Files”
2. Open the following in Notepad by going to EmotiBit > EmotiBit Oscilloscope > data and make the following edits, make sure to save after each edit by going to File > Save

* **Files to Edit** *

1) <details><summary> inputSettings.xml </summary>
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

2) <details><summary> ofxOscilloscopeSettings.xml </summary>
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

3) <details><summary> oscOutputSettings.xml </summary>
``` diff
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
+		<patch>
+    			<input>BI</input>
+    			<output>/EmotiBit/0/BI</output>
+		</patch>
```
</details>

## Setting up Sonic Pi
1. Please download the appropriate version of [Sonic Pi] (https://sonic-pi.net/index.html#get-sonic-pi) for your operating system.

> [!NOTE]
> **This software will not operate on the web version**
> **This was developed on ver 5.0.0 of Sonic Pi**
2. In the Prefs tab on the rightmost side of the software, ensure “Allow incoming OSC” is ticked
3. Download [EmotiBeats.sonicpi](EmotiBit/EmotiBit_Accessory_Apps/Sonic_Pi_Examples/EmotiBeats.sonicpi) and open it in Sonic Pi


To learn more about the EmotiBit and Sonic-Pi visit:
- [EmotiBit](https://github.com/EmotiBit/EmotiBit_Docs/blob/master/Getting_Started.md)
- [Sonic Pi](https://sonic-pi.net/tutorial.html)