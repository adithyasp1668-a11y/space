
/*
  ASTRA-SENSE X - Integrated ESP32 Firmware

  Features:
    1. Four piezoelectric impact sensors
    2. Two BMP280 pressure sensors
    3. Four-zone copper wire damage detection grid
    4. SG90 isolation servo
    5. MG90S sealing servo
    6. Serial communication with Raspberry Pi

  Serial baud rate: 115200

  Commands:
    I = Isolation servo action
    S = Sealing servo action
    A = Activate both servos
    R = Reset both servos
    H = Home both servos
    ? = Help

  Copper grid:
    GPIO 25 = Zone 1
    GPIO 26 = Zone 2
    GPIO 27 = Zone 3
    GPIO 14 = Zone 4

  Grid logic:
    LOW  = INTACT
    HIGH = BROKEN

  NOTE:
    External 10k pull-up resistor to 3.3V is
    required for each copper grid input.
*/

#include <Arduino.h>
#include <Wire.h>
#include <Adafruit_BMP280.h>
#include <ESP32Servo.h>
#include <math.h>
#include <ctype.h>

// -------------------- PIN ASSIGNMENTS --------------------

// Piezo sensors
const uint8_t PIEZO_PINS[4] = {34, 35, 32, 33};

// Copper damage grid
const uint8_t GRID_PINS[4] = {25, 26, 27, 14};

// I2C
const uint8_t I2C_SDA_PIN = 21;
const uint8_t I2C_SCL_PIN = 22;

// Servos
const uint8_t ISOLATION_SERVO_PIN = 18;
const uint8_t SEALING_SERVO_PIN = 19;

// -------------------- SENSOR SETTINGS --------------------

const uint16_t PIEZO_THRESHOLD = 450;

const uint32_t PIEZO_SCAN_WINDOW_US = 10000;
const uint32_t IMPACT_COOLDOWN_MS = 500;

const uint32_t PIEZO_REPORT_INTERVAL_MS = 1000;
const uint32_t BMP_REPORT_INTERVAL_MS = 1000;

const uint32_t GRID_DEBOUNCE_MS = 30;

// -------------------- SERVO POSITIONS --------------------

const int SERVO_HOME_ANGLE = 90;
const int ISOLATION_ACTION_ANGLE = 120;
const int SEALING_ACTION_ANGLE = 120;

// -------------------- OBJECTS --------------------

Adafruit_BMP280 bmp1;
Adafruit_BMP280 bmp2;

Servo isolationServo;
Servo sealingServo;

bool bmp1Available = false;
bool bmp2Available = false;

// -------------------- PIEZO VARIABLES --------------------

uint16_t latestPiezoPeaks[4] = {0, 0, 0, 0};

uint32_t lastImpactMs[4] = {0, 0, 0, 0};

uint32_t lastPiezoReportMs = 0;
uint32_t lastBmpReportMs = 0;

// -------------------- GRID VARIABLES --------------------

int gridStableState[4] = {-1, -1, -1, -1};
int gridCandidateState[4] = {-1, -1, -1, -1};

uint32_t gridCandidateSince[4] = {0, 0, 0, 0};

// -------------------- HELPERS --------------------

void printHelp() {
  Serial.println();
  Serial.println(F("ASTRA-SENSE X ESP32 COMMANDS"));
  Serial.println(F("I = Isolation servo action"));
  Serial.println(F("S = Sealing servo action"));
  Serial.println(F("A = Activate both servos"));
  Serial.println(F("R or H = Reset both servos"));
  Serial.println(F("? = Help"));
  Serial.println();
}

void moveIsolationServo(int angle) {
  angle = constrain(angle, 0, 180);
  isolationServo.write(angle);

  Serial.printf("SERVO,ISOLATION,%d\n", angle);
}

void moveSealingServo(int angle) {
  angle = constrain(angle, 0, 180);
  sealingServo.write(angle);

  Serial.printf("SERVO,SEALING,%d\n", angle);
}

// -------------------- SERIAL COMMANDS --------------------

