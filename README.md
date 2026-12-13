[Watch this Video for a Demo!](https://drive.google.com/file/d/1zCAhta966cQnKqqY6vWnMEf6IcWdmO8J/view?usp=sharing)


# Environmental Monitoring Station

An Arduino-based environmental monitoring system that measures temperature, relative humidity, and ambient light intensity. The system collects environmental data using electronic sensors and transmits the measurements to a real-time graphical dashboard built with Processing.

## Project Overview

The Environmental Monitoring Station is a small-scale instrumentation project designed to demonstrate environmental sensing, microcontroller programming, serial communication, and real-time data visualization.

An Arduino UNO serves as the central controller, collecting measurements from a DHT11 temperature and humidity sensor and a photoresistor. The collected data is transmitted over USB to a computer, where a Processing application displays the readings in a graphical dashboard.

The project demonstrates how physical environmental conditions can be measured, processed, and presented through an integrated hardware and software system.

## Features

- **Temperature Monitoring:** Measures ambient temperature in degrees Celsius using a DHT11 sensor.
- **Humidity Monitoring:** Measures relative humidity as a percentage.
- **Light Intensity Monitoring:** Uses a photoresistor to measure relative ambient light levels.
- **Real-Time Data Transmission:** Sends sensor measurements from the Arduino to a computer through serial communication.
- **Graphical Dashboard:** Displays live sensor readings through a Processing-based interface.
- **Visual Light-Level Indicator:** Includes a graphical bar representing the photoresistor's raw analog reading.

## Hardware Components

| Component | Purpose |
|---|---|
| Arduino UNO R3 | Main microcontroller and sensor data acquisition |
| DHT11 Sensor | Temperature and relative humidity measurement |
| Photoresistor (LDR) | Ambient light detection |
| 10kΩ Resistor | Voltage divider for the photoresistor |
| Breadboard | Circuit assembly and prototyping |
| Jumper Wires | Electrical connections |
| USB Cable | Arduino programming and serial data communication |
| Computer | Runs the Processing dashboard |

## Software and Libraries

- **Arduino IDE:** Used to program the Arduino UNO.
- **Processing:** Used to create the graphical monitoring dashboard.
- **DHT Sensor Library (Adafruit):** Used to communicate with the DHT11 sensor.
- **Processing Serial Library:** Used to receive and interpret sensor data from the Arduino.

## System Architecture

The system consists of three primary stages:

1. **Data Acquisition:** The DHT11 measures temperature and humidity, while the photoresistor measures ambient light levels. The Arduino UNO reads these sensor values.
2. **Data Transmission:** The Arduino formats the measurements into a comma-separated serial message and transmits them to the computer over USB at 9600 baud.
3. **Data Visualization:** Processing receives the serial data, extracts the individual measurements, and updates the graphical dashboard.

### Data Flow

Environmental Sensors → Arduino UNO → USB Serial Communication → Processing Dashboard

## Sensor Connections

### DHT11 Temperature and Humidity Sensor

| DHT11 Pin | Arduino UNO Pin |
|---|---|
| VCC | 5V |
| DATA | Digital Pin 2 |
| GND | GND |

### Photoresistor Circuit

The photoresistor is connected as a voltage divider using a 10kΩ resistor.

| Component | Connection |
|---|---|
| Photoresistor Leg 1 | 5V |
| Photoresistor Leg 2 | A0 |
| 10kΩ Resistor Leg 1 | A0 |
| 10kΩ Resistor Leg 2 | GND |

## Dashboard

The Processing application provides a graphical interface displaying the three environmental measurements:

- Temperature (°C)
- Relative Humidity (%)
- Light Sensor Reading (0–1023)

The dashboard updates as new measurements arrive from the Arduino.

## Serial Communication

The Arduino transmits measurements in the following format:

```text
DATA,temperature,humidity,light
```

Example:

```text
DATA,23.0,45.0,612
DATA,23.1,45.0,614
DATA,23.0,44.9,610
```

Each message contains:
- Temperature in degrees Celsius.
- Relative humidity as a percentage.
- Raw photoresistor analog reading.

Measurements are transmitted approximately every two seconds.

## How to Run the Project

### 1. Assemble the Hardware
Connect the DHT11 sensor and photoresistor to the Arduino UNO according to the wiring tables above.

### 2. Upload the Arduino Program
1. Open the Arduino IDE.
2. Install the Adafruit DHT sensor library and its required dependencies.
3. Open the Arduino sketch.
4. Select Arduino UNO as the board.
5. Select the correct serial port.
6. Upload the program.

### 3. Configure Processing
1. Install and open Processing.
2. Create a new Java-mode sketch.
3. Install or enable the Processing Serial library.
4. Open the Processing dashboard code.
5. Identify the Arduino's serial port using `Serial.list()`.
6. Update the `portIndex` variable to match the Arduino's port.

### 4. Run the Dashboard
Close the Arduino Serial Monitor to release the serial connection, then run the Processing sketch.

The dashboard should begin displaying live environmental measurements.

## Engineering Concepts Demonstrated

This project incorporates several fundamental engineering and programming concepts:

- **Instrumentation:** Using electronic sensors to measure physical environmental variables.
- **Embedded Systems:** Programming a microcontroller to acquire and process sensor data.
- **Analog-to-Digital Conversion:** Converting the photoresistor's voltage signal into a digital reading.
- **Voltage Divider Circuits:** Using a resistor and photoresistor to produce a measurable analog voltage.
- **Serial Communication:** Transmitting structured sensor data between embedded hardware and a computer.
- **Data Visualization:** Presenting real-time measurements through a graphical interface.
- **Hardware-Software Integration:** Connecting physical sensors, embedded programming, and desktop software into one system.

## Current Limitations

- The DHT11 provides relatively basic temperature and humidity accuracy.
- The photoresistor produces a raw analog reading rather than a calibrated measurement in lux.
- The system currently displays live measurements but does not include permanent historical data storage.
- Atmospheric pressure and air quality are not currently measured.
- Measurement accuracy has not yet been established through formal calibration.

## Future Improvements

Potential future development includes:

- Adding real-time historical graphs for temperature, humidity, and light.
- Implementing CSV data logging for long-term measurement analysis.
- Calibrating the light sensor to estimate illumination in lux.
- Incorporating a higher-accuracy environmental sensor.
- Adding atmospheric pressure monitoring.
- Developing a standalone enclosure for the electronics and sensors.
- Integrating a Raspberry Pi for independent data collection and remote monitoring.
- Designing and manufacturing a custom 3D-printed enclosure.

## Project Goals

The primary goal of this project was to develop a functional environmental monitoring instrument that combines physical sensing, embedded electronics, serial communication, and graphical data visualization.

By integrating hardware and software, the project provides a foundation for exploring instrumentation, environmental data collection, and more advanced monitoring systems.

---

**Project Category:** Embedded Systems / Instrumentation / Environmental Monitoring

**Microcontroller:** Arduino UNO R3

**Programming Languages:** C++ (Arduino), Java (Processing)

**Status:** Functional Prototype


