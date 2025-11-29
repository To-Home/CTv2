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

func _ready():
	print("??? START SCREEN READY")
	f_xap.play("RESET")
	#title_info.add_theme_font_override("normal_font", load("res://fonts/Kubasta.ttf"))
	#title_info.get_theme()
#	if OS.has_feature("DEMO") == true:
#		debug = false
		
	#steam_check()
	prev_difficulty.disabled = true
	
	SaveNum.tutorial_enabled = false
	#SaveNum.current_char = 1
	
	
	setup_error()
	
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
			
			
			"meta1001_locked": global_save_data.meta1001_locked,
			
			"ach_queue_dic": global_save_data.ach_queue_dic.duplicate(),
			"difficulty_status": global_save_data.difficulty_status.duplicate(),
			
			"update_036_booted": true
			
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
		
		if parsed_save.has("meta1001_locked") == false:
			parsed_save["meta1001_locked"] = global_save_data.meta1001_locked
			parsed_save["ach_queue_dic"][1001] = global_save_data.ach_queue_dic[1001]
		
		if parsed_save.has("difficulty_status") == false:
			parsed_save["difficulty_status"] = global_save_data.difficulty_status.duplicate()
		
		if parsed_save.has("update_036_booted") == false:
			parsed_save["update_036_booted"] = global_save_data.update_036_booted
		
		
		
		var jsonstring = JSON.stringify(parsed_save)

		var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		new_save_file.store_string(jsonstring)  # Writes your clean JSON
		new_save_file.close()
		
	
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
	
	
	
	select_difficulty_text.text = "[center]NORMAL"
	
	if SaveNum.all_difficulties["0"]["cleared_chars"].has(float(1)):
		select_difficulty_text.text = "[center]NORMAL"
#		while select_difficulty_text.text.length() < 9:
#			select_difficulty_text.text += " "
		
		win_checkmark.visible = true
		win_checkmark.global_position.x = confirm_no_data_3.global_position.x
		win_checkmark.global_position.x += confirm_no_data_3.get_content_width() + 10
	else:
		win_checkmark.visible = false
	#QUEUE UP ALL ACH ALERTS
	var n = 0
	
	for x in parsed_save["ach_queue_dic"].size():
		var target_index = parsed_save["ach_queue_dic"].keys()[n]
		if parsed_save["ach_queue_dic"][str(target_index)]["is_queued"] == 1:
			queued_alerts += [target_index]
		n += 1
	
	
	if parsed_save["update_036_booted"] == false:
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
		
		parsed_save["difficulty_status"][str(1)]["lock_status"] = false
		SaveNum.all_difficulties[str(1)]["lock_status"] = parsed_save["difficulty_status"][str(1)]["lock_status"]
		
	
	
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
		
		

@onready var timer = $chart/Timer

func _on_timer_timeout():
	bgstock.add_bar(1)
	if bgstock.my_data.has(str(bgstock.day + 1)) == false:
		bgstock.day -= 100

@onready var main_camera = $MainCamera

var mouse_move = true

func _input(event):
	if mouse_move == true:
		if event is InputEventMouseMotion:
			var drag_mult = 0.05
			main_camera.drag_horizontal_offset = (1*drag_mult)*((main_camera.global_position.x - get_global_mouse_position().x) - 640)/ (-640 - 640)-(0.5*drag_mult)
			main_camera.drag_vertical_offset = (1*drag_mult)*((main_camera.global_position.y - get_global_mouse_position().y) - 180)/ (-180 - 180)-(0.5*drag_mult)
	
	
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
	
	

@onready var control = $Control

func _on_save_1_pressed():
	click_audio.play()
	SaveNum.save_number = 1
	confirm_screen.visible = true
	select_data.visible = false
	control.visible = false
	confirm_title.text = tr("[center]SAVE SLOT 1")
	update_portrait()
	display_save_info()
	
	
