# SPECTRA-VASC: Mechanical Architecture & CAD Engineering Specification

**Document Designation:** SPECTRA-VASC-MECH-SPEC-REV-A  
**Project Track:** Vishwakarma Awards 2026–27 | Theme 8: Frontier Diagnostics  
**Sub-Theme:** Novel Physiological Measurements & Non-Invasive Diagnostics  
**Hardware Revision:** Rev 1.0 (Prototype Stage)  
**CAD Model Drawing No.:** SV-04 (Scale 1:1, Units: mm)  

---

## 1. Product Mechanical Overview

SPECTRA-VASC is a non-invasive, continuous multi-modal cardiovascular diagnostic wearable designed for seamless 24/7 ambulatory monitoring. The mechanical architecture consists of two tightly coupled physical assemblies:
1. **Primary Wrist Module Enclosure:** Houses the main compute core (ESP32-S3 / STM32H7), analog front-ends (MAX30101, AD8232, AD5940), 450 mAh rechargeable Li-Po battery, optical PPG window, and medical-grade dry ECG / bio-impedance electrodes.
2. **Multispectral Index-Finger Ring Sensor Probe:** An ultra-lightweight, ergonomic ring sensor connected via a high-flex micro-ribbon cable to capture peripheral microvascular PPG waveforms at the distal digital arterioles for accurate Pulse Transit Time (PTT) and arterial stiffness derivation.

```
+-------------------------------------------------------------------------+
|                  SPECTRA-VASC MECHANICAL ENVELOPE                       |
+-------------------------------------------------------------------------+
|  Overall Dimensions  | 42.0 mm (L) x 36.5 mm (W) x 9.8 mm (H)           |
|  Total Weight        | 46.0 g (Wrist module + Ring probe, excl. strap)  |
|  Ingress Protection  | IP67 (Dust-tight, 1.0 m water immersion 30 min)  |
|  Strap Width         | 22.0 mm Standard Quick-Release Spring-Bar Lug    |
|  Ring Inner Diameter | 20.5 mm (US Standard Ring Size 10 / Stretch Fit) |
|  Ring Width          | 8.0 mm along distal phalanx                      |
+-------------------------------------------------------------------------+
```

---

## 2. Layer-by-Layer Exploded Subsystem Breakdown

The primary wrist module utilizes a stack-up architecture secured by four M1.4 stainless steel fasteners with fluorosilicone O-rings:

```
[Layer 1: Top Bezel & Shell]  -----> CNC-Machined AL6061-T6 Aluminum (Matte Anodized)
                                      Integrated Cyan Optical Waveguide (Status Seam)
                                         |
[Layer 2: 4-Layer Rigid-Flex] -----> FR4 / Polyimide Substrate (0.8 mm thickness)
                                      ESP32-S3 Dual-Core MCU + TinyML Engine
                                      MAX30101 Optical AFE + AD8232 / AD5940 AFEs
                                         |
[Layer 3: Power Subsystem]    -----> 3.7V 450 mAh Li-Po Battery Pack (30 x 24 x 2.5 mm)
                                      Conductive Copper Foil RF & Thermal Shield
                                         |
[Layer 4: Bottom Chassis]     -----> Biocompatible Polycarbonate / 316L Stainless Steel
                                      2x Dry ECG / Bio-Impedance Contact Electrodes
                                      Anti-Reflective Quartz Optical Window (PPG)
                                         |
[Layer 5: Fasteners & Seals]  -----> 4x M1.4 Torx Screws + IP67 Perimeter Gasket
```

### 2.1 Top Enclosure Shell
- **Material:** CNC-machined Aerospace-grade Aluminum 6061-T6.
- **Surface Treatment:** Type II Matte Black Anodizing (MIL-A-8625), thickness $15\ \mu\text{m}$, offering high abrasion resistance, sweat corrosion prevention, and efficient passive thermal conduction away from the MCU.
- **Aesthetic Seam:** Precision CNC slot ($1.2\ \text{mm} \times 0.4\ \text{mm}$) housing an optical diffusor waveguide for discrete cyan/teal multi-status LED illumination.

