// ==============================================================================
// PROJECT: SPECTRA-VASC Diagnostic Wearable
// THEME 8: Frontier Diagnostics | Sub-Theme: Non-Invasive Diagnostics
// PARAMETRIC CAD MODEL (OpenSCAD 2021.01+)
// ==============================================================================

$fn = 60; // Curve resolution

// ------------------------------------------------------------------------------
// GLOBAL PARAMETRIC DIMENSIONS (in millimeters)
// ------------------------------------------------------------------------------
casing_length      = 42.0;   // Outer enclosure length (along wrist)
casing_width       = 36.5;   // Outer enclosure width (across wrist)
casing_thickness   = 9.8;    // Total assembled thickness
corner_radius      = 4.5;    // Enclosure corner fillet radius
wall_thickness     = 1.5;    // Shell wall thickness
wrist_arc_radius   = 55.0;   // Ergonomic wrist contact curvature radius

// Sub-component heights
top_casing_h       = 4.8;    // Top CNC-machined shell height
bottom_casing_h    = 5.0;    // Bottom electrode housing height
pcb_thickness      = 0.8;    // 4-layer rigid-flex substrate thickness

// Finger Probe Dimensions (Multispectral PPG Ring)
ring_inner_diam    = 20.5;   // Inner diameter (Standard US Size 10 fit)
ring_outer_diam    = 24.5;   // Outer diameter
ring_width         = 8.0;    // Ring width along finger
ring_sensor_pocket = 5.0;    // PPG diode aperture width

// Sensor & Electrode Cutout Parameters
optical_window_l   = 10.0;   // Optical sensor aperture length
optical_window_w   = 6.5;    // Optical sensor aperture width
electrode_length   = 12.0;   // SS316L dry electrode length
electrode_width    = 8.0;    // SS316L dry electrode width
electrode_spacing  = 18.0;   // Center-to-center electrode distance

// ------------------------------------------------------------------------------
// HELPER MODULE: Rounded Rectangle with Filleted Corners
// ------------------------------------------------------------------------------
module rounded_rect(l, w, h, r) {
    linear_extrude(height = h, center = true) {
        hull() {
            translate([ l/2 - r,  w/2 - r, 0]) circle(r = r);
            translate([-l/2 + r,  w/2 - r, 0]) circle(r = r);
            translate([-l/2 + r, -w/2 + r, 0]) circle(r = r);
            translate([ l/2 - r, -w/2 + r, 0]) circle(r = r);
        }
    }
}

// ------------------------------------------------------------------------------
// MODULE 1: Top Casing (AL6061-T6 Matte Anodized Aluminum)
// ------------------------------------------------------------------------------
module top_casing() {
    color([0.15, 0.16, 0.18, 1.0]) // Matte Dark Slate / Black
    difference() {
        // Outer Shell
        rounded_rect(casing_length, casing_width, top_casing_h, corner_radius);

        // Internal Hollow Pocket
        translate([0, 0, -wall_thickness])
            rounded_rect(casing_length - 2*wall_thickness, casing_width - 2*wall_thickness, top_casing_h, corner_radius - 1);

        // Cyan Optical Accent Channel (Light pipe groove)
        translate([0, 0, top_casing_h/2 - 0.4])
            cube([casing_length - 12, 1.2, 1.0], center = true);

        // USB Type-C & Pogo-pin charging ingress port
        translate([casing_length/2 - 1, 0, -top_casing_h/4])
            cube([4, 9.0, 3.2], center = true);

        // 4x Corner M1.4 Fastener Counterbores
        for (mx = [-1, 1], my = [-1, 1]) {
            translate([mx * (casing_length/2 - 3.5), my * (casing_width/2 - 3.5), 0])
                cylinder(h = top_casing_h + 1, r = 0.8, center = true);
        }
    }

    // Cyan Indicator Strip Inlay
    color([0.0, 0.85, 0.80, 1.0])
    translate([0, 0, top_casing_h/2 - 0.1])
        cube([casing_length - 14, 1.0, 0.3], center = true);
}

// ------------------------------------------------------------------------------
// MODULE 2: Bottom Casing (Medical 316L Stainless Steel Electrodes & Optical Chamber)
// ------------------------------------------------------------------------------
module bottom_casing() {
    color([0.22, 0.23, 0.25, 1.0]) // Medical Polymer Bottom Chassis
    difference() {
        // Base Housing
        rounded_rect(casing_length, casing_width, bottom_casing_h, corner_radius);

        // Internal Cavity for PCB & Battery
        translate([0, 0, wall_thickness])
            rounded_rect(casing_length - 2*wall_thickness, casing_width - 2*wall_thickness, bottom_casing_h, corner_radius - 1);

        // Central Optical PPG Window Aperture (MAX30101 Quad-Wavelength)
        translate([0, 0, -bottom_casing_h/2])
            cube([optical_window_l, optical_window_w, 4.0], center = true);

        // Left & Right Dry Electrode Recesses
        for (mx = [-1, 1]) {
            translate([mx * (electrode_spacing/2), 0, -bottom_casing_h/2 + 0.3])
                cube([electrode_length, electrode_width, 1.0], center = true);
        }

        // Wristband Strap Lugs (Spring bar slots)
        for (my = [-1, 1]) {
            translate([0, my * (casing_width/2 - 1.5), 0])
                cube([22.0, 3.0, bottom_casing_h + 1], center = true);
        }
    }

