# ASTRA-SENSE X
## Autonomous Damage Detection, Structural Health Monitoring and Compartment Isolation System

<p align="center">

**An Intelligent Embedded, FPGA-Assisted and Sensor-Based Spacecraft Safety Prototype**

</p>

---

## 1. Project Overview

ASTRA-SENSE X is an intelligent structural damage detection and compartment isolation prototype designed to demonstrate how spacecraft structures and enclosed environments can be monitored for physical impacts and abnormal pressure conditions.

The system combines piezoelectric impact sensors, pressure sensors, an ESP32 microcontroller, Raspberry Pi 4, PYNQ-Z2 FPGA development board and servo-based mechanical actuators.

The primary objective is to detect physical impacts, monitor pressure variations, process sensor information and initiate an automated response through servo motors.

The prototype uses four piezoelectric sensors to detect physical impacts and two BMP280 sensors to monitor pressure and temperature. Sensor readings are collected by the ESP32 and can be transferred to a Raspberry Pi for logging, processing and visualization.

A PYNQ-Z2 FPGA development board is included for experimenting with parallel sensor processing and hardware-based damage detection logic.

When an impact is detected by any one of the four piezoelectric sensors, the ESP32 can activate two servo motors simultaneously. Both servos rotate to 90 degrees, demonstrating the proposed isolation and sealing mechanism.

ASTRA-SENSE X aims to demonstrate an integrated approach to structural health monitoring, automated damage response and intelligent spacecraft safety systems.

---

## 2. Problem Statement

Spacecraft and space habitats operate in environments where structural damage, external impacts and pressure abnormalities can create serious safety risks.

Small impacts, structural cracks or compartment pressure changes may affect the integrity of a spacecraft.

Traditional inspection methods may not provide continuous real-time monitoring or an immediate automated response.

Therefore, an intelligent monitoring system is required to:

- Continuously monitor structural conditions.
- Detect abnormal physical impacts.
- Monitor pressure variations.
- Identify potential damage conditions.
- Process sensor information in real time.
- Generate alerts when abnormal conditions occur.
- Demonstrate an automatic isolation and sealing response.

ASTRA-SENSE X addresses these challenges through a combination of sensors, embedded processing, FPGA experimentation and mechanical actuation.

---

## 3. Proposed Solution

ASTRA-SENSE X uses a distributed sensor-based architecture.

The system consists of the following major subsystems:

1. **Impact Detection Subsystem:** Four piezoelectric sensors detect physical impacts.
2. **Pressure Monitoring Subsystem:** Two BMP280 sensors monitor pressure and temperature.
3. **Embedded Control Subsystem:** ESP32 collects sensor readings and controls the servo motors.
4. **Processing and Monitoring Subsystem:** Raspberry Pi 4 receives sensor data, performs processing, stores measurements and supports dashboard visualization.
5. **FPGA Processing Subsystem:** PYNQ-Z2 is used for experimenting with parallel sensor-processing logic.
6. **Mechanical Response Subsystem:** Two servo motors demonstrate isolation and sealing operations.
7. **Data Logging Subsystem:** Sensor measurements and detected events can be recorded for analysis.

The subsystems work together to demonstrate an intelligent damage monitoring and response architecture.

---

## 4. Project Objectives

The main objectives are:

- Develop a sensor-based structural damage detection prototype.
- Detect physical impacts using four piezoelectric sensors.
- Monitor pressure and temperature using BMP280 sensors.
- Collect sensor information using ESP32.
- Transfer sensor information to Raspberry Pi for processing and monitoring.
- Experiment with parallel sensor processing using PYNQ-Z2 FPGA.
- Implement an automatic servo activation mechanism.
- Demonstrate two mechanical response operations.
- Record sensor measurements for future analysis.
- Develop a foundation for AI-assisted damage classification.

---

## 5. System Architecture

The overall system architecture consists of multiple interconnected subsystems.

### High-Level Architecture

