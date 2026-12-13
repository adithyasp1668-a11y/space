
import time

PRESSURE_BASELINE = 0.82
PRESSURE_THRESHOLD = 1.5
CONFIRMATION_WINDOW = 5

last_impact_time = None
pressure_anomaly = False
damage_confirmed = False

def register_impact(sensor, peak):
    global last_impact_time

    last_impact_time = time.time()
    print(f"[IMPACT] {sensor} | Peak: {peak}")

def register_pressure_change(change):
    global pressure_anomaly

    pressure_anomaly = change > PRESSURE_THRESHOLD

    if pressure_anomaly:
        print("[WARNING] Pressure anomaly detected")

def evaluate_damage():
    global damage_confirmed

    if last_impact_time is None:
        return False

    impact_recent = (
        time.time() - last_impact_time
        <= CONFIRMATION_WINDOW
    )

    if impact_recent and pressure_anomaly:
        if not damage_confirmed:
            damage_confirmed = True
            print("[DAMAGE CONFIRMED]")
            return True

    return False

def reset_system():
    global last_impact_time
    global pressure_anomaly
    global damage_confirmed

    last_impact_time = None
    pressure_anomaly = False
    damage_confirmed = False

    print("[SYSTEM RESET]")
