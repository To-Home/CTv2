extends Node2D




@onready var color_rect_no_anim = $ColorRect_NoAnim
@onready var color_rect = $ColorRect




@onready var main_buttons = $MainButtons
@onready var title = $Title
@onready var title_img = $TitleImg

@onready var select_data = $SelectData

@onready var stats_screen = $StatsScreen
@onready var confirm_screen = $ConfirmScreen

@onready var chart = $chart
@onready var chart_screen = $chart/ChartScreen


#audio
@onready var click_audio = $Audio/clickAudio
@onready var hover_audio = $Audio/hoverAudio


var debug = false

var bgstock : stock

var real_main = false


var zoom_level = 1

@onready var title_info = $Control/TitleInfo


var posi_bar_col : String = Color.GREEN.to_html()
var nega_bar_col : String = Color.FIREBRICK.to_html()


var enable_flash = true
var temp_cursor = load("res://Graphics/UI/Cursors/cursor_none.png")
func _ready():
	
#	var connected_joypads = Input.get_connected_joypads()
#
#	if connected_joypads.size() > 0:
#		is_controller = true
#
#		play_button.grab_focus()
		
	if RenderingServer.get_rendering_device() != null:
		pass
	else:
		var bg_filter = color_rect.material
		bg_filter.set("shader_parameter/offset" , Vector2(1,1))
		var bg_filter2 = color_rect_no_anim.material
		bg_filter2.set("shader_parameter/offset" , Vector2(1,1))
	
	
	Input.set_custom_mouse_cursor(temp_cursor)
	if OS.has_feature("BRICK") == true:
		crash_error.visible = true
		error_message.text = "YOU HAVE LAUNCHED THE OUTDATED VERSION.\n\nPLEASE FOLLOW THE GUIDE PROVIDED IN THE DISCORD CHANNEL TO ACCESS THE NEW PLAYTEST.\n\nYOU CAN NAVIGATE TO THE LATEST PLAYTEST BY RIGHT CLICKING THE PLAYTEST ON STEAM, THEN GOING THROUGH PROPERTIES > BETAS, AND ENTERING THE ACCESS CODE PROVIDED IN YOUR EMAIL."
	
	elif OS.has_feature("PLAYTEST") == true:
		title_info.text = "[right]PLAYTEST 2.4

 GAME BY NAIIVE
INSIDER TRADING
"

	elif OS.has_feature("DEMO") == true:
		title_info.text = "[right]DEMO 0.5

 GAME BY NAIIVE
INSIDER TRADING
"
	else:
		title_info.text = title_info.text.replace("1.0","1.1")
	print("??? START SCREEN READY")
	f_xap.play("RESET")
	#title_info.add_theme_font_override("normal_font", load("res://fonts/Kubasta.ttf"))
	#title_info.get_theme()
#	if OS.has_feature("DEMO") == true:
#		debug = false
		
	#steam_check()
	prev_difficulty.disabled = true
	
	SaveNum.tutorial_enabled = false
	SaveNum.difficulty = -1
	#SaveNum.current_char = 1
	
	
	setup_error()
	
	setup_text_ui()
	
	
	var global_save_data : global_save
	var global_setting_data : global_settings
	
	if FileAccess.file_exists("user://savegame0.save") == false:
		global_save_data = global_save.new()
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
	

		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)	
		
		var parsed_save = JSON.parse_string(save_file.get_as_text())
		
		var testsavedata = {
			"tutorial_complete": global_save_data.tutorial_complete,
			"game_count": global_save_data.game_count,
			"win_rate": global_save_data.win_rate,
			"lose_count": global_save_data.lose_count,
			"win_count": global_save_data.win_count,
			
			"char1_locked": global_save_data.char1_locked,
			"char2_locked": global_save_data.char2_locked,
			"char3_locked": global_save_data.char3_locked,
			"char4_locked": global_save_data.char4_locked,
			"char5_locked": global_save_data.char5_locked,
			"char6_locked": global_save_data.char6_locked,
			"char7_locked": global_save_data.char7_locked,
			"char8_locked": global_save_data.char8_locked,
			"char9_locked": global_save_data.char9_locked,
			"char10_locked": global_save_data.char10_locked,
			"char11_locked": global_save_data.char11_locked,
			"char12_locked": global_save_data.char12_locked,
			
			"meta999_locked": global_save_data.meta999_locked,
			"meta1001_locked": global_save_data.meta1001_locked,
			"meta1002_locked": global_save_data.meta1002_locked,
			"meta1003_locked": global_save_data.meta1003_locked,
			"meta1004_locked": global_save_data.meta1004_locked,
			"meta1005_locked": global_save_data.meta1005_locked,
			
			
			"ach_queue_dic": global_save_data.ach_queue_dic.duplicate(),
			"difficulty_status": global_save_data.difficulty_status.duplicate(),
			
			"update_036_booted": true,
			"update_040_booted": true,
			
			"last_difficulty": -1,
			"last_char": 1,

			
			
			"seen_cards": global_save_data.seen_cards.duplicate(),
			"seen_perks": global_save_data.seen_perks.duplicate(),
			"seen_pills": global_save_data.seen_pills.duplicate(),
			
			}
			
		var jsonstring = JSON.stringify(testsavedata)
	
		save_file.store_line(jsonstring)
		save_file.close()
	
	
	#FOR ADDED STATS ON PATCH 0.3.0
	else:
		global_save_data = global_save.new()
		
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
		
		var parsed_save = JSON.parse_string(save_file.get_as_text())
		
		save_file.close()
		if parsed_save != null:
			if parsed_save.has("char1_locked") == false:
				parsed_save["char1_locked"] = global_save_data.char1_locked
				parsed_save["char2_locked"] = global_save_data.char2_locked
				parsed_save["char3_locked"] = global_save_data.char3_locked
				parsed_save["char4_locked"] = global_save_data.char4_locked
				parsed_save["char5_locked"] = global_save_data.char5_locked
				parsed_save["char6_locked"] = global_save_data.char6_locked
				parsed_save["char7_locked"] = global_save_data.char7_locked
				parsed_save["char8_locked"] = global_save_data.char8_locked
				parsed_save["char9_locked"] = global_save_data.char9_locked
				parsed_save["char10_locked"] = global_save_data.char10_locked
				parsed_save["char11_locked"] = global_save_data.char11_locked
				parsed_save["char12_locked"] = global_save_data.char12_locked
				
				parsed_save["ach_queue_dic"] = global_save_data.ach_queue_dic.duplicate(true)
			
			if parsed_save["ach_queue_dic"].has("4") == false:
				parsed_save["ach_queue_dic"]["4"] = global_save_data.ach_queue_dic[4]
			
			if parsed_save["ach_queue_dic"].has("5") == false:
				parsed_save["ach_queue_dic"]["5"] = global_save_data.ach_queue_dic[5]
				
			if parsed_save["ach_queue_dic"].has("6") == false:
				parsed_save["ach_queue_dic"]["6"] = global_save_data.ach_queue_dic[6]
			
			if parsed_save["ach_queue_dic"].has("7") == false:
				parsed_save["ach_queue_dic"]["7"] = global_save_data.ach_queue_dic[7]
			
			if parsed_save["ach_queue_dic"].has("8") == false:
				parsed_save["ach_queue_dic"]["8"] = global_save_data.ach_queue_dic[8]
				print("*****************1")
				var clr_list : Array
				for x in parsed_save["difficulty_status"].keys():
					print("*****************2", x)
					for xx in parsed_save["difficulty_status"][x]["cleared_chars"]:
						print("*****************3", xx)
						if clr_list.has(xx) == false:
							clr_list += [xx]
							print("*****************4", clr_list)
				
				if clr_list.size() >= 3:
					parsed_save["ach_queue_dic"]["8"]["is_queued"] = 1
					set_achievement("ACH_ULC_FLY")
				
			if parsed_save["ach_queue_dic"].has("9") == false:
				parsed_save["ach_queue_dic"]["9"] = global_save_data.ach_queue_dic[9]
				if parsed_save["win_count"] >= 3:
					parsed_save["ach_queue_dic"]["9"]["is_queued"] = 1
					set_achievement("ACH_ULC_PLU")
			
			if parsed_save["ach_queue_dic"].has("10") == false:
				parsed_save["ach_queue_dic"]["10"] = global_save_data.ach_queue_dic[10]
#				if parsed_save["game_count"] > 0:
#					parsed_save["ach_queue_dic"]["10"]["is_queued"] = 1
			
			if parsed_save["ach_queue_dic"].has("11") == false:
				parsed_save["ach_queue_dic"]["11"] = global_save_data.ach_queue_dic[11]
				var seen_list : Array
				
				for y in parsed_save["seen_cards"]:
					if seen_list.has(int(y)) == false:
						seen_list += [int(y)]
				if seen_list.size() >= 100:
					parsed_save["ach_queue_dic"]["11"]["is_queued"] = 1
					set_achievement("ACH_ULC_LML")
					
			elif parsed_save["ach_queue_dic"]["11"]["is_queued"] == 0:
				var seen_list : Array
				
				for y in parsed_save["seen_cards"]:
					if seen_list.has(int(y)) == false:
						seen_list += [int(y)]
				if seen_list.size() >= 100:
					parsed_save["ach_queue_dic"]["11"]["is_queued"] = 1
					set_achievement("ACH_ULC_LML")
			else:
				var seen_list : Array
				
				for y in parsed_save["seen_cards"]:
					if seen_list.has(int(y)) == false:
						seen_list += [int(y)]
				if seen_list.size() >= 100:
					#parsed_save["ach_queue_dic"]["11"]["is_queued"] = 1
					set_achievement("ACH_ULC_LML")
			
			
			if parsed_save.has("meta999_locked") == false:
				parsed_save["meta999_locked"] = global_save_data.meta999_locked
				parsed_save["ach_queue_dic"]["999"] = global_save_data.ach_queue_dic[999]
			
			
				
			if parsed_save.has("meta1001_locked") == false:
				parsed_save["meta1001_locked"] = global_save_data.meta1001_locked
				parsed_save["ach_queue_dic"]["1001"] = global_save_data.ach_queue_dic[1001]
			
			if parsed_save.has("meta1002_locked") == false:
				parsed_save["meta1002_locked"] = global_save_data.meta1002_locked
				parsed_save["ach_queue_dic"]["1002"] = global_save_data.ach_queue_dic[1002]
			
			if parsed_save.has("meta1003_locked") == false:
				if OS.has_feature("PLAYTEST") and parsed_save["ach_queue_dic"]["1002"] == true:
					parsed_save["meta1003_locked"] = true
					parsed_save["ach_queue_dic"]["1003"] = global_save_data.ach_queue_dic[1003]
					parsed_save["ach_queue_dic"]["1003"]["is_queued"] = 2
						
				else:
					parsed_save["meta1003_locked"] = global_save_data.meta1003_locked
					parsed_save["ach_queue_dic"]["1003"] = global_save_data.ach_queue_dic[1003]
			
			if parsed_save.has("meta1004_locked") == false:
				if OS.has_feature("PLAYTEST") and parsed_save["ach_queue_dic"]["1002"] == true:
					parsed_save["meta1004_locked"] = true
					parsed_save["ach_queue_dic"]["1004"] = global_save_data.ach_queue_dic[1004]
					parsed_save["ach_queue_dic"]["1004"]["is_queued"] = 2
						
				else:
					parsed_save["meta1004_locked"] = global_save_data.meta1004_locked
					parsed_save["ach_queue_dic"]["1004"] = global_save_data.ach_queue_dic[1004]
			
			if parsed_save.has("meta1005_locked") == false:
				if OS.has_feature("PLAYTEST") and parsed_save["ach_queue_dic"]["1002"] == true:
					parsed_save["meta1005_locked"] = true
					parsed_save["ach_queue_dic"]["1005"] = global_save_data.ach_queue_dic[1005]
					parsed_save["ach_queue_dic"]["1005"]["is_queued"] = 2
						
				else:
					parsed_save["meta1005_locked"] = global_save_data.meta1005_locked
					parsed_save["ach_queue_dic"]["1005"] = global_save_data.ach_queue_dic[1005]
					
			
			
			if parsed_save.has("difficulty_status") == false:
				parsed_save["difficulty_status"] = global_save_data.difficulty_status.duplicate()
			if parsed_save["difficulty_status"].has("-1") == false:
				parsed_save["difficulty_status"]["-1"] = global_save_data.difficulty_status["-1"].duplicate()
				
			if parsed_save["difficulty_status"].has("2") == false:
				parsed_save["difficulty_status"]["2"] = global_save_data.difficulty_status["2"].duplicate()
			if parsed_save["difficulty_status"].has("3") == false:
				parsed_save["difficulty_status"]["3"] = global_save_data.difficulty_status["3"].duplicate()
			if parsed_save["difficulty_status"].has("4") == false:
				parsed_save["difficulty_status"]["4"] = global_save_data.difficulty_status["4"].duplicate()
			if parsed_save["difficulty_status"].has("5") == false:
				parsed_save["difficulty_status"]["5"] = global_save_data.difficulty_status["5"].duplicate()
				
			if parsed_save.has("update_036_booted") == false:
				parsed_save["update_036_booted"] = global_save_data.update_036_booted
			
			if parsed_save.has("update_040_booted") == false:
				parsed_save["update_040_booted"] = global_save_data.update_040_booted
			
			if parsed_save.has("last_difficulty") == false:
				parsed_save["last_difficulty"] = global_save_data.last_difficulty
			elif parsed_save["last_difficulty"] == null:
				parsed_save["last_difficulty"] = -1
				
			if parsed_save.has("last_char") == false:
				parsed_save["last_char"] = global_save_data.last_char
			
			
			
			if parsed_save.has("seen_cards") == false:
				parsed_save["seen_cards"] = global_save_data.seen_cards
				parsed_save["seen_perks"] = global_save_data.seen_perks
				parsed_save["seen_pills"] = global_save_data.seen_pills
			
			
			var jsonstring = JSON.stringify(parsed_save)

			var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
			new_save_file.store_string(jsonstring)  # Writes your clean JSON
			new_save_file.close()
		
		if parsed_save["last_difficulty"] != null:
			SaveNum.difficulty = parsed_save["last_difficulty"]
			
		SaveNum.current_char = parsed_save["last_char"]
		
		
		
	#FOR BACKUP SAVE/LOAD
	if 1 == 1:#FileAccess.file_exists("user://savegame0_backup.save") == false:
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
		
		var parsed_save = JSON.parse_string(save_file.get_as_text())
		
		save_file.close()
		
		if parsed_save != null:
			var jsonstring = JSON.stringify(parsed_save)
			
			var new_save_file = FileAccess.open("user://savegame0_backup.save", FileAccess.WRITE)  # Clears file
			new_save_file.store_string(jsonstring)  # Writes your clean JSON
			new_save_file.close()
			
		elif parsed_save == null:
			#IF THERE IS NO BACKUP, RESET PROGRESSION TO DEFAULT
			if FileAccess.file_exists("user://savegame0_backup.save") == false:
				global_save_data = global_save.new()
				var testsavedata = {
				"tutorial_complete": global_save_data.tutorial_complete,
				"game_count": global_save_data.game_count,
				"win_rate": global_save_data.win_rate,
				"lose_count": global_save_data.lose_count,
				"win_count": global_save_data.win_count,
				
				"char1_locked": global_save_data.char1_locked,
				"char2_locked": global_save_data.char2_locked,
				"char3_locked": global_save_data.char3_locked,
				"char4_locked": global_save_data.char4_locked,
				"char5_locked": global_save_data.char5_locked,
				"char6_locked": global_save_data.char6_locked,
				"char7_locked": global_save_data.char7_locked,
				"char8_locked": global_save_data.char8_locked,
				"char9_locked": global_save_data.char9_locked,
				"char10_locked": global_save_data.char10_locked,
				"char11_locked": global_save_data.char11_locked,
				"char12_locked": global_save_data.char12_locked,
				
				
				"meta999_locked": global_save_data.meta999_locked,
				"meta1001_locked": global_save_data.meta1001_locked,
				"meta1002_locked": global_save_data.meta1002_locked,
				"meta1003_locked": global_save_data.meta1003_locked,
				"meta1004_locked": global_save_data.meta1004_locked,
				"meta1005_locked": global_save_data.meta1005_locked,
				
				
				"ach_queue_dic": global_save_data.ach_queue_dic.duplicate(),
				"difficulty_status": global_save_data.difficulty_status.duplicate(),
				
				"update_036_booted": true,
				"update_040_booted": true,
				
				"last_difficulty": -1,
				"last_char": 1,
			
				
				"seen_cards": global_save_data.seen_cards.duplicate(),
				"seen_perks": global_save_data.seen_perks.duplicate(),
				"seen_pills": global_save_data.seen_pills.duplicate(),
				
				}
				
				var jsonstring = JSON.stringify(testsavedata)
				
				var new_save_file = FileAccess.open("user://savegame0_backup.save", FileAccess.WRITE)  # Clears file
				new_save_file.store_string(jsonstring)  # Writes your clean JSON
				new_save_file.close()
				
				var fix_main_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)
				fix_main_file.store_string(jsonstring)
				fix_main_file.close()
				
			#IF THERE IS BACKUP, OVERWRITE SAVEGAME0 WITH BACKUP
			else:
				var backup_save_file = FileAccess.open("user://savegame0_backup.save", FileAccess.READ)	
		
				var backup_parsed_save = JSON.parse_string(backup_save_file.get_as_text())
				
				backup_save_file.close()
				
				if backup_parsed_save != null:
					
					var jsonstring = JSON.stringify(backup_parsed_save)
				
					var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
					new_save_file.store_string(jsonstring)  # Writes your clean JSON
					new_save_file.close()
				
				else:
					global_save_data = global_save.new()
					var testsavedata = {
					"tutorial_complete": global_save_data.tutorial_complete,
					"game_count": global_save_data.game_count,
					"win_rate": global_save_data.win_rate,
					"lose_count": global_save_data.lose_count,
					"win_count": global_save_data.win_count,
					
					"char1_locked": global_save_data.char1_locked,
					"char2_locked": global_save_data.char2_locked,
					"char3_locked": global_save_data.char3_locked,
					"char4_locked": global_save_data.char4_locked,
					"char5_locked": global_save_data.char5_locked,
					"char6_locked": global_save_data.char6_locked,
					"char7_locked": global_save_data.char7_locked,
					"char8_locked": global_save_data.char8_locked,
					"char9_locked": global_save_data.char9_locked,
					"char10_locked": global_save_data.char10_locked,
					"char11_locked": global_save_data.char11_locked,
					"char12_locked": global_save_data.char12_locked,
					
					"meta999_locked": global_save_data.meta999_locked,
					"meta1001_locked": global_save_data.meta1001_locked,
					"meta1002_locked": global_save_data.meta1002_locked,
					"meta1003_locked": global_save_data.meta1003_locked,
					"meta1004_locked": global_save_data.meta1004_locked,
					"meta1005_locked": global_save_data.meta1005_locked,
					
					
					"ach_queue_dic": global_save_data.ach_queue_dic.duplicate(),
					"difficulty_status": global_save_data.difficulty_status.duplicate(),
					
					"update_036_booted": true,
					"update_040_booted": true,
					
					"last_difficulty": -1,
					"last_char": 1,
			
					
					"seen_cards": global_save_data.seen_cards.duplicate(),
					"seen_perks": global_save_data.seen_perks.duplicate(),
					"seen_pills": global_save_data.seen_pills.duplicate(),
					
					}
					
					var jsonstring = JSON.stringify(testsavedata)
					
					var new_save_file = FileAccess.open("user://savegame0_backup.save", FileAccess.WRITE)  # Clears file
					new_save_file.store_string(jsonstring)  # Writes your clean JSON
					new_save_file.close()
					
					var fix_main_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)
					fix_main_file.store_string(jsonstring)
					fix_main_file.close()
					
	
	
	
	if SaveNum.difficulty == -1:
		prev_difficulty.disabled = true
		next_difficulty.disabled = false
	elif SaveNum.difficulty == 5:
		prev_difficulty.disabled = false
		next_difficulty.disabled = true
	
	
	if FileAccess.file_exists("user://settings_demo.save") == false:
		var data = global_settings.new()
		var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)	
		var settingsavedata = {
			"master_vol" : data.master_vol,
			"sfx_vol" : data.sfx_vol,
			"bgm_vol" : data.bgm_vol,
			"fullscreen" : data.fullscreen,
			"lang" : data.lang,
			"filter" : data.filter,
			"fov" : data.fov,
			"resizable_window" : data.resizable_window,
			"glow" : data.glow,
			"mouse_move" : data.mouse_move,
			"screenshake" : data.screenshake,
			"flash" : data.flash,
			"game_speed" : data.game_speed,
			"screen_res_x" : data.screen_res_x,
			"screen_res_y" : data.screen_res_y,
			
			"noise" : data.noise,
			"big_tooltip" : data.big_tooltip,
			"queued_time_mult" : data.queued_time_mult,
			"card_popup" : data.card_popup,
			"modify_reset": data.modify_reset,
			"confirm_action": data.confirm_action,
			"positive_candle_color_new" : data.positive_candle_color_new,
			"negative_candle_color_new" : data.negative_candle_color_new,
			
			"advanced_chart_options" : data.advanced_chart_options,
			"day_separator" : data.day_separator,
			
			"desaturate" : data.desaturate,
			"old_bgm" : data.old_bgm
			}
		
		var jsonstring = JSON.stringify(settingsavedata)
		
		save_file.store_line(jsonstring)
		#global_setting_data = global_settings.new()
		#ResourceSaver.save(global_setting_data, "user://settings.tres")
	
	else:
		var savefile = FileAccess.open("user://settings_demo.save", FileAccess.READ_WRITE)

		var global_settings_data = JSON.parse_string(savefile.get_as_text())

		savefile.close()

		var preset_data = global_settings.new()
		
		if global_settings_data.has("lang") == false:
			global_settings_data["lang"] = preset_data.lang
		elif global_settings_data.has("lang"):
			if global_settings_data["lang"] == "zh_TW":
				global_settings_data["lang"] = "zh_CN"
		
		if global_settings_data.has("fullscreen") == false:
			global_settings_data["fullscreen"] = preset_data.fullscreen

#		if global_settings_data.has("screen_res") == false:
#			global_settings_data["screen_res"] = preset_data.screen_res
		
		if global_settings_data.has("screen_res_x") == false:
			global_settings_data["screen_res_x"] = preset_data.screen_res_x

		if global_settings_data.has("screen_res_y") == false:
			global_settings_data["screen_res_y"] = preset_data.screen_res_y

		if global_settings_data.has("filter") == false:
			global_settings_data["filter"] = preset_data.filter

		if global_settings_data.has("screenshake") == false:
			global_settings_data["screenshake"] = preset_data.screenshake
		
		if global_settings_data.has("flash") == false:
			global_settings_data["flash"] = preset_data.flash
		
		
		
		if global_settings_data.has("fov") == false:
			global_settings_data["fov"] = preset_data.fov
			
		if global_settings_data.has("glow") == false:
			global_settings_data["glow"] = preset_data.glow

		if global_settings_data.has("mouse_move") == false:
			global_settings_data["mouse_move"] = preset_data.mouse_move

		if global_settings_data.has("game_speed") == false:
			global_settings_data["game_speed"] = preset_data.game_speed

		if global_settings_data.has("noise") == false:
			global_settings_data["noise"] = preset_data.noise

		if global_settings_data.has("big_tooltip") == false:
			global_settings_data["big_tooltip"] = preset_data.big_tooltip

		if global_settings_data.has("queued_time_mult") == false:
			global_settings_data["queued_time_mult"] = preset_data.queued_time_mult

		if global_settings_data.has("card_popup") == false:
			global_settings_data["card_popup"] = preset_data.card_popup
		
		if global_settings_data.has("modify_reset") == false:
			global_settings_data["modify_reset"] = preset_data.modify_reset
		
		if global_settings_data.has("confirm_action") == false:
			global_settings_data["confirm_action"] = preset_data.confirm_action
		
		
		if global_settings_data.has("desaturate") == false:
			global_settings_data["desaturate"] = preset_data.desaturate
			
		
		if global_settings_data.has("old_bgm") == false:
			global_settings_data["old_bgm"] = preset_data.old_bgm
			
			
		if global_settings_data.has("master_vol") == false:
			global_settings_data["master_vol"] = preset_data.master_vol

		if global_settings_data.has("sfx_vol") == false:
			global_settings_data["sfx_vol"] = preset_data.sfx_vol

		if global_settings_data.has("bgm_vol") == false:
			global_settings_data["bgm_vol"] = preset_data.bgm_vol
		
		if global_settings_data.has("advanced_chart_options") == false:
			global_settings_data["advanced_chart_options"] = preset_data.advanced_chart_options
			
		if global_settings_data.has("positive_candle_color_new") == false:
			global_settings_data["positive_candle_color_new"] = preset_data.positive_candle_color_new
			posi_bar_col = global_settings_data["positive_candle_color_new"]

			posi_color_thumbnail.color = Color.GREEN
			posi_bar_col = Color.GREEN.to_html()
			posi_bar_color_select.color = Color.GREEN
			#bgstock.posi_bar_col = Color.GREEN.to_html()

		else:
			posi_color_thumbnail.color = Color.html(global_settings_data["positive_candle_color_new"])
			posi_bar_col = global_settings_data["positive_candle_color_new"]
			posi_bar_color_select.color = Color.html(global_settings_data["positive_candle_color_new"])
			#bgstock.posi_bar_col = Color.html(global_settings_data["positive_candle_color_new"])
			
		if global_settings_data.has("negative_candle_color_new") == false:
			global_settings_data["negative_candle_color_new"] = preset_data.negative_candle_color_new
			nega_bar_col = global_settings_data["negative_candle_color_new"]

			nega_color_thumbnail.color = Color.FIREBRICK
			nega_bar_col = Color.FIREBRICK.to_html()
			nega_bar_color_select.color = Color.FIREBRICK
			#bgstock.nega_bar_col = Color.FIREBRICK.to_html()
		
		else:
			nega_color_thumbnail.color = Color.html(global_settings_data["negative_candle_color_new"])
			nega_bar_col = global_settings_data["negative_candle_color_new"]
			nega_bar_color_select.color = Color.html(global_settings_data["negative_candle_color_new"])
			#bgstock.nega_bar_col = Color.html(global_settings_data["negative_candle_color_new"])
		
		if global_settings_data.has("day_separator") == false:
			global_settings_data["day_separator"] = preset_data.day_separator
			
		else:
			nega_bar_col = global_settings_data["negative_candle_color_new"]
			nega_bar_color_select.color = Color.html(global_settings_data["negative_candle_color_new"])


			
		#ResourceSaver.save(global_settings_data, "user://settings.tres")


		var jsonstring = JSON.stringify(global_settings_data)

		var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
	
	posi_bar_color_select.position = Vector2(-44,47)
	nega_bar_color_select.position = Vector2(-44,45)
	
	posi_color_thumbnail.color = Color.html(posi_bar_col)
	nega_color_thumbnail.color = Color.html(nega_bar_col)
	
	
	var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
	
	var parsed_save = JSON.parse_string(save_file.get_as_text())
	
	save_file.close()
		
	char_lock_status = {
		1 : parsed_save["char1_locked"],
		2 : parsed_save["char2_locked"],
		3 : parsed_save["char3_locked"],
		4 : parsed_save["char4_locked"],
		5 : parsed_save["char5_locked"],
		6 : parsed_save["char6_locked"],
		7 : parsed_save["char7_locked"],
		8 : parsed_save["char8_locked"],
		9 : parsed_save["char9_locked"],
		10 : parsed_save["char10_locked"],
		11 : parsed_save["char11_locked"],
		12 : parsed_save["char12_locked"],
	}
	for x in parsed_save["difficulty_status"]:
		SaveNum.all_difficulties[str(x)]["cleared_chars"] = parsed_save["difficulty_status"][str(x)]["cleared_chars"]
		SaveNum.all_difficulties[str(x)]["lock_status"] = parsed_save["difficulty_status"][str(x)]["lock_status"]
	
	
	
	select_difficulty_text.text = "[center]INTERN"
	
	if SaveNum.all_difficulties["0"]["cleared_chars"].has(float(1)):
		select_difficulty_text.text = "[center]INTERN"