```text
             SPACECRAFT STRUCTURE
                      |
          ---------------------------
          |                         |
     PIEZO SENSORS              BMP280 SENSORS
       4 CHANNELS                2 CHANNELS
          |                         |
          ---------------------------
                      |
                    ESP32
                      |
          ---------------------------
          |                         |
     SERVO CONTROL             SENSOR DATA
          |                         |
     -------------             RASPBERRY PI 4
     |           |                  |
  SERVO 1     SERVO 2           DATA PROCESSING
  SG90        MG90S                  |
     |           |              DATA LOGGING
  ISOLATION   SEALING                |
  DEMO        DEMO              DASHBOARD
                                     
                 PYNQ-Z2 FPGA
                       |
             PARALLEL PROCESSING
               EXPERIMENTATION
```

### Architecture Explanation

**ESP32:**

The ESP32 is the primary sensor acquisition and actuator control unit. It reads piezoelectric sensor signals, monitors the connected sensors and controls the servo motors.

**Raspberry Pi 4:**

The Raspberry Pi acts as the processing and monitoring platform. It supports serial communication, sensor data logging, analysis scripts and a Streamlit-based dashboard.

**PYNQ-Z2 FPGA:**

The FPGA subsystem is intended for parallel processing of multiple sensor or damage-zone signals. It provides a platform for experimenting with hardware-based processing.

**Servo Motors:**

Two servo motors provide the physical response demonstration. One represents the isolation mechanism, while the other represents the sealing mechanism.

---

## 6. Hardware Components

| Sl. No. | Component | Quantity | Purpose |
|---|---|---:|---|
| 1 | ESP32 Development Board | 1 | Sensor acquisition and actuator control |
| 2 | Raspberry Pi 4 Model B (4GB) | 1 | Processing, monitoring and logging |
| 3 | PYNQ-Z2 FPGA Board | 1 | Parallel processing experiments |
| 4 | Piezoelectric Sensors | 4 | Physical impact detection |
| 5 | BMP280 Sensors | 2 | Pressure and temperature monitoring |
| 6 | SG90 Servo Motor | 1 | Isolation mechanism demonstration |
| 7 | MG90S Servo Motor | 1 | Sealing mechanism demonstration |
| 8 | Buzzer | 1 | Audible alerts |
| 9 | LEDs | As required | Visual status indication |
| 10 | Resistors | As required | Sensor interfacing and signal conditioning |
| 11 | Capacitors | As required | Signal conditioning |
| 12 | Breadboard | As required | Circuit prototyping |
| 13 | Jumper Wires | As required | Electrical connections |
| 14 | External 5V Supply | 1 | Servo motor power |
| 15 | USB Cable | As required | Programming and communication |

Additional circuit components include an LM358 operational amplifier, 1N4007 diode and supporting passive components for prototyping and signal conditioning.

---

## 7. Sensor Subsystems

### 7.1 Piezoelectric Impact Detection

The system uses four piezoelectric sensors.

Piezoelectric sensors generate an electrical signal when mechanical stress, vibration or impact is applied to their sensing element.

The ESP32 reads the sensor output through its analog-to-digital converter.

The four sensors are monitored independently.

When the reading from any one sensor exceeds the configured detection threshold, the system identifies an impact event.

The impact detection subsystem is intended to demonstrate:

- Physical impact detection.
- Multi-point structural monitoring.
- Individual sensor monitoring.
- Impact event identification.
- Automatic mechanical response activation.

**Sensor configuration:**

| Sensor | ESP32 GPIO |
|---|---:|
| Piezo Sensor 1 | GPIO 34 |
| Piezo Sensor 2 | GPIO 35 |
| Piezo Sensor 3 | GPIO 32 |
| Piezo Sensor 4 | GPIO 33 |

**Important electrical consideration:**

Piezoelectric elements can produce voltage spikes that exceed the ESP32 ADC input limit. Appropriate voltage protection and signal conditioning must be provided before connecting the sensors to the ESP32.

The sensor threshold must be calibrated according to the actual sensor readings and mechanical mounting arrangement.

### 7.2 BMP280 Pressure Monitoring

The project uses two BMP280 sensors for pressure and temperature monitoring.

The BMP280 is a digital environmental sensor that communicates through I2C.

The sensors can be used to monitor:

