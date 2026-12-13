
import serial
import time
import csv
import os
import threading
from datetime import datetime

PORT = "/dev/ttyUSB0"
BAUD = 115200
DATA_FILE = "data/astra_sense_log.csv"

os.makedirs("data", exist_ok=True)

ser = serial.Serial(PORT, BAUD, timeout=1)
time.sleep(2)
ser.reset_input_buffer()

serial_lock = threading.Lock()
servo_activated = False

file_exists = (
    os.path.exists(DATA_FILE)
    and os.path.getsize(DATA_FILE) > 0
)

csv_file = open(DATA_FILE, "a", newline="")
writer = csv.writer(csv_file)

if not file_exists:
    writer.writerow([
        "timestamp", "event_type", "sensor", "peak",
        "pressure1_hPa", "temperature1_C",
        "pressure2_hPa", "temperature2_C", "status"
    ])
    csv_file.flush()


def log_data(event_type, sensor="", peak="",
             p1="", t1="", p2="", t2="", status=""):

    writer.writerow([
        datetime.now().isoformat(timespec="seconds"),
        event_type, sensor, peak, p1, t1, p2, t2, status
    ])
    csv_file.flush()


def reset_command():
    global servo_activated

    while True:
        command = input().strip().upper()

        if command == "R":
            with serial_lock:
                ser.write(b"R\n")
                ser.flush()

            servo_activated = False
            print("[RESET] Reset command sent to ESP32")


def activate_servos(reason="DAMAGE"):
    global servo_activated

    if not servo_activated:
        print(f"\n[DAMAGE] {reason} detected!")
        print("[SERVO] Activating isolation servo...")
        print("[SERVO] Activating sealing servo...")

        with serial_lock:
            ser.write(b"A\n")
            ser.flush()

        servo_activated = True
        print("[SUCCESS] Both servos activated!")

print("\nASTRA-SENSE X AUTOMATIC CONTROLLER")
print("Impact detection + CSV logging + servo activation")
print("Press R and Enter to reset.")
print("Press Ctrl+C to stop.\n")

threading.Thread(
    target=reset_command,
    daemon=True
).start()

try:
    while True:

        with serial_lock:
            line = ser.readline().decode(
                "utf-8", errors="ignore"
            ).strip()

        if not line:
            continue

        print("ESP32:", line)

        if line.startswith("IMPACT,"):
            parts = line.split(",")

            if len(parts) >= 3:
                sensor = parts[1]
                peak = parts[2]

                # Record impact in CSV
                log_data(
                    "IMPACT",
                    sensor=sensor,
                    peak=peak
                )

                print("[CSV] Impact recorded:", sensor, peak)

                # Activate servos immediately
                activate_servos("PIEZO IMPACT")

        elif line.startswith("GRID,"):
            parts = line.split(",")

            if len(parts) >= 3:
                zone = parts[1]
                grid_status = parts[2]

                log_data(
                    "GRID",
                    sensor=zone,
                    status=grid_status
                )

                print(
                    f"[GRID] {zone}: {grid_status}"
                )

                if grid_status == "BROKEN":
                    activate_servos(
                        f"COPPER WIRE BREAK - {zone}"
                    )

        elif line.startswith("STATUS,"):
            status = line.split(",", 1)[1]

            log_data(
                "STATUS",
                status=status
            )

            print("[CSV] Status recorded:", status)

            if status == "SYSTEM_RESET":
                servo_activated = False

except KeyboardInterrupt:
    print("\nController stopped.")

finally:
    ser.close()
    csv_file.close()
    print("Serial connection and CSV file closed.")
