
import serial
import time

PORT = "/dev/ttyUSB0"
BAUD = 115200

BASELINE = 0.82
PRESSURE_THRESHOLD = 1.5

ser = serial.Serial(PORT, BAUD, timeout=2)
time.sleep(2)
ser.reset_input_buffer()

print("ASTRA-SENSE X PRESSURE MONITOR")
print("Monitoring both BMP280 sensors...")

try:
    while True:
        line = ser.readline().decode(
            "utf-8", errors="ignore"
        ).strip()

        if "BMP_DATA," not in line:
            continue

        try:
            data = line.split("BMP_DATA,")[1].split(",")

            p1 = float(data[1])
            p2 = float(data[3])

            difference = abs(p1 - p2)
            change = abs(difference - BASELINE)

            print(
                f"P1={p1:.2f} | P2={p2:.2f} | "
                f"Difference={difference:.2f} | "
                f"Change={change:.2f} hPa"
            )

            if change > PRESSURE_THRESHOLD:
                print("WARNING: PRESSURE ANOMALY DETECTED")

        except (ValueError, IndexError):
            continue

except KeyboardInterrupt:
    print("\nPressure monitoring stopped.")

finally:
    ser.close()