- Pressure variations.
- Temperature variations.
- Changes in environmental conditions.
- Differences between two monitored locations.

The two sensors are intended to support comparison between different monitored regions or compartments.

**I2C configuration:**

| Connection | ESP32 GPIO |
|---|---:|
| SDA | GPIO 21 |
| SCL | GPIO 22 |
| Sensor 1 address | 0x76 |
| Sensor 2 address | 0x77 |

The actual I2C addresses depend on the sensor module configuration.

**Pressure monitoring concept:**

```text
BMP280 SENSOR 1
       |
       |
  PRESSURE 1

BMP280 SENSOR 2
       |
       |
  PRESSURE 2

       |
       v

COMPARE PRESSURE READINGS
       |
       v

IDENTIFY PRESSURE VARIATION
```

A calibrated pressure comparison and suitable thresholds are required before treating a pressure variation as a confirmed leak.

---

## 8. ESP32 Embedded Control System

The ESP32 is responsible for sensor acquisition and direct actuator control.

### Main responsibilities

- Read four piezoelectric sensors.
- Acquire analog sensor readings.
- Monitor impact detection thresholds.
- Read or communicate environmental sensor information where configured.
- Control two servo motors.
- Generate serial output.
- Communicate with the Raspberry Pi.

### Piezoelectric Sensor Monitoring

The ESP32 continuously reads the four piezoelectric sensor channels.

The readings are compared with a predefined threshold.

Conceptually:

```text
READ PIEZO SENSOR 1
READ PIEZO SENSOR 2
READ PIEZO SENSOR 3
READ PIEZO SENSOR 4

          |
          v

COMPARE SENSOR VALUES
          |
          v

ANY SENSOR ABOVE THRESHOLD?
          |
      -----------
      |         |
     YES        NO
      |         |
      v         v
  DAMAGE      CONTINUE
  DETECTED    MONITORING
      |
      v
ACTIVATE BOTH SERVOS
```

### Servo Activation Logic

The prototype uses two servo motors.

| Servo | ESP32 GPIO | Demonstration role |
|---|---:|---|
| SG90 | GPIO 18 | Isolation mechanism |
| MG90S | GPIO 19 | Sealing mechanism |

When an impact is detected by any one of the four piezoelectric sensors:

- The ESP32 identifies the triggering sensor.
- The damage detection event is recorded in the Serial Monitor.
- Servo 1 rotates to 90 degrees.
- Servo 2 rotates to 90 degrees.
- Both servos remain in their activated positions until the system is reset.

**Activation condition:**

```cpp
if (piezo1 > threshold ||
    piezo2 > threshold ||
    piezo3 > threshold ||
    piezo4 > threshold) {

    servo1.write(90);
    servo2.write(90);
}
```

This is the demonstration control logic. The actual detection threshold must be calibrated using measured sensor readings.

### Servo Power Connections

Servo motors require an appropriate external regulated power supply.

| Servo Wire | Connection |
|---|---|
| Red | External regulated 5V |
| Brown/Black | External GND |
| Orange/Yellow | ESP32 signal GPIO |

Both servo grounds must share a common ground with the ESP32.

The servo motors must not be powered directly from the ESP32 3.3V output.

---

## 9. Raspberry Pi 4 Processing System

The Raspberry Pi 4 Model B with 4GB RAM is used as the data processing and monitoring platform.

It supports Python-based processing, serial communication, sensor data analysis and visualization.

### Main Responsibilities

- Receive serial data from the ESP32.
- Read sensor messages.
- Record sensor measurements.
- Store data in CSV files.
- Process and analyze impact information.
- Analyze piezoelectric sensor readings.
- Monitor pressure sensor information.
- Generate analysis reports.
- Display data through a dashboard.

### Development Environment

The Raspberry Pi uses Python for data processing.

Important Python libraries include:

| Library | Purpose |
|---|---|
| pyserial | Serial communication |
| pandas | Data processing |
| numpy | Numerical operations |
| matplotlib | Data visualization |
| streamlit | Interactive dashboard |
| plotly | Interactive charts |
| pydeck | Geographical and spatial visualization support |
| Adafruit CircuitPython BMP280 | BMP280 sensor interfacing |

