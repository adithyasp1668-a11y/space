import csv
import time
import serial
import os

PORT = "/dev/ttyUSB0"
BAUD = 115200
OUTPUT = "data/normal_samples.csv"

os.makedirs("data", exist_ok=True)

ser = serial.Serial(PORT, BAUD, timeout=2)
time.sleep(2)

new_file = not os.path.exists(OUTPUT)

with open(OUTPUT, "a", newline="") as file:
    writer = csv.writer(file)

    if new_file:
        writer.writerow([
            "timestamp", "piezo1", "piezo2",
            "piezo3", "piezo4",
            "pressure1", "temperature1",
            "pressure2", "temperature2",
            "pressure_diff", "label"
        ])

    piezo_data = {}
    pressure_data = {}

    print("NORMAL DATA COLLECTION STARTED")
    print("Keep the prototype undisturbed.")
    print("Collecting 60 complete samples...")

    count = 0

    try:
        while count < 60:
            line = ser.readline().decode(
                "utf-8", errors="ignore"
            ).strip()

            parts = line.split(",")

            if len(parts) == 6 and parts[0] == "PIEZO_PEAKS":
                piezo_data[parts[1]] = parts[2:6]

            elif len(parts) == 7 and parts[0] == "BMP_DATA":
                pressure_data[parts[1]] = parts[2:7]

            for timestamp in list(piezo_data):
                if timestamp in pressure_data:
                    writer.writerow(
                        [time.time()] +
                        piezo_data.pop(timestamp) +
                        pressure_data.pop(timestamp) +
                        ["normal"]
                    )

                    count += 1
                    print(f"Normal sample: {count}/60")
                    break

    except KeyboardInterrupt:
        print("Collection stopped.")

    finally:
        ser.close()

print("Normal data saved:", OUTPUT)
