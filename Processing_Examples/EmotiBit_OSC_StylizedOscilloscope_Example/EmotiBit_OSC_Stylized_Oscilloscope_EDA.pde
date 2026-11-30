// Reads EmotiBit data from an OSC stream and plots data in a window
import oscP5.*;
import netP5.*;

// ------------ CHANGE PARAMETERS HERE --------------- //
// Look in EmotiBit Oscilloscope/data/oscOutputSettings.xml for EmotiBit OSC port and addresses
String dataStream = "EDA";
String oscAddress = "/EmotiBit/0/" + dataStream;
int oscPort = 12345;

// Change maxPoints to change the time window of viewing data
int maxPoints = 300;       

// Display Variables
// RGB Values for EmotiBit Green - Change these values to make the dynamic graph line appear a different color!
int Line_R = 0,
    Line_G = 204,
    Line_B = 115;

// RGB Values for EmotiBit Black - Change these values to make the background appear a different color
int Background_R = 0,
    Background_G = 22,
    Background_B = 30;

// RGB Values for white - Change these values to make the grid lines appear a different color
int Grid_R = 255,
    Grid_G = 255,
    Grid_B = 255;

// Change this value to change the size of the dynamic line
int myLineWeight = 10;

// Change this value in reference to computer display settings to make the Stylized Oscilloscope appear on a different screen
int myScreen = 1;

OscP5 oscP5;
float[] dataPoints;

// EDA Spike Detection & Animation Variables
float lastEdaValue = 0;
float spikeSensitivity = 0.08f; 
float pulseLevel = 0.0f;         

void setup() {
  fullScreen(myScreen);
  frameRate(60);

  oscP5 = new OscP5(this, oscPort);
  dataPoints = new float[maxPoints];

  for (int i = 0; i < maxPoints; i++) {
    dataPoints[i] = 0;
  }
}

void draw() {
  // Sets background RGB
  background(Background_R, Background_G, Background_B);
  drawGrid();
  drawLogo(255, true);
  drawUI();
  drawGraph();
  drawLightningWidget();
}

void oscEvent(OscMessage theOscMessage) {
    String addr = theOscMessage.addrPattern();

    if (theOscMessage.checkAddrPattern(oscAddress) == true) {
        String types = theOscMessage.typetag();
    for (int i = 0; i < theOscMessage.arguments().length; i++) {
      float receivedValue = 0;
      if (i >= types.length()) break;
      char currentType = types.charAt(i);

      if (currentType == 'f') {
        receivedValue = theOscMessage.get(i).floatValue();
      } else if (currentType == 'i') {
        receivedValue = theOscMessage.get(i).intValue();
      } else {
        continue;
      }

      if (receivedValue <= 0) continue;

      // 1. EDA SPIKE DETECTION LOGIC
      if (lastEdaValue > 0) {
        float delta = receivedValue - lastEdaValue;
        if (delta > spikeSensitivity) {
          pulseLevel = 1.0f; 
        }
      }
      lastEdaValue = receivedValue;

      // 2. SHIFT HISTORICAL BUFFERS LEFT
      for (int j = 0; j < maxPoints - 1; j++) {
        dataPoints[j] = dataPoints[j + 1];
      }

      // 3. APPEND NEW RAW VALUES TO THE RIGHT EDGE
      dataPoints[maxPoints - 1] = receivedValue;
    }
  }
}

void drawGrid() {
  stroke(Grid_R, Grid_G, Grid_B, 50);
  strokeWeight(1);
  for (int i = 0; i <= 5; i++) {
    float y = map(i, 0, 5, 200, height - 200);
    line(60, y, width - 60, y);
  }
}

float minLimit = 0.02; 

void drawGraph() {
  float localMin = Float.MAX_VALUE;
  float localMax = -Float.MAX_VALUE;
  int activeSamples = 0;

  for (int i = 0; i < maxPoints; i++) {
    if (dataPoints[i] > 0) {
      if (dataPoints[i] < localMin) localMin = dataPoints[i];
      if (dataPoints[i] > localMax) localMax = dataPoints[i];
      activeSamples++;
    }
  }

  if (activeSamples < 10 || (localMax - localMin) < minLimit) {
    localMin = localMin - 0.01;
    localMax = localMax + 0.01;
  }

  float padding = (localMax - localMin) * 0.1;
  if (padding == 0) padding = 0.01;

  float renderMin = localMin - padding;
  float renderMax = localMax + padding;

  noFill();
  
  //Change RGB Values to what you want above!
  stroke(Line_R, Line_G, Line_B);
  
  strokeWeight(myLineWeight);
  beginShape();
  for (int i = 0; i < maxPoints; i++) {
    if (dataPoints[i] > 0) {
      float x = map(i, 0, maxPoints - 1, 60, width - 60);
      float y = map(dataPoints[i], renderMin, renderMax, height - 40, 60);
      curveVertex(x, y);
    }
  }
  endShape();

  fill(Line_R, Line_G, Line_B);
  textSize(11);
  textAlign(LEFT, CENTER);
  text("Raw Baseline Window: " + nf(localMin, 0, 3) + " - " + nf(localMax, 0, 3) + " uS", 60, height - 20);
}