### Raspberry Pi Project Scripts

The project contains multiple scripts for different processing and monitoring tasks.

| Script | Purpose |
|---|---|
| `receive_data.py` | Receives serial data |
| `data_logger.py` | Records sensor information |
| `process_data.py` | Processes collected sensor data |
| `analyze_piezo.py` | Analyzes piezoelectric readings |
| `analyze_impacts.py` | Analyzes impact events |
| `analyze_baseline.py` | Analyzes baseline measurements |
| `collect_impact.py` | Supports impact data collection |
| `collect_normal.py` | Supports normal-condition data collection |
| `build_impact_dataset.py` | Builds an impact dataset |
| `balance_impact_dataset.py` | Supports dataset balancing |
| `summarize_impact_dataset.py` | Summarizes impact data |
| `compare_sensor_data.py` | Compares sensor measurements |
| `merge_sensor_data.py` | Merges sensor datasets |
| `plot_impact_data.py` | Plots impact data |
| `pressure_monitor.py` | Supports pressure monitoring |
| `pressure_baseline.py` | Supports pressure baseline analysis |
| `servo_controller.py` | Servo control functionality |
| `integrated_controller.py` | Integrates monitoring and control functions |
| `combined_controller.py` | Combined control functionality |
| `damage_decision.py` | Damage decision logic |
| `dashboard.py` | Streamlit monitoring dashboard |

The availability of a script does not necessarily mean every subsystem has been fully integrated or validated on the physical prototype.

---

## 10. Data Logging and Storage

Data logging is important for understanding sensor behaviour and evaluating the system.

The Raspberry Pi project includes CSV-based data storage.

The main sensor logging file is:

```text
data/astra_sensor_data.csv
```

The integrated controller also uses:

```text
data/astra_sense_log.csv
```

These files support recording and analysis of sensor events.

### Data Logging Objectives

- Store sensor readings.
- Maintain event timestamps.
- Record impact-related information.
- Support pressure monitoring.
- Compare normal and abnormal measurements.
- Support future machine learning development.
- Provide historical data for analysis.

### Example Data Structure

The following is an illustrative data format, not a claim that every field is currently present in the CSV files.

| Timestamp | Piezo 1 | Piezo 2 | Piezo 3 | Piezo 4 | Pressure 1 | Pressure 2 | Event |
|---|---:|---:|---:|---:|---:|---:|---|
| Example 1 | 120 | 110 | 105 | 115 | P1 | P2 | Normal |
| Example 2 | 1800 | 130 | 120 | 115 | P1 | P2 | Impact |
| Example 3 | 115 | 1600 | 110 | 125 | P1 | P2 | Impact |

The pressure values should be populated using actual sensor measurements.

---

## 11. Streamlit Monitoring Dashboard

A Streamlit-based dashboard is included in the Raspberry Pi software project.

The dashboard is intended to provide a visual representation of sensor readings and system activity.

### Dashboard Objectives

- Display sensor information.
- Monitor pressure readings.
- Visualize piezoelectric sensor activity.
- Display collected data.
- Support analysis of impact events.
- Provide an interface for monitoring the prototype.

### Dashboard Technologies

- Python
- Streamlit
- Pandas
- Plotly
- PyDeck

The dashboard depends on the availability of valid sensor data and the corresponding processing scripts.

---

## 12. PYNQ-Z2 FPGA Processing Subsystem

The project includes a PYNQ-Z2 FPGA development board.

The purpose of this subsystem is to experiment with hardware-based parallel processing of sensor and damage-zone signals.

The FPGA provides programmable logic that can be used to implement multiple processing operations in parallel.

### FPGA Development

The FPGA project uses Verilog/SystemVerilog and the Vivado development environment.

The project includes a SystemVerilog module:

```text
parallel_sensor_processor.sv
```

The module is designed around the following signals:

| Signal | Description |
|---|---|
| `clk` | Clock input |
| `resetn` | Active-low reset |
| `zone_in[3:0]` | Four zone input signals |
| `zone_broken[3:0]` | Four zone damage-status outputs |
| `any_damage` | Combined damage indication |

