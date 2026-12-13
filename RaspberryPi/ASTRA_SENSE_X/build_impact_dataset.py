import csv
from datetime import datetime

INPUT = "data/astra_sensor_data.csv"
OUTPUT = "data/impact_events.csv"

events = []

with open(INPUT, "r") as file:
    reader = csv.reader(file)

    for row in reader:
        if len(row) < 3:
            continue

        timestamp = row[0]
        raw = row[2].strip()

        if not raw.startswith("IMPACT,"):
            continue

        parts = raw.split(",")

        if len(parts) != 3:
            continue

        try:
            sensor = parts[1]
            peak = int(parts[2].replace("PEAK_", ""))

            events.append([
                timestamp,
                sensor,
                peak
            ])

        except ValueError:
            continue

with open(OUTPUT, "w", newline="") as file:
    writer = csv.writer(file)
    writer.writerow(["timestamp", "sensor", "peak"])
    writer.writerows(events)

print("Impact dataset created successfully!")
print("Total impact detections:", len(events))
print("Saved to:", OUTPUT)
