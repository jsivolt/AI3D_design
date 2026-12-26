# Phase A6 – FDM Tolerance Calibration Models

**Assumptions, not confirmed:** Bambu Lab P1S, 0.4 mm nozzle, PLA, 0.20 mm layer. Nothing has been printed or measured. **No print was started and no printer was contacted.**

Generated with `python -m ai_cad calibration` (~16 s) into `outputs/calibration/` (STEP + STL each, plus `calibration_dimensions.md`, `validation.json/.md`).

Total clearance g (mm): 0.10, 0.15, 0.20, 0.25, 0.30, 0.35, 0.40, 0.50. For round features g is on the diameter (radial = g/2). Features are labelled by g in hundredths of mm.

| Model | Content | Bbox (mm) |
|---|---|---|
| slot_plate / slot_tab_strip | 8 slots (10+g)×(3+g) and matching 10×3 tabs | 150×24×10 / 150×6×10 |
| cylinder_hole_plate / cylinder_pin_strip | 8 holes Ø10+g, pins Ø10 | 132×20×5 / 132×10×9.5 |
| screw_hole_plate | 8 holes Ø3+g (M3 nominal) | 100×16×6 |
| wall_thickness_test | 8 walls 0.4,0.6,0.8,1.0,1.2,1.6,2.0,2.4 mm | 46×28×16.5 |
| sliding_fit_set | rail 10×6×120 + 8 sliders with channel (10+g)×(6+g) | 120×61.3×9.5 |

Validation of the set: 120 PASS, 3 WARNING, 0 FAIL, 10 REVIEW. Warnings/REVIEW concern thin walls (0.4 mm intentionally) and the slider channel roof bridge (~10 mm) – print orientation should be reviewed in the slicer.

Dimensional accuracy is covered by tests (`tests/test_calibration.py`: hole diameters, screw holes, solid counts, validity).

## Feedback requested after printing
Per g: free / snug / no entry; caliper readings of printed holes, slots, pins, tabs, rail; material, brand, temperatures, layer height, speed, orientation. These feed a later material/tolerance database (Phase B).