void handleSerialCommands() {

  while (Serial.available() > 0) {

    char command =
      (char)toupper((unsigned char)Serial.read());

    switch (command) {

      case 'I':
        moveIsolationServo(ISOLATION_ACTION_ANGLE);
        break;

      case 'S':
        moveSealingServo(SEALING_ACTION_ANGLE);
        break;

      case 'A':
        moveIsolationServo(ISOLATION_ACTION_ANGLE);
        delay(250);
        moveSealingServo(SEALING_ACTION_ANGLE);
        break;

      case 'R':
      case 'H':
        moveIsolationServo(SERVO_HOME_ANGLE);
        moveSealingServo(SERVO_HOME_ANGLE);
        break;

      case '?':
        printHelp();
        break;

      case '\r':
      case '\n':
      case ' ':
      case '\t':
        break;

      default:
        Serial.printf(
          "Unknown command: %c\n", command
        );
        break;
    }
  }
}

// -------------------- COPPER GRID DETECTION --------------------

void reportGridState(uint8_t zone, int state) {

  Serial.printf(
    "GRID,ZONE_%u,%s\n",
    zone + 1,
    state == LOW ? "INTACT" : "BROKEN"
  );
}

void initializeGrid() {

  for (uint8_t i = 0; i < 4; i++) {

    pinMode(GRID_PINS[i], INPUT);

    int initialState = digitalRead(GRID_PINS[i]);

    gridStableState[i] = initialState;
    gridCandidateState[i] = initialState;
    gridCandidateSince[i] = millis();

    reportGridState(i, initialState);
  }
}

void scanGridSensors() {

  uint32_t now = millis();

  for (uint8_t i = 0; i < 4; i++) {

    int currentState = digitalRead(GRID_PINS[i]);

    if (currentState != gridCandidateState[i]) {

      gridCandidateState[i] = currentState;
      gridCandidateSince[i] = now;
    }

    if (
      currentState != gridStableState[i] &&
      (uint32_t)(now - gridCandidateSince[i])
        >= GRID_DEBOUNCE_MS
    ) {

      gridStableState[i] = currentState;

      reportGridState(i, currentState);
    }
  }
}

// -------------------- PIEZO DETECTION --------------------

void scanPiezoSensors() {

  uint16_t peaks[4] = {0, 0, 0, 0};

  const uint32_t startUs = micros();

  while (
    (uint32_t)(micros() - startUs)
      < PIEZO_SCAN_WINDOW_US
  ) {

    for (uint8_t i = 0; i < 4; i++) {

      uint16_t value =
        (uint16_t)analogRead(PIEZO_PINS[i]);

      if (value > peaks[i]) {
        peaks[i] = value;
      }
    }
  }

  const uint32_t nowMs = millis();

  for (uint8_t i = 0; i < 4; i++) {

    latestPiezoPeaks[i] = peaks[i];

    if (
      peaks[i] >= PIEZO_THRESHOLD &&
      (uint32_t)(nowMs - lastImpactMs[i])
        >= IMPACT_COOLDOWN_MS
    ) {

      lastImpactMs[i] = nowMs;

      Serial.printf(
        "IMPACT,SENSOR_%u,PEAK_%u\n",
        i + 1,
        peaks[i]
      );
    }
  }
}

void reportPiezoPeaks() {

  const uint32_t nowMs = millis();

  if (
    (uint32_t)(nowMs - lastPiezoReportMs)
      < PIEZO_REPORT_INTERVAL_MS
  ) {
    return;
  }

  lastPiezoReportMs = nowMs;

  Serial.printf(
    "PIEZO_PEAKS,%lu,%u,%u,%u,%u\n",
    (unsigned long)nowMs,
    latestPiezoPeaks[0],
    latestPiezoPeaks[1],
    latestPiezoPeaks[2],
    latestPiezoPeaks[3]
  );
}

// -------------------- BMP280 READINGS --------------------