### FPGA Processing Concept

```text
ZONE 1 INPUT ----\
ZONE 2 INPUT -----\
ZONE 3 INPUT ------> FPGA PROCESSING
ZONE 4 INPUT -----/         |
                            |
                  PARALLEL DAMAGE
                     EVALUATION
                            |
                  -----------------
                  |               |
             ZONE STATUS       ANY DAMAGE
```

### FPGA Objectives

- Experiment with parallel damage-zone monitoring.
- Evaluate multiple digital inputs.
- Generate zone-level status outputs.
- Generate a combined damage indication.
- Explore hardware-based response processing.

The FPGA subsystem is a development and integration component. Its physical pin assignments, bitstream generation, hardware interface and complete end-to-end operation must be validated before claiming full FPGA integration.

---

## 13. Copper-Wire Continuity Grid

The project also includes a copper-wire continuity monitoring concept for multiple structural zones.

The idea is to represent separate monitored structural paths using copper tracks.

If a copper track becomes disconnected, the corresponding GPIO input changes state.

### Four-Zone Configuration

| Zone | ESP32 GPIO |
|---|---:|
| Zone 1 | GPIO 25 |
| Zone 2 | GPIO 26 |
| Zone 3 | GPIO 27 |
| Zone 4 | GPIO 14 |

### Working Principle

Each zone is connected through a pull-up arrangement.

Conceptually:

```text
3.3V
 |
10K RESISTOR
 |
GPIO INPUT
 |
COPPER TRACK
 |
GND
```

When the copper track is intact, the input reads LOW.

When the copper track is broken, the pull-up resistor causes the input to read HIGH.

### Example Serial Output

```text
ASTRA-SENSE X - Copper Grid Test

GRID,ZONE_1,INTACT
GRID,ZONE_2,INTACT
GRID,ZONE_3,INTACT
GRID,ZONE_4,INTACT
```

This subsystem demonstrates how continuity monitoring can be used to identify changes in individual structural zones.

---

## 14. Overall Working Principle

The complete system can be understood through the following operational stages.

### Stage 1: System Initialization

- ESP32 starts.
- Piezoelectric sensors are initialized.
- Servo motors are initialized.
- Pressure monitoring hardware is initialized where configured.
- Raspberry Pi processing environment starts.
- FPGA processing experiments can be initialized independently.

### Stage 2: Continuous Monitoring

- Four piezoelectric sensors are monitored.
- Two BMP280 sensors provide pressure and temperature measurements.
- Structural continuity zones can be monitored.
- Sensor readings can be transmitted and recorded.

### Stage 3: Impact Detection

When a physical impact occurs:

- The piezoelectric element generates an electrical signal.
- ESP32 reads the signal.
- The reading is compared against a configured threshold.
- An impact event is identified when the threshold condition is satisfied.

### Stage 4: Automated Response

When an impact is detected:

- The ESP32 activates Servo 1.
- The ESP32 activates Servo 2.
- Both servos rotate to 90 degrees.
- The servo positions represent the isolation and sealing mechanism.

### Stage 5: Monitoring and Analysis

- Sensor data is transferred to the Raspberry Pi when communication is configured.
- Data can be recorded in CSV files.
- Python scripts can analyze the collected measurements.
- The dashboard can display available sensor information.

### Stage 6: Future Intelligent Processing

Future versions can integrate machine learning and FPGA-based processing to improve damage identification and response decisions.

---

## 15. Software and Development Tools

| Tool / Technology | Application |
|---|---|
| Arduino IDE | ESP32 firmware development |
| C/C++ | Embedded programming |
| Python | Data processing and analysis |
| Raspberry Pi OS / Ubuntu | Raspberry Pi environment |
| Visual Studio Code | Software development |
| Vivado | FPGA design and implementation |
| Verilog/SystemVerilog | FPGA hardware description |
| Streamlit | Monitoring dashboard |
| Git | Version control |
| GitHub | Source code management |
| Serial Monitor | Sensor and communication debugging |
| PuTTY / SSH | Raspberry Pi remote access |

---

## 16. Repository Structure

The GitHub repository is organized into three major development areas.

