
import serial
import time
import csv
import statistics

PORT = "/dev/ttyUSB0"
BAUD = 115200
DURATION = 60

ser = serial.Serial(PORT, BAUD, timeout=2)
time.sleep(2)
ser.reset_input_buffer()

pressure_differences = []

with open("pressure_baseline.csv", "w", newline="") as file:
    writer = csv.writer(file)
    writer.writerow([
        "timestamp",
        "pressure1_hpa",
        "pressure2_hpa",
        "pressure_difference_hpa"
    ])

    print("Collecting normal pressure readings...")
    print("Keep the sensors undisturbed for 60 seconds.")

    start = time.time()

    while time.time() - start < DURATION:
        line = ser.readline().decode(
            "utf-8", errors="ignore"
        ).strip()

        if "BMP_DATA," not in line:
            continue

        try:
            data = line.split("BMP_DATA,")[1].split(",")

            timestamp = int(data[0])
            p1 = float(data[1])
            p2 = float(data[3])

            difference = abs(p1 - p2)

            writer.writerow([
                timestamp, p1, p2, difference
            ])

            pressure_differences.append(difference)

            print(
                f"P1={p1:.2f} hPa | "
                f"P2={p2:.2f} hPa | "
                f"Difference={difference:.2f} hPa"
            )

        except (ValueError, IndexError):
            continue

ser.close()

if len(pressure_differences) < 10:
    print("Not enough readings. Check the serial connection.")
else:
    average = statistics.mean(pressure_differences)
    deviation = statistics.pstdev(pressure_differences)

    print("\nBASELINE RESULTS")
    print("----------------------")
    print("Readings:", len(pressure_differences))
    print(f"Average difference: {average:.3f} hPa")
    print(f"Standard deviation: {deviation:.3f} hPa")

    print("\nSaved to pressure_baseline.csv")
