
import serial
import csv
import os
import time
from datetime import datetime

PORT = "/dev/ttyUSB0"
BAUD = 115200

os.makedirs("data", exist_ok=True)

filename = "data/astra_sense_log.csv"
file_exists = os.path.exists(filename)

ser = serial.Serial(PORT, BAUD, timeout=1)
time.sleep(2)

with open(filename, "a", newline="") as f:
    writer = csv.writer(f)

    if not file_exists:
        writer.writerow([
            "timestamp",
            "event_type",
            "sensor",
            "peak",
            "pressure1_hPa",
            "temperature1_C",
            "pressure2_hPa",
            "temperature2_C",
            "status"
        ])

    print("ASTRA-SENSE X DATA LOGGER")
    print("Recording sensor data. Press Ctrl+C to stop.")

    try:
        while True:
            line = ser.readline().decode(
                "utf-8", errors="ignore"
            ).strip()

            if not line:
                continue

            timestamp = datetime.now().isoformat(
                timespec="seconds"
            )

            row = [
                timestamp, "", "", "",
                "", "", "", "", ""
            ]

            if line.startswith("IMPACT,"):
                parts = line.split(",")
                row[1] = "IMPACT"
                row[2] = parts[1] if len(parts) > 1 else ""
                row[3] = parts[2] if len(parts) > 2 else ""

            elif line.startswith("BMP_DATA,"):
                parts = line.split(",")
                if len(parts) >= 6:
                    row[1] = "BMP_DATA"
                    row[4] = parts[2]
                    row[5] = parts[3]
                    row[6] = parts[4]
                    row[7] = parts[5]

            elif line.startswith("STATUS,"):
                row[1] = "STATUS"
                row[8] = line.split(",", 1)[1]

            else:
                continue

            writer.writerow(row)
            f.flush()
            print(timestamp, line)

    except KeyboardInterrupt:
        print("\nData logging stopped.")

    finally:
        ser.close()