```text
ASTRA-SENSE-X/
│
├── Arduino/
│   ├── ASTRA_SENSE_X_ESP32__1_.ino
│   └── ASTRA_SENSE_X_ESP32__2_.ino
│
├── RaspberryPi/
│   └── ASTRA_SENSE_X/
│       ├── data/
│       │   ├── astra_sensor_data.csv
│       │   ├── astra_sense_log.csv
│       │   └── other collected datasets
│       │
│       ├── scripts/
│       │   └── project Python scripts
│       │
│       ├── dashboard.py
│       ├── receive_data.py
│       ├── integrated_controller.py
│       ├── combined_controller.py
│       ├── servo_controller.py
│       ├── damage_decision.py
│       ├── process_data.py
│       └── requirements.txt
│
├── Vivado/
│   └── ASTRA_SENSE_X_FPGA/
│       ├── ASTRA_SENSE_X_FPGA.xpr
│       ├── ASTRA_SENSE_X_FPGA.srcs/
│       └── .gitignore
│
└── README.md
```

The exact file list may evolve as the project develops.

Generated Vivado build folders, virtual environments, temporary logs and large generated files should generally be excluded from version control unless they are specifically required.

---

## 17. Installation and Setup

### 17.1 ESP32 Setup

1. Install Arduino IDE.
2. Install the ESP32 board package.
3. Install the ESP32Servo library.
4. Connect the ESP32 through USB.
5. Select the correct ESP32 board.
6. Select the correct COM port.
7. Upload the firmware.
8. Open Serial Monitor at 115200 baud.
9. Verify sensor readings and servo operation.

### 17.2 Raspberry Pi Setup

Update the Raspberry Pi:

```bash
sudo apt update
sudo apt upgrade -y
```

Install Python and virtual environment support:

```bash
sudo apt install python3 python3-pip python3-venv -y
```

Navigate to the project:

```bash
cd ~/ASTRA_SENSE_X
```

Create a virtual environment:

```bash
python3 -m venv dashboard_env
```

Activate it:

```bash
source dashboard_env/bin/activate
```

Install dependencies:

```bash
pip install --upgrade pip
pip install -r requirements.txt
```

### 17.3 Serial Communication

The Raspberry Pi serial receiver is configured to use:

```text
Device: /dev/ttyUSB0
Baud rate: 115200
```

Check the connected serial device:

```bash
ls /dev/ttyUSB*
```

Run the serial receiver:

```bash
python3 receive_data.py
```

The actual device path may change depending on the USB connection and operating system.

### 17.4 Running the Dashboard

Activate the virtual environment:

```bash
source dashboard_env/bin/activate
```

Run:

```bash
streamlit run dashboard.py
```

Open the dashboard using the local URL displayed by Streamlit.

### 17.5 Vivado FPGA Setup

1. Install Xilinx Vivado.
2. Open the project file:

```text
Vivado/ASTRA_SENSE_X_FPGA/ASTRA_SENSE_X_FPGA.xpr
```

3. Verify the target FPGA device.
4. Review the SystemVerilog source files.
5. Review the simulation testbench.
6. Verify the XDC pin constraints.
7. Run behavioral simulation.
8. Run synthesis.
9. Run implementation.
10. Generate the bitstream after resolving all design and constraint errors.
11. Validate the design on the PYNQ-Z2 board.

Physical FPGA pin assignments must match the actual PYNQ-Z2 board constraints.

---

## 18. Testing and Validation

The prototype should be evaluated through individual subsystem tests and integrated system tests.

### Test 1: Piezoelectric Sensor Test

**Objective:** Verify that all four piezoelectric sensors produce readings.

Procedure:

1. Connect all four sensors.
2. Open ESP32 Serial Monitor.
3. Observe the baseline readings.
4. Tap each sensor separately.
5. Record the peak readings.
6. Adjust the detection threshold.

Expected result:

The corresponding sensor reading should change when that sensor is tapped.

### Test 2: Servo Motor Test

**Objective:** Verify the two servo motors independently.

Procedure:

1. Connect the SG90 servo.
2. Test its movement.
3. Connect the MG90S servo.
4. Test its movement.
5. Verify external power and common ground.
6. Confirm that both motors can reach the required angle.