func display_save_info():
	if FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/savegame" + str(SaveNum.save_number) + ".tres"):
		var save_data : SaveLoader = SafeResourceLoader.load("user://save" + str(SaveNum.save_number) + "/savegame" + str(SaveNum.save_number) + ".tres") as SaveLoader
		
	if FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/savejson" + str(SaveNum.save_number) + ".save"):
			
		var savefile = FileAccess.open("user://save" + str(SaveNum.save_number) + "/savejson" + str(SaveNum.save_number) + ".save", FileAccess.READ)
		
		var parsed_save = JSON.parse_string(savefile.get_as_text())
		
		savefile.close()
		
		SaveNum.current_char = int(parsed_save["portrait_id"])
		portrait_id = int(parsed_save["portrait_id"])
		
		
		for x in char_container.get_children():

			var targetchild = portrait_id - 1
			
			if x.get_index() != targetchild:
				x.disabled = true
			else:
				x.disabled = false
			
				
		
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
		
		if parsed_save["difficulty"] == 0:
			confirm_text_data.text += tr("\n[right]NORMAL")
		elif parsed_save["difficulty"] == 1:
			confirm_text_data.text += tr("\n[right]HARD")
		elif parsed_save["difficulty"] == 2:
			confirm_text_data.text += tr("\n[right]VERY HARD")
		elif parsed_save["difficulty"] == 3:
			confirm_text_data.text += tr("\n[right]NIGHTMARE")
		elif parsed_save["difficulty"] == 4:
			confirm_text_data.text += tr("\n[right]IMPOSSIBLE")
		
			
		confirm_title.text = tr("[center]SAVE ") + str(SaveNum.save_number) + " - " + str(total_play_min) + ":" + str(total_play_sec) 
		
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
			
			if parsed_save["tutorial_complete"] == false:
				tutorial_toggle_button.button_pressed = true
			else:
				tutorial_toggle_button.button_pressed = false
		
		for x in char_container.get_children():
			x.disabled = false
			
		SaveNum.current_char = 1
		portrait_id = 1
		
		

		confirm_text_data.text = "[right]0\n0\n0\n"
		confirm_data.visible = false
		#confirm_no_data.visible = true
		confirm_load.text = tr("NEW GAME")
		confirm_delete.disabled = true
		
		confirm_title.text = tr("[center]SAVE ") + str(SaveNum.save_number) + " - " + tr("<EMPTY>")
		

func _on_save_2_pressed():
	click_audio.play()
	SaveNum.save_number = 2
	confirm_screen.visible = true
	select_data.visible = false
	confirm_title.text = tr("[center]SAVE SLOT 2")
	control.visible = false
	update_portrait()
	display_save_info()
	

func _on_save_3_pressed():
	click_audio.play()
	SaveNum.save_number = 3
	confirm_screen.visible = true
	select_data.visible = false
	confirm_title.text = tr("[center]SAVE SLOT 3")
	control.visible = false
	update_portrait()
	display_save_info()
	

@onready var select_profile_pic = $ConfirmScreen/ConfirmNoData/SelectProfilePic

@onready var char_container = $ConfirmScreen/CharContainer


var portrait_id : int = 1:
	set(value):
		portrait_id = value
		
		for x in char_container.get_children():
		
			var targetchild = portrait_id - 1
			
			if x.get_index() != targetchild:
				x.button_pressed = false
			else:
				x.button_pressed = true
		
		
		
			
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
				
		else:
			confirm_load.disabled = true
	
	else:
		confirm_load.disabled = true
	
	
	
	if confirm_load.disabled == true or portrait_id != 1 or SaveNum.difficulty != 0:
		tutorial_toggle_button.disabled = true
		tutorial_toggle_button.button_pressed = false
		
		confirm_no_data_tut.visible = false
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
		select_profile_pic_lock.texture = load("res://Graphics/Portraits/port4.png")
		confirm_rework_frame.texture = load("res://Graphics/Portraits/locked.gif")
		
		confirm_load.disabled = true
		
		confirm_no_data.visible = false
		confirm_no_data_locked.visible = true
		
		confirm_no_data_lock_desc.text = "[center]" + tr(SaveNum.prof_names[portrait_id]["lock_desc"])
	
	
	if portrait_id != 1:
		tutorial_toggle_button.disabled = true
		tutorial_toggle_button.button_pressed = false
		
		confirm_no_data_tut.visible = false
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
		
	
	
	
	
	
	SaveNum.current_char = portrait_id
	profile_name_data.text = "[center]" + tr(str(SaveNum.prof_names[portrait_id]["name"]))
	profile_name_data_lock.text = "[center]" + tr(str(SaveNum.prof_names[portrait_id]["name"]))
	confirm_name_data.text = "[center]" + tr(str(SaveNum.prof_names[portrait_id]["name"]))
	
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

