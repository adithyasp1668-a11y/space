import pandas as pd

INPUT = "data/impact_events.csv"
OUTPUT = "data/balanced_impact_dataset.csv"

df = pd.read_csv(INPUT)

# Keep at most 200 detections per sensor
balanced = (
    df.groupby("sensor", group_keys=False)
      .apply(lambda x: x.sample(
          n=min(len(x), 200),
          random_state=42
      ))
      .reset_index(drop=True)
)

balanced.to_csv(OUTPUT, index=False)

print("Balanced dataset created!")
print("Total records:", len(balanced))
print("\nRecords per sensor:")
print(balanced["sensor"].value_counts().sort_index())
print("\nSaved to:", OUTPUT)