void drawUI() {
  textSize(64);
  fill(Line_R, Line_G, Line_B);
  textAlign(LEFT, TOP);
  text("EmotiBit Biometric Feed - " + dataStream, 60, 60);
  
  textSize(28);
  textAlign(RIGHT, BOTTOM);
  text("Note: User Data is not collected!", width - 60, height - 20);
}

void drawLightningWidget() {
  float circleDiameter = 150;
  float centerX = width - (circleDiameter - 20);
  float centerY = circleDiameter - 20;

  // Draw surrounding white circle
  pushStyle();
  fill(255, 255, 255);
  noStroke();
  ellipse(centerX, centerY, circleDiameter, circleDiameter);

  // Smoothly decay pulse intensity frame-by-frame
  pulseLevel = max(0, pulseLevel - 0.03f);

  // Dynamic scaling and visual brightness during an EDA spike
  float currentScale = lerp(1.0f, 1.35f, pulseLevel);
  color idleColor = color(180, 160, 40);
  color spikeColor = color(255, 240, 50);
  color currentFill = lerpColor(idleColor, spikeColor, pulseLevel);

  pushMatrix();
  translate(centerX, centerY);
  scale(currentScale);

  // Outer electric glow effect triggered during spikes
  if (pulseLevel > 0.05f) {
    fill(255, 255, 0, pulseLevel * 120);
    noStroke();
    beginShape();
    vertex(10, -38);
    vertex(-20, 4);
    vertex(-2, 4);
    vertex(-12, 38);
    vertex(20, -4);
    vertex(2, -4);
    endShape(CLOSE);
  }

  // Centered Lightning Bolt Geometry
  fill(currentFill);
  noStroke();
  beginShape();
  vertex(8, -35);
  vertex(-18, 2);
  vertex(-2, 2);
  vertex(-10, 35);
  vertex(18, -2);
  vertex(2, -2);
  endShape(CLOSE);

  popMatrix();
  popStyle();
}

//--------- EmotiBit Body Parameters -------//
  //EmotiBit Body - // Change bodyWidth to scale the size of the EmotiBit Logo
  float bodyWidth = 150;
  float bodyHeight = (0.6) * bodyWidth;
  float radius = 5;
  
  //EmotiBit Arms
  float armWidth = bodyWidth/3;
  float armHeight = bodyWidth/32;
  float widthOffset = bodyWidth/2 + armHeight;
  float heightOffset = bodyHeight/2 + armHeight;
   
  //EmotiBit Eyes  
  float eyesOffset = armWidth/2;
  float eyeDiameter = 0.33 * bodyHeight;


void drawLogo(int alpha, boolean fill){
    if (fill){
      fill(Background_R, Background_G, Background_B);
    } else {
      noFill();
    }
    stroke(Grid_R, Grid_G, Grid_B, alpha);
    strokeWeight(1);
    rectMode(CENTER);
    
    //Make Body
    rect(width/2, height/2, bodyWidth, bodyHeight, radius);
    
    //Top and Bottom Bars
    rect(width/2, height/2 + heightOffset, armWidth, armHeight, radius);
    rect(width/2, height/2 - heightOffset, armWidth, armHeight, radius);
    
    //Left and Right Bars
    rect(width/2 - widthOffset, height/2, armHeight, armWidth, radius);
    rect(width/2 + widthOffset, height/2, armHeight, armWidth, radius);
    
    //Draw Eyes
    if (fill){
      fill(Background_R, Background_G, Background_B);
    } else {
      noFill();
    }
    stroke(Grid_R, Grid_G, Grid_B, alpha);
    ellipseMode(CENTER);
    //Left Eye
    ellipse(width/2 - eyesOffset, height/2, eyeDiameter, eyeDiameter);
    //Right Eye
    ellipse(width/2 + eyesOffset, height/2, eyeDiameter, eyeDiameter);
}
