
import streamlit as st
import pandas as pd
import os
from streamlit_autorefresh import st_autorefresh

st.set_page_config(
    page_title="ASTRA-SENSE X",
    page_icon="🛰️",
    layout="wide"
)

DATA = "data/astra_sense_log.csv"

# Refresh automatically every 2 seconds
st_autorefresh(interval=2000, key="astra_refresh")

st.title("🛰️ ASTRA-SENSE X")
st.subheader("Spacecraft Structural Health Monitoring")

st.caption("Live monitoring | Raspberry Pi 4 | ESP32")

if not os.path.exists(DATA):
    st.error("Sensor data file not found.")
    st.stop()

try:
    df = pd.read_csv(DATA)
except (pd.errors.EmptyDataError, pd.errors.ParserError):
    st.warning("Waiting for valid sensor data.")
    st.stop()

if df.empty:
    st.warning("Waiting for sensor data.")
    st.stop()

# Separate sensor records
pressure = df[df["event_type"] == "BMP_DATA"].copy()
impacts = df[df["event_type"] == "IMPACT"].copy()
statuses = df[df["event_type"] == "STATUS"].copy()

# ---------------- PRESSURE AND TEMPERATURE ----------------

if not pressure.empty:

    for col in [
        "pressure1_hPa",
        "temperature1_C",
        "pressure2_hPa",
        "temperature2_C"
    ]:
        pressure[col] = pd.to_numeric(
            pressure[col], errors="coerce"
        )

    pressure["timestamp"] = pd.to_datetime(
        pressure["timestamp"], errors="coerce"
    )

    latest = pressure.dropna(
        subset=["pressure1_hPa", "pressure2_hPa"]
    ).iloc[-1]

    st.subheader("🌡️ Live Pressure and Temperature")

    a, b, c, d = st.columns(4)

    a.metric("Pressure 1", f"{latest['pressure1_hPa']:.2f} hPa")
    b.metric("Pressure 2", f"{latest['pressure2_hPa']:.2f} hPa")
    c.metric("Temperature 1", f"{latest['temperature1_C']:.2f} °C")
    d.metric("Temperature 2", f"{latest['temperature2_C']:.2f} °C")

    st.subheader("Pressure Monitoring")

    pressure_chart = pressure.dropna(
        subset=["pressure1_hPa", "pressure2_hPa"]
    ).set_index("timestamp")

    st.line_chart(
        pressure_chart[["pressure1_hPa", "pressure2_hPa"]]
    )

    st.subheader("Temperature Monitoring")

    temp_chart = pressure.dropna(
        subset=["temperature1_C", "temperature2_C"]
    ).set_index("timestamp")

    st.line_chart(
        temp_chart[["temperature1_C", "temperature2_C"]]
    )

else:
    st.warning("No BMP280 readings recorded yet.")

# ---------------- PIEZO SENSOR MONITORING ----------------

st.subheader("⚡ Piezoelectric Sensor Monitoring")

if impacts.empty:
    st.info("No impact events recorded yet.")
else:
    impacts["peak_value"] = pd.to_numeric(
        impacts["peak"].astype(str).str.extract(r"(\d+)")[0],
        errors="coerce"
    )

    sensor_columns = st.columns(4)

    for i in range(1, 5):
        sensor_name = f"SENSOR_{i}"

        sensor_data = impacts[
            impacts["sensor"] == sensor_name
        ]

        if not sensor_data.empty:
            latest_peak = sensor_data.iloc[-1]["peak_value"]
            sensor_columns[i-1].metric(
                f"Piezo {i}",
                f"{latest_peak:.0f}",
                "Latest impact peak"
            )
        else:
            sensor_columns[i-1].metric(
                f"Piezo {i}",
                "No impact"
            )

    st.caption(
        "Piezo indicators show the latest recorded impact peak, "
        "not continuous analog readings."
    )

# ---------------- IMPACT HISTORY ----------------

st.subheader("🚨 Impact Event History")

if impacts.empty:
    st.info("No impact events recorded.")
else:
    st.metric("Total impact events", len(impacts))

    st.dataframe(
        impacts[["timestamp", "sensor", "peak"]].tail(20),
        use_container_width=True,
        hide_index=True
    )

# ---------------- SERVO STATUS ----------------

st.subheader("🛠️ Compartment Isolation and Sealing")

isolation = "HOME"
sealing = "HOME"
system_status = "Monitoring"

if not statuses.empty:
    for status in statuses["status"].dropna():
        if status == "CLOSING_COMPARTMENT":
            isolation = "ACTIVATED"
        elif status == "ACTIVATING_SEAL":
            sealing = "ACTIVATED"
        elif status == "DAMAGE_RESPONSE_COMPLETE":
            system_status = "DAMAGE RESPONSE COMPLETE"
        elif status == "SYSTEM_RESET":
            isolation = "HOME"
            sealing = "HOME"
            system_status = "Monitoring"

x, y, z = st.columns(3)

x.metric("Isolation Servo", isolation)
y.metric("Sealing Servo", sealing)
z.metric("System Status", system_status)

# ---------------- RAW SENSOR DATA ----------------

with st.expander("View latest raw sensor records"):
    st.dataframe(
        df.tail(20),
        use_container_width=True,
        hide_index=True
    )

st.divider()

st.caption(
    "ASTRA-SENSE X | Spacecraft Structural Health Monitoring Prototype"
)
st.caption(
    "Pressure readings are telemetry. Leak detection requires "
    "separate compartment testing and calibration."
)

if st.button("Refresh Dashboard"):
    st.rerun()
