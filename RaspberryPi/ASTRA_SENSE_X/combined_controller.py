
import serial
import time

PORT = "/dev/ttyUSB0"
BAUD = 115200

BASELINE = 0.82
PRESSURE_THRESHOLD = 1.5

ser = serial.Serial(PORT, BAUD, timeout=1)
time.sleep(2)
ser.reset_input_buffer()

latest_pressure_change = None
impact_detected = False
damage_activated = False

print("ASTRA-SENSE X COMBINED DAMAGE MONITOR")
print("Waiting for impact and pressure confirmation...")

try:
    while True:
        line = ser.readline().decode(
            "utf-8", errors="ignore"
        ).strip()

        if not line:
            continue

        print("ESP32:", line)

        if line.startswith("BMP_DATA,"):
            try:
                data = line.split(",")
                p1 = float(data[2])
                p2 = float(data[4])

                difference = abs(p1 - p2)
                latest_pressure_change = abs(
                    difference - BASELINE
                )

                print(
                    f"Pressure difference: {difference:.2f} hPa | "
                    f"Change: {latest_pressure_change:.2f} hPa"
                )

            except (ValueError, IndexError):
                continue

        elif line.startswith("IMPACT,"):
            impact_detected = True
            print("IMPACT DETECTED")

            if (
                latest_pressure_change is not None
                and latest_pressure_change > PRESSURE_THRESHOLD
                and not damage_activated
            ):
                print("DAMAGE CONFIRMED")
                print("Activating compartment isolation...")

                ser.write(b"A\n")
                ser.flush()
                damage_activated = True

            else:
                print("Waiting for pressure confirmation")

        elif "STATUS,SYSTEM_RESET" in line:
            damage_activated = False
            impact_detected = False

except KeyboardInterrupt:
    print("Controller stopped")

finally:
    ser.close()