#		while select_difficulty_text.text.length() < 9:
#			select_difficulty_text.text += " "
		
		win_checkmark.visible = true
		win_checkmark.global_position.x = confirm_no_data_3.global_position.x
		win_checkmark.global_position.x += confirm_no_data_3.get_content_width() + 10
	else:
		win_checkmark.visible = false
		
	if OS.has_feature("DEMO") == true:
		select_difficulty_text.text = "[center]DEMO"
	
	
	adjust_font_size(select_difficulty_text, 20, 8, 111)
	
	portrait_id = SaveNum.current_char
	
	
	#QUEUE UP ALL ACH ALERTS
	var n = 0
	
	for x in parsed_save["ach_queue_dic"].size():
		var target_index = parsed_save["ach_queue_dic"].keys()[n]
		if parsed_save["ach_queue_dic"][str(target_index)]["is_queued"] == 1:
			queued_alerts += [target_index]
		n += 1
	
	if OS.has_feature("BRICK") == false:
		if parsed_save["update_036_booted"] == false:
			crash_error.visible = true
		
		if parsed_save["update_040_booted"] == false:
			crash_error.visible = true
	
	setup_settings()
	
	save_info_refresh()
	
	var new = load("res://stock.tscn")
	bgstock = new.instantiate()
	bgstock.main_screen = self
	
	bgstock.posi_bar_col = Color.html(posi_bar_col)
	bgstock.nega_bar_col = Color.html(nega_bar_col)
	
	chart.add_child(bgstock)
	bgstock.add_bar(randi_range(100,120))
	bgstock.tween_time = 2
	bgstock.change_bar_zoom(1.5)
	
	
	
	var lowpass = AudioServer.get_bus_effect(2,0)
	lowpass.cutoff_hz = 1500
	var tween = self.create_tween()
	tween.tween_property(bgm, "volume_db", 0, 3).from(-3)
	
	
	popup_next_alert()
	
	
	bgm.play()
	
var queued_alerts : Array
@onready var achievement_alert = $AchievementAlert
@onready var achievement_desc = $AchievementAlert/AchievementDesc
@onready var ach_animation_player = $AchievementAlert/AchAnimationPlayer
@onready var ach_blocker = $AchBlocker
@onready var ach_audio = $Audio/AchAudio
@onready var win_checkmark = $ConfirmScreen/ConfirmNoData/SelectDifficultyText/WinCheckmark


func _on_achievement_confirm_button_pressed():
	achievement_alert.visible = false
	
	var target = queued_alerts[0]
	
	#open global save
	var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
	
	var parsed_save = JSON.parse_string(save_file.get_as_text())
	
	save_file.close()
	
	
	parsed_save["ach_queue_dic"][str(target)]["is_queued"] = 2
	
	#remove queued message
	queued_alerts.erase(target)
	
	#update parsed save info to match the unlock status
	if parsed_save["ach_queue_dic"][str(target)]["type"] == "CHARACTER":
		parsed_save[("char" + str(parsed_save["ach_queue_dic"][str(target)]["id"]) + "_locked")] = false
	
	elif parsed_save["ach_queue_dic"][str(target)]["type"] == "META":
		parsed_save[("meta" + str(parsed_save["ach_queue_dic"][str(target)]["id"]) + "_locked")] = false
		
		if target == str(999):
			parsed_save["difficulty_status"][str(-1)]["lock_status"] = false
			SaveNum.all_difficulties[str(-1)]["lock_status"] = parsed_save["difficulty_status"][str(-1)]["lock_status"]
		
		
		if target == str(1001):
			parsed_save["difficulty_status"][str(1)]["lock_status"] = false
			SaveNum.all_difficulties[str(1)]["lock_status"] = parsed_save["difficulty_status"][str(1)]["lock_status"]
		
		if target == str(1002):
			parsed_save["difficulty_status"][str(2)]["lock_status"] = false
			SaveNum.all_difficulties[str(2)]["lock_status"] = parsed_save["difficulty_status"][str(2)]["lock_status"]
		
		if target == str(1003):
			parsed_save["difficulty_status"][str(3)]["lock_status"] = false
			SaveNum.all_difficulties[str(3)]["lock_status"] = parsed_save["difficulty_status"][str(3)]["lock_status"]
			
		if target == str(1004):
			parsed_save["difficulty_status"][str(4)]["lock_status"] = false
			SaveNum.all_difficulties[str(4)]["lock_status"] = parsed_save["difficulty_status"][str(4)]["lock_status"]
		
		if target == str(1005):
			parsed_save["difficulty_status"][str(5)]["lock_status"] = false
			SaveNum.all_difficulties[str(5)]["lock_status"] = parsed_save["difficulty_status"][str(5)]["lock_status"]
			
	
	
	#update start screen's display
	char_lock_status = {
		1 : parsed_save["char1_locked"],
		2 : parsed_save["char2_locked"],
		3 : parsed_save["char3_locked"],
		4 : parsed_save["char4_locked"],
		5 : parsed_save["char5_locked"],
		6 : parsed_save["char6_locked"],
		7 : parsed_save["char7_locked"],
		8 : parsed_save["char8_locked"],
		9 : parsed_save["char9_locked"],
		10 : parsed_save["char10_locked"],
		11 : parsed_save["char11_locked"],
		12 : parsed_save["char12_locked"],
	}
	
	var jsonstring = JSON.stringify(parsed_save)

	var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
	new_save_file.store_string(jsonstring)  # Writes your clean JSON
	new_save_file.close()
	
	
	
	if queued_alerts.size() > 0:
		popup_next_alert()
	else:
		ach_blocker.visible = false
	
	
	
func popup_next_alert():
	if queued_alerts.size() > 0:
		ach_blocker.visible = true
		
		await get_tree().create_timer(0.5*Engine.time_scale).timeout
		
		ach_audio.play()
		
		var target = queued_alerts[0]
		
		achievement_alert.visible = true
		ach_animation_player.play("ach_popup")
		
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
		
		var parsed_save = JSON.parse_string(save_file.get_as_text())
		
		save_file.close()
		
		
		var desc = tr("[center]NEW xxx1 'xxx2' HAS BEEN UNLOCKED!")
		desc = desc.replace("xxx1", tr(parsed_save["ach_queue_dic"][str(target)]["type"]))
		desc = desc.replace("xxx2", tr(parsed_save["ach_queue_dic"][str(target)]["name"]))
		
		desc = parsed_save["ach_queue_dic"][str(target)]["unlock_message"]
		
		achievement_desc.text = tr(desc)
		
		
		
		if char_lock_status[1] == false:
			char_1.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char1_norm.tres"))
			char_1.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char1_hover.tres"))
			char_1.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char1_pressed.tres"))
			char_1.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char1_disable.tres"))
		
		if char_lock_status[2] == false:
			char_2.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char2_norm.tres"))
			char_2.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char2_hover.tres"))
			char_2.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char2_pressed.tres"))
			char_2.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char2_disable.tres"))
			
		if char_lock_status[3] == false:
			char_3.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char3_norm.tres"))
			char_3.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char3_hover.tres"))
			char_3.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char3_pressed.tres"))
			char_3.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char3_disable.tres"))
			
		if char_lock_status[4] == false:
			char_4.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char4_norm.tres"))
			char_4.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char4_hover.tres"))
			char_4.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char4_pressed.tres"))
			char_4.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char4_disable.tres"))
		
		if char_lock_status[5] == false:
			char_5.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char5_norm.tres"))
			char_5.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char5_hover.tres"))
			char_5.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char5_pressed.tres"))
			char_5.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char5_disable.tres"))
		
		if char_lock_status[6] == false:
			char_6.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char6_norm.tres"))
			char_6.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char6_hover.tres"))
			char_6.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char6_pressed.tres"))
			char_6.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char6_disable.tres"))	
			
		if char_lock_status[7] == false:
			char_7.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char7_norm.tres"))
			char_7.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char7_hover.tres"))
			char_7.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char7_pressed.tres"))
			char_7.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char7_disable.tres"))	
			
		if char_lock_status[8] == false:
			char_8.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char8_norm.tres"))
			char_8.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char8_hover.tres"))
			char_8.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char8_pressed.tres"))
			char_8.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char8_disable.tres"))	
		
		if char_lock_status[9] == false:
			char_9.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char9_norm.tres"))
			char_9.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char9_hover.tres"))
			char_9.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char9_pressed.tres"))
			char_9.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char9_disable.tres"))	
			
		if char_lock_status[10] == false:
			char_10.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char10_norm.tres"))
			char_10.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char10_hover.tres"))
			char_10.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char10_pressed.tres"))
			char_10.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char10_disable.tres"))	
			
		if char_lock_status[11] == false:
			char_11.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char11_norm.tres"))
			char_11.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char11_hover.tres"))
			char_11.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char11_pressed.tres"))
			char_11.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char11_disable.tres"))	
		
		if is_controller == true:
			achievement_confirm_button.grab_focus()

@onready var timer = $chart/Timer

func _on_timer_timeout():
	if DisplayServer.window_get_mode() != DisplayServer.WINDOW_MODE_MINIMIZED:
		bgstock.add_bar(1)
		if bgstock.my_data.has(str(bgstock.day + 1)) == false:
			bgstock.day -= 100
		
		if bgstock.all_bars.size() > 100:
			var target = bgstock.all_bars[1]
			
			bgstock.all_bars.erase(target)
			target.queue_free()
		
@onready var main_camera = $MainCamera
@onready var scroll_container_char = $ConfirmScreen/ScrollContainerChar

var mouse_move = true

@onready var cursor_hide_timer = $CursorHideTimer


func _input(event):
	

	
	if event is InputEventJoypadButton or (event is InputEventJoypadMotion and abs(event.axis_value) > 0.2):
		if is_controller == false:
			#Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
				
			is_controller = true
			print("SWAPPED TO JOYPAD")
			
		cursor_hide_timer.wait_time = 3
		cursor_hide_timer.start()
			
			
	elif event is InputEventKey or event is InputEventMouseButton or event is InputEventScreenTouch or event is InputEventScreenDrag or (event is InputEventMouseMotion and event.relative.length() > 2.0):
		if is_controller == true:
			
			cursor_hide_timer.stop()
			#cursor_hide_timer.start()
			
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
			#is_controller = false
			print("SWAPPED TO KEYMOU")
#
#	elif event is InputEventScreenTouch or event is InputEventScreenDrag:
#		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
#		print("SWAPPED TO TOUCH")
		
	if mouse_move == true:
		if event is InputEventMouseMotion:
			var drag_mult = 0.05
			main_camera.drag_horizontal_offset = (1*drag_mult)*((main_camera.global_position.x - get_global_mouse_position().x) - 640)/ (-640 - 640)-(0.5*drag_mult)
			main_camera.drag_vertical_offset = (1*drag_mult)*((main_camera.global_position.y - get_global_mouse_position().y) - 180)/ (-180 - 180)-(0.5*drag_mult)
	
	if event.is_action_pressed("ControllerCancel"):
		if select_data.visible == true:
			_on_select_back_pressed()
		
		elif collections.visible == true:
			_on_collections_coverer_pressed()
			
		elif confirm_screen.visible == true:
			if preview_blocker.visible == true:
				_on_preview_hover_button_mouse_exited()
				
			else:
				_on_confirm_back_pressed()
	
		elif credits.visible == true:
			_on_credits_coverer_pressed()
		elif translate_menu.visible == true:
			_on_close_translation_button_pressed()
		elif history_window.visible == true:
			_on_close_history_button_pressed()
		
		elif setting_coverer.visible == true:
			_on_setting_coverer_pressed()
		elif profile_pop_up_window.visible  == true:
			pop_up_clear_button_2.pressed.emit()
			
	if preview_blocker.visible == false and confirm_screen.visible == true and (confirm_no_data.visible == true or confirm_no_data_locked.visible == true):
		
		if Input.is_action_just_pressed("ControllerAltNext", false):
			if next_difficulty.disabled == false:
				_on_next_difficulty_pressed()
				
		if Input.is_action_just_pressed("ControllerAltPrev", false):
			if prev_difficulty.disabled == false:
				_on_prev_difficulty_pressed()
				
				
		if Input.is_action_just_pressed("ControllerAltUp", false):
			if char_container.get_child(0).button_pressed == false:
				
				var target = 0
				for x in char_container.get_children():
					if x is Button:
						if x.button_pressed == true:
							x.button_pressed = false
							target = x.get_index() - 1
				
				char_container.get_child(target).button_pressed = true
				char_container.get_child(target).pressed.emit()
				
				scroll_container_char.ensure_control_visible(char_container.get_child(target))
				
				
		if Input.is_action_just_pressed("ControllerAltDown", false):
			if char_container.get_child(char_container.get_child_count() - 1).button_pressed == false:
				
				
				var target = 0
				
				for x in char_container.get_children():
					if x is Button:
						if x.button_pressed == true:
							x.button_pressed = false
							target = x.get_index() + 1
				
				char_container.get_child(target).button_pressed = true
				char_container.get_child(target).pressed.emit()
				
				scroll_container_char.ensure_control_visible(char_container.get_child(target))
				
				
				
		
	if settings_button.visible == true:
		if event.is_action_pressed("ControllerSettings"):
			_on_settings_button_pressed()
			
				
		
		
#	if event.is_action_pressed("ui_left"):
#		queued_alerts += ["2"]
#		queued_alerts += ["3"]
#		queued_alerts += ["4"]
#		queued_alerts += ["5"]
#		queued_alerts += ["6"]
#
#		queued_alerts += ["1001"]
#		queued_alerts += ["1002"]
#		queued_alerts += ["1003"]
#		queued_alerts += ["1004"]
#		queued_alerts += ["1005"]
#
#		_on_unlock_collections_button_pressed()
#
#
#		popup_next_alert()
		
		
#	if event.is_action_pressed("ui_text_indent"):
#		print("indent")
#		TranslationServer.set_locale("en")
#
#	if event.is_action_pressed("ui_redo"):
#		print("redo")
#		TranslationServer.set_locale("ko")
	
	
#MAIN
func _on_play_button_pressed():
	click_audio.play()
	main_buttons.visible = false
	title.visible = false
	title_img.visible = false
	
	select_data.visible = true
	
	hide_main_buttons()
	
	if is_controller == true:
		save_1.grab_focus()
		

func _on_exit_button_pressed():
	click_audio.play()
	get_tree().quit()

func _on_stats_button_pressed():
	click_audio.play()
	main_buttons.visible = false
	title.visible = false
	title_img.visible = false
	
	update_stats()
	stats_screen.visible = true



#SELECT SAVE
@onready var confirm_text_data = $ConfirmScreen/ConfirmData/ConfirmTextData
@onready var confirm_data = $ConfirmScreen/ConfirmData
@onready var confirm_time_data = $ConfirmScreen/ConfirmData/ConfirmTimeData
@onready var confirm_title = $ConfirmScreen/ConfirmTitle

@onready var confirm_no_data = $ConfirmScreen/ConfirmNoData
@onready var profile_pic = $ConfirmScreen/ConfirmData/ProfilePic
@onready var confirm_load = $ConfirmScreen/ConfirmButtons/HBoxContainer/ConfirmLoad
@onready var confirm_delete = $ConfirmScreen/ConfirmButtons/HBoxContainer/ConfirmDelete




@onready var save_number_1 = $SelectData/VBoxContainer/Save1/Save1Info/SaveNumber1
@onready var save_info_1 = $SelectData/VBoxContainer/Save1/Save1Info/SaveInfo1
@onready var save_number_2 = $SelectData/VBoxContainer/Save2/Save2Info/SaveNumber2
@onready var save_info_2 = $SelectData/VBoxContainer/Save2/Save2Info/SaveInfo2
@onready var save_number_3 = $SelectData/VBoxContainer/Save3/Save3Info/SaveNumber3
@onready var save_info_3 = $SelectData/VBoxContainer/Save3/Save3Info/SaveInfo3



func save_info_refresh():
	if DirAccess.dir_exists_absolute("user://save1") == false:
		DirAccess.make_dir_absolute("user://save1")
	if DirAccess.dir_exists_absolute("user://save2") == false:
		DirAccess.make_dir_absolute("user://save2")
	if DirAccess.dir_exists_absolute("user://save3") == false:
		DirAccess.make_dir_absolute("user://save3")
	
	
	if FileAccess.file_exists("user://save1/savegame1.tres"):
		var save_data : SaveLoader = SafeResourceLoader.load("user://save1/savegame1.tres") as SaveLoader
	
	
	if FileAccess.file_exists("user://save1/savejson1.save"):
			
		var savefile = FileAccess.open("user://save1/savejson1.save", FileAccess.READ)
		
		var parsed_save = JSON.parse_string(savefile.get_as_text())
		
		var total_play_min : String = str(floori(parsed_save["total_play_time"]/60))
		if int(total_play_min) < 10:
			total_play_min = "0" + total_play_min
		
		var total_play_sec : String = str(floori(parsed_save["total_play_time"] - (int(total_play_min)*60)))
		if int(total_play_sec) < 10:
			total_play_sec = "0" + total_play_sec
		
		save_info_1.text = tr("[right]") + str(total_play_min) + ":" + str(total_play_sec) 
	
	else:
		save_info_1.text = tr("[right][EMPTY]")
		adjust_font_size(save_info_1, 40, 8, -8)
		
	if FileAccess.file_exists("user://save2/savegame2.tres"):
		var save_data : SaveLoader = SafeResourceLoader.load("user://save2/savegame2.tres") as SaveLoader
		
		
	if FileAccess.file_exists("user://save2/savejson2.save"):
			
		var savefile = FileAccess.open("user://save2/savejson2.save", FileAccess.READ)
		
		var parsed_save = JSON.parse_string(savefile.get_as_text())
			
		var total_play_min : String = str(floori(parsed_save["total_play_time"]/60))
		if int(total_play_min) < 10:
			total_play_min = "0" + total_play_min
		
		var total_play_sec : String = str(floori(parsed_save["total_play_time"] - (int(total_play_min)*60)))
		if int(total_play_sec) < 10:
			total_play_sec = "0" + total_play_sec
		
		save_info_2.text = tr("[right]") + str(total_play_min) + ":" + str(total_play_sec) 
	
	else:
		save_info_2.text = tr("[right][EMPTY]")
		adjust_font_size(save_info_2, 40, 8, 21)
		
		
	if FileAccess.file_exists("user://save3/savegame3.tres"):
		var save_data : SaveLoader = SafeResourceLoader.load("user://save3/savegame3.tres") as SaveLoader
		
	if FileAccess.file_exists("user://save3/savejson3.save"):
			
		var savefile = FileAccess.open("user://save3/savejson3.save", FileAccess.READ)
		
		var parsed_save = JSON.parse_string(savefile.get_as_text())
			
		var total_play_min : String = str(floori(parsed_save["total_play_time"]/60))
		if int(total_play_min) < 10:
			total_play_min = "0" + total_play_min
		
		var total_play_sec : String = str(floori(parsed_save["total_play_time"] - (int(total_play_min)*60)))
		if int(total_play_sec) < 10:
			total_play_sec = "0" + total_play_sec
		
		save_info_3.text = tr("[right]") + str(total_play_min) + ":" + str(total_play_sec) 
	
	else:
		save_info_3.text = tr("[right][EMPTY]")
		adjust_font_size(save_info_3, 40, 8, 51)
	
	

@onready var control = $Control

func _on_save_1_pressed():
	click_audio.play()
	SaveNum.save_number = 1
	confirm_screen.visible = true
	select_data.visible = false
	control.visible = false
	confirm_title.text = tr("[center]SAVE SLOT 1")
	adjust_font_size(confirm_title, 32, 8. -19)
	update_portrait()
	display_save_info()
	
	if is_controller == true:
		confirm_load.grab_focus()
	
	
func display_save_info():
	if FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/savegame" + str(SaveNum.save_number) + ".tres"):
		var save_data : SaveLoader = SafeResourceLoader.load("user://save" + str(SaveNum.save_number) + "/savegame" + str(SaveNum.save_number) + ".tres") as SaveLoader
		
	if FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/savejson" + str(SaveNum.save_number) + ".save"):
			
		var savefile = FileAccess.open("user://save" + str(SaveNum.save_number) + "/savejson" + str(SaveNum.save_number) + ".save", FileAccess.READ)
		
		var parsed_save = JSON.parse_string(savefile.get_as_text())
		
		savefile.close()
		
		SaveNum.current_char = int(parsed_save["portrait_id"])
		portrait_id = int(parsed_save["portrait_id"])
		
		SaveNum.difficulty = int(parsed_save["difficulty"])
		
		for x in char_container.get_children():
			
			if x.name == "Char" + str(portrait_id):
				x.disabled = false
			else:
				x.disabled = true
#
#			var targetchild = portrait_id - 1
#
#			if x.get_index() != targetchild:
#				x.disabled = true
#			else:
#				x.disabled = false
			
				
		
		profile_pic.texture = load("res://Graphics/Portraits/port" + str(parsed_save["portrait_id"]) + ".png")
		
		var total_play_min : String = str(floori(parsed_save["total_play_time"]/60))
		if int(total_play_min) < 10:
			total_play_min = "0" + total_play_min
		
		var total_play_sec : String = str(floori(parsed_save["total_play_time"] - (int(total_play_min)*60)))
		if int(total_play_sec) < 10:
			total_play_sec = "0" + total_play_sec
		
		confirm_time_data.text = "[right]" + str(total_play_min) + ":" + str(total_play_sec) 


		confirm_text_data.text = "[right]" + str(parsed_save["today_rework_day"])
		confirm_text_data.text += "\n" + str(format_number_big_with_k(parsed_save["tokens"]))
		
		if parsed_save["difficulty"] == -1:
			confirm_text_data.text += "\n[right]" + tr("TRAINEE")
		elif parsed_save["difficulty"] == 0:
			confirm_text_data.text += tr("\n[right]INTERN")
		elif parsed_save["difficulty"] == 1:
			confirm_text_data.text += tr("\n[right]JUNIOR")
		elif parsed_save["difficulty"] == 2:
			confirm_text_data.text += tr("\n[right]SENIOR")
		elif parsed_save["difficulty"] == 3:
			confirm_text_data.text += tr("\n[right]DIRECTOR")
		elif parsed_save["difficulty"] == 4:
			confirm_text_data.text += tr("\n[right]CHAIRMAN")
		elif parsed_save["difficulty"] == 5:
			confirm_text_data.text += tr("\n[right]OLIGARCH")
			
		confirm_title.text = tr("[center]SAVE ") + str(SaveNum.save_number) + " - " + str(total_play_min) + ":" + str(total_play_sec) 
		adjust_font_size(confirm_title, 32, 8, -19)
		confirm_data.visible = true
		confirm_no_data.visible = false
		confirm_no_data_locked.visible = false
		confirm_load.disabled = false
		
		confirm_load.text = tr("LOAD")
		
		confirm_delete.disabled = false
	else:
#		if FileAccess.file_exists("user://savegame0.save") == true:
#			var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
#			if global_save_data.tutorial_complete == false:
#				tutorial_toggle_button.button_pressed = true
#			else:
#				tutorial_toggle_button.button_pressed = false
#
		if FileAccess.file_exists("user://savegame0.save"):
	
			var savefile = FileAccess.open("user://savegame0.save", FileAccess.READ)
			
			var parsed_save = JSON.parse_string(savefile.get_as_text())
			
			savefile.close()
			
			if parsed_save["tutorial_complete"] == false:
				tutorial_toggle_button.button_pressed = true
			else:
				tutorial_toggle_button.button_pressed = false
		
		for x in char_container.get_children():
			x.disabled = false
			
#		SaveNum.current_char = 1
#		portrait_id = 1
		
		if SaveNum.difficulty == -1:
			prev_difficulty.disabled = true
			next_difficulty.disabled = false
		elif SaveNum.difficulty == 5:
			prev_difficulty.disabled = false
			next_difficulty.disabled = true
		else:
			prev_difficulty.disabled = false
			next_difficulty.disabled = false

		confirm_text_data.text = "[right]0\n0\n0\n"
		confirm_data.visible = false
		#confirm_no_data.visible = true
		confirm_load.text = tr("NEW GAME")
		confirm_delete.disabled = true
		
		confirm_title.text = tr("[center]SAVE ") + str(SaveNum.save_number) + " - " + tr("<EMPTY>")
		adjust_font_size(confirm_title, 32, 8, -19)

func _on_save_2_pressed():
	click_audio.play()
	SaveNum.save_number = 2
	confirm_screen.visible = true
	select_data.visible = false
	confirm_title.text = tr("[center]SAVE SLOT 2")
	adjust_font_size(confirm_title, 32, 8, -19)
	control.visible = false
	update_portrait()
	display_save_info()
	
	if is_controller == true:
		confirm_load.grab_focus()
	

func _on_save_3_pressed():
	click_audio.play()
	SaveNum.save_number = 3
	confirm_screen.visible = true
	select_data.visible = false
	confirm_title.text = tr("[center]SAVE SLOT 3")
	adjust_font_size(confirm_title, 32, 8, -19)
	control.visible = false
	update_portrait()
	display_save_info()
	
	if is_controller == true:
		confirm_load.grab_focus()
	

@onready var select_profile_pic = $ConfirmScreen/ConfirmNoData/SelectProfilePic

@onready var char_container = $ConfirmScreen/ScrollContainerChar/CharContainer


var portrait_id : int = 1:
	set(value):
		portrait_id = value
		
#		for x in char_container.get_children():
#
#			var targetchild = portrait_id - 1
#
#			if x.get_index() != targetchild:
#				x.button_pressed = false
#			else:
#				x.button_pressed = true
		
		for x in char_container.get_children():
			
			if x.name == "Char" + str(portrait_id):
				x.button_pressed = true
			else:
				x.button_pressed = false
				
		
		
			
		update_portrait()
	
		
		
		
var max_portrait_id = 4

var char_lock_status : Dictionary


func _on_next_profile_image_pressed():
	max_portrait_id = SaveNum.prof_names.size()
	
	#click_audio.play()
	if portrait_id < max_portrait_id:
		portrait_id += 1
	else:
		portrait_id = 1	
	
	update_portrait()


func _on_prev_profile_image_pressed():
	#click_audio.play()
	if portrait_id > 1:
		portrait_id -= 1
	else:
		portrait_id = max_portrait_id	
	
	update_portrait()


@onready var profile_name_data = $ConfirmScreen/ConfirmNoData/ProfileNameData
@onready var confirm_no_data_locked = $ConfirmScreen/ConfirmNoData_Locked
@onready var confirm_no_data_lock_desc = $ConfirmScreen/ConfirmNoData_Locked/ConfirmNoData_LockDesc
@onready var select_profile_pic_lock = $ConfirmScreen/ConfirmNoData_Locked/SelectProfilePicLock
@onready var profile_name_data_lock = $ConfirmScreen/ConfirmNoData_Locked/ProfileNameDataLock
@onready var confirm_no_data_tut = $ConfirmScreen/ConfirmNoData/ConfirmNoDataTut

func check_can_start():
	if char_lock_status[portrait_id] == false:
		
		if SaveNum.all_difficulties.keys().has(str(SaveNum.difficulty)): 
			if SaveNum.all_difficulties[str(SaveNum.difficulty)]["lock_status"] == true:
				confirm_load.disabled = true
				
			else:
				confirm_load.disabled = false

#				# 1. What key are we actually trying to use?
#				var difficulty_key = str(SaveNum.difficulty)
#				print("Attempting to use difficulty key: '", difficulty_key, "'")
#
#				# 2. Does that key exist in the main dictionary?
#				if SaveNum.all_difficulties.has(difficulty_key):
#					# 3. If it exists, let's get the nested dictionary for that difficulty.
#					var difficulty_data = SaveNum.all_difficulties[difficulty_key]
#					print("Found difficulty data: ", difficulty_data)
#
#					# 4. Does that dictionary have the "cleared_chars" array?
#					if difficulty_data.has("cleared_chars"):
#						var cleared_list = difficulty_data["cleared_chars"]
#						var char_to_find = SaveNum.current_char
#						print("Array to check: ", cleared_list)
#						print("Character to find: ", char_to_find, " (Type: ", typeof(char_to_find), ")")
#
#						# 5. NOW we do the final check on the isolated array.
#						if cleared_list.has(char_to_find):
#							print("SUCCESS: Character was found in the array.")
#						else:
#							print("FAILURE: Character was NOT found in the array.")
#					else:
#						print("ERROR: The dictionary for key '", difficulty_key, "' does NOT have a 'cleared_chars' key.")
#				else:
#					print("ERROR: The 'all_difficulties' dictionary does NOT have the key '", difficulty_key, "'")
#
#				# --- End of Debugging Code ---
				

				if SaveNum.all_difficulties[str(SaveNum.difficulty)]["cleared_chars"].has(float(SaveNum.current_char)):
					#print("^^^^^^^^ 2")
					
					var difstring : String = tr(SaveNum.all_difficulties[str(SaveNum.difficulty)]["name"])# + "   "
					
#					while difstring.length() < 9:
#						difstring += " "
#
					
					select_difficulty_text.text = "[center]" + difstring
					
					win_checkmark.visible = true
					win_checkmark.global_position.x = confirm_no_data_3.global_position.x
					win_checkmark.global_position.x += confirm_no_data_3.get_content_width() + 10
				
				else:
					#print("^^^^^^^^ 3")
					win_checkmark.visible = false
					select_difficulty_text.text = "[center]" + tr(SaveNum.all_difficulties[str(SaveNum.difficulty)]["name"])
					adjust_font_size(select_difficulty_text, 20, 8, 111)
				
				if OS.has_feature("DEMO"):
					select_difficulty_text.text = tr("[center]DEMO")
				
		else:
			confirm_load.disabled = true
	
	else:
		confirm_load.disabled = true
	
	adjust_font_size(select_difficulty_text, 20, 8, 111)
	
	
	if confirm_load.disabled == true or portrait_id != 1 or (SaveNum.difficulty != 0 and SaveNum.difficulty != -1):
		tutorial_toggle_button.disabled = true
		tutorial_toggle_button.button_pressed = false
		
		confirm_no_data_tut.visible = false
		
		if tutorial_toggle_button.has_focus() == true:
			preview_hover_button.grab_focus()
			
		
		tutorial_toggle_button.visible = false
		dash_tut.visible = false
		
	
	else:
		tutorial_toggle_button.disabled = false
		tutorial_toggle_button.button_pressed = false
		
		confirm_no_data_tut.visible = true
		tutorial_toggle_button.visible = true
		dash_tut.visible = true
		
		
		if FileAccess.file_exists("user://savegame0.save"):
	
			var savefile = FileAccess.open("user://savegame0.save", FileAccess.READ)
			
			var parsed_save = JSON.parse_string(savefile.get_as_text())
			
			savefile.close()
			
			if parsed_save["tutorial_complete"] == false:
				tutorial_toggle_button.button_pressed = true
				
	
	
		
	
