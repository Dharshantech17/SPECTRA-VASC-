# SPECTRA-VASC: Hardware PCB Design Repository

**Project:** SPECTRA-VASC — Continuous Non-Invasive Optical & Bio-Impedance Microvascular Diagnostic Wearable  
**Competition:** Vishwakarma Awards 2026–27 | Stage 2 Hardware Submission  
**Team:** TECHTONICS  
**Theme:** Theme 8: Frontier Diagnostics | Host: Ashoka University  
**PCB Revision:** Rev A  
**Designer:** `VK26-IITH-SC-0467`  
**EDA Software:** KiCad 10.0.3  

---

## 📸 Schematic & Hardware Architecture Reference

![SPECTRA-VASC Schematic Architecture](renders/SPECTRA_VASC_Schematic_Original.jpeg)

---

## 📁 Repository Directory Structure

```text
pcb/
├── README.md                                          # This repository guide & Git documentation
├── layout/                                            # KiCad 10.0 Board & Project Files
│   ├── SPECTRA-VASC_Wearable.kicad_pcb                # 4-Layer Rigid-Flex Layout (38.0 x 32.5 mm)
│   ├── SPECTRA-VASC_Wearable.kicad_pro                # KiCad 10 Project File
│   └── SPECTRA-VASC_Wearable.kicad_prl                # KiCad Project Local Settings
├── schematics/                                        # Schematic Source & Vector Exports
│   ├── SPECTRA-VASC_Wearable.kicad_sch                # KiCad 10 Schematic Source File
│   ├── SPECTRA_VASC_Schematic.pdf                     # Exported Vector PDF Schematic
│   ├── SPECTRA_VASC_Schematic.svg                     # Exported SVG Schematic
│   └── SPECTRA_VASC_Schematic_Reference.jpeg          # High-Res Schematic Reference
├── gerbers/                                           # Standard RS-274X Fabrication Gerbers
│   ├── SPECTRA-VASC_Wearable-F_Cu.gtl                 # Layer 1: Top Copper (Signal & RF)
│   ├── SPECTRA-VASC_Wearable-In1_Cu.g2                # Layer 2: Internal Ground Plane (Solid GND)
│   ├── SPECTRA-VASC_Wearable-In2_Cu.g3                # Layer 3: Internal Power Plane (3.3V & VBUS)
│   ├── SPECTRA-VASC_Wearable-B_Cu.gbl                 # Layer 4: Bottom Copper (Sensor & Electrodes)
│   ├── SPECTRA-VASC_Wearable-F_Mask.gts               # Top Solder Mask
│   ├── SPECTRA-VASC_Wearable-B_Mask.gbs               # Bottom Solder Mask
│   ├── SPECTRA-VASC_Wearable-F_Silkscreen.gto         # Top Silkscreen (Reference Designators)
│   ├── SPECTRA-VASC_Wearable-B_Silkscreen.gbo         # Bottom Silkscreen
│   ├── SPECTRA-VASC_Wearable-Edge_Cuts.gm1            # Board Profile / Edge Cuts (38.0 x 32.5 mm)
│   ├── SPECTRA-VASC_Wearable.drl                      # Excellon NC Drill File
│   └── SPECTRA-VASC_Wearable-job.gbrjob               # Production Job Manifest
├── manufacturing/                                     # Assembly & Production Packages
│   ├── BOM_SPECTRA-VASC_Wearable.csv                  # Itemized Bill of Materials with MPNs
│   ├── PickAndPlace_Centroid.pos                      # SMT Pick & Place Machine Centroid Coordinates
│   ├── SPECTRA-VASC_Wearable.net                      # Netlist File
│   └── DRC_Report.rpt                                 # Design Rule Check Verification Report (0 Errors)
└── renders/
    └── SPECTRA_VASC_Schematic_Original.jpeg           # Archived Hardware Schematic Capture
```

---

## ⚡ Circuit Subsystems & Transduction Topology

1. **Microcontroller & TinyML Engine (`U1: ESP32-S3-WROOM-1`):**
   * Dual-core Xtensa LX7 @ 240 MHz with 8MB Flash and 8MB PSRAM.
   * Executes INT8 quantized Convolutional Neural Network for real-time Signal Quality Index (SQI) classification and cuffless Pulse Transit Time (PTT) derivation.
   * Transmits raw 100 Hz waveforms via Bluetooth Low Energy 5.2 and local Wi-Fi.

2. **Multispectral Optical Transducer (`U2: MAX30101`):**
   * Quad-wavelength emitter array: Green (525nm), Red (660nm), NIR (850nm), and Infrared (940nm).
   * High-gain photodiode frontend with microsecond optical sampling to extract second-derivative PPG (SDPPG) arterial stiffness indices.

3. **Single-Lead Dry-Electrode ECG (`U3: AD8232`):**
   * Right Arm (RA), Left Arm (LA), and Right Leg (RL) dry 316L stainless steel electrode interface.
   * Common-mode rejection ($CMRR > 100\text{ dB}$) with integrated hardware bandpass filter (0.5 Hz – 40 Hz) outputting directly to MCU ADC.

4. **Bio-Impedance Spectroscopy Transducer (`U4: AD5940`):**
   * Injects safe $50\text{ kHz}$ sinusoidal micro-current to measure extracellular fluid impedance ($Z_0$).
   * Enables continuous non-invasive tracking of nocturnal thoracic and peripheral fluid accumulation.

5. **Motion Tracking IMU (`U5: MPU-6050`):**
   * 6-DOF inertial sensor monitoring sleep movement and wrist displacement to trigger SQI artifact rejection.

6. **Power Management (`U7: TP4056` + `U8: RT9013`):**
   * Linear 1A Li-Ion charger with thermal regulation paired with an ultra-low-noise 500mA 3.3V LDO regulator.
   * Powered by a 3.7V 450mAh rechargeable Li-Po battery pack.

---

## 🛠️ PCB Stackup & Fabrication Specifications

* **Board Type:** 4-Layer Rigid-Flex (0.8 mm total nominal thickness)
* **Dimensions:** 38.0 mm × 32.5 mm with 2.5 mm corner fillets
* **Copper Weight:** 1 oz Outer (F.Cu, B.Cu) / 0.5 oz Inner (In1.Cu, In2.Cu)
* **Surface Finish:** Electroless Nickel Immersion Gold (ENIG) for corrosion resistance and reliable gold bonding
* **Min Trace / Space:** 0.15 mm / 0.15 mm (6 mil / 6 mil)
* **Min Drill Hole:** 0.3 mm (Via diameter 0.6 mm)
* **Solder Mask Color:** Matte Black (medical grade)
* **Silkscreen Color:** Ultra-White

---

## 🚀 Git Setup & Commit Instructions

To commit the complete PCB project to your Git repository:

```bash
git add pcb/
git commit -m "feat(pcb): add complete SPECTRA-VASC KiCad 10 schematics, 4-layer layout, Gerbers, and BOM"
git push origin main
```
