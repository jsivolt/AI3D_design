# Phase B5 – Standard hardware library

Code: `src/ai_cad/hardware/{specs,library}.py`; docs `docs/hardware_library.md` (full generated spec table); tests `tests/test_b5_hardware.py` (18 collected); examples `outputs/phase_b/hardware/*` (6 STEP+STL pairs: fastener panel, screw posts, speaker panel, connector wall, USB-C envelope with plug and cable, mock PCB).

## Honesty rules applied
Every `HardwareSpec` carries `dims`, `source`, `applies_to` and a `status`. `verified` is always `False`: **no dimension in this library was measured against a physical part or re-checked against a standard document in this project.**

| Status | Specs |
|---|---|
| `standard_nominal` (ISO metric screw family values, entered from memory/typical tables, not re-checked; pilot and heat-set hole sizes within these entries are ASSUMED) | screw_M2, M2.5, M3, M4, M5 |
| `typical_unverified` (typical for the connector family; manufacturer/model values differ) | usb_c_receptacle, usb_a_receptacle, micro_usb_receptacle, rj45_jack, gpio_header_2x20 |
| `assumed` (placeholders) | led_3mm, led_5mm, button_6mm, speaker_28mm, mic_port |
| `user_supplied` | anything imported with `import_step_part` |

The USB-C receptacle outline (8.94 × 3.26 mm) is noted as "from memory, not re-checked"; plug overmold and cable sizes are assumed. None of these may be quoted as the dimensions of a particular product: measure the real part or import its STEP model.

## Implemented
- **Fasteners M2/M2.5/M3/M4/M5**: `clearance_diameter`, `screw_hole` (fit close/medium), `counterbored_screw_hole`, `screw_post` (mode `tap` pilot hole / `clearance` / `heatset`), `NutTrap` (hex pocket with clearance, optional through hole), `heat_set_hole` (diameter/depth assumed).
- **Electronics**: `pcb_envelope` (mock board with mounting holes; part metadata `kind=mock`), `pcb_holes`, `connector_envelope` (USB-C, USB-A, Micro-USB, RJ45, GPIO 2×20; optional plug overmold and cable stub), `connector_cutout` (wall opening with margin, optionally sized for the plug), `led_hole` (3/5 mm), `button_hole`, `speaker_cavity` (with optional grille), `microphone_port`, `vent_grid`.
- **User hardware**: `import_step_part(path)` loads a user STEP as a `Part` with status `user_supplied` and a size sanity limit; invalid, empty or oversize files raise `HardwareError`.
- No helical threads (explicitly out of scope).

## Tests (all pass)
Each spec has source/applicability/status, status values are valid and none is "verified"; fastener spec consistency (medium > close clearance > thread > pilot; head and nut sizes exceed the thread diameter); unknown spec/fit rejected; M3 screw-hole and heat-set-hole volumes against analytic values, post height and validity in tap/clearance/heatset modes, invalid mode rejected; hex nut trap geometry; every connector envelope and cut-out builds and has the dimensions of its spec, with and without plug/cable; connector cut-out through a wall; mock PCB envelope; LED/button/speaker/mic features; STEP import of a user file.

## Limits / follow-ups
- Replace the `standard_nominal` and `typical_unverified` entries with checked values (standard text, datasheet or caliper measurement) and change the status accordingly; add model-specific specs rather than editing the generic ones.
- Heat-set insert dimensions depend on the insert vendor; the shipped values are placeholders for software tests.