@onready var char_1 = $ConfirmScreen/CharContainer/Char1
@onready var char_2 = $ConfirmScreen/CharContainer/Char2
@onready var char_3 = $ConfirmScreen/CharContainer/Char3
@onready var char_4 = $ConfirmScreen/CharContainer/Char4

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
	SaveNum.difficulty += 1
	prev_difficulty.disabled = false
	if SaveNum.all_difficulties.keys().has(str(SaveNum.difficulty)): 
		if SaveNum.all_difficulties[str(SaveNum.difficulty)]["lock_status"] == true:
			select_difficulty_text.text = tr("[center][color=firebrick]LOCKED")
		else:
			select_difficulty_text.text = "[center]" + tr(SaveNum.all_difficulties[str(SaveNum.difficulty)]["name"])
			
			
			
		
	else:
		select_difficulty_text.text = tr("[center][color=firebrick]TBA")
		next_difficulty.disabled = true
		win_checkmark.visible = false
		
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
	
	SaveNum.difficulty -= 1
	next_difficulty.disabled = false
	if SaveNum.all_difficulties[str(SaveNum.difficulty)]["lock_status"] == true:
			select_difficulty_text.text = tr("[center][color=firebrick]LOCKED")
	else:
		select_difficulty_text.text = SaveNum.all_difficulties[str(SaveNum.difficulty)]["name"]
		
	
	if SaveNum.difficulty == 0:
		prev_difficulty.disabled = true
	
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
	trigger_simple_popup(tr("DELETE SAVE ")  + str(SaveNum.save_number), tr("DO YOU REALLY WISH TO DELETE SAVE? \nTHIS WILL ADD A LOSS TO YOUR LIFE TIME STATISTICS."))

func _on_confirm_back_pressed():
	#confirm_no_data.visible = true
	#confirm_no_data_locked.visible = false
	back_audio.play()
	confirm_screen.visible = false
	select_data.visible = true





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
	print("@@@@0000")
	if FileAccess.file_exists(delete_link + "/savejson" + str(SaveNum.save_number) + ".save"):
		if delete_link != "user://savegame0.save":
			
			#1. LOAD THE SAVE DATA AS PARSED_SAVE
			print("@@@@1111")
			var savefile = FileAccess.open(delete_link + "/savejson" + str(SaveNum.save_number) + ".save", FileAccess.READ)

			var parsed_save = JSON.parse_string(savefile.get_as_text())
			
			savefile.close()
			
			var archive_id = Time.get_unix_time_from_system()
			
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

		
func trigger_simple_popup(title_text:String, desc_text:String):
	
	pop_up_title.text = "[left]" + tr(title_text)
	pop_up_desc.text = "[center]" + tr(desc_text)
	
	var popup_desc_tween = pop_up_desc.create_tween()
	popup_desc_tween.tween_property(pop_up_desc, "visible_ratio", 1.0, 0.3).from(0.0)
	
	profile_pop_up_window.visible = true
	#button_coverer.visible = true

var selected_file : String

func _on_pop_up_clear_button_pressed():
	click_audio.play()
	delete_save(selected_file)
	profile_pop_up_window.visible = false
	#title.visible = true
	title_img.visible = true
	main_buttons.visible = true
	control.visible = true
	
	
func _on_pop_up_clear_button_2_pressed():
	click_audio.play()
	profile_pop_up_window.visible = false
	select_data.visible = true
	control.visible = true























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
	save_settings()


#######################
##CREDITS##
######################
@onready var credits = $Credits

func _on_credits_button_pressed():
	credits.visible = true
	click_audio.play()
	


func _on_credits_coverer_pressed():
	credits.visible = false
	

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
	crash_error.visible = false
	
	var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
	
	var parsed_save = JSON.parse_string(save_file.get_as_text())
	
	save_file.close()
	
	parsed_save["update_036_booted"] = true
	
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



func _on_close_translation_button_pressed():
	translate_menu.visible = false
	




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


func _on_chn_tra_button_pressed():
	if TranslationServer.get_locale() != "zh_TW":
		TranslationServer.set_locale("zh_TW")
		Events.change_scene.emit("res://start_screen.tscn")


func _on_japanese_button_pressed():
	if TranslationServer.get_locale() != "ja":
		TranslationServer.set_locale("ja")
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
		
		var words := original.replace("\n", " ").split(" ", false)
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

			if projected_width > max_width or word.begins_with("\n"):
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
		
		#result = result.replace("*","\n\n")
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
			
			winrate_label.text = desc_pt1 + desc_pt2
		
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
			


