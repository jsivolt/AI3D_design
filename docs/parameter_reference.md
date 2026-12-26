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

## Generated template parameter tables

Generated from `python -m ai_cad templates describe <name>` (units mm unless stated; defaults are sample values, not real-hardware dimensions).

### adjustable_support

```
adjustable_support - Adjustable Support (schema_version 1)
Slotted base plate plus an L-shaped slider whose position along the slot is a parameter (two-part assembly).

parameter                         type        default unit     min    max  description
plate_length                      number          100 mm        30    250  Base plate length along X
plate_width                       number           30 mm        10    100  Plate/slider width along Y
plate_thickness                   number            4 mm         2     20  Base plate thickness
slot_length                       number           50 mm        15         Adjustment slot length along X
slot_width                        number          5.5 mm         2     20  Slot width = bolt clearance (5.5 = M5 clearance, nominal)
post_height                       number           40 mm        10    200  Slider post height above the foot
post_thickness                    number            4 mm         2     20  Slider post thickness
foot_length                       number           20 mm        10         Slider foot length along X
position_mm                       number            0 mm                   Assembled slider position along the slot (0 = slot centre)
```

### cable_clip

```
cable_clip - Cable Clip (schema_version 1)
Screw-down C-shaped clip holding a cable; the opening is narrower than the cable for a snap-in hold.
Note: Snap flexibility depends on the material and is NOT verified; print a test clip first.

parameter                         type        default unit     min    max  description
cable_diameter                    number            6 mm         2     30  Nominal cable outer diameter
cable_clearance                   number          0.3 mm         0      2  Extra diameter of the bore over the cable (total)
wall                              number          1.6 mm       1.0      6  Clip ring wall thickness
width                             number            8 mm         4     40  Clip width along the cable
base_thickness                    number          2.5 mm       1.5     10  Base plate thickness
base_length                       number           30 mm        10    100  Base plate length (across the cable)
screw_hole_diameter               number          3.4 mm       1.5      8  Screw hole diameter in the base
opening_ratio                     number         0.75          0.4    1.0  Snap-in opening width as a fraction of the cable diameter
```

### electronic_enclosure

```
electronic_enclosure - Electronic Enclosure (schema_version 1)
Two-part box (base + removable lid) with PCB standoffs, USB opening, vents and screw bosses. Reuses the Phase A model.
Note: PCB is a mock board; all dimensions are sample values, not real hardware dimensions.

parameter                         type        default unit     min    max  description
enclosure.width_mm                number           60 mm         0         outer width (X)
enclosure.length_mm               number           80 mm         0         outer length (Y)
enclosure.height_mm               number           30 mm         0         outer height with lid closed (Z)
enclosure.wall_thickness_mm       number            2 mm       0.8         side wall thickness
enclosure.bottom_thickness_mm     number            2 mm       0.8         floor thickness
enclosure.lid_thickness_mm        number            2 mm       0.8         lid plate thickness
enclosure.corner_radius_mm        number            3 mm         0         vertical corner radius
enclosure.assembly_clearance_mm   number          0.3 mm         0      2  lid-to-base fit clearance (per side)
enclosure.lid_lip_height_mm       number            3 mm         0         height of the lid lip that enters the base
enclosure.lid_lip_thickness_mm    number          1.5 mm         0         wall thickness of the lid lip
pcb.width_mm                      number           50 mm         0         mock PCB width (software test size)
pcb.length_mm                     number           70 mm         0         mock PCB length (software test size)
pcb.thickness_mm                  number          1.6 mm         0         PCB thickness
pcb.hole_inset_mm                 number          3.5 mm         0         mounting hole centre distance from PCB edges
mounting.screw_type               string           M3                      screw size (M2, M2.5, M3, M4)
mounting.standoff_height_mm       number            5 mm         0         PCB standoff height
mounting.standoff_diameter_mm     number            6 mm         0         PCB standoff outer diameter
mounting.lid_boss_diameter_mm     number            6 mm         0         lid screw boss outer diameter
features.usb_opening              boolean        True                      cut a USB connector opening in the front wall
features.ventilation              boolean        True                      cut ventilation slots
features.screw_mount              boolean        True                      fix the lid with screws
features.usb_width_mm             number           12 mm         0         USB opening width
features.usb_height_mm            number            6 mm         0         USB opening height
features.usb_x_offset_mm          number            0 mm                   USB opening X offset from wall centre
features.vent_slot_width_mm       number            2 mm         0         ventilation slot width
features.vent_slot_length_mm      number           16 mm         0         ventilation slot length
features.vent_count               integer           5            1     40  number of ventilation slots
features.vent_pitch_mm            number            5 mm         0         ventilation slot pitch
```

### l_bracket

