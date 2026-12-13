
import csv
from collections import defaultdict
from datetime import datetime

filename = "data/astra_sensor_data.csv"

# Group repeated detections within 500 ms
GAP_SECONDS = 0.5

events = defaultdict(list)

with open(filename, "r", newline="") as file:
    reader = csv.reader(file)

    for row in reader:
        if len(row) < 3:
            continue

        timestamp = row[0].strip()
        raw = row[2].strip()

        if not raw.startswith("IMPACT,"):
            continue

        parts = raw.split(",")

        if len(parts) != 3:
            continue

        try:
            sensor = parts[1]
            peak = int(parts[2].replace("PEAK_", ""))
            time_value = datetime.fromisoformat(timestamp).timestamp()

            events[sensor].append((time_value, peak))

        except (ValueError, IndexError):
            continue

print("\nASTRA-SENSE X GROUPED IMPACT ANALYSIS")
print("=" * 50)

for i in range(1, 5):
    name = f"SENSOR_{i}"
    records = sorted(events[name])

    grouped = []

    for timestamp, peak in records:
        if not grouped or timestamp - grouped[-1][-1][0] > GAP_SECONDS:
            grouped.append([])

        grouped[-1].append((timestamp, peak))

    peaks = [max(p for _, p in group) for group in grouped]

    print(f"\nPiezo {i}")
    print("Raw detections:", len(records))
    print("Grouped events:", len(grouped))

    if peaks:
        print("Maximum peak:", max(peaks))
        print("Average peak:", round(sum(peaks) / len(peaks), 2))
    else:
        print("No impact events detected")
