
import csv
import statistics

filename = "data/piezo_readings.csv"

sensors = {
    "Piezo 1": [],
    "Piezo 2": [],
    "Piezo 3": [],
    "Piezo 4": []
}

with open(filename, "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        for i, name in enumerate(sensors, start=1):
            try:
                value = float(row[f"Piezo_{i}"])
                sensors[name].append(value)
            except (ValueError, KeyError):
                continue

print("\nASTRA-SENSE X - PIEZO CALIBRATION")
print("=" * 48)

for name, values in sensors.items():
    if not values:
        print(name, "No data")
        continue

    ordered = sorted(values)
    p95 = ordered[int(0.95 * (len(ordered) - 1))]

    print(f"\n{name}")
    print("Samples:", len(values))
    print("Minimum:", min(values))
    print("Maximum:", max(values))
    print("Average:", round(statistics.mean(values), 2))
    print("95th percentile:", p95)
    print("Readings above 450:",
          sum(v > 450 for v in values))
