# Phase A4 – Parametric Electronic Enclosure Report

> All dimensions are **sample values for software validation only**. The PCB is a mock board; none of the sizes (including the 12×6 mm USB opening and 0.3 mm clearance) describe real hardware.

## Parameters (`configs/enclosure.yaml`)
enclosure: 60×80×30 mm, wall 2, bottom 2, lid 2, corner radius 3, clearance 0.3. pcb: 50×70×1.6. mounting: M3, standoff 5 mm high, Ø6. features: usb_opening, ventilation, screw_mount = true. Full reference: `docs/parameter_reference.md`.

## Design
- Base height = 30 − lid 2 = 28 mm; interior 56×76; rounded outer corners R3.
- Four corner bosses/standoffs (Ø6, M3 pilot hole), PCB seated at z=7.0–8.6 with 4 mounting holes.
- Lid with inner lip offset by the assembly clearance (0.3 mm), notches for bosses, 4 screw clearance holes, 5 ventilation slots. Lid is removable (screwed).
- 12×6 mm USB opening in the −Y wall.
- Pydantic cross-field validation rejects impossible parameters (exit code 2 from CLI).

## Generated files (`outputs/`)
base.step/.stl, lid.step/.stl (print pose, flipped), pcb_mock.step/.stl, lid_assembly_pose.step, assembly.step, enclosure_params.json.

## Real results
- Generation time ≈ 2.6 s.
- Base bbox 60×80×28, volume 24 330 mm³ (re-imported STEP matches).
- Wall thickness measured 2.000 mm at all probes; lid-lip gap 0.300 mm; PCB lateral clearance 1.243 mm.

## Parameter-change regeneration (executed)
`python -m ai_cad generate --config configs/enclosure.yaml --set enclosure.width_mm=70 --set enclosure.assembly_clearance_mm=0.4 --output /tmp/var` produced all files; base bbox became 70×80×28 (volume 26 970.87 mm³); validation: 0 FAIL (76 PASS, 2 WARNING, 5 REVIEW, 1 SKIPPED). Covered also by `tests/test_enclosure.py`.

## Issues found while developing
- Corner bosses initially protruded 1 mm outside the wall → clipped to the outer envelope.
- Lid exported flipped for printing; a separate assembly-pose file is used for interference checks.
