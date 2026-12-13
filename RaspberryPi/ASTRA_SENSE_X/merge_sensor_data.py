import csv
import pandas as pd

INPUT = "data/astra_sensor_data.csv"
OUTPUT = "data/combined_sensor_dataset.csv"

records = {}

with open(INPUT, "r") as file:
    reader = csv.reader(file)
    next(reader, None)

    for row in reader:
        if len(row) < 3:
            continue

        data_type = row[1]
        raw = row[2].strip().split(",")

        try:
            if data_type == "PIEZO" and raw[0] == "PIEZO_PEAKS":
                timestamp = raw[1]

                record = records.setdefault(timestamp, {})
                record.update({
                    "piezo1": int(raw[2]),
                    "piezo2": int(raw[3]),
                    "piezo3": int(raw[4]),
                    "piezo4": int(raw[5])
                })

            elif data_type == "PRESSURE" and raw[0] == "BMP_DATA":
                timestamp = raw[1]

                record = records.setdefault(timestamp, {})
                record.update({
                    "pressure1_hpa": float(raw[2]),
                    "temperature1_c": float(raw[3]),
                    "pressure2_hpa": float(raw[4]),
                    "temperature2_c": float(raw[5]),
                    "pressure_diff_hpa": float(raw[6])
                })

        except (ValueError, IndexError):
            continue

df = pd.DataFrame(records.values())

columns = [
    "piezo1", "piezo2", "piezo3", "piezo4",
    "pressure1_hpa", "temperature1_c",
    "pressure2_hpa", "temperature2_c",
    "pressure_diff_hpa"
]

df = df.reindex(columns=columns)

# Keep only complete sensor readings
before = len(df)
df = df.dropna().reset_index(drop=True)
after = len(df)

df.to_csv(OUTPUT, index=False)


print("Combined dataset updated!")
print("Rows before cleaning:", before)
print("Rows after cleaning:", after)
print("Rows removed:", before - after)
print("\nMissing values:")
print(df.isnull().sum())
print("\nDataset preview:")
print(df.head())
print("\nSaved to:", OUTPUT)