func _on_history_box_0_mouse_entered():
	pass # Replace with function body.


func _on_history_box_0_mouse_exited():
	pass # Replace with function body.


func _on_close_history_button_pressed():
	for x in history_container.get_child_count():
		var target = history_container.get_child(x)
		target.queue_free()
	
	history_window.visible = false
	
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
@onready var char_card_display_0 = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/CharCardsContainer/CharCardDisplay0
@onready var char_perk_display_0 = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharPerksPreview/CharPerksPreviewPanel/CharPerksContainer/CharPerkDisplay0


func _on_preview_hover_button_mouse_entered():
	var char_cards : Dictionary = SaveNum.get("deck_" + str(SaveNum.current_char)).duplicate()
	var char_perks : Dictionary = SaveNum.get("passives_" + str(SaveNum.current_char)).duplicate()
	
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
			target.texture = ItemDic.norm_items[str(index)]["thumbnail"]
		
			
	else:
		char_cards_preview.visible = false
	
	
	if char_perks.keys().size() > 0:
		char_perks_preview.visible = true
		var list = char_perks.keys()
		
		for x in char_perks.keys().size():
			var new = char_perk_display_0.duplicate()
			char_perk_display_0.add_sibling(new)
			new.visible = true
			
			var target : TextureRect = new.get_child(0)
			var dict_key = list[x]
			var index = char_perks[dict_key]["id"]
			
			target.texture = PassiveDic.norm_items[str(index)]["thumbnail"]
			
	else:
		char_perks_preview.visible = false
	
		
	
	char_preview.visible = true
	
	
	char_cards_container.size.y = 0
	char_cards_preview_panel.size.y = char_cards_container.size.y + 15
	
	char_perks_container.size.y = 0
	char_perks_preview_panel.size.y = char_perks_container.size.y + 25
	
	char_preview.size.y = 0
	
	char_preview.global_position.y = preview_hover_button.global_position.y - (char_preview.size.y + 10)
	

@onready var char_cards_container = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharCardsPreview/CharCardsPreviewPanel/CharCardsContainer
@onready var char_perks_container = $ConfirmScreen/ConfirmNoData/PreviewHoverButton/CharPreview/CharPerksPreview/CharPerksPreviewPanel/CharPerksContainer

func _on_preview_hover_button_mouse_exited():
	
	for x in char_perks_container.get_child_count() - 1:
		char_perks_container.get_child(1).free()
	
	for x in char_cards_container.get_child_count() - 1:
		char_cards_container.get_child(1).free()
	
	
	char_preview.visible = false


func _on_char_1_pressed():
	portrait_id = 1
	
	for x in char_container.get_children():
		
		var targetchild = portrait_id - 1
		
		if x.get_index() != targetchild:
			x.button_pressed = false
	
	update_portrait()

func _on_char_2_pressed():
	portrait_id = 2
	
	for x in char_container.get_children():
		
		var targetchild = portrait_id - 1
		
		if x.get_index() != targetchild:
			x.button_pressed = false
			
			
	update_portrait()


func _on_char_3_pressed():
	portrait_id = 3
	
	for x in char_container.get_children():
		
		var targetchild = portrait_id - 1
		
		if x.get_index() != targetchild:
			x.button_pressed = false
			
	
	update_portrait()


func _on_char_4_pressed():
	portrait_id = 4
	
	for x in char_container.get_children():
		
		var targetchild = portrait_id - 1
		
		if x.get_index() != targetchild:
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


func _on_update_log_button_pressed():
	crash_error.visible = true

@onready var error_frame = $CrashError/Control/ErrorFrame
@onready var error_title_frame = $CrashError/Control/ErrorFrame/TutoSender/ErrorTitleFrame
@onready var error_title = $CrashError/Control/ErrorFrame/TutoSender/ErrorTitleFrame/ErrorTitle
@onready var error_message_frame = $CrashError/Control/ErrorFrame/TutoDesc/ErrorMessageFrame
@onready var error_message = $CrashError/Control/ErrorFrame/TutoDesc/ErrorMessageFrame/ErrorMessage

func setup_error():
	error_message_frame.size.y = error_message.get_content_height() + 7
	error_frame.size.y = 30 + error_title_frame.size.y + error_message_frame.size.y 
