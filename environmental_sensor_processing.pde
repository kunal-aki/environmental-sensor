import processing.serial.*;
import java.util.ArrayList;
import java.awt.Font;

// ==========================================
// ENVIRONMENTAL MONITORING DASHBOARD
// ==========================================

// SERIAL CONNECTION

Serial myPort;
int portIndex = 0;

// SENSOR VALUES

float temperature = 0;
float humidity = 0;
int lightLevel = 0;

boolean connected = false;
boolean useFahrenheit = false;

int lastDataTime = 0;

// ==========================================
// GRAPH HISTORY
// ==========================================

final int HISTORY_DURATION = 60000;

ArrayList<Float> tempHistory = new ArrayList<Float>();
ArrayList<Float> humidityHistory = new ArrayList<Float>();
ArrayList<Float> lightHistory = new ArrayList<Float>();

ArrayList<Integer> timeHistory = new ArrayList<Integer>();

Object dataLock = new Object();

// ==========================================
// COLORS
// ==========================================

color backgroundColor = color(15, 23, 42);
color panelColor = color(25, 37, 58);
color gridColor = color(55, 70, 95);

color tempColor = color(255, 177, 66);
color humidityColor = color(56, 189, 248);
color lightColor = color(167, 139, 250);

color whiteColor = color(245, 247, 255);
color secondaryColor = color(175, 190, 210);

// ==========================================
// LAYOUT
// ==========================================

int margin = 35;
int topArea = 145;
int panelGap = 18;

// FONTS

PFont titleFont;
PFont headingFont;
PFont valueFont;
PFont bodyFont;
PFont smallFont;

// ==========================================
// SETUP
// ==========================================

void setup() {

  size(1200, 760);

  smooth(8);

  pixelDensity(displayDensity());

  surface.setTitle(
    "Environmental Monitoring Station"
  );

  // Load clean fonts

  titleFont = createFont(
    "Arial",
    27,
    true
  );

  headingFont = createFont(
    "Arial",
    16,
    true
  );

  valueFont = createFont(
    "Arial",
    42,
    true
  );

  bodyFont = createFont(
    "Arial",
    13,
    true
  );

  smallFont = createFont(
    "Arial",
    11,
    true
  );

  println("AVAILABLE SERIAL PORTS:");

  println(Serial.list());

  if (Serial.list().length > portIndex) {

    try {

      myPort = new Serial(
        this,
        Serial.list()[portIndex],
        9600
      );

      myPort.bufferUntil('\n');

      println("SERIAL CONNECTION STARTED");

    } catch(Exception e) {

      println("ERROR CONNECTING TO ARDUINO");
      println(e);

    }

  } else {

    println("NO SERIAL PORT FOUND");

  }

}

// ==========================================
// MAIN DISPLAY
// ==========================================

void draw() {

  background(backgroundColor);

  connected = millis() - lastDataTime < 5000;

  drawHeader();

  int panelWidth =
    (width - margin * 2 - panelGap * 2) / 3;

  drawSensorPanel(
    margin,
    topArea,
    tempColor,
    "TEMPERATURE",
    "ENVIRONMENTAL TEMPERATURE",
    getTemperature(),
    getTemperatureUnit(),
    0
  );

  drawSensorPanel(
    margin + panelWidth + panelGap,
    topArea,
    humidityColor,
    "HUMIDITY",
    "RELATIVE HUMIDITY",
    humidity,
    "%",
    1
  );

  drawSensorPanel(
    margin + (panelWidth + panelGap) * 2,
    topArea,
    lightColor,
    "LIGHT LEVEL",
    "AMBIENT LIGHT INTENSITY",
    lightLevel,
    "lux",
    2
  );

  drawFooter();

}

// ==========================================
// HEADER
// ==========================================

void drawHeader() {

  textFont(titleFont);

  fill(whiteColor);

  textAlign(LEFT);

  text(
    "ENVIRONMENTAL MONITORING",
    margin,
    48
  );

  textFont(bodyFont);

  fill(secondaryColor);

  text(
    "REAL-TIME SENSOR DASHBOARD",
    margin,
    75
  );

  // Connection indicator

  if (connected) {

    fill(60, 210, 130);

  } else {

    fill(255, 100, 100);

  }

  noStroke();

  ellipse(
    width - 245,
    43,
    10,
    10
  );

  fill(whiteColor);

  text(
    connected ? "ARDUINO CONNECTED" : "WAITING FOR DATA",
    width - 230,
    48
  );

  drawUnitButton();

  stroke(gridColor);

  line(
    margin,
    100,
    width - margin,
    100
  );

  noStroke();

}

// ==========================================
// UNIT BUTTONS
// ==========================================

