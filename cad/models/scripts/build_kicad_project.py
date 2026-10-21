import os
import uuid

def generate_kicad_pro():
    return '''{
  "board": {
    "3dviewports": [],
    "design_settings": {
      "rules": {
        "min_clearance": 0.127,
        "min_track_width": 0.15,
        "min_via_annular_width": 0.15,
        "min_via_diameter": 0.45
      }
    },
    "ipc2581": {
      "bom_rev": "A",
      "dist": "",
      "distpn": "",
      "internal_id": "SV-PCB-01",
      "mfg": "Team Techtonics",
      "mpn": "SPECTRA-VASC-REV-A",
      "sch_revision": "Rev A"
    },
    "layer_pairs": [],
    "layer_presets": [],
    "viewports": []
  },
  "boards": [],
  "cvpcb": {
    "equivalence_files": []
  },
  "erc": {
    "erc_exclusions": [],
    "meta": {
      "version": 0
    }
  },
  "libraries": {
    "pinned_footprint_libs": [],
    "pinned_symbol_libs": []
  },
  "meta": {
    "filename": "SPECTRA-VASC_Wearable.kicad_pro",
    "version": 3
  },
  "net_settings": {
    "classes": [
      {
        "bus_width": 12,
        "clearance": 0.15,
        "diff_pair_gap": 0.25,
        "diff_pair_via_gap": 0.25,
        "diff_pair_width": 0.2,
        "line_style": 0,
        "microvia_diameter": 0.3,
        "microvia_drill": 0.1,
        "name": "Default",
        "pcb_color": "rgba(0, 0, 0, 0.000)",
        "schematic_color": "rgba(0, 0, 0, 0.000)",
        "track_width": 0.2,
        "via_diameter": 0.6,
        "via_drill": 0.3,
        "wire_width": 6
      },
      {
        "clearance": 0.25,
        "name": "Power",
        "track_width": 0.5,
        "via_diameter": 0.8,
        "via_drill": 0.4
      }
    ],
    "meta": {
      "version": 3
    }
  },
  "pcbnew": {
    "last_paths": {
      "gencad": "",
      "idf": "",
      "netlist": "",
      "plot": "",
      "pos": "",
      "specctra_dsn": "",
      "step": "",
      "svg": "",
      "vrml": ""
    },
    "page_type": 0
  },
  "schematic": {
    "annotate_start_num": 1,
    "drawing": {
      "dashed_lines_dash_length_ratio": 12.0,
      "dashed_lines_gap_length_ratio": 3.0,
      "default_line_thickness": 6.0,
      "default_text_size": 50.0,
      "field_names": [],
      "intersheets_ref_own_page": false,
      "intersheets_ref_prefix": "",
      "intersheets_ref_short": false,
      "intersheets_ref_show": false,
      "intersheets_ref_suffix": "",
      "junction_size_choice": 3,
      "junction_size_mult": 0.0,
      "pin_symbol_size": 25.0,
      "text_offset_ratio": 0.15
    },
    "legacy_lib_dir": "",
    "legacy_lib_list": [],
    "meta": {
      "version": 1
    },
    "net_format_name": "",
    "ngspice": {
      "meta": {
        "version": 0
      }
    },
    "page_type": 0,
    "plot_directory": "",
    "subpart_first_id": 65,
    "subpart_id_separator": 0
  },
  "sheets": [
    [
      "00000000-0000-0000-0000-000000000000",
      ""
    ]
  ],
  "text_variables": {
    "COMPANY": "Team Techtonics",
    "DESIGNER": "VK26-IITH-SC-0467",
    "PROJECT": "SPECTRA-VASC",
    "REVISION": "Rev A"
  }
}'''

def generate_kicad_prl():
    return '''{
  "board": {
    "active_layer": "F.Cu",
    "auto_track_width": true,
    "visible_layers": [
      "F.Cu",
      "In1.Cu",
      "In2.Cu",
      "B.Cu",
      "B.Silks",
      "F.Silks",
      "B.Mask",
      "F.Mask",
      "Edge.Cuts"
    ]
  },
  "meta": {
    "filename": "SPECTRA-VASC_Wearable.kicad_prl",
    "version": 3
  }
}'''

print("KiCad project generators ready.")
