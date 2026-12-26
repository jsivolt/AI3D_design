; HEADER_BLOCK_START
; BambuStudio 02.08.02.61
; model printing time: 16m 37s; total estimated time: 22m 52s
; total layer number: 25
; total filament length [mm] : 3805.08
; total filament volume [cm^3] : 9152.28
; total filament weight [g] : 11.53
; filament_density: 1.26
; filament_diameter: 1.75
; max_z_height: 5.00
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
M73 P0 R22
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
M73 P21 R17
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
M73 P24 R17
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
    G29 A X98 Y88 I60 J80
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
; layer num/total_layer_count: 1/25
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
M106 P2 S0
; OBJECT_ID: 15
G1 X129.811 Y133.393 F30000
M204 S6000
M73 P25 R17
G1 Z.4
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X129.8 Y133.458 E.00246
G3 X126.143 Y133.022 I-1.8 J-.46 E.19919
G1 X126.144 Y118.908 E.52569
G3 X127.769 Y117.156 I1.886 J.121 E.09632
G3 X129.857 Y118.978 I.227 J1.847 E.11643
G1 X129.856 Y133.092 E.52569
G1 X129.82 Y133.334 E.00909
M204 S6000
G1 X129.36 Y133.325 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
M73 P25 R16
G1 X129.357 Y133.345 E.00076
G3 X126.6 Y133.01 I-1.357 J-.347 E.15036
G1 X126.601 Y118.93 E.52442
G3 X127.826 Y117.61 I1.421 J.091 E.0726
G3 X129.4 Y118.99 I.171 J1.393 E.08798
M73 P26 R16
G1 X129.399 Y133.07 E.52442
G1 X129.369 Y133.266 E.00739
; WIPE_START
G1 X129.357 Y133.345 E-.03059
G1 X129.287 Y133.551 E-.08242
G1 X129.157 Y133.789 E-.10323
G1 X128.974 Y134.006 E-.10781
G1 X128.822 Y134.134 E-.0758
G1 X128.576 Y134.277 E-.1078
G1 X128.312 Y134.365 E-.10599
G1 X128.035 Y134.4 E-.106
G1 X127.929 Y134.392 E-.04037
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X131.502 Y134.091 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X131.466 Y134.046 E.00213
G3 X131.143 Y133.022 I1.534 J-1.048 E.04058
G1 X131.144 Y118.908 E.52569
G3 X132.769 Y117.156 I1.886 J.121 E.09632
G3 X134.857 Y118.978 I.227 J1.847 E.11643
G1 X134.856 Y133.092 E.52569
G3 X131.704 Y134.329 I-1.855 J-.094 E.15862
G1 X131.541 Y134.136 E.0094
M204 S6000
G1 X131.837 Y133.779 F30000
; FEATURE: Outer wall
M73 P27 R16
G1 F3000
M204 S500
G1 X131.71 Y133.544 E.00995
G3 X131.6 Y133.01 I1.29 J-.545 E.02041
G1 X131.601 Y118.93 E.52442
G3 X132.826 Y117.61 I1.421 J.091 E.0726
G3 X134.4 Y118.99 I.171 J1.393 E.08798
G1 X134.399 Y133.07 E.52442
G3 X131.872 Y133.828 I-1.398 J-.071 E.12815
; WIPE_START
G1 X131.71 Y133.544 E-.12415
G1 X131.627 Y133.277 E-.10597
G1 X131.6 Y133.01 E-.10204
G1 X131.6 Y131.884 E-.42785
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X134.673 Y124.898 Z.6 F30000
G1 X138.081 Y117.148 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X138.139 Y117.148 E.00214
G3 X139.857 Y118.978 I-.143 J1.856 E.10263
G1 X139.856 Y133.092 E.52569
G3 X136.143 Y133.022 I-1.855 J-.094 E.21299
G1 X136.144 Y118.908 E.52569
G3 X137.769 Y117.156 I1.886 J.121 E.09632
G1 X138.021 Y117.15 E.0094
M204 S6000
G1 X138.116 Y117.605 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X138.379 Y117.653 E.00993
G3 X139.4 Y118.99 I-.382 J1.35 E.0672
G1 X139.399 Y133.07 E.52442
G3 X136.6 Y133.01 I-1.398 J-.071 E.16077
G1 X136.601 Y118.93 E.52442
G3 X137.826 Y117.61 I1.421 J.091 E.0726
G3 X138.057 Y117.601 I.171 J1.393 E.00861
; WIPE_START
G1 X138.379 Y117.653 E-.12392
G1 X138.639 Y117.754 E-.10621
G1 X138.873 Y117.905 E-.10595
G1 X139.073 Y118.1 E-.10587
G1 X139.23 Y118.33 E-.10599
G1 X139.338 Y118.587 E-.10601
G1 X139.373 Y118.723 E-.05309
G1 X139.387 Y118.861 E-.05295
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X133.982 Y124.25 Z.6 F30000
G1 X124.811 Y133.392 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X124.8 Y133.458 E.00249
G3 X121.143 Y133.022 I-1.8 J-.46 E.19919
G1 X121.144 Y118.908 E.52569
G3 X122.769 Y117.156 I1.886 J.121 E.09632
G3 X124.857 Y118.978 I.227 J1.847 E.11643
G1 X124.856 Y133.092 E.52569
G1 X124.82 Y133.333 E.00905
M204 S6000
G1 X124.36 Y133.324 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X124.357 Y133.345 E.0008
G3 X121.6 Y133.01 I-1.357 J-.347 E.15036
G1 X121.601 Y118.93 E.52442
G3 X122.826 Y117.61 I1.421 J.091 E.0726
G3 X124.4 Y118.99 I.171 J1.393 E.08798
G1 X124.399 Y133.07 E.52442
G1 X124.369 Y133.265 E.00736
; WIPE_START
G1 X124.357 Y133.345 E-.03093
G1 X124.287 Y133.551 E-.08241
G1 X124.157 Y133.789 E-.10322
G1 X123.974 Y134.006 E-.10782
G1 X123.822 Y134.134 E-.0758
G1 X123.576 Y134.277 E-.1078
G1 X123.312 Y134.365 E-.10599
G1 X123.035 Y134.4 E-.106
G1 X122.93 Y134.392 E-.04003
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X120.864 Y127.045 Z.6 F30000
G1 X118.081 Y117.148 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X118.139 Y117.148 E.00214
G3 X119.857 Y118.978 I-.143 J1.856 E.10263
G1 X119.856 Y133.092 E.52569
G3 X116.143 Y133.022 I-1.855 J-.094 E.21299
G1 X116.144 Y118.908 E.52569
G3 X117.769 Y117.156 I1.886 J.121 E.09632
G1 X118.021 Y117.15 E.0094
M204 S6000
G1 X118.116 Y117.605 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X118.379 Y117.653 E.00993
G3 X119.4 Y118.99 I-.382 J1.35 E.0672
G1 X119.399 Y133.07 E.52442
G3 X116.6 Y133.01 I-1.398 J-.071 E.16077
G1 X116.601 Y118.93 E.52442
G3 X117.826 Y117.61 I1.421 J.091 E.0726
G3 X118.057 Y117.601 I.171 J1.393 E.00861
; WIPE_START
G1 X118.379 Y117.653 E-.12391
G1 X118.639 Y117.754 E-.10621
G1 X118.873 Y117.905 E-.10595
G1 X119.073 Y118.1 E-.1059
G1 X119.23 Y118.33 E-.10596
G1 X119.338 Y118.587 E-.10601
G1 X119.373 Y118.722 E-.053
G1 X119.387 Y118.861 E-.05306
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X124.431 Y124.59 Z.6 F30000
G1 X157.176 Y161.778 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G2 X154.02 Y162.38 I-1.23 J2.126 E.13042
G2 X153.78 Y165.176 I1.835 J1.565 E.11153
G2 X152.001 Y165.143 I-1.363 J25.723 E.0663
G1 X103.498 Y165.143 E1.80654
G2 X102.221 Y165.176 I-.123 J20.312 E.0476
G2 X101.809 Y162.191 I-2.108 J-1.23 E.12094
G2 X98.824 Y161.776 I-1.757 J1.699 E.12092
G2 X98.857 Y160.001 I-25.675 J-1.359 E.06616
G1 X98.857 Y91.498 E2.55146
G2 X98.824 Y90.222 I-20.298 J-.123 E.04757
G2 X101.889 Y89.724 I1.23 J-2.113 E.12531
G2 X102.22 Y86.824 I-1.766 J-1.67 E.11661
G2 X103.972 Y86.857 I1.34 J-24.385 E.06528
G1 X152.532 Y86.857 E1.80867
G2 X153.792 Y86.823 I.12 J-18.834 E.04696
G1 X153.67 Y87.04 E.00928
G2 X154.49 Y90.064 I2.233 J1.018 E.1266
G2 X156.96 Y90.329 I1.455 J-1.918 E.09719
G1 X157.176 Y90.21 E.00919
G2 X157.143 Y91.999 I25.84 J1.373 E.06666
G1 X157.143 Y160.502 E2.55146
G2 X157.172 Y161.718 I20.298 J.123 E.04533
; WIPE_START
G1 X156.838 Y161.612 E-.13346
G1 X156.426 Y161.484 E-.16368
G1 X156.172 Y161.451 E-.09731
G1 X155.913 Y161.444 E-.09866
G1 X155.654 Y161.466 E-.09871
G1 X155.402 Y161.513 E-.09739
G1 X155.225 Y161.57 E-.0708
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X157.596 Y162.883 Z.6 F30000
G1 Z.2
M73 P28 R16
G1 E.8 F1800
; FEATURE: Outer wall
G1 F3000
M204 S500
G2 X157.294 Y162.542 I-1.677 J1.181 E.017
G1 X157.04 Y162.258 E.0142
G2 X155.109 Y162.098 I-1.095 J1.485 E.076
G2 X154.035 Y164.665 I.843 J1.861 E.11401
G2 X154.336 Y165.129 I1.674 J-.756 E.02066
G3 X154.81 Y165.545 I-6.374 J7.743 E.02349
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
G2 X155.137 Y165.746 I1.107 J-1.432 E.01436
G1 X155.134 Y165.747 E.00013
G3 X154.519 Y165.75 I-.376 J-12.67 E.02292
G2 X152 Y165.6 I-2.064 J13.431 E.0941
G1 X103.499 Y165.6 E1.80648
G2 X101.481 Y165.75 I-.178 J11.269 E.07547
G3 X100.863 Y165.746 I-.233 J-13.178 E.02304
G2 X101.458 Y165.294 I-.884 J-1.78 E.028
G1 X101.742 Y165.041 E.01421
G2 X101.904 Y163.113 I-1.486 J-1.095 E.07583
G2 X99.337 Y162.035 I-1.863 J.839 E.11413
G2 X98.874 Y162.333 I.756 J1.682 E.02058
G3 X98.455 Y162.81 I-7.925 J-6.532 E.02364
G2 X98.254 Y163.137 I1.431 J1.107 E.01436
G1 X98.253 Y163.134 E.00014
G3 X98.25 Y162.519 I12.654 J-.376 E.02291
G2 X98.4 Y160 I-13.431 J-2.064 E.0941
G1 X98.4 Y91.499 E2.5514
G2 X98.25 Y89.481 I-11.269 J-.178 E.07547
G3 X98.253 Y88.867 I12.625 J-.239 E.02289
G2 X98.709 Y89.46 I1.825 J-.929 E.02803
G1 X98.96 Y89.742 E.01405
G2 X100.981 Y89.857 I1.099 J-1.496 E.07975
G2 X101.965 Y87.335 I-.931 J-1.817 E.11026
G2 X101.665 Y86.871 I-1.686 J.763 E.02066
G3 X101.19 Y86.455 I6.423 J-7.799 E.0235
G2 X100.863 Y86.254 I-1.106 J1.43 E.01436
G1 X100.866 Y86.253 E.00013
G3 X101.477 Y86.25 I.374 J12.539 E.02276
G2 X103.973 Y86.4 I2.047 J-13.223 E.09325
G1 X152.531 Y86.4 E1.80861
G2 X154.53 Y86.25 I.208 J-10.64 E.07479
G3 X155.137 Y86.254 I.232 J12.724 E.02261
G2 X154.492 Y86.765 I1.102 J2.051 E.03082
G2 X154.135 Y87.146 I.449 J.78 E.01972
G2 X154.255 Y89.169 I1.682 J.915 E.07956
G2 X156.561 Y90.007 I1.722 J-1.145 E.09782
G2 X157.286 Y89.465 I-.56 J-1.504 E.03417
G2 X157.747 Y88.867 I-1.372 J-1.534 E.02829
G3 X157.75 Y89.481 I-12.664 J.375 E.02288
G2 X157.6 Y92 I13.433 J2.064 E.0941
G1 X157.6 Y160.501 E2.5514
G2 X157.75 Y162.519 I11.269 J.178 E.07547
G3 X157.747 Y163.133 I-12.632 J.239 E.02288
G2 X157.63 Y162.933 I-1.827 J.932 E.00864
M204 S6000
G1 X157.483 Y162.281 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.159759
G1 F3000
M204 S500
G1 X157.354 Y162.182 E.00155
; LINE_WIDTH: 0.121861
G1 X157.224 Y162.084 E.00105
; WIPE_START
G1 X157.354 Y162.182 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X154.102 Y165.248 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.116305
G1 F3000
M204 S500
G2 X154.273 Y165.482 I1.894 J-1.204 E.00173
; WIPE_START
G1 X154.102 Y165.248 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X146.47 Y165.245 Z.6 F30000
G1 X101.912 Y165.228 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.121359
G1 F3000
M204 S500
G1 X101.814 Y165.356 E.00103
; LINE_WIDTH: 0.158242
G1 X101.717 Y165.483 E.00151
; WIPE_START
G1 X101.814 Y165.356 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X98.531 Y162.373 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.167671
G1 F3000
M204 S500
G1 X98.631 Y162.126 E.00271
M204 S6000
G1 X98.772 Y162.086 F30000
; LINE_WIDTH: 0.11911
G1 F3000
M204 S500
G2 X98.519 Y162.265 I1.168 J1.924 E.00192
; WIPE_START
G1 X98.772 Y162.086 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X98.773 Y154.454 Z.6 F30000
G1 X98.775 Y89.916 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.121861
G1 F3000
M204 S500
G1 X98.646 Y89.817 E.00104
; LINE_WIDTH: 0.159743
G1 X98.517 Y89.719 E.00155
; WIPE_START
G1 X98.646 Y89.817 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X101.9 Y86.755 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.117086
G1 F3000
M204 S500
G2 X101.729 Y86.519 I-1.938 J1.228 E.00176
; WIPE_START
G1 X101.9 Y86.755 E-.76
; WIPE_END
M73 P29 R16
G1 E-.04 F1800
M204 S6000
G1 X109.533 Y86.734 Z.6 F30000
G1 X154.173 Y86.611 Z.6
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.144657
G1 F3000
M204 S500
G1 X154.398 Y86.525 E.002
; WIPE_START
G1 X154.173 Y86.611 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X157.265 Y89.872 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; LINE_WIDTH: 0.117311
G1 F3000
M204 S500
G1 X157.376 Y89.783 E.00086
; LINE_WIDTH: 0.146085
G1 X157.487 Y89.694 E.0012
; WIPE_START
G1 X157.376 Y89.783 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X156.962 Y91.403 Z.6 F30000
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50152
G1 F6300
M204 S500
G1 X156.462 Y90.902 E.02645
G3 X155.848 Y90.937 I-.441 J-2.331 E.02303
G1 X156.96 Y92.049 E.05876
; WIPE_START
G1 X155.848 Y90.937 E-.59755
G1 X156.212 Y90.936 E-.13834
G1 X156.275 Y90.927 E-.02411
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X153.281 Y87.721 Z.6 F30000
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X152.798 Y87.238 E.02553
G3 X152.157 Y87.246 I-.451 J-11.834 E.02398
G1 X153.293 Y88.382 E.06007
; WIPE_START
G1 X152.157 Y87.246 E-.61086
G1 X152.549 Y87.241 E-.14914
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X151.302 Y87.04 Z.6 F30000
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X153.213 Y88.95 E.10096
G2 X155.042 Y90.779 I2.777 J-.948 E.10009
G1 X156.754 Y92.492 E.09053
G1 X156.754 Y93.14 E.02424
G1 X150.859 Y87.246 E.31155
G1 X150.211 Y87.246 E.02424
G1 X156.754 Y93.789 E.34582
G1 X156.754 Y94.438 E.02424
G1 X149.562 Y87.246 E.3801
G1 X148.914 Y87.246 E.02424
G1 X156.754 Y95.086 E.41437
G1 X156.754 Y95.735 E.02424
G1 X148.265 Y87.246 E.44865
G1 X147.617 Y87.246 E.02424
G1 X156.754 Y96.383 E.48292
G1 X156.754 Y97.032 E.02424
G1 X146.968 Y87.246 E.5172
G1 X146.32 Y87.246 E.02424
G1 X156.754 Y97.68 E.55148
G1 X156.754 Y98.329 E.02424
G1 X145.671 Y87.246 E.58575
G1 X145.022 Y87.246 E.02424
G1 X156.754 Y98.978 E.62003
G1 X156.754 Y99.626 E.02424
G1 X144.374 Y87.246 E.6543
G1 X143.725 Y87.246 E.02424
G1 X156.754 Y100.275 E.68858
G1 X156.754 Y100.923 E.02424
G1 X143.077 Y87.246 E.72286
G1 X142.428 Y87.246 E.02424
G1 X156.754 Y101.572 E.75713
G1 X156.754 Y102.22 E.02424
G1 X141.78 Y87.246 E.79141
G1 X141.131 Y87.246 E.02424
G1 X156.754 Y102.869 E.82568
G1 X156.754 Y103.517 E.02424
G1 X140.483 Y87.246 E.85996
G1 X139.834 Y87.246 E.02424
G1 X156.754 Y104.166 E.89424
G1 X156.754 Y104.815 E.02424
G1 X139.185 Y87.246 E.92851
G1 X138.537 Y87.246 E.02424
G1 X156.754 Y105.463 E.96279
G1 X156.754 Y106.112 E.02424
G1 X137.888 Y87.246 E.99706
G1 X137.24 Y87.246 E.02424
G1 X156.754 Y106.76 E1.03134
G1 X156.754 Y107.409 E.02424
G1 X136.591 Y87.246 E1.06562
G1 X135.943 Y87.246 E.02424
G1 X156.754 Y108.057 E1.09989
G1 X156.754 Y108.706 E.02424
G1 X135.294 Y87.246 E1.13417
G1 X134.646 Y87.246 E.02424
G1 X156.754 Y109.354 E1.16844
G1 X156.754 Y110.003 E.02424
G1 X133.997 Y87.246 E1.20272
G1 X133.348 Y87.246 E.02424
G1 X156.754 Y110.652 E1.237
G1 X156.754 Y111.3 E.02424
G1 X132.7 Y87.246 E1.27127
G1 X132.051 Y87.246 E.02424
G1 X156.754 Y111.949 E1.30555
G1 X156.754 Y112.597 E.02424
G1 X131.403 Y87.246 E1.33982
G1 X130.754 Y87.246 E.02424
G1 X156.754 Y113.246 E1.3741
G1 X156.754 Y113.894 E.02424
G1 X130.106 Y87.246 E1.40837
G1 X129.457 Y87.246 E.02424
G1 X156.754 Y114.543 E1.44265
G1 X156.754 Y115.192 E.02424
G1 X128.808 Y87.246 E1.47693
G1 X128.16 Y87.246 E.02424
G1 X156.754 Y115.84 E1.5112
G1 X156.754 Y116.489 E.02424
G1 X127.511 Y87.246 E1.54548
G1 X126.863 Y87.246 E.02424
G1 X156.754 Y117.137 E1.57975
G1 X156.754 Y117.786 E.02424
G1 X126.214 Y87.246 E1.61403
G1 X125.566 Y87.246 E.02424
G1 X156.754 Y118.434 E1.64831
G1 X156.755 Y119.083 E.02424
G1 X124.917 Y87.246 E1.68258
G1 X124.269 Y87.246 E.02424
G1 X156.755 Y119.731 E1.71686
G1 X156.755 Y120.38 E.02424
G1 X123.62 Y87.246 E1.75113
G1 X122.971 Y87.246 E.02424
G1 X156.755 Y121.029 E1.78541
G1 X156.755 Y121.677 E.02424
G1 X122.323 Y87.246 E1.81969
G1 X121.674 Y87.246 E.02424
G1 X156.755 Y122.326 E1.85396
G1 X156.755 Y122.974 E.02424
G1 X121.026 Y87.246 E1.88824
G1 X120.377 Y87.246 E.02424
G1 X156.755 Y123.623 E1.92251
G1 X156.755 Y124.271 E.02424
G1 X119.729 Y87.246 E1.95679
G1 X119.08 Y87.246 E.02424
G1 X156.755 Y124.92 E1.99106
G1 X156.755 Y125.569 E.02424
G1 X118.432 Y87.246 E2.02534
G1 X117.783 Y87.246 E.02424
G1 X156.755 Y126.217 E2.05962
M73 P30 R16
G1 X156.755 Y126.866 E.02424
G1 X117.134 Y87.246 E2.09389
G1 X116.486 Y87.246 E.02424
G1 X156.755 Y127.514 E2.12817
G1 X156.755 Y128.163 E.02424
G1 X115.837 Y87.246 E2.16244
M73 P30 R15
G1 X115.189 Y87.246 E.02424
G1 X156.755 Y128.811 E2.19672
G1 X156.755 Y129.46 E.02424
G1 X114.54 Y87.246 E2.231
G1 X113.892 Y87.246 E.02424
G1 X156.755 Y130.108 E2.26527
G1 X156.755 Y130.757 E.02424
G1 X113.243 Y87.246 E2.29955
G1 X112.595 Y87.246 E.02424
G1 X156.755 Y131.406 E2.33382
G1 X156.755 Y132.054 E.02424
G1 X111.946 Y87.246 E2.3681
G1 X111.297 Y87.246 E.02424
G1 X156.755 Y132.703 E2.40238
G1 X156.755 Y133.351 E.02424
G1 X110.649 Y87.246 E2.43665
G1 X110 Y87.246 E.02424
G1 X156.755 Y134 E2.47093
G1 X156.755 Y134.648 E.02424
G1 X109.352 Y87.246 E2.5052
G1 X108.703 Y87.246 E.02424
G1 X138.225 Y116.768 E1.56023
G1 X137.721 Y116.769 E.01887
G1 X137.604 Y116.795 E.00445
G1 X108.055 Y87.246 E1.56168
G1 X107.406 Y87.246 E.02424
G1 X137.102 Y116.941 E1.56941
G1 X136.687 Y117.175 E.01779
G1 X106.758 Y87.246 E1.58176
G1 X106.109 Y87.246 E.02424
G1 X136.346 Y117.483 E1.59801
G2 X136.072 Y117.857 I1.104 J1.099 E.0174
G1 X105.46 Y87.246 E1.61778
G1 X104.812 Y87.246 E.02424
G1 X135.867 Y118.301 E1.64123
G1 X135.853 Y118.334 E.00134
G2 X135.76 Y118.842 I2.056 J.637 E.01938
G1 X104.163 Y87.246 E1.66987
G3 X103.513 Y87.244 I-.096 J-88.258 E.0243
G1 X133.03 Y116.761 E1.55996
M73 P31 R15
G2 X132.451 Y116.83 I-.118 J1.469 E.02195
G1 X102.859 Y87.238 E1.56394
G1 X102.819 Y87.236 E.00149
G3 X102.936 Y87.964 I-2 J.697 E.0277
G1 X131.978 Y117.006 E1.53485
G2 X131.584 Y117.26 I.53 J1.256 E.01762
G1 X102.891 Y88.567 E1.51641
G3 X102.739 Y89.065 I-2.097 J-.366 E.01947
G1 X131.258 Y117.583 E1.50718
G1 X131.003 Y117.977 E.01753
G1 X102.527 Y89.501 E1.50494
G3 X102.259 Y89.882 I-1.393 J-.695 E.01746
G1 X130.827 Y118.449 E1.50978
G2 X130.756 Y119.026 I2.056 J.547 E.0218
G1 X130.175 Y118.445 E.0307
G1 X130.145 Y118.328 E.00452
G2 X128.555 Y116.826 I-2.128 J.66 E.08544
G1 X101.943 Y90.214 E1.40644
G3 X101.567 Y90.486 I-1.304 J-1.401 E.0174
G1 X127.846 Y116.766 E1.38885
G1 X127.721 Y116.769 E.00471
G1 X127.297 Y116.865 E.01621
G1 X101.146 Y90.713 E1.38211
G3 X100.654 Y90.87 I-1.261 J-3.11 E.01931
G1 X126.859 Y117.076 E1.38494
G2 X126.481 Y117.346 I.586 J1.215 E.01746
G1 X100.079 Y90.944 E1.39533
G3 X99.335 Y90.848 I-.063 J-2.448 E.02817
G1 X126.182 Y117.695 E1.41884
G2 X125.947 Y118.109 I.907 J.787 E.0179
G1 X99.243 Y91.405 E1.4113
G3 X99.245 Y92.056 I-12.802 J.37 E.02432
G1 X125.793 Y118.603 E1.403
G2 X125.756 Y119.215 I2.487 J.457 E.02295
G1 X125.216 Y118.676 E.0285
G2 X123.326 Y116.786 I-2.181 J.291 E.10735
M73 P32 R15
G1 X99.245 Y92.705 E1.27267
G1 X99.245 Y93.353 E.02424
G1 X122.672 Y116.78 E1.23809
G2 X122.162 Y116.918 I.202 J1.76 E.01984
G1 X99.245 Y94.002 E1.21111
G1 X99.245 Y94.65 E.02424
G1 X121.74 Y117.145 E1.18881
G2 X121.386 Y117.44 I1.393 J2.029 E.01723
G1 X99.245 Y95.299 E1.17013
G1 X99.245 Y95.947 E.02424
G1 X121.105 Y117.807 E1.15528
G1 X121.025 Y117.925 E.00531
G1 X120.891 Y118.242 E.01287
G1 X99.245 Y96.596 E1.14398
G1 X99.245 Y97.244 E.02424
G1 X120.961 Y118.96 E1.14767
; WIPE_START
G1 X119.547 Y117.546 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X120.007 Y118.655 Z.6 F30000
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X120.756 Y119.403 E.03954
G1 X120.756 Y120.052 E.02423
G1 X120.246 Y119.542 E.02695
G1 X120.245 Y120.19 E.02423
G1 X120.755 Y120.7 E.02695
G1 X120.755 Y121.349 E.02423
G1 X120.245 Y120.839 E.02695
G1 X120.245 Y121.487 E.02423
G1 X120.755 Y121.997 E.02695
G1 X120.755 Y122.646 E.02423
G1 X120.245 Y122.136 E.02695
G1 X120.245 Y122.784 E.02423
G1 X120.755 Y123.294 E.02695
G1 X120.755 Y123.943 E.02423
G1 X120.245 Y123.433 E.02695
G1 X120.245 Y124.081 E.02423
G1 X120.755 Y124.591 E.02695
G1 X120.755 Y125.24 E.02423
G1 X120.245 Y124.73 E.02695
G1 X120.245 Y125.378 E.02423
G1 X120.755 Y125.888 E.02695
G1 X120.755 Y126.537 E.02423
G1 X120.245 Y126.027 E.02695
G1 X120.245 Y126.675 E.02423
G1 X120.755 Y127.185 E.02695
G1 X120.755 Y127.834 E.02423
G1 X120.245 Y127.324 E.02695
G1 X120.245 Y127.972 E.02423
G1 X120.755 Y128.482 E.02695
G1 X120.755 Y129.131 E.02423
G1 X120.245 Y128.621 E.02695
M73 P33 R15
G1 X120.245 Y129.269 E.02423
G1 X120.755 Y129.779 E.02695
G1 X120.755 Y130.428 E.02423
G1 X120.245 Y129.918 E.02695
G1 X120.245 Y130.566 E.02423
G1 X120.755 Y131.076 E.02695
G1 X120.755 Y131.725 E.02423
G1 X120.245 Y131.215 E.02695
G1 X120.244 Y131.863 E.02423
G1 X120.754 Y132.373 E.02695
G1 X120.754 Y133.022 E.02423
G1 X120.039 Y132.306 E.03782
; WIPE_START
G1 X120.754 Y133.022 E-.38462
G1 X120.754 Y132.373 E-.24643
G1 X120.515 Y132.133 E-.12895
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X123.655 Y125.177 Z.6 F30000
G1 X125.961 Y120.069 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X125.246 Y119.353 E.03782
G1 X125.245 Y120.002 E.02423
G1 X125.756 Y120.512 E.02695
G1 X125.755 Y121.16 E.02423
G1 X125.245 Y120.65 E.02695
G1 X125.245 Y121.299 E.02423
G1 X125.755 Y121.809 E.02695
G1 X125.755 Y122.457 E.02423
G1 X125.245 Y121.947 E.02695
G1 X125.245 Y122.596 E.02423
G1 X125.755 Y123.106 E.02695
G1 X125.755 Y123.754 E.02423
G1 X125.245 Y123.244 E.02695
G1 X125.245 Y123.893 E.02423
G1 X125.755 Y124.403 E.02695
G1 X125.755 Y125.051 E.02423
G1 X125.245 Y124.541 E.02695
G1 X125.245 Y125.19 E.02423
G1 X125.755 Y125.7 E.02695
G1 X125.755 Y126.348 E.02423
G1 X125.245 Y125.838 E.02695
G1 X125.245 Y126.487 E.02423
G1 X125.755 Y126.997 E.02695
G1 X125.755 Y127.645 E.02423
G1 X125.245 Y127.135 E.02695
G1 X125.245 Y127.784 E.02423
G1 X125.755 Y128.294 E.02695
G1 X125.755 Y128.942 E.02423
G1 X125.245 Y128.432 E.02695
G1 X125.245 Y129.081 E.02423
G1 X125.755 Y129.591 E.02695
G1 X125.755 Y130.239 E.02423
G1 X125.245 Y129.729 E.02695
G1 X125.245 Y130.378 E.02423
G1 X125.755 Y130.888 E.02695
G1 X125.755 Y131.536 E.02423
G1 X125.245 Y131.026 E.02695
G1 X125.244 Y131.675 E.02423
G1 X125.754 Y132.185 E.02695
G1 X125.754 Y132.833 E.02423
G1 X125.039 Y132.118 E.03782
; WIPE_START
G1 X125.754 Y132.833 E-.38462
G1 X125.754 Y132.185 E-.24643
G1 X125.515 Y131.945 E-.12895
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X128.655 Y124.989 Z.6 F30000
G1 X130.961 Y119.881 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X130.246 Y119.165 E.03782
G1 X130.246 Y119.813 E.02423
G1 X130.756 Y120.323 E.02695
G1 X130.755 Y120.972 E.02423
G1 X130.245 Y120.462 E.02695
G1 X130.245 Y121.11 E.02423
G1 X130.755 Y121.62 E.02695
G1 X130.755 Y122.269 E.02423
G1 X130.245 Y121.759 E.02695
G1 X130.245 Y122.407 E.02423
G1 X130.755 Y122.917 E.02695
G1 X130.755 Y123.566 E.02423
G1 X130.245 Y123.056 E.02695
G1 X130.245 Y123.704 E.02423
G1 X130.755 Y124.214 E.02695
G1 X130.755 Y124.863 E.02423
G1 X130.245 Y124.353 E.02695
G1 X130.245 Y125.001 E.02423
G1 X130.755 Y125.511 E.02695
G1 X130.755 Y126.16 E.02423
G1 X130.245 Y125.65 E.02695
G1 X130.245 Y126.298 E.02423
G1 X130.755 Y126.808 E.02695
G1 X130.755 Y127.457 E.02423
G1 X130.245 Y126.947 E.02695
G1 X130.245 Y127.595 E.02423
G1 X130.755 Y128.105 E.02695
G1 X130.755 Y128.754 E.02423
G1 X130.245 Y128.244 E.02695
G1 X130.245 Y128.892 E.02423
G1 X130.755 Y129.402 E.02695
G1 X130.755 Y130.051 E.02423
G1 X130.245 Y129.541 E.02695
G1 X130.245 Y130.189 E.02423
G1 X130.755 Y130.699 E.02695
G1 X130.755 Y131.348 E.02423
G1 X130.245 Y130.838 E.02695
G1 X130.244 Y131.486 E.02423
G1 X130.755 Y131.996 E.02695
G1 X130.754 Y132.645 E.02423
G1 X130.039 Y131.929 E.03782
; WIPE_START
G1 X130.754 Y132.645 E-.38461
G1 X130.755 Y131.996 E-.24643
G1 X130.515 Y131.756 E-.12896
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X125.335 Y126.15 Z.6 F30000
G1 X99.04 Y97.687 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X118.111 Y116.759 E1.00793
G1 X117.721 Y116.769 E.01461
G1 X117.519 Y116.815 E.00774
G1 X99.245 Y98.542 E.96573
G1 X99.245 Y99.19 E.02424
G1 X117.031 Y116.976 E.93996
G1 X116.629 Y117.223 E.01762
G1 X99.245 Y99.839 E.91872
G1 X99.245 Y100.487 E.02424
G1 X116.295 Y117.537 E.90109
G1 X116.029 Y117.919 E.01741
G1 X99.245 Y101.136 E.88699
G1 X99.245 Y101.784 E.02424
G1 X115.842 Y118.381 E.87713
G2 X115.756 Y118.943 I2.259 J.636 E.0213
G1 X99.245 Y102.433 E.87256
G1 X99.245 Y103.082 E.02424
G1 X115.756 Y119.592 E.87255
G1 X115.756 Y120.24 E.02423
G1 X99.245 Y103.73 E.87255
G1 X99.245 Y104.379 E.02424
G1 X115.755 Y120.889 E.87255
G1 X115.755 Y121.537 E.02423
G1 X99.245 Y105.027 E.87254
G1 X99.245 Y105.676 E.02424
G1 X115.755 Y122.186 E.87254
G1 X115.755 Y122.834 E.02423
G1 X99.245 Y106.324 E.87254
G1 X99.245 Y106.973 E.02424
G1 X115.755 Y123.483 E.87253
G1 X115.755 Y124.131 E.02423
G1 X99.245 Y107.621 E.87253
G1 X99.245 Y108.27 E.02424
G1 X115.755 Y124.78 E.87253
G1 X115.755 Y125.428 E.02423
G1 X99.245 Y108.919 E.87253
G1 X99.245 Y109.567 E.02424
G1 X115.755 Y126.077 E.87252
G1 X115.755 Y126.725 E.02423
G1 X99.245 Y110.216 E.87252
G1 X99.245 Y110.864 E.02424
G1 X115.755 Y127.374 E.87252
G1 X115.755 Y128.022 E.02423
G1 X99.245 Y111.513 E.87251
G1 X99.245 Y112.161 E.02424
G1 X115.755 Y128.671 E.87251
G1 X115.755 Y129.319 E.02423
G1 X99.245 Y112.81 E.87251
G1 X99.245 Y113.458 E.02424
G1 X115.755 Y129.968 E.8725
G1 X115.755 Y130.616 E.02423
G1 X99.245 Y114.107 E.8725
G1 X99.245 Y114.756 E.02424
G1 X115.755 Y131.265 E.8725
G1 X115.755 Y131.913 E.02423
G1 X99.245 Y115.404 E.87249
G1 X99.245 Y116.053 E.02424
G1 X115.754 Y132.562 E.87249
G2 X115.774 Y133.23 I3.245 J.24 E.02502
G1 X99.04 Y116.496 E.88438
; WIPE_START
G1 X100.454 Y117.91 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X108.084 Y118.095 Z.6 F30000
G1 X135.017 Y118.748 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X135.756 Y119.486 E.03903
G1 X135.756 Y120.135 E.02423
M73 P34 R15
G1 X135.246 Y119.625 E.02695
G1 X135.245 Y120.273 E.02423
G1 X135.755 Y120.783 E.02695
G1 X135.755 Y121.432 E.02423
G1 X135.245 Y120.922 E.02695
G1 X135.245 Y121.57 E.02423
G1 X135.755 Y122.08 E.02695
G1 X135.755 Y122.729 E.02423
G1 X135.245 Y122.219 E.02695
G1 X135.245 Y122.867 E.02423
G1 X135.755 Y123.377 E.02695
G1 X135.755 Y124.026 E.02423
G1 X135.245 Y123.516 E.02695
G1 X135.245 Y124.164 E.02423
G1 X135.755 Y124.674 E.02695
G1 X135.755 Y125.323 E.02423
G1 X135.245 Y124.813 E.02695
G1 X135.245 Y125.461 E.02423
G1 X135.755 Y125.971 E.02695
G1 X135.755 Y126.62 E.02423
G1 X135.245 Y126.11 E.02695
G1 X135.245 Y126.758 E.02423
G1 X135.755 Y127.268 E.02695
G1 X135.755 Y127.917 E.02423
G1 X135.245 Y127.407 E.02695
G1 X135.245 Y128.055 E.02423
G1 X135.755 Y128.565 E.02695
G1 X135.755 Y129.214 E.02423
G1 X135.245 Y128.704 E.02695
M73 P34 R14
G1 X135.245 Y129.352 E.02423
G1 X135.755 Y129.862 E.02695
G1 X135.755 Y130.511 E.02423
G1 X135.245 Y130.001 E.02695
G1 X135.245 Y130.649 E.02423
G1 X135.755 Y131.159 E.02695
G1 X135.755 Y131.808 E.02423
G1 X135.244 Y131.298 E.02695
G1 X135.244 Y131.946 E.02423
G1 X135.754 Y132.456 E.02695
G1 X135.762 Y133.112 E.02451
G1 X135.039 Y132.389 E.03821
; WIPE_START
G1 X135.762 Y133.112 E-.38853
G1 X135.754 Y132.456 E-.24922
G1 X135.527 Y132.229 E-.12225
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X137.887 Y124.971 Z.6 F30000
G1 X139.983 Y118.525 Z.6
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X156.755 Y135.297 E.88638
G1 X156.755 Y135.945 E.02424
G1 X140.246 Y119.436 E.87249
G1 X140.245 Y120.085 E.02423
G1 X156.755 Y136.594 E.87249
G1 X156.755 Y137.243 E.02424
G1 X140.245 Y120.733 E.8725
G1 X140.245 Y121.382 E.02423
G1 X156.755 Y137.891 E.8725
G1 X156.755 Y138.54 E.02424
G1 X140.245 Y122.03 E.8725
G1 X140.245 Y122.679 E.02423
G1 X156.755 Y139.188 E.87251
G1 X156.755 Y139.837 E.02424
G1 X140.245 Y123.327 E.87251
G1 X140.245 Y123.976 E.02423
G1 X156.755 Y140.485 E.87251
G1 X156.755 Y141.134 E.02424
G1 X140.245 Y124.624 E.87252
G1 X140.245 Y125.273 E.02423
G1 X156.755 Y141.783 E.87252
G1 X156.755 Y142.431 E.02424
G1 X140.245 Y125.921 E.87252
G1 X140.245 Y126.57 E.02423
G1 X156.755 Y143.08 E.87252
G1 X156.755 Y143.728 E.02424
G1 X140.245 Y127.218 E.87253
G1 X140.245 Y127.867 E.02423
G1 X156.755 Y144.377 E.87253
G1 X156.755 Y145.025 E.02424
G1 X140.245 Y128.515 E.87253
G1 X140.245 Y129.164 E.02423
G1 X156.755 Y145.674 E.87254
G1 X156.755 Y146.322 E.02424
G1 X140.245 Y129.812 E.87254
G1 X140.245 Y130.461 E.02423
G1 X156.755 Y146.971 E.87254
G1 X156.755 Y147.62 E.02424
G1 X140.245 Y131.109 E.87255
G1 X140.244 Y131.758 E.02423
G1 X156.755 Y148.268 E.87255
G1 X156.755 Y148.917 E.02424
G1 X140.244 Y132.406 E.87255
G1 X140.244 Y133.055 E.02423
G1 X156.755 Y149.565 E.87256
G1 X156.755 Y150.214 E.02424
G1 X140.153 Y133.613 E.87737
G3 X139.972 Y134.08 I-3.139 J-.951 E.01874
G1 X156.755 Y150.862 E.88696
G1 X156.755 Y151.511 E.02424
G1 X139.705 Y134.462 E.90104
G3 X139.372 Y134.777 I-1.422 J-1.172 E.01719
G1 X156.755 Y152.159 E.91867
G1 X156.755 Y152.808 E.02424
G1 X138.97 Y135.023 E.9399
G1 X138.491 Y135.193 E.01898
G1 X156.755 Y153.457 E.9652
G1 X156.755 Y154.105 E.02424
G1 X137.662 Y135.012 E1.00906
; WIPE_START
G1 X139.076 Y136.426 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
M73 P35 R14
G1 X135.039 Y133.038 Z.6 F30000
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X156.755 Y154.754 E1.14767
G1 X156.755 Y155.402 E.02424
G1 X135.114 Y133.761 E1.14371
G3 X134.895 Y134.192 I-1.291 J-.384 E.01813
G1 X156.755 Y156.051 E1.15524
G1 X156.755 Y156.699 E.02424
G1 X134.615 Y134.559 E1.17008
G3 X134.261 Y134.855 I-1.754 J-1.74 E.01723
G1 X156.755 Y157.348 E1.18875
G1 X156.755 Y157.997 E.02424
G1 X133.837 Y135.079 E1.21117
G3 X133.324 Y135.214 I-.591 J-1.203 E.01997
G1 X156.755 Y158.645 E1.2383
G1 X156.755 Y159.294 E.02424
G1 X132.681 Y135.22 E1.27229
G1 X132.61 Y135.214 E.00266
G3 X130.783 Y133.322 I.42 J-2.233 E.1048
G1 X130.244 Y132.783 E.02849
G3 X130.208 Y133.396 I-2.561 J.155 E.02298
G1 X156.755 Y159.942 E1.40297
G2 X156.757 Y160.593 I12.884 J.282 E.02432
G1 X130.056 Y133.892 E1.41114
G3 X129.819 Y134.304 I-1.249 J-.443 E.01785
G1 X156.668 Y161.153 E1.41894
G2 X155.923 Y161.056 I-.683 J2.344 E.0282
G1 X129.52 Y134.653 E1.39538
G3 X129.142 Y134.924 I-.965 J-.945 E.01745
G1 X155.346 Y161.128 E1.38487
G2 X154.858 Y161.288 I.777 J3.196 E.01923
G1 X128.696 Y135.126 E1.38263
G3 X128.156 Y135.235 I-.539 J-1.281 E.02071
G1 X154.43 Y161.509 E1.38855
G2 X154.063 Y161.79 I.908 J1.568 E.01734
G1 X127.439 Y135.166 E1.40704
G1 X127.178 Y135.093 E.01012
G3 X125.831 Y133.558 I.875 J-2.127 E.07908
G1 X125.244 Y132.972 E.03099
G3 X125.17 Y133.546 I-1.951 J.04 E.02172
G1 X153.737 Y162.113 E1.50976
G2 X153.473 Y162.498 I2.282 J1.849 E.01745
G1 X124.998 Y134.022 E1.50493
G1 X124.743 Y134.416 E.01753
G1 X153.261 Y162.934 E1.50718
G2 X153.11 Y163.431 I1.844 J.834 E.01947
G1 X124.417 Y134.739 E1.51638
G3 X124.023 Y134.993 I-.925 J-1.002 E.01762
G1 X153.056 Y164.026 E1.53439
G1 X153.104 Y164.519 E.01852
G1 X153.182 Y164.764 E.00959
G1 X153.144 Y164.763 E.00141
G1 X123.555 Y135.174 E1.56375
G1 X123.056 Y135.248 E.01885
G1 X122.974 Y135.242 E.00306
G1 X152.489 Y164.756 E1.55981
G2 X151.838 Y164.754 I-.569 J92.741 E.0243
G1 X120.24 Y133.156 E1.66996
G3 X120.132 Y133.697 I-1.875 J-.093 E.02068
G1 X151.19 Y164.754 E1.64138
G1 X150.541 Y164.754 E.02424
G1 X119.929 Y134.142 E1.61783
G3 X119.655 Y134.516 I-1.379 J-.724 E.0174
M73 P36 R14
G1 X149.893 Y164.754 E1.59806
G1 X149.244 Y164.754 E.02424
G1 X119.314 Y134.824 E1.58179
G1 X118.899 Y135.058 E.01779
G1 X148.596 Y164.754 E1.56943
G1 X147.947 Y164.754 E.02424
G1 X118.398 Y135.205 E1.56166
G3 X117.771 Y135.227 I-.367 J-1.54 E.0236
G1 X147.299 Y164.754 E1.56053
G1 X146.65 Y164.754 E.02424
G1 X99.245 Y117.35 E2.5053
G1 X99.245 Y117.998 E.02424
G1 X146.001 Y164.754 E2.47102
G1 X145.353 Y164.754 E.02424
G1 X99.245 Y118.647 E2.43675
G1 X99.245 Y119.296 E.02424
G1 X144.704 Y164.754 E2.40247
G1 X144.056 Y164.754 E.02424
G1 X99.245 Y119.944 E2.3682
G1 X99.245 Y120.593 E.02424
G1 X143.407 Y164.754 E2.33392
G1 X142.759 Y164.754 E.02424
G1 X99.245 Y121.241 E2.29964
G1 X99.245 Y121.89 E.02424
G1 X142.11 Y164.754 E2.26537
G1 X141.462 Y164.754 E.02424
G1 X99.245 Y122.538 E2.23109
G1 X99.245 Y123.187 E.02424
G1 X140.813 Y164.754 E2.19682
G1 X140.164 Y164.754 E.02424
G1 X99.245 Y123.835 E2.16254
G1 X99.245 Y124.484 E.02424
G1 X139.516 Y164.754 E2.12827
G1 X138.867 Y164.754 E.02424
G1 X99.245 Y125.133 E2.09399
G1 X99.245 Y125.781 E.02424
G1 X138.219 Y164.754 E2.05971
G1 X137.57 Y164.754 E.02424
G1 X99.245 Y126.43 E2.02544
G1 X99.245 Y127.078 E.02424
G1 X136.922 Y164.754 E1.99116
G1 X136.273 Y164.754 E.02424
G1 X99.245 Y127.727 E1.95689
G1 X99.245 Y128.375 E.02424
G1 X135.625 Y164.754 E1.92261
G1 X134.976 Y164.754 E.02424
G1 X99.245 Y129.024 E1.88833
G1 X99.245 Y129.672 E.02424
G1 X134.327 Y164.754 E1.85406
G1 X133.679 Y164.755 E.02424
G1 X99.245 Y130.321 E1.81978
G1 X99.245 Y130.97 E.02424
G1 X133.03 Y164.755 E1.78551
G1 X132.382 Y164.755 E.02424
G1 X99.245 Y131.618 E1.75123
M73 P37 R14
G1 X99.245 Y132.267 E.02424
G1 X131.733 Y164.755 E1.71696
G1 X131.085 Y164.755 E.02424
G1 X99.245 Y132.915 E1.68268
G1 X99.245 Y133.564 E.02424
G1 X130.436 Y164.755 E1.6484
G1 X129.788 Y164.755 E.02424
G1 X99.245 Y134.212 E1.61413
G1 X99.245 Y134.861 E.02424
G1 X129.139 Y164.755 E1.57985
G1 X128.49 Y164.755 E.02424
G1 X99.245 Y135.51 E1.54558
G1 X99.245 Y136.158 E.02424
G1 X127.842 Y164.755 E1.5113
G1 X127.193 Y164.755 E.02424
G1 X99.245 Y136.807 E1.47703
G1 X99.245 Y137.455 E.02424
G1 X126.545 Y164.755 E1.44275
G1 X125.896 Y164.755 E.02424
G1 X99.245 Y138.104 E1.40847
G1 X99.246 Y138.752 E.02424
G1 X125.248 Y164.755 E1.3742
G1 X124.599 Y164.755 E.02424
G1 X99.246 Y139.401 E1.33992
G1 X99.246 Y140.049 E.02424
G1 X123.951 Y164.755 E1.30565
G1 X123.302 Y164.755 E.02424
G1 X99.246 Y140.698 E1.27137
G1 X99.246 Y141.347 E.02424
G1 X122.653 Y164.755 E1.23709
G1 X122.005 Y164.755 E.02424
G1 X99.246 Y141.995 E1.20282
G1 X99.246 Y142.644 E.02424
G1 X121.356 Y164.755 E1.16854
G1 X120.708 Y164.755 E.02424
G1 X99.246 Y143.292 E1.13427
M73 P38 R14
G1 X99.246 Y143.941 E.02424
G1 X120.059 Y164.755 E1.09999
G1 X119.411 Y164.755 E.02424
G1 X99.246 Y144.589 E1.06571
G1 X99.246 Y145.238 E.02424
G1 X118.762 Y164.755 E1.03144
G1 X118.114 Y164.755 E.02424
G1 X99.246 Y145.887 E.99716
G1 X99.246 Y146.535 E.02424
G1 X117.465 Y164.755 E.96289
G1 X116.816 Y164.755 E.02424
G1 X99.246 Y147.184 E.92861
G1 X99.246 Y147.832 E.02424
G1 X116.168 Y164.755 E.89434
G1 X115.519 Y164.755 E.02424
G1 X99.246 Y148.481 E.86006
G1 X99.246 Y149.129 E.02424
G1 X114.871 Y164.755 E.82578
G1 X114.222 Y164.755 E.02424
G1 X99.246 Y149.778 E.79151
G1 X99.246 Y150.426 E.02424
G1 X113.574 Y164.755 E.75723
G1 X112.925 Y164.755 E.02424
G1 X99.246 Y151.075 E.72296
G1 X99.246 Y151.724 E.02424
G1 X112.277 Y164.755 E.68868
G1 X111.628 Y164.755 E.02424
G1 X99.246 Y152.372 E.65441
G1 X99.246 Y153.021 E.02424
G1 X110.979 Y164.755 E.62013
G1 X110.331 Y164.755 E.02424
G1 X99.246 Y153.669 E.58585
G1 X99.246 Y154.318 E.02424
G1 X109.682 Y164.755 E.55158
G1 X109.034 Y164.755 E.02424
G1 X99.246 Y154.966 E.5173
M73 P38 R13
G1 X99.246 Y155.615 E.02424
G1 X108.385 Y164.755 E.48303
G1 X107.737 Y164.755 E.02424
G1 X99.246 Y156.263 E.44875
G1 X99.246 Y156.912 E.02424
G1 X107.088 Y164.755 E.41447
G1 X106.44 Y164.755 E.02424
G1 X99.246 Y157.561 E.3802
M73 P39 R13
G1 X99.246 Y158.209 E.02424
G1 X105.791 Y164.755 E.34592
G1 X105.142 Y164.755 E.02424
G1 X99.246 Y158.858 E.31165
G1 X99.246 Y159.506 E.02424
G1 X100.955 Y161.216 E.09035
G3 X102.778 Y163.038 I-.946 J2.768 E.09974
G1 X104.7 Y164.96 E.10158
; WIPE_START
G1 X103.285 Y163.546 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X102.707 Y163.616 Z.6 F30000
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X103.845 Y164.755 E.06016
G2 X103.204 Y164.762 I-.176 J12.616 E.02397
G1 X102.719 Y164.277 E.02562
; WIPE_START
G1 X103.204 Y164.762 E-.26049
G1 X103.845 Y164.755 E-.24367
G1 X103.369 Y164.279 E-.25584
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X100.38 Y161.289 Z.6 F30000
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X99.245 Y160.154 E.05999
G1 X99.243 Y160.801 E.02415
G1 X99.728 Y161.286 E.02563
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6300
G1 X99.243 Y160.801 E-.26065
G1 X99.245 Y160.154 E-.24559
G1 X99.717 Y160.626 E-.25376
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 2/25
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
G3 Z.6 I.82 J.899 P1  F30000
G1 X129.547 Y133.399 Z.6
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X129.476 Y133.622 E.00776
G3 X126.398 Y133.015 I-1.476 J-.624 E.14518
G1 X126.399 Y118.92 E.46756
G3 X127.801 Y117.41 I1.627 J.104 E.07398
G3 X129.602 Y118.985 I.196 J1.594 E.08957
G1 X129.601 Y133.08 E.46756
G3 X129.567 Y133.335 I-1.6 J-.082 E.00853
G1 X129.565 Y133.342 E.00025
M204 S250
G1 X129.174 Y133.283 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X129.115 Y133.47 E.00604
G3 X126.79 Y133.005 I-1.115 J-.471 E.10173
G1 X126.791 Y118.94 E.4322
G3 X127.849 Y117.799 I1.228 J.078 E.05175
G3 X129.21 Y118.995 I.148 J1.204 E.06283
G1 X129.209 Y133.06 E.4322
G3 X129.189 Y133.225 I-1.209 J-.062 E.00509
; WIPE_START
M204 S10000
G1 X129.115 Y133.47 E-.09738
G1 X129 Y133.682 E-.09151
G1 X128.845 Y133.866 E-.09161
G1 X128.654 Y134.018 E-.09261
G1 X128.5 Y134.102 E-.0668
G1 X128.269 Y134.18 E-.09249
G1 X128.03 Y134.21 E-.09164
G1 X127.79 Y134.192 E-.09155
G1 X127.677 Y134.16 E-.04441
; WIPE_END
G1 E-.04 F1800
G1 X124.547 Y133.399 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X124.476 Y133.622 E.00778
G3 X121.398 Y133.015 I-1.476 J-.624 E.14518
G1 X121.399 Y118.92 E.46756
G3 X122.801 Y117.41 I1.627 J.104 E.07398
G3 X124.602 Y118.985 I.196 J1.594 E.08957
G1 X124.601 Y133.08 E.46756
G3 X124.567 Y133.335 I-1.6 J-.082 E.00853
G1 X124.565 Y133.341 E.00024
M204 S250
G1 X124.174 Y133.282 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X124.115 Y133.47 E.00605
G3 X121.79 Y133.005 I-1.115 J-.471 E.10173
G1 X121.791 Y118.94 E.4322
G3 X122.849 Y117.799 I1.228 J.078 E.05175
G3 X124.21 Y118.995 I.148 J1.204 E.06283
G1 X124.209 Y133.06 E.4322
G3 X124.189 Y133.224 I-1.209 J-.062 E.00507
; WIPE_START
M204 S10000
G1 X124.115 Y133.47 E-.09758
G1 X124 Y133.682 E-.09151
G1 X123.845 Y133.866 E-.09161
G1 X123.654 Y134.018 E-.09261
G1 X123.5 Y134.102 E-.0668
G1 X123.269 Y134.18 E-.09249
G1 X123.03 Y134.21 E-.09164
G1 X122.79 Y134.192 E-.09155
G1 X122.678 Y134.16 E-.04421
; WIPE_END
G1 E-.04 F1800
G1 X120.661 Y126.799 Z.8 F30000
G1 X118.086 Y117.403 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.12 Y117.402 E.00114
G3 X119.602 Y118.985 I-.123 J1.601 E.07896
G1 X119.601 Y133.08 E.46756
G3 X116.398 Y133.015 I-1.6 J-.082 E.16374
G1 X116.399 Y118.92 E.46756
G3 X117.801 Y117.41 I1.627 J.104 E.07398
G1 X118.026 Y117.404 E.00746
M204 S250
G1 X118.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X119.21 Y118.995 I-.093 J1.209 E.05541
G1 X119.209 Y133.06 E.4322
G3 X116.79 Y133.005 I-1.209 J-.062 E.11471
G1 X116.791 Y118.94 E.4322
G3 X117.849 Y117.799 I1.228 J.078 E.05175
G3 X118.031 Y117.791 I.148 J1.204 E.00558
; WIPE_START
M204 S10000
G1 X118.328 Y117.835 E-.11419
G1 X118.552 Y117.923 E-.09155
G1 X118.755 Y118.054 E-.09165
G1 X118.927 Y118.222 E-.09156
G1 X119.063 Y118.421 E-.09153
G1 X119.156 Y118.643 E-.09161
G1 X119.21 Y118.995 E-.13503
G1 X119.21 Y119.134 E-.05287
; WIPE_END
G1 E-.04 F1800
G1 X124.133 Y124.966 Z.8 F30000
G1 X131.698 Y133.929 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X131.677 Y133.902 E.00113
G3 X131.398 Y133.015 I1.323 J-.904 E.03129
G1 X131.399 Y118.92 E.46756
G3 X132.801 Y117.41 I1.627 J.104 E.07398
G3 X134.602 Y118.985 I.196 J1.594 E.08957
G1 X134.601 Y133.08 E.46756
G3 X131.882 Y134.146 I-1.6 J-.082 E.12185
G1 X131.736 Y133.975 E.00747
M204 S250
G1 X132.001 Y133.681 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X131.79 Y133.005 I.999 J-.683 E.02208
G1 X131.791 Y118.94 E.4322
G3 X132.849 Y117.799 I1.228 J.078 E.05175
G3 X134.21 Y118.995 I.148 J1.204 E.06283
G1 X134.209 Y133.06 E.4322
G3 X132.036 Y133.73 I-1.209 J-.062 E.09079
; WIPE_START
M204 S10000
G1 X131.885 Y133.47 E-.11414
G1 X131.814 Y133.24 E-.09161
M73 P40 R13
G1 X131.79 Y133.005 E-.08957
G1 X131.79 Y131.783 E-.46468
; WIPE_END
G1 E-.04 F1800
G1 X134.851 Y124.791 Z.8 F30000
G1 X138.086 Y117.403 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X138.12 Y117.402 E.00114
G3 X139.602 Y118.985 I-.123 J1.601 E.07896
G1 X139.601 Y133.08 E.46756
G3 X136.398 Y133.015 I-1.6 J-.082 E.16374
G1 X136.399 Y118.92 E.46756
G3 X137.801 Y117.41 I1.627 J.104 E.07398
G1 X138.026 Y117.404 E.00746
M204 S250
G1 X138.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X139.21 Y118.995 I-.093 J1.209 E.05541
G1 X139.209 Y133.06 E.4322
G3 X136.79 Y133.005 I-1.209 J-.062 E.11471
G1 X136.791 Y118.94 E.4322
G3 X137.849 Y117.799 I1.228 J.078 E.05175
G3 X138.031 Y117.791 I.148 J1.204 E.00558
; WIPE_START
M204 S10000
G1 X138.328 Y117.835 E-.11419
G1 X138.552 Y117.923 E-.09155
G1 X138.755 Y118.054 E-.09165
G1 X138.927 Y118.222 E-.09156
G1 X139.063 Y118.421 E-.09153
G1 X139.156 Y118.643 E-.09161
G1 X139.21 Y118.995 E-.13503
G1 X139.21 Y119.134 E-.05287
; WIPE_END
G1 E-.04 F1800
G1 X133.217 Y114.407 Z.8 F30000
G1 X101.695 Y89.549 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X101.78 Y89.446 E.00442
G2 X101.846 Y86.602 I-1.793 J-1.464 E.10163
G1 X154.162 Y86.603 E1.73542
G2 X157.398 Y89.838 I1.849 J1.387 E.21911
G1 X157.398 Y162.162 E2.39915
G2 X153.939 Y165.028 I-1.388 J1.845 E.20473
G1 X154.148 Y165.398 E.01409
G1 X101.838 Y165.398 E1.73522
G2 X98.972 Y161.939 I-1.841 J-1.391 E.20496
G1 X98.602 Y162.148 E.01409
G1 X98.602 Y89.838 E2.39866
G2 X101.539 Y89.7 I1.385 J-1.855 E.10566
G1 X101.652 Y89.591 E.00524
M204 S250
G1 X101.637 Y88.979 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X101.688 Y88.892 E.00311
G2 X100.704 Y86.226 I-1.688 J-.891 E.09847
G3 X101.003 Y86.21 I.327 J3.25 E.0092
G1 X155.019 Y86.211 E1.65977
G3 X155.294 Y86.226 I-.044 J3.21 E.00844
G2 X157.774 Y88.704 I.708 J1.771 E.2317
G3 X157.79 Y89.003 I-3.248 J.327 E.0092
G1 X157.79 Y162.997 E2.27364
G3 X157.774 Y163.295 I-3.277 J-.029 E.00917
G2 X155.294 Y165.774 I-1.774 J.705 E.23204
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
G3 X154.997 Y165.79 I-.326 J-3.289 E.00912
G1 X101.003 Y165.79 E1.6591
G3 X100.705 Y165.774 I.029 J-3.274 E.00917
G2 X98.226 Y163.294 I-.707 J-1.772 E.2317
G3 X98.21 Y162.997 I3.282 J-.327 E.00914
G1 X98.21 Y89.003 E2.27364
G3 X98.226 Y88.705 I4.096 J.073 E.00917
G2 X101.591 Y89.056 I1.774 J-.704 E.12775
G1 X101.606 Y89.031 E.0009
; WIPE_START
M204 S10000
G1 X101.688 Y88.892 E-.06131
G1 X101.833 Y88.537 E-.14567
G1 X101.904 Y88.149 E-.14987
G1 X101.906 Y87.877 E-.1034
G1 X101.866 Y87.594 E-.10866
G1 X101.817 Y87.412 E-.07147
G1 X101.691 Y87.124 E-.11962
; WIPE_END
G1 E-.04 F1800
G1 X101.561 Y86.553 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.11324
G1 F15000
G1 X101.479 Y86.445 E.00078
G1 X101.38 Y86.406 E.00061
; WIPE_START
G1 X101.479 Y86.445 E-.33297
G1 X101.561 Y86.553 E-.42703
; WIPE_END
G1 E-.04 F1800
G1 X102.894 Y86.766 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42048
G1 F15000
G1 X102.498 Y87.161 E.01722
G3 X102.604 Y87.59 I-7.659 J2.114 E.01358
G1 X103.258 Y86.935 E.02848
G1 X103.792 Y86.935 E.01643
G1 X102.629 Y88.098 E.0506
G3 X102.533 Y88.728 I-2.772 J-.1 E.01965
G1 X104.326 Y86.935 E.07801
G1 X104.86 Y86.935 E.01643
G1 X98.935 Y92.86 E.25778
G1 X98.935 Y93.394 E.01643
G1 X105.394 Y86.935 E.28101
G1 X105.928 Y86.935 E.01643
G1 X98.935 Y93.928 E.30425
G1 X98.935 Y94.462 E.01643
G1 X106.462 Y86.935 E.32748
G1 X106.996 Y86.935 E.01643
G1 X98.935 Y94.996 E.35071
G1 X98.935 Y95.53 E.01643
G1 X107.53 Y86.935 E.37394
G1 X108.064 Y86.935 E.01643
G1 X98.935 Y96.064 E.39717
G1 X98.935 Y96.598 E.01643
G1 X108.598 Y86.935 E.42041
G1 X109.132 Y86.935 E.01643
G1 X98.935 Y97.132 E.44364
G1 X98.935 Y97.666 E.01643
G1 X109.665 Y86.935 E.46687
G1 X110.199 Y86.935 E.01643
G1 X98.935 Y98.199 E.4901
G1 X98.935 Y98.733 E.01643
G1 X110.733 Y86.935 E.51333
G1 X111.267 Y86.935 E.01643
G1 X98.935 Y99.267 E.53657
G1 X98.935 Y99.801 E.01643
G1 X111.801 Y86.935 E.5598
G1 X112.335 Y86.935 E.01643
G1 X98.935 Y100.335 E.58303
G1 X98.935 Y100.869 E.01643
G1 X112.869 Y86.935 E.60626
G1 X113.403 Y86.935 E.01643
G1 X98.935 Y101.403 E.62949
G1 X98.935 Y101.937 E.01643
G1 X113.937 Y86.935 E.65273
G1 X114.471 Y86.935 E.01643
G1 X98.935 Y102.471 E.67596
G1 X98.935 Y103.005 E.01643
G1 X115.005 Y86.935 E.69919
G1 X115.539 Y86.935 E.01643
G1 X98.935 Y103.539 E.72242
G1 X98.935 Y104.073 E.01643
G1 X116.073 Y86.935 E.74565
G1 X116.607 Y86.935 E.01643
G1 X98.935 Y104.607 E.76889
G1 X98.935 Y105.141 E.01643
G1 X117.141 Y86.935 E.79212
G1 X117.675 Y86.935 E.01643
G1 X98.935 Y105.675 E.81535
G1 X98.935 Y106.209 E.01643
G1 X118.209 Y86.935 E.83858
G1 X118.743 Y86.935 E.01643
G1 X98.935 Y106.743 E.86181
G1 X98.935 Y107.277 E.01643
G1 X119.276 Y86.935 E.88505
G1 X119.81 Y86.935 E.01643
G1 X98.935 Y107.811 E.90828
G1 X98.935 Y108.345 E.01643
G1 X120.344 Y86.935 E.93151
G1 X120.878 Y86.936 E.01643
G1 X98.935 Y108.878 E.95474
G1 X98.935 Y109.412 E.01643
G1 X121.412 Y86.936 E.97797
G1 X121.946 Y86.936 E.01643
G1 X98.935 Y109.946 E1.00121
G1 X98.935 Y110.48 E.01643
G1 X122.48 Y86.936 E1.02444
G1 X123.014 Y86.936 E.01643
G1 X98.935 Y111.014 E1.04767
G1 X98.935 Y111.548 E.01643
G1 X123.548 Y86.936 E1.0709
G1 X124.082 Y86.936 E.01643
G1 X98.935 Y112.082 E1.09414
G1 X98.935 Y112.616 E.01643
G1 X124.616 Y86.936 E1.11737
G1 X125.15 Y86.936 E.01643
G1 X98.935 Y113.15 E1.1406
G1 X98.935 Y113.684 E.01643
G1 X125.684 Y86.936 E1.16383
G1 X126.218 Y86.936 E.01643
G1 X98.935 Y114.218 E1.18706
G1 X98.935 Y114.752 E.01643
G1 X126.752 Y86.936 E1.2103
G1 X127.286 Y86.936 E.01643
G1 X98.935 Y115.286 E1.23353
G1 X98.935 Y115.82 E.01643
G1 X127.82 Y86.936 E1.25676
G1 X128.354 Y86.936 E.01643
G1 X98.935 Y116.354 E1.27999
G1 X98.935 Y116.888 E.01643
G1 X128.887 Y86.936 E1.30322
G1 X129.421 Y86.936 E.01643
G1 X98.935 Y117.422 E1.32646
G1 X98.935 Y117.956 E.01643
G1 X129.955 Y86.936 E1.34969
G1 X130.489 Y86.936 E.01643
G1 X98.935 Y118.49 E1.37292
G1 X98.935 Y119.024 E.01643
G1 X131.023 Y86.936 E1.39615
G1 X131.557 Y86.936 E.01643
G1 X98.935 Y119.557 E1.41938
G1 X98.935 Y120.091 E.01643
G1 X132.091 Y86.936 E1.44262
G1 X132.625 Y86.936 E.01643
G1 X98.935 Y120.625 E1.46585
G1 X98.935 Y121.159 E.01643
G1 X133.159 Y86.936 E1.48908
G1 X133.693 Y86.936 E.01643
G1 X98.935 Y121.693 E1.51231
G1 X98.935 Y122.227 E.01643
G1 X134.227 Y86.936 E1.53554
G1 X134.761 Y86.936 E.01643
G1 X98.935 Y122.761 E1.55878
G1 X98.935 Y123.295 E.01643
G1 X135.295 Y86.936 E1.58201
G1 X135.829 Y86.936 E.01643
G1 X98.935 Y123.829 E1.60524
G1 X98.935 Y124.363 E.01643
G1 X136.363 Y86.936 E1.62847
G1 X136.897 Y86.936 E.01643
G1 X98.935 Y124.897 E1.6517
G1 X98.935 Y125.431 E.01643
G1 X137.431 Y86.936 E1.67494
G1 X137.965 Y86.936 E.01643
G1 X98.935 Y125.965 E1.69817
G1 X98.935 Y126.499 E.01643
G1 X138.499 Y86.936 E1.7214
G1 X139.032 Y86.936 E.01643
G1 X98.935 Y127.033 E1.74463
G1 X98.935 Y127.567 E.01643
G1 X139.566 Y86.936 E1.76786
G1 X140.1 Y86.936 E.01643
G1 X98.935 Y128.101 E1.7911
G1 X98.935 Y128.635 E.01643
G1 X140.634 Y86.936 E1.81433
G1 X141.168 Y86.936 E.01643
G1 X98.935 Y129.169 E1.83756
G1 X98.935 Y129.703 E.01643
G1 X141.702 Y86.936 E1.86079
G1 X142.236 Y86.936 E.01643
G1 X98.935 Y130.236 E1.88402
G1 X98.935 Y130.77 E.01643
G1 X142.77 Y86.936 E1.90726
G1 X143.304 Y86.936 E.01643
G1 X98.935 Y131.304 E1.93049
G1 X98.935 Y131.838 E.01643
G1 X143.838 Y86.936 E1.95372
G1 X144.372 Y86.936 E.01643
G1 X98.935 Y132.372 E1.97695
G1 X98.935 Y132.906 E.01643
G1 X144.906 Y86.936 E2.00018
G1 X145.44 Y86.936 E.01643
G1 X98.935 Y133.44 E2.02342
G1 X98.935 Y133.974 E.01643
G1 X145.974 Y86.936 E2.04665
G1 X146.508 Y86.936 E.01643
G1 X98.766 Y134.678 E2.07726
M73 P41 R13
G1 X108.255 Y165.234 F30000
G1 F15000
G1 X138.687 Y134.803 E1.32407
G3 X138.021 Y134.935 I-.796 J-2.269 E.02096
G1 X107.891 Y165.065 E1.31094
G1 X107.357 Y165.065 E.01643
G1 X137.546 Y134.875 E1.31354
G3 X137.155 Y134.733 I.156 J-1.041 E.01291
G1 X106.823 Y165.065 E1.31972
G1 X106.289 Y165.065 E.01643
G1 X136.825 Y134.529 E1.32861
G3 X136.549 Y134.271 I.501 J-.811 E.0117
G1 X105.755 Y165.065 E1.33985
G1 X105.221 Y165.065 E.01643
G1 X136.327 Y133.959 E1.35341
G3 X136.164 Y133.588 I.836 J-.589 E.01255
G1 X104.687 Y165.065 E1.36954
G1 X104.153 Y165.065 E.01643
G1 X136.076 Y133.142 E1.38895
G3 X136.065 Y132.619 I2.536 J-.316 E.01611
G1 X103.619 Y165.065 E1.4117
G1 X103.086 Y165.065 E.01643
G1 X133.237 Y134.914 E1.31188
G3 X132.705 Y134.911 I-.261 J-1.317 E.01647
G1 X102.552 Y165.065 E1.31197
G1 X102.412 Y165.065 E.00431
G2 X102.586 Y164.497 I-3.908 J-1.508 E.01829
G1 X132.283 Y134.799 E1.29215
G1 X131.933 Y134.615 E.01217
G1 X102.635 Y163.913 E1.27475
G1 X102.572 Y163.442 E.01461
G1 X131.638 Y134.376 E1.26466
G1 X131.395 Y134.085 E.01166
G1 X102.45 Y163.03 E1.2594
G1 X102.27 Y162.676 E.01222
G1 X131.21 Y133.737 E1.25915
G1 X131.094 Y133.319 E.01336
G1 X102.054 Y162.359 E1.26355
G2 X101.797 Y162.082 I-.969 J.64 E.01168
G1 X131.065 Y132.814 E1.27345
G1 X131.065 Y132.28 E.01643
G1 X129.873 Y133.471 E.05183
G2 X129.934 Y132.877 I-1.928 J-.497 E.01846
G1 X131.065 Y131.746 E.0492
G1 X131.065 Y131.212 E.01643
G1 X129.934 Y132.343 E.0492
G1 X129.934 Y131.809 E.01643
G1 X131.065 Y130.678 E.0492
G1 X131.065 Y130.144 E.01643
G1 X129.934 Y131.275 E.0492
G1 X129.934 Y130.741 E.01643
G1 X131.065 Y129.61 E.0492
G1 X131.065 Y129.076 E.01643
G1 X129.934 Y130.207 E.0492
G1 X129.934 Y129.673 E.01643
G1 X131.065 Y128.542 E.0492
G1 X131.065 Y128.008 E.01643
G1 X129.934 Y129.139 E.0492
G1 X129.934 Y128.605 E.01643
G1 X131.065 Y127.474 E.0492
G1 X131.065 Y126.94 E.01643
G1 X129.935 Y128.071 E.0492
G1 X129.935 Y127.537 E.01643
G1 X131.065 Y126.406 E.0492
G1 X131.065 Y125.872 E.01643
G1 X129.935 Y127.003 E.0492
G1 X129.935 Y126.469 E.01643
G1 X131.065 Y125.338 E.0492
G1 X131.065 Y124.804 E.01643
G1 X129.935 Y125.935 E.0492
G1 X129.935 Y125.401 E.01643
G1 X131.065 Y124.27 E.0492
G1 X131.065 Y123.736 E.01643
G1 X129.935 Y124.867 E.0492
G1 X129.935 Y124.333 E.01643
G1 X131.066 Y123.202 E.0492
G1 X131.066 Y122.668 E.01643
G1 X129.935 Y123.799 E.0492
G1 X129.935 Y123.265 E.01643
G1 X131.066 Y122.134 E.0492
G1 X131.066 Y121.6 E.01643
G1 X129.935 Y122.731 E.0492
G1 X129.935 Y122.197 E.01643
G1 X131.066 Y121.066 E.0492
G1 X131.066 Y120.532 E.01643
G1 X129.935 Y121.663 E.0492
G1 X129.935 Y121.129 E.01643
G1 X131.066 Y119.998 E.0492
G1 X131.066 Y119.464 E.01643
G1 X129.935 Y120.595 E.0492
G1 X129.935 Y120.061 E.01643
G1 X131.258 Y118.737 E.05757
G1 X129.766 Y119.696 F30000
G1 F15000
G1 X157.065 Y92.397 E1.18779
G1 X157.065 Y91.863 E.01643
G1 X129.935 Y118.993 E1.1804
G2 X129.874 Y118.52 I-3.452 J.211 E.01467
G1 X157.065 Y91.329 E1.18309
G1 X157.065 Y90.795 E.01643
G1 X129.727 Y118.133 E1.18947
G1 X129.52 Y117.806 E.0119
G1 X156.832 Y90.494 E1.18837
G3 X156.169 Y90.623 I-.821 J-2.445 E.02085
G1 X129.258 Y117.534 E1.17089
G1 X128.944 Y117.314 E.0118
G1 X155.652 Y90.606 E1.16209
G3 X155.215 Y90.509 I.09 J-1.445 E.01383
G1 X128.571 Y117.153 E1.15927
G1 X128.122 Y117.068 E.01407
G1 X154.83 Y90.36 E1.16208
G3 X154.496 Y90.16 I.638 J-1.449 E.01201
G1 X127.259 Y117.397 E1.18508
; WIPE_START
G1 X128.673 Y115.983 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X121.466 Y118.495 Z.8 F30000
G1 X121.296 Y118.555 Z.8
G1 Z.4
G1 E.8 F1800
G1 F15000
G1 X119.935 Y119.916 E.05922
G1 X119.935 Y120.45 E.01643
G1 X121.066 Y119.319 E.0492
G1 X121.066 Y119.853 E.01643
G1 X119.935 Y120.984 E.0492
G1 X119.935 Y121.518 E.01643
G1 X121.066 Y120.387 E.0492
G1 X121.066 Y120.921 E.01643
G1 X119.935 Y122.052 E.0492
G1 X119.935 Y122.586 E.01643
G1 X121.066 Y121.455 E.0492
G1 X121.066 Y121.989 E.01643
G1 X119.935 Y123.12 E.0492
G1 X119.935 Y123.654 E.01643
G1 X121.066 Y122.523 E.0492
G1 X121.066 Y123.057 E.01643
G1 X119.935 Y124.188 E.0492
G1 X119.935 Y124.722 E.01643
G1 X121.065 Y123.591 E.0492
G1 X121.065 Y124.125 E.01643
G1 X119.935 Y125.256 E.0492
G1 X119.935 Y125.79 E.01643
G1 X121.065 Y124.659 E.0492
G1 X121.065 Y125.193 E.01643
G1 X119.935 Y126.324 E.0492
G1 X119.935 Y126.858 E.01643
G1 X121.065 Y125.727 E.0492
G1 X121.065 Y126.261 E.01643
G1 X119.935 Y127.392 E.0492
G1 X119.935 Y127.926 E.01643
G1 X121.065 Y126.795 E.0492
G1 X121.065 Y127.329 E.01643
G1 X119.934 Y128.46 E.0492
G1 X119.934 Y128.994 E.01643
G1 X121.065 Y127.863 E.0492
G1 X121.065 Y128.397 E.01643
G1 X119.934 Y129.528 E.0492
G1 X119.934 Y130.062 E.01643
G1 X121.065 Y128.931 E.0492
G1 X121.065 Y129.465 E.01643
G1 X119.934 Y130.596 E.0492
G1 X119.934 Y131.13 E.01643
G1 X121.065 Y129.999 E.0492
G1 X121.065 Y130.533 E.01643
G1 X119.934 Y131.664 E.0492
G1 X119.934 Y132.198 E.01643
G1 X121.065 Y131.067 E.0492
G1 X121.065 Y131.601 E.01643
G1 X119.934 Y132.732 E.0492
M73 P42 R13
G3 X119.915 Y133.284 I-2.778 J.182 E.01704
G1 X121.065 Y132.135 E.05001
G1 X121.065 Y132.669 E.01643
G1 X98.935 Y154.798 E.96285
G1 X98.935 Y155.332 E.01643
G1 X121.081 Y133.187 E.96354
G2 X121.175 Y133.626 I1.148 J-.018 E.01391
G1 X98.935 Y155.866 E.96766
G1 X98.935 Y156.4 E.01643
G1 X121.344 Y133.991 E.97501
G2 X121.572 Y134.298 I.872 J-.409 E.01182
G1 X98.935 Y156.934 E.98491
G1 X98.935 Y157.468 E.01643
G1 X121.852 Y134.551 E.99712
G2 X122.187 Y134.75 I.66 J-.728 E.01207
G1 X98.935 Y158.002 E1.01169
G1 X98.935 Y158.536 E.01643
G1 X122.585 Y134.886 E1.029
G1 X122.664 Y134.908 E.00251
G1 X123.071 Y134.934 E.01256
G1 X98.935 Y159.07 E1.05014
G1 X98.935 Y159.604 E.01643
G1 X126.065 Y132.474 E1.1804
G1 X126.065 Y133.008 E.01643
G1 X98.935 Y160.138 E1.1804
G1 X98.935 Y160.672 E.01643
G1 X126.13 Y133.477 E1.18322
G2 X126.276 Y133.865 I1.032 J-.168 E.01283
G1 X98.935 Y161.206 E1.18958
G1 X98.935 Y161.595 E.01197
G1 X99.179 Y161.496 E.00809
G1 X126.483 Y134.192 E1.188
G2 X126.744 Y134.465 I.806 J-.509 E.0117
G1 X99.84 Y161.369 E1.17063
G3 X100.348 Y161.394 I.172 J1.682 E.01573
G1 X127.059 Y134.684 E1.16217
G2 X127.433 Y134.844 I.582 J-.847 E.01261
G1 X100.789 Y161.487 E1.15928
G3 X101.169 Y161.642 I-.416 J1.569 E.01264
G1 X127.886 Y134.925 E1.16245
G1 X128.048 Y134.937 E.00501
G1 X128.468 Y134.877 E.01304
G1 X101.378 Y161.967 E1.17869
; WIPE_START
G1 X102.792 Y160.553 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X98.582 Y162.411 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.115607
G1 F15000
G1 X98.451 Y162.509 E.00097
G1 X98.406 Y162.62 E.00071
; WIPE_START
G1 X98.451 Y162.509 E-.32085
G1 X98.582 Y162.411 E-.43915
; WIPE_END
G1 E-.04 F1800
G1 X98.758 Y154.781 Z.8 F30000
G1 X98.766 Y154.434 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42048
G1 F15000
G1 X118.293 Y134.906 E.84964
G3 X117.751 Y134.915 I-.292 J-1.337 E.0168
G1 X98.935 Y153.73 E.81866
G1 X98.935 Y153.196 E.01643
G1 X117.32 Y134.812 E.79992
G1 X116.963 Y134.635 E.01226
G1 X98.935 Y152.662 E.78437
G1 X98.935 Y152.128 E.01643
G1 X116.663 Y134.4 E.77135
G1 X116.417 Y134.113 E.01165
G1 X98.935 Y151.594 E.76062
G1 X98.935 Y151.06 E.01643
G1 X116.225 Y133.771 E.75225
G1 X116.099 Y133.363 E.01314
G1 X98.935 Y150.527 E.74678
G1 X98.935 Y149.993 E.01643
G1 X116.065 Y132.863 E.7453
G1 X116.065 Y132.329 E.01643
G1 X98.935 Y149.459 E.7453
G1 X98.935 Y148.925 E.01643
G1 X116.065 Y131.795 E.7453
G1 X116.065 Y131.261 E.01643
G1 X98.935 Y148.391 E.7453
G1 X98.935 Y147.857 E.01643
G1 X116.065 Y130.727 E.74531
G1 X116.065 Y130.193 E.01643
G1 X98.935 Y147.323 E.74531
G1 X98.935 Y146.789 E.01643
G1 X116.065 Y129.659 E.74531
G1 X116.065 Y129.125 E.01643
G1 X98.935 Y146.255 E.74531
G1 X98.935 Y145.721 E.01643
G1 X116.065 Y128.591 E.74531
G1 X116.065 Y128.057 E.01643
G1 X98.935 Y145.187 E.74532
G1 X98.935 Y144.653 E.01643
G1 X116.065 Y127.523 E.74532
G1 X116.065 Y126.989 E.01643
G1 X98.935 Y144.119 E.74532
G1 X98.935 Y143.585 E.01643
G1 X116.065 Y126.455 E.74532
G1 X116.065 Y125.921 E.01643
G1 X98.935 Y143.051 E.74533
G1 X98.935 Y142.517 E.01643
G1 X116.065 Y125.387 E.74533
G1 X116.065 Y124.853 E.01643
G1 X98.935 Y141.983 E.74533
G1 X98.935 Y141.449 E.01643
G1 X116.065 Y124.319 E.74533
G1 X116.065 Y123.785 E.01643
G1 X98.935 Y140.915 E.74533
G1 X98.935 Y140.381 E.01643
G1 X116.066 Y123.251 E.74534
G1 X116.066 Y122.717 E.01643
G1 X98.935 Y139.848 E.74534
G1 X98.935 Y139.314 E.01643
G1 X116.066 Y122.183 E.74534
G1 X116.066 Y121.649 E.01643
G1 X98.935 Y138.78 E.74534
G1 X98.935 Y138.246 E.01643
G1 X116.066 Y121.115 E.74534
G1 X116.066 Y120.581 E.01643
G1 X98.935 Y137.712 E.74535
G1 X98.935 Y137.178 E.01643
G1 X116.066 Y120.047 E.74535
G1 X116.066 Y119.513 E.01643
G1 X98.935 Y136.644 E.74535
G1 X98.935 Y136.11 E.01643
G1 X116.066 Y118.979 E.74535
G3 X116.192 Y118.319 I2.148 J.068 E.02076
G1 X98.935 Y135.576 E.75084
G1 X98.935 Y135.042 E.01643
G1 X147.042 Y86.936 E2.09311
G1 X147.576 Y86.936 E.01643
G1 X117.315 Y117.196 E1.31663
G3 X117.973 Y117.072 I.626 J1.516 E.02075
G1 X148.11 Y86.936 E1.31123
G1 X148.643 Y86.936 E.01643
G1 X118.457 Y117.123 E1.31344
G1 X118.851 Y117.263 E.01286
G1 X149.177 Y86.936 E1.31952
G1 X149.711 Y86.936 E.01643
G1 X119.18 Y117.467 E1.32842
G1 X119.455 Y117.726 E.01162
G1 X150.245 Y86.936 E1.33969
G1 X150.779 Y86.936 E.01643
G1 X119.677 Y118.038 E1.35325
G1 X119.842 Y118.407 E.01244
G1 X151.313 Y86.936 E1.36931
G1 X151.847 Y86.936 E.01643
G1 X119.924 Y118.859 E1.38898
G3 X119.935 Y119.382 I-2.536 J.316 E.01612
G1 X152.381 Y86.936 E1.41172
G1 X152.915 Y86.936 E.01643
G1 X122.774 Y117.077 E1.31145
G1 X123.145 Y117.068 E.01142
G1 X123.291 Y117.093 E.00458
G1 X153.449 Y86.936 E1.31217
G1 X153.589 Y86.936 E.00432
G2 X153.419 Y87.5 I1.718 J.828 E.01821
G1 X123.711 Y117.208 E1.29259
G3 X124.062 Y117.391 I-.277 J.96 E.01226
G1 X153.373 Y88.08 E1.27532
G2 X153.426 Y88.56 I2.507 J-.036 E.0149
G1 X124.357 Y117.63 E1.26483
G3 X124.599 Y117.922 I-.602 J.745 E.01175
G1 X153.554 Y88.966 E1.25987
G2 X153.729 Y89.326 I1.274 J-.397 E.01234
G1 X124.785 Y118.27 E1.25937
G3 X124.906 Y118.682 I-1.358 J.624 E.01328
G1 X153.949 Y89.639 E1.26369
G2 X154.202 Y89.921 I.936 J-.584 E.01169
G1 X124.935 Y119.187 E1.27339
G1 X124.935 Y119.721 E.01643
G1 X126.126 Y118.53 E.05181
G2 X126.066 Y119.124 I2.243 J.527 E.01843
G1 X124.935 Y120.255 E.0492
G1 X124.935 Y120.789 E.01643
G1 X126.066 Y119.658 E.0492
G1 X126.066 Y120.192 E.01643
G1 X124.935 Y121.323 E.0492
G1 X124.935 Y121.857 E.01643
G1 X126.066 Y120.726 E.0492
G1 X126.066 Y121.26 E.01643
G1 X124.935 Y122.391 E.0492
G1 X124.935 Y122.925 E.01643
G1 X126.066 Y121.794 E.0492
G1 X126.066 Y122.328 E.01643
G1 X124.935 Y123.459 E.0492
G1 X124.935 Y123.993 E.01643
G1 X126.066 Y122.862 E.0492
G1 X126.066 Y123.396 E.01643
G1 X124.935 Y124.527 E.0492
G1 X124.935 Y125.061 E.01643
G1 X126.065 Y123.93 E.0492
G1 X126.065 Y124.464 E.01643
G1 X124.935 Y125.595 E.0492
G1 X124.935 Y126.129 E.01643
G1 X126.065 Y124.998 E.0492
G1 X126.065 Y125.532 E.01643
G1 X124.935 Y126.663 E.0492
G1 X124.935 Y127.197 E.01643
G1 X126.065 Y126.066 E.0492
G1 X126.065 Y126.6 E.01643
G1 X124.935 Y127.731 E.0492
G1 X124.934 Y128.265 E.01643
G1 X126.065 Y127.134 E.0492
G1 X126.065 Y127.668 E.01643
G1 X124.934 Y128.799 E.0492
G1 X124.934 Y129.333 E.01643
G1 X126.065 Y128.202 E.0492
G1 X126.065 Y128.736 E.01643
G1 X124.934 Y129.867 E.0492
G1 X124.934 Y130.401 E.01643
G1 X126.065 Y129.27 E.0492
G1 X126.065 Y129.804 E.01643
G1 X124.934 Y130.935 E.0492
G1 X124.934 Y131.469 E.01643
G1 X126.065 Y130.338 E.0492
G1 X126.065 Y130.872 E.01643
G1 X124.934 Y132.003 E.0492
G1 X124.934 Y132.537 E.01643
G1 X126.065 Y131.406 E.0492
G1 X126.065 Y131.94 E.01643
G1 X124.747 Y133.258 E.05732
; WIPE_START
G1 X126.065 Y131.94 E-.70794
G1 X126.065 Y131.803 E-.05206
; WIPE_END
G1 E-.04 F1800
G1 X133.563 Y133.228 Z.8 F30000
G1 X134.705 Y133.445 Z.8
M73 P43 R13
G1 Z.4
G1 E.8 F1800
G1 F15000
G1 X136.065 Y132.085 E.05914
G1 X136.065 Y131.551 E.01643
G1 X134.934 Y132.682 E.0492
G1 X134.934 Y132.148 E.01643
G1 X136.065 Y131.017 E.0492
G1 X136.065 Y130.483 E.01643
G1 X134.934 Y131.614 E.0492
G1 X134.934 Y131.08 E.01643
G1 X136.065 Y129.949 E.0492
G1 X136.065 Y129.415 E.01643
G1 X134.934 Y130.546 E.0492
G1 X134.934 Y130.012 E.01643
G1 X136.065 Y128.881 E.0492
G1 X136.065 Y128.347 E.01643
G1 X134.934 Y129.478 E.0492
G1 X134.934 Y128.944 E.01643
G1 X136.065 Y127.813 E.0492
G1 X136.065 Y127.279 E.01643
G1 X134.934 Y128.41 E.0492
G1 X134.935 Y127.876 E.01643
G1 X136.065 Y126.745 E.0492
G1 X136.065 Y126.211 E.01643
G1 X134.935 Y127.342 E.0492
G1 X134.935 Y126.808 E.01643
G1 X136.065 Y125.677 E.0492
G1 X136.065 Y125.143 E.01643
G1 X134.935 Y126.274 E.0492
G1 X134.935 Y125.74 E.01643
G1 X136.065 Y124.609 E.0492
G1 X136.065 Y124.075 E.01643
G1 X134.935 Y125.206 E.0492
G1 X134.935 Y124.672 E.01643
G1 X136.066 Y123.541 E.0492
G1 X136.066 Y123.008 E.01643
G1 X134.935 Y124.138 E.0492
G1 X134.935 Y123.604 E.01643
G1 X136.066 Y122.474 E.0492
G1 X136.066 Y121.94 E.01643
G1 X134.935 Y123.07 E.0492
G1 X134.935 Y122.536 E.01643
G1 X136.066 Y121.406 E.0492
G1 X136.066 Y120.872 E.01643
G1 X134.935 Y122.002 E.0492
G1 X134.935 Y121.468 E.01643
G1 X136.066 Y120.338 E.0492
G1 X136.066 Y119.804 E.01643
G1 X134.935 Y120.934 E.0492
G1 X134.935 Y120.4 E.01643
G1 X136.066 Y119.27 E.0492
G3 X136.091 Y118.711 I2.118 J-.186 E.01726
G1 X134.766 Y120.036 E.05766
; WIPE_START
G1 X136.091 Y118.711 E-.7122
G1 X136.074 Y118.835 E-.04781
; WIPE_END
G1 E-.04 F1800
G1 X132.742 Y117.254 Z.8 F30000
G1 Z.4
G1 E.8 F1800
G1 F15000
G1 X157.065 Y92.931 E1.05828
G1 X157.065 Y93.465 E.01643
G1 X133.415 Y117.115 E1.02902
G3 X133.815 Y117.249 I-.13 J1.057 E.01308
G1 X157.065 Y93.999 E1.01159
G1 X157.065 Y94.533 E.01643
G1 X134.15 Y117.448 E.99701
G1 X134.43 Y117.702 E.01163
G1 X157.065 Y95.067 E.98483
G1 X157.065 Y95.601 E.01643
G1 X134.657 Y118.008 E.97494
G1 X134.702 Y118.073 E.00242
G1 X134.828 Y118.372 E.00998
G1 X157.065 Y96.135 E.96754
G1 X157.065 Y96.669 E.01643
G1 X134.92 Y118.814 E.96354
G3 X134.935 Y119.332 I-2.511 J.336 E.01598
G1 X157.065 Y97.203 E.96285
G1 X157.065 Y97.737 E.01643
G1 X137.715 Y117.086 E.8419
G1 X138.145 Y117.068 E.01323
G1 X138.249 Y117.086 E.00326
G1 X157.065 Y98.271 E.81866
G1 X157.065 Y98.805 E.01643
G1 X138.676 Y117.194 E.80012
G3 X139.032 Y117.371 I-.261 J.971 E.01233
G1 X157.065 Y99.339 E.7846
G1 X157.065 Y99.873 E.01643
G1 X139.332 Y117.606 E.77156
G3 X139.579 Y117.893 I-.587 J.754 E.01173
G1 X157.065 Y100.407 E.76082
G1 X157.065 Y100.94 E.01643
G1 X139.77 Y118.235 E.7525
G3 X139.901 Y118.638 I-1.665 J.766 E.01306
G1 X157.065 Y101.474 E.74678
G1 X157.065 Y102.008 E.01643
G1 X139.935 Y119.138 E.7453
G1 X139.935 Y119.672 E.01643
G1 X157.065 Y102.542 E.7453
G1 X157.065 Y103.076 E.01643
G1 X139.935 Y120.206 E.74531
G1 X139.935 Y120.74 E.01643
G1 X157.065 Y103.61 E.74531
G1 X157.065 Y104.144 E.01643
G1 X139.935 Y121.274 E.74531
G1 X139.935 Y121.808 E.01643
G1 X157.065 Y104.678 E.74531
G1 X157.065 Y105.212 E.01643
G1 X139.935 Y122.342 E.74531
G1 X139.935 Y122.876 E.01643
G1 X157.065 Y105.746 E.74532
G1 X157.065 Y106.28 E.01643
G1 X139.935 Y123.41 E.74532
G1 X139.935 Y123.944 E.01643
G1 X157.065 Y106.814 E.74532
G1 X157.065 Y107.348 E.01643
G1 X139.935 Y124.478 E.74532
G1 X139.935 Y125.012 E.01643
G1 X157.065 Y107.882 E.74532
M73 P43 R12
G1 X157.065 Y108.416 E.01643
G1 X139.935 Y125.546 E.74533
G1 X139.935 Y126.08 E.01643
G1 X157.065 Y108.95 E.74533
G1 X157.065 Y109.484 E.01643
G1 X139.935 Y126.614 E.74533
G1 X139.935 Y127.148 E.01643
G1 X157.065 Y110.018 E.74533
G1 X157.065 Y110.552 E.01643
G1 X139.935 Y127.682 E.74534
G1 X139.935 Y128.216 E.01643
G1 X157.065 Y111.086 E.74534
G1 X157.065 Y111.619 E.01643
G1 X139.934 Y128.75 E.74534
G1 X139.934 Y129.284 E.01643
G1 X157.065 Y112.153 E.74534
G1 X157.065 Y112.687 E.01643
G1 X139.934 Y129.818 E.74534
G1 X139.934 Y130.352 E.01643
G1 X157.065 Y113.221 E.74535
G1 X157.065 Y113.755 E.01643
G1 X139.934 Y130.886 E.74535
G1 X139.934 Y131.42 E.01643
G1 X157.065 Y114.289 E.74535
G1 X157.065 Y114.823 E.01643
G1 X139.934 Y131.954 E.74535
G1 X139.934 Y132.488 E.01643
G1 X157.065 Y115.357 E.74535
G1 X157.065 Y115.891 E.01643
G1 X139.934 Y133.022 E.74536
G3 X139.803 Y133.687 I-1.563 J.037 E.02103
G1 X157.065 Y116.425 E.75106
G1 X157.065 Y116.959 E.01643
G1 X108.959 Y165.065 E2.09309
G1 X109.493 Y165.065 E.01643
G1 X157.065 Y117.493 E2.06985
G1 X157.065 Y118.027 E.01643
G1 X110.027 Y165.065 E2.04662
G1 X110.561 Y165.065 E.01643
G1 X157.065 Y118.561 E2.02339
G1 X157.065 Y119.095 E.01643
G1 X111.095 Y165.065 E2.00016
G1 X111.629 Y165.065 E.01643
G1 X157.065 Y119.629 E1.97693
G1 X157.065 Y120.163 E.01643
G1 X112.163 Y165.065 E1.95369
G1 X112.697 Y165.065 E.01643
G1 X157.065 Y120.697 E1.93046
G1 X157.065 Y121.231 E.01643
G1 X113.231 Y165.065 E1.90723
G1 X113.765 Y165.065 E.01643
G1 X157.065 Y121.765 E1.884
G1 X157.065 Y122.299 E.01643
G1 X114.299 Y165.065 E1.86076
G1 X114.832 Y165.065 E.01643
G1 X157.065 Y122.832 E1.83753
G1 X157.065 Y123.366 E.01643
G1 X115.366 Y165.065 E1.8143
G1 X115.9 Y165.065 E.01643
G1 X157.065 Y123.9 E1.79107
G1 X157.065 Y124.434 E.01643
G1 X116.434 Y165.065 E1.76783
G1 X116.968 Y165.065 E.01643
G1 X157.065 Y124.968 E1.7446
G1 X157.065 Y125.502 E.01643
G1 X117.502 Y165.065 E1.72137
G1 X118.036 Y165.065 E.01643
G1 X157.065 Y126.036 E1.69814
G1 X157.065 Y126.57 E.01643
G1 X118.57 Y165.065 E1.6749
G1 X119.104 Y165.065 E.01643
G1 X157.065 Y127.104 E1.65167
G1 X157.065 Y127.638 E.01643
G1 X119.638 Y165.065 E1.62844
G1 X120.172 Y165.065 E.01643
G1 X157.065 Y128.172 E1.60521
G1 X157.065 Y128.706 E.01643
G1 X120.706 Y165.065 E1.58198
G1 X121.24 Y165.065 E.01643
G1 X157.065 Y129.24 E1.55874
G1 X157.065 Y129.774 E.01643
G1 X121.774 Y165.065 E1.53551
G1 X122.308 Y165.065 E.01643
G1 X157.065 Y130.308 E1.51228
G1 X157.065 Y130.842 E.01643
G1 X122.842 Y165.065 E1.48905
G1 X123.376 Y165.065 E.01643
G1 X157.065 Y131.376 E1.46581
G1 X157.065 Y131.91 E.01643
G1 X123.91 Y165.065 E1.44258
G1 X124.444 Y165.065 E.01643
G1 X157.065 Y132.444 E1.41935
G1 X157.065 Y132.978 E.01643
G1 X124.978 Y165.065 E1.39612
G1 X125.512 Y165.065 E.01643
G1 X157.065 Y133.511 E1.37288
G1 X157.065 Y134.045 E.01643
G1 X126.045 Y165.065 E1.34965
G1 X126.579 Y165.065 E.01643
G1 X157.065 Y134.579 E1.32642
G1 X157.065 Y135.113 E.01643
G1 X127.113 Y165.065 E1.30319
G1 X127.647 Y165.065 E.01643
G1 X157.065 Y135.647 E1.27995
G1 X157.065 Y136.181 E.01643
G1 X128.181 Y165.065 E1.25672
G1 X128.715 Y165.065 E.01643
G1 X157.065 Y136.715 E1.23349
G1 X157.065 Y137.249 E.01643
G1 X129.249 Y165.065 E1.21026
G1 X129.783 Y165.065 E.01643
G1 X157.065 Y137.783 E1.18703
G1 X157.065 Y138.317 E.01643
G1 X130.317 Y165.065 E1.16379
G1 X130.851 Y165.065 E.01643
G1 X157.065 Y138.851 E1.14056
G1 X157.065 Y139.385 E.01643
G1 X131.385 Y165.065 E1.11733
G1 X131.919 Y165.065 E.01643
G1 X157.065 Y139.919 E1.0941
G1 X157.065 Y140.453 E.01643
G1 X132.453 Y165.065 E1.07086
M73 P44 R12
G1 X132.987 Y165.065 E.01643
G1 X157.065 Y140.987 E1.04763
G1 X157.065 Y141.521 E.01643
G1 X133.521 Y165.065 E1.0244
G1 X134.055 Y165.065 E.01643
G1 X157.065 Y142.055 E1.00117
G1 X157.065 Y142.589 E.01643
G1 X134.589 Y165.065 E.97793
G1 X135.123 Y165.065 E.01643
G1 X157.065 Y143.123 E.9547
G1 X157.065 Y143.657 E.01643
G1 X135.657 Y165.065 E.93147
G1 X136.191 Y165.065 E.01643
G1 X157.065 Y144.19 E.90824
G1 X157.065 Y144.724 E.01643
G1 X136.725 Y165.065 E.88501
G1 X137.258 Y165.065 E.01643
G1 X157.065 Y145.258 E.86177
G1 X157.065 Y145.792 E.01643
G1 X137.792 Y165.065 E.83854
G1 X138.326 Y165.065 E.01643
G1 X157.065 Y146.326 E.81531
G1 X157.065 Y146.86 E.01643
G1 X138.86 Y165.065 E.79208
G1 X139.394 Y165.065 E.01643
G1 X157.065 Y147.394 E.76884
G1 X157.065 Y147.928 E.01643
G1 X139.928 Y165.065 E.74561
G1 X140.462 Y165.065 E.01643
G1 X157.065 Y148.462 E.72238
G1 X157.065 Y148.996 E.01643
G1 X140.996 Y165.065 E.69915
G1 X141.53 Y165.065 E.01643
G1 X157.065 Y149.53 E.67591
G1 X157.065 Y150.064 E.01643
G1 X142.064 Y165.065 E.65268
G1 X142.598 Y165.065 E.01643
G1 X157.065 Y150.598 E.62945
G1 X157.065 Y151.132 E.01643
G1 X143.132 Y165.065 E.60622
G1 X143.666 Y165.065 E.01643
G1 X157.065 Y151.666 E.58298
G1 X157.065 Y152.2 E.01643
G1 X144.2 Y165.065 E.55975
G1 X144.734 Y165.065 E.01643
G1 X157.065 Y152.734 E.53652
G1 X157.065 Y153.268 E.01643
G1 X145.268 Y165.065 E.51329
G1 X145.802 Y165.065 E.01643
G1 X157.065 Y153.802 E.49005
G1 X157.065 Y154.336 E.01643
G1 X146.336 Y165.065 E.46682
G1 X146.87 Y165.065 E.01643
G1 X157.065 Y154.869 E.44359
G1 X157.065 Y155.403 E.01643
G1 X147.404 Y165.065 E.42036
G1 X147.938 Y165.065 E.01643
G1 X157.065 Y155.937 E.39713
G1 X157.065 Y156.471 E.01643
G1 X148.471 Y165.065 E.37389
G1 X149.005 Y165.065 E.01643
G1 X157.065 Y157.005 E.35066
G1 X157.065 Y157.539 E.01643
G1 X149.539 Y165.065 E.32743
G1 X150.073 Y165.065 E.01643
G1 X157.065 Y158.073 E.3042
G1 X157.065 Y158.607 E.01643
G1 X150.438 Y165.234 E.28835
; WIPE_START
G1 X151.852 Y163.82 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X154.62 Y165.594 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.116503
G1 F15000
G1 X154.509 Y165.549 E.00072
G1 X154.41 Y165.416 E.001
; WIPE_START
G1 X154.509 Y165.549 E-.44281
G1 X154.62 Y165.594 E-.31719
; WIPE_END
G1 E-.04 F1800
G1 X153.107 Y165.234 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42048
G1 F15000
G1 X153.503 Y164.839 E.01721
G1 X153.489 Y164.804 E.00116
G3 X153.397 Y164.411 I1.568 J-.576 E.01244
G1 X152.743 Y165.065 E.02843
G1 X152.209 Y165.065 E.01643
G1 X153.371 Y163.903 E.05055
G1 X153.371 Y163.797 E.00327
G1 X153.439 Y163.372 E.01323
G1 X153.477 Y163.263 E.00356
G1 X151.675 Y165.065 E.0784
G1 X151.141 Y165.065 E.01643
G1 X157.065 Y159.141 E.25773
G1 X157.065 Y159.675 E.01643
G1 X155.257 Y161.483 E.07865
G3 X155.909 Y161.364 I.662 J1.794 E.02049
G1 X157.065 Y160.209 E.05027
G1 X157.065 Y160.743 E.01643
G1 X156.412 Y161.396 E.02841
G1 X156.839 Y161.502 E.01355
G1 X157.234 Y161.107 E.01719
; WIPE_START
G1 X156.839 Y161.502 E-.21233
G1 X156.412 Y161.396 E-.16739
G1 X157.065 Y160.743 E-.35085
G1 X157.065 Y160.666 E-.02942
; WIPE_END
G1 E-.04 F1800
G1 X156.814 Y153.037 Z.8 F30000
G1 X154.621 Y86.407 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.103192
G1 F15000
G1 X154.544 Y86.437 E.00041
G2 X154.483 Y86.505 I.032 J.089 E.00047
; WIPE_START
G1 X154.544 Y86.437 E-.39913
G1 X154.621 Y86.407 E-.36087
; WIPE_END
G1 E-.04 F1800
G1 X147.013 Y87.018 Z.8 F30000
G1 X98.766 Y90.894 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42048
G1 F15000
G1 X99.161 Y90.498 E.01722
G1 X99.589 Y90.604 E.01356
G1 X98.935 Y91.258 E.02845
G1 X98.935 Y91.792 E.01643
G1 X100.093 Y90.635 E.05036
G2 X100.745 Y90.517 I-.003 J-1.877 E.02049
G1 X98.766 Y92.496 E.0861
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X100.18 Y91.082 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 3/25
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z.8 I-.999 J.695 P1  F30000
G1 X129.559 Y133.352 Z.8
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X129.55 Y133.402 E.00169
G3 X126.398 Y133.015 I-1.549 J-.41 E.1525
G1 X126.399 Y118.92 E.46756
G3 X127.8 Y117.41 I1.607 J.086 E.07417
G3 X129.602 Y118.985 I.196 J1.594 E.08957
G1 X129.601 Y133.08 E.46756
G1 X129.568 Y133.293 E.00714
M204 S250
G1 X129.173 Y133.294 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X129.171 Y133.301 E.00024
G3 X126.79 Y133.005 I-1.171 J-.307 E.10695
G1 X126.791 Y118.94 E.4322
G3 X127.849 Y117.799 I1.213 J.065 E.05188
G3 X129.21 Y118.995 I.148 J1.204 E.06283
G1 X129.209 Y133.06 E.4322
G1 X129.182 Y133.234 E.0054
; WIPE_START
M204 S10000
G1 X129.171 Y133.301 E-.02569
G1 X129.116 Y133.468 E-.06672
G1 X129 Y133.682 E-.09259
G1 X128.845 Y133.866 E-.09156
G1 X128.654 Y134.018 E-.0926
G1 X128.5 Y134.102 E-.06672
G1 X128.269 Y134.18 E-.09256
G1 X128.03 Y134.21 E-.09165
G1 X127.79 Y134.192 E-.09154
G1 X127.667 Y134.157 E-.04838
; WIPE_END
G1 E-.04 F1800
G1 X131.659 Y133.872 Z1 F30000
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X131.526 Y133.621 E.00942
G3 X131.398 Y133.015 I1.474 J-.629 E.02068
G1 X131.399 Y118.92 E.46756
G3 X132.8 Y117.41 I1.607 J.086 E.07417
G3 X134.602 Y118.985 I.196 J1.594 E.08957
G1 X134.601 Y133.08 E.46756
G3 X131.694 Y133.921 I-1.6 J-.088 E.13125
M204 S250
G1 X132.003 Y133.68 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X131.79 Y133.005 I.997 J-.686 E.02205
G1 X131.791 Y118.94 E.4322
G3 X132.849 Y117.799 I1.213 J.065 E.05188
G3 X134.21 Y118.995 I.148 J1.204 E.06283
G1 X134.209 Y133.06 E.4322
G3 X132.038 Y133.728 I-1.208 J-.066 E.09054
; WIPE_START
M204 S10000
G1 X131.885 Y133.47 E-.11416
G1 X131.814 Y133.24 E-.09159
G1 X131.79 Y133.005 E-.08952
G1 X131.79 Y131.782 E-.46473
; WIPE_END
G1 E-.04 F1800
G1 X134.88 Y124.803 Z1 F30000
G1 X138.154 Y117.408 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X138.434 Y117.458 E.00942
G3 X139.602 Y118.985 I-.437 J1.545 E.06837
G1 X139.601 Y133.08 E.46756
G3 X136.398 Y133.015 I-1.6 J-.088 E.16335
G1 X136.399 Y118.92 E.46756
G3 X137.8 Y117.41 I1.607 J.086 E.07417
G3 X138.095 Y117.401 I.196 J1.594 E.00978
M204 S250
G1 X138.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X139.21 Y118.995 I-.093 J1.209 E.05542
G1 X139.209 Y133.06 E.4322
G3 X136.79 Y133.005 I-1.208 J-.066 E.11444
G1 X136.791 Y118.94 E.4322
G3 X137.849 Y117.799 I1.213 J.065 E.05188
G3 X138.03 Y117.791 I.148 J1.204 E.00558
; WIPE_START
M204 S10000
G1 X138.328 Y117.835 E-.11416
G1 X138.552 Y117.923 E-.09158
G1 X138.755 Y118.054 E-.09168
G1 X138.927 Y118.222 E-.09158
G1 X139.063 Y118.421 E-.09145
G1 X139.156 Y118.643 E-.09168
G1 X139.21 Y118.995 E-.13503
G1 X139.21 Y119.134 E-.05283
; WIPE_END
G1 E-.04 F1800
G1 X133.733 Y124.449 Z1 F30000
G1 X124.56 Y133.352 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X124.55 Y133.402 E.0017
G3 X121.398 Y133.015 I-1.549 J-.41 E.1525
G1 X121.399 Y118.92 E.46756
G3 X122.8 Y117.41 I1.607 J.086 E.07417
G3 X124.602 Y118.985 I.196 J1.594 E.08957
G1 X124.601 Y133.08 E.46756
G1 X124.569 Y133.293 E.00714
M204 S250
G1 X124.173 Y133.293 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X124.171 Y133.301 E.00024
G3 X121.79 Y133.005 I-1.171 J-.307 E.10695
G1 X121.791 Y118.94 E.4322
G3 X122.849 Y117.799 I1.213 J.065 E.05188
G3 X124.21 Y118.995 I.148 J1.204 E.06283
G1 X124.209 Y133.06 E.4322
G1 X124.182 Y133.234 E.0054
; WIPE_START
M204 S10000
G1 X124.171 Y133.301 E-.02574
G1 X124.116 Y133.468 E-.06672
G1 X124 Y133.682 E-.09259
G1 X123.845 Y133.866 E-.09156
G1 X123.654 Y134.018 E-.0926
G1 X123.5 Y134.102 E-.06672
G1 X123.269 Y134.18 E-.09256
G1 X123.03 Y134.21 E-.09165
G1 X122.79 Y134.192 E-.09154
G1 X122.667 Y134.157 E-.04833
; WIPE_END
G1 E-.04 F1800
G1 X120.682 Y126.788 Z1 F30000
G1 X118.154 Y117.408 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.434 Y117.458 E.00942
G3 X119.602 Y118.985 I-.437 J1.545 E.06837
G1 X119.601 Y133.08 E.46756
G3 X116.398 Y133.015 I-1.6 J-.088 E.16335
G1 X116.399 Y118.92 E.46756
G3 X117.8 Y117.41 I1.607 J.086 E.07417
G3 X118.095 Y117.401 I.196 J1.594 E.00978
M204 S250
G1 X118.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X119.21 Y118.995 I-.093 J1.209 E.05542
G1 X119.209 Y133.06 E.4322
G3 X116.79 Y133.005 I-1.208 J-.066 E.11444
G1 X116.791 Y118.94 E.4322
G3 X117.849 Y117.799 I1.213 J.065 E.05188
G3 X118.031 Y117.791 I.148 J1.204 E.00558
; WIPE_START
M204 S10000
G1 X118.328 Y117.835 E-.11416
G1 X118.552 Y117.923 E-.09158
G1 X118.755 Y118.054 E-.09168
G1 X118.927 Y118.222 E-.09155
G1 X119.063 Y118.421 E-.09148
G1 X119.156 Y118.643 E-.09168
G1 X119.21 Y118.995 E-.13503
G1 X119.21 Y119.134 E-.05284
; WIPE_END
G1 E-.04 F1800
G1 X115.33 Y112.561 Z1 F30000
G1 X101.727 Y89.516 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X101.981 Y89.168 E.0143
G2 X102.061 Y86.972 I-1.988 J-1.171 E.07594
G1 X101.852 Y86.602 E.01409
G1 X154.162 Y86.603 E1.7352
G2 X157.398 Y89.838 I1.852 J1.383 E.21884
G1 X157.398 Y162.163 E2.39917
G2 X153.941 Y165.032 I-1.387 J1.845 E.20485
G1 X154.148 Y165.398 E.01394
G1 X101.838 Y165.398 E1.73522
M73 P45 R12
G2 X98.602 Y162.154 I-1.854 J-1.386 E.21902
G1 X98.602 Y89.838 E2.39887
G2 X101.688 Y89.562 I1.391 J-1.841 E.11269
M204 S250
G1 X101.639 Y88.971 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X101.731 Y88.806 E.00579
G2 X100.706 Y86.226 I-1.73 J-.806 E.09552
G3 X101.003 Y86.21 I.327 J3.299 E.00914
G1 X155.034 Y86.211 E1.66022
G3 X155.295 Y86.226 I-.053 J3.145 E.00803
G2 X157.774 Y88.704 I.709 J1.77 E.23143
G3 X157.79 Y89.003 I-3.242 J.327 E.0092
G1 X157.79 Y162.997 E2.27364
G3 X157.774 Y163.295 I-3.288 J-.029 E.00916
G2 X155.295 Y165.774 I-1.773 J.706 E.23196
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
G3 X154.997 Y165.79 I-.327 J-3.268 E.00916
G1 X101.003 Y165.79 E1.6591
G3 X100.705 Y165.774 I.029 J-3.276 E.00917
G2 X98.226 Y163.294 I-.708 J-1.772 E.23168
G3 X98.21 Y162.997 I3.3 J-.327 E.00912
G1 X98.21 Y89.003 E2.27364
G3 X98.226 Y88.704 I3.268 J.029 E.00921
G2 X101.59 Y89.058 I1.774 J-.704 E.12768
G1 X101.61 Y89.023 E.00123
; WIPE_START
M204 S10000
G1 X101.731 Y88.806 E-.09437
G1 X101.802 Y88.633 E-.07137
G1 X101.877 Y88.356 E-.10867
G1 X101.905 Y88.14 E-.083
G1 X101.906 Y87.877 E-.09997
G1 X101.885 Y87.69 E-.07149
G1 X101.817 Y87.412 E-.10862
G1 X101.71 Y87.148 E-.10853
G1 X101.691 Y87.116 E-.01397
; WIPE_END
G1 E-.04 F1800
G1 X101.591 Y86.585 Z1 F30000
G1 Z.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.116524
G1 F15000
G1 X101.491 Y86.451 E.00101
G1 X101.38 Y86.406 E.00072
; WIPE_START
G1 X101.491 Y86.451 E-.31611
G1 X101.591 Y86.585 E-.44389
; WIPE_END
G1 E-.04 F1800
G1 X109.223 Y86.688 Z1 F30000
G1 X153.645 Y87.286 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42058
G1 F15000
G1 X153.295 Y86.936 E.01523
G1 X152.761 Y86.936 E.01644
G1 X153.408 Y87.584 E.02818
G2 X153.37 Y88.08 I1.441 J.36 E.01538
G1 X152.227 Y86.936 E.04977
G1 X151.693 Y86.936 E.01644
G1 X153.743 Y88.987 E.08924
; WIPE_START
G1 X152.329 Y87.572 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X157.234 Y90.876 Z1 F30000
G1 Z.6
G1 E.8 F1800
G1 F15000
G1 X156.845 Y90.487 E.01693
G3 X156.416 Y90.592 I-.476 J-1.017 E.01368
G1 X157.065 Y91.24 E.02822
G1 X157.065 Y91.774 E.01644
G1 X155.919 Y90.629 E.04985
G3 X155.29 Y90.533 I.104 J-2.814 E.01963
G1 X157.065 Y92.308 E.07724
G1 X157.065 Y92.842 E.01644
G1 X151.159 Y86.936 E.25704
G1 X150.624 Y86.936 E.01644
G1 X157.065 Y93.376 E.28029
G1 X157.065 Y93.91 E.01644
G1 X150.09 Y86.936 E.30353
G1 X149.556 Y86.936 E.01644
G1 X157.065 Y94.444 E.32678
G1 X157.065 Y94.979 E.01644
G1 X149.022 Y86.936 E.35002
G1 X148.488 Y86.936 E.01644
G1 X157.065 Y95.513 E.37327
G1 X157.065 Y96.047 E.01644
G1 X147.954 Y86.936 E.39651
G1 X147.42 Y86.936 E.01644
G1 X157.065 Y96.581 E.41976
G1 X157.065 Y97.115 E.01644
G1 X146.886 Y86.936 E.443
G1 X146.352 Y86.936 E.01644
G1 X157.065 Y97.649 E.46625
G1 X157.065 Y98.183 E.01644
G1 X145.818 Y86.936 E.48949
G1 X145.283 Y86.936 E.01644
G1 X157.065 Y98.717 E.51274
G1 X157.065 Y99.251 E.01644
G1 X144.749 Y86.936 E.53598
G1 X144.215 Y86.936 E.01644
G1 X157.065 Y99.785 E.55923
G1 X157.065 Y100.319 E.01644
G1 X143.681 Y86.936 E.58247
G1 X143.147 Y86.936 E.01644
G1 X157.065 Y100.854 E.60572
G1 X157.065 Y101.388 E.01644
G1 X142.613 Y86.936 E.62896
G1 X142.079 Y86.936 E.01644
G1 X157.065 Y101.922 E.65221
G1 X157.065 Y102.456 E.01644
G1 X141.545 Y86.936 E.67545
G1 X141.011 Y86.936 E.01644
G1 X157.065 Y102.99 E.6987
G1 X157.065 Y103.524 E.01644
G1 X140.477 Y86.936 E.72194
G1 X139.942 Y86.936 E.01644
G1 X157.065 Y104.058 E.74519
G1 X157.065 Y104.592 E.01644
G1 X139.408 Y86.936 E.76843
G1 X138.874 Y86.936 E.01644
G1 X157.065 Y105.126 E.79168
G1 X157.065 Y105.66 E.01644
G1 X138.34 Y86.936 E.81492
G1 X137.806 Y86.936 E.01644
G1 X157.065 Y106.194 E.83817
G1 X157.065 Y106.729 E.01644
G1 X137.272 Y86.936 E.86141
G1 X136.738 Y86.936 E.01644
G1 X157.065 Y107.263 E.88466
G1 X157.065 Y107.797 E.01644
G1 X136.204 Y86.936 E.9079
G1 X135.67 Y86.936 E.01644
G1 X157.065 Y108.331 E.93115
G1 X157.065 Y108.865 E.01644
G1 X135.136 Y86.936 E.95439
G1 X134.601 Y86.936 E.01644
G1 X157.065 Y109.399 E.97764
G1 X157.065 Y109.933 E.01644
G1 X134.067 Y86.936 E1.00088
G1 X133.533 Y86.936 E.01644
G1 X157.065 Y110.467 E1.02413
G1 X157.065 Y111.001 E.01644
G1 X132.999 Y86.936 E1.04737
G1 X132.465 Y86.936 E.01644
G1 X157.065 Y111.535 E1.07062
G1 X157.065 Y112.07 E.01644
G1 X131.931 Y86.936 E1.09386
G1 X131.397 Y86.936 E.01644
G1 X157.065 Y112.604 E1.11711
G1 X157.065 Y113.138 E.01644
G1 X130.863 Y86.936 E1.14035
G1 X130.329 Y86.936 E.01644
G1 X157.065 Y113.672 E1.1636
G1 X157.065 Y114.206 E.01644
G1 X129.795 Y86.936 E1.18684
G1 X129.26 Y86.936 E.01644
G1 X157.065 Y114.74 E1.21009
G1 X157.065 Y115.274 E.01644
G1 X128.726 Y86.936 E1.23333
G1 X128.192 Y86.936 E.01644
G1 X157.065 Y115.808 E1.25658
G1 X157.065 Y116.342 E.01644
G1 X127.658 Y86.936 E1.27982
G1 X127.124 Y86.936 E.01644
G1 X157.065 Y116.876 E1.30307
G1 X157.065 Y117.41 E.01644
G1 X126.59 Y86.936 E1.32631
G1 X126.056 Y86.936 E.01644
G1 X157.065 Y117.945 E1.34956
G1 X157.065 Y118.479 E.01644
G1 X125.522 Y86.936 E1.3728
G1 X124.988 Y86.936 E.01644
G1 X157.065 Y119.013 E1.39605
G1 X157.065 Y119.547 E.01644
G1 X124.454 Y86.936 E1.41929
G1 X123.919 Y86.936 E.01644
G1 X157.065 Y120.081 E1.44254
G1 X157.065 Y120.615 E.01644
G1 X123.385 Y86.936 E1.46578
G1 X122.851 Y86.936 E.01644
G1 X157.065 Y121.149 E1.48903
G1 X157.065 Y121.683 E.01644
G1 X122.317 Y86.936 E1.51227
G1 X121.783 Y86.936 E.01644
G1 X157.065 Y122.217 E1.53552
G1 X157.065 Y122.751 E.01644
G1 X121.249 Y86.936 E1.55876
G1 X120.715 Y86.936 E.01644
G1 X157.065 Y123.285 E1.58201
G1 X157.065 Y123.82 E.01644
G1 X120.181 Y86.936 E1.60525
G1 X119.647 Y86.936 E.01644
G1 X157.065 Y124.354 E1.6285
G1 X157.065 Y124.888 E.01644
G1 X119.113 Y86.936 E1.65174
G1 X118.578 Y86.936 E.01644
G1 X157.065 Y125.422 E1.67499
G1 X157.065 Y125.956 E.01644
G1 X118.044 Y86.936 E1.69823
G1 X117.51 Y86.936 E.01644
G1 X157.065 Y126.49 E1.72148
G1 X157.065 Y127.024 E.01644
G1 X116.976 Y86.936 E1.74472
G1 X116.442 Y86.936 E.01644
G1 X157.065 Y127.558 E1.76797
G1 X157.065 Y128.092 E.01644
G1 X115.908 Y86.936 E1.79121
G1 X115.374 Y86.936 E.01644
G1 X157.065 Y128.626 E1.81446
G1 X157.065 Y129.16 E.01644
G1 X114.84 Y86.936 E1.8377
G1 X114.306 Y86.936 E.01644
G1 X157.065 Y129.695 E1.86095
G1 X157.065 Y130.229 E.01644
G1 X113.772 Y86.936 E1.88419
G1 X113.237 Y86.936 E.01644
G1 X157.065 Y130.763 E1.90744
G1 X157.065 Y131.297 E.01644
G1 X112.703 Y86.936 E1.93068
G1 X112.169 Y86.935 E.01644
G1 X157.065 Y131.831 E1.95393
G1 X157.065 Y132.365 E.01644
G1 X111.635 Y86.935 E1.97717
G1 X111.101 Y86.935 E.01644
G1 X157.065 Y132.899 E2.00042
G1 X157.065 Y133.433 E.01644
G1 X110.567 Y86.935 E2.02366
G1 X110.033 Y86.935 E.01644
G1 X157.065 Y133.967 E2.04691
G1 X157.065 Y134.501 E.01644
G1 X109.499 Y86.935 E2.07015
G1 X108.965 Y86.935 E.01644
G1 X157.065 Y135.035 E2.0934
G1 X157.065 Y135.57 E.01644
G1 X108.431 Y86.935 E2.11664
G1 X107.896 Y86.935 E.01644
G1 X138.032 Y117.071 E1.31153
G2 X137.552 Y117.125 I-.106 J1.214 E.01496
G1 X107.362 Y86.935 E1.31389
M73 P46 R12
G1 X106.828 Y86.935 E.01644
G1 X137.157 Y117.265 E1.31998
G2 X136.823 Y117.465 I.403 J1.053 E.01204
G1 X106.294 Y86.935 E1.32868
G1 X105.76 Y86.935 E.01644
G1 X136.548 Y117.723 E1.33993
G1 X136.325 Y118.034 E.01178
G1 X105.226 Y86.935 E1.35347
G1 X104.692 Y86.935 E.01644
G1 X136.162 Y118.405 E1.36962
G2 X136.071 Y118.849 I1.435 J.523 E.01399
G1 X104.158 Y86.935 E1.38894
G1 X103.624 Y86.935 E.01644
G1 X136.066 Y119.378 E1.41194
G1 X136.066 Y119.912 E.01643
G1 X134.914 Y118.76 E.05013
G3 X134.935 Y119.315 I-2.693 J.381 E.01713
G1 X136.066 Y120.446 E.0492
G1 X136.066 Y120.98 E.01644
G1 X134.935 Y119.849 E.0492
G1 X134.935 Y120.383 E.01643
G1 X136.066 Y121.514 E.0492
G1 X136.066 Y122.048 E.01643
G1 X134.935 Y120.917 E.0492
G1 X134.935 Y121.451 E.01643
G1 X136.066 Y122.582 E.0492
G1 X136.066 Y123.116 E.01643
G1 X134.935 Y121.985 E.0492
G1 X134.935 Y122.519 E.01643
G1 X136.065 Y123.65 E.0492
G1 X136.065 Y124.184 E.01644
G1 X134.935 Y123.054 E.0492
G1 X134.935 Y123.588 E.01643
G1 X136.065 Y124.718 E.0492
G1 X136.065 Y125.252 E.01643
G1 X134.935 Y124.122 E.0492
G1 X134.935 Y124.656 E.01644
G1 X136.065 Y125.786 E.0492
G1 X136.065 Y126.32 E.01644
G1 X134.935 Y125.19 E.0492
G1 X134.935 Y125.724 E.01644
G1 X136.065 Y126.854 E.0492
G1 X136.065 Y127.388 E.01644
G1 X134.935 Y126.258 E.0492
G1 X134.935 Y126.792 E.01643
G1 X136.065 Y127.922 E.0492
G1 X136.065 Y128.456 E.01644
G1 X134.935 Y127.326 E.0492
G1 X134.935 Y127.86 E.01644
G1 X136.065 Y128.99 E.0492
G1 X136.065 Y129.524 E.01643
G1 X134.934 Y128.394 E.0492
G1 X134.934 Y128.928 E.01643
G1 X136.065 Y130.058 E.0492
G1 X136.065 Y130.593 E.01644
G1 X134.934 Y129.462 E.0492
G1 X134.934 Y129.996 E.01644
G1 X136.065 Y131.127 E.0492
G1 X136.065 Y131.661 E.01643
G1 X134.934 Y130.53 E.0492
G1 X134.934 Y131.064 E.01644
G1 X136.065 Y132.195 E.0492
G1 X136.065 Y132.729 E.01643
G1 X134.934 Y131.598 E.0492
G1 X134.934 Y132.132 E.01643
G1 X136.319 Y133.518 E.06029
; WIPE_START
G1 X134.934 Y132.132 E-.74447
G1 X134.934 Y132.091 E-.01553
; WIPE_END
G1 E-.04 F1800
G1 X137.483 Y134.681 Z1 F30000
G1 Z.6
G1 E.8 F1800
G1 F15000
G1 X157.065 Y154.263 E.85222
G1 X157.065 Y153.729 E.01644
G1 X138.248 Y134.912 E.81893
G2 X138.677 Y134.806 I-.045 J-1.106 E.01367
G1 X157.065 Y153.195 E.80028
G1 X157.065 Y152.66 E.01644
G1 X139.039 Y134.635 E.78451
G1 X139.338 Y134.399 E.0117
G1 X157.065 Y152.126 E.77151
G1 X157.065 Y151.592 E.01644
G1 X139.584 Y134.112 E.76079
G1 X139.776 Y133.77 E.01207
G1 X157.065 Y151.058 E.75243
G1 X157.065 Y150.524 E.01644
G1 X139.896 Y133.356 E.74721
G2 X139.934 Y132.859 I-1.616 J-.373 E.01537
G1 X157.065 Y149.99 E.74555
G1 X157.065 Y149.456 E.01644
G1 X139.934 Y132.325 E.74555
G1 X139.934 Y131.791 E.01644
G1 X157.065 Y148.922 E.74555
G1 X157.065 Y148.388 E.01644
G1 X139.934 Y131.257 E.74555
G1 X139.934 Y130.723 E.01643
G1 X157.065 Y147.854 E.74554
G1 X157.065 Y147.32 E.01644
G1 X139.934 Y130.189 E.74554
G1 X139.934 Y129.655 E.01643
G1 X157.065 Y146.785 E.74554
G1 X157.065 Y146.251 E.01644
G1 X139.934 Y129.121 E.74554
G1 X139.934 Y128.587 E.01643
G1 X157.065 Y145.717 E.74554
G1 X157.065 Y145.183 E.01644
G1 X139.935 Y128.053 E.74553
G1 X139.935 Y127.519 E.01643
G1 X157.065 Y144.649 E.74553
G1 X157.065 Y144.115 E.01644
G1 X139.935 Y126.985 E.74553
G1 X139.935 Y126.451 E.01643
G1 X157.065 Y143.581 E.74553
G1 X157.065 Y143.047 E.01644
G1 X139.935 Y125.917 E.74553
G1 X139.935 Y125.383 E.01644
G1 X157.065 Y142.513 E.74552
G1 X157.065 Y141.979 E.01644
G1 X139.935 Y124.849 E.74552
G1 X139.935 Y124.315 E.01644
G1 X157.065 Y141.445 E.74552
G1 X157.065 Y140.91 E.01644
G1 X139.935 Y123.781 E.74552
G1 X139.935 Y123.247 E.01643
G1 X157.065 Y140.376 E.74551
G1 X157.065 Y139.842 E.01644
G1 X139.935 Y122.713 E.74551
G1 X139.935 Y122.179 E.01644
G1 X157.065 Y139.308 E.74551
G1 X157.065 Y138.774 E.01644
G1 X139.935 Y121.645 E.74551
G1 X139.935 Y121.11 E.01643
G1 X157.065 Y138.24 E.74551
G1 X157.065 Y137.706 E.01644
G1 X139.935 Y120.576 E.7455
G1 X139.935 Y120.042 E.01644
G1 X157.065 Y137.172 E.7455
G1 X157.065 Y136.638 E.01644
G1 X139.935 Y119.508 E.7455
G1 X139.935 Y118.974 E.01644
G1 X157.234 Y136.273 E.75288
G1 X127.948 Y134.759 F30000
G1 F15000
G1 X154.83 Y161.642 E1.16998
G1 X155.21 Y161.488 E.01261
G1 X128.566 Y134.844 E1.1596
G2 X128.943 Y134.687 I-.26 J-1.156 E.01264
G1 X155.651 Y161.395 E1.16237
G1 X155.76 Y161.374 E.00341
G1 X156.159 Y161.368 E.01227
G1 X129.255 Y134.465 E1.17087
G2 X129.517 Y134.192 I-.54 J-.779 E.0117
G1 X156.835 Y161.511 E1.18896
G1 X157.065 Y161.598 E.00754
G1 X157.065 Y161.206 E.01206
G1 X129.724 Y133.865 E1.18991
G2 X129.876 Y133.483 I-1.014 J-.626 E.01271
G1 X157.065 Y160.672 E1.18329
G1 X157.065 Y160.138 E.01644
G1 X129.934 Y133.007 E1.18077
G1 X129.934 Y132.473 E.01643
G1 X157.234 Y159.773 E1.18815
G1 X157.234 Y154.967 F30000
G1 F15000
G1 X134.934 Y132.666 E.97054
G1 X134.922 Y133.188 E.01605
G1 X157.065 Y155.331 E.96371
G1 X157.065 Y155.865 E.01644
G1 X134.828 Y133.628 E.96779
G3 X134.656 Y133.99 I-1.121 J-.309 E.0124
G1 X157.065 Y156.399 E.97526
G1 X157.065 Y156.933 E.01644
G1 X134.429 Y134.297 E.98516
G3 X134.148 Y134.55 I-.763 J-.564 E.01172
G1 X157.065 Y157.467 E.99738
G1 X157.065 Y158.001 E.01644
G1 X133.818 Y134.755 E1.01173
G1 X133.42 Y134.891 E.01295
G1 X157.065 Y158.536 E1.02907
G1 X157.065 Y159.07 E.01644
G1 X132.739 Y134.744 E1.0587
; WIPE_START
G1 X134.153 Y136.158 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X131.259 Y133.264 Z1 F30000
G1 Z.6
G1 E.8 F1800
M73 P47 R12
G1 F15000
G1 X129.934 Y131.939 E.05766
G1 X129.934 Y131.405 E.01644
G1 X131.065 Y132.536 E.0492
G1 X131.065 Y132.001 E.01643
G1 X129.934 Y130.871 E.0492
G1 X129.934 Y130.337 E.01644
G1 X131.065 Y131.467 E.0492
G1 X131.065 Y130.933 E.01644
G1 X129.934 Y129.803 E.0492
G1 X129.934 Y129.269 E.01643
G1 X131.065 Y130.399 E.0492
G1 X131.065 Y129.865 E.01643
G1 X129.934 Y128.735 E.0492
G1 X129.935 Y128.201 E.01643
G1 X131.065 Y129.331 E.0492
G1 X131.065 Y128.797 E.01644
G1 X129.935 Y127.667 E.0492
G1 X129.935 Y127.133 E.01644
G1 X131.065 Y128.263 E.0492
G1 X131.065 Y127.729 E.01644
G1 X129.935 Y126.599 E.0492
G1 X129.935 Y126.065 E.01643
G1 X131.065 Y127.195 E.0492
G1 X131.065 Y126.661 E.01644
G1 X129.935 Y125.531 E.0492
G1 X129.935 Y124.997 E.01643
G1 X131.065 Y126.127 E.0492
G1 X131.065 Y125.593 E.01643
G1 X129.935 Y124.462 E.0492
G1 X129.935 Y123.928 E.01644
G1 X131.065 Y125.059 E.0492
G1 X131.065 Y124.525 E.01643
G1 X129.935 Y123.394 E.0492
G1 X129.935 Y122.86 E.01643
G1 X131.065 Y123.991 E.0492
G1 X131.066 Y123.457 E.01643
G1 X129.935 Y122.326 E.0492
G1 X129.935 Y121.792 E.01643
G1 X131.066 Y122.923 E.0492
G1 X131.066 Y122.389 E.01643
G1 X129.935 Y121.258 E.0492
G1 X129.935 Y120.724 E.01643
G1 X131.066 Y121.855 E.0492
G1 X131.066 Y121.321 E.01644
G1 X129.935 Y120.19 E.0492
G1 X129.935 Y119.656 E.01643
G1 X131.066 Y120.787 E.0492
G1 X131.066 Y120.253 E.01644
G1 X129.935 Y119.122 E.0492
G2 X129.876 Y118.528 I-2.942 J-.004 E.01839
G1 X131.236 Y119.888 E.05918
; WIPE_START
G1 X129.876 Y118.528 E-.73076
G1 X129.886 Y118.605 E-.02924
; WIPE_END
G1 E-.04 F1800
G1 X133.448 Y117.293 Z1 F30000
G1 Z.6
G1 E.8 F1800
G1 F15000
G1 X103.09 Y86.935 E1.32123
G1 X102.555 Y86.935 E.01644
G1 X132.709 Y117.089 E1.31233
G1 X132.383 Y117.163 E.0103
G1 X132.291 Y117.205 E.00311
G1 X102.576 Y87.49 E1.29322
G3 X102.63 Y88.078 I-1.71 J.451 E.01823
G1 X131.938 Y117.386 E1.27557
G2 X131.646 Y117.628 I.531 J.942 E.01174
G1 X102.574 Y88.557 E1.26522
G3 X102.447 Y88.963 I-1.717 J-.316 E.01314
G1 X131.403 Y117.919 E1.26023
G2 X131.214 Y118.264 I.871 J.704 E.01216
G1 X102.272 Y89.323 E1.25957
G3 X102.055 Y89.64 I-1.155 J-.558 E.01187
G1 X131.093 Y118.677 E1.26375
G2 X131.066 Y119.184 I2.394 J.381 E.01566
G1 X101.803 Y89.921 E1.27358
G3 X101.507 Y90.159 I-1.118 J-1.087 E.01172
G1 X128.473 Y117.126 E1.17362
G2 X127.887 Y117.074 I-.42 J1.422 E.01821
G1 X101.166 Y90.352 E1.16297
G3 X100.784 Y90.505 I-.569 J-.868 E.01273
G1 X127.431 Y117.152 E1.15972
G1 X127.056 Y117.311 E.01255
G1 X100.351 Y90.606 E1.16221
G3 X99.83 Y90.619 I-.297 J-1.466 E.01612
G1 X126.743 Y117.532 E1.1713
G1 X126.481 Y117.805 E.01162
G1 X99.182 Y90.506 E1.1881
G1 X98.935 Y90.406 E.0082
G1 X98.935 Y90.792 E.01191
G1 X126.273 Y118.131 E1.1898
G2 X126.132 Y118.523 I1.048 J.6 E.0129
G1 X98.935 Y91.327 E1.18363
G1 X98.935 Y91.861 E.01644
G1 X126.066 Y118.991 E1.18077
G1 X126.066 Y119.525 E.01643
G1 X98.935 Y92.395 E1.18077
G1 X98.935 Y92.929 E.01644
G1 X123.076 Y117.069 E1.05064
G2 X122.589 Y117.116 I-.128 J1.229 E.01517
G1 X98.935 Y93.463 E1.02943
G1 X98.935 Y93.997 E.01644
G1 X122.189 Y117.251 E1.01203
G2 X121.85 Y117.446 I.389 J1.063 E.01209
G1 X98.935 Y94.531 E.9973
G1 X98.935 Y95.065 E.01644
G1 X121.571 Y117.701 E.98513
G1 X121.516 Y117.754 E.00237
G1 X121.343 Y118.007 E.00941
G1 X98.935 Y95.599 E.97523
G1 X98.935 Y96.133 E.01644
G1 X121.171 Y118.369 E.96773
G2 X121.076 Y118.808 I1.416 J.537 E.01387
G1 X98.935 Y96.668 E.96358
G1 X98.935 Y97.202 E.01644
G1 X121.066 Y119.332 E.96316
G1 X121.066 Y119.866 E.01643
G1 X119.909 Y118.709 E.05036
G3 X119.935 Y119.27 I-2.717 J.409 E.0173
G1 X121.066 Y120.4 E.0492
G1 X121.066 Y120.934 E.01644
G1 X119.935 Y119.804 E.0492
G1 X119.935 Y120.338 E.01643
G1 X121.066 Y121.468 E.0492
G1 X121.066 Y122.002 E.01644
G1 X119.935 Y120.872 E.0492
G1 X119.935 Y121.406 E.01644
G1 X121.066 Y122.536 E.0492
G1 X121.066 Y123.07 E.01644
G1 X119.935 Y121.94 E.0492
G1 X119.935 Y122.474 E.01643
G1 X121.065 Y123.605 E.0492
G1 X121.065 Y124.139 E.01643
G1 X119.935 Y123.008 E.0492
G1 X119.935 Y123.542 E.01643
G1 X121.065 Y124.673 E.0492
G1 X121.065 Y125.207 E.01643
G1 X119.935 Y124.076 E.0492
G1 X119.935 Y124.61 E.01644
G1 X121.065 Y125.741 E.0492
G1 X121.065 Y126.275 E.01644
M73 P47 R11
G1 X119.935 Y125.144 E.0492
G1 X119.935 Y125.678 E.01643
G1 X121.065 Y126.809 E.0492
G1 X121.065 Y127.343 E.01643
G1 X119.935 Y126.212 E.0492
G1 X119.935 Y126.746 E.01643
G1 X121.065 Y127.877 E.0492
G1 X121.065 Y128.411 E.01643
G1 X119.935 Y127.28 E.0492
G1 X119.935 Y127.814 E.01643
G1 X121.065 Y128.945 E.0492
G1 X121.065 Y129.479 E.01643
G1 X119.935 Y128.349 E.0492
G1 X119.934 Y128.883 E.01644
G1 X121.065 Y130.013 E.0492
G1 X121.065 Y130.547 E.01643
G1 X119.934 Y129.417 E.0492
G1 X119.934 Y129.951 E.01643
G1 X121.065 Y131.081 E.0492
G1 X121.065 Y131.615 E.01644
G1 X119.934 Y130.485 E.0492
G1 X119.934 Y131.019 E.01643
G1 X121.065 Y132.149 E.0492
G1 X121.065 Y132.683 E.01644
G1 X119.934 Y131.553 E.0492
G1 X119.934 Y132.087 E.01644
G1 X121.299 Y133.452 E.05941
; WIPE_START
G1 X119.934 Y132.087 E-.73357
G1 X119.934 Y132.017 E-.02643
; WIPE_END
G1 E-.04 F1800
G1 X122.546 Y134.699 Z1 F30000
G1 Z.6
G1 E.8 F1800
G1 F15000
G1 X152.912 Y165.065 E1.32156
G1 X153.446 Y165.065 E.01644
G1 X123.288 Y134.907 E1.31251
G2 X123.711 Y134.795 I-.064 J-1.093 E.01353
G1 X153.423 Y164.508 E1.29315
G3 X153.37 Y163.921 I1.711 J-.45 E.01822
G1 X124.066 Y134.616 E1.2754
G1 X124.361 Y134.377 E.01169
G1 X153.43 Y163.446 E1.26511
G3 X153.555 Y163.037 I1.189 J.142 E.01322
G1 X124.604 Y134.086 E1.26001
G1 X124.791 Y133.739 E.01214
G1 X153.728 Y162.676 E1.25941
G3 X153.946 Y162.36 I1.086 J.518 E.01186
G1 X124.902 Y133.316 E1.26406
G2 X124.934 Y132.814 I-1.638 J-.357 E.01554
G1 X154.202 Y162.082 E1.27379
G3 X154.499 Y161.845 I.858 J.767 E.01175
G1 X127.523 Y134.869 E1.17403
G3 X126.129 Y133.474 I.433 J-1.827 E.06389
G1 X124.934 Y132.28 E.05199
G1 X124.934 Y131.746 E.01643
G1 X126.065 Y132.876 E.0492
G1 X126.065 Y132.342 E.01643
G1 X124.934 Y131.212 E.0492
G1 X124.934 Y130.678 E.01644
G1 X126.065 Y131.808 E.0492
G1 X126.065 Y131.274 E.01643
G1 X124.934 Y130.144 E.0492
G1 X124.934 Y129.61 E.01644
G1 X126.065 Y130.74 E.0492
G1 X126.065 Y130.206 E.01643
G1 X124.934 Y129.076 E.0492
G1 X124.934 Y128.542 E.01644
G1 X126.065 Y129.672 E.0492
G1 X126.065 Y129.138 E.01643
G1 X124.935 Y128.008 E.0492
G1 X124.935 Y127.474 E.01643
G1 X126.065 Y128.604 E.0492
G1 X126.065 Y128.07 E.01644
G1 X124.935 Y126.94 E.0492
G1 X124.935 Y126.405 E.01644
G1 X126.065 Y127.536 E.0492
G1 X126.065 Y127.002 E.01643
G1 X124.935 Y125.871 E.0492
G1 X124.935 Y125.337 E.01643
G1 X126.065 Y126.468 E.0492
G1 X126.065 Y125.934 E.01644
G1 X124.935 Y124.803 E.0492
G1 X124.935 Y124.269 E.01644
G1 X126.065 Y125.4 E.0492
G1 X126.065 Y124.866 E.01643
G1 X124.935 Y123.735 E.0492
G1 X124.935 Y123.201 E.01644
G1 X126.065 Y124.332 E.0492
G1 X126.065 Y123.798 E.01644
G1 X124.935 Y122.667 E.0492
G1 X124.935 Y122.133 E.01643
G1 X126.066 Y123.264 E.0492
G1 X126.066 Y122.73 E.01643
G1 X124.935 Y121.599 E.0492
G1 X124.935 Y121.065 E.01643
G1 X126.066 Y122.196 E.0492
G1 X126.066 Y121.661 E.01644
G1 X124.935 Y120.531 E.0492
G1 X124.935 Y119.997 E.01644
G1 X126.066 Y121.127 E.0492
G1 X126.066 Y120.593 E.01643
G1 X124.935 Y119.463 E.0492
G2 X124.931 Y118.924 I-2.619 J-.248 E.0166
G1 X126.235 Y120.229 E.05678
; WIPE_START
G1 X124.931 Y118.924 E-.70109
G1 X124.932 Y119.079 E-.05891
; WIPE_END
G1 E-.04 F1800
G1 X118.511 Y117.312 Z1 F30000
G1 Z.6
G1 E.8 F1800
G1 F15000
G1 X98.935 Y97.736 E.85198
G1 X98.935 Y98.27 E.01644
G1 X117.746 Y117.08 E.81867
G1 X117.322 Y117.191 E.01348
G1 X98.935 Y98.804 E.80022
G1 X98.935 Y99.338 E.01644
G1 X116.965 Y117.368 E.7847
G2 X116.669 Y117.605 I.517 J.952 E.01176
G1 X98.935 Y99.872 E.77178
G1 X98.935 Y100.406 E.01644
G1 X116.422 Y117.892 E.76103
G2 X116.228 Y118.233 I.857 J.714 E.01211
G1 X98.935 Y100.94 E.75259
G1 X98.935 Y101.474 E.01644
G1 X116.102 Y118.641 E.74712
G2 X116.066 Y119.139 I1.919 J.389 E.01541
G1 X98.935 Y102.008 E.74555
G1 X98.935 Y102.543 E.01644
G1 X116.066 Y119.673 E.74555
G1 X116.066 Y120.207 E.01644
G1 X98.935 Y103.077 E.74555
G1 X98.935 Y103.611 E.01644
G1 X116.066 Y120.741 E.74555
G1 X116.066 Y121.275 E.01643
M73 P48 R11
G1 X98.935 Y104.145 E.74554
G1 X98.935 Y104.679 E.01644
G1 X116.066 Y121.809 E.74554
G1 X116.066 Y122.343 E.01643
G1 X98.935 Y105.213 E.74554
G1 X98.935 Y105.747 E.01644
G1 X116.066 Y122.877 E.74554
G1 X116.066 Y123.411 E.01643
G1 X98.935 Y106.281 E.74554
G1 X98.935 Y106.815 E.01644
G1 X116.065 Y123.945 E.74553
G1 X116.065 Y124.479 E.01644
G1 X98.935 Y107.349 E.74553
G1 X98.935 Y107.883 E.01644
G1 X116.065 Y125.013 E.74553
G1 X116.065 Y125.548 E.01644
G1 X98.935 Y108.418 E.74553
G1 X98.935 Y108.952 E.01644
G1 X116.065 Y126.082 E.74553
G1 X116.065 Y126.616 E.01643
G1 X98.935 Y109.486 E.74552
G1 X98.935 Y110.02 E.01644
G1 X116.065 Y127.15 E.74552
G1 X116.065 Y127.684 E.01643
G1 X98.935 Y110.554 E.74552
G1 X98.935 Y111.088 E.01644
G1 X116.065 Y128.218 E.74552
G1 X116.065 Y128.752 E.01643
G1 X98.935 Y111.622 E.74551
G1 X98.935 Y112.156 E.01644
G1 X116.065 Y129.286 E.74551
G1 X116.065 Y129.82 E.01643
G1 X98.935 Y112.69 E.74551
G1 X98.935 Y113.224 E.01644
G1 X116.065 Y130.354 E.74551
G1 X116.065 Y130.888 E.01643
G1 X98.935 Y113.758 E.74551
G1 X98.935 Y114.293 E.01644
G1 X116.065 Y131.422 E.7455
G1 X116.065 Y131.956 E.01644
G1 X98.935 Y114.827 E.7455
G1 X98.935 Y115.361 E.01644
G1 X116.065 Y132.49 E.7455
G1 X116.065 Y133.024 E.01643
G1 X98.935 Y115.895 E.7455
G1 X98.935 Y116.429 E.01644
G1 X116.195 Y133.688 E.75115
G1 X116.214 Y133.753 E.00208
G2 X117.317 Y134.811 I1.861 J-.835 E.04821
G1 X147.571 Y165.065 E1.3167
G1 X148.105 Y165.065 E.01644
G1 X117.972 Y134.931 E1.31145
G1 X118.048 Y134.937 E.00235
G1 X118.456 Y134.881 E.01266
G1 X148.639 Y165.065 E1.31365
G1 X149.173 Y165.065 E.01644
G1 X118.848 Y134.739 E1.31983
G2 X119.173 Y134.53 I-.433 J-1.034 E.01196
G1 X149.707 Y165.065 E1.32891
G1 X150.242 Y165.065 E.01644
G1 X119.449 Y134.272 E1.34013
G2 X119.672 Y133.961 I-.654 J-.703 E.01186
G1 X150.776 Y165.065 E1.35369
G1 X151.31 Y165.065 E.01644
G1 X119.839 Y133.594 E1.36966
G2 X119.928 Y133.148 I-1.227 J-.475 E.01405
G1 X151.844 Y165.065 E1.38905
G1 X152.378 Y165.065 E.01644
G1 X119.764 Y132.451 E1.41939
; WIPE_START
G1 X121.179 Y133.865 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X116.44 Y139.849 Z1 F30000
G1 X98.406 Y162.62 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.113655
G1 F15000
G1 X98.445 Y162.521 E.00061
G1 X98.545 Y162.444 E.00073
; WIPE_START
G1 X98.445 Y162.521 E-.41391
G1 X98.406 Y162.62 E-.34609
; WIPE_END
G1 E-.04 F1800
G1 X99.287 Y161.645 Z1 F30000
G1 Z.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42058
G1 F15000
G1 X98.935 Y161.293 E.01532
G1 X98.935 Y160.759 E.01644
G1 X99.585 Y161.408 E.02827
G3 X100.081 Y161.37 I.36 J1.451 E.01539
G1 X98.935 Y160.224 E.04987
G1 X98.935 Y159.69 E.01644
G1 X100.99 Y161.745 E.08943
; WIPE_START
G1 X99.576 Y160.331 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X102.877 Y165.234 Z1 F30000
G1 Z.6
G1 E.8 F1800
G1 F15000
G1 X102.488 Y164.846 E.01692
G2 X102.602 Y164.425 I-1.363 J-.592 E.01346
G1 X103.241 Y165.065 E.02785
G1 X103.776 Y165.065 E.01644
G1 X102.635 Y163.924 E.04965
G2 X102.538 Y163.293 I-3.159 J.161 E.01967
G1 X104.31 Y165.065 E.07711
G1 X104.844 Y165.065 E.01644
G1 X98.935 Y159.156 E.25714
G1 X98.935 Y158.622 E.01644
G1 X105.378 Y165.065 E.28039
G1 X105.912 Y165.065 E.01644
G1 X98.935 Y158.088 E.30363
G1 X98.935 Y157.554 E.01644
G1 X106.446 Y165.065 E.32688
G1 X106.98 Y165.065 E.01644
G1 X98.935 Y157.02 E.35012
G1 X98.935 Y156.486 E.01644
G1 X107.514 Y165.065 E.37337
G1 X108.048 Y165.065 E.01644
G1 X98.935 Y155.952 E.39661
G1 X98.935 Y155.418 E.01644
G1 X108.582 Y165.065 E.41986
G1 X109.116 Y165.065 E.01644
G1 X98.935 Y154.884 E.4431
G1 X98.935 Y154.349 E.01644
G1 X109.651 Y165.065 E.46635
G1 X110.185 Y165.065 E.01644
G1 X98.935 Y153.815 E.48959
G1 X98.935 Y153.281 E.01644
G1 X110.719 Y165.065 E.51284
G1 X111.253 Y165.065 E.01644
G1 X98.935 Y152.747 E.53608
G1 X98.935 Y152.213 E.01644
G1 X111.787 Y165.065 E.55932
G1 X112.321 Y165.065 E.01644
G1 X98.935 Y151.679 E.58257
G1 X98.935 Y151.145 E.01644
G1 X112.855 Y165.065 E.60581
G1 X113.389 Y165.065 E.01644
G1 X98.935 Y150.611 E.62906
G1 X98.935 Y150.077 E.01644
G1 X113.923 Y165.065 E.6523
G1 X114.457 Y165.065 E.01644
G1 X98.935 Y149.543 E.67555
G1 X98.935 Y149.009 E.01644
G1 X114.991 Y165.065 E.69879
G1 X115.526 Y165.065 E.01644
G1 X98.935 Y148.474 E.72204
G1 X98.935 Y147.94 E.01644
G1 X116.06 Y165.065 E.74528
G1 X116.594 Y165.065 E.01644
G1 X98.935 Y147.406 E.76853
G1 X98.935 Y146.872 E.01644
G1 X117.128 Y165.065 E.79177
G1 X117.662 Y165.065 E.01644
G1 X98.935 Y146.338 E.81501
G1 X98.935 Y145.804 E.01644
G1 X118.196 Y165.065 E.83826
G1 X118.73 Y165.065 E.01644
G1 X98.935 Y145.27 E.8615
G1 X98.935 Y144.736 E.01644
G1 X119.264 Y165.065 E.88475
G1 X119.798 Y165.065 E.01644
G1 X98.935 Y144.202 E.90799
G1 X98.935 Y143.668 E.01644
G1 X120.332 Y165.065 E.93124
G1 X120.866 Y165.065 E.01644
G1 X98.935 Y143.134 E.95448
G1 X98.935 Y142.599 E.01644
G1 X121.401 Y165.065 E.97773
G1 X121.935 Y165.065 E.01644
G1 X98.935 Y142.065 E1.00097
G1 X98.935 Y141.531 E.01644
G1 X122.469 Y165.065 E1.02422
G1 X123.003 Y165.065 E.01644
G1 X98.935 Y140.997 E1.04746
G1 X98.935 Y140.463 E.01644
G1 X123.537 Y165.065 E1.07071
G1 X124.071 Y165.065 E.01644
G1 X98.935 Y139.929 E1.09395
G1 X98.935 Y139.395 E.01644
G1 X124.605 Y165.065 E1.11719
G1 X125.139 Y165.065 E.01644
G1 X98.935 Y138.861 E1.14044
G1 X98.935 Y138.327 E.01644
G1 X125.673 Y165.065 E1.16368
G1 X126.207 Y165.065 E.01644
G1 X98.935 Y137.793 E1.18693
G1 X98.935 Y137.258 E.01644
G1 X126.742 Y165.065 E1.21017
G1 X127.276 Y165.065 E.01644
G1 X98.935 Y136.724 E1.23342
G1 X98.935 Y136.19 E.01644
G1 X127.81 Y165.065 E1.25666
G1 X128.344 Y165.065 E.01644
G1 X98.935 Y135.656 E1.27991
G1 X98.935 Y135.122 E.01644
G1 X128.878 Y165.065 E1.30315
G1 X129.412 Y165.065 E.01644
G1 X98.935 Y134.588 E1.3264
G1 X98.935 Y134.054 E.01644
G1 X129.946 Y165.065 E1.34964
G1 X130.48 Y165.065 E.01644
G1 X98.935 Y133.52 E1.37289
G1 X98.935 Y132.986 E.01644
G1 X131.014 Y165.065 E1.39613
G1 X131.548 Y165.065 E.01644
G1 X98.935 Y132.452 E1.41937
G1 X98.935 Y131.918 E.01644
G1 X132.082 Y165.065 E1.44262
G1 X132.617 Y165.065 E.01644
G1 X98.935 Y131.383 E1.46586
G1 X98.935 Y130.849 E.01644
G1 X133.151 Y165.065 E1.48911
G1 X133.685 Y165.065 E.01644
G1 X98.935 Y130.315 E1.51235
G1 X98.935 Y129.781 E.01644
G1 X134.219 Y165.065 E1.5356
G1 X134.753 Y165.065 E.01644
G1 X98.935 Y129.247 E1.55884
G1 X98.935 Y128.713 E.01644
G1 X135.287 Y165.065 E1.58209
G1 X135.821 Y165.065 E.01644
G1 X98.935 Y128.179 E1.60533
G1 X98.935 Y127.645 E.01644
G1 X136.355 Y165.065 E1.62858
G1 X136.889 Y165.065 E.01644
G1 X98.935 Y127.111 E1.65182
G1 X98.935 Y126.577 E.01644
G1 X137.423 Y165.065 E1.67507
G1 X137.957 Y165.065 E.01644
G1 X98.935 Y126.043 E1.69831
G1 X98.935 Y125.508 E.01644
G1 X138.492 Y165.065 E1.72155
G1 X139.026 Y165.065 E.01644
G1 X98.935 Y124.974 E1.7448
G1 X98.935 Y124.44 E.01644
G1 X139.56 Y165.065 E1.76804
G1 X140.094 Y165.065 E.01644
G1 X98.935 Y123.906 E1.79129
G1 X98.935 Y123.372 E.01644
G1 X140.628 Y165.065 E1.81453
M73 P49 R11
G1 X141.162 Y165.065 E.01644
G1 X98.935 Y122.838 E1.83778
G1 X98.935 Y122.304 E.01644
G1 X141.696 Y165.065 E1.86102
G1 X142.23 Y165.065 E.01644
G1 X98.935 Y121.77 E1.88427
G1 X98.935 Y121.236 E.01644
G1 X142.764 Y165.065 E1.90751
G1 X143.298 Y165.065 E.01644
G1 X98.935 Y120.702 E1.93076
G1 X98.935 Y120.168 E.01644
G1 X143.832 Y165.065 E1.954
G1 X144.367 Y165.065 E.01644
G1 X98.935 Y119.633 E1.97725
G1 X98.935 Y119.099 E.01644
G1 X144.901 Y165.065 E2.00049
G1 X145.435 Y165.065 E.01644
G1 X98.935 Y118.565 E2.02373
G1 X98.935 Y118.031 E.01644
G1 X145.969 Y165.065 E2.04698
G1 X146.503 Y165.065 E.01644
G1 X98.935 Y117.497 E2.07022
G1 X98.935 Y116.963 E.01644
G1 X147.207 Y165.234 E2.10085
; WIPE_START
G1 X145.792 Y163.82 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X153.298 Y165.209 Z1 F30000
G1 X154.409 Y165.415 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.116628
G1 F15000
G1 X154.509 Y165.549 E.00101
G1 X154.62 Y165.594 E.00072
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X154.509 Y165.549 E-.31643
G1 X154.409 Y165.415 E-.44357
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 4/25
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1 I.962 J-.745 P1  F30000
G1 X129.56 Y133.35 Z1
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X129.553 Y133.395 E.00151
G3 X126.398 Y133.015 I-1.553 J-.397 E.15314
G1 X126.399 Y118.92 E.46757
G3 X127.8 Y117.41 I1.626 J.104 E.07398
G3 X129.602 Y118.985 I.196 J1.594 E.08957
G1 X129.601 Y133.08 E.46757
G1 X129.569 Y133.291 E.00708
M204 S250
G1 X129.174 Y133.292 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X129.173 Y133.298 E.0002
G3 X126.79 Y133.005 I-1.172 J-.3 E.1073
G1 X126.791 Y118.94 E.43221
G3 X127.849 Y117.799 I1.228 J.078 E.05174
G3 X129.21 Y118.995 I.148 J1.204 E.06284
G1 X129.209 Y133.06 E.43221
G1 X129.183 Y133.233 E.00536
; WIPE_START
M204 S10000
G1 X129.173 Y133.298 E-.02522
G1 X129.09 Y133.525 E-.09154
G1 X128.998 Y133.684 E-.06985
G1 X128.845 Y133.866 E-.09052
G1 X128.654 Y134.018 E-.0926
G1 X128.5 Y134.102 E-.06675
G1 X128.269 Y134.18 E-.09253
G1 X128.03 Y134.21 E-.09164
G1 X127.79 Y134.192 E-.09152
G1 X127.669 Y134.158 E-.04783
; WIPE_END
G1 E-.04 F1800
G1 X131.699 Y133.93 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X131.677 Y133.902 E.00119
G3 X131.398 Y133.015 I1.323 J-.904 E.03129
G1 X131.399 Y118.92 E.46757
G3 X132.8 Y117.41 I1.626 J.104 E.07398
G3 X134.602 Y118.985 I.196 J1.594 E.08957
G1 X134.601 Y133.08 E.46757
G3 X131.882 Y134.146 I-1.6 J-.082 E.12184
G1 X131.738 Y133.976 E.00741
M204 S250
G1 X132.001 Y133.681 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X131.79 Y133.005 I.999 J-.683 E.02208
G1 X131.791 Y118.94 E.43221
G3 X132.849 Y117.799 I1.228 J.078 E.05174
G3 X134.21 Y118.995 I.148 J1.204 E.06284
G1 X134.209 Y133.06 E.43221
G3 X132.036 Y133.73 I-1.209 J-.062 E.09079
; WIPE_START
M204 S10000
G1 X131.885 Y133.47 E-.11417
G1 X131.814 Y133.24 E-.09156
G1 X131.79 Y133.005 E-.08958
G1 X131.79 Y131.783 E-.4647
; WIPE_END
G1 E-.04 F1800
G1 X134.88 Y124.804 Z1.2 F30000
G1 X138.155 Y117.408 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X138.434 Y117.458 E.00939
G3 X139.602 Y118.985 I-.437 J1.545 E.06837
G1 X139.601 Y133.08 E.46756
G3 X136.398 Y133.015 I-1.6 J-.082 E.16374
G1 X136.399 Y118.92 E.46756
G3 X137.8 Y117.41 I1.607 J.086 E.07417
G3 X138.096 Y117.401 I.196 J1.594 E.00981
M204 S250
G1 X138.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X139.21 Y118.995 I-.093 J1.209 E.05541
G1 X139.209 Y133.06 E.4322
G3 X136.79 Y133.005 I-1.209 J-.062 E.11471
G1 X136.791 Y118.94 E.4322
G3 X137.849 Y117.799 I1.213 J.065 E.05188
G3 X138.031 Y117.791 I.148 J1.204 E.00558
; WIPE_START
M204 S10000
G1 X138.328 Y117.835 E-.11417
G1 X138.552 Y117.923 E-.09165
G1 X138.755 Y118.054 E-.09155
G1 X138.927 Y118.222 E-.09156
G1 X139.063 Y118.421 E-.09161
G1 X139.157 Y118.643 E-.09161
G1 X139.21 Y118.995 E-.13501
G1 X139.21 Y119.134 E-.05284
; WIPE_END
G1 E-.04 F1800
G1 X133.733 Y124.449 Z1.2 F30000
G1 X124.56 Y133.351 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X124.553 Y133.395 E.0015
G3 X121.398 Y133.015 I-1.553 J-.397 E.15314
G1 X121.399 Y118.92 E.46757
G3 X122.8 Y117.41 I1.626 J.104 E.07398
G3 X124.602 Y118.985 I.196 J1.594 E.08957
G1 X124.601 Y133.08 E.46757
G1 X124.569 Y133.291 E.00709
M204 S250
G1 X124.174 Y133.293 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X124.173 Y133.298 E.00019
G3 X121.79 Y133.005 I-1.172 J-.3 E.1073
G1 X121.791 Y118.94 E.43221
G3 X122.849 Y117.799 I1.228 J.078 E.05174
G3 X124.21 Y118.995 I.148 J1.204 E.06284
G1 X124.209 Y133.06 E.43221
G1 X124.183 Y133.233 E.00537
; WIPE_START
M204 S10000
G1 X124.173 Y133.298 E-.0251
G1 X124.09 Y133.525 E-.09154
G1 X123.998 Y133.684 E-.06985
G1 X123.845 Y133.866 E-.09052
G1 X123.654 Y134.018 E-.0926
G1 X123.5 Y134.102 E-.06675
G1 X123.269 Y134.18 E-.09253
G1 X123.03 Y134.21 E-.09164
G1 X122.79 Y134.192 E-.09152
G1 X122.669 Y134.158 E-.04794
; WIPE_END
G1 E-.04 F1800
G1 X120.683 Y126.788 Z1.2 F30000
G1 X118.155 Y117.408 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.434 Y117.458 E.00939
G3 X119.602 Y118.985 I-.437 J1.545 E.06837
G1 X119.601 Y133.08 E.46756
G3 X116.398 Y133.015 I-1.6 J-.082 E.16374
G1 X116.399 Y118.92 E.46756
G3 X117.8 Y117.41 I1.607 J.086 E.07417
G3 X118.096 Y117.401 I.196 J1.594 E.00981
M204 S250
G1 X118.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X119.21 Y118.995 I-.093 J1.209 E.05541
G1 X119.209 Y133.06 E.4322
G3 X116.79 Y133.005 I-1.209 J-.062 E.11471
G1 X116.791 Y118.94 E.4322
G3 X117.849 Y117.799 I1.213 J.065 E.05188
G3 X118.031 Y117.791 I.148 J1.204 E.00558
; WIPE_START
M204 S10000
G1 X118.328 Y117.835 E-.11417
G1 X118.552 Y117.923 E-.09165
G1 X118.755 Y118.054 E-.09155
G1 X118.927 Y118.222 E-.0916
G1 X119.063 Y118.421 E-.09157
G1 X119.157 Y118.643 E-.09161
G1 X119.21 Y118.995 E-.13501
G1 X119.21 Y119.134 E-.05285
; WIPE_END
G1 E-.04 F1800
G1 X115.398 Y112.521 Z1.2 F30000
G1 X101.958 Y89.206 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X101.973 Y89.172 E.00126
G2 X102.041 Y86.935 I-1.998 J-1.179 E.07747
G1 X101.851 Y86.602 E.01269
G1 X154.162 Y86.603 E1.73524
G2 X157.398 Y89.838 I1.85 J1.385 E.21899
G1 X157.398 Y162.148 E2.39866
G2 X154.926 Y161.963 I-1.391 J1.988 E.0863
G2 X153.939 Y165.028 I1.096 J2.044 E.11804
G1 X154.148 Y165.398 E.01409
G1 X101.851 Y165.398 E1.73477
G2 X101.851 Y162.63 I-1.949 J-1.384 E.09792
G2 X98.972 Y161.939 I-1.856 J1.39 E.1065
G1 X98.602 Y162.148 E.0141
G1 X98.602 Y89.852 E2.39816
G2 X101.037 Y90.055 I1.391 J-1.987 E.08494
G2 X101.708 Y89.535 I-1.061 J-2.063 E.02832
G1 X101.921 Y89.254 E.01172
M204 S250
G1 X101.649 Y88.963 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X101.731 Y88.807 E.00541
G2 X100.707 Y86.226 I-1.73 J-.807 E.09554
G3 X101.003 Y86.21 I.327 J3.297 E.00912
G1 X155.048 Y86.211 E1.66067
G3 X155.296 Y86.226 I-.062 J3.064 E.00763
G2 X157.774 Y88.704 I.706 J1.771 E.23163
G3 X157.79 Y89.003 I-3.25 J.327 E.00919
G1 X157.79 Y162.997 E2.27364
G3 X157.774 Y163.296 I-3.267 J-.029 E.0092
G2 X155.294 Y165.774 I-1.774 J.704 E.23206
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
G3 X154.997 Y165.79 I-.326 J-3.288 E.00912
G1 X101.003 Y165.79 E1.6591
G3 X100.704 Y165.774 I.028 J-3.257 E.00921
G2 X98.227 Y163.292 I-.704 J-1.774 E.23194
G3 X98.21 Y162.997 I2.387 J-.284 E.00907
G1 X98.21 Y89.003 E2.27364
G3 X98.227 Y88.706 I2.426 J-.01 E.00915
G2 X101.618 Y89.014 I1.774 J-.706 E.1292
M204 S10000
G1 X101.763 Y89.968 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G3 X100.305 Y90.629 I-2.02 J-2.518 E.05367
G1 X127.002 Y117.326 E1.25241
G3 X128.995 Y117.329 I.994 J1.701 E.06931
G1 X155.696 Y90.628 E1.25263
G3 X154.236 Y89.971 I.692 J-3.488 E.05357
; WIPE_START
G1 X154.807 Y90.368 E-.26403
G1 X155.245 Y90.543 E-.17939
G1 X155.696 Y90.628 E-.17453
G1 X155.432 Y90.892 E-.14205
; WIPE_END
G1 E-.04 F1800
G1 X150.586 Y96.789 Z1.2 F30000
G1 X129.95 Y121.903 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F15476.087
G1 X129.95 Y120.274 E.05401
G1 X131.051 Y121.375 E.05163
M73 P50 R11
G1 X131.051 Y122.949 E.05224
G1 X129.95 Y124.05 E.05164
G1 X129.95 Y127.95 E.12935
G1 X131.05 Y129.05 E.05163
G1 X131.05 Y130.626 E.05228
G1 X129.949 Y131.727 E.05164
G1 X129.949 Y130.098 E.05401
; WIPE_START
G1 X129.949 Y131.727 E-.61876
G1 X130.212 Y131.464 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X126.05 Y130.097 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
G1 F15476.087
G1 X126.05 Y131.726 E.05401
G1 X124.949 Y130.625 E.05163
G1 X124.949 Y129.051 E.05224
G1 X126.05 Y127.95 E.05164
G1 X126.05 Y124.05 E.12935
G1 X124.95 Y122.95 E.05163
G1 X124.95 Y121.374 E.05228
G1 X126.051 Y120.273 E.05164
G1 X126.051 Y121.902 E.05401
; WIPE_START
G1 X126.051 Y120.273 E-.61876
G1 X125.788 Y120.536 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X119.95 Y120.35 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
G1 F15476.087
G2 X119.925 Y118.723 I-7.933 J-.692 E.05407
G1 X151.697 Y86.951 E1.49046
G1 X150.359 Y86.951 E.04437
G1 X157.05 Y93.642 E.31387
G1 X157.05 Y96.95 E.10974
G1 X134.95 Y119.05 E1.03673
G1 X134.95 Y125.274 E.20647
G1 X136.05 Y126.374 E.05163
G1 X136.05 Y125.626 E.02484
G1 X134.95 Y126.726 E.05164
G1 X134.949 Y132.949 E.20642
G1 X157.05 Y155.05 E1.03678
G1 X157.05 Y158.358 E.10974
G1 X150.358 Y165.05 E.31392
G1 X151.698 Y165.05 E.04444
G1 X119.931 Y133.282 E1.49026
G2 X119.949 Y131.655 I-8.136 J-.907 E.05408
; WIPE_START
G1 X119.931 Y133.282 E-.61845
G1 X120.194 Y133.546 E-.14155
; WIPE_END
G1 E-.04 F1800
G1 X127.772 Y132.64 Z1.2 F30000
G1 X136.05 Y131.65 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F15476.087
G2 X136.075 Y133.277 I7.927 J.692 E.05407
G1 X104.302 Y165.05 E1.49051
G1 X105.642 Y165.05 E.04444
G1 X98.951 Y158.358 E.3139
G1 X98.951 Y155.049 E.10977
G1 X121.05 Y132.95 E1.03671
G1 X121.05 Y126.726 E.20647
G1 X119.95 Y125.626 E.05163
G1 X119.95 Y126.374 E.02484
G1 X121.05 Y125.274 E.05164
G1 X121.051 Y119.051 E.20642
G1 X98.95 Y96.95 E1.03678
G1 X98.95 Y93.642 E.10974
G1 X105.642 Y86.95 E.31392
G1 X104.302 Y86.95 E.04444
G1 X136.077 Y118.725 E1.4906
G1 X136.051 Y120.351 E.05396
; WIPE_START
G1 X136.077 Y118.725 E-.61811
G1 X135.813 Y118.461 E-.14189
; WIPE_END
G1 E-.04 F1800
G1 X138.785 Y125.49 Z1.2 F30000
G1 X154.233 Y162.024 Z1.2
G1 Z.8
G1 E.8 F1800
G1 F15476.087
G3 X155.697 Y161.373 I1.733 J1.928 E.05404
G1 X128.998 Y134.674 E1.25251
G3 X127.003 Y134.673 I-.996 J-1.947 E.06871
G1 X100.302 Y161.374 E1.25263
G3 X101.764 Y162.027 I-.632 J3.382 E.0536
; WIPE_START
G1 X101.114 Y161.593 E-.29697
G1 X100.302 Y161.374 E-.31951
G1 X100.569 Y161.107 E-.14352
; WIPE_END
G1 E-.04 F1800
G1 X98.585 Y162.41 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.114846
G1 F15000
G1 X98.527 Y162.451 E.00041
G2 X98.406 Y162.62 I.094 J.195 E.00127
; WIPE_START
G1 X98.451 Y162.509 E-.31787
G1 X98.527 Y162.451 E-.25559
G1 X98.585 Y162.41 E-.18654
; WIPE_END
G1 E-.04 F1800
G1 X101.38 Y165.594 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; LINE_WIDTH: 0.115834
G1 F15000
G1 X101.488 Y165.551 E.00069
G1 X101.585 Y165.421 E.00096
; WIPE_START
G1 X101.488 Y165.551 E-.44191
G1 X101.38 Y165.594 E-.31809
; WIPE_END
G1 E-.04 F1800
G1 X100.007 Y158.086 Z1.2 F30000
G1 X98.951 Y152.311 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X98.951 Y150.682 E.05401
G1 X113.318 Y165.05 E.674
G1 X111.978 Y165.05 E.04444
G1 X157.05 Y119.978 E2.1144
G1 X157.05 Y116.67 E.10974
G1 X127.331 Y86.951 E1.39418
G1 X128.669 Y86.951 E.0444
G1 X98.95 Y116.67 E1.39417
G1 X98.95 Y119.978 E.10975
G1 X144.022 Y165.05 E2.11439
G1 X142.682 Y165.05 E.04444
G1 X157.05 Y150.682 E.67402
G1 X157.05 Y147.374 E.10974
G1 X139.949 Y130.273 E.80221
G1 X139.949 Y129.403 E.02889
G1 X157.05 Y112.302 E.80221
G1 X157.05 Y108.994 E.10974
G1 X135.007 Y86.951 E1.03408
G1 X136.345 Y86.951 E.04439
G1 X98.951 Y124.346 E1.75425
G1 X98.951 Y127.654 E.10976
G1 X136.346 Y165.05 E1.75429
G1 X135.006 Y165.05 E.04444
G1 X157.05 Y143.006 E1.03411
G1 X157.05 Y139.698 E.10974
G1 X139.95 Y122.598 E.80218
G1 X139.95 Y121.726 E.02893
G1 X157.05 Y104.626 E.80218
G1 X157.05 Y101.318 E.10974
G1 X142.683 Y86.951 E.67397
G1 X144.021 Y86.951 E.04438
G1 X98.951 Y132.022 E2.11434
G1 X98.951 Y135.33 E.10976
G1 X128.67 Y165.05 E1.39419
G1 X127.33 Y165.05 E.04444
G1 X157.05 Y135.33 E1.39421
G1 X157.05 Y132.022 E.10974
G1 X111.978 Y86.951 E2.11438
G1 X113.318 Y86.951 E.04443
G1 X98.95 Y101.318 E.674
G1 X98.95 Y104.626 E.10975
G1 X116.051 Y121.727 E.80221
G1 X116.051 Y122.597 E.02889
G1 X98.951 Y139.697 E.8022
G1 X98.951 Y143.006 E.10976
G1 X120.994 Y165.05 E1.0341
G1 X119.654 Y165.05 E.04444
G1 X157.05 Y127.654 E1.7543
G1 X157.05 Y124.346 E.10974
G1 X119.655 Y86.951 E1.75428
G1 X120.993 Y86.951 E.04441
G1 X98.95 Y108.994 E1.03409
G1 X98.95 Y112.302 E.10975
G1 X116.05 Y129.402 E.80217
G1 X116.05 Y130.274 E.02893
G1 X98.951 Y147.373 E.80216
G1 X98.951 Y145.745 E.05401
; WIPE_START
G1 X98.951 Y147.373 E-.61876
G1 X99.213 Y147.111 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X99.13 Y139.479 Z1.2 F30000
G1 X98.585 Y89.591 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.116618
G1 F15000
G1 X98.451 Y89.491 E.00101
G1 X98.406 Y89.381 E.00072
; WIPE_START
G1 X98.451 Y89.491 E-.3155
G1 X98.585 Y89.591 E-.4445
; WIPE_END
G1 E-.04 F1800
G1 X101.382 Y86.406 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; LINE_WIDTH: 0.116801
G1 F15000
G1 X101.488 Y86.449 E.00069
G1 X101.582 Y86.574 E.00094
; WIPE_START
G1 X101.488 Y86.449 E-.43667
G1 X101.382 Y86.406 E-.32333
; WIPE_END
G1 E-.04 F1800
G1 X105.911 Y92.549 Z1.2 F30000
G1 X157.416 Y162.411 Z1.2
G1 Z.8
G1 E.8 F1800
; LINE_WIDTH: 0.11337
G1 F15000
G3 X157.558 Y162.529 I-.252 J.446 E.00107
G1 X157.594 Y162.622 E.00057
; WIPE_START
G1 X157.558 Y162.529 E-.26661
G1 X157.416 Y162.411 E-.49339
; WIPE_END
G1 E-.04 F1800
G1 X154.62 Y165.594 Z1.2 F30000
G1 Z.8
G1 E.8 F1800
; LINE_WIDTH: 0.115015
G1 F15000
G1 X154.524 Y165.556 E.00061
G3 X154.411 Y165.417 I.406 J-.445 E.00105
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X154.524 Y165.556 E-.4817
G1 X154.62 Y165.594 E-.2783
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 5/25
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.2 I.961 J-.747 P1  F30000
G1 X129.56 Y133.35 Z1.2
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X129.55 Y133.402 E.00177
G3 X126.398 Y133.015 I-1.549 J-.41 E.1525
G1 X126.399 Y118.92 E.46756
G3 X127.801 Y117.41 I1.626 J.104 E.07399
G3 X129.602 Y118.985 I.196 J1.594 E.08957
G1 X129.601 Y133.08 E.46756
G1 X129.569 Y133.29 E.00706
M204 S250
G1 X129.174 Y133.291 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X129.171 Y133.301 E.00031
G3 X126.79 Y133.005 I-1.171 J-.307 E.10695
G1 X126.791 Y118.94 E.4322
G3 X127.849 Y117.799 I1.228 J.078 E.05175
G3 X129.21 Y118.995 I.148 J1.204 E.06283
G1 X129.209 Y133.06 E.4322
G1 X129.183 Y133.232 E.00533
; WIPE_START
M204 S10000
G1 X129.171 Y133.301 E-.02657
G1 X129.116 Y133.468 E-.06675
G1 X129 Y133.682 E-.09266
G1 X128.845 Y133.866 E-.09156
G1 X128.654 Y134.018 E-.09255
G1 X128.5 Y134.102 E-.06675
G1 X128.269 Y134.18 E-.09255
G1 X128.03 Y134.21 E-.09161
G1 X127.79 Y134.192 E-.0915
G1 X127.67 Y134.158 E-.04748
; WIPE_END
M73 P51 R11
G1 E-.04 F1800
G1 X124.56 Y133.351 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X124.55 Y133.402 E.00175
G3 X121.398 Y133.015 I-1.549 J-.41 E.1525
G1 X121.399 Y118.92 E.46756
G3 X122.801 Y117.41 I1.626 J.104 E.07399
G3 X124.602 Y118.985 I.196 J1.594 E.08957
G1 X124.601 Y133.08 E.46756
G1 X124.569 Y133.291 E.00709
M204 S250
G1 X124.174 Y133.292 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X124.171 Y133.301 E.00028
G3 X121.79 Y133.005 I-1.171 J-.307 E.10695
G1 X121.791 Y118.94 E.4322
G3 X122.849 Y117.799 I1.228 J.078 E.05175
G3 X124.21 Y118.995 I.148 J1.204 E.06283
G1 X124.209 Y133.06 E.4322
G1 X124.183 Y133.233 E.00535
; WIPE_START
M204 S10000
G1 X124.171 Y133.301 E-.02628
G1 X124.116 Y133.468 E-.06675
G1 X124 Y133.682 E-.09266
G1 X123.845 Y133.866 E-.09156
G1 X123.654 Y134.018 E-.09255
G1 X123.5 Y134.102 E-.06675
G1 X123.269 Y134.18 E-.09255
G1 X123.03 Y134.21 E-.09161
G1 X122.79 Y134.192 E-.0915
G1 X122.669 Y134.158 E-.04778
; WIPE_END
G1 E-.04 F1800
G1 X120.683 Y126.788 Z1.4 F30000
G1 X118.156 Y117.408 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.434 Y117.458 E.00935
G3 X119.602 Y118.985 I-.437 J1.545 E.06837
G1 X119.601 Y133.08 E.46756
G3 X116.398 Y133.015 I-1.6 J-.088 E.16335
G1 X116.399 Y118.92 E.46756
G3 X117.801 Y117.41 I1.626 J.104 E.07399
G3 X118.097 Y117.401 I.196 J1.594 E.00984
M204 S250
G1 X118.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X119.21 Y118.995 I-.093 J1.209 E.05542
G1 X119.209 Y133.06 E.4322
G3 X116.79 Y133.005 I-1.208 J-.066 E.11444
G1 X116.791 Y118.94 E.4322
G3 X117.849 Y117.799 I1.228 J.078 E.05175
G3 X118.03 Y117.791 I.148 J1.204 E.00557
; WIPE_START
M204 S10000
G1 X118.328 Y117.835 E-.11416
G1 X118.552 Y117.923 E-.09162
G1 X118.755 Y118.054 E-.09159
G1 X118.927 Y118.222 E-.09159
G1 X119.063 Y118.421 E-.09155
G1 X119.156 Y118.643 E-.09159
G1 X119.21 Y118.995 E-.13507
G1 X119.21 Y119.134 E-.05284
; WIPE_END
G1 E-.04 F1800
G1 X124.133 Y124.966 Z1.4 F30000
G1 X131.699 Y133.931 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X131.68 Y133.9 E.00122
G3 X131.398 Y133.015 I1.321 J-.908 E.03126
G1 X131.399 Y118.92 E.46756
G3 X132.801 Y117.41 I1.626 J.104 E.07399
G3 X134.602 Y118.985 I.196 J1.594 E.08957
G1 X134.601 Y133.08 E.46756
G3 X131.885 Y134.143 I-1.6 J-.088 E.12152
G1 X131.739 Y133.976 E.00736
M204 S250
G1 X132.003 Y133.68 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X131.79 Y133.005 I.997 J-.686 E.02205
G1 X131.791 Y118.94 E.4322
G3 X132.849 Y117.799 I1.228 J.078 E.05175
G3 X134.21 Y118.995 I.148 J1.204 E.06283
G1 X134.209 Y133.06 E.4322
G3 X132.038 Y133.728 I-1.208 J-.066 E.09055
; WIPE_START
M204 S10000
G1 X131.885 Y133.47 E-.11411
G1 X131.814 Y133.24 E-.09163
G1 X131.79 Y133.005 E-.0895
G1 X131.79 Y131.782 E-.46476
; WIPE_END
G1 E-.04 F1800
G1 X134.881 Y124.804 Z1.4 F30000
G1 X138.156 Y117.408 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X138.434 Y117.458 E.00935
G3 X139.602 Y118.985 I-.437 J1.545 E.06837
G1 X139.601 Y133.08 E.46756
G3 X136.398 Y133.015 I-1.6 J-.088 E.16335
G1 X136.399 Y118.92 E.46756
G3 X137.801 Y117.41 I1.626 J.104 E.07399
G3 X138.097 Y117.401 I.196 J1.594 E.00984
M204 S250
G1 X138.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X139.21 Y118.995 I-.093 J1.209 E.05542
G1 X139.209 Y133.06 E.4322
G3 X136.79 Y133.005 I-1.208 J-.066 E.11444
G1 X136.791 Y118.94 E.4322
G3 X137.849 Y117.799 I1.228 J.078 E.05175
G3 X138.03 Y117.791 I.148 J1.204 E.00557
; WIPE_START
M204 S10000
G1 X138.328 Y117.835 E-.11416
G1 X138.552 Y117.923 E-.09162
G1 X138.755 Y118.054 E-.09159
G1 X138.927 Y118.222 E-.09158
G1 X139.063 Y118.421 E-.09156
G1 X139.156 Y118.643 E-.09159
G1 X139.21 Y118.995 E-.13507
G1 X139.21 Y119.134 E-.05284
; WIPE_END
G1 E-.04 F1800
G1 X133.271 Y114.339 Z1.4 F30000
G1 X102.015 Y89.108 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X102.029 Y89.075 E.00121
G2 X102.059 Y86.97 I-2.039 J-1.082 E.07251
G1 X101.852 Y86.602 E.014
G1 X154.161 Y86.604 E1.73519
G2 X157.398 Y89.838 I1.853 J1.382 E.21881
G1 X157.398 Y162.162 E2.39915
G2 X153.939 Y165.028 I-1.388 J1.845 E.20472
G1 X154.148 Y165.398 E.01409
G1 X101.838 Y165.398 E1.73522
G2 X98.972 Y161.939 I-1.841 J-1.391 E.20499
G1 X98.602 Y162.148 E.01409
G1 X98.602 Y89.838 E2.39866
G2 X101.777 Y89.454 I1.388 J-1.845 E.11719
G1 X101.981 Y89.158 E.01191
M204 S250
G1 X101.661 Y88.94 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X101.68 Y88.889 E.00168
G2 X100.706 Y86.226 I-1.684 J-.893 E.09823
G3 X101.003 Y86.21 I.327 J3.298 E.00913
G1 X155.063 Y86.212 E1.66112
G3 X155.296 Y86.226 I-.076 J3.048 E.00718
G2 X157.774 Y88.704 I.708 J1.77 E.23145
G3 X157.79 Y89.003 I-3.242 J.327 E.00921
G1 X157.79 Y162.997 E2.27364
G3 X157.774 Y163.295 I-3.276 J-.029 E.00917
G2 X155.294 Y165.774 I-1.771 J.709 E.23151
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
G3 X154.997 Y165.79 I-.326 J-3.286 E.00913
G1 X101.003 Y165.79 E1.6591
G3 X100.705 Y165.774 I.029 J-3.276 E.00917
G2 X98.227 Y163.291 I-.706 J-1.773 E.23182
G3 X98.21 Y162.997 I2.289 J-.281 E.00904
G1 X98.21 Y89.003 E2.27364
G3 X98.227 Y88.708 I2.322 J-.012 E.00909
G2 X101.584 Y89.051 I1.769 J-.712 E.12726
G1 X101.627 Y88.989 E.00231
; WIPE_START
M204 S10000
G1 X101.68 Y88.889 E-.04326
G1 X101.846 Y88.489 E-.16443
G1 X101.893 Y88.258 E-.08939
G1 X101.91 Y87.976 E-.10739
G1 X101.866 Y87.594 E-.14637
G1 X101.818 Y87.413 E-.07115
G1 X101.709 Y87.147 E-.10921
G1 X101.672 Y87.081 E-.02881
; WIPE_END
G1 E-.04 F1800
G1 X101.589 Y86.583 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.113387
G1 F15000
G1 X101.548 Y86.526 E.00041
G2 X101.378 Y86.406 I-.196 J.098 E.00124
; WIPE_START
G1 X101.491 Y86.451 E-.32159
G1 X101.548 Y86.526 E-.2502
G1 X101.589 Y86.583 E-.18821
; WIPE_END
G1 E-.04 F1800
G1 X105.419 Y93.186 Z1.4 F30000
G1 X121.037 Y120.11 Z1.4
G1 Z1
G1 E.8 F1800
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.382987
G1 F3000;_EXTRUDE_SET_SPEED
G1 X121.038 Y118.91 E.03326
G1 X121.136 Y118.394 E.01454
G1 X121.329 Y117.977 E.01273
G1 X121.562 Y117.669 E.01071
G1 X121.953 Y117.35 E.01397
G1 X122.387 Y117.132 E.01347
G3 X124.733 Y118.074 I.597 J1.905 E.07587
G1 X124.921 Y118.628 E.01622
G1 X124.965 Y118.974 E.00967
G1 X124.965 Y120.749 E.04916
; Slow Down End
G1 X126.037 Y120.201 F30000
; Slow Down Start
; LINE_WIDTH: 0.382986
G1 F3000;_EXTRUDE_SET_SPEED
G1 X126.038 Y118.91 E.03579
G1 X126.136 Y118.394 E.01454
G1 X126.329 Y117.977 E.01273
G1 X126.562 Y117.669 E.01071
G1 X126.953 Y117.35 E.01397
G1 X127.387 Y117.132 E.01347
G3 X129.733 Y118.074 I.597 J1.905 E.07586
G1 X129.921 Y118.628 E.01622
G1 X129.965 Y118.974 E.00967
G1 X129.965 Y120.84 E.05169
; Slow Down End
G1 X131.037 Y120.292 F30000
; Slow Down Start
; LINE_WIDTH: 0.382984
G1 F3000;_EXTRUDE_SET_SPEED
G1 X131.038 Y118.91 E.03831
G1 X131.136 Y118.394 E.01454
G1 X131.329 Y117.977 E.01273
G1 X131.562 Y117.669 E.01071
G1 X131.952 Y117.35 E.01396
G1 X132.387 Y117.132 E.01347
G3 X134.733 Y118.074 I.597 J1.905 E.07586
G1 X134.921 Y118.628 E.01622
G1 X134.965 Y118.974 E.00967
G1 X134.965 Y120.931 E.05422
; Slow Down End
G1 X136.037 Y120.383 F30000
; Slow Down Start
; LINE_WIDTH: 0.38294
G1 F3000;_EXTRUDE_SET_SPEED
G1 X136.038 Y118.91 E.04083
G1 X136.136 Y118.394 E.01454
G1 X136.329 Y117.977 E.01273
G1 X136.562 Y117.669 E.01071
G1 X136.953 Y117.35 E.01396
G1 X137.387 Y117.132 E.01347
G3 X139.733 Y118.074 I.597 J1.905 E.07585
G1 X139.921 Y118.628 E.01622
G1 X139.965 Y118.974 E.00967
G1 X139.963 Y133.098 E.39132
G1 X139.937 Y133.328 E.00641
G1 X139.73 Y133.912 E.01719
G1 X139.388 Y134.389 E.01626
G1 X139.053 Y134.661 E.01196
G3 X136.035 Y133.026 I-1.043 J-1.677 E.11524
G1 X136.035 Y130.439 E.07166
; Slow Down End
G1 X134.964 Y131.451 F30000
; Slow Down Start
; LINE_WIDTH: 0.38292
G1 F3000;_EXTRUDE_SET_SPEED
G1 X134.964 Y133.09 E.04541
G1 X134.937 Y133.328 E.00662
G1 X134.71 Y133.957 E.01853
G1 X134.389 Y134.39 E.01494
G3 X131.035 Y133.034 I-1.389 J-1.389 E.12735
G1 X131.035 Y130.812 E.06155
; Slow Down End
G1 X129.949 Y130.632 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X129.949 Y130.861 E.00762
G1 X130.326 Y130.484 E.01769
G1 X130.326 Y131.35 E.0287
G1 X130.673 Y131.003 E.01624
G1 X130.673 Y129.877 E.03736
G1 X131.05 Y130.254 E.01769
G1 X131.05 Y129.05 E.03994
G1 X129.95 Y127.95 E.05163
G1 X129.95 Y124.05 E.12935
G1 X131.051 Y122.949 E.05164
G1 X131.051 Y121.375 E.05224
G1 X130.759 Y121.083 E.0137
G1 X130.674 Y121.168 E.00399
G1 X130.674 Y120.998 E.00564
G1 X130.327 Y120.651 E.01624
G1 X130.327 Y121.775 E.03726
G1 X129.97 Y121.418 E.01675
; WIPE_START
G1 X130.327 Y121.775 E-.19189
G1 X130.327 Y120.651 E-.42687
G1 X130.59 Y120.914 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X126.051 Y121.368 Z1.4 F30000
G1 Z1
G1 E.8 F1800
G1 F15476.087
G1 X126.051 Y120.699 E.02219
G1 X125.674 Y121.076 E.01769
G1 X125.674 Y120.65 E.01413
G1 X125.327 Y120.997 E.01624
G1 X125.327 Y121.684 E.02278
G1 X124.984 Y121.34 E.01611
G1 X124.95 Y121.374 E.00158
G1 X124.95 Y122.95 E.05228
G1 X126.05 Y124.05 E.05163
G1 X126.05 Y127.95 E.12935
G1 X124.949 Y129.051 E.05164
G1 X124.949 Y130.625 E.05224
G1 X125.022 Y130.698 E.0034
G1 X125.326 Y130.393 E.01429
G1 X125.326 Y131.002 E.02021
G1 X125.673 Y131.349 E.01624
G1 X125.673 Y129.786 E.05184
G1 X125.719 Y129.832 E.00218
G1 X124.964 Y131.269 F30000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
G1 F3000;_EXTRUDE_SET_SPEED
G1 X124.964 Y133.09 E.05046
G1 X124.937 Y133.328 E.00662
G1 X124.71 Y133.957 E.01853
G1 X124.389 Y134.39 E.01494
G3 X121.035 Y133.034 I-1.389 J-1.389 E.12735
G1 X121.035 Y130.166 E.07946
; Slow Down End
G1 X119.964 Y131.177 F30000
; LINE_WIDTH: 0.382941
G1 F12000
G1 X119.963 Y133.098 E.05321
G1 X119.937 Y133.328 E.00641
G1 X119.733 Y133.913 E.01718
G1 X119.389 Y134.39 E.01629
G1 X119.053 Y134.661 E.01197
G3 X116.035 Y133.026 I-1.043 J-1.677 E.11524
G1 X116.038 Y118.91 E.3911
G1 X116.136 Y118.394 E.01455
G1 X116.329 Y117.977 E.01273
G1 X116.562 Y117.669 E.01071
G1 X116.953 Y117.35 E.01396
G1 X117.387 Y117.132 E.01347
G3 X119.733 Y118.074 I.597 J1.905 E.07586
G1 X119.921 Y118.628 E.01622
G1 X119.965 Y118.974 E.00967
G1 X119.965 Y121.121 E.05949
; WIPE_START
G1 X119.965 Y119.121 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X124.794 Y125.032 Z1.4 F30000
G1 X129.964 Y131.36 Z1.4
G1 Z1
G1 E.8 F1800
; Slow Down Start
; LINE_WIDTH: 0.38292
G1 F3000;_EXTRUDE_SET_SPEED
G1 X129.964 Y133.09 E.04794
G1 X129.937 Y133.328 E.00662
G1 X129.71 Y133.957 E.01853
G1 X129.389 Y134.39 E.01494
G3 X126.035 Y133.034 I-1.389 J-1.389 E.12735
G1 X126.035 Y130.721 E.06408
; Slow Down End
; WIPE_START
G1 X126.035 Y132.721 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X132.89 Y129.364 Z1.4 F30000
G1 X134.949 Y128.355 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X134.95 Y126.726 E.05401
G1 X136.05 Y125.626 E.05164
G1 X136.05 Y126.374 E.02484
G1 X134.95 Y125.274 E.05163
G1 X134.95 Y121.489 E.12555
G1 X135.327 Y121.866 E.01769
G1 X135.302 Y118.698 E.10509
G1 X135.825 Y118.175 E.02452
G2 X135.757 Y118.405 I1.486 J.561 E.00795
G1 X104.68 Y87.328 E1.45791
G1 X105.265 Y87.328 E.01941
G1 X99.327 Y93.265 E.27852
G1 X99.327 Y90.947 E.07689
G2 X100.628 Y90.952 I.66 J-2.874 E.04349
G1 X126.726 Y117.051 E1.22435
G3 X129.268 Y117.057 I1.266 J1.992 E.08901
G1 X155.373 Y90.951 E1.22468
G2 X156.672 Y90.946 I.64 J-2.61 E.04352
G1 X156.672 Y93.265 E.07693
G1 X150.737 Y87.329 E.27846
G1 X151.319 Y87.329 E.01932
G1 X120.248 Y118.4 E1.45762
G2 X120.167 Y118.167 I-.814 J.152 E.00823
G1 X120.699 Y118.699 E.02496
G2 X120.674 Y118.884 I1.797 J.338 E.0062
G1 X120.674 Y120.985 E.06971
G1 X121.051 Y120.608 E.01769
G1 X121.05 Y125.274 E.15477
G1 X119.95 Y126.374 E.05164
G1 X119.95 Y125.626 E.02484
G1 X121.05 Y126.726 E.05163
G1 X121.05 Y129.578 E.09461
G1 X120.673 Y129.956 E.0177
G1 X120.698 Y133.302 E.11101
G1 X120.175 Y133.825 E.02454
G1 X120.24 Y133.592 E.00803
G1 X151.32 Y164.672 E1.45806
G1 X150.735 Y164.672 E.01941
G1 X156.673 Y158.735 E.27853
G1 X156.673 Y161.054 E.07693
G2 X155.366 Y161.042 I-.683 J3.062 E.04367
G1 X129.275 Y134.951 E1.22399
G3 X126.725 Y134.951 I-1.275 J-1.941 E.08953
G1 X100.627 Y161.049 E1.2243
G2 X99.328 Y161.054 I-.639 J2.649 E.04353
G1 X99.328 Y158.735 E.07692
G1 X105.265 Y164.672 E.27853
G1 X104.679 Y164.672 E.01942
G1 X135.756 Y133.596 E1.45785
G1 X135.827 Y133.827 E.00801
G1 X135.307 Y133.307 E.02438
G2 X135.326 Y131.68 I-8.131 J-.91 E.05408
; WIPE_START
G1 X135.307 Y133.307 E-.61845
G1 X135.571 Y133.571 E-.14155
; WIPE_END
G1 E-.04 F1800
G1 X136.998 Y126.073 Z1.4 F30000
G1 X138.763 Y116.807 Z1.4
G1 Z1
G1 E.8 F1800
G1 F15476.087
G2 X137.171 Y116.829 I-.768 J2.043 E.05404
G1 X156.672 Y97.328 E.91484
G1 X156.672 Y100.941 E.11985
G1 X143.06 Y87.329 E.63857
G1 X143.643 Y87.329 E.01934
G1 X99.328 Y131.645 E2.07894
G1 X99.328 Y128.031 E.11985
G1 X135.969 Y164.672 E1.71891
G1 X135.383 Y164.672 E.01942
G1 X156.672 Y143.383 E.99872
G1 X156.672 Y146.997 E.11986
G1 X140.326 Y130.651 E.76683
G1 X140.327 Y129.025 E.05391
G1 X156.672 Y112.679 E.76682
G1 X156.672 Y116.293 E.11986
G1 X127.708 Y87.328 E1.35878
G1 X128.292 Y87.328 E.01936
G1 X99.328 Y116.293 E1.35878
G1 X99.328 Y112.679 E.11986
G1 X115.673 Y129.025 E.76679
G1 X115.673 Y130.651 E.05396
G1 X99.328 Y146.996 E.76678
G1 X99.328 Y143.383 E.11985
G1 X120.617 Y164.672 E.99872
G1 X120.031 Y164.672 E.01942
G1 X156.672 Y128.031 E1.71891
G1 X156.672 Y131.645 E.11986
G1 X112.356 Y87.328 E2.07899
G1 X112.94 Y87.328 E.01939
G1 X99.328 Y100.941 E.63861
G1 X99.328 Y97.328 E.11986
G1 X118.835 Y116.835 E.91515
G2 X117.243 Y116.798 I-.849 J2.245 E.05386
; WIPE_START
G1 X117.71 Y116.686 E-.18249
M73 P51 R10
G1 X118.174 Y116.675 E-.17644
G1 X118.835 Y116.835 E-.25857
G1 X118.57 Y116.57 E-.1425
; WIPE_END
G1 E-.04 F1800
G1 X118.026 Y124.183 Z1.4 F30000
G1 X117.24 Y135.196 Z1.4
G1 Z1
G1 E.8 F1800
G1 F15476.087
G2 X118.832 Y135.168 I.76 J-2.02 E.05411
G1 X99.328 Y154.672 E.915
G1 X99.328 Y151.059 E.11985
G1 X112.941 Y164.672 E.63862
G1 X112.355 Y164.672 E.01942
G1 X156.672 Y120.355 E2.07901
G1 X156.672 Y123.969 E.11986
G1 X120.032 Y87.328 E1.71888
G1 X120.616 Y87.328 E.01938
M73 P52 R10
G1 X99.328 Y108.617 E.99869
G1 X99.328 Y105.003 E.11986
G1 X115.674 Y121.349 E.76682
G1 X115.673 Y122.975 E.05391
G1 X99.328 Y139.32 E.76681
G1 X99.328 Y135.707 E.11985
G1 X128.293 Y164.672 E1.35881
G1 X127.707 Y164.672 E.01942
G1 X156.672 Y135.707 E1.35882
G1 X156.672 Y139.321 E.11986
G1 X140.327 Y122.975 E.76679
G1 X140.327 Y121.349 E.05396
G1 X156.672 Y105.004 E.76678
G1 X156.672 Y108.617 E.11986
G1 X135.384 Y87.329 E.99867
G1 X135.968 Y87.329 E.01935
G1 X99.328 Y123.969 E1.71886
G1 X99.328 Y120.355 E.11986
G1 X143.645 Y164.672 E2.079
G1 X143.059 Y164.672 E.01942
G1 X156.672 Y151.059 E.63863
G1 X156.672 Y154.672 E.11986
G1 X137.18 Y135.18 E.91445
G2 X138.773 Y135.188 I.807 J-2.073 E.05405
; WIPE_START
G1 X138.058 Y135.331 E-.277
G1 X137.595 Y135.296 E-.17632
G1 X137.18 Y135.18 E-.16415
G1 X137.445 Y135.445 E-.14254
; WIPE_END
G1 E-.04 F1800
G1 X141.205 Y142.087 Z1.4 F30000
G1 X154.411 Y165.416 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.113456
G1 F15000
G2 X154.529 Y165.558 I.445 J-.252 E.00106
G1 X154.622 Y165.594 E.00057
; WIPE_START
G1 X154.529 Y165.558 E-.26673
G1 X154.411 Y165.416 E-.49327
; WIPE_END
G1 E-.04 F1800
G1 X146.789 Y165.006 Z1.4 F30000
G1 X98.583 Y162.411 Z1.4
G1 Z1
G1 E.8 F1800
; LINE_WIDTH: 0.113406
G1 F15000
G1 X98.525 Y162.452 E.00041
G2 X98.406 Y162.622 I.098 J.196 E.00124
; WIPE_START
G1 X98.451 Y162.509 E-.32215
G1 X98.525 Y162.452 E-.24973
G1 X98.583 Y162.411 E-.18812
; WIPE_END
G1 E-.04 F1800
G1 X103.341 Y156.443 Z1.4 F30000
G1 X155.795 Y90.654 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
G1 F12000
G1 X155.256 Y90.559 E.01513
G3 X154.077 Y89.841 I.904 J-2.811 E.03862
G1 X153.756 Y89.433 E.0144
G1 X153.489 Y88.877 E.01708
G1 X153.367 Y88.367 E.01452
G1 X153.365 Y87.632 E.02037
; LINE_WIDTH: 0.40125
G1 X153.43 Y87.323 E.00922
; LINE_WIDTH: 0.431251
G1 X153.495 Y87.014 E.00999
G1 X153.321 Y86.966 E.0057
; LINE_WIDTH: 0.38292
G1 X102.686 Y86.965 E1.40288
; LINE_WIDTH: 0.40015
G1 X102.601 Y86.987 E.00256
; LINE_WIDTH: 0.419706
G1 X102.517 Y87.01 E.0027
G1 X102.62 Y87.563 E.01728
; LINE_WIDTH: 0.38292
G1 X102.654 Y88.156 E.01644
G1 X102.572 Y88.664 E.01427
G3 X101.122 Y90.409 I-2.635 J-.715 E.06483
G1 X100.62 Y90.584 E.01472
G3 X99.181 Y90.526 I-.609 J-2.785 E.04033
; LINE_WIDTH: 0.40069
G1 X99.096 Y90.516 E.0025
; LINE_WIDTH: 0.424244
G1 X99.011 Y90.506 E.00267
G1 X98.965 Y90.677 E.00552
; LINE_WIDTH: 0.38292
G1 X98.965 Y161.313 E1.95702
; LINE_WIDTH: 0.40023
G1 X98.988 Y161.398 E.00256
; LINE_WIDTH: 0.419882
G1 X99.01 Y161.483 E.0027
G1 X99.564 Y161.38 E.01729
; LINE_WIDTH: 0.38292
G1 X100.156 Y161.346 E.01643
G3 X101.528 Y161.821 I-.293 J3.067 E.0406
G3 X102.404 Y162.865 I-1.834 J2.427 E.03809
G1 X102.587 Y163.389 E.01538
G1 X102.651 Y163.783 E.01106
G1 X102.641 Y164.289 E.01403
G1 X102.519 Y164.842 E.01568
; LINE_WIDTH: 0.400915
G1 X102.513 Y164.915 E.00214
; LINE_WIDTH: 0.424152
G1 X102.506 Y164.988 E.00228
G1 X102.679 Y165.035 E.00555
; LINE_WIDTH: 0.38292
G1 X153.326 Y165.035 E1.40321
; LINE_WIDTH: 0.400545
G1 X153.412 Y165.012 E.00258
; LINE_WIDTH: 0.421316
G1 X153.497 Y164.989 E.00273
G1 X153.402 Y164.592 E.01258
; LINE_WIDTH: 0.38292
G3 X153.478 Y163.137 I2.933 J-.577 E.04078
G3 X155.495 Y161.382 I2.53 J.87 E.07756
G1 X156.107 Y161.347 E.01701
G1 X156.434 Y161.37 E.00906
; LINE_WIDTH: 0.399225
G1 X156.713 Y161.43 E.00829
; LINE_WIDTH: 0.42571
G1 X156.992 Y161.49 E.0089
G1 X157.035 Y161.323 E.00536
; LINE_WIDTH: 0.38292
G1 X157.035 Y90.679 E1.95724
; LINE_WIDTH: 0.3996
G1 X157.013 Y90.595 E.00252
; LINE_WIDTH: 0.418499
G1 X156.991 Y90.512 E.00265
G1 X156.436 Y90.619 E.01729
; LINE_WIDTH: 0.38292
G1 X155.854 Y90.65 E.01614
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X156.436 Y90.619 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 6/25
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.4 I-1.03 J-.648 P1  F30000
G1 X129.56 Y133.349 Z1.4
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X129.55 Y133.402 E.00181
G3 X126.398 Y133.015 I-1.549 J-.41 E.1525
G1 X126.399 Y118.92 E.46756
G3 X127.801 Y117.41 I1.607 J.086 E.07417
G3 X129.602 Y118.985 I.196 J1.594 E.08957
G1 X129.601 Y133.08 E.46756
G1 X129.569 Y133.289 E.00702
M204 S250
G1 X129.174 Y133.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X129.171 Y133.301 E.00035
G3 X126.79 Y133.005 I-1.171 J-.307 E.10695
G1 X126.791 Y118.94 E.4322
G3 X127.849 Y117.799 I1.213 J.065 E.05188
G3 X129.21 Y118.995 I.148 J1.204 E.06283
G1 X129.209 Y133.06 E.4322
G1 X129.183 Y133.231 E.00529
; WIPE_START
M204 S10000
G1 X129.171 Y133.301 E-.02706
G1 X129.116 Y133.468 E-.06679
G1 X129 Y133.682 E-.09257
G1 X128.845 Y133.866 E-.09153
G1 X128.654 Y134.018 E-.09263
G1 X128.5 Y134.102 E-.06675
G1 X128.269 Y134.18 E-.09253
G1 X128.03 Y134.21 E-.09163
G1 X127.79 Y134.192 E-.0915
G1 X127.671 Y134.158 E-.04701
; WIPE_END
G1 E-.04 F1800
G1 X131.7 Y133.932 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X131.68 Y133.9 E.00125
G3 X131.398 Y133.015 I1.321 J-.908 E.03125
G1 X131.399 Y118.92 E.46756
G3 X132.801 Y117.41 I1.607 J.086 E.07417
G3 X134.602 Y118.985 I.196 J1.594 E.08957
G1 X134.601 Y133.08 E.46756
G3 X131.885 Y134.143 I-1.6 J-.088 E.12153
G1 X131.74 Y133.977 E.00732
M204 S250
G1 X132.003 Y133.68 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X131.79 Y133.005 I.997 J-.686 E.02205
G1 X131.791 Y118.94 E.4322
G3 X132.849 Y117.799 I1.213 J.065 E.05188
G3 X134.21 Y118.995 I.148 J1.204 E.06283
G1 X134.209 Y133.06 E.4322
G3 X132.038 Y133.728 I-1.208 J-.066 E.09055
; WIPE_START
M204 S10000
G1 X131.885 Y133.47 E-.11412
G1 X131.814 Y133.24 E-.09151
G1 X131.79 Y133.005 E-.08957
G1 X131.79 Y131.782 E-.4648
; WIPE_END
G1 E-.04 F1800
G1 X134.881 Y124.804 Z1.6 F30000
G1 X138.157 Y117.408 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X138.433 Y117.458 E.00932
G3 X139.602 Y118.985 I-.437 J1.545 E.06837
G1 X139.601 Y133.08 E.46756
G3 X136.398 Y133.015 I-1.6 J-.088 E.16335
G1 X136.399 Y118.92 E.46756
G3 X137.801 Y117.41 I1.607 J.086 E.07417
G3 X138.098 Y117.401 I.196 J1.594 E.00987
M204 S250
G1 X138.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X139.21 Y118.995 I-.093 J1.209 E.05542
G1 X139.209 Y133.06 E.4322
G3 X136.79 Y133.005 I-1.208 J-.066 E.11444
G1 X136.791 Y118.94 E.4322
G3 X137.849 Y117.799 I1.213 J.065 E.05188
G3 X138.03 Y117.791 I.148 J1.204 E.00557
; WIPE_START
M204 S10000
G1 X138.328 Y117.835 E-.11415
G1 X138.552 Y117.923 E-.09165
G1 X138.755 Y118.054 E-.09158
G1 X138.927 Y118.222 E-.09158
G1 X139.063 Y118.421 E-.09158
G1 X139.156 Y118.643 E-.09155
G1 X139.21 Y118.995 E-.13509
G1 X139.21 Y119.134 E-.05282
; WIPE_END
G1 E-.04 F1800
G1 X133.732 Y124.449 Z1.6 F30000
G1 X124.56 Y133.35 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X124.55 Y133.402 E.00177
G3 X121.398 Y133.015 I-1.549 J-.41 E.1525
G1 X121.399 Y118.92 E.46756
G3 X122.801 Y117.41 I1.607 J.086 E.07417
G3 X124.602 Y118.985 I.196 J1.594 E.08957
G1 X124.601 Y133.08 E.46756
G1 X124.569 Y133.29 E.00706
M204 S250
G1 X124.174 Y133.291 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X124.171 Y133.301 E.00031
G3 X121.79 Y133.005 I-1.171 J-.307 E.10695
G1 X121.791 Y118.94 E.4322
G3 X122.849 Y117.799 I1.213 J.065 E.05188
G3 X124.21 Y118.995 I.148 J1.204 E.06283
G1 X124.209 Y133.06 E.4322
G1 X124.183 Y133.232 E.00533
; WIPE_START
M204 S10000
G1 X124.171 Y133.301 E-.02659
G1 X124.116 Y133.468 E-.06679
G1 X124 Y133.682 E-.09257
G1 X123.845 Y133.866 E-.09154
G1 X123.654 Y134.018 E-.09261
G1 X123.5 Y134.102 E-.06677
G1 X123.269 Y134.18 E-.09253
G1 X123.03 Y134.21 E-.09163
G1 X122.79 Y134.192 E-.0915
G1 X122.67 Y134.158 E-.04748
; WIPE_END
G1 E-.04 F1800
G1 X120.684 Y126.788 Z1.6 F30000
G1 X118.157 Y117.408 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.433 Y117.458 E.00932
G3 X119.602 Y118.985 I-.437 J1.545 E.06837
G1 X119.601 Y133.08 E.46756
G3 X116.398 Y133.015 I-1.6 J-.088 E.16335
G1 X116.399 Y118.92 E.46756
G3 X117.801 Y117.41 I1.607 J.086 E.07417
G3 X118.098 Y117.401 I.196 J1.594 E.00987
M204 S250
G1 X118.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X119.21 Y118.995 I-.093 J1.209 E.05542
G1 X119.209 Y133.06 E.4322
G3 X116.79 Y133.005 I-1.208 J-.066 E.11444
G1 X116.791 Y118.94 E.4322
G3 X117.849 Y117.799 I1.213 J.065 E.05188
G3 X118.03 Y117.791 I.148 J1.204 E.00557
; WIPE_START
M204 S10000
G1 X118.328 Y117.835 E-.11414
G1 X118.552 Y117.923 E-.09165
G1 X118.755 Y118.054 E-.09158
G1 X118.927 Y118.222 E-.0916
G1 X119.063 Y118.421 E-.09156
G1 X119.156 Y118.643 E-.09155
G1 X119.21 Y118.995 E-.13509
G1 X119.21 Y119.134 E-.05283
; WIPE_END
G1 E-.04 F1800
G1 X115.421 Y112.508 Z1.6 F30000
G1 X102.025 Y89.082 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X102.088 Y88.964 E.00443
G2 X102.06 Y86.97 I-2.095 J-.968 E.0684
G1 X101.852 Y86.602 E.01402
G1 X154.161 Y86.604 E1.73518
G2 X157.398 Y89.838 I1.847 J1.388 E.21926
G1 X157.398 Y162.164 E2.39919
G2 X153.943 Y165.034 I-1.392 J1.839 E.20521
G1 X154.148 Y165.398 E.01384
G1 X101.838 Y165.398 E1.73522
G2 X98.602 Y162.154 I-1.855 J-1.386 E.21899
G1 X98.602 Y89.838 E2.39887
G2 X101.916 Y89.271 I1.391 J-1.841 E.12495
G1 X101.995 Y89.134 E.00525
M204 S250
G1 X101.667 Y88.929 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X101.686 Y88.893 E.00123
G2 X100.709 Y86.227 I-1.686 J-.894 E.09839
G3 X101.003 Y86.21 I.282 J2.295 E.00906
G1 X155.074 Y86.212 E1.66146
G3 X155.295 Y86.226 I-.001 J1.735 E.00682
G2 X157.774 Y88.704 I.705 J1.773 E.23195
G3 X157.79 Y89.003 I-3.241 J.327 E.00921
G1 X157.79 Y162.997 E2.27364
G3 X157.774 Y163.294 I-3.301 J-.03 E.00913
G1 X157.772 Y163.288 E.00018
G2 X155.295 Y165.774 I-1.769 J.714 E.23152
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
G3 X154.997 Y165.79 I-.327 J-3.265 E.00917
G1 X101.003 Y165.79 E1.6591
G3 X100.707 Y165.773 I-.012 J-2.318 E.0091
G2 X98.226 Y163.294 I-.71 J-1.771 E.23161
G3 X98.21 Y162.997 I3.28 J-.327 E.00915
G1 X98.21 Y89.003 E2.27364
G3 X98.226 Y88.706 I3.296 J.03 E.00915
G2 X101.59 Y89.055 I1.773 J-.706 E.12767
G1 X101.636 Y88.98 E.0027
M204 S10000
G1 X102.343 Y88.77 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.40146
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X104.141 Y86.972 E.13117
G1 X103.503 Y86.972 E.03293
G1 X102.665 Y87.809 E.06108
G2 X102.563 Y87.273 I-1.702 J.046 E.02828
G1 X103.067 Y86.769 E.03672
; WIPE_START
G1 X102.563 Y87.273 E-.27057
G1 X102.611 Y87.424 E-.06016
G1 X102.665 Y87.809 E-.14789
G1 X103.189 Y87.286 E-.28139
; WIPE_END
G1 E-.04 F1800
G1 X101.589 Y86.584 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.11494
; LAYER_HEIGHT: 0.2
G1 F15000
G1 X101.548 Y86.526 E.00042
G2 X101.379 Y86.406 I-.194 J.094 E.00127
; WIPE_START
G1 X101.491 Y86.451 E-.31962
G1 X101.548 Y86.526 E-.25203
G1 X101.589 Y86.584 E-.18835
; WIPE_END
G1 E-.04 F1800
G1 X99.435 Y90.401 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40146
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X98.972 Y90.864 E.03378
G1 X98.972 Y91.503 E.03293
G1 X99.819 Y90.655 E.06182
G2 X100.485 Y90.629 I.255 J-1.928 E.03451
G1 X98.972 Y92.141 E.11034
G1 X98.972 Y92.78 E.03293
G1 X104.78 Y86.972 E.42362
G1 X105.418 Y86.972 E.03293
M73 P53 R10
G1 X98.972 Y93.418 E.47018
G1 X98.972 Y94.057 E.03293
G1 X106.057 Y86.972 E.51675
G1 X106.695 Y86.972 E.03293
G1 X98.972 Y94.695 E.56331
G1 X98.972 Y95.334 E.03293
G1 X107.333 Y86.972 E.60988
G1 X107.972 Y86.972 E.03293
G1 X98.972 Y95.972 E.65644
G1 X98.972 Y96.611 E.03293
G1 X108.61 Y86.972 E.70301
G1 X109.249 Y86.972 E.03293
G1 X98.972 Y97.249 E.74958
G1 X98.972 Y97.888 E.03293
G1 X109.887 Y86.972 E.79614
G1 X110.526 Y86.972 E.03293
G1 X98.972 Y98.526 E.84271
G1 X98.972 Y99.164 E.03293
G1 X111.164 Y86.972 E.88927
G1 X111.803 Y86.972 E.03293
G1 X98.972 Y99.803 E.93584
G1 X98.972 Y100.441 E.03293
G1 X112.441 Y86.972 E.98241
G1 X113.079 Y86.972 E.03293
G1 X98.972 Y101.08 E1.02897
G1 X98.972 Y101.718 E.03293
G1 X113.718 Y86.972 E1.07554
G1 X114.356 Y86.972 E.03293
G1 X98.972 Y102.357 E1.1221
G1 X98.972 Y102.995 E.03293
G1 X114.995 Y86.972 E1.16867
G1 X115.633 Y86.972 E.03293
G1 X98.972 Y103.634 E1.21524
G1 X98.972 Y104.272 E.03293
G1 X116.272 Y86.972 E1.2618
G1 X116.91 Y86.972 E.03293
G1 X98.972 Y104.911 E1.30837
G1 X98.972 Y105.549 E.03293
G1 X117.548 Y86.972 E1.35493
G1 X118.187 Y86.972 E.03293
G1 X98.972 Y106.188 E1.4015
G1 X98.972 Y106.826 E.03293
G1 X118.825 Y86.972 E1.44807
G1 X119.464 Y86.972 E.03293
G1 X98.972 Y107.464 E1.49463
G1 X98.972 Y108.103 E.03293
G1 X120.102 Y86.972 E1.5412
G1 X120.741 Y86.972 E.03293
G1 X98.972 Y108.741 E1.58776
G1 X98.972 Y109.38 E.03293
G1 X121.379 Y86.973 E1.63433
G1 X122.018 Y86.973 E.03293
G1 X98.972 Y110.018 E1.68089
G1 X98.972 Y110.657 E.03293
G1 X122.656 Y86.973 E1.72746
G1 X123.294 Y86.973 E.03293
G1 X98.972 Y111.295 E1.77403
G1 X98.972 Y111.934 E.03293
G1 X123.933 Y86.973 E1.82059
G1 X124.571 Y86.973 E.03293
G1 X98.972 Y112.572 E1.86716
G1 X98.972 Y113.211 E.03293
G1 X125.21 Y86.973 E1.91372
G1 X125.848 Y86.973 E.03293
G1 X98.972 Y113.849 E1.96029
G1 X98.972 Y114.488 E.03293
G1 X126.487 Y86.973 E2.00686
G1 X127.125 Y86.973 E.03293
G1 X98.972 Y115.126 E2.05342
G1 X98.972 Y115.764 E.03293
G1 X127.763 Y86.973 E2.09999
G1 X128.402 Y86.973 E.03293
G1 X98.972 Y116.403 E2.14655
G1 X98.972 Y117.041 E.03293
G1 X129.04 Y86.973 E2.19312
G1 X129.679 Y86.973 E.03293
G1 X98.972 Y117.68 E2.23969
G1 X98.972 Y118.318 E.03293
G1 X130.317 Y86.973 E2.28625
G1 X130.956 Y86.973 E.03293
G1 X98.972 Y118.957 E2.33282
G1 X98.972 Y119.595 E.03293
G1 X131.594 Y86.973 E2.37938
G1 X132.233 Y86.973 E.03293
G1 X98.972 Y120.234 E2.42595
G1 X98.972 Y120.872 E.03293
G1 X132.871 Y86.973 E2.47251
G1 X133.509 Y86.973 E.03293
G1 X98.972 Y121.511 E2.51908
G1 X98.972 Y122.149 E.03293
G1 X134.148 Y86.973 E2.56565
G1 X134.786 Y86.973 E.03293
G1 X98.972 Y122.788 E2.61221
G1 X98.972 Y123.426 E.03293
G1 X135.425 Y86.973 E2.65878
G1 X136.063 Y86.973 E.03293
G1 X98.972 Y124.064 E2.70534
G1 X98.972 Y124.703 E.03293
G1 X136.702 Y86.973 E2.75191
G1 X137.34 Y86.973 E.03293
G1 X98.972 Y125.341 E2.79848
G1 X98.972 Y125.98 E.03293
G1 X137.978 Y86.973 E2.84504
M73 P54 R10
G1 X138.617 Y86.973 E.03293
G1 X98.972 Y126.618 E2.89161
G1 X98.972 Y127.257 E.03293
G1 X139.255 Y86.973 E2.93817
G1 X139.894 Y86.973 E.03293
G1 X98.972 Y127.895 E2.98474
G1 X98.972 Y128.534 E.03293
G1 X140.532 Y86.973 E3.03131
G1 X141.171 Y86.973 E.03293
G1 X98.972 Y129.172 E3.07787
G1 X98.972 Y129.811 E.03293
G1 X141.809 Y86.973 E3.12444
G1 X142.448 Y86.973 E.03293
G1 X98.972 Y130.449 E3.171
G1 X98.972 Y131.088 E.03293
G1 X143.086 Y86.973 E3.21757
G1 X143.724 Y86.973 E.03293
G1 X98.972 Y131.726 E3.26414
G1 X98.972 Y132.364 E.03293
G1 X144.363 Y86.973 E3.3107
G1 X145.001 Y86.973 E.03293
G1 X98.972 Y133.003 E3.35727
G1 X98.972 Y133.641 E.03293
G1 X145.64 Y86.973 E3.40383
G1 X146.278 Y86.973 E.03293
G1 X98.769 Y134.482 E3.46517
; WIPE_START
G1 X100.184 Y133.068 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X107.815 Y133.16 Z1.6 F30000
G1 X119.741 Y133.303 Z1.6
G1 Z1.2
G1 E.8 F1800
G1 F3000
G1 X121.028 Y132.016 E.09392
M73 P55 R10
G1 X121.028 Y131.377 E.03293
G1 X119.971 Y132.435 E.07715
G1 X119.971 Y131.796 E.03293
G1 X121.231 Y130.536 E.09192
; WIPE_START
G1 X119.971 Y131.796 E-.67726
G1 X119.971 Y132.014 E-.08274
; WIPE_END
G1 E-.04 F1800
G1 X124.699 Y133.452 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
G1 F3000
G1 X126.028 Y132.123 E.09694
G1 X126.028 Y131.485 E.03293
G1 X124.971 Y132.543 E.07715
G1 X124.971 Y131.904 E.03293
G1 X126.221 Y130.654 E.0912
; WIPE_START
G1 X124.971 Y131.904 E-.67196
G1 X124.971 Y132.136 E-.08804
; WIPE_END
G1 E-.04 F1800
G1 X129.658 Y133.602 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
G1 F3000
G1 X131.028 Y132.231 E.09996
M73 P56 R10
G1 X131.028 Y131.592 E.03293
G1 X129.971 Y132.65 E.07715
G1 X129.971 Y132.012 E.03293
G1 X131.229 Y130.753 E.0918
; WIPE_START
G1 X129.971 Y132.012 E-.67642
G1 X129.971 Y132.232 E-.08358
; WIPE_END
G1 E-.04 F1800
G1 X134.587 Y133.78 Z1.6 F30000
M73 P56 R9
G1 Z1.2
G1 E.8 F1800
G1 F3000
G1 X136.028 Y132.339 E.10515
G1 X136.028 Y131.7 E.03293
G1 X134.971 Y132.758 E.07715
G1 X134.971 Y132.119 E.03293
G1 X136.231 Y130.859 E.09192
G1 X136.007 Y121.861 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
; LAYER_HEIGHT: 0.2
G1 F12000
G1 X136.007 Y120.904 E.02941
G1 X135.279 Y121.617 E.03131
G1 X135.063 Y121.581 E.00672
G1 X134.994 Y121.511 E.00302
G1 X134.993 Y130.93 E.28941
G1 X136.006 Y129.917 E.04402
G1 X136.007 Y121.921 E.24569
G1 X135.659 Y121.861 F30000
; LINE_WIDTH: 0.360865
G1 F12000
G1 X135.659 Y121.743 E.00306
G1 X135.431 Y121.93 E.00764
G1 X135.341 Y121.915 E.00235
G1 X135.341 Y130.091 E.21184
G1 X135.659 Y129.773 E.01165
G1 X135.659 Y121.921 E.20343
G1 X135.009 Y121.228 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.40146
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X136.029 Y120.207 E.07445
G1 X136.029 Y119.568 E.03293
G1 X134.972 Y120.626 E.07715
G1 X134.972 Y119.988 E.03293
G1 X136.264 Y118.695 E.09427
; WIPE_START
G1 X134.972 Y119.988 E-.69457
G1 X134.972 Y120.16 E-.06543
; WIPE_END
G1 E-.04 F1800
G1 X131.283 Y118.568 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
G1 F3000
G1 X129.972 Y119.88 E.09567
G1 X129.972 Y120.518 E.03293
G1 X131.029 Y119.461 E.07715
G1 X131.029 Y120.099 E.03293
G1 X130 Y121.128 E.07506
G1 X131.007 Y121.77 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
; LAYER_HEIGHT: 0.2
G1 F12000
G1 X131.007 Y120.813 E.02941
G1 X130.279 Y121.526 E.03131
G1 X130.063 Y121.49 E.00672
G1 X129.994 Y121.42 E.00302
G1 X129.993 Y130.839 E.28941
G1 X130.721 Y130.126 E.03131
G1 X130.937 Y130.162 E.00672
G1 X131.006 Y130.232 E.00302
G1 X131.007 Y121.83 E.25815
G1 X130.659 Y121.77 F30000
; LINE_WIDTH: 0.36087
G1 F12000
G1 X130.659 Y121.652 E.00306
G1 X130.431 Y121.839 E.00764
G1 X130.341 Y121.823 E.00235
G1 X130.341 Y130 E.21185
G1 X130.569 Y129.813 E.00764
G1 X130.659 Y129.828 E.00235
G1 X130.659 Y121.83 E.20723
; WIPE_START
G1 X130.659 Y123.83 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X126.007 Y121.679 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; LINE_WIDTH: 0.41999
G1 F12000
G1 X126.007 Y120.722 E.02941
G1 X125.279 Y121.435 E.03131
G1 X125.063 Y121.399 E.00672
G1 X124.994 Y121.329 E.00302
G1 X124.993 Y130.748 E.28941
G1 X125.721 Y130.035 E.03131
G1 X125.937 Y130.071 E.00672
G1 X126.006 Y130.141 E.00302
G1 X126.007 Y121.739 E.25815
G1 X125.659 Y121.679 F30000
; LINE_WIDTH: 0.36088
G1 F12000
G1 X125.659 Y121.561 E.00306
M73 P57 R9
G1 X125.431 Y121.747 E.00764
G1 X125.341 Y121.732 E.00235
G1 X125.341 Y129.909 E.21185
G1 X125.569 Y129.722 E.00764
G1 X125.659 Y129.737 E.00235
G1 X125.659 Y121.739 E.20724
G1 X124.992 Y121.029 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.40146
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X126.029 Y119.991 E.07566
G1 X126.029 Y119.353 E.03293
G1 X124.972 Y120.411 E.07715
G1 X124.972 Y119.772 E.03293
G1 X126.335 Y118.409 E.09944
; WIPE_START
G1 X124.972 Y119.772 E-.73267
G1 X124.972 Y119.844 E-.02733
; WIPE_END
G1 E-.04 F1800
G1 X121.421 Y118.215 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
G1 F3000
G1 X119.972 Y119.664 E.10574
G1 X119.972 Y120.303 E.03293
G1 X121.029 Y119.245 E.07715
G1 X121.029 Y119.884 E.03293
G1 X119.769 Y121.144 E.09192
G1 X121.007 Y121.853 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
; LAYER_HEIGHT: 0.2
G1 F12000
G1 X121.007 Y120.63 E.03758
G1 X119.994 Y121.644 E.04402
G1 X119.993 Y130.657 E.27694
G1 X121.006 Y129.644 E.04402
G1 X121.007 Y121.913 E.23752
G1 X120.659 Y121.853 F30000
; LINE_WIDTH: 0.36088
G1 F12000
G1 X120.659 Y121.469 E.00995
G1 X120.341 Y121.787 E.01165
G1 X120.341 Y129.818 E.20806
G1 X120.659 Y129.5 E.01165
G1 X120.659 Y121.913 E.19656
; WIPE_START
G1 X120.659 Y123.913 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X128.129 Y122.347 Z1.6 F30000
G1 X157.231 Y116.244 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40146
; LAYER_HEIGHT: 0.4
G1 F3000
G1 X139.866 Y133.609 E1.26654
G2 X139.971 Y132.866 I-1.81 J-.634 E.03895
G1 X157.028 Y115.808 E1.24414
G1 X157.028 Y115.169 E.03293
G1 X139.971 Y132.227 E1.24413
G1 X139.971 Y131.589 E.03293
G1 X157.028 Y114.531 E1.24413
G1 X157.028 Y113.893 E.03293
G1 X139.971 Y130.95 E1.24413
G1 X139.971 Y130.312 E.03293
G1 X157.028 Y113.254 E1.24412
G1 X157.028 Y112.616 E.03293
G1 X139.971 Y129.673 E1.24412
G1 X139.971 Y129.034 E.03293
G1 X157.028 Y111.977 E1.24411
G1 X157.028 Y111.339 E.03293
G1 X139.971 Y128.396 E1.24411
G1 X139.971 Y127.757 E.03293
G1 X157.028 Y110.7 E1.24411
G1 X157.028 Y110.062 E.03293
G1 X139.971 Y127.119 E1.2441
G1 X139.971 Y126.48 E.03293
G1 X157.028 Y109.423 E1.2441
G1 X157.028 Y108.785 E.03293
G1 X139.971 Y125.842 E1.24409
G1 X139.971 Y125.203 E.03293
G1 X157.028 Y108.146 E1.24409
G1 X157.028 Y107.508 E.03293
G1 X139.971 Y124.565 E1.24408
G1 X139.971 Y123.926 E.03293
G1 X157.028 Y106.87 E1.24408
G1 X157.028 Y106.231 E.03293
G1 X139.971 Y123.288 E1.24408
G1 X139.971 Y122.649 E.03293
G1 X157.028 Y105.593 E1.24407
G1 X157.028 Y104.954 E.03293
G1 X139.972 Y122.011 E1.24407
G1 X139.972 Y121.372 E.03293
G1 X157.028 Y104.316 E1.24406
G1 X157.028 Y103.677 E.03293
G1 X139.972 Y120.734 E1.24406
G1 X139.972 Y120.095 E.03293
G1 X157.028 Y103.039 E1.24406
G1 X157.028 Y102.4 E.03293
G1 X139.972 Y119.457 E1.24405
G2 X139.958 Y118.832 I-3.048 J-.246 E.03229
G1 X157.028 Y101.762 E1.24505
G1 X157.028 Y101.123 E.03293
G1 X139.841 Y118.31 E1.25357
G2 X139.622 Y117.891 I-1.147 J.333 E.02456
G1 X157.028 Y100.485 E1.26957
G1 X157.028 Y99.846 E.03293
G1 X139.326 Y117.549 E1.29117
G2 X138.957 Y117.279 I-.851 J.778 E.02372
G1 X157.028 Y99.208 E1.31807
G1 X157.028 Y98.57 E.03293
G1 X138.504 Y117.094 E1.35112
G2 X137.923 Y117.037 I-.432 J1.409 E.03032
G1 X157.028 Y97.931 E1.39352
G1 X157.028 Y97.293 E.03293
G1 X134.972 Y119.349 E1.60874
G2 X134.948 Y118.734 I-3.003 J-.192 E.03178
G1 X157.028 Y96.654 E1.61047
G1 X157.028 Y96.016 E.03293
G1 X134.809 Y118.235 E1.62058
G2 X134.578 Y117.827 I-1.123 J.368 E.02431
G1 X157.028 Y95.377 E1.63744
G1 X157.028 Y94.739 E.03293
G1 X134.271 Y117.496 E1.65983
G1 X133.89 Y117.239 E.02372
G1 X157.028 Y94.1 E1.68765
G1 X157.028 Y93.462 E.03293
G1 X133.412 Y117.078 E1.72249
G2 X132.812 Y117.04 I-.419 J1.839 E.03115
G1 X157.028 Y92.823 E1.76626
G1 X157.028 Y92.185 E.03293
G1 X129.972 Y119.241 E1.97342
G2 X129.938 Y118.637 I-2.957 J-.138 E.03129
G1 X157.028 Y91.546 E1.97589
G1 X157.028 Y90.908 E.03293
G1 X129.777 Y118.159 E1.9876
G1 X129.734 Y118.056 E.00577
G1 X129.535 Y117.763 E.01826
G1 X156.727 Y90.57 E1.98338
G3 X155.992 Y90.667 I-.892 J-3.924 E.03832
G1 X129.214 Y117.445 E1.95311
G1 X128.9 Y117.243 E.01925
G1 X128.812 Y117.208 E.00488
G1 X155.419 Y90.602 E1.94061
G3 X155.007 Y90.474 I.215 J-1.427 E.02234
G1 X154.935 Y90.447 E.00395
G1 X128.321 Y117.062 E1.94118
G1 X128.147 Y117.031 E.00908
G1 X127.688 Y117.056 E.02374
G1 X154.525 Y90.219 E1.95743
M73 P58 R9
G3 X154.166 Y89.939 I.608 J-1.147 E.02358
G1 X124.972 Y119.134 E2.12938
G2 X124.934 Y118.611 I-4.692 J.073 E.02703
G1 X124.918 Y118.548 E.00333
G1 X153.863 Y89.604 E2.11113
G3 X153.642 Y89.245 I2.247 J-1.629 E.02176
G1 X153.623 Y89.206 E.00225
G1 X124.745 Y118.083 E2.10622
G1 X124.485 Y117.705 E.02368
G1 X153.441 Y88.749 E2.11192
G3 X153.335 Y88.218 I1.671 J-.607 E.02803
G1 X124.149 Y117.403 E2.12873
G2 X123.735 Y117.178 I-.762 J.908 E.02444
G1 X153.374 Y87.539 E2.16179
G3 X153.536 Y86.974 I2.265 J.341 E.03041
G1 X153.301 Y86.974 E.0121
G1 X123.229 Y117.046 E2.19336
G1 X123.147 Y117.031 E.00428
G1 X122.754 Y117.041 E.02027
G1 X122.548 Y117.088 E.01091
G1 X152.663 Y86.974 E2.19646
G1 X152.024 Y86.974 E.03293
G1 X119.972 Y119.026 E2.33781
G2 X119.908 Y118.508 I-3.115 J.12 E.02696
G1 X119.897 Y118.463 E.0024
G1 X151.386 Y86.974 E2.29673
G1 X150.747 Y86.974 E.03293
G1 X119.706 Y118.015 E2.26406
G1 X119.512 Y117.731 E.01772
G1 X119.431 Y117.651 E.00587
G1 X150.109 Y86.974 E2.23756
G1 X149.47 Y86.974 E.03293
G1 X119.083 Y117.361 E2.21636
G2 X118.658 Y117.148 I-.739 J.945 E.0247
G1 X148.832 Y86.974 E2.20082
G1 X148.193 Y86.973 E.03293
G1 X118.136 Y117.031 E2.19234
G2 X117.409 Y117.12 I-.145 J1.843 E.03802
G1 X147.555 Y86.973 E2.1988
G1 X146.917 Y86.973 E.03293
G1 X98.972 Y134.918 E3.49696
G1 X98.972 Y135.557 E.03293
G1 X116.122 Y118.406 E1.25092
G1 X116.104 Y118.461 E.00296
M73 P59 R9
G2 X116.029 Y119.138 I2.746 J.645 E.03521
G1 X98.972 Y136.195 E1.24414
G1 X98.972 Y136.834 E.03293
G1 X116.029 Y119.776 E1.24413
G1 X116.029 Y120.415 E.03293
G1 X98.972 Y137.472 E1.24413
G1 X98.972 Y138.111 E.03293
G1 X116.029 Y121.053 E1.24413
G1 X116.029 Y121.692 E.03293
G1 X98.972 Y138.749 E1.24412
G1 X98.972 Y139.388 E.03293
G1 X116.029 Y122.33 E1.24412
G1 X116.029 Y122.969 E.03293
G1 X98.972 Y140.026 E1.24411
G1 X98.972 Y140.664 E.03293
G1 X116.029 Y123.607 E1.24411
G1 X116.029 Y124.246 E.03293
G1 X98.972 Y141.303 E1.24411
G1 X98.972 Y141.941 E.03293
G1 X116.029 Y124.884 E1.2441
G1 X116.029 Y125.523 E.03293
G1 X98.972 Y142.58 E1.2441
G1 X98.972 Y143.218 E.03293
G1 X116.029 Y126.161 E1.24409
G1 X116.029 Y126.8 E.03293
G1 X98.972 Y143.857 E1.24409
G1 X98.972 Y144.495 E.03293
G1 X116.029 Y127.438 E1.24408
G1 X116.029 Y128.077 E.03293
G1 X98.972 Y145.134 E1.24408
G1 X98.972 Y145.772 E.03293
G1 X116.029 Y128.715 E1.24408
G1 X116.029 Y129.354 E.03293
G1 X98.972 Y146.411 E1.24407
G1 X98.972 Y147.049 E.03293
G1 X116.028 Y129.992 E1.24407
G1 X116.028 Y130.631 E.03293
G1 X98.972 Y147.687 E1.24406
G1 X98.972 Y148.326 E.03293
G1 X116.028 Y131.269 E1.24406
G1 X116.028 Y131.908 E.03293
G1 X98.972 Y148.964 E1.24406
M73 P60 R9
G1 X98.972 Y149.603 E.03293
G1 X116.028 Y132.546 E1.24405
G2 X116.042 Y133.171 I3.046 J.244 E.03227
G1 X98.972 Y150.241 E1.24507
G1 X98.972 Y150.88 E.03293
G1 X116.158 Y133.694 E1.25352
G1 X116.181 Y133.767 E.00396
G1 X116.373 Y134.117 E.02061
G1 X98.972 Y151.518 E1.26919
G1 X98.972 Y152.157 E.03293
G1 X116.674 Y134.455 E1.29112
G2 X117.048 Y134.719 I.841 J-.792 E.02378
G1 X98.972 Y152.795 E1.3184
G1 X98.972 Y153.434 E.03293
G1 X117.504 Y134.901 E1.3517
G1 X117.657 Y134.944 E.00821
G1 X118.073 Y134.971 E.02149
G1 X98.972 Y154.072 E1.3932
G1 X98.972 Y154.711 E.03293
G1 X121.028 Y132.654 E1.60874
G2 X121.052 Y133.269 I3.001 J.19 E.03177
G1 X98.972 Y155.349 E1.61049
G1 X98.972 Y155.987 E.03293
G1 X121.185 Y133.775 E1.62015
G1 X121.369 Y134.112 E.01983
G1 X121.422 Y134.176 E.00428
G1 X98.972 Y156.626 E1.63746
G1 X98.972 Y157.264 E.03293
G1 X121.733 Y134.503 E1.66017
G2 X122.119 Y134.756 I.818 J-.826 E.02394
G1 X98.972 Y157.903 E1.68828
G1 X98.972 Y158.541 E.03293
M73 P60 R8
G1 X122.588 Y134.925 E1.72251
G2 X123.196 Y134.955 I.413 J-2.157 E.0315
G1 X98.972 Y159.18 E1.76687
G1 X98.972 Y159.818 E.03293
G1 X126.028 Y132.762 E1.97342
G2 X126.053 Y133.277 I2.518 J.136 E.02665
G1 X126.062 Y133.366 E.00462
G1 X98.972 Y160.457 E1.97591
G1 X98.972 Y161.095 E.03293
G1 X126.223 Y133.844 E1.98761
G2 X126.471 Y134.234 I1.089 J-.419 E.02401
G1 X99.275 Y161.43 E1.98361
G3 X99.827 Y161.332 I.679 J2.211 E.029
G1 X100.006 Y161.338 E.00922
G1 X126.793 Y134.551 E1.95381
G2 X127.19 Y134.792 I.796 J-.859 E.02412
G1 X100.579 Y161.403 E1.94091
G3 X101.065 Y161.556 I-.181 J1.42 E.02639
M73 P61 R8
G1 X127.675 Y134.946 E1.94089
G2 X128.319 Y134.94 I.3 J-2.47 E.03332
G1 X101.478 Y161.781 E1.9577
G3 X101.83 Y162.067 I-.647 J1.155 E.02352
G1 X131.028 Y132.87 E2.12961
G2 X131.084 Y133.453 I2.927 J.016 E.03026
G1 X102.132 Y162.404 E2.11166
G3 X102.377 Y162.798 I-1.023 J.909 E.02402
G1 X131.261 Y133.914 E2.10671
G2 X131.52 Y134.293 I1.067 J-.453 E.02384
G1 X102.555 Y163.258 E2.11261
G3 X102.659 Y163.792 I-1.458 J.56 E.02824
G1 X131.853 Y134.598 E2.12934
G1 X131.929 Y134.659 E.00498
G1 X132.261 Y134.829 E.01926
G1 X102.632 Y164.458 E2.16104
G3 X102.464 Y165.028 I-2.351 J-.383 E.03076
G1 X102.7 Y165.028 E.01217
G1 X132.775 Y134.953 E2.19358
G2 X133.44 Y134.925 I.262 J-1.657 E.03453
G1 X103.339 Y165.028 E2.19557
G1 X103.977 Y165.028 E.03293
G1 X136.028 Y132.977 E2.33771
G2 X136.109 Y133.535 I2.475 J-.074 E.02912
G1 X104.616 Y165.028 E2.29704
G1 X105.254 Y165.028 E.03293
G1 X136.299 Y133.984 E2.2643
G2 X136.497 Y134.265 I.796 J-.35 E.01788
G1 X136.569 Y134.351 E.0058
G1 X105.893 Y165.028 E2.23748
G1 X106.531 Y165.028 E.03293
G1 X136.913 Y134.646 E2.21599
G1 X137.342 Y134.856 E.02462
G1 X107.17 Y165.028 E2.2007
G1 X107.808 Y165.028 E.03293
G1 X137.875 Y134.961 E2.19304
G1 X138.049 Y134.974 E.00899
G1 X138.44 Y134.925 E.0203
G1 X138.606 Y134.869 E.00904
G1 X108.446 Y165.028 E2.19974
G1 X109.085 Y165.028 E.03293
G1 X157.028 Y117.085 E3.49685
G1 X157.028 Y117.723 E.03293
G1 X109.723 Y165.028 E3.45029
G1 X110.362 Y165.028 E.03293
G1 X157.028 Y118.362 E3.40372
G1 X157.028 Y119 E.03293
M73 P62 R8
G1 X111 Y165.028 E3.35715
G1 X111.639 Y165.028 E.03293
G1 X157.028 Y119.639 E3.31058
G1 X157.028 Y120.277 E.03293
G1 X112.277 Y165.028 E3.26402
G1 X112.916 Y165.028 E.03293
G1 X157.028 Y120.916 E3.21745
G1 X157.028 Y121.554 E.03293
G1 X113.554 Y165.028 E3.17088
G1 X114.193 Y165.028 E.03293
G1 X157.028 Y122.193 E3.12431
G1 X157.028 Y122.831 E.03293
G1 X114.831 Y165.028 E3.07775
G1 X115.47 Y165.028 E.03293
G1 X157.028 Y123.469 E3.03118
G1 X157.028 Y124.108 E.03293
G1 X116.108 Y165.028 E2.98461
G1 X116.746 Y165.028 E.03293
G1 X157.028 Y124.746 E2.93804
G1 X157.028 Y125.385 E.03293
G1 X117.385 Y165.028 E2.89148
G1 X118.023 Y165.028 E.03293
G1 X157.028 Y126.023 E2.84491
G1 X157.028 Y126.662 E.03293
G1 X118.662 Y165.028 E2.79834
G1 X119.3 Y165.028 E.03293
G1 X157.028 Y127.3 E2.75177
G1 X157.028 Y127.939 E.03293
G1 X119.939 Y165.028 E2.70521
G1 X120.577 Y165.028 E.03293
G1 X157.028 Y128.577 E2.65864
G1 X157.028 Y129.216 E.03293
G1 X121.216 Y165.028 E2.61207
G1 X121.854 Y165.028 E.03293
G1 X157.028 Y129.854 E2.5655
G1 X157.028 Y130.493 E.03293
G1 X122.493 Y165.028 E2.51894
M73 P63 R8
G1 X123.131 Y165.028 E.03293
G1 X157.028 Y131.131 E2.47237
G1 X157.028 Y131.769 E.03293
G1 X123.77 Y165.028 E2.4258
G1 X124.408 Y165.028 E.03293
G1 X157.028 Y132.408 E2.37923
G1 X157.028 Y133.046 E.03293
G1 X125.046 Y165.028 E2.33266
G1 X125.685 Y165.028 E.03293
G1 X157.028 Y133.685 E2.2861
G1 X157.028 Y134.323 E.03293
G1 X126.323 Y165.028 E2.23953
G1 X126.962 Y165.028 E.03293
G1 X157.028 Y134.962 E2.19296
G1 X157.028 Y135.6 E.03293
G1 X127.6 Y165.028 E2.14639
G1 X128.239 Y165.028 E.03293
G1 X157.028 Y136.239 E2.09983
G1 X157.028 Y136.877 E.03293
G1 X128.877 Y165.028 E2.05326
G1 X129.516 Y165.028 E.03293
G1 X157.028 Y137.516 E2.00669
G1 X157.028 Y138.154 E.03293
G1 X130.154 Y165.028 E1.96012
M73 P64 R8
G1 X130.793 Y165.028 E.03293
G1 X157.028 Y138.793 E1.91356
G1 X157.028 Y139.431 E.03293
G1 X131.431 Y165.028 E1.86699
G1 X132.069 Y165.028 E.03293
G1 X157.028 Y140.069 E1.82042
G1 X157.028 Y140.708 E.03293
G1 X132.708 Y165.028 E1.77385
G1 X133.346 Y165.028 E.03293
G1 X157.028 Y141.346 E1.72729
G1 X157.028 Y141.985 E.03293
G1 X133.985 Y165.028 E1.68072
G1 X134.623 Y165.028 E.03293
G1 X157.028 Y142.623 E1.63415
G1 X157.028 Y143.262 E.03293
G1 X135.262 Y165.028 E1.58758
G1 X135.9 Y165.028 E.03293
G1 X157.028 Y143.9 E1.54102
G1 X157.028 Y144.539 E.03293
G1 X136.539 Y165.028 E1.49445
G1 X137.177 Y165.028 E.03293
G1 X157.028 Y145.177 E1.44788
G1 X157.028 Y145.816 E.03293
G1 X137.816 Y165.028 E1.40131
M73 P65 R8
G1 X138.454 Y165.028 E.03293
G1 X157.028 Y146.454 E1.35474
M73 P65 R7
G1 X157.028 Y147.093 E.03293
G1 X139.093 Y165.028 E1.30818
G1 X139.731 Y165.028 E.03293
G1 X157.028 Y147.731 E1.26161
G1 X157.028 Y148.369 E.03293
G1 X140.369 Y165.028 E1.21504
G1 X141.008 Y165.028 E.03293
G1 X157.028 Y149.008 E1.16848
G1 X157.028 Y149.646 E.03293
G1 X141.646 Y165.028 E1.12191
G1 X142.285 Y165.028 E.03293
G1 X157.028 Y150.285 E1.07534
G1 X157.028 Y150.923 E.03293
G1 X142.923 Y165.028 E1.02877
G1 X143.562 Y165.028 E.03293
G1 X157.028 Y151.562 E.9822
G1 X157.028 Y152.2 E.03293
G1 X144.2 Y165.028 E.93564
G1 X144.839 Y165.028 E.03293
G1 X157.028 Y152.839 E.88907
G1 X157.028 Y153.477 E.03293
G1 X145.477 Y165.028 E.8425
G1 X146.116 Y165.028 E.03293
G1 X157.028 Y154.116 E.79593
G1 X157.028 Y154.754 E.03293
G1 X146.754 Y165.028 E.74937
G1 X147.393 Y165.028 E.03293
G1 X157.028 Y155.393 E.7028
G1 X157.028 Y156.031 E.03293
G1 X148.031 Y165.028 E.65623
M73 P66 R7
G1 X148.669 Y165.028 E.03293
G1 X157.028 Y156.669 E.60966
G1 X157.028 Y157.308 E.03293
G1 X149.308 Y165.028 E.5631
G1 X149.946 Y165.028 E.03293
G1 X157.028 Y157.946 E.51653
G1 X157.028 Y158.585 E.03293
G1 X150.585 Y165.028 E.46996
G1 X151.223 Y165.028 E.03293
G1 X157.028 Y159.223 E.42339
G1 X157.028 Y159.862 E.03293
G1 X155.519 Y161.371 E.11011
G3 X156.183 Y161.345 I.414 J2.049 E.03446
G1 X157.028 Y160.5 E.06162
G1 X157.028 Y161.139 E.03293
G1 X156.568 Y161.599 E.03355
; WIPE_START
G1 X157.028 Y161.139 E-.24719
G1 X157.028 Y160.5 E-.24261
G1 X156.525 Y161.003 E-.27019
; WIPE_END
G1 E-.04 F1800
G1 X153.656 Y163.234 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
G1 F3000
G1 X151.862 Y165.028 E.13087
G1 X152.5 Y165.028 E.03293
G1 X153.335 Y164.193 E.06088
G2 X153.438 Y164.729 I1.595 J-.031 E.02824
G1 X152.936 Y165.231 E.03663
; WIPE_START
G1 X153.438 Y164.729 E-.26988
G1 X153.39 Y164.578 E-.06015
G1 X153.335 Y164.193 E-.14755
G1 X152.809 Y164.719 E-.28242
; WIPE_END
G1 E-.04 F1800
G1 X154.409 Y165.415 Z1.6 F30000
G1 Z1.2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.116568
; LAYER_HEIGHT: 0.2
G1 F15000
G1 X154.509 Y165.549 E.00101
G1 X154.62 Y165.594 E.00072
; WIPE_START
G1 X154.509 Y165.549 E-.31578
G1 X154.409 Y165.415 E-.44422
; WIPE_END
G1 E-.04 F1800
G1 X146.787 Y165.009 Z1.6 F30000
G1 X98.545 Y162.444 Z1.6
G1 Z1.2
G1 E.8 F1800
; LINE_WIDTH: 0.113703
G1 F15000
G1 X98.445 Y162.521 E.00073
G1 X98.406 Y162.62 E.00061
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X98.445 Y162.521 E-.3474
G1 X98.545 Y162.444 E-.4126
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 7/25
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.6 I.833 J.888 P1  F30000
G1 X129.561 Y133.347 Z1.6
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X129.552 Y133.395 E.00162
G3 X126.398 Y133.015 I-1.551 J-.403 E.15275
G1 X126.399 Y118.92 E.46756
G3 X127.8 Y117.41 I1.607 J.086 E.07416
G3 X129.602 Y118.985 I.196 J1.594 E.08957
G1 X129.601 Y133.08 E.46756
G1 X129.57 Y133.287 E.00696
M204 S250
M73 P67 R7
G1 X129.174 Y133.289 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X129.172 Y133.298 E.00031
G3 X126.79 Y133.005 I-1.171 J-.304 E.10703
G1 X126.791 Y118.94 E.43221
G3 X127.849 Y117.799 I1.213 J.065 E.05187
G3 X129.21 Y118.995 I.148 J1.204 E.06284
G1 X129.209 Y133.06 E.43221
G1 X129.183 Y133.229 E.00524
; WIPE_START
M204 S10000
G1 X129.172 Y133.298 E-.02658
G1 X129.09 Y133.525 E-.09162
G1 X128.978 Y133.713 E-.08321
G1 X128.845 Y133.866 E-.0771
G1 X128.657 Y134.017 E-.09152
G1 X128.462 Y134.118 E-.08327
G1 X128.269 Y134.18 E-.077
G1 X128.03 Y134.21 E-.09165
G1 X127.79 Y134.192 E-.09153
G1 X127.672 Y134.159 E-.04652
; WIPE_END
G1 E-.04 F1800
G1 X131.657 Y133.869 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X131.526 Y133.621 E.00929
G3 X131.398 Y133.015 I1.474 J-.629 E.02068
G1 X131.399 Y118.92 E.46757
G3 X132.8 Y117.41 I1.607 J.086 E.07416
G3 X134.602 Y118.985 I.196 J1.594 E.08957
G1 X134.601 Y133.08 E.46756
G3 X131.692 Y133.918 I-1.6 J-.088 E.13137
M204 S250
G1 X132.003 Y133.68 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X131.79 Y133.005 I.997 J-.686 E.02205
G1 X131.791 Y118.939 E.43221
G3 X132.849 Y117.799 I1.213 J.065 E.05187
G3 X134.21 Y118.995 I.148 J1.204 E.06284
G1 X134.209 Y133.06 E.43221
G3 X132.038 Y133.728 I-1.208 J-.067 E.09054
; WIPE_START
M204 S10000
G1 X131.885 Y133.47 E-.11422
G1 X131.814 Y133.24 E-.09147
G1 X131.79 Y133.005 E-.08959
G1 X131.79 Y131.782 E-.46472
; WIPE_END
G1 E-.04 F1800
G1 X134.882 Y124.804 Z1.8 F30000
G1 X138.158 Y117.408 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X138.434 Y117.458 E.0093
G3 X139.602 Y118.985 I-.437 J1.545 E.06838
G1 X139.601 Y133.08 E.46755
G3 X136.398 Y133.015 I-1.6 J-.088 E.16335
G1 X136.399 Y118.92 E.46755
G3 X137.8 Y117.41 I1.607 J.086 E.07416
G3 X138.099 Y117.401 I.196 J1.594 E.00991
M204 S250
G1 X138.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X139.21 Y118.995 I-.093 J1.209 E.05543
G1 X139.209 Y133.06 E.43219
G3 X136.79 Y133.005 I-1.208 J-.067 E.11445
G1 X136.791 Y118.939 E.43219
G3 X137.849 Y117.799 I1.213 J.065 E.05187
G3 X138.03 Y117.791 I.148 J1.204 E.00558
; WIPE_START
M204 S10000
G1 X138.328 Y117.835 E-.11422
G1 X138.552 Y117.923 E-.0916
G1 X138.755 Y118.054 E-.09154
G1 X138.927 Y118.222 E-.09165
G1 X139.063 Y118.421 E-.09155
G1 X139.156 Y118.643 E-.09154
G1 X139.21 Y118.995 E-.13522
G1 X139.21 Y119.134 E-.05267
; WIPE_END
G1 E-.04 F1800
G1 X133.732 Y124.449 Z1.8 F30000
G1 X124.56 Y133.348 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X124.552 Y133.395 E.00157
G3 X121.398 Y133.015 I-1.551 J-.403 E.15275
G1 X121.399 Y118.92 E.46756
G3 X122.8 Y117.41 I1.607 J.086 E.07416
G3 X124.602 Y118.985 I.196 J1.594 E.08957
G1 X124.601 Y133.08 E.46757
G1 X124.569 Y133.289 E.00701
M204 S250
G1 X124.174 Y133.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X124.172 Y133.298 E.00026
G3 X121.79 Y133.005 I-1.171 J-.304 E.10703
G1 X121.791 Y118.94 E.43221
G3 X122.849 Y117.799 I1.213 J.065 E.05187
G3 X124.21 Y118.995 I.148 J1.204 E.06284
G1 X124.209 Y133.061 E.43221
G1 X124.183 Y133.231 E.00529
; WIPE_START
M204 S10000
G1 X124.172 Y133.298 E-.02594
G1 X124.09 Y133.525 E-.09162
G1 X123.978 Y133.713 E-.08321
G1 X123.845 Y133.866 E-.0771
G1 X123.657 Y134.017 E-.09152
G1 X123.462 Y134.118 E-.08327
G1 X123.269 Y134.18 E-.077
G1 X123.03 Y134.21 E-.09165
G1 X122.79 Y134.192 E-.09153
G1 X122.67 Y134.158 E-.04716
; WIPE_END
G1 E-.04 F1800
G1 X120.685 Y126.789 Z1.8 F30000
G1 X118.158 Y117.408 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.434 Y117.458 E.0093
G3 X119.602 Y118.985 I-.437 J1.545 E.06838
G1 X119.601 Y133.08 E.46755
G3 X116.398 Y133.015 I-1.6 J-.088 E.16335
G1 X116.399 Y118.92 E.46755
G3 X117.8 Y117.41 I1.607 J.086 E.07416
G3 X118.099 Y117.401 I.196 J1.594 E.00991
M204 S250
G1 X118.09 Y117.794 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G3 X119.21 Y118.995 I-.093 J1.209 E.05543
G1 X119.209 Y133.061 E.43219
G3 X116.79 Y133.005 I-1.208 J-.067 E.11445
G1 X116.791 Y118.94 E.43219
G3 X117.849 Y117.799 I1.213 J.065 E.05187
G3 X118.03 Y117.791 I.148 J1.204 E.00558
; WIPE_START
M204 S10000
G1 X118.328 Y117.835 E-.11422
G1 X118.552 Y117.923 E-.0916
G1 X118.755 Y118.054 E-.09154
G1 X118.927 Y118.222 E-.0916
G1 X119.063 Y118.421 E-.0916
G1 X119.156 Y118.643 E-.09154
G1 X119.21 Y118.995 E-.13522
G1 X119.21 Y119.134 E-.05268
; WIPE_END
G1 E-.04 F1800
G1 X115.446 Y112.494 Z1.8 F30000
G1 X102.098 Y88.944 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X102.202 Y88.64 E.01067
G2 X102.11 Y87.078 I-2.221 J-.654 E.05295
G2 X101.849 Y86.602 I-3.661 J1.696 E.01801
G1 X154.161 Y86.604 E1.73527
G2 X157.398 Y89.842 I1.851 J1.386 E.21908
G1 X157.398 Y162.162 E2.39901
G2 X153.943 Y165.034 I-1.391 J1.841 E.2052
G1 X154.147 Y165.398 E.01384
G1 X101.838 Y165.398 E1.73522
G2 X98.909 Y161.973 I-1.84 J-1.391 E.20734
G1 X98.602 Y162.151 E.01175
G1 X98.602 Y89.846 E2.39847
G2 X102.065 Y88.994 I1.379 J-1.86 E.13504
M204 S250
G1 X101.662 Y88.938 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X101.723 Y88.803 E.00456
G2 X100.707 Y86.227 I-1.727 J-.807 E.09523
G3 X101.003 Y86.21 I.285 J2.395 E.0091
G1 X155.088 Y86.212 E1.6619
G3 X155.296 Y86.226 I-.01 J1.698 E.00638
G2 X157.774 Y88.704 I.706 J1.772 E.23181
G3 X157.79 Y89.003 I-3.241 J.327 E.0092
G1 X157.79 Y162.997 E2.27364
G3 X157.774 Y163.295 I-3.287 J-.029 E.00917
G2 X155.295 Y165.774 I-1.774 J.705 E.23201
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
G3 X154.997 Y165.79 I-.327 J-3.263 E.00916
G1 X101.003 Y165.79 E1.6591
G3 X100.706 Y165.774 I.031 J-3.316 E.00912
G2 X98.226 Y163.296 I-.706 J-1.773 E.23198
G3 X98.21 Y162.997 I3.261 J-.328 E.00921
G1 X98.21 Y89.003 E2.27364
G3 X98.226 Y88.705 I3.289 J.029 E.00917
G2 X101.626 Y88.985 I1.77 J-.709 E.12976
; WIPE_START
M204 S10000
G1 X101.723 Y88.803 E-.07862
G1 X101.833 Y88.537 E-.10939
G1 X101.877 Y88.356 E-.07045
G1 X101.907 Y88.104 E-.09658
G1 X101.906 Y87.877 E-.08638
G1 X101.866 Y87.594 E-.10859
G1 X101.75 Y87.234 E-.14351
G1 X101.668 Y87.08 E-.06647
; WIPE_END
G1 E-.04 F1800
G1 X101.573 Y86.565 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.113944
G1 F15000
G1 X101.485 Y86.448 E.00085
G1 X101.38 Y86.406 E.00066
; WIPE_START
G1 X101.485 Y86.448 E-.33161
G1 X101.573 Y86.565 E-.42839
; WIPE_END
G1 E-.04 F1800
G1 X98.544 Y89.556 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; LINE_WIDTH: 0.110315
G1 F15000
G1 X98.406 Y89.446 E.00097
; WIPE_START
G1 X98.544 Y89.556 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X106.17 Y89.242 Z1.8 F30000
G1 X153.644 Y87.289 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42057
G1 F15000
G1 X153.293 Y86.938 E.01528
G1 X152.759 Y86.938 E.01644
G1 X153.405 Y87.584 E.02813
G2 X153.369 Y88.082 I1.557 J.363 E.01543
G1 X152.225 Y86.938 E.04981
G1 X151.691 Y86.937 E.01644
G1 X153.748 Y88.995 E.08953
; WIPE_START
G1 X152.334 Y87.581 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X157.594 Y89.44 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.107258
G1 F15000
G1 X157.474 Y89.537 E.00081
; WIPE_START
G1 X157.594 Y89.44 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X157.234 Y90.879 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42057
G1 F15000
G1 X156.848 Y90.493 E.01681
G1 X156.417 Y90.595 E.01365
G1 X157.065 Y91.243 E.02821
G1 X157.065 Y91.777 E.01644
G1 X155.913 Y90.626 E.0501
G1 X155.784 Y90.628 E.00398
G1 X155.385 Y90.564 E.01245
G1 X155.285 Y90.532 E.00322
G1 X157.065 Y92.312 E.07744
G1 X157.065 Y92.846 E.01644
G1 X151.157 Y86.937 E.25713
G1 X150.622 Y86.937 E.01644
G1 X157.065 Y93.38 E.28037
G1 X157.065 Y93.914 E.01644
G1 X150.088 Y86.937 E.30362
G1 X149.554 Y86.937 E.01644
G1 X157.065 Y94.448 E.32686
G1 X157.065 Y94.982 E.01644
G1 X149.02 Y86.937 E.3501
G1 X148.486 Y86.937 E.01644
G1 X157.065 Y95.516 E.37335
G1 X157.065 Y96.05 E.01644
G1 X147.952 Y86.937 E.39659
G1 X147.418 Y86.937 E.01644
G1 X157.065 Y96.584 E.41984
G1 X157.065 Y97.118 E.01644
G1 X146.884 Y86.937 E.44308
G1 X146.35 Y86.937 E.01644
G1 X157.065 Y97.652 E.46633
G1 X157.065 Y98.186 E.01644
G1 X145.816 Y86.937 E.48957
G1 X145.281 Y86.937 E.01644
G1 X157.065 Y98.72 E.51281
G1 X157.065 Y99.255 E.01644
G1 X144.747 Y86.937 E.53606
G1 X144.213 Y86.937 E.01644
G1 X157.065 Y99.789 E.5593
G1 X157.065 Y100.323 E.01644
G1 X143.679 Y86.937 E.58255
G1 X143.145 Y86.937 E.01644
G1 X157.065 Y100.857 E.60579
G1 X157.065 Y101.391 E.01644
G1 X142.611 Y86.937 E.62904
G1 X142.077 Y86.937 E.01644
G1 X157.065 Y101.925 E.65228
G1 X157.065 Y102.459 E.01644
G1 X141.543 Y86.937 E.67553
G1 X141.009 Y86.937 E.01644
G1 X157.065 Y102.993 E.69877
G1 X157.065 Y103.527 E.01644
G1 X140.474 Y86.937 E.72201
G1 X139.94 Y86.937 E.01644
G1 X157.065 Y104.061 E.74526
G1 X157.065 Y104.595 E.01644
G1 X139.406 Y86.937 E.7685
G1 X138.872 Y86.937 E.01644
G1 X157.065 Y105.129 E.79175
G1 X157.065 Y105.663 E.01644
G1 X138.338 Y86.937 E.81499
G1 X137.804 Y86.937 E.01644
G1 X157.065 Y106.198 E.83824
G1 X157.065 Y106.732 E.01644
G1 X137.27 Y86.937 E.86148
G1 X136.736 Y86.937 E.01644
G1 X157.065 Y107.266 E.88472
G1 X157.065 Y107.8 E.01644
G1 X136.202 Y86.937 E.90797
G1 X135.668 Y86.937 E.01644
G1 X157.065 Y108.334 E.93121
G1 X157.065 Y108.868 E.01644
G1 X135.133 Y86.937 E.95446
G1 X134.599 Y86.937 E.01644
G1 X157.065 Y109.402 E.9777
G1 X157.065 Y109.936 E.01644
G1 X134.065 Y86.937 E1.00095
G1 X133.531 Y86.937 E.01644
G1 X157.065 Y110.47 E1.02419
G1 X157.065 Y111.004 E.01644
G1 X132.997 Y86.937 E1.04743
G1 X132.463 Y86.937 E.01644
G1 X157.065 Y111.538 E1.07068
G1 X157.065 Y112.072 E.01644
G1 X131.929 Y86.937 E1.09392
G1 X131.395 Y86.937 E.01644
G1 X157.065 Y112.607 E1.11717
G1 X157.065 Y113.141 E.01644
G1 X130.861 Y86.937 E1.14041
G1 X130.327 Y86.937 E.01644
G1 X157.065 Y113.675 E1.16366
G1 X157.065 Y114.209 E.01644
G1 X129.792 Y86.937 E1.1869
G1 X129.258 Y86.937 E.01644
G1 X157.065 Y114.743 E1.21015
G1 X157.065 Y115.277 E.01644
G1 X128.724 Y86.937 E1.23339
G1 X128.19 Y86.936 E.01644
G1 X157.065 Y115.811 E1.25663
G1 X157.065 Y116.345 E.01644
G1 X127.656 Y86.936 E1.27988
G1 X127.122 Y86.936 E.01644
G1 X157.065 Y116.879 E1.30312
G1 X157.065 Y117.413 E.01644
G1 X126.588 Y86.936 E1.32637
G1 X126.054 Y86.936 E.01644
G1 X157.065 Y117.947 E1.34961
G1 X157.065 Y118.481 E.01644
G1 X125.52 Y86.936 E1.37286
G1 X124.986 Y86.936 E.01644
G1 X157.065 Y119.015 E1.3961
G1 X157.065 Y119.55 E.01644
G1 X124.451 Y86.936 E1.41935
G1 X123.917 Y86.936 E.01644
G1 X157.065 Y120.084 E1.44259
G1 X157.065 Y120.618 E.01644
G1 X123.383 Y86.936 E1.46583
G1 X122.849 Y86.936 E.01644
G1 X157.065 Y121.152 E1.48908
G1 X157.065 Y121.686 E.01644
G1 X122.315 Y86.936 E1.51232
G1 X121.781 Y86.936 E.01644
G1 X157.065 Y122.22 E1.53557
G1 X157.065 Y122.754 E.01644
G1 X121.247 Y86.936 E1.55881
G1 X120.713 Y86.936 E.01644
G1 X157.065 Y123.288 E1.58206
G1 X157.065 Y123.822 E.01644
G1 X120.179 Y86.936 E1.6053
G1 X119.645 Y86.936 E.01644
G1 X157.065 Y124.356 E1.62854
G1 X157.065 Y124.89 E.01644
G1 X119.11 Y86.936 E1.65179
G1 X118.576 Y86.936 E.01644
G1 X157.065 Y125.424 E1.67503
G1 X157.065 Y125.958 E.01644
G1 X118.042 Y86.936 E1.69828
G1 X117.508 Y86.936 E.01644
G1 X157.065 Y126.493 E1.72152
G1 X157.065 Y127.027 E.01644
G1 X116.974 Y86.936 E1.74477
M73 P68 R7
G1 X116.44 Y86.936 E.01644
G1 X157.065 Y127.561 E1.76801
G1 X157.065 Y128.095 E.01644
G1 X115.906 Y86.936 E1.79125
G1 X115.372 Y86.936 E.01644
G1 X157.065 Y128.629 E1.8145
G1 X157.065 Y129.163 E.01644
G1 X114.838 Y86.936 E1.83774
G1 X114.304 Y86.936 E.01644
G1 X157.065 Y129.697 E1.86099
G1 X157.065 Y130.231 E.01644
G1 X113.769 Y86.936 E1.88423
G1 X113.235 Y86.936 E.01644
G1 X157.065 Y130.765 E1.90748
G1 X157.065 Y131.299 E.01644
G1 X112.701 Y86.936 E1.93072
G1 X112.167 Y86.936 E.01644
G1 X157.065 Y131.833 E1.95397
G1 X157.065 Y132.367 E.01644
G1 X111.633 Y86.936 E1.97721
G1 X111.099 Y86.936 E.01644
G1 X157.065 Y132.901 E2.00045
G1 X157.065 Y133.436 E.01644
G1 X110.565 Y86.936 E2.0237
G1 X110.031 Y86.936 E.01644
G1 X157.065 Y133.97 E2.04694
G1 X157.065 Y134.504 E.01644
G1 X109.497 Y86.936 E2.07019
G1 X108.963 Y86.936 E.01644
G1 X157.065 Y135.038 E2.09343
G1 X157.065 Y135.572 E.01644
G1 X108.428 Y86.936 E2.11668
G1 X107.894 Y86.936 E.01644
G1 X138.029 Y117.071 E1.31149
G2 X137.55 Y117.125 I-.105 J1.217 E.01495
G1 X107.36 Y86.936 E1.31386
G1 X106.826 Y86.936 E.01644
G1 X137.152 Y117.261 E1.3198
G1 X136.822 Y117.465 E.01194
G1 X106.292 Y86.936 E1.32868
G1 X105.758 Y86.936 E.01644
G1 X136.55 Y117.728 E1.3401
G2 X136.327 Y118.038 I.71 J.748 E.01184
G1 X105.224 Y86.935 E1.35361
G1 X104.69 Y86.935 E.01644
G1 X136.163 Y118.408 E1.36972
G2 X136.072 Y118.852 I1.094 J.454 E.01402
G1 X104.156 Y86.935 E1.38903
G1 X103.622 Y86.935 E.01644
G1 X136.066 Y119.38 E1.412
G1 X136.066 Y119.914 E.01643
G1 X134.914 Y118.762 E.05012
G3 X134.935 Y119.317 I-2.69 J.38 E.01713
G1 X136.066 Y120.448 E.0492
G1 X136.066 Y120.982 E.01643
G1 X134.935 Y119.851 E.0492
G1 X134.935 Y120.385 E.01643
G1 X136.066 Y121.516 E.0492
G1 X136.066 Y122.05 E.01643
G1 X134.935 Y120.919 E.0492
G1 X134.935 Y121.453 E.01643
G1 X136.066 Y122.584 E.0492
G1 X136.066 Y123.118 E.01643
G1 X134.935 Y121.987 E.0492
G1 X134.935 Y122.522 E.01643
G1 X136.066 Y123.652 E.0492
G1 X136.065 Y124.186 E.01643
G1 X134.935 Y123.056 E.0492
G1 X134.935 Y123.59 E.01643
G1 X136.065 Y124.72 E.0492
G1 X136.065 Y125.254 E.01643
G1 X134.935 Y124.124 E.0492
G1 X134.935 Y124.658 E.01643
G1 X136.065 Y125.788 E.0492
G1 X136.065 Y126.322 E.01643
G1 X134.935 Y125.192 E.0492
G1 X134.935 Y125.726 E.01643
G1 X136.065 Y126.856 E.0492
G1 X136.065 Y127.39 E.01643
G1 X134.935 Y126.26 E.0492
G1 X134.935 Y126.794 E.01643
G1 X136.065 Y127.924 E.0492
G1 X136.065 Y128.458 E.01643
G1 X134.935 Y127.328 E.0492
G1 X134.935 Y127.862 E.01643
G1 X136.065 Y128.992 E.0492
G1 X136.065 Y129.526 E.01643
G1 X134.934 Y128.396 E.0492
G1 X134.934 Y128.93 E.01643
G1 X136.065 Y130.06 E.0492
G1 X136.065 Y130.594 E.01643
G1 X134.934 Y129.464 E.0492
G1 X134.934 Y129.998 E.01643
G1 X136.065 Y131.128 E.0492
G1 X136.065 Y131.662 E.01643
G1 X134.934 Y130.532 E.0492
G1 X134.934 Y131.066 E.01643
G1 X136.065 Y132.196 E.0492
G1 X136.065 Y132.731 E.01643
G1 X134.934 Y131.6 E.0492
G1 X134.934 Y132.134 E.01643
G1 X136.32 Y133.52 E.06032
; WIPE_START
G1 X134.934 Y132.134 E-.74489
G1 X134.934 Y132.094 E-.01511
; WIPE_END
G1 E-.04 F1800
G1 X137.481 Y134.681 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
G1 F15000
G1 X157.065 Y154.265 E.85231
G1 X157.065 Y153.73 E.01644
G1 X138.246 Y134.912 E.81898
G2 X138.678 Y134.809 I-.057 J-1.192 E.01372
G1 X157.065 Y153.196 E.80021
G1 X157.065 Y152.662 E.01644
G1 X139.037 Y134.635 E.78457
G1 X139.337 Y134.4 E.01171
G1 X157.065 Y152.128 E.77153
G1 X157.065 Y151.594 E.01644
G1 X139.582 Y134.112 E.76084
G1 X139.772 Y133.768 E.0121
G1 X157.065 Y151.06 E.75257
G1 X157.065 Y150.526 E.01644
G1 X139.896 Y133.357 E.74719
G2 X139.934 Y132.861 I-1.627 J-.374 E.01537
G1 X157.065 Y149.992 E.74553
G1 X157.065 Y149.458 E.01644
G1 X139.934 Y132.327 E.74553
G1 X139.934 Y131.793 E.01643
G1 X157.065 Y148.924 E.74553
G1 X157.065 Y148.39 E.01644
G1 X139.934 Y131.259 E.74553
G1 X139.934 Y130.725 E.01643
G1 X157.065 Y147.856 E.74552
G1 X157.065 Y147.322 E.01644
G1 X139.934 Y130.191 E.74552
G1 X139.934 Y129.657 E.01643
G1 X157.065 Y146.787 E.74552
G1 X157.065 Y146.253 E.01644
G1 X139.934 Y129.123 E.74552
G1 X139.934 Y128.589 E.01643
G1 X157.065 Y145.719 E.74552
G1 X157.065 Y145.185 E.01644
G1 X139.935 Y128.055 E.74551
G1 X139.935 Y127.521 E.01643
G1 X157.065 Y144.651 E.74551
G1 X157.065 Y144.117 E.01644
G1 X139.935 Y126.987 E.74551
G1 X139.935 Y126.453 E.01643
G1 X157.065 Y143.583 E.74551
G1 X157.065 Y143.049 E.01644
G1 X139.935 Y125.919 E.74551
G1 X139.935 Y125.385 E.01643
G1 X157.065 Y142.515 E.7455
G1 X157.065 Y141.981 E.01644
G1 X139.935 Y124.851 E.7455
G1 X139.935 Y124.317 E.01643
G1 X157.065 Y141.447 E.7455
G1 X157.065 Y140.913 E.01644
G1 X139.935 Y123.783 E.7455
G1 X139.935 Y123.249 E.01643
G1 X157.065 Y140.379 E.7455
G1 X157.065 Y139.844 E.01644
G1 X139.935 Y122.715 E.74549
G1 X139.935 Y122.181 E.01643
G1 X157.065 Y139.31 E.74549
M73 P69 R7
G1 X157.065 Y138.776 E.01644
G1 X139.935 Y121.647 E.74549
G1 X139.935 Y121.113 E.01643
G1 X157.065 Y138.242 E.74549
G1 X157.065 Y137.708 E.01644
G1 X139.935 Y120.579 E.74549
G1 X139.935 Y120.045 E.01643
G1 X157.065 Y137.174 E.74548
G1 X157.065 Y136.64 E.01644
G1 X139.935 Y119.511 E.74548
G1 X139.935 Y118.977 E.01643
G1 X157.234 Y136.276 E.75286
G1 X127.946 Y134.759 F30000
G1 F15000
G1 X154.833 Y161.646 E1.17012
G3 X155.216 Y161.495 I.592 J.941 E.01274
G1 X128.566 Y134.845 E1.1598
G2 X128.94 Y134.685 I-.281 J-1.174 E.01258
G1 X155.648 Y161.394 E1.16235
G3 X156.164 Y161.375 I.318 J1.678 E.01594
G1 X129.255 Y134.466 E1.17112
G2 X129.518 Y134.195 I-.585 J-.833 E.01169
G1 X156.815 Y161.492 E1.188
G1 X157.065 Y161.601 E.00837
G1 X157.065 Y161.208 E.0121
G1 X129.728 Y133.871 E1.18972
G1 X129.876 Y133.484 E.01273
G1 X157.065 Y160.674 E1.18329
G1 X157.065 Y160.139 E.01644
G1 X129.934 Y133.009 E1.18074
G1 X129.934 Y132.475 E.01643
G1 X157.234 Y159.775 E1.18812
G1 X157.234 Y154.968 F30000
G1 F15000
G1 X134.934 Y132.668 E.97052
G1 X134.921 Y133.189 E.01605
G1 X157.065 Y155.333 E.96369
G1 X157.065 Y155.867 E.01644
G1 X134.824 Y133.626 E.96793
G3 X134.655 Y133.991 I-1.022 J-.251 E.01246
G1 X157.065 Y156.401 E.97528
G1 X157.065 Y156.935 E.01644
G1 X134.429 Y134.299 E.98514
G3 X134.147 Y134.551 I-.81 J-.619 E.01171
G1 X157.065 Y157.469 E.99739
G1 X157.065 Y158.003 E.01644
G1 X133.813 Y134.752 E1.01192
G3 X133.418 Y134.891 I-1.239 J-2.888 E.0129
G1 X157.065 Y158.537 E1.02911
G1 X157.065 Y159.071 E.01644
G1 X132.737 Y134.744 E1.05875
; WIPE_START
G1 X134.151 Y136.158 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X131.259 Y133.266 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
G1 F15000
G1 X129.934 Y131.941 E.05767
G1 X129.934 Y131.407 E.01643
G1 X131.065 Y132.537 E.0492
G1 X131.065 Y132.003 E.01643
G1 X129.934 Y130.873 E.0492
G1 X129.934 Y130.339 E.01643
G1 X131.065 Y131.469 E.0492
G1 X131.065 Y130.935 E.01643
G1 X129.934 Y129.805 E.0492
G1 X129.934 Y129.271 E.01643
G1 X131.065 Y130.401 E.0492
G1 X131.065 Y129.867 E.01643
G1 X129.934 Y128.737 E.0492
G1 X129.935 Y128.203 E.01643
G1 X131.065 Y129.333 E.0492
G1 X131.065 Y128.799 E.01643
G1 X129.935 Y127.669 E.0492
G1 X129.935 Y127.134 E.01643
G1 X131.065 Y128.265 E.0492
G1 X131.065 Y127.731 E.01643
G1 X129.935 Y126.6 E.0492
G1 X129.935 Y126.066 E.01643
G1 X131.065 Y127.197 E.0492
G1 X131.065 Y126.663 E.01643
G1 X129.935 Y125.532 E.0492
M73 P69 R6
G1 X129.935 Y124.998 E.01643
G1 X131.065 Y126.129 E.0492
G1 X131.065 Y125.595 E.01643
G1 X129.935 Y124.464 E.0492
G1 X129.935 Y123.93 E.01643
G1 X131.065 Y125.061 E.0492
G1 X131.065 Y124.527 E.01643
G1 X129.935 Y123.396 E.0492
G1 X129.935 Y122.862 E.01643
G1 X131.065 Y123.993 E.0492
G1 X131.066 Y123.459 E.01643
G1 X129.935 Y122.328 E.0492
G1 X129.935 Y121.794 E.01643
G1 X131.066 Y122.925 E.0492
G1 X131.066 Y122.391 E.01643
G1 X129.935 Y121.26 E.0492
G1 X129.935 Y120.726 E.01643
G1 X131.066 Y121.857 E.0492
G1 X131.066 Y121.323 E.01643
G1 X129.935 Y120.192 E.0492
G1 X129.935 Y119.658 E.01643
G1 X131.066 Y120.789 E.0492
G1 X131.066 Y120.255 E.01643
G1 X129.935 Y119.124 E.0492
G2 X129.876 Y118.531 I-2.958 J-.005 E.01837
G1 X131.236 Y119.89 E.05915
; WIPE_START
G1 X129.876 Y118.531 E-.7304
G1 X129.887 Y118.608 E-.02961
; WIPE_END
G1 E-.04 F1800
G1 X133.445 Y117.293 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
G1 F15000
G1 X103.087 Y86.935 E1.32117
G1 X102.553 Y86.935 E.01644
G1 X132.707 Y117.089 E1.31231
G2 X132.288 Y117.204 I.118 J1.248 E.01344
G1 X102.584 Y87.5 E1.29275
G3 X102.632 Y88.082 I-2.398 J.49 E.01801
G1 X131.939 Y117.39 E1.2755
G2 X131.639 Y117.623 I1.03 J1.639 E.01173
G1 X102.574 Y88.558 E1.26491
G3 X102.446 Y88.965 I-1.717 J-.317 E.01314
G1 X131.396 Y117.914 E1.25991
G2 X131.214 Y118.266 I.935 J.709 E.01225
G1 X102.272 Y89.324 E1.25956
G3 X102.051 Y89.638 I-1.009 J-.474 E.01186
G1 X131.098 Y118.684 E1.26411
G2 X131.066 Y119.186 I1.651 J.357 E.01555
G1 X101.799 Y89.919 E1.27372
G1 X101.505 Y90.16 E.01168
G1 X128.47 Y117.125 E1.17355
G2 X127.885 Y117.074 I-.418 J1.421 E.01819
G1 X101.17 Y90.358 E1.16269
G3 X100.789 Y90.512 I-.692 J-1.166 E.01268
G1 X127.43 Y117.152 E1.1594
G2 X127.057 Y117.314 I.723 J2.179 E.01251
G1 X100.349 Y90.606 E1.16236
G1 X100.24 Y90.626 E.0034
G1 X99.841 Y90.632 E.01229
G1 X126.741 Y117.532 E1.1707
G2 X126.483 Y117.808 I.788 J.992 E.01167
G1 X99.17 Y90.495 E1.18868
G3 X98.935 Y90.412 I.121 J-.719 E.0077
G1 X98.935 Y90.794 E.01176
G1 X126.274 Y118.133 E1.18978
G1 X126.124 Y118.517 E.0127
G1 X98.935 Y91.329 E1.18327
G1 X98.935 Y91.863 E.01644
G1 X126.066 Y118.993 E1.18074
G1 X126.066 Y119.527 E.01643
G1 X98.935 Y92.397 E1.18074
G1 X98.935 Y92.931 E.01644
G1 X123.074 Y117.069 E1.05053
G2 X122.587 Y117.116 I-.127 J1.232 E.01516
G1 X98.935 Y93.465 E1.02933
G1 X98.935 Y93.999 E.01644
G1 X122.184 Y117.248 E1.01181
G2 X121.85 Y117.448 I.395 J1.042 E.01205
G1 X98.935 Y94.533 E.99725
G1 X98.935 Y95.067 E.01644
G1 X121.571 Y117.703 E.98513
G2 X121.343 Y118.009 I.696 J.757 E.01181
G1 X98.935 Y95.601 E.9752
G1 X98.935 Y96.135 E.01644
G1 X121.175 Y118.375 E.96788
G2 X121.078 Y118.812 I1.075 J.466 E.01388
G1 X98.935 Y96.669 E.96368
G1 X98.935 Y97.203 E.01644
G1 X121.066 Y119.334 E.96313
G1 X121.066 Y119.868 E.01643
G1 X119.909 Y118.711 E.05035
G3 X119.935 Y119.271 I-2.716 J.409 E.0173
G1 X121.066 Y120.402 E.0492
G1 X121.066 Y120.936 E.01643
G1 X119.935 Y119.806 E.0492
G1 X119.935 Y120.34 E.01643
G1 X121.066 Y121.47 E.0492
G1 X121.066 Y122.004 E.01643
G1 X119.935 Y120.874 E.0492
G1 X119.935 Y121.408 E.01643
G1 X121.066 Y122.538 E.0492
G1 X121.066 Y123.072 E.01643
G1 X119.935 Y121.942 E.0492
G1 X119.935 Y122.476 E.01643
G1 X121.065 Y123.606 E.0492
G1 X121.065 Y124.14 E.01643
G1 X119.935 Y123.01 E.0492
G1 X119.935 Y123.544 E.01643
G1 X121.065 Y124.674 E.0492
G1 X121.065 Y125.208 E.01643
G1 X119.935 Y124.078 E.0492
G1 X119.935 Y124.612 E.01643
G1 X121.065 Y125.742 E.0492
G1 X121.065 Y126.276 E.01643
G1 X119.935 Y125.146 E.0492
G1 X119.935 Y125.68 E.01643
G1 X121.065 Y126.81 E.0492
G1 X121.065 Y127.344 E.01643
G1 X119.935 Y126.214 E.0492
G1 X119.935 Y126.748 E.01643
G1 X121.065 Y127.878 E.0492
G1 X121.065 Y128.412 E.01643
G1 X119.935 Y127.282 E.0492
G1 X119.935 Y127.816 E.01643
G1 X121.065 Y128.946 E.0492
G1 X121.065 Y129.481 E.01643
G1 X119.934 Y128.35 E.0492
G1 X119.934 Y128.884 E.01643
G1 X121.065 Y130.015 E.0492
G1 X121.065 Y130.549 E.01643
G1 X119.934 Y129.418 E.0492
G1 X119.934 Y129.952 E.01643
G1 X121.065 Y131.083 E.0492
G1 X121.065 Y131.617 E.01643
G1 X119.934 Y130.486 E.0492
G1 X119.934 Y131.02 E.01643
G1 X121.065 Y132.151 E.0492
G1 X121.065 Y132.685 E.01643
G1 X119.934 Y131.554 E.0492
M73 P70 R6
G1 X119.934 Y132.088 E.01643
G1 X121.3 Y133.454 E.05943
; WIPE_START
G1 X119.934 Y132.088 E-.7339
G1 X119.934 Y132.02 E-.0261
; WIPE_END
G1 E-.04 F1800
G1 X122.544 Y134.699 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
G1 F15000
G1 X152.911 Y165.065 E1.32155
G1 X153.445 Y165.065 E.01644
G1 X123.287 Y134.907 E1.31247
G2 X123.712 Y134.798 I-.076 J-1.18 E.01358
G1 X153.416 Y164.502 E1.2927
G3 X153.377 Y163.929 I1.599 J-.396 E.01776
G1 X124.065 Y134.617 E1.27566
G1 X124.36 Y134.378 E.01169
G1 X153.429 Y163.446 E1.26507
G3 X153.554 Y163.038 I1.441 J.22 E.0132
G1 X124.6 Y134.083 E1.26011
G2 X124.785 Y133.734 I-.804 J-.649 E.01223
G1 X153.73 Y162.68 E1.25972
G3 X153.943 Y162.359 I1.186 J.558 E.0119
G1 X124.902 Y133.318 E1.26389
G2 X124.934 Y132.816 I-1.65 J-.357 E.01554
G1 X154.197 Y162.079 E1.27355
G3 X154.497 Y161.844 I.965 J.925 E.01175
G1 X127.521 Y134.868 E1.17403
G3 X126.129 Y133.477 I.434 J-1.826 E.06375
G1 X124.934 Y132.282 E.05201
G1 X124.934 Y131.747 E.01643
G1 X126.065 Y132.878 E.0492
G1 X126.065 Y132.344 E.01643
G1 X124.934 Y131.213 E.0492
G1 X124.934 Y130.679 E.01643
G1 X126.065 Y131.81 E.0492
G1 X126.065 Y131.276 E.01643
G1 X124.934 Y130.145 E.0492
G1 X124.934 Y129.611 E.01643
G1 X126.065 Y130.742 E.0492
G1 X126.065 Y130.208 E.01643
G1 X124.934 Y129.077 E.0492
G1 X124.934 Y128.543 E.01643
G1 X126.065 Y129.674 E.0492
G1 X126.065 Y129.14 E.01643
G1 X124.935 Y128.009 E.0492
G1 X124.935 Y127.475 E.01643
G1 X126.065 Y128.606 E.0492
G1 X126.065 Y128.072 E.01643
G1 X124.935 Y126.941 E.0492
G1 X124.935 Y126.407 E.01643
G1 X126.065 Y127.538 E.0492
G1 X126.065 Y127.004 E.01643
G1 X124.935 Y125.873 E.0492
G1 X124.935 Y125.339 E.01643
G1 X126.065 Y126.47 E.0492
G1 X126.065 Y125.936 E.01643
G1 X124.935 Y124.805 E.0492
G1 X124.935 Y124.271 E.01643
G1 X126.065 Y125.402 E.0492
G1 X126.065 Y124.868 E.01643
G1 X124.935 Y123.737 E.0492
G1 X124.935 Y123.203 E.01643
G1 X126.065 Y124.333 E.0492
G1 X126.065 Y123.799 E.01643
G1 X124.935 Y122.669 E.0492
G1 X124.935 Y122.135 E.01643
G1 X126.066 Y123.265 E.0492
G1 X126.066 Y122.731 E.01643
G1 X124.935 Y121.601 E.0492
G1 X124.935 Y121.067 E.01643
G1 X126.066 Y122.197 E.0492
G1 X126.066 Y121.663 E.01643
G1 X124.935 Y120.533 E.0492
G1 X124.935 Y119.999 E.01643
G1 X126.066 Y121.129 E.0492
G1 X126.066 Y120.595 E.01643
G1 X124.935 Y119.465 E.0492
G2 X124.931 Y118.927 I-2.623 J-.249 E.01659
G1 X126.235 Y120.231 E.05677
; WIPE_START
G1 X124.931 Y118.927 E-.70099
G1 X124.932 Y119.082 E-.05902
; WIPE_END
G1 E-.04 F1800
G1 X118.508 Y117.311 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
G1 F15000
G1 X98.935 Y97.737 E.85183
G1 X98.935 Y98.272 E.01644
G1 X117.744 Y117.081 E.81858
G1 X117.32 Y117.191 E.01348
G1 X98.935 Y98.806 E.80013
G1 X98.935 Y99.34 E.01644
G1 X116.967 Y117.372 E.78476
G2 X116.662 Y117.601 I.61 J1.128 E.01178
G1 X98.935 Y99.874 E.77149
G1 X98.935 Y100.408 E.01644
G1 X116.416 Y117.888 E.76076
G1 X116.226 Y118.232 E.01209
G1 X98.935 Y100.942 E.75248
G1 X98.935 Y101.476 E.01644
G1 X116.104 Y118.644 E.74718
G2 X116.066 Y119.141 I1.629 J.374 E.01537
G1 X98.935 Y102.01 E.74553
G1 X98.935 Y102.544 E.01644
G1 X116.066 Y119.675 E.74553
G1 X116.066 Y120.209 E.01643
G1 X98.935 Y103.078 E.74553
G1 X98.935 Y103.612 E.01644
G1 X116.066 Y120.743 E.74553
G1 X116.066 Y121.277 E.01643
G1 X98.935 Y104.146 E.74552
G1 X98.935 Y104.68 E.01644
G1 X116.066 Y121.811 E.74552
G1 X116.066 Y122.345 E.01643
G1 X98.935 Y105.215 E.74552
G1 X98.935 Y105.749 E.01644
G1 X116.066 Y122.879 E.74552
G1 X116.066 Y123.413 E.01643
G1 X98.935 Y106.283 E.74552
G1 X98.935 Y106.817 E.01644
G1 X116.065 Y123.947 E.74551
G1 X116.065 Y124.481 E.01643
G1 X98.935 Y107.351 E.74551
G1 X98.935 Y107.885 E.01644
G1 X116.065 Y125.015 E.74551
G1 X116.065 Y125.549 E.01643
G1 X98.935 Y108.419 E.74551
G1 X98.935 Y108.953 E.01644
G1 X116.065 Y126.083 E.74551
G1 X116.065 Y126.617 E.01643
G1 X98.935 Y109.487 E.7455
G1 X98.935 Y110.021 E.01644
G1 X116.065 Y127.151 E.7455
G1 X116.065 Y127.685 E.01643
G1 X98.935 Y110.555 E.7455
G1 X98.935 Y111.089 E.01644
G1 X116.065 Y128.219 E.7455
G1 X116.065 Y128.753 E.01643
G1 X98.935 Y111.623 E.7455
G1 X98.935 Y112.158 E.01644
G1 X116.065 Y129.287 E.74549
G1 X116.065 Y129.821 E.01643
G1 X98.935 Y112.692 E.74549
G1 X98.935 Y113.226 E.01644
G1 X116.065 Y130.355 E.74549
G1 X116.065 Y130.889 E.01643
G1 X98.935 Y113.76 E.74549
G1 X98.935 Y114.294 E.01644
G1 X116.065 Y131.423 E.74549
G1 X116.065 Y131.957 E.01643
G1 X98.935 Y114.828 E.74548
G1 X98.935 Y115.362 E.01644
G1 X116.065 Y132.491 E.74548
G1 X116.065 Y133.025 E.01643
G1 X98.935 Y115.896 E.74548
G1 X98.935 Y116.43 E.01644
G1 X116.195 Y133.69 E.75115
G1 X116.214 Y133.753 E.00202
G2 X117.316 Y134.81 I1.862 J-.836 E.04816
G1 X147.57 Y165.065 E1.31668
G1 X148.104 Y165.065 E.01644
G1 X117.971 Y134.931 E1.31142
G1 X118.048 Y134.937 E.0024
G1 X118.455 Y134.881 E.01262
G1 X148.638 Y165.065 E1.3136
G1 X149.172 Y165.065 E.01644
G1 X118.843 Y134.736 E1.31992
G2 X119.173 Y134.531 I-.361 J-.947 E.01201
G1 X149.706 Y165.065 E1.32884
G1 X150.24 Y165.065 E.01644
G1 X119.45 Y134.274 E1.34002
G2 X119.672 Y133.963 I-.799 J-.806 E.01184
G1 X150.774 Y165.065 E1.35358
G1 X151.308 Y165.065 E.01644
G1 X119.836 Y133.592 E1.36969
G1 X119.878 Y133.478 E.00375
G1 X119.927 Y133.15 E.01022
G1 X151.842 Y165.065 E1.38896
G1 X152.377 Y165.065 E.01644
G1 X119.764 Y132.453 E1.4193
; WIPE_START
G1 X121.179 Y133.867 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X116.44 Y139.85 Z1.8 F30000
G1 X98.406 Y162.62 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.113955
G1 F15000
G1 X98.448 Y162.515 E.00066
G1 X98.565 Y162.427 E.00085
; WIPE_START
G1 X98.448 Y162.515 E-.42817
G1 X98.406 Y162.62 E-.33183
; WIPE_END
G1 E-.04 F1800
G1 X99.291 Y161.649 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42057
G1 F15000
G1 X98.935 Y161.293 E.0155
G1 X98.935 Y160.759 E.01644
G1 X99.581 Y161.404 E.02808
G3 X100.088 Y161.377 I.329 J1.42 E.01572
G1 X98.935 Y160.225 E.05017
G1 X98.935 Y159.69 E.01644
G1 X100.996 Y161.751 E.08968
; WIPE_START
G1 X99.582 Y160.337 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X102.877 Y165.234 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
G1 F15000
G1 X102.493 Y164.851 E.0167
G1 X102.595 Y164.418 E.01367
G1 X103.241 Y165.065 E.02814
G1 X103.775 Y165.065 E.01644
G1 X102.635 Y163.924 E.04965
G2 X102.524 Y163.279 I-3.089 J.199 E.02018
G1 X104.31 Y165.065 E.07772
G1 X104.844 Y165.065 E.01644
G1 X98.935 Y159.156 E.25713
G1 X98.935 Y158.622 E.01644
G1 X105.378 Y165.065 E.28038
G1 X105.912 Y165.065 E.01644
G1 X98.935 Y158.088 E.30362
G1 X98.935 Y157.554 E.01644
G1 X106.446 Y165.065 E.32686
G1 X106.98 Y165.065 E.01644
G1 X98.935 Y157.02 E.35011
G1 X98.935 Y156.486 E.01644
G1 X107.514 Y165.065 E.37335
G1 X108.048 Y165.065 E.01644
G1 X98.935 Y155.952 E.39659
G1 X98.935 Y155.418 E.01644
G1 X108.582 Y165.065 E.41984
G1 X109.116 Y165.065 E.01644
G1 X98.935 Y154.884 E.44308
G1 X98.935 Y154.35 E.01644
G1 X109.65 Y165.065 E.46632
G1 X110.184 Y165.065 E.01644
G1 X98.935 Y153.816 E.48957
G1 X98.935 Y153.282 E.01644
G1 X110.718 Y165.065 E.51281
G1 X111.253 Y165.065 E.01644
G1 X98.935 Y152.747 E.53605
G1 X98.935 Y152.213 E.01644
G1 X111.787 Y165.065 E.5593
G1 X112.321 Y165.065 E.01644
G1 X98.935 Y151.679 E.58254
G1 X98.935 Y151.145 E.01644
G1 X112.855 Y165.065 E.60578
G1 X113.389 Y165.065 E.01644
G1 X98.935 Y150.611 E.62903
G1 X98.935 Y150.077 E.01644
G1 X113.923 Y165.065 E.65227
G1 X114.457 Y165.065 E.01644
G1 X98.935 Y149.543 E.67551
G1 X98.935 Y149.009 E.01644
G1 X114.991 Y165.065 E.69876
G1 X115.525 Y165.065 E.01644
G1 X98.935 Y148.475 E.722
G1 X98.935 Y147.941 E.01644
G1 X116.059 Y165.065 E.74524
G1 X116.593 Y165.065 E.01644
G1 X98.935 Y147.407 E.76849
G1 X98.935 Y146.873 E.01644
G1 X117.127 Y165.065 E.79173
G1 X117.661 Y165.065 E.01644
G1 X98.935 Y146.339 E.81497
G1 X98.935 Y145.804 E.01644
G1 X118.196 Y165.065 E.83822
G1 X118.73 Y165.065 E.01644
G1 X98.935 Y145.27 E.86146
G1 X98.935 Y144.736 E.01644
G1 X119.264 Y165.065 E.8847
G1 X119.798 Y165.065 E.01644
G1 X98.935 Y144.202 E.90795
G1 X98.935 Y143.668 E.01644
G1 X120.332 Y165.065 E.93119
G1 X120.866 Y165.065 E.01644
G1 X98.935 Y143.134 E.95443
G1 X98.935 Y142.6 E.01644
G1 X121.4 Y165.065 E.97768
G1 X121.934 Y165.065 E.01644
G1 X98.935 Y142.066 E1.00092
G1 X98.935 Y141.532 E.01644
G1 X122.468 Y165.065 E1.02416
G1 X123.002 Y165.065 E.01644
G1 X98.935 Y140.998 E1.04741
G1 X98.935 Y140.464 E.01644
G1 X123.536 Y165.065 E1.07065
G1 X124.07 Y165.065 E.01644
G1 X98.935 Y139.93 E1.09389
G1 X98.935 Y139.396 E.01644
G1 X124.604 Y165.065 E1.11714
G1 X125.139 Y165.065 E.01644
G1 X98.935 Y138.861 E1.14038
G1 X98.935 Y138.327 E.01644
G1 X125.673 Y165.065 E1.16362
G1 X126.207 Y165.065 E.01644
G1 X98.935 Y137.793 E1.18687
G1 X98.935 Y137.259 E.01644
G1 X126.741 Y165.065 E1.21011
G1 X127.275 Y165.065 E.01644
G1 X98.935 Y136.725 E1.23335
G1 X98.935 Y136.191 E.01644
G1 X127.809 Y165.065 E1.2566
M73 P71 R6
G1 X128.343 Y165.065 E.01644
G1 X98.935 Y135.657 E1.27984
G1 X98.935 Y135.123 E.01644
G1 X128.877 Y165.065 E1.30308
G1 X129.411 Y165.065 E.01644
G1 X98.935 Y134.589 E1.32633
G1 X98.935 Y134.055 E.01644
G1 X129.945 Y165.065 E1.34957
G1 X130.479 Y165.065 E.01644
G1 X98.935 Y133.521 E1.37281
G1 X98.935 Y132.987 E.01644
G1 X131.013 Y165.065 E1.39606
G1 X131.547 Y165.065 E.01644
G1 X98.935 Y132.452 E1.4193
G1 X98.935 Y131.918 E.01644
G1 X132.082 Y165.065 E1.44254
G1 X132.616 Y165.065 E.01644
G1 X98.935 Y131.384 E1.46579
G1 X98.935 Y130.85 E.01644
G1 X133.15 Y165.065 E1.48903
G1 X133.684 Y165.065 E.01644
G1 X98.935 Y130.316 E1.51227
G1 X98.935 Y129.782 E.01644
G1 X134.218 Y165.065 E1.53552
G1 X134.752 Y165.065 E.01644
G1 X98.935 Y129.248 E1.55876
G1 X98.935 Y128.714 E.01644
G1 X135.286 Y165.065 E1.582
G1 X135.82 Y165.065 E.01644
G1 X98.935 Y128.18 E1.60525
G1 X98.935 Y127.646 E.01644
G1 X136.354 Y165.065 E1.62849
G1 X136.888 Y165.065 E.01644
G1 X98.935 Y127.112 E1.65173
G1 X98.935 Y126.578 E.01644
G1 X137.422 Y165.065 E1.67498
G1 X137.956 Y165.065 E.01644
G1 X98.935 Y126.044 E1.69822
G1 X98.935 Y125.509 E.01644
G1 X138.491 Y165.065 E1.72146
G1 X139.025 Y165.065 E.01644
G1 X98.935 Y124.975 E1.74471
G1 X98.935 Y124.441 E.01644
G1 X139.559 Y165.065 E1.76795
G1 X140.093 Y165.065 E.01644
G1 X98.935 Y123.907 E1.7912
G1 X98.935 Y123.373 E.01644
G1 X140.627 Y165.065 E1.81444
G1 X141.161 Y165.065 E.01644
G1 X98.935 Y122.839 E1.83768
G1 X98.935 Y122.305 E.01644
G1 X141.695 Y165.065 E1.86093
G1 X142.229 Y165.065 E.01644
G1 X98.935 Y121.771 E1.88417
G1 X98.935 Y121.237 E.01644
G1 X142.763 Y165.065 E1.90741
G1 X143.297 Y165.065 E.01644
G1 X98.935 Y120.703 E1.93066
G1 X98.935 Y120.169 E.01644
G1 X143.831 Y165.065 E1.9539
G1 X144.365 Y165.065 E.01644
G1 X98.935 Y119.635 E1.97714
G1 X98.935 Y119.101 E.01644
G1 X144.899 Y165.065 E2.00039
G1 X145.434 Y165.065 E.01644
G1 X98.935 Y118.566 E2.02363
G1 X98.935 Y118.032 E.01644
G1 X145.968 Y165.065 E2.04687
G1 X146.502 Y165.065 E.01644
G1 X98.935 Y117.498 E2.07012
G1 X98.935 Y116.964 E.01644
G1 X147.205 Y165.234 E2.10074
; WIPE_START
G1 X145.791 Y163.82 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X153.296 Y165.209 Z1.8 F30000
G1 X154.41 Y165.416 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.114966
G1 F15000
G2 X154.524 Y165.556 I.518 J-.304 E.00106
G1 X154.62 Y165.594 E.00061
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X154.524 Y165.556 E-.27768
G1 X154.41 Y165.416 E-.48232
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 8/25
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.8 I.961 J-.746 P1  F30000
G1 X129.546 Y133.398 Z1.8
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X129.477 Y133.622 E.00781
G3 X126.398 Y133.015 I-1.476 J-.624 E.14518
G1 X126.399 Y118.92 E.46756
G3 X127.801 Y117.41 I1.619 J.097 E.07406
G3 X129.602 Y118.985 I.196 J1.594 E.08956
G1 X129.601 Y133.087 E.46781
G3 X129.573 Y133.31 I-1.6 J-.089 E.00745
G1 X129.564 Y133.34 E.00104
M204 S250
G1 X129.173 Y133.283 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X129.115 Y133.47 E.00602
G3 X126.79 Y133.005 I-1.115 J-.471 E.10173
G1 X126.791 Y118.94 E.4322
G3 X127.849 Y117.799 I1.222 J.073 E.0518
G3 X129.21 Y118.995 I.148 J1.204 E.06283
G1 X129.209 Y133.063 E.43228
G3 X129.189 Y133.225 I-1.209 J-.064 E.00503
; WIPE_START
M204 S10000
G1 X129.115 Y133.47 E-.09719
G1 X129 Y133.682 E-.09161
G1 X128.845 Y133.866 E-.09152
G1 X128.67 Y134.007 E-.08532
G1 X128.498 Y134.103 E-.07492
G1 X128.269 Y134.18 E-.09165
G1 X128.03 Y134.21 E-.0916
G1 X127.79 Y134.192 E-.09155
G1 X127.677 Y134.16 E-.04463
; WIPE_END
G1 E-.04 F1800
G1 X131.657 Y133.868 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X131.524 Y133.622 E.00927
G3 X131.398 Y133.015 I1.476 J-.624 E.02069
G1 X131.399 Y118.92 E.46756
G3 X132.801 Y117.41 I1.619 J.097 E.07406
G3 X134.602 Y118.985 I.196 J1.594 E.08956
G1 X134.601 Y133.087 E.46781
G3 X131.689 Y133.919 I-1.6 J-.089 E.13153
M204 S250
G1 X132 Y133.681 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X131.886 Y133.47 E.00738
G3 X131.79 Y133.005 I1.115 J-.471 E.01466
G1 X131.791 Y118.94 E.4322
G3 X132.849 Y117.799 I1.222 J.073 E.0518
G3 X134.21 Y118.995 I.148 J1.204 E.06283
G1 X134.209 Y133.063 E.43228
G3 X132.035 Y133.729 I-1.209 J-.064 E.09075
; WIPE_START
M204 S10000
G1 X131.886 Y133.47 E-.1137
G1 X131.814 Y133.24 E-.09158
G1 X131.79 Y133.005 E-.0895
G1 X131.79 Y131.781 E-.46522
; WIPE_END
M73 P72 R6
G1 E-.04 F1800
G1 X134.849 Y124.789 Z2 F30000
G1 X138.08 Y117.403 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X138.12 Y117.402 E.00132
G3 X139.602 Y118.985 I-.123 J1.601 E.07896
G1 X139.601 Y133.087 E.46781
G3 X136.398 Y133.015 I-1.6 J-.089 E.16349
G1 X136.399 Y118.92 E.46756
G3 X137.801 Y117.41 I1.619 J.097 E.07406
G1 X138.02 Y117.404 E.00728
M204 S250
G1 X138.09 Y117.793 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X138.09 Y117.794 E.00003
G3 X139.21 Y118.995 I-.093 J1.209 E.05542
G1 X139.209 Y133.063 E.43228
G3 X136.79 Y133.005 I-1.209 J-.064 E.11464
G1 X136.791 Y118.94 E.4322
G3 X137.849 Y117.799 I1.222 J.073 E.0518
G1 X138.03 Y117.795 E.00554
; WIPE_START
M204 S10000
G1 X138.09 Y117.794 E-.02305
G1 X138.328 Y117.835 E-.09161
G1 X138.552 Y117.923 E-.09156
G1 X138.755 Y118.054 E-.09156
G1 X138.927 Y118.222 E-.09164
G1 X139.063 Y118.421 E-.09151
G1 X139.156 Y118.643 E-.09162
G1 X139.21 Y118.995 E-.13503
G1 X139.21 Y119.133 E-.05243
; WIPE_END
G1 E-.04 F1800
G1 X133.739 Y124.455 Z2 F30000
G1 X124.545 Y133.4 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X124.477 Y133.622 E.00774
G3 X121.398 Y133.015 I-1.476 J-.624 E.14518
G1 X121.399 Y118.92 E.46756
G3 X122.801 Y117.41 I1.619 J.097 E.07406
G3 X124.602 Y118.985 I.196 J1.594 E.08956
G1 X124.601 Y133.087 E.46781
G3 X124.573 Y133.31 I-1.6 J-.089 E.00745
G1 X124.563 Y133.342 E.00111
M204 S250
G1 X124.172 Y133.285 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X124.115 Y133.47 E.00595
G3 X121.79 Y133.005 I-1.115 J-.471 E.10173
G1 X121.791 Y118.94 E.4322
G3 X122.849 Y117.799 I1.222 J.073 E.0518
G3 X124.21 Y118.995 I.148 J1.204 E.06283
G1 X124.209 Y133.063 E.43228
G3 X124.189 Y133.227 I-1.209 J-.064 E.00509
; WIPE_START
M204 S10000
G1 X124.115 Y133.47 E-.09637
G1 X124 Y133.682 E-.09161
G1 X123.845 Y133.866 E-.09152
G1 X123.67 Y134.007 E-.08532
G1 X123.498 Y134.103 E-.07492
G1 X123.269 Y134.18 E-.09165
G1 X123.03 Y134.21 E-.0916
G1 X122.79 Y134.192 E-.09155
G1 X122.675 Y134.159 E-.04545
; WIPE_END
G1 E-.04 F1800
G1 X120.656 Y126.799 Z2 F30000
G1 X118.08 Y117.403 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.12 Y117.402 E.00132
G3 X119.602 Y118.985 I-.123 J1.601 E.07896
G1 X119.601 Y133.087 E.46781
G3 X116.398 Y133.015 I-1.6 J-.089 E.16349
G1 X116.399 Y118.92 E.46756
G3 X117.801 Y117.41 I1.619 J.097 E.07406
G1 X118.02 Y117.404 E.00728
M204 S250
G1 X118.091 Y117.793 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X118.328 Y117.836 E.00738
G3 X119.21 Y118.995 I-.33 J1.167 E.048
G1 X119.209 Y133.063 E.43228
G3 X116.79 Y133.005 I-1.209 J-.064 E.11464
G1 X116.791 Y118.94 E.4322
G3 X117.849 Y117.799 I1.222 J.073 E.0518
G3 X118.031 Y117.791 I.148 J1.204 E.0056
; WIPE_START
M204 S10000
G1 X118.328 Y117.836 E-.11387
G1 X118.552 Y117.923 E-.09152
G1 X118.755 Y118.054 E-.09156
G1 X118.927 Y118.222 E-.09159
G1 X119.063 Y118.421 E-.09156
G1 X119.156 Y118.643 E-.09162
G1 X119.21 Y118.995 E-.13503
G1 X119.21 Y119.135 E-.05325
; WIPE_END
G1 E-.04 F1800
G1 X115.436 Y112.501 Z2 F30000
G1 X102.069 Y89.004 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X102.086 Y88.972 E.00123
G2 X102.057 Y86.966 I-2.089 J-.973 E.06886
G1 X101.852 Y86.602 E.01384
G1 X154.162 Y86.602 E1.73522
G1 X153.993 Y86.871 E.01053
G2 X157.398 Y89.846 I2.025 J1.119 E.20831
G1 X157.398 Y162.165 E2.39893
G2 X153.939 Y165.028 I-1.386 J1.846 E.20455
G1 X154.148 Y165.398 E.01409
G1 X101.838 Y165.398 E1.73522
G2 X98.972 Y161.939 I-1.845 J-1.388 E.20473
G1 X98.602 Y162.148 E.0141
G1 X98.602 Y89.852 E2.39816
G2 X100.65 Y90.209 I1.404 J-2.002 E.07123
G2 X101.857 Y89.36 I-.653 J-2.21 E.04981
G1 X102.038 Y89.056 E.01176
M204 S250
G1 X101.667 Y88.928 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X101.731 Y88.806 E.00422
G2 X100.705 Y86.226 I-1.73 J-.806 E.09553
G3 X101.003 Y86.21 I.328 J3.294 E.00916
G1 X155.1 Y86.212 E1.66227
G3 X155.296 Y86.226 I-.02 J1.678 E.00604
G2 X157.774 Y88.704 I.707 J1.77 E.23153
G3 X157.79 Y89.003 I-3.251 J.328 E.0092
G1 X157.79 Y162.997 E2.27364
G3 X157.774 Y163.295 I-3.283 J-.029 E.00917
G2 X155.295 Y165.774 I-1.772 J.707 E.23171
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
G3 X154.997 Y165.79 I-.327 J-3.278 E.00917
G1 X101.003 Y165.79 E1.6591
G3 X100.705 Y165.774 I.029 J-3.277 E.00917
G2 X98.226 Y163.296 I-.705 J-1.773 E.23197
G3 X98.21 Y162.997 I3.261 J-.328 E.00921
G1 X98.21 Y89.003 E2.27364
G3 X98.226 Y88.704 I3.276 J.029 E.00919
G2 X101.638 Y88.981 I1.774 J-.704 E.13048
; WIPE_START
M204 S10000
G1 X101.731 Y88.806 E-.07497
G1 X101.833 Y88.537 E-.10967
G1 X101.877 Y88.356 E-.07039
G1 X101.907 Y88.095 E-.1
G1 X101.906 Y87.879 E-.08198
G1 X101.872 Y87.621 E-.09905
G1 X101.817 Y87.41 E-.083
G1 X101.708 Y87.145 E-.10857
G1 X101.662 Y87.074 E-.03237
; WIPE_END
G1 E-.04 F1800
G1 X101.589 Y86.584 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.114883
G1 F15000
G1 X101.549 Y86.527 E.00041
G2 X101.38 Y86.406 I-.195 J.094 E.00127
; WIPE_START
G1 X101.491 Y86.451 E-.31796
G1 X101.549 Y86.527 E-.25476
G1 X101.589 Y86.584 E-.18728
; WIPE_END
G1 E-.04 F1800
G1 X102.88 Y86.766 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42055
G1 F15000
G1 X102.49 Y87.156 E.01698
G3 X102.597 Y87.583 I-1.398 J.578 E.01359
G1 X103.245 Y86.935 E.02817
G1 X103.779 Y86.935 E.01643
G1 X102.631 Y88.083 E.04993
G3 X102.537 Y88.711 I-3.291 J-.172 E.01957
G1 X104.313 Y86.935 E.07726
G1 X104.847 Y86.935 E.01643
G1 X98.935 Y92.847 E.25726
G1 X98.935 Y93.381 E.01643
G1 X105.381 Y86.935 E.2805
G1 X105.915 Y86.935 E.01643
G1 X98.935 Y93.915 E.30374
G1 X98.935 Y94.449 E.01643
G1 X106.449 Y86.935 E.32698
G1 X106.983 Y86.935 E.01643
G1 X98.935 Y94.983 E.35022
G1 X98.935 Y95.517 E.01643
G1 X107.517 Y86.935 E.37346
G1 X108.051 Y86.935 E.01643
G1 X98.935 Y96.051 E.3967
G1 X98.935 Y96.585 E.01643
G1 X108.585 Y86.935 E.41995
G1 X109.119 Y86.935 E.01643
G1 X98.935 Y97.119 E.44319
G1 X98.935 Y97.653 E.01643
G1 X109.653 Y86.935 E.46643
G1 X110.187 Y86.935 E.01643
G1 X98.935 Y98.187 E.48967
G1 X98.935 Y98.721 E.01643
G1 X110.721 Y86.935 E.51291
G1 X111.255 Y86.935 E.01643
G1 X98.935 Y99.255 E.53615
G1 X98.935 Y99.789 E.01643
G1 X111.789 Y86.935 E.55939
G1 X112.324 Y86.935 E.01643
G1 X98.935 Y100.324 E.58263
G1 X98.935 Y100.858 E.01643
G1 X112.858 Y86.935 E.60587
G1 X113.392 Y86.935 E.01643
G1 X98.935 Y101.392 E.62911
G1 X98.935 Y101.926 E.01643
G1 X113.926 Y86.935 E.65235
G1 X114.46 Y86.935 E.01643
G1 X98.935 Y102.46 E.6756
G1 X98.935 Y102.994 E.01643
G1 X114.994 Y86.935 E.69884
G1 X115.528 Y86.935 E.01643
G1 X98.935 Y103.528 E.72208
G1 X98.935 Y104.062 E.01643
G1 X116.062 Y86.935 E.74532
G1 X116.596 Y86.935 E.01643
G1 X98.935 Y104.596 E.76856
G1 X98.935 Y105.13 E.01643
G1 X117.13 Y86.935 E.7918
G1 X117.664 Y86.935 E.01643
G1 X98.935 Y105.664 E.81504
G1 X98.935 Y106.198 E.01643
G1 X118.198 Y86.935 E.83828
G1 X118.732 Y86.935 E.01643
G1 X98.935 Y106.732 E.86152
G1 X98.935 Y107.266 E.01643
G1 X119.266 Y86.935 E.88476
G1 X119.8 Y86.935 E.01643
G1 X98.935 Y107.8 E.908
G1 X98.935 Y108.334 E.01643
G1 X120.334 Y86.935 E.93125
G1 X120.868 Y86.935 E.01643
G1 X98.935 Y108.868 E.95449
G1 X98.935 Y109.402 E.01643
G1 X121.402 Y86.935 E.97773
G1 X121.936 Y86.935 E.01643
G1 X98.935 Y109.936 E1.00097
G1 X98.935 Y110.47 E.01643
G1 X122.47 Y86.935 E1.02421
G1 X123.005 Y86.935 E.01643
G1 X98.935 Y111.005 E1.04745
G1 X98.935 Y111.539 E.01643
G1 X123.539 Y86.935 E1.07069
G1 X124.073 Y86.935 E.01643
G1 X98.935 Y112.073 E1.09393
G1 X98.935 Y112.607 E.01643
G1 X124.607 Y86.935 E1.11717
G1 X125.141 Y86.935 E.01643
G1 X98.935 Y113.141 E1.14041
G1 X98.935 Y113.675 E.01643
G1 X125.675 Y86.935 E1.16365
G1 X126.209 Y86.935 E.01643
G1 X98.935 Y114.209 E1.1869
G1 X98.935 Y114.743 E.01643
G1 X126.743 Y86.935 E1.21014
G1 X127.277 Y86.935 E.01643
G1 X98.935 Y115.277 E1.23338
G1 X98.935 Y115.811 E.01643
G1 X127.811 Y86.935 E1.25662
G1 X128.345 Y86.935 E.01643
G1 X98.935 Y116.345 E1.27986
G1 X98.935 Y116.879 E.01643
G1 X128.879 Y86.935 E1.3031
G1 X129.413 Y86.935 E.01643
G1 X98.935 Y117.413 E1.32634
G1 X98.935 Y117.947 E.01643
G1 X129.947 Y86.935 E1.34958
G1 X130.481 Y86.935 E.01643
G1 X98.935 Y118.481 E1.37282
G1 X98.935 Y119.015 E.01643
G1 X131.015 Y86.935 E1.39606
G1 X131.549 Y86.935 E.01643
G1 X98.935 Y119.549 E1.4193
G1 X98.935 Y120.083 E.01643
G1 X132.083 Y86.935 E1.44255
G1 X132.617 Y86.935 E.01643
G1 X98.935 Y120.617 E1.46579
G1 X98.935 Y121.151 E.01643
G1 X133.151 Y86.935 E1.48903
G1 X133.686 Y86.935 E.01643
G1 X98.935 Y121.686 E1.51227
G1 X98.935 Y122.22 E.01643
G1 X134.22 Y86.935 E1.53551
G1 X134.754 Y86.935 E.01643
G1 X98.935 Y122.754 E1.55875
G1 X98.935 Y123.288 E.01643
G1 X135.288 Y86.935 E1.58199
G1 X135.822 Y86.935 E.01643
G1 X98.935 Y123.822 E1.60523
G1 X98.935 Y124.356 E.01643
G1 X136.356 Y86.935 E1.62847
G1 X136.89 Y86.935 E.01643
G1 X98.935 Y124.89 E1.65171
G1 X98.935 Y125.424 E.01643
G1 X137.424 Y86.935 E1.67495
G1 X137.958 Y86.935 E.01643
G1 X98.935 Y125.958 E1.6982
G1 X98.935 Y126.492 E.01643
G1 X138.492 Y86.935 E1.72144
G1 X139.026 Y86.935 E.01643
G1 X98.935 Y127.026 E1.74468
G1 X98.935 Y127.56 E.01643
G1 X139.56 Y86.935 E1.76792
G1 X140.094 Y86.935 E.01643
G1 X98.935 Y128.094 E1.79116
G1 X98.935 Y128.628 E.01643
G1 X140.628 Y86.935 E1.8144
G1 X141.162 Y86.935 E.01643
G1 X98.935 Y129.162 E1.83764
G1 X98.935 Y129.696 E.01643
G1 X141.696 Y86.935 E1.86088
G1 X142.23 Y86.935 E.01643
G1 X98.935 Y130.23 E1.88412
G1 X98.935 Y130.764 E.01643
G1 X142.764 Y86.935 E1.90736
G1 X143.298 Y86.935 E.01643
G1 X98.935 Y131.298 E1.9306
G1 X98.935 Y131.832 E.01643
G1 X143.832 Y86.935 E1.95385
M73 P73 R6
G1 X144.367 Y86.935 E.01643
G1 X98.935 Y132.366 E1.97709
G1 X98.935 Y132.901 E.01643
G1 X144.901 Y86.935 E2.00033
G1 X145.435 Y86.935 E.01643
G1 X98.935 Y133.435 E2.02357
G1 X98.935 Y133.969 E.01643
G1 X145.969 Y86.935 E2.04681
G1 X146.503 Y86.935 E.01643
G1 X98.766 Y134.672 E2.07743
G1 X108.257 Y165.234 F30000
G1 F15000
G1 X138.689 Y134.802 E1.32435
G3 X138.022 Y134.935 I-.804 J-2.295 E.02099
G1 X107.893 Y165.065 E1.31118
G1 X107.359 Y165.065 E.01643
G1 X137.548 Y134.876 E1.31377
G3 X137.156 Y134.734 I.155 J-1.042 E.01292
G1 X106.825 Y165.065 E1.31994
G1 X106.291 Y165.065 E.01643
G1 X136.826 Y134.53 E1.32883
G3 X136.55 Y134.272 I.501 J-.811 E.0117
G1 X105.757 Y165.065 E1.34007
G1 X105.223 Y165.065 E.01643
G1 X136.327 Y133.96 E1.35362
G3 X136.164 Y133.589 I.835 J-.589 E.01255
G1 X104.689 Y165.065 E1.36975
G1 X104.155 Y165.065 E.01643
G1 X136.076 Y133.143 E1.38917
G3 X136.065 Y132.621 I2.538 J-.317 E.01612
G1 X103.621 Y165.065 E1.41191
G1 X103.087 Y165.065 E.01643
G1 X133.238 Y134.913 E1.31213
G3 X132.706 Y134.911 I-.261 J-1.318 E.01648
G1 X102.552 Y165.065 E1.31222
G1 X102.412 Y165.065 E.00434
G2 X102.587 Y164.496 I-4.169 J-1.597 E.01831
G1 X132.284 Y134.799 E1.29236
G1 X131.933 Y134.616 E.01217
G1 X102.635 Y163.914 E1.275
G1 X102.573 Y163.442 E.01464
G1 X131.638 Y134.377 E1.26488
G1 X131.396 Y134.085 E.01167
G1 X102.449 Y163.032 E1.25971
G2 X102.268 Y162.679 I-1.267 J.426 E.01226
G1 X131.21 Y133.737 E1.25949
G1 X131.094 Y133.319 E.01336
G1 X102.056 Y162.356 E1.26367
G2 X101.795 Y162.084 I-1.028 J.726 E.01167
G1 X131.065 Y132.814 E1.27378
G1 X131.065 Y132.28 E.01644
G1 X129.871 Y133.473 E.05193
G2 X129.934 Y132.877 I-1.941 J-.505 E.01853
G1 X131.065 Y131.746 E.04921
G1 X131.065 Y131.212 E.01644
G1 X129.934 Y132.343 E.04921
G1 X129.934 Y131.808 E.01644
G1 X131.065 Y130.678 E.04921
G1 X131.065 Y130.144 E.01644
G1 X129.934 Y131.274 E.04921
G1 X129.934 Y130.74 E.01644
G1 X131.065 Y129.61 E.04921
G1 X131.065 Y129.075 E.01644
G1 X129.934 Y130.206 E.04921
G1 X129.934 Y129.672 E.01644
G1 X131.065 Y128.541 E.04921
G1 X131.065 Y128.007 E.01644
G1 X129.934 Y129.138 E.04921
G1 X129.934 Y128.604 E.01644
G1 X131.065 Y127.473 E.04921
G1 X131.065 Y126.939 E.01644
G1 X129.935 Y128.07 E.04921
G1 X129.935 Y127.536 E.01644
G1 X131.065 Y126.405 E.04921
G1 X131.065 Y125.871 E.01644
G1 X129.935 Y127.002 E.04921
G1 X129.935 Y126.467 E.01644
G1 X131.065 Y125.337 E.0492
G1 X131.065 Y124.803 E.01644
G1 X129.935 Y125.933 E.04921
G1 X129.935 Y125.399 E.01644
G1 X131.065 Y124.269 E.04921
G1 X131.065 Y123.735 E.01644
G1 X129.935 Y124.865 E.04921
G1 X129.935 Y124.331 E.01644
G1 X131.066 Y123.2 E.04921
G1 X131.066 Y122.666 E.01644
G1 X129.935 Y123.797 E.04921
G1 X129.935 Y123.263 E.01644
G1 X131.066 Y122.132 E.0492
G1 X131.066 Y121.598 E.01644
G1 X129.935 Y122.729 E.0492
M73 P73 R5
G1 X129.935 Y122.195 E.01644
G1 X131.066 Y121.064 E.04921
G1 X131.066 Y120.53 E.01644
G1 X129.935 Y121.661 E.04921
G1 X129.935 Y121.126 E.01644
G1 X131.066 Y119.996 E.0492
G1 X131.066 Y119.462 E.01644
G1 X129.935 Y120.592 E.0492
G1 X129.935 Y120.058 E.01644
G1 X131.262 Y118.731 E.05775
G1 X129.766 Y119.694 F30000
G1 F15000
G1 X157.065 Y92.395 E1.18801
G1 X157.065 Y91.861 E.01643
G1 X129.935 Y118.99 E1.18062
G2 X129.873 Y118.518 I-3.465 J.217 E.01466
G1 X157.065 Y91.327 E1.18333
G1 X157.065 Y90.793 E.01643
G1 X129.726 Y118.131 E1.18972
G1 X129.519 Y117.805 E.01191
G1 X156.826 Y90.497 E1.18839
G3 X156.166 Y90.623 I-.696 J-1.853 E.02079
G1 X129.257 Y117.532 E1.17104
G1 X128.942 Y117.313 E.0118
G1 X155.652 Y90.603 E1.16236
G3 X155.216 Y90.505 I.027 J-1.139 E.01384
G1 X128.569 Y117.152 E1.15961
G1 X128.119 Y117.068 E.01409
G1 X154.832 Y90.355 E1.1625
G3 X154.496 Y90.157 I.468 J-1.173 E.01204
G1 X127.254 Y117.399 E1.18553
; WIPE_START
G1 X128.668 Y115.985 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X121.461 Y118.497 Z2 F30000
G1 X121.29 Y118.556 Z2
G1 Z1.6
G1 E.8 F1800
G1 F15000
G1 X119.935 Y119.911 E.05896
G1 X119.935 Y120.445 E.01644
G1 X121.066 Y119.315 E.04921
G1 X121.066 Y119.849 E.01644
G1 X119.935 Y120.98 E.04921
G1 X119.935 Y121.514 E.01644
G1 X121.066 Y120.383 E.04921
G1 X121.066 Y120.917 E.01644
G1 X119.935 Y122.048 E.04921
G1 X119.935 Y122.582 E.01644
G1 X121.066 Y121.451 E.04921
G1 X121.066 Y121.985 E.01644
G1 X119.935 Y123.116 E.04921
G1 X119.935 Y123.65 E.01644
G1 X121.066 Y122.519 E.04921
G1 X121.066 Y123.053 E.01644
G1 X119.935 Y124.184 E.04921
G1 X119.935 Y124.718 E.01644
G1 X121.065 Y123.588 E.04921
G1 X121.065 Y124.122 E.01644
G1 X119.935 Y125.252 E.04921
G1 X119.935 Y125.786 E.01644
G1 X121.065 Y124.656 E.04921
G1 X121.065 Y125.19 E.01644
G1 X119.935 Y126.321 E.04921
G1 X119.935 Y126.855 E.01644
G1 X121.065 Y125.724 E.04921
G1 X121.065 Y126.258 E.01644
G1 X119.935 Y127.389 E.04921
G1 X119.935 Y127.923 E.01644
G1 X121.065 Y126.792 E.04921
G1 X121.065 Y127.326 E.01644
G1 X119.934 Y128.457 E.04921
M73 P74 R5
G1 X119.934 Y128.991 E.01644
G1 X121.065 Y127.86 E.04921
G1 X121.065 Y128.394 E.01644
G1 X119.934 Y129.525 E.04921
G1 X119.934 Y130.059 E.01644
G1 X121.065 Y128.929 E.04921
G1 X121.065 Y129.463 E.01644
G1 X119.934 Y130.593 E.04921
G1 X119.934 Y131.127 E.01644
G1 X121.065 Y129.997 E.04921
G1 X121.065 Y130.531 E.01644
G1 X119.934 Y131.661 E.04921
G1 X119.934 Y132.196 E.01644
G1 X121.065 Y131.065 E.04921
G1 X121.065 Y131.599 E.01644
G1 X119.934 Y132.73 E.04921
G3 X119.912 Y133.286 I-2.234 J.189 E.01718
G1 X121.065 Y132.133 E.05017
G1 X121.065 Y132.667 E.01644
G1 X98.935 Y154.797 E.96303
G1 X98.935 Y155.331 E.01643
G1 X121.08 Y133.186 E.96372
G2 X121.175 Y133.625 I1.149 J-.018 E.01392
G1 X98.935 Y155.865 E.96783
G1 X98.935 Y156.399 E.01643
G1 X121.344 Y133.99 E.97518
G2 X121.571 Y134.297 I.873 J-.41 E.01183
G1 X98.935 Y156.933 E.98508
G1 X98.935 Y157.467 E.01643
G1 X121.852 Y134.55 E.99728
G2 X122.187 Y134.75 I.66 J-.728 E.01207
G1 X98.935 Y158.001 E1.01185
G1 X98.935 Y158.535 E.01643
G1 X122.584 Y134.886 E1.02916
G1 X122.664 Y134.908 E.00254
G1 X123.07 Y134.934 E.01253
G1 X98.935 Y159.069 E1.05029
G1 X98.935 Y159.603 E.01643
G1 X126.065 Y132.474 E1.18062
G1 X126.065 Y133.008 E.01644
G1 X98.935 Y160.137 E1.18062
G1 X98.935 Y160.671 E.01643
G1 X126.129 Y133.477 E1.18344
G2 X126.276 Y133.865 I1.032 J-.167 E.01284
G1 X98.935 Y161.205 E1.1898
G1 X98.935 Y161.592 E.01189
G3 X99.171 Y161.504 I.478 J.92 E.00775
G1 X126.483 Y134.192 E1.18857
G2 X126.744 Y134.465 I.806 J-.509 E.0117
G1 X99.84 Y161.369 E1.17083
G1 X100.355 Y161.388 E.01587
G1 X127.059 Y134.684 E1.16209
G2 X127.433 Y134.843 I.582 J-.848 E.01261
G1 X100.789 Y161.487 E1.15949
G1 X101.169 Y161.641 E.01262
G1 X127.886 Y134.925 E1.16265
G1 X128.048 Y134.937 E.00501
G1 X128.468 Y134.877 E.01305
G1 X101.38 Y161.964 E1.17881
; WIPE_START
G1 X102.795 Y160.55 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X98.584 Y162.411 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.114873
G1 F15000
G1 X98.527 Y162.451 E.00041
G2 X98.406 Y162.619 I.094 J.195 E.00126
; WIPE_START
G1 X98.451 Y162.509 E-.31724
G1 X98.527 Y162.451 E-.2545
G1 X98.584 Y162.411 E-.18826
; WIPE_END
G1 E-.04 F1800
G1 X98.758 Y154.78 Z2 F30000
G1 X98.766 Y154.432 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42055
G1 F15000
G1 X118.291 Y134.907 E.84972
G3 X117.749 Y134.915 I-.291 J-1.337 E.01679
G1 X98.935 Y153.728 E.81874
G1 X98.935 Y153.194 E.01643
G1 X117.319 Y134.811 E.8
G1 X116.961 Y134.634 E.01226
G1 X98.935 Y152.66 E.78446
G1 X98.935 Y152.126 E.01643
G1 X116.662 Y134.399 E.77145
G1 X116.416 Y134.112 E.01165
G1 X98.935 Y151.592 E.76072
G1 X98.935 Y151.058 E.01643
G1 X116.224 Y133.77 E.75236
G1 X116.098 Y133.361 E.01316
G1 X98.935 Y150.524 E.74691
G1 X98.935 Y149.99 E.01643
G1 X116.065 Y132.861 E.74544
G1 X116.065 Y132.327 E.01644
G1 X98.935 Y149.456 E.74544
G1 X98.935 Y148.922 E.01643
G1 X116.065 Y131.793 E.74544
G1 X116.065 Y131.258 E.01644
G1 X98.935 Y148.388 E.74545
G1 X98.935 Y147.854 E.01643
G1 X116.065 Y130.724 E.74545
G1 X116.065 Y130.19 E.01644
G1 X98.935 Y147.32 E.74545
G1 X98.935 Y146.786 E.01643
G1 X116.065 Y129.656 E.74545
G1 X116.065 Y129.122 E.01644
G1 X98.935 Y146.252 E.74545
G1 X98.935 Y145.718 E.01643
G1 X116.065 Y128.588 E.74546
G1 X116.065 Y128.054 E.01644
G1 X98.935 Y145.184 E.74546
G1 X98.935 Y144.65 E.01643
G1 X116.065 Y127.52 E.74546
G1 X116.065 Y126.986 E.01644
G1 X98.935 Y144.116 E.74546
G1 X98.935 Y143.582 E.01643
G1 X116.065 Y126.452 E.74546
G1 X116.065 Y125.918 E.01644
G1 X98.935 Y143.047 E.74547
G1 X98.935 Y142.513 E.01643
G1 X116.065 Y125.383 E.74547
G1 X116.065 Y124.849 E.01644
G1 X98.935 Y141.979 E.74547
G1 X98.935 Y141.445 E.01643
G1 X116.065 Y124.315 E.74547
G1 X116.065 Y123.781 E.01644
G1 X98.935 Y140.911 E.74547
G1 X98.935 Y140.377 E.01643
G1 X116.066 Y123.247 E.74548
G1 X116.066 Y122.713 E.01644
G1 X98.935 Y139.843 E.74548
G1 X98.935 Y139.309 E.01643
G1 X116.066 Y122.179 E.74548
G1 X116.066 Y121.645 E.01644
G1 X98.935 Y138.775 E.74548
G1 X98.935 Y138.241 E.01643
G1 X116.066 Y121.111 E.74549
G1 X116.066 Y120.577 E.01644
G1 X98.935 Y137.707 E.74549
G1 X98.935 Y137.173 E.01643
G1 X116.066 Y120.042 E.74549
G1 X116.066 Y119.508 E.01644
G1 X98.935 Y136.639 E.74549
G1 X98.935 Y136.105 E.01643
G1 X116.066 Y118.974 E.74549
G3 X116.201 Y118.305 I2.226 J.101 E.02109
G1 X98.935 Y135.571 E.75138
G1 X98.935 Y135.037 E.01643
G1 X147.037 Y86.935 E2.09329
G1 X147.571 Y86.935 E.01643
G1 X117.315 Y117.191 E1.31668
G3 X117.759 Y117.077 I.599 J1.413 E.01416
G1 X117.968 Y117.072 E.00643
G1 X148.105 Y86.935 E1.3115
G1 X148.639 Y86.935 E.01643
G1 X118.452 Y117.122 E1.31367
G1 X118.525 Y117.135 E.00227
G1 X118.847 Y117.261 E.01065
G1 X149.173 Y86.935 E1.31973
G1 X149.707 Y86.935 E.01643
G1 X119.177 Y117.465 E1.3286
G1 X119.453 Y117.724 E.01163
G1 X150.241 Y86.935 E1.33985
G1 X150.775 Y86.935 E.01643
G1 X119.676 Y118.035 E1.3534
G1 X119.841 Y118.403 E.01243
G1 X151.309 Y86.935 E1.36944
G1 X151.843 Y86.935 E.01643
G1 X119.924 Y118.855 E1.38908
G3 X119.935 Y119.377 I-2.537 J.318 E.01611
G1 X152.377 Y86.935 E1.41182
G1 X152.911 Y86.935 E.01643
G1 X122.77 Y117.077 E1.31172
G1 X123.145 Y117.068 E.01155
G1 X123.288 Y117.093 E.00447
G1 X153.445 Y86.935 E1.31241
G1 X153.596 Y86.935 E.00462
G1 X153.531 Y87.075 E.00473
G1 X153.414 Y87.501 E.01358
G1 X123.708 Y117.207 E1.29275
G3 X124.06 Y117.389 I-.276 J.961 E.01227
G1 X153.373 Y88.076 E1.27566
G1 X153.427 Y88.556 E.01486
G1 X124.355 Y117.628 E1.26518
G3 X124.597 Y117.92 I-.6 J.745 E.01175
G1 X153.549 Y88.968 E1.25993
G1 X153.723 Y89.328 E.0123
G1 X124.784 Y118.267 E1.25941
G3 X124.906 Y118.679 I-1.37 J.63 E.01327
G1 X153.943 Y89.642 E1.26366
G2 X154.203 Y89.916 I.929 J-.619 E.01168
G1 X124.935 Y119.184 E1.27368
G1 X124.935 Y119.718 E.01644
G1 X126.121 Y118.532 E.05158
G2 X126.066 Y119.121 I1.926 J.476 E.01826
G1 X124.935 Y120.252 E.04921
G1 X124.935 Y120.786 E.01644
G1 X126.066 Y119.655 E.04921
G1 X126.066 Y120.189 E.01644
G1 X124.935 Y121.32 E.04921
G1 X124.935 Y121.854 E.01644
G1 X126.066 Y120.723 E.04921
G1 X126.066 Y121.258 E.01644
G1 X124.935 Y122.388 E.04921
G1 X124.935 Y122.922 E.01644
G1 X126.066 Y121.792 E.04921
G1 X126.066 Y122.326 E.01644
G1 X124.935 Y123.456 E.04921
G1 X124.935 Y123.991 E.01644
G1 X126.066 Y122.86 E.04921
G1 X126.066 Y123.394 E.01644
G1 X124.935 Y124.525 E.04921
G1 X124.935 Y125.059 E.01644
G1 X126.065 Y123.928 E.04921
G1 X126.065 Y124.462 E.01644
G1 X124.935 Y125.593 E.04921
G1 X124.935 Y126.127 E.01644
G1 X126.065 Y124.996 E.04921
G1 X126.065 Y125.53 E.01644
G1 X124.935 Y126.661 E.04921
G1 X124.935 Y127.195 E.01644
G1 X126.065 Y126.064 E.04921
G1 X126.065 Y126.599 E.01644
G1 X124.935 Y127.729 E.04921
G1 X124.935 Y128.263 E.01644
G1 X126.065 Y127.133 E.04921
G1 X126.065 Y127.667 E.01644
G1 X124.934 Y128.797 E.04921
G1 X124.934 Y129.332 E.01644
G1 X126.065 Y128.201 E.04921
G1 X126.065 Y128.735 E.01644
G1 X124.934 Y129.866 E.0492
M73 P75 R5
G1 X124.934 Y130.4 E.01644
G1 X126.065 Y129.269 E.0492
G1 X126.065 Y129.803 E.01644
G1 X124.934 Y130.934 E.04921
G1 X124.934 Y131.468 E.01644
G1 X126.065 Y130.337 E.04921
G1 X126.065 Y130.871 E.01644
G1 X124.934 Y132.002 E.04921
G1 X124.934 Y132.536 E.01644
G1 X126.065 Y131.405 E.0492
G1 X126.065 Y131.94 E.01644
G1 X124.744 Y133.26 E.05748
; WIPE_START
G1 X126.065 Y131.94 E-.70976
G1 X126.065 Y131.807 E-.05024
; WIPE_END
G1 E-.04 F1800
G1 X133.563 Y133.234 Z2 F30000
G1 X134.701 Y133.45 Z2
G1 Z1.6
G1 E.8 F1800
G1 F15000
G1 X136.065 Y132.086 E.05935
G1 X136.065 Y131.552 E.01644
G1 X134.934 Y132.683 E.04921
G1 X134.934 Y132.149 E.01644
G1 X136.065 Y131.018 E.04921
G1 X136.065 Y130.484 E.01644
G1 X134.934 Y131.615 E.04921
G1 X134.934 Y131.081 E.01644
G1 X136.065 Y129.95 E.04921
G1 X136.065 Y129.416 E.01644
G1 X134.934 Y130.547 E.04921
G1 X134.934 Y130.013 E.01644
G1 X136.065 Y128.882 E.04921
G1 X136.065 Y128.348 E.01644
G1 X134.934 Y129.478 E.04921
G1 X134.934 Y128.944 E.01644
G1 X136.065 Y127.814 E.04921
G1 X136.065 Y127.28 E.01644
G1 X134.934 Y128.41 E.04921
G1 X134.935 Y127.876 E.01644
G1 X136.065 Y126.746 E.04921
G1 X136.065 Y126.211 E.01644
G1 X134.935 Y127.342 E.04921
G1 X134.935 Y126.808 E.01644
G1 X136.065 Y125.677 E.04921
G1 X136.065 Y125.143 E.01644
G1 X134.935 Y126.274 E.04921
G1 X134.935 Y125.74 E.01644
G1 X136.065 Y124.609 E.04921
G1 X136.065 Y124.075 E.01644
G1 X134.935 Y125.206 E.04921
G1 X134.935 Y124.672 E.01644
G1 X136.066 Y123.541 E.04921
G1 X136.066 Y123.007 E.01644
G1 X134.935 Y124.138 E.04921
G1 X134.935 Y123.603 E.01644
G1 X136.066 Y122.473 E.04921
G1 X136.066 Y121.939 E.01644
G1 X134.935 Y123.069 E.04921
G1 X134.935 Y122.535 E.01644
G1 X136.066 Y121.405 E.04921
G1 X136.066 Y120.87 E.01644
G1 X134.935 Y122.001 E.04921
G1 X134.935 Y121.467 E.01644
G1 X136.066 Y120.336 E.04921
G1 X136.066 Y119.802 E.01644
G1 X134.935 Y120.933 E.04921
G1 X134.935 Y120.399 E.01644
G1 X136.066 Y119.268 E.04921
G3 X136.095 Y118.705 I1.882 J-.186 E.0174
G1 X134.766 Y120.034 E.05783
; WIPE_START
G1 X136.095 Y118.705 E-.71419
G1 X136.077 Y118.825 E-.04582
; WIPE_END
G1 E-.04 F1800
G1 X132.737 Y117.256 Z2 F30000
G1 Z1.6
G1 E.8 F1800
G1 F15000
G1 X157.065 Y92.929 E1.05869
G1 X157.065 Y93.463 E.01643
G1 X133.413 Y117.115 E1.02929
G3 X133.814 Y117.248 I-.129 J1.058 E.01309
G1 X157.065 Y93.997 E1.01185
G1 X157.065 Y94.531 E.01643
G1 X134.149 Y117.447 E.99725
G1 X134.429 Y117.701 E.01163
G1 X157.065 Y95.065 E.98506
G1 X157.065 Y95.599 E.01643
G1 X134.657 Y118.007 E.97516
G1 X134.702 Y118.073 E.00246
G1 X134.827 Y118.371 E.00994
G1 X157.065 Y96.133 E.96774
G1 X157.065 Y96.667 E.01643
G1 X134.919 Y118.812 E.96372
G3 X134.935 Y119.331 I-2.516 J.337 E.01598
G1 X157.065 Y97.201 E.96303
G1 X157.065 Y97.735 E.01643
G1 X137.712 Y117.088 E.8422
G1 X138.145 Y117.068 E.01333
G1 X138.248 Y117.086 E.00323
G1 X157.065 Y98.269 E.81886
G1 X157.065 Y98.803 E.01643
G1 X138.675 Y117.193 E.8003
G3 X139.031 Y117.371 I-.26 J.971 E.01234
G1 X157.065 Y99.337 E.78478
G1 X157.065 Y99.872 E.01643
G1 X139.331 Y117.605 E.77173
G3 X139.578 Y117.892 I-.586 J.754 E.01173
G1 X157.065 Y100.406 E.76098
G1 X157.065 Y100.94 E.01643
G1 X139.77 Y118.235 E.75265
G3 X139.901 Y118.637 I-1.68 J.772 E.01306
G1 X157.065 Y101.474 E.74692
G1 X157.065 Y102.008 E.01643
G1 X139.935 Y119.137 E.74544
G1 X139.935 Y119.671 E.01644
G1 X157.065 Y102.542 E.74544
G1 X157.065 Y103.076 E.01643
G1 X139.935 Y120.205 E.74544
G1 X139.935 Y120.739 E.01644
G1 X157.065 Y103.61 E.74545
G1 X157.065 Y104.144 E.01643
G1 X139.935 Y121.273 E.74545
G1 X139.935 Y121.808 E.01644
G1 X157.065 Y104.678 E.74545
G1 X157.065 Y105.212 E.01643
G1 X139.935 Y122.342 E.74545
G1 X139.935 Y122.876 E.01644
G1 X157.065 Y105.746 E.74545
G1 X157.065 Y106.28 E.01643
G1 X139.935 Y123.41 E.74546
G1 X139.935 Y123.944 E.01644
G1 X157.065 Y106.814 E.74546
G1 X157.065 Y107.348 E.01643
G1 X139.935 Y124.478 E.74546
G1 X139.935 Y125.012 E.01644
G1 X157.065 Y107.882 E.74546
G1 X157.065 Y108.416 E.01643
G1 X139.935 Y125.546 E.74547
G1 X139.935 Y126.08 E.01644
G1 X157.065 Y108.95 E.74547
G1 X157.065 Y109.484 E.01643
G1 X139.935 Y126.614 E.74547
G1 X139.935 Y127.149 E.01644
G1 X157.065 Y110.018 E.74547
G1 X157.065 Y110.552 E.01643
G1 X139.935 Y127.683 E.74547
G1 X139.935 Y128.217 E.01644
G1 X157.065 Y111.087 E.74548
G1 X157.065 Y111.621 E.01643
G1 X139.934 Y128.751 E.74548
G1 X139.934 Y129.285 E.01644
G1 X157.065 Y112.155 E.74548
G1 X157.065 Y112.689 E.01643
G1 X139.934 Y129.819 E.74548
G1 X139.934 Y130.353 E.01644
G1 X157.065 Y113.223 E.74548
G1 X157.065 Y113.757 E.01643
G1 X139.934 Y130.887 E.74549
G1 X139.934 Y131.421 E.01644
G1 X157.065 Y114.291 E.74549
G1 X157.065 Y114.825 E.01643
G1 X139.934 Y131.955 E.74549
G1 X139.934 Y132.489 E.01644
G1 X157.065 Y115.359 E.74549
G1 X157.065 Y115.893 E.01643
G1 X139.934 Y133.024 E.74549
G3 X139.806 Y133.685 I-2.005 J-.044 E.02084
G1 X157.065 Y116.427 E.75106
G1 X157.065 Y116.961 E.01643
G1 X108.961 Y165.065 E2.09339
G1 X109.495 Y165.065 E.01643
G1 X157.065 Y117.495 E2.07014
G1 X157.065 Y118.029 E.01643
G1 X110.029 Y165.065 E2.0469
G1 X110.563 Y165.065 E.01643
G1 X157.065 Y118.563 E2.02366
G1 X157.065 Y119.097 E.01643
G1 X111.097 Y165.065 E2.00042
G1 X111.631 Y165.065 E.01643
G1 X157.065 Y119.631 E1.97718
G1 X157.065 Y120.165 E.01643
G1 X112.165 Y165.065 E1.95394
G1 X112.699 Y165.065 E.01643
G1 X157.065 Y120.699 E1.9307
G1 X157.065 Y121.233 E.01643
G1 X113.233 Y165.065 E1.90746
G1 X113.768 Y165.065 E.01643
G1 X157.065 Y121.768 E1.88422
G1 X157.065 Y122.302 E.01643
G1 X114.302 Y165.065 E1.86098
G1 X114.836 Y165.065 E.01643
G1 X157.065 Y122.836 E1.83773
G1 X157.065 Y123.37 E.01643
G1 X115.37 Y165.065 E1.81449
G1 X115.904 Y165.065 E.01643
G1 X157.065 Y123.904 E1.79125
G1 X157.065 Y124.438 E.01643
G1 X116.438 Y165.065 E1.76801
G1 X116.972 Y165.065 E.01643
G1 X157.065 Y124.972 E1.74477
G1 X157.065 Y125.506 E.01643
G1 X117.506 Y165.065 E1.72153
G1 X118.04 Y165.065 E.01643
G1 X157.065 Y126.04 E1.69829
G1 X157.065 Y126.574 E.01643
G1 X118.574 Y165.065 E1.67505
G1 X119.108 Y165.065 E.01643
G1 X157.065 Y127.108 E1.65181
G1 X157.065 Y127.642 E.01643
G1 X119.642 Y165.065 E1.62857
G1 X120.176 Y165.065 E.01643
G1 X157.065 Y128.176 E1.60533
G1 X157.065 Y128.71 E.01643
G1 X120.71 Y165.065 E1.58209
G1 X121.244 Y165.065 E.01643
G1 X157.065 Y129.244 E1.55884
G1 X157.065 Y129.778 E.01643
G1 X121.778 Y165.065 E1.5356
G1 X122.312 Y165.065 E.01643
G1 X157.065 Y130.312 E1.51236
G1 X157.065 Y130.846 E.01643
G1 X122.846 Y165.065 E1.48912
G1 X123.38 Y165.065 E.01643
G1 X157.065 Y131.38 E1.46588
G1 X157.065 Y131.914 E.01643
G1 X123.914 Y165.065 E1.44264
G1 X124.449 Y165.065 E.01643
G1 X157.065 Y132.449 E1.4194
G1 X157.065 Y132.983 E.01643
G1 X124.983 Y165.065 E1.39616
G1 X125.517 Y165.065 E.01643
G1 X157.065 Y133.517 E1.37292
G1 X157.065 Y134.051 E.01643
G1 X126.051 Y165.065 E1.34968
G1 X126.585 Y165.065 E.01643
G1 X157.065 Y134.585 E1.32644
G1 X157.065 Y135.119 E.01643
G1 X127.119 Y165.065 E1.30319
G1 X127.653 Y165.065 E.01643
G1 X157.065 Y135.653 E1.27995
G1 X157.065 Y136.187 E.01643
G1 X128.187 Y165.065 E1.25671
G1 X128.721 Y165.065 E.01643
G1 X157.065 Y136.721 E1.23347
G1 X157.065 Y137.255 E.01643
G1 X129.255 Y165.065 E1.21023
G1 X129.789 Y165.065 E.01643
G1 X157.065 Y137.789 E1.18699
M73 P76 R5
G1 X157.065 Y138.323 E.01643
G1 X130.323 Y165.065 E1.16375
G1 X130.857 Y165.065 E.01643
G1 X157.065 Y138.857 E1.14051
G1 X157.065 Y139.391 E.01643
G1 X131.391 Y165.065 E1.11727
G1 X131.925 Y165.065 E.01643
G1 X157.065 Y139.925 E1.09403
G1 X157.065 Y140.459 E.01643
G1 X132.459 Y165.065 E1.07078
G1 X132.993 Y165.065 E.01643
G1 X157.065 Y140.993 E1.04754
G1 X157.065 Y141.527 E.01643
G1 X133.527 Y165.065 E1.0243
G1 X134.061 Y165.065 E.01643
G1 X157.065 Y142.061 E1.00106
G1 X157.065 Y142.595 E.01643
G1 X134.595 Y165.065 E.97782
G1 X135.13 Y165.065 E.01643
G1 X157.065 Y143.13 E.95458
G1 X157.065 Y143.664 E.01643
G1 X135.664 Y165.065 E.93134
G1 X136.198 Y165.065 E.01643
G1 X157.065 Y144.198 E.9081
G1 X157.065 Y144.732 E.01643
G1 X136.732 Y165.065 E.88486
G1 X137.266 Y165.065 E.01643
G1 X157.065 Y145.266 E.86162
G1 X157.065 Y145.8 E.01643
G1 X137.8 Y165.065 E.83838
G1 X138.334 Y165.065 E.01643
G1 X157.065 Y146.334 E.81514
G1 X157.065 Y146.868 E.01643
G1 X138.868 Y165.065 E.79189
G1 X139.402 Y165.065 E.01643
G1 X157.065 Y147.402 E.76865
G1 X157.065 Y147.936 E.01643
G1 X139.936 Y165.065 E.74541
G1 X140.47 Y165.065 E.01643
G1 X157.065 Y148.47 E.72217
G1 X157.065 Y149.004 E.01643
G1 X141.004 Y165.065 E.69893
G1 X141.538 Y165.065 E.01643
G1 X157.065 Y149.538 E.67569
G1 X157.065 Y150.072 E.01643
G1 X142.072 Y165.065 E.65245
G1 X142.606 Y165.065 E.01643
G1 X157.065 Y150.606 E.62921
G1 X157.065 Y151.14 E.01643
G1 X143.14 Y165.065 E.60597
G1 X143.674 Y165.065 E.01643
G1 X157.065 Y151.674 E.58273
G1 X157.065 Y152.208 E.01643
G1 X144.208 Y165.065 E.55949
G1 X144.742 Y165.065 E.01643
G1 X157.065 Y152.742 E.53624
G1 X157.065 Y153.276 E.01643
G1 X145.276 Y165.065 E.513
G1 X145.81 Y165.065 E.01643
G1 X157.065 Y153.81 E.48976
G1 X157.065 Y154.345 E.01643
G1 X146.345 Y165.065 E.46652
G1 X146.879 Y165.065 E.01643
G1 X157.065 Y154.879 E.44328
G1 X157.065 Y155.413 E.01643
G1 X147.413 Y165.065 E.42004
G1 X147.947 Y165.065 E.01643
G1 X157.065 Y155.947 E.3968
G1 X157.065 Y156.481 E.01643
G1 X148.481 Y165.065 E.37356
G1 X149.015 Y165.065 E.01643
G1 X157.065 Y157.015 E.35032
G1 X157.065 Y157.549 E.01643
G1 X149.549 Y165.065 E.32708
G1 X150.083 Y165.065 E.01643
G1 X157.065 Y158.083 E.30384
G1 X157.065 Y158.617 E.01643
G1 X150.447 Y165.234 E.28798
; WIPE_START
G1 X151.861 Y163.82 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X154.62 Y165.594 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.116536
G1 F15000
G1 X154.509 Y165.549 E.00072
G1 X154.409 Y165.415 E.00101
; WIPE_START
G1 X154.509 Y165.549 E-.44394
G1 X154.62 Y165.594 E-.31606
; WIPE_END
G1 E-.04 F1800
G1 X153.118 Y165.234 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42055
G1 F15000
G1 X153.512 Y164.84 E.01717
G3 X153.402 Y164.416 I1.166 J-.528 E.01355
G1 X152.753 Y165.065 E.02825
G1 X152.219 Y165.065 E.01643
G1 X153.369 Y163.915 E.05002
G1 X153.367 Y163.868 E.00144
G3 X153.463 Y163.286 I2.513 J.117 E.0182
G1 X151.685 Y165.065 E.07739
G1 X151.151 Y165.065 E.01643
G1 X157.065 Y159.151 E.25735
G1 X157.065 Y159.685 E.01643
G1 X155.286 Y161.464 E.07741
G1 X155.76 Y161.374 E.01485
G1 X155.912 Y161.372 E.00468
G1 X157.065 Y160.219 E.05016
G1 X157.065 Y160.753 E.01643
G1 X156.41 Y161.408 E.02848
G3 X156.84 Y161.512 I-.04 J1.102 E.0137
G1 X157.234 Y161.118 E.01716
; WIPE_START
G1 X156.84 Y161.512 E-.21191
G1 X156.686 Y161.453 E-.06262
G1 X156.41 Y161.408 E-.10625
G1 X157.065 Y160.753 E-.35171
G1 X157.065 Y160.681 E-.02752
; WIPE_END
G1 E-.04 F1800
G1 X157.121 Y153.048 Z2 F30000
G1 X157.594 Y89.447 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.10972
G1 F15000
G1 X157.455 Y89.556 E.00096
; WIPE_START
G1 X157.594 Y89.447 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X149.972 Y89.84 Z2 F30000
G1 X98.766 Y92.482 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42055
G1 F15000
G1 X100.711 Y90.537 E.08467
G1 X100.24 Y90.626 E.01476
G1 X100.086 Y90.628 E.00475
G1 X98.935 Y91.779 E.05007
G1 X98.935 Y91.245 E.01643
G1 X99.588 Y90.592 E.02842
G3 X99.158 Y90.488 I.043 J-1.124 E.01371
G1 X98.766 Y90.88 E.01707
; WIPE_START
G1 X99.158 Y90.488 E-.21083
G1 X99.307 Y90.545 E-.06042
G1 X99.588 Y90.592 E-.10857
G1 X98.935 Y91.245 E-.35095
G1 X98.935 Y91.322 E-.02923
; WIPE_END
G1 E-.04 F1800
G1 X98.585 Y89.591 Z2 F30000
G1 Z1.6
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.116539
G1 F15000
G1 X98.45 Y89.491 E.00101
G1 X98.406 Y89.381 E.00071
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X98.45 Y89.491 E-.31562
G1 X98.585 Y89.591 E-.44438
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 9/25
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2 I-.993 J.703 P1  F30000
G1 X129.562 Y133.342 Z2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X129.556 Y133.378 E.00121
G3 X126.398 Y133.015 I-1.556 J-.386 E.15332
G1 X126.399 Y118.92 E.46756
G3 X127.801 Y117.41 I1.626 J.104 E.07399
G3 X129.602 Y118.985 I.196 J1.594 E.08956
G1 X129.601 Y133.08 E.46756
G1 X129.571 Y133.283 E.0068
M204 S250
G1 X129.176 Y133.285 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X129.174 Y133.288 E.00008
G3 X126.79 Y133.005 I-1.174 J-.294 E.10736
G1 X126.791 Y118.94 E.4322
G3 X127.849 Y117.799 I1.228 J.078 E.05175
G3 X129.21 Y118.995 I.148 J1.204 E.06283
G1 X129.209 Y133.06 E.4322
G1 X129.184 Y133.226 E.00514
; WIPE_START
M204 S10000
G1 X129.174 Y133.288 E-.02377
G1 X129.115 Y133.47 E-.07289
G1 X129 Y133.682 E-.09158
G1 X128.845 Y133.866 E-.09159
G1 X128.657 Y134.017 E-.09151
G1 X128.452 Y134.122 E-.08743
G1 X128.269 Y134.18 E-.07292
G1 X128.03 Y134.21 E-.09156
G1 X127.79 Y134.192 E-.09159
G1 X127.675 Y134.16 E-.04516
; WIPE_END
G1 E-.04 F1800
G1 X131.702 Y133.934 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X131.68 Y133.9 E.00135
G3 X131.398 Y133.015 I1.321 J-.908 E.03125
G1 X131.399 Y118.92 E.46756
G3 X132.801 Y117.41 I1.607 J.086 E.07417
G3 X134.602 Y118.985 I.196 J1.594 E.08956
G1 X134.601 Y133.08 E.46756
G3 X131.885 Y134.143 I-1.6 J-.088 E.12152
G1 X131.741 Y133.979 E.00723
M204 S250
G1 X132.001 Y133.683 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X132.003 Y133.68 E.00012
G3 X131.79 Y133.005 I.997 J-.686 E.02205
G1 X131.791 Y118.94 E.4322
G3 X132.849 Y117.799 I1.213 J.065 E.05188
G3 X134.21 Y118.995 I.148 J1.204 E.06283
G1 X134.209 Y133.06 E.4322
G3 X132.158 Y133.863 I-1.208 J-.067 E.08499
G1 X132.04 Y133.728 E.0055
; WIPE_START
M204 S10000
G1 X132.003 Y133.68 E-.02332
G1 X131.885 Y133.47 E-.09139
G1 X131.814 Y133.24 E-.09157
G1 X131.79 Y133.005 E-.08954
G1 X131.79 Y131.784 E-.46418
; WIPE_END
G1 E-.04 F1800
G1 X134.848 Y124.791 Z2.2 F30000
G1 X138.079 Y117.403 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X138.12 Y117.402 E.00135
G3 X139.602 Y118.985 I-.123 J1.601 E.07896
G1 X139.601 Y133.08 E.46756
G3 X136.398 Y133.015 I-1.6 J-.088 E.16334
G1 X136.399 Y118.92 E.46756
G3 X137.801 Y117.41 I1.626 J.104 E.07399
G1 X138.019 Y117.404 E.00725
M204 S250
G1 X138.089 Y117.793 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X138.09 Y117.794 E.00005
G3 X139.21 Y118.995 I-.093 J1.209 E.05542
G1 X139.209 Y133.06 E.4322
G3 X136.79 Y133.005 I-1.208 J-.067 E.11444
G1 X136.791 Y118.94 E.4322
G3 X137.849 Y117.799 I1.228 J.078 E.05175
G1 X138.029 Y117.795 E.00551
; WIPE_START
M204 S10000
G1 X138.09 Y117.794 E-.02337
G1 X138.328 Y117.835 E-.09163
G1 X138.552 Y117.923 E-.09155
G1 X138.755 Y118.054 E-.09156
G1 X138.927 Y118.222 E-.09158
G1 X139.063 Y118.421 E-.09164
G1 X139.156 Y118.643 E-.0915
G1 X139.21 Y118.995 E-.13507
G1 X139.21 Y119.132 E-.05209
; WIPE_END
G1 E-.04 F1800
G1 X133.732 Y124.447 Z2.2 F30000
G1 X124.561 Y133.347 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X124.552 Y133.395 E.00162
G3 X121.398 Y133.015 I-1.551 J-.403 E.15274
G1 X121.399 Y118.92 E.46756
G3 X122.801 Y117.41 I1.626 J.104 E.07399
G3 X124.602 Y118.985 I.196 J1.594 E.08956
G1 X124.601 Y133.08 E.46756
G1 X124.57 Y133.288 E.00696
M204 S250
G1 X124.174 Y133.289 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X124.172 Y133.298 E.00031
G3 X121.79 Y133.005 I-1.171 J-.304 E.10702
G1 X121.791 Y118.94 E.4322
G3 X122.849 Y117.799 I1.228 J.078 E.05175
G3 X124.21 Y118.995 I.148 J1.204 E.06283
M73 P77 R5
G1 X124.209 Y133.06 E.4322
G1 X124.183 Y133.229 E.00525
; WIPE_START
M204 S10000
G1 X124.172 Y133.298 E-.02658
G1 X124.095 Y133.515 E-.08736
G1 X124 Y133.682 E-.07293
G1 X123.845 Y133.866 E-.09159
G1 X123.657 Y134.017 E-.09151
G1 X123.452 Y134.122 E-.08743
G1 X123.269 Y134.18 E-.07292
G1 X123.03 Y134.21 E-.09156
G1 X122.79 Y134.192 E-.09159
G1 X122.672 Y134.159 E-.04653
; WIPE_END
G1 E-.04 F1800
G1 X120.654 Y126.798 Z2.2 F30000
G1 X118.079 Y117.403 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X118.12 Y117.402 E.00135
G3 X119.602 Y118.985 I-.123 J1.601 E.07896
G1 X119.601 Y133.08 E.46756
G3 X116.398 Y133.015 I-1.6 J-.088 E.16334
G1 X116.399 Y118.92 E.46756
G3 X117.801 Y117.41 I1.626 J.104 E.07399
G1 X118.019 Y117.404 E.00725
M204 S250
G1 X118.092 Y117.793 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X118.328 Y117.836 E.00736
G3 X119.21 Y118.995 I-.33 J1.167 E.048
G1 X119.209 Y133.06 E.4322
G3 X116.79 Y133.005 I-1.208 J-.067 E.11444
G1 X116.791 Y118.94 E.4322
G3 X117.849 Y117.799 I1.228 J.078 E.05175
G3 X118.032 Y117.791 I.148 J1.204 E.00562
; WIPE_START
M204 S10000
G1 X118.328 Y117.836 E-.11361
G1 X118.552 Y117.923 E-.09152
G1 X118.755 Y118.054 E-.09156
G1 X118.927 Y118.222 E-.09155
G1 X119.063 Y118.421 E-.09168
G1 X119.156 Y118.643 E-.0915
G1 X119.21 Y118.995 E-.13507
G1 X119.21 Y119.135 E-.05352
; WIPE_END
G1 E-.04 F1800
G1 X115.44 Y112.499 Z2.2 F30000
G1 X102.077 Y88.977 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X102.131 Y88.842 E.00482
G2 X102.017 Y86.891 I-2.15 J-.853 E.06691
G1 X101.848 Y86.602 E.01112
G1 X154.162 Y86.602 E1.73538
G1 X153.993 Y86.871 E.01054
G2 X157.398 Y89.846 I2.026 J1.118 E.20828
G1 X157.398 Y162.154 E2.39858
G2 X153.89 Y164.923 I-1.379 J1.86 E.20063
G2 X154.154 Y165.398 I3.288 J-1.515 E.01802
G1 X101.838 Y165.398 E1.73543
G2 X98.602 Y162.154 I-1.854 J-1.386 E.21902
G1 X98.602 Y89.846 E2.39858
G2 X101.97 Y89.169 I1.379 J-1.858 E.12843
G1 X102.048 Y89.029 E.00531
M204 S250
G1 X101.671 Y88.922 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X101.729 Y88.807 E.00393
G2 X100.704 Y86.226 I-1.729 J-.808 E.09556
G1 X100.708 Y86.226 E.00011
G3 X101.003 Y86.21 I.291 J2.667 E.00908
G1 X155.114 Y86.213 E1.6627
G3 X155.294 Y86.226 I-.03 J1.639 E.00552
G2 X157.774 Y88.704 I.708 J1.772 E.23174
G1 X157.774 Y88.708 E.00012
G3 X157.79 Y89.003 I-2.666 J.291 E.00908
G1 X157.79 Y162.997 E2.27364
G3 X157.774 Y163.295 I-3.277 J-.029 E.00917
G2 X155.295 Y165.774 I-1.772 J.707 E.23171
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
G3 X154.997 Y165.79 I-.327 J-3.266 E.00917
G1 X101.003 Y165.79 E1.6591
G3 X100.706 Y165.774 I.03 J-3.306 E.00912
G2 X98.226 Y163.296 I-.706 J-1.774 E.23203
G3 X98.21 Y162.997 I3.258 J-.327 E.00919
G1 X98.21 Y89.003 E2.27364
G3 X98.226 Y88.704 I3.267 J.029 E.0092
G2 X101.641 Y88.974 I1.773 J-.704 E.13063
G1 X101.641 Y88.973 E.00001
; WIPE_START
M204 S10000
G1 X101.729 Y88.807 E-.0714
G1 X101.833 Y88.539 E-.10933
G1 X101.877 Y88.357 E-.07135
G1 X101.908 Y88.086 E-.10346
G1 X101.906 Y87.879 E-.07856
G1 X101.87 Y87.612 E-.10248
G1 X101.75 Y87.234 E-.15071
G1 X101.66 Y87.065 E-.07271
; WIPE_END
G1 E-.04 F1800
G1 X101.564 Y86.554 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.113136
G1 F15000
G1 X101.482 Y86.447 E.00077
G1 X101.379 Y86.406 E.00063
; WIPE_START
G1 X101.482 Y86.447 E-.34198
G1 X101.564 Y86.554 E-.41802
; WIPE_END
G1 E-.04 F1800
G1 X98.544 Y89.556 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; LINE_WIDTH: 0.11033
G1 F15000
G1 X98.406 Y89.446 E.00097
; WIPE_START
G1 X98.544 Y89.556 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X106.167 Y89.166 Z2.2 F30000
G1 X153.109 Y86.766 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42053
G1 F15000
G1 X153.506 Y87.163 E.01729
G1 X153.397 Y87.588 E.01349
G1 X152.744 Y86.935 E.02839
G1 X152.21 Y86.935 E.01643
G1 X153.372 Y88.097 E.05054
G2 X153.466 Y88.725 I2.134 J0 E.01964
G1 X151.676 Y86.935 E.0779
G1 X151.142 Y86.935 E.01643
G1 X157.065 Y92.858 E.25773
G1 X157.065 Y92.324 E.01643
G1 X155.265 Y90.524 E.07831
G2 X155.903 Y90.629 I.741 J-2.527 E.01995
G1 X157.065 Y91.79 E.05054
G1 X157.065 Y91.256 E.01643
G1 X156.412 Y90.603 E.02839
G2 X156.815 Y90.508 I-.186 J-1.69 E.01277
G1 X156.84 Y90.497 E.00084
G1 X157.234 Y90.891 E.01715
; WIPE_START
G1 X156.84 Y90.497 E-.21184
G1 X156.815 Y90.508 E-.01041
G1 X156.412 Y90.603 E-.1573
G1 X157.065 Y91.256 E-.35066
G1 X157.065 Y91.334 E-.02979
; WIPE_END
G1 E-.04 F1800
G1 X157.446 Y89.561 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.113251
G1 F15000
G1 X157.555 Y89.479 E.00078
G1 X157.594 Y89.38 E.00061
; WIPE_START
G1 X157.555 Y89.479 E-.33281
G1 X157.446 Y89.561 E-.42719
; WIPE_END
G1 E-.04 F1800
G1 X157.234 Y93.562 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42053
G1 F15000
G1 X150.608 Y86.935 E.28835
G1 X150.074 Y86.935 E.01643
G1 X157.065 Y93.926 E.3042
G1 X157.065 Y94.46 E.01643
G1 X149.54 Y86.935 E.32744
G1 X149.006 Y86.935 E.01643
G1 X157.065 Y94.994 E.35068
G1 X157.065 Y95.528 E.01643
G1 X148.472 Y86.935 E.37392
G1 X147.938 Y86.935 E.01643
G1 X157.065 Y96.062 E.39716
G1 X157.065 Y96.596 E.01643
G1 X147.404 Y86.935 E.4204
G1 X146.87 Y86.935 E.01643
G1 X157.065 Y97.13 E.44363
G1 X157.065 Y97.664 E.01643
G1 X146.336 Y86.935 E.46687
G1 X145.802 Y86.935 E.01643
G1 X157.065 Y98.198 E.49011
G1 X157.065 Y98.732 E.01643
G1 X145.268 Y86.935 E.51335
G1 X144.734 Y86.935 E.01643
G1 X157.065 Y99.266 E.53659
G1 X157.065 Y99.8 E.01643
G1 X144.2 Y86.935 E.55983
G1 X143.666 Y86.935 E.01643
G1 X157.065 Y100.334 E.58307
G1 X157.065 Y100.868 E.01643
G1 X143.132 Y86.935 E.6063
G1 X142.598 Y86.935 E.01643
G1 X157.065 Y101.402 E.62954
G1 X157.065 Y101.936 E.01643
G1 X142.064 Y86.935 E.65278
G1 X141.53 Y86.935 E.01643
G1 X157.065 Y102.47 E.67602
G1 X157.065 Y103.004 E.01643
G1 X140.996 Y86.935 E.69926
G1 X140.462 Y86.935 E.01643
G1 X157.065 Y103.538 E.7225
G1 X157.065 Y104.072 E.01643
G1 X139.928 Y86.935 E.74573
G1 X139.394 Y86.935 E.01643
G1 X157.065 Y104.606 E.76897
G1 X157.065 Y105.14 E.01643
G1 X138.86 Y86.935 E.79221
G1 X138.326 Y86.935 E.01643
G1 X157.065 Y105.674 E.81545
G1 X157.065 Y106.208 E.01643
G1 X137.792 Y86.935 E.83869
G1 X137.258 Y86.935 E.01643
G1 X157.065 Y106.742 E.86193
G1 X157.065 Y107.276 E.01643
G1 X136.724 Y86.935 E.88516
G1 X136.19 Y86.935 E.01643
G1 X157.065 Y107.81 E.9084
G1 X157.065 Y108.345 E.01643
G1 X135.655 Y86.935 E.93164
G1 X135.121 Y86.935 E.01643
G1 X157.065 Y108.879 E.95488
G1 X157.065 Y109.413 E.01643
G1 X134.587 Y86.935 E.97812
G1 X134.053 Y86.935 E.01643
G1 X157.065 Y109.947 E1.00136
G1 X157.065 Y110.481 E.01643
G1 X133.519 Y86.935 E1.0246
G1 X132.985 Y86.935 E.01643
G1 X157.065 Y111.015 E1.04783
G1 X157.065 Y111.549 E.01643
G1 X132.451 Y86.935 E1.07107
G1 X131.917 Y86.935 E.01643
G1 X157.065 Y112.083 E1.09431
G1 X157.065 Y112.617 E.01643
G1 X131.383 Y86.935 E1.11755
G1 X130.849 Y86.935 E.01643
G1 X157.065 Y113.151 E1.14079
G1 X157.065 Y113.685 E.01643
G1 X130.315 Y86.935 E1.16403
G1 X129.781 Y86.935 E.01643
G1 X157.065 Y114.219 E1.18726
G1 X157.065 Y114.753 E.01643
G1 X129.247 Y86.935 E1.2105
G1 X128.713 Y86.935 E.01643
G1 X157.065 Y115.287 E1.23374
G1 X157.065 Y115.821 E.01643
G1 X128.179 Y86.935 E1.25698
G1 X127.645 Y86.935 E.01643
G1 X157.065 Y116.355 E1.28022
G1 X157.065 Y116.889 E.01643
G1 X127.111 Y86.935 E1.30346
G1 X126.577 Y86.935 E.01643
G1 X157.065 Y117.423 E1.3267
G1 X157.065 Y117.957 E.01643
G1 X126.043 Y86.935 E1.34993
G1 X125.509 Y86.935 E.01643
G1 X157.065 Y118.491 E1.37317
G1 X157.065 Y119.025 E.01643
G1 X124.975 Y86.935 E1.39641
G1 X124.441 Y86.935 E.01643
G1 X157.065 Y119.559 E1.41965
G1 X157.065 Y120.093 E.01643
G1 X123.907 Y86.935 E1.44289
G1 X123.373 Y86.935 E.01643
G1 X157.065 Y120.627 E1.46613
G1 X157.065 Y121.161 E.01643
G1 X122.839 Y86.935 E1.48936
G1 X122.305 Y86.935 E.01643
G1 X157.065 Y121.695 E1.5126
G1 X157.065 Y122.229 E.01643
G1 X121.771 Y86.935 E1.53584
G1 X121.237 Y86.935 E.01643
G1 X157.065 Y122.763 E1.55908
G1 X157.065 Y123.297 E.01643
G1 X120.703 Y86.935 E1.58232
G1 X120.169 Y86.935 E.01643
G1 X157.065 Y123.831 E1.60556
G1 X157.065 Y124.365 E.01643
G1 X119.635 Y86.935 E1.62879
G1 X119.101 Y86.935 E.01643
G1 X157.065 Y124.899 E1.65203
G1 X157.065 Y125.433 E.01643
G1 X118.567 Y86.935 E1.67527
G1 X118.033 Y86.935 E.01643
G1 X157.065 Y125.967 E1.69851
G1 X157.065 Y126.501 E.01643
G1 X117.499 Y86.935 E1.72175
G1 X116.965 Y86.935 E.01643
G1 X157.065 Y127.035 E1.74499
G1 X157.065 Y127.569 E.01643
G1 X116.431 Y86.935 E1.76823
G1 X115.897 Y86.935 E.01643
G1 X157.065 Y128.103 E1.79146
G1 X157.065 Y128.637 E.01643
G1 X115.363 Y86.935 E1.8147
G1 X114.829 Y86.935 E.01643
G1 X157.065 Y129.171 E1.83794
G1 X157.065 Y129.705 E.01643
G1 X114.295 Y86.935 E1.86118
G1 X113.761 Y86.935 E.01643
G1 X157.065 Y130.239 E1.88442
G1 X157.065 Y130.773 E.01643
G1 X113.227 Y86.935 E1.90766
G1 X112.693 Y86.935 E.01643
G1 X157.065 Y131.307 E1.93089
G1 X157.065 Y131.841 E.01643
G1 X112.159 Y86.935 E1.95413
G1 X111.625 Y86.935 E.01643
G1 X157.065 Y132.375 E1.97737
G1 X157.065 Y132.909 E.01643
G1 X111.091 Y86.935 E2.00061
M73 P78 R5
G1 X110.556 Y86.935 E.01643
G1 X157.065 Y133.444 E2.02385
G1 X157.065 Y133.978 E.01643
G1 X110.022 Y86.935 E2.04709
G1 X109.488 Y86.935 E.01643
G1 X157.065 Y134.512 E2.07033
G1 X157.065 Y135.046 E.01643
G1 X108.954 Y86.935 E2.09356
G1 X108.42 Y86.935 E.01643
G1 X138.681 Y117.196 E1.31682
G1 X138.525 Y117.135 E.00516
G1 X138.145 Y117.068 E.01188
G1 X138.022 Y117.071 E.00378
G1 X107.886 Y86.935 E1.31137
G1 X107.352 Y86.935 E.01643
G1 X137.543 Y117.126 E1.31379
G2 X137.147 Y117.264 I.194 J1.204 E.01298
G1 X106.818 Y86.935 E1.31976
G1 X106.284 Y86.935 E.01643
G1 X136.817 Y117.468 E1.32868
M73 P78 R4
G1 X136.543 Y117.728 E.01162
G1 X105.75 Y86.935 E1.33997
G1 X105.216 Y86.935 E.01643
G1 X136.327 Y118.046 E1.35379
G2 X136.158 Y118.411 I.971 J.67 E.01244
G1 X104.682 Y86.935 E1.36969
G1 X104.148 Y86.935 E.01643
G1 X136.071 Y118.858 E1.38917
G1 X136.066 Y119.387 E.01626
G1 X103.614 Y86.935 E1.41217
G1 X103.08 Y86.935 E.01643
G1 X133.227 Y117.082 E1.31187
G1 X133.145 Y117.068 E.00257
G1 X132.701 Y117.09 E.01366
G1 X102.546 Y86.935 E1.31223
G1 X102.4 Y86.935 E.0045
G3 X102.577 Y87.5 I-1.349 J.733 E.01833
G1 X132.283 Y117.206 E1.2927
G2 X131.935 Y117.392 I.345 J1.065 E.01221
G1 X102.633 Y88.09 E1.27513
G1 X102.634 Y88.121 E.00096
G3 X102.573 Y88.564 I-1.882 J-.033 E.01379
G1 X131.641 Y117.632 E1.26493
G2 X131.399 Y117.925 I.606 J.746 E.01175
G1 X102.444 Y88.969 E1.26001
G3 X102.266 Y89.326 I-1.126 J-.34 E.01231
G1 X131.211 Y118.27 E1.25954
G2 X131.097 Y118.69 I1.4 J.605 E.01344
G1 X102.051 Y89.645 E1.26393
G3 X101.795 Y89.922 I-.885 J-.56 E.01169
G1 X131.066 Y119.193 E1.27374
G1 X131.066 Y119.727 E.01643
G1 X129.879 Y118.54 E.05166
G3 X129.935 Y119.131 I-2.955 J.582 E.01829
G1 X131.066 Y120.261 E.04919
G1 X131.066 Y120.795 E.01643
G1 X129.935 Y119.665 E.04919
G1 X129.935 Y120.199 E.01643
G1 X131.066 Y121.329 E.04919
G1 X131.066 Y121.863 E.01643
G1 X129.935 Y120.733 E.04919
G1 X129.935 Y121.267 E.01643
G1 X131.066 Y122.397 E.04919
G1 X131.066 Y122.931 E.01643
G1 X129.935 Y121.801 E.04919
G1 X129.935 Y122.334 E.01643
G1 X131.066 Y123.465 E.04919
G1 X131.065 Y123.999 E.01643
G1 X129.935 Y122.868 E.04919
G1 X129.935 Y123.402 E.01643
G1 X131.065 Y124.533 E.04919
G1 X131.065 Y125.067 E.01643
G1 X129.935 Y123.936 E.04919
G1 X129.935 Y124.47 E.01643
G1 X131.065 Y125.601 E.04919
G1 X131.065 Y126.135 E.01643
G1 X129.935 Y125.004 E.04919
G1 X129.935 Y125.538 E.01643
G1 X131.065 Y126.669 E.04919
G1 X131.065 Y127.203 E.01643
G1 X129.935 Y126.072 E.04919
G1 X129.935 Y126.606 E.01643
G1 X131.065 Y127.737 E.04919
G1 X131.065 Y128.271 E.01643
G1 X129.935 Y127.14 E.04919
G1 X129.935 Y127.674 E.01643
G1 X131.065 Y128.805 E.04919
G1 X131.065 Y129.339 E.01643
G1 X129.935 Y128.208 E.04919
G1 X129.934 Y128.742 E.01643
G1 X131.065 Y129.873 E.04919
G1 X131.065 Y130.407 E.01643
G1 X129.934 Y129.276 E.04919
G1 X129.934 Y129.81 E.01643
G1 X131.065 Y130.941 E.04919
G1 X131.065 Y131.475 E.01643
G1 X129.934 Y130.344 E.04919
G1 X129.934 Y130.878 E.01643
G1 X131.065 Y132.009 E.04919
G1 X131.065 Y132.543 E.01643
G1 X129.934 Y131.412 E.04919
G1 X129.934 Y131.946 E.01643
G1 X131.26 Y133.272 E.05769
; WIPE_START
G1 X129.934 Y131.946 E-.71241
G1 X129.934 Y131.821 E-.0476
; WIPE_END
G1 E-.04 F1800
G1 X132.731 Y134.743 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
G1 F15000
G1 X157.065 Y159.077 E1.05889
G1 X157.065 Y158.542 E.01643
G1 X133.414 Y134.891 E1.0292
G2 X133.809 Y134.753 I-.698 J-2.629 E.01291
G1 X157.065 Y158.008 E1.01199
G1 X157.065 Y157.474 E.01643
G1 X134.144 Y134.554 E.99741
G2 X134.425 Y134.301 I-.485 J-.822 E.01171
G1 X157.065 Y156.94 E.98518
G1 X157.065 Y156.406 E.01643
G1 X134.653 Y133.995 E.97524
G2 X134.824 Y133.632 I-.9 J-.646 E.01242
G1 X157.065 Y155.872 E.9678
G1 X157.065 Y155.338 E.01643
G1 X134.921 Y133.195 E.96361
G1 X134.934 Y132.674 E.01603
G1 X157.065 Y154.804 E.96303
G1 X157.065 Y154.27 E.01643
G1 X137.706 Y134.911 E.84242
G2 X138.241 Y134.913 I.271 J-1.324 E.01659
G1 X157.065 Y153.736 E.81912
G1 X157.065 Y153.202 E.01643
G1 X138.674 Y134.812 E.80029
G1 X139.033 Y134.637 E.01229
G1 X157.065 Y152.668 E.78465
G1 X157.065 Y152.134 E.01643
G1 X139.333 Y134.403 E.7716
G1 X139.581 Y134.116 E.01165
G1 X157.065 Y151.6 E.76084
G1 X157.065 Y151.066 E.01643
G1 X139.773 Y133.775 E.75244
G2 X139.896 Y133.363 I-2.34 J-.921 E.01323
G1 X157.065 Y150.532 E.74711
G1 X157.065 Y149.998 E.01643
G1 X139.934 Y132.868 E.74545
G1 X139.934 Y132.334 E.01643
G1 X157.065 Y149.464 E.74545
G1 X157.065 Y148.93 E.01643
G1 X139.934 Y131.8 E.74545
G1 X139.934 Y131.266 E.01643
G1 X157.065 Y148.396 E.74545
G1 X157.065 Y147.862 E.01643
G1 X139.934 Y130.732 E.74545
G1 X139.934 Y130.198 E.01643
G1 X157.065 Y147.328 E.74544
G1 X157.065 Y146.794 E.01643
G1 X139.934 Y129.664 E.74544
G1 X139.934 Y129.13 E.01643
G1 X157.065 Y146.26 E.74544
G1 X157.065 Y145.726 E.01643
G1 X139.934 Y128.596 E.74544
G1 X139.935 Y128.062 E.01643
G1 X157.065 Y145.192 E.74544
G1 X157.065 Y144.658 E.01643
G1 X139.935 Y127.528 E.74543
G1 X139.935 Y126.994 E.01643
G1 X157.065 Y144.124 E.74543
G1 X157.065 Y143.59 E.01643
G1 X139.935 Y126.46 E.74543
G1 X139.935 Y125.926 E.01643
G1 X157.065 Y143.056 E.74543
M73 P79 R4
G1 X157.065 Y142.522 E.01643
G1 X139.935 Y125.392 E.74543
G1 X139.935 Y124.858 E.01643
G1 X157.065 Y141.988 E.74542
G1 X157.065 Y141.454 E.01643
G1 X139.935 Y124.324 E.74542
G1 X139.935 Y123.79 E.01643
G1 X157.065 Y140.92 E.74542
G1 X157.065 Y140.386 E.01643
G1 X139.935 Y123.256 E.74542
G1 X139.935 Y122.722 E.01643
G1 X157.065 Y139.852 E.74541
G1 X157.065 Y139.318 E.01643
G1 X139.935 Y122.188 E.74541
G1 X139.935 Y121.654 E.01643
G1 X157.065 Y138.784 E.74541
G1 X157.065 Y138.25 E.01643
G1 X139.935 Y121.12 E.74541
G1 X139.935 Y120.586 E.01643
G1 X157.065 Y137.716 E.74541
G1 X157.065 Y137.182 E.01643
G1 X139.935 Y120.052 E.7454
G1 X139.935 Y119.518 E.01643
G1 X157.065 Y136.648 E.7454
G1 X157.065 Y136.114 E.01643
G1 X139.935 Y118.984 E.7454
G2 X139.806 Y118.321 I-1.726 J-.008 E.02092
G1 X157.234 Y135.749 E.7584
; WIPE_START
G1 X155.82 Y134.335 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X148.194 Y134.02 Z2.2 F30000
G1 X136.323 Y133.528 Z2.2
G1 Z1.8
G1 E.8 F1800
G1 F15000
G1 X134.934 Y132.14 E.06043
G1 X134.934 Y131.606 E.01643
G1 X136.065 Y132.736 E.04919
G1 X136.065 Y132.202 E.01643
G1 X134.934 Y131.072 E.04919
G1 X134.934 Y130.538 E.01643
G1 X136.065 Y131.668 E.04919
G1 X136.065 Y131.134 E.01643
G1 X134.934 Y130.004 E.04919
G1 X134.934 Y129.47 E.01643
G1 X136.065 Y130.6 E.04919
G1 X136.065 Y130.066 E.01643
G1 X134.934 Y128.936 E.04919
G1 X134.934 Y128.402 E.01643
G1 X136.065 Y129.532 E.04919
G1 X136.065 Y128.999 E.01643
G1 X134.935 Y127.868 E.04919
G1 X134.935 Y127.334 E.01643
G1 X136.065 Y128.465 E.04919
G1 X136.065 Y127.931 E.01643
G1 X134.935 Y126.8 E.04919
G1 X134.935 Y126.266 E.01643
G1 X136.065 Y127.397 E.04919
G1 X136.065 Y126.863 E.01643
G1 X134.935 Y125.732 E.04919
G1 X134.935 Y125.198 E.01643
G1 X136.065 Y126.329 E.04919
G1 X136.065 Y125.795 E.01643
G1 X134.935 Y124.664 E.04919
G1 X134.935 Y124.13 E.01643
G1 X136.065 Y125.261 E.04919
G1 X136.065 Y124.727 E.01643
G1 X134.935 Y123.596 E.04919
G1 X134.935 Y123.062 E.01643
G1 X136.065 Y124.193 E.04919
G1 X136.065 Y123.659 E.01643
G1 X134.935 Y122.528 E.04919
G1 X134.935 Y121.994 E.01643
G1 X136.066 Y123.125 E.04919
G1 X136.066 Y122.591 E.01643
G1 X134.935 Y121.46 E.04919
G1 X134.935 Y120.926 E.01643
G1 X136.066 Y122.057 E.04919
G1 X136.066 Y121.523 E.01643
G1 X134.935 Y120.392 E.04919
G1 X134.935 Y119.858 E.01643
G1 X136.066 Y120.989 E.04919
G1 X136.066 Y120.455 E.01643
G1 X134.935 Y119.324 E.04919
G2 X134.915 Y118.77 I-2.706 J-.179 E.0171
G1 X136.235 Y120.091 E.05746
; WIPE_START
G1 X134.915 Y118.77 E-.70961
G1 X134.929 Y118.902 E-.05039
; WIPE_END
G1 E-.04 F1800
G1 X128.74 Y117.401 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
G1 F15000
G1 X101.501 Y90.163 E1.18532
G1 X101.165 Y90.36 E.012
G1 X127.879 Y117.074 E1.16248
G1 X127.759 Y117.077 E.00369
G1 X127.424 Y117.153 E.01057
G1 X100.784 Y90.514 E1.15925
G1 X100.343 Y90.607 E.01387
G1 X127.053 Y117.316 E1.1623
G1 X126.739 Y117.536 E.0118
G1 X99.834 Y90.631 E1.1708
G1 X99.321 Y90.548 E.01599
G1 X99.16 Y90.492 E.00524
G1 X126.477 Y117.808 E1.18869
G2 X126.277 Y118.143 I.831 J.722 E.01205
G1 X98.935 Y90.801 E1.18981
G1 X98.935 Y91.335 E.01643
G1 X126.121 Y118.53 E1.18322
G2 X126.066 Y118.999 I1.53 J.417 E.01459
G1 X98.935 Y91.869 E1.18061
G1 X98.935 Y92.403 E.01643
G1 X126.066 Y119.533 E1.18061
G1 X126.066 Y120.067 E.01643
G1 X124.932 Y118.933 E.04935
G1 X124.935 Y119.471 E.01654
G1 X126.066 Y120.601 E.04919
G1 X126.066 Y121.135 E.01643
G1 X124.935 Y120.005 E.04919
G1 X124.935 Y120.539 E.01643
G1 X126.066 Y121.669 E.04919
G1 X126.066 Y122.203 E.01643
G1 X124.935 Y121.073 E.04919
G1 X124.935 Y121.607 E.01643
G1 X126.066 Y122.737 E.04919
G1 X126.066 Y123.271 E.01643
G1 X124.935 Y122.141 E.04919
G1 X124.935 Y122.675 E.01643
G1 X126.065 Y123.805 E.04919
G1 X126.065 Y124.339 E.01643
G1 X124.935 Y123.209 E.04919
G1 X124.935 Y123.743 E.01643
G1 X126.065 Y124.873 E.04919
G1 X126.065 Y125.407 E.01643
G1 X124.935 Y124.277 E.04919
G1 X124.935 Y124.811 E.01643
G1 X126.065 Y125.941 E.04919
G1 X126.065 Y126.475 E.01643
G1 X124.935 Y125.345 E.04919
G1 X124.935 Y125.879 E.01643
G1 X126.065 Y127.009 E.04919
G1 X126.065 Y127.543 E.01643
G1 X124.935 Y126.412 E.04919
G1 X124.935 Y126.946 E.01643
G1 X126.065 Y128.077 E.04919
G1 X126.065 Y128.611 E.01643
G1 X124.935 Y127.48 E.04919
G1 X124.935 Y128.014 E.01643
G1 X126.065 Y129.145 E.04919
G1 X126.065 Y129.679 E.01643
G1 X124.934 Y128.548 E.04919
G1 X124.934 Y129.082 E.01643
G1 X126.065 Y130.213 E.04919
G1 X126.065 Y130.747 E.01643
G1 X124.934 Y129.616 E.04919
G1 X124.934 Y130.15 E.01643
G1 X126.065 Y131.281 E.04919
G1 X126.065 Y131.815 E.01643
G1 X124.934 Y130.684 E.04919
G1 X124.934 Y131.218 E.01643
G1 X126.065 Y132.349 E.04919
G1 X126.065 Y132.883 E.01643
G1 X124.934 Y131.752 E.04919
G1 X124.934 Y132.286 E.01643
G1 X126.131 Y133.483 E.0521
G2 X127.514 Y134.866 I1.821 J-.438 E.06331
G1 X154.491 Y161.843 E1.1739
G2 X154.195 Y162.082 I.64 J1.094 E.01173
G1 X124.934 Y132.82 E1.27333
G3 X124.901 Y133.322 I-1.68 J.142 E.01552
G1 X153.939 Y162.359 E1.26358
G2 X153.726 Y162.68 I1.19 J1.019 E.01189
G1 X124.784 Y133.738 E1.25943
G3 X124.601 Y134.09 I-1.112 J-.354 E.01225
G1 X153.552 Y163.041 E1.25983
G2 X153.428 Y163.451 I1.307 J.619 E.01323
G1 X124.358 Y134.381 E1.265
G1 X124.063 Y134.619 E.01169
G1 X153.377 Y163.933 E1.27563
G2 X153.416 Y164.507 I1.642 J.174 E.01779
G1 X123.71 Y134.8 E1.2927
G3 X123.283 Y134.908 I-.505 J-1.104 E.01361
G1 X153.44 Y165.065 E1.31231
G1 X152.906 Y165.065 E.01643
G1 X122.539 Y134.697 E1.32148
; WIPE_START
G1 X123.953 Y136.111 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X121.302 Y133.46 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
G1 F15000
G1 X119.934 Y132.092 E.05951
G1 X119.934 Y131.558 E.01643
G1 X121.065 Y132.689 E.04919
G1 X121.065 Y132.155 E.01643
G1 X119.934 Y131.024 E.04919
G1 X119.934 Y130.49 E.01643
G1 X121.065 Y131.621 E.04919
G1 X121.065 Y131.087 E.01643
G1 X119.934 Y129.957 E.04919
G1 X119.934 Y129.423 E.01643
G1 X121.065 Y130.553 E.04919
G1 X121.065 Y130.019 E.01643
G1 X119.934 Y128.889 E.04919
G1 X119.934 Y128.355 E.01643
G1 X121.065 Y129.485 E.04919
G1 X121.065 Y128.951 E.01643
G1 X119.935 Y127.821 E.04919
G1 X119.935 Y127.287 E.01643
G1 X121.065 Y128.417 E.04919
G1 X121.065 Y127.883 E.01643
G1 X119.935 Y126.753 E.04919
G1 X119.935 Y126.219 E.01643
G1 X121.065 Y127.349 E.04919
G1 X121.065 Y126.815 E.01643
G1 X119.935 Y125.685 E.04919
G1 X119.935 Y125.151 E.01643
G1 X121.065 Y126.281 E.04919
G1 X121.065 Y125.747 E.01643
G1 X119.935 Y124.617 E.04919
G1 X119.935 Y124.083 E.01643
G1 X121.065 Y125.213 E.04919
G1 X121.065 Y124.679 E.01643
G1 X119.935 Y123.549 E.04919
G1 X119.935 Y123.015 E.01643
G1 X121.065 Y124.145 E.04919
G1 X121.066 Y123.611 E.01643
G1 X119.935 Y122.481 E.04919
G1 X119.935 Y121.947 E.01643
G1 X121.066 Y123.077 E.04919
G1 X121.066 Y122.543 E.01643
G1 X119.935 Y121.413 E.04919
G1 X119.935 Y120.879 E.01643
G1 X121.066 Y122.009 E.04919
G1 X121.066 Y121.475 E.01643
G1 X119.935 Y120.345 E.04919
G1 X119.935 Y119.811 E.01643
G1 X121.066 Y120.941 E.04919
G1 X121.066 Y120.408 E.01643
G1 X119.935 Y119.277 E.04919
G2 X119.91 Y118.717 I-2.738 J-.155 E.01727
G1 X121.236 Y120.043 E.0577
; WIPE_START
G1 X119.91 Y118.717 E-.71253
G1 X119.922 Y118.842 E-.04747
; WIPE_END
G1 E-.04 F1800
G1 X123.259 Y117.26 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
G1 F15000
G1 X98.935 Y92.937 E1.05845
G1 X98.935 Y93.471 E.01643
G1 X122.582 Y117.118 E1.02901
G2 X122.18 Y117.25 I.177 J1.217 E.01308
G1 X98.935 Y94.005 E1.01152
G1 X98.935 Y94.539 E.01643
G1 X121.846 Y117.45 E.99699
G1 X121.567 Y117.704 E.01163
G1 X98.935 Y95.073 E.98483
G1 X98.935 Y95.607 E.01643
G1 X121.343 Y118.014 E.97507
G1 X121.169 Y118.375 E.01231
G1 X98.935 Y96.141 E.96752
G1 X98.935 Y96.675 E.01643
G1 X121.078 Y118.817 E.96354
G1 X121.066 Y119.34 E.01607
G1 X98.935 Y97.209 E.96303
G1 X98.935 Y97.743 E.01643
G1 X118.285 Y117.092 E.842
G1 X118.145 Y117.068 E.00437
G1 X117.74 Y117.082 E.01246
G1 X98.935 Y98.277 E.8183
G1 X98.935 Y98.811 E.01643
G1 X117.317 Y117.192 E.79988
G2 X116.964 Y117.374 I.33 J1.076 E.01227
G1 X98.935 Y99.345 E.78454
G1 X98.935 Y99.879 E.01643
G1 X116.665 Y117.609 E.77152
G2 X116.413 Y117.891 I.812 J.976 E.01168
G1 X98.935 Y100.413 E.76058
G1 X98.935 Y100.947 E.01643
G1 X116.228 Y118.24 E.7525
G2 X116.103 Y118.649 I1.2 J.59 E.01322
G1 X98.935 Y101.481 E.74707
G1 X98.935 Y102.015 E.01643
G1 X116.066 Y119.146 E.74545
G1 X116.066 Y119.68 E.01643
G1 X98.935 Y102.549 E.74545
G1 X98.935 Y103.083 E.01643
G1 X116.066 Y120.214 E.74545
G1 X116.066 Y120.748 E.01643
G1 X98.935 Y103.617 E.74545
G1 X98.935 Y104.151 E.01643
G1 X116.066 Y121.282 E.74545
G1 X116.066 Y121.816 E.01643
G1 X98.935 Y104.685 E.74544
G1 X98.935 Y105.219 E.01643
G1 X116.066 Y122.35 E.74544
G1 X116.066 Y122.884 E.01643
G1 X98.935 Y105.753 E.74544
G1 X98.935 Y106.287 E.01643
G1 X116.066 Y123.418 E.74544
G1 X116.065 Y123.952 E.01643
G1 X98.935 Y106.821 E.74544
G1 X98.935 Y107.355 E.01643
G1 X116.065 Y124.486 E.74543
G1 X116.065 Y125.019 E.01643
G1 X98.935 Y107.889 E.74543
G1 X98.935 Y108.423 E.01643
G1 X116.065 Y125.553 E.74543
G1 X116.065 Y126.087 E.01643
G1 X98.935 Y108.957 E.74543
G1 X98.935 Y109.491 E.01643
M73 P80 R4
G1 X116.065 Y126.621 E.74542
G1 X116.065 Y127.155 E.01643
G1 X98.935 Y110.026 E.74542
G1 X98.935 Y110.56 E.01643
G1 X116.065 Y127.689 E.74542
G1 X116.065 Y128.223 E.01643
G1 X98.935 Y111.094 E.74542
G1 X98.935 Y111.628 E.01643
G1 X116.065 Y128.757 E.74542
G1 X116.065 Y129.291 E.01643
G1 X98.935 Y112.162 E.74541
G1 X98.935 Y112.696 E.01643
G1 X116.065 Y129.825 E.74541
G1 X116.065 Y130.359 E.01643
G1 X98.935 Y113.23 E.74541
G1 X98.935 Y113.764 E.01643
G1 X116.065 Y130.893 E.74541
G1 X116.065 Y131.427 E.01643
G1 X98.935 Y114.298 E.74541
G1 X98.935 Y114.832 E.01643
G1 X116.065 Y131.961 E.7454
G1 X116.065 Y132.495 E.01643
G1 X98.935 Y115.366 E.7454
G1 X98.935 Y115.9 E.01643
G1 X116.065 Y133.029 E.7454
G2 X116.197 Y133.695 I2.629 J-.175 E.02095
G1 X98.935 Y116.434 E.75114
G1 X98.935 Y116.968 E.01643
G1 X147.032 Y165.065 E2.09298
G1 X147.566 Y165.065 E.01643
G1 X117.311 Y134.809 E1.31661
G2 X117.967 Y134.931 I.63 J-1.561 E.02067
G1 X148.1 Y165.065 E1.31129
G1 X148.634 Y165.065 E.01643
G1 X118.452 Y134.882 E1.31342
G2 X118.84 Y134.737 I-.227 J-1.2 E.01283
G1 X149.168 Y165.065 E1.31975
G1 X149.702 Y165.065 E.01643
G1 X119.17 Y134.533 E1.32863
G2 X119.447 Y134.275 I-.499 J-.812 E.0117
G1 X150.236 Y165.065 E1.33983
G1 X150.77 Y165.065 E.01643
G1 X119.67 Y133.965 E1.35335
G2 X119.836 Y133.596 I-.916 J-.635 E.01249
G1 X151.304 Y165.065 E1.36937
G1 X151.838 Y165.065 E.01643
G1 X119.927 Y133.153 E1.38866
G1 X119.934 Y132.626 E.01621
G1 X152.542 Y165.234 E1.41897
; WIPE_START
G1 X151.128 Y163.82 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X154.444 Y165.455 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.111702
G1 F15000
G1 X154.521 Y165.555 E.00071
G1 X154.621 Y165.594 E.0006
; WIPE_START
G1 X154.521 Y165.555 E-.34877
G1 X154.444 Y165.455 E-.41123
; WIPE_END
G1 E-.04 F1800
G1 X157.594 Y162.554 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; LINE_WIDTH: 0.110311
G1 F15000
G1 X157.456 Y162.444 E.00097
; WIPE_START
G1 X157.594 Y162.554 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X157.234 Y159.78 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42053
G1 F15000
G1 X129.934 Y132.48 E1.188
G1 X129.934 Y133.014 E.01643
G1 X157.065 Y160.145 E1.18061
G1 X157.065 Y160.679 E.01643
G1 X129.872 Y133.486 E1.1833
G3 X129.722 Y133.87 I-1.116 J-.217 E.01275
G1 X157.065 Y161.213 E1.18985
G1 X157.065 Y161.601 E.01194
G1 X156.809 Y161.491 E.00856
G1 X129.514 Y134.196 E1.18778
G3 X129.252 Y134.468 I-.804 J-.511 E.0117
G1 X156.159 Y161.375 E1.1709
G2 X155.645 Y161.395 I-.194 J1.611 E.01589
G1 X128.937 Y134.687 E1.16224
G3 X128.563 Y134.847 I-.651 J-1.005 E.01258
G1 X155.211 Y161.496 E1.15964
G2 X154.831 Y161.649 I.196 J1.034 E.0127
G1 X127.941 Y134.759 E1.17015
G1 X146.668 Y165.234 F30000
G1 F15000
G1 X98.935 Y117.502 E2.07713
G1 X98.935 Y118.036 E.01643
G1 X145.964 Y165.065 E2.04651
G1 X145.43 Y165.065 E.01643
G1 X98.935 Y118.57 E2.02327
G1 X98.935 Y119.104 E.01643
G1 X144.896 Y165.065 E2.00003
G1 X144.362 Y165.065 E.01643
G1 X98.935 Y119.638 E1.97679
G1 X98.935 Y120.172 E.01643
G1 X143.828 Y165.065 E1.95355
G1 X143.294 Y165.065 E.01643
G1 X98.935 Y120.706 E1.93031
G1 X98.935 Y121.24 E.01643
G1 X142.76 Y165.065 E1.90707
G1 X142.226 Y165.065 E.01643
G1 X98.935 Y121.774 E1.88384
G1 X98.935 Y122.308 E.01643
G1 X141.692 Y165.065 E1.8606
G1 X141.158 Y165.065 E.01643
G1 X98.935 Y122.842 E1.83736
G1 X98.935 Y123.376 E.01643
G1 X140.624 Y165.065 E1.81412
G1 X140.09 Y165.065 E.01643
G1 X98.935 Y123.91 E1.79088
G1 X98.935 Y124.444 E.01643
G1 X139.556 Y165.065 E1.76764
G1 X139.022 Y165.065 E.01643
G1 X98.935 Y124.978 E1.74441
G1 X98.935 Y125.512 E.01643
G1 X138.488 Y165.065 E1.72117
G1 X137.954 Y165.065 E.01643
G1 X98.935 Y126.046 E1.69793
G1 X98.935 Y126.58 E.01643
G1 X137.42 Y165.065 E1.67469
G1 X136.886 Y165.065 E.01643
G1 X98.935 Y127.114 E1.65145
G1 X98.935 Y127.648 E.01643
G1 X136.352 Y165.065 E1.62821
G1 X135.818 Y165.065 E.01643
G1 X98.935 Y128.182 E1.60497
G1 X98.935 Y128.716 E.01643
G1 X135.284 Y165.065 E1.58174
G1 X134.75 Y165.065 E.01643
G1 X98.935 Y129.25 E1.5585
G1 X98.935 Y129.784 E.01643
G1 X134.216 Y165.065 E1.53526
G1 X133.682 Y165.065 E.01643
G1 X98.935 Y130.318 E1.51202
G1 X98.935 Y130.852 E.01643
G1 X133.148 Y165.065 E1.48878
G1 X132.614 Y165.065 E.01643
G1 X98.935 Y131.386 E1.46554
G1 X98.935 Y131.92 E.01643
G1 X132.08 Y165.065 E1.44231
G1 X131.546 Y165.065 E.01643
G1 X98.935 Y132.454 E1.41907
G1 X98.935 Y132.988 E.01643
G1 X131.012 Y165.065 E1.39583
G1 X130.478 Y165.065 E.01643
G1 X98.935 Y133.522 E1.37259
G1 X98.935 Y134.056 E.01643
G1 X129.944 Y165.065 E1.34935
G1 X129.409 Y165.065 E.01643
G1 X98.935 Y134.59 E1.32611
G1 X98.935 Y135.125 E.01643
G1 X128.875 Y165.065 E1.30288
G1 X128.341 Y165.065 E.01643
G1 X98.935 Y135.659 E1.27964
G1 X98.935 Y136.193 E.01643
G1 X127.807 Y165.065 E1.2564
G1 X127.273 Y165.065 E.01643
G1 X98.935 Y136.727 E1.23316
G1 X98.935 Y137.261 E.01643
G1 X126.739 Y165.065 E1.20992
G1 X126.205 Y165.065 E.01643
G1 X98.935 Y137.795 E1.18668
M73 P81 R4
G1 X98.935 Y138.329 E.01643
G1 X125.671 Y165.065 E1.16344
G1 X125.137 Y165.065 E.01643
G1 X98.935 Y138.863 E1.14021
G1 X98.935 Y139.397 E.01643
G1 X124.603 Y165.065 E1.11697
G1 X124.069 Y165.065 E.01643
G1 X98.935 Y139.931 E1.09373
G1 X98.935 Y140.465 E.01643
G1 X123.535 Y165.065 E1.07049
G1 X123.001 Y165.065 E.01643
G1 X98.935 Y140.999 E1.04725
G1 X98.935 Y141.533 E.01643
G1 X122.467 Y165.065 E1.02401
G1 X121.933 Y165.065 E.01643
G1 X98.935 Y142.067 E1.00078
G1 X98.935 Y142.601 E.01643
G1 X121.399 Y165.065 E.97754
G1 X120.865 Y165.065 E.01643
G1 X98.935 Y143.135 E.9543
G1 X98.935 Y143.669 E.01643
G1 X120.331 Y165.065 E.93106
G1 X119.797 Y165.065 E.01643
G1 X98.935 Y144.203 E.90782
G1 X98.935 Y144.737 E.01643
G1 X119.263 Y165.065 E.88458
G1 X118.729 Y165.065 E.01643
G1 X98.935 Y145.271 E.86134
G1 X98.935 Y145.805 E.01643
G1 X118.195 Y165.065 E.83811
G1 X117.661 Y165.065 E.01643
G1 X98.935 Y146.339 E.81487
G1 X98.935 Y146.873 E.01643
G1 X117.127 Y165.065 E.79163
G1 X116.593 Y165.065 E.01643
G1 X98.935 Y147.407 E.76839
G1 X98.935 Y147.941 E.01643
G1 X116.059 Y165.065 E.74515
G1 X115.525 Y165.065 E.01643
G1 X98.935 Y148.475 E.72191
G1 X98.935 Y149.009 E.01643
G1 X114.991 Y165.065 E.69868
G1 X114.457 Y165.065 E.01643
G1 X98.935 Y149.543 E.67544
G1 X98.935 Y150.077 E.01643
G1 X113.923 Y165.065 E.6522
G1 X113.389 Y165.065 E.01643
G1 X98.935 Y150.611 E.62896
G1 X98.935 Y151.145 E.01643
G1 X112.855 Y165.065 E.60572
G1 X112.321 Y165.065 E.01643
G1 X98.935 Y151.679 E.58248
G1 X98.935 Y152.213 E.01643
G1 X111.787 Y165.065 E.55925
G1 X111.253 Y165.065 E.01643
G1 X98.935 Y152.747 E.53601
G1 X98.935 Y153.281 E.01643
G1 X110.719 Y165.065 E.51277
G1 X110.185 Y165.065 E.01643
G1 X98.935 Y153.815 E.48953
G1 X98.935 Y154.349 E.01643
G1 X109.651 Y165.065 E.46629
G1 X109.117 Y165.065 E.01643
G1 X98.935 Y154.883 E.44305
G1 X98.935 Y155.417 E.01643
G1 X108.583 Y165.065 E.41981
G1 X108.049 Y165.065 E.01643
G1 X98.935 Y155.951 E.39658
G1 X98.935 Y156.485 E.01643
G1 X107.515 Y165.065 E.37334
G1 X106.981 Y165.065 E.01643
G1 X98.935 Y157.019 E.3501
G1 X98.935 Y157.553 E.01643
G1 X106.447 Y165.065 E.32686
G1 X105.913 Y165.065 E.01643
G1 X98.935 Y158.087 E.30362
G1 X98.935 Y158.621 E.01643
G1 X105.379 Y165.065 E.28038
G1 X104.845 Y165.065 E.01643
G1 X98.935 Y159.155 E.25715
G1 X98.935 Y159.689 E.01643
G1 X100.708 Y161.462 E.07713
G2 X100.079 Y161.367 I-.839 J3.433 E.01959
G1 X98.935 Y160.224 E.04977
G1 X98.935 Y160.758 E.01643
G1 X99.576 Y161.398 E.02787
G1 X99.151 Y161.507 E.0135
G1 X98.766 Y161.122 E.01677
; WIPE_START
G1 X99.151 Y161.507 E-.20705
G1 X99.576 Y161.398 E-.16671
G1 X98.935 Y160.758 E-.34422
G1 X98.935 Y160.647 E-.04202
; WIPE_END
G1 E-.04 F1800
G1 X98.553 Y162.439 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.112441
G1 F15000
G1 X98.406 Y162.555 E.00106
; WIPE_START
G1 X98.553 Y162.439 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X102.878 Y165.234 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42053
G1 F15000
G1 X102.49 Y164.846 E.0169
G2 X102.592 Y164.414 I-1.16 J-.502 E.01373
G1 X103.242 Y165.065 E.02831
G1 X103.776 Y165.065 E.01643
G1 X102.634 Y163.923 E.0497
G2 X102.525 Y163.279 I-3.25 J.224 E.02014
G1 X104.48 Y165.234 E.0851
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X103.066 Y163.82 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 10/25
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.2 I.925 J.791 P1  F30000
G1 X129.175 Y133.285 Z2.2
G1 Z2
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X129.172 Y133.301 E.00048
G3 X126.79 Y133.005 I-1.172 J-.302 E.10723
G1 X126.791 Y118.94 E.43219
G3 X127.85 Y117.799 I1.213 J.065 E.05188
G3 X129.21 Y118.995 I.148 J1.204 E.06284
G1 X129.209 Y133.06 E.43219
G1 X129.184 Y133.226 E.00515
; WIPE_START
M204 S10000
G1 X129.172 Y133.301 E-.02879
G1 X129.116 Y133.468 E-.06675
G1 X129 Y133.682 E-.09263
G1 X128.845 Y133.866 E-.09158
G1 X128.661 Y134.014 E-.08954
G1 X128.498 Y134.103 E-.07079
G1 X128.269 Y134.18 E-.09154
G1 X128.03 Y134.21 E-.09152
G1 X127.79 Y134.192 E-.09166
G1 X127.675 Y134.16 E-.04521
; WIPE_END
G1 E-.04 F1800
G1 X124.174 Y133.288 Z2.4 F30000
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X124.172 Y133.301 E.00039
G3 X121.79 Y133.005 I-1.172 J-.302 E.10723
G1 X121.791 Y118.94 E.43219
G3 X122.85 Y117.799 I1.213 J.065 E.05188
G3 X124.21 Y118.995 I.148 J1.204 E.06284
G1 X124.209 Y133.06 E.43219
G1 X124.183 Y133.229 E.00524
; WIPE_START
M204 S10000
G1 X124.172 Y133.301 E-.02768
G1 X124.116 Y133.468 E-.06675
G1 X124 Y133.682 E-.09263
G1 X123.845 Y133.866 E-.09158
G1 X123.661 Y134.014 E-.08954
G1 X123.498 Y134.103 E-.07079
G1 X123.269 Y134.18 E-.09154
G1 X123.03 Y134.21 E-.09152
G1 X122.79 Y134.192 E-.09166
G1 X122.673 Y134.159 E-.04631
; WIPE_END
G1 E-.04 F1800
G1 X120.614 Y126.809 Z2.4 F30000
G1 X118.088 Y117.793 Z2.4
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X118.09 Y117.794 E.00007
G3 X119.21 Y118.995 I-.093 J1.209 E.05543
G1 X119.209 Y133.06 E.43219
G3 X116.79 Y133.005 I-1.209 J-.062 E.11472
G1 X116.791 Y118.94 E.43219
G3 X117.85 Y117.799 I1.213 J.065 E.05188
G1 X118.028 Y117.795 E.00549
; WIPE_START
M204 S10000
G1 X118.09 Y117.794 E-.02367
G1 X118.328 Y117.835 E-.09165
G1 X118.552 Y117.923 E-.09156
G1 X118.754 Y118.054 E-.09138
G1 X118.927 Y118.222 E-.09171
G1 X119.063 Y118.421 E-.0916
G1 X119.157 Y118.643 E-.09165
G1 X119.21 Y118.995 E-.13511
G1 X119.21 Y119.131 E-.05166
; WIPE_END
G1 E-.04 F1800
G1 X124.249 Y124.863 Z2.4 F30000
G1 X131.999 Y133.68 Z2.4
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X131.885 Y133.47 E.00733
G3 X131.79 Y133.005 I1.115 J-.471 E.01467
G1 X131.791 Y118.94 E.43219
G3 X132.85 Y117.799 I1.213 J.065 E.05188
G3 X134.21 Y118.995 I.148 J1.204 E.06284
G1 X134.209 Y133.06 E.43219
G3 X132.034 Y133.728 I-1.209 J-.062 E.09086
; WIPE_START
M204 S10000
G1 X131.885 Y133.47 E-.11327
G1 X131.814 Y133.24 E-.09161
G1 X131.79 Y133.005 E-.0896
G1 X131.79 Y131.78 E-.46552
; WIPE_END
G1 E-.04 F1800
G1 X134.926 Y124.821 Z2.4 F30000
G1 X138.093 Y117.794 Z2.4
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X138.328 Y117.836 E.00734
G3 X139.21 Y118.995 I-.33 J1.167 E.04801
G1 X139.209 Y133.06 E.43219
G3 X136.79 Y133.005 I-1.209 J-.062 E.11472
G1 X136.791 Y118.94 E.43219
G3 X137.85 Y117.799 I1.213 J.065 E.05188
G3 X138.033 Y117.791 I.148 J1.204 E.00564
; WIPE_START
M204 S10000
G1 X138.328 Y117.836 E-.11336
G1 X138.552 Y117.923 E-.09152
G1 X138.754 Y118.054 E-.09138
G1 X138.927 Y118.222 E-.09172
G1 X139.063 Y118.421 E-.09159
G1 X139.157 Y118.643 E-.09165
G1 X139.21 Y118.995 E-.13511
G1 X139.21 Y119.136 E-.05366
; WIPE_END
G1 E-.04 F1800
G1 X133.267 Y114.347 Z2.4 F30000
G1 X101.683 Y88.893 Z2.4
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S5000
G1 X101.727 Y88.804 E.00303
G2 X100.704 Y86.226 I-1.728 J-.806 E.09541
G3 X101.003 Y86.21 I.326 J3.213 E.0092
G1 X155.129 Y86.213 E1.66314
G3 X155.296 Y86.226 I-.045 J1.645 E.00516
G2 X157.774 Y88.704 I.704 J1.773 E.23196
G3 X157.79 Y89.003 I-3.243 J.327 E.0092
G1 X157.79 Y162.997 E2.27364
G3 X157.774 Y163.296 I-3.271 J-.029 E.0092
G2 X155.295 Y165.774 I-1.772 J.706 E.23173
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
G3 X154.997 Y165.79 I-.327 J-3.262 E.00917
G1 X101.003 Y165.79 E1.6591
G3 X100.705 Y165.774 I.029 J-3.278 E.00917
G2 X98.226 Y163.296 I-.705 J-1.773 E.23197
G3 X98.21 Y162.997 I3.256 J-.328 E.0092
G1 X98.21 Y89.003 E2.27364
G3 X98.226 Y88.704 I3.279 J.029 E.0092
G2 X101.586 Y89.055 I1.772 J-.706 E.12749
G1 X101.652 Y88.944 E.00396
; WIPE_START
M204 S10000
G1 X101.727 Y88.804 E-.06022
G1 X101.803 Y88.63 E-.07243
G1 X101.856 Y88.45 E-.07141
G1 X101.903 Y88.167 E-.10864
G1 X101.906 Y87.879 E-.10951
G1 X101.885 Y87.693 E-.07141
G1 X101.818 Y87.414 E-.10875
G1 X101.711 Y87.151 E-.10784
G1 X101.641 Y87.041 E-.04978
; WIPE_END
G1 E-.04 F1800
G1 X106.217 Y93.15 Z2.4 F30000
G1 X157.583 Y161.741 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X157.119 Y162.205 E.02014
G1 X156.763 Y162.027
G1 X157.583 Y161.208 E.0356
G1 X157.583 Y160.675
G1 X156.345 Y161.913 E.0538
G1 X155.833 Y161.891
G1 X157.583 Y160.142 E.07603
G1 X157.583 Y159.608
G1 X155.11 Y162.081 E.10746
; WIPE_START
M204 S10000
G1 X156.524 Y160.667 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X154.203 Y165.121 Z2.4 F30000
M73 P82 R4
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X153.741 Y165.583 E.02008
G1 X153.208 Y165.583
G1 X154.026 Y164.765 E.03553
G1 X153.911 Y164.346
G1 X152.675 Y165.583 E.05372
G1 X152.142 Y165.583
G1 X153.891 Y163.833 E.07603
G1 X154.077 Y163.114
G1 X151.608 Y165.583 E.10726
G1 X151.075 Y165.583
G1 X157.583 Y159.075 E.28278
G1 X157.583 Y158.542
G1 X150.542 Y165.583 E.30596
G1 X150.009 Y165.583
G1 X157.583 Y158.009 E.32913
G1 X157.583 Y157.475
G1 X149.475 Y165.583 E.3523
G1 X148.942 Y165.583
G1 X157.583 Y156.942 E.37548
G1 X157.583 Y156.409
G1 X148.409 Y165.583 E.39865
G1 X147.876 Y165.583
G1 X157.583 Y155.876 E.42182
G1 X157.583 Y155.342
G1 X147.342 Y165.583 E.44499
G1 X146.809 Y165.583
G1 X157.583 Y154.809 E.46817
G1 X157.583 Y154.276
G1 X146.276 Y165.583 E.49134
G1 X145.742 Y165.583
G1 X157.583 Y153.742 E.51451
G1 X157.583 Y153.209
G1 X145.209 Y165.583 E.53768
G1 X144.676 Y165.583
G1 X157.583 Y152.676 E.56086
G1 X157.583 Y152.143
G1 X144.143 Y165.583 E.58403
G1 X143.609 Y165.583
G1 X157.583 Y151.609 E.6072
G1 X157.583 Y151.076
G1 X143.076 Y165.583 E.63037
G1 X142.543 Y165.583
G1 X157.583 Y150.543 E.65355
G1 X157.583 Y150.01
G1 X142.01 Y165.583 E.67672
G1 X141.476 Y165.583
G1 X157.583 Y149.476 E.69989
G1 X157.583 Y148.943
G1 X140.943 Y165.583 E.72306
G1 X140.41 Y165.583
G1 X157.583 Y148.41 E.74624
G1 X157.583 Y147.877
G1 X139.877 Y165.583 E.76941
G1 X139.343 Y165.583
G1 X157.583 Y147.343 E.79258
G1 X157.583 Y146.81
G1 X138.81 Y165.583 E.81575
G1 X138.277 Y165.583
G1 X157.583 Y146.277 E.83893
G1 X157.583 Y145.744
G1 X137.744 Y165.583 E.8621
G1 X137.21 Y165.583
G1 X157.583 Y145.21 E.88527
G1 X157.583 Y144.677
G1 X136.677 Y165.583 E.90845
G1 X136.144 Y165.583
G1 X157.583 Y144.144 E.93162
G1 X157.583 Y143.611
G1 X135.611 Y165.583 E.95479
G1 X135.077 Y165.583
G1 X157.583 Y143.077 E.97796
G1 X157.583 Y142.544
G1 X134.544 Y165.583 E1.00114
G1 X134.011 Y165.583
G1 X157.583 Y142.011 E1.02431
G1 X157.583 Y141.478
G1 X133.478 Y165.583 E1.04748
G1 X132.944 Y165.583
G1 X157.583 Y140.944 E1.07065
G1 X157.583 Y140.411
G1 X132.411 Y165.583 E1.09383
G1 X131.878 Y165.583
G1 X157.583 Y139.878 E1.117
G1 X157.583 Y139.345
G1 X131.345 Y165.583 E1.14017
G1 X130.811 Y165.583
G1 X157.583 Y138.811 E1.16334
G1 X157.583 Y138.278
G1 X130.278 Y165.583 E1.18652
G1 X129.745 Y165.583
G1 X157.583 Y137.745 E1.20969
G1 X157.583 Y137.212
G1 X129.212 Y165.583 E1.23286
G1 X128.678 Y165.583
G1 X157.583 Y136.678 E1.25603
G1 X157.583 Y136.145
G1 X128.145 Y165.583 E1.27921
G1 X127.612 Y165.583
G1 X157.583 Y135.612 E1.30238
G1 X157.583 Y135.078
G1 X127.078 Y165.583 E1.32555
G1 X126.545 Y165.583
G1 X157.583 Y134.545 E1.34873
G1 X157.583 Y134.012
G1 X126.012 Y165.583 E1.3719
M73 P82 R3
G1 X125.479 Y165.583
G1 X157.583 Y133.479 E1.39507
G1 X157.583 Y132.945
G1 X124.945 Y165.583 E1.41824
G1 X124.412 Y165.583
G1 X157.583 Y132.412 E1.44142
G1 X157.583 Y131.879
G1 X123.879 Y165.583 E1.46459
G1 X123.346 Y165.583
G1 X157.583 Y131.346 E1.48776
G1 X157.583 Y130.812
G1 X122.812 Y165.583 E1.51093
G1 X122.279 Y165.583
G1 X157.583 Y130.279 E1.53411
G1 X157.583 Y129.746
G1 X121.746 Y165.583 E1.55728
G1 X121.213 Y165.583
G1 X157.583 Y129.213 E1.58045
G1 X157.583 Y128.679
G1 X120.679 Y165.583 E1.60362
G1 X120.146 Y165.583
G1 X157.583 Y128.146 E1.6268
G1 X157.583 Y127.613
G1 X119.613 Y165.583 E1.64997
G1 X119.08 Y165.583
G1 X157.583 Y127.08 E1.67314
G1 X157.583 Y126.546
G1 X118.546 Y165.583 E1.69631
G1 X118.013 Y165.583
G1 X157.583 Y126.013 E1.71949
G1 X157.583 Y125.48
G1 X117.48 Y165.583 E1.74266
G1 X116.947 Y165.583
G1 X157.583 Y124.947 E1.76583
G1 X157.583 Y124.413
G1 X116.413 Y165.583 E1.789
G1 X115.88 Y165.583
G1 X157.583 Y123.88 E1.81218
G1 X157.583 Y123.347
G1 X115.347 Y165.583 E1.83535
G1 X114.814 Y165.583
G1 X157.583 Y122.814 E1.85852
G1 X157.583 Y122.28
G1 X114.28 Y165.583 E1.8817
M73 P83 R3
G1 X113.747 Y165.583
G1 X157.583 Y121.747 E1.90487
G1 X157.583 Y121.214
G1 X113.214 Y165.583 E1.92804
G1 X112.681 Y165.583
G1 X157.583 Y120.681 E1.95121
G1 X157.583 Y120.147
G1 X112.147 Y165.583 E1.97439
G1 X111.614 Y165.583
G1 X157.583 Y119.614 E1.99756
G1 X157.583 Y119.081
G1 X111.081 Y165.583 E2.02073
G1 X110.547 Y165.583
G1 X157.583 Y118.548 E2.0439
G1 X157.583 Y118.014
G1 X110.014 Y165.583 E2.06708
G1 X109.481 Y165.583
G1 X157.583 Y117.481 E2.09025
G1 X157.583 Y116.948
G1 X108.948 Y165.583 E2.11342
G1 X108.414 Y165.583
G1 X157.583 Y116.414 E2.13659
G1 X157.583 Y115.881
G1 X107.881 Y165.583 E2.15977
G1 X107.348 Y165.583
G1 X138.696 Y134.235 E1.36222
G1 X137.981 Y134.416
G1 X106.815 Y165.583 E1.35434
G1 X106.281 Y165.583
G1 X137.529 Y134.336 E1.35784
G1 X137.178 Y134.153
G1 X105.748 Y165.583 E1.36577
G1 X105.215 Y165.583
G1 X136.902 Y133.896 E1.37695
G1 X136.7 Y133.564
G1 X104.682 Y165.583 E1.39135
G1 X104.148 Y165.583
G1 X136.589 Y133.142 E1.40971
G1 X136.583 Y132.615
G1 X103.615 Y165.583 E1.4326
G1 X103.082 Y165.583
G1 X136.583 Y132.082 E1.45577
G1 X136.583 Y131.549
G1 X102.549 Y165.583 E1.47895
G1 X102.015 Y165.583
G1 X133.194 Y134.404 E1.35488
G1 X132.684 Y134.38
G1 X101.482 Y165.583 E1.35588
G1 X102.065 Y164.467
G1 X132.3 Y134.231 E1.31389
G1 X131.997 Y134.001
G1 X102.113 Y163.885 E1.2986
G1 X102.038 Y163.427
G1 X131.767 Y133.698 E1.29187
G1 X131.618 Y133.313
G1 X102.751 Y162.181 E1.25444
G1 X102.739 Y162.193
G1 X101.887 Y163.044 E.03701
G1 X101.683 Y162.716
G1 X131.583 Y132.816 E1.29929
G1 X131.583 Y132.283
G1 X101.427 Y162.438 E1.31042
G1 X101.124 Y162.208
G1 X131.583 Y131.749 E1.32356
G1 X131.583 Y131.216
G1 X129.337 Y133.461 E.09758
G1 X129.416 Y132.849
G1 X131.583 Y130.683 E.09415
G1 X131.583 Y130.149
G1 X129.416 Y132.316 E.09415
M73 P84 R3
G1 X129.416 Y131.783
G1 X131.583 Y129.616 E.09415
G1 X131.583 Y129.083
G1 X129.416 Y131.249 E.09415
G1 X129.416 Y130.716
G1 X131.583 Y128.549 E.09415
G1 X131.583 Y128.016
G1 X129.416 Y130.183 E.09415
G1 X129.416 Y129.649
G1 X131.583 Y127.483 E.09415
G1 X131.583 Y126.949
G1 X129.416 Y129.116 E.09415
G1 X129.417 Y128.583
G1 X131.583 Y126.416 E.09415
G1 X131.583 Y125.883
G1 X129.417 Y128.05 E.09415
G1 X129.417 Y127.516
G1 X131.583 Y125.35 E.09415
G1 X131.583 Y124.816
G1 X129.417 Y126.983 E.09415
G1 X129.417 Y126.45
G1 X131.583 Y124.283 E.09415
G1 X131.583 Y123.75
G1 X129.417 Y125.916 E.09415
G1 X129.417 Y125.383
G1 X131.583 Y123.216 E.09415
G1 X131.584 Y122.683
G1 X129.417 Y124.85 E.09415
G1 X129.417 Y124.316
G1 X131.584 Y122.15 E.09415
G1 X131.584 Y121.616
G1 X129.417 Y123.783 E.09415
G1 X129.417 Y123.25
G1 X131.584 Y121.083 E.09415
G1 X131.584 Y120.55
G1 X129.417 Y122.716 E.09415
G1 X129.417 Y122.183
G1 X131.584 Y120.017 E.09415
G1 X131.584 Y119.483
G1 X129.417 Y121.65 E.09415
G1 X129.417 Y121.117
G1 X131.584 Y118.95 E.09415
G1 X131.938 Y118.062
G1 X129.417 Y120.583 E.10955
; WIPE_START
M204 S10000
G1 X130.831 Y119.169 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X134.165 Y126.035 Z2.4 F30000
G1 X136.583 Y131.015 Z2.4
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X134.404 Y133.194 E.09469
G1 X134.416 Y132.649
G1 X136.583 Y130.482 E.09415
G1 X136.583 Y129.949
G1 X134.416 Y132.115 E.09415
G1 X134.416 Y131.582
G1 X136.583 Y129.415 E.09415
G1 X136.583 Y128.882
G1 X134.416 Y131.049 E.09415
G1 X134.416 Y130.515
G1 X136.583 Y128.349 E.09415
G1 X136.583 Y127.815
G1 X134.416 Y129.982 E.09415
G1 X134.416 Y129.449
G1 X136.583 Y127.282 E.09415
G1 X136.583 Y126.749
G1 X134.417 Y128.915 E.09415
G1 X134.417 Y128.382
G1 X136.583 Y126.215 E.09415
G1 X136.583 Y125.682
G1 X134.417 Y127.849 E.09415
G1 X134.417 Y127.316
G1 X136.583 Y125.149 E.09415
G1 X136.583 Y124.616
G1 X134.417 Y126.782 E.09415
G1 X134.417 Y126.249
G1 X136.583 Y124.082 E.09415
G1 X136.583 Y123.549
G1 X134.417 Y125.716 E.09415
G1 X134.417 Y125.182
G1 X136.583 Y123.016 E.09415
G1 X136.584 Y122.482
G1 X134.417 Y124.649 E.09415
G1 X134.417 Y124.116
G1 X136.584 Y121.949 E.09415
G1 X136.584 Y121.416
G1 X134.417 Y123.582 E.09415
G1 X134.417 Y123.049
G1 X136.584 Y120.882 E.09415
G1 X136.584 Y120.349
G1 X134.417 Y122.516 E.09415
G1 X134.417 Y121.982
G1 X136.584 Y119.816 E.09415
G1 X136.584 Y119.283
G1 X134.417 Y121.449 E.09415
G1 X134.417 Y120.916
G1 X136.611 Y118.722 E.09535
; WIPE_START
M204 S10000
G1 X135.197 Y120.136 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X142.661 Y118.539 Z2.4 F30000
G1 X157.583 Y115.348 Z2.4
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X139.234 Y133.697 E.79734
G1 X139.416 Y132.981
G1 X157.583 Y114.815 E.78942
G1 X157.583 Y114.281
G1 X139.416 Y132.448 E.78942
G1 X139.416 Y131.915
G1 X157.583 Y113.748 E.78942
G1 X157.583 Y113.215
G1 X139.416 Y131.381 E.78941
G1 X139.416 Y130.848
G1 X157.583 Y112.682 E.78941
G1 X157.583 Y112.148
G1 X139.416 Y130.315 E.78941
G1 X139.416 Y129.781
G1 X157.583 Y111.615 E.78941
G1 X157.583 Y111.082
G1 X139.416 Y129.248 E.78941
G1 X139.417 Y128.715
G1 X157.583 Y110.549 E.7894
G1 X157.583 Y110.015
G1 X139.417 Y128.181 E.7894
G1 X139.417 Y127.648
G1 X157.583 Y109.482 E.7894
G1 X157.583 Y108.949
G1 X139.417 Y127.115 E.7894
G1 X139.417 Y126.582
G1 X157.583 Y108.416 E.7894
G1 X157.583 Y107.882
G1 X139.417 Y126.048 E.78939
G1 X139.417 Y125.515
G1 X157.583 Y107.349 E.78939
G1 X157.583 Y106.816
G1 X139.417 Y124.982 E.78939
G1 X139.417 Y124.448
G1 X157.583 Y106.283 E.78939
G1 X157.583 Y105.749
G1 X139.417 Y123.915 E.78939
G1 X139.417 Y123.382
G1 X157.583 Y105.216 E.78938
G1 X157.583 Y104.683
G1 X139.417 Y122.848 E.78938
G1 X139.417 Y122.315
G1 X157.583 Y104.15 E.78938
G1 X157.583 Y103.616
G1 X139.417 Y121.782 E.78938
G1 X139.417 Y121.248
G1 X157.583 Y103.083 E.78938
G1 X157.583 Y102.55
G1 X139.417 Y120.715 E.78937
G1 X139.417 Y120.182
G1 X157.583 Y102.017 E.78937
G1 X157.583 Y101.483
G1 X139.417 Y119.649 E.78937
G1 X139.417 Y119.115
G1 X157.583 Y100.95 E.78937
G1 X157.583 Y100.417
G1 X139.368 Y118.632 E.79153
G1 X139.207 Y118.259
G1 X157.583 Y99.883 E.79851
G1 X157.583 Y99.35
G1 X138.968 Y117.965 E.80891
M73 P85 R3
G1 X138.656 Y117.744
G1 X157.583 Y98.817 E.82245
G1 X157.583 Y98.284
G1 X138.26 Y117.607 E.83968
G1 X137.722 Y117.611
G1 X157.583 Y97.75 E.86304
G1 X157.583 Y97.217
G1 X134.417 Y120.383 E1.00665
G1 X134.417 Y119.849
G1 X157.583 Y96.684 E1.00664
G1 X157.583 Y96.151
G1 X134.417 Y119.316 E1.00664
G1 X134.402 Y118.798
G1 X157.583 Y95.617 E1.00732
G1 X157.583 Y95.084
G1 X134.278 Y118.389 E1.01271
G1 X134.066 Y118.067
G1 X157.583 Y94.551 E1.0219
G1 X157.583 Y94.018
G1 X133.782 Y117.818 E1.03425
G1 X133.42 Y117.647
G1 X157.583 Y93.484 E1.04999
G1 X157.583 Y92.951
G1 X132.95 Y117.584 E1.0704
G1 X132.05 Y117.951
G1 X157.583 Y92.418 E1.10952
G1 X157.583 Y91.885
G1 X129.417 Y120.05 E1.22392
G1 X129.417 Y119.517
G1 X157.583 Y91.351 E1.22392
G1 X157.583 Y90.818
G1 X129.417 Y118.984 E1.22393
G1 X129.336 Y118.531
G1 X157.583 Y90.285 E1.22744
G1 X157.583 Y89.752
G1 X129.155 Y118.179 E1.23532
G1 X128.898 Y117.903
G1 X156.875 Y89.926 E1.21575
G1 X156.157 Y90.111
G1 X128.566 Y117.702 E1.19895
G1 X128.144 Y117.591
G1 X155.648 Y90.086 E1.19521
G1 X155.231 Y89.971
G1 X127.543 Y117.658 E1.20315
; WIPE_START
M204 S10000
G1 X128.957 Y116.244 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X128.746 Y123.873 Z2.4 F30000
G1 X128.457 Y134.342 Z2.4
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X100.769 Y162.029 E1.20314
G1 X100.353 Y161.913
G1 X127.856 Y134.409 E1.19516
G1 X127.434 Y134.298
G1 X99.843 Y161.889 E1.19895
G1 X99.125 Y162.074
G1 X127.102 Y134.097 E1.21575
G1 X126.845 Y133.821
G1 X98.417 Y162.248 E1.23532
G1 X98.417 Y161.715
G1 X126.664 Y133.469 E1.22743
G1 X126.583 Y133.016
G1 X98.417 Y161.182 E1.22393
G1 X98.417 Y160.648
G1 X126.583 Y132.483 E1.22392
G1 X126.583 Y131.95
G1 X98.417 Y160.115 E1.22392
G1 X98.417 Y159.582
G1 X123.942 Y134.058 E1.10915
G1 X123.05 Y134.416
G1 X98.417 Y159.049 E1.07039
G1 X98.417 Y158.515
G1 X122.58 Y134.353 E1.04998
G1 X122.218 Y134.182
G1 X98.417 Y157.982 E1.03424
G1 X98.417 Y157.449
G1 X121.934 Y133.933 E1.02189
G1 X121.722 Y133.611
G1 X98.417 Y156.916 E1.01271
G1 X98.417 Y156.382
G1 X121.598 Y133.202 E1.00732
G1 X121.583 Y132.684
G1 X98.417 Y155.849 E1.00664
G1 X98.417 Y155.316
G1 X121.583 Y132.151 E1.00664
G1 X121.583 Y131.617
G1 X98.417 Y154.783 E1.00665
G1 X98.417 Y154.249
G1 X118.278 Y134.389 E.86303
G1 X117.74 Y134.393
G1 X98.417 Y153.716 E.83967
G1 X98.417 Y153.183
G1 X117.344 Y134.256 E.82245
G1 X117.032 Y134.035
G1 X98.417 Y152.65 E.80891
G1 X98.417 Y152.116
G1 X116.793 Y133.741 E.79851
G1 X116.632 Y133.368
G1 X98.417 Y151.583 E.79153
G1 X98.417 Y151.05
G1 X116.583 Y132.885 E.78937
G1 X116.583 Y132.351
G1 X98.417 Y150.517 E.78937
G1 X98.417 Y149.983
G1 X116.583 Y131.818 E.78937
G1 X116.583 Y131.285
G1 X98.417 Y149.45 E.78937
M73 P86 R3
G1 X98.417 Y148.917
G1 X116.583 Y130.751 E.78938
G1 X116.583 Y130.218
G1 X98.417 Y148.384 E.78938
G1 X98.417 Y147.85
G1 X116.583 Y129.685 E.78938
G1 X116.583 Y129.151
G1 X98.417 Y147.317 E.78938
G1 X98.417 Y146.784
G1 X116.583 Y128.618 E.78938
G1 X116.583 Y128.085
G1 X98.417 Y146.251 E.78939
G1 X98.417 Y145.717
G1 X116.583 Y127.552 E.78939
G1 X116.583 Y127.018
G1 X98.417 Y145.184 E.78939
G1 X98.417 Y144.651
G1 X116.583 Y126.485 E.78939
G1 X116.583 Y125.952
G1 X98.417 Y144.118 E.78939
G1 X98.417 Y143.584
G1 X116.583 Y125.418 E.7894
G1 X116.583 Y124.885
G1 X98.417 Y143.051 E.7894
G1 X98.417 Y142.518
G1 X116.583 Y124.352 E.7894
G1 X116.583 Y123.818
G1 X98.417 Y141.984 E.7894
G1 X98.417 Y141.451
G1 X116.583 Y123.285 E.7894
G1 X116.584 Y122.752
G1 X98.417 Y140.918 E.78941
G1 X98.417 Y140.385
G1 X116.584 Y122.219 E.78941
G1 X116.584 Y121.685
G1 X98.417 Y139.851 E.78941
G1 X98.417 Y139.318
G1 X116.584 Y121.152 E.78941
G1 X116.584 Y120.619
G1 X98.417 Y138.785 E.78941
G1 X98.417 Y138.252
G1 X116.584 Y120.085 E.78942
G1 X116.584 Y119.552
G1 X98.417 Y137.718 E.78942
G1 X98.417 Y137.185
G1 X116.584 Y119.019 E.78942
G1 X116.766 Y118.303
G1 X98.417 Y136.652 E.79735
; WIPE_START
M204 S10000
G1 X99.832 Y135.238 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X107.426 Y134.477 Z2.4 F30000
G1 X119.389 Y133.278 Z2.4
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X121.583 Y131.084 E.09535
G1 X121.583 Y130.551
G1 X119.416 Y132.717 E.09415
G1 X119.416 Y132.184
G1 X121.583 Y130.017 E.09415
G1 X121.583 Y129.484
G1 X119.416 Y131.651 E.09415
G1 X119.416 Y131.117
G1 X121.583 Y128.951 E.09415
G1 X121.583 Y128.417
G1 X119.416 Y130.584 E.09415
G1 X119.416 Y130.051
G1 X121.583 Y127.884 E.09415
G1 X121.583 Y127.351
G1 X119.416 Y129.518 E.09415
G1 X119.417 Y128.984
G1 X121.583 Y126.818 E.09415
G1 X121.583 Y126.284
G1 X119.417 Y128.451 E.09415
G1 X119.417 Y127.918
G1 X121.583 Y125.751 E.09415
G1 X121.583 Y125.218
G1 X119.417 Y127.384 E.09415
G1 X119.417 Y126.851
G1 X121.583 Y124.684 E.09415
G1 X121.583 Y124.151
G1 X119.417 Y126.318 E.09415
G1 X119.417 Y125.784
G1 X121.583 Y123.618 E.09415
G1 X121.583 Y123.084
G1 X119.417 Y125.251 E.09415
G1 X119.417 Y124.718
G1 X121.584 Y122.551 E.09415
G1 X121.584 Y122.018
G1 X119.417 Y124.184 E.09415
G1 X119.417 Y123.651
G1 X121.584 Y121.485 E.09415
G1 X121.584 Y120.951
G1 X119.417 Y123.118 E.09415
G1 X119.417 Y122.585
G1 X121.584 Y120.418 E.09415
G1 X121.584 Y119.885
G1 X119.417 Y122.051 E.09415
M73 P86 R2
G1 X119.417 Y121.518
G1 X121.584 Y119.351 E.09415
G1 X121.596 Y118.806
G1 X119.417 Y120.985 E.09469
; WIPE_START
M204 S10000
G1 X120.831 Y119.57 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X124.165 Y126.436 Z2.4 F30000
G1 X126.583 Y131.417 Z2.4
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X124.063 Y133.936 E.10949
G1 X124.416 Y133.05
G1 X126.583 Y130.883 E.09415
G1 X126.583 Y130.35
G1 X124.416 Y132.517 E.09415
G1 X124.416 Y131.983
G1 X126.583 Y129.817 E.09415
G1 X126.583 Y129.283
G1 X124.416 Y131.45 E.09415
G1 X124.416 Y130.917
G1 X126.583 Y128.75 E.09415
M73 P87 R2
G1 X126.583 Y128.217
G1 X124.416 Y130.383 E.09415
G1 X124.416 Y129.85
G1 X126.583 Y127.683 E.09415
G1 X126.583 Y127.15
G1 X124.416 Y129.317 E.09415
G1 X124.417 Y128.784
G1 X126.583 Y126.617 E.09415
G1 X126.583 Y126.084
G1 X124.417 Y128.25 E.09415
G1 X124.417 Y127.717
G1 X126.583 Y125.55 E.09415
G1 X126.583 Y125.017
G1 X124.417 Y127.184 E.09415
G1 X124.417 Y126.65
G1 X126.583 Y124.484 E.09415
G1 X126.583 Y123.95
G1 X124.417 Y126.117 E.09415
G1 X124.417 Y125.584
G1 X126.583 Y123.417 E.09415
G1 X126.584 Y122.884
G1 X124.417 Y125.05 E.09415
G1 X124.417 Y124.517
G1 X126.584 Y122.35 E.09415
G1 X126.584 Y121.817
G1 X124.417 Y123.984 E.09415
G1 X124.417 Y123.45
G1 X126.584 Y121.284 E.09415
G1 X126.584 Y120.751
G1 X124.417 Y122.917 E.09415
G1 X124.417 Y122.384
G1 X126.584 Y120.217 E.09415
G1 X126.584 Y119.684
G1 X124.417 Y121.851 E.09415
G1 X124.417 Y121.317
G1 X126.584 Y119.151 E.09415
G1 X126.663 Y118.538
G1 X124.417 Y120.784 E.09758
G1 X124.417 Y120.251
G1 X154.876 Y89.792 E1.32356
G1 X154.572 Y89.563
G1 X124.417 Y119.717 E1.31035
G1 X124.417 Y119.184
G1 X154.317 Y89.284 E1.2993
G1 X154.113 Y88.956
G1 X153.261 Y89.807 E.03701
G1 X153.249 Y89.819
G1 X124.382 Y118.687 E1.25444
G1 X124.233 Y118.302
G1 X153.962 Y88.573 E1.29187
G1 X153.887 Y88.114
G1 X124.003 Y117.999 E1.29863
G1 X123.7 Y117.769
G1 X153.935 Y87.533 E1.31387
G1 X154.517 Y86.418
G1 X123.316 Y117.619 E1.35586
G1 X122.806 Y117.596
G1 X153.984 Y86.418 E1.35485
G1 X153.451 Y86.418
G1 X119.417 Y120.451 E1.47892
G1 X119.417 Y119.918
G1 X152.917 Y86.418 E1.45574
G1 X152.384 Y86.418
G1 X119.417 Y119.385 E1.43257
G1 X119.411 Y118.858
G1 X151.851 Y86.418 E1.40968
G1 X151.318 Y86.418
G1 X119.3 Y118.436 E1.39132
G1 X119.098 Y118.104
G1 X150.784 Y86.418 E1.37693
G1 X150.251 Y86.418
G1 X118.822 Y117.847 E1.36574
G1 X118.471 Y117.664
G1 X149.718 Y86.418 E1.35781
G1 X149.185 Y86.418
G1 X118.019 Y117.584 E1.35431
G1 X117.304 Y117.766
G1 X148.651 Y86.418 E1.36221
G1 X148.118 Y86.418
G1 X98.417 Y136.119 E2.15974
G1 X98.417 Y135.585
G1 X147.585 Y86.418 E2.13657
G1 X147.052 Y86.418
G1 X98.417 Y135.052 E2.11339
G1 X98.417 Y134.519
G1 X146.518 Y86.418 E2.09022
G1 X145.985 Y86.418
G1 X98.417 Y133.986 E2.06705
G1 X98.417 Y133.452
G1 X145.452 Y86.418 E2.04388
G1 X144.919 Y86.418
G1 X98.417 Y132.919 E2.0207
G1 X98.417 Y132.386
G1 X144.385 Y86.418 E1.99753
G1 X143.852 Y86.418
G1 X98.417 Y131.853 E1.97436
G1 X98.417 Y131.319
G1 X143.319 Y86.418 E1.95119
G1 X142.786 Y86.418
G1 X98.417 Y130.786 E1.92802
G1 X98.417 Y130.253
G1 X142.252 Y86.418 E1.90484
G1 X141.719 Y86.418
G1 X98.417 Y129.72 E1.88167
G1 X98.417 Y129.186
G1 X141.186 Y86.418 E1.8585
G1 X140.653 Y86.418
G1 X98.417 Y128.653 E1.83533
G1 X98.417 Y128.12
G1 X140.119 Y86.418 E1.81215
G1 X139.586 Y86.418
G1 X98.417 Y127.587 E1.78898
G1 X98.417 Y127.053
G1 X139.053 Y86.418 E1.76581
G1 X138.52 Y86.418
G1 X98.417 Y126.52 E1.74264
G1 X98.417 Y125.987
G1 X137.986 Y86.418 E1.71946
G1 X137.453 Y86.418
G1 X98.417 Y125.453 E1.69629
G1 X98.417 Y124.92
G1 X136.92 Y86.418 E1.67312
G1 X136.387 Y86.418
G1 X98.417 Y124.387 E1.64995
G1 X98.417 Y123.854
G1 X135.853 Y86.418 E1.62677
G1 X135.32 Y86.418
G1 X98.417 Y123.32 E1.6036
G1 X98.417 Y122.787
G1 X134.787 Y86.418 E1.58043
G1 X134.254 Y86.418
G1 X98.417 Y122.254 E1.55726
G1 X98.417 Y121.721
G1 X133.72 Y86.418 E1.53409
G1 X133.187 Y86.418
G1 X98.417 Y121.187 E1.51091
G1 X98.417 Y120.654
G1 X132.654 Y86.418 E1.48774
G1 X132.121 Y86.418
G1 X98.417 Y120.121 E1.46457
G1 X98.417 Y119.588
G1 X131.587 Y86.418 E1.4414
G1 X131.054 Y86.418
G1 X98.417 Y119.054 E1.41822
M73 P88 R2
G1 X98.417 Y118.521
G1 X130.521 Y86.418 E1.39505
G1 X129.988 Y86.418
G1 X98.417 Y117.988 E1.37188
G1 X98.417 Y117.455
G1 X129.454 Y86.418 E1.34871
G1 X128.921 Y86.418
G1 X98.417 Y116.921 E1.32553
G1 X98.417 Y116.388
G1 X128.388 Y86.418 E1.30236
G1 X127.855 Y86.418
G1 X98.417 Y115.855 E1.27919
G1 X98.417 Y115.322
G1 X127.321 Y86.418 E1.25602
G1 X126.788 Y86.418
G1 X98.417 Y114.788 E1.23284
G1 X98.417 Y114.255
G1 X126.255 Y86.418 E1.20967
G1 X125.722 Y86.418
G1 X98.417 Y113.722 E1.1865
G1 X98.417 Y113.189
G1 X125.188 Y86.418 E1.16333
G1 X124.655 Y86.418
G1 X98.417 Y112.655 E1.14015
G1 X98.417 Y112.122
G1 X124.122 Y86.418 E1.11698
G1 X123.589 Y86.418
G1 X98.417 Y111.589 E1.09381
G1 X98.417 Y111.056
G1 X123.055 Y86.418 E1.07064
G1 X122.522 Y86.418
G1 X98.417 Y110.522 E1.04747
G1 X98.417 Y109.989
G1 X121.989 Y86.418 E1.02429
G1 X121.456 Y86.418
G1 X98.417 Y109.456 E1.00112
G1 X98.417 Y108.923
G1 X120.922 Y86.418 E.97795
G1 X120.389 Y86.418
G1 X98.417 Y108.389 E.95478
G1 X98.417 Y107.856
G1 X119.856 Y86.418 E.9316
G1 X119.323 Y86.418
G1 X98.417 Y107.323 E.90843
G1 X98.417 Y106.789
G1 X118.789 Y86.418 E.88526
G1 X118.256 Y86.418
G1 X98.417 Y106.256 E.86209
G1 X98.417 Y105.723
G1 X117.723 Y86.418 E.83891
G1 X117.19 Y86.418
G1 X98.417 Y105.19 E.81574
G1 X98.417 Y104.656
G1 X116.656 Y86.418 E.79257
G1 X116.123 Y86.418
G1 X98.417 Y104.123 E.7694
G1 X98.417 Y103.59
G1 X115.59 Y86.418 E.74622
G1 X115.057 Y86.418
G1 X98.417 Y103.057 E.72305
G1 X98.417 Y102.523
G1 X114.523 Y86.418 E.69988
G1 X113.99 Y86.418
G1 X98.417 Y101.99 E.67671
G1 X98.417 Y101.457
G1 X113.457 Y86.418 E.65354
G1 X112.924 Y86.418
G1 X98.417 Y100.924 E.63036
G1 X98.417 Y100.39
G1 X112.39 Y86.417 E.60719
G1 X111.857 Y86.417
G1 X98.417 Y99.857 E.58402
G1 X98.417 Y99.324
G1 X111.324 Y86.417 E.56085
G1 X110.791 Y86.417
M73 P89 R2
G1 X98.417 Y98.791 E.53767
G1 X98.417 Y98.257
G1 X110.257 Y86.417 E.5145
G1 X109.724 Y86.417
G1 X98.417 Y97.724 E.49133
G1 X98.417 Y97.191
G1 X109.191 Y86.417 E.46816
G1 X108.658 Y86.417
G1 X98.417 Y96.658 E.44498
G1 X98.417 Y96.124
G1 X108.124 Y86.417 E.42181
G1 X107.591 Y86.417
G1 X98.417 Y95.591 E.39864
G1 X98.417 Y95.058
G1 X107.058 Y86.417 E.37547
G1 X106.525 Y86.417
G1 X98.417 Y94.525 E.35229
G1 X98.417 Y93.991
G1 X105.991 Y86.417 E.32912
G1 X105.458 Y86.417
G1 X98.417 Y93.458 E.30595
G1 X98.417 Y92.925
G1 X104.925 Y86.417 E.28278
G1 X104.392 Y86.417
G1 X101.923 Y88.886 E.10725
G1 X102.111 Y88.165
G1 X103.858 Y86.417 E.07594
G1 X103.325 Y86.417
G1 X102.089 Y87.653 E.05371
G1 X101.974 Y87.235
G1 X102.792 Y86.417 E.03552
G1 X102.259 Y86.417
G1 X101.797 Y86.879 E.02007
; WIPE_START
M204 S10000
G1 X102.259 Y86.417 E-.24825
G1 X102.792 Y86.417 E-.20264
G1 X102.217 Y86.993 E-.30912
; WIPE_END
G1 E-.04 F1800
G1 X100.89 Y89.919 Z2.4 F30000
G1 Z2
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X98.417 Y92.392 E.10745
G1 X98.417 Y91.858
G1 X100.167 Y90.109 E.07603
G1 X99.654 Y90.089
G1 X98.417 Y91.325 E.05372
G1 X98.417 Y90.792
G1 X99.235 Y89.974 E.03553
G1 X98.879 Y89.797
G1 X98.417 Y90.259 E.02007
; WIPE_START
M204 S10000
G1 X98.879 Y89.797 E-.24826
G1 X99.235 Y89.974 E-.15106
G1 X98.564 Y90.645 E-.36068
; WIPE_END
G1 E-.04 F1800
G1 X103.118 Y96.77 Z2.4 F30000
G1 X154.303 Y165.601 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.0901705
G1 F15000
G1 X154.326 Y165.265 E.0013
; WIPE_START
G1 X154.303 Y165.601 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.688 Y165.081 Z2.4 F30000
G1 X100.33 Y161.912 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.103155
G1 F15000
G2 X100.167 Y161.832 I-2.229 J4.298 E.00089
; WIPE_START
G1 X100.33 Y161.912 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X99.061 Y162.01 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.191009
G1 F15000
G1 X98.846 Y162.174 E.00327
; LINE_WIDTH: 0.148233
G1 X98.689 Y162.305 E.00175
; LINE_WIDTH: 0.130214
G3 X98.504 Y162.428 I-.219 J-.128 E.00164
; LINE_WIDTH: 0.190407
G1 X98.399 Y162.423 E.00127
; WIPE_START
G1 X98.504 Y162.428 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X98.865 Y154.804 Z2.4 F30000
G1 X101.985 Y88.947 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.20375
G1 F15000
G1 X101.871 Y89.102 E.00251
; LINE_WIDTH: 0.174129
G1 X101.794 Y89.199 E.00133
; LINE_WIDTH: 0.131487
G1 X101.581 Y89.439 E.00232
G1 X101.274 Y89.731 E.00305
; LINE_WIDTH: 0.163458
G1 X101.115 Y89.861 E.00202
; LINE_WIDTH: 0.201436
G1 X101.023 Y89.93 E.00148
G1 X100.879 Y89.908 E.00188
; WIPE_START
G1 X101.023 Y89.93 E-.42549
G1 X101.115 Y89.861 E-.33451
; WIPE_END
G1 E-.04 F1800
G1 X101.695 Y86.399 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.107813
G1 F15000
G1 X101.675 Y86.734 E.00178
; WIPE_START
G1 X101.695 Y86.399 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.309 Y86.929 Z2.4 F30000
G1 X155.832 Y90.169 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.0987529
G1 F15000
G3 X155.672 Y90.088 I1.637 J-3.44 E.00082
; WIPE_START
G1 X155.832 Y90.169 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X157.601 Y89.58 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.186877
G1 F15000
G1 X157.494 Y89.574 E.00126
; LINE_WIDTH: 0.155356
G1 X157.459 Y89.583 E.00033
; LINE_WIDTH: 0.129421
G1 X157.424 Y89.593 E.00026
G1 X157.234 Y89.761 E.00179
; LINE_WIDTH: 0.169022
G1 X157.069 Y89.893 E.00217
; LINE_WIDTH: 0.20391
G1 X156.938 Y89.989 E.00213
; WIPE_START
G1 X157.069 Y89.893 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X157.125 Y97.525 Z2.4 F30000
G1 X157.601 Y162.306 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.108328
G1 F15000
G1 X157.266 Y162.325 E.00179
; WIPE_START
G1 X157.601 Y162.306 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X155.121 Y162.092 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.200921
G1 F15000
G1 X154.977 Y162.07 E.00188
G1 X154.881 Y162.142 E.00154
; LINE_WIDTH: 0.162572
G1 X154.722 Y162.273 E.00201
; LINE_WIDTH: 0.131676
G1 X154.419 Y162.561 E.00302
G1 X154.204 Y162.805 E.00236
; LINE_WIDTH: 0.175341
G1 X154.125 Y162.903 E.00135
; LINE_WIDTH: 0.204282
G1 X154.015 Y163.053 E.00245
; WIPE_START
G1 X154.125 Y162.903 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X150.664 Y156.1 Z2.4 F30000
G1 X139.295 Y133.757 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.209002
G1 F15000
G1 X139.034 Y134.054 E.00535
G1 X138.829 Y134.238 E.00372
G1 X138.685 Y134.224 E.00196
; WIPE_START
G1 X138.829 Y134.238 E-.13491
G1 X139.034 Y134.054 E-.25638
G1 X139.295 Y133.757 E-.36871
; WIPE_END
G1 E-.04 F1800
G1 X139.377 Y126.125 Z2.4 F30000
G1 X139.455 Y118.811 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.106137
G1 F15000
G2 X139.373 Y118.66 I-3.121 J1.615 E.00088
; WIPE_START
G1 X139.455 Y118.811 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X137.646 Y117.535 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.101907
G1 F15000
G2 X137.354 Y117.739 I4.003 J6.039 E.00171
G1 X137.654 Y117.543 F30000
; LINE_WIDTH: 0.163568
G1 F15000
G1 X137.349 Y117.732 E.00353
; WIPE_START
G1 X137.654 Y117.543 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X136.562 Y118.505 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.14241
G1 F15000
G1 X136.623 Y118.733 E.00192
G1 X136.739 Y118.354 F30000
; LINE_WIDTH: 0.113953
G1 F15000
G2 X136.539 Y118.649 I4.698 J3.402 E.00207
; WIPE_START
G1 X136.739 Y118.354 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X137.196 Y125.973 Z2.4 F30000
G1 X137.702 Y134.429 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.101337
G1 F15000
G3 X137.564 Y134.346 I1.738 J-3.058 E.00077
; WIPE_START
G1 X137.702 Y134.429 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X132.642 Y128.714 Z2.4 F30000
G1 X122.733 Y117.523 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.112212
G1 F15000
G1 X122.474 Y117.684 E.00172
G1 X122.819 Y117.61 F30000
; LINE_WIDTH: 0.18637
G1 F15000
G1 X122.672 Y117.565 E.00179
G1 X122.472 Y117.68 E.0027
; WIPE_START
G1 X122.672 Y117.565 E-.45718
G1 X122.819 Y117.61 E-.30282
; WIPE_END
G1 E-.04 F1800
G1 X121.681 Y118.471 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.169186
G1 F15000
G2 X121.53 Y118.74 I4.354 J2.619 E.00317
; WIPE_START
G1 X121.681 Y118.471 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X119.225 Y125.698 Z2.4 F30000
G1 X116.627 Y133.34 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.106141
G1 F15000
G3 X116.545 Y133.189 I2.756 J-1.604 E.00088
; WIPE_START
G1 X116.627 Y133.34 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X118.651 Y134.268 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.163508
G1 F15000
G1 X118.346 Y134.457 E.00353
G1 X118.645 Y134.261 F30000
; LINE_WIDTH: 0.10182
G1 F15000
G3 X118.354 Y134.465 I-4.654 J-6.328 E.00171
; WIPE_START
G1 X118.645 Y134.261 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X119.461 Y133.351 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.113891
G1 F15000
G3 X119.261 Y133.646 I-4.794 J-3.033 E.00206
G1 X119.438 Y133.495 F30000
; LINE_WIDTH: 0.142579
G1 F15000
G1 X119.377 Y133.267 E.00192
; WIPE_START
G1 X119.438 Y133.495 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X118.956 Y125.878 Z2.4 F30000
G1 X118.436 Y117.654 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.101288
G1 F15000
G2 X118.298 Y117.571 I-1.843 J2.92 E.00077
; WIPE_START
G1 X118.436 Y117.654 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X117.243 Y117.704 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.212025
G1 F15000
G1 X116.97 Y117.942 E.00499
G1 X116.705 Y118.242 E.00551
; WIPE_START
G1 X116.97 Y117.942 E-.3989
G1 X117.243 Y117.704 E-.3611
; WIPE_END
G1 E-.04 F1800
G1 X121.414 Y124.096 Z2.4 F30000
G1 X128.136 Y134.396 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.123511
G1 F15000
G1 X127.931 Y134.484 E.00147
; WIPE_START
G1 X128.136 Y134.396 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X129.327 Y133.451 Z2.4 F30000
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.178347
G1 F15000
G1 X129.355 Y133.595 E.00161
G1 X129.28 Y133.7 E.00143
; LINE_WIDTH: 0.145917
G1 X129.19 Y133.814 E.00122
; LINE_WIDTH: 0.114665
G1 X128.997 Y134.025 E.00167
G1 X128.79 Y134.21 E.00163
; LINE_WIDTH: 0.145621
G1 X128.721 Y134.264 E.00073
; LINE_WIDTH: 0.178439
G1 X128.604 Y134.349 E.00159
; LINE_WIDTH: 0.204758
G1 X128.519 Y134.405 E.00134
; WIPE_START
G1 X128.604 Y134.349 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X128.362 Y126.72 Z2.4 F30000
G1 X128.069 Y117.516 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.123628
G1 F15000
G1 X127.864 Y117.604 E.00147
G1 X127.481 Y117.595 F30000
; LINE_WIDTH: 0.204462
G1 F15000
G1 X127.389 Y117.656 E.00144
; LINE_WIDTH: 0.175725
G1 X127.271 Y117.742 E.00159
; LINE_WIDTH: 0.118748
G1 X127.007 Y117.971 E.00216
G1 X126.807 Y118.189 E.00183
; LINE_WIDTH: 0.147229
G1 X126.716 Y118.305 E.00125
; LINE_WIDTH: 0.178582
G1 X126.645 Y118.405 E.00136
G2 X126.673 Y118.549 I2.321 J-.381 E.00162
; WIPE_START
G1 X126.645 Y118.405 E-.41252
G1 X126.716 Y118.305 E-.34748
; WIPE_END
G1 E-.04 F1800
G1 X129.704 Y125.328 Z2.4 F30000
G1 X133.528 Y134.321 Z2.4
G1 Z2
G1 E.8 F1800
; LINE_WIDTH: 0.186357
G1 F15000
G1 X133.328 Y134.435 E.0027
G1 X133.181 Y134.39 E.00179
G1 X133.526 Y134.316 F30000
; LINE_WIDTH: 0.112139
G1 F15000
G1 X133.267 Y134.476 E.00172
; WIPE_START
G1 X133.526 Y134.316 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X134.47 Y133.26 Z2.4 F30000
G1 Z2
M73 P90 R2
G1 E.8 F1800
; LINE_WIDTH: 0.169082
G1 F15000
G3 X134.319 Y133.529 I-4.403 J-2.296 E.00316
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X134.47 Y133.26 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 11/25
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.4 I.998 J-.696 P1  F30000
G1 X103.718 Y89.198 Z2.4
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60897
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.528 Y88.51 E1.50733
G1 X152.552 Y88.657 E.00457
G2 X152.871 Y89.59 I3.855 J-.799 E.03039
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10933
G1 X103.368 Y88.988 E-.12962
G1 X103.472 Y88.51 E-.18596
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z2.6 F30000
G1 X154.802 Y160.282 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01015
G1 X155.098 Y160.203 E2.26917
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.0042
G2 X155.49 Y91.472 I1.595 J-3.627 E.03076
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.521 J3.505 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.438 Z2.6 F30000
G1 X103.718 Y162.802 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.601 J1.587 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.507 J.522 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.282 Z2.6 F30000
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.601 J3.161 E.03498
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.521 J-3.506 E.03498
G1 X101.59 Y160.811 E2.14116
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.315 Y160.746 E-.10728
G1 X100.988 Y160.632 E-.13167
G1 X100.51 Y160.528 E-.18598
G1 X100.51 Y159.646 E-.33507
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 12/25
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.6 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z2.6
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.528 Y88.51 E1.50733
G1 X152.552 Y88.657 E.00457
G2 X152.871 Y89.59 I3.854 J-.798 E.03039
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10937
G1 X103.368 Y88.988 E-.12953
G1 X103.472 Y88.51 E-.186
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z2.8 F30000
G1 X154.802 Y160.282 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.27438
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.204 E2.26919
G1 X154.86 Y160.266 E.00816
M204 S250
G1 X154.41 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.603 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.522 J3.507 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.438 Z2.8 F30000
G1 X103.718 Y162.802 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.602 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.506 J.522 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.282 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.601 J3.16 E.03498
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.811 E2.14116
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.31 Y160.744 E-.1093
G1 X100.988 Y160.632 E-.12963
G1 X100.51 Y160.528 E-.18597
G1 X100.51 Y159.646 E-.3351
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 13/25
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.8 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z2.8
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.528 Y88.51 E1.50733
G1 X152.552 Y88.657 E.00457
G2 X152.871 Y89.59 I3.856 J-.799 E.03039
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10934
G1 X103.368 Y88.988 E-.12957
G1 X103.472 Y88.51 E-.186
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z3 F30000
G1 X154.802 Y160.282 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.872 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.603 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.535 J3.546 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.438 Z3 F30000
G1 X103.718 Y162.802 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.602 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.507 J.522 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
M73 P91 R2
G1 X101.198 Y160.282 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.6 J3.159 E.03498
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.52 J-3.503 E.03498
G1 X101.59 Y160.811 E2.14116
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.336 Y160.755 E-.09908
G1 X100.988 Y160.632 E-.13997
G1 X100.51 Y160.528 E-.18599
G1 X100.51 Y159.646 E-.33497
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 14/25
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z3
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.528 Y88.51 E1.50733
G1 X152.552 Y88.657 E.00457
G2 X152.872 Y89.59 I3.501 J-.678 E.03041
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10937
G1 X103.368 Y88.988 E-.12954
G1 X103.472 Y88.51 E-.186
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z3.2 F30000
G1 X154.802 Y160.282 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
M73 P91 R1
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.872 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.603 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.846 I.638 J3.869 E.03311
; WIPE_START
M204 S10000
G1 X154.463 Y158.846 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.439 Z3.2 F30000
G1 X103.718 Y162.802 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.603 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.507 J.522 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.282 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.599 J3.158 E.03498
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.811 E2.14116
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.311 Y160.744 E-.10897
G1 X100.988 Y160.632 E-.12994
G1 X100.51 Y160.528 E-.18599
G1 X100.51 Y159.646 E-.3351
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 15/25
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.2 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z3.2
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.164 J-1.602 E.03498
G1 X152.528 Y88.51 E1.50733
G1 X152.552 Y88.657 E.00457
G2 X152.872 Y89.59 I3.475 J-.671 E.03042
G1 X103.189 Y89.59 E1.52664
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10937
G1 X103.368 Y88.988 E-.12958
G1 X103.472 Y88.51 E-.18595
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z3.4 F30000
G1 X154.802 Y160.282 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.872 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14303
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.602 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.846 I.642 J3.879 E.03311
; WIPE_START
M204 S10000
G1 X154.463 Y158.846 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.439 Z3.4 F30000
G1 X103.718 Y162.802 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.603 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.507 J.522 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.282 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.599 J3.157 E.03498
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.811 E2.14116
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.311 Y160.744 E-.10889
G1 X100.988 Y160.632 E-.13002
M73 P92 R1
G1 X100.51 Y160.528 E-.18598
G1 X100.51 Y159.646 E-.33511
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 16/25
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.4 I1.216 J.055 P1  F30000
G1 X103.719 Y89.198 Z3.4
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.794 Y88.902 E.01012
G1 X152.203 Y88.902 E1.6058
G1 X152.282 Y89.198 E.01016
G1 X103.779 Y89.198 E1.60892
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.528 Y88.51 E1.50733
G1 X152.552 Y88.657 E.00457
G2 X152.873 Y89.59 I3.453 J-.664 E.03043
G1 X103.189 Y89.59 E1.52665
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10934
G1 X103.369 Y88.987 E-.13011
G1 X103.472 Y88.51 E-.18546
G1 X104.354 Y88.51 E-.33509
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z3.6 F30000
G1 X154.802 Y160.282 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.873 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14304
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.603 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.846 I.59 J3.712 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.846 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.44 Z3.6 F30000
G1 X103.719 Y162.802 Z3.6
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61091
G1 X152.203 Y163.098 E.01016
G1 X103.794 Y163.098 E1.6058
G1 X103.734 Y162.86 E.00813
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.602 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.507 J.522 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.282 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.599 J3.156 E.03498
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.508 E.03498
G1 X101.59 Y160.811 E2.14116
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.312 Y160.744 E-.10882
G1 X100.988 Y160.632 E-.13009
G1 X100.51 Y160.528 E-.18598
G1 X100.51 Y159.646 E-.33511
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 17/25
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.6 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z3.6
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.528 Y88.51 E1.50733
G1 X152.552 Y88.657 E.00457
G2 X152.871 Y89.59 I3.855 J-.798 E.03039
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10934
G1 X103.368 Y88.988 E-.12959
G1 X103.472 Y88.51 E-.18598
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z3.8 F30000
G1 X154.802 Y160.282 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.603 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.522 J3.506 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.438 Z3.8 F30000
G1 X103.72 Y162.802 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.6109
G1 X152.203 Y163.098 E.01016
G1 X103.794 Y163.098 E1.60581
G1 X103.734 Y162.86 E.00813
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.602 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.507 J.522 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.282 Z3.8 F30000
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.598 J3.155 E.03498
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.811 E2.14116
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.376 Y160.772 E-.08287
G1 X100.988 Y160.632 E-.15649
G1 X100.51 Y160.528 E-.18598
G1 X100.51 Y159.647 E-.33466
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 18/25
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.8 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z3.8
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
M73 P93 R1
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.417 J-1.682 E.03496
G1 X152.528 Y88.51 E1.50733
G1 X152.552 Y88.657 E.00457
G2 X152.871 Y89.59 I3.512 J-.681 E.03041
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10934
G1 X103.368 Y88.988 E-.12957
G1 X103.472 Y88.51 E-.186
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z4 F30000
G1 X154.802 Y160.282 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.603 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.603 J3.761 E.03311
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.439 Z4 F30000
G1 X103.718 Y162.802 Z4
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.602 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.761 J.603 E.03311
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.282 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.683 J3.417 E.03496
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.811 E2.14116
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.31 Y160.744 E-.10931
G1 X100.988 Y160.632 E-.1296
G1 X100.51 Y160.528 E-.186
G1 X100.51 Y159.646 E-.33509
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 19/25
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z4
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.53 Y88.51 E1.5074
G1 X152.552 Y88.655 E.00451
G2 X152.871 Y89.59 I3.858 J-.798 E.03044
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10934
G1 X103.368 Y88.988 E-.12956
G1 X103.472 Y88.51 E-.186
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z4.2 F30000
G1 X154.802 Y160.282 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.27441
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.603 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.518 J3.499 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.438 Z4.2 F30000
G1 X103.718 Y162.802 Z4.2
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.126 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52853
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.602 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.153 Y162.464 I-3.436 J.505 E.03316
; WIPE_START
M204 S10000
G1 X105.153 Y162.461 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.28 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.206 E.01012
G1 X100.902 Y91.794 E2.26934
G1 X101.198 Y91.72 E.01012
G1 X101.198 Y160.22 E2.27229
M204 S250
G1 X101.59 Y160.873 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.666 J3.351 E.03497
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.813 E2.14121
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.31 Y160.744 E-.10944
G1 X100.987 Y160.631 E-.1302
G1 X100.51 Y160.528 E-.18539
G1 X100.51 Y159.646 E-.33496
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 20/25
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.2 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z4.2
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.53 Y88.51 E1.50739
G1 X152.552 Y88.655 E.00452
G2 X152.871 Y89.59 I3.858 J-.798 E.03043
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.312 E-.10882
G1 X103.368 Y88.988 E-.13009
G1 X103.472 Y88.51 E-.186
G1 X104.354 Y88.51 E-.33509
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z4.4 F30000
G1 X154.802 Y160.282 Z4.4
G1 Z4
M73 P94 R1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.143
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.603 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.522 J3.507 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.438 Z4.4 F30000
G1 X103.718 Y162.802 Z4.4
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.281 Y162.802 E1.61091
G1 X152.206 Y163.098 E.01012
G1 X103.797 Y163.098 E1.6058
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.868 J1.666 E.03074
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.506 J.522 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.282 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.873 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.67 J3.367 E.03497
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.813 E2.14119
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.31 Y160.744 E-.10943
G1 X100.988 Y160.632 E-.1296
G1 X100.51 Y160.528 E-.18597
G1 X100.51 Y159.646 E-.335
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 21/25
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.4 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z4.4
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.157 J-1.599 E.03498
G1 X152.529 Y88.51 E1.50739
G1 X152.552 Y88.655 E.00452
G2 X152.871 Y89.59 I3.855 J-.797 E.03043
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10934
G1 X103.368 Y88.988 E-.12957
G1 X103.472 Y88.51 E-.18598
G1 X104.354 Y88.51 E-.33511
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z4.6 F30000
G1 X154.802 Y160.282 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.584 J-3.593 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.522 J3.506 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.438 Z4.6 F30000
G1 X103.718 Y162.802 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.602 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.506 J.522 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.281 Z4.6 F30000
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.205 E.01013
G1 X100.902 Y91.797 E2.26923
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.221 E2.27237
M204 S250
G1 X101.59 Y160.872 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.599 J3.151 E.03498
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.812 E2.14117
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.31 Y160.744 E-.1094
G1 X100.987 Y160.632 E-.12999
G1 X100.51 Y160.528 E-.18555
G1 X100.51 Y159.646 E-.33507
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 22/25
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.6 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z4.6
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.529 Y88.51 E1.50737
G1 X152.552 Y88.656 E.00453
G2 X152.871 Y89.59 I3.854 J-.797 E.03042
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10937
G1 X103.368 Y88.988 E-.12954
G1 X103.472 Y88.51 E-.186
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z4.8 F30000
G1 X154.802 Y160.282 Z4.8
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.604 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.522 J3.507 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.438 Z4.8 F30000
G1 X103.718 Y162.802 Z4.8
G1 Z4.4
M73 P95 R1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.129 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.603 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.507 J.522 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.282 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.872 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.62 J3.218 E.03497
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.812 E2.14117
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.15 Y160.684 E-.17425
G1 X100.824 Y160.588 E-.12916
G1 X100.51 Y160.528 E-.12134
G1 X100.51 Y159.645 E-.33526
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 23/25
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.8 I1.216 J.055 P1  F30000
G1 X103.718 Y89.198 Z4.8
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.529 Y88.51 E1.50736
G1 X152.552 Y88.656 E.00454
G2 X152.871 Y89.59 I3.975 J-.839 E.03041
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10937
G1 X103.368 Y88.988 E-.12955
G1 X103.472 Y88.51 E-.18598
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z5 F30000
G1 X154.802 Y160.282 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.603 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.52 J3.503 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.438 Z5 F30000
G1 X103.718 Y162.802 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.128 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52849
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.602 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50734
G2 X103.154 Y162.464 I-3.468 J.512 E.03315
; WIPE_START
M204 S10000
G1 X105.154 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.198 Y160.282 Z5 F30000
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.617 J3.21 E.03497
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.506 E.03498
G1 X101.59 Y160.811 E2.14116
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.15 Y160.684 E-.17413
G1 X100.823 Y160.588 E-.12927
G1 X100.51 Y160.528 E-.12131
G1 X100.51 Y159.645 E-.33528
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 24/25
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5 I1.216 J.055 P1  F30000
M73 P95 R0
G1 X103.718 Y89.198 Z5
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X103.797 Y88.902 E.01016
G1 X152.203 Y88.902 E1.60572
G1 X152.282 Y89.198 E.01016
G1 X103.778 Y89.198 E1.60898
M204 S250
G1 X103.129 Y89.59 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.163 J-1.602 E.03498
G1 X152.528 Y88.51 E1.50735
G1 X152.552 Y88.656 E.00455
G2 X152.871 Y89.59 I3.855 J-.798 E.03041
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10934
G1 X103.368 Y88.988 E-.12959
G1 X103.472 Y88.51 E-.18598
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X108.743 Y94.754 Z5.2 F30000
G1 X154.802 Y160.282 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X154.802 Y91.718 E2.2744
G1 X155.098 Y91.797 E.01016
G1 X155.098 Y160.203 E2.26916
G1 X154.86 Y160.267 E.00817
M204 S250
G1 X154.41 Y160.872 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14302
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.588 J-3.604 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.516 J3.483 E.03314
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.853 Y159.439 Z5.2 F30000
G1 X103.718 Y162.802 Z5.2
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X152.282 Y162.802 E1.61097
G1 X152.203 Y163.098 E.01016
G1 X103.797 Y163.098 E1.60572
G1 X103.733 Y162.86 E.00817
M204 S250
G1 X103.128 Y162.41 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52848
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.602 J1.588 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.486 J.517 E.03314
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
M73 P96 R0
G1 X101.198 Y160.282 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X100.902 Y160.203 E.01016
G1 X100.902 Y91.797 E2.26916
G1 X101.198 Y91.718 E.01016
G1 X101.198 Y160.222 E2.27241
M204 S250
G1 X101.59 Y160.871 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.611 J3.192 E.03497
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.811 E2.14116
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
M204 S10000
G1 X101.15 Y160.684 E-.17406
G1 X100.823 Y160.588 E-.1294
G1 X100.51 Y160.528 E-.12126
G1 X100.51 Y159.645 E-.33529
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 25/25
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5.2 I1.216 J.045 P1  F30000
G1 X103.129 Y89.59 Z5.2
G1 Z5
G1 E.8 F1800
G1 F12000
M204 S5000
G2 X103.472 Y88.51 I-3.162 J-1.601 E.03498
G1 X152.528 Y88.51 E1.50734
G1 X152.552 Y88.657 E.00456
G2 X152.871 Y89.59 I3.854 J-.798 E.0304
G1 X103.189 Y89.59 E1.52662
; WIPE_START
M204 S10000
G1 X103.256 Y89.31 E-.10936
G1 X103.368 Y88.988 E-.12957
G1 X103.472 Y88.51 E-.18598
G1 X104.354 Y88.51 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X111.985 Y88.648 Z5.4 F30000
G1 X152.441 Y89.383 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X151.775 Y88.717 E.02891
G1 X151.242 Y88.717
G1 X151.907 Y89.383 E.02891
G1 X151.374 Y89.383
G1 X150.709 Y88.717 E.02891
G1 X150.176 Y88.717
G1 X150.841 Y89.383 E.02891
G1 X150.308 Y89.383
G1 X149.642 Y88.717 E.02891
G1 X149.109 Y88.717
G1 X149.774 Y89.383 E.02891
G1 X149.241 Y89.383
G1 X148.576 Y88.717 E.02891
G1 X148.042 Y88.717
G1 X148.708 Y89.383 E.02891
G1 X148.174 Y89.383
G1 X147.509 Y88.717 E.02891
G1 X146.976 Y88.717
G1 X147.641 Y89.383 E.02891
G1 X147.108 Y89.383
G1 X146.443 Y88.717 E.02891
G1 X145.909 Y88.717
G1 X146.575 Y89.383 E.02891
G1 X146.041 Y89.383
G1 X145.376 Y88.717 E.02891
G1 X144.843 Y88.717
G1 X145.508 Y89.383 E.02891
G1 X144.975 Y89.383
G1 X144.31 Y88.717 E.02891
G1 X143.776 Y88.717
G1 X144.442 Y89.383 E.02891
G1 X143.908 Y89.383
G1 X143.243 Y88.717 E.02891
G1 X142.71 Y88.717
G1 X143.375 Y89.383 E.02891
G1 X142.842 Y89.383
G1 X142.177 Y88.717 E.02891
G1 X141.643 Y88.717
G1 X142.309 Y89.383 E.02891
G1 X141.775 Y89.383
G1 X141.11 Y88.717 E.02891
G1 X140.577 Y88.717
G1 X141.242 Y89.383 E.02891
G1 X140.709 Y89.383
G1 X140.044 Y88.717 E.02891
G1 X139.51 Y88.717
G1 X140.176 Y89.383 E.02891
G1 X139.642 Y89.383
G1 X138.977 Y88.717 E.02891
G1 X138.444 Y88.717
G1 X139.109 Y89.383 E.02891
G1 X138.576 Y89.383
G1 X137.911 Y88.717 E.02891
G1 X137.377 Y88.717
G1 X138.043 Y89.383 E.02891
G1 X137.509 Y89.383
G1 X136.844 Y88.717 E.02891
G1 X136.311 Y88.717
G1 X136.976 Y89.383 E.02891
G1 X136.443 Y89.383
G1 X135.778 Y88.717 E.02891
G1 X135.244 Y88.717
G1 X135.91 Y89.383 E.02891
G1 X135.376 Y89.383
G1 X134.711 Y88.717 E.02891
G1 X134.178 Y88.717
G1 X134.843 Y89.383 E.02891
G1 X134.31 Y89.383
G1 X133.645 Y88.717 E.02891
G1 X133.111 Y88.717
G1 X133.777 Y89.383 E.02891
G1 X133.243 Y89.383
G1 X132.578 Y88.717 E.02891
G1 X132.045 Y88.717
G1 X132.71 Y89.383 E.02891
G1 X132.177 Y89.383
G1 X131.512 Y88.717 E.02891
G1 X130.978 Y88.717
G1 X131.643 Y89.383 E.02891
G1 X131.11 Y89.383
G1 X130.445 Y88.717 E.02891
G1 X129.912 Y88.717
G1 X130.577 Y89.383 E.02891
G1 X130.044 Y89.383
G1 X129.378 Y88.717 E.02891
G1 X128.845 Y88.717
G1 X129.51 Y89.383 E.02891
G1 X128.977 Y89.383
G1 X128.312 Y88.717 E.02891
G1 X127.779 Y88.717
G1 X128.444 Y89.383 E.02891
G1 X127.911 Y89.383
G1 X127.245 Y88.717 E.02891
G1 X126.712 Y88.717
G1 X127.377 Y89.383 E.02891
G1 X126.844 Y89.383
G1 X126.179 Y88.717 E.02891
G1 X125.646 Y88.717
G1 X126.311 Y89.383 E.02891
G1 X125.778 Y89.383
G1 X125.112 Y88.717 E.02891
G1 X124.579 Y88.717
G1 X125.244 Y89.383 E.02891
G1 X124.711 Y89.383
G1 X124.046 Y88.717 E.02891
G1 X123.513 Y88.717
G1 X124.178 Y89.383 E.02891
G1 X123.645 Y89.383
G1 X122.979 Y88.717 E.02891
G1 X122.446 Y88.717
G1 X123.111 Y89.383 E.02891
G1 X122.578 Y89.383
G1 X121.913 Y88.717 E.02891
G1 X121.38 Y88.717
G1 X122.045 Y89.383 E.02891
G1 X121.512 Y89.383
G1 X120.846 Y88.717 E.02891
G1 X120.313 Y88.717
G1 X120.978 Y89.383 E.02891
G1 X120.445 Y89.383
G1 X119.78 Y88.717 E.02891
G1 X119.247 Y88.717
G1 X119.912 Y89.383 E.02891
G1 X119.379 Y89.383
G1 X118.713 Y88.717 E.02891
G1 X118.18 Y88.717
G1 X118.845 Y89.383 E.02891
G1 X118.312 Y89.383
G1 X117.647 Y88.717 E.02891
G1 X117.114 Y88.717
G1 X117.779 Y89.383 E.02891
G1 X117.246 Y89.383
G1 X116.58 Y88.717 E.02891
G1 X116.047 Y88.717
G1 X116.712 Y89.383 E.02891
G1 X116.179 Y89.383
G1 X115.514 Y88.717 E.02891
G1 X114.981 Y88.717
G1 X115.646 Y89.383 E.02891
G1 X115.113 Y89.383
G1 X114.447 Y88.717 E.02891
G1 X113.914 Y88.717
G1 X114.579 Y89.383 E.02891
G1 X114.046 Y89.383
G1 X113.381 Y88.717 E.02891
G1 X112.847 Y88.717
G1 X113.513 Y89.383 E.02891
G1 X112.979 Y89.383
G1 X112.314 Y88.717 E.02891
G1 X111.781 Y88.717
G1 X112.446 Y89.383 E.02891
G1 X111.913 Y89.383
G1 X111.248 Y88.717 E.02891
G1 X110.714 Y88.717
G1 X111.38 Y89.383 E.02891
G1 X110.846 Y89.383
G1 X110.181 Y88.717 E.02891
G1 X109.648 Y88.717
G1 X110.313 Y89.383 E.02891
G1 X109.78 Y89.383
G1 X109.115 Y88.717 E.02891
G1 X108.581 Y88.717
G1 X109.247 Y89.383 E.02891
G1 X108.713 Y89.383
G1 X108.048 Y88.717 E.02891
G1 X107.515 Y88.717
G1 X108.18 Y89.383 E.02891
G1 X107.647 Y89.383
G1 X106.982 Y88.717 E.02891
G1 X106.448 Y88.717
G1 X107.114 Y89.383 E.02891
G1 X106.58 Y89.383
G1 X105.915 Y88.717 E.02891
G1 X105.382 Y88.717
G1 X106.047 Y89.383 E.02891
G1 X105.514 Y89.383
G1 X104.849 Y88.717 E.02891
G1 X104.315 Y88.717
G1 X104.981 Y89.383 E.02891
G1 X104.447 Y89.383
G1 X103.782 Y88.717 E.02891
G1 X103.569 Y89.038
G1 X103.914 Y89.383 E.01498
; WIPE_START
M204 S10000
G1 X103.569 Y89.038 E-.1852
G1 X103.782 Y88.717 E-.1462
G1 X104.447 Y89.383 E-.3575
G1 X104.634 Y89.383 E-.0711
; WIPE_END
G1 E-.04 F1800
G1 X108.996 Y95.646 Z5.4 F30000
G1 X154.41 Y160.871 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Outer wall
G1 F12000
M204 S5000
G1 X154.41 Y91.129 E2.14301
G1 X154.533 Y91.189 E.00421
G2 X155.49 Y91.472 I1.587 J-3.601 E.03075
G1 X155.49 Y160.528 E2.12188
G2 X154.464 Y160.845 I.521 J3.506 E.03313
; WIPE_START
M204 S10000
G1 X154.462 Y158.845 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X154.556 Y151.213 Z5.4 F30000
G1 X155.283 Y92.225 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X154.617 Y91.559 E.02891
G1 X154.617 Y92.093
G1 X155.283 Y92.758 E.02891
G1 X155.283 Y93.291
G1 X154.617 Y92.626 E.02891
G1 X154.617 Y93.159
G1 X155.283 Y93.824 E.02891
G1 X155.283 Y94.358
G1 X154.617 Y93.692 E.02891
G1 X154.617 Y94.226
G1 X155.283 Y94.891 E.02891
G1 X155.283 Y95.424
G1 X154.617 Y94.759 E.02891
G1 X154.617 Y95.292
G1 X155.283 Y95.958 E.02891
G1 X155.283 Y96.491
G1 X154.617 Y95.826 E.02891
G1 X154.617 Y96.359
G1 X155.283 Y97.024 E.02891
G1 X155.283 Y97.557
G1 X154.617 Y96.892 E.02891
G1 X154.617 Y97.425
G1 X155.283 Y98.091 E.02891
G1 X155.283 Y98.624
G1 X154.617 Y97.959 E.02891
G1 X154.617 Y98.492
G1 X155.283 Y99.157 E.02891
G1 X155.283 Y99.69
G1 X154.617 Y99.025 E.02891
G1 X154.617 Y99.558
G1 X155.283 Y100.224 E.02891
G1 X155.283 Y100.757
G1 X154.617 Y100.092 E.02891
G1 X154.617 Y100.625
G1 X155.283 Y101.29 E.02891
G1 X155.283 Y101.823
G1 X154.617 Y101.158 E.02891
G1 X154.617 Y101.691
G1 X155.283 Y102.357 E.02891
G1 X155.283 Y102.89
G1 X154.617 Y102.225 E.02891
G1 X154.617 Y102.758
G1 X155.283 Y103.423 E.02891
G1 X155.283 Y103.956
G1 X154.617 Y103.291 E.02891
G1 X154.617 Y103.824
G1 X155.283 Y104.49 E.02891
G1 X155.283 Y105.023
G1 X154.617 Y104.358 E.02891
M73 P97 R0
G1 X154.617 Y104.891
G1 X155.283 Y105.556 E.02891
G1 X155.283 Y106.089
G1 X154.617 Y105.424 E.02891
G1 X154.617 Y105.957
G1 X155.283 Y106.623 E.02891
G1 X155.283 Y107.156
G1 X154.617 Y106.491 E.02891
G1 X154.617 Y107.024
G1 X155.283 Y107.689 E.02891
G1 X155.283 Y108.222
G1 X154.617 Y107.557 E.02891
G1 X154.617 Y108.09
G1 X155.283 Y108.756 E.02891
G1 X155.283 Y109.289
G1 X154.617 Y108.624 E.02891
G1 X154.617 Y109.157
G1 X155.283 Y109.822 E.02891
G1 X155.283 Y110.355
G1 X154.617 Y109.69 E.02891
G1 X154.617 Y110.223
G1 X155.283 Y110.889 E.02891
G1 X155.283 Y111.422
G1 X154.617 Y110.757 E.02891
G1 X154.617 Y111.29
G1 X155.283 Y111.955 E.02891
G1 X155.283 Y112.488
G1 X154.617 Y111.823 E.02891
G1 X154.617 Y112.357
G1 X155.283 Y113.022 E.02891
G1 X155.283 Y113.555
G1 X154.617 Y112.89 E.02891
G1 X154.617 Y113.423
G1 X155.283 Y114.088 E.02891
G1 X155.283 Y114.622
G1 X154.617 Y113.956 E.02891
G1 X154.617 Y114.49
G1 X155.283 Y115.155 E.02891
G1 X155.283 Y115.688
G1 X154.617 Y115.023 E.02891
G1 X154.617 Y115.556
G1 X155.283 Y116.221 E.02891
G1 X155.283 Y116.755
G1 X154.617 Y116.089 E.02891
G1 X154.617 Y116.623
G1 X155.283 Y117.288 E.02891
G1 X155.283 Y117.821
G1 X154.617 Y117.156 E.02891
G1 X154.617 Y117.689
G1 X155.283 Y118.354 E.02891
G1 X155.283 Y118.888
G1 X154.617 Y118.222 E.02891
G1 X154.617 Y118.756
G1 X155.283 Y119.421 E.02891
G1 X155.283 Y119.954
G1 X154.617 Y119.289 E.02891
G1 X154.617 Y119.822
G1 X155.283 Y120.487 E.02891
G1 X155.283 Y121.021
G1 X154.617 Y120.355 E.02891
G1 X154.617 Y120.889
G1 X155.283 Y121.554 E.02891
G1 X155.283 Y122.087
G1 X154.617 Y121.422 E.02891
G1 X154.617 Y121.955
G1 X155.283 Y122.62 E.02891
G1 X155.283 Y123.154
G1 X154.617 Y122.488 E.02891
G1 X154.617 Y123.022
G1 X155.283 Y123.687 E.02891
G1 X155.283 Y124.22
G1 X154.617 Y123.555 E.02891
G1 X154.617 Y124.088
G1 X155.283 Y124.753 E.02891
G1 X155.283 Y125.287
G1 X154.617 Y124.621 E.02891
G1 X154.617 Y125.155
G1 X155.283 Y125.82 E.02891
G1 X155.283 Y126.353
G1 X154.617 Y125.688 E.02891
G1 X154.617 Y126.221
G1 X155.283 Y126.886 E.02891
G1 X155.283 Y127.42
G1 X154.617 Y126.754 E.02891
G1 X154.617 Y127.288
G1 X155.283 Y127.953 E.02891
G1 X155.283 Y128.486
G1 X154.617 Y127.821 E.02891
G1 X154.617 Y128.354
G1 X155.283 Y129.019 E.02891
G1 X155.283 Y129.553
G1 X154.617 Y128.887 E.02891
G1 X154.617 Y129.421
G1 X155.283 Y130.086 E.02891
G1 X155.283 Y130.619
G1 X154.617 Y129.954 E.02891
G1 X154.617 Y130.487
G1 X155.283 Y131.153 E.02891
G1 X155.283 Y131.686
G1 X154.617 Y131.021 E.02891
G1 X154.617 Y131.554
G1 X155.283 Y132.219 E.02891
G1 X155.283 Y132.752
G1 X154.617 Y132.087 E.02891
G1 X154.617 Y132.62
G1 X155.283 Y133.286 E.02891
G1 X155.283 Y133.819
G1 X154.617 Y133.154 E.02891
G1 X154.617 Y133.687
G1 X155.283 Y134.352 E.02891
G1 X155.283 Y134.885
G1 X154.617 Y134.22 E.02891
G1 X154.617 Y134.753
G1 X155.283 Y135.419 E.02891
G1 X155.283 Y135.952
G1 X154.617 Y135.287 E.02891
G1 X154.617 Y135.82
G1 X155.283 Y136.485 E.02891
G1 X155.283 Y137.018
G1 X154.617 Y136.353 E.02891
G1 X154.617 Y136.886
G1 X155.283 Y137.552 E.02891
G1 X155.283 Y138.085
G1 X154.617 Y137.42 E.02891
G1 X154.617 Y137.953
G1 X155.283 Y138.618 E.02891
G1 X155.283 Y139.151
G1 X154.617 Y138.486 E.02891
G1 X154.617 Y139.019
G1 X155.283 Y139.685 E.02891
G1 X155.283 Y140.218
G1 X154.617 Y139.553 E.02891
G1 X154.617 Y140.086
G1 X155.283 Y140.751 E.02891
G1 X155.283 Y141.284
G1 X154.617 Y140.619 E.02891
G1 X154.617 Y141.152
G1 X155.283 Y141.818 E.02891
G1 X155.283 Y142.351
G1 X154.617 Y141.686 E.02891
G1 X154.617 Y142.219
G1 X155.283 Y142.884 E.02891
G1 X155.283 Y143.417
G1 X154.617 Y142.752 E.02891
G1 X154.617 Y143.285
G1 X155.283 Y143.951 E.02891
G1 X155.283 Y144.484
G1 X154.617 Y143.819 E.02891
G1 X154.617 Y144.352
G1 X155.283 Y145.017 E.02891
G1 X155.283 Y145.55
G1 X154.617 Y144.885 E.02891
G1 X154.617 Y145.418
G1 X155.283 Y146.084 E.02891
G1 X155.283 Y146.617
G1 X154.617 Y145.952 E.02891
G1 X154.617 Y146.485
G1 X155.283 Y147.15 E.02891
G1 X155.283 Y147.683
G1 X154.617 Y147.018 E.02891
G1 X154.617 Y147.551
G1 X155.283 Y148.217 E.02891
G1 X155.283 Y148.75
G1 X154.617 Y148.085 E.02891
G1 X154.617 Y148.618
G1 X155.283 Y149.283 E.02891
G1 X155.283 Y149.817
G1 X154.617 Y149.151 E.02891
G1 X154.617 Y149.685
G1 X155.283 Y150.35 E.02891
G1 X155.283 Y150.883
G1 X154.617 Y150.218 E.02891
G1 X154.617 Y150.751
G1 X155.283 Y151.416 E.02891
G1 X155.283 Y151.95
G1 X154.617 Y151.284 E.02891
G1 X154.617 Y151.818
G1 X155.283 Y152.483 E.02891
G1 X155.283 Y153.016
G1 X154.617 Y152.351 E.02891
G1 X154.617 Y152.884
G1 X155.283 Y153.549 E.02891
G1 X155.283 Y154.083
G1 X154.617 Y153.417 E.02891
G1 X154.617 Y153.951
G1 X155.283 Y154.616 E.02891
G1 X155.283 Y155.149
G1 X154.617 Y154.484 E.02891
G1 X154.617 Y155.017
G1 X155.283 Y155.682 E.02891
G1 X155.283 Y156.216
G1 X154.617 Y155.55 E.02891
G1 X154.617 Y156.084
G1 X155.283 Y156.749 E.02891
G1 X155.283 Y157.282
G1 X154.617 Y156.617 E.02891
G1 X154.617 Y157.15
G1 X155.283 Y157.815 E.02891
G1 X155.283 Y158.349
G1 X154.617 Y157.683 E.02891
G1 X154.617 Y158.217
G1 X155.283 Y158.882 E.02891
G1 X155.283 Y159.415
G1 X154.617 Y158.75 E.02891
G1 X154.617 Y159.283
G1 X155.283 Y159.948 E.02891
G1 X155.183 Y160.382
G1 X154.617 Y159.816 E.02459
; WIPE_START
M204 S10000
G1 X155.183 Y160.382 E-.3041
G1 X155.283 Y159.948 E-.16914
G1 X154.749 Y159.415 E-.28675
; WIPE_END
G1 E-.04 F1800
G1 X154.811 Y151.783 Z5.4 F30000
G1 X155.301 Y91.788 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.10522
G1 F15000
G3 X154.894 Y91.544 I3.041 J-5.544 E.00241
; WIPE_START
G1 X155.301 Y91.788 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X150.766 Y97.927 Z5.4 F30000
G1 X103.129 Y162.41 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X152.871 Y162.41 E1.52846
G1 X152.811 Y162.533 E.00421
G2 X152.528 Y163.49 I3.626 J1.595 E.03075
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
G1 X103.472 Y163.49 E1.50733
G2 X103.155 Y162.464 I-3.505 J.521 E.03313
; WIPE_START
M204 S10000
G1 X105.155 Y162.462 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X112.788 Y162.487 Z5.4 F30000
G1 X152.086 Y162.617 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X152.43 Y162.962 E.01498
G1 X152.218 Y163.283
G1 X151.552 Y162.617 E.02891
G1 X151.019 Y162.617
G1 X151.684 Y163.283 E.02891
G1 X151.151 Y163.283
G1 X150.486 Y162.617 E.02891
G1 X149.953 Y162.617
G1 X150.618 Y163.283 E.02891
G1 X150.085 Y163.283
G1 X149.419 Y162.617 E.02891
G1 X148.886 Y162.617
G1 X149.551 Y163.283 E.02891
G1 X149.018 Y163.283
G1 X148.353 Y162.617 E.02891
G1 X147.82 Y162.617
G1 X148.485 Y163.283 E.02891
G1 X147.952 Y163.283
G1 X147.286 Y162.617 E.02891
G1 X146.753 Y162.617
G1 X147.418 Y163.283 E.02891
G1 X146.885 Y163.283
G1 X146.22 Y162.617 E.02891
G1 X145.687 Y162.617
G1 X146.352 Y163.283 E.02891
G1 X145.819 Y163.283
G1 X145.153 Y162.617 E.02891
G1 X144.62 Y162.617
G1 X145.285 Y163.283 E.02891
G1 X144.752 Y163.283
G1 X144.087 Y162.617 E.02891
G1 X143.554 Y162.617
G1 X144.219 Y163.283 E.02891
G1 X143.686 Y163.283
G1 X143.02 Y162.617 E.02891
G1 X142.487 Y162.617
G1 X143.152 Y163.283 E.02891
G1 X142.619 Y163.283
G1 X141.954 Y162.617 E.02891
G1 X141.421 Y162.617
G1 X142.086 Y163.283 E.02891
G1 X141.553 Y163.283
G1 X140.887 Y162.617 E.02891
G1 X140.354 Y162.617
G1 X141.019 Y163.283 E.02891
G1 X140.486 Y163.283
G1 X139.821 Y162.617 E.02891
G1 X139.288 Y162.617
G1 X139.953 Y163.283 E.02891
G1 X139.42 Y163.283
G1 X138.754 Y162.617 E.02891
G1 X138.221 Y162.617
G1 X138.886 Y163.283 E.02891
G1 X138.353 Y163.283
G1 X137.688 Y162.617 E.02891
G1 X137.155 Y162.617
G1 X137.82 Y163.283 E.02891
G1 X137.287 Y163.283
G1 X136.621 Y162.617 E.02891
G1 X136.088 Y162.617
G1 X136.753 Y163.283 E.02891
G1 X136.22 Y163.283
G1 X135.555 Y162.617 E.02891
G1 X135.022 Y162.617
G1 X135.687 Y163.283 E.02891
G1 X135.154 Y163.283
G1 X134.488 Y162.617 E.02891
G1 X133.955 Y162.617
G1 X134.62 Y163.283 E.02891
G1 X134.087 Y163.283
G1 X133.422 Y162.617 E.02891
G1 X132.888 Y162.617
G1 X133.554 Y163.283 E.02891
G1 X133.02 Y163.283
G1 X132.355 Y162.617 E.02891
G1 X131.822 Y162.617
G1 X132.487 Y163.283 E.02891
G1 X131.954 Y163.283
G1 X131.289 Y162.617 E.02891
G1 X130.755 Y162.617
G1 X131.421 Y163.283 E.02891
G1 X130.887 Y163.283
G1 X130.222 Y162.617 E.02891
G1 X129.689 Y162.617
G1 X130.354 Y163.283 E.02891
G1 X129.821 Y163.283
G1 X129.156 Y162.617 E.02891
G1 X128.622 Y162.617
G1 X129.288 Y163.283 E.02891
G1 X128.754 Y163.283
G1 X128.089 Y162.617 E.02891
G1 X127.556 Y162.617
G1 X128.221 Y163.283 E.02891
G1 X127.688 Y163.283
G1 X127.023 Y162.617 E.02891
G1 X126.489 Y162.617
G1 X127.155 Y163.283 E.02891
G1 X126.621 Y163.283
G1 X125.956 Y162.617 E.02891
G1 X125.423 Y162.617
G1 X126.088 Y163.283 E.02891
G1 X125.555 Y163.283
G1 X124.89 Y162.617 E.02891
G1 X124.356 Y162.617
G1 X125.022 Y163.283 E.02891
G1 X124.488 Y163.283
G1 X123.823 Y162.617 E.02891
G1 X123.29 Y162.617
G1 X123.955 Y163.283 E.02891
G1 X123.422 Y163.283
G1 X122.757 Y162.617 E.02891
G1 X122.223 Y162.617
G1 X122.889 Y163.283 E.02891
G1 X122.355 Y163.283
G1 X121.69 Y162.617 E.02891
G1 X121.157 Y162.617
G1 X121.822 Y163.283 E.02891
G1 X121.289 Y163.283
G1 X120.624 Y162.617 E.02891
G1 X120.09 Y162.617
G1 X120.756 Y163.283 E.02891
G1 X120.222 Y163.283
G1 X119.557 Y162.617 E.02891
G1 X119.024 Y162.617
G1 X119.689 Y163.283 E.02891
G1 X119.156 Y163.283
G1 X118.491 Y162.617 E.02891
G1 X117.957 Y162.617
G1 X118.623 Y163.283 E.02891
G1 X118.089 Y163.283
G1 X117.424 Y162.617 E.02891
G1 X116.891 Y162.617
G1 X117.556 Y163.283 E.02891
G1 X117.023 Y163.283
G1 X116.358 Y162.617 E.02891
G1 X115.824 Y162.617
G1 X116.489 Y163.283 E.02891
G1 X115.956 Y163.283
G1 X115.291 Y162.617 E.02891
G1 X114.758 Y162.617
G1 X115.423 Y163.283 E.02891
G1 X114.89 Y163.283
G1 X114.224 Y162.617 E.02891
G1 X113.691 Y162.617
G1 X114.356 Y163.283 E.02891
G1 X113.823 Y163.283
G1 X113.158 Y162.617 E.02891
G1 X112.625 Y162.617
G1 X113.29 Y163.283 E.02891
G1 X112.757 Y163.283
G1 X112.091 Y162.617 E.02891
G1 X111.558 Y162.617
G1 X112.223 Y163.283 E.02891
G1 X111.69 Y163.283
G1 X111.025 Y162.617 E.02891
G1 X110.492 Y162.617
G1 X111.157 Y163.283 E.02891
G1 X110.624 Y163.283
G1 X109.958 Y162.617 E.02891
G1 X109.425 Y162.617
G1 X110.09 Y163.283 E.02891
G1 X109.557 Y163.283
G1 X108.892 Y162.617 E.02891
G1 X108.359 Y162.617
G1 X109.024 Y163.283 E.02891
G1 X108.491 Y163.283
G1 X107.825 Y162.617 E.02891
G1 X107.292 Y162.617
G1 X107.957 Y163.283 E.02891
G1 X107.424 Y163.283
G1 X106.759 Y162.617 E.02891
G1 X106.226 Y162.617
G1 X106.891 Y163.283 E.02891
G1 X106.358 Y163.283
G1 X105.692 Y162.617 E.02891
G1 X105.159 Y162.617
G1 X105.824 Y163.283 E.02891
G1 X105.291 Y163.283
G1 X104.626 Y162.617 E.02891
G1 X104.093 Y162.617
G1 X104.758 Y163.283 E.02891
G1 X104.225 Y163.283
G1 X103.559 Y162.617 E.02891
M204 S10000
G1 X103.786 Y163.301 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.106416
G1 F15000
G2 X103.546 Y162.896 I-6.91 J3.81 E.00244
; WIPE_START
G1 X103.786 Y163.301 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X101.59 Y160.871 Z5.4 F30000
G1 Z5
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G2 X100.51 Y160.528 I-1.602 J3.163 E.03498
G1 X100.51 Y91.472 E2.12188
G2 X101.59 Y91.129 I-.522 J-3.507 E.03498
G1 X101.59 Y160.811 E2.14116
; WIPE_START
M204 S10000
G1 X101.31 Y160.744 E-.1093
G1 X100.988 Y160.632 E-.12964
G1 X100.51 Y160.528 E-.18597
G1 X100.51 Y159.646 E-.3351
; WIPE_END
G1 E-.04 F1800
G1 X100.609 Y152.014 Z5.4 F30000
G1 X101.383 Y92.184 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X100.817 Y91.618 E.02459
G1 X100.717 Y92.052
G1 X101.383 Y92.717 E.02891
G1 X101.383 Y93.25
G1 X100.717 Y92.585 E.02891
G1 X100.717 Y93.118
G1 X101.383 Y93.783 E.02891
G1 X101.383 Y94.317
G1 X100.717 Y93.651 E.02891
G1 X100.717 Y94.185
G1 X101.383 Y94.85 E.02891
M73 P98 R0
G1 X101.383 Y95.383
G1 X100.717 Y94.718 E.02891
G1 X100.717 Y95.251
G1 X101.383 Y95.916 E.02891
G1 X101.383 Y96.45
G1 X100.717 Y95.785 E.02891
G1 X100.717 Y96.318
G1 X101.383 Y96.983 E.02891
G1 X101.383 Y97.516
G1 X100.717 Y96.851 E.02891
G1 X100.717 Y97.384
G1 X101.383 Y98.05 E.02891
G1 X101.383 Y98.583
G1 X100.717 Y97.918 E.02891
G1 X100.717 Y98.451
G1 X101.383 Y99.116 E.02891
G1 X101.383 Y99.649
G1 X100.717 Y98.984 E.02891
G1 X100.717 Y99.517
G1 X101.383 Y100.183 E.02891
G1 X101.383 Y100.716
G1 X100.717 Y100.051 E.02891
G1 X100.717 Y100.584
G1 X101.383 Y101.249 E.02891
G1 X101.383 Y101.782
G1 X100.717 Y101.117 E.02891
G1 X100.717 Y101.65
G1 X101.383 Y102.316 E.02891
G1 X101.383 Y102.849
G1 X100.717 Y102.184 E.02891
G1 X100.717 Y102.717
G1 X101.383 Y103.382 E.02891
G1 X101.383 Y103.915
G1 X100.717 Y103.25 E.02891
G1 X100.717 Y103.783
G1 X101.383 Y104.449 E.02891
G1 X101.383 Y104.982
G1 X100.717 Y104.317 E.02891
G1 X100.717 Y104.85
G1 X101.383 Y105.515 E.02891
G1 X101.383 Y106.048
G1 X100.717 Y105.383 E.02891
G1 X100.717 Y105.916
G1 X101.383 Y106.582 E.02891
G1 X101.383 Y107.115
G1 X100.717 Y106.45 E.02891
G1 X100.717 Y106.983
G1 X101.383 Y107.648 E.02891
G1 X101.383 Y108.181
G1 X100.717 Y107.516 E.02891
G1 X100.717 Y108.049
G1 X101.383 Y108.715 E.02891
G1 X101.383 Y109.248
G1 X100.717 Y108.583 E.02891
G1 X100.717 Y109.116
G1 X101.383 Y109.781 E.02891
G1 X101.383 Y110.314
G1 X100.717 Y109.649 E.02891
G1 X100.717 Y110.182
G1 X101.383 Y110.848 E.02891
G1 X101.383 Y111.381
G1 X100.717 Y110.716 E.02891
G1 X100.717 Y111.249
G1 X101.383 Y111.914 E.02891
G1 X101.383 Y112.447
G1 X100.717 Y111.782 E.02891
G1 X100.717 Y112.315
G1 X101.383 Y112.981 E.02891
G1 X101.383 Y113.514
G1 X100.717 Y112.849 E.02891
G1 X100.717 Y113.382
G1 X101.383 Y114.047 E.02891
G1 X101.383 Y114.581
G1 X100.717 Y113.915 E.02891
G1 X100.717 Y114.449
G1 X101.383 Y115.114 E.02891
G1 X101.383 Y115.647
G1 X100.717 Y114.982 E.02891
G1 X100.717 Y115.515
G1 X101.383 Y116.18 E.02891
G1 X101.383 Y116.714
G1 X100.717 Y116.048 E.02891
G1 X100.717 Y116.582
G1 X101.383 Y117.247 E.02891
G1 X101.383 Y117.78
G1 X100.717 Y117.115 E.02891
G1 X100.717 Y117.648
G1 X101.383 Y118.313 E.02891
G1 X101.383 Y118.847
G1 X100.717 Y118.181 E.02891
G1 X100.717 Y118.715
G1 X101.383 Y119.38 E.02891
G1 X101.383 Y119.913
G1 X100.717 Y119.248 E.02891
G1 X100.717 Y119.781
G1 X101.383 Y120.446 E.02891
G1 X101.383 Y120.98
G1 X100.717 Y120.314 E.02891
G1 X100.717 Y120.848
G1 X101.383 Y121.513 E.02891
G1 X101.383 Y122.046
G1 X100.717 Y121.381 E.02891
G1 X100.717 Y121.914
G1 X101.383 Y122.579 E.02891
G1 X101.383 Y123.113
G1 X100.717 Y122.447 E.02891
G1 X100.717 Y122.981
G1 X101.383 Y123.646 E.02891
G1 X101.383 Y124.179
G1 X100.717 Y123.514 E.02891
G1 X100.717 Y124.047
G1 X101.383 Y124.712 E.02891
G1 X101.383 Y125.246
G1 X100.717 Y124.58 E.02891
G1 X100.717 Y125.114
G1 X101.383 Y125.779 E.02891
G1 X101.383 Y126.312
G1 X100.717 Y125.647 E.02891
G1 X100.717 Y126.18
G1 X101.383 Y126.845 E.02891
G1 X101.383 Y127.379
G1 X100.717 Y126.713 E.02891
G1 X100.717 Y127.247
G1 X101.383 Y127.912 E.02891
G1 X101.383 Y128.445
G1 X100.717 Y127.78 E.02891
G1 X100.717 Y128.313
G1 X101.383 Y128.978 E.02891
G1 X101.383 Y129.512
G1 X100.717 Y128.846 E.02891
G1 X100.717 Y129.38
G1 X101.383 Y130.045 E.02891
G1 X101.383 Y130.578
G1 X100.717 Y129.913 E.02891
G1 X100.717 Y130.446
G1 X101.383 Y131.112 E.02891
G1 X101.383 Y131.645
G1 X100.717 Y130.98 E.02891
G1 X100.717 Y131.513
G1 X101.383 Y132.178 E.02891
G1 X101.383 Y132.711
G1 X100.717 Y132.046 E.02891
G1 X100.717 Y132.579
G1 X101.383 Y133.245 E.02891
G1 X101.383 Y133.778
G1 X100.717 Y133.113 E.02891
G1 X100.717 Y133.646
G1 X101.383 Y134.311 E.02891
G1 X101.383 Y134.844
G1 X100.717 Y134.179 E.02891
G1 X100.717 Y134.712
G1 X101.383 Y135.378 E.02891
G1 X101.383 Y135.911
G1 X100.717 Y135.246 E.02891
G1 X100.717 Y135.779
G1 X101.383 Y136.444 E.02891
G1 X101.383 Y136.977
G1 X100.717 Y136.312 E.02891
G1 X100.717 Y136.845
G1 X101.383 Y137.511 E.02891
G1 X101.383 Y138.044
G1 X100.717 Y137.379 E.02891
G1 X100.717 Y137.912
G1 X101.383 Y138.577 E.02891
G1 X101.383 Y139.11
G1 X100.717 Y138.445 E.02891
G1 X100.717 Y138.978
G1 X101.383 Y139.644 E.02891
G1 X101.383 Y140.177
G1 X100.717 Y139.512 E.02891
G1 X100.717 Y140.045
G1 X101.383 Y140.71 E.02891
G1 X101.383 Y141.243
G1 X100.717 Y140.578 E.02891
G1 X100.717 Y141.111
G1 X101.383 Y141.777 E.02891
G1 X101.383 Y142.31
G1 X100.717 Y141.645 E.02891
G1 X100.717 Y142.178
G1 X101.383 Y142.843 E.02891
G1 X101.383 Y143.376
G1 X100.717 Y142.711 E.02891
G1 X100.717 Y143.244
G1 X101.383 Y143.91 E.02891
G1 X101.383 Y144.443
G1 X100.717 Y143.778 E.02891
G1 X100.717 Y144.311
G1 X101.383 Y144.976 E.02891
G1 X101.383 Y145.509
G1 X100.717 Y144.844 E.02891
G1 X100.717 Y145.377
G1 X101.383 Y146.043 E.02891
G1 X101.383 Y146.576
G1 X100.717 Y145.911 E.02891
G1 X100.717 Y146.444
G1 X101.383 Y147.109 E.02891
G1 X101.383 Y147.642
G1 X100.717 Y146.977 E.02891
G1 X100.717 Y147.51
G1 X101.383 Y148.176 E.02891
G1 X101.383 Y148.709
G1 X100.717 Y148.044 E.02891
G1 X100.717 Y148.577
G1 X101.383 Y149.242 E.02891
G1 X101.383 Y149.776
G1 X100.717 Y149.11 E.02891
G1 X100.717 Y149.644
G1 X101.383 Y150.309 E.02891
G1 X101.383 Y150.842
G1 X100.717 Y150.177 E.02891
G1 X100.717 Y150.71
G1 X101.383 Y151.375 E.02891
G1 X101.383 Y151.909
G1 X100.717 Y151.243 E.02891
G1 X100.717 Y151.777
G1 X101.383 Y152.442 E.02891
G1 X101.383 Y152.975
G1 X100.717 Y152.31 E.02891
G1 X100.717 Y152.843
G1 X101.383 Y153.508 E.02891
G1 X101.383 Y154.042
G1 X100.717 Y153.376 E.02891
G1 X100.717 Y153.91
G1 X101.383 Y154.575 E.02891
G1 X101.383 Y155.108
G1 X100.717 Y154.443 E.02891
G1 X100.717 Y154.976
G1 X101.383 Y155.641 E.02891
G1 X101.383 Y156.175
G1 X100.717 Y155.509 E.02891
G1 X100.717 Y156.043
G1 X101.383 Y156.708 E.02891
G1 X101.383 Y157.241
G1 X100.717 Y156.576 E.02891
G1 X100.717 Y157.109
G1 X101.383 Y157.774 E.02891
G1 X101.383 Y158.308
G1 X100.717 Y157.642 E.02891
G1 X100.717 Y158.176
G1 X101.383 Y158.841 E.02891
G1 X101.383 Y159.374
G1 X100.717 Y158.709 E.02891
G1 X100.717 Y159.242
G1 X101.383 Y159.907 E.02891
G1 X101.383 Y160.441
G1 X100.717 Y159.775 E.02891
M204 S10000
G1 X101.104 Y160.454 F30000
; FEATURE: Gap infill
; LINE_WIDTH: 0.106512
G1 F15000
G2 X100.699 Y160.215 I-4.027 J6.365 E.00244
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F15000
G1 X101.104 Y160.454 E-.76
; WIPE_END
G1 E-.04 F1800
G17
G3 Z5.4 I1.217 J0 P1  F30000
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
G1 Z5.5 F900 ; lower z a little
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

    G1 Z105 F600
    G1 Z103

M400 P100
M17 R ; restore z current

M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0

M17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power
M73 P100 R0
; EXECUTABLE_BLOCK_END

