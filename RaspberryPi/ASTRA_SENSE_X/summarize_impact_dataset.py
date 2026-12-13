import pandas as pd

file = "data/impact_events.csv"
df = pd.read_csv(file)

print("\nASTRA-SENSE X DATASET SUMMARY")
print("=" * 40)

print("\nTotal records:", len(df))

print("\nRecords per sensor:")
print(df["sensor"].value_counts().sort_index())

print("\nPeak statistics:")
print(df.groupby("sensor")["peak"].agg(
    ["count", "min", "max", "mean", "median"]
).round(2))

print("\nMissing values:")
print(df.isnull().sum())

print("\nDataset preview:")
print(df.head(10))
