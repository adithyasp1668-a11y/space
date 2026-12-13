import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("data/impact_events.csv")

plt.figure(figsize=(10, 6))

df.boxplot(column="peak", by="sensor")

plt.title("ASTRA-SENSE X - Impact Peak Distribution")
plt.suptitle("")
plt.xlabel("Piezo Sensor")
plt.ylabel("ADC Peak Value")
plt.grid(True)

plt.savefig("data/impact_distribution.png", dpi=300)
plt.show()

print("Graph saved to data/impact_distribution.png")
