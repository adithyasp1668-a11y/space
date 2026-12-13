import pandas as pd

df = pd.read_csv("data/combined_sensor_dataset.csv")

print("\nASTRA-SENSE X BASELINE ANALYSIS")
print("=" * 45)

print("\nSensor statistics:")
print(df.describe().round(2).to_string())

print("\nPiezo readings above 450:")
for i in range(1, 5):
    count = (df[f"piezo{i}"] > 450).sum()
    print(f"Piezo {i}: {count} readings")

print("\nPressure difference:")
print("Minimum:", df["pressure_diff_hpa"].min())
print("Maximum:", df["pressure_diff_hpa"].max())
print("Average:", round(df["pressure_diff_hpa"].mean(), 3))

print("\nAnalysis completed.")
