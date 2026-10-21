# SPECTRA-VASC: Embedded Firmware & TinyML Pipeline

**Target MCU:** ESP32-S3-WROOM-1 (Dual-Core Xtensa LX7 @ 240 MHz, 8MB Flash, 8MB PSRAM)  
**RTOS Framework:** FreeRTOS (SMP Dual-Core)  
**Machine Learning Runtime:** TensorFlow Lite for Microcontrollers (TFLite Micro)  

---

## ⚡ Multi-Core Task Architecture

```
               [FreeRTOS Task Scheduler]
                         |
         +---------------+---------------+
         |                               |
    [Core 0: Real-Time]             [Core 1: Analytics]
  Sensor Sampling (100 Hz)        TinyML SQI Inference (1.8 ms)
  • AD8232 Single-Lead ECG        • 1-Sec Ring Buffer Window
  • MAX30101 Quad-Optical PPG     • INT8 Quantized CNN Model
  • AD5940 50kHz Bio-Impedance    • PTT Blood Pressure Engine
  • MPU-6050 Motion IMU           • Open BLE 5.2 Telemetry
```

---

## 🛠️ Build and Flash Instructions

### Using PlatformIO (VS Code / CLI)
1. Install PlatformIO CLI: `pip install platformio`
2. Connect the SPECTRA-VASC wearable via USB Type-C.
3. Build and upload:
   ```bash
   pio run --target upload
   ```
4. Monitor live serial telemetry:
   ```bash
   pio device monitor --baud 115200
   ```