### Test 3: Integrated Impact Response Test

**Objective:** Verify that any one piezoelectric sensor can activate both servos.

Procedure:

1. Start the ESP32.
2. Verify that both servos are initially at 0 degrees.
3. Tap Piezo Sensor 1.
4. Verify both servo positions.
5. Reset the ESP32.
6. Repeat with Piezo Sensors 2, 3 and 4.

Expected result:

Both servo motors rotate to 90 degrees when any one sensor crosses the configured detection threshold.

### Test 4: BMP280 Pressure Monitoring

**Objective:** Verify both pressure sensor readings.

Procedure:

1. Connect both BMP280 modules.
2. Verify I2C addresses.
3. Read pressure and temperature from both sensors.
4. Compare their measurements.
5. Record the results.

### Test 5: Copper Grid Test

**Objective:** Verify individual zone continuity monitoring.

Procedure:

1. Connect the four copper tracks.
2. Verify the intact state.
3. Disconnect one track.
4. Verify that its corresponding zone changes state.
5. Repeat for all zones.

### Test 6: Raspberry Pi Data Logging

**Objective:** Verify serial data collection and CSV logging.

Procedure:

1. Connect the ESP32 to Raspberry Pi.
2. Verify the serial device.
3. Run the receiving script.
4. Generate sensor events.
5. Check the output CSV file.
6. Verify that records are being stored.

### Test 7: FPGA Simulation

**Objective:** Verify the parallel sensor-processing module.

Procedure:

1. Open the Vivado project.
2. Run behavioral simulation.
3. Apply different zone input combinations.
4. Verify the `zone_broken` outputs.
5. Verify the `any_damage` output.

Hardware validation should be performed separately after successful synthesis, implementation and bitstream generation.

---

## 19. Safety and Design Considerations

The prototype is designed for demonstration and research purposes.

The following electrical and mechanical considerations are important.

### Piezoelectric Sensor Protection

Piezoelectric sensors can produce high transient voltages.

Use suitable voltage-clamping, current-limiting and signal-conditioning circuitry before connecting them to ESP32 ADC inputs.

### Servo Power

Two servos can draw significant current, particularly during movement or under mechanical load.

Use a regulated external 5V supply with sufficient current capacity.

Connect the supply ground to ESP32 ground.

### Electrical Connections

- Verify all connections before powering the circuit.
- Avoid short circuits.
- Use correct voltage levels.
- Do not apply 5V directly to ESP32 GPIO pins.
- Check sensor polarity and wiring.
- Disconnect power before changing wiring.

### Mechanical Safety

- Avoid forcing the servo shaft manually while powered.
- Ensure the servo horn does not collide with the prototype structure.
- Do not overload the servo motor.
- Keep moving parts clear of wires and other components.

### Spacecraft Safety Limitation

This is a laboratory prototype, not a flight-qualified spacecraft safety system.

The servo movement demonstrates a proposed isolation and sealing response. It does not establish actual pressure containment, airtight sealing, spacecraft certification or autonomous flight readiness.

---

## 20. Current Prototype Capabilities

The project is organized around the following development capabilities.

| Subsystem | Capability |
|---|---|
| Four piezoelectric sensors | Impact sensing |
| Two BMP280 sensors | Pressure and temperature monitoring |
| ESP32 | Sensor acquisition and actuator control |
| Two servo motors | Isolation and sealing demonstration |
| Raspberry Pi 4 | Data processing and logging platform |
| Streamlit | Monitoring dashboard software |
| PYNQ-Z2 | FPGA parallel-processing experiments |
| Copper continuity grid | Four-zone continuity monitoring |
| Python scripts | Data analysis and processing |

The actual integration and validation status of each subsystem should be updated as hardware tests are completed.

---

## 21. Limitations

The current prototype has several limitations:

1. Piezoelectric impact detection depends on sensor placement and threshold calibration.
2. A piezoelectric impact signal alone does not identify the exact type or severity of structural damage.
3. BMP280 pressure measurements require controlled test conditions and suitable pressure comparison logic.
4. Servo movement is a demonstration of isolation and sealing rather than a verified physical sealing operation.
5. Machine-learning-based damage classification requires a sufficiently representative and validated dataset.
6. FPGA integration requires correct pin constraints, hardware interfaces and physical validation.
7. The system requires further testing before it can be considered a reliable autonomous safety solution.

---

## 22. Future Enhancements

The following improvements are planned for future development.

### Artificial Intelligence Integration

- Develop machine-learning models for damage classification.
- Distinguish between normal vibration and impact events.
- Estimate impact severity.
- Analyze historical sensor data.
- Improve false-trigger reduction.

### Advanced Structural Monitoring

- Expand the number of monitored structural zones.
- Improve continuity-based damage identification.
- Integrate additional environmental sensors.
- Develop pressure-loss detection algorithms.

### FPGA Optimization

- Implement parallel processing for multiple sensor channels.
- Optimize processing latency.
- Integrate FPGA outputs with the embedded control system.
- Validate real-time hardware operation.

### Mechanical Improvements

- Develop a physical compartment isolation mechanism.
- Design a more reliable sealing assembly.
- Integrate position feedback.
- Test the response under mechanical loads.

### Communication Improvements

- Develop robust ESP32-to-Raspberry Pi communication.
- Add wireless monitoring.
- Improve fault and event reporting.
- Support remote system monitoring.

### Autonomous Response

- Develop intelligent response decisions.
- Integrate sensor fusion.
- Add automatic event classification.
- Develop a more advanced autonomous damage-management architecture.

---

## 23. Applications

Potential application areas include:

- Spacecraft structural health monitoring.
- Satellite structural monitoring.
- Space habitat safety systems.
- Pressure compartment monitoring.
- Industrial structural monitoring.
- Smart building damage monitoring.
- Automated safety and isolation systems.
- Research in embedded sensing and FPGA processing.

---

## 24. Project Significance

ASTRA-SENSE X demonstrates the integration of multiple engineering disciplines:

- Embedded systems.
- Sensor interfacing.
- Digital signal acquisition.
- FPGA-based hardware processing.
- Python data processing.
- Real-time monitoring.
- Mechanical actuation.
- Structural health monitoring.

The project provides practical experience in integrating hardware and software components into a unified monitoring and response prototype.

It also provides a foundation for future research into intelligent autonomous spacecraft safety systems.

---

## 25. Conclusion

ASTRA-SENSE X is a sensor-based autonomous damage detection and compartment isolation prototype that combines piezoelectric sensors, pressure monitoring, embedded processing, FPGA experimentation and servo-based actuation.

The system is designed to monitor structural impacts and pressure conditions, process sensor information and demonstrate an automated response.

Four piezoelectric sensors provide multi-point impact monitoring, while two BMP280 sensors support pressure and temperature monitoring.

The ESP32 acts as the main embedded control unit, the Raspberry Pi 4 provides data processing and monitoring capabilities, and the PYNQ-Z2 FPGA provides a platform for parallel processing experiments.

When an impact is detected, two servo motors demonstrate the proposed isolation and sealing response by moving to 90 degrees.

The project represents an important step towards developing intelligent, sensor-driven and autonomous spacecraft structural safety systems.

---

## 26. Team

**Project Name:** ASTRA-SENSE X

**Project Domain:** Space Technology | Embedded Systems | FPGA | IoT | Structural Health Monitoring

**Team:** Project Development Team

---

## 27. Repository

GitHub Repository:

https://github.com/adithyasp1668-a11y/space

---

## 28. Keywords

`ASTRA-SENSE-X` `Space-Technology` `Damage-Detection` `Structural-Health-Monitoring` `Piezoelectric-Sensors` `BMP280` `ESP32` `Raspberry-Pi-4` `PYNQ-Z2` `FPGA` `SystemVerilog` `Servo-Motors` `IoT` `Embedded-Systems` `Pressure-Monitoring` `Autonomous-Systems` `Compartment-Isolation` `Data-Logging` `Streamlit` `Python`

---



**ASTRA-SENSE X**

*Detect Damage. Monitor Conditions. Initiate Response.*