@onready var confirm_rework_frame = $ConfirmScreen/ConfirmReworkFrame


func update_portrait():
	

	if char_lock_status[portrait_id] == false:
		print("$$$$$$ UNLOCKED")
		#IF SEL CHAR IS NOT LOCKED
		select_profile_pic.texture = load("res://Graphics/Portraits/port" + str(portrait_id) + ".png")
		
		confirm_rework_frame.texture = SaveNum.char_info[str(portrait_id)]["ui_img"]
		
		
		
		confirm_no_data.visible = true
		confirm_no_data_locked.visible = false
		
		#CHECK DIFFICULTY LOCK STATUS
		
			
			
			
	else:
		#IF SEL CHAR IS LOCKED
		print("$$$$$$ LOCKED", portrait_id)
		select_profile_pic_lock.texture = load("res://Graphics/Portraits/TempPort12.png")
		confirm_rework_frame.texture = load("res://Graphics/Portraits/locked.gif")
		
		confirm_load.disabled = true
		
		confirm_no_data.visible = false
		confirm_no_data_locked.visible = true
		
		confirm_no_data_lock_desc.text = "[center]" + tr(SaveNum.prof_names[portrait_id]["lock_desc"])
		confirm_no_data_lock_desc.text = confirm_no_data_lock_desc.text.replace("15","10")
	
	
	
	if portrait_id != 1:
		tutorial_toggle_button.disabled = true
		tutorial_toggle_button.button_pressed = false
		
		confirm_no_data_tut.visible = false
		
		if tutorial_toggle_button.has_focus() == true:
			preview_hover_button.grab_focus()
		
		tutorial_toggle_button.visible = false
		dash_tut.visible = false
		
		
	else:
		tutorial_toggle_button.disabled = false
		
		confirm_no_data_tut.visible = true
		tutorial_toggle_button.visible = true
		dash_tut.visible = true
		
		
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
	
		var parsed_save = JSON.parse_string(save_file.get_as_text())
		
		save_file.close()
	
		if parsed_save["tutorial_complete"] == false:
			tutorial_toggle_button.button_pressed = true
		
	
	
	if portrait_id == 11:
		confirm_no_data_5.text = tr("▶CUSTOMIZE")
		
	else:
		confirm_no_data_5.text = tr("DECK PREVIEW")
	
	
	
	SaveNum.current_char = portrait_id
	profile_name_data.text = "[center]" + tr(str(SaveNum.prof_names[portrait_id]["name"]))
	profile_name_data_lock.text = "[center]" + tr(str(SaveNum.prof_names[portrait_id]["name"]))
	confirm_name_data.text = "[center]" + tr(str(SaveNum.prof_names[portrait_id]["name"]))
	
	adjust_font_size(profile_name_data, 20,8,183)
	adjust_font_size(profile_name_data_lock, 20,8,280)
	
	
	check_can_start()
	
	update_colors()
	#display_save_info()


@onready var confirm_text_label_2 = $ConfirmScreen/ConfirmData/ConfirmTextLabel2
@onready var confirm_text_label = $ConfirmScreen/ConfirmData/ConfirmTextLabel
@onready var confirm_no_data_lock_text = $ConfirmScreen/ConfirmNoData_Locked/ConfirmNoData_LockText

@onready var prev_profile_image_lock = $ConfirmScreen/ConfirmNoData_Locked/PrevProfileImageLock
@onready var next_profile_image_lock = $ConfirmScreen/ConfirmNoData_Locked/NextProfileImageLock

@onready var prev_profile_image = $ConfirmScreen/ConfirmNoData/PrevProfileImage
@onready var next_profile_image = $ConfirmScreen/ConfirmNoData/NextProfileImage

@onready var preview_hover_button = $ConfirmScreen/ConfirmNoData/PreviewHoverButton

@onready var confirm_no_data_4 = $ConfirmScreen/ConfirmNoData/ConfirmNoData4
@onready var confirm_no_data_3 = $ConfirmScreen/ConfirmNoData/ConfirmNoData3
@onready var confirm_no_data_5 = $ConfirmScreen/ConfirmNoData/ConfirmNoData5

@onready var dash_tut = $ConfirmScreen/ConfirmNoData/dashTut
@onready var dash_preview = $ConfirmScreen/ConfirmNoData/DashPreview
@onready var dash_diff = $ConfirmScreen/ConfirmNoData/DashDiff

@onready var confirm_close = $ConfirmScreen/ConfirmButtons/ConfirmClose
@onready var confirm_back = $ConfirmScreen/ConfirmButtons/ConfirmBack


@onready var char_1 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char1
@onready var char_4 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char4
@onready var char_2 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char2
@onready var char_3 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char3
@onready var char_5 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char5
@onready var char_6 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char6
@onready var char_7 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char7

@onready var char_8 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char8
@onready var char_9 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char9
@onready var char_10 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char10
@onready var char_11 = $ConfirmScreen/ScrollContainerChar/CharContainer/Char11



@onready var confirm_name_data = $ConfirmScreen/ConfirmData/ConfirmNameData

func update_colors():
	
	
	var mycolor = SaveNum.char_info[str(portrait_id)]["text_color"]
	if char_lock_status[portrait_id] == true:
		mycolor = Color.html("2bfd7d")
	
	confirm_title.add_theme_color_override("default_color", mycolor)
	
	confirm_text_label.add_theme_color_override("default_color", mycolor)
	confirm_text_label_2.add_theme_color_override("default_color", mycolor)
	confirm_text_data.add_theme_color_override("default_color", mycolor)
	confirm_no_data_lock_desc.add_theme_color_override("default_color", mycolor)
	confirm_no_data_lock_text.add_theme_color_override("default_color", mycolor)
	profile_name_data_lock.add_theme_color_override("default_color", mycolor)
	profile_name_data.add_theme_color_override("default_color", mycolor)
	confirm_no_data_4.add_theme_color_override("default_color", mycolor)
	confirm_no_data_3.add_theme_color_override("default_color", mycolor)
	confirm_no_data_5.add_theme_color_override("default_color", mycolor)
	confirm_no_data.add_theme_color_override("default_color", mycolor)
	confirm_no_data_tut.add_theme_color_override("default_color", mycolor)
	select_difficulty_text.add_theme_color_override("default_color", mycolor)
	dash_tut.add_theme_color_override("default_color", mycolor)
	dash_preview.add_theme_color_override("default_color", mycolor)
	dash_diff.add_theme_color_override("default_color", mycolor)
	confirm_name_data.add_theme_color_override("default_color", mycolor)
	
	prev_profile_image_lock.self_modulate = mycolor
	next_profile_image_lock.self_modulate = mycolor
	prev_profile_image.self_modulate = mycolor
	next_profile_image.self_modulate = mycolor
	preview_hover_button.self_modulate = mycolor
	tutorial_toggle_button.self_modulate = mycolor
	next_difficulty.self_modulate = mycolor
	prev_difficulty.self_modulate = mycolor
	win_checkmark.self_modulate = mycolor
	confirm_close.self_modulate = mycolor
	confirm_back.self_modulate = mycolor
	preview_frame.self_modulate = mycolor
	
	if char_lock_status[1] == true:
		char_1.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_1.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_1.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_1.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
	
	if char_lock_status[2] == true:
		char_2.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_2.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_2.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_2.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
		
	if char_lock_status[3] == true:
		char_3.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_3.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_3.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_3.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
		
	if char_lock_status[4] == true:
		char_4.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_4.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_4.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_4.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
	
	if char_lock_status[5] == true:
		char_5.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_5.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_5.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_5.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
	
	if char_lock_status[6] == true:
		char_6.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_6.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_6.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_6.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
		
	if char_lock_status[7] == true:
		char_7.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_7.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_7.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_7.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
		
	if char_lock_status[8] == true:
		char_8.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_8.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_8.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_8.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
		
	if char_lock_status[9] == true:
		char_9.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_9.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_9.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_9.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
		
	if char_lock_status[10] == true:
		char_10.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_10.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_10.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_10.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
	
	if char_lock_status[11] == true:
		char_11.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/lockbox_norm.tres"))
		char_11.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/lockbox_hover.tres"))
		char_11.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/lockbox_press.tres"))
		char_11.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/lockbox_disable.tres"))
		
	if char_lock_status[1] == false:
		char_1.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char1_norm.tres"))
		char_1.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char1_hover.tres"))
		char_1.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char1_pressed.tres"))
		char_1.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char1_disable.tres"))
	
	if char_lock_status[2] == false:
		char_2.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char2_norm.tres"))
		char_2.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char2_hover.tres"))
		char_2.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char2_pressed.tres"))
		char_2.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char2_disable.tres"))
		
	if char_lock_status[3] == false:
		char_3.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char3_norm.tres"))
		char_3.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char3_hover.tres"))
		char_3.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char3_pressed.tres"))
		char_3.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char3_disable.tres"))
		
	if char_lock_status[4] == false:
		char_4.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char4_norm.tres"))
		char_4.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char4_hover.tres"))
		char_4.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char4_pressed.tres"))
		char_4.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char4_disable.tres"))
	
	if char_lock_status[5] == false:
		char_5.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char5_norm.tres"))
		char_5.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char5_hover.tres"))
		char_5.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char5_pressed.tres"))
		char_5.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char5_disable.tres"))
	
	if char_lock_status[6] == false:
		char_6.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char6_norm.tres"))
		char_6.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char6_hover.tres"))
		char_6.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char6_pressed.tres"))
		char_6.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char6_disable.tres"))	
		
	if char_lock_status[7] == false:
		char_7.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char7_norm.tres"))
		char_7.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char7_hover.tres"))
		char_7.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char7_pressed.tres"))
		char_7.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char7_disable.tres"))	

	if char_lock_status[7] == false:
		char_7.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char7_norm.tres"))
		char_7.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char7_hover.tres"))
		char_7.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char7_pressed.tres"))
		char_7.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char7_disable.tres"))	
	
	if char_lock_status[7] == false:
		char_7.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char7_norm.tres"))
		char_7.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char7_hover.tres"))
		char_7.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char7_pressed.tres"))
		char_7.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char7_disable.tres"))	
	
	if char_lock_status[7] == false:
		char_7.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char7_norm.tres"))
		char_7.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char7_hover.tres"))
		char_7.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char7_pressed.tres"))
		char_7.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char7_disable.tres"))	
	
	if char_lock_status[8] == false:
		char_8.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char8_norm.tres"))
		char_8.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char8_hover.tres"))
		char_8.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char8_pressed.tres"))
		char_8.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char8_disable.tres"))	
	
	if char_lock_status[9] == false:
		char_9.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char9_norm.tres"))
		char_9.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char9_hover.tres"))
		char_9.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char9_pressed.tres"))
		char_9.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char9_disable.tres"))	
		
	if char_lock_status[10] == false:
		char_10.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char10_norm.tres"))
		char_10.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char10_hover.tres"))
		char_10.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char10_pressed.tres"))
		char_10.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char10_disable.tres"))	
		
	if char_lock_status[11] == false:
		char_11.add_theme_stylebox_override("normal", load("res://Graphics/Portraits/char11_norm.tres"))
		char_11.add_theme_stylebox_override("hover", load("res://Graphics/Portraits/char11_hover.tres"))
		char_11.add_theme_stylebox_override("pressed", load("res://Graphics/Portraits/char11_pressed.tres"))
		char_11.add_theme_stylebox_override("disabled", load("res://Graphics/Portraits/char11_disable.tres"))	
		
		
		
@onready var select_difficulty_text = $ConfirmScreen/ConfirmNoData/SelectDifficultyText
@onready var tutorial_toggle_button = $ConfirmScreen/ConfirmNoData/TutorialToggleButton

func _on_tutorial_toggle_button_toggled(button_pressed):
	if button_pressed == true:
		SaveNum.tutorial_enabled = true
	else:
		SaveNum.tutorial_enabled = false

@onready var next_difficulty = $ConfirmScreen/ConfirmNoData/SelectDifficultyText/NextDifficulty
@onready var prev_difficulty = $ConfirmScreen/ConfirmNoData/SelectDifficultyText/PrevDifficulty


func _on_next_difficulty_pressed():
	if OS.has_feature("DEMO") == false:
		SaveNum.difficulty += 1
		prev_difficulty.disabled = false
		if SaveNum.all_difficulties.keys().has(str(SaveNum.difficulty)): 
			if SaveNum.all_difficulties[str(SaveNum.difficulty)]["lock_status"] == true:
				select_difficulty_text.text = "[center][color=firebrick]" + tr("LOCKED")
			else:
				select_difficulty_text.text = "[center]" + tr(SaveNum.all_difficulties[str(SaveNum.difficulty)]["name"])
				
				
			
			if SaveNum.all_difficulties.keys().has(str(SaveNum.difficulty + 1)) == false:
				next_difficulty.disabled = true
				win_checkmark.visible = false
	else:
		SaveNum.difficulty = 99
		prev_difficulty.disabled = false
		next_difficulty.disabled = true
		select_difficulty_text.text = "[center][font_size=16][color=firebrick]" + tr("LOCKED IN DEMO")
		
#	else:
#		select_difficulty_text.text = tr("[center][color=firebrick]TBA")
#		next_difficulty.disabled = true
#		win_checkmark.visible = false
	
	adjust_font_size(select_difficulty_text, 20, 8, 111)
	
	check_can_start()
	
	
#	if SaveNum.difficulty == 0:
#		SaveNum.difficulty += 1
#		select_difficulty_text.text = tr("[center]LOCKED")
#		confirm_load.disabled = true
		#tutorial_toggle_button.button_pressed = false
		#tutorial_toggle_button.disabled = true
	
#	if SaveNum.difficulty == 0:
#		SaveNum.difficulty += 1
#		select_difficulty_text.text = "[center]HARD"
#
#		tutorial_toggle_button.button_pressed = false
#		tutorial_toggle_button.disabled = true
#
#	elif SaveNum.difficulty == 1:
#		SaveNum.difficulty += 1
#		select_difficulty_text.text = "[center]VERY HARD"
#
#		tutorial_toggle_button.button_pressed = false
#		tutorial_toggle_button.disabled = true
#
#	elif SaveNum.difficulty == 2:
#		SaveNum.difficulty += 1
#		select_difficulty_text.text = "[center]NIGHTMARE"	
#
#		tutorial_toggle_button.button_pressed = false
#		tutorial_toggle_button.disabled = true
#
#	elif SaveNum.difficulty == 3:
#		SaveNum.difficulty += 1
#		select_difficulty_text.text = "[center]IMPOSSIBLE"
#
#		tutorial_toggle_button.button_pressed = false
#		tutorial_toggle_button.disabled = true
		
func _on_prev_difficulty_pressed():
	if OS.has_feature("DEMO") == false:
		SaveNum.difficulty -= 1
		next_difficulty.disabled = false
		if SaveNum.all_difficulties[str(SaveNum.difficulty)]["lock_status"] == true:
				select_difficulty_text.text = "[center][color=firebrick]" + tr("LOCKED")
		else:
			select_difficulty_text.text = SaveNum.all_difficulties[str(SaveNum.difficulty)]["name"]
			
		
		if SaveNum.difficulty == -1:
			prev_difficulty.disabled = true
	
	else:
		next_difficulty.disabled = false
		prev_difficulty.disabled = true
		select_difficulty_text.text = tr("[center]DEMO")
		SaveNum.difficulty = 0
	
	adjust_font_size(select_difficulty_text, 20, 8, 111)
	check_can_start()
	
	
#	if SaveNum.difficulty == 1:
#		SaveNum.difficulty -= 1
#		select_difficulty_text.text = tr("[center]NORMAL")
#		if char_lock_status[portrait_id] == false:
#			confirm_load.disabled = false
		#tutorial_toggle_button.button_pressed = false
		#tutorial_toggle_button.disabled = false
	
#	if SaveNum.difficulty == 4:
#		SaveNum.difficulty -= 1
#		select_difficulty_text.text = "[center]NIGHTMARE"
#
#		tutorial_toggle_button.button_pressed = false
#		tutorial_toggle_button.disabled = true
#
#	elif SaveNum.difficulty == 3:
#		SaveNum.difficulty -= 1
#		select_difficulty_text.text = "[center]VERY HARD"
#
#		tutorial_toggle_button.button_pressed = false
#		tutorial_toggle_button.disabled = true
#
#	elif SaveNum.difficulty == 2:
#		SaveNum.difficulty -= 1
#		select_difficulty_text.text = "[center]HARD"	
#
#		tutorial_toggle_button.button_pressed = false
#		tutorial_toggle_button.disabled = true
#
#	elif SaveNum.difficulty == 1:
#		SaveNum.difficulty -= 1
#		select_difficulty_text.text = "[center]NORMAL"
#
#		tutorial_toggle_button.button_pressed = false
#		tutorial_toggle_button.disabled = false


func _on_select_back_pressed():
	back_audio.play()
	select_data.visible = false
	#title.visible = true
	title_img.visible = true
	
	main_buttons.visible = true
	control.visible = true
	
	show_main_buttons()
	


func _on_profile_pic_frame_mouse_entered():
#	if portrait_id == 0:
#		confirm_tooltip_0.visible = true
#	elif portrait_id == 1:
#		confirm_tooltip_1.visible = true
	#THIS IS THE TOOLTIP FOR CHARACTER
	pass

func _on_profile_pic_frame_mouse_exited():
	if portrait_id == 0:
		confirm_tooltip_0.visible = false
	elif portrait_id == 1:
		confirm_tooltip_1.visible = false

@onready var confirm_tooltip_0 = $ConfirmScreen/ConfirmTooltip0
@onready var confirm_tooltip_1 = $ConfirmScreen/ConfirmTooltip1


#CONFIRM SAVE
@onready var animation_player = $AnimationPlayer
@onready var bgm = $BGM

@onready var play_audio = $Audio/playAudio
@onready var back_audio = $Audio/backAudio


func _on_confirm_load_pressed():
	play_audio.play()
	var tween = self.create_tween()
	tween.tween_property(bgm, "volume_db", -100, 2).set_trans(Tween.TRANS_LINEAR)
	
	if enable_flash == true:
		animation_player.play("load")
	else:
		animation_player.play("load_noflash")
	
func load_game():
	
	if FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/savegame" + str(SaveNum.save_number) + ".tres") == false:
		pass
		
	if FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/savejson" + str(SaveNum.save_number) + ".save") == false:
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		var parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		if portrait_id != 11:
			parsed_save["game_count"] += 1
		
		var jsonstring = JSON.stringify(parsed_save)
		
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
		
#		var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
#		global_save_data.game_count += 1
#
#		ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
	#get_tree().change_scene_to_file("res://MainScreen.tscn")
	Events.change_scene.emit("res://MainScreen.tscn")


func _on_confirm_delete_pressed():
	back_audio.play()
	selected_file = "user://save" + str(SaveNum.save_number)# + "/savegame" + str(SaveNum.save_number) + ".tres"
	confirm_screen.visible = false
	
	var is_won = false
	
	#1. LOAD THE SAVE DATA AS PARSED_SAVE
	var savefile = FileAccess.open(selected_file + "/savejson" + str(SaveNum.save_number) + ".save", FileAccess.READ)

	var parsed_save = JSON.parse_string(savefile.get_as_text())
	
	savefile.close()
	
	#1.5 CHECK IF THIS SAVE IS IN INF MODE
	if parsed_save.has("is_endless") == true:
		if parsed_save["is_endless"] == true:
			is_won = true
	
	
	if is_won == false:
		trigger_simple_popup(tr("DELETE SAVE ")  + str(SaveNum.save_number), tr("DO YOU REALLY WISH TO DELETE SAVE? \nTHIS WILL ADD A LOSS TO YOUR LIFE TIME STATISTICS."))
	else:
		trigger_simple_popup(tr("DELETE SAVE ")  + str(SaveNum.save_number), tr("DO YOU REALLY WISH TO DELETE SAVE? \n(THIS GAME IS IN INFINITY MODE, AND WILL NOT COUNT AS A LOSS EVEN IF DELETED)."))



func _on_confirm_back_pressed():
	#confirm_no_data.visible = true
	#confirm_no_data_locked.visible = false
	
	
	
	back_audio.play()
	confirm_screen.visible = false
	select_data.visible = true
	
	if is_controller == true:
		save_1.grab_focus()




#STATS

@onready var stats_text_data = $StatsScreen/StatsDataLeft/StatsTextData
@onready var stats_reset_button = $StatsScreen/StatsButtons/StatsResetButton
@onready var highscore_text = $StatsScreen/HighscoreText

@onready var wins_text_lable = $StatsScreen/StatsDataRight/WinsTextLable
@onready var wins_text_data = $StatsScreen/StatsDataRight/WinsTextData

func format_number_big_with_k(n: int) -> String:
	if n >= 1_000_000_000_000:
		# ran for every number <n> greater or equal to a trillion
		var i:float = snapped(float(n)/1_000_000_000_000, .01)
		return str(i)#.replace(",", ".") + "T"
	elif n >= 1_000_000_000:
		# ran for every number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 Billion
		var i:float = snapped(float(n)/1_000_000_000, .01)
		return str(i).replace(",", ".") + "B"
	elif n >= 1_000_000:
		# ran for every number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000_000, .01)
		return str(i).replace(",", ".") + "M"
	
	elif n >= 1_000:
		# ran for every number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000, .01)
		return str(i).replace(",", ".") + "K"
	
	elif n < 1_000 and n > -1_000_000:
		var formatted_number := "-" if sign(n) == -1 else ""
		var index := 0
		var number_string := str(abs(n))
		
		for digit in number_string:
			formatted_number += digit
			
			var counter := number_string.length() - index
			
			# Don't add a comma at the end of the number, but add a comma every 3 digits
			# (taking into account the number's length).
			if counter >= 2 and counter % 3 == 1:
				formatted_number += ","

			index += 1
		
		return formatted_number
	
	elif n <= -1_000_000:
		# ran for every number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000_000, .01)
		return str(i).replace(",", ".") + "M"
	else:
		# ran otherwise
		return str(n)

func update_stats():
	#OBSOLETE
	var global_save_data : global_save
	
	if FileAccess.file_exists("user://savegame0.tres") == false:
		stats_text_data.text = "[right]0\n0\n0\n"
		stats_reset_button.disabled = true
	else:
		global_save_data = SafeResourceLoader.load("user://savegame0.tres") as global_save
		stats_reset_button.disabled = false
		
		
		
		global_save_data.win_rate = (global_save_data.win_count / (global_save_data.win_count + global_save_data.lose_count)) * 100
		global_save_data.win_rate = snapped(global_save_data.win_rate, 0.01)
		
		
		if global_save_data.lose_count + global_save_data.win_count == 0:
			global_save_data.win_rate = 0
			
			
		var desc1 = "[right]" + str(global_save_data.game_count) + "\n" + str(global_save_data.win_rate) + "%\n" + str(format_number_big_with_k(global_save_data.trade_count)) + "\n$" + str(format_number_big_with_k(global_save_data.trade_amount))
		var desc2 = "$" + str(format_number_big_with_k(global_save_data.biggest_profit)) + "\n" + str(global_save_data.highest_return) + "%\n$" + str(format_number_big_with_k(global_save_data.highest_total_value)) + "\n" + str(global_save_data.highest_level) + "\n" + str(global_save_data.highest_age)
		stats_text_data.text = desc1 + "\n" + desc2
		
		highscore_text.text = "[center]HIGHSCORE(BEST TOTAL VALUE): \n$" + str(format_number_big_with_k(global_save_data.highest_total_value))
		
		var win_label_1 = "[left]TOTAL WIN COUNT:\nMILLIONAIRE VICTORY:\nBILLIONAIRE VICTORY:\nGURU VICTORY:\nSURVIVOR VICTORY:"
		
		var win_label_2 = "?????"
		var win_label_3 = "?????"
		var win_label_4 = "?????"
		var win_label_5 = "?????"
		
		if global_save_data.trusted_win > 0:
			win_label_2 = "TRUSTED VICTORY:"
		if global_save_data.hypergrowth_win > 0:
			win_label_3 = "HYPERGROWN VICTORY:"
		if global_save_data.alien_win > 0:
			win_label_4 = "ALIEN VICTORY:"
		if global_save_data.history_win > 0:
			win_label_5 = "HISTORIC VITORY:"
			
		wins_text_lable.text = win_label_1 + "\n" + win_label_2 + "\n" + win_label_3 + "\n" + win_label_4 + "\n" + win_label_5
	
	
		var win_data_1 = "[right]" + str(global_save_data.win_count) + "\n" + str(global_save_data.mill_win) + "\n" + str(global_save_data.superhuman_win) + "\n" + str(global_save_data.guru_win) + "\n" + str(global_save_data.survivor_win)
		var win_data_2 = str(global_save_data.trusted_win)  + "\n" + str(global_save_data.hypergrowth_win)  + "\n" + str(global_save_data.alien_win)  + "\n" + str(global_save_data.history_win)
		
		wins_text_data.text = win_data_1 + "\n" + win_data_2
		
		#OBSOLETE
		ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
func _on_stats_reset_button_pressed():
	#OBSOLETE
	click_audio.play()
	selected_file = "user://savegame0.tres"
	stats_screen.visible = false
	trigger_simple_popup("DELETE ALL STATS", "DO YOU REALLY WISH TO DELETE AND PERMANENTLY ERASE ALL YOUR LIFETIME DATA?\nTHIS IS IRREVERSIBLE!")


func _on_stats_close_button_pressed():
	click_audio.play()
	stats_screen.visible = false
	#title.visible = true
	title_img.visible = true
	
	main_buttons.visible = true



func delete_save(delete_link : String):
	
	var is_won= false
	
	print("@@@@0000")
	if FileAccess.file_exists(delete_link + "/savejson" + str(SaveNum.save_number) + ".save"):
		if delete_link != "user://savegame0.save":
			
			#1. LOAD THE SAVE DATA AS PARSED_SAVE
			print("@@@@1111")
			var savefile = FileAccess.open(delete_link + "/savejson" + str(SaveNum.save_number) + ".save", FileAccess.READ)

			var parsed_save = JSON.parse_string(savefile.get_as_text())
			
			savefile.close()
			
			var archive_id = Time.get_unix_time_from_system()
			
			#1.5 CHECK IF THIS SAVE IS IN INF MODE
			if parsed_save.has("is_endless") == true:
				if parsed_save["is_endless"] == true:
					is_won = true
			
			
			#2. EDIT THE SAVE DATA TO ARCHIVE IT
			print("@@@@2")
			if parsed_save.has("is_archived") == true:
				parsed_save["is_archived"] = true

				var now = Time.get_datetime_dict_from_system(true)

				var temp_year = str(now.year)
				
				while temp_year.length() < 4:
					temp_year += "0" + temp_year
				
				var temp : String = temp_year
				
				
				if str(now.month).length() == 1:
					temp += "0" + str(now.month)
				else:
					temp += str(now.month)
				
				if str(now.day).length() == 1:
					temp += "0" + str(now.day)
				else:
					temp += str(now.day)
					
				if str(now.hour).length() == 1:
					temp += "0" + str(now.hour)
				else:
					temp += str(now.hour)
					
				if str(now.minute).length() == 1:
					temp += "0" + str(now.minute)
				else:
					temp += str(now.minute)
					
				if str(now.second).length() == 1:
					temp += "0" + str(now.second)
				else:
					temp += str(now.second)

				
				archive_id = int(temp)
				
				parsed_save["archive_id"] = archive_id
				parsed_save["game_over_triggered"] = true
				
				
					
					
			#3. DO THE SAME FOR STOCK DATA
			print("@@@@3")
			var stocksavefile = FileAccess.open(delete_link + "/" + str(parsed_save["stock_data"]["0"]["rand_id"]) + ".save", FileAccess.READ)	
			
			var parsed_stock_save = JSON.parse_string(stocksavefile.get_as_text())
			
			stocksavefile.close()
			
			#MAKE AN ARCHIVE FOLDER IF THERE AINT ONE ALREADY
			print("@@@@4")
			if DirAccess.dir_exists_absolute("user://archive") == false:
				DirAccess.make_dir_absolute("user://archive")
					
			
			#MAKE THE ARCHIVE SPECIFIC FOLDER
			print("@@@@5")
			DirAccess.make_dir_absolute("user://archive/" + str(archive_id))
			
			
			#MAKE THE ARCHIVE SAVE FILE
			print("@@@@6")
			var save_file = FileAccess.open("user://archive/" + str(archive_id) + "/archive.save", FileAccess.WRITE)	
			
			#SAVE EDITED SAVE DATA
			print("@@@@7")
			var jsonstring = JSON.stringify(parsed_save)
			
			save_file.store_line(jsonstring)

			save_file.close()
			
			
			#MAKE THE ARCHIVE STOCK FILE
			print("@@@@8")
			var save_file_stock = FileAccess.open("user://archive/" + str(archive_id) + "/" + str(parsed_save["stock_data"]["0"]["rand_id"]) + ".save", FileAccess.WRITE)	
			
			#SAVE ARCHIVE STOCK DATA
			print("@@@@9")
			var jsonstring_stock = JSON.stringify(parsed_stock_save)
			save_file_stock.store_line(jsonstring_stock)

			save_file_stock.close()
			
				
				
	###
	if FileAccess.file_exists(delete_link + "/savegame" + str(SaveNum.save_number) + ".tres"):
		pass
		
		
		
	if FileAccess.file_exists(delete_link + "/savejson" + str(SaveNum.save_number) + ".save"):
		if delete_link != "user://savegame0.save":
			
			var dir = DirAccess.open(delete_link)
			for file in dir.get_files():
				dir.remove(file)

			#DirAccess.remove_absolute(delete_link)		
			
			var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
			#ResourceSaver.save(global_save_data, "user://savegame0.tres")
			var parsed_save = JSON.parse_string(global_save_data.get_as_text())
			
			global_save_data.close()
			
			if is_won == false:
				if portrait_id != 11:
					parsed_save["lose_count"] += 1
		
			var jsonstring = JSON.stringify(parsed_save)
			
			
			var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
			save_file.store_string(jsonstring)  # Writes your clean JSON
			save_file.close()
			