void reportBmpReadings() {

  const uint32_t nowMs = millis();

  if (
    (uint32_t)(nowMs - lastBmpReportMs)
      < BMP_REPORT_INTERVAL_MS
  ) {
    return;
  }

  lastBmpReportMs = nowMs;

  if (bmp1Available && bmp2Available) {

    const float temp1C = bmp1.readTemperature();
    const float pressure1Hpa =
      bmp1.readPressure() / 100.0F;

    const float temp2C = bmp2.readTemperature();
    const float pressure2Hpa =
      bmp2.readPressure() / 100.0F;

    const float pressureDifferenceHpa =
      fabsf(pressure1Hpa - pressure2Hpa);

    Serial.printf(
      "BMP_DATA,%lu,%.2f,%.2f,%.2f,%.2f,%.2f\n",
      (unsigned long)nowMs,
      pressure1Hpa,
      temp1C,
      pressure2Hpa,
      temp2C,
      pressureDifferenceHpa
    );

  } else {

    Serial.printf(
      "BMP_STATUS,%s,%s\n",
      bmp1Available ? "BMP1_OK" :
        "BMP1_NOT_FOUND_0x76",

      bmp2Available ? "BMP2_OK" :
        "BMP2_NOT_FOUND_0x77"
    );
  }
}

// -------------------- SETUP --------------------

void setup() {

  Serial.begin(115200);
  delay(800);

  Serial.println();
  Serial.println(
    F("ASTRA-SENSE X - Integrated ESP32 Starting")
  );

  // Piezo configuration
  analogReadResolution(12);

  for (uint8_t i = 0; i < 4; i++) {

    pinMode(PIEZO_PINS[i], INPUT);

    analogSetPinAttenuation(
      PIEZO_PINS[i],
      ADC_11db
    );
  }

  // Initialize copper grid
  initializeGrid();

  // Initialize BMP280 sensors
  Wire.begin(I2C_SDA_PIN, I2C_SCL_PIN);

  bmp1Available = bmp1.begin(0x76);
  bmp2Available = bmp2.begin(0x77);

  if (bmp1Available) {

    bmp1.setSampling(
      Adafruit_BMP280::MODE_NORMAL,
      Adafruit_BMP280::SAMPLING_X2,
      Adafruit_BMP280::SAMPLING_X16,
      Adafruit_BMP280::FILTER_X16,
      Adafruit_BMP280::STANDBY_MS_500
    );

    Serial.println(F("BMP280 #1 detected at 0x76"));

  } else {

    Serial.println(F("BMP280 #1 NOT detected"));
  }

  if (bmp2Available) {

    bmp2.setSampling(
      Adafruit_BMP280::MODE_NORMAL,
      Adafruit_BMP280::SAMPLING_X2,
      Adafruit_BMP280::SAMPLING_X16,
      Adafruit_BMP280::FILTER_X16,
      Adafruit_BMP280::STANDBY_MS_500
    );

    Serial.println(F("BMP280 #2 detected at 0x77"));

  } else {

    Serial.println(F("BMP280 #2 NOT detected"));
  }

  // Servo configuration
  ESP32PWM::allocateTimer(0);
  ESP32PWM::allocateTimer(1);

  isolationServo.setPeriodHertz(50);
  sealingServo.setPeriodHertz(50);

  isolationServo.attach(
    ISOLATION_SERVO_PIN, 1000, 2000
  );

  sealingServo.attach(
    SEALING_SERVO_PIN, 1000, 2000
  );

  if (!isolationServo.attached()) {
    Serial.println(F("WARNING: Isolation servo not attached"));
  }

  if (!sealingServo.attached()) {
    Serial.println(F("WARNING: Sealing servo not attached"));
  }

  isolationServo.write(SERVO_HOME_ANGLE);
  sealingServo.write(SERVO_HOME_ANGLE);

  delay(500);

  printHelp();

  Serial.println(
    F("READY - Piezo, grid, BMP280 and servo monitoring active")
  );
}

// -------------------- MAIN LOOP --------------------

void loop() {

  handleSerialCommands();

  scanGridSensors();

  scanPiezoSensors();

  reportPiezoPeaks();

  reportBmpReadings();
}
