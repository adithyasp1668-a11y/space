
#include <Arduino.h>
#include <Wire.h>
#include <Adafruit_BMP280.h>
#include <ESP32Servo.h>
#include <math.h>
#include <ctype.h>

// -------- PINS --------
const uint8_t PIEZO_PINS[4] = {34, 35, 32, 33};

const int SDA_PIN = 21;
const int SCL_PIN = 22;

const int SERVO1_PIN = 18;  // SG90
const int SERVO2_PIN = 19;  // MG965

// -------- SETTINGS --------
const uint16_t PIEZO_THRESHOLD = 450;
const uint32_t SCAN_WINDOW_US = 10000;
const uint32_t IMPACT_COOLDOWN_MS = 500;

const int HOME_ANGLE = 0;
const int ACTION_ANGLE = 90;

// -------- OBJECTS --------
Adafruit_BMP280 bmp1;
Adafruit_BMP280 bmp2;

Servo isolationServo;
Servo sealingServo;

bool bmp1Available = false;
bool bmp2Available = false;

uint32_t lastImpactMs[4] = {0, 0, 0, 0};
uint32_t lastBmpReportMs = 0;

bool damageActivated = false;

// -------- SERVO CONTROL --------
void activateDamageResponse() {

  if (damageActivated) {
    Serial.println("STATUS,ALREADY_ACTIVATED");
    return;
  }

  damageActivated = true;

  Serial.println("STATUS,CLOSING_COMPARTMENT");

  isolationServo.write(90);
  delay(1200);

  Serial.println("STATUS,ACTIVATING_SEAL");

  sealingServo.write(90);
  delay(1200);

  Serial.println("STATUS,DAMAGE_RESPONSE_COMPLETE");
}

void resetDamageResponse() {

  sealingServo.write(0);
  delay(700);

  isolationServo.write(0);

  damageActivated = false;

  Serial.println("STATUS,SYSTEM_RESET");
}

// -------- SERIAL COMMANDS --------
void handleSerialCommands() {

  while (Serial.available() > 0) {

    char command = toupper((unsigned char)Serial.read());

    if (command == 'A') {
      activateDamageResponse();
    }
    else if (command == 'R' || command == 'H') {
      resetDamageResponse();
    }
    else if (command == '\n' || command == '\r' ||
             command == ' ' || command == '\t') {
      // Ignore whitespace
    }
    else {
      Serial.printf("STATUS,UNKNOWN_COMMAND,%c\n", command);
    }
  }
}

// -------- PIEZO DETECTION --------
void scanPiezoSensors() {

  uint16_t peaks[4] = {0, 0, 0, 0};
  uint32_t startTime = micros();

  while ((uint32_t)(micros() - startTime) < SCAN_WINDOW_US) {
    for (int i = 0; i < 4; i++) {
      uint16_t value = analogRead(PIEZO_PINS[i]);
      if (value > peaks[i]) {
        peaks[i] = value;
      }
    }
  }

  uint32_t now = millis();

  for (int i = 0; i < 4; i++) {
    if (peaks[i] >= PIEZO_THRESHOLD &&
        now - lastImpactMs[i] >= IMPACT_COOLDOWN_MS) {

      lastImpactMs[i] = now;

      Serial.printf("IMPACT,SENSOR_%d,PEAK_%u\n",
                    i + 1, peaks[i]);
    }
  }
}

// -------- BMP280 MONITORING --------
void reportBMP() {

  if (millis() - lastBmpReportMs < 1000) return;

  lastBmpReportMs = millis();

  if (bmp1Available && bmp2Available) {

    float p1 = bmp1.readPressure() / 100.0;
    float t1 = bmp1.readTemperature();

    float p2 = bmp2.readPressure() / 100.0;
    float t2 = bmp2.readTemperature();

    Serial.printf("BMP_DATA,%lu,%.2f,%.2f,%.2f,%.2f\n",
                  (unsigned long)millis(),
                  p1, t1, p2, t2);
  }
}

// -------- SETUP --------
void setup() {

  Serial.begin(115200);
  delay(1000);

  Serial.println("ASTRA-SENSE X STARTING");

  analogReadResolution(12);

  for (int i = 0; i < 4; i++) {
    pinMode(PIEZO_PINS[i], INPUT);
    analogSetPinAttenuation(PIEZO_PINS[i], ADC_11db);
  }

  Wire.begin(SDA_PIN, SCL_PIN);

  bmp1Available = bmp1.begin(0x76);
  bmp2Available = bmp2.begin(0x77);

  Serial.printf("BMP1,%s\n", bmp1Available ? "OK" : "NOT_FOUND");
  Serial.printf("BMP2,%s\n", bmp2Available ? "OK" : "NOT_FOUND");

  isolationServo.setPeriodHertz(50);
  sealingServo.setPeriodHertz(50);

  isolationServo.attach(SERVO1_PIN, 500, 2400);
  sealingServo.attach(SERVO2_PIN, 500, 2400);

  isolationServo.write(0);
  sealingServo.write(0);

  delay(1000);

  Serial.println("READY,ASTRA_SENSE_X");
}

// -------- MAIN LOOP --------
void loop() {

  handleSerialCommands();
  scanPiezoSensors();
  reportBMP();
}