#			var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
#
#			global_save_data.lose_count += 1
#
#			ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
		else:
			DirAccess.remove_absolute(delete_link)	
		
		
		
		
		
	var global_save_data : global_save
	
	if FileAccess.file_exists("user://savegame0.save") == false:
#		global_save_data = global_save.new()
#		ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
		global_save_data = global_save.new()
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
	

		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)	
		var parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		var testsavedata = {
			"tutorial_complete": global_save_data.tutorial_complete,
			"game_count": global_save_data.game_count,
			"win_rate": global_save_data.win_rate,
			"lose_count": global_save_data.lose_count,
			"win_count": global_save_data.win_count,
			}
			
		var jsonstring = JSON.stringify(testsavedata)
	
		save_file.store_line(jsonstring)
		save_file.close()
	
	save_info_refresh()
		
		
@onready var pop_up_desc = $ProfilePopUpWindow/SimplePopUpBox/PopUpDesc
@onready var pop_up_clear_button = $ProfilePopUpWindow/SimplePopUpBox/PopUpClearButton
@onready var profile_pop_up_window = $ProfilePopUpWindow
@onready var button_coverer = $ButtonCoverer

@onready var pop_up_title = $ProfilePopUpWindow/SimplePopUpBox/Control3/PopUpTitle

var popup_mode = 1
		
func trigger_simple_popup(title_text:String, desc_text:String, mode = 1):
	
	pop_up_title.text = "[left]" + tr(title_text)
	pop_up_desc.text = "[center]" + tr(desc_text)
	
	var popup_desc_tween = pop_up_desc.create_tween()
	popup_desc_tween.tween_property(pop_up_desc, "visible_ratio", 1.0, 0.3).from(0.0)
	
	profile_pop_up_window.visible = true
	#button_coverer.visible = true
	popup_mode = mode
	
	if is_controller == true:
		pop_up_clear_button.grab_focus()
	
	
	
var selected_file : String

func _on_pop_up_clear_button_pressed():
	if popup_mode == 1:
		click_audio.play()
		delete_save(selected_file)
		profile_pop_up_window.visible = false
		#title.visible = true
		title_img.visible = true
		main_buttons.visible = true
		control.visible = true
		
		
	elif popup_mode == 2:
		click_audio.play()
		profile_pop_up_window.visible = false
		
		remove_dir("user://archive")
		
		DirAccess.make_dir_absolute("user://archive")
		
#		if DirAccess.dir_exists_absolute("user://archive") == true:
#			var dir = DirAccess.open("user://archive")
#			for folder in dir.get_directories():
#
#				OS.move_to_trash(folder)
				
				#dir.remove(file)
				
	elif popup_mode == 3:
		click_audio.play()
		profile_pop_up_window.visible = false
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		var parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()

		parsed_save["lose_count"] = 0
		parsed_save["game_count"] = 0
		parsed_save["win_count"] = 0
		parsed_save["win_rate"] = 0
		
	
		var jsonstring = JSON.stringify(parsed_save)
		
		
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
	
	show_main_buttons()
	

## Empty a directory (recursive)
func empty_dir(input_dir_path: String):
	var dir = DirAccess.open(input_dir_path)
	var step: bool
	step=remove_dir_files(input_dir_path)
	for i in dir.get_directories():
		var i_path: String=input_dir_path+"/"+i
		step=remove_dir(i_path)

	return true

## Remove a directory (recursive)
func remove_dir(input_dir_path: String):
	var step: bool=empty_dir(input_dir_path)
	DirAccess.remove_absolute(input_dir_path)
	return true

func remove_dir_files(input_dir: String):# does not remove subfolders ugh
	var dir = DirAccess.open(input_dir)

	for file in dir.get_files():
		dir.remove(file)

	return true
	

func _on_pop_up_clear_button_2_pressed():
	if popup_mode == 1:
		click_audio.play()
		profile_pop_up_window.visible = false
		select_data.visible = true
		control.visible = true
	
		if is_controller == true:
			save_1.grab_focus()
		
	else:
		
		click_audio.play()
		profile_pop_up_window.visible = false
		show_main_buttons()
		
	





















func _on_play_button_mouse_entered():
	hover_audio.play()


func _on_stats_button_mouse_entered():
	hover_audio.play()


func _on_exit_button_mouse_entered():
	hover_audio.play()


func _on_save_1_mouse_entered():
	hover_audio.play()


func _on_save_2_mouse_entered():
	hover_audio.play()


func _on_save_3_mouse_entered():
	hover_audio.play()


func _on_select_back_mouse_entered():
	hover_audio.play()


func _on_next_profile_image_mouse_entered():
	hover_audio.play()


func _on_prev_profile_image_mouse_entered():
	hover_audio.play()


func _on_confirm_load_mouse_entered():
	hover_audio.play()


func _on_confirm_delete_mouse_entered():
	hover_audio.play()


func _on_confirm_back_mouse_entered():
	hover_audio.play()


func _on_stats_reset_button_mouse_entered():
	hover_audio.play()


func _on_stats_close_button_mouse_entered():
	hover_audio.play()


func _on_pop_up_clear_button_mouse_entered():
	hover_audio.play()


func _on_pop_up_clear_button_2_mouse_entered():
	hover_audio.play()
	
	
@onready var setting_holder = $SettingHolder

var settings_scene

func _on_settings_button_pressed():
	var new = load("res://settings.tscn")
	settings_scene = new.instantiate()
	setting_holder.add_child(settings_scene)
	settings_scene.mainscreen = self
	setting_coverer.visible = true
	
	hide_main_buttons()
	


@onready var filter_2 = $Filter2
@onready var world_environment = $WorldEnvironment

var bigger_tooltips = false
var card_popup = true

func setup_settings():
	#var global_settings_data : global_settings = SafeResourceLoader.load("user://settings.tres")
	var savefile = FileAccess.open("user://settings_demo.save", FileAccess.READ_WRITE)
	
	var global_settings_data = JSON.parse_string(savefile.get_as_text())
	
	savefile.close()
	
	TranslationServer.set_locale(global_settings_data["lang"])
	
	if global_settings_data["fullscreen"] == true:
		if DisplayServer.window_get_mode() != DisplayServer.WINDOW_MODE_FULLSCREEN:			
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	elif DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_size(Vector2(global_settings_data["screen_res_x"],global_settings_data["screen_res_y"]))
	
	var filter_material = filter_2.material
	
	if global_settings_data["filter"] == false:
		filter_material.set("shader_parameter/scanlines_opacity" , 0)
		filter_material.set("shader_parameter/scanlines_width" , 0)
		filter_material.set("shader_parameter/grille_opacity" , 0)
	else:
		filter_material.set("shader_parameter/scanlines_opacity" , 0.2)
		filter_material.set("shader_parameter/scanlines_width" , 0.1)
		filter_material.set("shader_parameter/grille_opacity" , 0.1)
	
	if global_settings_data["noise"] == true:
		filter_material.set("shader_parameter/static_noise_intensity" , 0.06)

	else:
		filter_material.set("shader_parameter/static_noise_intensity" , 0)
	
	if global_settings_data["big_tooltip"] == true:
		bigger_tooltips = true
	else:
		bigger_tooltips = false
	
	if global_settings_data["card_popup"] == true:
		pass
		
	if global_settings_data["confirm_action"] == true:
		pass
		
		
		
	if global_settings_data["modify_reset"] == true:
		pass
		
	if global_settings_data["mouse_move"] == true:
		mouse_move = true
	else:
		mouse_move = false
	
	if global_settings_data["game_speed"] != 1:
		Engine.time_scale = global_settings_data["game_speed"]
		f_xap.speed_scale = 1/ Engine.time_scale
		timer.wait_time = 0.1 * Engine.time_scale
	else:
		Engine.time_scale = 1
		f_xap.speed_scale = 1
		timer.wait_time = 0.1 * Engine.time_scale
		
		
	if global_settings_data["fov"] == true:
		card_popup = true
	
	if global_settings_data["flash"] == true:
		enable_flash = true
		color_rect.visible = true
		color_rect_no_anim.visible = false
	else:
		enable_flash = false
		color_rect.visible = false
		color_rect_no_anim.visible = true
		
	if global_settings_data["glow"] == true:
		world_environment.environment.glow_enabled = true
	else:
		world_environment.environment.glow_enabled = false	
	
	if global_settings_data["desaturate"] == true:
		world_environment.environment.adjustment_saturation = 0.8
	else:
		world_environment.environment.adjustment_saturation = 1.2

	AudioServer.set_bus_volume_db(0, db_convert(global_settings_data["master_vol"]))
	AudioServer.set_bus_volume_db(1, db_convert(global_settings_data["sfx_vol"])) 
	AudioServer.set_bus_volume_db(2, db_convert(global_settings_data["bgm_vol"]))
	
	
	
	print(AudioServer.get_bus_volume_db(0))
	
	var jsonstring = JSON.stringify(global_settings_data)
	
	var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)  # Clears file
	save_file.store_string(jsonstring)  # Writes your clean JSON
	save_file.close()
	
func db_convert(value : float) -> float:
	
	
	return linear_to_db(value/50)
	
#	var min_db = -80.0
#	var max_db = 6.0
#	if value <= 50:
#		# Map the first half of the slider to -80 dB to 0 dB
#		value = lerp(min_db, 0.0, value / 50.0)
#	else:
#		# Map the second half of the slider to 0 dB to 6 dB
#		value = lerp(0.0, max_db, (value - 50) / 50.0)
#
	
	#var db_value = lerp(min_db, max_db, value / 100.0)
	
	#return db_value

@onready var setting_coverer = $SettingHolder/SettingCoverer

func _on_setting_coverer_pressed():
	if settings_scene != null:
		settings_scene.queue_free()
	
	setting_coverer.visible = false
	
	show_main_buttons()
	
	

func save_settings():
	#var global_settings_data : global_settings = SafeResourceLoader.load("user://settings.tres")
	
	var savefile = FileAccess.open("user://settings_demo.save", FileAccess.READ_WRITE)	
	var global_settings_data = JSON.parse_string(savefile.get_as_text())
	
	savefile.close()
	
	if global_settings_data["fullscreen"] == false:
		#global_settings_data["screen_res"] = DisplayServer.window_get_size()
		global_settings_data["screen_res_x"] = DisplayServer.window_get_size().x
		global_settings_data["screen_res_y"] = DisplayServer.window_get_size().y
	
	global_settings_data["positive_candle_color_new"] = posi_bar_col
	global_settings_data["negative_candle_color_new"] = nega_bar_col
	
	global_settings_data["lang"] = TranslationServer.get_locale()
	
	var jsonstring = JSON.stringify(global_settings_data)
	
	var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)  # Clears file
	save_file.store_string(jsonstring)  # Writes your clean JSON
	save_file.close()
	
	#ResourceSaver.save(global_settings_data, "user://settings.tres")

@onready var f_xap = $FXap

func _on_tree_exiting():
	f_xap.stop()
	f_xap.play("RESET")
	
#	var global_save_data = global_save.new()
#
#	var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
#
#	var parsed_save = JSON.parse_string(save_file.get_as_text())
#
#	save_file.close()
#
#	if parsed_save != null:
#
#		parsed_save["last_difficulty"] = SaveNum.difficulty
#
#		parsed_save["last_char"] = SaveNum.current_char
#
#		var jsonstring = JSON.stringify(parsed_save)
#
#		var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
#		new_save_file.store_string(jsonstring)  # Writes your clean JSON
#		new_save_file.close()
#
	save_settings()
	
	meta_backup()
	

#THIS WILL OVERWRITE BACKUP WITH SAVEGAME0 IF SAVEGAME0 IS ALRIGHT, AND OVERWRITE SAVEGAME0 IF THAT'S BROKEN.
func meta_backup():
	
	if FileAccess.file_exists("user://savegame0.save") == true and FileAccess.file_exists("user://savegame0_backup.save") == true:
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
		
		var parsed_save = JSON.parse_string(save_file.get_as_text())
		
		save_file.close()
		
		
		
		
		#if savegame0 exists, overwrite backup with current savegame0
		if parsed_save != null:
			
			var jsonstring = JSON.stringify(parsed_save)
		
			var new_save_file = FileAccess.open("user://savegame0_backup.save", FileAccess.WRITE)  # Clears file
			new_save_file.store_string(jsonstring)  # Writes your clean JSON
			new_save_file.close()
		
		#if backup exists, but savegame0 is null
		else:
			print("CRITICAL WARNING! SAVE WAS BROKEN, RETURNING TO LAST BACKUP...")
			var save_file_backup = FileAccess.open("user://savegame0_backup.save", FileAccess.READ)	
			
			var parsed_save_backup = JSON.parse_string(save_file_backup.get_as_text())
			
			save_file_backup.close()
		
			if parsed_save == null and parsed_save_backup != null:
				
				var jsonstring = JSON.stringify(parsed_save_backup)
			
				var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
				new_save_file.store_string(jsonstring)  # Writes your clean JSON
				new_save_file.close()
			
			elif parsed_save == null and parsed_save_backup == null:
				var global_save_data = global_save.new()
				var testsavedata = {
				"tutorial_complete": global_save_data.tutorial_complete,
				"game_count": global_save_data.game_count,
				"win_rate": global_save_data.win_rate,
				"lose_count": global_save_data.lose_count,
				"win_count": global_save_data.win_count,
				
				"char1_locked": global_save_data.char1_locked,
				"char2_locked": global_save_data.char2_locked,
				"char3_locked": global_save_data.char3_locked,
				"char4_locked": global_save_data.char4_locked,
				"char5_locked": global_save_data.char5_locked,
				"char6_locked": global_save_data.char6_locked,
				"char7_locked": global_save_data.char7_locked,
				"char8_locked": global_save_data.char8_locked,
				"char9_locked": global_save_data.char9_locked,
				"char10_locked": global_save_data.char10_locked,
				"char11_locked": global_save_data.char11_locked,
				"char12_locked": global_save_data.char12_locked,
				
				"meta999_locked": global_save_data.meta999_locked,
				"meta1001_locked": global_save_data.meta1001_locked,
				"meta1002_locked": global_save_data.meta1002_locked,
				"meta1003_locked": global_save_data.meta1003_locked,
				"meta1004_locked": global_save_data.meta1004_locked,
				"meta1005_locked": global_save_data.meta1005_locked,
				
				
				"ach_queue_dic": global_save_data.ach_queue_dic.duplicate(),
				"difficulty_status": global_save_data.difficulty_status.duplicate(),
				
				"update_036_booted": true,
				"update_040_booted": true,
				
				
				"seen_cards": global_save_data.seen_cards.duplicate(),
				"seen_perks": global_save_data.seen_perks.duplicate(),
				"seen_pills": global_save_data.seen_pills.duplicate(),
				
				}
				
				var jsonstring = JSON.stringify(testsavedata)
				
				var new_save_file = FileAccess.open("user://savegame0_backup.save", FileAccess.WRITE)  # Clears file
				new_save_file.store_string(jsonstring)  # Writes your clean JSON
				new_save_file.close()
				
				var fix_main_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)
				fix_main_file.store_string(jsonstring)
				fix_main_file.close()
				


#######################
##CREDITS##
######################
@onready var credits = $Credits

func _on_credits_button_pressed():
	credits.visible = true
	click_audio.play()
	hide_main_buttons()
	
	


func _on_credits_coverer_pressed():
	credits.visible = false
	
	show_main_buttons()
	

func _on_credits_button_mouse_entered():
	hover_audio.play()







func _on_bgm_finished():
	bgm.play()





#############
### STEAM ###
#############


@onready var crash_error = $CrashError