    // Stainless Steel 316L Dry ECG Electrodes (Inserts)
    color([0.78, 0.80, 0.82, 1.0]) // Metallic Silver
    for (mx = [-1, 1]) {
        translate([mx * (electrode_spacing/2), 0, -bottom_casing_h/2 + 0.4])
            rounded_rect(electrode_length - 0.2, electrode_width - 0.2, 0.6, 1.5);
    }

    // Optical Sensor Sapphire Glass Window
    color([0.2, 0.8, 0.9, 0.4]) // Transparent Quartz Glass
    translate([0, 0, -bottom_casing_h/2 + 0.3])
        cube([optical_window_l - 0.2, optical_window_w - 0.2, 0.8], center = true);
}

// ------------------------------------------------------------------------------
// MODULE 3: Internal Rigid-Flex 4-Layer PCB & Compute Core
// ------------------------------------------------------------------------------
module internal_pcb() {
    color([0.1, 0.45, 0.2, 1.0]) // Green FR4 PCB
    difference() {
        rounded_rect(casing_length - 2*wall_thickness - 0.8, casing_width - 2*wall_thickness - 0.8, pcb_thickness, corner_radius - 1.5);
        // Center cutout for optical sensor direct skin contact
        cube([optical_window_l + 1, optical_window_w + 1, pcb_thickness + 1], center = true);
    }

    // ESP32-S3 / STM32H7 TinyML Compute MCU Package
    color([0.1, 0.1, 0.1, 1.0])
    translate([8.0, 0, pcb_thickness/2 + 0.6])
        cube([7.0, 7.0, 1.2], center = true);

    // AD8232 ECG / AD5940 Bio-Impedance AFE IC
    color([0.1, 0.1, 0.1, 1.0])
    translate([-10.0, 6.0, pcb_thickness/2 + 0.5])
        cube([5.0, 5.0, 1.0], center = true);

    // Li-Po 450mAh Battery Pack
    color([0.9, 0.8, 0.2, 1.0]) // Yellow/Gold Foil Li-Po
    translate([0, 0, pcb_thickness/2 + 1.8])
        rounded_rect(30.0, 24.0, 2.5, 2.0);
}

// ------------------------------------------------------------------------------
// MODULE 4: Ergonomic Multispectral Index-Finger Ring Sensor Probe
// ------------------------------------------------------------------------------
module finger_ring_probe() {
    color([0.18, 0.19, 0.21, 1.0]) // Matte Silicone Black
    difference() {
        // Outer Cylinder
        cylinder(h = ring_width, d = ring_outer_diam, center = true);

        // Finger Bore (Inner Diameter)
        cylinder(h = ring_width + 1, d = ring_inner_diam, center = true);

        // Radial Optical Aperture for Palmar Digital Arteriole Sensing
        translate([0, ring_inner_diam/2, 0])
            cube([4.0, 3.0, 5.0], center = true);

        // Perimeter Cyan Accent Groove
        translate([0, 0, 0])
            difference() {
                cylinder(h = 0.8, d = ring_outer_diam + 1, center = true);
                cylinder(h = 1.0, d = ring_outer_diam - 0.8, center = true);
            }
    }

    // Cyan Ring Accent Seam
    color([0.0, 0.85, 0.80, 1.0])
    difference() {
        cylinder(h = 0.6, d = ring_outer_diam - 0.1, center = true);
        cylinder(h = 1.0, d = ring_outer_diam - 0.7, center = true);
    }
}

// ------------------------------------------------------------------------------
// ASSEMBLY VIEWS
// ------------------------------------------------------------------------------
// View Mode: Set to "assembled", "exploded", or "ring_only"
mode = "assembled";

if (mode == "assembled") {
    // Top Casing
    translate([0, 0, top_casing_h/2]) top_casing();
    // Internal Electronics
    translate([0, 0, 0]) internal_pcb();
    // Bottom Casing
    translate([0, 0, -bottom_casing_h/2]) bottom_casing();
    // Ring Probe (Placed alongside)
    translate([45, 0, 0]) rotate([0, 90, 0]) finger_ring_probe();
} else if (mode == "exploded") {
    // Exploded View along Z-axis
    translate([0, 0, 22]) top_casing();
    translate([0, 0, 9]) internal_pcb();
    translate([0, 0, -6]) bottom_casing();
    translate([45, 0, 0]) rotate([0, 90, 0]) finger_ring_probe();
} else if (mode == "ring_only") {
    finger_ring_probe();
}
