# Python SDK reference

All lengths mm, angles degrees. Every public function validates its input and raises a subclass of `ai_cad.errors.AiCadError`.
This is a compact index; see the docstrings (`help(ai_cad.<module>)`) and `examples/sdk_quickstart.py` for a runnable tour.

## core
- `Geometry(obj)`: `.native` (cq.Workplane), `.volume`, `.surface_area`, `.center_of_mass`, `.solid_count`, `.is_valid()`, `.bbox()`, `.size`;
  booleans `.union/.cut/.intersect/.intersection_volume` (operators `| - &`); `.translate/.rotate/.mirror/.transform/.move_to`; `.fillet/.chamfer/.shell`.
- `Part(name, geometry, material=None, ref_points={}, frames={}, metadata={}, print_geometry=None)`; `Part.printable()` returns the print-pose geometry (or the geometry itself).
- `Frame`, `ExportResult(ok, files, seconds)`, `ValidationResult` (`overall`, `passed`), `SliceResult` (see [slicer_sdk.md](slicer_sdk.md)).

## geometry
`box, rounded_box, cylinder, cone, tube, sphere, extrusion, revolution, polygon_extrusion, regular_polygon, union, cut, intersect, transform, mirror, properties, analytic_volume`.
Primitives are centred in XY with the base on z=0 unless `center=` is given.

## features (`Feature.apply(Geometry) -> Geometry`)
`ThroughHole, BlindHole, Counterbore, Countersink, Slot, Fillet, Chamfer, Shell, Rib, Boss, Standoff, MountingTab, VentilationPattern, Label, LinearPattern, CircularPattern`
plus `linear_pattern`, `circular_pattern`, `apply_all`. Details: [geometry_feature_library.md](geometry_feature_library.md).

## assembly
`Assembly.add(part, name, translation, rotation_deg, placement, fixed)`, `.mate(...)`, `.constrain(kind, a, b, value)`, `.world_geometry`, `.distance`, `.interference_volume`, `.interference_matrix`,
`.check_constraints`, `.clearance_report(min_gap)`, `.exploded(distance, mode, axis, order)`, `.export_step`, `.to_cq`, `.bom`, `.bom_csv`; `to_print_pose`. See [assembly_guide.md](assembly_guide.md).

## hardware
`get_spec, list_specs, spec_table_markdown, clearance_diameter, screw_hole, counterbored_screw_hole, screw_post, heat_set_hole, NutTrap, pcb_envelope, pcb_holes, connector_envelope, connector_cutout, led_hole, button_hole, speaker_cavity, microphone_port, vent_grid, import_step_part`. See [hardware_library.md](hardware_library.md).

## templates
`list_templates()`, `get_template(name)` → `Template` (`.default_config()`, `.config_schema()`, `.describe()`, `.parse(dict)`, `.build(params)`, `.export(out, params, dir)`),
`build_from_config(source, overrides)`, `generate_design(source, out_dir, overrides=None, validate=True, build_volume=None) -> GenerationResult`, `register`. See [template_development.md](template_development.md).

## slicer / materials / projects
`BambuSlicer`, `ProfileSet.from_printerbot()`, `discover_cli`, `BuildVolume`; `MaterialStore`, `MaterialProfile`, `DataStatus`, `import_measurements`, `analyse`; `ProjectStore`, `Project`.
See [slicer_sdk.md](slicer_sdk.md), [material_profiles.md](material_profiles.md), [project_revision_guide.md](project_revision_guide.md).

## utils
`ai_cad.utils.preview.render_png / render_stl_files` (headless PNG), `ai_cad.utils.memory.release_memory()` (gc + `malloc_trim`; recommended between jobs in long-lived workers, see [benchmark.md](benchmark.md)).

## Notes
- The names listed above are the supported surface. Names starting with `_` and anything from `cadquery`/`OCP` are not.
- `export_stl(obj, path, drop_degenerate=True)` removes the zero-area pole triangles OCC emits for spheres/cones (otherwise those meshes are not watertight).
