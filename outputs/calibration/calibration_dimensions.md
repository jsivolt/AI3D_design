# FDM tolerance calibration models - dimension notes

**Assumptions (not confirmed):** Bambu Lab P1S, 0.4 mm nozzle, PLA, 0.20 mm layer. Nothing here has been printed or measured yet.

Definition: *total clearance* `g` = (hole or slot size) - (mating part size). For round features `g` is on the **diameter** (radial clearance = g/2).

Tested g values (mm): 0.10, 0.15, 0.20, 0.25, 0.30, 0.35, 0.40, 0.50

Features are labelled with g in hundredths of mm (e.g. `15` = 0.15 mm). Print flat as modelled (Z up). Do NOT start a print automatically; review in the slicer first.

| File | Part | Description | Bounding box (mm) |
|---|---|---|---|
| slot_plate.step/.stl | Slot test, plate | 8 through-slots, width = 10.00 + g, depth(thickness direction Y) = 3.00 + g, in a 10 mm tall plate. Etched label = g in hundredths of mm (10 = 0.10). | 150.0 x 24.0 x 10.0 |
| slot_tab_strip.step/.stl | Slot test, tabs | 8 tabs 10.00 x 3.00 x 8 mm on a 2 mm base strip; each tab is tried in the slot of the same index. | 150.0 x 6.0 x 10.0 |
| cylinder_hole_plate.step/.stl | Round hole test, plate | 8 holes, diameter = 10.00 + g, 5 mm plate. | 132.0 x 20.0 x 5.0 |
| cylinder_pin_strip.step/.stl | Round hole test, pins | 8 pins, diameter 10.00 mm, 8 mm tall, on a 1.5 mm base strip. | 132.0 x 10.0 x 9.5 |
| screw_hole_plate.step/.stl | Screw hole test | 8 holes, diameter = 3.00 + g (M3 nominal major diameter), 6 mm plate. | 100.0 x 16.0 x 6.0 |
| wall_thickness_test.step/.stl | Wall thickness test | 8 free-standing walls 20 mm long, 15 mm high, thickness 0.4 0.6 0.8 1.0 1.2 1.6 2.0 2.4 mm (left to right) on a 1.5 mm base. | 46.0 x 28.0 x 16.5 |
| sliding_fit_set.step/.stl | Sliding fit test | Rail 10.00 x 6.00 x 120 mm plus 8 loose sliders with a channel (10.00+g) x (6.00+g) x 14 mm long; slider label = g in hundredths of mm. Each slider's channel runs along X and is open on the underside, so the channel roof is a ~10 mm bridge when printed as modelled; slide the rail through the channel. | 120.0 x 61.3 x 9.5 |

## Measuring and feedback

After printing, record for each g: does the mating part enter freely / snug / not at all, plus caliper measurements of the printed hole or slot (mm) and the printed pin/tab/rail. Report material, filament brand, nozzle temperature, layer height, speed and print orientation so a material/tolerance database can be built in a later phase.