void drawUnitButton() {

  int buttonY = 65;

  int buttonW = 48;
  int buttonH = 32;

  int startX = width - 155;

  // Celsius

  fill(
    useFahrenheit ?
    color(42, 57, 82) :
    tempColor
  );

  noStroke();

  rect(
    startX,
    buttonY,
    buttonW,
    buttonH,
    7
  );

  fill(whiteColor);

  textFont(bodyFont);

  textAlign(CENTER, CENTER);

  text(
    "°C",
    startX + buttonW / 2,
    buttonY + buttonH / 2
  );

  // Fahrenheit

  fill(
    useFahrenheit ?
    tempColor :
    color(42, 57, 82)
  );

  rect(
    startX + 54,
    buttonY,
    buttonW,
    buttonH,
    7
  );

  fill(whiteColor);

  text(
    "°F",
    startX + 54 + buttonW / 2,
    buttonY + buttonH / 2
  );

}

// ==========================================
// BUTTON INTERACTION
// ==========================================

void mousePressed() {

  int buttonY = 65;

  int startX = width - 155;

  if (
    mouseX >= startX &&
    mouseX <= startX + 48 &&
    mouseY >= buttonY &&
    mouseY <= buttonY + 32
  ) {

    useFahrenheit = false;

  }

  if (
    mouseX >= startX + 54 &&
    mouseX <= startX + 102 &&
    mouseY >= buttonY &&
    mouseY <= buttonY + 32
  ) {

    useFahrenheit = true;

  }

}

// ==========================================
// TEMPERATURE CONVERSION
// ==========================================

float getTemperature() {

  if (useFahrenheit) {

    return temperature * 9.0 / 5.0 + 32;

  }

  return temperature;

}

String getTemperatureUnit() {

  return useFahrenheit ? "°F" : "°C";

}

// ==========================================
// SENSOR PANELS
// ==========================================

void drawSensorPanel(
  int x,
  int y,
  color accent,
  String title,
  String subtitle,
  float currentValue,
  String unit,
  int sensorType
) {

  int panelWidth =
    (width - margin * 2 - panelGap * 2) / 3;

  int panelHeight = 520;

  // PANEL

  noStroke();

  fill(panelColor);

  rect(
    x,
    y,
    panelWidth,
    panelHeight,
    16
  );

  // ACCENT STRIP

  fill(accent);

  rect(
    x,
    y,
    panelWidth,
    5,
    5
  );

  // HEADING

  fill(accent);

  textFont(headingFont);

  textAlign(LEFT);

  text(
    title,
    x + 22,
    y + 39
  );

  fill(secondaryColor);

  textFont(smallFont);

  text(
    subtitle,
    x + 22,
    y + 64
  );

  // ======================================
  // CURRENT READING
  // ======================================

  String displayValue;

  if (sensorType == 2) {

    displayValue = str(int(currentValue));

  } else {

    displayValue = nf(currentValue, 0, 1);

  }

  // VALUE - SEPARATE FROM UNIT

  fill(whiteColor);

  textFont(valueFont);

  textAlign(LEFT, BASELINE);

  text(
    displayValue,
    x + 22,
    y + 125
  );

  // UNIT - FIXED POSITION BELOW VALUE

  fill(accent);

  textFont(headingFont);

  text(
    unit,
    x + 24,
    y + 153
  );

  // CURRENT READING LABEL

  fill(secondaryColor);

  textFont(smallFont);

  text(
    "CURRENT READING",
    x + 22,
    y + 178
  );

  // DIVIDER

  stroke(gridColor);

  line(
    x + 20,
    y + 195,
    x + panelWidth - 20,
    y + 195
  );

  noStroke();

  // GRAPH HEADING

  fill(whiteColor);

  textFont(bodyFont);

  text(
    "LIVE SENSOR HISTORY",
    x + 22,
    y + 225
  );

  fill(secondaryColor);

  textFont(smallFont);

  text(
    "LAST 60 SECONDS",
    x + 22,
    y + 245
  );

  // GRAPH

  drawGraph(
    x + 22,
    y + 265,
    panelWidth - 44,
    175,
    accent,
    sensorType
  );

  // BOTTOM STATUS

  fill(secondaryColor);

  textFont(smallFont);

  textAlign(LEFT);

  text(
    "LIVE DATA",
    x + 22,
    y + 477
  );

  fill(
    connected ?
    color(60, 210, 130) :
    color(255, 100, 100)
  );

  ellipse(
    x + 105,
    y + 473,
    8,
    8
  );

  fill(secondaryColor);

  textAlign(RIGHT);

  String rangeText =
    sensorType == 2 ? "0 - 1023" :
    sensorType == 1 ? "0 - 100%" :
    "AUTO SCALE";

  text(
    rangeText,
    x + panelWidth - 20,
    y + 477
  );

  textAlign(LEFT);

}

// ==========================================
// LIVE GRAPH
// ==========================================

