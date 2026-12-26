# Parameter reference (configs/enclosure.yaml)

All lengths in mm. Unknown keys are rejected. Violations raise `ConfigError` (CLI exit code 2). The sample values are placeholders, **not** real hardware dimensions.

## enclosure

| Key | Default | Rule | Meaning |
|---|---|---|---|
| width_mm | 60 | > 0 | outer X size |
| length_mm | 80 | > 0 | outer Y size |
| height_mm | 30 | > bottom + lid thickness | outer Z size with lid closed (base height = height - lid_thickness) |
| wall_thickness_mm | 2 | >= 0.8 | side walls |
| bottom_thickness_mm | 2 | >= 0.8 | floor |
| lid_thickness_mm | 2 | >= 0.8 | lid plate |
| corner_radius_mm | 3 | 0 .. min(w,l)/2 | vertical outer edge fillet (inner = radius - wall, min 0) |
| assembly_clearance_mm | 0.3 | 0 .. 2 | gap between lid lip / boss notches and the base |
| lid_lip_height_mm | 3 | > 0 | depth of lid plug |
| lid_lip_thickness_mm | 1.5 | > 0 | lip wall thickness |

## pcb (mock board)

| Key | Default | Rule |
|---|---|---|
| width_mm / length_mm | 50 / 70 | must fit the interior with >= 0.5 mm on every side |
| thickness_mm | 1.6 | > 0; PCB top + 1 mm must stay below the base rim |
| hole_inset_mm | 3.5 | >= standoff radius; holes must be farther apart than the standoff diameter |

## mounting

| Key | Default | Rule |
|---|---|---|
| screw_type | M3 | M2, M2.5, M3, M4 -> pilot/clearance holes 1.6/2.4, 2.05/2.9, 2.5/3.4, 3.3/4.5 mm (generic values, unverified on a printer) |
| standoff_height_mm | 5 | > 0 |
| standoff_diameter_mm | 6 | >= pilot + 1.6 |
| lid_boss_diameter_mm | 6 | >= pilot + 1.6; boss must keep >= 0.5 mm from the PCB corner |

## features

| Key | Default | Meaning |
|---|---|---|
| usb_opening | true | rectangular front-wall (-Y) opening above the PCB |
| usb_width_mm / usb_height_mm / usb_x_offset_mm | 12 / 6 / 0 | opening size and X offset (placeholders, check against the real connector) |
| ventilation | true | slot array through the lid |
| vent_slot_width_mm / vent_slot_length_mm / vent_count / vent_pitch_mm | 2 / 16 / 5 / 5 | slot array (pitch > width) |
| screw_mount | true | 4 corner bosses + lid clearance holes |

## CLI overrides

`python -m ai_cad generate --config configs/enclosure.yaml --set enclosure.width_mm=70 --set features.ventilation=false`
