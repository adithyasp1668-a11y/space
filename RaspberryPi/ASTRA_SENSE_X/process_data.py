
import csv
import os

source = "data/astra_sensor_data.csv"

pressure_file = "data/pressure_readings.csv"
piezo_file = "data/piezo_readings.csv"

os.makedirs("data", exist_ok=True)

pressure_count = 0
piezo_count = 0

with open(source, "r", newline="") as infile, \
     open(pressure_file, "w", newline="") as pfile, \
     open(piezo_file, "w", newline="") as zfile:

    reader = csv.reader(infile)

    pressure_writer = csv.writer(pfile)
    piezo_writer = csv.writer(zfile)

    pressure_writer.writerow([
        "PC_Timestamp",
        "ESP32_Time",
        "Pressure_1_hPa",
        "Temperature_1_C",
        "Pressure_2_hPa",
        "Temperature_2_C",
        "Pressure_Difference_hPa"
    ])

    piezo_writer.writerow([
        "PC_Timestamp",
        "ESP32_Time",
        "Piezo_1",
        "Piezo_2",
        "Piezo_3",
        "Piezo_4"
    ])

    next(reader, None)  # Skip original header

    for row in reader:
        if len(row) < 3:
            continue

        timestamp, data_type, raw = row[0], row[1], row[2]
        values = raw.strip().split(",")

        try:
            if data_type == "PRESSURE" and len(values) == 7:
                if values[0] != "BMP_DATA":
                    continue

                pressure_writer.writerow([
                    timestamp,
                    values[1],
                    values[2],
                    values[3],
                    values[4],
                    values[5],
                    values[6]
                ])
                pressure_count += 1

            elif data_type == "PIEZO" and len(values) == 6:
                if values[0] != "PIEZO_PEAKS":
                    continue

                piezo_writer.writerow([
                    timestamp,
                    values[1],
                    values[2],
                    values[3],
                    values[4],
                    values[5]
                ])
                piezo_count += 1

        except (ValueError, IndexError):
            continue

print("ASTRA-SENSE X DATA PROCESSING COMPLETE")
print("--------------------------------------")
print("Pressure records:", pressure_count)
print("Piezo records:", piezo_count)
print("Pressure file:", pressure_file)
print("Piezo file:", piezo_file)
