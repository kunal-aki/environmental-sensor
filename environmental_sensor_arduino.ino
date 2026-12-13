#include "DHT.h"

// -------------------------------
// SENSOR CONFIGURATION
// -------------------------------

#define DHTPIN 2
#define DHTTYPE DHT11
#define LIGHT_PIN A0

DHT dht(DHTPIN, DHTTYPE);

// -------------------------------
// SETUP
// -------------------------------

void setup() {

  // Start serial communication
  Serial.begin(9600);

  // Start DHT11 sensor
  dht.begin();

  delay(2000);

  Serial.println("Environmental Monitoring Station Ready");
}

// -------------------------------
// MAIN LOOP
// -------------------------------

void loop() {

  // Read temperature in Celsius
  float temperature = dht.readTemperature();

  // Read relative humidity
  float humidity = dht.readHumidity();

  // Read light sensor
  int lightLevel = analogRead(LIGHT_PIN);

  // Check sensor readings
  if (isnan(temperature) || isnan(humidity)) {

    Serial.println("ERROR");

  } else {

    // Send readings to Processing
    // Format: DATA,temperature,humidity,light

    Serial.print("DATA,");
    Serial.print(temperature);
    Serial.print(",");
    Serial.print(humidity);
    Serial.print(",");
    Serial.println(lightLevel);

  }

  // Wait 2 seconds before next reading
  delay(2000);
}