```
l_bracket - L-Bracket (schema_version 1)
Right-angle bracket with a screw hole in each leg, optional inner fillet and gusset.

parameter                         type        default unit     min    max  description
horizontal_length                 number           40 mm        10    200  Length of the horizontal leg (outer)
vertical_height                   number           30 mm        10    200  Height of the vertical leg (outer)
width                             number           25 mm         5    100  Bracket width (extrusion along Y)
thickness                         number            3 mm       1.2     15  Leg thickness
inner_radius                      number            2 mm         0     20  Inner corner fillet radius (0 = sharp)
hole_diameter                     number            4 mm       1.5     12  Diameter of the screw hole in each leg
hole_edge_distance                number           10 mm         3         Hole centre distance from the free end of each leg
gusset                            boolean       False                      Add a triangular gusset in the inside corner
gusset_size                       number           12 mm         3         Gusset leg length
gusset_thickness                  number            3 mm       1.2         Gusset thickness
```

### mounting_plate

```
mounting_plate - Mounting Plate (schema_version 1)
Rounded rectangular plate with four through holes on a rectangular pattern.

parameter                         type        default unit     min    max  description
width                             number           80 mm        10    250  Plate size along X
length                            number          100 mm        10    250  Plate size along Y
thickness                         number            4 mm         1     30  Plate thickness
corner_radius                     number            3 mm       0.5     50  Radius of the four vertical corner edges
hole_diameter                     number          3.4 mm         1     20  Diameter of the four mounting holes (3.4 = M3 clearance, nominal)
hole_spacing_x                    number           60 mm         0         Hole centre distance along X
hole_spacing_y                    number           80 mm         0         Hole centre distance along Y
```

### pcb_holder

```
pcb_holder - PCB Holder (schema_version 1)
Base tray with four screw standoffs and optional edge guides for a (mock) PCB.
Note: The PCB part is a mock for software validation only; hole pattern must be re-checked for any real board.

parameter                         type        default unit     min    max  description
pcb_width                         number           50 mm        10    200  MOCK PCB size along X (sample value)
pcb_length                        number           70 mm        10    200  MOCK PCB size along Y (sample value)
pcb_thickness                     number          1.6 mm       0.4      4  PCB thickness
pcb_hole_diameter                 number          2.7 mm       1.5      6  PCB mounting hole diameter (assumed)
hole_inset                        number          3.5 mm       2.5         PCB hole centre distance from the PCB edges
standoff_height                   number            4 mm       1.5     30  Standoff height
standoff_diameter                 number            6 mm         3     15  Standoff diameter
pilot_hole_diameter               number          2.2 mm         1      5  Pilot hole diameter in the standoff (self-tapping, assumed)
base_thickness                    number            3 mm       1.5     10  Base plate thickness
base_margin                       number            6 mm         2     30  Base plate margin beyond the PCB outline
edge_guides                       boolean        True                      Add retaining guides along the long PCB edges
guide_clearance                   number          0.3 mm       0.1      2  Gap between PCB edge and guide
```

### spacer

```
spacer - Spacer (schema_version 1)
Round or hexagonal spacer with a through bore.

parameter                         type        default unit     min    max  description
outer_diameter                    number            8 mm         3    100  Outer diameter (across flats when hex=true)
inner_diameter                    number          3.4 mm       0.5     90  Bore diameter
height                            number           10 mm       0.5    200  Height
hex                               boolean       False                      Hexagonal outside
```

### u_bracket

```
u_bracket - U-Bracket (schema_version 1)
U-channel bracket with a base hole and optional cross hole through both legs.

parameter                         type        default unit     min    max  description
inner_width                       number           40 mm         5    200  Clear distance between the legs
leg_height                        number           30 mm         8    200  Overall height (outer)
depth                             number           20 mm         5    100  Extrusion depth along Y
thickness                         number            3 mm       1.2     15  Wall thickness
hole_diameter                     number            4 mm       1.5     12  Hole diameter (base and legs)
leg_holes                         boolean        True                      Drill a cross hole through both legs
```

### ventilation_panel

```
ventilation_panel - Ventilation Panel (schema_version 1)
Flat panel with a grid of vent slots and four corner mounting holes.

parameter                         type        default unit     min    max  description
width                             number           80 mm        20    250  Panel size along X
length                            number           60 mm        20    250  Panel size along Y
thickness                         number          2.5 mm       1.2     10  Panel thickness
corner_radius                     number            3 mm       0.5     30  Corner radius
rows                              integer           3            1     30  Slot rows along Y
cols                              integer           6            1     40  Slot columns along X
slot_width                        number          2.5 mm         1     20  Slot width
slot_length                       number           10 mm         2    100  Slot length along Y
pitch_x                           number            7 mm         2         Column pitch
pitch_y                           number           15 mm         3         Row pitch
mount_hole_diameter               number          3.2 mm         0     12  Corner mounting hole diameter
mount_hole_inset                  number            5 mm         2         Mounting hole centre distance from the panel edges
```