func steam_check():
	if debug == false:
		Steam.steamInit()
		var isrunning = Steam.isSteamRunning()
		
		if isrunning == false:
			crash_error.visible = true
			error_message.text = tr("ERROR: STEAM IS NOT RUNNING.

PLEASE START STEAM AND RESTART THE PROGRAMME.

IF YOU BELIEVE THIS IS A FALSE REPORT, PLEASE REPORT THROUGH DISCORD.")


#		else:
#			print("///STEAM RUNNING!")
#			if Steam.isSubscribed() == false:
#				crash_error.visible = true
#				error_message.text = "ERROR: GAME IS NOT FOUND IN STEAM LIBRARY.
#
#
#
#IF YOU BELIEVE THIS IS A FALSE REPORT, PLEASE REPORT THROUGH DISCORD."
#
#			else :
#				print("///USER VERIFIED!")
		


func _on_close_button_pressed():
	
	if OS.has_feature("BRICK") == true:
		get_tree().quit()
		
		
	else:
			
		crash_error.visible = false
		
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
		
		var parsed_save = JSON.parse_string(save_file.get_as_text())
		
		save_file.close()
		
		parsed_save["update_036_booted"] = true
		parsed_save["update_040_booted"] = true
		
		var jsonstring = JSON.stringify(parsed_save)

		var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		new_save_file.store_string(jsonstring)  # Writes your clean JSON
		new_save_file.close()
		

func _on_start_screen_tree_exiting():
	_on_tree_exiting()




####TRANSLATIONS####
@onready var translate_menu = $TranslateMenu

func _on_translate_button_pressed():
	translate_menu.visible = true
	
	hide_main_buttons()
	
	if is_controller == true:
		english_button.grab_focus()


func _on_close_translation_button_pressed():
	translate_menu.visible = false
	
	show_main_buttons()
	



func _on_english_button_pressed():
	if TranslationServer.get_locale() != "en":
		TranslationServer.set_locale("en")
		Events.change_scene.emit("res://start_screen.tscn")


func _on_korean_button_pressed():
	if TranslationServer.get_locale() != "ko":
		TranslationServer.set_locale("ko")
		Events.change_scene.emit("res://start_screen.tscn")


func _on_chn_simp_button_pressed():
	if TranslationServer.get_locale() != "zh_CN":
		TranslationServer.set_locale("zh_CN")
		Events.change_scene.emit("res://start_screen.tscn")


#func _on_chn_tra_button_pressed():
#	if TranslationServer.get_locale() != "zh_TW":
#		TranslationServer.set_locale("zh_TW")
#		Events.change_scene.emit("res://start_screen.tscn")


func _on_japanese_button_pressed():
	if TranslationServer.get_locale() != "ja":
		TranslationServer.set_locale("ja")
		Events.change_scene.emit("res://start_screen.tscn")



func _on_de_button_pressed():
	if TranslationServer.get_locale() != "de":
		TranslationServer.set_locale("de")
		Events.change_scene.emit("res://start_screen.tscn")


func _on_spa_button_pressed():
	if TranslationServer.get_locale() != "es_419":
		TranslationServer.set_locale("es_419")
		Events.change_scene.emit("res://start_screen.tscn")

func _on_ita_button_pressed():
	if TranslationServer.get_locale() != "it":
		TranslationServer.set_locale("it")
		Events.change_scene.emit("res://start_screen.tscn")


func _on_fra_button_pressed():
	if TranslationServer.get_locale() != "fr":
		TranslationServer.set_locale("fr")
		Events.change_scene.emit("res://start_screen.tscn")


func _on_por_button_pressed():
	if TranslationServer.get_locale() != "pt_BR":
		TranslationServer.set_locale("pt_BR")
		Events.change_scene.emit("res://start_screen.tscn")


func _on_pol_button_pressed():
	if TranslationServer.get_locale() != "pl":
		TranslationServer.set_locale("pl")
		Events.change_scene.emit("res://start_screen.tscn")


func _on_rus_button_pressed():
	if TranslationServer.get_locale() != "ru":
		TranslationServer.set_locale("ru")
		Events.change_scene.emit("res://start_screen.tscn")





func get_visual_width(text: String, target: RichTextLabel) -> int:
	var label : RichTextLabel = target.duplicate()
	label.text = text
	
	label.visible = false
	add_child(label)
#	label.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
#	label.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
#	label.set_anchors_preset(Control.PRESET_TOP_LEFT)
	#await get_tree().process_frame  # Let layout update
	
	label.size.x = 9999
		
	#label.fit_content = true
	var width = label.get_content_width()
	label.queue_free()
	
	return width
	
func wrap_text(target: RichTextLabel) -> String:
	#new_wrap_text(target)
	
	
	if TranslationServer.get_locale() == "ko":
		var original := target.text
		var font := target.get_theme_font("normal_font", "RichTextLabel")
		var stylebox := target.get_theme_stylebox("normal", "RichTextLabel")
		var max_width := target.size.x# - stylebox.get_margin(SIDE_LEFT) - stylebox.get_margin(SIDE_RIGHT)
		
		original = original.replace("\n\n", " #")
		
		var words := original.replace("\n", " *").split(" ", false)
		var result := ""
		var current_line := ""
		var current_width := 0
		
		for i in range(words.size()):
			words[i] = words[i].replace("#", "\n")
		
		for word in words:
			var visible_word := strip_bbcode(word)
			var word_width = await get_visual_width(visible_word, target)
			var space_width := await get_visual_width(" ", target)

			var needs_space = current_line != ""
			var projected_width = current_width + word_width
			if current_line != "":
				projected_width += space_width

			if projected_width > max_width or word.begins_with("\n") or word.begins_with("*"):
				# wrap before this word
				result += current_line + "\n"
				current_line = word
				current_width = word_width

			else:
				if needs_space:
					current_line += " "
					current_width += space_width
				current_line += word
				current_width += word_width

		result += current_line
		
		
		result = result.replace("*","")
		
		
		
		
		return result


	else:
		return target.text

func strip_bbcode(text: String) -> String:
	var re := RegEx.new()
	re.compile("\\[/?[a-zA-Z0-9=#]+\\]")
	return re.sub(text, "", true)



@onready var customize_bars = $TranslateMenu/CustomizeBars
@onready var positive_bar_color_button = $TranslateMenu/CustomizeBars/HBoxContainer/PositiveBarColorButton
@onready var posi_bar_color_select = $TranslateMenu/CustomizeBars/HBoxContainer/PositiveBarColorButton/PosiBarColorSelect
@onready var negative_bar_color_button = $TranslateMenu/CustomizeBars/HBoxContainer/NegativeBarColorButton
@onready var nega_bar_color_select = $TranslateMenu/CustomizeBars/HBoxContainer/NegativeBarColorButton/NegaBarColorSelect

@onready var posi_color_thumbnail = $TranslateMenu/CustomizeBars/HBoxContainer/PosiColorThumbnail
@onready var nega_color_thumbnail = $TranslateMenu/CustomizeBars/HBoxContainer/NegaColorThumbnail



func _on_positive_bar_color_button_pressed():
	posi_bar_color_select.position = Vector2(-44,47)
	nega_bar_color_select.position = Vector2(-44,45)
	if posi_bar_color_select.visible == true:
		posi_bar_color_select.visible = false
	else:
		posi_bar_color_select.visible = true


func _on_negative_bar_color_button_pressed():
	posi_bar_color_select.position = Vector2(-44,47)
	nega_bar_color_select.position = Vector2(-44,45)
	if nega_bar_color_select.visible == true:
		nega_bar_color_select.visible = false
	else:
		nega_bar_color_select.visible = true


func _on_posi_bar_color_select_color_changed(color):
	posi_color_thumbnail.color = color
	posi_bar_col = color.to_html()
	bgstock.posi_bar_col = color.to_html()
	

func _on_nega_bar_color_select_color_changed(color):
	nega_color_thumbnail.color = color
	nega_bar_col = color.to_html()
	bgstock.nega_bar_col = color.to_html()


func _on_reset_bar_color_pressed():
	posi_color_thumbnail.color = Color.GREEN
	posi_bar_col = Color.GREEN.to_html()
	posi_bar_color_select.color = Color.GREEN
	bgstock.posi_bar_col = Color.GREEN.to_html()

	nega_color_thumbnail.color = Color.FIREBRICK
	nega_bar_col = Color.FIREBRICK.to_html()
	nega_bar_color_select.color = Color.FIREBRICK
	bgstock.nega_bar_col = Color.FIREBRICK.to_html()






@onready var history_window = $HistoryWindow
@onready var history_container = $HistoryWindow/ScrollContainer/HistoryContainer

@onready var winrate_label = $HistoryWindow/Panel3/WinrateLabel
@onready var no_history = $HistoryWindow/NoHistory

@onready var scroll_container = $HistoryWindow/ScrollContainer

func _on_history_button_pressed():
	
#		var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
#		global_save_data.game_count += 1
#
#		ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
	#get_tree().change_scene_to_file("res://MainScreen.tscn")
	
	click_audio.play()
	
	hide_main_buttons()
	
	if history_container.get_child_count() == 0:
		
		if DirAccess.dir_exists_absolute("user://archive") == false:
			DirAccess.make_dir_absolute("user://archive")
		
		var dir := DirAccess.open("user://archive")
		if dir == null: printerr("Could not open folder"); return
		
		
		
		dir.list_dir_begin()
		
		var all_archive_ids: Array[String]
		all_archive_ids.assign(dir.get_directories())

		
		
		print("ALL IDS ", all_archive_ids)
			
			
	#	var target_id = 0
	#
	#	if all_archive_ids.size() > 0:
	#		target_id = int(all_archive_ids[0])
		
		history_window.visible = true
		
		all_archive_ids.sort_custom(func(a,b): return int(a) > int(b))
		
		print("ALL IDS ", all_archive_ids)
		
		if all_archive_ids.size() > 0:
			no_history.visible = false
			scroll_container.visible = true
			
			for n in all_archive_ids.size():
				var x = load("res://history_box_0.tscn")
				var newbox : history_box = x.instantiate()
				newbox.mainscreen = self
				history_container.add_child(newbox)

				newbox.setup_save(str(all_archive_ids[n]))
			
			
			var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
			
			var parsed_save = JSON.parse_string(global_save_data.get_as_text())
			
			global_save_data.close()
			
			
			var new_win_rate: float = (parsed_save["win_count"] / (parsed_save["win_count"] + (parsed_save["lose_count"]))) * 100
			#global_save_data.win_rate = (global_save_data.win_count / (global_save_data.win_count + global_save_data.lose_count)) * 100
			new_win_rate = snapped(new_win_rate, 0.1)
			
			if parsed_save["lose_count"] + parsed_save["win_count"] == 0:
				parsed_save["win_rate"] = 0
			
			var desc_pt2 = tr(" (WIN RATE: ") + str(new_win_rate) + "%)"
			var desc_pt1 = "[center]" + str(parsed_save["win_count"]) + tr(" WINS ") + str(parsed_save["lose_count"]) + tr(" LOSSES")
			
			#winrate_label.text = desc_pt1 + desc_pt2
			#adjust_font_size(winrate_label, 24)
		
		else:
			no_history.visible = true
			scroll_container.visible = false
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		
		var parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		
		var new_win_rate: float = (parsed_save["win_count"] / (parsed_save["win_count"] + (parsed_save["lose_count"]))) * 100
		#global_save_data.win_rate = (global_save_data.win_count / (global_save_data.win_count + global_save_data.lose_count)) * 100
		new_win_rate = snapped(new_win_rate, 0.1)
		
		if parsed_save["lose_count"] + parsed_save["win_count"] == 0:
			parsed_save["win_rate"] = 0
		
		var desc_pt2 = tr(" (WIN RATE: ") + str(new_win_rate) + "%)"
		var desc_pt1 = "[right]" + str(parsed_save["win_count"]) + tr(" WINS ") + str(parsed_save["lose_count"]) + tr(" LOSSES")
		
		winrate_label.text = desc_pt1 + desc_pt2
		adjust_font_size(winrate_label, 24,8,6)
		
	
	if history_container.get_child_count() == 0:
		delete_history_button.grab_focus()
	else:
		history_container.get_child(0).grab_focus()
	

func _on_history_box_0_mouse_entered():
	pass # Replace with function body.


func _on_history_box_0_mouse_exited():
	pass # Replace with function body.


func _on_close_history_button_pressed():
	for x in history_container.get_child_count():
		var target = history_container.get_child(x)
		target.queue_free()
	
	history_window.visible = false
	
	show_main_buttons()
	
	#history_window.get_child(0).queue_free()


@onready var save_preview = $HistoryWindow/SavePreview
@onready var cards_preview_whole = $HistoryWindow/SavePreview/CardsPreviewWhole
@onready var cards_preview = $HistoryWindow/SavePreview/CardsPreviewWhole/CardsPreview
@onready var cards_container = $HistoryWindow/SavePreview/CardsPreviewWhole/CardsPreview/CardsContainer
@onready var card_display_0 = $HistoryWindow/SavePreview/CardsPreviewWhole/CardsPreview/CardsContainer/CardDisplay0
@onready var perks_preview_whole = $HistoryWindow/SavePreview/PerksPreviewWhole
@onready var perks_preview = $HistoryWindow/SavePreview/PerksPreviewWhole/PerksPreview
@onready var perks_container = $HistoryWindow/SavePreview/PerksPreviewWhole/PerksPreview/PerksContainer
@onready var perk_display_0 = $HistoryWindow/SavePreview/PerksPreviewWhole/PerksPreview/PerksContainer/PerkDisplay0




@onready var char_preview = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview
@onready var char_cards_preview = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview
@onready var char_perks_preview = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharPerksPreview


@onready var char_cards_preview_panel = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel
@onready var char_perks_preview_panel = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharPerksPreview/CharPerksPreviewPanel

@onready var char_card_display_0 = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/ScrollContainer/CharCardsContainer/CharCardDisplay0
@onready var char_perk_display_0 = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharPerksPreview/CharPerksPreviewPanel/ScrollContainer/CharPerksContainer/CharPerkDisplay0



@onready var skill_tooltip = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/SkillTooltip
@onready var tooltip_name = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/SkillTooltip/TooltipName
@onready var tooltip_desc = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/SkillTooltip/TooltipDesc
@onready var type_desc_1 = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/SkillTooltip/Type/TypeDesc1

@onready var name_tooltip_frame = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/SkillTooltip/TooltipTitleHolder/NameTooltipFrame
@onready var desc_tooltip_frame = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/SkillTooltip/TooltipTitleHolder/DescTooltipFrame
@onready var type_panel_frame = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/SkillTooltip/Type/TypePanelFrame


func _on_preview_hover_button_mouse_entered():
	preview_blocker.visible= true
	preview_frame_cont.visible = true
	char_custom_preview.visible = false
	
	custom_add_cards_button.visible = false
	custom_add_perks_button.visible = false
	
	char_preview.position = Vector2(336,209)
	
	var char_cards : Dictionary = SaveNum.get("deck_" + str(SaveNum.current_char)).duplicate()
	var char_perks : Dictionary = SaveNum.get("passives_" + str(SaveNum.current_char)).duplicate()
	var diff_perks = SaveNum.all_difficulties[str(SaveNum.difficulty)]["perks"].duplicate(true)
	
	if SaveNum.current_char == 9 and diff_perks.has("30000"):
		diff_perks.erase("30000")
	
	if SaveNum.tutorial_enabled == true:
		char_cards = SaveNum.deck_tuto.duplicate()
		char_perks = SaveNum.passives_tuto.duplicate()
		
		
	if char_cards.keys().size() > 0:
		char_cards_preview.visible = true
		var key = char_cards.keys()
		
		for x in char_cards.keys().size():
			
			var new = char_card_display_0.duplicate()
			char_card_display_0.add_sibling(new)
			
			new.visible = true
			
			var target : TextureRect = new.get_child(0)
			#var keys : Array = parsed_save["full_deck"].keys()
			var dict_key = key[x]
			
			var index = char_cards[dict_key]["index"]
			new.myindex = index
			
			target.texture = ItemDic.norm_items[str(index)]["thumbnail"]
		
			
	else:
		char_cards_preview.visible = false
	
	
	if char_perks.keys().size() > 0 or diff_perks.size() > 0:
		
		
		char_perks_preview.visible = true
		var list = char_perks.keys()
		
		
		for x in char_perks.keys().size():
			var new = char_perk_display_0.duplicate()
			char_perk_display_0.add_sibling(new)
			new.visible = true
			
			var target : TextureRect = new.get_child(0)
			var dict_key = list[x]
			var index = char_perks[dict_key]["id"]
			new.myindex = index
			target.texture = PassiveDic.norm_items[str(index)]["thumbnail"]
		
		
		
		for y in diff_perks:
			
			var new = char_perk_display_0.duplicate()
			char_perk_display_0.add_sibling(new)
			new.visible = true
			
			var target : TextureRect = new.get_child(0)
			
			new.myindex = y
			
			target.texture = PassiveDic.norm_items[str(y)]["thumbnail"]
		
		
		
	else:
		char_perks_preview.visible = false
	
		
	
	char_preview.visible = true
	
#
#	char_cards_container.size.y = 0
#	char_cards_preview_panel.size.y = char_cards_container.size.y + 40
#
#	char_perks_container.size.y = 0
#	char_perks_preview_panel.size.y = char_perks_container.size.y + 40
#
#	char_preview.size.y = 0
#
#
#	preview_frame.size.y = char_cards_preview_panel.size.y + 50 
#
#	if char_perks_preview.visible == true:
#		preview_frame.size.y += char_perks_preview_panel.size.y
#	else:
#		preview_frame.size.y -= 30
	
	
	#char_preview.global_position.y = preview_hover_button.global_position.y - (char_preview.size.y + 10)
	



#CUSTOM DECK

@onready var char_custom_preview = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview

@onready var custom_add_cards_button = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CustomAddCardsButton
@onready var custom_add_perks_button = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharPerksPreview/CustomAddPerksButton


var is_customizing = false

var custom_deck : Dictionary



func update_custom_deck_display():

	for x in char_cards_container.get_child_count() - 1:
		char_cards_container.get_child(1).free()
	
	
#		for x in custom_deck.keys():
#			if value.has(x) == false:
#				if char_preview.visible == true:
#
	char_cards_preview.visible = true
	if custom_deck.keys().size() > 0:
		
		var key = custom_deck.keys()
		
		for x in custom_deck.keys().size():
			
			var new = char_card_display_0.duplicate()
			char_card_display_0.add_sibling(new)
			
			new.visible = true
			new.custom_selected_mode = true
			
			var target : TextureRect = new.get_child(0)
			#var keys : Array = parsed_save["full_deck"].keys()
			var dict_key = key[x]
			
			var index = custom_deck[dict_key]["index"]
			new.myindex = index
			new.custom_deck_key = key[x]
			
			target.texture = ItemDic.norm_items[str(index)]["thumbnail"]
		
			

func update_custom_perk_display():
	
	for x in char_perks_container.get_child_count() - 1:
		char_perks_container.get_child(1).free()
	
	
	char_perks_preview.visible = true


	var list = custom_perks.keys()
	
	
	for x in custom_perks.keys().size():
		var new = char_perk_display_0.duplicate()
		char_perk_display_0.add_sibling(new)
		new.visible = true
		new.custom_selected_mode = true
		
		var target : TextureRect = new.get_child(0)
		var dict_key = list[x]
		var index = custom_perks[dict_key]["id"]
		new.myindex = index
		new.custom_perk_key = list[x]
		
		target.texture = PassiveDic.norm_items[str(index)]["thumbnail"]
	
	var diff_perks = SaveNum.all_difficulties[str(SaveNum.difficulty)]["perks"].duplicate(true)
	
	if SaveNum.current_char == 9 and diff_perks.has("30000"):
		diff_perks.erase("30000")
		
	for y in diff_perks:
		
		var new = char_perk_display_0.duplicate()
		char_perk_display_0.add_sibling(new)
		new.visible = true
		
		var target : TextureRect = new.get_child(0)
		
		new.myindex = y
		
		target.texture = PassiveDic.norm_items[str(y)]["thumbnail"]
			
		
		

var custom_perks : Dictionary

func _on_custom_add_cards_button_pressed():
	collections.visible = true
	collections_categories.visible = false
	collection_cards_back.visible = false
	collections_categories.visible = false
	collections_cards_menu.visible = true
	
	collections.z_index = 10
	collections.top_level = true
	
	collections_cards_menu.position = Vector2(523,502)
	
	type_bullbear_button.button_pressed = true
	_on_type_bullbear_button_pressed()
	
	if is_controller == true:
		if collection_cards_container.get_child(1) is temp_skill:
			collection_cards_container.get_child(1).grab_focus()



func _on_custom_add_perks_button_pressed():
	collections.visible = true
	collections_categories.visible = false
	#collection_cards_back.visible = false
	collection_perks_back.visible = false
	collections_categories.visible = false
	collections_cards_menu.visible = false
	
	collections_categories.visible = false
	collections_perks_menu.visible = true
	
	collections.z_index = 10
	collections.top_level = true
	
	
	collections_perks_menu.position = Vector2(535,520)
	collection_perk_bg.self_modulate = Color.html("712700")
	collection_perk_title_frame.self_modulate = Color.html("ffa27d82")
	collection_perks_preview_panel.self_modulate = Color.html("270800")
	
	collection_perk_title_text.add_theme_color_override("default_color", Color.html("2f0b00"))
	collection_perk_title_text.text = "PERKS"
	
	var total_pool : Array[int]
	
	for x in PassiveDic.cursed_pool:
		total_pool += [int(x)]
		
	for x in PassiveDic.legendary_pool:
		total_pool += [int(x)]
	
	for x in PassiveDic.rare_pool:
		total_pool += [int(x)]
		
	for x in PassiveDic.norm_pool:
		total_pool += [int(x)]
	
	setup_perk_collection_view(total_pool)
	
	if is_controller == true:
		if collection_perks_container.get_child(1) is temp_perk:
			collection_perks_container.get_child(1).grab_focus()
			


@onready var cus_deck_settings = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings

func open_customize_deck():
	cus_deck_settings.setup_buttons()
	
	is_customizing = true
	preview_blocker.visible= true
	preview_frame_cont.visible = false
	char_custom_preview.visible = true
	
	char_preview.position = Vector2(336,117)
	
	
	custom_deck = SaveNum.custom_deck#.duplicate()
	custom_perks = SaveNum.custom_passives#.duplicate()

	
	if SaveNum.tutorial_enabled == true:
		custom_deck = SaveNum.deck_tuto.duplicate()
		custom_perks = SaveNum.passives_tuto.duplicate()
		
	
	char_cards_preview.visible = true
	
	custom_add_cards_button.visible = true
	custom_add_perks_button.visible = true

	for x in char_cards_container.get_child_count() - 1:
		char_cards_container.get_child(1).free()
			
	if custom_deck.keys().size() > 0:
		
		var key = custom_deck.keys()
		
		for x in custom_deck.keys().size():
			
			var new = char_card_display_0.duplicate()
			char_card_display_0.add_sibling(new)
			
			new.visible = true
			new.custom_selected_mode = true
			
			
			var target : TextureRect = new.get_child(0)
			#var keys : Array = parsed_save["full_deck"].keys()
			var dict_key = key[x]
			
			var index = custom_deck[dict_key]["index"]
			new.myindex = index
			new.custom_deck_key = key[x]
			
			target.texture = ItemDic.norm_items[str(index)]["thumbnail"]
		
	
	for x in char_perks_container.get_child_count() - 1:
		char_perks_container.get_child(1).free()
		
	if custom_perks.keys().size() > 0:
		
		
		char_perks_preview.visible = true
		var list = custom_perks.keys()
		
		
		for x in custom_perks.keys().size():
			var new = char_perk_display_0.duplicate()
			char_perk_display_0.add_sibling(new)
			new.visible = true
			new.custom_selected_mode = true
			
			var target : TextureRect = new.get_child(0)
			var dict_key = list[x]
			var index = custom_perks[dict_key]["id"]
			new.myindex = index
			new.custom_perk_key = list[x]
			
			target.texture = PassiveDic.norm_items[str(index)]["thumbnail"]
		
		
		
		
		
	else:
		char_perks_preview.visible = true
	
	
	var diff_perks = SaveNum.all_difficulties[str(SaveNum.difficulty)]["perks"].duplicate(true)
	if SaveNum.current_char == 9 and diff_perks.has("30000"):
		diff_perks.erase("30000")
		
	for y in diff_perks:
		
		var new = char_perk_display_0.duplicate()
		char_perk_display_0.add_sibling(new)
		new.visible = true
		
		var target : TextureRect = new.get_child(0)
		
		new.myindex = y
		
		target.texture = PassiveDic.norm_items[str(y)]["thumbnail"]
		
		
	
	char_preview.visible = true
	
#
#	char_cards_container.size.y = 0
#	char_cards_preview_panel.size.y = char_cards_container.size.y + 40
#
#	char_perks_container.size.y = 0
#	char_perks_preview_panel.size.y = char_perks_container.size.y + 40
#
#	char_preview.size.y = 0
#
#
#	preview_frame.size.y = char_cards_preview_panel.size.y + 50 
#
#	if char_perks_preview.visible == true:
#		preview_frame.size.y += char_perks_preview_panel.size.y


@onready var preview_frame_cont = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/PreviewFrameCont

@onready var char_cards_container = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/ScrollContainer/CharCardsContainer
@onready var char_perks_container = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharPerksPreview/CharPerksPreviewPanel/ScrollContainer/CharPerksContainer


func _on_preview_hover_button_mouse_exited():
	if is_controller == true:
			
		tutorial_toggle_button.focus_mode = 2
		preview_hover_button.focus_mode = 2
		
		confirm_close.focus_mode = 2
		confirm_back.focus_mode = 2
		
		confirm_load.focus_mode = 2
		confirm_delete.focus_mode = 2
		
		achievement_confirm_button.focus_mode = 2
		
		preview_hover_button.grab_focus()
	
	preview_blocker.visible= false
	preview_frame_cont.visible = false
	for x in char_perks_container.get_child_count() - 1:
		char_perks_container.get_child(1).free()
	
	for x in char_cards_container.get_child_count() - 1:
		char_cards_container.get_child(1).free()
	
	
	char_preview.visible = false
	
	is_customizing = false


func _on_char_1_pressed():
	if confirm_data.visible == false:
		portrait_id = 1
		
		for x in char_container.get_children():
			
			var targetchild = char_1
			
			if x != targetchild:
				x.button_pressed = false
		
		update_portrait()

func _on_char_2_pressed():
	if confirm_data.visible == false:
		portrait_id = 2
		
		for x in char_container.get_children():
			
			var targetchild = char_2
			
			if x != char_2:
				x.button_pressed = false
			else:
				x.button_pressed = true
				
		update_portrait()


func _on_char_3_pressed():
	if confirm_data.visible == false:
		portrait_id = 3
		
		for x in char_container.get_children():
			
			var targetchild = char_3
			
			if x != char_3:
				x.button_pressed = false
			else:
				x.button_pressed = true
		
		update_portrait()


func _on_char_4_pressed():
	if confirm_data.visible == false:
		portrait_id = 4
		
		for x in char_container.get_children():
			
			var targetchild = char_4
			
			if x != char_4:
				x.button_pressed = false
			else:
				x.button_pressed = true
		update_portrait()




func _on_char_5_pressed():
	if confirm_data.visible == false:
		portrait_id = 5
		
		for x in char_container.get_children():
			
			var targetchild = char_5
			
			if x != targetchild:
				x.button_pressed = false
		
		update_portrait()


func _on_char_6_pressed():
	if confirm_data.visible == false:
		portrait_id = 6
		
		for x in char_container.get_children():
			
			var targetchild = char_6
			
			if x != targetchild:
				x.button_pressed = false
		
		update_portrait()


func _on_char_7_pressed():
	if confirm_data.visible == false:
		portrait_id = 7
		
		for x in char_container.get_children():
			
			var targetchild = char_7
			
			if x != targetchild:
				x.button_pressed = false
		
		update_portrait()
	
	

func _on_char_8_pressed():
	if confirm_data.visible == false:
		portrait_id = 8
		
		for x in char_container.get_children():
			
			var targetchild = char_8
			
			if x != targetchild:
				x.button_pressed = false
		
		update_portrait()
		

func _on_char_9_pressed():
	if confirm_data.visible == false:
		portrait_id = 9
		
		for x in char_container.get_children():
			
			var targetchild = char_9
			
			if x != targetchild:
				x.button_pressed = false
		
		update_portrait()


func _on_char_10_pressed():
	if confirm_data.visible == false:
		portrait_id = 10
		
		for x in char_container.get_children():
			
			var targetchild = char_10
			
			if x != targetchild:
				x.button_pressed = false
		
		update_portrait()



func _on_char_11_pressed():
	if confirm_data.visible == false:
		portrait_id = 11
		
		for x in char_container.get_children():
			
			var targetchild = char_11
			
			if x != targetchild:
				x.button_pressed = false
		
		update_portrait()


func _on_confirm_close_pressed():
	back_audio.play()
	select_data.visible = false
	#title.visible = true
	title_img.visible = true
	
	main_buttons.visible = true
	back_audio.play()
	confirm_screen.visible = false
	control.visible = true
	
	show_main_buttons()
	

func _on_update_log_button_pressed():
	crash_error.visible = true

@onready var error_frame = $CrashError/Control/ErrorFrame
@onready var error_title_frame = $CrashError/Control/ErrorFrame/TutoSender/ErrorTitleFrame
@onready var error_title = $CrashError/Control/ErrorFrame/TutoSender/ErrorTitleFrame/ErrorTitle
@onready var error_message_frame = $CrashError/Control/ErrorFrame/TutoDesc/ErrorMessageFrame
@onready var error_message = $CrashError/Control/ErrorFrame/TutoDesc/ErrorMessageFrame/ErrorMessage
@onready var links = $CrashError/Links

func setup_error():
	error_message_frame.size.y = error_message.get_content_height() + 7
	error_frame.size.y = 30 + error_title_frame.size.y + error_message_frame.size.y 

	links.global_position.y = error_message_frame.position.y + error_message_frame.size.y + 20








#func format_text(target: String):
#
#	target = target.replace(tr("SHARES"), tr("[color=Mediumaquamarine]SHARES[/color]"))
#
#	target = target.replace(tr("SHARE"), tr("[color=Mediumaquamarine]SHARE[/color]"))
#
#	target = target.replace(tr("LEVERAGE RATIO"), tr("[color=Darkorange]LEVERAGE RATIO[/color]"))
#	target = target.replace(tr("LEVERAGE"), tr("[color=Darkorange]LEVERAGE[/color]"))
#
#	if TranslationServer.get_locale() != "ja":
#		target = target.replace(tr("PRICES"), tr("[color=Royalblue]PRICES[/color]"))
#		target = target.replace(tr("PRICE"), tr("[color=Royalblue]PRICE[/color]"))
#
#	target = target.replace(tr("QUEUED COMMANDS"), tr("[color=gold]QUEUED COMMANDS[/color]"))
#	target = target.replace(tr("COMMANDS"), tr("[color=gold]COMMANDS[/color]"))
#	target = target.replace(tr("COMMAND"), tr("[color=gold]COMMAND[/color]"))
#
#
#	target = target.replace(tr("GOLD"), tr("[color=gold]GOLD[/color]"))
#	target = target.replace("(", "[color=darkgray](")
#	target = target.replace(")", ")[/color]")
#
#	target = target.replace(tr("DISCARD PILE"), tr("[color=gold]DISCARD PILE[/color]"))
#	target = target.replace(tr("DISCARDED"), tr("[color=gold]DISCARDED[/color]"))
#	target = target.replace(tr("DISCARD"), tr("[color=gold]DISCARD[/color]"))
#
#
#
#	target = target.replace(tr("DECK"), tr("[color=gold]DECK[/color]"))
#
#	target = target.replace(tr("REMAINING"), tr("[color=gold]REMAINING[/color]"))
#
#	target = target.replace(tr("REROLLING"), tr("[color=gold]REROLLING[/color]"))
#	target = target.replace(tr("REROLLED"), tr("[color=gold]REROLLED[/color]"))
#	target = target.replace(tr("REROLLS"), tr("[color=gold]REROLLS[/color]"))
#	target = target.replace(tr("REROLL"), tr("[color=gold]REROLL[/color]"))
#
#	target = target.replace(tr("SHORT SELLING"), tr("[color=gold]SHORT SELLING[/color]"))
#	target = target.replace(tr("SHORT SELLS"), tr("[color=gold]SHORT SELL[/color]"))
#	target = target.replace(tr("SHORT SELL"), tr("[color=gold]SHORT SELL[/color]"))
#
#	target = target.replace(tr("STACKS"), tr("[color=gold]STACKS[/color]"))
#	target = target.replace(tr("STACK"), tr("[color=gold]STACK[/color]"))
#
#	target = target.replace(tr("SHOP"), tr("[color=gold]SHOP[/color]"))
#
#	target = target.replace(tr("CONSUMABLES"), tr("[color=gold]CONSUMABLES[/color]"))
#	target = target.replace(tr("CONSUMABLE"), tr("[color=gold]CONSUMABLE[/color]"))
#
#	target = target.replace(tr("TOKENS"), tr("[color=gold]TOKENS[/color]"))
#	target = target.replace(tr("TOKEN"), tr("[color=gold]TOKEN[/color]"))
#
#
##	#CARD TYPES
##	target = target.replace(tr("UNCOMMON"), tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]"))
##	target = target.replace(tr("RARE"), tr("[color=goldenrod][b]RARE[/b][/color]"))
##
#
#	target = target.replace(tr("BULLS"), tr("[color=Lime]BULLS[/color]"))
#	target = target.replace(tr("BEARS"), tr("[color=firebrick]BEARS[/color]"))
#	target = target.replace(tr("BIRDS"), tr("[color=Dodgerblue]BIRDS[/color]"))
#	target = target.replace(tr("DISRUPTIONS"), tr("[color=Indianred]DISRUPTIONS[/color]"))
#	target = target.replace(tr("INVESTORS"), tr("[color=Lightsalmon]INVESTORS[/color]"))
#	target = target.replace(tr("TRAPS"), tr("[color=Orchid]TRAPS[/color]"))
#	target = target.replace("???", "[color=Lightcyan]???[/color]")
#	target = target.replace(tr("MONKEYS"), tr("[color=chocolate]MONKEYS[/color]"))
#	target = target.replace(tr("GLITCHES"), tr("[color=magenta]GLITCHES[/color]"))
#
#
#	target = target.replace(tr("BULL"), tr("[color=Lime]BULL[/color]"))
#	target = target.replace(tr("BEAR"), tr("[color=firebrick]BEAR[/color]"))
#	target = target.replace(tr("BIRD"), tr("[color=Dodgerblue]BIRD[/color]"))
#	target = target.replace(tr("DISRUPTION"), tr("[color=Indianred]DISRUPTION[/color]"))
#	target = target.replace(tr("INVESTOR"), tr("[color=Lightsalmon]INVESTOR[/color]"))
#	target = target.replace(tr("JUNK"), tr("[color=Cornflowerblue]JUNK[/color]"))
#	target = target.replace("???", "[color=Lightcyan]???[/color]")
#	target = target.replace(tr("MONKEY"), tr("[color=chocolate]MONKEY[/color]"))
#	target = target.replace(tr("GLITCH"), tr("[color=magenta]GLITCH[/color]"))
#
#
#	target = target.replace(tr("INTERN"), tr("[color=gold]INTERN[/color]"))
#	target = target.replace(tr("SUPERVISOR"), tr("[color=gold]SUPERVISOR[/color]"))
#
#	target = target.replace(tr("TARGETS"), tr("[color=firebrick]TARGETS[/color]"))
#	target = target.replace(tr("TARGET"), tr("[color=firebrick]TARGET[/color]"))
#	target = target.replace(tr("BALANCE"), tr("[color=green]BALANCE[/color]"))
#
#
#	target = target.replace(tr("TRADING"), tr("[color=gold]TRADING[/color]"))
#	target = target.replace(tr("TRADES"), tr("[color=gold]TRADES[/color]"))
#	target = target.replace(tr("TRADE"), tr("[color=gold]TRADE[/color]"))
#
#	target = target.replace(tr("SKIPPING"), tr("[color=gold]SKIPPING[/color]"))
#	target = target.replace(tr("SKIPS"), tr("[color=gold]SKIPS[/color]"))
#	target = target.replace(tr("SKIP"), tr("[color=gold]SKIP[/color]"))
#
#	target = target.replace(tr("MODIFICATIONS"), tr("[color=gold]MODIFICATIONS[/color]"))
#	target = target.replace(tr("MODIFICATION"), tr("[color=gold]MODIFICATION[/color]"))
#	target = target.replace(tr("MODIFIED"), tr("[color=gold]MODIFIED[/color]"))
#	target = target.replace(tr("MODIFYING"), tr("[color=gold]MODIFYING[/color]"))
#	target = target.replace(tr("MODIFY"), tr("[color=gold]MODIFY[/color]"))
#
##	target = target.replace(tr("BOOSTER"), tr("[color=gold]BOOSTER[/color]"))
##	target = target.replace(tr("BOOSTED"), tr("[color=gold]BOOSTED[/color]"))
##	target = target.replace(tr("BOOSTS"), tr("[color=gold]BOOSTS[/color]"))
##	target = target.replace(tr("BOOST"), tr("[color=gold]BOOST[/color]"))
#
#	target = target.replace(tr("DEBUFFED"), tr("[color=gold]DEBUFFED[/color]"))
#	target = target.replace(tr("DEBUFFING"), tr("[color=gold]DEBUFFING[/color]"))
#	target = target.replace(tr("DEBUFFS"), tr("[color=gold]DEBUFFS[/color]"))
#	target = target.replace(tr("DEBUFF"), tr("[color=gold]DEBUFF[/color]"))
#
#	target = target.replace(tr("BUFFED"), tr("[color=gold]BUFFED[/color]"))
#	target = target.replace(tr("BUFFING"), tr("[color=gold]BUFFING[/color]"))
#	target = target.replace(tr("BUFFS"), tr("[color=gold]BUFFS[/color]"))
#	target = target.replace(tr("BUFF"), tr("[color=gold]BUFF[/color]"))
#
#	target = target.replace(tr("PILLS"), tr("[color=gold]PILLS[/color]"))
#	target = target.replace(tr("PILL"), tr("[color=gold]PILL[/color]"))
#
#	target = target.replace(tr("COMBOS"), tr("[color=gold]COMBOS[/color]"))
#	target = target.replace(tr("COMBO"), tr("[color=gold]COMBO[/color]"))
#
#	target = target.replace(tr("TOTAL ASSETS"), tr("[color=gold]TOTAL ASSETS[/color]"))
#	target = target.replace(tr("TOTAL ASSET"), tr("[color=gold]TOTAL ASSET[/color]"))
#
#	target = target.replace(tr("DELETED"), tr("[color=firebrick]DELETED[/color]"))
#	target = target.replace(tr("DELETES"), tr("[color=firebrick]DELETES[/color]"))
#	target = target.replace(tr("DELETE"), tr("[color=firebrick]DELETE[/color]"))
#
#
#
#
#
#	target = target.replace("SHARES", tr("[color=Mediumaquamarine]SHARES[/color]"))
#	target = target.replace("SHARE", tr("[color=Mediumaquamarine]SHARE[/color]"))
#
#	target = target.replace("LEVERAGE RATIO", tr("[color=Darkorange]LEVERAGE RATIO[/color]"))
#	target = target.replace("LEVERAGE", tr("[color=Darkorange]LEVERAGE[/color]"))
#
#	target = target.replace("PRICE", tr("[color=Royalblue]PRICE[/color]"))
#
#	target = target.replace("QUEUED COMMANDS", tr("[color=gold]QUEUED COMMANDS[/color]"))
#	target = target.replace("COMMANDS", tr("[color=gold]COMMANDS[/color]"))
#	target = target.replace("COMMAND", tr("[color=gold]COMMAND[/color]"))
#
#	target = target.replace("GOLD", tr("[color=gold]GOLD[/color]"))
#	target = target.replace("(", "[color=darkgray](")
#	target = target.replace(")", ")[/color]")
#
#	target = target.replace("DISCARD PILE", tr("[color=gold]DISCARD PILE[/color]"))
#	target = target.replace("DISCARDED", tr("[color=gold]DISCARDED[/color]"))
#	target = target.replace("DISCARD", tr("[color=gold]DISCARD[/color]"))
#
#	target = target.replace("DECK", tr("[color=gold]DECK[/color]"))
#	target = target.replace("REMAINING", tr("[color=gold]REMAINING[/color]"))
#
#	target = target.replace("REROLLING", tr("[color=gold]REROLLING[/color]"))
#	target = target.replace("REROLLED", tr("[color=gold]REROLLED[/color]"))
#	target = target.replace("REROLLS", tr("[color=gold]REROLLS[/color]"))
#	target = target.replace("REROLL", tr("[color=gold]REROLL[/color]"))
#
#	target = target.replace("SHORT SELLING", tr("[color=gold]SHORT SELLING[/color]"))
#	target = target.replace("SHORT SELLS", tr("[color=gold]SHORT SELL[/color]"))
#	target = target.replace("SHORT SELL", tr("[color=gold]SHORT SELL[/color]"))
#
#	target = target.replace("STACKS", tr("[color=gold]STACKS[/color]"))
#	target = target.replace("STACK", tr("[color=gold]STACK[/color]"))
#
#	target = target.replace("SHOP", tr("[color=gold]SHOP[/color]"))
#
#	target = target.replace("CONSUMABLES", tr("[color=gold]CONSUMABLES[/color]"))
#	target = target.replace("CONSUMABLE", tr("[color=gold]CONSUMABLE[/color]"))
#
#	target = target.replace("TOKENS", tr("[color=gold]TOKENS[/color]"))
#	target = target.replace("TOKEN", tr("[color=gold]TOKEN[/color]"))
#
##	# CARD TYPES
##	target = target.replace("UNCOMMON", tr("[color=Paleturquoise][b]UNCOMMON[/b][/color]"))
##	target = target.replace("RARE", tr("[color=goldenrod][b]RARE[/b][/color]"))
##	target = target.replace("UNIQUE", tr("[color=aqua][b]UNIQUE[/b][/color]"))
##	target = target.replace("CURSED", tr("[color=Mediumorchid][b]CURSED[/b][/color]"))
#
#	target = target.replace("BULLS", tr("[color=Lime]BULLS[/color]"))
#	target = target.replace("BEARS", tr("[color=firebrick]BEARS[/color]"))
#	target = target.replace("BIRDS", tr("[color=Dodgerblue]BIRDS[/color]"))
#	target = target.replace("SYSTEMS", tr("[color=Peachpuff]SYSTEMS[/color]"))
#	target = target.replace("INVESTORS", tr("[color=Lightsalmon]INVESTORS[/color]"))
#	target = target.replace("???", "[color=Lightcyan]???[/color]")
#	target = target.replace("MONKEYS", tr("[color=chocolate]MONKEYS[/color]"))
#	target = target.replace("GLITCHES", tr("[color=magenta]GLITCHES[/color]"))
#	target = target.replace(tr("AUTHORITIES"), tr("[color=Orchid]AUTHORITIES[/color]"))
#	target = target.replace(tr("PHARMAS"), tr("[color=Mediumaquamarine]PHARMAS[/color]"))
#	target = target.replace(tr("IDEOLOGIES"), tr("[color=Lightsteelblue]IDEOLOGIES[/color]"))
#	target = target.replace(tr("TOOLS"), tr("[color=Orangered]TOOLS[/color]"))
#
#	target = target.replace("BULLISH", tr("[color=Lime]BULLISH[/color]"))
#	target = target.replace("BULL", tr("[color=Lime]BULL[/color]"))
#	target = target.replace("BEARISH", tr("[color=firebrick]BEARISH[/color]"))
#	target = target.replace("BEAR", tr("[color=firebrick]BEAR[/color]"))
#	target = target.replace("BIRD", tr("[color=Dodgerblue]BIRD[/color]"))
#	target = target.replace("SYSTEM", tr("[color=Peachpuff]SYSTEM[/color]"))
#	target = target.replace("INVESTOR", tr("[color=Lightsalmon]INVESTOR[/color]"))
#	target = target.replace("TRAP", tr("[color=Orchid]TRAP[/color]"))
#	target = target.replace("???", "[color=Lightcyan]???[/color]")
#	target = target.replace("MONKEY", tr("[color=chocolate]MONKEY[/color]"))
#	target = target.replace("GLITCH", tr("[color=magenta]GLITCH[/color]"))
#	target = target.replace(tr("AUTHORITY"), tr("[color=Orchid]AUTHORITY[/color]"))
#	target = target.replace(tr("PHARMA"), tr("[color=Mediumaquamarine]PHARMA[/color]"))
#	target = target.replace(tr("IDEOLOGY"), tr("[color=Lightsteelblue]IDEOLOGY[/color]"))
#	target = target.replace(tr("TOOL"), tr("[color=Orangered]TOOL[/color]"))
#
#
#	target = target.replace("INTERN", tr("[color=gold]INTERN[/color]"))
#	target = target.replace("SUPERVISOR", tr("[color=gold]SUPERVISOR[/color]"))
#
#	target = target.replace("TARGET", tr("[color=firebrick]TARGET[/color]"))
#	target = target.replace("BALANCE", tr("[color=green]BALANCE[/color]"))
#
#	target = target.replace("TRADING", tr("[color=gold]TRADING[/color]"))
#	target = target.replace("TRADES", tr("[color=gold]TRADES[/color]"))
#	target = target.replace("TRADE", tr("[color=gold]TRADE[/color]"))
#
#	target = target.replace("SKIPPING", tr("[color=gold]SKIPPING[/color]"))
#	target = target.replace("SKIPS", tr("[color=gold]SKIPS[/color]"))
#	target = target.replace("SKIP", tr("[color=gold]SKIP[/color]"))
#
#	target = target.replace("LOCKING", tr("[color=gold]LOCKING[/color]"))
#	target = target.replace("LOCKED", tr("[color=gold]LOCKED[/color]"))
#	target = target.replace("LOCK", tr("[color=gold]LOCK[/color]"))
#
#	target = target.replace("MODIFICATIONS", tr("[color=gold]MODIFICATIONS[/color]"))
#	target = target.replace("MODIFICATION", tr("[color=gold]MODIFICATION[/color]"))
#	target = target.replace("MODIFIED", tr("[color=gold]MODIFIED[/color]"))
#	target = target.replace("MODIFYING", tr("[color=gold]MODIFYING[/color]"))
#	target = target.replace("MODIFY", tr("[color=gold]MODIFY[/color]"))
#
#	target = target.replace("COMBOS", tr("[color=gold]COMBOS[/color]"))
#	target = target.replace("COMBO", tr("[color=gold]COMBO[/color]"))
#
#	target = target.replace("TOTAL ASSETS", tr("[color=gold]TOTAL ASSETS[/color]"))
#	target = target.replace("TOTAL ASSET", tr("[color=gold]TOTAL ASSET[/color]"))
#
#	target = target.replace("DELETED", tr("[color=firebrick]DELETED[/color]"))
#	target = target.replace("DELETES", tr("[color=firebrick]DELETES[/color]"))
#	target = target.replace("DELETE", tr("[color=firebrick]DELETE[/color]"))
#
#
#	#TAGS
##	target = target.replace("MADNESS", "[color=red]MADNESS")
##	target = target.replace("WHIPSAW", "[color=yellow]WHIPSAW")
##	target = target.replace("ONE UP+", "[color=skyblue]ONE UP+")
##	target = target.replace("REPEAT", "[color=orange]REPEAT")
##	target = target.replace("QUICK", "[color=purple]QUICK")
##	target = target.replace("PANIC", "[color=orange]PANIC")
##	target = target.replace("VOLATILE", "[color=skyblue]VOLATILE")
##
#	return target
#
#


#func format_text(target: String):
#
#	target = target.replace(tr("SHARES"), "[color=Mediumaquamarine]" + tr("SHARES") + "[/color]")
#
#	target = target.replace(tr("SHARE"), "[color=Mediumaquamarine]" + tr("SHARE") + "[/color]")
#
#	target = target.replace(tr("LEVERAGE RATIO"), "[color=Darkorange]" + tr("LEVERAGE RATIO") + "[/color]")
#	target = target.replace(tr("LEVERAGE"), "[color=Darkorange]" + tr("LEVERAGE") + "[/color]")
#
#	if TranslationServer.get_locale() != "ja":
#		target = target.replace(tr("PRICES"), "[color=Royalblue]" + tr("PRICES") + "[/color]")
#		target = target.replace(tr("PRICE"), "[color=Royalblue]" + tr("PRICE") + "[/color]")
#
#	target = target.replace(tr("QUEUED COMMANDS"), "[color=gold]" + tr("QUEUED COMMANDS") + "[/color]")
#	target = target.replace(tr("COMMANDS"), "[color=gold]" + tr("COMMANDS") + "[/color]")
#	target = target.replace(tr("COMMAND"), "[color=gold]" + tr("COMMAND") + "[/color]")
#
#
#	target = target.replace(tr("GOLD"), "[color=gold]" + tr("GOLD") + "[/color]")
#	target = target.replace(tr("("), "[color=darkgray]" + tr("("))
#	target = target.replace(tr(")"), tr(")") + "[/color]")
#
#	target = target.replace(tr("DISCARD PILE"), "[color=gold]" + tr("DISCARD PILE") + "[/color]")
#	target = target.replace(tr("DISCARDED"), "[color=gold]" + tr("DISCARDED") + "[/color]")
#	target = target.replace(tr("DISCARD"), "[color=gold]" + tr("DISCARD") + "[/color]")
#
#
#
#	target = target.replace(tr("DECK"), "[color=gold]" + tr("DECK") + "[/color]")
#
#	target = target.replace(tr("REMAINING"), "[color=gold]" + tr("REMAINING") + "[/color]")
#
#	target = target.replace(tr("REROLLING"), "[color=gold]" + tr("REROLLING") + "[/color]")
#	target = target.replace(tr("REROLLED"), "[color=gold]" + tr("REROLLED") + "[/color]")
#	target = target.replace(tr("REROLLS"), "[color=gold]" + tr("REROLLS") + "[/color]")
#	target = target.replace(tr("REROLL"), "[color=gold]" + tr("REROLL") + "[/color]")
#
#	target = target.replace(tr("SHORT SELLING"), "[color=gold]" + tr("SHORT SELLING") + "[/color]")
#	target = target.replace(tr("SHORT SELLS"), "[color=gold]" + tr("SHORT SELL") + "[/color]")
#	target = target.replace(tr("SHORT SELL"), "[color=gold]" + tr("SHORT SELL") + "[/color]")
#
#	target = target.replace(tr("STACKS"), "[color=gold]" + tr("STACKS") + "[/color]")
#	target = target.replace(tr("STACK"), "[color=gold]" + tr("STACK") + "[/color]")
#
#	target = target.replace(tr("SHOP"), "[color=gold]" + tr("SHOP") + "[/color]")
#
#	target = target.replace(tr("CONSUMABLES"), "[color=gold]" + tr("CONSUMABLES") + "[/color]")
#	target = target.replace(tr("CONSUMABLE"), "[color=gold]" + tr("CONSUMABLE") + "[/color]")
#
#	target = target.replace(tr("TOKENS"), "[color=gold]" + tr("TOKENS") + "[/color]")
#	target = target.replace(tr("TOKEN"), "[color=gold]" + tr("TOKEN") + "[/color]")
#
#
#	target = target.replace(tr("BULLS"), "[color=Lime]" + tr("BULLS") + "[/color]")
#	target = target.replace(tr("BEARS"), "[color=firebrick]" + tr("BEARS") + "[/color]")
#	target = target.replace(tr("BIRDS"), "[color=Dodgerblue]" + tr("BIRDS") + "[/color]")
#	target = target.replace(tr("DISRUPTIONS"), "[color=Indianred]" + tr("DISRUPTIONS") + "[/color]")
#	target = target.replace(tr("INVESTORS"), "[color=Lightsalmon]" + tr("INVESTORS") + "[/color]")
#	target = target.replace(tr("TRAPS"), "[color=Orchid]" + tr("TRAPS") + "[/color]")
#	target = target.replace(tr("???"), "[color=Lightcyan]" + tr("???") + "[/color]")
#	target = target.replace(tr("MONKEYS"), "[color=chocolate]" + tr("MONKEYS") + "[/color]")
#	target = target.replace(tr("GLITCHES"), "[color=magenta]" + tr("GLITCHES") + "[/color]")
#
#
#	target = target.replace(tr("BULL"), "[color=Lime]" + tr("BULL") + "[/color]")
#	target = target.replace(tr("BEAR"), "[color=firebrick]" + tr("BEAR") + "[/color]")
#	target = target.replace(tr("BIRD"), "[color=Dodgerblue]" + tr("BIRD") + "[/color]")
#	target = target.replace(tr("DISRUPTION"), "[color=Indianred]" + tr("DISRUPTION") + "[/color]")
#	target = target.replace(tr("INVESTOR"), "[color=Lightsalmon]" + tr("INVESTOR") + "[/color]")
#	target = target.replace(tr("JUNK"), "[color=Cornflowerblue]" + tr("JUNK") + "[/color]")
#	target = target.replace(tr("???"), "[color=Lightcyan]" + tr("???") + "[/color]")
#	target = target.replace(tr("MONKEY"), "[color=chocolate]" + tr("MONKEY") + "[/color]")
#	target = target.replace(tr("GLITCH"), "[color=magenta]" + tr("GLITCH") + "[/color]")
#
#
#	target = target.replace(tr("INTERN"), "[color=gold]" + tr("INTERN") + "[/color]")
#	target = target.replace(tr("SUPERVISOR"), "[color=gold]" + tr("SUPERVISOR") + "[/color]")
#
#	target = target.replace(tr("TARGETS"), "[color=firebrick]" + tr("TARGETS") + "[/color]")
#	target = target.replace(tr("TARGET"), "[color=firebrick]" + tr("TARGET") + "[/color]")
#	target = target.replace(tr("BALANCE"), "[color=green]" + tr("BALANCE") + "[/color]")
#
#
#	target = target.replace(tr("TRADING"), "[color=gold]" + tr("TRADING") + "[/color]")
#	target = target.replace(tr("TRADES"), "[color=gold]" + tr("TRADES") + "[/color]")
#	target = target.replace(tr("TRADE"), "[color=gold]" + tr("TRADE") + "[/color]")
#
#	target = target.replace(tr("SKIPPING"), "[color=gold]" + tr("SKIPPING") + "[/color]")
#	target = target.replace(tr("SKIPS"), "[color=gold]" + tr("SKIPS") + "[/color]")
#	target = target.replace(tr("SKIP"), "[color=gold]" + tr("SKIP") + "[/color]")
#
#	target = target.replace(tr("MODIFICATIONS"), "[color=gold]" + tr("MODIFICATIONS") + "[/color]")
#	target = target.replace(tr("MODIFICATION"), "[color=gold]" + tr("MODIFICATION") + "[/color]")
#	target = target.replace(tr("MODIFIED"), "[color=gold]" + tr("MODIFIED") + "[/color]")
#	target = target.replace(tr("MODIFYING"), "[color=gold]" + tr("MODIFYING") + "[/color]")
#	target = target.replace(tr("MODIFY"), "[color=gold]" + tr("MODIFY") + "[/color]")
#
#
#	target = target.replace(tr("DEBUFFED"), "[color=gold]" + tr("DEBUFFED") + "[/color]")
#	target = target.replace(tr("DEBUFFING"), "[color=gold]" + tr("DEBUFFING") + "[/color]")
#	target = target.replace(tr("DEBUFFS"), "[color=gold]" + tr("DEBUFFS") + "[/color]")
#	target = target.replace(tr("DEBUFF"), "[color=gold]" + tr("DEBUFF") + "[/color]")
#
#	target = target.replace(tr("BUFFED"), "[color=gold]" + tr("BUFFED") + "[/color]")
#	target = target.replace(tr("BUFFING"), "[color=gold]" + tr("BUFFING") + "[/color]")
#	target = target.replace(tr("BUFFS"), "[color=gold]" + tr("BUFFS") + "[/color]")
#	target = target.replace(tr("BUFF"), "[color=gold]" + tr("BUFF") + "[/color]")
#
#	target = target.replace(tr("PILLS"), "[color=gold]" + tr("PILLS") + "[/color]")
#	target = target.replace(tr("PILL"), "[color=gold]" + tr("PILL") + "[/color]")
#
#	target = target.replace(tr("COMBOS"), "[color=gold]" + tr("COMBOS") + "[/color]")
#	target = target.replace(tr("COMBO"), "[color=gold]" + tr("COMBO") + "[/color]")
#
#	target = target.replace(tr("TOTAL ASSETS"), "[color=gold]" + tr("TOTAL ASSETS") + "[/color]")
#	target = target.replace(tr("TOTAL ASSET"), "[color=gold]" + tr("TOTAL ASSET") + "[/color]")
#
#	target = target.replace(tr("DELETED"), "[color=firebrick]" + tr("DELETED") + "[/color]")
#	target = target.replace(tr("DELETES"), "[color=firebrick]" + tr("DELETES") + "[/color]")
#	target = target.replace(tr("DELETE"), "[color=firebrick]" + tr("DELETE") + "[/color]")
#
#
#
#
#
#	target = target.replace(tr("SHARES"), "[color=Mediumaquamarine]" + tr("SHARES") + "[/color]")
#	target = target.replace(tr("SHARE"), "[color=Mediumaquamarine]" + tr("SHARE") + "[/color]")
#
#	target = target.replace(tr("LEVERAGE RATIO"), "[color=Darkorange]" + tr("LEVERAGE RATIO") + "[/color]")
#	target = target.replace(tr("LEVERAGE"), "[color=Darkorange]" + tr("LEVERAGE") + "[/color]")
#
#	target = target.replace(tr("PRICE"), "[color=Royalblue]" + tr("PRICE") + "[/color]")
#
#	target = target.replace(tr("QUEUED COMMANDS"), "[color=gold]" + tr("QUEUED COMMANDS") + "[/color]")
#	target = target.replace(tr("COMMANDS"), "[color=gold]" + tr("COMMANDS") + "[/color]")
#	target = target.replace(tr("COMMAND"), "[color=gold]" + tr("COMMAND") + "[/color]")
#
#	target = target.replace(tr("GOLD"), "[color=gold]" + tr("GOLD") + "[/color]")
#	target = target.replace(tr("("), "[color=darkgray]" + tr("("))
#	target = target.replace(tr(")"), tr(")") + "[/color]")
#
#	target = target.replace(tr("DISCARD PILE"), "[color=gold]" + tr("DISCARD PILE") + "[/color]")
#	target = target.replace(tr("DISCARDED"), "[color=gold]" + tr("DISCARDED") + "[/color]")
#	target = target.replace(tr("DISCARD"), "[color=gold]" + tr("DISCARD") + "[/color]")
#
#	target = target.replace(tr("DECK"), "[color=gold]" + tr("DECK") + "[/color]")
#	target = target.replace(tr("REMAINING"), "[color=gold]" + tr("REMAINING") + "[/color]")
#
#	target = target.replace(tr("REROLLING"), "[color=gold]" + tr("REROLLING") + "[/color]")
#	target = target.replace(tr("REROLLED"), "[color=gold]" + tr("REROLLED") + "[/color]")
#	target = target.replace(tr("REROLLS"), "[color=gold]" + tr("REROLLS") + "[/color]")
#	target = target.replace(tr("REROLL"), "[color=gold]" + tr("REROLL") + "[/color]")
#
#	target = target.replace(tr("SHORT SELLING"), "[color=gold]" + tr("SHORT SELLING") + "[/color]")
#	target = target.replace(tr("SHORT SELLS"), "[color=gold]" + tr("SHORT SELL") + "[/color]")
#	target = target.replace(tr("SHORT SELL"), "[color=gold]" + tr("SHORT SELL") + "[/color]")
#
#	target = target.replace(tr("STACKS"), "[color=gold]" + tr("STACKS") + "[/color]")
#	target = target.replace(tr("STACK"), "[color=gold]" + tr("STACK") + "[/color]")
#
#	target = target.replace(tr("SHOP"), "[color=gold]" + tr("SHOP") + "[/color]")
#
#	target = target.replace(tr("CONSUMABLES"), "[color=gold]" + tr("CONSUMABLES") + "[/color]")
#	target = target.replace(tr("CONSUMABLE"), "[color=gold]" + tr("CONSUMABLE") + "[/color]")
#
#	target = target.replace(tr("TOKENS"), "[color=gold]" + tr("TOKENS") + "[/color]")
#	target = target.replace(tr("TOKEN"), "[color=gold]" + tr("TOKEN") + "[/color]")
#
#	target = target.replace(tr("BULLS"), "[color=Lime]" + tr("BULLS") + "[/color]")
#	target = target.replace(tr("BEARS"), "[color=firebrick]" + tr("BEARS") + "[/color]")
#	target = target.replace(tr("BIRDS"), "[color=Dodgerblue]" + tr("BIRDS") + "[/color]")
#	target = target.replace(tr("SYSTEMS"), "[color=Peachpuff]" + tr("SYSTEMS") + "[/color]")
#	target = target.replace(tr("INVESTORS"), "[color=Lightsalmon]" + tr("INVESTORS") + "[/color]")
#	target = target.replace(tr("TRAPS"), "[color=Orchid]" + tr("TRAPS") + "[/color]")
#	target = target.replace(tr("???"), "[color=Lightcyan]" + tr("???") + "[/color]")
#	target = target.replace(tr("MONKEYS"), "[color=chocolate]" + tr("MONKEYS") + "[/color]")
#	target = target.replace(tr("GLITCHES"), "[color=magenta]" + tr("GLITCHES") + "[/color]")
#	target = target.replace(tr("AUTHORITIES"), "[color=Orchid]" + tr("AUTHORITIES") + "[/color]")
#	target = target.replace(tr("PHARMAS"), "[color=Mediumaquamarine]" + tr("PHARMAS") + "[/color]")
#	target = target.replace(tr("IDEOLOGIES"), "[color=Lightsteelblue]" + tr("IDEOLOGIES") + "[/color]")
#	target = target.replace(tr("TOOLS"), "[color=Orangered]" + tr("TOOLS") + "[/color]")
#
#	target = target.replace(tr("BULLISH"), "[color=Lime]" + tr("BULLISH") + "[/color]")
#	target = target.replace(tr("BULL"), "[color=Lime]" + tr("BULL") + "[/color]")
#	target = target.replace(tr("BEARISH"), "[color=firebrick]" + tr("BEARISH") + "[/color]")
#	target = target.replace(tr("BEAR"), "[color=firebrick]" + tr("BEAR") + "[/color]")
#	target = target.replace(tr("BIRD"), "[color=Dodgerblue]" + tr("BIRD") + "[/color]")
#	target = target.replace(tr("SYSTEM"), "[color=Peachpuff]" + tr("SYSTEM") + "[/color]")
#	target = target.replace(tr("INVESTOR"), "[color=Lightsalmon]" + tr("INVESTOR") + "[/color]")
#	target = target.replace(tr("TRAP"), "[color=Orchid]" + tr("TRAP") + "[/color]")
#	target = target.replace(tr("???"), "[color=Lightcyan]" + tr("???") + "[/color]")
#	target = target.replace(tr("MONKEY"), "[color=chocolate]" + tr("MONKEY") + "[/color]")
#	target = target.replace(tr("GLITCH"), "[color=magenta]" + tr("GLITCH") + "[/color]")
#	target = target.replace(tr("AUTHORITY"), "[color=Orchid]" + tr("AUTHORITY") + "[/color]")
#	target = target.replace(tr("PHARMA"), "[color=Mediumaquamarine]" + tr("PHARMA") + "[/color]")
#	target = target.replace(tr("IDEOLOGY"), "[color=Lightsteelblue]" + tr("IDEOLOGY") + "[/color]")
#	target = target.replace(tr("TOOL"), "[color=Orangered]" + tr("TOOL") + "[/color]")
#
#
#	target = target.replace(tr("INTERN"), "[color=gold]" + tr("INTERN") + "[/color]")
#	target = target.replace(tr("SUPERVISOR"), "[color=gold]" + tr("SUPERVISOR") + "[/color]")
#
#	target = target.replace(tr("TARGET"), "[color=firebrick]" + tr("TARGET") + "[/color]")
#	target = target.replace(tr("BALANCE"), "[color=green]" + tr("BALANCE") + "[/color]")
#
#	target = target.replace(tr("TRADING"), "[color=gold]" + tr("TRADING") + "[/color]")
#	target = target.replace(tr("TRADES"), "[color=gold]" + tr("TRADES") + "[/color]")
#	target = target.replace(tr("TRADE"), "[color=gold]" + tr("TRADE") + "[/color]")
#
#	target = target.replace(tr("SKIPPING"), "[color=gold]" + tr("SKIPPING") + "[/color]")
#	target = target.replace(tr("SKIPS"), "[color=gold]" + tr("SKIPS") + "[/color]")
#	target = target.replace(tr("SKIP"), "[color=gold]" + tr("SKIP") + "[/color]")
#
#	target = target.replace(tr("LOCKING"), "[color=gold]" + tr("LOCKING") + "[/color]")
#	target = target.replace(tr("LOCKED"), "[color=gold]" + tr("LOCKED") + "[/color]")
#	target = target.replace(tr("LOCK"), "[color=gold]" + tr("LOCK") + "[/color]")
#
#	target = target.replace(tr("MODIFICATIONS"), "[color=gold]" + tr("MODIFICATIONS") + "[/color]")
#	target = target.replace(tr("MODIFICATION"), "[color=gold]" + tr("MODIFICATION") + "[/color]")
#	target = target.replace(tr("MODIFIED"), "[color=gold]" + tr("MODIFIED") + "[/color]")
#	target = target.replace(tr("MODIFYING"), "[color=gold]" + tr("MODIFYING") + "[/color]")
#	target = target.replace(tr("MODIFY"), "[color=gold]" + tr("MODIFY") + "[/color]")
#
#	target = target.replace(tr("COMBOS"), "[color=gold]" + tr("COMBOS") + "[/color]")
#	target = target.replace(tr("COMBO"), "[color=gold]" + tr("COMBO") + "[/color]")
#
#	target = target.replace(tr("TOTAL ASSETS"), "[color=gold]" + tr("TOTAL ASSETS") + "[/color]")
#	target = target.replace(tr("TOTAL ASSET"), "[color=gold]" + tr("TOTAL ASSET") + "[/color]")
#
#	target = target.replace(tr("DELETED"), "[color=firebrick]" + tr("DELETED") + "[/color]")
#	target = target.replace(tr("DELETES"), "[color=firebrick]" + tr("DELETES") + "[/color]")
#	target = target.replace(tr("DELETE"), "[color=firebrick]" + tr("DELETE") + "[/color]")
#
#
#	return target


func format_text(target: String):
	# Finance & Core Stats
	target = target.replace(tr("SHARES"), "[color=Mediumaquamarine]" + tr("SHARES") + "[/color]")
	target = target.replace(tr("SHARE"), "[color=Mediumaquamarine]" + tr("SHARE") + "[/color]")
	
	target = target.replace(tr("LEVERAGE RATIO"), "[color=Darkorange]" + tr("LEVERAGE RATIO") + "[/color]")
	target = target.replace(tr("LEVERAGE"), "[color=Darkorange]" + tr("LEVERAGE") + "[/color]")
	
	if TranslationServer.get_locale() != "ja":
		target = target.replace(tr("PRICES"), "[color=Royalblue]" + tr("PRICES") + "[/color]")
		target = target.replace(tr("PRICE"), "[color=Royalblue]" + tr("PRICE") + "[/color]")
	
	target = target.replace(tr("BALANCE"), "[color=green]" + tr("BALANCE") + "[/color]")
	target = target.replace(tr("TOTAL ASSETS"), "[color=gold]" + tr("TOTAL ASSETS") + "[/color]")
	target = target.replace(tr("TOTAL ASSET"), "[color=gold]" + tr("TOTAL ASSET") + "[/color]")

	# Deck & Card Mechanics
	target = target.replace(tr("QUEUED COMMANDS"), "[color=gold]" + tr("QUEUED COMMANDS") + "[/color]")
	target = target.replace(tr("COMMANDS"), "[color=gold]" + tr("COMMANDS") + "[/color]")
	target = target.replace(tr("COMMAND"), "[color=gold]" + tr("COMMAND") + "[/color]")
	
	target = target.replace(tr("DISCARD PILE"), "[color=gold]" + tr("DISCARD PILE") + "[/color]")
	target = target.replace(tr("DISCARDED"), "[color=gold]" + tr("DISCARDED") + "[/color]")
	target = target.replace(tr("DISCARD"), "[color=gold]" + tr("DISCARD") + "[/color]")
	
	target = target.replace(tr("DECK"), "[color=gold]" + tr("DECK") + "[/color]")
	target = target.replace(tr("REMAINING"), "[color=gold]" + tr("REMAINING") + "[/color]")
	target = target.replace(tr("STACKS"), "[color=gold]" + tr("STACKS") + "[/color]")
	target = target.replace(tr("STACK"), "[color=gold]" + tr("STACK") + "[/color]")
	target = target.replace(tr("COMBOS"), "[color=gold]" + tr("COMBOS") + "[/color]")
	target = target.replace(tr("COMBO"), "[color=gold]" + tr("COMBO") + "[/color]")

	# Actions & Status
	target = target.replace(tr("REROLLING"), "[color=gold]" + tr("REROLLING") + "[/color]")
	target = target.replace(tr("REROLLED"), "[color=gold]" + tr("REROLLED") + "[/color]")
	target = target.replace(tr("REROLLS"), "[color=gold]" + tr("REROLLS") + "[/color]")
	target = target.replace(tr("REROLL"), "[color=gold]" + tr("REROLL") + "[/color]")
	
	target = target.replace(tr("SHORT SELLING"), "[color=gold]" + tr("SHORT SELLING") + "[/color]")
	target = target.replace(tr("SHORT SELLS"), "[color=gold]" + tr("SHORT SELLS") + "[/color]")
	target = target.replace(tr("SHORT SELL"), "[color=gold]" + tr("SHORT SELL") + "[/color]")
	
	target = target.replace(tr("TRADING"), "[color=gold]" + tr("TRADING") + "[/color]")
	target = target.replace(tr("TRADES"), "[color=gold]" + tr("TRADES") + "[/color]")
	target = target.replace(tr("TRADE"), "[color=gold]" + tr("TRADE") + "[/color]")
	
	target = target.replace(tr("SKIPPING"), "[color=gold]" + tr("SKIPPING") + "[/color]")
	target = target.replace(tr("SKIPS"), "[color=gold]" + tr("SKIPS") + "[/color]")
	target = target.replace(tr("SKIP"), "[color=gold]" + tr("SKIP") + "[/color]")

	target = target.replace(tr("LOCKING"), "[color=gold]" + tr("LOCKING") + "[/color]")
	target = target.replace(tr("LOCKED"), "[color=gold]" + tr("LOCKED") + "[/color]")
	target = target.replace(tr("LOCK"), "[color=gold]" + tr("LOCK") + "[/color]")

	target = target.replace(tr("DELETED"), "[color=firebrick]" + tr("DELETED") + "[/color]")
	target = target.replace(tr("DELETES"), "[color=firebrick]" + tr("DELETES") + "[/color]")
	target = target.replace(tr("DELETE"), "[color=firebrick]" + tr("DELETE") + "[/color]")
	
	# Modification & Buffs
	target = target.replace(tr("MODIFICATIONS"), "[color=gold]" + tr("MODIFICATIONS") + "[/color]")
	target = target.replace(tr("MODIFICATION"), "[color=gold]" + tr("MODIFICATION") + "[/color]")
	target = target.replace(tr("MODIFIED"), "[color=gold]" + tr("MODIFIED") + "[/color]")
	target = target.replace(tr("MODIFYING"), "[color=gold]" + tr("MODIFYING") + "[/color]")
	target = target.replace(tr("MODIFY"), "[color=gold]" + tr("MODIFY") + "[/color]")

	target = target.replace(tr("DEBUFFED"), "[color=gold]" + tr("DEBUFFED") + "[/color]")
	target = target.replace(tr("DEBUFFING"), "[color=gold]" + tr("DEBUFFING") + "[/color]")
	target = target.replace(tr("DEBUFFS"), "[color=gold]" + tr("DEBUFFS") + "[/color]")
	target = target.replace(tr("DEBUFF"), "[color=gold]" + tr("DEBUFF") + "[/color]")
	
	target = target.replace(tr("BUFFED"), "[color=gold]" + tr("BUFFED") + "[/color]")
	target = target.replace(tr("BUFFING"), "[color=gold]" + tr("BUFFING") + "[/color]")
	target = target.replace(tr("BUFFS"), "[color=gold]" + tr("BUFFS") + "[/color]")
	target = target.replace(tr("BUFF"), "[color=gold]" + tr("BUFF") + "[/color]")

	# Entity Types
	target = target.replace(tr("BULLISH"), "[color=Lime]" + tr("BULLISH") + "[/color]")
	target = target.replace(tr("BULLS"), "[color=Lime]" + tr("BULLS") + "[/color]")
	target = target.replace(tr("BULL"), "[color=Lime]" + tr("BULL") + "[/color]")
	
	target = target.replace(tr("BEARISH"), "[color=firebrick]" + tr("BEARISH") + "[/color]")
	target = target.replace(tr("BEARS"), "[color=firebrick]" + tr("BEARS") + "[/color]")
	target = target.replace(tr("BEAR"), "[color=firebrick]" + tr("BEAR") + "[/color]")
	
	target = target.replace(tr("BIRDS"), "[color=Dodgerblue]" + tr("BIRDS") + "[/color]")
	target = target.replace(tr("BIRD"), "[color=Dodgerblue]" + tr("BIRD") + "[/color]")
	
	target = target.replace(tr("SYSTEMS"), "[color=Peachpuff]" + tr("SYSTEMS") + "[/color]")
	target = target.replace(tr("SYSTEM"), "[color=Peachpuff]" + tr("SYSTEM") + "[/color]")
	
	target = target.replace(tr("INVESTORS"), "[color=Lightsalmon]" + tr("INVESTORS") + "[/color]")
	target = target.replace(tr("INVESTOR"), "[color=Lightsalmon]" + tr("INVESTOR") + "[/color]")
	
	target = target.replace(tr("PHARMAS"), "[color=Mediumaquamarine]" + tr("PHARMAS") + "[/color]")
	target = target.replace(tr("PHARMA"), "[color=Mediumaquamarine]" + tr("PHARMA") + "[/color]")
	
	target = target.replace(tr("IDEOLOGIES"), "[color=Lightsteelblue]" + tr("IDEOLOGIES") + "[/color]")
	target = target.replace(tr("IDEOLOGY"), "[color=Lightsteelblue]" + tr("IDEOLOGY") + "[/color]")
	
	target = target.replace(tr("TOOLS"), "[color=Orangered]" + tr("TOOLS") + "[/color]")
	target = target.replace(tr("TOOL"), "[color=Orangered]" + tr("TOOL") + "[/color]")
	
	target = target.replace(tr("MONKEYS"), "[color=chocolate]" + tr("MONKEYS") + "[/color]")
	target = target.replace(tr("MONKEY"), "[color=chocolate]" + tr("MONKEY") + "[/color]")
	
	target = target.replace(tr("GLITCHES"), "[color=magenta]" + tr("GLITCHES") + "[/color]")
	target = target.replace(tr("GLITCH"), "[color=magenta]" + tr("GLITCH") + "[/color]")
	
	target = target.replace(tr("AUTHORITIES"), "[color=Orchid]" + tr("AUTHORITIES") + "[/color]")
	target = target.replace(tr("AUTHORITY"), "[color=Orchid]" + tr("AUTHORITY") + "[/color]")
	
	target = target.replace(tr("TRAPS"), "[color=Orchid]" + tr("TRAPS") + "[/color]")
	target = target.replace(tr("TRAP"), "[color=Orchid]" + tr("TRAP") + "[/color]")

	target = target.replace(tr("DISRUPTIONS"), "[color=Indianred]" + tr("DISRUPTIONS") + "[/color]")
	target = target.replace(tr("???"), "[color=Lightcyan]" + tr("???") + "[/color]")
	
	# Items & Roles
	target = target.replace(tr("SHOP"), "[color=gold]" + tr("SHOP") + "[/color]")
	target = target.replace(tr("CONSUMABLES"), "[color=gold]" + tr("CONSUMABLES") + "[/color]")
	target = target.replace(tr("CONSUMABLE"), "[color=gold]" + tr("CONSUMABLE") + "[/color]")
	target = target.replace(tr("TOKENS"), "[color=gold]" + tr("TOKENS") + "[/color]")
	target = target.replace(tr("TOKEN"), "[color=gold]" + tr("TOKEN") + "[/color]")
	target = target.replace(tr("PILLS"), "[color=gold]" + tr("PILLS") + "[/color]")
	target = target.replace(tr("PILL"), "[color=gold]" + tr("PILL") + "[/color]")
	target = target.replace(tr("INTERN"), "[color=gold]" + tr("INTERN") + "[/color]")
	target = target.replace(tr("SUPERVISOR"), "[color=gold]" + tr("SUPERVISOR") + "[/color]")
	
	target = target.replace(tr("TARGETS"), "[color=firebrick]" + tr("TARGETS") + "[/color]")
	target = target.replace(tr("TARGET"), "[color=firebrick]" + tr("TARGET") + "[/color]")
	
	# Punctuation
	target = target.replace(("("), "[color=darkgray](")
	target = target.replace((")"), ")[/color]")
	target = target.replace(("（"), "[color=darkgray]（")
	target = target.replace(("）"), "）[/color]")
	
	target = target.replace(("PERMENENTLY"), "PERMANENTLY")
	
	return target

func _on_preview_hover_button_toggled(button_pressed):
	if button_pressed == true:
		if portrait_id != 11:
			_on_preview_hover_button_mouse_entered()
		else:
			open_customize_deck()
		
	else:
		_on_preview_hover_button_mouse_exited()

@onready var preview_blocker = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/PreviewBlocker

@onready var preview_frame = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/PreviewFrameCont/PreviewFrame



func _on_close_preview_button_pressed():
	_on_preview_hover_button_mouse_exited()
	
	
	
@onready var cant_click_audio = $Audio/CantClickAudio

@onready var cus_all_pool_button = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/CusAllPools/CusAllPoolButton
@onready var cus_short_button = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/CusShortEnabled/CusShortButton
@onready var cus_can_skip_button_button = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/CusCanSkipCardSel/CusCanSkipButtonButton
@onready var cus_stacking_balance_button = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/CusStackingBalance/CusStackingBalanceButton
@onready var cus_fluid_target_button = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/CusFluidTarget/CusFluidTargetButton
@onready var cus_deduct_balance_button = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/CusDeductBalance/CusDeductBalanceButton
@onready var target_early_slider_button_plus = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/TargetModiEarly/TargetEarlySlider/TargetEarlySliderButtonPlus
@onready var target_early_slider_button_minus = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/TargetModiEarly/TargetEarlySlider/TargetEarlySliderButtonMinus
@onready var target_modi_button_plus = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/TargetModiBase/TargetModiSlider/TargetModiButtonPlus
@onready var target_modi_button_minus = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/TargetModiBase/TargetModiSlider/TargetModiButtonMinus

func _on_preview_hover_button_pressed():
	if confirm_load.disabled == false:
		if portrait_id != 11:
			_on_preview_hover_button_mouse_entered()
		else:
			open_customize_deck()
		
		
		
		if is_controller == true:
			if portrait_id != 11:
				if char_cards_container.get_child(1) is temp_skill:
					char_cards_container.get_child(1).grab_focus()
			else:
				custom_add_cards_button.grab_focus()
				
				cus_all_pool_button.focus_mode = 2
				cus_short_button.focus_mode = 2
				cus_can_skip_button_button.focus_mode = 2
				cus_stacking_balance_button.focus_mode = 2
				cus_fluid_target_button.focus_mode = 2
				cus_deduct_balance_button.focus_mode = 2
				target_early_slider_button_plus.focus_mode = 2
				target_early_slider_button_minus.focus_mode = 2
				target_modi_button_plus.focus_mode = 2
				target_modi_button_minus.focus_mode = 2

				
		
		tutorial_toggle_button.focus_mode = 0
		preview_hover_button.focus_mode = 0
		
		confirm_close.focus_mode = 0
		confirm_back.focus_mode = 0
		
		confirm_load.focus_mode = 0
		confirm_delete.focus_mode = 0
		
		achievement_confirm_button.focus_mode = 0
	
	else:
		cant_click_audio.play()

func _on_preview_blocker_pressed():
	_on_preview_hover_button_mouse_exited()





####COLLECTIONS


func _on_collection_button_pressed():
	collection_progress()
	
	collections.visible = true
	collections_categories.visible = true
	
	
	hide_main_buttons()
	
	if is_controller == true:
		collection_cards_button.grab_focus()
		
func _on_collections_coverer_pressed():
	if is_customizing == false:
		close_down_collections()
		show_main_buttons()
	else:
		
		collections.z_index = 0
		collections.top_level = false
		collections.visible = false
		collections_cards_menu.visible = false
		collections_perks_menu.visible = false
		collections_pills_menu.visible = false
		
		for x in collection_cards_container.get_children():
			if x != collection_card_display_0:
				x.queue_free()
				
		
		for x in collection_perks_container.get_children():
			if x != collection_perk_display_0:
				x.queue_free()
				
		
		for x in collection_pills_container.get_children():
			if x != collection_pill_display_0:
				x.queue_free()
		
		for x in collection_pills_container_2.get_children():
			if x != collection_pill_display_0:
				x.queue_free()
		
		if is_controller == true:
			custom_add_cards_button.grab_focus()
		
func close_down_collections():
	collections.z_index = 0
	collections.top_level = false
	collections.visible = false
	collections_cards_menu.visible = false
	collections_perks_menu.visible = false
	collections_pills_menu.visible = false
	
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	
	for x in collection_perks_container.get_children():
		if x != collection_perk_display_0:
			x.queue_free()
			
	
	for x in collection_pills_container.get_children():
		if x != collection_pill_display_0:
			x.queue_free()
	
	for x in collection_pills_container_2.get_children():
		if x != collection_pill_display_0:
			x.queue_free()
			
	show_main_buttons()	

func _on_collection_cards_close_pressed():
	if is_customizing == false:
		close_down_collections()
		show_main_buttons()
	else:
		collections.z_index = 0
		collections.top_level = false
		collections.visible = false
		collections_cards_menu.visible = false
		collections_perks_menu.visible = false
		collections_pills_menu.visible = false
		
		for x in collection_cards_container.get_children():
			if x != collection_card_display_0:
				x.queue_free()
				
		
		for x in collection_perks_container.get_children():
			if x != collection_perk_display_0:
				x.queue_free()
				
		
		for x in collection_pills_container.get_children():
			if x != collection_pill_display_0:
				x.queue_free()
		
		for x in collection_pills_container_2.get_children():
			if x != collection_pill_display_0:
				x.queue_free()


func _on_collection_cards_back_pressed():
	close_down_collections()
	_on_collection_button_pressed()


func _on_collection_perks_back_pressed():
	close_down_collections()
	_on_collection_button_pressed()

func _on_collection_perks_close_pressed():
	if is_customizing == false:
		close_down_collections()
		show_main_buttons()
	else:
		
		collections.z_index = 0
		collections.top_level = false
		collections.visible = false
		collections_cards_menu.visible = false
		collections_perks_menu.visible = false
		collections_pills_menu.visible = false
		
		for x in collection_cards_container.get_children():
			if x != collection_card_display_0:
				x.queue_free()
				
		
		for x in collection_perks_container.get_children():
			if x != collection_perk_display_0:
				x.queue_free()
				
		
		for x in collection_pills_container.get_children():
			if x != collection_pill_display_0:
				x.queue_free()
		
		for x in collection_pills_container_2.get_children():
			if x != collection_pill_display_0:
				x.queue_free()
			
		if is_controller == true:
			custom_add_cards_button.grab_focus()


@onready var collections = $Collections

@onready var collections_categories = $Collections/CollectionsCategories
@onready var collection_perks_container = $Collections/CollectionsPerksMenu/CollectionPerksPreview/CollectionPerksPreviewPanel/ScrollContainer/CollectionPerksContainer



#COLLECTION CARDS

@onready var collections_cards_menu = $Collections/CollectionsCardsMenu
@onready var collection_cards_container = $Collections/CollectionsCardsMenu/CollectionCardsPreview/CollectionCardsPreviewPanel/CollectionCardsContainer

func _on_collection_cards_button_pressed():
	collection_cards_back.visible = true
	collections_categories.visible = false
	collections_cards_menu.visible = true
	
	collections_cards_menu.position = Vector2(538,322)
	type_bullbear_button.button_pressed = true
	_on_type_bullbear_button_pressed()
	
	if is_controller == true:
		if collection_cards_container.get_child(1) is temp_skill:
			collection_cards_container.get_child(1).grab_focus()
			
	#setup_card_collection_view(ItemDic.bullbear_pool)
	

@onready var collection_card_display_0 = $Collections/CollectionsCardsMenu/CollectionCardsPreview/CollectionCardsPreviewPanel/CollectionCardsContainer/CollectionCardDisplay0


func setup_card_collection_view(card_list : Array[int]):
	if card_list.size() > 0:
		for x in card_list:
			
			var new = collection_card_display_0.duplicate()
			collection_card_display_0.add_sibling(new)
			
			new.visible = true
			
			if is_customizing == true:
				new.custom_gallery_mode = true
			
			var target : TextureRect = new.get_child(0)
			#var keys : Array = parsed_save["full_deck"].keys()
			
			#CHECK IF IS UNLOCKED
			
			
			var global_save_data = global_save.new()
			
			if FileAccess.file_exists("user://savegame0.save") == true:
				var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
				
				var parsed_save = JSON.parse_string(save_file.get_as_text())
				
				save_file.close()
			
				
				print("12/22 SEEN ", parsed_save["seen_cards"])
				
				var seen_list : Array[int]
				
				for y in parsed_save["seen_cards"]:
					seen_list += [int(y)]
				
				if seen_list.has(int(x)):
					new.myindex = x

				else:
					new.myindex = 999
				
				target.texture = ItemDic.norm_items[str(new.myindex)]["thumbnail"]

		




#COLLECTION PERKS/CURSES/EVENTS


@onready var collections_perks_menu = $Collections/CollectionsPerksMenu


#4 ui elements to color shift
@onready var collection_perk_bg = $Collections/CollectionsPerksMenu/bg/CollectionPerkBg
@onready var collection_perk_title_frame = $Collections/CollectionsPerksMenu/CollectionCardsTopBar/Control/CollectionPerkTitleFrame
@onready var collection_perks_preview_panel = $Collections/CollectionsPerksMenu/CollectionPerksPreview/CollectionPerksPreviewPanel
@onready var collection_perk_title_text = $Collections/CollectionsPerksMenu/CollectionCardsTopBar/CollectionPerkTitleText


func _on_collection_perks_button_pressed():
	collection_perks_back.visible = false
	collections_categories.visible = false
	collections_perks_menu.visible = true
	
	collections_perks_menu.position = Vector2(556,327)
	collection_perk_bg.self_modulate = Color.html("712700")
	collection_perk_title_frame.self_modulate = Color.html("ffa27d82")
	collection_perks_preview_panel.self_modulate = Color.html("270800")
	
	collection_perk_title_text.add_theme_color_override("default_color", Color.html("2f0b00"))
	collection_perk_title_text.text = "PERKS"
	
	var total_pool : Array[int]
	
	for x in PassiveDic.legendary_pool:
		total_pool += [int(x)]
	
	for x in PassiveDic.rare_pool:
		total_pool += [int(x)]
		
	for x in PassiveDic.norm_pool:
		total_pool += [int(x)]
	
	setup_perk_collection_view(total_pool)
	
	if is_controller == true:
		if collection_perks_container.get_child(1) is temp_perk:
			collection_perks_container.get_child(1).grab_focus()
			
func _on_collection_events_button_pressed():
	collections_categories.visible = false
	collections_perks_menu.visible = true
	collections_perks_menu.position = Vector2(556,327)
	
	collection_perk_bg.self_modulate = Color.html("560202")
	collection_perk_title_frame.self_modulate = Color.html("fe6454")
	collection_perks_preview_panel.self_modulate = Color.html("280101")
	
	collection_perk_title_text.add_theme_color_override("default_color", Color.html("490100"))
	collection_perk_title_text.text = "EVENTS"
	
	var total_pool : Array[int]
	
	for x in PassiveDic.all_event_pool:
		total_pool += [int(x)]
		
	setup_perk_collection_view(total_pool)
	
	if is_controller == true:
		if collection_perks_container.get_child(1) is temp_perk:
			collection_perks_container.get_child(1).grab_focus()
			
			

func _on_collection_cursed_button_pressed():
	collections_categories.visible = false
	collections_perks_menu.visible = true
	collections_perks_menu.position = Vector2(556,327)
	
	collection_perk_bg.self_modulate = Color.html("3e03ff")
	collection_perk_title_frame.self_modulate = Color.html("786bff")
	collection_perks_preview_panel.self_modulate = Color.html("0a001e")
	
	collection_perk_title_text.add_theme_color_override("default_color", Color.html("2400a2"))
	collection_perk_title_text.text = "CURSED PERKS"

	
	var total_pool : Array[int]
	
	for x in PassiveDic.cursed_pool:
		total_pool += [int(x)]
		
	setup_perk_collection_view(total_pool)
	
	if is_controller == true:
		if collection_perks_container.get_child(1) is temp_perk:
			collection_perks_container.get_child(1).grab_focus()
			
			

@onready var collection_perk_display_0 = $Collections/CollectionsPerksMenu/CollectionPerksPreview/CollectionPerksPreviewPanel/ScrollContainer/CollectionPerksContainer/CollectionPerkDisplay0


func setup_perk_collection_view(perk_list : Array[int]):
	
	for x in perk_list:
		var new = collection_perk_display_0.duplicate()
		collection_perk_display_0.add_sibling(new)
		new.visible = true
		
		var target : TextureRect = new.get_child(0)
		
		
				
		#CHECK IF IS UNLOCKED
		
		var global_save_data = global_save.new()
		
		if FileAccess.file_exists("user://savegame0.save") == true:
			var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
			
			var parsed_save = JSON.parse_string(save_file.get_as_text())
			
			save_file.close()
		
			
			print("12/22 SEEN ", parsed_save["seen_perks"])
			
			var seen_list : Array[int]
			
			for y in parsed_save["seen_perks"]:
				seen_list += [int(y)]
			
			if seen_list.has(int(x)):
				new.myindex = x

			else:
				new.myindex = 999
				
			if is_customizing == true:
				new.custom_gallery_mode = true
			
		target.texture = PassiveDic.norm_items[str(new.myindex)]["thumbnail"]



@onready var collections_pills_menu = $Collections/CollectionsPillsMenu

@onready var scroll_pills_container_1 = $Collections/CollectionsPillsMenu/CollectionPerksPreview/CollectionPerksPreviewPanel/ScrollPillsContainer1
@onready var collection_pill_display_0 = $Collections/CollectionsPillsMenu/CollectionPerksPreview/CollectionPerksPreviewPanel/ScrollPillsContainer1/CollectionPillsContainer/CollectionPillDisplay0

@onready var collection_pills_container = $Collections/CollectionsPillsMenu/CollectionPerksPreview/CollectionPerksPreviewPanel/ScrollPillsContainer1/CollectionPillsContainer
@onready var collection_pills_container_2 = $Collections/CollectionsPillsMenu/CollectionPerksPreview/CollectionPerksPreviewPanel/ScrollContainer2/CollectionPillsContainer2

func setup_pill_collection_view(pill_list : Array[int]):
	
	for x in pill_list:
		var new = collection_pill_display_0.duplicate()
		
		#if collection_pills_container.get_child_count() < 7:
		collection_pill_display_0.add_sibling(new)
	
		#else:
		#	collection_pills_container_2.add_child(new)
		
		new.visible = true
		
		var target : TextureRect = new.get_child(0)
		
		#CHECK IF IS UNLOCKED
		
		var global_save_data = global_save.new()
		
		if FileAccess.file_exists("user://savegame0.save") == true:
			var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
			
			var parsed_save = JSON.parse_string(save_file.get_as_text())
			
			save_file.close()
		
			
			print("12/22 SEEN ", parsed_save["seen_pills"])
			
			var seen_list : Array[int]
			
			for y in parsed_save["seen_pills"]:
				seen_list += [int(y)]
			
			if seen_list.has(int(x)):
				new.myindex = x

			else:
				new.myindex = 999
				
				
		target.texture = PillsDic.norm_items[str(new.myindex)]["thumbnail"]




@onready var collection_cards_button = $Collections/CollectionsCategories/SimplePopUpBox/HBoxContainer/CollectionCardsButton
@onready var collection_perks_button = $Collections/CollectionsCategories/SimplePopUpBox/HBoxContainer/CollectionPerksButton
@onready var collection_events_button = $Collections/CollectionsCategories/SimplePopUpBox/HBoxContainer/CollectionEventsButton
@onready var collection_cursed_button = $Collections/CollectionsCategories/SimplePopUpBox/HBoxContainer/CollectionCursedButton
@onready var collection_pills_button = $Collections/CollectionsCategories/SimplePopUpBox/HBoxContainer/CollectionPillsButton



func collection_progress():
	var global_save_data = global_save.new()
			
	if FileAccess.file_exists("user://savegame0.save") == true:
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
		
		var parsed_save = JSON.parse_string(save_file.get_as_text())
		
		save_file.close()
	
		
		
		
		#CARDS
		
		var all_cards : Array[int]
		var total_cards : int = 0
		var unlocked_cards : int = 0
		
		for x in ItemDic.bullbear_pool:
			all_cards += [int(x)]
		for x in ItemDic.investor_pool:
			all_cards += [int(x)]
		for x in ItemDic.system_pool:
			all_cards += [int(x)]
		for x in ItemDic.monkey_pool:
			all_cards += [int(x)]
		for x in ItemDic.bird_pool:
			all_cards += [int(x)]
		for x in ItemDic.junk_pool:
			all_cards += [int(x)]
		for x in ItemDic.pharma_pool:
			all_cards += [int(x)]
		for x in ItemDic.ideology_pool:
			all_cards += [int(x)]
		for x in ItemDic.tool_pool:
			all_cards += [int(x)]
		for x in ItemDic.authority_pool:
			all_cards += [int(x)]
		for x in ItemDic.glitch_pool:
			all_cards += [int(x)]
		
		
		
		
		
		for x in all_cards:
			print("12/22 SEEN ", parsed_save["seen_cards"])
			
			var seen_list : Array[int]
			
			for y in parsed_save["seen_cards"]:
				seen_list += [int(y)]
			
			if seen_list.has(int(x)):
				unlocked_cards += 1
			
			total_cards += 1
		
		collection_cards_button.text = tr("CARDS\n\n(") + str(unlocked_cards) + "/" + str(total_cards) + ")"
		
		
		
		#PERKS
		
		var all_perks : Array[int]
		var total_perks : int = 0
		var unlocked_perks : int = 0
		
		for x in PassiveDic.norm_pool:
			all_perks += [int(x)]
		for x in PassiveDic.rare_pool:
			all_perks += [int(x)]
		for x in PassiveDic.legendary_pool:
			all_perks += [int(x)]
		
		
		for x in all_perks:

			var seen_list : Array[int]
			
			for y in parsed_save["seen_perks"]:
				seen_list += [int(y)]
			
			if seen_list.has(int(x)):
				unlocked_perks += 1
			
			total_perks += 1
		
		collection_perks_button.text = tr("PERKS\n\n(") + str(unlocked_perks) + "/" + str(total_perks) + ")"
		
		
		#EVENTS
		
		var all_events : Array[int]
		var total_events : int = 0
		var unlocked_events : int = 0
		
		for x in PassiveDic.event_pool:
			all_events += [int(x)]
		
		
		for x in all_events:

			var seen_list : Array[int]
			
			for y in parsed_save["seen_perks"]:
				seen_list += [int(y)]
			
			if seen_list.has(int(x)):
				unlocked_events += 1
			
			total_events += 1
		
		collection_events_button.text = tr("EVENTS\n\n(") + str(unlocked_events) + "/" + str(total_events) + ")"
		
		
	
		#CURSED
		
		var all_curse : Array[int]
		var total_curse : int = 0
		var unlocked_curse : int = 0
		
		for x in PassiveDic.cursed_pool:
			all_curse += [int(x)]
		
		
		for x in all_curse:

			var seen_list : Array[int]
			
			for y in parsed_save["seen_perks"]:
				seen_list += [int(y)]
			
			if seen_list.has(int(x)):
				unlocked_curse += 1
			
			total_curse += 1
		
		collection_cursed_button.text = tr("CURSED\nPERKS\n\n(") + str(unlocked_curse) + "/" + str(total_curse) + ")"

	
	
	
	#PILLS
		
		var all_pills : Array[int]
		var total_pills : int = 0
		var unlocked_pills : int = 0
		
		for x in PillsDic.rare_pill_pool:
			all_pills += [int(x)]
		for x in PillsDic.uncommon_pill_pool:
			all_pills += [int(x)]
		for x in PillsDic.norm_item_pool:
			all_pills += [int(x)]
			
		for x in all_pills:

			var seen_list : Array[int]
			
			for y in parsed_save["seen_pills"]:
				seen_list += [int(y)]
			
			if seen_list.has(int(x)):
				unlocked_pills += 1
			
			total_pills += 1
		
		collection_pills_button.text = tr("PILLS\n\n(") + str(unlocked_pills) + "/" + str(total_pills) + ")"

	
		#100% CHECK
		
		if unlocked_cards == total_cards:
			if unlocked_perks == total_perks:
				if unlocked_curse == total_curse:
					if unlocked_events == total_events:
						if unlocked_pills == total_pills:
		
							unlock_collections_button.disabled = true


func _on_collection_pills_button_pressed():
	collections_categories.visible = false
	collections_pills_menu.visible = true
	
	var total_pool : Array[int]
	
	for x in PillsDic.rare_pill_pool:
		total_pool += [int(x)]	
	for x in PillsDic.uncommon_pill_pool:
		total_pool += [int(x)]
			
	for x in PillsDic.norm_item_pool:
		total_pool += [int(x)]
	
		
	setup_pill_collection_view(total_pool)

	
	if is_controller == true:
		if collection_pills_container.get_child(1) is Button:
			collection_pills_container.get_child(1).grab_focus()
			
			


@onready var type_bullbear_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypeBullbearButton
@onready var type_investor_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypeInvestorButton
@onready var type_system_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypeSystemButton
@onready var type_monkey_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypeMonkeyButton
@onready var type_bird_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypeBirdButton
@onready var type_junk_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypeJunkButton
@onready var type_pharma_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypePharmaButton
@onready var type_ideology_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypeIdeologyButton
@onready var type_tool_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypeToolButton
@onready var type_authority_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypeAuthorityButton
@onready var type_glitch_button = $Collections/CollectionsCardsMenu/TypesScroll/TypesVboxList/TypeGlitchButton

@onready var collection_card_type_text = $Collections/CollectionsCardsMenu/CollectionCardsPreview/CollectionCardsPreviewPanel/CollectionCardTypeText


func _on_type_bullbear_button_pressed():
	
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	
	collection_card_type_text.text = tr("BULL/BEAR")
	
	setup_card_collection_view(ItemDic.bullbear_pool)
	
	
	#type_bullbear_button.button_pressed = false
	type_investor_button.button_pressed = false
	type_system_button.button_pressed = false
	type_monkey_button.button_pressed = false
	type_bird_button.button_pressed = false
	type_junk_button.button_pressed = false
	type_pharma_button.button_pressed = false
	type_ideology_button.button_pressed = false
	type_tool_button.button_pressed = false
	type_authority_button.button_pressed = false
	type_glitch_button.button_pressed = false


func _on_type_investor_button_pressed():
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	
	collection_card_type_text.text = tr("INVESTOR")
	
	setup_card_collection_view(ItemDic.investor_pool)
	
	
	type_bullbear_button.button_pressed = false
	#type_investor_button.button_pressed = false
	type_system_button.button_pressed = false
	type_monkey_button.button_pressed = false
	type_bird_button.button_pressed = false
	type_junk_button.button_pressed = false
	type_pharma_button.button_pressed = false
	type_ideology_button.button_pressed = false
	type_tool_button.button_pressed = false
	type_authority_button.button_pressed = false
	type_glitch_button.button_pressed = false


func _on_type_system_button_pressed():
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	
	collection_card_type_text.text = tr("SYSTEM")
	
	setup_card_collection_view(ItemDic.system_pool)
	
	
	type_bullbear_button.button_pressed = false
	type_investor_button.button_pressed = false
	#type_system_button.button_pressed = false
	type_monkey_button.button_pressed = false
	type_bird_button.button_pressed = false
	type_junk_button.button_pressed = false
	type_pharma_button.button_pressed = false
	type_ideology_button.button_pressed = false
	type_tool_button.button_pressed = false
	type_authority_button.button_pressed = false
	type_glitch_button.button_pressed = false


func _on_type_monkey_button_pressed():
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	collection_card_type_text.text = tr("MONKEY")
	
	
	setup_card_collection_view(ItemDic.monkey_pool)
	
	
	type_bullbear_button.button_pressed = false
	type_investor_button.button_pressed = false
	type_system_button.button_pressed = false
	#type_monkey_button.button_pressed = false
	type_bird_button.button_pressed = false
	type_junk_button.button_pressed = false
	type_pharma_button.button_pressed = false
	type_ideology_button.button_pressed = false
	type_tool_button.button_pressed = false
	type_authority_button.button_pressed = false
	type_glitch_button.button_pressed = false


func _on_type_bird_button_pressed():
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	
	collection_card_type_text.text = tr("BIRD")
	
	setup_card_collection_view(ItemDic.bird_pool)
	
	
	type_bullbear_button.button_pressed = false
	type_investor_button.button_pressed = false
	type_system_button.button_pressed = false
	type_monkey_button.button_pressed = false
	#type_bird_button.button_pressed = false
	type_junk_button.button_pressed = false
	type_pharma_button.button_pressed = false
	type_ideology_button.button_pressed = false
	type_tool_button.button_pressed = false
	type_authority_button.button_pressed = false
	type_glitch_button.button_pressed = false


func _on_type_junk_button_pressed():
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	
	collection_card_type_text.text = tr("JUNK")
	
	
	setup_card_collection_view(ItemDic.junk_pool)
	
	
	type_bullbear_button.button_pressed = false
	type_investor_button.button_pressed = false
	type_system_button.button_pressed = false
	type_monkey_button.button_pressed = false
	type_bird_button.button_pressed = false
	#type_junk_button.button_pressed = false
	type_pharma_button.button_pressed = false
	type_ideology_button.button_pressed = false
	type_tool_button.button_pressed = false
	type_authority_button.button_pressed = false
	type_glitch_button.button_pressed = false


func _on_type_pharma_button_pressed():
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	collection_card_type_text.text = tr("PHARMA")
	
	setup_card_collection_view(ItemDic.pharma_pool)
	
	
	type_bullbear_button.button_pressed = false
	type_investor_button.button_pressed = false
	type_system_button.button_pressed = false
	type_monkey_button.button_pressed = false
	type_bird_button.button_pressed = false
	type_junk_button.button_pressed = false
	#type_pharma_button.button_pressed = false
	type_ideology_button.button_pressed = false
	type_tool_button.button_pressed = false
	type_authority_button.button_pressed = false
	type_glitch_button.button_pressed = false


func _on_type_ideology_button_pressed():
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	collection_card_type_text.text = tr("IDEOLOGY")
	
	
	setup_card_collection_view(ItemDic.ideology_pool)
	
	
	type_bullbear_button.button_pressed = false
	type_investor_button.button_pressed = false
	type_system_button.button_pressed = false
	type_monkey_button.button_pressed = false
	type_bird_button.button_pressed = false
	type_junk_button.button_pressed = false
	type_pharma_button.button_pressed = false
	#type_ideology_button.button_pressed = false
	type_tool_button.button_pressed = false
	type_authority_button.button_pressed = false
	type_glitch_button.button_pressed = false


func _on_type_tool_button_pressed():
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	
	collection_card_type_text.text = tr("TOOL")
	
	setup_card_collection_view(ItemDic.tool_pool)
	
	
	type_bullbear_button.button_pressed = false
	type_investor_button.button_pressed = false
	type_system_button.button_pressed = false
	type_monkey_button.button_pressed = false
	type_bird_button.button_pressed = false
	type_junk_button.button_pressed = false
	type_pharma_button.button_pressed = false
	type_ideology_button.button_pressed = false
	#type_tool_button.button_pressed = false
	type_authority_button.button_pressed = false
	type_glitch_button.button_pressed = false


func _on_type_authority_button_pressed():
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	collection_card_type_text.text = tr("AUTHORITY")
	
	setup_card_collection_view(ItemDic.authority_pool)
	
	
	type_bullbear_button.button_pressed = false
	type_investor_button.button_pressed = false
	type_system_button.button_pressed = false
	type_monkey_button.button_pressed = false
	type_bird_button.button_pressed = false
	type_junk_button.button_pressed = false
	type_pharma_button.button_pressed = false
	type_ideology_button.button_pressed = false
	type_tool_button.button_pressed = false
	#type_authority_button.button_pressed = false
	type_glitch_button.button_pressed = false


func _on_type_glitch_button_pressed():
	for x in collection_cards_container.get_children():
		if x != collection_card_display_0:
			x.queue_free()
			
	collection_card_type_text.text = tr("GLITCH")
	
	setup_card_collection_view(ItemDic.glitch_pool)
	
	
	type_bullbear_button.button_pressed = false
	type_investor_button.button_pressed = false
	type_system_button.button_pressed = false
	type_monkey_button.button_pressed = false
	type_bird_button.button_pressed = false
	type_junk_button.button_pressed = false
	type_pharma_button.button_pressed = false
	type_ideology_button.button_pressed = false
	type_tool_button.button_pressed = false
	type_authority_button.button_pressed = false
	#type_glitch_button.button_pressed = false


@onready var unlock_collections_button = $Collections/CollectionsCategories/UnlockCollectionsButton


func _on_unlock_collections_button_pressed():
	var global_save_data = global_save.new()
			
	if FileAccess.file_exists("user://savegame0.save") == true:
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
		
		var parsed_save = JSON.parse_string(save_file.get_as_text())
		
		save_file.close()

		#overwrite save
		for x in ItemDic.bullbear_pool:
			parsed_save["seen_cards"] += [int(x)]
		for x in ItemDic.investor_pool:
			parsed_save["seen_cards"] += [int(x)]
		for x in ItemDic.system_pool:
			parsed_save["seen_cards"] += [int(x)]
		for x in ItemDic.monkey_pool:
			parsed_save["seen_cards"] += [int(x)]
		for x in ItemDic.bird_pool:
			parsed_save["seen_cards"] += [int(x)]
		for x in ItemDic.junk_pool:
			parsed_save["seen_cards"] += [int(x)]
		for x in ItemDic.pharma_pool:
			parsed_save["seen_cards"] += [int(x)]
		for x in ItemDic.ideology_pool:
			parsed_save["seen_cards"] += [int(x)]
		for x in ItemDic.tool_pool:
			parsed_save["seen_cards"] += [int(x)]
		for x in ItemDic.authority_pool:
			parsed_save["seen_cards"] += [int(x)]
		for x in ItemDic.glitch_pool:
			parsed_save["seen_cards"] += [int(x)]
			
			
		for x in PassiveDic.norm_pool:
			parsed_save["seen_perks"] += [int(x)]
		for x in PassiveDic.rare_pool:
			parsed_save["seen_perks"] += [int(x)]
		for x in PassiveDic.legendary_pool:
			parsed_save["seen_perks"] += [int(x)]
			
		for x in PassiveDic.event_pool:
			parsed_save["seen_perks"] += [int(x)]
			
		for x in PassiveDic.cursed_pool:
			parsed_save["seen_perks"] += [int(x)]
		
		
		for x in PillsDic.norm_item_pool:
			parsed_save["seen_pills"] += [int(x)]	
			
		for x in PillsDic.uncommon_pill_pool:
			parsed_save["seen_pills"] += [int(x)]
			
		for x in PillsDic.rare_pill_pool:
			parsed_save["seen_pills"] += [int(x)]	
#
#		parsed_save["seen_pills"] = PillsDic.all_pills.duplicate(true)
#

		
		var jsonstring = JSON.stringify(parsed_save)

		var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		new_save_file.store_string(jsonstring)  # Writes your clean JSON
		new_save_file.close()
		
		unlock_collections_button.disabled = true
	
	
	collection_progress()



func _on_unlock_all_button_pressed():
	queued_alerts += ["2"]
	queued_alerts += ["3"]
	queued_alerts += ["4"]
	queued_alerts += ["5"]
	queued_alerts += ["6"]
	queued_alerts += ["7"]
	
	queued_alerts += ["1001"]
	queued_alerts += ["1002"]
	queued_alerts += ["1003"]
	queued_alerts += ["1004"]
	queued_alerts += ["1005"]
	
	popup_next_alert()
	
	
	


func _on_steam_link_pressed():
	var isrunning = Steam.isSteamRunning()
	var has_product = Steam.isSubscribed()
	var id = 3166810#OS.get_environment("SteamAppID")
	print("gggggg", id)
	if isrunning == true and has_product == true:
		Steam.activateGameOverlayToStore(int(id))
	else:
		OS.shell_open("https://store.steampowered.com/app/" + str(id))



func demo_translation_text():
	var trans1 = tr("BUY NOW")
	var trans2 = tr("FULL VERSION")
	var trans3 = tr("FOR THE FULL GAME")
	


func _on_delete_history_button_pressed():
	trigger_simple_popup(tr("DELETE ALL HISTORY"), tr("DO YOU REALLY WISH TO DELETE ALL HISTORY? \nTHIS WILL DELETE ALL ARCHIVED GAME FILES."), 2)
	for x in history_container.get_child_count():
		var target = history_container.get_child(x)
		target.queue_free()
	
	history_window.visible = false

func _on_reset_winrate_button_pressed():
	trigger_simple_popup(tr("RESET WIN RATE"), tr("DO YOU REALLY WISH TO RESET WIN RATE? \nTHIS WILL RESET GAME COUNT TO ZERO."), 3)
	for x in history_container.get_child_count():
		var target = history_container.get_child(x)
		target.queue_free()
	
	history_window.visible = false





func adjust_font_size(target: RichTextLabel, original_size : int = 0, minimum_size : int = 8, y_pos: int = 0):
	if original_size == 0:
		original_size = target.get_theme_font_size("normal_font_size")
		original_size = target.get_theme_font_size("bold_font_size")
	
	else:
		target.add_theme_font_size_override("normal_font_size", original_size)
		target.add_theme_font_size_override("bold_font_size", original_size)
	if y_pos != 0:
		target.position.y = y_pos
		
	var initial_text : String = target.text
	var initial_offset = 0
	
	target.text = "0"
	initial_offset = target.size.y - target.get_content_height()
	
	#print("BBBBBBBB get_content_height, ", target.get_content_height())
	#
	target.text = initial_text
	
	#print("BBBBBBBB linecount, ", target.get_line_count())
	
	
	if target.get_line_count() > 1:
		var x = 0
		#print("BBBBBBBB2")
		while target.get_line_count() > 1 and target.get_theme_font_size("normal_font_size") > minimum_size:
			#print("BBBBBBBB3")
			target.add_theme_font_size_override("normal_font_size", original_size - x)
			target.add_theme_font_size_override("bold_font_size", original_size - x)
			x += 1
			#print("BBBBBBBB font size ", target.get_theme_font_size("normal_font_size"))
			
	var new_offset = target.size.y - target.get_content_height()
	
	
		
	target.position.y += (new_offset - initial_offset) / 2	
	
func adjust_font_size_multline(target: RichTextLabel, original_size : int = 0, minimum_size : int = 8, y_pos: int = 0):
	if original_size == 0:
		original_size = target.get_theme_font_size("normal_font_size")
	else:
		target.add_theme_font_size_override("normal_font_size", original_size)
	
	if y_pos != 0:
		target.position.y = y_pos
		
	var initial_text : String = target.text
	var initial_offset = 0
	var initial_size = target.size.y
	
	target.text = "0"
	initial_offset = target.size.y - target.get_content_height()
	
	target.text = initial_text
	
	
#	var max_line = 1
#
#	max_line += target.text.count(" ")
#
#
	
	if target.get_content_height() > initial_size:
		
		print("xxxxx 1")
		var x = 0
		
		if target.text.count(" ") == 1:
			print("xxxxx 2")
			target.text = target.text.replace(" ", "\n")
		
		while target.get_content_height() > initial_size and target.get_theme_font_size("normal_font_size") > minimum_size:
			print("xxxxx 3")
			print("xxxxx height ", target.get_content_height())
			print("xxxxx size", initial_size)
			target.add_theme_font_size_override("normal_font_size", original_size - x)
			x += 1
			print("xxxxx height ", target.get_content_height())
			print("xxxxx size", initial_size)
			
	var new_offset = initial_size - target.get_content_height()
	
	target.position.y += (new_offset - initial_offset) / 2	


func adjust_font_size_button(target: Button, original_font_size: int = 0, original_size : int = 0, max_size : int = 999):
	if original_font_size == 0:
		target.get_theme_font_size("font_size")
		#original_size = target.get_theme_font_size("normal_font_size")
	else:
		target.add_theme_font_size_override("font_size", original_font_size)
	
	var initial_size = original_size
	var initial_text : String = target.text
	var initial_offset = 0
	

	if target.size.x > max_size:
		var x = 0
		while target.size.x > max_size and target.get_theme_font_size("font_size") > 8:
			target.add_theme_font_size_override("font_size", original_font_size - x)
			x += 1
			target.size.x = 0
	else:
		target.size.x = original_size
	
	
	
@onready var credits_title = $Credits/Panel/CreditsTitle
@onready var credits_sub_title = $Credits/Panel/CreditsSubTitle
@onready var delete_history_button = $HistoryWindow/HBoxContainer/DeleteHistoryButton
@onready var reset_winrate_button = $HistoryWindow/HBoxContainer/ResetWinrateButton
@onready var target_early_title = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/TargetModiEarly/TargetEarlyTitle
@onready var target_modi_title = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCustomPreview/CharCustomPreviewPanel/CusDeckSettings/TargetModiBase/TargetModiTitle

func setup_text_ui():
	#adjust_font_size_multline(credits_title)
	credits_sub_title.text = credits_sub_title.text.replace("GAMES", "STUDIO")
	
	adjust_font_size(credits_title, 40, 8, -13)
	
	adjust_font_size(save_number_1, 40, 8, -8)
	adjust_font_size(save_number_2, 40, 8, 20)
	adjust_font_size(save_number_3, 40, 8, 52)
	
	adjust_font_size(confirm_no_data_5, 20, 8, 80)
	
	adjust_font_size(target_early_title, 16, 8, 215)
	adjust_font_size(target_modi_title, 16, 8, 215)
	
	adjust_font_size(select_difficulty_text, 20, 8, 111)
	
	
	adjust_font_size_button(delete_history_button, 16, 160, 180)
	adjust_font_size_button(reset_winrate_button, 16, 160, 180)
	
	adjust_font_size_button(custom_add_cards_button, 16, 80, 80)
	adjust_font_size_button(custom_add_perks_button, 16, 80, 80)
	
	
	
	adjust_font_size(winrate_label, 24, 8, 6)
	
	adjust_font_size(confirm_no_data_3, 20, 8, 110)

@onready var achievement_confirm_button = $AchievementAlert/AchievementConfirmButton
@onready var english_button = $TranslateMenu/GridContainer/EnglishButton
@onready var controller_default_focus = $ControllerDefaultFocus

@onready var play_button = $MainButtons/VBoxContainer/PlayButton
@onready var collection_button = $MainButtons/VBoxContainer/CollectionButton
@onready var history_button = $MainButtons/VBoxContainer/HistoryButton
@onready var credits_button = $MainButtons/VBoxContainer/CreditsButton
@onready var exit_button = $MainButtons/VBoxContainer/ExitButton

@onready var settings_button = $Control/SettingsButton
@onready var translate_button = $Control/TranslateButton

@onready var select_back = $SelectData/SelectBack
@onready var save_1 = $SelectData/VBoxContainer/Save1
@onready var save_2 = $SelectData/VBoxContainer/Save2
@onready var save_3 = $SelectData/VBoxContainer/Save3

@onready var korean_button = $TranslateMenu/GridContainer/KoreanButton
@onready var chn_simp_button = $TranslateMenu/GridContainer/ChnSimpButton
@onready var japanese_button = $TranslateMenu/GridContainer/JapaneseButton
@onready var de_button = $TranslateMenu/GridContainer/DeButton
@onready var spa_button = $TranslateMenu/GridContainer/SpaButton
@onready var fra_button = $TranslateMenu/GridContainer/FraButton
@onready var ita_button = $TranslateMenu/GridContainer/ItaButton
@onready var por_button = $TranslateMenu/GridContainer/PorButton
@onready var pol_button = $TranslateMenu/GridContainer/PolButton
@onready var rus_button = $TranslateMenu/GridContainer/RusButton

@onready var reset_bar_color = $TranslateMenu/CustomizeBars/HBoxContainer/ResetBarColor

@onready var collection_cards_close_main = $Collections/CollectionsCategories/CollectionCardsCloseMain
@onready var collection_cards_close = $Collections/CollectionsCardsMenu/CollectionCardsTopBar/CollectionCardsClose
@onready var collection_cards_back = $Collections/CollectionsCardsMenu/CollectionCardsTopBar/CollectionCardsBack

@onready var collection_perks_close = $Collections/CollectionsPerksMenu/CollectionCardsTopBar/CollectionPerksClose
@onready var collection_perks_back = $Collections/CollectionsPerksMenu/CollectionCardsTopBar/CollectionPerksBack

@onready var collection_pills_close = $Collections/CollectionsPillsMenu/CollectionCardsTopBar/CollectionPillsClose
@onready var collection_pills_back = $Collections/CollectionsPillsMenu/CollectionCardsTopBar/CollectionPillsBack



var is_controller = false:
	set(value):
		is_controller = value
		
		if is_controller == true:
			toggle_controller()
			
		elif is_controller == false:
			untoggle_controller()
			
		
		
func untoggle_controller():
	controller_default_focus.focus_mode = 2
	controller_default_focus.grab_focus()
	
	play_button.focus_mode = 0
	collection_button.focus_mode = 0
	history_button.focus_mode = 0
	credits_button.focus_mode = 0
	exit_button.focus_mode = 0
	
	settings_button.focus_mode = 0
	translate_button.focus_mode = 0
	
	select_back.focus_mode = 0
	save_1.focus_mode = 0
	save_2.focus_mode = 0
	save_3.focus_mode = 0
	
	tutorial_toggle_button.focus_mode = 0
	preview_hover_button.focus_mode = 0
	
	confirm_close.focus_mode = 0
	confirm_back.focus_mode = 0
	
	achievement_confirm_button.focus_mode = 0
	
	english_button.focus_mode = 0
	korean_button.focus_mode = 0
	chn_simp_button.focus_mode = 0
	japanese_button.focus_mode = 0
	de_button.focus_mode = 0
	spa_button.focus_mode = 0
	fra_button.focus_mode = 0
	ita_button.focus_mode = 0
	por_button.focus_mode = 0
	pol_button.focus_mode = 0
	rus_button.focus_mode = 0
	
	positive_bar_color_button.focus_mode = 0
	reset_bar_color.focus_mode = 0
	negative_bar_color_button.focus_mode = 0
	
	delete_history_button.focus_mode = 0
	reset_winrate_button.focus_mode = 0
	
	collection_cards_button.focus_mode = 0
	collection_perks_button.focus_mode = 0
	collection_events_button.focus_mode = 0
	collection_cursed_button.focus_mode = 0
	collection_pills_button.focus_mode = 0
	
	type_bullbear_button.focus_mode = 0
	type_investor_button.focus_mode = 0
	type_system_button.focus_mode = 0
	type_monkey_button.focus_mode = 0
	type_bird_button.focus_mode = 0
	type_junk_button.focus_mode = 0
	type_pharma_button.focus_mode = 0
	type_ideology_button.focus_mode = 0
	type_tool_button.focus_mode = 0
	type_authority_button.focus_mode = 0
	type_glitch_button.focus_mode = 0
	
	collection_cards_close_main.focus_mode = 0
	collection_cards_close.focus_mode = 0
	collection_cards_back.focus_mode = 0
	
	collection_card_display_0.focus_mode = 0
	collection_perk_display_0.focus_mode = 0
	collection_pill_display_0.focus_mode = 0
	
	collection_perks_close.focus_mode = 0
	collection_perks_back.focus_mode = 0
	collection_pills_close.focus_mode = 0
	collection_pills_back.focus_mode = 0

	pop_up_clear_button.focus_mode = 0
	pop_up_clear_button_2.focus_mode = 0

	char_card_display_0.focus_mode = 0
	char_perk_display_0.focus_mode = 0
	
	

func toggle_controller():
	
	
	play_button.focus_mode = 2
	collection_button.focus_mode = 2
	history_button.focus_mode = 2
	credits_button.focus_mode = 2
	exit_button.focus_mode = 2
	
	settings_button.focus_mode = 2
	translate_button.focus_mode = 2
	
	select_back.focus_mode = 2
	save_1.focus_mode = 2
	save_2.focus_mode = 2
	save_3.focus_mode = 2
	
#	char_1
#	char_2
#	char_3
#	char_4
#	char_5
#	char_6
#	char_7
#	char_8

	tutorial_toggle_button.focus_mode = 2
	preview_hover_button.focus_mode = 2
	
	confirm_close.focus_mode = 2
	confirm_back.focus_mode = 2
	
	confirm_load.focus_mode = 2
	confirm_delete.focus_mode = 2
	
	achievement_confirm_button.focus_mode = 2
	
	english_button.focus_mode = 2
	korean_button.focus_mode = 2
	chn_simp_button.focus_mode = 2
	japanese_button.focus_mode = 2
	de_button.focus_mode = 2
	spa_button.focus_mode = 2
	fra_button.focus_mode = 2
	ita_button.focus_mode = 2
	por_button.focus_mode = 2
	pol_button.focus_mode = 2
	rus_button.focus_mode = 2
	
	positive_bar_color_button.focus_mode = 2
	reset_bar_color.focus_mode = 2
	negative_bar_color_button.focus_mode = 2
	
	delete_history_button.focus_mode = 2
	reset_winrate_button.focus_mode = 2
	
	collection_cards_button.focus_mode = 2
	collection_perks_button.focus_mode = 2
	collection_events_button.focus_mode = 2
	collection_cursed_button.focus_mode = 2
	collection_pills_button.focus_mode = 2
	
	type_bullbear_button.focus_mode = 2
	type_investor_button.focus_mode = 2
	type_system_button.focus_mode = 2
	type_monkey_button.focus_mode = 2
	type_bird_button.focus_mode = 2
	type_junk_button.focus_mode = 2
	type_pharma_button.focus_mode = 2
	type_ideology_button.focus_mode = 2
	type_tool_button.focus_mode = 2
	type_authority_button.focus_mode = 2
	type_glitch_button.focus_mode = 2
	
	collection_cards_close_main.focus_mode = 2
	collection_cards_close.focus_mode = 2
	collection_cards_back.focus_mode = 2
	
	collection_card_display_0.focus_mode = 2
	collection_perk_display_0.focus_mode = 2
	collection_pill_display_0.focus_mode = 2
	
	collection_perks_close.focus_mode = 2
	collection_perks_back.focus_mode = 2
	collection_pills_close.focus_mode = 2
	collection_pills_back.focus_mode = 2
	
	pop_up_clear_button.focus_mode = 2
	pop_up_clear_button_2.focus_mode = 2

	char_card_display_0.focus_mode = 2
	char_perk_display_0.focus_mode = 2
	
	if select_data.visible == false and confirm_screen.visible == false and credits.visible == false and achievement_alert.visible == false and translate_menu.visible == false and history_window.visible == false and collections.visible == false and setting_coverer.visible == false:
		play_button.grab_focus()
	else:
		controller_default_focus.focus_mode = 2
		
		controller_default_focus.grab_focus()
		
@onready var pop_up_clear_button_2 = $ProfilePopUpWindow/SimplePopUpBox/PopUpClearButton2


func _on_char_1_focus_entered():
	if char_1.button_pressed == false:
		char_1.button_pressed = true


func _on_char_4_focus_entered():
	if char_4.button_pressed == false:
		char_4.button_pressed = true


func _on_char_2_focus_entered():
	if char_2.button_pressed == false:
		char_2.button_pressed = true


func _on_char_3_focus_entered():
	if char_3.button_pressed == false:
		char_3.button_pressed = true


func _on_char_5_focus_entered():
	if char_5.button_pressed == false:
		char_5.button_pressed = true


func _on_char_6_focus_entered():
	if char_6.button_pressed == false:
		char_6.button_pressed = true


func _on_char_7_focus_entered():
	if char_7.button_pressed == false:
		char_7.button_pressed = true


func _on_char_8_focus_entered():
	if char_8.button_pressed == false:
		char_8.button_pressed = true


func _on_char_9_focus_entered():
	if char_9.button_pressed == false:
		char_9.button_pressed = true


func _on_char_10_focus_entered():
	if char_10.button_pressed == false:
		char_10.button_pressed = true


func _on_char_11_focus_entered():
	if char_11.button_pressed == false:
		char_11.button_pressed = true
	
	

func hide_main_buttons():
	main_buttons.visible = false
	title.visible = false
	title_img.visible = false
	
	settings_button.visible = false
	translate_button.visible = false
	
func show_main_buttons():
	main_buttons.visible = true
	title.visible = true
	title_img.visible = true
	
	settings_button.visible = true
	translate_button.visible = true
	
	if is_controller == true:
		play_button.grab_focus()

func _on_controller_default_focus_focus_entered():
	pass


func _on_controller_default_focus_focus_exited():
	controller_default_focus.focus_mode = 0



@onready var types_scroll = $Collections/CollectionsCardsMenu/TypesScroll


func _on_type_bullbear_button_focus_entered():
	types_scroll.ensure_control_visible(type_bullbear_button)

func _on_type_investor_button_focus_entered():
	types_scroll.ensure_control_visible(type_investor_button)


func _on_type_system_button_focus_entered():
	types_scroll.ensure_control_visible(type_system_button)


func _on_type_monkey_button_focus_entered():
	types_scroll.ensure_control_visible(type_monkey_button)


func _on_type_bird_button_focus_entered():
	types_scroll.ensure_control_visible(type_bird_button)


func _on_type_junk_button_focus_entered():
	types_scroll.ensure_control_visible(type_junk_button)


func _on_type_pharma_button_focus_entered():
	types_scroll.ensure_control_visible(type_pharma_button)


func _on_type_ideology_button_focus_entered():
	types_scroll.ensure_control_visible(type_ideology_button)


func _on_type_tool_button_focus_entered():
	types_scroll.ensure_control_visible(type_tool_button)


func _on_type_authority_button_focus_entered():
	types_scroll.ensure_control_visible(type_authority_button)


func _on_type_glitch_button_focus_entered():
	types_scroll.ensure_control_visible(type_glitch_button)


func _on_cursor_hide_timer_timeout():
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)




func set_achievement(ach):
	#if portrait_id != 11:
	var status = Steam.getAchievement(ach)
	if status["achieved"]:
		print(ach, " ALREADY ACHIEVED")
	else:
		Steam.setAchievement(ach)
		print(ach, " ACHIEVEMENT UNLOCKED")
		
		Steam.storeStats()
