
import serial
import time

ser = serial.Serial("/dev/ttyUSB0", 115200, timeout=1)
time.sleep(2)
ser.reset_input_buffer()

damage_activated = False

print("ASTRA-SENSE X CONTROLLER READY")
print("Commands: R = Reset, Q = Quit")

try:
    while True:

        # Read ESP32 messages
        if ser.in_waiting:
            line = ser.readline().decode(
                "utf-8", errors="ignore"
            ).strip()

            if not line:
                continue

            print("ESP32:", line)

            if line.startswith("IMPACT,") and not damage_activated:

                print("DAMAGE DETECTED")
                print("Activating compartment isolation...")

                ser.write(b"A\n")
                ser.flush()

                damage_activated = True

        # Read Raspberry Pi keyboard commands
        import select
        import sys

        if select.select([sys.stdin], [], [], 0.01)[0]:
            command = input().strip().upper()

            if command == "R":
                ser.write(b"R\n")
                ser.flush()
                damage_activated = False
                print("RESET COMMAND SENT")

            elif command == "Q":
                break

except KeyboardInterrupt:
    print("Controller stopped")

finally:
    ser.close()
