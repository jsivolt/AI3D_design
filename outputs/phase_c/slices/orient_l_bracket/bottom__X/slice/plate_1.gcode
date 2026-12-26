; HEADER_BLOCK_START
; BambuStudio 02.08.02.61
; model printing time: 16m 47s; total estimated time: 23m 2s
; total layer number: 200
; total filament length [mm] : 1459.95
; total filament volume [cm^3] : 3511.58
; total filament weight [g] : 4.42
; filament_density: 1.26
; filament_diameter: 1.75
; max_z_height: 40.00
; filament: 1
; support_material_on_wipe_tower: 0
; HEADER_BLOCK_END

; CONFIG_BLOCK_START
; accel_to_decel_enable = 0
; accel_to_decel_factor = 50%
; activate_air_filtration = 0
; additional_cooling_fan_speed = 70
; additional_fan_full_speed_layer = 0
; alternate_extra_wall = 0
; ams_filament_load_time_ams = 0
; ams_filament_load_time_ams_lite = 0
; ams_filament_load_time_n3f_s = 0
; ams_filament_unload_time_ams = 0
; ams_filament_unload_time_ams_lite = 0
; ams_filament_unload_time_n3f_s = 0
; apply_scarf_seam_on_circles = 1
; auxiliary_fan = 1
; avoid_crossing_wall_includes_support = 0
; bed_custom_model = 
; bed_custom_texture = 
; bed_exclude_area = 0x0,18x0,18x28,0x28
; bed_heat_soak_area = 
; bed_temperature_formula = by_first_filament
; before_layer_change_gcode = 
; best_object_pos = 0.5,0.5
; bottom_color_penetration_layers = 3
; bottom_shell_layers = 3
; bottom_shell_thickness = 0
; bottom_surface_density = 100%
; bottom_surface_pattern = monotonic
; bridge_angle = 0
; bridge_flow = 1
; bridge_no_support = 0
; bridge_speed = 50
; brim_object_gap = 0.1
; brim_type = auto_brim
; brim_width = 5
; chamber_temperatures = 0
; change_filament_gcode = ;=P1S 20251031=\nM620 S[next_extruder]A\nM204 S9000\nG1 Z{max_layer_z + 3.0} F1200\n\nG1 X70 F21000\nG1 Y245\nG1 Y265 F3000\nM400\nM106 P1 S0\nM106 P2 S0\n{if old_filament_temp > 142 && next_extruder < 255}\nM104 S[old_filament_temp]\n{endif}\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E-{retraction_distances_when_cut[previous_extruder]} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\n{else}\nM620.11 S0\n{endif}\nM400\nG1 X90 F3000\nG1 Y255 F4000\nG1 X100 F5000\nG1 X120 F15000\nG1 X20 Y50 F21000\nG1 Y-3\n{if toolchange_count == 2}\n; get travel path for change filament\nM620.1 X[travel_point_1_x] Y[travel_point_1_y] F21000 P0\nM620.1 X[travel_point_2_x] Y[travel_point_2_y] F21000 P1\nM620.1 X[travel_point_3_x] Y[travel_point_3_y] F21000 P2\n{endif}\nM620.1 E F{flush_volumetric_speeds[previous_extruder]/2.4053*60} T{flush_temperatures[previous_extruder]}\nT[next_extruder]\nM620.1 E F{flush_volumetric_speeds[next_extruder]/2.4053*60} T{flush_temperatures[next_extruder]}\n\n{if next_extruder < 255}\n{if long_retractions_when_cut[previous_extruder]}\nM620.11 S1 I[previous_extruder] E{retraction_distances_when_cut[previous_extruder]} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nM628 S1\nG92 E0\nG1 E{retraction_distances_when_cut[previous_extruder]} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nM400\nM629 S1\n{else}\nM620.11 S0\n{endif}\nG92 E0\n{if flush_length_1 > 1}\nM83\n; FLUSH_START\n; always use highest temperature to flush\nM400\n{if filament_type[next_extruder] == \"PETG\"}\nM109 S260\n{elsif filament_type[next_extruder] == \"PVA\"}\nM109 S210\n{else}\nM109 S{flush_temperatures[next_extruder]}\n{endif}\n{if flush_length_1 > 23.7}\nG1 E23.7 F{flush_volumetric_speeds[previous_extruder]/2.4053*60} ; do not need pulsatile flushing for start part\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{(flush_length_1 - 23.7) * 0.02} F50\nG1 E{(flush_length_1 - 23.7) * 0.23} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\n{else}\nG1 E{flush_length_1} F{flush_volumetric_speeds[previous_extruder]/2.4053*60}\n{endif}\n; FLUSH_END\nG1 E-[old_retract_length_toolchange] F1800\nG1 E[old_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_2 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\nG1 E{flush_length_2 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_2 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_3 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\nG1 E{flush_length_3 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_3 * 0.02} F50\n; FLUSH_END\nG1 E-[new_retract_length_toolchange] F1800\nG1 E[new_retract_length_toolchange] F300\n{endif}\n\n{if flush_length_4 > 1}\n\nG91\nG1 X3 F12000; move aside to extrude\nG90\nM83\n\n; FLUSH_START\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\nG1 E{flush_length_4 * 0.18} F{flush_volumetric_speeds[next_extruder]/2.4053*60}\nG1 E{flush_length_4 * 0.02} F50\n; FLUSH_END\n{endif}\n; FLUSH_START\nM400\nM109 S[new_filament_temp]\nG1 E2 F{flush_volumetric_speeds[next_extruder]/2.4053*60} ;Compensate for filament spillage during waiting temperature\n; FLUSH_END\nM400\nG92 E0\nG1 E-[new_retract_length_toolchange] F1800\nM106 P1 S255\nM400 S3\n\nG1 X70 F5000\nG1 X90 F3000\nG1 Y255 F4000\nG1 X105 F5000\nG1 Y265 F5000\nG1 X70 F10000\nG1 X100 F5000\nG1 X70 F10000\nG1 X100 F5000\n\nG1 X70 F10000\nG1 X80 F15000\nG1 X60\nG1 X80\nG1 X60\nG1 X80 ; shake to put down garbage\nG1 X100 F5000\nG1 X165 F15000; wipe and shake\nG1 Y256 ; move Y to aside, prevent collision\nM400\nG1 Z{max_layer_z + 3.0} F3000\n{if layer_z <= (initial_layer_print_height + 0.001)}\nM204 S[initial_layer_acceleration]\n{else}\nM204 S[default_acceleration]\n{endif}\n{else}\nG1 X[x_after_toolchange] Y[y_after_toolchange] Z[z_after_toolchange] F12000\n{endif}\nM621 S[next_extruder]A\n
; circle_compensation_manual_offset = 0
; circle_compensation_speed = 200
; close_additional_fan_first_x_layers = 1
; close_fan_the_first_x_layers = 1
; compatible_printers_condition = 
; complete_print_exhaust_fan_speed = 70
; cool_plate_temp = 35
; cool_plate_temp_initial_layer = 35
; cooling_filter_enabled = 0
; cooling_perimeter_transition_distance = 10
; cooling_slowdown_logic = uniform_cooling
; counter_coef_1 = 0
; counter_coef_2 = 0.008
; counter_coef_3 = -0.041
; counter_limit_max = 0.033
; counter_limit_min = -0.035
; counterbore_hole_bridging = none
; curr_bed_type = Cool Plate
; default_acceleration = 10000
; default_ams_type = -1
; default_filament_colour = ""
; default_filament_profile = "Bambu PLA Basic @BBL P1S 0.4 nozzle"
; default_jerk = 0
; default_nozzle_volume_type = Standard
; default_print_profile = 0.20mm Standard @BBL X1C
; deretraction_speed = 30
; detect_floating_vertical_shell = 1
; detect_narrow_internal_solid_infill = 1
; detect_overhang_wall = 1
; detect_thin_wall = 0
; diameter_limit = 50
; different_settings_to_system = ;;
; draft_shield = disabled
; during_print_exhaust_fan_speed = 70
; elefant_foot_compensation = 0.15
; embedding_wall_into_infill = 0
; enable_arc_fitting = 1
; enable_circle_compensation = 0
; enable_filament_dynamic_map = 0
; enable_height_slowdown = 0
; enable_long_retraction_when_cut = 2
; enable_mixed_color_sublayer = 0
; enable_order_independent_overlap_carving = 0
; enable_overhang_bridge_fan = 1
; enable_overhang_speed = 1
; enable_pre_heating = 0
; enable_pressure_advance = 0
; enable_prime_tower = 1
; enable_support = 0
; enable_support_ironing = 0
; enable_tower_interface_features = 0
; enable_wrapping_detection = 0
; enforce_support_layers = 0
; eng_plate_temp = 0
; eng_plate_temp_initial_layer = 0
; ensure_vertical_shell_thickness = enabled
; exclude_object = 1
; extruder_ams_count = 
; extruder_clearance_dist_to_rod = 33
; extruder_clearance_height_to_lid = 90
; extruder_clearance_height_to_rod = 34
; extruder_clearance_max_radius = 68
; extruder_colour = #018001
; extruder_max_nozzle_count = 1
; extruder_nozzle_stats = 
; extruder_offset = 0x2
; extruder_printable_area = 
; extruder_type = Direct Drive
; extruder_variant_list = "Direct Drive Standard,Direct Drive High Flow"
; fan_cooling_layer_time = 100
; fan_direction = left
; fan_max_speed = 100
; fan_min_speed = 100
; farthest_point_timelapse = 1
; filament_adaptive_volumetric_speed = 0
; filament_adhesiveness_category = 100
; filament_bridge_speed = 25
; filament_change_length = 5
; filament_change_length_nc = 10
; filament_colour = #00AE42
; filament_cooling_before_tower = 0
; filament_cost = 19.99
; filament_density = 1.26
; filament_dev_ams_drying_ams_limitations = 1
; filament_dev_ams_drying_heat_distortion_temperature = 45
; filament_dev_ams_drying_temperature = 45
; filament_dev_ams_drying_time = 12
; filament_dev_chamber_drying_bed_temperature = 70
; filament_dev_chamber_drying_time = 12
; filament_dev_drying_cooling_temperature = 45
; filament_dev_drying_softening_temperature = 50
; filament_diameter = 1.75
; filament_enable_overhang_speed = 1
; filament_end_gcode = "; filament end gcode \n\n"
; filament_extruder_compatibility = 0
; filament_extruder_variant = "Direct Drive Standard"
; filament_flow_ratio = 0.98
; filament_flush_temp = 0
; filament_flush_temp_fast = 0
; filament_flush_volumetric_speed = 0
; filament_ids = GFA00
; filament_is_mixed = 0
; filament_is_support = 0
; filament_long_retractions_when_cut = 1
; filament_map = 1
; filament_map_2 = 0
; filament_map_mode = Auto For Flush
; filament_max_volumetric_speed = 21
; filament_metal_stickiness = None
; filament_minimal_purge_on_wipe_tower = 15
; filament_mixed_components = ""
; filament_mixed_gradient = 0
; filament_mixed_gradient_curve = ""
; filament_mixed_gradient_per_part = 0
; filament_mixed_gradient_range = ""
; filament_mixed_sublayer_ratios = ""
; filament_notes = 
; filament_nozzle_map = 0
; filament_overhang_1_4_speed = 0
; filament_overhang_2_4_speed = 50
; filament_overhang_3_4_speed = 30
; filament_overhang_4_4_speed = 10
; filament_overhang_totally_speed = 10
; filament_pre_cooling_temperature = 0
; filament_pre_cooling_temperature_nc = 0
; filament_preheat_temperature_delta = 10
; filament_prime_volume = 30
; filament_prime_volume_nc = 60
; filament_printable = 3
; filament_ramming_travel_time = 0
; filament_ramming_travel_time_nc = 0
; filament_ramming_volumetric_speed = -1
; filament_ramming_volumetric_speed_nc = -1
; filament_retract_length_nc = 14
; filament_retraction_distances_when_cut = 18
; filament_scarf_gap = 0%
; filament_scarf_height = 10%
; filament_scarf_length = 10
; filament_scarf_seam_type = none
; filament_self_index = 1
; filament_settings_id = "Bambu PLA Basic @BBL P1S 0.4 nozzle"
; filament_shrink = 100%
; filament_soluble = 0
; filament_start_gcode = "; filament start gcode\n{if  (bed_temperature[current_extruder] >55)||(bed_temperature_initial_layer[current_extruder] >55)}M106 P3 S200\n{elsif(bed_temperature[current_extruder] >50)||(bed_temperature_initial_layer[current_extruder] >50)}M106 P3 S150\n{elsif(bed_temperature[current_extruder] >45)||(bed_temperature_initial_layer[current_extruder] >45)}M106 P3 S50\n{endif}\nM142 P1 R35 S40\n{if activate_air_filtration[current_extruder] && support_air_filtration}\nM106 P3 S{during_print_exhaust_fan_speed_num[current_extruder]} \n{endif}"
; filament_tower_interface_pre_extrusion_dist = 10
; filament_tower_interface_pre_extrusion_length = 0
; filament_tower_interface_print_temp = -1
; filament_tower_interface_purge_volume = 20
; filament_tower_ironing_area = 4
; filament_type = PLA
; filament_velocity_adaptation_factor = 1
; filament_vendor = "Bambu Lab"
; filament_volume_map = 0
; filename_format = {input_filename_base}_{filament_type[0]}_{print_time}.gcode
; fill_multiline = 1
; filter_out_gap_fill = 0
; first_layer_print_sequence = 0
; first_x_layer_fan_speed = 0
; first_x_layer_part_fan_speed = 0
; flush_into_infill = 0
; flush_into_objects = 0
; flush_into_support = 1
; flush_multiplier = 1
; flush_multiplier_fast = 1.2
; flush_volumes_matrix = 0,280,280,280,280,0,280,280,280,280,0,280,280,280,280,0
; flush_volumes_vector = 140,140,140,140,140,140,140,140
; full_fan_speed_layer = 0
; fuzzy_skin = none
; fuzzy_skin_first_layer = 0
; fuzzy_skin_mode = displacement
; fuzzy_skin_noise_type = classic
; fuzzy_skin_octaves = 4
; fuzzy_skin_persistence = 0.5
; fuzzy_skin_point_distance = 0.8
; fuzzy_skin_scale = 1
; fuzzy_skin_thickness = 0.3
; gap_infill_speed = 250
; gcode_add_line_number = 0
; gcode_flavor = marlin
; grab_length = 0
; group_algo_with_time = 0
; has_filament_switcher = 0
; has_scarf_joint_seam = 0
; head_wrap_detect_zone = 
; hole_coef_1 = 0
; hole_coef_2 = -0.008
; hole_coef_3 = 0.23415
; hole_limit_max = 0.22
; hole_limit_min = 0.088
; hot_plate_temp = 55
; hot_plate_temp_initial_layer = 55
; hotend_cooling_rate = 2
; hotend_heating_rate = 2
; impact_strength_z = 13.8
; independent_support_layer_height = 1
; infill_combination = 0
; infill_direction = 45
; infill_instead_top_bottom_surfaces = 0
; infill_jerk = 9
; infill_lock_depth = 1
; infill_rotate_step = 0
; infill_shift_step = 0.4
; infill_wall_overlap = 15%
; inherits_group = ;;
; initial_layer_acceleration = 500
; initial_layer_flow_ratio = 1
; initial_layer_infill_speed = 105
; initial_layer_jerk = 9
; initial_layer_line_width = 0.5
; initial_layer_print_height = 0.2
; initial_layer_speed = 50
; initial_layer_travel_acceleration = 6000
; inner_wall_acceleration = 0
; inner_wall_jerk = 9
; inner_wall_line_width = 0.45
; inner_wall_speed = 300
; interface_shells = 0
; interlocking_beam = 0
; interlocking_beam_layer_count = 2
; interlocking_beam_width = 0.8
; interlocking_boundary_avoidance = 2
; interlocking_depth = 2
; interlocking_orientation = 22.5
; internal_bridge_support_thickness = 0.8
; internal_solid_infill_line_width = 0.42
; internal_solid_infill_pattern = zig-zag
; internal_solid_infill_speed = 250
; ironing_direction = 45
; ironing_fan_speed = -1
; ironing_flow = 10%
; ironing_inset = 0.21
; ironing_pattern = zig-zag
; ironing_spacing = 0.15
; ironing_speed = 30
; ironing_type = no ironing
; is_infill_first = 0
; layer_change_gcode = ; layer num/total_layer_count: {layer_num+1}/[total_layer_count]\n; update layer progress\nM73 L{layer_num+1}\nM991 S0 P{layer_num} ;notify layer change
; layer_height = 0.2
; line_width = 0.42
; locked_skeleton_infill_pattern = zigzag
; locked_skin_infill_pattern = crosszag
; long_retractions_when_cut = 0
; long_retractions_when_ec = 0
; machine_bed_mass_Y = 0
; machine_end_gcode = ;===== date: 20230428 =====================\nM400 ; wait for buffer to clear\nG92 E0 ; zero the extruder\nG1 E-0.8 F1800 ; retract\nG1 Z{max_layer_z + 0.5} F900 ; lower z a little\nG1 X65 Y245 F12000 ; move to safe pos \nG1 Y265 F3000\n\nG1 X65 Y245 F12000\nG1 Y265 F3000\nM140 S0 ; turn off bed\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off remote part cooling fan\nM106 P3 S0 ; turn off chamber cooling fan\n\nG1 X100 F12000 ; wipe\n; pull back filament to AMS\nM620 S255\nG1 X20 Y50 F12000\nG1 Y-3\nT255\nG1 X65 F12000\nG1 Y265\nG1 X100 F12000 ; wipe\nM621 S255\nM104 S0 ; turn off hotend\n\nM622.1 S1 ; for prev firware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\n    M400 ; wait all motion done\n    M991 S0 P-1 ;end smooth timelapse at safe pos\n    M400 S3 ;wait for last picture to be taken\nM623; end of \"timelapse_record_flag\"\n\nM400 ; wait all motion done\nM17 S\nM17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom\n{if (max_layer_z + 100.0) < 250}\n    G1 Z{max_layer_z + 100.0} F600\n    G1 Z{max_layer_z +98.0}\n{else}\n    G1 Z250 F600\n    G1 Z248\n{endif}\nM400 P100\nM17 R ; restore z current\n\nM220 S100  ; Reset feedrate magnitude\nM201.2 K1.0 ; Reset acc magnitude\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 0\n\nM17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power\n
; machine_hotend_change_time = 0
; machine_load_filament_time = 29
; machine_max_acceleration_e = 5000,5000
; machine_max_acceleration_extruding = 20000,20000
; machine_max_acceleration_retracting = 5000,5000
; machine_max_acceleration_travel = 9000,9000
; machine_max_acceleration_x = 20000,20000
; machine_max_acceleration_y = 20000,20000
; machine_max_acceleration_z = 500,500
; machine_max_force_Y = 0
; machine_max_jerk_e = 2.5,2.5
; machine_max_jerk_x = 9,9
; machine_max_jerk_y = 9,9
; machine_max_jerk_z = 3,3
; machine_max_printed_mass = 0
; machine_max_speed_e = 30,30
; machine_max_speed_x = 500,500
; machine_max_speed_y = 500,500
; machine_max_speed_z = 20,20
; machine_min_extruding_rate = 0
; machine_min_travel_rate = 0
; machine_pause_gcode = M400 U1
; machine_prepare_compensation_time = 260
; machine_start_gcode = ;===== machine: P1S-0.4 ========================\n;===== date: 20251031 =====================\n;===== turn on the HB fan & MC board fan =================\nM104 S75 ;set extruder temp to turn on the HB fan and prevent filament oozing from nozzle\nM710 A1 S255 ;turn on MC fan by default(P1S)\n;===== reset machine status =================\nM290 X40 Y40 Z2.6666666\nG91\nM17 Z0.4 ; lower the z-motor current\nG380 S2 Z30 F300 ; G380 is same as G38; lower the hotbed , to prevent the nozzle is below the hotbed\nG380 S2 Z-25 F300 ;\nG1 Z5 F300;\nG90\nM17 X1.2 Y1.2 Z0.75 ; reset motor current to default\nM960 S5 P1 ; turn on logo lamp\nG90\nM220 S100 ;Reset Feedrate\nM221 S100 ;Reset Flowrate\nM73.2   R1.0 ;Reset left time magnitude\nM1002 set_gcode_claim_speed_level : 5\nM221 X0 Y0 Z0 ; turn off soft endstop to prevent protential logic problem\nG29.1 Z{+0.0} ; clear z-trim value first\nM204 S10000 ; init ACC set to 10m/s^2\n\n;===== heatbed preheat ====================\nM1002 gcode_claim_action:54\nM140 S[bed_temperature_initial_layer_single] ;set bed temp\nM190 S[bed_temperature_initial_layer_single] ;wait for bed temp\n\n\n\n;=============turn on fans to prevent PLA jamming=================\n{if filament_type[initial_extruder]==\"PLA\"}\n    {if (bed_temperature[initial_extruder] >45)||(bed_temperature_initial_layer[initial_extruder] >45)}\n    M106 P3 S180\n    {endif};Prevent PLA from jamming\n{endif}\nM106 P2 S100 ; turn on big fan ,to cool down toolhead\n\n;===== prepare print temperature and material ==========\nM104 S[nozzle_temperature_initial_layer] ;set extruder temp\nG91\nG0 Z10 F1200\nG90\nG28 X\nM975 S1 ; turn on\nG1 X60 F12000\nG1 Y245\nG1 Y265 F3000\nM620 M\nM620 S[initial_extruder]A   ; switch material if AMS exist\n    M109 S[nozzle_temperature_initial_layer]\n    G1 X120 F12000\n\n    G1 X20 Y50 F12000\n    G1 Y-3\n    T[initial_extruder]\n    G1 X54 F12000\n    G1 Y265\n    M400\nM621 S[initial_extruder]A\nM620.1 E F{flush_volumetric_speeds[initial_no_support_extruder]/2.4053*60} T{flush_temperatures[initial_no_support_extruder]}\n\n\nM412 S1 ; ===turn on filament runout detection===\n\nM109 S250 ;set nozzle to common flush temp\nM106 P1 S0\nG92 E0\nG1 E50 F200\nM400\nM104 S[nozzle_temperature_initial_layer]\nG92 E0\nG1 E50 F200\nM400\nM106 P1 S255\nG92 E0\nG1 E5 F300\nM109 S{nozzle_temperature_initial_layer[initial_extruder]-20} ; drop nozzle temp, make filament shink a bit\nG92 E0\nG1 E-0.5 F300\n\nG1 X70 F9000\nG1 X76 F15000\nG1 X65 F15000\nG1 X76 F15000\nG1 X65 F15000; shake to put down garbage\nG1 X80 F6000\nG1 X95 F15000\nG1 X80 F15000\nG1 X165 F15000; wipe and shake\nM400\nM106 P1 S0\n;===== prepare print temperature and material end =====\n\n\n;===== wipe nozzle ===============================\nM1002 gcode_claim_action : 14\nM975 S1\nM106 S255\nG1 X65 Y230 F18000\nG1 Y264 F6000\nM109 S{nozzle_temperature_initial_layer[initial_extruder]-20}\nG1 X100 F18000 ; first wipe mouth\n\nG0 X135 Y253 F20000  ; move to exposed steel surface edge\nG28 Z P0 T300; home z with low precision,permit 300deg temperature\nG29.2 S0 ; turn off ABL\nG0 Z5 F20000\n\nG1 X60 Y265\nG92 E0\nG1 E-0.5 F300 ; retrack more\nG1 X100 F5000; second wipe mouth\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X100 F5000\nG1 X70 F15000\nG1 X90 F5000\nG0 X128 Y261 Z-1.5 F20000  ; move to exposed steel surface and stop the nozzle\nM104 S140 ; set temp down to heatbed acceptable\nM106 S255 ; turn on fan (G28 has turn off fan)\n\nM221 S; push soft endstop status\nM221 Z0 ;turn off Z axis endstop\nG0 Z0.5 F20000\nG0 X125 Y259.5 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y262.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y260.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y262.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y260.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y261.5\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 Z0.5 F20000\nG0 X125 Y261.0\nG0 Z-1.01\nG0 X131 F211\nG0 X124\nG0 X128\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\nG2 I0.5 J0 F300\n\nM109 S140 ; wait nozzle temp down to heatbed acceptable\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\nG2 I0.5 J0 F3000\n\nM221 R; pop softend status\nG1 Z10 F1200\nM400\nG1 Z10\nG1 F30000\nG1 X230 Y15\nG29.2 S1 ; turn on ABL\n;G28 ; home again after hard wipe mouth\nM106 S0 ; turn off fan , too noisy\n;===== wipe nozzle end ================================\n\n\n;===== bed leveling ==================================\nM1002 judge_flag g29_before_print_flag\nM622 J1\n\n    M1002 gcode_claim_action : 1\n    G29 A X{first_layer_print_min[0]} Y{first_layer_print_min[1]} I{first_layer_print_size[0]} J{first_layer_print_size[1]}\n    M400\n    M500 ; save cali data\n\nM623\n;===== bed leveling end ================================\n\n;===== home after wipe mouth============================\nM1002 judge_flag g29_before_print_flag\nM622 J0\n\n    M1002 gcode_claim_action : 13\n    G28\n\nM623\n;===== home after wipe mouth end =======================\n\nM975 S1 ; turn on vibration supression\n\n\n;=============turn on fans to prevent PLA jamming=================\n{if filament_type[initial_extruder]==\"PLA\"}\n    {if (bed_temperature[initial_extruder] >45)||(bed_temperature_initial_layer[initial_extruder] >45)}\n    M106 P3 S180\n    {endif};Prevent PLA from jamming\n{endif}\nM106 P2 S100 ; turn on big fan ,to cool down toolhead\n\n\nM104 S{nozzle_temperature_initial_layer[initial_extruder]} ; set extrude temp earlier, to reduce wait time\n\n;===== mech mode fast check============================\nG1 X128 Y128 Z10 F20000\nM400 P200\nM970.3 Q1 A7 B30 C80  H15 K0\nM974 Q1 S2 P0\n\nG1 X128 Y128 Z10 F20000\nM400 P200\nM970.3 Q0 A7 B30 C90 Q0 H15 K0\nM974 Q0 S2 P0\n\nM975 S1\nG1 F30000\nG1 X230 Y15\nG28 X ; re-home XY\n;===== fmech mode fast check============================\n\n\n;===== nozzle load line ===============================\nM975 S1\nG90\nM83\nT1000\nG1 X18.0 Y1.0 Z0.8 F18000;Move to start position\nM109 S{nozzle_temperature_initial_layer[initial_extruder]}\nG1 Z0.2\nG0 E2 F300\nG0 X240 E15 F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nG0 Y11 E0.700 F{outer_wall_volumetric_speed/(0.3*0.5)/ 4 * 60}\nG0 X239.5\nG0 E0.2\nG0 Y1.5 E0.700\nG0 X18 E15 F{outer_wall_volumetric_speed/(0.3*0.5)     * 60}\nM400\n\n;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==\n;curr_bed_type={curr_bed_type}\n{if curr_bed_type==\"Textured PEI Plate\"}\nG29.1 Z{-0.04} ; for Textured PEI Plate\n{endif}\n;========turn off light and wait extrude temperature =============\nM1002 gcode_claim_action : 0\nM106 S0 ; turn off fan\nM106 P2 S0 ; turn off big fan\nM106 P3 S0 ; turn off chamber fan\n\nM975 S1 ; turn on mech mode supression\n
; machine_switch_extruder_time = 0
; machine_unload_filament_time = 28
; master_extruder_id = 1
; max_bridge_length = 0
; max_layer_height = 0.28
; max_travel_detour_distance = 0
; min_bead_width = 85%
; min_feature_size = 25%
; min_layer_height = 0.08
; minimum_sparse_infill_area = 15
; mmu_segmented_region_interlocking_depth = 0
; mmu_segmented_region_max_width = 0
; monotonic_travel_into_wall = 0%
; no_slow_down_for_cooling_on_outwalls = 0
; nozzle_diameter = 0.4
; nozzle_flush_dataset = 0
; nozzle_height = 4.2
; nozzle_temperature = 220
; nozzle_temperature_initial_layer = 220
; nozzle_temperature_range_high = 240
; nozzle_temperature_range_low = 190
; nozzle_type = stainless_steel
; nozzle_volume = 107
; nozzle_volume_type = Standard
; only_one_wall_first_layer = 0
; ooze_prevention = 0
; other_layers_print_sequence = 0
; other_layers_print_sequence_nums = 0
; outer_wall_acceleration = 5000
; outer_wall_jerk = 9
; outer_wall_line_width = 0.42
; outer_wall_speed = 200
; overhang_1_4_speed = 0
; overhang_2_4_speed = 50
; overhang_3_4_speed = 30
; overhang_4_4_speed = 10
; overhang_fan_speed = 100
; overhang_fan_threshold = 50%
; overhang_threshold_participating_cooling = 95%
; overhang_totally_speed = 10
; override_filament_scarf_seam_setting = 0
; override_process_overhang_speed = 0
; physical_extruder_map = 0
; post_process = 
; pre_start_fan_time = 0
; precise_outer_wall = 0
; precise_z_height = 0
; pressure_advance = 0.02
; prime_tower_brim_width = 3
; prime_tower_enable_framework = 0
; prime_tower_extra_rib_length = 0
; prime_tower_fillet_wall = 1
; prime_tower_flat_ironing = 0
; prime_tower_infill_gap = 150%
; prime_tower_lift_height = -1
; prime_tower_lift_speed = 90
; prime_tower_max_speed = 90
; prime_tower_rib_wall = 1
; prime_tower_rib_width = 8
; prime_tower_skip_points = 1
; prime_tower_width = 35
; prime_volume_mode = Default
; print_compatible_printers = "Bambu Lab X1 Carbon 0.4 nozzle";"Bambu Lab X1 0.4 nozzle";"Bambu Lab P1S 0.4 nozzle";"Bambu Lab X1E 0.4 nozzle"
; print_extruder_id = 1
; print_extruder_variant = "Direct Drive Standard"
; print_flow_ratio = 1
; print_in_clockwise = 0
; print_sequence = by layer
; print_settings_id = 0.20mm Standard @BBL X1C
; printable_area = 0x0,256x0,256x256,0x256
; printable_height = 250
; printer_extruder_id = 1
; printer_extruder_variant = "Direct Drive Standard"
; printer_model = Bambu Lab P1S
; printer_notes = 
; printer_settings_id = Bambu Lab P1S 0.4 nozzle
; printer_structure = corexy
; printer_technology = FFF
; printer_variant = 0.4
; printing_by_object_gcode = 
; process_notes = 
; raft_contact_distance = 0.1
; raft_expansion = 1.5
; raft_first_layer_density = 90%
; raft_first_layer_expansion = -1
; raft_layers = 0
; reduce_crossing_wall = 0
; reduce_fan_stop_start_freq = 1
; reduce_infill_retraction_mode = Auto
; required_nozzle_HRC = 3
; resolution = 0.012
; retract_before_wipe = 0%
; retract_length_toolchange = 2
; retract_lift_above = 0
; retract_lift_below = 249
; retract_restart_extra = 0
; retract_restart_extra_toolchange = 0
; retract_when_changing_layer = 1
; retraction_distances_when_cut = 18
; retraction_distances_when_ec = 0
; retraction_length = 0.8
; retraction_minimum_travel = 1
; retraction_speed = 30
; role_base_wipe_speed = 1
; scan_first_layer = 0
; scarf_angle_threshold = 155
; seam_gap = 15%
; seam_placement_away_from_overhangs = 0
; seam_position = aligned
; seam_slope_conditional = 1
; seam_slope_entire_loop = 0
; seam_slope_gap = 0
; seam_slope_inner_walls = 1
; seam_slope_min_length = 10
; seam_slope_start_height = 10%
; seam_slope_steps = 10
; seam_slope_type = none
; silent_mode = 0
; single_extruder_multi_material = 1
; skeleton_infill_density = 15%
; skeleton_infill_line_width = 0.45
; skin_infill_density = 15%
; skin_infill_depth = 2
; skin_infill_line_width = 0.45
; skirt_distance = 2
; skirt_height = 1
; skirt_loops = 0
; skirt_per_object = 1
; slice_closing_radius = 0.049
; slicing_mode = regular
; slow_down_for_layer_cooling = 1
; slow_down_layer_time = 4
; slow_down_min_speed = 20
; slowdown_end_acc = 100000
; slowdown_end_height = 400
; slowdown_end_speed = 1000
; slowdown_start_acc = 100000
; slowdown_start_height = 0
; slowdown_start_speed = 1000
; small_perimeter_speed = 50%
; small_perimeter_threshold = 0
; smooth_coefficient = 150
; smooth_speed_discontinuity_area = 1
; solid_infill_filament = 0
; sparse_infill_acceleration = 100%
; sparse_infill_anchor = 400%
; sparse_infill_anchor_max = 20
; sparse_infill_density = 15%
; sparse_infill_filament = 0
; sparse_infill_lattice_angle_1 = -45
; sparse_infill_lattice_angle_2 = 45
; sparse_infill_line_width = 0.45
; sparse_infill_pattern = grid
; sparse_infill_speed = 270
; spiral_mode = 0
; spiral_mode_max_xy_smoothing = 200%
; spiral_mode_smooth = 0
; standby_temperature_delta = -5
; start_end_points = 30x-3,54x245
; supertack_plate_temp = 45
; supertack_plate_temp_initial_layer = 45
; support_air_filtration = 0
; support_angle = 0
; support_base_pattern = default
; support_base_pattern_spacing = 2.5
; support_bottom_interface_spacing = 0.5
; support_bottom_z_distance = 0.2
; support_chamber_temp_control = 0
; support_cooling_filter = 0
; support_critical_regions_only = 0
; support_expansion = 0
; support_fast_purge_mode = 0
; support_filament = 0
; support_interface_bottom_layers = 2
; support_interface_filament = 0
; support_interface_loop_pattern = 0
; support_interface_not_for_body = 1
; support_interface_pattern = auto
; support_interface_spacing = 0.5
; support_interface_speed = 80
; support_interface_top_layers = 2
; support_ironing_direction = 0
; support_ironing_flow = 10%
; support_ironing_inset = 0
; support_ironing_pattern = zig-zag
; support_ironing_spacing = 0.15
; support_ironing_speed = 30
; support_line_width = 0.42
; support_object_first_layer_gap = 0.2
; support_object_skip_flush = 0
; support_object_xy_distance = 0.35
; support_on_build_plate_only = 0
; support_remove_small_overhang = 1
; support_speed = 150
; support_style = default
; support_threshold_angle = 30
; support_top_z_distance = 0.2
; support_type = tree(auto)
; symmetric_infill_y_axis = 0
; temperature_vitrification = 45
; template_custom_gcode = 
; textured_plate_temp = 55
; textured_plate_temp_initial_layer = 55
; thick_bridges = 0
; thumbnail_size = 50x50
; time_lapse_gcode = ;========Date 20250206========\n; SKIPPABLE_START\n; SKIPTYPE: timelapse\nM622.1 S1 ; for prev firmware, default turned on\nM1002 judge_flag timelapse_record_flag\nM622 J1\n{if timelapse_type == 0} ; timelapse without wipe tower\nM971 S11 C10 O0\nM1004 S5 P1  ; external shutter\n{elsif timelapse_type == 1} ; timelapse with wipe tower\nG92 E0\nG1 X65 Y245 F20000 ; move to safe pos\nG17\nG2 Z{layer_z} I0.86 J0.86 P1 F20000\nG1 Y265 F3000\nM400\nM1004 S5 P1  ; external shutter\nM400 P300\nM971 S11 C11 O0\nG92 E0\nG1 X100 F5000\nG1 Y255 F20000\n{endif}\nM623\n; SKIPPABLE_END
; timelapse_type = 0
; top_area_threshold = 200%
; top_color_penetration_layers = 5
; top_one_wall_type = all top
; top_shell_layers = 5
; top_shell_thickness = 1
; top_solid_infill_flow_ratio = 1
; top_surface_acceleration = 2000
; top_surface_density = 100%
; top_surface_jerk = 9
; top_surface_line_width = 0.42
; top_surface_pattern = monotonicline
; top_surface_speed = 200
; top_z_overrides_xy_distance = 0
; travel_acceleration = 10000
; travel_jerk = 9
; travel_short_distance_acceleration = 250
; travel_speed = 500
; travel_speed_z = 0
; tree_support_branch_angle = 45
; tree_support_branch_diameter = 2
; tree_support_branch_diameter_angle = 5
; tree_support_branch_distance = 5
; tree_support_wall_count = -1
; upward_compatible_machine = "Bambu Lab P1P 0.4 nozzle";"Bambu Lab X1 0.4 nozzle";"Bambu Lab X1 Carbon 0.4 nozzle";"Bambu Lab X1E 0.4 nozzle";"Bambu Lab A1 0.4 nozzle";"Bambu Lab H2D 0.4 nozzle";"Bambu Lab H2D Pro 0.4 nozzle";"Bambu Lab H2S 0.4 nozzle";"Bambu Lab P2S 0.4 nozzle";"Bambu Lab H2C 0.4 nozzle";"Bambu Lab X2D 0.4 nozzle";"Bambu Lab A2L 0.4 nozzle"
; use_firmware_retraction = 0
; use_relative_e_distances = 1
; vertical_shell_speed = 80%
; volumetric_speed_coefficients = "0 0 0 0 0 0"
; wall_distribution_count = 1
; wall_filament = 0
; wall_generator = classic
; wall_loops = 2
; wall_sequence = inner wall/outer wall
; wall_transition_angle = 10
; wall_transition_filter_deviation = 25%
; wall_transition_length = 100%
; wipe = 1
; wipe_distance = 2
; wipe_speed = 80%
; wipe_tower_no_sparse_layers = 0
; wipe_tower_rotation_angle = 0
; wipe_tower_x = 15
; wipe_tower_y = 220
; wrapping_detection_gcode = 
; wrapping_detection_layers = 20
; wrapping_exclude_area = 
; xy_contour_compensation = 0
; xy_hole_compensation = 0
; z_direction_outwall_speed_continuous = 0
; z_hop = 0.4
; z_hop_types = Auto Lift
; CONFIG_BLOCK_END

; EXECUTABLE_BLOCK_START
M73 P0 R23
M201 X20000 Y20000 Z500 E5000
M203 X500 Y500 Z20 E30
M204 P20000 R5000 T20000
M205 X9.00 Y9.00 Z3.00 E2.50
M106 S0
M106 P2 S0
; FEATURE: Custom
;===== machine: P1S-0.4 ========================
;===== date: 20251031 =====================
;===== turn on the HB fan & MC board fan =================
M104 S75 ;set extruder temp to turn on the HB fan and prevent filament oozing from nozzle
M710 A1 S255 ;turn on MC fan by default(P1S)
;===== reset machine status =================
M290 X40 Y40 Z2.6666666
G91
M17 Z0.4 ; lower the z-motor current
G380 S2 Z30 F300 ; G380 is same as G38; lower the hotbed , to prevent the nozzle is below the hotbed
G380 S2 Z-25 F300 ;
G1 Z5 F300;
G90
M17 X1.2 Y1.2 Z0.75 ; reset motor current to default
M960 S5 P1 ; turn on logo lamp
G90
M220 S100 ;Reset Feedrate
M221 S100 ;Reset Flowrate
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 5
M221 X0 Y0 Z0 ; turn off soft endstop to prevent protential logic problem
G29.1 Z0 ; clear z-trim value first
M204 S10000 ; init ACC set to 10m/s^2

;===== heatbed preheat ====================
M1002 gcode_claim_action:54
M140 S35 ;set bed temp
M190 S35 ;wait for bed temp



;=============turn on fans to prevent PLA jamming=================

    ;Prevent PLA from jamming

M106 P2 S100 ; turn on big fan ,to cool down toolhead

;===== prepare print temperature and material ==========
M104 S220 ;set extruder temp
G91
G0 Z10 F1200
G90
G28 X
M975 S1 ; turn on
G1 X60 F12000
G1 Y245
G1 Y265 F3000
M620 M
M620 S0A   ; switch material if AMS exist
    M109 S220
    G1 X120 F12000

M73 P0 R22
    G1 X20 Y50 F12000
    G1 Y-3
    T0
    G1 X54 F12000
    G1 Y265
    M400
M621 S0A
M620.1 E F523.843 T240


M412 S1 ; ===turn on filament runout detection===

M109 S250 ;set nozzle to common flush temp
M106 P1 S0
G92 E0
M73 P2 R22
G1 E50 F200
M400
M104 S220
G92 E0
M73 P21 R18
G1 E50 F200
M400
M106 P1 S255
G92 E0
G1 E5 F300
M109 S200 ; drop nozzle temp, make filament shink a bit
G92 E0
M73 P22 R17
G1 E-0.5 F300

M73 P23 R17
G1 X70 F9000
G1 X76 F15000
G1 X65 F15000
G1 X76 F15000
G1 X65 F15000; shake to put down garbage
G1 X80 F6000
G1 X95 F15000
G1 X80 F15000
G1 X165 F15000; wipe and shake
M400
M106 P1 S0
;===== prepare print temperature and material end =====


;===== wipe nozzle ===============================
M1002 gcode_claim_action : 14
M975 S1
M106 S255
G1 X65 Y230 F18000
G1 Y264 F6000
M109 S200
G1 X100 F18000 ; first wipe mouth

G0 X135 Y253 F20000  ; move to exposed steel surface edge
G28 Z P0 T300; home z with low precision,permit 300deg temperature
G29.2 S0 ; turn off ABL
G0 Z5 F20000

G1 X60 Y265
G92 E0
G1 E-0.5 F300 ; retrack more
G1 X100 F5000; second wipe mouth
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X100 F5000
G1 X70 F15000
G1 X90 F5000
G0 X128 Y261 Z-1.5 F20000  ; move to exposed steel surface and stop the nozzle
M104 S140 ; set temp down to heatbed acceptable
M106 S255 ; turn on fan (G28 has turn off fan)

M221 S; push soft endstop status
M221 Z0 ;turn off Z axis endstop
G0 Z0.5 F20000
G0 X125 Y259.5 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y262.5
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y260.0
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y262.0
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y260.5
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y261.5
G0 Z-1.01
G0 X131 F211
G0 X124
G0 Z0.5 F20000
G0 X125 Y261.0
G0 Z-1.01
G0 X131 F211
G0 X124
G0 X128
G2 I0.5 J0 F300
M73 P24 R17
G2 I0.5 J0 F300
G2 I0.5 J0 F300
G2 I0.5 J0 F300

M109 S140 ; wait nozzle temp down to heatbed acceptable
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000
G2 I0.5 J0 F3000

M221 R; pop softend status
G1 Z10 F1200
M400
G1 Z10
G1 F30000
G1 X230 Y15
G29.2 S1 ; turn on ABL
;G28 ; home again after hard wipe mouth
M106 S0 ; turn off fan , too noisy
;===== wipe nozzle end ================================


;===== bed leveling ==================================
M1002 judge_flag g29_before_print_flag
M622 J1

    M1002 gcode_claim_action : 1
    G29 A X113 Y115.5 I30 J25
    M400
    M500 ; save cali data

M623
;===== bed leveling end ================================

;===== home after wipe mouth============================
M1002 judge_flag g29_before_print_flag
M622 J0

    M1002 gcode_claim_action : 13
    G28

M623
;===== home after wipe mouth end =======================

M975 S1 ; turn on vibration supression


;=============turn on fans to prevent PLA jamming=================

    ;Prevent PLA from jamming

M106 P2 S100 ; turn on big fan ,to cool down toolhead


M104 S220 ; set extrude temp earlier, to reduce wait time

;===== mech mode fast check============================
G1 X128 Y128 Z10 F20000
M400 P200
M970.3 Q1 A7 B30 C80  H15 K0
M974 Q1 S2 P0

G1 X128 Y128 Z10 F20000
M400 P200
M970.3 Q0 A7 B30 C90 Q0 H15 K0
M974 Q0 S2 P0

M975 S1
G1 F30000
G1 X230 Y15
G28 X ; re-home XY
;===== fmech mode fast check============================


;===== nozzle load line ===============================
M975 S1
G90
M83
T1000
G1 X18.0 Y1.0 Z0.8 F18000;Move to start position
M109 S220
G1 Z0.2
G0 E2 F300
G0 X240 E15 F6033.27
G0 Y11 E0.700 F1508.32
G0 X239.5
G0 E0.2
G0 Y1.5 E0.700
G0 X18 E15 F6033.27
M400

;===== for Textured PEI Plate , lower the nozzle as the nozzle was touching topmost of the texture when homing ==
;curr_bed_type=Cool Plate

;========turn off light and wait extrude temperature =============
M1002 gcode_claim_action : 0
M106 S0 ; turn off fan
M106 P2 S0 ; turn off big fan
M106 P3 S0 ; turn off chamber fan

M975 S1 ; turn on mech mode supression
; MACHINE_START_GCODE_END
; filament start gcode

M142 P1 R35 S40
;VT0 H-1
G90
G21
M83 ; use relative distances for extrusion
M981 S1 P20000 ;open spaghetti detector
; CHANGE_LAYER
; Z_HEIGHT: 0.2
; LAYER_HEIGHT: 0.2
G1 E-.8 F1800
; layer num/total_layer_count: 1/200
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
M106 P2 S0
; OBJECT_ID: 15
G1 X120.296 Y125.083 F30000
M204 S6000
G1 Z.4
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
M73 P25 R17
G1 X120.363 Y124.9 E.00727
G3 X122.645 Y123.164 I2.637 J1.098 E.11187
G1 X122.929 Y123.143 E.01062
G3 X120.27 Y125.158 I.071 J2.855 E.53576
G1 X120.276 Y125.14 E.0007
M204 S6000
G1 X120.725 Y125.24 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X120.787 Y125.073 E.00663
G3 X122.701 Y123.618 I2.213 J.926 E.0938
G1 X122.94 Y123.6 E.00892
G3 X120.706 Y125.297 I.06 J2.398 E.44983
; WIPE_START
G1 X120.787 Y125.073 E-.09048
G1 X120.894 Y124.848 E-.09473
G1 X121.158 Y124.461 E-.178
G1 X121.412 Y124.2 E-.13816
G1 X121.8 Y123.921 E-.18162
M73 P26 R17
G1 X121.98 Y123.829 E-.07701
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X128.277 Y128.143 Z.6 F30000
M73 P26 R16
G1 X142.143 Y137.643 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X113.857 Y137.643 E1.05354
G1 X113.857 Y114.357 E.86731
G1 X142.143 Y114.357 E1.05354
G1 X142.143 Y137.583 E.86508
M204 S6000
G1 X142.6 Y138.1 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X113.4 Y138.1 E1.08759
G1 X113.4 Y113.9 E.90136
G1 X142.6 Y113.9 E1.08759
G1 X142.6 Y138.04 E.89912
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
G1 X140.6 Y138.044 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X141.059 Y130.425 Z.6 F30000
G1 X141.96 Y115.474 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50464
G1 F6300
M204 S500
G1 X141.232 Y114.746 E.03874
G1 X140.579 Y114.746 E.02457
G1 X141.754 Y115.921 E.06254
G1 X141.754 Y116.574 E.02457
M73 P27 R16
G1 X139.926 Y114.746 E.09729
G1 X139.273 Y114.746 E.02457
G1 X141.754 Y117.227 E.13203
G1 X141.754 Y117.88 E.02457
G1 X138.62 Y114.746 E.16677
G1 X137.967 Y114.746 E.02457
G1 X141.754 Y118.533 E.20152
G1 X141.754 Y119.186 E.02457
G1 X137.314 Y114.746 E.23626
G1 X136.661 Y114.746 E.02457
G1 X141.754 Y119.839 E.27101
G1 X141.754 Y120.492 E.02457
G1 X136.008 Y114.746 E.30575
G1 X135.355 Y114.746 E.02457
G1 X141.754 Y121.145 E.34049
G1 X141.754 Y121.798 E.02457
G1 X134.702 Y114.746 E.37524
G1 X134.049 Y114.746 E.02457
G1 X141.754 Y122.451 E.40998
G1 X141.754 Y123.104 E.02457
G1 X133.396 Y114.746 E.44472
G1 X132.743 Y114.746 E.02457
G1 X141.754 Y123.757 E.47947
G1 X141.754 Y124.41 E.02457
G1 X132.09 Y114.746 E.51421
G1 X131.437 Y114.746 E.02457
G1 X141.754 Y125.063 E.54896
G1 X141.754 Y125.716 E.02457
G1 X130.784 Y114.746 E.5837
G1 X130.131 Y114.746 E.02457
G1 X141.754 Y126.369 E.61844
G1 X141.754 Y127.022 E.02457
G1 X129.478 Y114.746 E.65319
G1 X128.826 Y114.746 E.02457
G1 X141.754 Y127.674 E.68793
G1 X141.754 Y128.327 E.02457
G1 X128.173 Y114.746 E.72268
G1 X127.52 Y114.746 E.02457
G1 X141.754 Y128.98 E.75742
G1 X141.754 Y129.633 E.02457
G1 X126.867 Y114.746 E.79216
G1 X126.214 Y114.746 E.02457
G1 X141.754 Y130.286 E.82691
G1 X141.754 Y130.939 E.02457
G1 X125.561 Y114.746 E.86165
G1 X124.908 Y114.746 E.02457
G1 X141.754 Y131.592 E.89639
G1 X141.754 Y132.245 E.02457
G1 X124.255 Y114.746 E.93114
G1 X123.602 Y114.746 E.02457
G1 X141.754 Y132.898 E.96588
G1 X141.754 Y133.551 E.02457
G1 X122.949 Y114.746 E1.00063
G1 X122.296 Y114.746 E.02457
G1 X141.754 Y134.204 E1.03537
G1 X141.754 Y134.857 E.02457
G1 X121.643 Y114.746 E1.07011
G1 X120.99 Y114.746 E.02457
G1 X141.754 Y135.51 E1.10486
G1 X141.754 Y136.163 E.02457
G1 X120.337 Y114.746 E1.1396
G1 X119.684 Y114.746 E.02457
G1 X141.754 Y136.816 E1.17434
G1 X141.754 Y137.254 E.01649
G1 X141.54 Y137.254 E.00807
G1 X119.031 Y114.746 E1.19767
G1 X118.378 Y114.746 E.02457
G1 X140.887 Y137.254 E1.19767
G1 X140.234 Y137.254 E.02457
G1 X117.725 Y114.746 E1.19767
G1 X117.072 Y114.746 E.02457
G1 X139.581 Y137.254 E1.19767
G1 X138.928 Y137.254 E.02457
G1 X116.419 Y114.746 E1.19767
G1 X115.766 Y114.746 E.02457
G1 X123.903 Y122.882 E.43293
G3 X126.116 Y125.096 I-.917 J3.13 E.12286
G1 X138.275 Y137.254 E.64695
G1 X137.622 Y137.254 E.02457
G1 X126.241 Y125.873 E.60558
G3 X126.206 Y126.491 I-3.265 J.124 E.02332
G1 X136.969 Y137.254 E.5727
G1 X136.316 Y137.254 E.02457
G1 X126.08 Y127.019 E.54463
G3 X125.887 Y127.478 I-2.39 J-.738 E.01878
G1 X135.663 Y137.254 E.52019
G1 X135.01 Y137.254 E.02457
G1 X125.641 Y127.885 E.49854
G3 X125.34 Y128.238 I-1.59 J-1.049 E.01747
M73 P28 R16
G1 X134.357 Y137.254 E.47977
G1 X133.704 Y137.254 E.02457
G1 X125.002 Y128.552 E.46305
G3 X124.614 Y128.817 I-2.754 J-3.609 E.01768
G1 X133.051 Y137.254 E.44894
G1 X132.398 Y137.254 E.02457
G1 X124.168 Y129.024 E.43791
G3 X123.666 Y129.176 I-1.241 J-3.208 E.01973
G1 X131.745 Y137.254 E.42986
G1 X131.092 Y137.254 E.02457
G1 X123.081 Y129.246 E.42619
G3 X122.367 Y129.182 I-.027 J-3.707 E.02702
G1 X130.645 Y137.46 E.44047
; WIPE_START
G1 X129.231 Y136.046 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X126.098 Y129.086 Z.6 F30000
G1 X123.35 Y122.983 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X115.113 Y114.746 E.43829
G1 X114.46 Y114.746 E.02457
G1 X122.508 Y122.794 E.42823
G2 X121.98 Y122.918 I.357 J2.702 E.02046
G1 X114.246 Y115.184 E.41152
G1 X114.246 Y115.837 E.02457
G1 X121.522 Y123.113 E.38717
G2 X121.113 Y123.358 I1.018 J2.165 E.01794
G1 X114.246 Y116.49 E.36543
G1 X114.246 Y117.143 E.02457
G1 X120.761 Y123.658 E.34666
G2 X120.448 Y123.998 I1.234 J1.448 E.01743
G1 X114.246 Y117.796 E.33002
G1 X114.246 Y118.449 E.02457
G1 X120.185 Y124.388 E.31601
G2 X119.974 Y124.831 I3.67 J2.013 E.01845
G1 X114.246 Y119.102 E.30482
G1 X114.246 Y119.755 E.02457
G1 X119.823 Y125.333 E.29679
G2 X119.757 Y125.919 I3.978 J.748 E.02223
G1 X114.246 Y120.408 E.29325
G1 X114.246 Y121.061 E.02457
G1 X120.101 Y126.916 E.31157
; WIPE_START
G1 X118.687 Y125.502 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X114.04 Y121.508 Z.6 F30000
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X129.786 Y137.254 E.83785
G1 X129.133 Y137.254 E.02457
G1 X114.246 Y122.367 E.79216
G1 X114.246 Y123.02 E.02457
G1 X128.48 Y137.254 E.75742
G1 X127.827 Y137.254 E.02457
G1 X114.246 Y123.673 E.72267
G1 X114.246 Y124.326 E.02457
G1 X127.174 Y137.254 E.68793
G1 X126.521 Y137.254 E.02457
G1 X114.246 Y124.979 E.65319
G1 X114.246 Y125.631 E.02457
G1 X125.868 Y137.254 E.61844
G1 X125.216 Y137.254 E.02457
G1 X114.246 Y126.284 E.5837
G1 X114.246 Y126.937 E.02457
G1 X124.563 Y137.254 E.54895
G1 X123.91 Y137.254 E.02457
G1 X114.246 Y127.59 E.51421
G1 X114.246 Y128.243 E.02457
G1 X123.257 Y137.254 E.47947
G1 X122.604 Y137.254 E.02457
G1 X114.246 Y128.896 E.44472
G1 X114.246 Y129.549 E.02457
G1 X121.951 Y137.254 E.40998
G1 X121.298 Y137.254 E.02457
M73 P29 R16
G1 X114.246 Y130.202 E.37524
G1 X114.246 Y130.855 E.02457
G1 X120.645 Y137.254 E.34049
G1 X119.992 Y137.254 E.02457
G1 X114.246 Y131.508 E.30575
G1 X114.246 Y132.161 E.02457
G1 X119.339 Y137.254 E.271
G1 X118.686 Y137.254 E.02457
G1 X114.246 Y132.814 E.23626
G1 X114.246 Y133.467 E.02457
G1 X118.033 Y137.254 E.20152
G1 X117.38 Y137.254 E.02457
G1 X114.246 Y134.12 E.16677
G1 X114.246 Y134.773 E.02457
G1 X116.727 Y137.254 E.13203
G1 X116.074 Y137.254 E.02457
G1 X114.246 Y135.426 E.09729
G1 X114.246 Y136.079 E.02457
G1 X115.421 Y137.254 E.06254
G1 X114.768 Y137.254 E.02457
G1 X114.04 Y136.526 E.03874
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6300
G1 X114.768 Y137.254 E-.39129
G1 X115.421 Y137.254 E-.24813
G1 X115.197 Y137.03 E-.12058
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 2/200
; update layer progress
M73 L2
M991 S0 P1 ;notify layer change
M106 S255
M106 P2 S178
; open powerlost recovery
M1003 S1
; OBJECT_ID: 15
M204 S10000
G17
G3 Z.6 I1.11 J.5 P1  F30000
G1 X120.532 Y125.18 Z.6
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X120.602 Y124.989 E.00675
G3 X122.676 Y123.417 I2.398 J1.009 E.0904
G1 X122.935 Y123.398 E.00861
G3 X120.513 Y125.237 I.065 J2.6 E.43439
M204 S250
G1 X120.901 Y125.317 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X121.059 Y124.943 E.01247
G3 X122.725 Y123.807 I1.94 J1.055 E.06434
G1 X122.945 Y123.79 E.00677
G3 X120.881 Y125.373 I.055 J2.208 E.34101
; WIPE_START
M204 S10000
G1 X121.059 Y124.943 E-.17695
G1 X121.306 Y124.581 E-.16644
G1 X121.538 Y124.343 E-.12639
G1 X121.895 Y124.086 E-.16722
G1 X122.19 Y123.953 E-.12301
; WIPE_END
G1 E-.04 F1800
G1 X128.472 Y128.288 Z.8 F30000
G1 X142.398 Y137.898 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.468 Y137.734 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42208
G1 F15000
G1 X142.065 Y137.137 E.02609
G1 X142.065 Y136.601 E.01657
G1 X141.101 Y137.565 E.0421
G1 X140.565 Y137.565 E.01657
G1 X142.065 Y136.065 E.06553
G1 X142.065 Y135.529 E.01657
G1 X140.029 Y137.565 E.08896
G1 X139.492 Y137.565 E.01657
G1 X142.065 Y134.992 E.11239
G1 X142.065 Y134.456 E.01657
G1 X138.956 Y137.565 E.13582
G1 X138.42 Y137.565 E.01657
G1 X142.065 Y133.92 E.15925
G1 X142.065 Y133.384 E.01657
G1 X137.884 Y137.565 E.18268
G1 X137.348 Y137.565 E.01657
G1 X142.065 Y132.848 E.20611
G1 X142.065 Y132.311 E.01657
G1 X136.811 Y137.565 E.22954
G1 X136.275 Y137.565 E.01657
G1 X142.065 Y131.775 E.25297
G1 X142.065 Y131.239 E.01657
G1 X135.739 Y137.565 E.2764
G1 X135.203 Y137.565 E.01657
G1 X142.065 Y130.703 E.29983
G1 X142.065 Y130.167 E.01657
G1 X134.667 Y137.565 E.32326
G1 X134.13 Y137.565 E.01657
G1 X142.065 Y129.63 E.34669
G1 X142.065 Y129.094 E.01657
G1 X133.594 Y137.565 E.37012
G1 X133.058 Y137.565 E.01657
G1 X142.065 Y128.558 E.39355
G1 X142.065 Y128.022 E.01657
G1 X132.522 Y137.565 E.41698
G1 X131.986 Y137.565 E.01657
G1 X142.065 Y127.486 E.44041
G1 X142.065 Y126.949 E.01657
G1 X131.449 Y137.565 E.46383
G1 X130.913 Y137.565 E.01657
G1 X142.065 Y126.413 E.48726
G1 X142.065 Y125.877 E.01657
G1 X130.377 Y137.565 E.51069
G1 X129.841 Y137.565 E.01657
G1 X142.065 Y125.341 E.53412
G1 X142.065 Y124.804 E.01657
G1 X129.304 Y137.565 E.55755
G1 X128.768 Y137.565 E.01657
G1 X142.065 Y124.268 E.58098
G1 X142.065 Y123.732 E.01657
G1 X128.232 Y137.565 E.60441
G1 X127.696 Y137.565 E.01657
G1 X142.065 Y123.196 E.62784
G1 X142.065 Y122.66 E.01657
G1 X127.16 Y137.565 E.65127
G1 X126.623 Y137.565 E.01657
G1 X142.065 Y122.123 E.6747
G1 X142.065 Y121.587 E.01657
G1 X126.087 Y137.565 E.69813
G1 X125.551 Y137.565 E.01657
G1 X142.065 Y121.051 E.72156
G1 X142.065 Y120.515 E.01657
G1 X125.015 Y137.565 E.74499
G1 X124.479 Y137.565 E.01657
G1 X142.065 Y119.979 E.76842
G1 X142.065 Y119.442 E.01657
G1 X123.942 Y137.565 E.79185
G1 X123.406 Y137.565 E.01657
G1 X142.065 Y118.906 E.81528
G1 X142.065 Y118.37 E.01657
G1 X122.87 Y137.565 E.83871
G1 X122.334 Y137.565 E.01657
G1 X142.065 Y117.834 E.86214
G1 X142.065 Y117.297 E.01657
G1 X121.797 Y137.565 E.88557
G1 X121.261 Y137.565 E.01657
G1 X142.065 Y116.761 E.909
G1 X142.065 Y116.225 E.01657
G1 X120.725 Y137.565 E.93243
G1 X120.189 Y137.565 E.01657
G1 X142.065 Y115.689 E.95586
G1 X142.065 Y115.153 E.01657
G1 X119.653 Y137.565 E.97929
G1 X119.116 Y137.565 E.01657
G1 X142.065 Y114.616 E1.00272
G1 X142.065 Y114.435 E.0056
G1 X141.71 Y114.435 E.01097
G1 X118.58 Y137.565 E1.01063
G1 X118.044 Y137.565 E.01657
G1 X141.173 Y114.435 E1.01063
G1 X140.637 Y114.435 E.01657
G1 X117.508 Y137.565 E1.01063
G1 X116.972 Y137.565 E.01657
G1 X140.101 Y114.435 E1.01063
G1 X139.565 Y114.435 E.01657
G1 X116.435 Y137.565 E1.01063
G1 X115.899 Y137.565 E.01657
G1 X139.028 Y114.435 E1.01063
G1 X138.492 Y114.435 E.01657
G1 X115.363 Y137.565 E1.01063
G1 X114.827 Y137.565 E.01657
G1 X123.502 Y128.89 E.37905
G3 X122.923 Y128.932 I-.502 J-2.892 E.01795
G1 X114.29 Y137.565 E.37721
G1 X113.935 Y137.565 E.01097
M73 P30 R16
G1 X113.935 Y137.384 E.00559
G1 X122.439 Y128.88 E.37155
G3 X122.019 Y128.764 I.369 J-2.158 E.01349
G1 X113.935 Y136.847 E.35319
G1 X113.935 Y136.311 E.01657
G1 X121.643 Y128.603 E.3368
G3 X121.312 Y128.398 I.858 J-1.759 E.01206
G1 X113.935 Y135.775 E.32231
G1 X113.935 Y135.239 E.01657
G1 X121.015 Y128.159 E.30933
G3 X120.75 Y127.887 I3.524 J-3.686 E.01172
G1 X113.935 Y134.703 E.29778
G1 X113.935 Y134.166 E.01657
G1 X120.526 Y127.576 E.28797
G3 X120.337 Y127.229 I1.64 J-1.12 E.01223
G1 X113.935 Y133.63 E.2797
G1 X113.935 Y133.094 E.01657
G1 X120.188 Y126.841 E.2732
G3 X120.094 Y126.399 I2.166 J-.69 E.014
G1 X113.935 Y132.558 E.26911
G1 X113.935 Y132.021 E.01657
G1 X120.069 Y125.888 E.26801
G3 X120.162 Y125.258 I2.955 J.117 E.0197
G1 X113.935 Y131.485 E.27209
G1 X113.935 Y130.949 E.01657
G1 X130.449 Y114.435 E.72156
G1 X130.985 Y114.435 E.01657
G1 X122.259 Y123.162 E.3813
G3 X122.89 Y123.067 I.779 J3.044 E.01974
G1 X131.522 Y114.435 E.37717
G1 X132.058 Y114.435 E.01657
G1 X123.399 Y123.094 E.37835
G3 X123.841 Y123.189 I-.474 J3.302 E.01397
G1 X132.594 Y114.435 E.38247
G1 X133.13 Y114.435 E.01657
G1 X124.229 Y123.337 E.38895
G3 X124.577 Y123.524 I-.763 J1.838 E.01225
G1 X133.666 Y114.435 E.39714
G1 X134.203 Y114.435 E.01657
G1 X124.886 Y123.752 E.40711
G3 X125.159 Y124.015 I-1.176 J1.499 E.01174
G1 X134.739 Y114.435 E.41858
G1 X135.275 Y114.435 E.01657
G1 X125.4 Y124.311 E.4315
G3 X125.602 Y124.644 I-3.238 J2.196 E.01206
G1 X135.811 Y114.435 E.44607
G1 X136.347 Y114.435 E.01657
G1 X125.764 Y125.019 E.46244
G3 X125.881 Y125.438 I-3.579 J1.228 E.01345
G1 X136.884 Y114.435 E.48075
G1 X137.42 Y114.435 E.01657
G1 X125.933 Y125.923 E.50193
G3 X125.89 Y126.501 I-3.106 J.064 E.01794
G1 X138.126 Y114.266 E.53462
G1 X113.766 Y115.032 F30000
G1 F15000
G1 X114.363 Y114.435 E.02609
G1 X114.899 Y114.435 E.01657
G1 X113.935 Y115.399 E.0421
G1 X113.935 Y115.935 E.01657
G1 X115.435 Y114.435 E.06553
G1 X115.971 Y114.435 E.01657
G1 X113.935 Y116.471 E.08896
G1 X113.935 Y117.008 E.01657
G1 X116.508 Y114.435 E.11239
G1 X117.044 Y114.435 E.01657
G1 X113.935 Y117.544 E.13582
G1 X113.935 Y118.08 E.01657
G1 X117.58 Y114.435 E.15925
G1 X118.116 Y114.435 E.01657
G1 X113.935 Y118.616 E.18268
G1 X113.935 Y119.152 E.01657
G1 X118.652 Y114.435 E.20611
G1 X119.189 Y114.435 E.01657
G1 X113.935 Y119.689 E.22954
G1 X113.935 Y120.225 E.01657
G1 X119.725 Y114.435 E.25297
G1 X120.261 Y114.435 E.01657
G1 X113.935 Y120.761 E.2764
G1 X113.935 Y121.297 E.01657
G1 X120.797 Y114.435 E.29983
G1 X121.333 Y114.435 E.01657
G1 X113.935 Y121.833 E.32326
G1 X113.935 Y122.37 E.01657
G1 X121.87 Y114.435 E.34669
G1 X122.406 Y114.435 E.01657
G1 X113.935 Y122.906 E.37012
G1 X113.935 Y123.442 E.01657
G1 X122.942 Y114.435 E.39355
G1 X123.478 Y114.435 E.01657
G1 X113.935 Y123.978 E.41698
G1 X113.935 Y124.515 E.01657
G1 X124.015 Y114.435 E.44041
G1 X124.551 Y114.435 E.01657
G1 X113.935 Y125.051 E.46384
G1 X113.935 Y125.587 E.01657
G1 X125.087 Y114.435 E.48727
G1 X125.623 Y114.435 E.01657
G1 X113.935 Y126.123 E.51069
G1 X113.935 Y126.659 E.01657
G1 X126.159 Y114.435 E.53412
G1 X126.696 Y114.435 E.01657
G1 X113.935 Y127.196 E.55755
G1 X113.935 Y127.732 E.01657
G1 X127.232 Y114.435 E.58098
G1 X127.768 Y114.435 E.01657
G1 X113.935 Y128.268 E.60441
G1 X113.935 Y128.804 E.01657
G1 X128.304 Y114.435 E.62784
G1 X128.84 Y114.435 E.01657
G1 X113.935 Y129.34 E.65127
G1 X113.935 Y129.877 E.01657
G1 X129.377 Y114.435 E.6747
G1 X129.913 Y114.435 E.01657
G1 X113.766 Y130.583 E.70555
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X115.18 Y129.168 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 3/200
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z.8 I.725 J.977 P1  F30000
G1 X120.525 Y125.203 Z.8
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X120.555 Y125.11 E.00324
G3 X122.676 Y123.417 I2.445 J.889 E.09471
G1 X122.935 Y123.398 E.00861
G3 X120.478 Y125.358 I.065 J2.601 E.4304
G1 X120.508 Y125.26 E.00338
M204 S250
G1 X120.906 Y125.323 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X121.011 Y125.042 E.00921
G3 X122.725 Y123.807 I1.988 J.952 E.0677
G1 X122.945 Y123.79 E.00677
G3 X120.862 Y125.456 I.055 J2.204 E.33766
G1 X120.887 Y125.38 E.00246
; WIPE_START
M204 S10000
G1 X121.011 Y125.042 E-.13665
G1 X121.238 Y124.665 E-.16715
G1 X121.538 Y124.343 E-.16728
G1 X121.895 Y124.086 E-.16724
G1 X122.187 Y123.954 E-.12167
; WIPE_END
G1 E-.04 F1800
G1 X128.469 Y128.288 Z1 F30000
G1 X142.398 Y137.898 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X133.166 Y137.878 Z1 F30000
G1 X130.083 Y137.734 Z1
M73 P30 R15
G1 Z.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42208
G1 F15000
G1 X113.935 Y121.587 E.70555
G1 X113.935 Y122.123 E.01657
G1 X129.377 Y137.565 E.6747
G1 X128.84 Y137.565 E.01657
G1 X113.935 Y122.66 E.65127
G1 X113.935 Y123.196 E.01657
G1 X128.304 Y137.565 E.62784
G1 X127.768 Y137.565 E.01657
G1 X113.935 Y123.732 E.60441
G1 X113.935 Y124.268 E.01657
G1 X127.232 Y137.565 E.58098
G1 X126.696 Y137.565 E.01657
G1 X113.935 Y124.804 E.55755
G1 X113.935 Y125.341 E.01657
G1 X126.159 Y137.565 E.53413
G1 X125.623 Y137.565 E.01657
G1 X113.935 Y125.877 E.5107
G1 X113.935 Y126.413 E.01657
G1 X125.087 Y137.565 E.48727
G1 X124.551 Y137.565 E.01657
G1 X113.935 Y126.949 E.46384
G1 X113.935 Y127.485 E.01657
G1 X124.015 Y137.565 E.44041
G1 X123.478 Y137.565 E.01657
G1 X113.935 Y128.022 E.41698
G1 X113.935 Y128.558 E.01657
G1 X122.942 Y137.565 E.39355
G1 X122.406 Y137.565 E.01657
G1 X113.935 Y129.094 E.37012
G1 X113.935 Y129.63 E.01657
G1 X121.87 Y137.565 E.34669
G1 X121.333 Y137.565 E.01657
G1 X113.935 Y130.167 E.32326
G1 X113.935 Y130.703 E.01657
G1 X120.797 Y137.565 E.29983
G1 X120.261 Y137.565 E.01657
G1 X113.935 Y131.239 E.2764
G1 X113.935 Y131.775 E.01657
G1 X119.725 Y137.565 E.25297
G1 X119.189 Y137.565 E.01657
G1 X113.935 Y132.311 E.22954
G1 X113.935 Y132.848 E.01657
G1 X118.652 Y137.565 E.20611
G1 X118.116 Y137.565 E.01657
G1 X113.935 Y133.384 E.18268
G1 X113.935 Y133.92 E.01657
G1 X117.58 Y137.565 E.15925
G1 X117.044 Y137.565 E.01657
G1 X113.935 Y134.456 E.13582
G1 X113.935 Y134.992 E.01657
G1 X116.508 Y137.565 E.11239
G1 X115.971 Y137.565 E.01657
G1 X113.935 Y135.529 E.08896
G1 X113.935 Y136.065 E.01657
G1 X115.435 Y137.565 E.06553
G1 X114.899 Y137.565 E.01657
G1 X113.935 Y136.601 E.0421
G1 X113.935 Y137.137 E.01657
G1 X114.532 Y137.734 E.02609
G1 X114.657 Y114.266 F30000
G1 F15000
G1 X123.498 Y123.107 E.3863
G2 X122.92 Y123.065 I-.586 J4.1 E.01792
G1 X114.29 Y114.435 E.37707
G1 X113.935 Y114.435 E.01097
G1 X113.935 Y114.616 E.00559
G1 X122.44 Y123.121 E.37159
G2 X122.018 Y123.235 I.671 J3.314 E.01352
G1 X113.935 Y115.153 E.35316
G1 X113.935 Y115.689 E.01657
G1 X121.645 Y123.399 E.33688
G2 X121.31 Y123.6 I.838 J1.775 E.01209
G1 X113.935 Y116.225 E.32225
G1 X113.935 Y116.761 E.01657
G1 X121.014 Y123.84 E.30931
G2 X120.753 Y124.115 I1.244 J1.442 E.01174
G1 X113.935 Y117.297 E.2979
G1 X113.935 Y117.834 E.01657
G1 X120.525 Y124.424 E.28794
G2 X120.336 Y124.77 I3.248 J2.001 E.01221
G1 X113.935 Y118.37 E.27966
G1 X113.935 Y118.906 E.01657
G1 X120.19 Y125.161 E.27329
G2 X120.093 Y125.6 I3.309 J.963 E.0139
G1 X113.935 Y119.442 E.26904
G1 X113.935 Y119.978 E.01657
G1 X120.074 Y126.117 E.26821
G2 X120.162 Y126.742 I2.626 J-.054 E.01955
G1 X113.935 Y120.515 E.27209
G1 X113.935 Y121.051 E.01657
G1 X130.449 Y137.565 E.72156
G1 X130.985 Y137.565 E.01657
G1 X122.26 Y128.839 E.38125
G2 X122.888 Y128.931 I.754 J-2.968 E.01964
G1 X131.521 Y137.565 E.37725
G1 X132.058 Y137.565 E.01657
G1 X123.4 Y128.907 E.37827
G2 X123.84 Y128.81 I-.265 J-2.242 E.01392
G1 X132.594 Y137.565 E.38251
G1 X133.13 Y137.565 E.01657
G1 X124.23 Y128.665 E.38887
G2 X124.575 Y128.474 I-.783 J-1.82 E.01221
G1 X133.666 Y137.565 E.39722
G1 X134.203 Y137.565 E.01657
G1 X124.885 Y128.248 E.40711
G2 X125.161 Y127.987 I-3.001 J-3.451 E.01172
G1 X134.739 Y137.565 E.41849
G1 X135.275 Y137.565 E.01657
G1 X125.399 Y127.688 E.43155
G2 X125.602 Y127.355 I-1.567 J-1.183 E.01207
G1 X135.811 Y137.565 E.4461
G1 X136.347 Y137.565 E.01657
G1 X125.766 Y126.983 E.46235
G2 X125.879 Y126.56 I-2.057 J-.776 E.01356
G1 X136.884 Y137.565 E.48084
G1 X137.42 Y137.565 E.01657
G1 X125.931 Y126.076 E.50198
G2 X125.89 Y125.499 I-2.352 J-.123 E.01792
G1 X137.956 Y137.565 E.5272
G1 X138.492 Y137.565 E.01657
G1 X115.363 Y114.435 E1.01063
G1 X115.899 Y114.435 E.01657
G1 X139.028 Y137.565 E1.01063
G1 X139.565 Y137.565 E.01657
G1 X116.435 Y114.435 E1.01063
G1 X116.972 Y114.435 E.01657
G1 X140.101 Y137.565 E1.01063
G1 X140.637 Y137.565 E.01657
G1 X117.508 Y114.435 E1.01063
G1 X118.044 Y114.435 E.01657
G1 X141.173 Y137.565 E1.01063
G1 X141.71 Y137.565 E.01657
G1 X118.58 Y114.435 E1.01063
G1 X119.116 Y114.435 E.01657
M73 P31 R15
G1 X142.065 Y137.384 E1.00272
G1 X142.065 Y136.847 E.01657
G1 X119.653 Y114.435 E.97929
G1 X120.189 Y114.435 E.01657
G1 X142.065 Y136.311 E.95586
G1 X142.065 Y135.775 E.01657
G1 X120.725 Y114.435 E.93243
G1 X121.261 Y114.435 E.01657
G1 X142.065 Y135.239 E.909
G1 X142.065 Y134.703 E.01657
G1 X121.797 Y114.435 E.88557
G1 X122.334 Y114.435 E.01657
G1 X142.065 Y134.166 E.86214
G1 X142.065 Y133.63 E.01657
G1 X122.87 Y114.435 E.83871
G1 X123.406 Y114.435 E.01657
G1 X142.065 Y133.094 E.81528
G1 X142.065 Y132.558 E.01657
G1 X123.942 Y114.435 E.79185
G1 X124.479 Y114.435 E.01657
G1 X142.065 Y132.021 E.76842
G1 X142.065 Y131.485 E.01657
G1 X125.015 Y114.435 E.74499
G1 X125.551 Y114.435 E.01657
G1 X142.065 Y130.949 E.72156
G1 X142.065 Y130.413 E.01657
G1 X126.087 Y114.435 E.69813
G1 X126.623 Y114.435 E.01657
G1 X142.065 Y129.877 E.6747
G1 X142.065 Y129.34 E.01657
G1 X127.16 Y114.435 E.65127
G1 X127.696 Y114.435 E.01657
G1 X142.065 Y128.804 E.62784
G1 X142.065 Y128.268 E.01657
G1 X128.232 Y114.435 E.60441
G1 X128.768 Y114.435 E.01657
G1 X142.065 Y127.732 E.58098
G1 X142.065 Y127.196 E.01657
G1 X129.304 Y114.435 E.55755
G1 X129.841 Y114.435 E.01657
G1 X142.065 Y126.659 E.53412
G1 X142.065 Y126.123 E.01657
G1 X130.377 Y114.435 E.51069
G1 X130.913 Y114.435 E.01657
G1 X142.065 Y125.587 E.48726
G1 X142.065 Y125.051 E.01657
G1 X131.449 Y114.435 E.46383
G1 X131.986 Y114.435 E.01657
G1 X142.065 Y124.514 E.44041
G1 X142.065 Y123.978 E.01657
G1 X132.522 Y114.435 E.41698
G1 X133.058 Y114.435 E.01657
G1 X142.065 Y123.442 E.39355
G1 X142.065 Y122.906 E.01657
G1 X133.594 Y114.435 E.37012
G1 X134.13 Y114.435 E.01657
G1 X142.065 Y122.37 E.34669
G1 X142.065 Y121.833 E.01657
G1 X134.667 Y114.435 E.32326
G1 X135.203 Y114.435 E.01657
G1 X142.065 Y121.297 E.29983
G1 X142.065 Y120.761 E.01657
G1 X135.739 Y114.435 E.2764
G1 X136.275 Y114.435 E.01657
G1 X142.065 Y120.225 E.25297
G1 X142.065 Y119.689 E.01657
G1 X136.811 Y114.435 E.22954
G1 X137.348 Y114.435 E.01657
G1 X142.065 Y119.152 E.20611
G1 X142.065 Y118.616 E.01657
G1 X137.884 Y114.435 E.18268
G1 X138.42 Y114.435 E.01657
G1 X142.065 Y118.08 E.15925
G1 X142.065 Y117.544 E.01657
G1 X138.956 Y114.435 E.13582
G1 X139.492 Y114.435 E.01657
G1 X142.065 Y117.007 E.11239
G1 X142.065 Y116.471 E.01657
G1 X140.029 Y114.435 E.08896
G1 X140.565 Y114.435 E.01657
G1 X142.065 Y115.935 E.06553
G1 X142.065 Y115.399 E.01657
G1 X141.101 Y114.435 E.0421
G1 X141.637 Y114.435 E.01657
G1 X142.234 Y115.032 E.02609
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X141.637 Y114.435 E-.32083
G1 X141.101 Y114.435 E-.20376
G1 X141.539 Y114.873 E-.23541
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 4/200
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1 I-.536 J-1.092 P1  F30000
G1 X120.528 Y125.19 Z1
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8062
G1 X120.602 Y124.989 E.0071
G3 X122.676 Y123.417 I2.398 J1.009 E.09039
G1 X122.935 Y123.398 E.00862
G3 X120.51 Y125.247 I.065 J2.6 E.43405
M204 S250
G1 X120.897 Y125.326 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8062
M204 S5000
G1 X121.059 Y124.943 E.01277
G3 X122.725 Y123.807 I1.94 J1.055 E.06434
G1 X122.945 Y123.79 E.00677
G3 X120.879 Y125.383 I.055 J2.208 E.3407
; WIPE_START
G1 F12000
M204 S10000
G1 X121.059 Y124.943 E-.18065
G1 X121.306 Y124.581 E-.16666
G1 X121.538 Y124.343 E-.12623
G1 X121.895 Y124.086 E-.16713
G1 X122.181 Y123.957 E-.11933
; WIPE_END
G1 E-.04 F1800
G1 X128.464 Y128.29 Z1.2 F30000
G1 X142.398 Y137.898 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8062
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8062
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
G1 F12000
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X134.291 Y134.232 Z1.2 F30000
G1 X124.762 Y128.365 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F8062
G3 X123.261 Y128.937 I-1.769 J-2.39 E.05397
G1 X131.874 Y137.55 E.40406
G1 X131.802 Y137.55 E.00237
G1 X142.05 Y127.302 E.48073
G1 X142.05 Y124.698 E.08639
G1 X131.802 Y114.45 E.48073
G1 X131.874 Y114.45 E.00237
G1 X123.262 Y123.062 E.40399
G3 X124.763 Y123.637 I-.393 J3.273 E.05385
G1 X113.95 Y115.393 F30000
G1 F8062
G1 X113.95 Y117.022 E.05401
G1 X116.522 Y114.45 E.12063
G1 X116.45 Y114.45 E.00237
G1 X139.55 Y137.55 E1.08364
G1 X139.478 Y137.55 E.00237
G1 X142.05 Y134.978 E.12063
G1 X142.05 Y132.374 E.08639
G1 X124.126 Y114.45 E.84082
G1 X124.198 Y114.45 E.00237
G1 X113.95 Y124.698 E.48073
G1 X113.95 Y127.302 E.08639
G1 X124.198 Y137.55 E.48073
G1 X124.126 Y137.55 E.00237
G1 X142.05 Y119.626 E.84082
G1 X142.05 Y117.022 E.08639
G1 X139.478 Y114.45 E.12063
G1 X139.55 Y114.45 E.00237
G1 X116.45 Y137.55 E1.08364
G1 X116.522 Y137.55 E.00237
G1 X113.95 Y134.978 E.12063
G1 X113.95 Y132.374 E.08639
G1 X120.062 Y126.262 E.28669
G3 X120.062 Y125.738 I2.62 J-.262 E.01744
G1 X113.95 Y119.626 E.28669
G1 X113.95 Y121.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X113.95 Y119.626 E-.61876
G1 X114.213 Y119.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 5/200
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.2 I-.783 J.932 P1  F30000
G1 X120.526 Y125.195 Z1.2
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
G1 F8095
G1 X120.611 Y124.993 E.00728
G3 X122.718 Y123.413 I2.399 J1.005 E.09161
G1 X122.937 Y123.398 E.00725
G3 X120.517 Y125.254 I.074 J2.6 E.43409
M204 S250
G1 X120.895 Y125.331 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8095
M204 S5000
G1 X121.065 Y124.946 E.01293
G3 X122.759 Y123.804 I1.942 J1.052 E.06527
G1 X122.945 Y123.79 E.00573
G3 X120.884 Y125.389 I.062 J2.208 E.34075
; WIPE_START
G1 F12000
M204 S10000
G1 X121.065 Y124.946 E-.18195
G1 X121.307 Y124.579 E-.16698
G1 X121.622 Y124.272 E-.16721
G1 X121.992 Y124.033 E-.1673
G1 X122.179 Y123.96 E-.07656
; WIPE_END
G1 E-.04 F1800
G1 X128.463 Y128.292 Z1.4 F30000
G1 X142.398 Y137.898 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8095
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8095
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
G1 F12000
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X135.147 Y133.095 Z1.4 F30000
G1 X124.763 Y123.637 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F8095
G2 X123.262 Y123.062 I-1.892 J2.692 E.05386
G1 X131.874 Y114.45 E.40399
G1 X131.802 Y114.45 E.00237
G1 X142.05 Y124.698 E.48073
G1 X142.05 Y127.302 E.08639
G1 X131.802 Y137.55 E.48073
G1 X131.874 Y137.55 E.00237
G1 X123.261 Y128.937 E.40406
G2 X124.762 Y128.365 I-.267 J-2.961 E.05397
; WIPE_START
G1 F15476.087
G1 X123.94 Y128.798 E-.3532
G1 X123.261 Y128.937 E-.26342
G1 X123.527 Y129.203 E-.14338
; WIPE_END
G1 E-.04 F1800
G1 X117.654 Y124.329 Z1.4 F30000
G1 X113.95 Y121.255 Z1.4
G1 Z1
G1 E.8 F1800
G1 F8095
G1 X113.95 Y119.626 E.05401
G1 X120.062 Y125.738 E.28669
G2 X120.062 Y126.262 I2.618 J.262 E.01744
G1 X113.95 Y132.374 E.28669
G1 X113.95 Y134.978 E.08639
G1 X116.522 Y137.55 E.12063
G1 X116.45 Y137.55 E.00237
G1 X139.55 Y114.45 E1.08364
G1 X139.478 Y114.45 E.00237
G1 X142.05 Y117.022 E.12063
G1 X142.05 Y119.626 E.08639
G1 X124.126 Y137.55 E.84082
G1 X124.198 Y137.55 E.00237
G1 X113.95 Y127.302 E.48073
G1 X113.95 Y124.698 E.08639
G1 X124.198 Y114.45 E.48073
G1 X124.126 Y114.45 E.00237
G1 X142.05 Y132.374 E.84082
G1 X142.05 Y134.978 E.08639
G1 X139.478 Y137.55 E.12063
M73 P32 R15
G1 X139.55 Y137.55 E.00237
G1 X116.45 Y114.45 E1.08364
G1 X116.522 Y114.45 E.00237
G1 X113.95 Y117.022 E.12063
G1 X113.95 Y115.393 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X113.95 Y117.022 E-.61876
G1 X114.213 Y116.759 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 6/200
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.4 I-.975 J.729 P1  F30000
G1 X120.524 Y125.201 Z1.4
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F8006
G1 X120.602 Y124.989 E.00749
G3 X122.676 Y123.417 I2.398 J1.01 E.0904
G1 X122.935 Y123.398 E.00862
G3 X120.506 Y125.258 I.065 J2.601 E.43384
M204 S250
G1 X120.893 Y125.336 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8006
M204 S5000
G1 X121.061 Y124.944 E.01311
G3 X122.725 Y123.807 I1.938 J1.05 E.06432
G1 X122.945 Y123.79 E.00678
G3 X120.878 Y125.394 I.055 J2.204 E.3396
; WIPE_START
G1 F12000
M204 S10000
G1 X121.061 Y124.944 E-.18468
G1 X121.306 Y124.58 E-.16672
G1 X121.538 Y124.342 E-.12623
G1 X121.895 Y124.086 E-.16699
G1 X122.172 Y123.961 E-.11538
; WIPE_END
G1 E-.04 F1800
G1 X128.457 Y128.292 Z1.6 F30000
G1 X142.398 Y137.898 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8006
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8006
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
G1 F12000
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X134.291 Y134.232 Z1.6 F30000
G1 X124.762 Y128.365 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F8006
G3 X123.261 Y128.937 I-1.777 J-2.409 E.05397
G1 X131.874 Y137.55 E.40406
G1 X131.802 Y137.55 E.00237
G1 X142.05 Y127.302 E.48073
G1 X142.05 Y124.698 E.08639
G1 X131.802 Y114.45 E.48073
G1 X131.874 Y114.45 E.00237
G1 X123.262 Y123.062 E.40399
G3 X124.763 Y123.637 I-.393 J3.273 E.05385
G1 X113.95 Y115.393 F30000
G1 F8006
G1 X113.95 Y117.022 E.05401
G1 X116.522 Y114.45 E.12063
G1 X116.45 Y114.45 E.00237
G1 X139.55 Y137.55 E1.08364
G1 X139.478 Y137.55 E.00237
G1 X142.05 Y134.978 E.12063
G1 X142.05 Y132.374 E.08639
G1 X124.126 Y114.45 E.84082
G1 X124.198 Y114.45 E.00237
G1 X113.95 Y124.698 E.48073
G1 X113.95 Y127.302 E.08639
G1 X124.198 Y137.55 E.48073
G1 X124.126 Y137.55 E.00237
G1 X142.05 Y119.626 E.84082
G1 X142.05 Y117.022 E.08639
G1 X139.478 Y114.45 E.12063
G1 X139.55 Y114.45 E.00237
G1 X116.45 Y137.55 E1.08364
G1 X116.522 Y137.55 E.00237
G1 X113.95 Y134.978 E.12063
G1 X113.95 Y132.374 E.08639
G1 X120.062 Y126.262 E.28669
G3 X120.062 Y125.738 I2.621 J-.262 E.01744
G1 X113.95 Y119.626 E.28669
G1 X113.95 Y121.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X113.95 Y119.626 E-.61876
G1 X114.213 Y119.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 7/200
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.6 I-.784 J.931 P1  F30000
G1 X120.522 Y125.207 Z1.6
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F8095
G1 X120.602 Y124.989 E.00769
G3 X122.676 Y123.417 I2.397 J1.009 E.0904
G1 X122.935 Y123.398 E.00862
G3 X120.504 Y125.264 I.065 J2.6 E.43346
M204 S250
G1 X120.891 Y125.342 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8095
M204 S5000
G1 X121.059 Y124.943 E.0133
G3 X122.725 Y123.807 I1.94 J1.055 E.06434
G1 X122.945 Y123.79 E.00678
G3 X120.874 Y125.399 I.055 J2.208 E.34018
; WIPE_START
G1 F12000
M204 S10000
G1 X121.059 Y124.943 E-.18708
G1 X121.305 Y124.581 E-.16629
G1 X121.537 Y124.343 E-.12649
G1 X121.895 Y124.086 E-.16727
G1 X122.166 Y123.964 E-.11287
; WIPE_END
G1 E-.04 F1800
G1 X128.452 Y128.293 Z1.8 F30000
G1 X142.398 Y137.898 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8095
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8095
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
G1 F12000
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X135.147 Y133.095 Z1.8 F30000
G1 X124.763 Y123.637 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F8095
G2 X123.262 Y123.062 I-1.894 J2.698 E.05385
G1 X131.874 Y114.45 E.40399
G1 X131.802 Y114.45 E.00237
G1 X142.05 Y124.698 E.48073
G1 X142.05 Y127.302 E.08639
G1 X131.802 Y137.55 E.48073
G1 X131.874 Y137.55 E.00237
G1 X123.261 Y128.937 E.40406
G2 X124.761 Y128.363 I-.378 J-3.24 E.05385
; WIPE_START
G1 F15476.087
G1 X124.078 Y128.747 E-.29782
G1 X123.261 Y128.937 E-.31895
G1 X123.527 Y129.203 E-.14323
; WIPE_END
G1 E-.04 F1800
G1 X117.654 Y124.329 Z1.8 F30000
G1 X113.95 Y121.255 Z1.8
G1 Z1.4
G1 E.8 F1800
G1 F8095
G1 X113.95 Y119.626 E.05401
G1 X120.062 Y125.738 E.28669
G2 X120.062 Y126.262 I2.619 J.263 E.01744
G1 X113.95 Y132.374 E.28669
G1 X113.95 Y134.978 E.08639
G1 X116.522 Y137.55 E.12063
G1 X116.45 Y137.55 E.00237
G1 X139.55 Y114.45 E1.08364
G1 X139.478 Y114.45 E.00237
G1 X142.05 Y117.022 E.12063
G1 X142.05 Y119.626 E.08639
G1 X124.126 Y137.55 E.84082
G1 X124.198 Y137.55 E.00237
G1 X113.95 Y127.302 E.48073
G1 X113.95 Y124.698 E.08639
G1 X124.198 Y114.45 E.48073
G1 X124.126 Y114.45 E.00237
G1 X142.05 Y132.374 E.84082
G1 X142.05 Y134.978 E.08639
G1 X139.478 Y137.55 E.12063
G1 X139.55 Y137.55 E.00237
G1 X116.45 Y114.45 E1.08364
G1 X116.522 Y114.45 E.00237
G1 X113.95 Y117.022 E.12063
G1 X113.95 Y115.393 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X113.95 Y117.022 E-.61876
G1 X114.213 Y116.759 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 8/200
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.8 I-.975 J.728 P1  F30000
G1 X120.52 Y125.213 Z1.8
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F8006
G1 X120.606 Y124.991 E.0079
G3 X122.684 Y123.417 I2.398 J1.008 E.09057
G1 X122.935 Y123.398 E.00836
G3 X120.506 Y125.271 I.068 J2.6 E.43333
M204 S250
G1 X120.888 Y125.347 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8006
M204 S5000
G1 X121.06 Y124.944 E.01348
G3 X122.728 Y123.807 I1.941 J1.055 E.0644
G1 X122.945 Y123.79 E.00669
G3 X120.874 Y125.404 I.056 J2.208 E.34005
; WIPE_START
G1 F12000
M204 S10000
G1 X121.06 Y124.944 E-.18882
G1 X121.307 Y124.579 E-.16723
G1 X121.62 Y124.274 E-.16621
G1 X121.992 Y124.033 E-.1683
G1 X122.162 Y123.966 E-.06944
; WIPE_END
G1 E-.04 F1800
G1 X128.448 Y128.294 Z2 F30000
G1 X142.398 Y137.898 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8006
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8006
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
G1 F12000
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X134.291 Y134.232 Z2 F30000
G1 X124.761 Y128.363 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F8006
G3 X123.261 Y128.937 I-1.878 J-2.666 E.05385
G1 X131.874 Y137.55 E.40406
G1 X131.802 Y137.55 E.00237
G1 X142.05 Y127.302 E.48073
G1 X142.05 Y124.698 E.08639
G1 X131.802 Y114.45 E.48073
G1 X131.874 Y114.45 E.00237
G1 X123.262 Y123.062 E.40399
G3 X124.762 Y123.637 I-.39 J3.26 E.05385
G1 X113.95 Y115.393 F30000
G1 F8006
G1 X113.95 Y117.022 E.05401
G1 X116.522 Y114.45 E.12063
G1 X116.45 Y114.45 E.00237
G1 X139.55 Y137.55 E1.08364
G1 X139.478 Y137.55 E.00237
G1 X142.05 Y134.978 E.12063
G1 X142.05 Y132.374 E.08639
M73 P33 R15
G1 X124.126 Y114.45 E.84082
G1 X124.198 Y114.45 E.00237
G1 X113.95 Y124.698 E.48073
G1 X113.95 Y127.302 E.08639
G1 X124.198 Y137.55 E.48073
G1 X124.126 Y137.55 E.00237
G1 X142.05 Y119.626 E.84082
G1 X142.05 Y117.022 E.08639
G1 X139.478 Y114.45 E.12063
G1 X139.55 Y114.45 E.00237
G1 X116.45 Y137.55 E1.08364
G1 X116.522 Y137.55 E.00237
G1 X113.95 Y134.978 E.12063
G1 X113.95 Y132.374 E.08639
G1 X120.062 Y126.262 E.28669
G3 X120.062 Y125.738 I2.622 J-.263 E.01744
G1 X113.95 Y119.626 E.28669
G1 X113.95 Y121.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X113.95 Y119.626 E-.61876
G1 X114.213 Y119.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 9/200
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2 I-.79 J.926 P1  F30000
G1 X120.507 Y125.255 Z2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F8085
G1 X120.514 Y125.233 E.00077
G3 X122.676 Y123.417 I2.486 J.765 E.09901
G1 X122.935 Y123.398 E.00862
G3 X120.45 Y125.485 I.065 J2.6 E.42592
G1 X120.493 Y125.314 E.00585
M204 S250
G1 X120.887 Y125.352 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8085
M204 S5000
G1 X120.889 Y125.349 E.0001
G3 X122.725 Y123.807 I2.111 J.65 E.07788
G1 X122.945 Y123.79 E.00677
G3 X120.802 Y125.78 I.055 J2.208 E.32826
G1 X120.876 Y125.411 E.01158
; WIPE_START
G1 F12000
M204 S10000
G1 X120.889 Y125.349 E-.024
G1 X121.059 Y124.943 E-.1672
G1 X121.306 Y124.58 E-.16702
G1 X121.538 Y124.342 E-.12622
G1 X121.895 Y124.086 E-.16682
G1 X122.156 Y123.968 E-.10874
; WIPE_END
G1 E-.04 F1800
G1 X128.443 Y128.295 Z2.2 F30000
G1 X142.398 Y137.898 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F8085
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F8085
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
G1 F12000
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X135.147 Y133.095 Z2.2 F30000
G1 X124.763 Y123.637 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F8085
G2 X123.262 Y123.062 I-1.892 J2.692 E.05386
G1 X131.874 Y114.45 E.40399
G1 X131.802 Y114.45 E.00237
G1 X142.05 Y124.698 E.48073
G1 X142.05 Y127.302 E.08639
G1 X131.802 Y137.55 E.48073
G1 X131.874 Y137.55 E.00237
G1 X123.261 Y128.937 E.40406
G2 X124.762 Y128.365 I-.275 J-2.98 E.05397
; WIPE_START
G1 F15476.087
G1 X123.933 Y128.8 E-.35598
G1 X123.261 Y128.937 E-.26062
G1 X123.527 Y129.203 E-.1434
; WIPE_END
G1 E-.04 F1800
G1 X117.654 Y124.329 Z2.2 F30000
G1 X113.95 Y121.255 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F8085
G1 X113.95 Y119.626 E.05401
G1 X120.062 Y125.738 E.28669
G2 X120.062 Y126.262 I2.619 J.263 E.01744
G1 X113.95 Y132.374 E.28669
G1 X113.95 Y134.978 E.08639
G1 X116.522 Y137.55 E.12063
G1 X116.45 Y137.55 E.00237
G1 X139.55 Y114.45 E1.08364
G1 X139.478 Y114.45 E.00237
G1 X142.05 Y117.022 E.12063
G1 X142.05 Y119.626 E.08639
G1 X124.126 Y137.55 E.84082
G1 X124.198 Y137.55 E.00237
G1 X113.95 Y127.302 E.48073
G1 X113.95 Y124.698 E.08639
G1 X124.198 Y114.45 E.48073
G1 X124.126 Y114.45 E.00237
G1 X142.05 Y132.374 E.84082
G1 X142.05 Y134.978 E.08639
G1 X139.478 Y137.55 E.12063
G1 X139.55 Y137.55 E.00237
G1 X116.45 Y114.45 E1.08364
G1 X116.522 Y114.45 E.00237
G1 X113.95 Y117.022 E.12063
G1 X113.95 Y115.393 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X113.95 Y117.022 E-.61876
G1 X114.213 Y116.759 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 10/200
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.2 I-.978 J.724 P1  F30000
G1 X120.505 Y125.262 Z2.2
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X120.513 Y125.233 E.00099
G3 X122.676 Y123.417 I2.487 J.766 E.09901
G1 X122.935 Y123.398 E.00862
G3 X120.449 Y125.484 I.065 J2.601 E.42608
G1 X120.491 Y125.32 E.00562
M204 S250
G1 X120.886 Y125.358 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X120.891 Y125.35 E.00032
G3 X122.725 Y123.807 I2.108 J.645 E.07785
G1 X122.945 Y123.79 E.00678
G3 X120.805 Y125.78 I.055 J2.204 E.32752
G1 X120.875 Y125.417 E.01136
; WIPE_START
M204 S10000
G1 X120.891 Y125.35 E-.02653
G1 X121.059 Y124.943 E-.16717
G1 X121.307 Y124.579 E-.16723
G1 X121.622 Y124.272 E-.1672
G1 X121.992 Y124.033 E-.16732
G1 X122.15 Y123.971 E-.06454
; WIPE_END
G1 E-.04 F1800
G1 X128.438 Y128.296 Z2.4 F30000
G1 X142.398 Y137.898 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X142.05 Y136.66 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X142.05 Y136.056 E.02004
G1 X141.673 Y135.998 E.01266
G1 X141.673 Y135.355 E.02132
G1 X139.855 Y137.173 E.08525
G1 X139.173 Y137.173 E.02265
G1 X116.827 Y114.827 E1.04825
G1 X116.145 Y114.827 E.02265
G1 X114.327 Y116.645 E.08525
G1 X114.327 Y120.003 E.11142
G1 X119.727 Y125.403 E.25332
G2 X119.727 Y126.597 I4.432 J.597 E.0397
G1 X114.327 Y131.997 E.25332
G1 X114.327 Y135.355 E.11142
G1 X116.145 Y137.173 E.08525
G1 X116.827 Y137.173 E.02265
G1 X139.173 Y114.827 E1.04825
G1 X139.855 Y114.827 E.02265
G1 X141.673 Y116.645 E.08525
G1 X141.673 Y120.003 E.11142
G1 X124.503 Y137.173 E.80544
G1 X123.821 Y137.173 E.02265
G1 X114.327 Y127.679 E.44534
G1 X114.327 Y124.321 E.11142
G1 X123.821 Y114.827 E.44534
G1 X124.503 Y114.827 E.02265
G1 X141.672 Y131.997 E.80544
G1 X141.673 Y130.705 E.04285
G1 X141.91 Y130.943 E.01116
G1 X142.035 Y127.658 F30000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
G1 F3000;_EXTRUDE_SET_SPEED
G1 X142.035 Y124.003 E.10125
; Slow Down End
G1 X142.035 Y119.982 F30000
; Slow Down Start
G1 F3000;_EXTRUDE_SET_SPEED
G1 X142.035 Y116.367 E.10016
; Slow Down End
G1 X125.907 Y125.412 F30000
G1 F12000
G1 X125.738 Y124.863 E.01592
G1 X125.458 Y124.343 E.01635
G1 X125.081 Y123.889 E.01636
G1 X124.615 Y123.514 E.01658
G1 X124.098 Y123.246 E.01613
G1 X123.53 Y123.083 E.01636
G1 X122.942 Y123.036 E.01635
G1 X122.211 Y123.146 E.02047
G1 X121.663 Y123.359 E.01629
G1 X121.166 Y123.676 E.01633
G1 X120.739 Y124.082 E.01633
G1 X120.404 Y124.568 E.01635
G1 X120.172 Y125.111 E.01636
G1 X120.052 Y125.689 E.01636
G1 X120.049 Y126.28 E.01636
G1 X120.163 Y126.859 E.01635
G1 X120.389 Y127.404 E.01635
G1 X120.719 Y127.893 E.01636
G1 X121.139 Y128.308 E.01635
G1 X121.634 Y128.631 E.01636
G1 X122.182 Y128.849 E.01636
G1 X122.763 Y128.955 E.01636
G1 X123.353 Y128.943 E.01636
G1 X123.929 Y128.815 E.01635
G1 X124.469 Y128.575 E.01636
G1 X124.949 Y128.232 E.01635
G1 X125.35 Y127.799 E.01636
G1 X125.66 Y127.298 E.01632
G1 X125.865 Y126.746 E.01631
G1 X125.964 Y126.02 E.02032
G1 X125.913 Y125.472 E.01525
; WIPE_START
G1 X125.964 Y126.02 E-.2091
G1 X125.865 Y126.746 E-.27865
G1 X125.66 Y127.298 E-.22369
G1 X125.593 Y127.407 E-.04856
; WIPE_END
G1 E-.04 F1800
G1 X121.988 Y129.168 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G2 X123.595 Y129.271 I1.043 J-3.652 E.05384
G1 X131.497 Y137.173 E.37066
G1 X132.179 Y137.173 E.02265
G1 X141.673 Y127.679 E.44534
G1 X141.673 Y124.321 E.11142
G1 X132.179 Y114.827 E.44534
G1 X131.497 Y114.827 E.02265
G1 X123.598 Y122.726 E.37054
G2 X121.989 Y122.832 I-.584 J3.402 E.05397
; WIPE_START
G1 X122.917 Y122.672 E-.35769
G1 X123.598 Y122.726 E-.25959
G1 X123.864 Y122.46 E-.14273
; WIPE_END
G1 E-.04 F1800
G1 X129.475 Y127.634 Z2.4 F30000
G1 X140.215 Y137.535 Z2.4
G1 Z2
G1 E.8 F1800
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.393695
G1 F3000;_EXTRUDE_SET_SPEED
G1 X114.124 Y137.535 E.74579
G1 X113.992 Y137.508 E.00385
G1 X113.965 Y137.376 E.00385
G1 X113.965 Y114.624 E.65033
G1 X113.992 Y114.492 E.00385
G1 X114.124 Y114.465 E.00385
G1 X140.133 Y114.465 E.74344
; Slow Down End
G1 X142.035 Y135.687 F30000
; Slow Down Start
; LINE_WIDTH: 0.38292
G1 F3000;_EXTRUDE_SET_SPEED
G1 X142.035 Y131.64 E.11211
; Slow Down End
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X142.035 Y133.64 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 11/200
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.4 I.441 J-1.134 P1  F30000
G1 X120.504 Y125.268 Z2.4
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X120.514 Y125.233 E.0012
G3 X122.676 Y123.417 I2.486 J.765 E.099
G1 X122.935 Y123.398 E.00862
G3 X120.45 Y125.485 I.065 J2.6 E.42592
G1 X120.489 Y125.326 E.00541
M204 S250
G1 X120.885 Y125.365 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X120.889 Y125.349 E.00051
G3 X122.725 Y123.807 I2.111 J.65 E.07788
G1 X122.945 Y123.79 E.00677
G3 X120.802 Y125.78 I.055 J2.208 E.32826
G1 X120.873 Y125.424 E.01116
; WIPE_START
M204 S10000
G1 X120.889 Y125.349 E-.02915
G1 X121.059 Y124.943 E-.16719
G1 X121.306 Y124.58 E-.16707
G1 X121.539 Y124.342 E-.12626
G1 X121.895 Y124.086 E-.16674
G1 X122.143 Y123.974 E-.1036
; WIPE_END
M73 P34 R15
G1 E-.04 F1800
G1 X128.433 Y128.298 Z2.6 F30000
G1 X142.398 Y137.898 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X133.168 Y137.828 Z2.6 F30000
G1 X131.338 Y137.731 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40291
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X122.543 Y128.935 E.64618
G2 X123.176 Y128.964 I.459 J-3.075 E.03301
G1 X123.21 Y128.962 E.00175
G1 X131.776 Y137.528 E.62934
G1 X132.417 Y137.528 E.03327
G1 X123.759 Y128.871 E.63602
G2 X124.233 Y128.704 I-5.27 J-15.764 E.0261
G1 X133.057 Y137.528 E.64825
G1 X133.698 Y137.528 E.03327
G1 X124.643 Y128.473 E.66521
G2 X125.003 Y128.193 I-1.723 J-2.578 E.02373
G1 X134.338 Y137.528 E.68584
G1 X134.979 Y137.528 E.03327
G1 X125.314 Y127.863 E.71006
G2 X125.574 Y127.483 I-1.77 J-1.489 E.02398
G1 X135.619 Y137.528 E.73801
G1 X136.26 Y137.528 E.03327
G1 X125.779 Y127.047 E.77001
G2 X125.92 Y126.548 I-10.527 J-3.254 E.02695
G1 X136.9 Y137.528 E.80667
G1 X137.541 Y137.528 E.03327
G1 X125.971 Y125.958 E.85
G2 X125.863 Y125.21 I-3.127 J.07 E.03939
G1 X138.181 Y137.528 E.905
G1 X138.822 Y137.528 E.03327
G1 X115.765 Y114.472 E1.69386
G1 X115.125 Y114.472 E.03327
G1 X123.787 Y123.134 E.63639
G2 X123.074 Y123.032 I-.798 J3.025 E.03751
G1 X123.044 Y123.031 E.00158
G1 X114.484 Y114.472 E.62881
G1 X113.972 Y114.472 E.02663
G1 X113.972 Y114.6 E.00664
G1 X122.453 Y123.081 E.62311
G2 X121.953 Y123.221 I.563 J2.979 E.02703
G1 X113.972 Y115.24 E.58634
G1 X113.972 Y115.881 E.03327
G1 X121.515 Y123.424 E.55421
G2 X121.152 Y123.676 I2.301 J3.713 E.02297
G1 X121.138 Y123.687 E.00094
G1 X113.972 Y116.521 E.52646
G1 X113.972 Y117.162 E.03327
G1 X120.81 Y123.999 E.50234
G2 X120.525 Y124.356 I2.22 J2.064 E.0237
G1 X113.972 Y117.802 E.48145
G1 X113.972 Y118.443 E.03327
G1 X120.297 Y124.768 E.46473
G2 X120.129 Y125.241 I2.821 J1.27 E.02608
G1 X113.972 Y119.083 E.45237
G1 X113.972 Y119.724 E.03327
G1 X120.038 Y125.79 E.44563
G2 X120.066 Y126.459 I3.013 J.206 E.03487
G1 X113.972 Y120.364 E.44775
G1 X113.972 Y121.005 E.03327
G1 X130.495 Y137.528 E1.21391
G1 X129.855 Y137.528 E.03327
G1 X113.972 Y121.645 E1.16685
G1 X113.972 Y122.286 E.03327
G1 X129.214 Y137.528 E1.1198
G1 X128.574 Y137.528 E.03327
G1 X113.972 Y122.926 E1.07274
G1 X113.972 Y123.567 E.03327
G1 X127.933 Y137.528 E1.02569
G1 X127.293 Y137.528 E.03327
G1 X113.972 Y124.207 E.97863
G1 X113.972 Y124.848 E.03327
G1 X126.652 Y137.528 E.93158
G1 X126.012 Y137.528 E.03327
G1 X113.972 Y125.488 E.88452
G1 X113.972 Y126.129 E.03327
G1 X125.371 Y137.528 E.83747
G1 X124.731 Y137.528 E.03327
G1 X113.972 Y126.769 E.79041
G1 X113.972 Y127.41 E.03327
G1 X124.09 Y137.528 E.74336
G1 X123.45 Y137.528 E.03327
G1 X113.972 Y128.05 E.6963
G1 X113.972 Y128.691 E.03327
G1 X122.809 Y137.528 E.64925
G1 X122.169 Y137.528 E.03327
G1 X113.972 Y129.331 E.60219
G1 X113.972 Y129.972 E.03327
G1 X121.528 Y137.528 E.55514
G1 X120.888 Y137.528 E.03327
G1 X113.972 Y130.612 E.50808
G1 X113.972 Y131.253 E.03327
G1 X120.247 Y137.528 E.46103
G1 X119.607 Y137.528 E.03327
G1 X113.972 Y131.893 E.41397
G1 X113.972 Y132.534 E.03327
G1 X118.966 Y137.528 E.36691
G1 X118.326 Y137.528 E.03327
G1 X113.972 Y133.174 E.31986
G1 X113.972 Y133.815 E.03327
G1 X117.685 Y137.528 E.2728
G1 X117.045 Y137.528 E.03327
G1 X113.972 Y134.455 E.22575
G1 X113.972 Y135.096 E.03327
G1 X116.404 Y137.528 E.17869
G1 X115.764 Y137.528 E.03327
G1 X113.972 Y135.736 E.13164
G1 X113.972 Y136.377 E.03327
G1 X115.123 Y137.528 E.08458
G1 X114.483 Y137.528 E.03327
G1 X113.769 Y136.815 E.0524
G1 X116.203 Y114.269 F30000
G1 F3000
G1 X139.462 Y137.528 E1.70873
G1 X140.103 Y137.528 E.03327
G1 X117.046 Y114.472 E1.69386
G1 X117.687 Y114.472 E.03327
M73 P34 R14
G1 X140.245 Y137.03 E1.65726
G1 X140.566 Y136.71 E.02353
G1 X118.327 Y114.472 E1.63374
G1 X118.968 Y114.472 E.03327
M73 P35 R14
G1 X140.886 Y136.39 E1.61021
G1 X141.206 Y136.069 E.02353
G1 X119.608 Y114.472 E1.58668
G1 X120.249 Y114.472 E.03327
G1 X141.526 Y135.749 E1.56316
G1 X141.706 Y135.569 E.01321
G1 X142.028 Y135.611 E.01687
G1 X120.889 Y114.472 E1.55297
G1 X121.53 Y114.472 E.03327
G1 X142.028 Y134.97 E1.50592
G1 X142.028 Y134.33 E.03327
G1 X122.17 Y114.472 E1.45886
G1 X122.811 Y114.472 E.03327
G1 X142.028 Y133.689 E1.4118
G1 X142.028 Y133.049 E.03327
G1 X123.451 Y114.472 E1.36475
G1 X124.092 Y114.472 E.03327
G1 X142.028 Y132.408 E1.31769
G1 X142.028 Y131.768 E.03327
G1 X124.732 Y114.472 E1.27064
G1 X125.373 Y114.472 E.03327
G1 X140.25 Y129.349 E1.09298
G1 X140.571 Y129.029 E.02353
G1 X126.014 Y114.472 E1.06945
G1 X126.654 Y114.472 E.03327
G1 X140.891 Y128.709 E1.04592
G1 X141.211 Y128.388 E.02353
G1 X127.295 Y114.472 E1.02239
G1 X127.935 Y114.472 E.03327
G1 X141.532 Y128.068 E.99887
G1 X141.852 Y127.748 E.02353
G1 X128.576 Y114.472 E.97534
G1 X129.216 Y114.472 E.03327
G1 X142.028 Y127.284 E.94125
G1 X142.028 Y126.643 E.03327
G1 X129.857 Y114.472 E.8942
G1 X130.497 Y114.472 E.03327
G1 X142.028 Y126.003 E.84714
G1 X142.028 Y125.362 E.03327
G1 X131.138 Y114.472 E.80009
G1 X131.778 Y114.472 E.03327
G1 X142.028 Y124.722 E.75303
G1 X142.028 Y124.081 E.03327
G1 X132.419 Y114.472 E.70598
G1 X133.059 Y114.472 E.03327
G1 X140.256 Y121.668 E.52869
G1 X140.576 Y121.348 E.02353
G1 X133.7 Y114.472 E.50516
G1 X134.34 Y114.472 E.03327
G1 X140.896 Y121.028 E.48163
G1 X141.216 Y120.707 E.02353
G1 X134.981 Y114.472 E.45811
G1 X135.621 Y114.472 E.03327
G1 X141.537 Y120.387 E.43458
G1 X141.857 Y120.067 E.02353
G1 X136.262 Y114.472 E.41105
G1 X136.902 Y114.472 E.03327
G1 X142.028 Y119.598 E.37659
G1 X142.028 Y118.957 E.03327
G1 X137.543 Y114.472 E.32953
G1 X138.183 Y114.472 E.03327
G1 X142.028 Y118.317 E.28248
G1 X142.028 Y117.676 E.03327
G1 X138.824 Y114.472 E.23542
G1 X138.903 Y114.472 E.00413
G1 X139.251 Y114.82 E.02557
G1 X139.251 Y114.472 E.01808
G1 X139.464 Y114.472 E.01107
G1 X142.028 Y117.036 E.18837
G1 X142.028 Y116.395 E.03327
G1 X139.902 Y114.269 E.15619
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F3000
G1 X141.316 Y115.683 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 12/200
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.6 I-.509 J-1.105 P1  F30000
G1 X120.502 Y125.274 Z2.6
M73 P36 R14
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X120.514 Y125.233 E.00141
G3 X122.676 Y123.417 I2.486 J.765 E.09901
G1 X122.935 Y123.398 E.00861
G3 X120.45 Y125.484 I.065 J2.6 E.42594
G1 X120.488 Y125.332 E.0052
M204 S250
G1 X120.883 Y125.371 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X120.889 Y125.349 E.00071
G3 X122.725 Y123.807 I2.111 J.65 E.07788
G1 X122.945 Y123.79 E.00677
G3 X120.802 Y125.78 I.055 J2.208 E.32826
G1 X120.872 Y125.43 E.01097
; WIPE_START
M204 S10000
G1 X120.889 Y125.349 E-.03157
G1 X121.059 Y124.943 E-.16719
G1 X121.307 Y124.58 E-.16717
G1 X121.539 Y124.342 E-.12631
G1 X121.895 Y124.086 E-.16659
G1 X122.138 Y123.976 E-.10117
; WIPE_END
G1 E-.04 F1800
G1 X128.428 Y128.299 Z2.8 F30000
G1 X142.398 Y137.898 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X139.1 Y137.734 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42036
G1 F15000
G1 X139.736 Y137.098 E.02766
G1 X139.736 Y136.565 E.01642
G1 X138.736 Y137.565 E.0435
G1 X138.202 Y137.565 E.01642
G1 X139.736 Y136.031 E.06672
G1 X139.736 Y135.497 E.01642
G1 X137.668 Y137.565 E.08994
G1 X137.134 Y137.565 E.01642
G1 X139.736 Y134.963 E.11315
G1 X139.736 Y134.43 E.01642
G1 X136.601 Y137.565 E.13637
G1 X136.067 Y137.565 E.01642
G1 X139.736 Y133.896 E.15959
G1 X139.736 Y133.362 E.01642
G1 X135.533 Y137.565 E.18281
G1 X134.999 Y137.565 E.01642
G1 X139.736 Y132.828 E.20602
G1 X139.736 Y132.294 E.01642
G1 X134.465 Y137.565 E.22924
G1 X133.932 Y137.565 E.01642
G1 X139.736 Y131.761 E.25246
G1 X139.736 Y131.227 E.01642
G1 X133.398 Y137.565 E.27568
G1 X132.864 Y137.565 E.01642
G1 X139.736 Y130.693 E.29889
G1 X139.736 Y130.159 E.01642
G1 X132.33 Y137.565 E.32211
G1 X131.797 Y137.565 E.01642
G1 X139.736 Y129.626 E.34533
G1 X139.736 Y129.092 E.01642
G1 X131.263 Y137.565 E.36855
G1 X130.729 Y137.565 E.01642
G1 X139.736 Y128.558 E.39176
G1 X139.736 Y128.024 E.01642
G1 X130.195 Y137.565 E.41498
G1 X129.661 Y137.565 E.01642
G1 X139.736 Y127.49 E.4382
G1 X139.736 Y126.957 E.01642
G1 X129.128 Y137.565 E.46142
G1 X128.594 Y137.565 E.01642
G1 X139.736 Y126.423 E.48463
G1 X139.736 Y125.889 E.01642
G1 X128.06 Y137.565 E.50785
G1 X127.526 Y137.565 E.01642
G1 X139.736 Y125.355 E.53107
G1 X139.736 Y124.821 E.01642
G1 X126.993 Y137.565 E.55429
G1 X126.459 Y137.565 E.01642
G1 X139.736 Y124.288 E.5775
G1 X139.736 Y123.754 E.01642
G1 X125.925 Y137.565 E.60072
G1 X125.391 Y137.565 E.01642
G1 X139.736 Y123.22 E.62394
G1 X139.736 Y122.686 E.01642
G1 X124.857 Y137.565 E.64716
G1 X124.324 Y137.565 E.01642
G1 X139.736 Y122.153 E.67037
G1 X139.736 Y121.619 E.01642
G1 X123.79 Y137.565 E.69359
G1 X123.256 Y137.565 E.01642
G1 X139.736 Y121.085 E.71681
G1 X139.736 Y120.551 E.01642
G1 X122.722 Y137.565 E.74003
G1 X122.189 Y137.565 E.01642
G1 X139.736 Y120.017 E.76324
G1 X139.736 Y119.484 E.01642
G1 X121.655 Y137.565 E.78646
G1 X121.121 Y137.565 E.01642
G1 X139.736 Y118.95 E.80968
G1 X139.736 Y118.416 E.01642
G1 X120.587 Y137.565 E.8329
G1 X120.053 Y137.565 E.01642
G1 X139.736 Y117.882 E.85611
G1 X139.736 Y117.349 E.01642
G1 X119.52 Y137.565 E.87933
G1 X118.986 Y137.565 E.01642
G1 X139.736 Y116.815 E.90255
G1 X139.736 Y116.281 E.01642
G1 X118.452 Y137.565 E.92577
G1 X117.918 Y137.565 E.01642
G1 X139.736 Y115.747 E.94898
G1 X139.736 Y115.213 E.01642
G1 X117.384 Y137.565 E.9722
G1 X116.851 Y137.565 E.01642
G1 X139.736 Y114.68 E.99542
G1 X139.736 Y114.435 E.00752
G1 X139.447 Y114.435 E.0089
G1 X116.317 Y137.565 E1.00605
G1 X115.783 Y137.565 E.01642
G1 X138.913 Y114.435 E1.00605
G1 X138.379 Y114.435 E.01642
G1 X125.722 Y127.092 E.55051
G2 X125.908 Y126.372 I-2.724 J-1.086 E.02291
G1 X137.845 Y114.435 E.51922
G1 X137.311 Y114.435 E.01642
G1 X125.927 Y125.819 E.49516
G2 X125.861 Y125.352 I-3.15 J.207 E.01454
G1 X136.778 Y114.435 E.47482
G1 X136.244 Y114.435 E.01642
G1 X125.736 Y124.943 E.45704
G2 X125.568 Y124.578 I-3.711 J1.49 E.01238
G1 X135.71 Y114.435 E.44115
G1 X135.176 Y114.435 E.01642
G1 X125.357 Y124.255 E.4271
G2 X125.113 Y123.965 I-1.565 J1.074 E.01167
G1 X134.642 Y114.435 E.41451
G1 X134.109 Y114.435 E.01642
G1 X124.836 Y123.708 E.40335
G2 X124.519 Y123.491 I-2.83 J3.772 E.01181
G1 X133.575 Y114.435 E.39388
G1 X133.041 Y114.435 E.01642
G1 X124.167 Y123.309 E.38599
G2 X123.774 Y123.168 I-1.492 J3.55 E.01285
G1 X132.507 Y114.435 E.37987
G1 X131.974 Y114.435 E.01642
G1 X123.324 Y123.085 E.37623
G2 X122.801 Y123.074 I-.324 J2.96 E.01611
G1 X131.44 Y114.435 E.37575
G1 X130.906 Y114.435 E.01642
G1 X122.148 Y123.193 E.38093
G2 X120.19 Y125.152 I.888 J2.846 E.08859
G1 X113.935 Y131.406 E.27205
G1 X113.935 Y131.94 E.01642
G1 X120.074 Y125.802 E.26699
G2 X120.083 Y126.326 I3.44 J.198 E.01614
G1 X113.935 Y132.474 E.26742
G1 X113.935 Y133.007 E.01642
G1 X120.17 Y126.772 E.2712
G2 X120.308 Y127.169 I3.54 J-1.005 E.01291
G1 X113.935 Y133.541 E.27718
G1 X113.935 Y134.075 E.01642
G1 X120.491 Y127.519 E.28516
G2 X120.71 Y127.834 I1.683 J-.936 E.01182
G1 X113.935 Y134.609 E.29468
G1 X113.935 Y135.142 E.01642
G1 X120.963 Y128.114 E.3057
G2 X121.254 Y128.357 I1.36 J-1.334 E.01168
G1 X113.935 Y135.676 E.31836
G1 X113.935 Y136.21 E.01642
G1 X121.579 Y128.566 E.33248
G2 X121.941 Y128.738 I1.973 J-3.685 E.01233
G1 X113.935 Y136.744 E.34822
G1 X113.935 Y137.278 E.01642
G1 X122.352 Y128.86 E.36612
G2 X122.817 Y128.929 I.73 J-3.332 E.01447
G1 X114.182 Y137.565 E.37562
G1 X114.716 Y137.565 E.01642
G1 X123.367 Y128.913 E.37631
G2 X124.092 Y128.722 I-.433 J-3.111 E.02312
G1 X115.08 Y137.734 E.39202
G1 X113.766 Y131.042 F30000
G1 F15000
G1 X130.372 Y114.435 E.72233
G1 X129.838 Y114.435 E.01642
G1 X113.935 Y130.338 E.69173
G1 X113.935 Y129.805 E.01642
G1 X129.305 Y114.435 E.66852
G1 X128.771 Y114.435 E.01642
G1 X113.935 Y129.271 E.6453
G1 X113.935 Y128.737 E.01642
G1 X128.237 Y114.435 E.62208
G1 X127.703 Y114.435 E.01642
G1 X113.935 Y128.203 E.59886
G1 X113.935 Y127.67 E.01642
G1 X127.17 Y114.435 E.57565
G1 X126.636 Y114.435 E.01642
G1 X113.935 Y127.136 E.55243
G1 X113.935 Y126.602 E.01642
G1 X126.102 Y114.435 E.52921
G1 X125.568 Y114.435 E.01642
G1 X113.935 Y126.068 E.50599
G1 X113.935 Y125.534 E.01642
G1 X125.034 Y114.435 E.48278
G1 X124.501 Y114.435 E.01642
G1 X113.935 Y125.001 E.45956
G1 X113.935 Y124.467 E.01642
G1 X123.967 Y114.435 E.43634
G1 X123.433 Y114.435 E.01642
G1 X113.935 Y123.933 E.41312
G1 X113.935 Y123.399 E.01642
G1 X122.899 Y114.435 E.38991
M73 P37 R14
G1 X122.366 Y114.435 E.01642
G1 X113.935 Y122.866 E.36669
G1 X113.935 Y122.332 E.01642
G1 X121.832 Y114.435 E.34347
G1 X121.298 Y114.435 E.01642
G1 X113.935 Y121.798 E.32025
G1 X113.935 Y121.264 E.01642
G1 X120.764 Y114.435 E.29704
G1 X120.23 Y114.435 E.01642
G1 X113.935 Y120.73 E.27382
G1 X113.935 Y120.197 E.01642
G1 X119.697 Y114.435 E.2506
G1 X119.163 Y114.435 E.01642
G1 X113.935 Y119.663 E.22738
G1 X113.935 Y119.129 E.01642
G1 X118.629 Y114.435 E.20417
G1 X118.095 Y114.435 E.01642
G1 X113.935 Y118.595 E.18095
G1 X113.935 Y118.061 E.01642
G1 X117.561 Y114.435 E.15773
G1 X117.028 Y114.435 E.01642
G1 X113.935 Y117.528 E.13451
G1 X113.935 Y116.994 E.01642
G1 X116.494 Y114.435 E.1113
G1 X115.96 Y114.435 E.01642
G1 X113.935 Y116.46 E.08808
G1 X113.935 Y115.926 E.01642
G1 X115.426 Y114.435 E.06486
G1 X114.893 Y114.435 E.01642
G1 X113.935 Y115.393 E.04164
G1 X113.935 Y114.859 E.01642
G1 X114.528 Y114.266 E.02581
G1 X140.128 Y135.272 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X140.128 Y136.9 E.05401
G1 X142.05 Y134.978 E.09015
G1 X142.05 Y132.374 E.08639
G1 X140.128 Y130.452 E.09015
G1 X140.128 Y129.224 E.04074
G1 X142.05 Y127.302 E.09015
G1 X142.05 Y124.698 E.08639
G1 X140.128 Y122.776 E.09015
G1 X140.128 Y121.548 E.04074
G1 X142.05 Y119.626 E.09015
G1 X142.05 Y117.022 E.08639
G1 X140.128 Y115.1 E.09015
G1 X140.128 Y116.728 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.128 Y115.1 E-.61876
G1 X140.391 Y115.363 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 13/200
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.8 I-.542 J-1.089 P1  F30000
G1 X120.507 Y125.262 Z2.8
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X120.555 Y125.11 E.00527
G3 X122.676 Y123.417 I2.445 J.889 E.09471
G1 X122.935 Y123.398 E.00861
G3 X120.478 Y125.358 I.065 J2.601 E.43035
G1 X120.49 Y125.319 E.00134
M204 S250
G1 X120.886 Y125.378 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X121.011 Y125.042 E.01102
G3 X122.725 Y123.807 I1.988 J.952 E.06769
G1 X122.945 Y123.79 E.00677
G3 X120.862 Y125.456 I.055 J2.204 E.33766
G1 X120.868 Y125.436 E.00064
; WIPE_START
M204 S10000
G1 X121.011 Y125.042 E-.15911
G1 X121.238 Y124.666 E-.16706
G1 X121.537 Y124.343 E-.16728
G1 X121.895 Y124.086 E-.16728
G1 X122.133 Y123.978 E-.09927
; WIPE_END
G1 E-.04 F1800
G1 X128.424 Y128.3 Z3 F30000
G1 X142.398 Y137.898 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X138.549 Y137.734 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42035
G1 F15000
G1 X125.724 Y124.909 E.55782
G3 X125.91 Y125.629 I-2.865 J1.124 E.02292
G1 X137.846 Y137.565 E.51914
G1 X137.312 Y137.565 E.01642
G1 X125.929 Y126.182 E.49509
G3 X125.861 Y126.648 I-2.363 J-.107 E.0145
G1 X136.778 Y137.565 E.47483
G1 X136.244 Y137.565 E.01642
G1 X125.737 Y127.057 E.45702
G3 X125.566 Y127.42 I-1.899 J-.673 E.01236
G1 X135.711 Y137.565 E.44124
G1 X135.177 Y137.565 E.01642
G1 X125.359 Y127.747 E.42704
G3 X125.114 Y128.035 I-3.333 J-2.582 E.01165
G1 X134.643 Y137.565 E.41448
G1 X134.109 Y137.565 E.01642
G1 X124.834 Y128.289 E.40345
G3 X124.52 Y128.509 I-1.256 J-1.452 E.0118
G1 X133.575 Y137.565 E.39386
G1 X133.042 Y137.565 E.01642
G1 X124.169 Y128.692 E.38592
G3 X123.773 Y128.829 I-.886 J-1.915 E.01292
G1 X132.508 Y137.565 E.37995
G1 X131.974 Y137.565 E.01642
G1 X123.326 Y128.917 E.37615
G3 X122.805 Y128.929 I-.322 J-2.601 E.01607
G1 X131.44 Y137.565 E.37562
G1 X130.907 Y137.565 E.01642
G1 X122.15 Y128.809 E.38085
G3 X120.189 Y126.847 I.861 J-2.822 E.0888
G1 X113.935 Y120.593 E.27202
G1 X113.935 Y120.06 E.01642
G1 X120.075 Y126.2 E.26707
G3 X120.085 Y125.675 I2.122 J-.223 E.01617
G1 X113.935 Y119.526 E.26748
G1 X113.935 Y118.992 E.01642
G1 X120.169 Y125.226 E.27116
G3 X120.309 Y124.832 I2.037 J.502 E.01288
G1 X113.935 Y118.458 E.27724
G1 X113.935 Y117.925 E.01642
G1 X120.489 Y124.478 E.28506
G3 X120.71 Y124.166 I3.821 J2.472 E.01178
G1 X113.935 Y117.391 E.29469
G1 X113.935 Y116.857 E.01642
G1 X120.966 Y123.887 E.30579
G3 X121.254 Y123.641 I1.374 J1.318 E.01166
G1 X113.935 Y116.323 E.31831
G1 X113.935 Y115.789 E.01642
G1 X121.579 Y123.433 E.33245
G3 X121.944 Y123.264 I1.026 J1.738 E.01239
G1 X113.935 Y115.256 E.34832
G1 X113.935 Y114.722 E.01642
G1 X122.35 Y123.137 E.366
G3 X122.82 Y123.072 I.555 J2.316 E.0146
G1 X114.182 Y114.435 E.37567
G1 X114.716 Y114.435 E.01642
G1 X123.372 Y123.091 E.37647
G3 X124.088 Y123.273 I-.231 J2.403 E.02282
G1 X115.25 Y114.435 E.38441
G1 X115.784 Y114.435 E.01642
G1 X138.913 Y137.565 E1.00602
G1 X139.447 Y137.565 E.01642
G1 X116.318 Y114.435 E1.00602
G1 X116.851 Y114.435 E.01642
G1 X139.736 Y137.32 E.99536
G1 X139.736 Y136.786 E.01642
G1 X117.385 Y114.435 E.97215
G1 X117.919 Y114.435 E.01642
G1 X139.736 Y136.252 E.94893
G1 X139.736 Y135.718 E.01642
G1 X118.453 Y114.435 E.92571
G1 X118.986 Y114.435 E.01642
G1 X139.736 Y135.185 E.9025
G1 X139.736 Y134.651 E.01642
G1 X119.52 Y114.435 E.87928
G1 X120.054 Y114.435 E.01642
G1 X139.736 Y134.117 E.85607
G1 X139.736 Y133.583 E.01642
G1 X120.588 Y114.435 E.83285
G1 X121.121 Y114.435 E.01642
G1 X139.736 Y133.05 E.80963
G1 X139.736 Y132.516 E.01642
G1 X121.655 Y114.435 E.78642
G1 X122.189 Y114.435 E.01642
G1 X139.736 Y131.982 E.7632
G1 X139.736 Y131.448 E.01642
G1 X122.723 Y114.435 E.73998
G1 X123.257 Y114.435 E.01642
G1 X139.736 Y130.915 E.71677
G1 X139.736 Y130.381 E.01642
G1 X123.79 Y114.435 E.69355
G1 X124.324 Y114.435 E.01642
G1 X139.736 Y129.847 E.67033
G1 X139.736 Y129.313 E.01642
G1 X124.858 Y114.435 E.64712
G1 X125.392 Y114.435 E.01642
G1 X139.736 Y128.779 E.6239
G1 X139.736 Y128.246 E.01642
G1 X125.925 Y114.435 E.60069
G1 X126.459 Y114.435 E.01642
G1 X139.736 Y127.712 E.57747
G1 X139.736 Y127.178 E.01642
G1 X126.993 Y114.435 E.55425
G1 X127.527 Y114.435 E.01642
G1 X139.736 Y126.644 E.53104
G1 X139.736 Y126.111 E.01642
G1 X128.06 Y114.435 E.50782
G1 X128.594 Y114.435 E.01642
G1 X139.736 Y125.577 E.4846
G1 X139.736 Y125.043 E.01642
G1 X129.128 Y114.435 E.46139
G1 X129.662 Y114.435 E.01642
G1 X139.736 Y124.509 E.43817
G1 X139.736 Y123.976 E.01642
G1 X130.195 Y114.435 E.41496
G1 X130.729 Y114.435 E.01642
G1 X139.736 Y123.442 E.39174
G1 X139.736 Y122.908 E.01642
G1 X131.263 Y114.435 E.36852
G1 X131.797 Y114.435 E.01642
G1 X139.736 Y122.374 E.34531
G1 X139.736 Y121.841 E.01642
G1 X132.331 Y114.435 E.32209
G1 X132.864 Y114.435 E.01642
G1 X139.736 Y121.307 E.29887
G1 X139.736 Y120.773 E.01642
G1 X133.398 Y114.435 E.27566
G1 X133.932 Y114.435 E.01642
G1 X139.736 Y120.239 E.25244
G1 X139.736 Y119.705 E.01642
G1 X134.466 Y114.435 E.22923
G1 X134.999 Y114.435 E.01642
G1 X139.736 Y119.172 E.20601
G1 X139.736 Y118.638 E.01642
G1 X135.533 Y114.435 E.18279
G1 X136.067 Y114.435 E.01642
G1 X139.736 Y118.104 E.15958
G1 X139.736 Y117.57 E.01642
G1 X136.601 Y114.435 E.13636
G1 X137.134 Y114.435 E.01642
G1 X139.736 Y117.037 E.11314
G1 X139.736 Y116.503 E.01642
G1 X137.668 Y114.435 E.08993
G1 X138.202 Y114.435 E.01642
G1 X139.736 Y115.969 E.06671
G1 X139.736 Y115.435 E.01642
G1 X138.736 Y114.435 E.0435
G1 X139.27 Y114.435 E.01642
G1 X139.905 Y115.071 E.02766
G1 X140.128 Y116.728 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X140.128 Y115.1 E.05401
G1 X142.05 Y117.022 E.09015
G1 X142.05 Y119.626 E.08639
G1 X140.128 Y121.548 E.09015
G1 X140.128 Y122.776 E.04073
G1 X142.05 Y124.698 E.09015
G1 X142.05 Y127.302 E.08639
G1 X140.128 Y129.224 E.09015
G1 X140.128 Y130.452 E.04073
G1 X142.05 Y132.374 E.09015
G1 X142.05 Y134.978 E.08639
G1 X140.128 Y136.9 E.09015
G1 X140.128 Y135.272 E.05401
G1 X130.543 Y137.734 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42035
G1 F15000
G1 X113.935 Y121.127 E.72234
G1 X113.935 Y121.661 E.01642
G1 X129.839 Y137.565 E.69174
G1 X129.305 Y137.565 E.01642
G1 X113.935 Y122.195 E.66852
G1 X113.935 Y122.728 E.01642
G1 X128.772 Y137.565 E.64531
G1 X128.238 Y137.565 E.01642
G1 X113.935 Y123.262 E.62209
G1 X113.935 Y123.796 E.01642
G1 X127.704 Y137.565 E.59887
G1 X127.17 Y137.565 E.01642
G1 X113.935 Y124.33 E.57566
G1 X113.935 Y124.863 E.01642
G1 X126.637 Y137.565 E.55244
G1 X126.103 Y137.565 E.01642
G1 X113.935 Y125.397 E.52923
G1 X113.935 Y125.931 E.01642
G1 X125.569 Y137.565 E.50601
G1 X125.035 Y137.565 E.01642
G1 X113.935 Y126.465 E.48279
G1 X113.935 Y126.999 E.01642
G1 X124.501 Y137.565 E.45958
G1 X123.968 Y137.565 E.01642
G1 X113.935 Y127.532 E.43636
G1 X113.935 Y128.066 E.01642
G1 X123.434 Y137.565 E.41314
G1 X122.9 Y137.565 E.01642
G1 X113.935 Y128.6 E.38993
G1 X113.935 Y129.134 E.01642
G1 X122.366 Y137.565 E.36671
G1 X121.833 Y137.565 E.01642
G1 X113.935 Y129.667 E.3435
G1 X113.935 Y130.201 E.01642
G1 X121.299 Y137.565 E.32028
G1 X120.765 Y137.565 E.01642
G1 X113.935 Y130.735 E.29706
G1 X113.935 Y131.269 E.01642
G1 X120.231 Y137.565 E.27385
G1 X119.698 Y137.565 E.01642
G1 X113.935 Y131.802 E.25063
G1 X113.935 Y132.336 E.01642
G1 X119.164 Y137.565 E.22741
G1 X118.63 Y137.565 E.01642
G1 X113.935 Y132.87 E.2042
G1 X113.935 Y133.404 E.01642
G1 X118.096 Y137.565 E.18098
G1 X117.562 Y137.565 E.01642
G1 X113.935 Y133.938 E.15776
G1 X113.935 Y134.471 E.01642
G1 X117.029 Y137.565 E.13455
G1 X116.495 Y137.565 E.01642
G1 X113.935 Y135.005 E.11133
M73 P38 R14
G1 X113.935 Y135.539 E.01642
G1 X115.961 Y137.565 E.08812
G1 X115.427 Y137.565 E.01642
G1 X113.935 Y136.073 E.0649
G1 X113.935 Y136.606 E.01642
G1 X114.894 Y137.565 E.04168
G1 X114.36 Y137.565 E.01642
G1 X113.766 Y136.97 E.02585
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X114.36 Y137.565 E-.31935
G1 X114.894 Y137.565 E-.20283
G1 X114.451 Y137.122 E-.23782
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 14/200
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3 I1.084 J.554 P1  F30000
G1 X120.5 Y125.284 Z3
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X120.513 Y125.233 E.00175
G3 X122.676 Y123.417 I2.487 J.766 E.09902
G1 X122.935 Y123.398 E.00862
G3 X120.45 Y125.484 I.065 J2.601 E.42606
G1 X120.485 Y125.343 E.00485
M204 S250
G1 X120.881 Y125.382 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X120.891 Y125.35 E.00104
G3 X122.725 Y123.807 I2.108 J.645 E.07785
G1 X122.945 Y123.79 E.00677
G3 X120.805 Y125.78 I.055 J2.204 E.32752
G1 X120.87 Y125.441 E.01061
; WIPE_START
M204 S10000
G1 X120.891 Y125.35 E-.03564
G1 X121.01 Y125.039 E-.12627
G1 X121.238 Y124.665 E-.16646
G1 X121.537 Y124.343 E-.16724
G1 X121.895 Y124.086 E-.1673
G1 X122.128 Y123.981 E-.09708
; WIPE_END
G1 E-.04 F1800
G1 X128.42 Y128.301 Z3.2 F30000
G1 X142.398 Y137.898 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X113.602 Y137.898 E.95521
G1 X113.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.95521
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X139.32 Y137.734 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42205
G1 F15000
G1 X139.96 Y137.095 E.02794
G1 X139.96 Y136.559 E.01656
G1 X138.954 Y137.565 E.04395
G1 X138.417 Y137.565 E.01656
G1 X139.96 Y136.023 E.06738
G1 X139.96 Y135.486 E.01656
G1 X137.881 Y137.565 E.09081
G1 X137.345 Y137.565 E.01656
G1 X139.96 Y134.95 E.11423
G1 X139.96 Y134.414 E.01656
G1 X136.809 Y137.565 E.13766
G1 X136.273 Y137.565 E.01656
G1 X139.96 Y133.878 E.16108
G1 X139.96 Y133.342 E.01656
G1 X135.737 Y137.565 E.18451
G1 X135.2 Y137.565 E.01656
G1 X139.96 Y132.805 E.20793
G1 X139.96 Y132.269 E.01656
G1 X134.664 Y137.565 E.23136
G1 X134.128 Y137.565 E.01656
G1 X139.96 Y131.733 E.25479
G1 X139.96 Y131.197 E.01656
G1 X133.592 Y137.565 E.27821
G1 X133.056 Y137.565 E.01656
G1 X139.96 Y130.661 E.30164
G1 X139.96 Y130.125 E.01656
G1 X132.52 Y137.565 E.32506
G1 X131.983 Y137.565 E.01656
G1 X139.96 Y129.588 E.34849
G1 X139.96 Y129.052 E.01656
G1 X131.447 Y137.565 E.37192
G1 X130.911 Y137.565 E.01656
G1 X139.96 Y128.516 E.39534
G1 X139.96 Y127.98 E.01656
G1 X130.375 Y137.565 E.41877
G1 X129.839 Y137.565 E.01656
G1 X139.96 Y127.444 E.44219
G1 X139.96 Y126.908 E.01656
G1 X129.303 Y137.565 E.46562
G1 X128.766 Y137.565 E.01656
G1 X139.96 Y126.371 E.48905
G1 X139.96 Y125.835 E.01656
G1 X128.23 Y137.565 E.51247
G1 X127.694 Y137.565 E.01656
G1 X139.96 Y125.299 E.5359
G1 X139.96 Y124.763 E.01656
G1 X127.158 Y137.565 E.55932
G1 X126.622 Y137.565 E.01656
G1 X139.96 Y124.227 E.58275
G1 X139.96 Y123.691 E.01656
G1 X126.085 Y137.565 E.60618
G1 X125.549 Y137.565 E.01656
G1 X139.96 Y123.154 E.6296
G1 X139.96 Y122.618 E.01656
G1 X125.013 Y137.565 E.65303
G1 X124.477 Y137.565 E.01656
G1 X139.96 Y122.082 E.67645
G1 X139.96 Y121.546 E.01656
G1 X123.941 Y137.565 E.69988
G1 X123.405 Y137.565 E.01656
G1 X139.96 Y121.01 E.72331
G1 X139.96 Y120.474 E.01656
G1 X122.868 Y137.565 E.74673
G1 X122.332 Y137.565 E.01656
G1 X139.96 Y119.937 E.77016
G1 X139.96 Y119.401 E.01656
G1 X121.796 Y137.565 E.79358
G1 X121.26 Y137.565 E.01656
G1 X139.96 Y118.865 E.81701
G1 X139.96 Y118.329 E.01656
G1 X120.724 Y137.565 E.84043
G1 X120.188 Y137.565 E.01656
G1 X139.96 Y117.793 E.86386
G1 X139.96 Y117.257 E.01656
G1 X119.651 Y137.565 E.88729
G1 X119.115 Y137.565 E.01656
G1 X139.96 Y116.72 E.91071
G1 X139.96 Y116.184 E.01656
G1 X118.579 Y137.565 E.93414
G1 X118.043 Y137.565 E.01656
G1 X139.96 Y115.648 E.95756
G1 X139.96 Y115.112 E.01656
G1 X117.507 Y137.565 E.98099
G1 X116.971 Y137.565 E.01656
G1 X139.96 Y114.576 E1.00442
G1 X139.96 Y114.435 E.00434
G1 X139.564 Y114.435 E.01223
G1 X116.434 Y137.565 E1.01055
G1 X115.898 Y137.565 E.01656
G1 X139.028 Y114.435 E1.01055
G1 X138.491 Y114.435 E.01656
G1 X115.362 Y137.565 E1.01055
G1 X114.826 Y137.565 E.01656
G1 X123.501 Y128.89 E.37902
G3 X122.923 Y128.932 I-.501 J-2.894 E.01794
G1 X114.29 Y137.565 E.37718
G1 X113.935 Y137.565 E.01095
G1 X113.935 Y137.383 E.00562
G1 X122.438 Y128.88 E.3715
G3 X122.018 Y128.764 I.37 J-2.158 E.01349
G1 X113.935 Y136.847 E.35314
G1 X113.935 Y136.311 E.01656
G1 X121.643 Y128.603 E.33675
G3 X121.312 Y128.398 I.863 J-1.759 E.01205
G1 X113.935 Y135.774 E.3223
G1 X113.935 Y135.238 E.01656
G1 X121.014 Y128.159 E.30929
G3 X120.75 Y127.887 I3.51 J-3.672 E.01172
G1 X113.935 Y134.702 E.29775
G1 X113.935 Y134.166 E.01656
G1 X120.526 Y127.576 E.28794
G3 X120.337 Y127.228 I1.641 J-1.116 E.01224
G1 X113.935 Y133.63 E.2797
G1 X113.935 Y133.094 E.01656
G1 X120.188 Y126.841 E.27318
G3 X120.094 Y126.399 I2.167 J-.69 E.014
G1 X113.935 Y132.557 E.26908
G1 X113.935 Y132.021 E.01656
G1 X120.069 Y125.887 E.26799
G3 X120.163 Y125.258 I2.956 J.117 E.0197
G1 X113.935 Y131.485 E.27207
G1 X113.935 Y130.949 E.01656
G1 X130.449 Y114.435 E.7215
G1 X130.985 Y114.435 E.01656
G1 X122.258 Y123.162 E.38128
G3 X122.889 Y123.067 I.779 J3.04 E.01974
G1 X131.521 Y114.435 E.37714
G1 X132.057 Y114.435 E.01656
G1 X123.399 Y123.094 E.37831
G3 X123.84 Y123.188 I-.474 J3.304 E.01397
G1 X132.594 Y114.435 E.38243
G1 X133.13 Y114.435 E.01656
G1 X124.228 Y123.337 E.38891
G3 X124.577 Y123.524 I-.764 J1.84 E.01225
G1 X133.666 Y114.435 E.3971
G1 X134.202 Y114.435 E.01656
G1 X124.885 Y123.752 E.40706
G3 X125.159 Y124.015 I-1.176 J1.499 E.01173
G1 X134.738 Y114.435 E.41854
G1 X135.274 Y114.435 E.01656
G1 X125.399 Y124.31 E.43145
G3 X125.602 Y124.644 I-3.239 J2.198 E.01206
G1 X135.811 Y114.435 E.44602
G1 X136.347 Y114.435 E.01656
G1 X125.764 Y125.018 E.46238
G3 X125.881 Y125.437 I-3.596 J1.234 E.01344
G1 X136.883 Y114.435 E.48068
G1 X137.419 Y114.435 E.01656
G1 X125.933 Y125.922 E.50186
G3 X125.884 Y126.506 I-2.694 J.072 E.01815
G1 X138.125 Y114.266 E.53481
G1 X140.352 Y135.048 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X140.352 Y136.676 E.05401
G1 X142.05 Y134.978 E.07965
G1 X142.05 Y132.374 E.08639
G1 X140.352 Y130.676 E.07965
G1 X140.352 Y129 E.05558
G1 X142.05 Y127.302 E.07965
G1 X142.05 Y124.698 E.08639
G1 X140.352 Y123 E.07965
G1 X140.352 Y121.324 E.05558
G1 X142.05 Y119.626 E.07965
G1 X142.05 Y117.022 E.08639
G1 X140.352 Y115.324 E.07965
G1 X140.352 Y116.952 E.05401
G1 X113.766 Y115.033 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42205
G1 F15000
G1 X114.364 Y114.435 E.02613
G1 X114.9 Y114.435 E.01656
G1 X113.935 Y115.4 E.04214
G1 X113.935 Y115.936 E.01656
G1 X115.436 Y114.435 E.06557
G1 X115.972 Y114.435 E.01656
G1 X113.935 Y116.472 E.089
G1 X113.935 Y117.008 E.01656
G1 X116.508 Y114.435 E.11242
G1 X117.045 Y114.435 E.01656
G1 X113.935 Y117.545 E.13585
G1 X113.935 Y118.081 E.01656
G1 X117.581 Y114.435 E.15927
G1 X118.117 Y114.435 E.01656
G1 X113.935 Y118.617 E.1827
G1 X113.935 Y119.153 E.01656
G1 X118.653 Y114.435 E.20613
G1 X119.189 Y114.435 E.01656
G1 X113.935 Y119.689 E.22955
G1 X113.935 Y120.225 E.01656
G1 X119.725 Y114.435 E.25298
G1 X120.262 Y114.435 E.01656
G1 X113.935 Y120.762 E.2764
G1 X113.935 Y121.298 E.01656
G1 X120.798 Y114.435 E.29983
G1 X121.334 Y114.435 E.01656
G1 X113.935 Y121.834 E.32326
G1 X113.935 Y122.37 E.01656
G1 X121.87 Y114.435 E.34668
G1 X122.406 Y114.435 E.01656
G1 X113.935 Y122.906 E.37011
G1 X113.935 Y123.442 E.01656
G1 X122.942 Y114.435 E.39353
G1 X123.479 Y114.435 E.01656
G1 X113.935 Y123.979 E.41696
G1 X113.935 Y124.515 E.01656
G1 X124.015 Y114.435 E.44039
G1 X124.551 Y114.435 E.01656
G1 X113.935 Y125.051 E.46381
G1 X113.935 Y125.587 E.01656
G1 X125.087 Y114.435 E.48724
G1 X125.623 Y114.435 E.01656
G1 X113.935 Y126.123 E.51066
G1 X113.935 Y126.659 E.01656
G1 X126.16 Y114.435 E.53409
G1 X126.696 Y114.435 E.01656
G1 X113.935 Y127.196 E.55751
G1 X113.935 Y127.732 E.01656
G1 X127.232 Y114.435 E.58094
G1 X127.768 Y114.435 E.01656
G1 X113.935 Y128.268 E.60437
G1 X113.935 Y128.804 E.01656
G1 X128.304 Y114.435 E.62779
G1 X128.84 Y114.435 E.01656
G1 X113.935 Y129.34 E.65122
G1 X113.935 Y129.877 E.01656
G1 X129.377 Y114.435 E.67464
G1 X129.913 Y114.435 E.01656
G1 X113.766 Y130.582 E.70548
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X115.18 Y129.168 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 15/200
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.2 I.673 J1.014 P1  F30000
G1 X120.88 Y125.387 Z3.2
G1 Z3
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X120.893 Y125.35 E.00121
G3 X122.829 Y123.797 I2.108 J.644 E.08101
G1 X122.947 Y123.79 E.00365
G3 X120.807 Y125.781 I.054 J2.204 E.32748
G1 X120.869 Y125.446 E.01044
; WIPE_START
M204 S10000
G1 X120.893 Y125.35 E-.03772
G1 X121.059 Y124.943 E-.16708
G1 X121.307 Y124.579 E-.16718
G1 X121.622 Y124.272 E-.16731
G1 X121.992 Y124.033 E-.16722
G1 X122.123 Y123.982 E-.05348
; WIPE_END
G1 E-.04 F1800
G1 X128.415 Y128.301 Z3.4 F30000
G1 X142.398 Y137.898 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X139.7 Y137.898 E.08948
G1 X139.7 Y114.102 E.78935
G1 X142.398 Y114.102 E.08948
G1 X142.398 Y137.838 E.78736
M204 S250
G1 X142.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X113.21 Y138.29 E.90891
G1 X113.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.90891
G1 X142.79 Y138.23 E.75343
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
; WIPE_START
M204 S10000
G1 X140.79 Y138.234 E-.76
; WIPE_END
M73 P39 R14
G1 E-.04 F1800
G1 X140.125 Y137.474 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.4842
G1 F12000
G1 X140.125 Y114.586 E.82301
; WIPE_START
G1 X140.125 Y116.586 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X139.114 Y113.917 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F12000
M204 S2000
G1 X139.478 Y114.281 E.01581
G1 X139.478 Y114.814
G1 X138.581 Y113.917 E.03898
G1 X138.048 Y113.917
G1 X139.478 Y115.348 E.06216
G1 X139.478 Y115.881
G1 X137.514 Y113.917 E.08533
G1 X136.981 Y113.917
G1 X139.478 Y116.414 E.1085
G1 X139.478 Y116.948
G1 X136.448 Y113.917 E.13167
G1 X135.914 Y113.917
G1 X139.478 Y117.481 E.15485
G1 X139.478 Y118.014
G1 X135.381 Y113.917 E.17802
G1 X134.848 Y113.917
G1 X139.478 Y118.547 E.20119
G1 X139.478 Y119.081
G1 X134.315 Y113.917 E.22436
G1 X133.781 Y113.917
G1 X139.478 Y119.614 E.24754
G1 X139.478 Y120.147
G1 X133.248 Y113.917 E.27071
G1 X132.715 Y113.917
G1 X139.478 Y120.68 E.29388
G1 X139.478 Y121.214
G1 X132.182 Y113.917 E.31706
G1 X131.648 Y113.917
G1 X139.478 Y121.747 E.34023
G1 X139.478 Y122.28
G1 X131.115 Y113.917 E.3634
G1 X130.582 Y113.917
G1 X139.478 Y122.813 E.38657
G1 X139.478 Y123.347
G1 X130.049 Y113.917 E.40975
G1 X129.515 Y113.917
G1 X139.478 Y123.88 E.43292
G1 X139.478 Y124.413
G1 X128.982 Y113.917 E.45609
G1 X128.449 Y113.917
G1 X139.478 Y124.946 E.47926
G1 X139.478 Y125.48
G1 X127.916 Y113.917 E.50244
G1 X127.382 Y113.917
G1 X139.478 Y126.013 E.52561
G1 X139.478 Y126.546
G1 X126.849 Y113.917 E.54878
G1 X126.316 Y113.917
G1 X139.478 Y127.079 E.57195
G1 X139.478 Y127.613
G1 X125.783 Y113.917 E.59513
G1 X125.249 Y113.917
G1 X139.478 Y128.146 E.6183
G1 X139.478 Y128.679
G1 X124.716 Y113.917 E.64147
G1 X124.183 Y113.917
G1 X139.478 Y129.212 E.66464
G1 X139.478 Y129.746
G1 X123.65 Y113.917 E.68782
G1 X123.116 Y113.917
G1 X139.478 Y130.279 E.71099
G1 X139.478 Y130.812
G1 X122.583 Y113.917 E.73416
G1 X122.05 Y113.917
G1 X139.478 Y131.345 E.75733
G1 X139.478 Y131.879
G1 X121.517 Y113.917 E.78051
M73 P39 R13
G1 X120.983 Y113.917
G1 X139.478 Y132.412 E.80368
G1 X139.478 Y132.945
G1 X120.45 Y113.917 E.82685
G1 X119.917 Y113.917
G1 X139.478 Y133.478 E.85003
G1 X139.478 Y134.012
G1 X119.383 Y113.917 E.8732
G1 X118.85 Y113.917
G1 X139.478 Y134.545 E.89637
G1 X139.478 Y135.078
G1 X118.317 Y113.917 E.91954
G1 X117.784 Y113.917
G1 X139.478 Y135.612 E.94272
G1 X139.478 Y136.145
G1 X117.25 Y113.917 E.96589
G1 X116.717 Y113.917
G1 X139.478 Y136.678 E.98906
G1 X139.478 Y137.211
G1 X116.184 Y113.917 E1.01223
G1 X115.651 Y113.917
G1 X139.478 Y137.745 E1.03541
G1 X139.283 Y138.083
G1 X115.117 Y113.917 E1.0501
G1 X114.584 Y113.917
G1 X138.749 Y138.083 E1.0501
G1 X138.216 Y138.083
G1 X125.247 Y125.114 E.56356
G1 X125.408 Y125.808
G1 X137.683 Y138.083 E.53339
G1 X137.15 Y138.083
G1 X125.393 Y126.326 E.51088
G1 X125.293 Y126.76
G1 X136.616 Y138.083 E.49204
G1 X136.083 Y138.083
G1 X125.134 Y127.134 E.47578
G1 X124.925 Y127.458
G1 X135.55 Y138.083 E.46169
G1 X135.017 Y138.083
G1 X124.676 Y127.742 E.44936
G1 X124.382 Y127.981
G1 X134.483 Y138.083 E.43897
G1 X133.95 Y138.083
G1 X124.045 Y128.178 E.43042
G1 X123.658 Y128.324
G1 X133.417 Y138.083 E.42408
G1 X132.884 Y138.083
G1 X123.207 Y128.406 E.42049
G1 X122.659 Y128.391
G1 X132.35 Y138.083 E.42115
G1 X131.817 Y138.083
G1 X121.871 Y128.137 E.43219
; WIPE_START
M204 S10000
G1 X123.285 Y129.551 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X123.882 Y123.749 Z3.4 F30000
G1 Z3
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X114.051 Y113.917 E.42723
G1 X113.518 Y113.917
G1 X123.19 Y123.59 E.42032
G1 X122.674 Y123.607
G1 X113.417 Y114.35 E.40225
G1 X113.417 Y114.884
G1 X122.241 Y123.707 E.38344
G1 X121.866 Y123.866
G1 X113.417 Y115.417 E.36715
G1 X113.417 Y115.95
G1 X121.542 Y124.074 E.35303
G1 X121.259 Y124.325
G1 X113.417 Y116.483 E.34078
G1 X113.417 Y117.017
G1 X121.018 Y124.617 E.33028
G1 X120.823 Y124.955
G1 X113.417 Y117.55 E.3218
G1 X113.417 Y118.083
G1 X120.676 Y125.341 E.31541
G1 X120.592 Y125.792
G1 X113.417 Y118.616 E.31179
G1 X113.417 Y119.15
G1 X120.609 Y126.342 E.31252
G1 X120.862 Y127.128
G1 X113.417 Y119.683 E.32352
G1 X113.417 Y120.216
G1 X131.284 Y138.083 E.77638
G1 X130.751 Y138.083
G1 X113.417 Y120.749 E.75321
G1 X113.417 Y121.283
G1 X130.217 Y138.083 E.73004
G1 X129.684 Y138.083
G1 X113.417 Y121.816 E.70686
G1 X113.417 Y122.349
G1 X129.151 Y138.083 E.68369
G1 X128.618 Y138.083
G1 X113.417 Y122.882 E.66052
G1 X113.417 Y123.416
G1 X128.084 Y138.083 E.63735
M73 P40 R13
G1 X127.551 Y138.083
G1 X113.417 Y123.949 E.61417
G1 X113.417 Y124.482
G1 X127.018 Y138.083 E.591
G1 X126.484 Y138.083
G1 X113.417 Y125.016 E.56783
G1 X113.417 Y125.549
G1 X125.951 Y138.083 E.54466
G1 X125.418 Y138.083
G1 X113.417 Y126.082 E.52148
G1 X113.417 Y126.615
G1 X124.885 Y138.083 E.49831
G1 X124.351 Y138.083
G1 X113.417 Y127.149 E.47514
G1 X113.417 Y127.682
G1 X123.818 Y138.083 E.45197
G1 X123.285 Y138.083
G1 X113.417 Y128.215 E.42879
G1 X113.417 Y128.748
G1 X122.752 Y138.083 E.40562
G1 X122.218 Y138.083
G1 X113.417 Y129.282 E.38245
G1 X113.417 Y129.815
G1 X121.685 Y138.083 E.35928
G1 X121.152 Y138.083
G1 X113.417 Y130.348 E.3361
G1 X113.417 Y130.881
G1 X120.619 Y138.083 E.31293
G1 X120.085 Y138.083
G1 X113.417 Y131.415 E.28976
G1 X113.417 Y131.948
G1 X119.552 Y138.083 E.26659
G1 X119.019 Y138.083
G1 X113.417 Y132.481 E.24341
G1 X113.417 Y133.014
G1 X118.486 Y138.083 E.22024
G1 X117.952 Y138.083
G1 X113.417 Y133.548 E.19707
G1 X113.417 Y134.081
G1 X117.419 Y138.083 E.17389
G1 X116.886 Y138.083
G1 X113.417 Y134.614 E.15072
G1 X113.417 Y135.147
G1 X116.353 Y138.083 E.12755
G1 X115.819 Y138.083
G1 X113.417 Y135.681 E.10438
G1 X113.417 Y136.214
G1 X115.286 Y138.083 E.0812
G1 X114.753 Y138.083
G1 X113.417 Y136.747 E.05803
G1 X113.417 Y137.28
G1 X114.22 Y138.083 E.03486
; WIPE_START
M204 S10000
G1 X113.417 Y137.28 E-.4311
G1 X113.417 Y136.747 E-.20264
G1 X113.652 Y136.982 E-.12627
; WIPE_END
G1 E-.04 F1800
G1 X119.175 Y131.714 Z3.4 F30000
G1 X122.672 Y128.378 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.136336
G1 F15000
G1 X122.449 Y128.448 E.00177
; WIPE_START
G1 X122.672 Y128.378 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.473 Y126.139 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.111597
G1 F15000
G3 X125.393 Y126.304 I-3.417 J-1.558 E.00102
; WIPE_START
G1 X125.473 Y126.139 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X125.311 Y125.05 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.195479
G1 F15000
G1 X125.233 Y124.94 E.00168
; LINE_WIDTH: 0.163903
G1 X125.152 Y124.826 E.00138
; LINE_WIDTH: 0.133263
G1 X125.077 Y124.731 E.00089
; LINE_WIDTH: 0.100961
G1 X124.977 Y124.607 E.00075
G1 X124.402 Y124.031 F30000
; LINE_WIDTH: 0.0953556
G1 F15000
G1 X124.316 Y123.959 E.00048
; LINE_WIDTH: 0.118507
G1 X124.221 Y123.885 E.00074
; LINE_WIDTH: 0.150774
G1 X124.12 Y123.808 E.00111
; LINE_WIDTH: 0.190452
G1 X123.944 Y123.687 E.00257
G1 X123.478 Y123.635 F30000
; LINE_WIDTH: 0.108064
G1 F15000
G2 X123.261 Y123.52 I-2.297 J4.092 E.00131
; WIPE_START
G1 X123.478 Y123.635 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X121.81 Y128.198 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.210098
G1 F15000
G1 X121.654 Y128.078 E.00269
; LINE_WIDTH: 0.176246
G1 X121.467 Y127.918 E.00267
; LINE_WIDTH: 0.154435
G1 X121.123 Y127.579 E.00439
G1 X120.957 Y127.389 E.00229
; LINE_WIDTH: 0.204343
G1 X120.801 Y127.19 E.00333
; WIPE_START
G1 X120.957 Y127.389 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X127.722 Y123.853 Z3.4 F30000
G1 X140.549 Y117.149 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X140.549 Y115.521 E.05401
G1 X142.05 Y117.022 E.07041
G1 X142.05 Y119.626 E.08639
G1 X140.549 Y121.127 E.07041
G1 X140.549 Y123.197 E.06865
G1 X142.05 Y124.698 E.07041
G1 X142.05 Y127.302 E.08639
G1 X140.549 Y128.803 E.07041
G1 X140.549 Y130.873 E.06865
G1 X142.05 Y132.374 E.07041
G1 X142.05 Y134.978 E.08639
G1 X140.549 Y136.479 E.07041
G1 X140.549 Y134.851 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.549 Y136.479 E-.61876
G1 X140.812 Y136.216 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 16/200
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.4 I-.885 J-.835 P1  F30000
G1 X139.225 Y137.898 Z3.4
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3274
G1 X139.225 Y114.102 E.78935
G1 X142.398 Y114.102 E.10526
G1 X142.398 Y137.898 E.78935
G1 X139.285 Y137.898 E.10327
M204 S250
G1 X138.833 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3274
M204 S5000
G1 X138.833 Y113.71 E.75528
G1 X142.79 Y113.71 E.1216
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X138.893 Y138.29 E.11976
; WIPE_START
G1 F12000
M204 S10000
G1 X138.888 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.7 Y134.7 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F3274
G1 X140.7 Y136.328 E.05401
G1 X142.05 Y134.978 E.06334
G1 X142.05 Y132.374 E.08639
G1 X140.7 Y131.024 E.06334
G1 X140.7 Y128.652 E.07866
G1 X142.05 Y127.302 E.06334
G1 X142.05 Y124.698 E.08639
G1 X140.7 Y123.348 E.06334
G1 X140.7 Y120.976 E.07866
G1 X142.05 Y119.626 E.06334
G1 X142.05 Y117.022 E.08639
G1 X140.7 Y115.672 E.06334
G1 X140.7 Y117.3 E.05401
G1 X140.308 Y114.84 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3274
G1 X140.308 Y114.494 E.01061
G1 X139.617 Y114.494 E.02123
G1 X139.617 Y137.506 E.70707
G1 X140.308 Y137.506 E.02123
G1 X140.308 Y114.9 E.69461
G1 X139.962 Y137.16 F30000
; LINE_WIDTH: 0.35666
G1 F3274
G1 X139.962 Y114.9 E.56912
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X139.962 Y116.9 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 17/200
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.6 I-1.217 J-.018 P1  F30000
G1 X139.655 Y137.898 Z3.6
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2906
G1 X139.655 Y114.102 E.78935
G1 X142.398 Y114.102 E.091
G1 X142.398 Y137.898 E.78935
G1 X139.715 Y137.898 E.08901
M204 S250
G1 X139.263 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2906
M204 S5000
G1 X139.263 Y113.71 E.75528
G1 X142.79 Y113.71 E.10839
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X139.323 Y138.29 E.10654
; WIPE_START
G1 F12000
M204 S10000
G1 X139.318 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X139.708 Y128.668 Z3.8 F30000
G1 X140.423 Y114.682 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41954
G1 F2906
G1 X140.423 Y114.494 E.00578
G1 X140.047 Y114.494 E.01156
G1 X140.047 Y137.506 E.70624
G1 X140.423 Y137.506 E.01156
G1 X140.423 Y114.742 E.69862
G1 X141.106 Y114.45 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2906
G1 X140.815 Y114.45 E.00967
G1 X140.815 Y115.787 E.04434
G1 X142.05 Y117.022 E.05792
G1 X142.05 Y119.626 E.08639
G1 X140.815 Y120.861 E.05792
G1 X140.815 Y123.463 E.08632
G1 X142.05 Y124.698 E.05792
G1 X142.05 Y127.302 E.08639
G1 X140.815 Y128.537 E.05792
G1 X140.815 Y131.139 E.08632
G1 X142.05 Y132.374 E.05792
G1 X142.05 Y134.978 E.08639
G1 X140.815 Y136.213 E.05792
G1 X140.815 Y137.55 E.04434
G1 X141.106 Y137.55 E.00967
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.815 Y137.55 E-.11077
M73 P41 R13
G1 X140.815 Y136.213 E-.50798
G1 X141.078 Y135.95 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 18/200
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.8 I-1.047 J-.62 P1  F30000
G1 X139.924 Y137.898 Z3.8
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2459
G1 X139.924 Y114.102 E.78935
G1 X142.398 Y114.102 E.08206
G1 X142.398 Y137.898 E.78935
G1 X139.984 Y137.898 E.08007
M204 S250
G1 X139.532 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2459
M204 S5000
G1 X139.532 Y113.71 E.75528
G1 X142.79 Y113.71 E.10011
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X139.592 Y138.29 E.09826
; WIPE_START
G1 F12000
M204 S10000
G1 X139.587 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.413 Y137.409 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.61424
G1 F2459
G1 X140.413 Y114.651 E1.05948
G1 X141.106 Y114.45 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2459
G1 X140.903 Y114.45 E.00676
G1 X140.903 Y115.875 E.04725
G1 X142.05 Y117.022 E.05381
G1 X142.05 Y119.626 E.08639
G1 X140.903 Y120.773 E.05381
G1 X140.903 Y123.551 E.09213
G1 X142.05 Y124.698 E.05381
G1 X142.05 Y127.302 E.08639
G1 X140.903 Y128.449 E.05381
G1 X140.903 Y131.227 E.09213
G1 X142.05 Y132.374 E.05381
G1 X142.05 Y134.978 E.08639
G1 X140.903 Y136.125 E.05381
G1 X140.903 Y137.55 E.04725
G1 X141.106 Y137.55 E.00676
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.903 Y137.55 E-.07749
G1 X140.903 Y136.125 E-.54127
G1 X141.165 Y135.862 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 19/200
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4 I-1.083 J-.555 P1  F30000
G1 X140.121 Y137.898 Z4
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2469
G1 X140.121 Y114.102 E.78935
G1 X142.398 Y114.102 E.07552
G1 X142.398 Y137.898 E.78935
G1 X140.181 Y137.898 E.07353
M204 S250
G1 X139.729 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2469
M204 S5000
G1 X139.729 Y113.71 E.75528
G1 X142.79 Y113.71 E.09405
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X139.789 Y138.29 E.09221
; WIPE_START
G1 F12000
M204 S10000
G1 X139.784 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.543 Y137.476 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.48048
G1 F2469
G1 X140.543 Y114.584 E.8162
G1 X141.106 Y137.55 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2469
G1 X140.966 Y137.55 E.00467
G1 X140.966 Y136.062 E.04935
G1 X142.05 Y134.978 E.05085
G1 X142.05 Y132.374 E.08639
G1 X140.966 Y131.29 E.05085
G1 X140.966 Y128.386 E.09632
G1 X142.05 Y127.302 E.05085
G1 X142.05 Y124.698 E.08639
G1 X140.966 Y123.614 E.05085
G1 X140.966 Y120.71 E.09632
G1 X142.05 Y119.626 E.05085
G1 X142.05 Y117.022 E.08639
G1 X140.966 Y115.938 E.05085
G1 X140.966 Y114.45 E.04935
G1 X141.106 Y114.45 E.00467
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.966 Y114.45 E-.05347
G1 X140.966 Y115.938 E-.56529
G1 X141.229 Y116.201 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 20/200
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.2 I-1.216 J-.054 P1  F30000
G1 X140.272 Y137.898 Z4.2
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2451
G1 X140.272 Y114.102 E.78935
G1 X142.398 Y114.102 E.07052
G1 X142.398 Y137.898 E.78935
G1 X140.332 Y137.898 E.06853
M204 S250
G1 X139.88 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2451
M204 S5000
G1 X139.88 Y113.71 E.75528
G1 X142.79 Y113.71 E.08942
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X139.94 Y138.29 E.08757
; WIPE_START
G1 F12000
M204 S10000
G1 X139.935 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.639 Y137.531 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
G1 F2451
G1 X140.639 Y114.529 E.63726
G1 X141.106 Y114.45 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2451
G1 X141.007 Y114.45 E.00331
G1 X141.007 Y115.979 E.05071
G1 X142.05 Y117.022 E.04892
G1 X142.05 Y119.626 E.08639
G1 X141.007 Y120.669 E.04892
G1 X141.007 Y123.655 E.09904
G1 X142.05 Y124.698 E.04892
G1 X142.05 Y127.302 E.08639
G1 X141.007 Y128.345 E.04892
G1 X141.007 Y131.331 E.09904
G1 X142.05 Y132.374 E.04892
G1 X142.05 Y134.978 E.08639
G1 X141.007 Y136.021 E.04892
G1 X141.007 Y137.55 E.05071
G1 X141.106 Y137.55 E.00331
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X141.007 Y137.55 E-.03787
G1 X141.007 Y136.021 E-.58088
G1 X141.27 Y135.758 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 21/200
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.4 I-1.125 J-.464 P1  F30000
G1 X140.387 Y137.898 Z4.4
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2094
G1 X140.387 Y114.102 E.78935
G1 X142.398 Y114.102 E.06669
G1 X142.398 Y137.898 E.78935
G1 X140.447 Y137.898 E.0647
M204 S250
G1 X139.995 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2094
M204 S5000
M73 P42 R13
G1 X139.995 Y113.71 E.75528
G1 X142.79 Y113.71 E.08587
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.055 Y138.29 E.08403
; WIPE_START
G1 F12000
M204 S10000
G1 X140.05 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.326 Y128.663 Z4.6 F30000
G1 X140.736 Y117.336 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2094
G1 X140.736 Y115.708 E.05401
G1 X142.05 Y117.022 E.06164
G1 X142.05 Y119.626 E.08639
G1 X140.736 Y120.94 E.06164
G1 X140.736 Y123.384 E.08106
G1 X142.05 Y124.698 E.06164
G1 X142.05 Y127.302 E.08639
G1 X140.736 Y128.616 E.06164
G1 X140.736 Y131.06 E.08106
G1 X142.05 Y132.374 E.06164
G1 X142.05 Y134.978 E.08639
G1 X140.736 Y136.292 E.06164
G1 X140.736 Y134.664 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.736 Y136.292 E-.61876
G1 X140.999 Y136.029 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 22/200
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.6 I-1.172 J-.328 P1  F30000
G1 X140.475 Y137.898 Z4.6
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2085
G1 X140.475 Y114.102 E.78935
G1 X142.398 Y114.102 E.06379
G1 X142.398 Y137.898 E.78935
G1 X140.535 Y137.898 E.0618
M204 S250
G1 X140.083 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2085
M204 S5000
G1 X140.083 Y113.71 E.75528
G1 X142.79 Y113.71 E.08318
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.143 Y138.29 E.08134
; WIPE_START
G1 F12000
M204 S10000
G1 X140.138 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.476 Y128.665 Z4.8 F30000
G1 X141.106 Y114.45 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2085
G1 X140.823 Y114.45 E.00939
G1 X140.823 Y115.795 E.04462
G1 X142.05 Y117.022 E.05753
G1 X142.05 Y119.626 E.08639
G1 X140.823 Y120.853 E.05753
G1 X140.823 Y123.471 E.08687
G1 X142.05 Y124.698 E.05753
G1 X142.05 Y127.302 E.08639
G1 X140.823 Y128.529 E.05753
G1 X140.823 Y131.147 E.08687
G1 X142.05 Y132.374 E.05753
G1 X142.05 Y134.978 E.08639
G1 X140.823 Y136.205 E.05753
G1 X140.823 Y137.55 E.04462
G1 X141.106 Y137.55 E.00939
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.823 Y137.55 E-.10761
G1 X140.823 Y136.205 E-.51115
G1 X141.086 Y135.942 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 23/200
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.8 I-1.172 J-.328 P1  F30000
G1 X140.538 Y137.898 Z4.8
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2055
G1 X140.538 Y114.102 E.78935
G1 X142.398 Y114.102 E.06169
G1 X142.398 Y137.898 E.78935
G1 X140.598 Y137.898 E.0597
M204 S250
G1 X140.146 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2055
M204 S5000
G1 X140.146 Y113.71 E.75528
G1 X142.79 Y113.71 E.08124
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.206 Y138.29 E.07939
; WIPE_START
G1 F12000
M204 S10000
G1 X140.201 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2055
G1 X140.887 Y137.55 E.0073
G1 X140.887 Y136.141 E.04672
G1 X142.05 Y134.978 E.05457
G1 X142.05 Y132.374 E.08639
G1 X140.887 Y131.211 E.05457
G1 X140.887 Y128.465 E.09106
G1 X142.05 Y127.302 E.05457
G1 X142.05 Y124.698 E.08639
G1 X140.887 Y123.535 E.05457
G1 X140.887 Y120.789 E.09106
G1 X142.05 Y119.626 E.05457
G1 X142.05 Y117.022 E.08639
G1 X140.887 Y115.859 E.05457
G1 X140.887 Y114.45 E.04672
G1 X141.106 Y114.45 E.0073
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.887 Y114.45 E-.08359
G1 X140.887 Y115.859 E-.53517
G1 X141.149 Y116.121 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 24/200
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5 I-1.217 J-.032 P1  F30000
G1 X140.579 Y137.898 Z5
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2092
G1 X140.579 Y114.102 E.78935
G1 X142.398 Y114.102 E.06033
G1 X142.398 Y137.898 E.78935
G1 X140.639 Y137.898 E.05834
M204 S250
G1 X140.187 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2092
M204 S5000
G1 X140.187 Y113.71 E.75528
G1 X142.79 Y113.71 E.07998
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.247 Y138.29 E.07813
; WIPE_START
G1 F12000
M204 S10000
G1 X140.242 Y136.29 E-.76
; WIPE_END
M73 P43 R13
G1 E-.04 F1800
G1 X140.544 Y128.664 Z5.2 F30000
G1 X141.106 Y114.45 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2092
G1 X140.928 Y114.45 E.00594
G1 X140.928 Y115.9 E.04808
G1 X142.05 Y117.022 E.05264
G1 X142.05 Y119.626 E.08639
G1 X140.928 Y120.748 E.05264
G1 X140.928 Y123.576 E.09378
G1 X142.05 Y124.698 E.05264
G1 X142.05 Y127.302 E.08639
G1 X140.928 Y128.424 E.05264
G1 X140.928 Y131.252 E.09378
G1 X142.05 Y132.374 E.05264
G1 X142.05 Y134.978 E.08639
G1 X140.928 Y136.1 E.05264
G1 X140.928 Y137.55 E.04808
G1 X141.106 Y137.55 E.00594
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.928 Y137.55 E-.068
G1 X140.928 Y136.1 E-.55076
G1 X141.19 Y135.837 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 25/200
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5.2 I-1.17 J-.335 P1  F30000
G1 X140.6 Y137.898 Z5.2
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.6 Y114.102 E.78935
G1 X142.398 Y114.102 E.05966
G1 X142.398 Y137.898 E.78935
G1 X140.66 Y137.898 E.05767
M204 S250
G1 X140.207 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.207 Y113.71 E.75528
G1 X142.79 Y113.71 E.07935
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.267 Y138.29 E.07751
; WIPE_START
G1 F12000
M204 S10000
G1 X140.263 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.948 Y137.55 E.00527
G1 X140.948 Y136.08 E.04875
G1 X142.05 Y134.978 E.05169
G1 X142.05 Y132.374 E.08639
G1 X140.948 Y131.272 E.05169
G1 X140.948 Y128.404 E.09513
G1 X142.05 Y127.302 E.05169
G1 X142.05 Y124.698 E.08639
G1 X140.948 Y123.596 E.05169
G1 X140.948 Y120.728 E.09513
G1 X142.05 Y119.626 E.05169
G1 X142.05 Y117.022 E.08639
G1 X140.948 Y115.92 E.05169
G1 X140.948 Y114.45 E.04875
G1 X141.106 Y114.45 E.00526
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.948 Y114.45 E-.06031
G1 X140.948 Y115.92 E-.55845
G1 X141.211 Y116.183 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 26/200
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z5.4
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P43 R12
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z5.6 F30000
G1 X141.106 Y114.45 Z5.6
G1 Z5.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 27/200
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z5.6
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z5.8 F30000
G1 Z5.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P44 R12
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 28/200
; update layer progress
M73 L28
M991 S0 P27 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z5.8
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z6 F30000
G1 X141.106 Y114.45 Z6
G1 Z5.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 29/200
; update layer progress
M73 L29
M991 S0 P28 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z6
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z6.2 F30000
G1 Z5.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 30/200
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z6.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z6.2
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z6.4 F30000
G1 X141.106 Y114.45 Z6.4
G1 Z6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
M73 P45 R12
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 31/200
; update layer progress
M73 L31
M991 S0 P30 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z6.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z6.4
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z6.6 F30000
G1 Z6.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 32/200
; update layer progress
M73 L32
M991 S0 P31 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z6.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z6.6
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z6.8 F30000
G1 X141.106 Y114.45 Z6.8
G1 Z6.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 33/200
; update layer progress
M73 L33
M991 S0 P32 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z6.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z6.8
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z7 F30000
G1 Z6.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 34/200
; update layer progress
M73 L34
M991 S0 P33 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z7 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z7
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
M73 P46 R12
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z7.2 F30000
G1 X141.106 Y114.45 Z7.2
G1 Z6.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 35/200
; update layer progress
M73 L35
M991 S0 P34 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z7.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z7.2
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z7.4 F30000
G1 Z7
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 36/200
; update layer progress
M73 L36
M991 S0 P35 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z7.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z7.4
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z7.6 F30000
G1 X141.106 Y114.45 Z7.6
G1 Z7.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 37/200
; update layer progress
M73 L37
M991 S0 P36 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z7.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z7.6
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
M73 P47 R12
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z7.8 F30000
G1 Z7.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 38/200
; update layer progress
M73 L38
M991 S0 P37 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z7.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z7.8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z8 F30000
G1 X141.106 Y114.45 Z8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 39/200
; update layer progress
M73 L39
M991 S0 P38 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z8
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z8.2 F30000
G1 Z7.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 40/200
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z8.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z8.2
G1 Z8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P47 R11
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z8.4 F30000
G1 X141.106 Y114.45 Z8.4
M73 P48 R11
G1 Z8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 41/200
; update layer progress
M73 L41
M991 S0 P40 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z8.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z8.4
G1 Z8.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z8.6 F30000
G1 Z8.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 42/200
; update layer progress
M73 L42
M991 S0 P41 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z8.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z8.6
G1 Z8.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z8.8 F30000
G1 X141.106 Y114.45 Z8.8
G1 Z8.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 8.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 43/200
; update layer progress
M73 L43
M991 S0 P42 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z8.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z8.8
G1 Z8.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z9 F30000
G1 Z8.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P49 R11
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 8.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 44/200
; update layer progress
M73 L44
M991 S0 P43 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z9 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z9
G1 Z8.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z9.2 F30000
G1 X141.106 Y114.45 Z9.2
G1 Z8.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 9
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 45/200
; update layer progress
M73 L45
M991 S0 P44 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z9.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z9.2
G1 Z9
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z9.4 F30000
G1 Z9
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 9.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 46/200
; update layer progress
M73 L46
M991 S0 P45 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z9.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z9.4
G1 Z9.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z9.6 F30000
G1 X141.106 Y114.45 Z9.6
G1 Z9.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 9.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
M73 P50 R11
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 47/200
; update layer progress
M73 L47
M991 S0 P46 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z9.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z9.6
G1 Z9.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z9.8 F30000
G1 Z9.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 9.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 48/200
; update layer progress
M73 L48
M991 S0 P47 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z9.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z9.8
G1 Z9.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z10 F30000
G1 X141.106 Y114.45 Z10
G1 Z9.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 9.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 49/200
; update layer progress
M73 L49
M991 S0 P48 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z10 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z10
G1 Z9.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z10.2 F30000
G1 Z9.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 10
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 50/200
; update layer progress
M73 L50
M991 S0 P49 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z10.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z10.2
G1 Z10
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
M73 P51 R11
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z10.4 F30000
G1 X141.106 Y114.45 Z10.4
G1 Z10
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 10.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 51/200
; update layer progress
M73 L51
M991 S0 P50 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z10.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z10.4
G1 Z10.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z10.6 F30000
G1 Z10.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 10.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 52/200
; update layer progress
M73 L52
M991 S0 P51 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z10.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z10.6
G1 Z10.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z10.8 F30000
G1 X141.106 Y114.45 Z10.8
G1 Z10.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 10.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 53/200
; update layer progress
M73 L53
M991 S0 P52 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z10.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z10.8
G1 Z10.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P52 R11
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z11 F30000
G1 Z10.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 10.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 54/200
; update layer progress
M73 L54
M991 S0 P53 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z11 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z11
G1 Z10.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P52 R10
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z11.2 F30000
G1 X141.106 Y114.45 Z11.2
G1 Z10.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 11
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 55/200
; update layer progress
M73 L55
M991 S0 P54 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z11.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z11.2
G1 Z11
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z11.4 F30000
G1 Z11
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 11.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 56/200
; update layer progress
M73 L56
M991 S0 P55 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z11.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z11.4
G1 Z11.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z11.6 F30000
G1 X141.106 Y114.45 Z11.6
G1 Z11.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P53 R10
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 11.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 57/200
; update layer progress
M73 L57
M991 S0 P56 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z11.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z11.6
G1 Z11.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z11.8 F30000
G1 Z11.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 11.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 58/200
; update layer progress
M73 L58
M991 S0 P57 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z11.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z11.8
G1 Z11.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z12 F30000
G1 X141.106 Y114.45 Z12
G1 Z11.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 11.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 59/200
; update layer progress
M73 L59
M991 S0 P58 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z12 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z12
G1 Z11.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z12.2 F30000
G1 Z11.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
M73 P54 R10
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 12
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 60/200
; update layer progress
M73 L60
M991 S0 P59 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z12.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z12.2
G1 Z12
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z12.4 F30000
G1 X141.106 Y114.45 Z12.4
G1 Z12
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 12.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 61/200
; update layer progress
M73 L61
M991 S0 P60 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z12.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z12.4
G1 Z12.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z12.6 F30000
G1 Z12.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 12.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 62/200
; update layer progress
M73 L62
M991 S0 P61 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z12.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z12.6
G1 Z12.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z12.8 F30000
G1 X141.106 Y114.45 Z12.8
G1 Z12.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 12.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 63/200
; update layer progress
M73 L63
M991 S0 P62 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z12.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z12.8
G1 Z12.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
M73 P55 R10
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z13 F30000
G1 Z12.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 12.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 64/200
; update layer progress
M73 L64
M991 S0 P63 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z13 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z13
G1 Z12.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z13.2 F30000
G1 X141.106 Y114.45 Z13.2
G1 Z12.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 13
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 65/200
; update layer progress
M73 L65
M991 S0 P64 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z13.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z13.2
G1 Z13
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z13.4 F30000
G1 Z13
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 13.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 66/200
; update layer progress
M73 L66
M991 S0 P65 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z13.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z13.4
G1 Z13.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P56 R10
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z13.6 F30000
G1 X141.106 Y114.45 Z13.6
G1 Z13.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 13.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 67/200
; update layer progress
M73 L67
M991 S0 P66 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z13.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z13.6
G1 Z13.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z13.8 F30000
G1 Z13.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 13.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 68/200
; update layer progress
M73 L68
M991 S0 P67 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z13.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z13.8
G1 Z13.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P56 R9
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z14 F30000
G1 X141.106 Y114.45 Z14
G1 Z13.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 13.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 69/200
; update layer progress
M73 L69
M991 S0 P68 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z14 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z14
G1 Z13.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z14.2 F30000
M73 P57 R9
G1 Z13.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 14
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 70/200
; update layer progress
M73 L70
M991 S0 P69 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z14.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z14.2
G1 Z14
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z14.4 F30000
G1 X141.106 Y114.45 Z14.4
G1 Z14
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 14.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 71/200
; update layer progress
M73 L71
M991 S0 P70 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z14.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z14.4
G1 Z14.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z14.6 F30000
G1 Z14.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 14.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 72/200
; update layer progress
M73 L72
M991 S0 P71 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z14.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z14.6
G1 Z14.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z14.8 F30000
G1 X141.106 Y114.45 Z14.8
G1 Z14.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P58 R9
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 14.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 73/200
; update layer progress
M73 L73
M991 S0 P72 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z14.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z14.8
G1 Z14.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z15 F30000
G1 Z14.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 14.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 74/200
; update layer progress
M73 L74
M991 S0 P73 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z15 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z15
G1 Z14.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z15.2 F30000
G1 X141.106 Y114.45 Z15.2
G1 Z14.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 15
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 75/200
; update layer progress
M73 L75
M991 S0 P74 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z15.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z15.2
G1 Z15
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z15.4 F30000
G1 Z15
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 15.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
M73 P59 R9
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 76/200
; update layer progress
M73 L76
M991 S0 P75 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z15.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z15.4
G1 Z15.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z15.6 F30000
G1 X141.106 Y114.45 Z15.6
G1 Z15.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 15.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 77/200
; update layer progress
M73 L77
M991 S0 P76 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z15.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z15.6
G1 Z15.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z15.8 F30000
G1 Z15.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 15.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 78/200
; update layer progress
M73 L78
M991 S0 P77 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z15.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z15.8
G1 Z15.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z16 F30000
G1 X141.106 Y114.45 Z16
G1 Z15.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 15.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 79/200
; update layer progress
M73 L79
M991 S0 P78 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z16 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z16
G1 Z15.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
M73 P60 R9
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z16.2 F30000
G1 Z15.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 16
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 80/200
; update layer progress
M73 L80
M991 S0 P79 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z16.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z16.2
G1 Z16
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z16.4 F30000
G1 X141.106 Y114.45 Z16.4
G1 Z16
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 16.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 81/200
; update layer progress
M73 L81
M991 S0 P80 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z16.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z16.4
G1 Z16.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z16.6 F30000
G1 Z16.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 16.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 82/200
; update layer progress
M73 L82
M991 S0 P81 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z16.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z16.6
G1 Z16.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P60 R8
G1 X140.265 Y136.29 E-.76
; WIPE_END
M73 P61 R8
G1 E-.04 F1800
G1 X140.559 Y128.663 Z16.8 F30000
G1 X141.106 Y114.45 Z16.8
G1 Z16.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 16.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 83/200
; update layer progress
M73 L83
M991 S0 P82 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z16.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z16.8
G1 Z16.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z17 F30000
G1 Z16.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 16.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 84/200
; update layer progress
M73 L84
M991 S0 P83 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z17 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z17
G1 Z16.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z17.2 F30000
G1 X141.106 Y114.45 Z17.2
G1 Z16.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 17
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 85/200
; update layer progress
M73 L85
M991 S0 P84 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z17.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z17.2
G1 Z17
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z17.4 F30000
G1 Z17
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P62 R8
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 17.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 86/200
; update layer progress
M73 L86
M991 S0 P85 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z17.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z17.4
G1 Z17.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z17.6 F30000
G1 X141.106 Y114.45 Z17.6
G1 Z17.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 17.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 87/200
; update layer progress
M73 L87
M991 S0 P86 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z17.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z17.6
G1 Z17.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z17.8 F30000
G1 Z17.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 17.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 88/200
; update layer progress
M73 L88
M991 S0 P87 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z17.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z17.8
G1 Z17.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z18 F30000
G1 X141.106 Y114.45 Z18
G1 Z17.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
M73 P63 R8
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 17.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 89/200
; update layer progress
M73 L89
M991 S0 P88 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z18 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z18
G1 Z17.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z18.2 F30000
G1 Z17.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 18
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 90/200
; update layer progress
M73 L90
M991 S0 P89 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z18.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z18.2
G1 Z18
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z18.4 F30000
G1 X141.106 Y114.45 Z18.4
G1 Z18
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 18.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 91/200
; update layer progress
M73 L91
M991 S0 P90 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z18.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z18.4
G1 Z18.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z18.6 F30000
G1 Z18.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 18.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 92/200
; update layer progress
M73 L92
M991 S0 P91 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z18.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z18.6
G1 Z18.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
M73 P64 R8
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z18.8 F30000
G1 X141.106 Y114.45 Z18.8
G1 Z18.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 18.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 93/200
; update layer progress
M73 L93
M991 S0 P92 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z18.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z18.8
G1 Z18.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z19 F30000
G1 Z18.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 18.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 94/200
; update layer progress
M73 L94
M991 S0 P93 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z19 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z19
G1 Z18.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z19.2 F30000
G1 X141.106 Y114.45 Z19.2
G1 Z18.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 19
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 95/200
; update layer progress
M73 L95
M991 S0 P94 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z19.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z19.2
G1 Z19
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
M73 P65 R8
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z19.4 F30000
G1 Z19
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 19.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 96/200
; update layer progress
M73 L96
M991 S0 P95 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z19.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z19.4
G1 Z19.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P65 R7
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z19.6 F30000
G1 X141.106 Y114.45 Z19.6
G1 Z19.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 19.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 97/200
; update layer progress
M73 L97
M991 S0 P96 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z19.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z19.6
G1 Z19.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z19.8 F30000
G1 Z19.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 19.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 98/200
; update layer progress
M73 L98
M991 S0 P97 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z19.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z19.8
G1 Z19.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z20 F30000
G1 X141.106 Y114.45 Z20
M73 P66 R7
G1 Z19.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 19.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 99/200
; update layer progress
M73 L99
M991 S0 P98 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z20 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z20
G1 Z19.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z20.2 F30000
G1 Z19.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 20
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 100/200
; update layer progress
M73 L100
M991 S0 P99 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z20.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z20.2
G1 Z20
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z20.4 F30000
G1 X141.106 Y114.45 Z20.4
G1 Z20
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 20.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 101/200
; update layer progress
M73 L101
M991 S0 P100 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z20.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z20.4
G1 Z20.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z20.6 F30000
G1 Z20.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P67 R7
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 20.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 102/200
; update layer progress
M73 L102
M991 S0 P101 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z20.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z20.6
G1 Z20.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z20.8 F30000
G1 X141.106 Y114.45 Z20.8
G1 Z20.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 20.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 103/200
; update layer progress
M73 L103
M991 S0 P102 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z20.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z20.8
G1 Z20.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z21 F30000
G1 Z20.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 20.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 104/200
; update layer progress
M73 L104
M991 S0 P103 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z21 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z21
G1 Z20.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z21.2 F30000
G1 X141.106 Y114.45 Z21.2
G1 Z20.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 21
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
M73 P68 R7
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 105/200
; update layer progress
M73 L105
M991 S0 P104 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z21.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z21.2
G1 Z21
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z21.4 F30000
G1 Z21
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 21.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 106/200
; update layer progress
M73 L106
M991 S0 P105 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z21.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z21.4
G1 Z21.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z21.6 F30000
G1 X141.106 Y114.45 Z21.6
G1 Z21.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 21.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 107/200
; update layer progress
M73 L107
M991 S0 P106 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z21.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z21.6
G1 Z21.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z21.8 F30000
G1 Z21.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 21.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 108/200
; update layer progress
M73 L108
M991 S0 P107 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z21.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z21.8
G1 Z21.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
M73 P69 R7
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z22 F30000
G1 X141.106 Y114.45 Z22
G1 Z21.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 21.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 109/200
; update layer progress
M73 L109
M991 S0 P108 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z22 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z22
G1 Z21.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z22.2 F30000
G1 Z21.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 22
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 110/200
; update layer progress
M73 L110
M991 S0 P109 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z22.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z22.2
G1 Z22
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P69 R6
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z22.4 F30000
G1 X141.106 Y114.45 Z22.4
G1 Z22
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 22.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 111/200
; update layer progress
M73 L111
M991 S0 P110 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z22.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z22.4
G1 Z22.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P70 R6
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z22.6 F30000
G1 Z22.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 22.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 112/200
; update layer progress
M73 L112
M991 S0 P111 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z22.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z22.6
G1 Z22.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z22.8 F30000
G1 X141.106 Y114.45 Z22.8
G1 Z22.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 22.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 113/200
; update layer progress
M73 L113
M991 S0 P112 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z22.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z22.8
G1 Z22.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z23 F30000
G1 Z22.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 22.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 114/200
; update layer progress
M73 L114
M991 S0 P113 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z23 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z23
G1 Z22.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z23.2 F30000
G1 X141.106 Y114.45 Z23.2
G1 Z22.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P71 R6
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 23
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 115/200
; update layer progress
M73 L115
M991 S0 P114 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z23.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z23.2
G1 Z23
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z23.4 F30000
G1 Z23
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 23.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 116/200
; update layer progress
M73 L116
M991 S0 P115 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z23.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z23.4
G1 Z23.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z23.6 F30000
G1 X141.106 Y114.45 Z23.6
G1 Z23.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 23.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 117/200
; update layer progress
M73 L117
M991 S0 P116 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z23.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z23.6
G1 Z23.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z23.8 F30000
G1 Z23.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
M73 P72 R6
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 23.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 118/200
; update layer progress
M73 L118
M991 S0 P117 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z23.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z23.8
G1 Z23.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z24 F30000
G1 X141.106 Y114.45 Z24
G1 Z23.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 23.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 119/200
; update layer progress
M73 L119
M991 S0 P118 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z24 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z24
G1 Z23.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z24.2 F30000
G1 Z23.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 24
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 120/200
; update layer progress
M73 L120
M991 S0 P119 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z24.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z24.2
G1 Z24
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z24.4 F30000
G1 X141.106 Y114.45 Z24.4
G1 Z24
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 24.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 121/200
; update layer progress
M73 L121
M991 S0 P120 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z24.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z24.4
G1 Z24.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
M73 P73 R6
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z24.6 F30000
G1 Z24.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 24.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 122/200
; update layer progress
M73 L122
M991 S0 P121 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z24.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z24.6
G1 Z24.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z24.8 F30000
G1 X141.106 Y114.45 Z24.8
G1 Z24.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 24.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 123/200
; update layer progress
M73 L123
M991 S0 P122 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z24.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z24.8
G1 Z24.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z25 F30000
G1 Z24.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 24.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 124/200
; update layer progress
M73 L124
M991 S0 P123 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z25 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z25
G1 Z24.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
M73 P74 R5
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z25.2 F30000
G1 X141.106 Y114.45 Z25.2
G1 Z24.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 25
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 125/200
; update layer progress
M73 L125
M991 S0 P124 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z25.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z25.2
G1 Z25
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z25.4 F30000
G1 Z25
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 25.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 126/200
; update layer progress
M73 L126
M991 S0 P125 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z25.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z25.4
G1 Z25.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z25.6 F30000
G1 X141.106 Y114.45 Z25.6
G1 Z25.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 25.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 127/200
; update layer progress
M73 L127
M991 S0 P126 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z25.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z25.6
G1 Z25.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z25.8 F30000
M73 P75 R5
G1 Z25.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 25.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 128/200
; update layer progress
M73 L128
M991 S0 P127 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z25.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z25.8
G1 Z25.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z26 F30000
G1 X141.106 Y114.45 Z26
G1 Z25.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 25.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 129/200
; update layer progress
M73 L129
M991 S0 P128 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z26 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z26
G1 Z25.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z26.2 F30000
G1 Z25.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 26
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 130/200
; update layer progress
M73 L130
M991 S0 P129 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z26.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z26.2
G1 Z26
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z26.4 F30000
G1 X141.106 Y114.45 Z26.4
G1 Z26
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P76 R5
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 26.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 131/200
; update layer progress
M73 L131
M991 S0 P130 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z26.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z26.4
G1 Z26.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z26.6 F30000
G1 Z26.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 26.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 132/200
; update layer progress
M73 L132
M991 S0 P131 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z26.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z26.6
G1 Z26.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z26.8 F30000
G1 X141.106 Y114.45 Z26.8
G1 Z26.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 26.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 133/200
; update layer progress
M73 L133
M991 S0 P132 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z26.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z26.8
G1 Z26.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z27 F30000
G1 Z26.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 26.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
M73 P77 R5
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 134/200
; update layer progress
M73 L134
M991 S0 P133 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z27 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z27
G1 Z26.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z27.2 F30000
G1 X141.106 Y114.45 Z27.2
G1 Z26.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 27
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 135/200
; update layer progress
M73 L135
M991 S0 P134 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z27.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z27.2
G1 Z27
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z27.4 F30000
G1 Z27
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 27.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 136/200
; update layer progress
M73 L136
M991 S0 P135 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z27.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z27.4
G1 Z27.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z27.6 F30000
G1 X141.106 Y114.45 Z27.6
G1 Z27.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 27.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 137/200
; update layer progress
M73 L137
M991 S0 P136 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z27.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z27.6
G1 Z27.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3111
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3111
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
M73 P78 R5
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.52 Y128.662 Z27.8 F30000
G1 X140.994 Y114.494 Z27.8
G1 Z27.4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3111
G1 X140.994 Y137.506 E.70707
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y114.494 E.70707
G1 X141.054 Y114.494 E.02924
G1 X141.659 Y115 F30000
; LINE_WIDTH: 0.36025
G1 F3111
G1 X141.659 Y114.841 E.0041
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y137.159 E.57709
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y115.06 E.57144
; CHANGE_LAYER
; Z_HEIGHT: 27.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F12000
G1 X141.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 138/200
; update layer progress
M73 L138
M991 S0 P137 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z27.8 I-1.215 J-.062 P1  F30000
G1 X140.602 Y137.898 Z27.8
G1 Z27.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3122
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3122
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y137.506 Z28 F30000
G1 Z27.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
M73 P78 R4
G1 F3122
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y114.494 E.70707
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y137.446 E.70523
G1 X141.341 Y137.159 F30000
; LINE_WIDTH: 0.36025
G1 F3122
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y114.841 E.57709
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y137.099 E.57554
; CHANGE_LAYER
; Z_HEIGHT: 27.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X141.341 Y135.099 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 139/200
; update layer progress
M73 L139
M991 S0 P138 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z28 I-1.177 J-.311 P1  F30000
G1 X140.602 Y137.898 Z28
G1 Z27.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3092
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3092
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y137.506 Z28.2 F30000
G1 Z27.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3092
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y114.494 E.70707
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y137.446 E.70523
G1 X141.341 Y137.159 F30000
; LINE_WIDTH: 0.36025
G1 F3092
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y114.841 E.57709
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y137.099 E.57554
; CHANGE_LAYER
; Z_HEIGHT: 28
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y135.099 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 140/200
; update layer progress
M73 L140
M991 S0 P139 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z28.2 I1.214 J-.083 P1  F30000
G1 X140.602 Y124.3 Z28.2
G1 Z28
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3264
G1 X140.602 Y114.102 E.33827
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y124.3 E.33827
G1 X140.662 Y124.3 E.05758
; WIPE_START
G1 F15476.087
G1 X140.65 Y122.3 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.627 Y129.932 Z28.4 F30000
G1 X140.602 Y137.898 Z28.4
G1 Z28
G1 E.8 F1800
G1 F3264
G1 X140.602 Y127.7 E.33827
G1 X142.398 Y127.7 E.05957
G1 X142.398 Y137.898 E.33827
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3264
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
M73 P79 R4
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.941 Y128.688 Z28.4 F30000
G1 X140.994 Y128.093 Z28.4
G1 Z28
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3264
G1 X140.994 Y137.506 E.28924
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.093 E.28924
G1 X141.054 Y128.093 E.02924
G1 X141.341 Y128.44 F30000
; LINE_WIDTH: 0.36025
G1 F3264
G1 X141.341 Y137.159 E.22546
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y128.44 E.22546
G1 X141.401 Y128.44 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y128.44 E-.09779
G1 X141.659 Y130.182 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X142.583 Y126.615 Z28.4 F30000
G1 Z28
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F3264
M204 S2000
G1 X141.72 Y127.478 E.03749
G1 X141.187 Y127.478
G1 X142.583 Y126.082 E.06067
G1 X142.583 Y125.549
G1 X140.653 Y127.478 E.08384
G1 X140.417 Y127.181
G1 X142.583 Y125.015 E.09409
G1 X142.543 Y124.522
G1 X140.417 Y126.647 E.09236
G1 X140.417 Y126.114
G1 X142.009 Y124.522 E.06918
G1 X141.476 Y124.522
G1 X140.417 Y125.581 E.04601
G1 X140.417 Y125.048
G1 X140.943 Y124.522 E.02284
M204 S10000
G1 X140.994 Y123.907 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3264
G1 X142.006 Y123.907 E.03109
G1 X142.006 Y114.494 E.28924
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.847 E.2874
G1 X141.341 Y123.56 F30000
; LINE_WIDTH: 0.36025
G1 F3264
G1 X141.659 Y123.56 E.00821
G1 X141.659 Y114.841 E.22546
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y123.5 E.22391
; CHANGE_LAYER
; Z_HEIGHT: 28.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y121.5 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 141/200
; update layer progress
M73 L141
M991 S0 P140 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z28.4 I-1.216 J-.055 P1  F30000
G1 X140.602 Y137.898 Z28.4
G1 Z28.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2141
G1 X140.602 Y127.225 E.35405
G1 X142.398 Y127.225 E.05957
G1 X142.398 Y137.898 E.35405
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2141
M204 S5000
G1 X140.21 Y126.833 E.35205
G1 X142.79 Y126.833 E.07928
G1 X142.79 Y138.29 E.35205
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.26 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z28.6 F30000
G1 Z28.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2141
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05158
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05158
G1 X140.95 Y128.402 E.09529
G1 X141.779 Y127.573 E.03888
G1 X142.05 Y127.573 E.00898
G1 X142.05 Y128.93 E.04503
; WIPE_START
G1 F15476.087
G1 X142.05 Y127.573 E-.51586
G1 X141.779 Y127.573 E-.1029
G1 X141.516 Y127.836 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y124.775 Z28.6 F30000
G1 Z28.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2141
G1 X140.602 Y114.102 E.35405
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y124.775 E.35405
G1 X140.662 Y124.775 E.05758
M204 S250
G1 X140.21 Y125.167 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2141
M204 S5000
G1 X140.21 Y113.71 E.35205
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y125.167 E.35205
G1 X140.27 Y125.167 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.26 Y123.167 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X142.05 Y123.07 Z28.6 F30000
G1 Z28.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2141
G1 X142.05 Y124.427 E.04503
G1 X141.779 Y124.427 E.00898
G1 X140.95 Y123.598 E.03888
G1 X140.95 Y120.726 E.09529
G1 X142.05 Y119.626 E.05158
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05158
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 28.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 142/200
; update layer progress
M73 L142
M991 S0 P141 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z28.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z28.6
G1 Z28.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2950
G1 X140.602 Y127.655 E.33977
G1 X142.398 Y127.655 E.05957
G1 X142.398 Y137.898 E.33977
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2950
M204 S5000
G1 X140.21 Y127.263 E.33883
G1 X142.79 Y127.263 E.07928
G1 X142.79 Y138.29 E.33883
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.259 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.94 Y128.845 Z28.8 F30000
G1 X142.006 Y128.553 Z28.8
G1 Z28.4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F2950
G1 X142.006 Y128.047 E.01554
G1 X140.994 Y128.047 E.03109
G1 X140.994 Y137.506 E.29063
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.613 E.27324
G1 X141.659 Y128.553 F30000
; LINE_WIDTH: 0.36025
G1 F2950
G1 X141.659 Y128.394 E.0041
G1 X141.341 Y128.394 E.00821
G1 X141.341 Y137.159 E.22663
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y128.613 E.22098
; WIPE_START
G1 F12000
G1 X141.659 Y130.613 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y124.345 Z28.8 F30000
G1 Z28.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2950
G1 X140.602 Y114.102 E.33977
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y124.345 E.33977
G1 X140.662 Y124.345 E.05758
M204 S250
G1 X140.21 Y124.737 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2950
M204 S5000
G1 X140.21 Y113.71 E.33883
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y124.737 E.33883
G1 X140.27 Y124.737 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.259 Y122.737 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.937 Y115.135 Z28.8 F30000
G1 X140.994 Y114.494 Z28.8
G1 Z28.4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F2950
G1 X140.994 Y123.953 E.29063
G1 X142.006 Y123.953 E.03109
G1 X142.006 Y114.494 E.29063
G1 X141.054 Y114.494 E.02924
G1 X141.659 Y115 F30000
; LINE_WIDTH: 0.36025
G1 F2950
G1 X141.659 Y114.841 E.0041
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y123.606 E.22663
G1 X141.659 Y123.606 E.00821
G1 X141.659 Y115.06 E.22098
; CHANGE_LAYER
; Z_HEIGHT: 28.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F12000
G1 X141.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 143/200
; update layer progress
M73 L143
M991 S0 P142 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z28.8 I-1.215 J-.062 P1  F30000
G1 X140.602 Y137.898 Z28.8
G1 Z28.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
M73 P80 R4
G1 F2870
G1 X140.602 Y127.924 E.33085
G1 X142.398 Y127.924 E.05957
G1 X142.398 Y137.898 E.33085
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2870
M204 S5000
G1 X140.21 Y127.532 E.33057
G1 X142.79 Y127.532 E.07928
G1 X142.79 Y138.29 E.33057
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.259 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.96 Y128.69 Z29 F30000
G1 X140.994 Y128.316 Z29
G1 Z28.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2870
G1 X140.994 Y137.506 E.28237
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.316 E.28237
G1 X141.054 Y128.316 E.02924
G1 X141.341 Y128.663 F30000
; LINE_WIDTH: 0.36026
G1 F2870
G1 X141.341 Y137.159 E.21968
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y128.663 E.21968
G1 X141.401 Y128.663 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y128.663 E-.09779
G1 X141.659 Y130.406 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y124.076 Z29 F30000
G1 Z28.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2870
G1 X140.602 Y114.102 E.33085
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y124.076 E.33085
G1 X140.662 Y124.076 E.05758
M204 S250
G1 X140.21 Y124.468 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2870
M204 S5000
G1 X140.21 Y113.71 E.33057
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y124.468 E.33057
G1 X140.27 Y124.468 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.259 Y122.468 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.684 Z29 F30000
G1 Z28.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2870
G1 X142.006 Y123.684 E.03109
G1 X142.006 Y114.494 E.28237
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.624 E.28053
G1 X141.341 Y123.337 F30000
; LINE_WIDTH: 0.36026
G1 F2870
G1 X141.659 Y123.337 E.00821
G1 X141.659 Y114.841 E.21968
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y123.277 E.21813
; CHANGE_LAYER
; Z_HEIGHT: 28.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X141.341 Y121.277 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 144/200
; update layer progress
M73 L144
M991 S0 P143 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z29 I-1.216 J-.054 P1  F30000
G1 X140.602 Y137.898 Z29
G1 Z28.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2811
G1 X140.602 Y128.121 E.32431
G1 X142.398 Y128.121 E.05957
G1 X142.398 Y137.898 E.32431
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2811
M204 S5000
G1 X140.21 Y127.729 E.32451
G1 X142.79 Y127.729 E.07928
G1 X142.79 Y138.29 E.32451
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.259 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.977 Y128.691 Z29.2 F30000
G1 X140.994 Y128.513 Z29.2
G1 Z28.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2811
G1 X140.994 Y137.506 E.27631
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.513 E.27631
G1 X141.054 Y128.513 E.02924
G1 X141.341 Y128.861 F30000
; LINE_WIDTH: 0.36026
G1 F2811
G1 X141.341 Y137.159 E.21458
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y128.861 E.21458
G1 X141.401 Y128.861 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y128.861 E-.09779
G1 X141.659 Y130.603 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y123.879 Z29.2 F30000
G1 Z28.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2811
G1 X140.602 Y114.102 E.32431
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.879 E.32431
G1 X140.662 Y123.879 E.05758
M204 S250
G1 X140.21 Y124.271 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2811
M204 S5000
G1 X140.21 Y113.71 E.32451
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y124.271 E.32451
G1 X140.27 Y124.271 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.259 Y122.271 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.487 Z29.2 F30000
G1 Z28.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2811
G1 X142.006 Y123.487 E.03109
G1 X142.006 Y114.494 E.27631
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.427 E.27447
G1 X141.341 Y123.139 F30000
; LINE_WIDTH: 0.36026
G1 F2811
G1 X141.659 Y123.139 E.00821
G1 X141.659 Y114.841 E.21458
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y123.079 E.21303
; CHANGE_LAYER
; Z_HEIGHT: 29
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y121.079 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 145/200
; update layer progress
M73 L145
M991 S0 P144 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z29.2 I-1.216 J-.053 P1  F30000
G1 X140.602 Y137.898 Z29.2
G1 Z29
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2773
G1 X140.602 Y128.272 E.31931
G1 X142.398 Y128.272 E.05957
G1 X142.398 Y137.898 E.31931
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2773
M204 S5000
G1 X140.21 Y127.88 E.31987
G1 X142.79 Y127.88 E.07928
G1 X142.79 Y138.29 E.31987
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.991 Y128.693 Z29.4 F30000
G1 X140.994 Y128.664 Z29.4
G1 Z29
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2773
G1 X140.994 Y137.506 E.27168
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.664 E.27168
G1 X141.054 Y128.664 E.02924
G1 X141.341 Y129.011 F30000
; LINE_WIDTH: 0.36025
G1 F2773
G1 X141.341 Y137.159 E.21068
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.011 E.21068
G1 X141.401 Y129.011 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.011 E-.09779
G1 X141.659 Y130.754 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y123.728 Z29.4 F30000
G1 Z29
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2773
G1 X140.602 Y114.102 E.31931
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.728 E.31931
G1 X140.662 Y123.728 E.05758
M204 S250
G1 X140.21 Y124.12 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2773
M204 S5000
G1 X140.21 Y113.71 E.31987
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y124.12 E.31987
G1 X140.27 Y124.12 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y122.12 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.336 Z29.4 F30000
G1 Z29
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2773
G1 X142.006 Y123.336 E.03109
G1 X142.006 Y114.494 E.27168
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.276 E.26983
G1 X141.341 Y122.989 F30000
; LINE_WIDTH: 0.36025
G1 F2773
G1 X141.659 Y122.989 E.00821
G1 X141.659 Y114.841 E.21068
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.929 E.20913
; CHANGE_LAYER
; Z_HEIGHT: 29.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y120.929 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 146/200
; update layer progress
M73 L146
M991 S0 P145 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z29.4 I-1.216 J-.053 P1  F30000
G1 X140.602 Y137.898 Z29.4
G1 Z29.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2744
M73 P81 R4
G1 X140.602 Y128.388 E.31547
G1 X142.398 Y128.388 E.05957
G1 X142.398 Y137.898 E.31547
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2744
M204 S5000
G1 X140.21 Y127.996 E.31631
G1 X142.79 Y127.996 E.07928
G1 X142.79 Y138.29 E.31631
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.78 Z29.6 F30000
G1 Z29.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2744
G1 X140.994 Y137.506 E.26812
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.78 E.26812
G1 X141.054 Y128.78 E.02924
G1 X141.341 Y129.127 F30000
; LINE_WIDTH: 0.36025
G1 F2744
G1 X141.341 Y137.159 E.20768
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.127 E.20768
G1 X141.401 Y129.127 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.127 E-.09779
G1 X141.659 Y130.87 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y123.612 Z29.6 F30000
G1 Z29.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2744
G1 X140.602 Y114.102 E.31547
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.612 E.31547
G1 X140.662 Y123.612 E.05758
M204 S250
G1 X140.21 Y124.004 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2744
M204 S5000
G1 X140.21 Y113.71 E.31631
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y124.004 E.31631
G1 X140.27 Y124.004 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y122.004 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.22 Z29.6 F30000
G1 Z29.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2744
G1 X142.006 Y123.22 E.03109
G1 X142.006 Y114.494 E.26812
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.16 E.26628
G1 X141.341 Y122.873 F30000
; LINE_WIDTH: 0.36025
G1 F2744
G1 X141.659 Y122.873 E.00821
G1 X141.659 Y114.841 E.20768
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.813 E.20613
; CHANGE_LAYER
; Z_HEIGHT: 29.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X141.341 Y120.813 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 147/200
; update layer progress
M73 L147
M991 S0 P146 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z29.6 I-1.216 J-.053 P1  F30000
G1 X140.602 Y137.898 Z29.6
G1 Z29.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2722
G1 X140.602 Y128.475 E.31258
G1 X142.398 Y128.475 E.05957
G1 X142.398 Y137.898 E.31258
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2722
M204 S5000
G1 X140.21 Y128.083 E.31364
G1 X142.79 Y128.083 E.07928
G1 X142.79 Y138.29 E.31364
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.867 Z29.8 F30000
G1 Z29.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2722
G1 X140.994 Y137.506 E.26544
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.867 E.26544
G1 X141.054 Y128.867 E.02924
G1 X141.341 Y129.214 F30000
; LINE_WIDTH: 0.36025
G1 F2722
G1 X141.341 Y137.159 E.20543
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.214 E.20543
G1 X141.401 Y129.214 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.214 E-.09779
G1 X141.659 Y130.957 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y123.525 Z29.8 F30000
G1 Z29.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2722
G1 X140.602 Y114.102 E.31258
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.525 E.31258
G1 X140.662 Y123.525 E.05758
M204 S250
G1 X140.21 Y123.917 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2722
M204 S5000
G1 X140.21 Y113.71 E.31364
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.917 E.31364
G1 X140.27 Y123.917 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y121.917 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.133 Z29.8 F30000
G1 Z29.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2722
G1 X142.006 Y123.133 E.03109
G1 X142.006 Y114.494 E.26544
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.073 E.2636
G1 X141.341 Y122.786 F30000
; LINE_WIDTH: 0.36025
G1 F2722
G1 X141.659 Y122.786 E.00821
G1 X141.659 Y114.841 E.20543
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.726 E.20388
; CHANGE_LAYER
; Z_HEIGHT: 29.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y120.726 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 148/200
; update layer progress
M73 L148
M991 S0 P147 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z29.8 I-1.216 J-.052 P1  F30000
G1 X140.602 Y137.898 Z29.8
G1 Z29.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2706
G1 X140.602 Y128.538 E.31049
G1 X142.398 Y128.538 E.05957
G1 X142.398 Y137.898 E.31049
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2706
M204 S5000
G1 X140.21 Y128.146 E.3117
G1 X142.79 Y128.146 E.07928
G1 X142.79 Y138.29 E.3117
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.93 Z30 F30000
G1 Z29.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2706
G1 X140.994 Y137.506 E.26351
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.93 E.26351
G1 X141.054 Y128.93 E.02924
G1 X141.341 Y129.277 F30000
; LINE_WIDTH: 0.36025
G1 F2706
G1 X141.341 Y137.159 E.2038
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.277 E.2038
G1 X141.401 Y129.277 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.277 E-.09779
G1 X141.659 Y131.02 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y123.462 Z30 F30000
G1 Z29.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2706
G1 X140.602 Y114.102 E.31049
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.462 E.31049
G1 X140.662 Y123.462 E.05758
M204 S250
G1 X140.21 Y123.854 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2706
M204 S5000
G1 X140.21 Y113.71 E.3117
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.854 E.3117
G1 X140.27 Y123.854 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y121.854 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.07 Z30 F30000
G1 Z29.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2706
G1 X142.006 Y123.07 E.03109
G1 X142.006 Y114.494 E.26351
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.01 E.26166
G1 X141.341 Y122.723 F30000
; LINE_WIDTH: 0.36025
G1 F2706
G1 X141.659 Y122.723 E.00821
G1 X141.659 Y114.841 E.2038
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.663 E.20225
; CHANGE_LAYER
; Z_HEIGHT: 29.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X141.341 Y120.663 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 149/200
; update layer progress
M73 L149
M991 S0 P148 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z30 I-1.216 J-.052 P1  F30000
G1 X140.602 Y137.898 Z30
G1 Z29.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2696
G1 X140.602 Y128.579 E.30913
G1 X142.398 Y128.579 E.05957
G1 X142.398 Y137.898 E.30913
G1 X140.662 Y137.898 E.05758
M204 S250
M73 P82 R4
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2696
M204 S5000
G1 X140.21 Y128.187 E.31045
G1 X142.79 Y128.187 E.07928
G1 X142.79 Y138.29 E.31045
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.971 Z30.2 F30000
G1 Z29.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2696
G1 X140.994 Y137.506 E.26225
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.971 E.26225
G1 X141.054 Y128.971 E.02924
G1 X141.341 Y129.318 F30000
; LINE_WIDTH: 0.36025
G1 F2696
G1 X141.341 Y137.159 E.20275
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.318 E.20275
G1 X141.401 Y129.318 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.318 E-.09779
G1 X141.659 Y131.061 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.613 Y123.5 Z30.2 F30000
G1 X140.602 Y123.421 Z30.2
G1 Z29.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2696
G1 X140.602 Y114.102 E.30913
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.421 E.30913
G1 X140.662 Y123.421 E.05758
M204 S250
G1 X140.21 Y123.813 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2696
M204 S5000
G1 X140.21 Y113.71 E.31045
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.813 E.31045
G1 X140.27 Y123.813 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y121.813 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.029 Z30.2 F30000
G1 Z29.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2696
G1 X142.006 Y123.029 E.03109
G1 X142.006 Y114.494 E.26225
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y122.969 E.26041
G1 X141.341 Y122.682 F30000
; LINE_WIDTH: 0.36025
G1 F2696
G1 X141.659 Y122.682 E.00821
G1 X141.659 Y114.841 E.20275
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.622 E.20119
; CHANGE_LAYER
; Z_HEIGHT: 30
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y120.622 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 150/200
; update layer progress
M73 L150
M991 S0 P149 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z30.2 I-1.216 J-.052 P1  F30000
G1 X140.602 Y137.898 Z30.2
G1 Z30
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2691
G1 X140.602 Y128.599 E.30846
G1 X142.398 Y128.599 E.05957
G1 X142.398 Y137.898 E.30846
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2691
M204 S5000
G1 X140.21 Y128.207 E.30983
G1 X142.79 Y128.207 E.07928
G1 X142.79 Y138.29 E.30983
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.991 Z30.4 F30000
G1 Z30
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2691
G1 X140.994 Y137.506 E.26163
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.991 E.26163
G1 X141.054 Y128.991 E.02924
G1 X141.341 Y129.338 F30000
; LINE_WIDTH: 0.36025
G1 F2691
G1 X141.341 Y137.159 E.20222
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.338 E.20222
G1 X141.401 Y129.338 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.338 E-.09779
G1 X141.659 Y131.081 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.618 Y123.52 Z30.4 F30000
G1 X140.602 Y123.401 Z30.4
G1 Z30
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2691
G1 X140.602 Y114.102 E.30846
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.401 E.30846
G1 X140.662 Y123.401 E.05758
M204 S250
G1 X140.21 Y123.793 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2691
M204 S5000
G1 X140.21 Y113.71 E.30983
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.793 E.30983
G1 X140.27 Y123.793 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y121.793 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.009 Z30.4 F30000
G1 Z30
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2691
G1 X142.006 Y123.009 E.03109
G1 X142.006 Y114.494 E.26163
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y122.949 E.25979
G1 X141.341 Y122.662 F30000
; LINE_WIDTH: 0.36025
G1 F2691
G1 X141.659 Y122.662 E.00821
G1 X141.659 Y114.841 E.20222
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.602 E.20067
; CHANGE_LAYER
; Z_HEIGHT: 30.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y120.602 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 151/200
; update layer progress
M73 L151
M991 S0 P150 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z30.4 I-1.216 J-.052 P1  F30000
G1 X140.602 Y137.898 Z30.4
G1 Z30.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2691
G1 X140.602 Y128.599 E.30846
G1 X142.398 Y128.599 E.05957
G1 X142.398 Y137.898 E.30846
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P82 R3
G1 F2691
M204 S5000
G1 X140.21 Y128.207 E.30983
G1 X142.79 Y128.207 E.07928
G1 X142.79 Y138.29 E.30983
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.991 Z30.6 F30000
G1 Z30.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2691
G1 X140.994 Y137.506 E.26163
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.991 E.26163
G1 X141.054 Y128.991 E.02924
G1 X141.341 Y129.338 F30000
; LINE_WIDTH: 0.36025
G1 F2691
G1 X141.341 Y137.159 E.20222
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.338 E.20222
G1 X141.401 Y129.338 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.338 E-.09779
G1 X141.659 Y131.081 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.618 Y123.52 Z30.6 F30000
G1 X140.602 Y123.401 Z30.6
G1 Z30.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2691
G1 X140.602 Y114.102 E.30846
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.401 E.30846
G1 X140.662 Y123.401 E.05758
M204 S250
G1 X140.21 Y123.793 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2691
M204 S5000
G1 X140.21 Y113.71 E.30983
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.793 E.30983
G1 X140.27 Y123.793 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y121.793 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.009 Z30.6 F30000
G1 Z30.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2691
G1 X142.006 Y123.009 E.03109
G1 X142.006 Y114.494 E.26163
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y122.949 E.25979
G1 X141.341 Y122.662 F30000
; LINE_WIDTH: 0.36025
G1 F2691
G1 X141.659 Y122.662 E.00821
G1 X141.659 Y114.841 E.20222
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.602 E.20067
; CHANGE_LAYER
; Z_HEIGHT: 30.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X141.341 Y120.602 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 152/200
; update layer progress
M73 L152
M991 S0 P151 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z30.6 I-1.216 J-.052 P1  F30000
G1 X140.602 Y137.898 Z30.6
G1 Z30.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2696
G1 X140.602 Y128.579 E.30913
G1 X142.398 Y128.579 E.05957
G1 X142.398 Y137.898 E.30913
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P83 R3
G1 F2696
M204 S5000
G1 X140.21 Y128.187 E.31045
G1 X142.79 Y128.187 E.07928
G1 X142.79 Y138.29 E.31045
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.971 Z30.8 F30000
G1 Z30.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2696
G1 X140.994 Y137.506 E.26225
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.971 E.26225
G1 X141.054 Y128.971 E.02924
G1 X141.341 Y129.318 F30000
; LINE_WIDTH: 0.36025
G1 F2696
G1 X141.341 Y137.159 E.20275
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.318 E.20275
G1 X141.401 Y129.318 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.318 E-.09779
G1 X141.659 Y131.061 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.613 Y123.5 Z30.8 F30000
G1 X140.602 Y123.421 Z30.8
G1 Z30.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2696
G1 X140.602 Y114.102 E.30913
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.421 E.30913
G1 X140.662 Y123.421 E.05758
M204 S250
G1 X140.21 Y123.813 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2696
M204 S5000
G1 X140.21 Y113.71 E.31045
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.813 E.31045
G1 X140.27 Y123.813 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y121.813 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.029 Z30.8 F30000
G1 Z30.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2696
G1 X142.006 Y123.029 E.03109
G1 X142.006 Y114.494 E.26225
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y122.969 E.26041
G1 X141.341 Y122.682 F30000
; LINE_WIDTH: 0.36025
G1 F2696
G1 X141.659 Y122.682 E.00821
G1 X141.659 Y114.841 E.20275
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.622 E.20119
; CHANGE_LAYER
; Z_HEIGHT: 30.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y120.622 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 153/200
; update layer progress
M73 L153
M991 S0 P152 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z30.8 I-1.216 J-.052 P1  F30000
G1 X140.602 Y137.898 Z30.8
G1 Z30.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2706
G1 X140.602 Y128.538 E.31049
G1 X142.398 Y128.538 E.05957
G1 X142.398 Y137.898 E.31049
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2706
M204 S5000
G1 X140.21 Y128.146 E.3117
G1 X142.79 Y128.146 E.07928
G1 X142.79 Y138.29 E.3117
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.93 Z31 F30000
G1 Z30.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2706
G1 X140.994 Y137.506 E.26351
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.93 E.26351
G1 X141.054 Y128.93 E.02924
G1 X141.341 Y129.277 F30000
; LINE_WIDTH: 0.36025
G1 F2706
G1 X141.341 Y137.159 E.2038
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.277 E.2038
G1 X141.401 Y129.277 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.277 E-.09779
G1 X141.659 Y131.02 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y123.462 Z31 F30000
G1 Z30.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2706
G1 X140.602 Y114.102 E.31049
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.462 E.31049
G1 X140.662 Y123.462 E.05758
M204 S250
G1 X140.21 Y123.854 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2706
M204 S5000
G1 X140.21 Y113.71 E.3117
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.854 E.3117
G1 X140.27 Y123.854 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y121.854 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.07 Z31 F30000
G1 Z30.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2706
G1 X142.006 Y123.07 E.03109
G1 X142.006 Y114.494 E.26351
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.01 E.26166
G1 X141.341 Y122.723 F30000
; LINE_WIDTH: 0.36025
G1 F2706
G1 X141.659 Y122.723 E.00821
G1 X141.659 Y114.841 E.2038
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.663 E.20225
; CHANGE_LAYER
; Z_HEIGHT: 30.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X141.341 Y120.663 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 154/200
; update layer progress
M73 L154
M991 S0 P153 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z31 I-1.216 J-.052 P1  F30000
G1 X140.602 Y137.898 Z31
G1 Z30.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2739
G1 X140.602 Y128.475 E.31258
G1 X142.398 Y128.475 E.05957
G1 X142.398 Y137.898 E.31258
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2739
M204 S5000
G1 X140.21 Y128.105 E.31296
G1 X140.21 Y128.083 E.00067
G1 X142.79 Y128.083 E.07928
G1 X142.79 Y128.105 E.00067
G1 X142.79 Y138.29 E.31296
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.867 Z31.2 F30000
G1 Z30.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2739
G1 X140.994 Y137.506 E.26544
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.867 E.26544
G1 X141.054 Y128.867 E.02924
G1 X141.341 Y129.214 F30000
; LINE_WIDTH: 0.36025
G1 F2739
G1 X141.341 Y137.159 E.20543
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.214 E.20543
G1 X141.401 Y129.214 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.214 E-.09779
G1 X141.659 Y130.957 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y123.525 Z31.2 F30000
G1 Z30.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2739
G1 X140.602 Y114.102 E.31258
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.525 E.31258
G1 X140.662 Y123.525 E.05758
M204 S250
G1 X140.21 Y123.895 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2739
M204 S5000
G1 X140.21 Y113.71 E.31296
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.895 E.31296
G1 X142.79 Y123.917 E.00067
G1 X140.248 Y123.917 E.07811
; WIPE_START
G1 F12000
M204 S10000
G1 X140.241 Y121.917 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.133 Z31.2 F30000
G1 Z30.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2739
G1 X142.006 Y123.133 E.03109
G1 X142.006 Y114.494 E.26544
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.073 E.2636
G1 X141.341 Y122.786 F30000
; LINE_WIDTH: 0.36025
G1 F2739
G1 X141.659 Y122.786 E.00821
G1 X141.659 Y114.841 E.20543
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.726 E.20388
; CHANGE_LAYER
; Z_HEIGHT: 31
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y120.726 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 155/200
; update layer progress
M73 L155
M991 S0 P154 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z31.2 I-1.211 J-.117 P1  F30000
G1 X140.602 Y128.388 Z31.2
G1 Z31
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2739
G1 X142.398 Y128.388 E.05957
G1 X142.398 Y137.898 E.31547
G1 X140.602 Y137.898 E.05957
G1 X140.602 Y128.448 E.31348
M204 S250
G1 X140.21 Y127.996 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2739
M204 S5000
G1 X142.79 Y127.996 E.07928
G1 X142.79 Y128.042 E.00142
G1 X142.79 Y138.29 E.3149
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.21 Y138.29 E.07928
G1 X140.21 Y128.056 E.31447
; WIPE_START
M73 P84 R3
G1 F12000
M204 S10000
G1 X142.209 Y128.009 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.78 Z31.4 F30000
G1 Z31
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2739
G1 X140.994 Y137.506 E.26812
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.78 E.26812
G1 X141.054 Y128.78 E.02924
G1 X141.341 Y129.127 F30000
; LINE_WIDTH: 0.36025
G1 F2739
G1 X141.341 Y137.159 E.20768
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.127 E.20768
G1 X141.401 Y129.127 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.127 E-.09779
G1 X141.659 Y130.87 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y123.612 Z31.4 F30000
G1 Z31
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2739
G1 X140.602 Y114.102 E.31547
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.612 E.31547
G1 X140.662 Y123.612 E.05758
M204 S250
G1 X140.21 Y123.958 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2739
M204 S5000
G1 X140.21 Y113.71 E.3149
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.958 E.3149
G1 X142.79 Y124.004 E.00142
G1 X140.224 Y124.004 E.07885
; WIPE_START
G1 F11100
M204 S10000
G1 X140.221 Y122.004 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.22 Z31.4 F30000
G1 Z31
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2739
G1 X142.006 Y123.22 E.03109
G1 X142.006 Y114.494 E.26812
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.16 E.26628
G1 X141.341 Y122.873 F30000
; LINE_WIDTH: 0.36025
G1 F2739
G1 X141.659 Y122.873 E.00821
G1 X141.659 Y114.841 E.20768
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.813 E.20613
; CHANGE_LAYER
; Z_HEIGHT: 31.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y120.813 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 156/200
; update layer progress
M73 L156
M991 S0 P155 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z31.4 I-1.211 J-.12 P1  F30000
G1 X140.602 Y128.272 Z31.4
G1 Z31.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2777
G1 X142.398 Y128.272 E.05957
G1 X142.398 Y137.898 E.31931
G1 X140.602 Y137.898 E.05957
G1 X140.602 Y128.332 E.31732
M204 S250
G1 X140.21 Y127.88 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2777
M204 S5000
G1 X142.79 Y127.88 E.07928
G1 X142.79 Y127.955 E.0023
G1 X142.79 Y128.355 E.01229
G1 X142.79 Y138.29 E.30528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.21 Y138.29 E.07928
G1 X140.21 Y127.955 E.31757
G1 X140.21 Y127.94 E.00046
; WIPE_START
G1 F12000
M204 S10000
G1 X142.209 Y127.893 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.664 Z31.6 F30000
G1 Z31.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2777
G1 X140.994 Y137.506 E.27168
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.664 E.27168
G1 X141.054 Y128.664 E.02924
G1 X141.341 Y129.011 F30000
; LINE_WIDTH: 0.36025
G1 F2777
G1 X141.341 Y137.159 E.21068
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y129.011 E.21068
G1 X141.401 Y129.011 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y129.011 E-.09779
G1 X141.659 Y130.754 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y123.728 Z31.6 F30000
G1 Z31.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2777
G1 X140.602 Y114.102 E.31931
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.728 E.31931
G1 X140.662 Y123.728 E.05758
M204 S250
G1 X140.21 Y124.045 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2777
M204 S5000
G1 X140.21 Y113.71 E.31757
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.645 E.30528
G1 X142.79 Y124.045 E.01229
G1 X142.79 Y124.12 E.0023
G1 X140.21 Y124.12 E.07928
G1 X140.21 Y124.105 E.00046
; WIPE_START
G1 F6830.73
M204 S10000
G1 X140.21 Y122.105 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.336 Z31.6 F30000
G1 Z31.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2777
G1 X142.006 Y123.336 E.03109
G1 X142.006 Y114.494 E.27168
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.276 E.26983
G1 X141.341 Y122.989 F30000
; LINE_WIDTH: 0.36025
G1 F2777
G1 X141.659 Y122.989 E.00821
G1 X141.659 Y114.841 E.21068
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y122.929 E.20913
; CHANGE_LAYER
; Z_HEIGHT: 31.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X141.341 Y120.929 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 157/200
; update layer progress
M73 L157
M991 S0 P156 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z31.6 I-1.211 J-.124 P1  F30000
G1 X140.602 Y128.121 Z31.6
G1 Z31.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2830
G1 X142.398 Y128.121 E.05957
G1 X142.398 Y137.898 E.32431
G1 X140.602 Y137.898 E.05957
G1 X140.602 Y128.181 E.32232
M204 S250
G1 X140.21 Y127.729 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2830
M204 S5000
G1 X142.79 Y127.729 E.07928
G1 X142.79 Y127.839 E.00337
G1 X142.79 Y128.239 E.01229
G1 X142.79 Y128.639 E.01229
G1 X142.79 Y138.29 E.29655
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.21 Y138.29 E.07928
G1 X140.21 Y128.239 E.30884
G1 X140.21 Y127.839 E.01229
G1 X140.21 Y127.789 E.00153
; WIPE_START
G1 F9300
M204 S10000
G1 X142.209 Y127.743 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y128.513 Z31.8 F30000
G1 Z31.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2830
G1 X140.994 Y137.506 E.27631
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.513 E.27631
G1 X141.054 Y128.513 E.02924
G1 X141.341 Y128.861 F30000
; LINE_WIDTH: 0.36026
G1 F2830
G1 X141.341 Y137.159 E.21458
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y128.861 E.21458
G1 X141.401 Y128.861 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y128.861 E-.09779
G1 X141.659 Y130.603 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y123.879 Z31.8 F30000
G1 Z31.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2830
G1 X140.602 Y114.102 E.32431
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.879 E.32431
G1 X140.662 Y123.879 E.05758
M204 S250
G1 X140.21 Y124.161 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2830
M204 S5000
G1 X140.21 Y113.71 E.32113
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.361 E.29655
G1 X142.79 Y123.761 E.01229
G1 X142.79 Y124.161 E.01229
G1 X142.79 Y124.271 E.00337
G1 X140.21 Y124.271 E.07928
G1 X140.21 Y124.221 E.00153
; WIPE_START
G1 F3408.515
M204 S10000
G1 X140.21 Y122.221 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.487 Z31.8 F30000
G1 Z31.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2830
G1 X142.006 Y123.487 E.03109
G1 X142.006 Y114.494 E.27631
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.427 E.27447
G1 X141.341 Y123.139 F30000
; LINE_WIDTH: 0.36026
G1 F2830
G1 X141.659 Y123.139 E.00821
G1 X141.659 Y114.841 E.21458
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y123.079 E.21303
; CHANGE_LAYER
; Z_HEIGHT: 31.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y121.079 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 158/200
; update layer progress
M73 L158
M991 S0 P157 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z31.8 I-1.216 J-.053 P1  F30000
G1 X140.602 Y137.898 Z31.8
G1 Z31.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2924
G1 X140.602 Y127.924 E.33085
G1 X142.398 Y127.924 E.05957
G1 X142.398 Y137.898 E.33085
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2924
M204 S5000
G1 X140.21 Y128.488 E.30118
G1 X140.21 Y128.088 E.01229
G1 X140.21 Y127.688 E.01229
G1 X140.21 Y127.532 E.0048
G1 F2280
G1 X142.79 Y127.532 E.07928
M73 P85 R3
G1 F2924
G1 X142.79 Y127.688 E.0048
G1 X142.79 Y128.088 E.01229
G1 X142.79 Y128.488 E.01229
G1 X142.79 Y138.29 E.30118
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.96 Y128.69 Z32 F30000
G1 X140.994 Y128.316 Z32
G1 Z31.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2924
G1 X140.994 Y137.506 E.28237
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.316 E.28237
G1 X141.054 Y128.316 E.02924
G1 X141.341 Y128.663 F30000
; LINE_WIDTH: 0.36026
G1 F2924
G1 X141.341 Y137.159 E.21968
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y128.663 E.21968
G1 X141.401 Y128.663 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y128.663 E-.09779
G1 X141.659 Y130.406 E-.66221
; WIPE_END
G1 E-.04 F1800
G1 X140.602 Y124.076 Z32 F30000
G1 Z31.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2924
G1 X140.602 Y114.102 E.33085
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y124.076 E.33085
G1 X140.662 Y124.076 E.05758
M204 S250
G1 X140.21 Y124.312 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2924
M204 S5000
G1 X140.21 Y113.71 E.32576
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.512 E.30118
G1 X142.79 Y123.912 E.01229
G1 X142.79 Y124.312 E.01229
G1 X142.79 Y124.468 E.0048
G1 F2280
G1 X140.21 Y124.468 E.07928
G1 F2924
G1 X140.21 Y124.372 E.00296
; WIPE_START
G1 F3235.167
M204 S10000
G1 X140.21 Y122.372 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y123.684 Z32 F30000
G1 Z31.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2924
G1 X142.006 Y123.684 E.03109
G1 X142.006 Y114.494 E.28237
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.624 E.28053
G1 X141.341 Y123.337 F30000
; LINE_WIDTH: 0.36026
G1 F2924
G1 X141.659 Y123.337 E.00821
G1 X141.659 Y114.841 E.21968
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y123.277 E.21813
; CHANGE_LAYER
; Z_HEIGHT: 31.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X141.341 Y121.277 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 159/200
; update layer progress
M73 L159
M991 S0 P158 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z32 I-1.216 J-.054 P1  F30000
G1 X140.602 Y137.898 Z32
G1 Z31.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3024
G1 X140.602 Y127.655 E.33977
G1 X142.398 Y127.655 E.05957
G1 X142.398 Y137.898 E.33977
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3024
M204 S5000
G1 X140.21 Y128.291 E.30724
G1 X140.21 Y127.891 E.01229
G1 X140.21 Y127.491 E.01229
G1 F2760
G1 X140.21 Y127.263 E.007
G1 F1320
G1 X142.79 Y127.263 E.07928
G1 F2760
G1 X142.79 Y127.491 E.007
G1 F3024
G1 X142.79 Y127.891 E.01229
G1 X142.79 Y128.291 E.01229
G1 X142.79 Y138.29 E.30724
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.937 Y128.688 Z32.2 F30000
G1 X140.994 Y128.047 Z32.2
G1 Z31.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3024
G1 X140.994 Y137.506 E.29063
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.047 E.29063
G1 X141.054 Y128.047 E.02924
G1 X141.341 Y128.394 F30000
; LINE_WIDTH: 0.36025
G1 F3024
G1 X141.341 Y137.159 E.22663
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y128.394 E.22663
G1 X141.401 Y128.394 E.00665
; WIPE_START
G1 F15000
G1 X141.659 Y128.394 E-.09779
G1 X141.659 Y130.137 E-.66221
; WIPE_END
G1 E-.04 F1800
G17
G3 Z32.2 I1.197 J-.218 P1  F30000
G1 X140.602 Y124.345 Z32.2
G1 Z31.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3024
G1 X140.602 Y114.102 E.33977
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y124.345 E.33977
G1 X140.662 Y124.345 E.05758
M204 S250
G1 X140.21 Y124.509 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3024
M204 S5000
G1 X140.21 Y113.71 E.33183
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.709 E.30724
G1 X142.79 Y124.109 E.01229
G1 X142.79 Y124.509 E.01229
G1 F2760
G1 X142.79 Y124.737 E.007
G1 F1320
G1 X140.21 Y124.737 E.07928
G1 F2730.93
G1 X140.21 Y124.569 E.00516
M204 S10000
G1 X140.994 Y123.953 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3024
G1 X142.006 Y123.953 E.03109
G1 X142.006 Y114.494 E.29063
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y123.893 E.28879
G1 X141.341 Y123.606 F30000
; LINE_WIDTH: 0.36025
G1 F3024
G1 X141.659 Y123.606 E.00821
G1 X141.659 Y114.841 E.22663
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y123.546 E.22508
; CHANGE_LAYER
; Z_HEIGHT: 32
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y121.546 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 160/200
; update layer progress
M73 L160
M991 S0 P159 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z32.2 I-1.216 J-.055 P1  F30000
G1 X140.602 Y137.898 Z32.2
G1 Z32
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2525
G1 X140.602 Y127.236 E.35369
G1 X140.602 Y127.225 E.00036
G1 X142.398 Y127.225 E.05957
G1 X142.398 Y127.236 E.00036
G1 X142.398 Y137.898 E.35369
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2525
M204 S5000
G1 X140.21 Y128.022 E.31551
G1 X140.21 Y127.622 E.01229
G1 X140.21 Y127.222 E.01229
G1 F1800
G1 X140.21 Y126.853 E.01134
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F600
G1 X140.21 Y126.833 E.00068
G1 X142.79 Y126.833 E.08558
G1 X142.79 Y126.853 E.00068
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X142.79 Y127.222 E.01134
G1 F2525
G1 X142.79 Y127.622 E.01229
G1 X142.79 Y128.022 E.01229
G1 X142.79 Y138.29 E.31551
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.258 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X142.05 Y128.93 Z32.4 F30000
G1 Z32
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2525
G1 X142.05 Y127.573 E.04503
G1 X141.779 Y127.573 E.00898
G1 X140.95 Y128.402 E.03888
G1 X140.95 Y131.274 E.09529
G1 X142.05 Y132.374 E.05158
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05158
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X140.791 Y128.194 Z32.4 F30000
G1 X140.602 Y124.775 Z32.4
G1 Z32
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2525
G1 X140.602 Y124.764 E.00036
G1 X140.602 Y114.102 E.35369
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y124.764 E.35369
G1 X142.398 Y124.775 E.00036
G1 X140.662 Y124.775 E.05758
M204 S250
G1 X140.21 Y124.778 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2525
M204 S5000
G1 X140.21 Y113.71 E.34009
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y123.978 E.31551
G1 X142.79 Y124.378 E.01229
G1 X142.79 Y124.778 E.01229
G1 F1800
G1 X142.79 Y125.147 E.01134
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X142.79 Y125.167 E.00068
G1 F600
G1 X140.21 Y125.167 E.08558
G1 X140.21 Y125.147 E.00068
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X140.21 Y124.838 E.00949
; WIPE_START
M204 S10000
G1 X140.21 Y122.838 E-.76
; WIPE_END
G1 E-.04
G17
G3 Z32.4 I1.21 J.129 P1  F30000
G1 X141.106 Y114.45 Z32.4
G1 Z32
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2525
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05158
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05158
G1 X140.95 Y123.598 E.09529
G1 X141.779 Y124.427 E.03888
G1 X142.05 Y124.427 E.00898
G1 X142.05 Y123.07 E.04503
; CHANGE_LAYER
; Z_HEIGHT: 32.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X142.05 Y124.427 E-.51586
G1 X141.779 Y124.427 E-.1029
G1 X141.516 Y124.164 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 161/200
; update layer progress
M73 L161
M991 S0 P160 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z32.4 I-1.214 J-.081 P1  F30000
G1 X140.602 Y137.898 Z32.4
G1 Z32.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3160
G1 X140.602 Y128.005 E.32816
G1 X140.602 Y127.605 E.01327
G1 X140.602 Y127.205 E.01327
G1 X140.602 Y126.805 E.01327
G1 F1800
G1 X140.602 Y126.423 E.01269
; FEATURE: Overhang wall
M73 P86 R3
G1 F3000
M204 S5000
G1 X140.602 Y125.577 E.02804
; FEATURE: Inner wall
G1 F1800
M204 S10000
G1 X140.602 Y125.195 E.01269
G1 F3160
G1 X140.602 Y124.795 E.01327
G1 X140.602 Y124.395 E.01327
G1 X140.602 Y123.995 E.01327
G1 X140.602 Y114.102 E.32816
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y123.995 E.32816
G1 X142.398 Y124.395 E.01327
G1 X142.398 Y124.795 E.01327
G1 X142.398 Y125.195 E.01327
G1 F1800
G1 X142.398 Y125.577 E.01269
; FEATURE: Overhang wall
G1 F3000
M204 S5000
G1 X142.398 Y126.423 E.02804
; FEATURE: Inner wall
G1 F1800
M204 S10000
G1 X142.398 Y126.805 E.01269
G1 F3160
G1 X142.398 Y127.205 E.01327
G1 X142.398 Y127.605 E.01327
G1 X142.398 Y128.005 E.01327
G1 X142.398 Y137.898 E.32816
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3160
M204 S5000
G1 X140.21 Y127.592 E.32873
G1 X140.21 Y127.192 E.01229
G1 X140.21 Y126.792 E.01229
G1 F1800
G1 X140.21 Y126.423 E.01134
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X140.21 Y125.577 E.02804
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X140.21 Y125.208 E.01134
G1 F3160
G1 X140.21 Y124.808 E.01229
G1 X140.21 Y124.408 E.01229
G1 X140.21 Y113.71 E.32873
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y124.408 E.32873
G1 X142.79 Y124.808 E.01229
G1 X142.79 Y125.208 E.01229
G1 F1800
G1 X142.79 Y125.577 E.01134
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X142.79 Y126.423 E.02804
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X142.79 Y126.792 E.01134
G1 F3160
G1 X142.79 Y127.192 E.01229
G1 X142.79 Y127.592 E.01229
G1 X142.79 Y138.29 E.32873
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.259 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.944 Y128.846 Z32.6 F30000
G1 X142.006 Y128.573 Z32.6
G1 Z32.2
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3160
G1 X142.006 Y128.068 E.01554
G1 X140.994 Y128.068 E.03109
G1 X140.994 Y137.506 E.29001
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y128.633 E.27262
G1 X141.659 Y128.573 F30000
; LINE_WIDTH: 0.36025
G1 F3160
G1 X141.659 Y128.415 E.0041
G1 X141.341 Y128.415 E.00821
G1 X141.341 Y137.159 E.2261
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y128.633 E.22045
G1 X142.027 Y127.86 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.4954
G1 F3000
G1 X142.027 Y124.309 E.13092
G1 X141.574 Y124.309 E.01668
G1 X141.574 Y127.691 E.12466
G1 X141.122 Y127.691 E.01668
G1 X141.122 Y124.14 E.13092
G1 X140.994 Y114.494 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3160
G1 X140.994 Y123.932 E.29001
G1 X142.006 Y123.932 E.03109
G1 X142.006 Y114.494 E.29001
G1 X141.054 Y114.494 E.02924
G1 X141.659 Y115 F30000
; LINE_WIDTH: 0.36025
G1 F3160
G1 X141.659 Y114.841 E.0041
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y123.585 E.2261
G1 X141.659 Y123.585 E.00821
G1 X141.659 Y115.06 E.22045
; CHANGE_LAYER
; Z_HEIGHT: 32.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F12000
G1 X141.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 162/200
; update layer progress
M73 L162
M991 S0 P161 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z32.6 I-1.215 J-.062 P1  F30000
G1 X140.602 Y137.898 Z32.6
G1 Z32.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2274
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2274
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X142.05 Y128.931 Z32.8 F30000
G1 Z32.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2274
G1 X142.05 Y127.652 E.0424
G1 X141.7 Y127.652 E.01161
G1 X140.95 Y128.402 E.03515
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
G1 X140.994 Y127.26 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2274
G1 X142.006 Y127.26 E.03109
G1 X142.006 Y124.74 E.07745
G1 X140.994 Y124.74 E.03109
G1 X140.994 Y127.2 E.0756
G1 X141.341 Y126.913 F30000
; LINE_WIDTH: 0.36025
G1 F2274
G1 X141.659 Y126.913 E.00821
G1 X141.659 Y125.087 E.04722
G1 X141.341 Y125.087 E.00821
G1 X141.341 Y126.853 E.04567
G1 X141.106 Y114.45 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2274
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X141.7 Y124.348 E.03515
G1 X142.05 Y124.348 E.01161
G1 X142.05 Y123.069 E.0424
; CHANGE_LAYER
; Z_HEIGHT: 32.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F15476.087
G1 X142.05 Y124.348 E-.48573
G1 X141.7 Y124.348 E-.13303
G1 X141.437 Y124.085 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 163/200
; update layer progress
M73 L163
M991 S0 P162 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z32.8 I-1.215 J-.073 P1  F30000
G1 X140.602 Y137.898 Z32.8
G1 Z32.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2059
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2059
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z33 F30000
G1 Z32.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2059
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 32.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 164/200
; update layer progress
M73 L164
M991 S0 P163 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z33 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z33
G1 Z32.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z33.2 F30000
G1 X141.106 Y114.45 Z33.2
G1 Z32.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
M73 P87 R3
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
M73 P87 R2
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 33
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 165/200
; update layer progress
M73 L165
M991 S0 P164 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z33.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z33.2
G1 Z33
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z33.4 F30000
G1 Z33
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 33.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 166/200
; update layer progress
M73 L166
M991 S0 P165 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z33.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z33.4
G1 Z33.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z33.6 F30000
G1 X141.106 Y114.45 Z33.6
G1 Z33.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 33.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 167/200
; update layer progress
M73 L167
M991 S0 P166 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z33.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z33.6
G1 Z33.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z33.8 F30000
G1 Z33.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 33.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 168/200
; update layer progress
M73 L168
M991 S0 P167 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z33.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z33.8
G1 Z33.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
M73 P88 R2
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z34 F30000
G1 X141.106 Y114.45 Z34
G1 Z33.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 33.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 169/200
; update layer progress
M73 L169
M991 S0 P168 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z34 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z34
G1 Z33.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z34.2 F30000
G1 Z33.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 34
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 170/200
; update layer progress
M73 L170
M991 S0 P169 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z34.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z34.2
G1 Z34
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z34.4 F30000
G1 X141.106 Y114.45 Z34.4
G1 Z34
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 34.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 171/200
; update layer progress
M73 L171
M991 S0 P170 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z34.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z34.4
G1 Z34.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
M73 P89 R2
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z34.6 F30000
G1 Z34.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 34.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 172/200
; update layer progress
M73 L172
M991 S0 P171 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z34.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z34.6
G1 Z34.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z34.8 F30000
G1 X141.106 Y114.45 Z34.8
G1 Z34.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 34.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 173/200
; update layer progress
M73 L173
M991 S0 P172 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z34.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z34.8
G1 Z34.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z35 F30000
G1 Z34.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 34.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 174/200
; update layer progress
M73 L174
M991 S0 P173 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z35 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z35
G1 Z34.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z35.2 F30000
G1 X141.106 Y114.45 Z35.2
M73 P90 R2
G1 Z34.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 35
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 175/200
; update layer progress
M73 L175
M991 S0 P174 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z35.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z35.2
G1 Z35
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z35.4 F30000
G1 Z35
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 35.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 176/200
; update layer progress
M73 L176
M991 S0 P175 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z35.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z35.4
G1 Z35.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z35.6 F30000
G1 X141.106 Y114.45 Z35.6
G1 Z35.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 35.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 177/200
; update layer progress
M73 L177
M991 S0 P176 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z35.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z35.6
G1 Z35.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z35.8 F30000
G1 Z35.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
M73 P91 R2
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 35.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 178/200
; update layer progress
M73 L178
M991 S0 P177 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z35.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z35.8
G1 Z35.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z36 F30000
G1 X141.106 Y114.45 Z36
G1 Z35.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
M73 P91 R1
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 35.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 179/200
; update layer progress
M73 L179
M991 S0 P178 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z36 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z36
G1 Z35.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z36.2 F30000
G1 Z35.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 36
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 180/200
; update layer progress
M73 L180
M991 S0 P179 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z36.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z36.2
G1 Z36
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z36.4 F30000
G1 X141.106 Y114.45 Z36.4
G1 Z36
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 36.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
M73 P92 R1
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 181/200
; update layer progress
M73 L181
M991 S0 P180 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z36.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z36.4
G1 Z36.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z36.6 F30000
G1 Z36.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 36.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 182/200
; update layer progress
M73 L182
M991 S0 P181 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z36.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z36.6
G1 Z36.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z36.8 F30000
G1 X141.106 Y114.45 Z36.8
G1 Z36.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 36.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 183/200
; update layer progress
M73 L183
M991 S0 P182 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z36.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z36.8
G1 Z36.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z37 F30000
G1 Z36.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 36.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 184/200
; update layer progress
M73 L184
M991 S0 P183 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z37 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z37
G1 Z36.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
M73 P93 R1
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z37.2 F30000
G1 X141.106 Y114.45 Z37.2
G1 Z36.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 37
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 185/200
; update layer progress
M73 L185
M991 S0 P184 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z37.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z37.2
G1 Z37
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z37.4 F30000
G1 Z37
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 37.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 186/200
; update layer progress
M73 L186
M991 S0 P185 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z37.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z37.4
G1 Z37.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z37.6 F30000
G1 X141.106 Y114.45 Z37.6
G1 Z37.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 37.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 187/200
; update layer progress
M73 L187
M991 S0 P186 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z37.6 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z37.6
G1 Z37.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
M73 P94 R1
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z37.8 F30000
G1 Z37.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 37.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 188/200
; update layer progress
M73 L188
M991 S0 P187 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z37.8 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z37.8
G1 Z37.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z38 F30000
G1 X141.106 Y114.45 Z38
G1 Z37.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 37.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 189/200
; update layer progress
M73 L189
M991 S0 P188 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z38 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z38
G1 Z37.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z38.2 F30000
G1 Z37.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 38
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 190/200
; update layer progress
M73 L190
M991 S0 P189 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z38.2 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z38.2
G1 Z38
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z38.4 F30000
G1 X141.106 Y114.45 Z38.4
M73 P95 R1
G1 Z38
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 38.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 191/200
; update layer progress
M73 L191
M991 S0 P190 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z38.4 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z38.4
G1 Z38.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z38.6 F30000
G1 Z38.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 38.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 192/200
; update layer progress
M73 L192
M991 S0 P191 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z38.6 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z38.6
G1 Z38.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z38.8 F30000
G1 X141.106 Y114.45 Z38.8
G1 Z38.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
M73 P95 R0
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 38.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 193/200
; update layer progress
M73 L193
M991 S0 P192 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z38.8 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z38.8
G1 Z38.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z39 F30000
G1 Z38.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
M73 P96 R0
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 38.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 194/200
; update layer progress
M73 L194
M991 S0 P193 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z39 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z39
G1 Z38.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2089
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2089
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.559 Y128.663 Z39.2 F30000
G1 X141.106 Y114.45 Z39.2
G1 Z38.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2089
G1 X140.95 Y114.45 E.00518
G1 X140.95 Y115.922 E.04883
G1 X142.05 Y117.022 E.05157
G1 X142.05 Y119.626 E.08639
G1 X140.95 Y120.726 E.05157
G1 X140.95 Y123.598 E.0953
G1 X142.05 Y124.698 E.05157
G1 X142.05 Y127.302 E.08639
G1 X140.95 Y128.402 E.05157
G1 X140.95 Y131.274 E.0953
G1 X142.05 Y132.374 E.05157
G1 X142.05 Y134.978 E.08639
G1 X140.95 Y136.078 E.05157
G1 X140.95 Y137.55 E.04883
G1 X141.106 Y137.55 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 39
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y137.55 E-.05934
G1 X140.95 Y136.078 E-.55941
G1 X141.213 Y135.815 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 195/200
; update layer progress
M73 L195
M991 S0 P194 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z39.2 I-1.168 J-.343 P1  F30000
G1 X140.602 Y137.898 Z39.2
G1 Z39
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2047
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2047
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X141.106 Y137.55 Z39.4 F30000
G1 Z39
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2047
G1 X140.95 Y137.55 E.00518
G1 X140.95 Y136.078 E.04883
G1 X142.05 Y134.978 E.05157
G1 X142.05 Y132.374 E.08639
G1 X140.95 Y131.274 E.05157
G1 X140.95 Y128.402 E.0953
G1 X142.05 Y127.302 E.05157
G1 X142.05 Y124.698 E.08639
G1 X140.95 Y123.598 E.05157
G1 X140.95 Y120.726 E.0953
G1 X142.05 Y119.626 E.05157
G1 X142.05 Y117.022 E.08639
G1 X140.95 Y115.922 E.05157
G1 X140.95 Y114.45 E.04883
G1 X141.106 Y114.45 E.00518
; CHANGE_LAYER
; Z_HEIGHT: 39.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X140.95 Y114.45 E-.05934
G1 X140.95 Y115.922 E-.55941
G1 X141.213 Y116.185 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 196/200
; update layer progress
M73 L196
M991 S0 P195 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z39.4 I-1.216 J-.034 P1  F30000
G1 X140.602 Y137.898 Z39.4
G1 Z39.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3143
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3143
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.52 Y128.662 Z39.6 F30000
G1 X140.994 Y114.494 Z39.6
G1 Z39.2
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3143
G1 X140.994 Y137.506 E.70707
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y114.494 E.70707
G1 X141.054 Y114.494 E.02924
G1 X141.659 Y115 F30000
; LINE_WIDTH: 0.36025
G1 F3143
G1 X141.659 Y114.841 E.0041
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y137.159 E.57709
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y115.06 E.57144
; CHANGE_LAYER
; Z_HEIGHT: 39.4
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F12000
G1 X141.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 197/200
; update layer progress
M73 L197
M991 S0 P196 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z39.6 I-1.215 J-.062 P1  F30000
G1 X140.602 Y137.898 Z39.6
G1 Z39.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3122
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3122
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
M73 P97 R0
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y137.506 Z39.8 F30000
G1 Z39.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3122
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y114.494 E.70707
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y137.446 E.70523
G1 X141.341 Y137.159 F30000
; LINE_WIDTH: 0.36025
G1 F3122
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y114.841 E.57709
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y137.099 E.57554
; CHANGE_LAYER
; Z_HEIGHT: 39.6
; LAYER_HEIGHT: 0.199997
; WIPE_START
G1 F15000
G1 X141.341 Y135.099 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 198/200
; update layer progress
M73 L198
M991 S0 P197 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z39.8 I-1.177 J-.311 P1  F30000
G1 X140.602 Y137.898 Z39.8
G1 Z39.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3092
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3092
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y137.506 Z40 F30000
G1 Z39.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3092
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y114.494 E.70707
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y137.446 E.70523
G1 X141.341 Y137.159 F30000
; LINE_WIDTH: 0.36025
G1 F3092
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y114.841 E.57709
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y137.099 E.57554
; CHANGE_LAYER
; Z_HEIGHT: 39.8
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y135.099 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 199/200
; update layer progress
M73 L199
M991 S0 P198 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z40 I-1.177 J-.311 P1  F30000
G1 X140.602 Y137.898 Z40
G1 Z39.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3092
G1 X140.602 Y114.102 E.78935
G1 X142.398 Y114.102 E.05957
G1 X142.398 Y137.898 E.78935
G1 X140.662 Y137.898 E.05758
M204 S250
G1 X140.21 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3092
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.994 Y137.506 Z40.2 F30000
G1 Z39.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3092
G1 X142.006 Y137.506 E.03109
G1 X142.006 Y114.494 E.70707
G1 X140.994 Y114.494 E.03109
G1 X140.994 Y137.446 E.70523
G1 X141.341 Y137.159 F30000
; LINE_WIDTH: 0.36025
G1 F3092
G1 X141.659 Y137.159 E.00821
G1 X141.659 Y114.841 E.57709
G1 X141.341 Y114.841 E.00821
G1 X141.341 Y137.099 E.57554
; CHANGE_LAYER
; Z_HEIGHT: 40
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X141.341 Y135.099 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 200/200
; update layer progress
M73 L200
M991 S0 P199 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z40.2 I-1.147 J-.407 P1  F30000
G1 X140.21 Y138.29 Z40.2
G1 Z40
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3501
M204 S5000
G1 X140.21 Y113.71 E.75528
G1 X142.79 Y113.71 E.07928
G1 X142.79 Y138.29 E.75528
;========Date 20250206========
; SKIPPABLE_START
; SKIPTYPE: timelapse
M622.1 S1 ; for prev firmware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
 ; timelapse without wipe tower
M971 S11 C10 O0
M1004 S5 P1  ; external shutter

M623
; SKIPPABLE_END
G1 X140.27 Y138.29 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X140.265 Y136.29 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X142.583 Y137.28 Z40.4 F30000
G1 Z40
G1 E.8 F1800
; FEATURE: Top surface
G1 F3501
M204 S2000
G1 X141.78 Y138.083 E.03487
G1 X141.247 Y138.083
G1 X142.583 Y136.747 E.05804
G1 X142.583 Y136.214
G1 X140.714 Y138.083 E.08121
G1 X140.417 Y137.846
G1 X142.583 Y135.681 E.09409
M73 P98 R0
G1 X142.583 Y135.147
G1 X140.417 Y137.313 E.09409
G1 X140.417 Y136.779
G1 X142.583 Y134.614 E.09409
G1 X142.583 Y134.081
G1 X140.417 Y136.246 E.09409
G1 X140.417 Y135.713
G1 X142.583 Y133.547 E.09409
G1 X142.583 Y133.014
G1 X140.417 Y135.179 E.09409
G1 X140.417 Y134.646
G1 X142.583 Y132.481 E.09409
G1 X142.583 Y131.948
G1 X140.417 Y134.113 E.09409
G1 X140.417 Y133.58
G1 X142.583 Y131.414 E.09409
G1 X142.583 Y130.881
G1 X140.417 Y133.046 E.09409
G1 X140.417 Y132.513
G1 X142.583 Y130.348 E.09409
G1 X142.583 Y129.815
G1 X140.417 Y131.98 E.09409
G1 X140.417 Y131.447
G1 X142.583 Y129.281 E.09409
G1 X142.583 Y128.748
G1 X140.417 Y130.913 E.09409
G1 X140.417 Y130.38
G1 X142.583 Y128.215 E.09409
G1 X142.583 Y127.682
G1 X140.417 Y129.847 E.09409
G1 X140.417 Y129.314
G1 X142.583 Y127.148 E.09409
G1 X142.583 Y126.615
G1 X140.417 Y128.78 E.09409
G1 X140.417 Y128.247
G1 X142.583 Y126.082 E.09409
G1 X142.583 Y125.549
G1 X140.417 Y127.714 E.09409
G1 X140.417 Y127.181
G1 X142.583 Y125.015 E.09409
G1 X142.583 Y124.482
G1 X140.417 Y126.647 E.09409
G1 X140.417 Y126.114
G1 X142.583 Y123.949 E.09409
G1 X142.583 Y123.416
G1 X140.417 Y125.581 E.09409
G1 X140.417 Y125.048
G1 X142.583 Y122.882 E.09409
G1 X142.583 Y122.349
G1 X140.417 Y124.514 E.09409
G1 X140.417 Y123.981
G1 X142.583 Y121.816 E.09409
G1 X142.583 Y121.283
G1 X140.417 Y123.448 E.09409
G1 X140.417 Y122.915
G1 X142.583 Y120.749 E.09409
G1 X142.583 Y120.216
G1 X140.417 Y122.381 E.09409
G1 X140.417 Y121.848
G1 X142.583 Y119.683 E.09409
G1 X142.583 Y119.15
G1 X140.417 Y121.315 E.09409
G1 X140.417 Y120.782
G1 X142.583 Y118.616 E.09409
G1 X142.583 Y118.083
G1 X140.417 Y120.248 E.09409
G1 X140.417 Y119.715
G1 X142.583 Y117.55 E.09409
G1 X142.583 Y117.017
G1 X140.417 Y119.182 E.09409
G1 X140.417 Y118.649
G1 X142.583 Y116.483 E.09409
G1 X142.583 Y115.95
G1 X140.417 Y118.115 E.09409
G1 X140.417 Y117.582
G1 X142.583 Y115.417 E.09409
G1 X142.583 Y114.883
G1 X140.417 Y117.049 E.09409
G1 X140.417 Y116.515
G1 X142.583 Y114.35 E.09409
G1 X142.482 Y113.917
G1 X140.417 Y115.982 E.08973
G1 X140.417 Y115.449
G1 X141.949 Y113.917 E.06655
G1 X141.416 Y113.917
G1 X140.417 Y114.916 E.04338
G1 X140.417 Y114.382
G1 X140.882 Y113.917 E.02021
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F12000
M204 S10000
G1 X140.417 Y114.382 E-.24994
G1 X140.417 Y114.916 E-.20264
G1 X140.989 Y114.344 E-.30742
; WIPE_END
G1 E-.04 F1800
G17
G3 Z40.4 I1.217 J0 P1  F30000
M106 S0
M106 P2 S0
M981 S0 P20000 ; close spaghetti detector
; FEATURE: Custom
; MACHINE_END_GCODE_START
; filament end gcode 

;===== date: 20230428 =====================
M400 ; wait for buffer to clear
G92 E0 ; zero the extruder
G1 E-0.8 F1800 ; retract
G1 Z40.5 F900 ; lower z a little
G1 X65 Y245 F12000 ; move to safe pos 
G1 Y265 F3000

G1 X65 Y245 F12000
G1 Y265 F3000
M140 S0 ; turn off bed
M106 S0 ; turn off fan
M106 P2 S0 ; turn off remote part cooling fan
M106 P3 S0 ; turn off chamber cooling fan

G1 X100 F12000 ; wipe
; pull back filament to AMS
M620 S255
G1 X20 Y50 F12000
G1 Y-3
T255
G1 X65 F12000
G1 Y265
G1 X100 F12000 ; wipe
M621 S255
M104 S0 ; turn off hotend

M622.1 S1 ; for prev firware, default turned on
M1002 judge_flag timelapse_record_flag
M622 J1
    M400 ; wait all motion done
    M991 S0 P-1 ;end smooth timelapse at safe pos
    M400 S3 ;wait for last picture to be taken
M623; end of "timelapse_record_flag"

M400 ; wait all motion done
M17 S
M17 Z0.4 ; lower z motor current to reduce impact if there is something in the bottom

    G1 Z140 F600
    G1 Z138

M400 P100
M17 R ; restore z current

M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0

M17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power
M73 P100 R0
; EXECUTABLE_BLOCK_END

