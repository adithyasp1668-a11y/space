import pandas as pd

normal = pd.read_csv("data/normal_samples.csv")
impact = pd.read_csv("data/impact_samples.csv")

features = [
    "piezo1", "piezo2", "piezo3", "piezo4",
    "pressure1", "temperature1",
    "pressure2", "temperature2",
    "pressure_diff"
]

print("\nASTRA-SENSE X: NORMAL vs IMPACT")
print("=" * 65)

print("Normal samples:", len(normal))
print("Impact samples:", len(impact))

for feature in features:
    print(f"\n{feature}")
    print("Normal average:", round(normal[feature].mean(), 2))
    print("Impact average:", round(impact[feature].mean(), 2))
    print("Normal maximum:", normal[feature].max())
    print("Impact maximum:", impact[feature].max())

print("\nComparison completed.")
