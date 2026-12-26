# Phase C0 – Baseline & code review

Host: AI-05 (Intel N97 4C/4T, 15.7 GiB RAM, no GPU, Ubuntu 22.04.5, Python 3.10.12, CadQuery 2.7.0, Bambu Studio 02.08.02.61, P1S profile read from `~/printerbot`, read-only).

## 1. Repository state
`git status` at start: clean, HEAD `afcd757` (Phase B). All Phase C work is added on top without rewriting history or the verified Phase A/B modules.

## 2. Baseline tests
Command: `.venv/bin/python -m pytest` (log `reports/data/c0_baseline_tests.log`, time `-v` output in the same file).
Result: **180 passed** (72 + 72 + 36 dots), exit 0, wall 1:49, max RSS 907,568 KiB.
Caveat (recorded honestly): this run overlapped with my first edit of `slicer/profiles.py`; the whole suite, including the B6 tests, was therefore re-run after all Phase C changes (section 6 of `phase_c11_integration_benchmark.md`). One B6 test (`test_effective_build_volume_differs_from_nominal`) initially failed after my edit because I changed an error-message wording it asserts on; the message was adjusted and the test passes unchanged.

## 3. Host state before Phase C work
CPU temp 48 °C (idle sample), MemAvailable 9,994 MiB, swap used 2,167 MiB (other users' processes, untouched), pswpin 449,749, pswpout 1,481,411 (cumulative counters). No P1S/printer process was contacted.

## 4. Review of Phase B leftovers

| Issue | Finding | Phase C action |
|---|---|---|
| Legacy validator used a 256×256×256 nominal volume | Confirmed: `validation/printability.py` hard-codes `(256, 256, 256)`; the slicer SDK used the effective 256×256×250 mm and exclusion rectangle (0,0)–(18,28) | Unified: one `ValidationContext` takes the volume from the PrinterProfile (`BuildVolume.fits/placements` includes the exclusion zone); legacy calls without profile are flagged `nominal` (C1) |
| Wall thickness affected by mesh-edge sampling | Confirmed: single-ray samples near edges give spurious thin readings | New C2 analysis with edge filtering, region clustering, adaptive sampling and REVIEW on coarse sampling |
| Every template yields WARNING/REVIEW | Confirmed. Causes: assumed material rules, `review.physical_fit` (manual), heuristic printability | Kept by design: WARNING/REVIEW cannot become PASS without measured data; each is now traceable by rule id and method |
| Hardware dimensions unverified | Unchanged: marked assumed/unverified in the hardware library | Still unverified (no measurements) |
| Material profiles not measured | Unchanged: all ASSUMED; physical calibration PENDING | C7 reports this explicitly and blocks VERIFIED conclusions |
| Concurrent writes to one project | Confirmed as a risk (read-modify-write of `history.json`) | C10: `flock`-based project lock, unique tmp names, atomic creation; tested with 4 concurrent processes |
| Worker RSS grows with the number of jobs | Confirmed in B9 (in-process worker) | C10: one subprocess per job, recycle limits; measured in C11 |
| CPU 88–92 °C in stress tests | Confirmed in B9; N97 spikes under all-core load | C10 pause/resume thresholds 85/75 °C (read-only, no fan/BIOS changes); C11 stops the stress run at 90 °C |

## 5. Real findings on the Phase A enclosure (first runs of the new engine)
* Base: 4 thin regions ≈0.335 mm near the corner screw bosses, around (±28.8, ±38.7, z≈21).
* Lid: 11 thin regions (down to 0.007 mm) at the lid-lip relief slivers around the boss clearance circles.
These are genuine geometry observations of the unchanged Phase A model; they were not fixed (they are used as correction examples in C9).

## 6. Performance baseline (new engine on `outputs/`, real P1S profile)
quick 3.65 s, full 9.47 s. Full per-template data: `phase_c11_integration_benchmark.md`.

## 7. Status
C0 complete. Nothing in C0 touched a printer or other services.
