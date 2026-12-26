; HEADER_BLOCK_START
; BambuStudio 02.08.02.61
; model printing time: 13m 52s; total estimated time: 20m 7s
; total layer number: 150
; total filament length [mm] : 1456.62
; total filament volume [cm^3] : 3503.57
; total filament weight [g] : 4.41
; filament_density: 1.26
; filament_diameter: 1.75
; max_z_height: 30.00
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
M73 P0 R20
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
M73 P2 R19
G1 E50 F200
M400
M104 S220
G92 E0
M73 P24 R15
G1 E50 F200
M400
M106 P1 S255
G92 E0
G1 E5 F300
M109 S200 ; drop nozzle temp, make filament shink a bit
G92 E0
M73 P25 R14
G1 E-0.5 F300

M73 P26 R14
G1 X70 F9000
M73 P27 R14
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
    G29 A X108 Y115.5 I40 J25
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
M73 P28 R14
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
; layer num/total_layer_count: 1/150
; update layer progress
M73 L1
M991 S0 P0 ;notify layer change
M106 S0
M106 P2 S0
; OBJECT_ID: 15
G1 X136.673 Y123.473 F30000
M204 S6000
G1 Z.4
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.5
G1 F3000
M204 S500
G1 X136.815 Y123.399 E.00595
G3 X137.644 Y123.164 I1.185 J2.599 E.03224
G1 X137.929 Y123.143 E.01062
G3 X136.571 Y123.525 I.071 J2.855 E.61538
G1 X136.62 Y123.5 E.00203
M204 S6000
M73 P29 R14
G1 X136.881 Y123.879 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X137.008 Y123.814 E.00531
G3 X137.701 Y123.618 I.992 J2.184 E.02693
G1 X137.94 Y123.6 E.00892
G3 X136.8 Y123.921 I.06 J2.398 E.51685
G1 X136.828 Y123.907 E.00117
; WIPE_START
G1 X137.008 Y123.814 E-.07698
G1 X137.24 Y123.723 E-.09481
G1 X137.701 Y123.618 E-.17962
G1 X137.94 Y123.6 E-.09099
G1 X138.417 Y123.636 E-.18162
G1 X138.761 Y123.733 E-.13597
; WIPE_END
M73 P30 R14
G1 E-.04 F1800
M204 S6000
G1 X142.7 Y130.27 Z.6 F30000
G1 X147.143 Y137.643 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3000
M204 S500
G1 X108.857 Y137.643 E1.426
G1 X108.857 Y114.357 E.86731
G1 X147.143 Y114.357 E1.426
G1 X147.143 Y137.583 E.86508
M204 S6000
G1 X147.6 Y138.1 F30000
; FEATURE: Outer wall
G1 F3000
M204 S500
G1 X108.4 Y138.1 E1.46005
G1 X108.4 Y113.9 E.90136
G1 X147.6 Y113.9 E1.46005
G1 X147.6 Y138.04 E.89912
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
G1 X145.6 Y138.043 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
M73 P30 R13
G1 X146.059 Y130.424 Z.6 F30000
G1 X146.96 Y115.467 Z.6
G1 Z.2
G1 E.8 F1800
; FEATURE: Bottom surface
; LINE_WIDTH: 0.50127
G1 F6300
M204 S500
G1 X146.239 Y114.746 E.03808
G1 X145.591 Y114.746 E.02421
G1 X146.754 Y115.909 E.06146
G1 X146.754 Y116.557 E.02421
G1 X144.943 Y114.746 E.0957
M73 P31 R13
G1 X144.295 Y114.746 E.02421
G1 X146.754 Y117.205 E.12993
G1 X146.754 Y117.854 E.02421
G1 X143.646 Y114.746 E.16417
G1 X142.998 Y114.746 E.02421
G1 X146.754 Y118.502 E.19841
G1 X146.754 Y119.15 E.02421
G1 X142.35 Y114.746 E.23265
G1 X141.702 Y114.746 E.02421
G1 X146.754 Y119.798 E.26689
G1 X146.754 Y120.447 E.02421
G1 X141.053 Y114.746 E.30113
G1 X140.405 Y114.746 E.02421
G1 X146.754 Y121.095 E.33536
G1 X146.754 Y121.743 E.02421
G1 X139.757 Y114.746 E.3696
G1 X139.109 Y114.746 E.02421
G1 X146.754 Y122.391 E.40384
G1 X146.754 Y123.039 E.02421
G1 X138.461 Y114.746 E.43808
G1 X137.812 Y114.746 E.02421
G1 X146.754 Y123.688 E.47232
G1 X146.754 Y124.336 E.02421
G1 X137.164 Y114.746 E.50656
G1 X136.516 Y114.746 E.02421
G1 X146.754 Y124.984 E.5408
G1 X146.754 Y125.632 E.02421
G1 X135.868 Y114.746 E.57503
G1 X135.22 Y114.746 E.02421
G1 X146.754 Y126.28 E.60927
G1 X146.754 Y126.929 E.02421
G1 X134.571 Y114.746 E.64351
G1 X133.923 Y114.746 E.02421
G1 X146.754 Y127.577 E.67775
G1 X146.754 Y128.225 E.02421
G1 X133.275 Y114.746 E.71199
G1 X132.627 Y114.746 E.02421
G1 X146.754 Y128.873 E.74623
G1 X146.754 Y129.521 E.02421
G1 X131.979 Y114.746 E.78046
G1 X131.33 Y114.746 E.02421
G1 X146.754 Y130.17 E.8147
G1 X146.754 Y130.818 E.02421
G1 X141.15 Y125.213 E.29605
G3 X141.243 Y125.955 I-3.4 J.805 E.02798
G1 X146.754 Y131.466 E.29111
G1 X146.754 Y132.114 E.02421
G1 X141.196 Y126.556 E.29358
G3 X141.063 Y127.071 I-2.647 J-.408 E.01991
G1 X146.754 Y132.762 E.3006
G1 X146.754 Y133.411 E.02421
G1 X140.865 Y127.521 E.3111
G3 X140.616 Y127.92 I-2.118 J-1.042 E.01761
G1 X146.754 Y134.059 E.32424
G1 X146.754 Y134.707 E.02421
G1 X140.317 Y128.27 E.34001
G3 X139.973 Y128.574 I-1.697 J-1.571 E.01718
G1 X146.754 Y135.355 E.35817
G1 X146.754 Y136.003 E.02421
G1 X139.584 Y128.833 E.37877
G3 X139.139 Y129.037 I-1.242 J-2.118 E.01829
G1 X146.754 Y136.652 E.40222
G1 X146.754 Y137.254 E.02251
G1 X146.709 Y137.254 E.0017
G1 X138.636 Y129.181 E.42644
G3 X138.052 Y129.245 I-.724 J-3.892 E.02196
G1 X146.061 Y137.254 E.42304
G1 X145.413 Y137.254 E.02421
G1 X137.04 Y128.882 E.44225
; WIPE_START
G1 X138.454 Y130.296 E-.76
; WIPE_END
G1 E-.04 F1800
M204 S6000
G1 X139.103 Y123.166 Z.6 F30000
G1 Z.2
G1 E.8 F1800
G1 F6300
M204 S500
G1 X130.682 Y114.746 E.44479
G1 X130.034 Y114.746 E.02421
G1 X138.045 Y122.757 E.42317
G2 X137.445 Y122.805 I-.042 J3.27 E.02253
G1 X129.386 Y114.746 E.42569
G1 X128.738 Y114.746 E.02421
G1 X136.929 Y122.937 E.4327
M73 P32 R13
G2 X136.479 Y123.135 I.765 J2.353 E.0184
G1 X128.089 Y114.746 E.44315
G1 X127.441 Y114.746 E.02421
G1 X136.079 Y123.384 E.45627
G2 X135.733 Y123.686 I1.007 J1.501 E.0172
G1 X126.793 Y114.746 E.47224
G1 X126.145 Y114.746 E.02421
G1 X135.426 Y124.027 E.49024
G2 X135.167 Y124.416 I1.809 J1.484 E.01749
G1 X125.497 Y114.746 E.51081
G1 X124.848 Y114.746 E.02421
G1 X134.963 Y124.861 E.53428
G2 X134.816 Y125.362 I4.264 J1.523 E.01952
G1 X124.2 Y114.746 E.56076
G1 X123.552 Y114.746 E.02421
G1 X134.755 Y125.949 E.59177
G2 X134.823 Y126.664 I2.329 J.142 E.02694
G1 X122.904 Y114.746 E.62956
G1 X122.256 Y114.746 E.02421
G1 X144.764 Y137.254 E1.18893
G1 X144.116 Y137.254 E.02421
G1 X121.607 Y114.746 E1.18893
G1 X120.959 Y114.746 E.02421
G1 X143.468 Y137.254 E1.18893
G1 X142.82 Y137.254 E.02421
G1 X120.311 Y114.746 E1.18893
G1 X119.663 Y114.746 E.02421
G1 X142.172 Y137.254 E1.18893
G1 X141.523 Y137.254 E.02421
G1 X119.015 Y114.746 E1.18893
G1 X118.366 Y114.746 E.02421
G1 X140.875 Y137.254 E1.18893
G1 X140.227 Y137.254 E.02421
G1 X117.718 Y114.746 E1.18893
G1 X117.07 Y114.746 E.02421
G1 X139.579 Y137.254 E1.18893
G1 X138.931 Y137.254 E.02421
G1 X116.422 Y114.746 E1.18893
G1 X115.774 Y114.746 E.02421
G1 X138.282 Y137.254 E1.18893
G1 X137.634 Y137.254 E.02421
G1 X115.125 Y114.746 E1.18893
G1 X114.477 Y114.746 E.02421
G1 X136.986 Y137.254 E1.18893
G1 X136.338 Y137.254 E.02421
G1 X113.829 Y114.746 E1.18893
G1 X113.181 Y114.746 E.02421
G1 X135.69 Y137.254 E1.18893
G1 X135.041 Y137.254 E.02421
G1 X112.532 Y114.746 E1.18893
G1 X111.884 Y114.746 E.02421
G1 X134.393 Y137.254 E1.18893
G1 X133.745 Y137.254 E.02421
G1 X111.236 Y114.746 E1.18893
G1 X110.588 Y114.746 E.02421
G1 X133.097 Y137.254 E1.18893
G1 X132.449 Y137.254 E.02421
G1 X109.94 Y114.746 E1.18893
G1 X109.291 Y114.746 E.02421
G1 X131.8 Y137.254 E1.18893
G1 X131.152 Y137.254 E.02421
G1 X109.246 Y115.348 E1.15711
G1 X109.246 Y115.996 E.02421
G1 X130.504 Y137.254 E1.12287
G1 X129.856 Y137.254 E.02421
G1 X109.246 Y116.644 E1.08864
G1 X109.246 Y117.293 E.02421
G1 X129.207 Y137.254 E1.0544
G1 X128.559 Y137.254 E.02421
G1 X109.246 Y117.941 E1.02016
G1 X109.246 Y118.589 E.02421
G1 X127.911 Y137.254 E.98592
G1 X127.263 Y137.254 E.02421
G1 X109.246 Y119.237 E.95168
G1 X109.246 Y119.885 E.02421
G1 X126.615 Y137.254 E.91744
M73 P33 R13
G1 X125.966 Y137.254 E.02421
G1 X109.246 Y120.534 E.8832
G1 X109.246 Y121.182 E.02421
G1 X125.318 Y137.254 E.84897
G1 X124.67 Y137.254 E.02421
G1 X109.246 Y121.83 E.81473
G1 X109.246 Y122.478 E.02421
G1 X124.022 Y137.254 E.78049
G1 X123.374 Y137.254 E.02421
G1 X109.246 Y123.126 E.74625
G1 X109.246 Y123.775 E.02421
G1 X122.725 Y137.254 E.71201
G1 X122.077 Y137.254 E.02421
G1 X109.246 Y124.423 E.67777
G1 X109.246 Y125.071 E.02421
G1 X121.429 Y137.254 E.64354
G1 X120.781 Y137.254 E.02421
G1 X109.246 Y125.719 E.6093
G1 X109.246 Y126.367 E.02421
G1 X120.133 Y137.254 E.57506
G1 X119.484 Y137.254 E.02421
G1 X109.246 Y127.016 E.54082
G1 X109.246 Y127.664 E.02421
G1 X118.836 Y137.254 E.50658
G1 X118.188 Y137.254 E.02421
G1 X109.246 Y128.312 E.47234
G1 X109.246 Y128.96 E.02421
G1 X117.54 Y137.254 E.4381
G1 X116.892 Y137.254 E.02421
G1 X109.246 Y129.608 E.40387
G1 X109.246 Y130.257 E.02421
G1 X116.243 Y137.254 E.36963
G1 X115.595 Y137.254 E.02421
G1 X109.246 Y130.905 E.33539
G1 X109.246 Y131.553 E.02421
G1 X114.947 Y137.254 E.30115
G1 X114.299 Y137.254 E.02421
G1 X109.246 Y132.201 E.26691
G1 X109.246 Y132.849 E.02421
G1 X113.651 Y137.254 E.23267
G1 X113.002 Y137.254 E.02421
G1 X109.246 Y133.498 E.19844
G1 X109.246 Y134.146 E.02421
G1 X112.354 Y137.254 E.1642
G1 X111.706 Y137.254 E.02421
G1 X109.246 Y134.794 E.12996
G1 X109.246 Y135.442 E.02421
G1 X111.058 Y137.254 E.09572
M73 P34 R13
G1 X110.41 Y137.254 E.02421
G1 X109.246 Y136.09 E.06148
G1 X109.246 Y136.739 E.02421
G1 X109.967 Y137.46 E.03811
; CHANGE_LAYER
; Z_HEIGHT: 0.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F6300
G1 X109.246 Y136.739 E-.38771
G1 X109.246 Y136.09 E-.24632
G1 X109.48 Y136.325 E-.12598
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 2/150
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
G3 Z.6 I.511 J1.105 P1  F30000
G1 X136.781 Y123.703 Z.6
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X136.93 Y123.627 E.00553
G3 X137.676 Y123.417 I1.07 J2.371 E.02582
G1 X137.935 Y123.398 E.00861
G3 X136.699 Y123.746 I.065 J2.6 E.4991
G1 X136.728 Y123.731 E.00109
M204 S250
G1 X136.96 Y124.057 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X137.296 Y123.905 E.01134
G3 X137.725 Y123.807 I.704 J2.094 E.01354
G1 X137.945 Y123.79 E.00677
G3 X136.895 Y124.086 I.055 J2.208 E.39259
G1 X136.905 Y124.081 E.00034
; WIPE_START
M204 S10000
G1 X137.296 Y123.905 E-.16304
G1 X137.725 Y123.807 E-.16716
G1 X137.945 Y123.79 E-.08377
G1 X138.384 Y123.823 E-.16725
G1 X138.808 Y123.943 E-.1673
G1 X138.835 Y123.956 E-.01148
; WIPE_END
G1 E-.04 F1800
G1 X142.829 Y130.46 Z.8 F30000
G1 X147.398 Y137.898 Z.8
G1 Z.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.47 Y137.734 Z.8 F30000
G1 Z.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42093
G1 F15000
G1 X147.065 Y137.14 E.0259
G1 X147.065 Y136.605 E.01647
G1 X146.105 Y137.565 E.0418
G1 X145.571 Y137.565 E.01647
G1 X147.065 Y136.071 E.06508
G1 X147.065 Y135.536 E.01647
G1 X145.036 Y137.565 E.08837
G1 X144.501 Y137.565 E.01647
G1 X147.065 Y135.001 E.11166
G1 X147.065 Y134.467 E.01647
G1 X143.967 Y137.565 E.13495
G1 X143.432 Y137.565 E.01647
G1 X147.065 Y133.932 E.15823
G1 X147.065 Y133.398 E.01647
G1 X142.898 Y137.565 E.18152
G1 X142.363 Y137.565 E.01647
G1 X147.065 Y132.863 E.20481
G1 X147.065 Y132.329 E.01647
G1 X141.829 Y137.565 E.2281
G1 X141.294 Y137.565 E.01647
G1 X147.065 Y131.794 E.25139
G1 X147.065 Y131.259 E.01647
G1 X140.759 Y137.565 E.27467
G1 X140.225 Y137.565 E.01647
G1 X147.065 Y130.725 E.29796
G1 X147.065 Y130.19 E.01647
G1 X139.69 Y137.565 E.32125
G1 X139.156 Y137.565 E.01647
G1 X147.065 Y129.656 E.34454
G1 X147.065 Y129.121 E.01647
G1 X138.621 Y137.565 E.36782
G1 X138.086 Y137.565 E.01647
G1 X147.065 Y128.586 E.39111
G1 X147.065 Y128.052 E.01647
G1 X137.552 Y137.565 E.4144
G1 X137.017 Y137.565 E.01647
G1 X147.065 Y127.517 E.43769
G1 X147.065 Y126.983 E.01647
G1 X136.483 Y137.565 E.46098
G1 X135.948 Y137.565 E.01647
G1 X147.065 Y126.448 E.48426
G1 X147.065 Y125.913 E.01647
G1 X135.413 Y137.565 E.50755
G1 X134.879 Y137.565 E.01647
G1 X147.065 Y125.379 E.53084
G1 X147.065 Y124.844 E.01647
G1 X134.344 Y137.565 E.55413
G1 X133.81 Y137.565 E.01647
G1 X147.065 Y124.31 E.57741
G1 X147.065 Y123.775 E.01647
G1 X133.275 Y137.565 E.6007
G1 X132.741 Y137.565 E.01647
G1 X147.065 Y123.241 E.62399
G1 X147.065 Y122.706 E.01647
G1 X132.206 Y137.565 E.64728
G1 X131.671 Y137.565 E.01647
G1 X147.065 Y122.171 E.67056
G1 X147.065 Y121.637 E.01647
G1 X131.137 Y137.565 E.69385
G1 X130.602 Y137.565 E.01647
G1 X147.065 Y121.102 E.71714
G1 X147.065 Y120.568 E.01647
G1 X140.818 Y126.814 E.27212
G2 X140.928 Y126.17 I-3.831 J-.986 E.02017
G1 X147.065 Y120.033 E.26732
G1 X147.065 Y119.498 E.01647
G1 X140.913 Y125.65 E.26797
G2 X140.824 Y125.205 I-2.27 J.224 E.01401
G1 X147.065 Y118.964 E.27186
G1 X147.065 Y118.429 E.01647
G1 X140.683 Y124.811 E.27801
G2 X140.497 Y124.462 I-1.837 J.752 E.0122
G1 X147.065 Y117.895 E.28609
G1 X147.065 Y117.36 E.01647
G1 X140.277 Y124.148 E.2957
G2 X140.02 Y123.871 I-3.197 J2.703 E.01166
G1 X147.065 Y116.825 E.3069
G1 X147.065 Y116.291 E.01647
G1 X139.726 Y123.629 E.31967
G2 X139.4 Y123.421 I-1.2 J1.529 E.01195
G1 X147.065 Y115.756 E.33391
G1 X147.065 Y115.222 E.01647
G1 X139.033 Y123.253 E.34987
G2 X138.619 Y123.133 I-.807 J2.007 E.01331
G1 X147.065 Y114.687 E.36792
G1 X147.065 Y114.435 E.00776
G1 X146.782 Y114.435 E.00871
G1 X138.147 Y123.07 E.37614
G2 X137.588 Y123.095 I-.134 J3.321 E.01726
G1 X146.247 Y114.435 E.37721
G1 X145.713 Y114.435 E.01647
M73 P35 R13
G1 X136.846 Y123.302 E.38627
G2 X135.299 Y124.849 I1.141 J2.688 E.06905
G1 X122.583 Y137.565 E.55392
G1 X123.118 Y137.565 E.01647
G1 X135.096 Y125.586 E.52181
G2 X135.071 Y126.146 I2.911 J.414 E.0173
G1 X123.653 Y137.565 E.4974
G1 X124.187 Y137.565 E.01647
G1 X135.132 Y126.62 E.47676
G2 X135.255 Y127.032 I2.116 J-.408 E.01325
G1 X124.722 Y137.565 E.45883
G1 X125.256 Y137.565 E.01647
G1 X135.421 Y127.404 E.4427
G2 X135.629 Y127.727 I1.716 J-.877 E.01183
G1 X125.791 Y137.565 E.42856
G1 X126.326 Y137.565 E.01647
G1 X135.872 Y128.018 E.41586
G2 X136.148 Y128.277 I1.431 J-1.25 E.01167
G1 X126.86 Y137.565 E.40459
G1 X127.395 Y137.565 E.01647
G1 X136.461 Y128.498 E.39496
G2 X136.812 Y128.682 I1.092 J-1.661 E.01222
G1 X127.929 Y137.565 E.38696
G1 X128.464 Y137.565 E.01647
G1 X137.205 Y128.827 E.38071
G2 X137.651 Y128.912 I.65 J-2.189 E.01402
G1 X128.998 Y137.565 E.37693
G1 X129.533 Y137.565 E.01647
G1 X138.169 Y128.928 E.37622
G2 X138.815 Y128.817 I-.177 J-2.966 E.02022
G1 X129.898 Y137.734 E.38844
G1 X121.879 Y137.734 F30000
G1 F15000
G1 X145.178 Y114.435 E1.01495
G1 X144.644 Y114.435 E.01647
G1 X121.514 Y137.565 E1.00756
G1 X120.98 Y137.565 E.01647
G1 X144.109 Y114.435 E1.00756
G1 X143.574 Y114.435 E.01647
G1 X120.445 Y137.565 E1.00756
G1 X119.91 Y137.565 E.01647
G1 X143.04 Y114.435 E1.00756
G1 X142.505 Y114.435 E.01647
G1 X119.376 Y137.565 E1.00756
G1 X118.841 Y137.565 E.01647
G1 X141.971 Y114.435 E1.00756
G1 X141.436 Y114.435 E.01647
G1 X118.307 Y137.565 E1.00756
G1 X117.772 Y137.565 E.01647
G1 X140.901 Y114.435 E1.00756
G1 X140.367 Y114.435 E.01647
G1 X117.238 Y137.565 E1.00756
G1 X116.703 Y137.565 E.01647
G1 X139.832 Y114.435 E1.00756
G1 X139.298 Y114.435 E.01647
G1 X116.168 Y137.565 E1.00756
G1 X115.634 Y137.565 E.01647
G1 X138.763 Y114.435 E1.00756
G1 X138.229 Y114.435 E.01647
G1 X115.099 Y137.565 E1.00756
G1 X114.565 Y137.565 E.01647
G1 X137.694 Y114.435 E1.00756
G1 X137.159 Y114.435 E.01647
G1 X114.03 Y137.565 E1.00756
G1 X113.495 Y137.565 E.01647
G1 X136.625 Y114.435 E1.00756
G1 X136.09 Y114.435 E.01647
G1 X112.961 Y137.565 E1.00756
G1 X112.426 Y137.565 E.01647
G1 X135.556 Y114.435 E1.00756
G1 X135.021 Y114.435 E.01647
G1 X111.892 Y137.565 E1.00756
G1 X111.357 Y137.565 E.01647
G1 X134.486 Y114.435 E1.00756
G1 X133.952 Y114.435 E.01647
G1 X110.822 Y137.565 E1.00756
G1 X110.288 Y137.565 E.01647
G1 X133.417 Y114.435 E1.00756
G1 X132.883 Y114.435 E.01647
G1 X109.753 Y137.565 E1.00756
G1 X109.219 Y137.565 E.01647
G1 X132.348 Y114.435 E1.00756
G1 X131.814 Y114.435 E.01647
G1 X108.935 Y137.313 E.99662
G1 X108.935 Y136.779 E.01647
G1 X131.279 Y114.435 E.97333
G1 X130.744 Y114.435 E.01647
G1 X108.935 Y136.244 E.95004
G1 X108.935 Y135.71 E.01647
G1 X130.21 Y114.435 E.92676
G1 X129.675 Y114.435 E.01647
G1 X108.935 Y135.175 E.90347
G1 X108.935 Y134.641 E.01647
G1 X129.141 Y114.435 E.88018
G1 X128.606 Y114.435 E.01647
G1 X108.935 Y134.106 E.85689
G1 X108.935 Y133.571 E.01647
G1 X128.071 Y114.435 E.83361
G1 X127.537 Y114.435 E.01647
G1 X108.935 Y133.037 E.81032
G1 X108.935 Y132.502 E.01647
G1 X127.002 Y114.435 E.78703
G1 X126.468 Y114.435 E.01647
G1 X108.935 Y131.968 E.76374
M73 P35 R12
G1 X108.935 Y131.433 E.01647
G1 X125.933 Y114.435 E.74046
G1 X125.398 Y114.435 E.01647
G1 X108.935 Y130.898 E.71717
G1 X108.935 Y130.364 E.01647
G1 X124.864 Y114.435 E.69388
G1 X124.329 Y114.435 E.01647
G1 X108.935 Y129.829 E.67059
G1 X108.935 Y129.295 E.01647
G1 X123.795 Y114.435 E.6473
G1 X123.26 Y114.435 E.01647
G1 X108.935 Y128.76 E.62402
G1 X108.935 Y128.226 E.01647
G1 X122.726 Y114.435 E.60073
G1 X122.191 Y114.435 E.01647
G1 X108.935 Y127.691 E.57744
G1 X108.935 Y127.156 E.01647
G1 X121.656 Y114.435 E.55415
G1 X121.122 Y114.435 E.01647
G1 X108.935 Y126.622 E.53087
G1 X108.935 Y126.087 E.01647
G1 X120.587 Y114.435 E.50758
G1 X120.053 Y114.435 E.01647
G1 X108.935 Y125.553 E.48429
G1 X108.935 Y125.018 E.01647
G1 X119.518 Y114.435 E.461
G1 X118.983 Y114.435 E.01647
G1 X108.935 Y124.483 E.43772
G1 X108.935 Y123.949 E.01647
G1 X118.449 Y114.435 E.41443
G1 X117.914 Y114.435 E.01647
G1 X108.935 Y123.414 E.39114
G1 X108.935 Y122.88 E.01647
G1 X117.38 Y114.435 E.36785
G1 X116.845 Y114.435 E.01647
G1 X108.935 Y122.345 E.34456
G1 X108.935 Y121.81 E.01647
G1 X116.31 Y114.435 E.32128
G1 X115.776 Y114.435 E.01647
G1 X108.935 Y121.276 E.29799
G1 X108.935 Y120.741 E.01647
G1 X115.241 Y114.435 E.2747
G1 X114.707 Y114.435 E.01647
G1 X108.935 Y120.207 E.25141
G1 X108.935 Y119.672 E.01647
G1 X114.172 Y114.435 E.22813
G1 X113.638 Y114.435 E.01647
G1 X108.935 Y119.138 E.20484
G1 X108.935 Y118.603 E.01647
G1 X113.103 Y114.435 E.18155
G1 X112.568 Y114.435 E.01647
G1 X108.935 Y118.068 E.15826
G1 X108.935 Y117.534 E.01647
G1 X112.034 Y114.435 E.13498
G1 X111.499 Y114.435 E.01647
G1 X108.935 Y116.999 E.11169
G1 X108.935 Y116.465 E.01647
G1 X110.965 Y114.435 E.0884
G1 X110.43 Y114.435 E.01647
G1 X108.935 Y115.93 E.06511
G1 X108.935 Y115.395 E.01647
G1 X109.895 Y114.435 E.04182
G1 X109.361 Y114.435 E.01647
G1 X108.766 Y115.031 E.02593
; CHANGE_LAYER
; Z_HEIGHT: 0.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X109.361 Y114.435 E-.31986
G1 X109.895 Y114.435 E-.20314
G1 X109.454 Y114.876 E-.237
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 3/150
; update layer progress
M73 L3
M991 S0 P2 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z.8 I-.374 J1.158 P1  F30000
G1 X136.778 Y123.705 Z.8
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X136.929 Y123.628 E.00565
G3 X137.676 Y123.417 I1.07 J2.371 E.02583
G1 X137.935 Y123.398 E.00861
G3 X136.699 Y123.746 I.065 J2.6 E.4991
G1 X136.725 Y123.733 E.00096
M204 S250
G1 X136.956 Y124.058 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X137.296 Y123.905 E.01145
G3 X137.725 Y123.807 I.704 J2.094 E.01354
G1 X137.945 Y123.79 E.00677
G3 X136.895 Y124.086 I.055 J2.208 E.39259
G1 X136.902 Y124.083 E.00023
; WIPE_START
M204 S10000
G1 X137.296 Y123.905 E-.16445
G1 X137.725 Y123.807 E-.16718
G1 X137.945 Y123.79 E-.08377
G1 X138.384 Y123.823 E-.16725
G1 X138.805 Y123.942 E-.16628
G1 X138.831 Y123.955 E-.01106
; WIPE_END
G1 E-.04 F1800
G1 X142.827 Y130.458 Z1 F30000
G1 X147.398 Y137.898 Z1
G1 Z.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X108.21 Y138.29 E1.21618
M73 P36 R12
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X145.348 Y137.734 Z1 F30000
G1 Z.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42093
G1 F15000
G1 X122.049 Y114.435 E1.01495
G1 X121.514 Y114.435 E.01647
G1 X144.644 Y137.565 E1.00756
G1 X144.109 Y137.565 E.01647
G1 X120.98 Y114.435 E1.00756
G1 X120.445 Y114.435 E.01647
G1 X143.574 Y137.565 E1.00756
G1 X143.04 Y137.565 E.01647
G1 X119.91 Y114.435 E1.00756
G1 X119.376 Y114.435 E.01647
G1 X142.505 Y137.565 E1.00756
G1 X141.971 Y137.565 E.01647
G1 X118.841 Y114.435 E1.00756
G1 X118.307 Y114.435 E.01647
G1 X141.436 Y137.565 E1.00756
G1 X140.901 Y137.565 E.01647
G1 X117.772 Y114.435 E1.00756
G1 X117.238 Y114.435 E.01647
G1 X140.367 Y137.565 E1.00756
G1 X139.832 Y137.565 E.01647
G1 X116.703 Y114.435 E1.00756
G1 X116.168 Y114.435 E.01647
G1 X139.298 Y137.565 E1.00756
G1 X138.763 Y137.565 E.01647
G1 X115.634 Y114.435 E1.00756
G1 X115.099 Y114.435 E.01647
G1 X138.229 Y137.565 E1.00756
G1 X137.694 Y137.565 E.01647
G1 X114.565 Y114.435 E1.00756
G1 X114.03 Y114.435 E.01647
G1 X137.159 Y137.565 E1.00756
G1 X136.625 Y137.565 E.01647
G1 X113.495 Y114.435 E1.00756
G1 X112.961 Y114.435 E.01647
G1 X136.09 Y137.565 E1.00756
G1 X135.556 Y137.565 E.01647
G1 X112.426 Y114.435 E1.00756
G1 X111.892 Y114.435 E.01647
G1 X135.021 Y137.565 E1.00756
G1 X134.486 Y137.565 E.01647
G1 X111.357 Y114.435 E1.00756
G1 X110.822 Y114.435 E.01647
G1 X133.952 Y137.565 E1.00756
G1 X133.417 Y137.565 E.01647
G1 X110.288 Y114.435 E1.00756
G1 X109.753 Y114.435 E.01647
G1 X132.883 Y137.565 E1.00756
G1 X132.348 Y137.565 E.01647
G1 X109.219 Y114.435 E1.00756
G1 X108.935 Y114.435 E.00873
G1 X108.935 Y114.687 E.00774
G1 X131.813 Y137.565 E.99662
G1 X131.279 Y137.565 E.01647
G1 X108.935 Y115.221 E.97333
G1 X108.935 Y115.756 E.01647
G1 X130.744 Y137.565 E.95004
G1 X130.21 Y137.565 E.01647
G1 X108.935 Y116.29 E.92676
G1 X108.935 Y116.825 E.01647
G1 X129.675 Y137.565 E.90347
G1 X129.141 Y137.565 E.01647
G1 X108.935 Y117.359 E.88018
G1 X108.935 Y117.894 E.01647
G1 X128.606 Y137.565 E.85689
G1 X128.071 Y137.565 E.01647
G1 X108.935 Y118.429 E.83361
G1 X108.935 Y118.963 E.01647
G1 X127.537 Y137.565 E.81032
G1 X127.002 Y137.565 E.01647
G1 X108.935 Y119.498 E.78703
G1 X108.935 Y120.032 E.01647
G1 X126.468 Y137.565 E.76374
G1 X125.933 Y137.565 E.01647
G1 X108.935 Y120.567 E.74046
G1 X108.935 Y121.102 E.01647
G1 X125.398 Y137.565 E.71717
G1 X124.864 Y137.565 E.01647
G1 X108.935 Y121.636 E.69388
G1 X108.935 Y122.171 E.01647
G1 X124.329 Y137.565 E.67059
G1 X123.795 Y137.565 E.01647
G1 X108.935 Y122.705 E.6473
G1 X108.935 Y123.24 E.01647
G1 X123.26 Y137.565 E.62402
G1 X122.726 Y137.565 E.01647
G1 X108.935 Y123.774 E.60073
G1 X108.935 Y124.309 E.01647
G1 X122.191 Y137.565 E.57744
G1 X121.656 Y137.565 E.01647
G1 X108.935 Y124.844 E.55415
G1 X108.935 Y125.378 E.01647
G1 X121.122 Y137.565 E.53087
G1 X120.587 Y137.565 E.01647
G1 X108.935 Y125.913 E.50758
G1 X108.935 Y126.447 E.01647
G1 X120.053 Y137.565 E.48429
G1 X119.518 Y137.565 E.01647
G1 X108.935 Y126.982 E.461
G1 X108.935 Y127.517 E.01647
G1 X118.983 Y137.565 E.43772
G1 X118.449 Y137.565 E.01647
G1 X108.935 Y128.051 E.41443
G1 X108.935 Y128.586 E.01647
G1 X117.914 Y137.565 E.39114
G1 X117.38 Y137.565 E.01647
G1 X108.935 Y129.12 E.36785
G1 X108.935 Y129.655 E.01647
G1 X116.845 Y137.565 E.34456
G1 X116.31 Y137.565 E.01647
G1 X108.935 Y130.19 E.32128
G1 X108.935 Y130.724 E.01647
G1 X115.776 Y137.565 E.29799
G1 X115.241 Y137.565 E.01647
G1 X108.935 Y131.259 E.2747
G1 X108.935 Y131.793 E.01647
G1 X114.707 Y137.565 E.25141
G1 X114.172 Y137.565 E.01647
G1 X108.935 Y132.328 E.22813
G1 X108.935 Y132.862 E.01647
G1 X113.638 Y137.565 E.20484
G1 X113.103 Y137.565 E.01647
G1 X108.935 Y133.397 E.18155
G1 X108.935 Y133.932 E.01647
G1 X112.568 Y137.565 E.15826
G1 X112.034 Y137.565 E.01647
G1 X108.935 Y134.466 E.13498
G1 X108.935 Y135.001 E.01647
G1 X111.499 Y137.565 E.11169
G1 X110.965 Y137.565 E.01647
G1 X108.935 Y135.535 E.0884
G1 X108.935 Y136.07 E.01647
G1 X110.43 Y137.565 E.06511
G1 X109.895 Y137.565 E.01647
G1 X108.935 Y136.605 E.04182
G1 X108.935 Y137.139 E.01647
G1 X109.531 Y137.734 E.02593
G1 X147.234 Y131.602 F30000
G1 F15000
G1 X140.819 Y125.187 E.27945
G3 X140.925 Y125.827 I-2.654 J.766 E.02003
G1 X147.065 Y131.967 E.26746
G1 X147.065 Y132.502 E.01647
G1 X140.913 Y126.349 E.268
G3 X140.824 Y126.795 I-3.175 J-.399 E.01402
G1 X147.065 Y133.036 E.27186
G1 X147.065 Y133.571 E.01647
G1 X140.682 Y127.188 E.27804
G3 X140.5 Y127.54 I-3.938 J-1.817 E.01222
G1 X147.065 Y134.105 E.28599
G1 X147.065 Y134.64 E.01647
G1 X140.276 Y127.851 E.29575
G3 X140.018 Y128.128 I-1.516 J-1.147 E.01167
G1 X147.065 Y135.175 E.30695
G1 X147.065 Y135.709 E.01647
G1 X139.728 Y128.373 E.31958
G3 X139.399 Y128.578 I-2.434 J-3.531 E.01196
G1 X147.065 Y136.244 E.33392
G1 X147.065 Y136.778 E.01647
G1 X139.032 Y128.746 E.34992
G3 X138.621 Y128.869 I-1.235 J-3.379 E.01324
G1 X147.065 Y137.313 E.36785
G1 X147.065 Y137.565 E.00776
G1 X146.782 Y137.565 E.00871
G1 X138.147 Y128.93 E.37614
G3 X137.587 Y128.904 I-.137 J-3.097 E.01731
G1 X146.247 Y137.565 E.37728
G1 X145.713 Y137.565 E.01647
G1 X136.844 Y128.696 E.38634
G3 X135.299 Y127.151 I1.138 J-2.683 E.06899
G1 X122.583 Y114.435 E.55392
G1 X123.118 Y114.435 E.01647
G1 X135.096 Y126.414 E.52181
G3 X135.067 Y125.857 I2.233 J-.398 E.01721
G1 X123.653 Y114.435 E.4974
G1 X124.187 Y114.435 E.01647
G1 X135.133 Y125.381 E.47682
G3 X135.253 Y124.966 I3.51 J.791 E.0133
G1 X124.722 Y114.435 E.45876
G1 X125.256 Y114.435 E.01647
G1 X135.422 Y124.601 E.44285
G3 X135.628 Y124.273 I1.747 J.866 E.01197
G1 X125.791 Y114.435 E.42853
G1 X126.326 Y114.435 E.01647
G1 X135.87 Y123.98 E.4158
G3 X136.149 Y123.725 I1.42 J1.27 E.01167
G1 X126.86 Y114.435 E.40466
G1 X127.395 Y114.435 E.01647
G1 X136.462 Y123.502 E.39497
G3 X136.81 Y123.316 I2.109 J3.534 E.01218
G1 X127.929 Y114.435 E.38687
G1 X128.464 Y114.435 E.01647
G1 X137.205 Y123.177 E.3808
G3 X137.648 Y123.085 I1.005 J3.743 E.01394
G1 X128.998 Y114.435 E.37681
G1 X129.533 Y114.435 E.01647
G1 X138.168 Y123.07 E.37616
G3 X138.811 Y123.178 I-.027 J2.127 E.02015
G1 X130.068 Y114.435 E.38087
G1 X130.602 Y114.435 E.01647
G1 X147.065 Y130.898 E.71714
G1 X147.065 Y130.363 E.01647
G1 X131.137 Y114.435 E.69385
G1 X131.671 Y114.435 E.01647
G1 X147.065 Y129.829 E.67056
G1 X147.065 Y129.294 E.01647
G1 X132.206 Y114.435 E.64728
G1 X132.741 Y114.435 E.01647
G1 X147.065 Y128.759 E.62399
G1 X147.065 Y128.225 E.01647
G1 X133.275 Y114.435 E.6007
G1 X133.81 Y114.435 E.01647
G1 X147.065 Y127.69 E.57741
G1 X147.065 Y127.156 E.01647
G1 X134.344 Y114.435 E.55413
G1 X134.879 Y114.435 E.01647
G1 X147.065 Y126.621 E.53084
M73 P37 R12
G1 X147.065 Y126.087 E.01647
G1 X135.413 Y114.435 E.50755
G1 X135.948 Y114.435 E.01647
G1 X147.065 Y125.552 E.48426
G1 X147.065 Y125.017 E.01647
G1 X136.483 Y114.435 E.46098
G1 X137.017 Y114.435 E.01647
G1 X147.065 Y124.483 E.43769
G1 X147.065 Y123.948 E.01647
G1 X137.552 Y114.435 E.4144
G1 X138.086 Y114.435 E.01647
G1 X147.065 Y123.414 E.39111
G1 X147.065 Y122.879 E.01647
G1 X138.621 Y114.435 E.36782
G1 X139.156 Y114.435 E.01647
G1 X147.065 Y122.344 E.34454
G1 X147.065 Y121.81 E.01647
G1 X139.69 Y114.435 E.32125
G1 X140.225 Y114.435 E.01647
G1 X147.065 Y121.275 E.29796
G1 X147.065 Y120.741 E.01647
G1 X140.759 Y114.435 E.27467
G1 X141.294 Y114.435 E.01647
G1 X147.065 Y120.206 E.25139
G1 X147.065 Y119.671 E.01647
G1 X141.829 Y114.435 E.2281
G1 X142.363 Y114.435 E.01647
G1 X147.065 Y119.137 E.20481
G1 X147.065 Y118.602 E.01647
G1 X142.898 Y114.435 E.18152
G1 X143.432 Y114.435 E.01647
G1 X147.065 Y118.068 E.15824
G1 X147.065 Y117.533 E.01647
G1 X143.967 Y114.435 E.13495
G1 X144.501 Y114.435 E.01647
G1 X147.065 Y116.999 E.11166
G1 X147.065 Y116.464 E.01647
G1 X145.036 Y114.435 E.08837
G1 X145.571 Y114.435 E.01647
G1 X147.065 Y115.929 E.06508
G1 X147.065 Y115.395 E.01647
G1 X146.105 Y114.435 E.0418
G1 X146.64 Y114.435 E.01647
G1 X147.234 Y115.03 E.0259
; CHANGE_LAYER
; Z_HEIGHT: 0.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X146.64 Y114.435 E-.31952
G1 X146.105 Y114.435 E-.20314
G1 X146.547 Y114.877 E-.23734
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 4/150
; update layer progress
M73 L4
M991 S0 P3 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1 I-.816 J-.903 P1  F30000
G1 X136.774 Y123.707 Z1
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F10052
G1 X136.929 Y123.628 E.00579
G3 X137.676 Y123.417 I1.071 J2.371 E.02583
G1 X137.935 Y123.398 E.00861
G3 X136.699 Y123.746 I.065 J2.601 E.49924
G1 X136.721 Y123.735 E.00082
M204 S250
G1 X136.953 Y124.06 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10052
M204 S5000
G1 X137.296 Y123.905 E.01158
G3 X137.725 Y123.807 I.703 J2.09 E.01354
G1 X137.945 Y123.79 E.00677
G3 X136.895 Y124.086 I.055 J2.204 E.3918
G1 X136.898 Y124.085 E.0001
; WIPE_START
G1 F12000
M204 S10000
G1 X137.296 Y123.905 E-.16598
G1 X137.725 Y123.807 E-.16718
G1 X137.945 Y123.79 E-.08378
G1 X138.384 Y123.823 E-.16728
G1 X138.807 Y123.942 E-.16719
G1 X138.828 Y123.952 E-.00859
; WIPE_END
G1 E-.04 F1800
G1 X142.824 Y130.455 Z1.2 F30000
G1 X147.398 Y137.898 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F10052
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10052
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X145.728 Y130.601 Z1.2 F30000
G1 X145.597 Y114.45 Z1.2
G1 Z.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F10052
G1 X147.05 Y114.45 E.04818
G1 X147.05 Y114.626 E.00584
G1 X138.57 Y123.106 E.39782
G3 X138.569 Y128.893 I-.584 J2.893 E.26859
G1 X147.05 Y137.374 E.39785
G1 X147.05 Y137.55 E.00584
G1 X145.597 Y137.55 E.04818
G1 X110.403 Y137.55 F30000
G1 F10052
G1 X108.95 Y137.55 E.04818
G1 X108.95 Y137.374 E.00584
G1 X131.874 Y114.45 E1.07538
G1 X131.802 Y114.45 E.00237
G1 X147.05 Y129.698 E.71529
G1 X147.05 Y129.978 E.0093
G1 X139.478 Y137.55 E.35519
G1 X139.55 Y137.55 E.00237
G1 X116.45 Y114.45 E1.08364
G1 X116.522 Y114.45 E.00237
G1 X108.95 Y122.022 E.35519
G1 X108.95 Y122.302 E.0093
G1 X124.198 Y137.55 E.71529
G1 X124.126 Y137.55 E.00237
G1 X135.105 Y126.571 E.51503
G3 X135.105 Y125.429 I3.879 J-.571 E.03802
G1 X124.126 Y114.45 E.51503
G1 X124.198 Y114.45 E.00237
G1 X108.95 Y129.698 E.71529
G1 X108.95 Y129.978 E.0093
G1 X116.522 Y137.55 E.35519
G1 X116.45 Y137.55 E.00237
G1 X139.55 Y114.45 E1.08364
G1 X139.478 Y114.45 E.00237
G1 X147.05 Y122.022 E.35519
G1 X147.05 Y122.302 E.0093
G1 X131.802 Y137.55 E.71529
G1 X131.874 Y137.55 E.00237
G1 X108.95 Y114.626 E1.07538
G1 X108.95 Y114.45 E.00584
G1 X110.403 Y114.45 E.04818
; CHANGE_LAYER
; Z_HEIGHT: 1
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.45 E-.55189
G1 X108.95 Y114.626 E-.06687
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 5/150
; update layer progress
M73 L5
M991 S0 P4 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.2 I-.371 J1.159 P1  F30000
G1 X136.755 Y123.717 Z1.2
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
G1 F10012
G1 X136.813 Y123.684 E.00219
G3 X137.676 Y123.417 I1.187 J2.314 E.03013
G1 X137.935 Y123.398 E.00861
G3 X136.588 Y123.814 I.065 J2.6 E.4948
G1 X136.703 Y123.747 E.00442
M204 S250
G1 X136.954 Y124.058 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10012
M204 S5000
G1 X136.992 Y124.033 E.00138
G3 X137.725 Y123.807 I1.008 J1.965 E.0237
G1 X137.945 Y123.79 E.00677
G3 X136.622 Y124.272 I.055 J2.208 E.38243
G1 X136.903 Y124.09 E.0103
; WIPE_START
G1 F12000
M204 S10000
G1 X136.992 Y124.033 E-.03992
G1 X137.329 Y123.895 E-.13844
G1 X137.725 Y123.807 E-.15426
G1 X137.945 Y123.79 E-.08378
G1 X138.384 Y123.823 E-.16722
G1 X138.599 Y123.872 E-.08383
G1 X138.826 Y123.961 E-.09256
; WIPE_END
G1 E-.04 F1800
G1 X142.824 Y130.462 Z1.4 F30000
G1 X147.398 Y137.898 Z1.4
G1 Z1
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F10012
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10012
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X145.597 Y137.55 Z1.4 F30000
G1 Z1
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F10012
G1 X147.05 Y137.55 E.04818
G1 X147.05 Y137.374 E.00584
G1 X138.569 Y128.893 E.39785
G2 X138.57 Y123.106 I-.594 J-2.893 E.26811
G1 X147.05 Y114.626 E.39782
G1 X147.05 Y114.45 E.00584
G1 X145.597 Y114.45 E.04818
G1 X110.403 Y114.45 F30000
G1 F10012
G1 X108.95 Y114.45 E.04818
G1 X108.95 Y114.626 E.00584
G1 X131.874 Y137.55 E1.07538
G1 X131.802 Y137.55 E.00237
G1 X147.05 Y122.302 E.71529
G1 X147.05 Y122.022 E.0093
G1 X139.478 Y114.45 E.35519
G1 X139.55 Y114.45 E.00237
G1 X116.45 Y137.55 E1.08364
G1 X116.522 Y137.55 E.00237
G1 X108.95 Y129.978 E.35519
G1 X108.95 Y129.698 E.0093
G1 X124.198 Y114.45 E.71529
G1 X124.126 Y114.45 E.00237
G1 X135.105 Y125.429 E.51503
G2 X135.105 Y126.571 I3.881 J.571 E.03802
G1 X124.126 Y137.55 E.51503
G1 X124.198 Y137.55 E.00237
G1 X108.95 Y122.302 E.71529
G1 X108.95 Y122.022 E.0093
G1 X116.522 Y114.45 E.35519
G1 X116.45 Y114.45 E.00237
G1 X139.55 Y137.55 E1.08364
G1 X139.478 Y137.55 E.00237
G1 X147.05 Y129.978 E.35519
G1 X147.05 Y129.698 E.0093
G1 X131.802 Y114.45 E.71529
G1 X131.874 Y114.45 E.00237
G1 X108.95 Y137.374 E1.07538
G1 X108.95 Y137.55 E.00584
G1 X110.403 Y137.55 E.04818
; CHANGE_LAYER
; Z_HEIGHT: 1.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.55 E-.55189
G1 X108.95 Y137.374 E-.06687
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 6/150
; update layer progress
M73 L6
M991 S0 P5 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.4 I.532 J1.094 P1  F30000
G1 X136.766 Y123.712 Z1.4
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F10153
G1 X136.923 Y123.631 E.00585
G3 X137.676 Y123.417 I1.077 J2.369 E.02608
G1 X137.935 Y123.398 E.00862
G3 X136.699 Y123.746 I.065 J2.601 E.4993
G1 X136.712 Y123.739 E.00051
M204 S250
G1 X136.945 Y124.064 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10153
M204 S5000
M73 P38 R12
G1 X137.299 Y123.904 E.01193
G3 X137.725 Y123.807 I.701 J2.09 E.01346
G1 X137.945 Y123.79 E.00678
G3 X136.89 Y124.089 I.055 J2.204 E.39163
; WIPE_START
G1 F12000
M204 S10000
G1 X137.299 Y123.904 E-.17035
G1 X137.725 Y123.807 E-.16618
G1 X137.945 Y123.79 E-.08379
G1 X138.381 Y123.823 E-.16619
G1 X138.808 Y123.943 E-.16831
G1 X138.82 Y123.949 E-.00518
; WIPE_END
G1 E-.04 F1800
G1 X142.818 Y130.45 Z1.6 F30000
G1 X147.398 Y137.898 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F10153
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10153
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X145.728 Y130.601 Z1.6 F30000
G1 X145.597 Y114.45 Z1.6
G1 Z1.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F10153
G1 X147.05 Y114.45 E.04818
G1 X147.05 Y114.626 E.00584
G1 X138.569 Y123.107 E.39785
G3 X138.657 Y128.878 I-.572 J2.895 E.26635
G1 X138.569 Y128.893 E.00295
G1 X147.05 Y137.374 E.39785
G1 X147.05 Y137.55 E.00584
G1 X145.597 Y137.55 E.04818
G1 X110.403 Y137.55 F30000
G1 F10153
G1 X108.95 Y137.55 E.04818
G1 X108.95 Y137.374 E.00584
G1 X131.874 Y114.45 E1.07538
G1 X131.802 Y114.45 E.00237
G1 X147.05 Y129.698 E.71529
G1 X147.05 Y129.978 E.0093
G1 X139.478 Y137.55 E.35519
G1 X139.55 Y137.55 E.00237
G1 X116.45 Y114.45 E1.08364
G1 X116.522 Y114.45 E.00237
G1 X108.95 Y122.022 E.35519
G1 X108.95 Y122.302 E.0093
G1 X124.198 Y137.55 E.71529
G1 X124.126 Y137.55 E.00237
G1 X135.105 Y126.571 E.51503
G3 X135.105 Y125.429 I3.879 J-.571 E.03802
G1 X124.126 Y114.45 E.51503
G1 X124.198 Y114.45 E.00237
G1 X108.95 Y129.698 E.71529
G1 X108.95 Y129.978 E.0093
G1 X116.522 Y137.55 E.35519
G1 X116.45 Y137.55 E.00237
G1 X139.55 Y114.45 E1.08364
G1 X139.478 Y114.45 E.00237
G1 X147.05 Y122.022 E.35519
G1 X147.05 Y122.302 E.0093
G1 X131.802 Y137.55 E.71529
G1 X131.874 Y137.55 E.00237
G1 X108.95 Y114.626 E1.07538
G1 X108.95 Y114.45 E.00584
G1 X110.403 Y114.45 E.04818
; CHANGE_LAYER
; Z_HEIGHT: 1.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.45 E-.55189
G1 X108.95 Y114.626 E-.06687
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 7/150
; update layer progress
M73 L7
M991 S0 P6 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.6 I-.372 J1.159 P1  F30000
G1 X136.746 Y123.722 Z1.6
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F10012
G1 X136.813 Y123.685 E.00255
G3 X137.684 Y123.417 I1.19 J2.313 E.03037
G1 X137.935 Y123.398 E.00836
G3 X136.595 Y123.811 I.068 J2.6 E.49504
G1 X136.694 Y123.753 E.00381
M204 S250
G1 X136.944 Y124.064 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10012
M204 S5000
G1 X136.992 Y124.034 E.00173
G3 X137.728 Y123.807 I1.009 J1.965 E.02378
G1 X137.945 Y123.79 E.00669
G3 X136.621 Y124.274 I.056 J2.208 E.38235
G1 X136.894 Y124.096 E.01003
; WIPE_START
G1 F12000
M204 S10000
G1 X136.992 Y124.034 E-.04417
G1 X137.401 Y123.872 E-.1672
G1 X137.728 Y123.807 E-.12651
G1 X137.945 Y123.79 E-.08279
G1 X138.381 Y123.823 E-.16619
G1 X138.808 Y123.943 E-.16834
G1 X138.819 Y123.948 E-.00479
; WIPE_END
G1 E-.04 F1800
G1 X142.817 Y130.45 Z1.8 F30000
G1 X147.398 Y137.898 Z1.8
G1 Z1.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F10012
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10012
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X145.597 Y137.55 Z1.8 F30000
G1 Z1.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F10012
G1 X147.05 Y137.55 E.04818
G1 X147.05 Y137.374 E.00584
G1 X138.569 Y128.893 E.39785
G2 X138.569 Y123.107 I-.583 J-2.893 E.26859
G1 X147.05 Y114.626 E.39785
G1 X147.05 Y114.45 E.00584
G1 X145.597 Y114.45 E.04818
G1 X110.403 Y114.45 F30000
G1 F10012
G1 X108.95 Y114.45 E.04818
G1 X108.95 Y114.626 E.00584
G1 X131.874 Y137.55 E1.07538
G1 X131.802 Y137.55 E.00237
G1 X147.05 Y122.302 E.71529
G1 X147.05 Y122.022 E.0093
G1 X139.478 Y114.45 E.35519
G1 X139.55 Y114.45 E.00237
G1 X116.45 Y137.55 E1.08364
G1 X116.522 Y137.55 E.00237
G1 X108.95 Y129.978 E.35519
G1 X108.95 Y129.698 E.0093
G1 X124.198 Y114.45 E.71529
G1 X124.126 Y114.45 E.00237
G1 X135.105 Y125.429 E.51503
G2 X135.105 Y126.571 I3.881 J.571 E.03802
G1 X124.126 Y137.55 E.51503
G1 X124.198 Y137.55 E.00237
G1 X108.95 Y122.302 E.71529
G1 X108.95 Y122.022 E.0093
G1 X116.522 Y114.45 E.35519
G1 X116.45 Y114.45 E.00237
G1 X139.55 Y137.55 E1.08364
G1 X139.478 Y137.55 E.00237
G1 X147.05 Y129.978 E.35519
G1 X147.05 Y129.698 E.0093
G1 X131.802 Y114.45 E.71529
G1 X131.874 Y114.45 E.00237
G1 X108.95 Y137.374 E1.07538
G1 X108.95 Y137.55 E.00584
G1 X110.403 Y137.55 E.04818
; CHANGE_LAYER
; Z_HEIGHT: 1.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.55 E-.55189
G1 X108.95 Y137.374 E-.06687
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 8/150
; update layer progress
M73 L8
M991 S0 P7 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z1.8 I.532 J1.094 P1  F30000
G1 X136.741 Y123.725 Z1.8
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F10147
G1 X136.813 Y123.685 E.00273
G3 X137.684 Y123.417 I1.19 J2.313 E.03037
G1 X137.935 Y123.398 E.00836
G3 X136.595 Y123.811 I.069 J2.601 E.49516
G1 X136.69 Y123.755 E.00363
M204 S250
G1 X136.94 Y124.067 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10147
M204 S5000
G1 X136.992 Y124.034 E.0019
G3 X137.728 Y123.807 I1.009 J1.96 E.02378
G1 X137.945 Y123.79 E.00669
G3 X136.621 Y124.275 I.056 J2.204 E.38156
G1 X136.889 Y124.1 E.00986
; WIPE_START
G1 F12000
M204 S10000
G1 X136.992 Y124.034 E-.04629
G1 X137.401 Y123.872 E-.16716
G1 X137.728 Y123.807 E-.12652
G1 X137.945 Y123.79 E-.08279
G1 X138.384 Y123.823 E-.16721
G1 X138.808 Y123.943 E-.16733
G1 X138.814 Y123.946 E-.00271
; WIPE_END
G1 E-.04 F1800
G1 X142.813 Y130.446 Z2 F30000
G1 X147.398 Y137.898 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F10147
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10147
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
M73 P39 R12
G1 F12000
M204 S10000
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X145.728 Y130.601 Z2 F30000
G1 X145.597 Y114.45 Z2
G1 Z1.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F10147
G1 X147.05 Y114.45 E.04818
G1 X147.05 Y114.626 E.00584
G1 X138.57 Y123.106 E.39782
G3 X138.569 Y128.893 I-.585 J2.893 E.26859
G1 X147.05 Y137.374 E.39785
G1 X147.05 Y137.55 E.00584
G1 X145.597 Y137.55 E.04818
G1 X110.403 Y137.55 F30000
G1 F10147
G1 X108.95 Y137.55 E.04818
G1 X108.95 Y137.374 E.00584
G1 X131.874 Y114.45 E1.07538
G1 X131.802 Y114.45 E.00237
G1 X147.05 Y129.698 E.71529
G1 X147.05 Y129.978 E.0093
G1 X139.478 Y137.55 E.35519
G1 X139.55 Y137.55 E.00237
G1 X116.45 Y114.45 E1.08364
G1 X116.522 Y114.45 E.00237
G1 X108.95 Y122.022 E.35519
G1 X108.95 Y122.302 E.0093
G1 X124.198 Y137.55 E.71529
G1 X124.126 Y137.55 E.00237
G1 X135.105 Y126.571 E.51503
G3 X135.105 Y125.429 I3.88 J-.571 E.03802
G1 X124.126 Y114.45 E.51503
G1 X124.198 Y114.45 E.00237
G1 X108.95 Y129.698 E.71529
G1 X108.95 Y129.978 E.0093
G1 X116.522 Y137.55 E.35519
G1 X116.45 Y137.55 E.00237
G1 X139.55 Y114.45 E1.08364
G1 X139.478 Y114.45 E.00237
G1 X147.05 Y122.022 E.35519
G1 X147.05 Y122.302 E.0093
G1 X131.802 Y137.55 E.71529
G1 X131.874 Y137.55 E.00237
G1 X108.95 Y114.626 E1.07538
G1 X108.95 Y114.45 E.00584
G1 X110.403 Y114.45 E.04818
; CHANGE_LAYER
; Z_HEIGHT: 1.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.45 E-.55189
G1 X108.95 Y114.626 E-.06687
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 9/150
; update layer progress
M73 L9
M991 S0 P8 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2 I-.372 J1.159 P1  F30000
G1 X136.752 Y123.718 Z2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F10017
G1 X136.923 Y123.631 E.00636
G3 X137.676 Y123.417 I1.077 J2.368 E.02608
G1 X137.935 Y123.398 E.00862
G3 X136.699 Y123.746 I.065 J2.601 E.49923
G1 X136.699 Y123.746 E.00001
M204 S250
G1 X136.932 Y124.069 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10017
M204 S5000
G1 X137.299 Y123.904 E.01237
G3 X137.725 Y123.807 I.701 J2.09 E.01346
G1 X137.945 Y123.79 E.00678
G3 X136.878 Y124.096 I.055 J2.204 E.39119
; WIPE_START
G1 F12000
M204 S10000
G1 X137.299 Y123.904 E-.17569
G1 X137.725 Y123.807 E-.16618
G1 X137.945 Y123.79 E-.08379
G1 X138.384 Y123.823 E-.1672
G1 X138.807 Y123.942 E-.16714
; WIPE_END
G1 E-.04 F1800
G1 X142.808 Y130.442 Z2.2 F30000
G1 X147.398 Y137.898 Z2.2
G1 Z1.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F10017
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F10017
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X145.597 Y137.55 Z2.2 F30000
G1 Z1.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F10017
G1 X147.05 Y137.55 E.04818
G1 X147.05 Y137.374 E.00584
G1 X138.569 Y128.893 E.39785
G2 X138.57 Y123.106 I-.584 J-2.893 E.26859
G1 X147.05 Y114.626 E.39782
G1 X147.05 Y114.45 E.00584
G1 X145.597 Y114.45 E.04818
G1 X110.403 Y114.45 F30000
G1 F10017
G1 X108.95 Y114.45 E.04818
G1 X108.95 Y114.626 E.00584
G1 X131.874 Y137.55 E1.07538
G1 X131.802 Y137.55 E.00237
G1 X147.05 Y122.302 E.71529
G1 X147.05 Y122.022 E.0093
G1 X139.478 Y114.45 E.35519
G1 X139.55 Y114.45 E.00237
G1 X116.45 Y137.55 E1.08364
G1 X116.522 Y137.55 E.00237
G1 X108.95 Y129.978 E.35519
G1 X108.95 Y129.698 E.0093
G1 X124.198 Y114.45 E.71529
G1 X124.126 Y114.45 E.00237
G1 X135.105 Y125.429 E.51503
G2 X135.105 Y126.571 I3.881 J.571 E.03802
G1 X124.126 Y137.55 E.51503
G1 X124.198 Y137.55 E.00237
G1 X108.95 Y122.302 E.71529
G1 X108.95 Y122.022 E.0093
G1 X116.522 Y114.45 E.35519
G1 X116.45 Y114.45 E.00237
G1 X139.55 Y137.55 E1.08364
G1 X139.478 Y137.55 E.00237
G1 X147.05 Y129.978 E.35519
G1 X147.05 Y129.698 E.0093
G1 X131.802 Y114.45 E.71529
G1 X131.874 Y114.45 E.00237
G1 X108.95 Y137.374 E1.07538
G1 X108.95 Y137.55 E.00584
G1 X110.403 Y137.55 E.04818
; CHANGE_LAYER
; Z_HEIGHT: 2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.55 E-.55189
G1 X108.95 Y137.374 E-.06687
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 10/150
; update layer progress
M73 L10
M991 S0 P9 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.2 I.532 J1.094 P1  F30000
G1 X136.748 Y123.721 Z2.2
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X136.93 Y123.628 E.00677
G3 X137.676 Y123.417 I1.07 J2.372 E.02582
G1 X137.935 Y123.398 E.00862
G3 X136.695 Y123.748 I.065 J2.601 E.49911
M204 S250
G1 X136.927 Y124.071 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X137.296 Y123.905 E.01243
G3 X137.725 Y123.807 I.703 J2.09 E.01354
G1 X137.945 Y123.79 E.00678
G3 X136.874 Y124.099 I.055 J2.204 E.39105
; WIPE_START
M204 S10000
G1 X137.296 Y123.905 E-.17647
G1 X137.725 Y123.807 E-.16714
G1 X137.945 Y123.79 E-.08379
G1 X138.384 Y123.823 E-.1672
G1 X138.803 Y123.941 E-.16539
; WIPE_END
G1 E-.04 F1800
G1 X142.805 Y130.44 Z2.4 F30000
G1 X147.398 Y137.898 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X143.073 Y131.1 Z2.4 F30000
G1 X140.907 Y125.412 Z2.4
G1 Z2
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
G1 F12000
G1 X140.738 Y124.863 E.01591
G1 X140.458 Y124.343 E.01636
G1 X140.081 Y123.889 E.01636
G1 X139.622 Y123.518 E.01636
G1 X139.098 Y123.246 E.01635
G1 X138.53 Y123.083 E.01636
G1 X137.942 Y123.036 E.01635
G1 X137.357 Y123.113 E.01635
G1 X136.797 Y123.298 E.01632
G1 X136.286 Y123.59 E.01632
G1 X135.841 Y123.976 E.01632
G1 X135.485 Y124.445 E.01633
G1 X135.174 Y125.105 E.02019
G1 X135.052 Y125.689 E.01654
G1 X135.049 Y126.279 E.01636
G1 X135.163 Y126.859 E.01636
G1 X135.389 Y127.404 E.01635
G1 X135.719 Y127.893 E.01636
G1 X136.134 Y128.303 E.01614
G1 X136.633 Y128.631 E.01656
G1 X137.182 Y128.849 E.01637
G1 X137.763 Y128.955 E.01636
G1 X138.353 Y128.943 E.01636
G1 X138.929 Y128.815 E.01635
G1 X139.469 Y128.575 E.01636
G1 X139.95 Y128.233 E.01636
G1 X140.354 Y127.802 E.01636
G1 X140.66 Y127.298 E.01635
G1 X140.865 Y126.746 E.01631
G1 X140.964 Y126.02 E.02032
G1 X140.913 Y125.472 E.01525
G1 X145.22 Y114.827 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X146.673 Y114.827 E.04818
G1 X146.673 Y115.003 E.00584
G1 X138.885 Y122.791 E.36535
G3 X138.882 Y129.206 I-.882 J3.207 E.28748
G1 X146.673 Y136.997 E.36547
G1 X146.673 Y137.173 E.00584
G1 X145.22 Y137.173 E.04818
G1 X108.965 Y134.098 F30000
; Slow Down Start
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
M73 P40 R12
G1 F3000;_EXTRUDE_SET_SPEED
G1 X108.965 Y129.24 E.13459
; Slow Down End
G1 X108.965 Y125.825 F30000
; Slow Down Start
G1 F3000;_EXTRUDE_SET_SPEED
G1 X108.965 Y121.586 E.11744
; Slow Down End
G1 X108.965 Y118.188 F30000
; Slow Down Start
; LINE_WIDTH: 0.383053
G1 F3000;_EXTRUDE_SET_SPEED
G1 X108.965 Y114.624 E.09878
G1 X108.992 Y114.492 E.00373
G1 X109.124 Y114.465 E.00373
G1 X146.876 Y114.465 E1.04635
G1 X147.008 Y114.492 E.00373
G1 X147.035 Y114.624 E.00373
G1 X147.035 Y137.376 E.6306
G1 X147.008 Y137.508 E.00373
G1 X146.876 Y137.535 E.00373
G1 X110.871 Y137.535 E.99793
; Slow Down End
G1 X110.249 Y137.486 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X110.313 Y137.55 E.00299
G1 X108.95 Y137.55 E.04519
G1 X108.95 Y137.374 E.00584
G1 X131.497 Y114.827 E1.05769
G1 X132.179 Y114.827 E.02265
G1 X146.673 Y129.321 E.6799
G1 X146.673 Y130.355 E.03432
G1 X139.855 Y137.173 E.31981
G1 X139.173 Y137.173 E.02265
G1 X116.827 Y114.827 E1.04825
G1 X116.145 Y114.827 E.02265
G1 X109.327 Y121.645 E.31981
G1 X109.327 Y122.679 E.03433
G1 X123.821 Y137.173 E.6799
G1 X124.503 Y137.173 E.02265
G1 X134.794 Y126.882 E.48273
G3 X134.794 Y125.118 I3.613 J-.882 E.0591
G1 X124.503 Y114.827 E.48273
G1 X123.821 Y114.827 E.02265
G1 X109.327 Y129.321 E.6799
G1 X109.327 Y130.355 E.03433
G1 X116.145 Y137.173 E.31981
G1 X116.827 Y137.173 E.02265
G1 X139.173 Y114.827 E1.04825
G1 X139.855 Y114.827 E.02265
G1 X146.673 Y121.645 E.31981
G1 X146.673 Y122.679 E.03432
G1 X132.179 Y137.173 E.6799
G1 X131.497 Y137.173 E.02265
G1 X109.327 Y115.003 E1.04
G1 X109.327 Y116.632 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 2.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X109.327 Y115.003 E-.61876
G1 X109.59 Y115.266 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 11/150
; update layer progress
M73 L11
M991 S0 P10 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.4 I-.362 J1.162 P1  F30000
G1 X136.744 Y123.723 Z2.4
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X136.93 Y123.628 E.00693
G3 X137.676 Y123.417 I1.07 J2.371 E.02583
G1 X137.935 Y123.398 E.00862
G3 X136.691 Y123.751 I.065 J2.6 E.49879
M204 S250
G1 X136.923 Y124.073 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X137.296 Y123.905 E.01257
G3 X137.725 Y123.807 I.704 J2.094 E.01354
G1 X137.945 Y123.79 E.00678
G3 X136.87 Y124.101 I.055 J2.208 E.3917
; WIPE_START
M204 S10000
G1 X137.296 Y123.905 E-.1782
G1 X137.725 Y123.807 E-.16714
G1 X137.945 Y123.79 E-.08379
G1 X138.384 Y123.823 E-.16728
G1 X138.798 Y123.94 E-.16359
; WIPE_END
G1 E-.04 F1800
G1 X142.802 Y130.438 Z2.6 F30000
G1 X147.398 Y137.898 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.266 Y130.615 Z2.6 F30000
G1 X147.231 Y115.181 Z2.6
G1 Z2.2
G1 E.8 F1800
; FEATURE: Bridge
; LINE_WIDTH: 0.40101
; LAYER_HEIGHT: 0.4
G1 F3000
M73 P40 R11
G1 X146.521 Y114.472 E.05162
G1 X145.884 Y114.472 E.03282
G1 X147.028 Y115.616 E.0833
G1 X147.028 Y116.254 E.03282
G1 X145.246 Y114.472 E.12972
G1 X144.608 Y114.472 E.03282
G1 X147.028 Y116.892 E.17613
G1 X147.028 Y117.53 E.03282
G1 X143.97 Y114.472 E.22255
G1 X143.332 Y114.472 E.03282
G1 X147.028 Y118.168 E.26897
G1 X147.028 Y118.805 E.03282
G1 X142.695 Y114.472 E.31539
G1 X142.057 Y114.472 E.03282
G1 X147.028 Y119.443 E.3618
G1 X147.028 Y120.081 E.03282
G1 X141.419 Y114.472 E.40822
G1 X140.781 Y114.472 E.03282
G1 X147.028 Y120.719 E.45464
G1 X147.028 Y121.357 E.03282
G1 X140.143 Y114.472 E.50105
G1 X139.505 Y114.472 E.03282
G1 X147.028 Y121.995 E.54747
G1 X147.028 Y122.632 E.03282
G1 X138.868 Y114.472 E.59389
G1 X138.23 Y114.472 E.03282
G1 X147.028 Y123.27 E.6403
G1 X147.028 Y123.908 E.03282
G1 X137.592 Y114.472 E.68672
G1 X136.954 Y114.472 E.03282
G1 X147.028 Y124.546 E.73314
G1 X147.028 Y125.184 E.03282
G1 X136.316 Y114.472 E.77955
G1 X135.678 Y114.472 E.03282
G1 X147.028 Y125.822 E.82597
G1 X147.028 Y126.459 E.03282
G1 X135.041 Y114.472 E.87239
G1 X134.403 Y114.472 E.03282
G1 X147.028 Y127.097 E.91881
G1 X147.028 Y127.735 E.03282
G1 X133.765 Y114.472 E.96522
G1 X133.127 Y114.472 E.03282
G1 X147.028 Y128.373 E1.01164
G1 X147.028 Y129.011 E.03282
G1 X132.489 Y114.472 E1.05806
G1 X131.852 Y114.472 E.03282
G1 X147.028 Y129.648 E1.10447
G1 X147.028 Y130.286 E.03282
G1 X131.011 Y114.269 E1.16563
G1 X122.719 Y114.269 F30000
G1 F3000
G1 X135.102 Y126.652 E.90112
G3 X135.03 Y125.942 I2.123 J-.574 E.03688
G1 X123.56 Y114.472 E.83473
G1 X124.198 Y114.472 E.03282
G1 X135.096 Y125.37 E.79314
G3 X135.247 Y124.883 I2.511 J.508 E.02629
G1 X124.835 Y114.472 E.75767
G1 X125.473 Y114.472 E.03282
G1 X135.461 Y124.46 E.72688
G3 X135.725 Y124.086 I1.998 J1.129 E.02354
G1 X126.111 Y114.472 E.69966
G1 X126.749 Y114.472 E.03282
G1 X136.041 Y123.764 E.67625
G3 X136.408 Y123.493 I1.535 J1.696 E.02351
G1 X127.387 Y114.472 E.65654
G1 X128.025 Y114.472 E.03282
G1 X136.825 Y123.272 E.64041
G3 X137.234 Y123.131 I.907 J1.976 E.02231
G1 X137.302 Y123.112 E.00367
G1 X128.662 Y114.472 E.62877
G1 X129.3 Y114.472 E.03282
G1 X137.861 Y123.033 E.62303
G3 X138.545 Y123.079 I.126 J3.225 E.03534
G1 X129.938 Y114.472 E.62638
G1 X130.576 Y114.472 E.03282
G1 X147.028 Y130.924 E1.19731
G1 X147.028 Y131.562 E.03282
G1 X140.92 Y125.454 E.44449
G3 X140.966 Y126.138 I-3.045 J.546 E.03532
G1 X147.028 Y132.2 E.44117
G1 X147.028 Y132.838 E.03282
G1 X140.887 Y126.696 E.44695
G3 X140.729 Y127.176 I-3.545 J-.897 E.02603
G1 X147.028 Y133.475 E.45842
G1 X147.028 Y134.113 E.03282
G1 X140.503 Y127.588 E.47484
G3 X140.234 Y127.957 I-1.632 J-.911 E.02355
G1 X147.028 Y134.751 E.49444
G1 X147.028 Y135.389 E.03282
G1 X139.912 Y128.273 E.51787
M73 P41 R11
G3 X139.541 Y128.539 I-1.516 J-1.72 E.02356
G1 X147.028 Y136.027 E.54488
G1 X147.028 Y136.665 E.03282
G1 X139.116 Y128.752 E.57584
G3 X138.63 Y128.904 I-1.289 J-3.267 E.02622
G1 X147.028 Y137.302 E.61119
G1 X147.028 Y137.528 E.01163
G1 X146.616 Y137.528 E.0212
G1 X138.06 Y128.972 E.6227
G3 X137.347 Y128.896 I-.055 J-2.898 E.03699
G1 X145.979 Y137.528 E.62817
G1 X145.341 Y137.528 E.03282
G1 X122.284 Y114.472 E1.67792
G1 X121.646 Y114.472 E.03282
G1 X144.703 Y137.528 E1.67792
G1 X144.065 Y137.528 E.03282
G1 X121.009 Y114.472 E1.67792
G1 X120.371 Y114.472 E.03282
G1 X143.427 Y137.528 E1.67792
G1 X142.789 Y137.528 E.03282
G1 X119.733 Y114.472 E1.67792
G1 X119.095 Y114.472 E.03282
G1 X142.152 Y137.528 E1.67792
G1 X141.514 Y137.528 E.03282
G1 X118.457 Y114.472 E1.67792
G1 X117.819 Y114.472 E.03282
G1 X140.876 Y137.528 E1.67792
G1 X140.238 Y137.528 E.03282
G1 X117.182 Y114.472 E1.67792
G1 X116.544 Y114.472 E.03282
G1 X139.6 Y137.528 E1.67792
G1 X138.963 Y137.528 E.03282
G1 X115.906 Y114.472 E1.67792
G1 X115.268 Y114.472 E.03282
G1 X138.325 Y137.528 E1.67792
G1 X137.687 Y137.528 E.03282
G1 X114.63 Y114.472 E1.67792
G1 X113.992 Y114.472 E.03282
G1 X137.049 Y137.528 E1.67792
G1 X136.411 Y137.528 E.03282
G1 X113.355 Y114.472 E1.67792
G1 X112.717 Y114.472 E.03282
G1 X135.773 Y137.528 E1.67792
G1 X135.136 Y137.528 E.03282
G1 X112.079 Y114.472 E1.67792
G1 X112.054 Y114.472 E.00127
G1 X112.054 Y114.82 E.01791
G1 X111.706 Y114.472 E.02533
G1 X111.441 Y114.472 E.01364
G1 X134.498 Y137.528 E1.67792
G1 X133.86 Y137.528 E.03282
G1 X110.803 Y114.472 E1.67792
G1 X110.166 Y114.472 E.03282
G1 X133.222 Y137.528 E1.67792
G1 X132.584 Y137.528 E.03282
G1 X109.528 Y114.472 E1.67792
G1 X108.972 Y114.472 E.02861
G1 X108.972 Y114.554 E.00421
G1 X131.946 Y137.528 E1.67196
G1 X131.309 Y137.528 E.03282
G1 X108.972 Y115.191 E1.62555
G1 X108.972 Y115.829 E.03282
G1 X130.671 Y137.528 E1.57913
G1 X130.033 Y137.528 E.03282
G1 X108.972 Y116.467 E1.53271
G1 X108.972 Y117.105 E.03282
G1 X129.395 Y137.528 E1.48629
G1 X128.757 Y137.528 E.03282
G1 X108.972 Y117.743 E1.43988
G1 X108.972 Y118.102 E.01847
G1 X110.797 Y119.927 E.13285
G1 X110.658 Y120.067 E.01015
G1 X128.12 Y137.528 E1.27076
M73 P42 R11
G1 X127.482 Y137.528 E.03282
G1 X110.339 Y120.385 E1.24755
G1 X110.02 Y120.704 E.02321
G1 X126.844 Y137.528 E1.22434
G1 X126.206 Y137.528 E.03282
G1 X109.701 Y121.023 E1.20113
G1 X109.382 Y121.342 E.02321
G1 X125.568 Y137.528 E1.17792
G1 X124.93 Y137.528 E.03282
G1 X108.992 Y121.59 E1.15991
G1 X108.972 Y121.592 E.00104
G1 X108.972 Y122.207 E.03169
G1 X124.293 Y137.528 E1.11496
G1 X123.655 Y137.528 E.03282
G1 X108.972 Y122.845 E1.06854
G1 X108.972 Y123.483 E.03282
G1 X123.017 Y137.528 E1.02212
G1 X122.379 Y137.528 E.03282
G1 X108.972 Y124.121 E.97571
G1 X108.972 Y124.759 E.03282
G1 X121.741 Y137.528 E.92929
G1 X121.103 Y137.528 E.03282
G1 X108.972 Y125.397 E.88287
G1 X108.972 Y125.738 E.01759
G1 X110.817 Y127.584 E.13428
G1 X110.669 Y127.732 E.01077
G1 X120.466 Y137.528 E.71295
G1 X119.828 Y137.528 E.03282
G1 X110.35 Y128.05 E.68974
G1 X110.031 Y128.369 E.02321
G1 X119.19 Y137.528 E.66653
G1 X118.552 Y137.528 E.03282
G1 X109.712 Y128.688 E.64333
G1 X109.393 Y129.007 E.02321
G1 X117.914 Y137.528 E.62012
G1 X117.277 Y137.528 E.03282
G1 X108.993 Y129.245 E.60283
G1 X108.972 Y129.246 E.00109
G1 X108.972 Y129.861 E.03167
G1 X116.639 Y137.528 E.55796
M73 P43 R11
G1 X116.001 Y137.528 E.03282
G1 X108.972 Y130.499 E.51154
G1 X108.972 Y131.137 E.03282
G1 X115.363 Y137.528 E.46512
G1 X114.725 Y137.528 E.03282
G1 X108.972 Y131.775 E.41871
G1 X108.972 Y132.413 E.03282
G1 X114.087 Y137.528 E.37229
G1 X113.45 Y137.528 E.03282
G1 X108.972 Y133.05 E.32587
G1 X108.972 Y133.688 E.03282
G1 X112.812 Y137.528 E.27945
G1 X112.174 Y137.528 E.03282
G1 X110.361 Y135.715 E.13194
G1 X110.042 Y136.034 E.02321
G1 X111.536 Y137.528 E.10873
G1 X110.898 Y137.528 E.03282
G1 X109.58 Y136.21 E.09594
G1 X108.95 Y137.374 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
; LAYER_HEIGHT: 0.2
G1 F15476.087
G1 X109.544 Y136.78 E.02783
; CHANGE_LAYER
; Z_HEIGHT: 2.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 12/150
; update layer progress
M73 L12
M991 S0 P11 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.6 I.536 J1.092 P1  F30000
G1 X136.74 Y123.725 Z2.6
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X136.93 Y123.628 E.00709
G3 X137.676 Y123.417 I1.07 J2.371 E.02582
G1 X137.935 Y123.398 E.00862
G3 X136.687 Y123.753 I.065 J2.6 E.49863
M204 S250
G1 X136.919 Y124.075 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X137.296 Y123.905 E.0127
G3 X137.725 Y123.807 I.704 J2.094 E.01354
G1 X137.945 Y123.79 E.00678
G3 X136.866 Y124.103 I.055 J2.208 E.39157
; WIPE_START
M204 S10000
G1 X137.296 Y123.905 E-.17979
G1 X137.725 Y123.807 E-.1672
G1 X137.945 Y123.79 E-.08379
G1 X138.384 Y123.823 E-.16727
G1 X138.794 Y123.939 E-.16195
; WIPE_END
G1 E-.04 F1800
G1 X142.799 Y130.436 Z2.8 F30000
G1 X147.398 Y137.898 Z2.8
G1 Z2.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.466 Y137.734 Z2.8 F30000
G1 Z2.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42285
G1 F15000
G1 X147.065 Y137.136 E.02621
G1 X147.065 Y136.599 E.01663
G1 X146.099 Y137.565 E.04231
G1 X145.561 Y137.565 E.01663
G1 X147.065 Y136.061 E.06583
G1 X147.065 Y135.524 E.01663
G1 X145.024 Y137.565 E.08936
G1 X144.487 Y137.565 E.01663
G1 X147.065 Y134.987 E.11288
G1 X147.065 Y134.449 E.01663
G1 X143.949 Y137.565 E.13641
G1 X143.412 Y137.565 E.01663
G1 X147.065 Y133.912 E.15993
G1 X147.065 Y133.375 E.01663
G1 X142.875 Y137.565 E.18346
G1 X142.337 Y137.565 E.01663
G1 X147.065 Y132.837 E.20698
G1 X147.065 Y132.3 E.01663
G1 X141.8 Y137.565 E.2305
G1 X141.263 Y137.565 E.01663
G1 X147.065 Y131.763 E.25403
G1 X147.065 Y131.225 E.01663
G1 X140.726 Y137.565 E.27755
G1 X140.188 Y137.565 E.01663
G1 X147.065 Y130.688 E.30108
G1 X147.065 Y130.151 E.01663
G1 X139.651 Y137.565 E.3246
G1 X139.114 Y137.565 E.01663
G1 X147.065 Y129.614 E.34813
G1 X147.065 Y129.076 E.01663
G1 X138.576 Y137.565 E.37165
G1 X138.039 Y137.565 E.01663
G1 X147.065 Y128.539 E.39518
G1 X147.065 Y128.002 E.01663
G1 X137.502 Y137.565 E.4187
G1 X136.964 Y137.565 E.01663
G1 X147.065 Y127.464 E.44223
M73 P44 R11
G1 X147.065 Y126.927 E.01663
G1 X136.427 Y137.565 E.46575
G1 X135.89 Y137.565 E.01663
G1 X147.065 Y126.39 E.48928
G1 X147.065 Y125.852 E.01663
G1 X135.352 Y137.565 E.5128
G1 X134.815 Y137.565 E.01663
G1 X147.065 Y125.315 E.53633
G1 X147.065 Y124.778 E.01663
G1 X134.278 Y137.565 E.55985
G1 X133.741 Y137.565 E.01663
G1 X147.065 Y124.241 E.58338
G1 X147.065 Y123.703 E.01663
G1 X133.203 Y137.565 E.6069
G1 X132.666 Y137.565 E.01663
G1 X147.065 Y123.166 E.63043
G1 X147.065 Y122.629 E.01663
G1 X132.129 Y137.565 E.65395
G1 X131.591 Y137.565 E.01663
G1 X147.065 Y122.091 E.67748
G1 X147.065 Y121.554 E.01663
G1 X131.054 Y137.565 E.701
G1 X130.517 Y137.565 E.01663
G1 X147.065 Y121.017 E.72453
G1 X147.065 Y120.479 E.01663
G1 X140.849 Y126.695 E.27213
G2 X140.933 Y126.074 I-2.937 J-.71 E.01942
G1 X147.065 Y119.942 E.26848
G1 X147.065 Y119.405 E.01663
G1 X140.901 Y125.569 E.26988
G2 X140.804 Y125.129 I-4.047 J.662 E.01396
G1 X147.065 Y118.868 E.27413
G1 X147.065 Y118.33 E.01663
G1 X140.65 Y124.745 E.28084
G2 X140.459 Y124.399 I-1.824 J.787 E.01225
G1 X147.065 Y117.793 E.28924
G1 X147.065 Y117.256 E.01663
G1 X140.229 Y124.091 E.29927
G2 X139.963 Y123.821 I-1.484 J1.198 E.01178
G1 X147.065 Y116.718 E.31096
G1 X147.065 Y116.181 E.01663
G1 X139.663 Y123.583 E.32409
G2 X139.327 Y123.381 I-2.394 J3.597 E.01212
G1 X147.065 Y115.644 E.33878
G1 X147.065 Y115.106 E.01663
G1 X138.947 Y123.224 E.35543
G2 X138.523 Y123.111 I-.778 J2.064 E.01361
G1 X147.065 Y114.569 E.374
G1 X147.065 Y114.435 E.00415
G1 X146.661 Y114.435 E.01249
G1 X138.03 Y123.067 E.37793
G2 X137.438 Y123.121 I-.023 J3.015 E.01841
G1 X146.124 Y114.435 E.3803
G1 X145.587 Y114.435 E.01663
G1 X122.457 Y137.565 E1.01269
G1 X122.995 Y137.565 E.01663
G1 X135.127 Y125.433 E.53118
G2 X135.065 Y126.031 I2.972 J.607 E.01866
G1 X123.532 Y137.565 E.50497
G1 X124.069 Y137.565 E.01663
G1 X135.113 Y126.521 E.48352
G2 X135.224 Y126.947 I3.238 J-.617 E.01365
G1 X124.606 Y137.565 E.46487
G1 X125.144 Y137.565 E.01663
G1 X135.383 Y127.325 E.44832
G2 X135.582 Y127.664 I3.841 J-2.021 E.01216
G1 X125.681 Y137.565 E.43348
G1 X126.218 Y137.565 E.01663
G1 X135.82 Y127.963 E.42041
G2 X136.092 Y128.228 I1.46 J-1.225 E.01178
G1 X126.756 Y137.565 E.4088
G1 X127.293 Y137.565 E.01663
G1 X136.398 Y128.46 E.39864
G2 X136.744 Y128.651 I2.265 J-3.704 E.01225
G1 X127.83 Y137.565 E.39028
G1 X128.368 Y137.565 E.01663
G1 X137.131 Y128.802 E.38367
G2 X137.568 Y128.902 I.935 J-3.088 E.0139
G1 X128.905 Y137.565 E.3793
G1 X129.442 Y137.565 E.01663
G1 X138.073 Y128.935 E.37786
G2 X138.692 Y128.852 I-.165 J-3.554 E.01937
G1 X129.81 Y137.734 E.38891
G1 X121.75 Y137.734 F30000
G1 F15000
G1 X145.05 Y114.435 E1.02012
G1 X144.512 Y114.435 E.01663
G1 X121.383 Y137.565 E1.01269
G1 X120.845 Y137.565 E.01663
G1 X143.975 Y114.435 E1.01269
G1 X143.438 Y114.435 E.01663
G1 X120.308 Y137.565 E1.01269
G1 X119.771 Y137.565 E.01663
G1 X142.9 Y114.435 E1.01269
G1 X142.363 Y114.435 E.01663
G1 X119.233 Y137.565 E1.01269
G1 X118.696 Y137.565 E.01663
G1 X141.826 Y114.435 E1.01269
G1 X141.288 Y114.435 E.01663
G1 X118.159 Y137.565 E1.01269
G1 X117.622 Y137.565 E.01663
G1 X140.751 Y114.435 E1.01269
G1 X140.214 Y114.435 E.01663
G1 X117.084 Y137.565 E1.01269
G1 X116.547 Y137.565 E.01663
G1 X139.676 Y114.435 E1.01269
G1 X139.139 Y114.435 E.01663
G1 X116.01 Y137.565 E1.01269
G1 X115.472 Y137.565 E.01663
G1 X138.602 Y114.435 E1.01269
G1 X138.065 Y114.435 E.01663
G1 X114.935 Y137.565 E1.01269
G1 X114.398 Y137.565 E.01663
G1 X137.527 Y114.435 E1.01269
G1 X136.99 Y114.435 E.01663
G1 X113.86 Y137.565 E1.01269
G1 X113.323 Y137.565 E.01663
G1 X136.453 Y114.435 E1.01269
G1 X135.915 Y114.435 E.01663
G1 X112.786 Y137.565 E1.01269
G1 X112.248 Y137.565 E.01663
G1 X135.378 Y114.435 E1.01269
G1 X134.841 Y114.435 E.01663
G1 X111.711 Y137.565 E1.01269
G1 X111.264 Y137.565 E.01384
G1 X111.264 Y137.475 E.00279
G1 X134.303 Y114.435 E1.00874
G1 X133.766 Y114.435 E.01663
G1 X111.264 Y136.937 E.98521
G1 X111.264 Y136.4 E.01663
G1 X133.229 Y114.435 E.96169
G1 X132.692 Y114.435 E.01663
G1 X111.264 Y135.863 E.93816
G1 X111.264 Y135.325 E.01663
G1 X132.154 Y114.435 E.91464
G1 X131.617 Y114.435 E.01663
G1 X111.264 Y134.788 E.89111
G1 X111.264 Y134.251 E.01663
G1 X131.08 Y114.435 E.86759
G1 X130.542 Y114.435 E.01663
G1 X111.264 Y133.713 E.84406
G1 X111.264 Y133.176 E.01663
G1 X130.005 Y114.435 E.82054
G1 X129.468 Y114.435 E.01663
G1 X111.264 Y132.639 E.79701
G1 X111.264 Y132.101 E.01663
G1 X128.93 Y114.435 E.77349
G1 X128.393 Y114.435 E.01663
G1 X111.264 Y131.564 E.74996
G1 X111.264 Y131.027 E.01663
G1 X127.856 Y114.435 E.72644
G1 X127.319 Y114.435 E.01663
G1 X111.264 Y130.49 E.70291
G1 X111.264 Y129.952 E.01663
G1 X126.781 Y114.435 E.67939
G1 X126.244 Y114.435 E.01663
G1 X111.264 Y129.415 E.65586
G1 X111.264 Y128.878 E.01663
G1 X125.707 Y114.435 E.63234
G1 X125.169 Y114.435 E.01663
G1 X111.264 Y128.34 E.60881
G1 X111.264 Y127.803 E.01663
G1 X124.632 Y114.435 E.58529
G1 X124.095 Y114.435 E.01663
G1 X111.264 Y127.266 E.56176
G1 X111.264 Y126.728 E.01663
G1 X123.557 Y114.435 E.53824
G1 X123.02 Y114.435 E.01663
G1 X111.264 Y126.191 E.51471
G1 X111.264 Y125.654 E.01663
G1 X122.483 Y114.435 E.49119
G1 X121.946 Y114.435 E.01663
G1 X111.264 Y125.117 E.46766
G1 X111.264 Y124.579 E.01663
G1 X121.408 Y114.435 E.44414
G1 X120.871 Y114.435 E.01663
G1 X111.264 Y124.042 E.42061
G1 X111.264 Y123.505 E.01663
G1 X120.334 Y114.435 E.39709
G1 X119.796 Y114.435 E.01663
G1 X111.264 Y122.967 E.37356
G1 X111.264 Y122.43 E.01663
G1 X119.259 Y114.435 E.35004
G1 X118.722 Y114.435 E.01663
G1 X111.264 Y121.893 E.32652
G1 X111.264 Y121.355 E.01663
G1 X118.184 Y114.435 E.30299
G1 X117.647 Y114.435 E.01663
G1 X111.264 Y120.818 E.27947
G1 X111.264 Y120.281 E.01663
G1 X117.11 Y114.435 E.25594
G1 X116.572 Y114.435 E.01663
G1 X111.264 Y119.744 E.23242
G1 X111.264 Y119.206 E.01663
G1 X116.035 Y114.435 E.20889
G1 X115.498 Y114.435 E.01663
G1 X111.264 Y118.669 E.18537
G1 X111.264 Y118.132 E.01663
G1 X114.961 Y114.435 E.16184
G1 X114.423 Y114.435 E.01663
G1 X111.264 Y117.594 E.13832
G1 X111.264 Y117.057 E.01663
G1 X113.886 Y114.435 E.11479
G1 X113.349 Y114.435 E.01663
G1 X111.264 Y116.52 E.09127
G1 X111.264 Y115.982 E.01663
G1 X112.811 Y114.435 E.06774
G1 X112.274 Y114.435 E.01663
G1 X111.264 Y115.445 E.04422
G1 X111.264 Y114.908 E.01663
G1 X111.906 Y114.266 E.02812
M73 P45 R11
G1 X108.95 Y135.745 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.95 Y137.374 E.05401
G1 X110.872 Y135.452 E.09015
G1 X110.872 Y131.9 E.11783
G1 X108.95 Y129.978 E.09015
G1 X108.95 Y129.698 E.0093
G1 X110.872 Y127.776 E.09015
G1 X110.872 Y124.224 E.11783
G1 X108.95 Y122.302 E.09015
G1 X108.95 Y122.022 E.0093
G1 X110.872 Y120.1 E.09015
G1 X110.872 Y116.548 E.11783
G1 X108.95 Y114.626 E.09015
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 2.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 13/150
; update layer progress
M73 L13
M991 S0 P12 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z2.8 I-.372 J1.159 P1  F30000
G1 X136.736 Y123.727 Z2.8
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F15476.087
G1 X136.93 Y123.628 E.00723
G3 X137.676 Y123.417 I1.07 J2.372 E.02582
G1 X137.935 Y123.398 E.00861
G3 X136.683 Y123.755 I.065 J2.601 E.49864
M204 S250
G1 X136.915 Y124.077 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X137.296 Y123.905 E.01283
G3 X137.725 Y123.807 I.703 J2.09 E.01354
G1 X137.945 Y123.79 E.00677
G3 X136.863 Y124.105 I.055 J2.204 E.39065
; WIPE_START
M204 S10000
G1 X137.296 Y123.905 E-.18134
G1 X137.725 Y123.807 E-.16719
G1 X137.945 Y123.79 E-.08378
G1 X138.384 Y123.823 E-.16726
G1 X138.79 Y123.938 E-.16043
; WIPE_END
G1 E-.04 F1800
G1 X142.796 Y130.434 Z3 F30000
G1 X147.398 Y137.898 Z3
G1 Z2.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X145.219 Y137.734 Z3 F30000
G1 Z2.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42285
G1 F15000
G1 X121.92 Y114.435 E1.02011
G1 X121.383 Y114.435 E.01663
G1 X144.512 Y137.565 E1.01268
G1 X143.975 Y137.565 E.01663
G1 X120.845 Y114.435 E1.01268
G1 X120.308 Y114.435 E.01663
G1 X143.437 Y137.565 E1.01268
G1 X142.9 Y137.565 E.01663
G1 X119.771 Y114.435 E1.01268
G1 X119.233 Y114.435 E.01663
G1 X142.363 Y137.565 E1.01268
G1 X141.825 Y137.565 E.01663
G1 X118.696 Y114.435 E1.01268
G1 X118.159 Y114.435 E.01663
G1 X141.288 Y137.565 E1.01268
G1 X140.751 Y137.565 E.01663
G1 X117.621 Y114.435 E1.01268
G1 X117.084 Y114.435 E.01663
G1 X140.213 Y137.565 E1.01268
G1 X139.676 Y137.565 E.01663
G1 X116.547 Y114.435 E1.01268
G1 X116.01 Y114.435 E.01663
G1 X139.139 Y137.565 E1.01268
G1 X138.602 Y137.565 E.01663
G1 X115.472 Y114.435 E1.01268
G1 X114.935 Y114.435 E.01663
G1 X138.064 Y137.565 E1.01268
G1 X137.527 Y137.565 E.01663
G1 X114.398 Y114.435 E1.01268
G1 X113.86 Y114.435 E.01663
G1 X136.99 Y137.565 E1.01268
G1 X136.452 Y137.565 E.01663
G1 X113.323 Y114.435 E1.01268
G1 X112.786 Y114.435 E.01663
G1 X135.915 Y137.565 E1.01268
G1 X135.378 Y137.565 E.01663
G1 X112.248 Y114.435 E1.01268
G1 X111.711 Y114.435 E.01663
G1 X134.84 Y137.565 E1.01268
G1 X134.303 Y137.565 E.01663
G1 X111.264 Y114.526 E1.00872
G1 X111.264 Y115.063 E.01663
G1 X133.766 Y137.565 E.98519
G1 X133.229 Y137.565 E.01663
G1 X111.264 Y115.6 E.96167
G1 X111.264 Y116.138 E.01663
G1 X132.691 Y137.565 E.93814
G1 X132.154 Y137.565 E.01663
G1 X111.264 Y116.675 E.91462
G1 X111.264 Y117.212 E.01663
G1 X131.617 Y137.565 E.89109
G1 X131.079 Y137.565 E.01663
M73 P45 R10
G1 X111.264 Y117.75 E.86757
G1 X111.264 Y118.287 E.01663
G1 X130.542 Y137.565 E.84405
G1 X130.005 Y137.565 E.01663
G1 X111.264 Y118.824 E.82052
G1 X111.264 Y119.361 E.01663
G1 X129.467 Y137.565 E.797
G1 X128.93 Y137.565 E.01663
G1 X111.264 Y119.899 E.77347
G1 X111.264 Y120.436 E.01663
G1 X128.393 Y137.565 E.74995
G1 X127.856 Y137.565 E.01663
G1 X111.264 Y120.973 E.72642
G1 X111.264 Y121.511 E.01663
G1 X127.318 Y137.565 E.7029
G1 X126.781 Y137.565 E.01663
G1 X111.264 Y122.048 E.67937
G1 X111.264 Y122.585 E.01663
G1 X126.244 Y137.565 E.65585
G1 X125.706 Y137.565 E.01663
G1 X111.264 Y123.123 E.63232
G1 X111.264 Y123.66 E.01663
G1 X125.169 Y137.565 E.6088
G1 X124.632 Y137.565 E.01663
G1 X111.264 Y124.197 E.58527
G1 X111.264 Y124.735 E.01663
G1 X124.094 Y137.565 E.56175
G1 X123.557 Y137.565 E.01663
G1 X111.264 Y125.272 E.53822
G1 X111.264 Y125.809 E.01663
G1 X123.02 Y137.565 E.5147
G1 X122.483 Y137.565 E.01663
G1 X111.264 Y126.346 E.49117
G1 X111.264 Y126.884 E.01663
G1 X121.945 Y137.565 E.46765
G1 X121.408 Y137.565 E.01663
G1 X111.264 Y127.421 E.44412
G1 X111.264 Y127.958 E.01663
G1 X120.871 Y137.565 E.4206
G1 X120.333 Y137.565 E.01663
G1 X111.264 Y128.496 E.39707
G1 X111.264 Y129.033 E.01663
G1 X119.796 Y137.565 E.37355
G1 X119.259 Y137.565 E.01663
G1 X111.264 Y129.57 E.35002
G1 X111.264 Y130.108 E.01663
G1 X118.721 Y137.565 E.3265
G1 X118.184 Y137.565 E.01663
G1 X111.264 Y130.645 E.30297
G1 X111.264 Y131.182 E.01663
G1 X117.647 Y137.565 E.27945
G1 X117.109 Y137.565 E.01663
G1 X111.264 Y131.719 E.25592
G1 X111.264 Y132.257 E.01663
G1 X116.572 Y137.565 E.2324
G1 X116.035 Y137.565 E.01663
G1 X111.264 Y132.794 E.20887
G1 X111.264 Y133.331 E.01663
G1 X115.498 Y137.565 E.18535
G1 X114.96 Y137.565 E.01663
G1 X111.264 Y133.869 E.16182
G1 X111.264 Y134.406 E.01663
G1 X114.423 Y137.565 E.1383
G1 X113.886 Y137.565 E.01663
G1 X111.264 Y134.943 E.11477
G1 X111.264 Y135.481 E.01663
G1 X113.348 Y137.565 E.09125
G1 X112.811 Y137.565 E.01663
G1 X111.264 Y136.018 E.06772
G1 X111.264 Y136.555 E.01663
G1 X112.274 Y137.565 E.0442
G1 X111.736 Y137.565 E.01663
G1 X111.095 Y136.923 E.0281
G1 X108.95 Y116.255 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.95 Y114.626 E.05401
G1 X110.872 Y116.548 E.09015
G1 X110.872 Y120.1 E.11782
G1 X108.95 Y122.022 E.09016
G1 X108.95 Y122.302 E.0093
G1 X110.872 Y124.224 E.09015
G1 X110.872 Y127.776 E.11782
G1 X108.95 Y129.698 E.09015
G1 X108.95 Y129.978 E.0093
G1 X110.872 Y131.9 E.09015
G1 X110.872 Y135.452 E.11782
G1 X108.95 Y137.374 E.09015
G1 X108.95 Y135.745 E.05401
G1 X147.234 Y131.69 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42285
G1 F15000
G1 X140.85 Y125.306 E.27955
G3 X140.927 Y125.921 I-2.563 J.637 E.01924
G1 X147.065 Y132.058 E.26871
G1 X147.065 Y132.595 E.01663
G1 X140.904 Y126.435 E.26973
G3 X140.801 Y126.869 I-4.173 J-.759 E.01383
G1 X147.065 Y133.133 E.27424
G1 X147.065 Y133.67 E.01663
G1 X140.653 Y127.258 E.28074
G3 X140.458 Y127.601 I-3.723 J-1.883 E.01221
G1 X147.065 Y134.207 E.28925
G1 X147.065 Y134.744 E.01663
G1 X140.228 Y127.908 E.29934
G3 X139.964 Y128.181 I-1.498 J-1.181 E.01178
G1 X147.065 Y135.282 E.31089
G1 X147.065 Y135.819 E.01663
G1 X139.663 Y128.417 E.32407
G3 X139.325 Y128.617 I-1.166 J-1.591 E.01217
G1 X147.065 Y136.356 E.33887
G1 X147.065 Y136.894 E.01663
G1 X138.949 Y128.778 E.35533
G3 X138.52 Y128.886 I-1.159 J-3.69 E.01371
G1 X147.065 Y137.431 E.37411
G1 X147.065 Y137.565 E.00414
G1 X146.661 Y137.565 E.01249
M73 P46 R10
G1 X138.031 Y128.935 E.37786
G3 X137.439 Y128.88 I.008 J-3.34 E.01841
G1 X146.124 Y137.565 E.38023
G1 X145.586 Y137.565 E.01663
G1 X122.457 Y114.435 E1.01268
G1 X122.994 Y114.435 E.01663
G1 X135.118 Y126.559 E.53082
G3 X135.07 Y125.974 I2.283 J-.483 E.01824
G1 X123.532 Y114.435 E.50519
G1 X124.069 Y114.435 E.01663
G1 X135.113 Y125.479 E.48354
G3 X135.223 Y125.052 I2.188 J.336 E.01368
G1 X124.606 Y114.435 E.46484
G1 X125.144 Y114.435 E.01663
G1 X135.382 Y124.674 E.44829
G3 X135.584 Y124.338 I1.783 J.838 E.01215
G1 X125.681 Y114.435 E.43357
G1 X126.218 Y114.435 E.01663
G1 X135.819 Y124.036 E.42036
G3 X136.091 Y123.771 I3.018 J2.822 E.01177
G1 X126.756 Y114.435 E.40875
G1 X127.293 Y114.435 E.01663
G1 X136.4 Y123.542 E.39873
G3 X136.743 Y123.348 I1.14 J1.62 E.01223
G1 X127.83 Y114.435 E.39025
G1 X128.367 Y114.435 E.01663
G1 X137.13 Y123.198 E.38366
G3 X137.568 Y123.098 I.718 J2.137 E.01391
G1 X128.905 Y114.435 E.37929
G1 X129.442 Y114.435 E.01663
G1 X138.075 Y123.068 E.37797
G3 X138.694 Y123.15 I-.077 J2.96 E.01938
G1 X129.979 Y114.435 E.38157
G1 X130.517 Y114.435 E.01663
G1 X147.065 Y130.983 E.72453
G1 X147.065 Y130.446 E.01663
G1 X131.054 Y114.435 E.701
G1 X131.591 Y114.435 E.01663
G1 X147.065 Y129.909 E.67748
G1 X147.065 Y129.371 E.01663
G1 X132.129 Y114.435 E.65395
G1 X132.666 Y114.435 E.01663
G1 X147.065 Y128.834 E.63043
G1 X147.065 Y128.297 E.01663
G1 X133.203 Y114.435 E.6069
G1 X133.74 Y114.435 E.01663
G1 X147.065 Y127.76 E.58338
G1 X147.065 Y127.222 E.01663
G1 X134.278 Y114.435 E.55985
G1 X134.815 Y114.435 E.01663
G1 X147.065 Y126.685 E.53633
G1 X147.065 Y126.148 E.01663
G1 X135.352 Y114.435 E.5128
G1 X135.89 Y114.435 E.01663
G1 X147.065 Y125.61 E.48928
G1 X147.065 Y125.073 E.01663
G1 X136.427 Y114.435 E.46575
G1 X136.964 Y114.435 E.01663
G1 X147.065 Y124.536 E.44223
G1 X147.065 Y123.998 E.01663
G1 X137.502 Y114.435 E.4187
G1 X138.039 Y114.435 E.01663
G1 X147.065 Y123.461 E.39518
G1 X147.065 Y122.924 E.01663
G1 X138.576 Y114.435 E.37165
G1 X139.114 Y114.435 E.01663
G1 X147.065 Y122.387 E.34813
G1 X147.065 Y121.849 E.01663
G1 X139.651 Y114.435 E.3246
G1 X140.188 Y114.435 E.01663
G1 X147.065 Y121.312 E.30108
G1 X147.065 Y120.775 E.01663
G1 X140.725 Y114.435 E.27755
G1 X141.263 Y114.435 E.01663
G1 X147.065 Y120.237 E.25403
G1 X147.065 Y119.7 E.01663
G1 X141.8 Y114.435 E.2305
G1 X142.337 Y114.435 E.01663
G1 X147.065 Y119.163 E.20698
G1 X147.065 Y118.625 E.01663
G1 X142.875 Y114.435 E.18346
G1 X143.412 Y114.435 E.01663
G1 X147.065 Y118.088 E.15993
G1 X147.065 Y117.551 E.01663
G1 X143.949 Y114.435 E.13641
G1 X144.487 Y114.435 E.01663
G1 X147.065 Y117.013 E.11288
G1 X147.065 Y116.476 E.01663
G1 X145.024 Y114.435 E.08936
G1 X145.561 Y114.435 E.01663
G1 X147.065 Y115.939 E.06583
G1 X147.065 Y115.402 E.01663
G1 X146.098 Y114.435 E.04231
G1 X146.636 Y114.435 E.01663
G1 X147.234 Y115.034 E.02621
; CHANGE_LAYER
; Z_HEIGHT: 2.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15000
G1 X146.636 Y114.435 E-.32171
G1 X146.098 Y114.435 E-.20418
G1 X146.534 Y114.871 E-.23412
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 14/150
; update layer progress
M73 L14
M991 S0 P13 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3 I-.816 J-.903 P1  F30000
G1 X136.732 Y123.729 Z3
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X136.93 Y123.628 E.00736
G3 X137.676 Y123.417 I1.07 J2.371 E.02582
G1 X137.935 Y123.398 E.00861
G3 X136.679 Y123.757 I.065 J2.601 E.49847
M204 S250
G1 X136.912 Y124.078 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X137.296 Y123.905 E.01295
G3 X137.725 Y123.807 I.703 J2.09 E.01354
G1 X137.945 Y123.79 E.00677
G3 X136.86 Y124.107 I.055 J2.204 E.39053
; WIPE_START
M204 S10000
G1 X137.296 Y123.905 E-.1828
G1 X137.725 Y123.807 E-.16717
G1 X137.945 Y123.79 E-.08377
G1 X138.384 Y123.823 E-.16725
G1 X138.787 Y123.937 E-.15901
; WIPE_END
G1 E-.04 F1800
G1 X142.793 Y130.433 Z3.2 F30000
G1 X147.398 Y137.898 Z3.2
G1 Z2.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.602 Y137.898 E1.28693
G1 X108.602 Y114.102 E.78935
G1 X147.398 Y114.102 E1.28693
G1 X147.398 Y137.838 E.78736
M204 S250
G1 X147.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.47 Y137.734 Z3.2 F30000
G1 Z2.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.42087
G1 F15000
G1 X147.065 Y137.14 E.02589
G1 X147.065 Y136.605 E.01646
G1 X146.105 Y137.565 E.04178
G1 X145.571 Y137.565 E.01646
G1 X147.065 Y136.071 E.06506
G1 X147.065 Y135.536 E.01646
G1 X145.036 Y137.565 E.08834
G1 X144.502 Y137.565 E.01646
G1 X147.065 Y135.002 E.11162
G1 X147.065 Y134.467 E.01646
G1 X143.967 Y137.565 E.1349
G1 X143.433 Y137.565 E.01646
G1 X147.065 Y133.933 E.15818
G1 X147.065 Y133.398 E.01646
G1 X142.898 Y137.565 E.18146
G1 X142.364 Y137.565 E.01646
G1 X147.065 Y132.864 E.20474
G1 X147.065 Y132.329 E.01646
G1 X141.829 Y137.565 E.22802
G1 X141.295 Y137.565 E.01646
G1 X147.065 Y131.795 E.2513
G1 X147.065 Y131.26 E.01646
G1 X140.76 Y137.565 E.27458
G1 X140.226 Y137.565 E.01646
G1 X147.065 Y130.726 E.29786
G1 X147.065 Y130.191 E.01646
G1 X139.691 Y137.565 E.32114
G1 X139.157 Y137.565 E.01646
G1 X147.065 Y129.657 E.34442
G1 X147.065 Y129.122 E.01646
G1 X138.622 Y137.565 E.3677
G1 X138.088 Y137.565 E.01646
G1 X147.065 Y128.588 E.39099
G1 X147.065 Y128.053 E.01646
G1 X137.553 Y137.565 E.41427
G1 X137.019 Y137.565 E.01646
G1 X147.065 Y127.519 E.43755
G1 X147.065 Y126.984 E.01646
G1 X136.484 Y137.565 E.46083
G1 X135.95 Y137.565 E.01646
G1 X147.065 Y126.45 E.48411
G1 X147.065 Y125.915 E.01646
G1 X135.415 Y137.565 E.50739
G1 X134.881 Y137.565 E.01646
G1 X147.065 Y125.381 E.53067
G1 X147.065 Y124.846 E.01646
G1 X134.346 Y137.565 E.55395
G1 X133.812 Y137.565 E.01646
G1 X147.065 Y124.312 E.57723
G1 X147.065 Y123.777 E.01646
G1 X133.277 Y137.565 E.60051
G1 X132.743 Y137.565 E.01646
G1 X147.065 Y123.243 E.62379
G1 X147.065 Y122.708 E.01646
G1 X132.208 Y137.565 E.64707
G1 X131.674 Y137.565 E.01646
G1 X147.065 Y122.174 E.67035
G1 X147.065 Y121.639 E.01646
G1 X131.139 Y137.565 E.69363
G1 X130.605 Y137.565 E.01646
G1 X147.065 Y121.105 E.71691
G1 X147.065 Y120.57 E.01646
G1 X140.818 Y126.817 E.27205
G2 X140.928 Y126.173 I-2.942 J-.831 E.02015
G1 X147.065 Y120.036 E.26729
G1 X147.065 Y119.501 E.01646
G1 X140.914 Y125.652 E.26791
G2 X140.825 Y125.207 I-2.273 J.223 E.01401
G1 X147.065 Y118.967 E.27179
G1 X147.065 Y118.432 E.01646
G1 X140.683 Y124.814 E.27795
G2 X140.498 Y124.464 I-1.84 J.748 E.0122
G1 X147.065 Y117.898 E.28599
G1 X147.065 Y117.363 E.01646
G1 X140.278 Y124.15 E.2956
G2 X140.021 Y123.872 I-3.199 J2.698 E.01165
G1 X147.065 Y116.829 E.30678
G1 X147.065 Y116.294 E.01646
G1 X139.728 Y123.631 E.31955
G2 X139.402 Y123.423 I-1.204 J1.526 E.01194
G1 X147.065 Y115.76 E.33376
G1 X147.065 Y115.225 E.01646
G1 X139.036 Y123.254 E.34969
G2 X138.622 Y123.134 I-.809 J2.008 E.0133
G1 X147.065 Y114.691 E.36773
G1 X147.065 Y114.435 E.00787
G1 X146.786 Y114.435 E.00859
G1 X138.151 Y123.07 E.37609
G2 X137.593 Y123.094 I-.136 J3.372 E.01723
G1 X146.251 Y114.435 E.37712
G1 X145.717 Y114.435 E.01646
G1 X136.852 Y123.3 E.3861
G2 X135.308 Y124.844 I1.143 J2.687 E.06893
G1 X122.587 Y137.565 E.55405
G1 X123.122 Y137.565 E.01646
G1 X135.096 Y125.591 E.52152
G2 X135.071 Y126.15 I2.917 J.409 E.01727
G1 X123.656 Y137.565 E.49717
G1 X124.191 Y137.565 E.01646
G1 X135.132 Y126.623 E.47656
G2 X135.255 Y127.035 I2.115 J-.409 E.01325
G1 X124.725 Y137.565 E.45864
G1 X125.26 Y137.565 E.01646
G1 X135.421 Y127.404 E.44256
G2 X135.63 Y127.729 I1.724 J-.882 E.01191
G1 X125.794 Y137.565 E.4284
G1 X126.329 Y137.565 E.01646
G1 X135.873 Y128.02 E.41572
G2 X136.15 Y128.279 I1.43 J-1.25 E.01167
G1 X126.863 Y137.565 E.40446
G1 X127.398 Y137.565 E.01646
G1 X136.463 Y128.499 E.39484
G2 X136.814 Y128.683 I1.093 J-1.665 E.01222
G1 X127.932 Y137.565 E.38686
G1 X128.467 Y137.565 E.01646
G1 X137.205 Y128.827 E.38058
G2 X137.654 Y128.912 I.653 J-2.202 E.0141
G1 X129.001 Y137.565 E.37685
G1 X129.536 Y137.565 E.01646
G1 X138.172 Y128.928 E.37617
G2 X138.819 Y128.816 I-.18 J-2.966 E.02024
G1 X129.901 Y137.734 E.38843
G1 X121.883 Y137.734 F30000
G1 F15000
G1 X145.182 Y114.435 E1.01479
G1 X144.648 Y114.435 E.01646
G1 X121.518 Y137.565 E1.0074
G1 X120.984 Y137.565 E.01646
G1 X144.113 Y114.435 E1.0074
G1 X143.579 Y114.435 E.01646
G1 X120.449 Y137.565 E1.0074
G1 X119.915 Y137.565 E.01646
G1 X143.044 Y114.435 E1.0074
G1 X142.51 Y114.435 E.01646
G1 X119.38 Y137.565 E1.0074
G1 X118.846 Y137.565 E.01646
G1 X141.975 Y114.435 E1.0074
G1 X141.441 Y114.435 E.01646
G1 X118.311 Y137.565 E1.0074
G1 X117.777 Y137.565 E.01646
G1 X140.906 Y114.435 E1.0074
G1 X140.372 Y114.435 E.01646
G1 X117.242 Y137.565 E1.0074
G1 X116.708 Y137.565 E.01646
G1 X139.837 Y114.435 E1.0074
G1 X139.303 Y114.435 E.01646
G1 X116.173 Y137.565 E1.0074
G1 X115.639 Y137.565 E.01646
G1 X138.768 Y114.435 E1.0074
G1 X138.234 Y114.435 E.01646
M73 P47 R10
G1 X115.104 Y137.565 E1.0074
G1 X114.57 Y137.565 E.01646
G1 X137.699 Y114.435 E1.0074
G1 X137.165 Y114.435 E.01646
G1 X114.035 Y137.565 E1.0074
G1 X113.501 Y137.565 E.01646
G1 X136.63 Y114.435 E1.0074
G1 X136.096 Y114.435 E.01646
G1 X112.966 Y137.565 E1.0074
G1 X112.432 Y137.565 E.01646
G1 X135.561 Y114.435 E1.0074
G1 X135.027 Y114.435 E.01646
G1 X111.897 Y137.565 E1.0074
G1 X111.363 Y137.565 E.01646
G1 X134.492 Y114.435 E1.0074
G1 X133.958 Y114.435 E.01646
G1 X111.04 Y137.353 E.99816
G1 X111.04 Y136.818 E.01646
G1 X133.423 Y114.435 E.97488
G1 X132.889 Y114.435 E.01646
G1 X111.04 Y136.284 E.9516
G1 X111.04 Y135.749 E.01646
G1 X132.354 Y114.435 E.92832
G1 X131.82 Y114.435 E.01646
G1 X111.04 Y135.215 E.90504
G1 X111.04 Y134.68 E.01646
G1 X131.285 Y114.435 E.88176
G1 X130.751 Y114.435 E.01646
G1 X111.04 Y134.146 E.85848
G1 X111.04 Y133.611 E.01646
G1 X130.216 Y114.435 E.8352
G1 X129.682 Y114.435 E.01646
G1 X111.04 Y133.077 E.81192
G1 X111.04 Y132.542 E.01646
G1 X129.147 Y114.435 E.78864
G1 X128.613 Y114.435 E.01646
G1 X111.04 Y132.008 E.76536
G1 X111.04 Y131.473 E.01646
G1 X128.078 Y114.435 E.74208
G1 X127.544 Y114.435 E.01646
G1 X111.04 Y130.939 E.7188
G1 X111.04 Y130.404 E.01646
G1 X127.009 Y114.435 E.69552
G1 X126.475 Y114.435 E.01646
G1 X111.04 Y129.87 E.67224
G1 X111.04 Y129.335 E.01646
G1 X125.94 Y114.435 E.64896
G1 X125.406 Y114.435 E.01646
G1 X111.04 Y128.801 E.62568
G1 X111.04 Y128.266 E.01646
G1 X124.871 Y114.435 E.6024
G1 X124.337 Y114.435 E.01646
G1 X111.04 Y127.732 E.57912
G1 X111.04 Y127.197 E.01646
G1 X123.802 Y114.435 E.55584
G1 X123.268 Y114.435 E.01646
G1 X111.04 Y126.663 E.53256
G1 X111.04 Y126.128 E.01646
G1 X122.733 Y114.435 E.50928
G1 X122.199 Y114.435 E.01646
G1 X111.04 Y125.594 E.486
G1 X111.04 Y125.059 E.01646
G1 X121.664 Y114.435 E.46272
G1 X121.13 Y114.435 E.01646
G1 X111.04 Y124.525 E.43944
G1 X111.04 Y123.99 E.01646
G1 X120.595 Y114.435 E.41616
G1 X120.061 Y114.435 E.01646
G1 X111.04 Y123.456 E.39288
G1 X111.04 Y122.921 E.01646
G1 X119.526 Y114.435 E.3696
G1 X118.992 Y114.435 E.01646
G1 X111.04 Y122.386 E.34632
G1 X111.04 Y121.852 E.01646
G1 X118.457 Y114.435 E.32303
G1 X117.923 Y114.435 E.01646
G1 X111.04 Y121.317 E.29975
G1 X111.04 Y120.783 E.01646
G1 X117.388 Y114.435 E.27647
G1 X116.854 Y114.435 E.01646
G1 X111.04 Y120.248 E.25319
G1 X111.04 Y119.714 E.01646
G1 X116.319 Y114.435 E.22991
G1 X115.785 Y114.435 E.01646
G1 X111.04 Y119.179 E.20663
G1 X111.04 Y118.645 E.01646
G1 X115.25 Y114.435 E.18335
G1 X114.716 Y114.435 E.01646
G1 X111.04 Y118.11 E.16007
G1 X111.04 Y117.576 E.01646
G1 X114.181 Y114.435 E.13679
G1 X113.647 Y114.435 E.01646
G1 X111.04 Y117.041 E.11351
G1 X111.04 Y116.507 E.01646
G1 X113.112 Y114.435 E.09023
G1 X112.578 Y114.435 E.01646
G1 X111.04 Y115.972 E.06695
G1 X111.04 Y115.438 E.01646
G1 X112.043 Y114.435 E.04367
G1 X111.509 Y114.435 E.01646
G1 X110.871 Y115.073 E.02778
G1 X108.95 Y135.745 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.95 Y137.374 E.05401
G1 X110.648 Y135.676 E.07965
G1 X110.648 Y131.676 E.13268
G1 X108.95 Y129.978 E.07965
G1 X108.95 Y129.698 E.0093
G1 X110.648 Y128 E.07965
G1 X110.648 Y124 E.13268
G1 X108.95 Y122.302 E.07965
G1 X108.95 Y122.022 E.0093
G1 X110.648 Y120.324 E.07965
G1 X110.648 Y116.324 E.13268
G1 X108.95 Y114.626 E.07965
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 3
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 15/150
; update layer progress
M73 L15
M991 S0 P14 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.2 I-.383 J1.155 P1  F30000
G1 X136.912 Y124.085 Z3.2
G1 Z3
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X136.992 Y124.033 E.00291
G3 X137.725 Y123.807 I1.008 J1.965 E.02371
G1 X137.945 Y123.79 E.00678
G3 X136.622 Y124.272 I.055 J2.208 E.38243
G1 X136.862 Y124.117 E.00876
; WIPE_START
M204 S10000
G1 X136.992 Y124.033 E-.05879
G1 X137.299 Y123.904 E-.12658
G1 X137.725 Y123.807 E-.16621
G1 X137.945 Y123.79 E-.08379
G1 X138.384 Y123.823 E-.16726
G1 X138.783 Y123.936 E-.15738
; WIPE_END
G1 E-.04 F1800
G1 X131.978 Y127.393 Z3.4 F30000
G1 X111.3 Y137.898 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.602 Y137.898 E.08948
G1 X108.602 Y114.102 E.78935
G1 X111.3 Y114.102 E.08948
G1 X111.3 Y137.838 E.78736
; WIPE_START
G1 X109.3 Y137.882 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X116.932 Y137.963 Z3.4 F30000
G1 X147.79 Y138.29 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F12000
M204 S5000
G1 X108.21 Y138.29 E1.21618
G1 X108.21 Y113.71 E.75528
G1 X147.79 Y113.71 E1.21618
G1 X147.79 Y138.23 E.75343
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
G1 X145.79 Y138.233 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X146.205 Y130.612 Z3.4 F30000
G1 X147.113 Y113.917 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Top surface
G1 F12000
M204 S2000
G1 X147.583 Y114.387 E.02041
G1 X147.583 Y114.92
G1 X146.58 Y113.917 E.04359
G1 X146.046 Y113.917
G1 X147.583 Y115.454 E.06676
G1 X147.583 Y115.987
G1 X145.513 Y113.917 E.08993
G1 X144.98 Y113.917
G1 X147.583 Y116.52 E.1131
G1 X147.583 Y117.053
G1 X144.447 Y113.917 E.13628
G1 X143.913 Y113.917
G1 X147.583 Y117.587 E.15945
G1 X147.583 Y118.12
G1 X143.38 Y113.917 E.18262
G1 X142.847 Y113.917
G1 X147.583 Y118.653 E.20579
G1 X147.583 Y119.186
G1 X142.314 Y113.917 E.22897
G1 X141.78 Y113.917
G1 X147.583 Y119.72 E.25214
G1 X147.583 Y120.253
G1 X141.247 Y113.917 E.27531
G1 X140.714 Y113.917
G1 X147.583 Y120.786 E.29848
G1 X147.583 Y121.319
G1 X140.181 Y113.917 E.32166
G1 X139.647 Y113.917
G1 X147.583 Y121.853 E.34483
G1 X147.583 Y122.386
G1 X139.114 Y113.917 E.368
G1 X138.581 Y113.917
G1 X147.583 Y122.919 E.39117
G1 X147.583 Y123.453
G1 X138.048 Y113.917 E.41435
G1 X137.514 Y113.917
G1 X147.583 Y123.986 E.43752
G1 X147.583 Y124.519
G1 X136.981 Y113.917 E.46069
G1 X136.448 Y113.917
G1 X147.583 Y125.052 E.48387
G1 X147.583 Y125.586
G1 X135.914 Y113.917 E.50704
G1 X135.381 Y113.917
G1 X147.583 Y126.119 E.53021
G1 X147.583 Y126.652
G1 X134.848 Y113.917 E.55338
G1 X134.315 Y113.917
G1 X147.583 Y127.185 E.57656
G1 X147.583 Y127.719
G1 X133.781 Y113.917 E.59973
G1 X133.248 Y113.917
G1 X147.583 Y128.252 E.6229
G1 X147.583 Y128.785
G1 X132.715 Y113.917 E.64607
G1 X132.182 Y113.917
G1 X147.583 Y129.318 E.66925
G1 X147.583 Y129.852
G1 X131.648 Y113.917 E.69242
G1 X131.115 Y113.917
G1 X147.583 Y130.385 E.71559
G1 X147.583 Y130.918
G1 X130.582 Y113.917 E.73876
M73 P48 R10
G1 X130.049 Y113.917
G1 X147.583 Y131.451 E.76194
G1 X147.583 Y131.985
G1 X129.515 Y113.917 E.78511
G1 X128.982 Y113.917
G1 X138.779 Y123.714 E.42572
G1 X138.119 Y123.587
G1 X128.449 Y113.917 E.42021
G1 X127.916 Y113.917
G1 X137.614 Y123.616 E.42145
G1 X137.188 Y123.723
G1 X127.382 Y113.917 E.42612
G1 X126.849 Y113.917
G1 X136.823 Y123.891 E.43341
G1 X136.502 Y124.103
G1 X126.316 Y113.917 E.44262
G1 X125.783 Y113.917
G1 X136.226 Y124.361 E.45383
G1 X135.99 Y124.658
G1 X125.249 Y113.917 E.46673
G1 X124.716 Y113.917
G1 X135.8 Y125.002 E.48167
G1 X135.662 Y125.396
G1 X124.183 Y113.917 E.49882
G1 X123.65 Y113.917
G1 X135.589 Y125.857 E.51884
G1 X135.622 Y126.423
G1 X123.116 Y113.917 E.54341
G1 X122.583 Y113.917
G1 X135.962 Y127.297 E.58139
; WIPE_START
M204 S10000
G1 X134.548 Y125.882 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.287 Y125.223 Z3.4 F30000
G1 Z3
G1 E.8 F1800
G1 F12000
M204 S2000
G1 X147.583 Y132.518 E.31701
G1 X147.583 Y133.051
G1 X140.415 Y125.883 E.31147
G1 X140.385 Y126.387
G1 X147.583 Y133.584 E.31275
G1 X147.583 Y134.118
G1 X140.277 Y126.812 E.31747
G1 X140.109 Y127.177
G1 X147.583 Y134.651 E.32478
G1 X147.583 Y135.184
G1 X139.896 Y127.497 E.33402
G1 X139.639 Y127.774
G1 X147.583 Y135.717 E.34517
G1 X147.583 Y136.251
G1 X139.341 Y128.009 E.35815
G1 X139 Y128.201
G1 X147.583 Y136.784 E.37296
G1 X147.583 Y137.317
G1 X138.604 Y128.339 E.39016
G1 X138.143 Y128.411
G1 X147.583 Y137.85 E.41019
G1 X147.282 Y138.083
G1 X137.58 Y128.381 E.42158
G1 X136.708 Y128.043
G1 X146.748 Y138.083 E.43628
G1 X146.215 Y138.083
G1 X122.05 Y113.917 E1.0501
G1 X121.517 Y113.917
G1 X145.682 Y138.083 E1.0501
G1 X145.148 Y138.083
G1 X120.983 Y113.917 E1.0501
G1 X120.45 Y113.917
G1 X144.615 Y138.083 E1.0501
G1 X144.082 Y138.083
G1 X119.917 Y113.917 E1.0501
G1 X119.383 Y113.917
G1 X143.549 Y138.083 E1.0501
G1 X143.015 Y138.083
G1 X118.85 Y113.917 E1.0501
G1 X118.317 Y113.917
G1 X142.482 Y138.083 E1.0501
G1 X141.949 Y138.083
G1 X117.784 Y113.917 E1.0501
G1 X117.25 Y113.917
G1 X141.416 Y138.083 E1.0501
G1 X140.882 Y138.083
G1 X116.717 Y113.917 E1.0501
G1 X116.184 Y113.917
G1 X140.349 Y138.083 E1.0501
G1 X139.816 Y138.083
G1 X115.651 Y113.917 E1.0501
G1 X115.117 Y113.917
G1 X139.283 Y138.083 E1.0501
G1 X138.749 Y138.083
G1 X114.584 Y113.917 E1.0501
G1 X114.051 Y113.917
G1 X138.216 Y138.083 E1.0501
G1 X137.683 Y138.083
G1 X113.518 Y113.917 E1.0501
G1 X112.984 Y113.917
G1 X137.15 Y138.083 E1.0501
G1 X136.616 Y138.083
G1 X112.451 Y113.917 E1.0501
G1 X111.918 Y113.917
G1 X136.083 Y138.083 E1.0501
G1 X135.55 Y138.083
G1 X111.522 Y114.055 E1.04412
G1 X111.522 Y114.588
G1 X135.017 Y138.083 E1.02095
G1 X134.483 Y138.083
G1 X111.522 Y115.121 E.99778
G1 X111.522 Y115.655
G1 X133.95 Y138.083 E.9746
G1 X133.417 Y138.083
G1 X111.522 Y116.188 E.95143
G1 X111.522 Y116.721
G1 X132.884 Y138.083 E.92826
G1 X132.35 Y138.083
G1 X111.522 Y117.254 E.90509
G1 X111.522 Y117.788
G1 X131.817 Y138.083 E.88191
G1 X131.284 Y138.083
G1 X111.522 Y118.321 E.85874
G1 X111.522 Y118.854
G1 X130.751 Y138.083 E.83557
G1 X130.217 Y138.083
G1 X111.522 Y119.387 E.81239
G1 X111.522 Y119.921
G1 X129.684 Y138.083 E.78922
G1 X129.151 Y138.083
G1 X111.522 Y120.454 E.76605
G1 X111.522 Y120.987
G1 X128.618 Y138.083 E.74288
M73 P49 R10
G1 X128.084 Y138.083
G1 X111.522 Y121.52 E.7197
G1 X111.522 Y122.054
G1 X127.551 Y138.083 E.69653
G1 X127.018 Y138.083
G1 X111.522 Y122.587 E.67336
G1 X111.522 Y123.12
G1 X126.484 Y138.083 E.65019
G1 X125.951 Y138.083
G1 X111.522 Y123.654 E.62701
G1 X111.522 Y124.187
G1 X125.418 Y138.083 E.60384
G1 X124.885 Y138.083
G1 X111.522 Y124.72 E.58067
G1 X111.522 Y125.253
G1 X124.351 Y138.083 E.5575
G1 X123.818 Y138.083
G1 X111.522 Y125.787 E.53432
G1 X111.522 Y126.32
G1 X123.285 Y138.083 E.51115
G1 X122.752 Y138.083
G1 X111.522 Y126.853 E.48798
G1 X111.522 Y127.386
G1 X122.218 Y138.083 E.46481
G1 X121.685 Y138.083
G1 X111.522 Y127.92 E.44163
G1 X111.522 Y128.453
G1 X121.152 Y138.083 E.41846
G1 X120.619 Y138.083
G1 X111.522 Y128.986 E.39529
G1 X111.522 Y129.519
G1 X120.085 Y138.083 E.37212
G1 X119.552 Y138.083
G1 X111.522 Y130.053 E.34894
G1 X111.522 Y130.586
G1 X119.019 Y138.083 E.32577
G1 X118.486 Y138.083
G1 X111.522 Y131.119 E.3026
G1 X111.522 Y131.652
G1 X117.952 Y138.083 E.27942
G1 X117.419 Y138.083
G1 X111.522 Y132.186 E.25625
G1 X111.522 Y132.719
G1 X116.886 Y138.083 E.23308
G1 X116.353 Y138.083
G1 X111.522 Y133.252 E.20991
G1 X111.522 Y133.785
G1 X115.819 Y138.083 E.18673
G1 X115.286 Y138.083
G1 X111.522 Y134.319 E.16356
G1 X111.522 Y134.852
G1 X114.753 Y138.083 E.14039
G1 X114.22 Y138.083
G1 X111.522 Y135.385 E.11722
G1 X111.522 Y135.918
G1 X113.686 Y138.083 E.09404
G1 X113.153 Y138.083
G1 X111.522 Y136.452 E.07087
G1 X111.522 Y136.985
G1 X112.62 Y138.083 E.0477
G1 X112.087 Y138.083
G1 X111.522 Y137.518 E.02453
; WIPE_START
M204 S10000
G1 X112.087 Y138.083 E-.30331
G1 X112.62 Y138.083 E-.20264
G1 X112.147 Y137.61 E-.25405
; WIPE_END
G1 E-.04 F1800
G1 X119.263 Y134.849 Z3.4 F30000
G1 X136.647 Y128.104 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Gap infill
; LINE_WIDTH: 0.206206
G1 F15000
G1 X136.276 Y127.773 E.00662
G1 X135.961 Y127.43 E.0062
; LINE_WIDTH: 0.204658
G1 X135.963 Y127.393 E.00049
; LINE_WIDTH: 0.174915
G1 X135.973 Y127.286 E.00116
G1 X135.567 Y126.635 F30000
; LINE_WIDTH: 0.115652
G1 F15000
G1 X135.635 Y126.409 E.0014
G1 X135.702 Y126.745 F30000
; LINE_WIDTH: 0.093596
G1 F15000
G3 X135.55 Y126.494 I5.008 J-3.21 E.00121
; WIPE_START
G1 X135.702 Y126.745 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X137.799 Y123.534 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.109991
G1 F15000
G2 X137.638 Y123.615 I1.412 J3.033 E.00099
; WIPE_START
G1 X137.799 Y123.534 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X139.216 Y123.913 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.102597
G1 F15000
G1 X139.11 Y123.831 E.00065
; LINE_WIDTH: 0.13897
G1 X139.011 Y123.763 E.00094
; LINE_WIDTH: 0.189315
G1 X138.912 Y123.695 E.00143
G1 X138.769 Y123.724 E.00175
; WIPE_START
G1 X138.912 Y123.695 E-.41763
G1 X139.011 Y123.763 E-.34237
; WIPE_END
G1 E-.04 F1800
G1 X140.352 Y125.159 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.189145
G1 F15000
G1 X140.278 Y125.05 E.00156
; LINE_WIDTH: 0.154097
G1 X140.202 Y124.937 E.00123
; LINE_WIDTH: 0.112044
G1 X140.089 Y124.785 E.00107
; WIPE_START
G1 X140.202 Y124.937 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X140.486 Y125.812 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.0956765
G1 F15000
G2 X140.381 Y125.606 I-4.033 J1.923 E.00099
; WIPE_START
G1 X140.486 Y125.812 E-.76
; WIPE_END
G1 E-.04 F1800
M73 P50 R10
G1 X138.158 Y128.396 Z3.4 F30000
G1 Z3
G1 E.8 F1800
; LINE_WIDTH: 0.121635
G1 F15000
G1 X137.95 Y128.485 E.00145
; WIPE_START
G1 X138.158 Y128.396 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X130.916 Y130.806 Z3.4 F30000
G1 X110.875 Y137.474 Z3.4
G1 Z3
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.48422
G1 F12000
G1 X110.875 Y114.586 E.82304
G1 X108.95 Y116.255 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F15476.087
G1 X108.95 Y114.626 E.05401
G1 X110.451 Y116.127 E.07041
G1 X110.451 Y120.521 E.14574
G1 X108.95 Y122.022 E.07041
G1 X108.95 Y122.302 E.0093
G1 X110.451 Y123.803 E.07041
G1 X110.451 Y128.197 E.14574
G1 X108.95 Y129.698 E.07041
G1 X108.95 Y129.978 E.0093
G1 X110.451 Y131.479 E.07041
G1 X110.451 Y135.873 E.14574
G1 X108.95 Y137.374 E.07041
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 3.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 16/150
; update layer progress
M73 L16
M991 S0 P15 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.4 I-.357 J1.163 P1  F30000
G1 X111.775 Y137.898 Z3.4
G1 Z3.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3322
G1 X108.602 Y137.898 E.10526
G1 X108.602 Y114.102 E.78935
G1 X111.775 Y114.102 E.10526
G1 X111.775 Y137.838 E.78736
M204 S250
G1 X112.167 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3322
M204 S5000
G1 X108.21 Y138.29 E.1216
G1 X108.21 Y113.71 E.75528
G1 X112.167 Y113.71 E.1216
G1 X112.167 Y138.23 E.75343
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
G1 X110.168 Y138.26 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z3.6 F30000
G1 Z3.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F3322
G1 X108.95 Y137.374 E.05401
G1 X110.3 Y136.024 E.06334
G1 X110.3 Y131.328 E.15575
G1 X108.95 Y129.978 E.06334
G1 X108.95 Y129.698 E.0093
G1 X110.3 Y128.348 E.06334
G1 X110.3 Y123.652 E.15575
G1 X108.95 Y122.302 E.06334
G1 X108.95 Y122.022 E.0093
G1 X110.3 Y120.672 E.06334
G1 X110.3 Y115.976 E.15575
G1 X108.95 Y114.626 E.06334
G1 X108.95 Y116.255 E.05401
G1 X111.383 Y114.84 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3322
G1 X111.383 Y114.494 E.01061
G1 X110.692 Y114.494 E.02123
G1 X110.692 Y137.506 E.70707
G1 X111.383 Y137.506 E.02123
G1 X111.383 Y114.9 E.69461
G1 X111.038 Y137.16 F30000
; LINE_WIDTH: 0.35666
G1 F3322
G1 X111.038 Y114.9 E.56912
; CHANGE_LAYER
; Z_HEIGHT: 3.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X111.038 Y116.9 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 17/150
; update layer progress
M73 L17
M991 S0 P16 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.6 I-1.217 J.018 P1  F30000
G1 X111.345 Y137.898 Z3.6
G1 Z3.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2978
G1 X108.602 Y137.898 E.091
G1 X108.602 Y114.102 E.78935
G1 X111.345 Y114.102 E.091
G1 X111.345 Y137.838 E.78736
M204 S250
G1 X111.737 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2978
M204 S5000
G1 X108.21 Y138.29 E.10839
G1 X108.21 Y113.71 E.75528
G1 X111.737 Y113.71 E.10839
G1 X111.737 Y138.23 E.75343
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
G1 X109.738 Y138.264 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.465 Y130.636 Z3.8 F30000
G1 X108.95 Y116.255 Z3.8
G1 Z3.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2978
G1 X108.95 Y114.626 E.05401
G1 X110.185 Y115.861 E.05792
G1 X110.185 Y120.787 E.16341
G1 X108.95 Y122.022 E.05792
G1 X108.95 Y122.302 E.0093
G1 X110.185 Y123.537 E.05792
G1 X110.185 Y128.463 E.16341
G1 X108.95 Y129.698 E.05792
M73 P50 R9
G1 X108.95 Y129.978 E.0093
G1 X110.185 Y131.213 E.05792
G1 X110.185 Y136.139 E.16341
G1 X108.95 Y137.374 E.05792
G1 X108.95 Y135.745 E.05401
G1 X110.953 Y114.682 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41954
G1 F2978
G1 X110.953 Y114.494 E.00578
G1 X110.577 Y114.494 E.01156
G1 X110.577 Y137.506 E.70624
G1 X110.953 Y137.506 E.01156
G1 X110.953 Y114.742 E.69862
; CHANGE_LAYER
; Z_HEIGHT: 3.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F12000
G1 X110.953 Y116.742 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 18/150
; update layer progress
M73 L18
M991 S0 P17 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z3.8 I-1.217 J.007 P1  F30000
G1 X111.076 Y137.898 Z3.8
G1 Z3.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2566
G1 X108.602 Y137.898 E.08206
G1 X108.602 Y114.102 E.78935
G1 X111.076 Y114.102 E.08206
G1 X111.076 Y137.838 E.78736
M204 S250
G1 X111.468 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2566
M204 S5000
G1 X108.21 Y138.29 E.10011
G1 X108.21 Y113.71 E.75528
G1 X111.468 Y113.71 E.10011
G1 X111.468 Y138.23 E.75343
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
G1 X109.468 Y138.267 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.587 Y137.409 Z4 F30000
G1 Z3.6
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.61424
G1 F2566
G1 X110.587 Y114.651 E1.05948
G1 X108.95 Y135.745 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2566
G1 X108.95 Y137.374 E.05401
G1 X110.097 Y136.227 E.05381
G1 X110.097 Y131.125 E.16922
G1 X108.95 Y129.978 E.05381
G1 X108.95 Y129.698 E.0093
G1 X110.097 Y128.551 E.05381
G1 X110.097 Y123.449 E.16922
G1 X108.95 Y122.302 E.05381
G1 X108.95 Y122.022 E.0093
G1 X110.097 Y120.875 E.05381
G1 X110.097 Y115.773 E.16922
G1 X108.95 Y114.626 E.05381
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 3.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 19/150
; update layer progress
M73 L19
M991 S0 P18 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4 I-1.214 J.088 P1  F30000
G1 X110.879 Y137.898 Z4
G1 Z3.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2523
G1 X108.602 Y137.898 E.07552
G1 X108.602 Y114.102 E.78935
G1 X110.879 Y114.102 E.07552
G1 X110.879 Y137.838 E.78736
M204 S250
G1 X111.271 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2523
M204 S5000
G1 X108.21 Y138.29 E.09405
G1 X108.21 Y113.71 E.75528
G1 X111.271 Y113.71 E.09405
G1 X111.271 Y138.23 E.75343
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
G1 X109.271 Y138.269 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.457 Y137.476 Z4.2 F30000
G1 Z3.8
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.48048
M73 P51 R9
G1 F2523
G1 X110.457 Y114.584 E.8162
G1 X108.95 Y116.255 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2523
G1 X108.95 Y114.626 E.05401
G1 X110.034 Y115.71 E.05085
G1 X110.034 Y120.938 E.17341
G1 X108.95 Y122.022 E.05085
G1 X108.95 Y122.302 E.0093
G1 X110.034 Y123.386 E.05085
G1 X110.034 Y128.614 E.17341
G1 X108.95 Y129.698 E.05085
G1 X108.95 Y129.978 E.0093
G1 X110.034 Y131.062 E.05085
G1 X110.034 Y136.29 E.17341
G1 X108.95 Y137.374 E.05085
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 20/150
; update layer progress
M73 L20
M991 S0 P19 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.2 I-.561 J1.08 P1  F30000
G1 X110.728 Y137.898 Z4.2
G1 Z4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2508
G1 X108.602 Y137.898 E.07052
G1 X108.602 Y114.102 E.78935
G1 X110.728 Y114.102 E.07052
G1 X110.728 Y137.838 E.78736
M204 S250
G1 X111.12 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2508
M204 S5000
G1 X108.21 Y138.29 E.08942
G1 X108.21 Y113.71 E.75528
G1 X111.12 Y113.71 E.08942
G1 X111.12 Y138.23 E.75343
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
G1 X109.12 Y138.271 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.361 Y137.531 Z4.4 F30000
G1 Z4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.38292
G1 F2508
G1 X110.361 Y114.529 E.63726
G1 X108.95 Y135.745 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2508
G1 X108.95 Y137.374 E.05401
G1 X109.993 Y136.331 E.04892
G1 X109.993 Y131.021 E.17614
G1 X108.95 Y129.978 E.04892
G1 X108.95 Y129.698 E.0093
G1 X109.993 Y128.655 E.04892
G1 X109.993 Y123.345 E.17614
G1 X108.95 Y122.302 E.04892
G1 X108.95 Y122.022 E.0093
G1 X109.993 Y120.979 E.04892
G1 X109.993 Y115.669 E.17614
G1 X108.95 Y114.626 E.04892
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 21/150
; update layer progress
M73 L21
M991 S0 P20 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.4 I-1.215 J.074 P1  F30000
G1 X110.613 Y137.898 Z4.4
G1 Z4.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2167
G1 X108.602 Y137.898 E.06669
G1 X108.602 Y114.102 E.78935
G1 X110.613 Y114.102 E.06669
G1 X110.613 Y137.838 E.78736
M204 S250
G1 X111.005 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2167
M204 S5000
G1 X108.21 Y138.29 E.08587
G1 X108.21 Y113.71 E.75528
G1 X111.005 Y113.71 E.08587
G1 X111.005 Y138.23 E.75343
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
G1 X109.005 Y138.273 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.986 Y130.64 Z4.6 F30000
G1 X108.95 Y116.255 Z4.6
G1 Z4.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2167
G1 X108.95 Y114.626 E.05401
G1 X110.264 Y115.94 E.06164
G1 X110.264 Y120.708 E.15815
G1 X108.95 Y122.022 E.06164
G1 X108.95 Y122.302 E.0093
G1 X110.264 Y123.616 E.06164
G1 X110.264 Y128.384 E.15815
G1 X108.95 Y129.698 E.06164
G1 X108.95 Y129.978 E.0093
G1 X110.264 Y131.292 E.06164
G1 X110.264 Y136.06 E.15815
G1 X108.95 Y137.374 E.06164
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 22/150
; update layer progress
M73 L22
M991 S0 P21 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.6 I-.626 J1.044 P1  F30000
G1 X110.525 Y137.898 Z4.6
G1 Z4.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2113
G1 X108.602 Y137.898 E.06379
G1 X108.602 Y114.102 E.78935
G1 X110.525 Y114.102 E.06379
G1 X110.525 Y137.838 E.78736
M204 S250
G1 X110.917 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2113
M204 S5000
G1 X108.21 Y138.29 E.08318
G1 X108.21 Y113.71 E.75528
G1 X110.917 Y113.71 E.08318
G1 X110.917 Y138.23 E.75343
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
G1 X108.918 Y138.274 E-.76
; WIPE_END
M73 P52 R9
G1 E-.04 F1800
G1 X108.95 Y135.745 Z4.8 F30000
G1 Z4.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2113
G1 X108.95 Y137.374 E.05401
G1 X110.177 Y136.147 E.05753
G1 X110.177 Y131.205 E.16396
G1 X108.95 Y129.978 E.05753
G1 X108.95 Y129.698 E.0093
G1 X110.177 Y128.471 E.05753
G1 X110.177 Y123.529 E.16396
G1 X108.95 Y122.302 E.05753
G1 X108.95 Y122.022 E.0093
G1 X110.177 Y120.795 E.05753
G1 X110.177 Y115.853 E.16396
G1 X108.95 Y114.626 E.05753
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 23/150
; update layer progress
M73 L23
M991 S0 P22 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z4.8 I-1.215 J.066 P1  F30000
G1 X110.462 Y137.898 Z4.8
G1 Z4.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2152
G1 X108.602 Y137.898 E.06169
G1 X108.602 Y114.102 E.78935
G1 X110.462 Y114.102 E.06169
G1 X110.462 Y137.838 E.78736
M204 S250
G1 X110.854 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2152
M204 S5000
G1 X108.21 Y138.29 E.08124
G1 X108.21 Y113.71 E.75528
G1 X110.854 Y113.71 E.08124
G1 X110.854 Y138.23 E.75343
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
G1 X108.854 Y138.275 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.888 Y130.643 Z5 F30000
G1 X108.95 Y116.255 Z5
G1 Z4.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2152
G1 X108.95 Y114.626 E.05401
G1 X110.113 Y115.789 E.05457
G1 X110.113 Y120.859 E.16815
G1 X108.95 Y122.022 E.05457
G1 X108.95 Y122.302 E.0093
G1 X110.113 Y123.465 E.05457
G1 X110.114 Y128.535 E.16815
G1 X108.95 Y129.698 E.05457
G1 X108.95 Y129.978 E.0093
G1 X110.113 Y131.141 E.05457
G1 X110.114 Y136.211 E.16815
G1 X108.95 Y137.374 E.05457
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 4.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 24/150
; update layer progress
M73 L24
M991 S0 P23 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5 I-.664 J1.02 P1  F30000
G1 X110.421 Y137.898 Z5
G1 Z4.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2102
G1 X108.602 Y137.898 E.06033
G1 X108.602 Y114.102 E.78935
G1 X110.421 Y114.102 E.06033
G1 X110.421 Y137.838 E.78736
M204 S250
G1 X110.813 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2102
M204 S5000
G1 X108.21 Y138.29 E.07998
G1 X108.21 Y113.71 E.75528
G1 X110.813 Y113.71 E.07998
G1 X110.813 Y138.23 E.75343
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
G1 X108.813 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z5.2 F30000
G1 Z4.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2102
G1 X108.95 Y137.374 E.05401
G1 X110.072 Y136.252 E.05264
G1 X110.072 Y131.1 E.17088
G1 X108.95 Y129.978 E.05264
G1 X108.95 Y129.698 E.0093
G1 X110.072 Y128.576 E.05264
G1 X110.072 Y123.424 E.17088
G1 X108.95 Y122.302 E.05264
G1 X108.95 Y122.022 E.0093
G1 X110.072 Y120.9 E.05264
G1 X110.072 Y115.748 E.17088
G1 X108.95 Y114.626 E.05264
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 25/150
; update layer progress
M73 L25
M991 S0 P24 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5.2 I-1.215 J.063 P1  F30000
G1 X110.4 Y137.898 Z5.2
G1 Z5
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05966
G1 X108.602 Y114.102 E.78935
G1 X110.4 Y114.102 E.05966
G1 X110.4 Y137.838 E.78736
M204 S250
G1 X110.793 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07935
G1 X108.21 Y113.71 E.75528
G1 X110.793 Y113.71 E.07935
G1 X110.793 Y138.23 E.75343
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
M73 P53 R9
G1 F12000
M204 S10000
G1 X108.793 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.848 Y130.644 Z5.4 F30000
G1 X108.95 Y116.255 Z5.4
G1 Z5
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.052 Y115.728 E.05169
G1 X110.052 Y120.92 E.17222
G1 X108.95 Y122.022 E.05169
G1 X108.95 Y122.302 E.0093
G1 X110.052 Y123.404 E.05169
G1 X110.052 Y128.596 E.17222
G1 X108.95 Y129.698 E.05169
G1 X108.95 Y129.978 E.0093
G1 X110.052 Y131.08 E.05169
G1 X110.052 Y136.272 E.17222
G1 X108.95 Y137.374 E.05169
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 26/150
; update layer progress
M73 L26
M991 S0 P25 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z5.4
G1 Z5.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z5.6 F30000
G1 Z5.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 27/150
; update layer progress
M73 L27
M991 S0 P26 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5.6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z5.6
G1 Z5.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z5.8 F30000
G1 X108.95 Y116.255 Z5.8
G1 Z5.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
M73 P54 R9
G1 E-.04 F1800
; layer num/total_layer_count: 28/150
; update layer progress
M73 L28
M991 S0 P27 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z5.8 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z5.8
G1 Z5.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z6 F30000
G1 Z5.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 5.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 29/150
; update layer progress
M73 L29
M991 S0 P28 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z6
G1 Z5.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z6.2 F30000
G1 X108.95 Y116.255 Z6.2
G1 Z5.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 30/150
; update layer progress
M73 L30
M991 S0 P29 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z6.2 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z6.2
G1 Z6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z6.4 F30000
G1 Z6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
M73 P55 R9
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 31/150
; update layer progress
M73 L31
M991 S0 P30 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z6.4 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z6.4
G1 Z6.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z6.6 F30000
G1 X108.95 Y116.255 Z6.6
G1 Z6.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
M73 P55 R8
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 32/150
; update layer progress
M73 L32
M991 S0 P31 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z6.6 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z6.6
G1 Z6.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z6.8 F30000
G1 Z6.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 33/150
; update layer progress
M73 L33
M991 S0 P32 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z6.8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z6.8
G1 Z6.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z7 F30000
G1 X108.95 Y116.255 Z7
G1 Z6.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
M73 P56 R8
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 6.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 34/150
; update layer progress
M73 L34
M991 S0 P33 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z7 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z7
G1 Z6.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z7.2 F30000
G1 Z6.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 7
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 35/150
; update layer progress
M73 L35
M991 S0 P34 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z7.2 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z7.2
G1 Z7
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z7.4 F30000
G1 X108.95 Y116.255 Z7.4
G1 Z7
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 7.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 36/150
; update layer progress
M73 L36
M991 S0 P35 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z7.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z7.4
G1 Z7.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z7.6 F30000
M73 P57 R8
G1 Z7.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 7.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 37/150
; update layer progress
M73 L37
M991 S0 P36 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z7.6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z7.6
G1 Z7.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z7.8 F30000
G1 X108.95 Y116.255 Z7.8
G1 Z7.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 7.6
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 38/150
; update layer progress
M73 L38
M991 S0 P37 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z7.8 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z7.8
G1 Z7.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z8 F30000
G1 Z7.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 7.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 39/150
; update layer progress
M73 L39
M991 S0 P38 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z8
G1 Z7.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
M73 P58 R8
G1 X108.846 Y130.644 Z8.2 F30000
G1 X108.95 Y116.255 Z8.2
G1 Z7.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 40/150
; update layer progress
M73 L40
M991 S0 P39 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z8.2 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z8.2
G1 Z8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z8.4 F30000
G1 Z8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 8.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 41/150
; update layer progress
M73 L41
M991 S0 P40 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z8.4 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z8.4
G1 Z8.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z8.6 F30000
G1 X108.95 Y116.255 Z8.6
G1 Z8.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 8.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 42/150
; update layer progress
M73 L42
M991 S0 P41 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z8.6 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z8.6
G1 Z8.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
M73 P59 R8
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z8.8 F30000
G1 Z8.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 8.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 43/150
; update layer progress
M73 L43
M991 S0 P42 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z8.8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z8.8
G1 Z8.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z9 F30000
G1 X108.95 Y116.255 Z9
G1 Z8.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 8.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 44/150
; update layer progress
M73 L44
M991 S0 P43 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z9 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z9
G1 Z8.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z9.2 F30000
G1 Z8.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 9
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 45/150
; update layer progress
M73 L45
M991 S0 P44 ;notify layer change
; OBJECT_ID: 15
G17
M73 P60 R8
G3 Z9.2 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z9.2
G1 Z9
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z9.4 F30000
G1 X108.95 Y116.255 Z9.4
G1 Z9
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
M73 P60 R7
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 9.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 46/150
; update layer progress
M73 L46
M991 S0 P45 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z9.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z9.4
G1 Z9.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z9.6 F30000
G1 Z9.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 9.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 47/150
; update layer progress
M73 L47
M991 S0 P46 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z9.6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z9.6
G1 Z9.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z9.8 F30000
G1 X108.95 Y116.255 Z9.8
G1 Z9.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
M73 P61 R7
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 9.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 48/150
; update layer progress
M73 L48
M991 S0 P47 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z9.8 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z9.8
G1 Z9.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z10 F30000
G1 Z9.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 9.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 49/150
; update layer progress
M73 L49
M991 S0 P48 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z10 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z10
G1 Z9.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z10.2 F30000
G1 X108.95 Y116.255 Z10.2
G1 Z9.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 10
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 50/150
; update layer progress
M73 L50
M991 S0 P49 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z10.2 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z10.2
G1 Z10
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z10.4 F30000
G1 Z10
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
M73 P62 R7
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 10.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 51/150
; update layer progress
M73 L51
M991 S0 P50 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z10.4 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z10.4
G1 Z10.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z10.6 F30000
G1 X108.95 Y116.255 Z10.6
G1 Z10.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 10.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 52/150
; update layer progress
M73 L52
M991 S0 P51 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z10.6 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z10.6
G1 Z10.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z10.8 F30000
G1 Z10.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 10.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 53/150
; update layer progress
M73 L53
M991 S0 P52 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z10.8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z10.8
G1 Z10.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z11 F30000
G1 X108.95 Y116.255 Z11
M73 P63 R7
G1 Z10.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 10.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 54/150
; update layer progress
M73 L54
M991 S0 P53 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z11 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z11
G1 Z10.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z11.2 F30000
G1 Z10.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 11
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 55/150
; update layer progress
M73 L55
M991 S0 P54 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z11.2 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z11.2
G1 Z11
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z11.4 F30000
G1 X108.95 Y116.255 Z11.4
G1 Z11
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 11.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 56/150
; update layer progress
M73 L56
M991 S0 P55 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z11.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z11.4
G1 Z11.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
M73 P64 R7
G1 X108.95 Y135.745 Z11.6 F30000
G1 Z11.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 11.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 57/150
; update layer progress
M73 L57
M991 S0 P56 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z11.6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z11.6
G1 Z11.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z11.8 F30000
G1 X108.95 Y116.255 Z11.8
G1 Z11.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 11.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 58/150
; update layer progress
M73 L58
M991 S0 P57 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z11.8 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z11.8
G1 Z11.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z12 F30000
G1 Z11.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 11.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 59/150
; update layer progress
M73 L59
M991 S0 P58 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z12 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z12
G1 Z11.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
M73 P65 R7
G1 E-.04 F1800
G1 X108.846 Y130.644 Z12.2 F30000
G1 X108.95 Y116.255 Z12.2
G1 Z11.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
M73 P65 R6
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 12
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 60/150
; update layer progress
M73 L60
M991 S0 P59 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z12.2 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z12.2
G1 Z12
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z12.4 F30000
G1 Z12
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 12.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 61/150
; update layer progress
M73 L61
M991 S0 P60 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z12.4 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z12.4
G1 Z12.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z12.6 F30000
G1 X108.95 Y116.255 Z12.6
G1 Z12.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 12.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 62/150
; update layer progress
M73 L62
M991 S0 P61 ;notify layer change
; OBJECT_ID: 15
G17
M73 P66 R6
G3 Z12.6 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z12.6
G1 Z12.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z12.8 F30000
G1 Z12.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 12.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 63/150
; update layer progress
M73 L63
M991 S0 P62 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z12.8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z12.8
G1 Z12.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z13 F30000
G1 X108.95 Y116.255 Z13
G1 Z12.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 12.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 64/150
; update layer progress
M73 L64
M991 S0 P63 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z13 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z13
G1 Z12.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z13.2 F30000
G1 Z12.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
M73 P67 R6
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 13
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 65/150
; update layer progress
M73 L65
M991 S0 P64 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z13.2 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z13.2
G1 Z13
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z13.4 F30000
G1 X108.95 Y116.255 Z13.4
G1 Z13
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 13.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 66/150
; update layer progress
M73 L66
M991 S0 P65 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z13.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z13.4
G1 Z13.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z13.6 F30000
G1 Z13.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 13.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 67/150
; update layer progress
M73 L67
M991 S0 P66 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z13.6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z13.6
G1 Z13.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z13.8 F30000
G1 X108.95 Y116.255 Z13.8
G1 Z13.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
M73 P68 R6
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 13.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 68/150
; update layer progress
M73 L68
M991 S0 P67 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z13.8 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z13.8
G1 Z13.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z14 F30000
G1 Z13.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 13.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 69/150
; update layer progress
M73 L69
M991 S0 P68 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z14 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z14
G1 Z13.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z14.2 F30000
G1 X108.95 Y116.255 Z14.2
G1 Z13.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 14
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 70/150
; update layer progress
M73 L70
M991 S0 P69 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z14.2 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z14.2
G1 Z14
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z14.4 F30000
G1 Z14
M73 P69 R6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 14.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 71/150
; update layer progress
M73 L71
M991 S0 P70 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z14.4 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z14.4
G1 Z14.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z14.6 F30000
G1 X108.95 Y116.255 Z14.6
G1 Z14.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 14.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 72/150
; update layer progress
M73 L72
M991 S0 P71 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z14.6 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z14.6
G1 Z14.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z14.8 F30000
G1 Z14.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 14.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 73/150
; update layer progress
M73 L73
M991 S0 P72 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z14.8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z14.8
G1 Z14.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z15 F30000
M73 P70 R6
G1 X108.95 Y116.255 Z15
G1 Z14.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 14.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 74/150
; update layer progress
M73 L74
M991 S0 P73 ;notify layer change
; OBJECT_ID: 15
G17
M73 P70 R5
G3 Z15 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z15
G1 Z14.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z15.2 F30000
G1 Z14.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 15
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 75/150
; update layer progress
M73 L75
M991 S0 P74 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z15.2 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z15.2
G1 Z15
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z15.4 F30000
G1 X108.95 Y116.255 Z15.4
G1 Z15
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 15.2
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 76/150
; update layer progress
M73 L76
M991 S0 P75 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z15.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z15.4
G1 Z15.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
M73 P71 R5
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z15.6 F30000
G1 Z15.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 15.4
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 77/150
; update layer progress
M73 L77
M991 S0 P76 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z15.6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z15.6
G1 Z15.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z15.8 F30000
G1 X108.95 Y116.255 Z15.8
G1 Z15.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 15.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 78/150
; update layer progress
M73 L78
M991 S0 P77 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z15.8 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z15.8
G1 Z15.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z16 F30000
G1 Z15.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 15.8
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 79/150
; update layer progress
M73 L79
M991 S0 P78 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z16 I-1.215 J.063 P1  F30000
M73 P72 R5
G1 X110.398 Y137.898 Z16
G1 Z15.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z16.2 F30000
G1 X108.95 Y116.255 Z16.2
G1 Z15.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 16
; LAYER_HEIGHT: 0.2
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 80/150
; update layer progress
M73 L80
M991 S0 P79 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z16.2 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z16.2
G1 Z16
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z16.4 F30000
G1 Z16
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 16.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 81/150
; update layer progress
M73 L81
M991 S0 P80 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z16.4 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z16.4
G1 Z16.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z16.6 F30000
G1 X108.95 Y116.255 Z16.6
G1 Z16.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
M73 P73 R5
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 16.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 82/150
; update layer progress
M73 L82
M991 S0 P81 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z16.6 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z16.6
G1 Z16.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z16.8 F30000
G1 Z16.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 16.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 83/150
; update layer progress
M73 L83
M991 S0 P82 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z16.8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z16.8
G1 Z16.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z17 F30000
G1 X108.95 Y116.255 Z17
G1 Z16.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 16.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 84/150
; update layer progress
M73 L84
M991 S0 P83 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z17 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z17
G1 Z16.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z17.2 F30000
G1 Z16.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
M73 P74 R5
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 17
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 85/150
; update layer progress
M73 L85
M991 S0 P84 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z17.2 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z17.2
G1 Z17
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z17.4 F30000
G1 X108.95 Y116.255 Z17.4
G1 Z17
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 17.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 86/150
; update layer progress
M73 L86
M991 S0 P85 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z17.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z17.4
G1 Z17.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z17.6 F30000
G1 Z17.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 17.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 87/150
; update layer progress
M73 L87
M991 S0 P86 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z17.6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z17.6
G1 Z17.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3162
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3162
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.856 Y130.644 Z17.8 F30000
G1 X108.994 Y114.494 Z17.8
G1 Z17.4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3162
M73 P75 R5
G1 X108.994 Y137.506 E.70707
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y114.494 E.70707
G1 X109.054 Y114.494 E.02924
G1 X109.341 Y114.841 F30000
; LINE_WIDTH: 0.36026
G1 F3162
G1 X109.341 Y137.159 E.57711
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y114.841 E.57711
G1 X109.401 Y114.841 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 17.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F12000
G1 X109.659 Y114.841 E-.09779
G1 X109.659 Y116.584 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 88/150
; update layer progress
M73 L88
M991 S0 P87 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z17.8 I-1.216 J.042 P1  F30000
G1 X110.398 Y137.898 Z17.8
G1 Z17.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3170
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
M73 P75 R4
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3170
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.189 Y130.654 Z18 F30000
G1 X110.006 Y115 Z18
G1 Z17.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3170
G1 X110.006 Y114.494 E.01554
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y137.506 E.70707
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y115.06 E.68968
G1 X109.659 Y115 F30000
; LINE_WIDTH: 0.36026
G1 F3170
G1 X109.659 Y114.841 E.0041
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y137.159 E.57711
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y115.06 E.57145
; CHANGE_LAYER
; Z_HEIGHT: 17.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X109.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 89/150
; update layer progress
M73 L89
M991 S0 P88 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z18 I-1.216 J.043 P1  F30000
G1 X110.398 Y137.898 Z18
G1 Z17.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3170
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3170
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.189 Y130.654 Z18.2 F30000
G1 X110.006 Y115 Z18.2
G1 Z17.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3170
G1 X110.006 Y114.494 E.01554
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y137.506 E.70707
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y115.06 E.68968
G1 X109.659 Y115 F30000
; LINE_WIDTH: 0.36026
G1 F3170
G1 X109.659 Y114.841 E.0041
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y137.159 E.57711
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y115.06 E.57145
; CHANGE_LAYER
; Z_HEIGHT: 18
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 90/150
; update layer progress
M73 L90
M991 S0 P89 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z18.2 I-1.211 J.124 P1  F30000
G1 X110.398 Y124.3 Z18.2
G1 Z18
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3316
G1 X108.602 Y124.3 E.05957
G1 X108.602 Y114.102 E.33827
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y124.24 E.33628
; WIPE_START
G1 F15476.087
G1 X108.602 Y124.3 E-.68281
G1 X108.602 Y124.096 E-.07719
; WIPE_END
G1 E-.04 F1800
G1 X109.587 Y131.665 Z18.4 F30000
G1 X110.398 Y137.898 Z18.4
G1 Z18
G1 E.8 F1800
G1 F3316
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y127.7 E.33827
G1 X110.398 Y127.7 E.05957
M73 P76 R4
G1 X110.398 Y137.838 E.33628
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3316
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.695 Y130.698 Z18.4 F30000
G1 X110.006 Y128.093 Z18.4
G1 Z18
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3316
G1 X108.994 Y128.093 E.03109
G1 X108.994 Y137.506 E.28924
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.153 E.2874
G1 X109.659 Y128.44 F30000
; LINE_WIDTH: 0.36026
G1 F3316
G1 X109.341 Y128.44 E.00821
G1 X109.341 Y137.159 E.22546
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y128.5 E.22391
; WIPE_START
G1 F15000
G1 X109.659 Y130.5 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.583 Y126.62 Z18.4 F30000
G1 Z18
G1 E.8 F1800
; FEATURE: Top surface
; LINE_WIDTH: 0.42
G1 F3316
M204 S2000
G1 X109.724 Y127.478 E.0373
G1 X109.191 Y127.478
G1 X110.583 Y126.086 E.06047
G1 X110.583 Y125.553
G1 X108.658 Y127.478 E.08364
G1 X108.417 Y127.185
G1 X110.583 Y125.02 E.09409
G1 X110.547 Y124.522
G1 X108.417 Y126.652 E.09255
G1 X108.417 Y126.119
G1 X110.014 Y124.522 E.06938
G1 X109.481 Y124.522
G1 X108.417 Y125.585 E.04621
G1 X108.417 Y125.052
G1 X108.947 Y124.522 E.02303
; WIPE_START
G1 F12000
M204 S10000
G1 X108.417 Y125.052 E-.28487
G1 X108.417 Y125.585 E-.20264
G1 X108.924 Y125.078 E-.27249
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.907 Z18.4 F30000
G1 Z18
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3316
G1 X110.006 Y114.494 E.28924
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.907 E.28924
G1 X109.946 Y123.907 E.02924
G1 X109.659 Y123.56 F30000
; LINE_WIDTH: 0.36026
G1 F3316
G1 X109.659 Y114.841 E.22546
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y123.56 E.22546
G1 X109.599 Y123.56 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 18.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y123.56 E-.09779
G1 X109.341 Y121.818 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 91/150
; update layer progress
M73 L91
M991 S0 P90 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z18.4 I-1.214 J.08 P1  F30000
G1 X110.398 Y137.898 Z18.4
G1 Z18.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2192
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y127.225 E.35405
G1 X110.398 Y127.225 E.05957
G1 X110.398 Y137.838 E.35206
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2192
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y126.833 E.35205
G1 X110.79 Y126.833 E.07928
G1 X110.79 Y138.23 E.35021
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.258 Y130.658 Z18.6 F30000
G1 X109.447 Y127.573 Z18.6
G1 Z18.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2192
G1 X110.05 Y127.573 E.02
G1 X110.05 Y128.598 E.03401
G1 X108.95 Y129.698 E.05158
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05158
G1 X110.05 Y136.274 E.17238
G1 X108.95 Y137.374 E.05158
G1 X108.95 Y135.745 E.05401
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
G1 X109.943 Y129.513 Z18.6 F30000
G1 X110.398 Y124.775 Z18.6
G1 Z18.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2192
G1 X108.602 Y124.775 E.05957
G1 X108.602 Y114.102 E.35405
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y124.715 E.35206
M204 S250
G1 X110.79 Y125.167 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2192
M204 S5000
G1 X108.21 Y125.167 E.07928
G1 X108.21 Y113.71 E.35205
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y125.107 E.35021
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y125.154 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.927 Y117.523 Z18.6 F30000
G1 X108.95 Y116.255 Z18.6
G1 Z18.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2192
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05158
G1 X110.05 Y120.922 E.17238
G1 X108.95 Y122.022 E.05158
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05158
G1 X110.05 Y124.427 E.03401
G1 X109.447 Y124.427 E.02
; CHANGE_LAYER
; Z_HEIGHT: 18.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X110.05 Y124.427 E-.22911
G1 X110.05 Y123.402 E-.38965
G1 X109.787 Y123.139 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 92/150
; update layer progress
M73 L92
M991 S0 P91 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z18.6 I-1.216 J.05 P1  F30000
G1 X110.398 Y137.898 Z18.6
G1 Z18.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2960
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y127.655 E.33977
G1 X110.398 Y127.655 E.05957
G1 X110.398 Y137.838 E.33778
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2960
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y127.263 E.33883
G1 X110.79 Y127.263 E.07928
G1 X110.79 Y138.23 E.33698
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.737 Y130.703 Z18.8 F30000
G1 X110.006 Y128.553 Z18.8
G1 Z18.4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F2960
G1 X110.006 Y128.047 E.01554
G1 X108.994 Y128.047 E.03109
G1 X108.994 Y137.506 E.29063
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.613 E.27324
G1 X109.659 Y128.553 F30000
; LINE_WIDTH: 0.36026
M73 P77 R4
G1 F2960
G1 X109.659 Y128.394 E.0041
G1 X109.341 Y128.394 E.00821
G1 X109.341 Y137.159 E.22664
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y128.613 E.22098
; WIPE_START
G1 F12000
G1 X109.659 Y130.613 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.398 Y124.345 Z18.8 F30000
G1 Z18.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2960
G1 X108.602 Y124.345 E.05957
G1 X108.602 Y114.102 E.33977
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y124.285 E.33778
M204 S250
G1 X110.79 Y124.737 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2960
M204 S5000
G1 X108.21 Y124.737 E.07928
G1 X108.21 Y113.71 E.33883
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y124.677 E.33698
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y124.723 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.691 Y117.144 Z18.8 F30000
G1 X110.006 Y114.494 Z18.8
G1 Z18.4
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F2960
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.953 E.29063
G1 X110.006 Y123.953 E.03109
G1 X110.006 Y114.554 E.28879
G1 X109.659 Y115 F30000
; LINE_WIDTH: 0.36026
G1 F2960
G1 X109.659 Y114.841 E.0041
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y123.606 E.22664
G1 X109.659 Y123.606 E.00821
G1 X109.659 Y115.06 E.22098
; CHANGE_LAYER
; Z_HEIGHT: 18.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F12000
G1 X109.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 93/150
; update layer progress
M73 L93
M991 S0 P92 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z18.8 I-1.216 J.043 P1  F30000
G1 X110.398 Y137.898 Z18.8
G1 Z18.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2884
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y127.924 E.33085
G1 X110.398 Y127.924 E.05957
G1 X110.398 Y137.838 E.32886
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2884
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y127.532 E.33057
G1 X110.79 Y127.532 E.07928
G1 X110.79 Y138.23 E.32872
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.715 Y130.7 Z19 F30000
G1 X110.006 Y128.316 Z19
G1 Z18.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2884
G1 X108.994 Y128.316 E.03109
G1 X108.994 Y137.506 E.28237
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.376 E.28053
G1 X109.659 Y128.663 F30000
; LINE_WIDTH: 0.36026
G1 F2884
G1 X109.341 Y128.663 E.00821
G1 X109.341 Y137.159 E.21968
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y128.723 E.21813
; WIPE_START
G1 F15000
G1 X109.659 Y130.723 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.398 Y124.076 Z19 F30000
G1 Z18.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2884
G1 X108.602 Y124.076 E.05957
G1 X108.602 Y114.102 E.33085
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y124.016 E.32886
M204 S250
G1 X110.79 Y124.468 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2884
M204 S5000
G1 X108.21 Y124.468 E.07928
G1 X108.21 Y113.71 E.33057
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y124.408 E.32872
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y124.455 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.684 Z19 F30000
G1 Z18.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2884
G1 X110.006 Y114.494 E.28237
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.684 E.28237
G1 X109.946 Y123.684 E.02924
G1 X109.659 Y123.337 F30000
; LINE_WIDTH: 0.36026
G1 F2884
G1 X109.659 Y114.841 E.21968
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y123.337 E.21968
G1 X109.599 Y123.337 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 18.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X109.341 Y123.337 E-.09779
G1 X109.341 Y121.594 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 94/150
; update layer progress
M73 L94
M991 S0 P93 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z19 I-1.214 J.079 P1  F30000
G1 X110.398 Y137.898 Z19
G1 Z18.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2825
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.121 E.32431
G1 X110.398 Y128.121 E.05957
G1 X110.398 Y137.838 E.32232
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2825
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y127.729 E.32451
G1 X110.79 Y127.729 E.07928
G1 X110.79 Y138.23 E.32266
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.733 Y130.702 Z19.2 F30000
G1 X110.006 Y128.513 Z19.2
G1 Z18.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2825
G1 X108.994 Y128.513 E.03109
G1 X108.994 Y137.506 E.27631
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.573 E.27447
G1 X109.659 Y128.861 F30000
; LINE_WIDTH: 0.36025
G1 F2825
G1 X109.341 Y128.861 E.00821
G1 X109.341 Y137.159 E.21458
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y128.921 E.21303
; WIPE_START
G1 F15000
G1 X109.659 Y130.921 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.398 Y123.879 Z19.2 F30000
G1 Z18.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2825
G1 X108.602 Y123.879 E.05957
G1 X108.602 Y114.102 E.32431
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.819 E.32232
M204 S250
G1 X110.79 Y124.271 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2825
M204 S5000
G1 X108.21 Y124.271 E.07928
G1 X108.21 Y113.71 E.32451
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y124.211 E.32266
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y124.257 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.487 Z19.2 F30000
G1 Z18.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2825
G1 X110.006 Y114.494 E.27631
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.487 E.27631
G1 X109.946 Y123.487 E.02924
G1 X109.659 Y123.139 F30000
; LINE_WIDTH: 0.36025
G1 F2825
G1 X109.659 Y114.841 E.21458
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y123.139 E.21458
G1 X109.599 Y123.139 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 19
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y123.139 E-.09779
G1 X109.341 Y121.397 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 95/150
; update layer progress
M73 L95
M991 S0 P94 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z19.2 I-1.214 J.078 P1  F30000
G1 X110.398 Y137.898 Z19.2
G1 Z19
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2786
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.272 E.31931
G1 X110.398 Y128.272 E.05957
G1 X110.398 Y137.838 E.31732
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
M73 P78 R4
G1 F2786
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y127.88 E.31987
G1 X110.79 Y127.88 E.07928
G1 X110.79 Y138.23 E.31803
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.748 Y130.704 Z19.4 F30000
G1 X110.006 Y128.664 Z19.4
G1 Z19
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2786
G1 X108.994 Y128.664 E.03109
G1 X108.994 Y137.506 E.27168
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.724 E.26984
G1 X109.659 Y129.011 F30000
; LINE_WIDTH: 0.36026
G1 F2786
G1 X109.341 Y129.011 E.00821
G1 X109.341 Y137.159 E.21069
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.071 E.20913
; WIPE_START
G1 F15000
G1 X109.659 Y131.071 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.398 Y123.728 Z19.4 F30000
G1 Z19
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2786
G1 X108.602 Y123.728 E.05957
G1 X108.602 Y114.102 E.31931
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.668 E.31732
M204 S250
G1 X110.79 Y124.12 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2786
M204 S5000
G1 X108.21 Y124.12 E.07928
G1 X108.21 Y113.71 E.31987
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y124.06 E.31803
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y124.107 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.336 Z19.4 F30000
G1 Z19
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2786
G1 X110.006 Y114.494 E.27168
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.336 E.27168
G1 X109.946 Y123.336 E.02924
G1 X109.659 Y122.989 F30000
; LINE_WIDTH: 0.36026
G1 F2786
G1 X109.659 Y114.841 E.21069
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.989 E.21069
G1 X109.599 Y122.989 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 19.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y122.989 E-.09779
G1 X109.341 Y121.246 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 96/150
; update layer progress
M73 L96
M991 S0 P95 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z19.4 I-1.215 J.077 P1  F30000
G1 X110.398 Y137.898 Z19.4
G1 Z19.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2757
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.388 E.31547
G1 X110.398 Y128.388 E.05957
G1 X110.398 Y137.838 E.31348
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2757
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y127.996 E.31631
G1 X110.79 Y127.996 E.07928
G1 X110.79 Y138.23 E.31447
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.759 Y130.706 Z19.6 F30000
G1 X110.006 Y128.78 Z19.6
G1 Z19.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2757
G1 X108.994 Y128.78 E.03109
G1 X108.994 Y137.506 E.26812
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.84 E.26628
G1 X109.659 Y129.127 F30000
; LINE_WIDTH: 0.36026
G1 F2757
G1 X109.341 Y129.127 E.00821
G1 X109.341 Y137.159 E.20769
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.187 E.20614
; WIPE_START
G1 F15000
G1 X109.659 Y131.187 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.398 Y123.612 Z19.6 F30000
G1 Z19.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2757
G1 X108.602 Y123.612 E.05957
G1 X108.602 Y114.102 E.31547
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.552 E.31348
M204 S250
G1 X110.79 Y124.004 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2757
M204 S5000
G1 X108.21 Y124.004 E.07928
G1 X108.21 Y113.71 E.31631
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.944 E.31447
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y123.991 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.22 Z19.6 F30000
G1 Z19.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2757
G1 X110.006 Y114.494 E.26812
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.22 E.26812
G1 X109.946 Y123.22 E.02924
G1 X109.659 Y122.873 F30000
; LINE_WIDTH: 0.36026
G1 F2757
G1 X109.659 Y114.841 E.20769
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.873 E.20769
G1 X109.599 Y122.873 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 19.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X109.341 Y122.873 E-.09779
G1 X109.341 Y121.13 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 97/150
; update layer progress
M73 L97
M991 S0 P96 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z19.6 I-1.215 J.077 P1  F30000
G1 X110.398 Y137.898 Z19.6
G1 Z19.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2735
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.475 E.31258
G1 X110.398 Y128.475 E.05957
G1 X110.398 Y137.838 E.31059
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2735
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.083 E.31364
G1 X110.79 Y128.083 E.07928
G1 X110.79 Y138.23 E.31179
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.768 Y130.707 Z19.8 F30000
G1 X110.006 Y128.867 Z19.8
G1 Z19.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2735
G1 X108.994 Y128.867 E.03109
G1 X108.994 Y137.506 E.26544
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.927 E.2636
G1 X109.659 Y129.214 F30000
; LINE_WIDTH: 0.36026
G1 F2735
G1 X109.341 Y129.214 E.00821
G1 X109.341 Y137.159 E.20544
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.274 E.20388
; WIPE_START
G1 F15000
G1 X109.659 Y131.274 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.383 Y123.676 Z19.8 F30000
G1 X110.398 Y123.525 Z19.8
G1 Z19.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2735
G1 X108.602 Y123.525 E.05957
G1 X108.602 Y114.102 E.31258
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.465 E.31059
M204 S250
G1 X110.79 Y123.917 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2735
M204 S5000
G1 X108.21 Y123.917 E.07928
G1 X108.21 Y113.71 E.31364
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.857 E.31179
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y123.904 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.133 Z19.8 F30000
G1 Z19.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2735
M73 P79 R4
G1 X110.006 Y114.494 E.26544
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.133 E.26544
G1 X109.946 Y123.133 E.02924
G1 X109.659 Y122.786 F30000
; LINE_WIDTH: 0.36026
G1 F2735
G1 X109.659 Y114.841 E.20544
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.786 E.20544
G1 X109.599 Y122.786 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 19.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y122.786 E-.09779
G1 X109.341 Y121.043 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 98/150
; update layer progress
M73 L98
M991 S0 P97 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z19.8 I-1.215 J.076 P1  F30000
G1 X110.398 Y137.898 Z19.8
G1 Z19.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2719
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.538 E.31049
G1 X110.398 Y128.538 E.05957
G1 X110.398 Y137.838 E.3085
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2719
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.146 E.3117
G1 X110.79 Y128.146 E.07928
G1 X110.79 Y138.23 E.30986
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.775 Y130.708 Z20 F30000
G1 X110.006 Y128.93 Z20
G1 Z19.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2719
G1 X108.994 Y128.93 E.03109
G1 X108.994 Y137.506 E.26351
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.99 E.26166
G1 X109.659 Y129.277 F30000
; LINE_WIDTH: 0.36026
G1 F2719
G1 X109.341 Y129.277 E.00821
G1 X109.341 Y137.159 E.20381
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.337 E.20226
; WIPE_START
G1 F15000
G1 X109.659 Y131.337 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.372 Y123.738 Z20 F30000
G1 X110.398 Y123.462 Z20
G1 Z19.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2719
G1 X108.602 Y123.462 E.05957
G1 X108.602 Y114.102 E.31049
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.402 E.3085
M204 S250
G1 X110.79 Y123.854 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2719
M204 S5000
G1 X108.21 Y123.854 E.07928
G1 X108.21 Y113.71 E.3117
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.794 E.30986
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y123.841 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.07 Z20 F30000
G1 Z19.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2719
G1 X110.006 Y114.494 E.26351
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.07 E.26351
G1 X109.946 Y123.07 E.02924
G1 X109.659 Y122.723 F30000
; LINE_WIDTH: 0.36026
G1 F2719
G1 X109.659 Y114.841 E.20381
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.723 E.20381
G1 X109.599 Y122.723 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 19.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X109.341 Y122.723 E-.09779
G1 X109.341 Y120.98 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 99/150
; update layer progress
M73 L99
M991 S0 P98 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z20 I-1.215 J.076 P1  F30000
G1 X110.398 Y137.898 Z20
G1 Z19.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2708
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.579 E.30913
G1 X110.398 Y128.579 E.05957
G1 X110.398 Y137.838 E.30714
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2708
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.187 E.31045
G1 X110.79 Y128.187 E.07928
G1 X110.79 Y138.23 E.3086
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.779 Y130.708 Z20.2 F30000
G1 X110.006 Y128.971 Z20.2
G1 Z19.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2708
G1 X108.994 Y128.971 E.03109
G1 X108.994 Y137.506 E.26225
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y129.031 E.26041
G1 X109.659 Y129.318 F30000
; LINE_WIDTH: 0.36026
G1 F2708
G1 X109.341 Y129.318 E.00821
G1 X109.341 Y137.159 E.20275
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.378 E.2012
; WIPE_START
G1 F15000
G1 X109.659 Y131.378 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.365 Y123.778 Z20.2 F30000
G1 X110.398 Y123.421 Z20.2
G1 Z19.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2708
G1 X108.602 Y123.421 E.05957
G1 X108.602 Y114.102 E.30913
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.361 E.30714
M204 S250
G1 X110.79 Y123.813 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2708
M204 S5000
G1 X108.21 Y123.813 E.07928
G1 X108.21 Y113.71 E.31045
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.753 E.3086
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y123.8 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.029 Z20.2 F30000
G1 Z19.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2708
G1 X110.006 Y114.494 E.26225
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.029 E.26225
G1 X109.946 Y123.029 E.02924
G1 X109.659 Y122.682 F30000
; LINE_WIDTH: 0.36026
G1 F2708
G1 X109.659 Y114.841 E.20275
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.682 E.20275
G1 X109.599 Y122.682 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 20
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y122.682 E-.09779
G1 X109.341 Y120.939 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 100/150
; update layer progress
M73 L100
M991 S0 P99 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z20.2 I-1.215 J.076 P1  F30000
G1 X110.398 Y137.898 Z20.2
G1 Z20
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2703
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.599 E.30846
G1 X110.398 Y128.599 E.05957
G1 X110.398 Y137.838 E.30647
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2703
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.207 E.30983
G1 X110.79 Y128.207 E.07928
G1 X110.79 Y138.23 E.30798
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.781 Y130.709 Z20.4 F30000
G1 X110.006 Y128.991 Z20.4
G1 Z20
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2703
G1 X108.994 Y128.991 E.03109
G1 X108.994 Y137.506 E.26163
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y129.051 E.25979
G1 X109.659 Y129.338 F30000
; LINE_WIDTH: 0.36025
G1 F2703
M73 P80 R4
G1 X109.341 Y129.338 E.00821
G1 X109.341 Y137.159 E.20222
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.398 E.20067
; WIPE_START
G1 F15000
G1 X109.659 Y131.398 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.361 Y123.798 Z20.4 F30000
G1 X110.398 Y123.401 Z20.4
G1 Z20
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2703
G1 X108.602 Y123.401 E.05957
G1 X108.602 Y114.102 E.30846
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.341 E.30647
M204 S250
G1 X110.79 Y123.793 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2703
M204 S5000
G1 X108.21 Y123.793 E.07928
G1 X108.21 Y113.71 E.30983
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.733 E.30798
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y123.78 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.009 Z20.4 F30000
G1 Z20
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2703
G1 X110.006 Y114.494 E.26163
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.009 E.26163
G1 X109.946 Y123.009 E.02924
G1 X109.659 Y122.662 F30000
; LINE_WIDTH: 0.36025
M73 P80 R3
G1 F2703
G1 X109.659 Y114.841 E.20222
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.662 E.20222
G1 X109.599 Y122.662 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 20.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y122.662 E-.09779
G1 X109.341 Y120.919 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 101/150
; update layer progress
M73 L101
M991 S0 P100 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z20.4 I-1.215 J.076 P1  F30000
G1 X110.398 Y137.898 Z20.4
G1 Z20.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2703
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.599 E.30846
G1 X110.398 Y128.599 E.05957
G1 X110.398 Y137.838 E.30647
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2703
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.207 E.30983
G1 X110.79 Y128.207 E.07928
G1 X110.79 Y138.23 E.30798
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.781 Y130.709 Z20.6 F30000
G1 X110.006 Y128.991 Z20.6
G1 Z20.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2703
G1 X108.994 Y128.991 E.03109
G1 X108.994 Y137.506 E.26163
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y129.051 E.25979
G1 X109.659 Y129.338 F30000
; LINE_WIDTH: 0.36025
G1 F2703
G1 X109.341 Y129.338 E.00821
G1 X109.341 Y137.159 E.20222
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.398 E.20067
; WIPE_START
G1 F15000
G1 X109.659 Y131.398 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.361 Y123.798 Z20.6 F30000
G1 X110.398 Y123.401 Z20.6
G1 Z20.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2703
G1 X108.602 Y123.401 E.05957
G1 X108.602 Y114.102 E.30846
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.341 E.30647
M204 S250
G1 X110.79 Y123.793 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2703
M204 S5000
G1 X108.21 Y123.793 E.07928
G1 X108.21 Y113.71 E.30983
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.733 E.30798
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y123.78 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.009 Z20.6 F30000
G1 Z20.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2703
G1 X110.006 Y114.494 E.26163
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.009 E.26163
G1 X109.946 Y123.009 E.02924
G1 X109.659 Y122.662 F30000
; LINE_WIDTH: 0.36025
G1 F2703
G1 X109.659 Y114.841 E.20222
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.662 E.20222
G1 X109.599 Y122.662 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 20.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X109.341 Y122.662 E-.09779
G1 X109.341 Y120.919 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 102/150
; update layer progress
M73 L102
M991 S0 P101 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z20.6 I-1.215 J.076 P1  F30000
G1 X110.398 Y137.898 Z20.6
G1 Z20.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2708
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.579 E.30913
G1 X110.398 Y128.579 E.05957
G1 X110.398 Y137.838 E.30714
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2708
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.187 E.31045
G1 X110.79 Y128.187 E.07928
G1 X110.79 Y138.23 E.3086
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.779 Y130.708 Z20.8 F30000
G1 X110.006 Y128.971 Z20.8
G1 Z20.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2708
G1 X108.994 Y128.971 E.03109
G1 X108.994 Y137.506 E.26225
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y129.031 E.26041
G1 X109.659 Y129.318 F30000
; LINE_WIDTH: 0.36026
G1 F2708
G1 X109.341 Y129.318 E.00821
G1 X109.341 Y137.159 E.20275
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.378 E.2012
; WIPE_START
G1 F15000
G1 X109.659 Y131.378 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.365 Y123.778 Z20.8 F30000
G1 X110.398 Y123.421 Z20.8
G1 Z20.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2708
G1 X108.602 Y123.421 E.05957
G1 X108.602 Y114.102 E.30913
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.361 E.30714
M204 S250
G1 X110.79 Y123.813 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2708
M204 S5000
G1 X108.21 Y123.813 E.07928
G1 X108.21 Y113.71 E.31045
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.753 E.3086
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y123.8 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.029 Z20.8 F30000
G1 Z20.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2708
G1 X110.006 Y114.494 E.26225
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.029 E.26225
G1 X109.946 Y123.029 E.02924
G1 X109.659 Y122.682 F30000
; LINE_WIDTH: 0.36026
G1 F2708
G1 X109.659 Y114.841 E.20275
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.682 E.20275
G1 X109.599 Y122.682 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 20.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y122.682 E-.09779
G1 X109.341 Y120.939 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 103/150
; update layer progress
M73 L103
M991 S0 P102 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z20.8 I-1.215 J.076 P1  F30000
G1 X110.398 Y137.898 Z20.8
G1 Z20.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2719
M73 P81 R3
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.538 E.31049
G1 X110.398 Y128.538 E.05957
G1 X110.398 Y137.838 E.3085
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2719
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.146 E.3117
G1 X110.79 Y128.146 E.07928
G1 X110.79 Y138.23 E.30986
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.775 Y130.708 Z21 F30000
G1 X110.006 Y128.93 Z21
G1 Z20.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2719
G1 X108.994 Y128.93 E.03109
G1 X108.994 Y137.506 E.26351
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.99 E.26166
G1 X109.659 Y129.277 F30000
; LINE_WIDTH: 0.36026
G1 F2719
G1 X109.341 Y129.277 E.00821
G1 X109.341 Y137.159 E.20381
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.337 E.20226
; WIPE_START
G1 F15000
G1 X109.659 Y131.337 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.372 Y123.738 Z21 F30000
G1 X110.398 Y123.462 Z21
G1 Z20.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2719
G1 X108.602 Y123.462 E.05957
G1 X108.602 Y114.102 E.31049
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.402 E.3085
M204 S250
G1 X110.79 Y123.854 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2719
M204 S5000
G1 X108.21 Y123.854 E.07928
G1 X108.21 Y113.71 E.3117
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.794 E.30986
; WIPE_START
G1 F12000
M204 S10000
G1 X108.791 Y123.841 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.07 Z21 F30000
G1 Z20.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2719
G1 X110.006 Y114.494 E.26351
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.07 E.26351
G1 X109.946 Y123.07 E.02924
G1 X109.659 Y122.723 F30000
; LINE_WIDTH: 0.36026
G1 F2719
G1 X109.659 Y114.841 E.20381
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.723 E.20381
G1 X109.599 Y122.723 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 20.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X109.341 Y122.723 E-.09779
G1 X109.341 Y120.98 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 104/150
; update layer progress
M73 L104
M991 S0 P103 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z21 I-1.205 J.17 P1  F30000
G1 X110.398 Y128.475 Z21
G1 Z20.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2716
G1 X110.398 Y137.898 E.31258
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.475 E.31258
G1 X110.338 Y128.475 E.05758
M204 S250
G1 X110.79 Y128.083 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2716
M204 S5000
G1 X110.79 Y128.105 E.00067
G1 X110.79 Y138.29 E.31296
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
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.105 E.31296
G1 X108.21 Y128.083 E.00067
G1 X110.73 Y128.083 E.07743
; WIPE_START
G1 F12000
M204 S10000
G1 X110.79 Y128.105 E-.02428
G1 X110.79 Y130.041 E-.73572
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y128.867 Z21.2 F30000
G1 Z20.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2716
G1 X108.994 Y128.867 E.03109
G1 X108.994 Y137.506 E.26544
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.927 E.2636
G1 X109.659 Y129.214 F30000
; LINE_WIDTH: 0.36026
G1 F2716
G1 X109.341 Y129.214 E.00821
G1 X109.341 Y137.159 E.20544
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.274 E.20388
; WIPE_START
G1 F15000
G1 X109.659 Y131.274 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.383 Y123.676 Z21.2 F30000
G1 X110.398 Y123.525 Z21.2
G1 Z20.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2716
G1 X108.602 Y123.525 E.05957
G1 X108.602 Y114.102 E.31258
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.465 E.31059
M204 S250
G1 X110.79 Y123.895 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2716
M204 S5000
G1 X110.79 Y123.917 E.00067
G1 X108.21 Y123.917 E.07928
G1 X108.21 Y123.895 E.00067
G1 X108.21 Y113.71 E.31296
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.835 E.31112
; WIPE_START
G1 F12000
M204 S10000
G1 X110.79 Y123.917 E-.03114
G1 X108.872 Y123.917 E-.72886
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.133 Z21.2 F30000
G1 Z20.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2716
G1 X110.006 Y114.494 E.26544
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.133 E.26544
G1 X109.946 Y123.133 E.02924
G1 X109.659 Y122.786 F30000
; LINE_WIDTH: 0.36026
G1 F2716
G1 X109.659 Y114.841 E.20544
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.786 E.20544
G1 X109.599 Y122.786 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 21
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y122.786 E-.09779
G1 X109.341 Y121.043 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 105/150
; update layer progress
M73 L105
M991 S0 P104 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z21.2 I-1.205 J.173 P1  F30000
G1 X110.398 Y128.388 Z21.2
G1 Z21
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2738
G1 X110.398 Y137.898 E.31547
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.388 E.31547
G1 X110.338 Y128.388 E.05758
M204 S250
G1 X110.79 Y128.042 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2738
M204 S5000
G1 X110.79 Y138.29 E.3149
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
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.042 E.3149
G1 X108.21 Y127.996 E.00142
G1 X110.776 Y127.996 E.07885
; WIPE_START
G1 F11100
M204 S10000
G1 X110.779 Y129.996 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y128.78 Z21.4 F30000
G1 Z21
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2738
G1 X108.994 Y128.78 E.03109
G1 X108.994 Y137.506 E.26812
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.84 E.26628
G1 X109.659 Y129.127 F30000
; LINE_WIDTH: 0.36026
G1 F2738
G1 X109.341 Y129.127 E.00821
G1 X109.341 Y137.159 E.20769
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.187 E.20614
; WIPE_START
G1 F15000
G1 X109.659 Y131.187 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.398 Y123.612 Z21.4 F30000
G1 Z21
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2738
G1 X108.602 Y123.612 E.05957
G1 X108.602 Y114.102 E.31547
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.552 E.31348
M204 S250
G1 X110.79 Y123.958 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2738
M204 S5000
G1 X110.79 Y124.004 E.00142
G1 X108.21 Y124.004 E.07928
G1 X108.21 Y123.958 E.00142
G1 X108.21 Y113.71 E.3149
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.898 E.31305
; WIPE_START
G1 F12000
M204 S10000
G1 X110.79 Y124.004 E-.04035
G1 X108.896 Y124.004 E-.71965
; WIPE_END
G1 E-.04 F1800
M73 P82 R3
G1 X110.006 Y123.22 Z21.4 F30000
G1 Z21
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2738
G1 X110.006 Y114.494 E.26812
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.22 E.26812
G1 X109.946 Y123.22 E.02924
G1 X109.659 Y122.873 F30000
; LINE_WIDTH: 0.36026
G1 F2738
G1 X109.659 Y114.841 E.20769
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.873 E.20769
G1 X109.599 Y122.873 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 21.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y122.873 E-.09779
G1 X109.341 Y121.13 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 106/150
; update layer progress
M73 L106
M991 S0 P105 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z21.4 I-1.204 J.178 P1  F30000
G1 X110.398 Y128.272 Z21.4
G1 Z21.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2773
G1 X110.398 Y137.898 E.31931
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.272 E.31931
G1 X110.338 Y128.272 E.05758
M204 S250
G1 X110.79 Y127.955 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2773
M204 S5000
G1 X110.79 Y138.29 E.31757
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
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.355 E.30528
G1 X108.21 Y127.955 E.01229
G1 X108.21 Y127.88 E.0023
G1 X110.79 Y127.88 E.07928
G1 X110.79 Y127.895 E.00046
; WIPE_START
G1 F6830.73
M204 S10000
G1 X110.79 Y129.895 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y128.664 Z21.6 F30000
G1 Z21.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2773
G1 X108.994 Y128.664 E.03109
G1 X108.994 Y137.506 E.27168
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.724 E.26984
G1 X109.659 Y129.011 F30000
; LINE_WIDTH: 0.36026
G1 F2773
G1 X109.341 Y129.011 E.00821
G1 X109.341 Y137.159 E.21069
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y129.071 E.20913
; WIPE_START
G1 F15000
G1 X109.659 Y131.071 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.398 Y123.728 Z21.6 F30000
G1 Z21.2
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2773
G1 X108.602 Y123.728 E.05957
G1 X108.602 Y114.102 E.31931
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.668 E.31732
M204 S250
G1 X110.79 Y124.045 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2773
M204 S5000
G1 X110.79 Y124.12 E.0023
G1 X108.21 Y124.12 E.07928
G1 X108.21 Y124.045 E.0023
G1 X108.21 Y123.645 E.01229
G1 X108.21 Y113.71 E.30528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y123.985 E.31573
; WIPE_START
G1 F12000
M204 S10000
G1 X110.79 Y124.12 E-.05124
G1 X108.925 Y124.12 E-.70876
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y123.336 Z21.6 F30000
G1 Z21.2
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2773
G1 X110.006 Y114.494 E.27168
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.336 E.27168
G1 X109.946 Y123.336 E.02924
G1 X109.659 Y122.989 F30000
; LINE_WIDTH: 0.36026
G1 F2773
G1 X109.659 Y114.841 E.21069
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y122.989 E.21069
G1 X109.599 Y122.989 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 21.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X109.341 Y122.989 E-.09779
G1 X109.341 Y121.246 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 107/150
; update layer progress
M73 L107
M991 S0 P106 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z21.6 I-1.203 J.185 P1  F30000
G1 X110.398 Y128.121 Z21.6
G1 Z21.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2786
G1 X110.398 Y137.898 E.32431
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.121 E.32431
G1 X110.338 Y128.121 E.05758
M204 S250
G1 X110.79 Y127.839 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2786
M204 S5000
G1 X110.79 Y138.29 E.32113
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
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.639 E.29655
G1 X108.21 Y128.239 E.01229
G1 X108.21 Y127.839 E.01229
G1 X108.21 Y127.729 E.00337
G1 X110.79 Y127.729 E.07928
G1 X110.79 Y127.779 E.00153
; WIPE_START
G1 F3408.515
M204 S10000
G1 X110.79 Y129.779 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y128.513 Z21.8 F30000
G1 Z21.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2786
G1 X108.994 Y128.513 E.03109
G1 X108.994 Y137.506 E.27631
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.573 E.27447
G1 X109.659 Y128.861 F30000
; LINE_WIDTH: 0.36025
G1 F2786
G1 X109.341 Y128.861 E.00821
G1 X109.341 Y137.159 E.21458
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y128.921 E.21303
; WIPE_START
G1 F15000
G1 X109.659 Y130.921 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.398 Y123.879 Z21.8 F30000
G1 Z21.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2786
G1 X108.602 Y123.879 E.05957
G1 X108.602 Y114.102 E.32431
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.819 E.32232
M204 S250
G1 X110.79 Y124.161 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2786
M204 S5000
G1 X110.79 Y124.271 E.00337
G1 X108.21 Y124.271 E.07928
G1 X108.21 Y124.161 E.00337
G1 X108.21 Y123.761 E.01229
G1 X108.21 Y123.361 E.01229
G1 X108.21 Y113.71 E.29655
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y124.101 E.31929
M204 S10000
G1 X110.006 Y123.487 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2786
G1 X110.006 Y114.494 E.27631
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.487 E.27631
G1 X109.946 Y123.487 E.02924
G1 X109.659 Y123.139 F30000
; LINE_WIDTH: 0.36025
G1 F2786
G1 X109.659 Y114.841 E.21458
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y123.139 E.21458
G1 X109.599 Y123.139 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 21.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y123.139 E-.09779
G1 X109.341 Y121.397 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 108/150
; update layer progress
M73 L108
M991 S0 P107 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z21.8 I-1.201 J.194 P1  F30000
G1 X110.398 Y127.924 Z21.8
G1 Z21.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2857
G1 X110.398 Y137.898 E.33085
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y127.924 E.33085
G1 X110.338 Y127.924 E.05758
M204 S250
G1 X110.79 Y127.688 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2857
M204 S5000
G1 X110.79 Y138.29 E.32576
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
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.488 E.30118
G1 X108.21 Y128.088 E.01229
G1 X108.21 Y127.688 E.01229
G1 X108.21 Y127.532 E.0048
G1 F2280
G1 X110.79 Y127.532 E.07928
G1 F2857
G1 X110.79 Y127.628 E.00296
; WIPE_START
G1 F3235.167
M204 S10000
G1 X110.79 Y129.628 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.006 Y128.316 Z22 F30000
G1 Z21.6
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2857
G1 X108.994 Y128.316 E.03109
G1 X108.994 Y137.506 E.28237
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.376 E.28053
G1 X109.659 Y128.663 F30000
; LINE_WIDTH: 0.36026
M73 P83 R3
G1 F2857
G1 X109.341 Y128.663 E.00821
G1 X109.341 Y137.159 E.21968
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y128.723 E.21813
; WIPE_START
G1 F15000
G1 X109.659 Y130.723 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X110.398 Y124.076 Z22 F30000
G1 Z21.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2857
G1 X108.602 Y124.076 E.05957
G1 X108.602 Y114.102 E.33085
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y124.016 E.32886
M204 S250
G1 X110.79 Y124.312 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2857
M204 S5000
G1 X110.79 Y124.468 E.0048
G1 F2280
G1 X108.21 Y124.468 E.07928
G1 F2857
G1 X108.21 Y124.312 E.0048
G1 X108.21 Y123.912 E.01229
G1 X108.21 Y123.512 E.01229
G1 X108.21 Y113.71 E.30118
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y124.252 E.32392
M204 S10000
G1 X110.006 Y123.684 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2857
G1 X110.006 Y114.494 E.28237
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.684 E.28237
G1 X109.946 Y123.684 E.02924
G1 X109.659 Y123.337 F30000
; LINE_WIDTH: 0.36026
G1 F2857
G1 X109.659 Y114.841 E.21968
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y123.337 E.21968
G1 X109.599 Y123.337 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 21.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X109.341 Y123.337 E-.09779
G1 X109.341 Y121.594 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 109/150
; update layer progress
M73 L109
M991 S0 P108 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z22 I-1.199 J.209 P1  F30000
G1 X110.398 Y127.655 Z22
G1 Z21.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2953
G1 X110.398 Y137.898 E.33977
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y127.655 E.33977
G1 X110.338 Y127.655 E.05758
M204 S250
G1 X110.79 Y127.491 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2953
M204 S5000
G1 X110.79 Y138.29 E.33183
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
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.291 E.30724
G1 X108.21 Y127.891 E.01229
G1 X108.21 Y127.491 E.01229
G1 F2760
G1 X108.21 Y127.263 E.007
G1 F1320
G1 X110.79 Y127.263 E.07928
G1 F2730.93
G1 X110.79 Y127.431 E.00516
M204 S10000
G1 X110.006 Y128.047 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2953
G1 X108.994 Y128.047 E.03109
G1 X108.994 Y137.506 E.29063
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.107 E.28879
G1 X109.659 Y128.394 F30000
; LINE_WIDTH: 0.36026
G1 F2953
G1 X109.341 Y128.394 E.00821
G1 X109.341 Y137.159 E.22664
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y128.454 E.22509
; WIPE_START
G1 F15000
G1 X109.659 Y130.454 E-.76
; WIPE_END
G1 E-.04 F1800
G17
G3 Z22.2 I1.208 J.146 P1  F30000
G1 X110.398 Y124.345 Z22.2
G1 Z21.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2953
G1 X108.602 Y124.345 E.05957
G1 X108.602 Y114.102 E.33977
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y124.285 E.33778
M204 S250
G1 X110.79 Y124.509 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2760
M204 S5000
G1 X110.79 Y124.737 E.007
G1 F1320
G1 X108.21 Y124.737 E.07928
G1 F2760
G1 X108.21 Y124.509 E.007
G1 F2953
G1 X108.21 Y124.109 E.01229
G1 X108.21 Y123.709 E.01229
G1 X108.21 Y113.71 E.30724
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y124.449 E.32998
M204 S10000
G1 X110.006 Y123.953 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2953
G1 X110.006 Y114.494 E.29063
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.953 E.29063
G1 X109.946 Y123.953 E.02924
G1 X109.659 Y123.606 F30000
; LINE_WIDTH: 0.36026
G1 F2953
G1 X109.659 Y114.841 E.22664
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y123.606 E.22664
G1 X109.599 Y123.606 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 22
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.341 Y123.606 E-.09779
G1 X109.341 Y121.863 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 110/150
; update layer progress
M73 L110
M991 S0 P109 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z22.2 I-1.214 J.08 P1  F30000
G1 X110.398 Y137.898 Z22.2
G1 Z22
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2455
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y127.236 E.35369
G1 X108.602 Y127.225 E.00036
G1 X110.398 Y127.225 E.05957
G1 X110.398 Y127.236 E.00036
G1 X110.398 Y137.838 E.3517
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2455
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y128.022 E.31551
G1 X108.21 Y127.622 E.01229
G1 X108.21 Y127.222 E.01229
G1 F1800
G1 X108.21 Y126.853 E.01134
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F600
G1 X108.21 Y126.833 E.00068
G1 X110.79 Y126.833 E.08558
G1 X110.79 Y126.853 E.00068
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X110.79 Y127.222 E.01134
G1 F2455
G1 X110.79 Y127.622 E.01229
G1 X110.79 Y128.022 E.01229
G1 X110.79 Y138.23 E.31366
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z22.4 F30000
G1 Z22
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2455
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05158
G1 X110.05 Y131.078 E.17238
G1 X108.95 Y129.978 E.05158
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05158
G1 X110.05 Y127.573 E.03401
G1 X109.447 Y127.573 E.02
; WIPE_START
G1 F15476.087
G1 X110.05 Y127.573 E-.22911
G1 X110.05 Y128.598 E-.38965
G1 X109.787 Y128.861 E-.14124
; WIPE_END
G1 E-.04 F1800
G17
G3 Z22.4 I1.204 J.18 P1  F30000
G1 X110.398 Y124.775 Z22.4
G1 Z22
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2455
G1 X108.602 Y124.775 E.05957
G1 X108.602 Y124.764 E.00036
G1 X108.602 Y114.102 E.35369
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y124.715 E.35206
M204 S250
G1 X110.79 Y124.778 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
M204 S5000
G1 X110.79 Y125.147 E.01134
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X110.79 Y125.167 E.00068
G1 F600
G1 X108.21 Y125.167 E.08558
G1 X108.21 Y125.147 E.00068
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X108.21 Y124.778 E.01134
G1 F2455
G1 X108.21 Y124.378 E.01229
G1 X108.21 Y123.978 E.01229
G1 X108.21 Y113.71 E.31551
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y124.718 E.33824
; WIPE_START
G1 F12000
M204 S10000
G1 X110.79 Y125.147 E-.16302
G1 X110.79 Y125.167 E-.00774
G1 X109.239 Y125.167 E-.58924
; WIPE_END
G1 E-.04 F1800
G1 X109.447 Y124.427 Z22.4 F30000
G1 Z22
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2455
G1 X110.05 Y124.427 E.02
G1 X110.05 Y123.402 E.03401
G1 X108.95 Y122.302 E.05158
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05158
M73 P84 R3
G1 X110.05 Y115.726 E.17238
G1 X108.95 Y114.626 E.05158
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 22.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 111/150
; update layer progress
M73 L111
M991 S0 P110 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z22.4 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z22.4
G1 Z22.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3179
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y128.005 E.32816
G1 X108.602 Y127.605 E.01327
G1 X108.602 Y127.205 E.01327
G1 X108.602 Y126.805 E.01327
G1 F1800
G1 X108.602 Y126.423 E.01269
; FEATURE: Overhang wall
G1 F3000
M204 S5000
G1 X108.602 Y125.577 E.02804
; FEATURE: Inner wall
G1 F1800
M204 S10000
G1 X108.602 Y125.195 E.01269
G1 F3179
G1 X108.602 Y124.795 E.01327
G1 X108.602 Y124.395 E.01327
G1 X108.602 Y123.995 E.01327
G1 X108.602 Y114.102 E.32816
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y123.995 E.32816
G1 X110.398 Y124.395 E.01327
G1 X110.398 Y124.795 E.01327
G1 X110.398 Y125.195 E.01327
G1 F1800
G1 X110.398 Y125.577 E.01269
; FEATURE: Overhang wall
G1 F3000
M204 S5000
G1 X110.398 Y126.423 E.02804
; FEATURE: Inner wall
G1 F1800
M204 S10000
G1 X110.398 Y126.805 E.01269
G1 F3179
G1 X110.398 Y127.205 E.01327
G1 X110.398 Y127.605 E.01327
G1 X110.398 Y128.005 E.01327
G1 X110.398 Y137.838 E.32617
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3179
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y127.592 E.32873
G1 X108.21 Y127.192 E.01229
G1 X108.21 Y126.792 E.01229
G1 F1800
G1 X108.21 Y126.423 E.01134
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X108.21 Y125.577 E.02804
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X108.21 Y125.208 E.01134
G1 F3179
G1 X108.21 Y124.808 E.01229
G1 X108.21 Y124.408 E.01229
G1 X108.21 Y113.71 E.32873
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y124.408 E.32873
G1 X110.79 Y124.808 E.01229
G1 X110.79 Y125.208 E.01229
G1 F1800
G1 X110.79 Y125.577 E.01134
; FEATURE: Overhang wall
; LINE_WIDTH: 0.45
G1 F3000
G1 X110.79 Y126.423 E.02804
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F1800
G1 X110.79 Y126.792 E.01134
G1 F3179
G1 X110.79 Y127.192 E.01229
G1 X110.79 Y127.592 E.01229
G1 X110.79 Y138.23 E.32689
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.739 Y130.703 Z22.6 F30000
G1 X110.006 Y128.573 Z22.6
G1 Z22.2
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3179
G1 X110.006 Y128.068 E.01554
G1 X108.994 Y128.068 E.03109
G1 X108.994 Y137.506 E.29
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y128.633 E.27262
G1 X109.659 Y128.573 F30000
; LINE_WIDTH: 0.36025
G1 F3179
G1 X109.659 Y128.415 E.0041
G1 X109.341 Y128.415 E.00821
G1 X109.341 Y137.159 E.2261
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y128.633 E.22045
G1 X110.027 Y127.86 F30000
; FEATURE: Bridge
; LINE_WIDTH: 0.4954
G1 F3000
G1 X110.027 Y124.309 E.13092
G1 X109.574 Y124.309 E.01668
G1 X109.574 Y127.691 E.12466
G1 X109.122 Y127.691 E.01668
G1 X109.122 Y124.14 E.13092
G1 X110.006 Y114.494 F30000
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3179
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y123.932 E.29
G1 X110.006 Y123.932 E.03109
G1 X110.006 Y114.554 E.28816
G1 X109.659 Y115 F30000
; LINE_WIDTH: 0.36025
G1 F3179
G1 X109.659 Y114.841 E.0041
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y123.585 E.2261
G1 X109.659 Y123.585 E.00821
G1 X109.659 Y115.06 E.22045
; CHANGE_LAYER
; Z_HEIGHT: 22.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F12000
G1 X109.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 112/150
; update layer progress
M73 L112
M991 S0 P111 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z22.6 I-1.216 J.043 P1  F30000
G1 X110.398 Y137.898 Z22.6
G1 Z22.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F2274
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2274
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z22.8 F30000
G1 Z22.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2274
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y127.652 E.03138
G1 X109.367 Y127.652 E.02263
G1 X110.006 Y125.246 F30000
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F2274
G1 X110.006 Y124.74 E.01554
G1 X108.994 Y124.74 E.03109
G1 X108.994 Y127.26 E.07745
G1 X110.006 Y127.26 E.03109
G1 X110.006 Y125.306 E.06006
G1 X109.659 Y125.246 F30000
; LINE_WIDTH: 0.36026
G1 F2274
G1 X109.659 Y125.087 E.0041
G1 X109.341 Y125.087 E.00821
G1 X109.341 Y126.913 E.04722
G1 X109.659 Y126.913 E.00821
G1 X109.659 Y125.306 E.04157
G1 X109.367 Y124.348 F30000
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2274
G1 X110.05 Y124.348 E.02263
G1 X110.05 Y123.402 E.03138
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 22.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 113/150
; update layer progress
M73 L113
M991 S0 P112 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z22.8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z22.8
G1 Z22.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z23 F30000
G1 X108.95 Y116.255 Z23
G1 Z22.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 22.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 114/150
; update layer progress
M73 L114
M991 S0 P113 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z23 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z23
G1 Z22.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
M73 P85 R3
G1 E-.04 F1800
G1 X108.95 Y135.745 Z23.2 F30000
G1 Z22.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
M73 P85 R2
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 23
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 115/150
; update layer progress
M73 L115
M991 S0 P114 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z23.2 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z23.2
G1 Z23
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z23.4 F30000
G1 X108.95 Y116.255 Z23.4
G1 Z23
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 23.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 116/150
; update layer progress
M73 L116
M991 S0 P115 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z23.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z23.4
G1 Z23.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z23.6 F30000
G1 Z23.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 23.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 117/150
; update layer progress
M73 L117
M991 S0 P116 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z23.6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z23.6
G1 Z23.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
M73 P86 R2
G1 F12000
M204 S10000
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z23.8 F30000
G1 X108.95 Y116.255 Z23.8
G1 Z23.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 23.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 118/150
; update layer progress
M73 L118
M991 S0 P117 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z23.8 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z23.8
G1 Z23.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z24 F30000
G1 Z23.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 23.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 119/150
; update layer progress
M73 L119
M991 S0 P118 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z24 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z24
G1 Z23.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z24.2 F30000
G1 X108.95 Y116.255 Z24.2
G1 Z23.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 24
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
M73 P87 R2
G1 E-.04 F1800
; layer num/total_layer_count: 120/150
; update layer progress
M73 L120
M991 S0 P119 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z24.2 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z24.2
G1 Z24
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z24.4 F30000
G1 Z24
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 24.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 121/150
; update layer progress
M73 L121
M991 S0 P120 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z24.4 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z24.4
G1 Z24.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z24.6 F30000
G1 X108.95 Y116.255 Z24.6
G1 Z24.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 24.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 122/150
; update layer progress
M73 L122
M991 S0 P121 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z24.6 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z24.6
G1 Z24.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z24.8 F30000
G1 Z24.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
M73 P88 R2
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 24.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 123/150
; update layer progress
M73 L123
M991 S0 P122 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z24.8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z24.8
G1 Z24.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z25 F30000
G1 X108.95 Y116.255 Z25
G1 Z24.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 24.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 124/150
; update layer progress
M73 L124
M991 S0 P123 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z25 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z25
G1 Z24.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z25.2 F30000
G1 Z24.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 25
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 125/150
; update layer progress
M73 L125
M991 S0 P124 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z25.2 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z25.2
G1 Z25
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z25.4 F30000
G1 X108.95 Y116.255 Z25.4
G1 Z25
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
M73 P89 R2
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 25.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 126/150
; update layer progress
M73 L126
M991 S0 P125 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z25.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z25.4
G1 Z25.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z25.6 F30000
G1 Z25.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 25.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 127/150
; update layer progress
M73 L127
M991 S0 P126 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z25.6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z25.6
G1 Z25.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z25.8 F30000
G1 X108.95 Y116.255 Z25.8
G1 Z25.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 25.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 128/150
; update layer progress
M73 L128
M991 S0 P127 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z25.8 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z25.8
G1 Z25.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z26 F30000
M73 P90 R2
G1 Z25.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
M73 P90 R1
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 25.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 129/150
; update layer progress
M73 L129
M991 S0 P128 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z26 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z26
G1 Z25.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z26.2 F30000
G1 X108.95 Y116.255 Z26.2
G1 Z25.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 26
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 130/150
; update layer progress
M73 L130
M991 S0 P129 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z26.2 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z26.2
G1 Z26
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z26.4 F30000
G1 Z26
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 26.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 131/150
; update layer progress
M73 L131
M991 S0 P130 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z26.4 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z26.4
G1 Z26.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
M73 P91 R1
G1 X108.846 Y130.644 Z26.6 F30000
G1 X108.95 Y116.255 Z26.6
G1 Z26.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 26.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 132/150
; update layer progress
M73 L132
M991 S0 P131 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z26.6 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z26.6
G1 Z26.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z26.8 F30000
G1 Z26.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 26.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 133/150
; update layer progress
M73 L133
M991 S0 P132 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z26.8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z26.8
G1 Z26.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z27 F30000
G1 X108.95 Y116.255 Z27
G1 Z26.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 26.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 134/150
; update layer progress
M73 L134
M991 S0 P133 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z27 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z27
G1 Z26.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
M73 P92 R1
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z27.2 F30000
G1 Z26.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 27
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 135/150
; update layer progress
M73 L135
M991 S0 P134 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z27.2 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z27.2
G1 Z27
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z27.4 F30000
G1 X108.95 Y116.255 Z27.4
G1 Z27
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 27.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 136/150
; update layer progress
M73 L136
M991 S0 P135 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z27.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z27.4
G1 Z27.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z27.6 F30000
G1 Z27.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 27.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 137/150
; update layer progress
M73 L137
M991 S0 P136 ;notify layer change
; OBJECT_ID: 15
G17
M73 P93 R1
G3 Z27.6 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z27.6
G1 Z27.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z27.8 F30000
G1 X108.95 Y116.255 Z27.8
G1 Z27.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 27.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 138/150
; update layer progress
M73 L138
M991 S0 P137 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z27.8 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z27.8
G1 Z27.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z28 F30000
G1 Z27.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 27.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 139/150
; update layer progress
M73 L139
M991 S0 P138 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z28 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z28
G1 Z27.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z28.2 F30000
G1 X108.95 Y116.255 Z28.2
G1 Z27.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
M73 P94 R1
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 28
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 140/150
; update layer progress
M73 L140
M991 S0 P139 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z28.2 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z28.2
G1 Z28
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z28.4 F30000
G1 Z28
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 28.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 141/150
; update layer progress
M73 L141
M991 S0 P140 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z28.4 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z28.4
G1 Z28.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z28.6 F30000
G1 X108.95 Y116.255 Z28.6
G1 Z28.2
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 28.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 142/150
; update layer progress
M73 L142
M991 S0 P141 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z28.6 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z28.6
G1 Z28.4
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z28.8 F30000
G1 Z28.4
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
M73 P95 R1
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
M73 P95 R0
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 28.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 143/150
; update layer progress
M73 L143
M991 S0 P142 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z28.8 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z28.8
G1 Z28.6
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z29 F30000
G1 X108.95 Y116.255 Z29
G1 Z28.6
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 28.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 144/150
; update layer progress
M73 L144
M991 S0 P143 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z29 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z29
G1 Z28.8
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2100
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2100
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.95 Y135.745 Z29.2 F30000
G1 Z28.8
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2100
G1 X108.95 Y137.374 E.05401
G1 X110.05 Y136.274 E.05157
G1 X110.05 Y131.078 E.17239
G1 X108.95 Y129.978 E.05157
G1 X108.95 Y129.698 E.0093
G1 X110.05 Y128.598 E.05157
G1 X110.05 Y123.402 E.17239
G1 X108.95 Y122.302 E.05157
G1 X108.95 Y122.022 E.0093
G1 X110.05 Y120.922 E.05157
G1 X110.05 Y115.726 E.17239
G1 X108.95 Y114.626 E.05157
G1 X108.95 Y116.255 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 29
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y114.626 E-.61876
G1 X109.213 Y114.889 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 145/150
; update layer progress
M73 L145
M991 S0 P144 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z29.2 I-1.215 J.063 P1  F30000
G1 X110.398 Y137.898 Z29.2
G1 Z29
G1 E.8 F1800
; FEATURE: Inner wall
G1 F2145
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F2145
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.846 Y130.644 Z29.4 F30000
G1 X108.95 Y116.255 Z29.4
M73 P96 R0
G1 Z29
G1 E.8 F1800
; FEATURE: Sparse infill
; LINE_WIDTH: 0.45
G1 F2145
G1 X108.95 Y114.626 E.05401
G1 X110.05 Y115.726 E.05157
G1 X110.05 Y120.922 E.17239
G1 X108.95 Y122.022 E.05157
G1 X108.95 Y122.302 E.0093
G1 X110.05 Y123.402 E.05157
G1 X110.05 Y128.598 E.17239
G1 X108.95 Y129.698 E.05157
G1 X108.95 Y129.978 E.0093
G1 X110.05 Y131.078 E.05157
G1 X110.05 Y136.274 E.17239
G1 X108.95 Y137.374 E.05157
G1 X108.95 Y135.745 E.05401
; CHANGE_LAYER
; Z_HEIGHT: 29.2
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15476.087
G1 X108.95 Y137.374 E-.61876
G1 X109.213 Y137.111 E-.14124
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 146/150
; update layer progress
M73 L146
M991 S0 P145 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z29.4 I-.673 J1.014 P1  F30000
G1 X110.398 Y137.898 Z29.4
G1 Z29.2
G1 E.8 F1800
; FEATURE: Inner wall
G1 F3127
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3127
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X108.856 Y130.644 Z29.6 F30000
G1 X108.994 Y114.494 Z29.6
G1 Z29.2
G1 E.8 F1800
; FEATURE: Floating vertical shell
; LINE_WIDTH: 0.41999
G1 F3127
G1 X108.994 Y137.506 E.70707
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y114.494 E.70707
G1 X109.054 Y114.494 E.02924
G1 X109.341 Y114.841 F30000
; LINE_WIDTH: 0.36026
G1 F3127
G1 X109.341 Y137.159 E.57711
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y114.841 E.57711
G1 X109.401 Y114.841 E.00665
; CHANGE_LAYER
; Z_HEIGHT: 29.4
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F12000
G1 X109.659 Y114.841 E-.09779
G1 X109.659 Y116.584 E-.66221
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 147/150
; update layer progress
M73 L147
M991 S0 P146 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z29.6 I-1.216 J.042 P1  F30000
G1 X110.398 Y137.898 Z29.6
G1 Z29.4
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3170
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3170
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.189 Y130.654 Z29.8 F30000
G1 X110.006 Y115 Z29.8
G1 Z29.4
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3170
G1 X110.006 Y114.494 E.01554
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y137.506 E.70707
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y115.06 E.68968
G1 X109.659 Y115 F30000
; LINE_WIDTH: 0.36026
G1 F3170
G1 X109.659 Y114.841 E.0041
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y137.159 E.57711
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y115.06 E.57145
; CHANGE_LAYER
; Z_HEIGHT: 29.6
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 148/150
; update layer progress
M73 L148
M991 S0 P147 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z29.8 I-1.216 J.043 P1  F30000
G1 X110.398 Y137.898 Z29.8
G1 Z29.6
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3170
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3170
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.189 Y130.654 Z30 F30000
G1 X110.006 Y115 Z30
G1 Z29.6
M73 P97 R0
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3170
G1 X110.006 Y114.494 E.01554
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y137.506 E.70707
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y115.06 E.68968
G1 X109.659 Y115 F30000
; LINE_WIDTH: 0.36026
G1 F3170
G1 X109.659 Y114.841 E.0041
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y137.159 E.57711
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y115.06 E.57145
; CHANGE_LAYER
; Z_HEIGHT: 29.8
; LAYER_HEIGHT: 0.199999
; WIPE_START
G1 F15000
G1 X109.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 149/150
; update layer progress
M73 L149
M991 S0 P148 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z30 I-1.216 J.043 P1  F30000
G1 X110.398 Y137.898 Z30
G1 Z29.8
G1 E.8 F1800
; FEATURE: Inner wall
; LINE_WIDTH: 0.45
G1 F3170
G1 X108.602 Y137.898 E.05957
G1 X108.602 Y114.102 E.78935
G1 X110.398 Y114.102 E.05957
G1 X110.398 Y137.838 E.78736
M204 S250
G1 X110.79 Y138.29 F30000
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3170
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
G1 X108.791 Y138.276 E-.76
; WIPE_END
G1 E-.04 F1800
G1 X109.189 Y130.654 Z30.2 F30000
G1 X110.006 Y115 Z30.2
G1 Z29.8
G1 E.8 F1800
; FEATURE: Internal solid infill
; LINE_WIDTH: 0.41999
G1 F3170
G1 X110.006 Y114.494 E.01554
G1 X108.994 Y114.494 E.03109
G1 X108.994 Y137.506 E.70707
G1 X110.006 Y137.506 E.03109
G1 X110.006 Y115.06 E.68968
G1 X109.659 Y115 F30000
; LINE_WIDTH: 0.36026
G1 F3170
G1 X109.659 Y114.841 E.0041
G1 X109.341 Y114.841 E.00821
G1 X109.341 Y137.159 E.57711
G1 X109.659 Y137.159 E.00821
G1 X109.659 Y115.06 E.57145
; CHANGE_LAYER
; Z_HEIGHT: 30
; LAYER_HEIGHT: 0.200001
; WIPE_START
G1 F15000
G1 X109.659 Y117.06 E-.76
; WIPE_END
G1 E-.04 F1800
; layer num/total_layer_count: 150/150
; update layer progress
M73 L150
M991 S0 P149 ;notify layer change
; OBJECT_ID: 15
G17
G3 Z30.2 I-1.215 J.065 P1  F30000
G1 X110.79 Y138.29 Z30.2
G1 Z30
G1 E.8 F1800
; FEATURE: Outer wall
; LINE_WIDTH: 0.42
G1 F3495
M204 S5000
G1 X108.21 Y138.29 E.07928
G1 X108.21 Y113.71 E.75528
G1 X110.79 Y113.71 E.07928
G1 X110.79 Y138.23 E.75343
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
M204 S10000
G1 X110.583 Y137.285 F30000
; FEATURE: Top surface
G1 F3495
M204 S2000
G1 X109.785 Y138.083 E.03467
G1 X109.252 Y138.083
G1 X110.583 Y136.752 E.05784
G1 X110.583 Y136.218
G1 X108.718 Y138.083 E.08101
G1 X108.417 Y137.85
G1 X110.583 Y135.685 E.09409
G1 X110.583 Y135.152
G1 X108.417 Y137.317 E.09409
G1 X108.417 Y136.784
G1 X110.583 Y134.619 E.09409
G1 X110.583 Y134.085
G1 X108.417 Y136.251 E.09409
G1 X108.417 Y135.717
G1 X110.583 Y133.552 E.09409
G1 X110.583 Y133.019
G1 X108.417 Y135.184 E.09409
G1 X108.417 Y134.651
G1 X110.583 Y132.486 E.09409
G1 X110.583 Y131.952
G1 X108.417 Y134.118 E.09409
M73 P98 R0
G1 X108.417 Y133.584
G1 X110.583 Y131.419 E.09409
G1 X110.583 Y130.886
G1 X108.417 Y133.051 E.09409
G1 X108.417 Y132.518
G1 X110.583 Y130.352 E.09409
G1 X110.583 Y129.819
G1 X108.417 Y131.984 E.09409
G1 X108.417 Y131.451
G1 X110.583 Y129.286 E.09409
G1 X110.583 Y128.753
G1 X108.417 Y130.918 E.09409
G1 X108.417 Y130.385
G1 X110.583 Y128.219 E.09409
G1 X110.583 Y127.686
G1 X108.417 Y129.851 E.09409
G1 X108.417 Y129.318
G1 X110.583 Y127.153 E.09409
G1 X110.583 Y126.62
G1 X108.417 Y128.785 E.09409
G1 X108.417 Y128.252
G1 X110.583 Y126.086 E.09409
G1 X110.583 Y125.553
G1 X108.417 Y127.718 E.09409
G1 X108.417 Y127.185
G1 X110.583 Y125.02 E.09409
G1 X110.583 Y124.487
G1 X108.417 Y126.652 E.09409
G1 X108.417 Y126.119
G1 X110.583 Y123.953 E.09409
G1 X110.583 Y123.42
G1 X108.417 Y125.585 E.09409
G1 X108.417 Y125.052
G1 X110.583 Y122.887 E.09409
G1 X110.583 Y122.354
G1 X108.417 Y124.519 E.09409
G1 X108.417 Y123.986
G1 X110.583 Y121.82 E.09409
G1 X110.583 Y121.287
G1 X108.417 Y123.452 E.09409
G1 X108.417 Y122.919
G1 X110.583 Y120.754 E.09409
G1 X110.583 Y120.221
G1 X108.417 Y122.386 E.09409
G1 X108.417 Y121.853
G1 X110.583 Y119.687 E.09409
G1 X110.583 Y119.154
G1 X108.417 Y121.319 E.09409
G1 X108.417 Y120.786
G1 X110.583 Y118.621 E.09409
G1 X110.583 Y118.088
G1 X108.417 Y120.253 E.09409
G1 X108.417 Y119.72
G1 X110.583 Y117.554 E.09409
G1 X110.583 Y117.021
G1 X108.417 Y119.186 E.09409
G1 X108.417 Y118.653
G1 X110.583 Y116.488 E.09409
G1 X110.583 Y115.955
G1 X108.417 Y118.12 E.09409
G1 X108.417 Y117.587
G1 X110.583 Y115.421 E.09409
G1 X110.583 Y114.888
G1 X108.417 Y117.053 E.09409
G1 X108.417 Y116.52
G1 X110.583 Y114.355 E.09409
G1 X110.487 Y113.917
G1 X108.417 Y115.987 E.08993
G1 X108.417 Y115.454
G1 X109.954 Y113.917 E.06675
G1 X109.42 Y113.917
G1 X108.417 Y114.92 E.04358
G1 X108.417 Y114.387
G1 X108.887 Y113.917 E.02041
; close powerlost recovery
M1003 S0
; WIPE_START
G1 F12000
M204 S10000
G1 X108.417 Y114.387 E-.25237
G1 X108.417 Y114.92 E-.20264
G1 X108.985 Y114.353 E-.30499
; WIPE_END
G1 E-.04 F1800
G17
G3 Z30.4 I1.217 J0 P1  F30000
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
G1 Z30.5 F900 ; lower z a little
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

    G1 Z130 F600
    G1 Z128

M400 P100
M17 R ; restore z current

M220 S100  ; Reset feedrate magnitude
M201.2 K1.0 ; Reset acc magnitude
M73.2   R1.0 ;Reset left time magnitude
M1002 set_gcode_claim_speed_level : 0

M17 X0.8 Y0.8 Z0.5 ; lower motor current to 45% power
M73 P100 R0
; EXECUTABLE_BLOCK_END

