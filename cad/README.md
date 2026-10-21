# SPECTRA-VASC: 3D CAD Enclosure & Mechanical Engineering Repository

**Project:** SPECTRA-VASC — Continuous Non-Invasive Optical & Bio-Impedance Microvascular Diagnostic Wearable  
**Competition:** Vishwakarma Awards 2026–27 | Stage 2 Hardware Submission  
**Team:** TECHTONICS  
**Theme:** Theme 8: Frontier Diagnostics | Host: Ashoka University  
**CAD Model Drawing:** `SV-04` (Scale 1:1, Units: mm)  

---

## 📸 CAD Design & Mechanical Layout

### 1. System Exploded View & Engineering Blueprint
![SPECTRA-VASC CAD Engineering Drawing](renders/SPECTRA_VASC_CAD_Engineering_Drawing.png)

### 2. Parametric CAD Modeling Session (Fusion 360 / SolidWorks)
![SPECTRA-VASC CAD Parametric Workspace](renders/SPECTRA_VASC_CAD_Parametric_Workspace.png)

---

### 3. Blender 3D CAD Solid Modeling Interface
![SPECTRA-VASC Blender CAD Demo](renders/SPECTRA_VASC_Blender_CAD_Clean.png)
- **Viewport Shading:** Solid Studio Clay MatCap with Ambient Occlusion
- **Subsystem Breakdown:** Outliner Scene Collection listing all enclosure shells, dry electrodes, and ring probe
- **Dimensions Verified:** 42.0 mm x 36.5 mm x 9.8 mm

---

## 📁 Repository Directory Structure

```text
cad/
├── README.md                                          # This repository guide & Git documentation
├── renders/                                           # High-resolution engineering drawings & CAD renders
│   ├── SPECTRA_VASC_CAD_Engineering_Drawing.png       # Exploded assembly, dimensional callouts, title block
│   ├── SPECTRA_VASC_CAD_Parametric_Workspace.png      # 3D modeling session showing feature tree & constraints
│   └── SPECTRA_VASC_Wearable_System_Infographic.png   # Clinical wear concept & system architecture
├── models/
│   ├── stl/                                           # 3D printable & mesh files (Binary STL)
│   │   ├── SPECTRA_VASC_Full_Assembly.stl             # Complete integrated assembly
│   │   ├── SPECTRA_VASC_Top_Casing.stl                # AL6061-T6 top shell
│   │   ├── SPECTRA_VASC_Bottom_Casing.stl             # SS316L electrode & optical bottom shell
│   │   ├── SPECTRA_VASC_Finger_Ring_Probe.stl         # Index finger optical PPG ring
│   │   └── SPECTRA_VASC_Rigid_Flex_PCB.stl            # Internal PCB & battery envelope
│   ├── obj/                                           # Textured 3D models with materials
│   │   ├── SPECTRA_VASC_Full_Assembly.obj             # Full 3D assembly in Wavefront format
│   │   ├── SPECTRA_VASC_Materials.mtl                 # Material library (AL6061, 316L, Silicone)
│   │   ├── SPECTRA_VASC_Top_Casing.obj
│   │   ├── SPECTRA_VASC_Bottom_Casing.obj
│   │   └── SPECTRA_VASC_Finger_Ring_Probe.obj
│   ├── openscad/                                      # Parametric CAD source code
│   │   └── spectra_vasc_parametric_model.scad         # Fully editable OpenSCAD script
│   └── scripts/
│       └── generate_cad_models.py                     # Python script to regenerate 3D geometry
└── specs/
    ├── SPECTRA_VASC_Mechanical_Specifications.md      # Detailed mechanical engineering datasheet
    └── SPECTRA_VASC_BOM_Mechanical.csv                # Itemized mechanical Bill of Materials
```

---

## 📐 Mechanical Specifications Summary

- **Nominal Dimensions:** 42.0 mm (L) × 36.5 mm (W) × 9.8 mm (H)
- **Total System Weight:** 46.0 grams (Wrist module + Ring probe)
- **Top Casing Material:** Aerospace Aluminum AL6061-T6 (Type II Matte Black Anodized)
- **Bottom Chassis Material:** Biocompatible Polycarbonate (Makrolon 2858)
- **Electrodes:** Medical Grade 316L Stainless Steel (Dry ECG & Bio-Impedance)
- **Optical Window:** Anti-Reflective Sapphire Quartz Crystal (for Quad-Wavelength PPG 525nm / 660nm / 850nm / 940nm)
- **Finger Ring Sensor:** Hypoallergenic Medical Silicone (Shore 50A durometer), ID 20.5 mm × W 8.0 mm
- **Waterproof Rating:** IP67 (Dust-tight, 1.0 m immersion for 30 minutes)
- **Regulatory Standard:** Aligned with CDSCO Class B & IEC 60601-1-11

---

## 🛠️ How to Open and Edit the CAD Files

### 1. In Any Modern 3D Slicer / Viewer (Windows 3D Viewer, Cura, PrusaSlicer)
- Navigate to `models/stl/` and open `SPECTRA_VASC_Full_Assembly.stl` or individual component files.

### 2. In OpenSCAD (Parametric Modeling)
- Download and install [OpenSCAD](https://openscad.org/).
- Open `models/openscad/spectra_vasc_parametric_model.scad`.
- Modify parameters (e.g., `casing_length`, `wall_thickness`, `ring_inner_diam`) at the top of the script.
- Press **F5** to preview or **F6** to render, then export to STL/DXF/CSG.

### 3. In Autodesk Fusion 360 / SolidWorks / FreeCAD
- Use **Insert > Insert Mesh** or **Import CAD** and select files from `models/stl/` or `models/obj/`.
- Apply materials according to `models/obj/SPECTRA_VASC_Materials.mtl`.

### 4. Regenerating 3D Models via Python
Run:
```bash
python cad/models/scripts/generate_cad_models.py
```
This updates all `.stl`, `.obj`, and `.mtl` files automatically.

---

## 🚀 Git Setup & Commit Instructions
To stage and commit all CAD assets to your Git repository:

```bash
git add cad/
git commit -m "feat(cad): add SPECTRA-VASC 3D enclosure models, engineering drawings, and mechanical specs"
git push origin main
```
