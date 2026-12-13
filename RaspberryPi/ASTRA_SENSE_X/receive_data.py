
import serial
import csv
import os
from datetime import datetime

# Change this if your ESP32 appears as ttyUSB0
PORT = "/dev/ttyUSB0"
BAUD_RATE = 115200

os.makedirs("data", exist_ok=True)

filename = "data/astra_sensor_data.csv"

print("ASTRA-SENSE X - Raspberry Pi Receiver")
print("Connecting to ESP32...")

try:
    esp32 = serial.Serial(PORT, BAUD_RATE, timeout=1)

    # Allow ESP32 serial connection to initialize
    import time
    time.sleep(2)

    print("ESP32 connected successfully!")
    print("Receiving sensor data...")
    print("Press CTRL+C to stop.")

    with open(filename, "a", newline="") as file:
        writer = csv.writer(file)

        if os.path.getsize(filename) == 0:
            writer.writerow([
                "PC_Timestamp",
                "Data_Type",
                "ESP32_Data"
            ])

        while True:
            line = esp32.readline().decode(
                "utf-8", errors="replace"
            ).strip()

            if line:
                timestamp = datetime.now().isoformat(
                    timespec="milliseconds"
                )

                print(line)

                if line.startswith("IMPACT,"):
                    data_type = "IMPACT"

                elif line.startswith("BMP_DATA,"):
                    data_type = "PRESSURE"

                elif line.startswith("PIEZO_PEAKS,"):
                    data_type = "PIEZO"

                elif line.startswith("SERVO,"):
                    data_type = "SERVO"

                else:
                    data_type = "STATUS"

                writer.writerow([
                    timestamp,
                    data_type,
                    line
                ])

                file.flush()

except KeyboardInterrupt:
    print("\nData collection stopped.")

except serial.SerialException as error:
    print("Serial connection error:", error)

finally:
    if 'esp32' in locals() and esp32.is_open:
        esp32.close()

    print("Receiver closed.")