void drawGraph(
  int x,
  int y,
  int w,
  int h,
  color graphColor,
  int sensorType
) {

  fill(19, 29, 47);

  noStroke();

  rect(
    x,
    y,
    w,
    h,
    8
  );

  // GRIDLINES

  stroke(gridColor);

  strokeWeight(1);

  for (int i = 0; i <= 4; i++) {

    float gridY = y + i * h / 4.0;

    line(
      x + 35,
      gridY,
      x + w - 8,
      gridY
    );

  }

  for (int i = 0; i <= 4; i++) {

    float gridX =
      x + 35 + i * (w - 43) / 4.0;

    line(
      graphX(x, w, i),
      y + 5,
      graphX(x, w, i),
      y + h - 22
    );

  }

  // COPY HISTORY

  ArrayList<Float> history =
    new ArrayList<Float>();

  ArrayList<Integer> timestamps =
    new ArrayList<Integer>();

  synchronized(dataLock) {

    if (sensorType == 0) {

      history.addAll(tempHistory);

    } else if (sensorType == 1) {

      history.addAll(humidityHistory);

    } else {

      history.addAll(lightHistory);

    }

    timestamps.addAll(timeHistory);

  }

  int gx = x + 35;
  int gy = y + 8;

  int gw = w - 43;
  int gh = h - 32;

  // TIME LABELS

  fill(secondaryColor);

  textFont(smallFont);

  textAlign(CENTER);

  text("60s", gx, y + h - 7);

  text("45s", gx + gw * 0.25, y + h - 7);

  text("30s", gx + gw * 0.50, y + h - 7);

  text("15s", gx + gw * 0.75, y + h - 7);

  text("NOW", gx + gw, y + h - 7);

  if (history.size() < 2) {

    fill(secondaryColor);

    textAlign(CENTER);

    text(
      "COLLECTING DATA...",
      x + w / 2,
      y + h / 2
    );

    return;

  }

  // GRAPH SCALE

  float minValue;
  float maxValue;

  if (sensorType == 1) {

    minValue = 0;
    maxValue = 100;

  } else if (sensorType == 2) {

    minValue = 0;
    maxValue = 1023;

  } else {

    minValue = Float.MAX_VALUE;
    maxValue = -Float.MAX_VALUE;

    for (int i = 0; i < history.size(); i++) {

      float value = history.get(i);

      if (useFahrenheit) {

        value = value * 9.0 / 5.0 + 32;

      }

      minValue = min(minValue, value);

      maxValue = max(maxValue, value);

    }

    float padding = max(
      1,
      (maxValue - minValue) * 0.2
    );

    minValue -= padding;
    maxValue += padding;

  }

  // GRAPH LINE

  noFill();

  stroke(graphColor);

  strokeWeight(2.5);

  beginShape();

  int currentTime = millis();

  for (int i = 0; i < history.size(); i++) {

    float value = history.get(i);

    if (sensorType == 0 && useFahrenheit) {

      value = value * 9.0 / 5.0 + 32;

    }

    float elapsed =
      currentTime - timestamps.get(i);

    float timePosition =
      1.0 - elapsed / (float) HISTORY_DURATION;

    float px = gx + timePosition * gw;

    float py = map(
      value,
      minValue,
      maxValue,
      gy + gh,
      gy
    );

    vertex(px, py);

  }

  endShape();

  // LATEST POINT

  float latest =
    history.get(history.size() - 1);

  if (sensorType == 0 && useFahrenheit) {

    latest = latest * 9.0 / 5.0 + 32;

  }

  float latestY = map(
    latest,
    minValue,
    maxValue,
    gy + gh,
    gy
  );

  fill(graphColor);

  noStroke();

  ellipse(
    gx + gw,
    latestY,
    8,
    8
  );

}

// ==========================================
// GRAPH GRID POSITION
// ==========================================

float graphX(int x, int w, int i) {

  return x + 35 + i * (w - 43) / 4.0;

}

// ==========================================
// FOOTER
// ==========================================

void drawFooter() {

  stroke(gridColor);

  line(
    margin,
    height - 50,
    width - margin,
    height - 50
  );

  noStroke();

  fill(secondaryColor);

  textFont(smallFont);

  textAlign(LEFT);

  text(
    "ENVIRONMENTAL MONITORING SYSTEM | ARDUINO UNO R3",
    margin,
    height - 25
  );

  textAlign(RIGHT);

  text(
    "60-SECOND LIVE DATA WINDOW",
    width - margin,
    height - 25
  );

}

// ==========================================
// RECEIVE ARDUINO DATA
// ==========================================

void serialEvent(Serial port) {

  String data = port.readStringUntil('\n');

  if (data == null) {

    return;

  }

  data = trim(data);

  if (data.startsWith("DATA,")) {

    String[] values = split(data, ',');

    if (values.length == 4) {

      try {

        float newTemperature =
          float(values[1]);

        float newHumidity =
          float(values[2]);

        int newLight =
          int(float(values[3]));

        synchronized(dataLock) {

          temperature = newTemperature;

          humidity = newHumidity;

          lightLevel = newLight;

          int currentTime = millis();

          tempHistory.add(temperature);

          humidityHistory.add(humidity);

          lightHistory.add((float)lightLevel);

          timeHistory.add(currentTime);

          // REMOVE OLD DATA

          while (
            timeHistory.size() > 0 &&
            currentTime - timeHistory.get(0) >
            HISTORY_DURATION
          ) {

            timeHistory.remove(0);

            tempHistory.remove(0);

            humidityHistory.remove(0);

            lightHistory.remove(0);

          }

          lastDataTime = currentTime;

        }

      } catch(Exception e) {

        println(
          "INVALID SENSOR DATA: " + data
        );

      }

    }

  }

}
