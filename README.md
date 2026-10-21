<div align="center">

# SPECTRA-VASC
### Continuous Non-Invasive Optical & Bio-Impedance Microvascular Diagnostic Wearable

[![Competition](https://img.shields.io/badge/Competition-Vishwakarma%20Awards%202026--27-orange.svg)](https://vishwakarmaawards.in)
[![Track](https://img.shields.io/badge/Theme%208-Frontier%20Diagnostics%20(Ashoka%20Univ)-blue.svg)]()
[![Sub-Theme](https://img.shields.io/badge/Sub--Theme-Novel%20Physiological%20Measurements-green.svg)]()
[![App ID](https://img.shields.io/badge/Application%20ID-VK26--AU--FD--0072-purple.svg)]()
[![Team](https://img.shields.io/badge/Team-TECHTONICS-red.svg)]()
[![EDA](https://img.shields.io/badge/EDA-KiCad%2010.0.3-brightgreen.svg)](https://kicad.org)
[![CAD](https://img.shields.io/badge/3D%20CAD-Blender%204.2%20%7C%20OpenSCAD-yellow.svg)]()
[![Firmware](https://img.shields.io/badge/Firmware-FreeRTOS%20%7C%20ESP32--S3-darkblue.svg)]()
[![TinyML](https://img.shields.io/badge/TinyML-INT8%20TFLite%20Micro-teal.svg)]()
[![License](https://img.shields.io/badge/License-MIT-lightgrey.svg)](LICENSE)

<br/>

**A medical-grade, cuffless wearable combining Quad-Wavelength Optical PPG, Single-Lead Dry ECG, and 50kHz Bio-Impedance Spectroscopy with on-device INT8 TinyML signal verification for 24/7 nocturnal cardiovascular screening.**

<br/>

![SPECTRA-VASC System Infographic](assets/spectra_vasc_solution_infographic.png)

</div>

---

## 📌 Executive Summary & Clinical Gap

Standard primary care consultations capture only a static snapshot of vital signs during brief 10-minute clinic visits. This episodic paradigm misses critical paroxysmal and nocturnal cardiovascular conditions:

1. **Silent Nocturnal Non-Dipping Hypertension:** In healthy individuals, blood pressure naturally drops by 10%–20% during sleep. "Non-dippers" face a **3x higher risk of stroke, myocardial infarction, and diabetic nephropathy**. Traditional inflatable cuffs wake patients every 30 minutes, destroying sleep architecture and corrupting nocturnal readings.
2. **Invisible Microvascular Dysfunction:** Endothelial stiffening and loss of microvascular compliance precede overt hypertension and diabetic organ damage by 5–10 years. Existing clinical assessments (e.g., laser Doppler, flow-mediated dilation) are hospital-bound and expensive.
3. **Unsupervised Signal Corruption in Consumer Wearables:** Existing commercial smartwatches output plausible-looking vital numbers even when motion artifacts severely corrupt signals, generating dangerous false-positive or false-negative readings.

**SPECTRA-VASC** transitions hospital-grade microvascular diagnostic capabilities directly into daily home life at `< ₹6,500` prototype BOM cost, featuring built-in INT8 TinyML signal quality verification aligned with Indian CDSCO Class B medical device regulations.

---

## 🏗️ System Architecture & Mechanical Design

SPECTRA-VASC consists of a dual-chassis wearable envelope: an ergonomic wrist module paired with an ultra-lightweight index-finger ring probe connected via a high-flex micro-ribbon link.

### 1. Exploded Subsystem Assembly & Dimensional Drawing
![SPECTRA-VASC Exploded CAD Engineering Blueprint](assets/spectra_vasc_cad_exploded.png)

* **Form Factor Envelope:** $42.0\text{ mm (L)} \times 36.5\text{ mm (W)} \times 9.8\text{ mm (H)}$; total mass **46 grams** (excl. strap).
* **Top Enclosure Shell:** 5-axis CNC machined Aerospace Aluminum AL6061-T6 with Type II matte black anodizing and integrated cyan optical status waveguide.
* **Bottom Transducer Chassis:** Medical-grade biocompatible polycarbonate (Makrolon 2858) with dual 316L stainless steel dry ECG contact electrodes and an anti-reflective sapphire quartz optical aperture.
* **Multispectral Finger Ring Probe:** Liquid silicone overmolded ring ($ID\ 20.5\text{ mm} \times W\ 8.0\text{ mm}$) housing the distal arteriole PPG sensor.
* **Environmental Sealing:** Custom fluorosilicone perimeter gasket achieving **IP67 waterproof rating** (sweat-resistant, immersion up to 1.0 m).

### 2. Blender 3D CAD Solid Modeling Workspace
![SPECTRA-VASC Blender CAD Modeling Session](assets/spectra_vasc_cad_blender.png)

The complete parametric 3D CAD assets are stored in [`cad/`](cad/) as ready-to-print **Binary STL**, textured **Wavefront OBJ**, and parametric **OpenSCAD** source scripts.

---

## ⚡ Electronics Architecture & 4-Layer Rigid-Flex PCB

The electronics hardware is designed in **KiCad 10.0.3** (`Designer: VK26-IITH-SC-0467`, `Rev A`).

![SPECTRA-VASC Electronics Schematic](assets/spectra_vasc_schematic.jpeg)

### Hardware Subsystem Breakdown:
| Subsystem | Part Designation | Technical Function |
| :--- | :--- | :--- |
| **Compute & TinyML Core** | `ESP32-S3-WROOM-1` | Dual-Core 240MHz Xtensa LX7, 8MB Flash, 8MB PSRAM, BLE 5.2 / Wi-Fi |
| **Multispectral Optical AFE** | `MAX30101EFD+` | Quad-Wavelength (Green 525nm, Red 660nm, NIR 850nm, IR 940nm) PPG frontend |
| **Single-Lead Dry ECG AFE** | `AD8232ACPZ` | Medical-grade ECG ($CMRR > 100\text{ dB}$, 0.5–40 Hz hardware bandpass) |
| **Bio-Impedance Transducer** | `AD5940BCPZ` | $50\text{ kHz}$ excitation micro-current for extracellular fluid balance & edema detection |
| **6-DOF Motion IMU** | `MPU-6050` | Accelerometer & Gyroscope for real-time TinyML motion artifact detection |
| **External Memory Buffer** | `APS6404L-3SQR` | 64Mbit QSPI PSRAM for multi-channel 100Hz circular telemetry buffer |
| **Power Management** | `TP4056 + RT9013` | Linear 1A Li-Ion battery charger + ultra-low-noise 500mA 3.3V LDO regulator |
| **Battery Subsystem** | `3.7V 450mAh Li-Po` | 48-hour continuous nocturnal recording endurance with PCM protection |
| **Connector** | `USB Type-C 16-Pin` | Receptacle with CC1/CC2 5.1k pulldowns for telemetry and charging |

### PCB Stackup & Manufacturing Files:
* **Fabrication Specs:** 4-Layer Rigid-Flex ($38.0\text{ mm} \times 32.5\text{ mm} \times 0.8\text{ mm}$, ENIG gold finish, matte black mask).
* **Production Gerbers:** Complete 24 RS-274X Gerber files and Excellon drill files in [`pcb/gerbers/`](pcb/gerbers/).
* **Assembly Package:** Itemized CSV Bill of Materials and SMD Centroid position files in [`pcb/manufacturing/`](pcb/manufacturing/).

---

## 🧠 Algorithmic Pipeline & TinyML Transduction

```
[ Dual Waveform Capture (100 Hz) ]
  • ECG Channel isolates R-peak timestamp (t_ECG)
  • Quad-Wavelength PPG captures distal pulse arrival (t_PPG)
                     │
                     ▼
[ Real-Time Signal Quality Index (SQI) Inference ]
  • On-Device 12KB INT8 Convolutional Neural Network (TFLite Micro)
  • Evaluates baseline wander, motion variance, and waveform sharpness
  • Threshold: If SQI < 0.65 ──> Tagged "UNRELIABLE — MOTION ARTIFACT"
                     │ (SQI >= 0.65)
                     ▼
[ Continuous Cuffless Blood Pressure & Vascular Derivation ]
  • Pulse Transit Time: PTT = t_PPG - t_ECG
  • Arterial Stiffness / Pulse Wave Velocity: PWV = L / PTT
  • Beat-to-Beat Systolic & Diastolic BP calculated without cuff inflation
                     │
                     ▼
[ Open Telemetry & Nocturnal Dipping Curve Analysis ]
  • Continuous 48-hour overnight blood pressure dipping curve
  • Real-time BLE 5.2 stream to open physician dashboard & mobile app
```

---

## 💰 Bill of Materials (BOM) & Economic Feasibility

| Subsystem / Component | Component Designation | Prototype Qty | Cost (INR) | Mass Prod Cost (500+ Units) |
| :--- | :--- | :---: | :---: | :---: |
| **Multispectral PPG Sensor Array** | MAX30101 Quad-LED Optical Module | 1 | ₹1,400 | ₹680 |
| **ECG & Bio-Impedance AFE** | AD8232 ECG + AD5940 Impedance AFE | 1 | ₹1,800 | ₹850 |
| **MCU & TinyML Compute Core** | ESP32-S3 Dual-Core 240MHz + 8MB PSRAM | 1 | ₹950 | ₹420 |
| **3-Axis Motion & SQI IMU** | MPU-6050 Low-Power 6-DOF IMU | 1 | ₹350 | ₹140 |
| **Power Management & Li-Po** | 3.7V 450mAh Li-Po + TP4056 + RT9013 | 1 | ₹750 | ₹310 |
| **Enclosure & Dry Electrodes** | CNC AL6061 Shell + SS316L Electrodes + Strap | 1 | ₹1,150 | ₹500 |
| **TOTAL ESTIMATED BOM COST** | **Complete Functional Hardware System** | **--** | **₹6,400** | **₹2,900** |

* **Target Retail Price:** **₹5,500** (making continuous nocturnal microvascular and blood pressure monitoring accessible for underserved tier-2/3 Indian households).

---

## 📊 Competitive Benchmark

| Feature | Standard Arm Cuff | Consumer Smartwatch | Holter Monitor | SPECTRA-VASC |
| :--- | :---: | :---: | :---: | :---: |
| **Continuous Cuffless BP** | ❌ (Inflatable cuff) | ⚠️ (Uncalibrated estimate) | ❌ (ECG only) | ✅ **Beat-to-Beat PTT** |
| **Nocturnal Dipping Detection** | ❌ (Disrupts sleep) | ❌ (Unverified) | ❌ (None) | ✅ **Seamless Overnight Tracking** |
| **On-Device SQI Verification**| ❌ (Fails on motion) | ❌ (Black-box opaque) | ⚠️ (Manual check) | ✅ **INT8 TinyML Verified** |
| **Raw Waveform Telemetry** | ❌ (Proprietary) | ❌ (Closed scores only) | ⚠️ (PDF export) | ✅ **100% Open Waveform Stream** |
| **Microvascular Compliance** | ❌ (None) | ❌ (None) | ❌ (None) | ✅ **Multi-Spectral SDPPG** |
| **Device Retail Cost** | ₹25,000 – ₹45,000 | ₹15,000 – ₹40,000 | ₹50,000+ | **₹5,500 Target Retail** |

---

## 📁 Repository Directory Structure

```text
SPECTRA-VASC/
├── README.md                                          # Master repository documentation (this file)
├── LICENSE                                            # MIT Open-Source License
├── .gitignore                                         # Comprehensive Git ignore rules
├── docs/                                              # Competition proposal documents & presentations
│   ├── SPECTRA-VASC_Theme8_Proposal.docx              # Full technical proposal (Ashoka University)
│   └── Vishwakarma_Awards_Stage2_Presentation.pptx    # Official 14-slide Stage 2 submission presentation
├── cad/                                               # 3D Mechanical CAD Engineering Package
│   ├── README.md                                      # CAD documentation & 3D software guides
│   ├── renders/                                       # High-res blueprints & Blender modeling views
│   ├── models/
│   │   ├── stl/                                       # 3D printable manifold meshes (Full Assembly, Shells, Ring)
│   │   ├── obj/                                       # Textured Wavefront 3D models with materials
│   │   ├── openscad/                                  # Parametric OpenSCAD CAD source code
│   │   └── scripts/                                   # Python 3D mesh generator script
│   └── specs/                                         # Mechanical engineering datasheet & BOM
├── pcb/                                               # Electronics Hardware Package (KiCad 10.0.3)
│   ├── README.md                                      # PCB documentation & stackup specifications
│   ├── layout/                                        # KiCad 10 4-layer layout & project files
│   ├── schematics/                                    # KiCad 10 schematic, vector PDF, and SVG exports
│   ├── gerbers/                                       # 24 Production RS-274X Gerber & Excellon drill files
│   ├── manufacturing/                                 # Itemized BOM CSV, Centroid position, Netlist, DRC
│   └── renders/                                       # Archived original hardware schematic
├── firmware/                                          # Embedded C++ Firmware & TinyML Core
│   ├── README.md                                      # FreeRTOS firmware architecture & build guide
│   ├── src/                                           # FreeRTOS tasks, sensor drivers, PTT engine
│   └── tinyml_model/                                  # Quantized INT8 TFLite Micro model header
└── assets/                                            # High-resolution documentation graphics & branding
```

---

## 🚀 Quick Start & Git Setup

To clone and push to your GitHub repository:

```bash
# Initialize and stage all project files
git init
git add .
git commit -m "feat: complete SPECTRA-VASC multi-modal diagnostic wearable repository"

# Set main branch and remote
git branch -M main
git remote add origin https://github.com/Dharshantech17/SPECTRA-VASC.git

# Push to GitHub
git push -u origin main
```

---

## ⚖️ Standards & Regulatory Alignment

SPECTRA-VASC is designed in strict compliance with:
* **Indian Medical Device Rules (MD Rules 2017):** Aligned with **CDSCO Class B** (low-to-moderate risk non-invasive monitoring equipment).
* **Biocompatibility:** ISO 10993-5 (Cytotoxicity) and ISO 10993-10 (Skin Sensitization).
* **Electrical Safety:** IEC 60601-1-11 (Medical electrical equipment in the home healthcare environment).
* **Ingress Protection:** IEC 60529 IP67 certified.

---

## 👥 Team & Competition Information

* **Competition:** Vishwakarma Awards 2026–27 (Stage 2 Hardware Submission)
* **Theme:** Theme 8: Frontier Diagnostics | Host: Ashoka University
* **Sub-Theme:** Novel Physiological Measurements & Non-Invasive Diagnostics
* **Application ID:** `VK26-AU-FD-0072`
* **Designer ID:** `VK26-IITH-SC-0467`
* **Team Name:** TECHTONICS
* **Lead Developer:** [Dharshantech17](https://github.com/Dharshantech17)
