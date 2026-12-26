# Assembly and clearance analysis

`ai_cad.validation.assembly` extends the B4 `Assembly`:

* `analyze_pair(asm, a, b, rule)` → `CLEARANCE | TOUCHING | INTERFERENCE | UNKNOWN`, exact interference volume (OCC boolean), minimum distance and closest points, contact area, local interference regions.
* `PairRule` declares intended contact (`allowed_contact`) or an intended interference (press fit, bounded `max_interference_mm3`); intended contact is not reported as interference.
* `fit_analysis(shaft, hole)` – cylinder/hole radial gap, axis offset and engagement; `fit_findings` evaluates it against the material rules.
* `tolerance_band` – nominal, worst-case and best-case gap from the (assumed unless measured) dimensional deviations.
* `check_linear_path(asm, moving, direction, distance, step)` – discrete sampling along a straight insertion path. The sample step and the possible missed collisions between samples are written into the finding.
* `connector_opening_check` – connector envelope against an enclosure opening, including plug/cable space.

Interference volume and minimum distance are exact (OCC); path checks are sampled. Intended clearances are not verified physically. No motion solver is provided.