### 2.2 Bottom Transducer Chassis & Skin Interface
- **Dry Contact Electrodes:** Two medical-grade 316L stainless steel plates ($12.0\ \text{mm} \times 8.0\ \text{mm}$ each, spaced $18.0\ \text{mm}$ apart). SS316L prevents nickel leeching, meets ISO 10993 cytotoxicity standards, and provides stable skin contact impedance ($<10\ \text{k}\Omega\cdot\text{cm}^2$) without conductive gel.
- **Optical Sensor Aperture:** Centrally located $10.0\ \text{mm} \times 6.5\ \text{mm}$ aperture sealed with anti-reflective coated sapphire quartz crystal ($0.8\ \text{mm}$ thickness, Mohs hardness 9). Accommodates 525nm, 660nm, 850nm, and 940nm emitter beam paths with minimal optical crosstalk.

### 2.3 Ergonomic Finger Ring Probe
- **Material:** Hypoallergenic medical silicone (Shore 50A durometer) with internal flexible polyimide circuitry.
- **Placement:** Worn on the index finger. The internal curvature maintains a light, steady contact pressure ($15\text{--}25\ \text{mmHg}$) against the digital artery, ensuring optimal PPG pulse amplitude without inducing venous occlusion or discomfort during sleep.

---

## 3. Dimensional Tolerances & Manufacturing Processes

| Part Name | Process | Nominal Dimension (mm) | Tolerance | Critical Feature |
| :--- | :--- | :--- | :--- | :--- |
| **Top Shell** | 5-Axis CNC Milling | $42.0 \times 36.5 \times 4.8$ | $\pm 0.05\ \text{mm}$ | O-ring gasket gland depth |
| **Bottom Housing** | Precision Tooling / EDM | $42.0 \times 36.5 \times 5.0$ | $\pm 0.05\ \text{mm}$ | Electrode press-fit coplanarity |
| **SS316L Electrodes** | Stamping & Lapping | $12.0 \times 8.0 \times 0.6$ | $\pm 0.02\ \text{mm}$ | Surface roughness $Ra < 0.2\ \mu\text{m}$ |
| **Optical Window** | CNC Quartz Dicing | $9.8 \times 6.3 \times 0.8$ | $\pm 0.03\ \text{mm}$ | Optical flatness $\lambda / 4$ |
| **Finger Ring** | Liquid Silicone Overmolding | $ID\ 20.5 \times OD\ 24.5 \times W\ 8.0$ | $\pm 0.10\ \text{mm}$ | Strain relief at ribbon junction |

---

## 4. Mechanical Bill of Materials (BOM)

| Item | Component Description | Material / Grade | Qty | Target Cost (INR) |
| :---: | :--- | :--- | :---: | :---: |
| 1 | CNC Top Enclosure Shell | AL6061-T6 Anodized | 1 | ₹380 |
| 2 | Bottom Transducer Housing | Polycarbonate + SS316L Inserts | 1 | ₹260 |
| 3 | Dry ECG Electrodes (Pair) | Medical SS316L Polished | 2 | ₹180 |
| 4 | Optical Window Lens | AR-Coated Sapphire Crystal | 1 | ₹120 |
| 5 | Silicone Wrist Strap (22mm) | Biocompatible Medical Silicone | 1 | ₹140 |
| 6 | Finger Ring Sensor Probe Shell | Overmolded Liquid Silicone | 1 | ₹160 |
| 7 | IP67 Perimeter Gasket & O-rings | Fluorosilicone Shore 60A | 1 set | ₹50 |
| 8 | Micro Fasteners (M1.4x4mm) | Stainless Steel Torx | 4 | ₹20 |
| **--** | **TOTAL MECHANICAL BOM** | **Complete Mechanical Assembly** | **--** | **₹1,310** |

---

## 5. Regulatory Compliance & Environmental Testing
- **Biocompatibility:** ISO 10993-5 (In Vitro Cytotoxicity) and ISO 10993-10 (Skin Irritation & Sensitization).
- **Ingress Rating:** IEC 60529 IP67 certified for sweat resistance, handwashing, and nocturnal humidity.
- **Drop & Impact:** MIL-STD-810H Method 516.8 (1.2-meter drop test onto concrete substrate across 6 faces).
- **Medical Safety:** Designed in compliance with Indian CDSCO Medical Device Rules (MD Rules 2017 - Class B non-invasive diagnostic equipment) and IEC 60601-1-11 for home healthcare environments.
