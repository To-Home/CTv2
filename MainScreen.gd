extends Node2D

class_name main

#ESSENTIALS



@onready var main_camera = $MainCamera
@onready var no_shake_camera = $NoShakeCamera

@onready var ap = $AnimationPlayer
@onready var newday_animation = $newdayAnimation

@onready var color_rect = $TradeScreen/ColorRect

@export var real_main = true

var on_load = true
var saveload_finished = false

@export var myseed: String
var seedtouse

var difficulty = 0

var start_time : float = 0
var total_play_time : float = 0


var fin_score: float = 0


@onready var vic_frame = $VictoryScreen/VicBody/TutoMessage/VicFrame
@onready var vic_body = $VictoryScreen/VicBody
@onready var vic_sender = $VictoryScreen/VicBody/TutoMessage/VicFrame/TutoSender/PriceVarFrame2/VicSender
@onready var vic_desc_frame = $VictoryScreen/VicBody/TutoMessage/VicFrame/TutoDesc/VicDescFrame
@onready var vic_text = $VictoryScreen/VicBody/TutoMessage/VicFrame/TutoDesc/VicDescFrame/VicText

@onready var end_message = $EndMessage
@onready var end_message_label = $EndMessage/EndMessageLabel

@onready var version_label = $TradeScreen/ChartPanel/DownChart/VersionLabel
@onready var chart_char_name_label = $TradeScreen/ChartPanel/DownChart/ChartCharNameLabel
@onready var manual_start_round_button = $TradeScreen/MySkills/ButtonControls/ManualStartRoundButton


@onready var short_queued_button = $TradeScreen/MySkills/ButtonControls/ShortQueuedButton
@onready var short_trade_frame = $TradeScreen/MySkills/ButtonControls/ShortQueuedButton/Control/ShortTradeFrame
@onready var short_button_text = $TradeScreen/MySkills/ButtonControls/ShortQueuedButton/ShortButtonText
@onready var short_reward_text = $TradeScreen/MySkills/ButtonControls/ShortQueuedButton/ShortRewardText
@onready var short_button_tooltip_holder = $TradeScreen/MySkills/ButtonControls/ShortQueuedButton/ShortButtonTooltipHolder

@onready var consumable = $TradeScreen/Consumable


@onready var load_text = $TradeScreen/ColorRect/LoadText

var cur_version = tr("VERSION 1.4")

func _ready():
	
	if RenderingServer.get_rendering_device() != null:
		pass
	else:
		var bg_filter = bg.material
		bg_filter.set("shader_parameter/offset" , Vector2(1,1))
		
	
	var filter_shader = filter.material
	filter_shader.set("shader_parameter/aberration", 0)
	
	
	
		
	
	ItemDic.type_pool = ["0", "1", "2", "3", "4", "6", "8", "9", "11", "12", "13"]
	
	load_text.text = tr("[center]BOOTING...")
	load_text.text = load_text.text.replace("[center]", "")
	
	#debug = true
	
	end_alt_data = 3
	victory_day = 30
	
	
		
	if OS.has_feature("DEMO") == true:
		ach_unlocked(2)
		end_alt_data = 1.5
		victory_day = 15
		debug = false
		continue_button.disabled = true
		ItemDic.type_pool = ["0", "1", "2", "3", "4", "8", "9",]#"6","11","12","13"]
	
		cur_version = "DEMO 0.51"
		
		
	if OS.has_feature("debug") == false:
		debug = false
	
	if OS.has_feature("PLAYTEST") == true:
		cur_version = "PLAYTEST 2.4"
		
#	end_alt_data = 0.5
#	victory_day = 5
	
	if TranslationServer.get_locale() == "ko":
		trade_reward_text.add_theme_font_override("normal_font", load("res://fonts/NeoDunggeunmoPro-Regular.ttf"))
		skip_reward_text.add_theme_font_override("normal_font", load("res://fonts/NeoDunggeunmoPro-Regular.ttf"))
	if TranslationServer.get_locale() == "zh_CN":
		trade_reward_text.add_theme_font_override("normal_font", load("res://fonts/LanaPixel.ttf"))
		skip_reward_text.add_theme_font_override("normal_font", load("res://fonts/LanaPixel.ttf"))
	if TranslationServer.get_locale() == "ja":
		trade_reward_text.add_theme_font_override("normal_font", load("res://fonts/LanaPixel.ttf"))
		skip_reward_text.add_theme_font_override("normal_font", load("res://fonts/LanaPixel.ttf"))
	if TranslationServer.get_locale() == "zh_TW":
		trade_reward_text.add_theme_font_override("normal_font", load("res://fonts/LanaPixel.ttf"))
		skip_reward_text.add_theme_font_override("normal_font", load("res://fonts/LanaPixel.ttf"))
	
	vic_text.visible_ratio = 1
	vic_desc_frame.size.y = vic_text.get_content_height() + 10
	vic_frame.size.y = vic_desc_frame.size.y + 30 + 20
	vic_text.visible_ratio = 0
	
	set_achievement("ACH_STARTGAME")
	setup_text_ui()
	
	#Steam.uploadLeaderboardScore(fin_score)
	Input.set_custom_mouse_cursor(temp_cursor)
#	if myseed != null:
#		seedtouse = hash(myseed)	
#	else:
#		seedtouse = randi()
#
#	seed(seedtouse)
	ap.stop()

	ap.play("RESET")
	ap.play("SceneSwap_2")
	
	
	
	on_load = true
	
	start_time = Time.get_unix_time_from_system()
	
	#day_text.text = tr("this is testing for translations")
	#var a: String = tr("test string")
	
	#print(tr("TEST STRING") + str(today_rework_day) + tr(" IS THIS"))

	type_pool = ItemDic.type_pool.duplicate()
	
	main_camera.global_position = trade_screen_pos
	setup_status()
	level = 0
	
	phase = 1
	

	all_pill_buttons = [pill_0, pill_1]
	
	sl_script.load_game()
	#sl_script.load_global()
	global_save_onload()
	
	
	#add_new_stock()
	#add_new_stock()
		
	#refresh_visible_stocks()
	#update_ui()
	
	balance_desc.text = "10000"
	cash_text.text = "$" + str(format_number_big(balance))
	due_amount_label.text = "[color=red]$" + str(format_number_big(week_due_debt))
	lev_var_text.text = "[right]x" + str(lev_stack)
	share_var_text.text = "[right]" + str(share_stack)
	token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens))
	day_text_4.text = tr("[right]WEEK: ") + str(today_rework_week) + "/" + str(ceil(victory_day/5))
	day_text_3.text = tr("[right]DAY: ") + str(today_rework_day) + "/" + str(victory_day)
	token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens))
	
	adjust_font_size(day_text_3, 20, 8, 611)
	adjust_font_size(day_text_4, 20, 8, 631)
	
	var temem = portrait_id
	if temem == 0:
		temem = 1
		portrait_id = 1
	
	
	cash_text.text = loc_currency(cash_text.text)
	
	
	chart_char_name_label.text = "[center]" + str(SaveNum.prof_names[temem]["name"])
	version_label.text = "[center]" + tr(SaveNum.all_difficulties[str(SaveNum.difficulty)]["name"])#cur_version
	
	hand_modify_cost = base_hand_modify_cost
	
	queued_time = 0.533 * queued_time_mult
	#OBSOLETE: FOR DAY BASED
	#update_calendar_label()
	disable_all_skill()
	update_time_label()
	
	
	update_total_value()
	set_objective_text()

	
	#ASSETS
	setup_all_assets_ready()
	
	#update_price_data()
	#update_balance_data()
	
	#SHOP
	load_shop()
	#shop_menu_1.grab_focus()
	
	update_ui()
	
	#leverage
	setup_leverage_rate()
	
	#tips
	update_tips_page()
	
	
	#SKILL
	add_character_skill_button()
	
	
	all_stocks[0].my_connected_button.update_labels()
	passive_count_text.text = tr("SLOTS: ") + str(all_passive_indexes.size()) + "/" + str(passive_slot)
	#FORUM
	#load_forum()
	
	setup_settings()
	
	if today_rework_day == 1 and tokens == 5:
		price_var_text.text = "[right]$100"
		price_var_text.text = loc_numbers(price_var_text.text)
		price_var_text.text = loc_currency(price_var_text.text)
		
		if current_price >= pow(10, 305):
			price_var_text.text = "[right]$" + str(INF)
			
		adjust_font_size(price_var_text, 25, 12, 9)
		
	if SaveNum.current_char == 2 or SaveNum.current_char == 9 or cus_short_sell == true:
		buy_queued_button.visible = true
		skip_round_button.visible = false
		short_queued_button.visible = true
		short_sell_lev = 1
		is_playing_thehand()
		
	
	#TUTORIAL
	if tutorial_enabled == true:
		start_day_button.disabled = true
		start_day_button_shine.visible = false
	
	else:
#		if FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/savegame" + str(SaveNum.save_number) + ".tres") == false:
#			var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
#			global_save_data.tutorial_complete = true
#
#			ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
#		else:
#			var global_save_data = global_save.new()
#			global_save_data.tutorial_complete = true
#			ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
		if FileAccess.file_exists("user://savegame0.save") == false:
			#var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
			#global_save_data.tutorial_complete = true
			
			#ResourceSaver.save(global_save_data, "user://savegame0.tres")
			
			var global_save_data = global_save.new()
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
			
			Steam.setStatInt("game_count", testsavedata["game_count"])
			Steam.setStatInt("win_count", testsavedata["win_count"])
			Steam.setStatInt("lose_count", testsavedata["lose_count"])
			Steam.setStatFloat("win_rate", testsavedata["win_rate"])
			Steam.storeStats()
			
			var jsonstring = JSON.stringify(testsavedata)
			
			save_file.store_line(jsonstring)
			save_file.close()
			
		else:
#			var global_save_data = global_save.new()
#			global_save_data.tutorial_complete = true
#			ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
			var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
			#ResourceSaver.save(global_save_data, "user://savegame0.tres")
			var parsed_save = JSON.parse_string(global_save_data.get_as_text())
			
			global_save_data.close()
			
			parsed_save["tutorial_complete"] = true
		
			var jsonstring = JSON.stringify(parsed_save)

			var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
			save_file.store_string(jsonstring)  # Writes your clean JSON
			save_file.close()
			
	
	
	if is_archived == true:
		#button_controls.visible = false
		#end_message.visible = true
		surrender_button.visible = false
		
		
		

		ap.stop()
		
		ap.play("intro_skip")
		
		if has_won == true:
			end_message_label.text = tr("[shake][center]PROMOTED")
		else:
			end_message_label.text = tr("[color=firebrick][shake][center]FIRED")
			
		if shop_loaded == true:
			end_day_shop.visible = false
			shop_loaded = false
			
		draw_line.visible = true
		#daily_report.visible = false
		chart_panel.visible = true
		lines.visible = true
		day_infos.visible = true
		stock_list.visible = true
		
		continue_button.disabled = true
		start_day_button.disabled = true
		buy_queued_button.disabled = true
		skip_round_button.disabled = true
		short_queued_button.disabled = true
		
		move_mode_button.disabled = true
		remove_mode_button.disabled = true
		merge_mode_button.disabled = true
		
		buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
		skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
		short_queued_button.modulate = Color(0.5,0.5,0.5,1)
	
		
		zoomout_limit = 0
		
		
	
	
	
	await get_tree().create_timer(2* Engine.time_scale).timeout
	
	
	
	var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)
	
	var parsed_save = JSON.parse_string(save_file.get_as_text())
	
	save_file.close()
	
	var ori_volume = 0
	
	if tutorial_enabled == true:
		tutorial.visible = true
		new_message_arrival.play()
		tuto_message_frame.bounce()
		tuto_current_step += 1
		
	#IF TUT IS DISABLED, DIFFICULTY EVENTS MAY HAPPEN
#	else:
#		#IN DIF LV.2
#		if difficulty == 1:
#			#WHEN 1001(DIF LV.2) WAS JUST ACHIEVED
#			if parsed_save["meta1001_locked"] == false and is_new_save == true:
#				parsed_save["meta1001_locked"] = true
#				tutorial.visible = true
#				new_message_arrival.play()
#				tuto_message_frame.bounce()
#				alt_start_1_current_step += 1
#
#
#
#			#EVERY GAME AFTER 1001 WAS ACHIEVED, EXCEPT TUTORIAL
#			elif parsed_save["ach_queue_dic"]["1001"]["is_queued"] == 2 and is_new_save == true:
#				if alt_start_current_step == 0:
#					alt_1001_start = true
					
	
	if is_new_save == true:
		for x in SaveNum.all_difficulties[str(difficulty)]["perks"]:
			print("dDIFFICULTY MODIFIER 1", x)
			if SaveNum.current_char == 9 and x == "30000":
				pass
				print("dDIFFICULTY MODIFIER 2 passing")
			else:
				add_new_passive_button(x)
				print("dDIFFICULTY MODIFIER 3 adding", x)
		

		early_week_debt_mult += cus_early_week_debt_mult
		week_debt_mult += cus_week_debt_mult
		
		if today_rework_week <= 2:
			week_due_debt *= early_week_debt_mult
		else:
			week_due_debt *= week_debt_mult
		
	
	SaveNum.difficulty = difficulty
	SaveNum.current_char = portrait_id
	
	var jsonstring = JSON.stringify(parsed_save)

	var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
	new_save_file.store_string(jsonstring)  # Writes your clean JSON
	new_save_file.close()
	
	
#	else:
#		show_message("WELCOME TO THE TEAM","HELLO INTERN!\nCONGRATULATIONS ON BECOMING A PART OF THE [b]©THE INSIDERS[/b].\nBUT REMEMBER. YOUR TIME WITH US IS ONLY TEMPORARY. YOU MUST PROVE YOUR WORTH IF YOU WISH TO STAY WITH US.\nHIT THE WEEKLY TARGETS FOR 8 WEEKS, AND ONLY THEN WILL YOUR SEAT BE ENTIRELY YOURS.\n\nGOOD LUCK.", "SUPERVISOR", load("res://Graphics/UI/remakeskillicons/supervisor.png"))
	#SOUND
	
	on_load = false
	
	
	await get_tree().create_timer(Engine.time_scale).timeout
	
	setup_pill_ui()
	
	if is_archived == false:
		format_new_log(tr("AWAITING OPENING BELL..."))
	elif has_won:
		format_new_log(tr("[shake][color=green]CONGRATULATIONS. YOU HAVE BEEN PROMOTED"))
	else:
		format_new_log(tr("[shake][color=firebrick]YOU HAVE BEEN FIRED."))
	
	
	if old_bgm == true:
		trade_bgm.play()
	
	else:
		bgm_in.play()
	
	
	#trade_bgm_2.play()
	if phase == 1:
		lowpass_bgm(20500)
	var tween = self.create_tween()
	tween.tween_property(trade_bgm, "volume_db", 0, 2).from(-5)

	trade_bg_msyncer.start()
	
#	if tutorial.visible == false:
#		start_day_button.grab_focus()
	
#	var connected_joypads = Input.get_connected_joypads()
#
#	if connected_joypads.size() > 0:
#		is_controller = true
#
#		if tutorial.visible == false:
#			start_day_button.grab_focus()
#		else:
#			tutorial_next_button.grab_focus()
	
	
	
	
	#ANIM
	#ap.play("RESET")
	
	#show_message("TEST", "EXAMPLE DESC IS STERUP DNALE DANOE IPSUM LORENDAS DDFNLA EONFD. \n JOWAEN. DFSFJWONFDFENW.", "DEV")
	
	
	
#	if playtime_sec < 5 and playtime_min == 0 and playtime_hr == 0:
#		show_message("NEW BEGINNINGS", "THANK YOU FOR JOINING OUR TRADING SERVICES.\n\nYOUR GOAL IS TO GET RICH, BEAT INFLATION, AND SURVIVE.\nWATCH OUT FOR YOUR STAT BARS, AS ANY ONE REACHING BELOW ZERO WILL MEAN DEATH.\n\nWE WISH YOU BEST OF LUCK.", "TRADEBOT")
	
	self.connect("removed_card", card_delete_audio.play)
	AudioServer.set_bus_volume_db(1, ori_volume)
	
	play_time.start()
	enable_all_skill()
	event_pickers_setup()
	
	
	GodotLogger.info("MAINSCREEN BOOTED", self)
	
	

var disable_ap = false
var alt_1001_start = false
var is_new_save = true

@onready var bgm_in = $SFX/Node/BgmIn
@onready var bgm_out = $SFX/Node/BgmOut
@onready var rand_bgm_1 = $SFX/Node/RandBgm1
@onready var rand_bgm_2 = $SFX/Node/RandBgm2
@onready var rand_bgm_3 = $SFX/Node/RandBgm3
@onready var rand_bgm_4 = $SFX/Node/RandBgm4
@onready var rand_bgm_5 = $SFX/Node/RandBgm5
@onready var rand_bgm_6 = $SFX/Node/RandBgm6
@onready var rand_bgm_7 = $SFX/Node/RandBgm7
@onready var rand_bgm_8 = $SFX/Node/RandBgm8
@onready var rand_bgm_9 = $SFX/Node/RandBgm9
@onready var rand_bgm_10 = $SFX/Node/RandBgm10



func deleted_card():
	card_delete_audio.play()

#################
### SAVE LOAD ###
#################

@onready var next_button_shine = $TradeScreen/play_stop/NextButtonControl/NextButton/NextButtonShine

@onready var start_day_button_shine = $TradeScreen/play_stop/StartButtonContro/StartDayButton/StartDayButtonShine


@onready var play_time = $PlayTime

@onready var sl_script : sl = $SaveLoaderScript

var can_save = true

var is_archived = false
var archive_id : int

func _on_tree_exiting():
	var global_save_data = global_save.new()
		
	var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
	
	var parsed_save = JSON.parse_string(save_file.get_as_text())
	
	save_file.close()
	
	if parsed_save != null:
		
		parsed_save["last_difficulty"] = SaveNum.difficulty
		parsed_save["last_char"] = SaveNum.current_char
		
		var jsonstring = JSON.stringify(parsed_save)

		var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		new_save_file.store_string(jsonstring)  # Writes your clean JSON
		new_save_file.close()
		
	if OS.has_feature("DEMO") == true:
		ach_unlocked(2)
	
	print("??? ON TREE EXITING MAINSCREEN")
#	color_rect.visible = true
#	await get_tree().create_timer(1).finished
	
	if can_save == true:
		#PASS NORMALLY IF NOT GAME OVER, NOT REPLAYING, NOT END OF DEMO
		pass
		
	#ELSE, IF DIR EXISTS, DELETE IT
	elif DirAccess.dir_exists_absolute("user://save" + str(SaveNum.save_number)) == true:
		
			#DirAccess.remove_absolute("user://save" + str(SaveNum.save_number) + "/savegame" + str(SaveNum.save_number) + ".tres")	
		
		var dir = DirAccess.open("user://save" + str(SaveNum.save_number))
		for file in dir.get_files():
			dir.remove(file)
		
			
			
	if shop_loaded == true and can_save == true:
		save()
	
	elif can_save == false and archive_id == 0 and today_rework_day != 1:
		is_archived = true
		#archive_id = int(Time.get_unix_time_from_system())
		
		save()
	
	GodotLogger.info("MAINSCREEN EXITING", self)
	
	
	save_settings()
	
	meta_backup()
	
	#global_save_onsave()

func _on_auto_save_timer_timeout():
	pass
#	sl_script.save_game()
	#sl_script.save_global()

func save():
	if tutorial_enabled == false:
		
		#IF IS GOING TO BE ARCHIVED(GAME ENDED)
		if is_archived == true and archive_id == 0:
			total_play_time += (Time.get_unix_time_from_system() - start_time)
			start_time = Time.get_unix_time_from_system()
			
			archive_id = Time.get_unix_time_from_system()
			var now = Time.get_datetime_dict_from_system(true)
			#var now = Time.get_datetime_dict_from_datetime_string(Time.get_datetime_string_from_system(), false)
			
			
			#ARCHIVE_ID = SAVE NAME = YYYYMMDDHHMMSS
			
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
			
			
			sl_script.save_game()
			sl_script.save_global()
			save_settings()
			global_save_onsave()
			
			new_stock.save_stock_file()
		
		#IF NOT ARCHIVE MODE AT ALL; AKA WHILE GAMEPLAY:
		elif is_archived == false:
			total_play_time += (Time.get_unix_time_from_system() - start_time)
			start_time = Time.get_unix_time_from_system()
		
			sl_script.save_game()
			sl_script.save_global()
			save_settings()
			global_save_onsave()
			
			new_stock.save_stock_file()
		
		#IF IS OPENING THE ALREADY ARCHIVED FILE; NO NEED TO SAVE IN THIS CASE
		else:
			pass
		
func add_match_history():
	if DirAccess.dir_exists_absolute("user://history") == false:
		DirAccess.make_dir_absolute("user://history")

@onready var chart_screen = $TradeScreen/ChartScreen




@onready var stock_list = $TradeScreen/StockList



@onready var spin_box_buy = $TradeScreen/ChartPanel/Order/SpinBoxBuy
@onready var spin_box_sell = $TradeScreen/ChartPanel/Order/SpinBoxSell
@onready var bg = $TradeScreen/BG
@onready var chart_title = $TradeScreen/ChartPanel/ChartTitle

@export var debug = true


var mouse_move = true

#var queue_reenable = false
@onready var click_sfx = $SFX/click_sfx
@onready var view_deck_prev_button = $TradeScreen/MySkills/ViewDeckPrevButton
@onready var view_deck_next_button = $TradeScreen/MySkills/ViewDeckNextButton

@onready var cursor_hide_timer = $CursorHideTimer


func _input(event):
	
	#update_ui()
	
	if event is InputEventJoypadButton or (event is InputEventJoypadMotion and abs(event.axis_value) > 0.2):
		if is_controller == false:
			is_controller = true
			#Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
			print("SWAPPED TO JOYPAD")
		
		cursor_hide_timer.wait_time = 3
		cursor_hide_timer.start()
		
		#IF NO BUTTON IS FOCUSED, THOUGH MENU NAVIGATION BUTTON WAS PRESSED
		if get_viewport().gui_get_focus_owner() == null:
			if event.is_action_pressed("ui_up") or event.is_action_pressed("ui_right") or event.is_action_pressed("ui_down") or event.is_action_pressed("ui_left"):
#				if temp_focus_button.focus_mode == 0:
#					recursive_update_button_focus(self, 2)
#					temp_focus_button.grab_focus()
#				else:
				
				
				if back_to_home_button.focus_mode == 0:
					if tutorial_enabled == false and setting_coverer_trade.visible == false and giveup_screen.visible == false and victory_screen.visible == false and game_over_screen.visible == false:
						recursive_update_button_focus(self, 2)
				if queued_skills.get_child(0) is MySkillButton:
					if queued_skills.get_child(0).myindex != null:
						queued_skills.get_child(0).grab_focus()
					else:
						move_mode_button.grab_focus()
						
				else:
					temp_focus_button.grab_focus()
			
	elif event is InputEventKey or event is InputEventMouseButton or event is InputEventScreenTouch or event is InputEventScreenDrag or (event is InputEventMouseMotion and event.relative.length() > 2.0):	
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		cursor_hide_timer.stop()
	#elif event is InputEventKey or (event is InputEventMouseMotion and event.relative.length() > 2.0) or event is InputEventMouseButton or event is InputEventMouseMotion:
		
#		if is_controller == true:
#			is_controller = false
#			print("SWAPPED TO KEYMOU")
#
		
#	elif event is InputEventScreenTouch or event is InputEventScreenDrag:
#		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
#		print("SWAPPED TO TOUCH")
		
	#CONTROLLER SETTINGS
	
	if event.is_action_pressed("ControllerPill"):
		if pill_hbox.get_child_count() > 0:
			if pill_hbox.get_child(pill_hbox.get_child_count() - 1) is pill:
				pill_hbox.get_child(pill_hbox.get_child_count() - 1).focus_button.grab_focus()
				
	if event.is_action_pressed("ControllerRt"):
		if next_button_control.visible == true:
			if next_button.disabled == false:
				next_button.grab_focus()
		elif start_day_button.visible == true:
			if start_day_button.disabled == false:
				start_day_button.grab_focus()
				
	if event.is_action_pressed("ControllerModif"):
		if (remove_mode_button.has_focus() == false and merge_mode_button.has_focus() == false) or (move_mode_button.has_focus() == true and merge_mode_button.visible == false):
			remove_mode_button.grab_focus()
			#print("&&&&&&&&1")
		elif remove_mode_button.has_focus() == true and merge_mode_button.visible == false:
			move_mode_button.grab_focus()
			#print("&&&&&&&&2")
		elif remove_mode_button.has_focus() == true and merge_mode_button.visible == true:
			merge_mode_button.grab_focus()
			#print("&&&&&&&&3")
		elif merge_mode_button.has_focus() == true:
			move_mode_button.grab_focus()
			#print("&&&&&&&&4")
		elif move_mode_button.has_focus() == true:
			remove_mode_button.grab_focus()
			#print("&&&&&&&&5")
		
#		if merge_mode_button.visible == true:
#			merge_mode_button.grab_focus()
#		else:
#			move_mode_button.grab_focus()
	
	if event.is_action_pressed("ControllerDeck"):
		if all_cards_button.visible == true:
			all_cards_button.grab_focus()
		elif remaining_cards_button.visible == true:
			remaining_cards_button.grab_focus()
		elif discard_cards_button.visible == true:
			discard_cards_button.grab_focus()
		
	if event.is_action_pressed("ControllerX"):
		if button_controls.visible == true:
			buy_queued_button.grab_focus()
	
	if event.is_action_pressed("ControllerY"):
		if skip_round_button.visible == true:
			skip_round_button.grab_focus()
		elif short_queued_button.visible == true:
			short_queued_button.grab_focus()
	
	if event.is_action_pressed("ControllerHome"):
		_on_back_to_home_button_pressed()
	if event.is_action_pressed("ControllerSettings"):
		_on_settings_button_pressed()
	if event.is_action_pressed("ControllerReplay"):
		_on_surrender_button_pressed()
	
	
	if Input.is_action_just_pressed("ControllerAltNext", false):
		if view_deck_next_button.disabled == false:
			_on_view_deck_next_button_pressed()
			
	if Input.is_action_just_pressed("ControllerAltPrev", false):
		if view_deck_next_button.disabled == false:
			_on_view_deck_prev_button_pressed()
			
	
	if event.is_action_pressed("ControllerCancel"):
		if setting_coverer_trade.visible == true:
			_on_setting_coverer_trade_pressed()
		elif giveup_screen.visible == true:
			_on_giveup_coverer_pressed()
		elif deck_display_holder.get_child_count() > 0:
			temp_chart.visible = false
			deck_display_holder.get_child(0).queue_free()
		elif hand_mode_norm == false:
			hand_mode_norm = true
			
	
			
	if event is InputEventMouseMotion:
#		if queue_reenable == true:
#			#enable_all_skill()
#			queue_reenable = false
		
		if mouse_move == true:
			var drag_mult = 0.05
			main_camera.drag_horizontal_offset =  (1*drag_mult)*((main_camera.global_position.x - get_global_mouse_position().x) - 640)/ (-640 - 640)-(0.5*drag_mult)
			main_camera.drag_vertical_offset = (1*drag_mult)*((main_camera.global_position.y - get_global_mouse_position().y) - 180)/ (-180 - 180)-(0.5*drag_mult)
			
			no_shake_camera.drag_horizontal_offset =  (1*drag_mult)*((no_shake_camera.global_position.x - get_global_mouse_position().x) - 640)/ (-640 - 640)-(0.5*drag_mult)
			no_shake_camera.drag_vertical_offset = (1*drag_mult)*((no_shake_camera.global_position.y - get_global_mouse_position().y) - 180)/ (-180 - 180)-(0.5*drag_mult)
			#((main_camera.global_position - get_global_mouse_position()) - 640)/ (-640 - 640)
			#360
			
		if mouse_in_chart == true:
			set_mouse_price()
		
	
			
#			if is_play_queued == false:
#		if play_button.button_pressed == true:
#			play_button.button_pressed = false
#		elif play_button.button_pressed == false:
#			play_button.button_pressed = true
#
	if event.is_action_pressed("left_click"):
		spin_box_buy.get_line_edit().release_focus()
		spin_box_sell.get_line_edit().release_focus()
			
		set_mouse_price()
		
		if mouse_in_buy_button == false:
			if buy_button_tooltip_holder.get_child_count() > 0:
				for x in buy_button_tooltip_holder.get_child_count():
					buy_button_tooltip_holder.get_child(x).queue_free()
			
			highlight_trade_button.visible = false
		
		if mouse_in_skip_button == false:
			if skip_button_tooltip_holder.get_child_count() > 0:
				for x in skip_button_tooltip_holder.get_child_count():
					skip_button_tooltip_holder.get_child(x).queue_free()
			
			highlight_skip_button.visible = false
		
		if mouse_in_short_button == false:
			if short_button_tooltip_holder.get_child_count() > 0:
				for x in short_button_tooltip_holder.get_child_count():
					short_button_tooltip_holder.get_child(x).queue_free()
			
			highlight_short_button.visible = false
			
#	if event.is_action_released("left_click"):
#
#
	if event.is_action_pressed("right_click"):
		hand_mode_norm = true
		
		if mouse_in_buy_button == false:
			if buy_button_tooltip_holder.get_child_count() > 0:
				for x in buy_button_tooltip_holder.get_child_count():
					buy_button_tooltip_holder.get_child(x).queue_free()
			
			highlight_trade_button.visible = false
		
		if mouse_in_skip_button == false:
			if skip_button_tooltip_holder.get_child_count() > 0:
				for x in skip_button_tooltip_holder.get_child_count():
					skip_button_tooltip_holder.get_child(x).queue_free()
			
			highlight_skip_button.visible = false
		
		if mouse_in_short_button == false:
			if short_button_tooltip_holder.get_child_count() > 0:
				for x in short_button_tooltip_holder.get_child_count():
					short_button_tooltip_holder.get_child(x).queue_free()
			
			highlight_short_button.visible = false
	
	var replay_pressed = false
	var replay_timer_tween
	
	
	if event.is_action_pressed("REPLAY") and has_won == false and game_over_triggered == false:
		giveup_screen.visible = true
		
	
	if debug == true:
		
		if event.is_action_pressed("ui_up"):
			#week_due_debt += 10000
			
			Steam.clearAchievement("ACH_STARTGAME")
			Steam.storeStats()
			
			tokens += 500
			#cursed_shop_chance = 100
#			if cursed_shop_chance == 100:
#				cursed_shop_chance = 0
#			else:
#				cursed_shop_chance = 100
#			if rare_shop_chance == 100:
#				rare_shop_chance = 15
#			else:
#				rare_shop_chance = 100
			
			#chart_title.add_theme_font_size_override("normal_font_size", chart_title.get_theme_font_size())
		if event.is_action_pressed("ui_down"):
			#print("MY SEED IS " + str(seedtouse))
			balance *= 100
		
		if event.is_action_pressed("ui_right"):
			
			#victory_day = 29
			#today_rework_day = 74
#
			if end_day_shop != null:
				end_day_shop._on_reroll_event_button_pressed(true)

			else:
				ach_unlocked(8)
				ach_unlocked(9)
				ach_unlocked(10)
				ach_unlocked(11)
#				full_deck[str(randi_range(100000,10000000000))] = {
#					"index": int(2103),
#					"stack": 100000,
#					"tags": {},
#					"level": 10
#				}
#
#				full_deck[str(randi_range(100000,10000000000))] = {
#					"index": int(2129),
#					"stack": 100000,
#					"tags": {},
#					"level": 10
#				}
				
#
#
#			full_deck[str(randi_range(100000,10000000000))] = {
#				"index": int(1111),
#				"stack": 100000,
#				"tags": {},
#				"level": 10
#
#			}
#
			
			#balance /= 2
			#max_pill -= 2
#			tutorial_enabled = false
#			tuto_current_step = 0
#			tutorial.unhighlight_nodes()
#			tutorial.visible = false
#			#ap.play("shop_trigger_on_blackout")
#			var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
#
#			var parsed_save = JSON.parse_string(save_file.get_as_text())
#
#			save_file.close()
#
#			parsed_save["ach_queue_dic"]["1001"]["is_queued"] = 1
#			parsed_save["ach_queue_dic"]["1002"]["is_queued"] = 1
#
#			ap.play("shop_trigger_on_blackout_off")
#
#			var jsonstring = JSON.stringify(parsed_save)
#
#			var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
#			new_save_file.store_string(jsonstring)  # Writes your clean JSON
#			new_save_file.close()
#
			
				#game_over("TEST")
				
		if event.is_action_pressed("ui_left"):
			card_modif_mult += 10
			#end_day_shop._on_reroll_event_button_pressed(true)
			
			
			
#			discard_button_text.text = "[center]GONNA SKIP"
#			#adjust_font_size_multline(discard_button_text, 32)
#
#			deal_button_text.text = "[center]AWNWSFFOSNO"
#			#adjust_font_size_multline(deal_button_text, 32)
#
#			adjust_font_size_multline(deal_button_text, 32, 8, 7, 35)
#			adjust_font_size_multline(discard_button_text, 32, 8, 1, 35)
#			#adjust_font_size_multline(short_button_text, 32, 8, 6)
#
#
#			cash_text.text = "$" + str(format_number_big(balance))
#
#			cash_text.text = loc_currency(cash_text.text)
#
#			if cursed_shop_chance != 100:
#				cursed_shop_chance = 100
#			else:
#				cursed_shop_chance = 0
			#skill_slot -= 1
#			var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)	
#
#			var parsed_save = JSON.parse_string(save_file.get_as_text())
#
#			save_file.close()
#
#			parsed_save["ach_queue_dic"]["1001"]["is_queued"] = 0
#
#			ap.play("shop_trigger_on_blackout_off")
#
#			var jsonstring = JSON.stringify(parsed_save)
#
#			var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
#			new_save_file.store_string(jsonstring)  # Writes your clean JSON
#			new_save_file.close()
			#ap.play("shop_trigger_on_blackout_off")
		
		
		if event.is_action_pressed("Play"):
			if Engine.time_scale == 1:
				Engine.time_scale = 8
				ap.speed_scale /= 8
				newday_animation.speed_scale /= 8
				animation_player_full_loop.speed_scale = 1/8
				screenshake_animation.speed_scale = 1/8
				var bg_shader = bg.material
				bg_shader.set("shader_parameter/spin_speed" , 10/8)
				
				
				
			else:
				Engine.time_scale = 1
				ap.speed_scale = 1
				newday_animation.speed_scale = 1
				animation_player_full_loop.speed_scale = 1
				screenshake_animation.speed_scale = 1
				var bg_shader = bg.material
				bg_shader.set("shader_parameter/spin_speed" , 10)
				

#
@onready var wishlist_title = $TradeScreen/Wishlist/WishlistTag/WishlistTitle

var all_stocks : Array[stock]



@onready var stock_label_list = $TradeScreen/Wishlist/StockLabelList


@onready var select_stock_button = $TradeScreen/Wishlist/SelectStockButton


@onready var stock_wl_name = $TradeScreen/Wishlist/SelectStockButton/StockWLName
@onready var simple_ting_audio = $SFX/simpleTingAudio
@onready var buy_sfx = $SFX/buy_sfx
@onready var nobuy_sfx = $SFX/nobuy_sfx

@onready var wishlist_shine = $TradeScreen/Wishlist/WishlistTag/WishlistShine

#MODIFY THIS TO CHANGE MAX STOCK COUNT IN PLAY
const max_stock_count = 5

var max_stock_current = 5:
	set(value):
		max_stock_current = value
		#wishlist_title.text = tr("WISHLISTS ") + str(all_stocks.size()) + "/" + str(max_stock_current)
		
#		if all_stocks.size() < max_stock_current:
#			wishlist_shine.visible = true
#		else:
#			wishlist_shine.visible = false
			
			
func _on_wishlist_add_button_pressed():
	if all_stocks.size() < max_stock_current:


		simple_ting_audio.play()
		add_new_stock()
		
		for x in 4:
			if unplayable == false:
				if is_play_queued == false:
					if play_button.button_pressed == true:
						play_button.button_pressed = false
					elif play_button.button_pressed == false:
						play_button.button_pressed = true
			
			await get_tree().create_timer(0.1).timeout
			
		
		refresh_visible_stocks()
		update_ui()


	else:
		nobuy_sfx.play()

var zoom_level = 1

var stock_button_array : Array



var new_stock : stock

func add_new_stock(rand_id = 0, stock_name = "", stock_color = "", stock_day = 0, price_multiplier = 0, seperator_days = []):
	
	#print("oadfoasnfsofsd")
	
	#SECTOR CHANCE SETUP
	setup_sector_chance()
	
	if all_stocks.size() < max_stock_count:
		
		
		
		var new = load("res://stock.tscn")
		new_stock = new.instantiate()
		new_stock.main_screen = self
		
		new_stock.seperator_days = seperator_days
		
		
		if rand_id == 0:
			pass
			
		elif rand_id != 0:
			new_stock.rand_id = rand_id
			#CHANGE CHECKING FILE TO BE IN ACCORDANCE WITH SAVE NAME AND STOCK ID.
			if is_archived == false and FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/" + str(rand_id) + ".save") == true:
				#var stock_data : SaveStockData = SafeResourceLoader.load("user://save" + str(SaveNum.save_number) + "/" + str(rand_id) + ".save")
				
				

				var stocksavefile = FileAccess.open("user://save" + str(SaveNum.save_number) + "/" + str(rand_id) + ".save", FileAccess.READ)
		
				var parsed_stock_data = JSON.parse_string(stocksavefile.get_as_text())
				
				stocksavefile.close()
				
				new_stock.my_data = parsed_stock_data["stock_data_dic"]
			
			
			
			elif is_archived == true:
				var stocksavefile = FileAccess.open("user://archive/" + str(archive_id) + "/" + str(rand_id) + ".save", FileAccess.READ)
		
				var parsed_stock_data = JSON.parse_string(stocksavefile.get_as_text())
				
				stocksavefile.close()
				
				new_stock.my_data = parsed_stock_data["stock_data_dic"]
		
				
		if price_multiplier != 0:
			new_stock.price_multiplier = price_multiplier
		if stock_name != "":
			new_stock.full_name = stock_name
		if stock_color != "":
			new_stock.my_color = stock_color
		
		stock_list.add_child(new_stock)
		selected_stock = new_stock
		
		new_stock.global_position = stock_list.global_position
		
		new_stock.bars_holder.scale *= zoom_level
		
		
		
		
		new_stock.gen_finished = true
		var random_pass_date
		
		if stock_day == 0:
			random_pass_date = 30
			
			
			
		else:
			new_stock.add_bar(stock_day-1)
			random_pass_date = new_stock.day - 1
		
		all_stocks += [new_stock]
		
#		if all_stocks.size() < max_stock_current:
#			wishlist_shine.visible = true
#		else:
#			wishlist_shine.visible = false
#

		
#		if stock_label.visible == false:
#			stock_label.visible = true
#			stock_label.text = str(new_stock.full_name)
#
#			select_stock_button.connected_stock = new_stock
			
		var new_stock_button : SelectStockButton = select_stock_button.duplicate()
		var new_stock_label : RichTextLabel = new_stock_button.get_child(0)
		
		
		
		stock_label_list.add_child(new_stock_button)
		new_stock_button.visible = true
		new_stock.my_connected_button = new_stock_button
		
		new_stock_button.connected_stock = new_stock
		
		#SETUP STOCK INFO
		new_stock_button.update_labels()
		#new_stock_label.text = "[color=" + str(new_stock.my_color) + "]" + str(new_stock.full_name)
		
		stock_button_array += [new_stock_button]
		
		new_stock_button.button_pressed = true
		
		if playtime_sec < 1 and playtime_min == 0 and playtime_hr == 0:
			pass
		
		
		if shop_loaded == false and game_just_started == true:
			stock_list.visible = false
		
		#print("end day percent change is ", snapped(((new_stock.my_data[str(new_stock.day + bars_until_day_end)]["Close"] - new_stock.my_data[str(new_stock.day)]["Close"])/new_stock.my_data[str(new_stock.day)]["Close"]) * 100, 1))
#		else:
#			if rand_id == 0:
#
#				var gain = snapped(((new_stock.my_data[str(new_stock.day)]["Close"] - new_stock.my_data[str(new_stock.day - 30)]["Close"])/new_stock.my_data[str(new_stock.day)]["Close"]) * 100, 1)
#				var gain2 = snapped(((new_stock.my_data[str(new_stock.day)]["Close"] - new_stock.my_data[str(new_stock.day - 100)]["Close"])/new_stock.my_data[str(new_stock.day)]["Close"]) * 100, 1)
#				var gain3 = snapped(((new_stock.my_data[str(new_stock.day)]["Close"] - new_stock.my_data[str(new_stock.day - random_pass_date)]["Close"])/new_stock.my_data[str(new_stock.day)]["Close"]) * 100, 1)
#				var message = ""
#				var desc1 = ""
#				var desc2 = ""
#				var desc3 = ""
#
#				if gain >= 0: 
#					desc1 = "[color=" + str(new_stock.my_color) + "]" + str(new_stock.full_name) + "[/color] HAS BEEN ADDED TO YOUR WISHLIST.\n\n" + str(new_stock.full_name) + " HAS GAINED [color=green]+" + str(gain) + "%[/color] OVER THE PAST 30 DAYS." 
#				else:
#					desc1 = "[color=" + str(new_stock.my_color) + "]" + str(new_stock.full_name) + "[/color] HAS BEEN ADDED TO YOUR WISHLIST.\n\n" + str(new_stock.full_name) + " HAS LOST [color=firebrick]" + str(gain) + "%[/color] OVER THE PAST 30 DAYS." 
#
#				if gain2 >= 0: 
#					desc2 = "\n" + str(new_stock.full_name) + " HAS GAINED [color=green]+" + str(gain2) + "%[/color] OVER THE PAST 100 DAYS." 
#				else:
#					desc2 = "\n" + str(new_stock.full_name) + " HAS LOST [color=firebrick]" + str(gain2) + "%[/color] OVER THE PAST 100 DAYS." 
#				if gain3 >= 0: 
#					desc3 = "\n" + str(new_stock.full_name) + " HAS GAINED [color=green]+" + str(gain3) + "%[/color] OVER THE PAST " + str(random_pass_date) + " DAYS." 
#				else:
#					desc3 = "\n" + str(new_stock.full_name) + " HAS LOST [color=firebrick]" + str(gain3) + "%[/color] OVER THE PAST " + str(random_pass_date) + " DAYS." 
#
#				message += desc1
#				message += desc2
#				message += desc3
#
#				show_message("NEW WISHLIST", message, "TRADEBOT")
			
			
	#wishlist_title.text = tr("WISHLISTS ") + str(all_stocks.size()) + "/" + str(max_stock_current)
	
func update_wishlist():
	var numb = 0
	var current_button : SelectStockButton
	
	for x in stock_button_array.size():
		if stock_button_array[numb] != null:
			current_button = stock_button_array[numb]
			current_button.update_labels()
			if current_button.connected_stock == selected_stock:
				current_button.button_pressed = true
			else:
				current_button.button_pressed = false
		
			numb += 1
		else:
			print("error: no stock button in index:" + str(numb))
			#print(stock_button_array)
		

func update_wishlist_tooltip():
	var numb = 0
	var current_button : SelectStockButton
	
	for x in stock_button_array.size():
		current_button = stock_button_array[numb]
		
		current_button.update_tooltip()
			
		numb += 1

func refresh_visible_stocks():
	var current_stock : stock
	var current_stock_numb = 0
	
	for x in all_stocks.size():
		current_stock = all_stocks[current_stock_numb]
		
		if current_stock == selected_stock:
			current_stock.visible = true
		else:
			current_stock.visible = false
		
		current_stock_numb += 1
		
		
	pass
	
	

####################################################################

@onready var price_desc = $TradeScreen/PriceData/PriceDesc

@onready var price_var_frame = $TradeScreen/Control/AssetVars/PriceVar/PriceVarFrame

signal price_rise
signal price_fall

@onready var price_warning = $TradeScreen/Control/AssetVars/PriceVar/PriceVarFrame/PriceWarning
@onready var price_warning_tooltip = $TradeScreen/Control/AssetVars/PriceVar/PriceVarFrame/PriceWarning/PriceWarningTooltip
@onready var price_warning_text = $TradeScreen/Control/AssetVars/PriceVar/PriceVarFrame/PriceWarning/PriceWarningTooltip/Control/TutoMessageFrame/Desc/DescFrame/PriceWarningText



var current_price = 0 :
	set(value):
		
		if current_price != value:
			price_var_frame.bounce()
		
		if current_price < value:
			price_rise.emit()
		else:
			price_fall.emit()
		
		
		if current_price > 10 and value <= 10:
			ach_unlocked(2)
			set_achievement("ACH_ULC_HAND")
			
		current_price = value
		
		if current_price > 0.01:
			current_price = snapped(current_price, 0.01)

		
		var diff : float = ((current_price - opening_price) / opening_price) * 100
		diff = snappedf(diff, 0.1)
		
		if diff > 0 and diff < 999999999:
			price_var_text.text = "[right]$" + str(current_price)
		elif diff < 0:
			price_var_text.text = "[right]$" + str(current_price)
		else:
			price_var_text.text = "[right]$" + str(current_price)
			
		if current_price >= 99.98 and current_price <= 100.02:
			price_var_text.text = "[right]$100"
		
		price_var_text.text = loc_numbers(price_var_text.text)
		price_var_text.text = loc_currency(price_var_text.text)
		
		if current_price >= pow(10, 305):
			price_var_text.text = "[right]$" + str(INF)
			
			
		adjust_font_size(price_var_text, 25, 12, 9)
		
		
		setup_spinbox_buy()
		set_mouse_price()

	
		total_assets = ((asset_modifier + share_stack) * current_price)
		
		var current_total = total_assets  + balance
		gain_percent = ((current_total - day_start_grand_total) / day_start_grand_total) * 100
		
		if portrait_id != 9:
			if current_price >= 1000:
				price_warning.visible = true
				price_var_text.add_theme_color_override("default_color", Color(1,0,0,0.79))
				price_warning_text.text = tr("PRICE IS HIGHER THAN $1,000!
YOU MAY NOT BE ABLE TO BUY ADDITIONAL STOCKS")
		
			elif current_price >= 500:
				price_warning.visible = true
				price_var_text.add_theme_color_override("default_color", Color(1,1,0,0.79))
				price_warning_text.text = tr("PRICE IS HIGHER THAN $500!
YOU WILL NOT BE ABLE TO BUY STOCKS IF PRICE IS HIGHER THAN YOUR BALANCE")
			
			elif current_price <= 0.0000001001:
				price_warning.visible = true
				price_var_text.add_theme_color_override("default_color", Color(1,0,0,0.79))
				price_warning_text.text = tr("PRICE IS TOO LOW!
YOU WILL NOT BE ABLE TO LOWER THE PRICE ANY FURTHER THAN THIS.")
				
			else:
				price_warning.visible = false
				price_var_text.add_theme_color_override("default_color", Color(0.58,0.71,0.98,0.79))
			
		
		
			
func _on_price_warning_mouse_entered():
	price_warning_tooltip.visible = true


func _on_price_warning_mouse_exited():
	price_warning_tooltip.visible = false


		
		
#HIDDEN MODIFIER THAT EDITS TOTAL ASSETS
#total_assets = (asset_modifier + share_stack) * current_price

var asset_modifier : float = 0:
	set(value):
		asset_modifier = value
		
#		if asset_modifier < 0:
#			asset_modifier *= -1
#
#		total_assets = ((asset_modifier + share_stack) * current_price)
#
#		var current_total = total_assets + balance
#		gain_percent = ((current_total - day_start_grand_total) / day_start_grand_total) * 100
#
#		print("///ASSET MODIFIER IS ", asset_modifier)
#
var selected_stock : stock = null:
	set(value):
		if on_load == false and selected_stock != null:
			selected_stock.bars.invisble_lines()
		
		selected_stock = value
		if on_load == false and selected_stock != null:
			selected_stock.bars.visble_lines()
		update_wishlist()
		if selected_stock != null:
			setup_spinbox_sell()
			


func update_price_data():
	var open_txt = "open: " + str(snapped(selected_stock.my_data[str(selected_stock.selected_day)]["Open"], 0.01))
	var close_txt = "close: " + str(selected_stock.my_data[str(selected_stock.selected_day)]["Close"])
	
	var high_txt = "high: " + str(snapped(selected_stock.my_data[str(selected_stock.selected_day)]["High"], 0.01))
	var low_txt = "low: " + str(snapped(selected_stock.my_data[str(selected_stock.selected_day)]["Low"],0.01))
	
	var current_txt = "CURRENT PRICE: " + str(snapped(selected_stock.my_data[str(selected_stock.selected_day)]["Close"],0.01))
	

	if selected_stock.my_data[str(selected_stock.day)]["Close"]*selected_stock.price_multiplier < 0.001:
		current_price = snapped(selected_stock.my_data[str(selected_stock.day)]["Close"]*selected_stock.price_multiplier,0.000000001)
	elif selected_stock.my_data[str(selected_stock.day)]["Close"]*selected_stock.price_multiplier < 1:
		current_price = snapped(selected_stock.my_data[str(selected_stock.day)]["Close"]*selected_stock.price_multiplier,0.0001)
	else:
		current_price = snapped(selected_stock.my_data[str(selected_stock.day)]["Close"]*selected_stock.price_multiplier,0.01)
	
	
	var diff_txt = "-"
	
	if selected_stock.day > 1:
		if selected_stock.my_data[str(selected_stock.selected_day)]["Close"] > selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"]:
			diff_txt = "[color=red](+" + str(snapped(((selected_stock.my_data[str(selected_stock.selected_day)]["Close"] - selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"])/selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"])*100 , 0.01)) + "%)[/color]"
		else:
			diff_txt = "[color=blue](" + str(snapped(((selected_stock.my_data[str(selected_stock.selected_day)]["Close"] - selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"])/selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"])*100 , 0.01)) + "%)[/color]"

	
	price_desc.text = str(open_txt) + "\n" + str(close_txt) + "\n" + str(high_txt) + "\n" + str(low_txt) + "\n" + str(current_txt) + "\n" + str(diff_txt)



###################################################################

#COUNT IN LABEL FOR TWEEN

func count_in_label(target_numb : float, target_label : RichTextLabel):
	
	target_label.text = str(snapped(target_numb, 0.01))



@onready var balance_text = $ProfileScreen/Profile/BalanceText

func count_balance(target_numb : float):
	balance_desc.text = "BALANCE: $" + str(format_number_big(snapped(target_numb, 0.01)))
	balance_text.text = "BALANCE: $" + str(format_number_big(snapped(target_numb, 0.01)))
	
#	if target_numb < 1_000_000:
#		cash_text.text = "[right]$" + str(format_number_big(target_numb))
#	else:
	cash_text.text = "$" + str(format_number_big(target_numb))
	
	cash_text.text = loc_currency(cash_text.text)
	
	balance_desc.shake()

@export var balance : float = 1000 :
	set(value):
		
		
		
		var balance_tween = self.create_tween()
		balance_tween.tween_method(self.count_balance, snapped(balance, 0.1), snapped(value, 0.01), 0.5)
				
		
		
		balance = value
		
		if is_nan(balance) == true or balance >= pow(10, 301):
			balance = INF
			
		
		balance_text.text = "CASH: $" + str(format_number_big(snapped(balance, 0.01)))
		balance_desc.text = str(format_number_big(snapped(balance, 0.01)))
		
		balance_desc.text = loc_currency(balance_desc.text)
		
		
		
		setup_spinbox_buy()
		update_total_value()
		
		
		total_assets = ((asset_modifier + share_stack) * current_price)
		
		var current_total = total_assets  + balance
		gain_percent = ((current_total - day_start_grand_total) / day_start_grand_total) * 100
		
		
		print("balance is ", balance)
		
		if balance == INF:
			set_achievement("ACH_INF")
		
#var shares = 0
#var equity = 0
#
#var amount_bought = 0
#
#var avg_cost = 0
#var total_return = 0
#var return_percentage = 0


@onready var balance_desc = $TradeScreen/BalanceSheet/Control/BalanceDesc


@onready var trading_share_count = $TradeScreen/BalanceSheet/TradingShareCount

@onready var positions_desc = $TradeScreen/PositionsDesc


########UNDO TIL HERE


func update_balance_data():
	var shares_txt = "SHARES: " + str(selected_stock.shares)
	
	selected_stock.equity = selected_stock.shares * current_price
	selected_stock.total_return = snapped(selected_stock.equity - selected_stock.amount_bought, 0.01)
	#selected_stock.return_percentage = snapped(((selected_stock.equity - selected_stock.amount_bought)/selected_stock.amount_bought)*100, 0.01)
	
	var equity_txt = "EQUITY: " + str(selected_stock.equity)
	
	var amount_bought_txt = "AMOUNT BOUGHT: " + str(selected_stock.amount_bought)
	var avg_cost_txt = "AVERAGE COST: " + str(selected_stock.avg_cost)
	
	var total_return_txt
	if selected_stock.total_return >= 0:
		total_return_txt = "[color=red]TOTAL RETURN: +" + str(selected_stock.total_return) + "(" + str(selected_stock.return_percentage) + "%)"
	else:
		total_return_txt = "[color=blue]TOTAL RETURN: " + str(selected_stock.total_return) + "(" + str(selected_stock.return_percentage) + "%)"
	
	#var balance_txt = "BALANCE: " + str(snapped(balance,0.01))
	
	positions_desc.text = str(shares_txt) + "\n" + str(equity_txt) + "\n" + str(amount_bought_txt) + "\n" + str(avg_cost_txt) + "\n" + str(total_return_txt) + "\n"
	#balance_desc.text = str(balance_txt)
	


func format_number_vanilla(n: float) -> String:
	n = snapped(n, 1.0)
	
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
	
	formatted_number = loc_numbers(formatted_number)
	
	return formatted_number

func format_number_big(n: float) -> String:
#	var inf : float = 1_000_000_000_000_000_000_000_000_000_000_000_000.00
#	var dec : float = 1_000_000_000_000_000_000_000_000_000_000_000.00
#	var non : float = 1_000_000_000_000_000_000_000_000_000_000.00
#	var oct : float = 1_000_000_000_000_000_000_000_000_000.00
#	var sept : float = 1_000_000_000_000_000_000_000_000.00
#	var sex : float = 1_000_000_000_000_000_000_000.00
#	var qi : float = 1_000_000_000_000_000_000
#
##	if n > inf:
##		# ran for every number <n> greater or equal to a trillion
##
##		var i:float = snapped(float(n)/inf, .01)
##		return str(i).replace(",", ".") + "..?"
##
#
#	if n > dec:
#		# ran for every number <n> greater or equal to a trillion
#		var i:float = snapped(float(n)/dec, .01)
#		return str(i).replace(",", ".") + "D"
#
#
#	elif n > non:
#		# ran FOR EACH number <n> greater or equal to a trillion
#		var i:float = snapped(float(n)/non, .01)
#		return str(i).replace(",", ".") + "N"
#
#
#	elif n > oct:
#		# ran for every number <n> greater or equal to a trillion
#		var i:float = snapped(float(n)/oct, .01)
#		return str(i).replace(",", ".") + "o"
#
#
#	elif n > sept:
#		# ran for every number <n> greater or equal to a trillion
#		var i:float = snapped(float(n)/sept, .01)
#		return str(i).replace(",", ".") + "Sp"
#
#
#	elif n >= sex:
#		# ran for every number <n> greater or equal to a trillion
#		var i:float = snapped(float(n)/sex, .01)
#		return str(i).replace(",", ".") + "S"
#
#	elif n >= qi:
#		# ran FOR EACH number <n> greater or equal to a trillion
#		var i:float = snapped(float(n)/qi, .01)
#		return str(i).replace(",", ".") + "Qi"
#
#
#	elif n >= 1_000_000_000_000_000:
#		# ran FOR EACH number <n> greater or equal to a trillion
#		var i:float = snapped(float(n)/1_000_000_000_000_000, .01)
#		return str(i).replace(",", ".") + "Q"
	
	var to_return = ""
	
	if n == INF:
		return "INF"
	
	elif n >= 1_000_000_000_000_000.0:
		var digits = str(n).length() - 1
		var roundby = 1

		for x in digits - 3:
			roundby *= 10

		var rounded_numb = snappedf(n, roundby)

		print("nnnnnnnnnn " , n)
		
		var firstpart = str(n).left(1)
		print("firstpart 1 " , n)
		
		if str(n)[1] != "0" or str(n)[2] != "0":
			firstpart += "."
			firstpart += str(n)[1]
			print("firstpart 2 " , str(n)[2])
			
			if str(n)[2] != "0":
				firstpart += str(n)[2]
				print("firstpart 3 " , str(n)[3])
			
		to_return = firstpart + "E" + str(digits)
	
	
	elif n >= 1_000_000_000_000:
		# ran FOR EACH number <n> greater or equal to a trillion
		var i:float = snapped(float(n)/1_000_000_000_000, .01)
		to_return =  str(i).replace(",", ".") + "T"
	elif n >= 1_000_000_000:
		# ran FOR EACH number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 Billion
		var i:float = snapped(float(n)/1_000_000_000, .01)
		to_return =  str(i).replace(",", ".") + "B"
	elif n >= 1_000_000:
		# ran FOR EACH number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000_000, .01)
		to_return =  str(i).replace(",", ".") + "M"
	
	elif n < 1_000_000 and n > -1_000_000:
		n = snapped(n, 1.0)
		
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
		
		to_return =  formatted_number
	
	elif n <= -1_000_000 and n > -1_000_000_000:
		# ran FOR EACH number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000_000, .01)
		to_return =  str(i).replace(",", ".") + "M"
	
	elif n <= -1_000_000_000 and n > -1_000_000_000_000:
		# ran FOR EACH number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000_000_000, .01)
		to_return =  str(i).replace(",", ".") + "B"
	
	elif n <= -1_000_000_000_000 and n > -1_000_000_000_000_000:
		# ran FOR EACH number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000_000_000_000, .01)
		to_return =  str(i).replace(",", ".") + "T"
		
	elif n <= -1_000_000_000_000_000.0:
		# ran FOR EACH number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var digits = str(-n).length() - 1
		var roundby = 1

		for x in digits - 3:
			roundby *= 10

		var rounded_numb = snappedf(-n, roundby)

		var firstpart = str(-n).left(1)
		
		if str(n)[-1] != "0" or str(-n)[2] != "0":
			firstpart += "."
			firstpart += str(-n)[1]
			
			if str(-n)[2] != "0":
				firstpart += str(-n)[2]
			
		to_return =  "-" + firstpart + "E" + str(digits)
	
	
	
	
	
	
	
	else:
		# ran otherwise
		to_return = str(n)
		
	to_return = loc_numbers(to_return)
	return to_return
	
	
func format_number_big_with_k(n: int) -> String:
	
	var to_return = ""
	
	if n >= 1_000_000_000_000:
		# ran FOR EACH number <n> greater or equal to a trillion
		var i:float = snapped(float(n)/1_000_000_000_000, .01)
		to_return =  str(i)#.replace(",", ".") + "T"
	elif n >= 1_000_000_000:
		# ran FOR EACH number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 Billion
		var i:float = snapped(float(n)/1_000_000_000, .01)
		to_return =  str(i).replace(",", ".") + "B"
	elif n >= 1_000_000:
		# ran FOR EACH number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000_000, .01)
		to_return =  str(i).replace(",", ".") + "M"
	
	elif n >= 1_000:
		# ran FOR EACH number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000, .01)
		to_return =  str(i).replace(",", ".") + "K"
	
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
		
		to_return =  formatted_number
	
	elif n <= -1_000_000:
		# ran FOR EACH number <n> smaller than 1 trillion BUT
		# still greater or equal to 1 million
		var i:float = snapped(float(n)/1_000_000, .01)
		to_return =  str(i).replace(",", ".") + "M"
	else:
		# ran otherwise
		to_return =  str(n)
	
	
	to_return = loc_numbers(to_return)
	
	return to_return
	
func format_number_small(number: int) -> String:
	# Handle negative numbers by adding the "minus" sign in advance, as we discard it
	# when looping over the number.
	var formatted_number := "-" if sign(number) == -1 else ""
	var index := 0
	var number_string := str(abs(number))
	
	for digit in number_string:
		formatted_number += digit
		
		var counter := number_string.length() - index
		
		# Don't add a comma at the end of the number, but add a comma every 3 digits
		# (taking into account the number's length).
		if counter >= 2 and counter % 3 == 1:
			formatted_number += ","

		index += 1
	
	
	formatted_number = loc_numbers(formatted_number)
	
	return formatted_number





@onready var total_value_text = $TradeScreen/TradeAsset/TotalValueTitle2/TotalValueText


func count_total_value(target_numb):
	if target_numb > week_due_debt:
		if target_numb < 1_000_000:
			total_value_text.text = "[right][color=green]$" + str(format_number_big_with_k(target_numb))
		else:
			total_value_text.text = "[right][color=green]$" + str(format_number_big_with_k(target_numb))
	else:
		if target_numb < 1_000_000:
			total_value_text.text = "[right][color=red]$" + str(format_number_big_with_k(target_numb))
		else:
			total_value_text.text = "[right][color=red]$" + str(format_number_big_with_k(target_numb))
	

var phase_start_value : float =5000
var prev_total_value = 5000
var total_value_percent = 0

var total_value : float = 5000:
	set(value):
		total_value_percent = ((value - phase_start_value)/phase_start_value)*100

		today_value_change = value - phase_start_value
		
		var balance_tween = self.create_tween()
		balance_tween.tween_method(self.count_total_value, snapped(prev_total_value, 0.1), snapped(value, 0.01), 0.5)
		
		total_value = value
		prev_total_value = value
		
		total_value_text.text = "[right]$" + str(format_number_big_with_k(total_value))
		
		if on_bonus == true:
			if total_value >= bonus_goal:
				goal_reached = true
			else:
				goal_reached = false
		
		set_objective_text()


@onready var today_value_text = $TradeScreen/TradeAsset/TodayValueTitle/TodayValueText

var today_value_change = 0 :
	set(value):
		
		today_value_change = value
		
		
		if value > 0:
			today_value_text.add_theme_color_override("default_color", Color.GREEN)
			today_value_text.text = "[right]+$" + str(format_number_big(today_value_change)) + " (" + str(snapped(total_value_percent,0.1)) + "%)"
		else:
			today_value_text.add_theme_color_override("default_color", Color.FIREBRICK)
			today_value_text.text = "[right]-$" + str(format_number_big(today_value_change*-1)) + " (" + str(snapped(total_value_percent,0.1)) + "%)"
		
		

func update_total_value():
	var total_value_modi = balance
	
	var current_stock
	var current_stock_numb = 0
	
	var total_value_modi_equity = 0
	
	for x in all_stocks.size():
		current_stock = all_stocks[current_stock_numb]
		total_value_modi_equity = 0
		
		current_stock.equity = current_stock.shares * current_stock.my_data[str(current_stock.day)]["Close"] * current_stock.price_multiplier
		
		total_value_modi_equity = current_stock.amount_bought + ((current_stock.equity - current_stock.amount_bought) * leverage_rate)
		
		if current_stock.equity != 0:
			total_value_modi += total_value_modi_equity


		current_stock_numb += 1
	
	total_value = total_value_modi

@onready var cash_text = $TradeScreen/TradeAsset/CashTitle/Control/CashText







@onready var my_stock_label_list = $TradeScreen/MyStocks/MyStockLabelList
@onready var generic_button_low_audio = $SFX/genericButtonLowAudio
@onready var generic_button_audio = $SFX/genericButtonAudio
@onready var generic_button_negativ_audio = $SFX/genericButtonNegativAudio

@onready var buy_stock_audio = $SFX/buyStockAudio


func _on_buy_button_pressed():
	selected_stock = all_stocks[0]
	if selected_stock != null:
		buy_stock(selected_stock)
		if selected_stock.shares != 0:
			new_stock_button.disabled = true
		else:
			new_stock_button.disabled = false
		
		buy_stock_audio.play()
	
func _on_buy_max_button_pressed():
	generic_button_audio.play()
	spin_box_buy.value = spin_box_buy.max_value


func setup_spinbox_buy():
	spin_box_buy.max_value =  floor(balance/current_price)#snapped(balance/current_price,1)
	if spin_box_buy.max_value < 1:
		spin_box_buy.max_value = 0


var buy_stock_sanity_modifier = 0
var buy_stock_excitement_modifier = 0
var buy_stock_health_modifier = 0
var buy_stock_reputation_modifier = 0

func buy_stock(target : stock, buy_amount : int = 0, buy_shares = 0):
	#print("step 0")
	if target != null:
		#print("step 1")
		if buy_amount == 0:
			#print("step 2")
			
			
			var order_shares : int = int(str(spin_box_buy.value))
			
			if buy_shares != 0:
				order_shares = buy_shares
			
			if order_shares * current_price <= balance and order_shares >= 1:
				
				
				
				balance -= (order_shares * current_price)
				target.amount_bought += (order_shares * current_price)
				
				
				
				target.shares += order_shares
				
				target.avg_cost = target.amount_bought/target.shares
				
				target.equity = target.shares * current_price
				
				target.total_return = target.equity - target.amount_bought
				
				update_balance_data()
				
				
				trading_share_count.text = "0"
				
				target.new_bar.main_bar.default_color = Color.MEDIUM_SPRING_GREEN
				target.new_bar.tail_bar.default_color = Color.MEDIUM_SPRING_GREEN
				
				target.draw_indicator_line("BUY", Color.GREEN)
				target.update_bars()
				
				if sanity > buy_stock_sanity_modifier:
					sanity -= buy_stock_sanity_modifier
				else:
					sanity = 1
					
				excitement += snapped((order_shares * current_price * daily_excitement_modifier)/50, 1)
				
				
				if target.my_stocks_connected_button == null:
					var new_mystock_button : SelectStockButton = select_stock_button.duplicate()
					target.my_stocks_connected_button = new_mystock_button
					my_stock_label_list.add_child(new_mystock_button)
					
					new_mystock_button.is_wishlist = false
					stock_button_array += [new_mystock_button]
					new_mystock_button.visible = true
					new_mystock_button.connected_stock = target
					new_mystock_button.update_labels()
				
				#print("step 3")
				
			else:
				print("ERROR - NOT ENOUGH BALANCE")
				
				
		#USUALLY TRIGGERED ON SAVE LOAD
		elif buy_amount > 0:
			
			#print("step 2")
			
			target.amount_bought += buy_amount
			
			update_balance_data()
			#print("BUY LOAD")
			
			if target.my_stocks_connected_button == null:
				#print("step 3")
				var new_mystock_button : SelectStockButton = select_stock_button.duplicate()
				target.my_stocks_connected_button = new_mystock_button
				my_stock_label_list.add_child(new_mystock_button)
				
				new_mystock_button.is_wishlist = false
				stock_button_array += [new_mystock_button]
				new_mystock_button.visible = true
				new_mystock_button.connected_stock = target
				new_mystock_button.update_labels()
				
				#print(my_stock_label_list.get_child(0))
	
	
	refresh_visible_stocks()
	update_ui()
	setup_spinbox_buy()
	setup_spinbox_sell()
	update_wishlist()
	update_total_value()



@onready var sell_max_button = $TradeScreen/ChartPanel/Order/SellMaxButton
@onready var sell_button = $TradeScreen/ChartPanel/Order/SellButton


	

func _on_sell_button_pressed():
	if selected_stock != null:
		sell_stock(selected_stock)
		
		if selected_stock.shares != 0:
			new_stock_button.disabled = true
		else:
			new_stock_button.disabled = false

func _on_sell_max_button_pressed():
	generic_button_audio.play()
	spin_box_sell.value = spin_box_sell.max_value
	
func setup_spinbox_sell():
	if selected_stock != null:
		spin_box_sell.max_value = selected_stock.shares


@onready var sell_positive = $SFX/sell_positive

@onready var sell_negative = $SFX/sell_negative


signal sell_signal

func sell_stock(target: stock, sell_amount = 0):
	if target != null:

		var order_shares : float = spin_box_sell.value
		
		if sell_amount != 0:
			order_shares = sell_amount
		
		
		if order_shares <= target.shares and order_shares >= 1:
			
#			if buy_sell_tutorial_done == false:
#				show_message("FIRST TRADE", "YOU JUST MADE YOUR FIRST TRADE.\nEVERY TIME YOU MAKE PROFIT IN TRADE, YOU'LL GAIN EXPERIENCE.\nHIGHER YOUR RATE OF RETURN AND PROFIT AMOUNT IS, HIGHER THE EXPERIENCE GAIN WILL BE.\n\nWITH EXPERIENCE, YOU CAN LEVEL UP TO GAIN VARIETY OF SKILLS AND UPGRADES.", "TRADEBOT")
#				buy_sell_tutorial_done = true
			
			
			if target.return_percentage > highest_return:
				highest_return = target.return_percentage
			if target.equity - target.amount_bought > biggest_profit:
				biggest_profit = target.equity - target.amount_bought
			
			
			if target.equity > target.amount_bought:
				sell_positive.play()
				if game_over_triggered == false:
					newday_animation.play("ScreenShake_Green")
					
					if ((target.equity - target.amount_bought)/ target.amount_bought)*leverage_rate >= 0.2:
						profit_boost_income()
					if ((target.equity - target.amount_bought)/ target.amount_bought)*leverage_rate >= 0.1:
						profit_boost()
				
				var gain_exp : float = snapped((target.equity - target.amount_bought)* leverage_rate * target.return_percentage * leverage_rate * experience_mult, 1)
				experience += snapped(gain_exp * (order_shares / target.shares) * 1/15, 1)
			else:
				sell_negative.play()
				if game_over_triggered == false:
					newday_animation.play("ScreenShake")
					
					if ((target.equity - target.amount_bought)/ target.amount_bought)*leverage_rate <= -0.1:
						second_wind()
			
			
			balance += (target.avg_cost * order_shares) + (((order_shares * current_price) - (target.avg_cost * order_shares)) * leverage_rate)
			
			target.amount_bought -= (order_shares * target.avg_cost)
			
			sell_signal.emit()
			
			target.shares -= order_shares
			
			if target.shares != 0:
				target.avg_cost = target.amount_bought/target.shares
			else:
				target.avg_cost = 0
				
			target.equity = target.shares * current_price
			
			target.total_return = target.equity - target.amount_bought
			
			if target.shares == 0:
				target.amount_bought = 0
				target.avg_cost = 0
				
			update_balance_data()
			
			trading_share_count.text = "0"
			
			target.new_bar.main_bar.default_color = Color.DARK_RED
			target.new_bar.tail_bar.default_color = Color.DARK_RED
			target.draw_indicator_line("SELL", Color.RED)
			
			if target.my_stocks_connected_button != null:
				target.my_stocks_connected_button.update_labels()
			
			
			if target.owned_dur >= 1:
				if target.amount_bought + ((target.equity - target.amount_bought)*leverage_rate) < total_value/4:
					#print(target.amount_bought + ((target.equity - target.amount_bought)*leverage_rate))
					target.owned_dur = 0
					if track_ownership_dur == true:
						show_message("INSIGNIFICANT OWNERSHIP", str(target.full_name) + " IS NOW AN INSIGNIFICANT PART OF YOUR PORTFOLIO. (LESS THAN QUARTER OF YOUR TOTAL VALUE)\nYOUR HOLDING PERIOD OF THIS STOCK HAS BEEN RESETTED TO ZERO.\nYOU WILL FAIL TO BENEFIT FROM RELATED SKILL EFFECTS UNTIL MORE IS BOUGHT.", "TRADEBOT")
				
				
			trade_amount += (order_shares * current_price)
			trade_count += 1
	
	
	
	setup_spinbox_buy()
	
	setup_spinbox_sell()
	
	update_total_value()
	
	check_leverage_button()

func update_ui():
	if selected_stock != null:
		if selected_stock.my_data != null:
			update_price_data()
			update_balance_data()
			update_price_ui()

@onready var low_price = $TradeScreen/Lines/lowPrice
@onready var avg_price = $TradeScreen/Lines/avgPrice
@onready var high_price = $TradeScreen/Lines/highPrice




func update_price_ui():
	low_price.text = str(snapped(selected_stock.lowest_price, 0.01))
	high_price.text = str(snapped(selected_stock.highest_price, 0.01))
	avg_price.text = str(snapped((selected_stock.lowest_price+selected_stock.highest_price)/2, 0.01))
	set_my_price()

@onready var my_price = $TradeScreen/Lines/myPrice
@onready var my_price_line = $TradeScreen/Lines/myPrice/myPriceTxt/myPriceLine

@onready var low_line = $TradeScreen/Lines/lowLine
@onready var high_line = $TradeScreen/Lines/highLine


func set_my_price():
	if selected_stock.avg_cost != 0:
		my_price.visible = true
		var relative_pos = (selected_stock.avg_cost - selected_stock.lowest_price)/(selected_stock.highest_price - selected_stock.lowest_price)

		
		var diff_pos = low_line.position.y - high_line.position.y
		var edit_pos = low_line.position.y - (diff_pos * relative_pos)
		
		my_price.position.y = edit_pos
		
		if edit_pos > low_line.position.y:
			my_price.position.y = low_line.global_position.y
		elif edit_pos < high_line.position.y:
			my_price.position.y = high_line.global_position.y
		
	else:
		my_price.visible = false
	

@onready var mouse_price = $TradeScreen/Lines/mousePrice

@onready var mouse_price_line = $TradeScreen/Lines/mousePrice/mousePriceTxt/mousePriceLine
@onready var mouse_price_txt = $TradeScreen/Lines/mousePrice/mousePriceTxt


func set_mouse_price():
	if selected_stock != null:
		var edit_pos = get_global_mouse_position().y
		
		var relative_pos = (edit_pos - low_line.global_position.y)/(high_line.global_position.y - low_line.global_position.y)
			
		var diff_price = selected_stock.highest_price - selected_stock.lowest_price
		var edit_price = selected_stock.lowest_price + (diff_price * relative_pos)
		

		mouse_price.global_position.y = edit_pos
		mouse_price_txt.text = "$" + str(snapped(edit_price, 0.1))

var mouse_in_chart = false

func _on_chart_screen_box_mouse_entered():
	mouse_price.visible = true
	mouse_in_chart = true


func _on_chart_screen_box_mouse_exited():
	mouse_price.visible = false
	mouse_in_chart = false


#####################################################




##############
### PHASES ###
##############
@onready var trade_bgm_2 = $SFX/TradeBGM2

@onready var trade_bgm = $SFX/TradeBGM
@onready var trade_bg_msyncer = $SFX/TradeBGM/TradeBGMsyncer
@onready var profile_bgm = $SFX/ProfileBGM
@onready var temtxt_2 = $TradeScreen/ColorRect/temtxt2


@onready var click_audio = $SFX/clickAudio
@onready var hover_audio = $SFX/hoverAudio
@onready var card_delete_audio = $SFX/CardDeleteAudio




var daily_excitement_modifier = 0

var queued_tick = 0
var queued_passive_tick = 0
var combo_tick = 0


func _on_trade_bg_msyncer_timeout():
	new_day_timer.wait_time = queued_time
	
	if is_play_queued == true:
		if combo_tick > 0 or queued_tick > 0 or queued_passive_tick > 0:
			if new_day_timer.is_stopped() == true:
				_on_new_day_timer_timeout()
				new_day_timer.start()
				
		else:
			new_day_timer.stop()
			is_play_queued = false
			enable_all_skill()

			
		

#	if trade_bgm.playing == false and game_over_triggered == false and victory_sequence == false:
#		trade_bgm.play()
	
	var time_dict : Dictionary = Time.get_time_dict_from_system()
	
	
func lowpass_bgm(hz):
	var lowpass = AudioServer.get_bus_effect(2,0)
	var lowpass2 = AudioServer.get_bus_effect(1,0)
	lowpass.cutoff_hz = hz
	#lowpass2.cutoff_hz = hz

@onready var dddd_audio = $SFX/ddddAudio


var phase = 1 :
	set(value):
		
		
		if playtime_sec < 15 and playtime_min == 0 and playtime_hr == 0:
			pass
		else:
			temtxt_2.text = "[center]NEW QUARTER"
		
		phase = value
		
		if phase == 1:
			
			bought_array.clear()
			
			if on_load == false:
				prev_total_value = total_value
				phase_start_value = total_value
				total_value_percent = 0
				today_value_change = 0
				
			
			
			
			
			
#
#			if game_over_triggered == false:
#				ap.play("SceneSwap_2")
			
			
#			temtxt_2.visible_ratio = 0
#
#
#			var distort_tween = self.create_tween()
#			distort_tween.tween_method(self.lowpass_bgm, 2000, 20500, 0.6)
#
#
#
#
#			var temptext_tween = temtxt_2.create_tween()
#			temptext_tween.tween_property(temtxt_2, "visible_ratio", 0.45, 0.4).from(0.0)
#
#			await get_tree().create_timer(0.4).timeout
#
#			var temptext_tween2 = temtxt_2.create_tween()
#			temptext_tween2.tween_property(temtxt_2, "visible_ratio", 1.0, 0.4).from(0.45)
#
			#unplayable = false
			
			
			
		#reset_modifier()
		if phase == 2:
			update_income()
			trigger_all_event_functions()
			update_age_effects()
			setup_all_assets()
			apply_loan()
			
			
			
			kill_shop()
			load_shop()
			#shop_menu_1.grab_focus()
			kill_shop()
			
#			if game_over_triggered == false:
#				ap.play("SceneSwap_2")
			var temptext_tween = temp_text.create_tween()
			temptext_tween.tween_property(temp_text, "visible_ratio", 1.0, 0.8).from(0.0)
			

			var distort_tween = self.create_tween()
			distort_tween.tween_method(self.lowpass_bgm, 20500, 2000, 0.6)
			
			#dddd_audio.play(0.5)

			
var last_mail_month = 0

func newphase_sound():
	if just_time_slipped == false:
		if playtime_sec < 15 and playtime_min == 0 and playtime_hr == 0:
			pass
		elif phase == 1:
			
			if year_objective_amount != 0:
				show_message("NEW QUARTER", "NEW QUARTER HAS BEGUN.\nIT IS NOW MONTH " + str(today_month) + ".\n\nYOU MUST ACCUMULATE A TOTAL NET WORTH OF $" + str(format_number_big_with_k(year_objective_amount)) + " THIS YEAR.\nFAILURE TO MEET THIS TARGET WILL DECREASE ALL YOUR MAX STATS.", "TRADEBOT")
			else:
				show_message("NEW QUARTER", "NEW QUARTER HAS BEGUN.\nIT IS NOW MONTH " + str(today_month) + ".", "TRADEBOT")
		
		elif phase != 1 and last_mail_month != today_month and today_month != 1:
			if today_age <= 22 and crit_counter <= 24 and rush_skill_enabled == false:
				if today_age == 20 and today_month == 10:
					trigger_simple_popup("END OF FIRST QUARTER", "CONGRATULATIONS ON SURVIVING YOUR FIRST QUARTER.\n\nAT THE END OF EVERY QUARTER, SHOP PHASE WILL BEGIN.\n\nBEWARE, WHEN SHOP PHASE FINISHES, ALL STATS WILL DECAY.\nTHIS DECAY AMOUNT WILL INCREASE EVERY YEAR.")
					pass
				
				else:
					#print("new email")
					new_email()
					last_mail_month = today_month
	else:
		new_email()
		last_mail_month = today_month
#PHASE 1 = TRADING
#PHASE 2 = SHOPPING


@onready var play_stop_audio = $SFX/playStopAudio
@onready var stop_play_audio = $SFX/StopPlayAudio
@onready var play_button = $TradeScreen/play_stop/PlayStop/PlayButton
@onready var stop_button = $TradeScreen/play_stop/PlayStop/StopButton


### PLAY/STOP BUTTON

var is_play_queued = false
var unplayable = false:
	set(value):
		unplayable = value
		if unplayable == true:
			
			stop_button.button_pressed = true
			
			play_button.disabled = true
			stop_button.disabled = true
		else:
			play_button.disabled = false
			stop_button.disabled = false
			
			
func _on_play_button_toggled(button_pressed):
	if button_pressed == true:
		is_play_queued = true
		stop_button.button_pressed = false
		#new_day_timer.start()
		play_stop_audio.play()

			
	if button_pressed == false:
		is_play_queued = false
		stop_button.button_pressed = true
		stop_play_audio.play()


func _on_stop_button_toggled(button_pressed):
	if button_pressed == true:
		is_play_queued = false
		play_button.button_pressed = false
		new_day_timer.stop()
		print("stop toggled")
		
	if button_pressed == false:
		is_play_queued = true
		play_button.button_pressed = true
		print("stop untoggled")


var queued_time_mult = 1:
	set(value):
		if queued_time_mult == 1 and value == 2:
			queued_time *= 2
		elif queued_time_mult == 2 and value == 1:
			queued_time /= 2
			
		queued_time_mult = value
		

		
var queued_time = 0.533:
	set(value):
		queued_time = value
		#queued_time *= queued_time_mult


@onready var play_speed_1 = $TradeScreen/play_stop/PlayStop/PlaySpeed1
@onready var play_speed_2 = $TradeScreen/play_stop/PlayStop/PlaySpeed2

func _on_play_speed_1_pressed():
	queued_time = 1.067/1 * queued_time_mult
	if play_speed_2.button_pressed == false:
		play_speed_1.button_pressed = true
	
	play_speed_2.button_pressed = false
	
	

func _on_play_speed_2_pressed():
	if debug == true:
		queued_time = 0.533 * queued_time_mult
	else:
		queued_time = 0.533 * queued_time_mult
	if play_speed_1.button_pressed == false:
		play_speed_2.button_pressed = true
	
	play_speed_1.button_pressed = false


### TIMER FOR NEW DAY

@onready var new_day_timer = $TradeScreen/NewDayTimer


var play_next_skill_is_no_new_day = false

var pill_tick = false

@onready var effect_ui = $TradeScreen/MySkills/EffectUI
var effect_tween
@onready var effect_text = $TradeScreen/MySkills/EffectUI/EffectText
@onready var marker_2 = $TradeScreen/MySkills/marker2
@onready var marker_1 = $TradeScreen/MySkills/marker1
@onready var high_gain_ambience = $SFX/Node/HighGainAmbience

var combo_sfx_lvl = 1

func comboanim():
	combo_tick -= 1
	#remaining_tick += combo_count
	
	var startpos = 999999
	var endpos = -99999999
	
	for x in combo_cards:
		if x.global_position.x < startpos:
			startpos = x.global_position.x
		if x.global_position.x > endpos:
			endpos = x.global_position.x
		
		if x.myindex == 1111:
			x.has_repeated = true
		
		x.combo_player.play("ComboAnim")
		
		#await get_tree().create_timer(queued_time / combo_cards.size()).timeout
		
	
	marker_1.global_position.x = startpos
	marker_2.global_position.x = endpos
	
	effect_ui.global_position.x = (30 + startpos + endpos + (queued_skills.get_child(0).size.x/2)) / 2
	#tokens += 2
	
	if combo_sfx_lvl == 1:
		combo_sfx.play()
	elif combo_sfx_lvl == 2:
		combo_sfx_2.play()
	else:
		combo_sfx_3.play()
		
		
	combo_sfx_lvl += 1
	
	
						
	
	if effect_tween == null:
		effect_tween = self.create_tween()
	else:
		effect_tween.stop()
	
	effect_tween = self.create_tween()
	effect_tween.set_trans(Tween.TRANS_EXPO)
	
	effect_ui.modulate = Color(1,1,1,0)
	effect_ui.modulate = Color(1,1,1,1)
	
	effect_text.text = "[center][shake][color=green]x" + str(combo_cards.size()) + tr("COMBO!")
	
	effect_tween.tween_property(effect_ui, "modulate:a", 0, 2*Engine.time_scale)
	effect_tween.play()
	
	
	
func _on_new_day_timer_timeout():
	print("$$$$$$ timeout ! ")
	if game_over_triggered == false:
		
		
			
				
			
		if queued_passive_tick > 0:
			disable_all_skill()

			trigger_next_passive_rework()

			new_day_timer.wait_time = queued_time
			queued_passive_tick -= 1
		
		elif combo_tick > 0 and combo_cards.size() > 0:
			comboanim()
		
		elif queued_tick > 0:
			disable_all_skill()
			#GENERATES THE NEXT BAR (SHOOT)
			
			#IF PASSIVE IS TRIGGERED AND NO NEW DAYS ARE TO BE SPAWNED
			new_day()
			queued_tick -= 1
			new_day_timer.wait_time = queued_time
			
			if pill_tick == true:
				pill_tick = false
				play_next_skill(true)
			
			elif resetting_intrinsic == 0:
				#SETS UP THE NEXT BAR INFO (RELOAD)
				play_next_skill()
			else:
				resetting_intrinsic -= 1
				intrinsic_text.shake()
			
			
	

		else:
			new_day_timer.stop()
			is_play_queued = false
			enable_all_skill()
#			if remaining_tick > 0:
#				enable_all_skill()
			
			

		
signal skill_use_finished


###DAY SYSTEM

@onready var date_text = $TradeScreen/Calendar/DateText
@onready var age_text = $TradeScreen/Calendar/AgeText
@onready var month_text = $TradeScreen/Calendar/MonthText

@onready var date_text_2 = $TradeScreen/Calendar/DateText2
@onready var age_text_2 = $TradeScreen/Calendar/AgeText2
@onready var month_text_2 = $TradeScreen/Calendar/MonthText2


@onready var date_text_shop = $ProfileScreen/Calendar/DateTextShop
@onready var age_text_shop = $ProfileScreen/Calendar/AgeTextShop
@onready var month_text_shop = $ProfileScreen/Calendar/MonthTextShop



@onready var new_day_low = $SFX/new_day_low
@onready var new_day_high = $SFX/new_day_high


var today_day = 1
var today_month = 9
var today_age = 20:
	set(value):
		today_age = value
		age_text_profile.text = "AGE: " + str(today_age)

var today_week = 1
var today_weekday_numb = 1:
	#DAY END/WEEK END EVENT GETS TRIGGERED HERE
	set(value):
		today_weekday_numb = value
		
		if today_weekday_numb > 5:
			today_weekday_numb = 1
			today_week += 1
			week_ended()
		else:
			day_ended()

		if today_weekday_numb == 1:
			today_weekday = "MONDAY"
		if today_weekday_numb == 2:
			today_weekday = "TUESDAY"
		if today_weekday_numb == 3:
			today_weekday = "WEDNESDAY"
		if today_weekday_numb == 4:
			today_weekday = "THURSDAY"
		if today_weekday_numb == 5:
			today_weekday = "FRIDAY"
		if today_weekday_numb == 6:
			today_weekday = "WEEKENDS"



@onready var day_text = $TradeScreen/ReworkCalendar/DayText
@onready var day_text_3 = $TradeScreen/ReworkCalendar/DayText3
@onready var day_text_4 = $TradeScreen/ReworkCalendar/DayText4



var today_rework_day = 1:
	set(value):
		today_rework_day = int(value)
		
		age_text.text = tr("DAY    ") + str(today_rework_day) + "/" + str(victory_day)
		if today_rework_day == 0:
			day_text.add_theme_color_override("default_color", Color.hex(0x03ff65c4))
			day_text.text = tr("[center]MON")
		elif today_rework_day%5 == 0:
			day_text.add_theme_color_override("default_color", Color.hex(0x9e0606f6))
			day_text.text = tr("[center]FRI")
		elif (today_rework_day+1)%5 == 0:
			day_text.add_theme_color_override("default_color", Color.hex(0x03ff65c4))
			day_text.text = tr("[center]THU")
		elif (today_rework_day+2)%5 == 0:
			day_text.add_theme_color_override("default_color", Color.hex(0x03ff65c4))
			day_text.text = tr("[center]WED")
		elif (today_rework_day+3)%5 == 0:
			day_text.add_theme_color_override("default_color", Color.hex(0x03ff65c4))
			day_text.text = tr("[center]TUE")
		elif (today_rework_day+4)%5 == 0:
			day_text.add_theme_color_override("default_color", Color.hex(0x03ff65c4))
			day_text.text = tr("[center]MON")
		
		day_text_4.text = tr("[right]WEEK: ") + str(today_rework_week) + "/" + str(ceil(victory_day/5))
		day_text_3.text = tr("[right]DAY: ") + str(today_rework_day) + "/" + str(victory_day)
		
		adjust_font_size(day_text_3, 20, 8, 611)
		adjust_font_size(day_text_4, 20, 8, 631)
		
		if (today_rework_day-1)%5 == 0:
			today_rework_week += 1
#			if today_rework_week <= 4 and portrait_id != 7:
#				rare_shop_chance += 2
#				cursed_shop_chance -= 1
#
		if today_rework_day > victory_day and is_endless == false:
			if OS.has_feature("DEMO") == true:
				can_save = false
			
			print("///save err: DATE OVER")

var alt_data: float = 0:
	set(value):
		alt_data = value
		
		if alt_data > end_alt_data and is_endless == false:
			if OS.has_feature("DEMO") == true:
				can_save = false
				print("///save err: DATE OVERLOAD")

var end_alt_data : float = 8
	
var victory_day = 40:
	set(value):
		victory_day = value
		day_text_3.text = tr("[right]DAY: ") + str(today_rework_day) + "/" + str(victory_day)
		age_text.text = tr("DAY ") + str(today_rework_day) + "/" + str(victory_day)
		
		adjust_font_size(day_text_3, 20, 8, 611)
		
var today_rework_week = 1:
	set(value):
		today_rework_week = value
		
		
		if today_rework_week >= 4 and OS.has_feature("DEMO") == true:
			ach_unlocked(2)
		
		month_text.text = tr("WEEK ") + str(today_rework_week)
		day_text_4.text = tr("[right]WEEK: ") + str(today_rework_week) + "/" + str(ceil(victory_day/5))
		
		adjust_font_size(day_text_4, 20, 8, 631)
		
var today_weekday = tr("MONDAY")
var today_hour = 9:
	set(value):
		today_hour = value
		update_time_label()
var today_minute = 25:
	set(value):
		today_minute = value
		update_time_label()
		update_skill_button_cooldown()
		
@onready var new_day_sfx = $SFX/new_day_sfx

@onready var volume_line = $TradeScreen/VolumeLine/VolumeLine

func kill_stock(current_stock : stock):
	stop_button.button_pressed = true
	#new_day_timer.stop()
	
	var current_stock_numb = all_stocks.find(current_stock)
	
	var message = str(current_stock.full_name)# + tr(" HAS BEEN DELISTED. \n ALL STOCKS HELD FOR ") + str(current_stock.full_name) + " HAS BEEN AUTOMATICALLY SOLD AT MARKET PRICE. \n$" + str(current_stock.equity) + " HAS BEEN ADDED TO YOUR BALANCE."
	#show_message("NEW NOTIFICATION" , message, "TRADEBOT")
	current_stock.delist_warning = true
	
	if current_stock.equity > current_stock.amount_bought:
		if game_over_triggered == false:
			newday_animation.play("ScreenShake_Green")
		var gain_exp : float = snapped((current_stock.equity - current_stock.amount_bought)* leverage_rate * current_stock.return_percentage * leverage_rate * experience_mult, 1)
		experience += snapped(gain_exp * 1/15, 1)
	elif current_stock.amount_bought != 0:
		if game_over_triggered == false:
			newday_animation.play("ScreenShake")
	
	balance += current_stock.equity
	current_stock.equity = 0
	
	if current_stock.my_stocks_connected_button != null:
		current_stock.my_stocks_connected_button.update_labels()
	
	stock_button_array.erase(current_stock.my_connected_button)

	
	all_stocks.remove_at(current_stock_numb)
	
	
	update_ui()
	
	if current_stock == selected_stock:
		selected_stock = null
	
	var delete_link = "user://save" + str(SaveNum.save_number) + "/" + str(current_stock.rand_id) + ".save"
	DirAccess.remove_absolute(delete_link)
	
	
	current_stock.death()
	#wishlist_title.text = tr("WISHLISTS ") + str(all_stocks.size()) + "/" + str(max_stock_current)
	

var consecutive_play_speed_stack: float = 0

var changeamount = 0

@onready var mid_frame_sprite = $TradeScreen/vfx/MidFrameSprite
@onready var vfx_ap = $TradeScreen/vfx/VfxAp

func new_day(play_sound = true):
	var current_stock: stock
	var current_stock_numb = 0
	
	
	for x in all_stocks.size():
		current_stock = all_stocks[current_stock_numb]
		if play_sound == true:
			current_stock.add_bar(1)
				

			current_stock_numb += 1
			
			if play_sound == true:
				if selected_stock != null:
					changeamount = snapped(((selected_stock.my_data[str(selected_stock.selected_day)]["Close"] - selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"])/selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"])*100 , 0.01)
#					if 0 > changeamount:
#
#
#						new_day_low.play()
#						price_dropped.emit()
#
#					elif 0 <= changeamount:
#
#						if changeamount > 5:
#							vfx_ap.play("highgain")
#
#						new_day_high.play()
#						price_raised.emit()
					
					if (changeamount >= 20 or changeamount <= -20) and queued_skills.get_child_count() > 0:
						change_over_20p.emit()
					
					if changeamount <= -10:
						drop_over_10p.emit()
						change_over_10p.emit()
						
					if changeamount >= 5:
						rise_over_5p.emit()
						
					if changeamount >= 10:
						rise_over_10p.emit()
						change_over_10p.emit()
					
					
		elif play_sound == false:
			if current_stock.my_data.has(str(current_stock.day + 20)) == true:
				current_stock.add_bar(1)
				

				current_stock_numb += 1
				
				if play_sound == true:
					if selected_stock != null:
						if 0 > snapped(((selected_stock.my_data[str(selected_stock.selected_day)]["Close"] - selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"])/selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"])*100 , 0.01):
							new_day_low.play()

						elif 0 <= snapped(((selected_stock.my_data[str(selected_stock.selected_day)]["Close"] - selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"])/selected_stock.my_data[str(selected_stock.selected_day - 1)]["Close"])*100 , 0.01):
							
							
							new_day_high.play()
						
						new_day_low.pitch_scale += 0.05
						new_day_high.pitch_scale += 0.05
				
	
	if game_over_triggered == false and newday_animation.is_playing() == false and ap.is_playing() == false:
		if enable_screenshake == true:
			if enable_flash == true:
				newday_animation.play("NewBar")
			else:
				newday_animation.play("NewBar_noflash")
			
	#UPDATE CALENDAR IS FOR DAY BASED SYSTEM.
	#OBSOLETE
	#update_calendar()
	
	#update_game_time()
	#new_day_low.pitch_scale += 0.05
	#new_day_high.pitch_scale += 0.05
	
	consecutive_play_speed_stack += 1
	
	if consecutive_play_speed_stack > 10 and consecutive_play_speed_stack <= 30:
		click_audio.play()
		queued_time = 1.067/4 * queued_time_mult
	
	elif consecutive_play_speed_stack > 30:
		click_audio.play()
		queued_time = 1.067/8 * queued_time_mult
	
	

	update_wishlist()
	update_total_value()
	
	update_wishlist_tooltip()
	
	check_leverage_button()
	#forced_liquidation_check()
	extra_new_day_checker()
	
	
	#UPDATE FORUM
	
	#create_new_post()
	
	#CHECK UPCOMING PRICE CHANGES
	#price_change_checker(5, 20)
	
	
	if selected_stock != null:
		update_ui()
		update_wishlist()
	
	
	bar_genned.emit()
	
	#queued_passive_run()
		

signal bar_genned

func new_day_for(for_how_long: int):
	
	queued_tick = for_how_long
	is_play_queued = true

func update_time_label():
	if today_minute >= 10:
		date_text.text = str(today_hour) + ":" + str(today_minute)
	else:
		date_text.text = str(today_hour) + ":0" + str(today_minute)
	
#	month_text.text = str(today_weekday)
#	age_text.text = "WEEK " + str(today_week)
	
	
	if today_minute >= 10:
		date_text_shop.text = str(today_hour) + ":" + str(today_minute)
	else:
		date_text_shop.text = str(today_hour) + ":0" + str(today_minute)
		
#	month_text_shop.text = str(today_weekday)
#	age_text_shop.text = "WEEK " + str(today_week)
	
	
	if today_minute >= 10:
		date_text_2.text = str(today_hour) + ":" + str(today_minute)
	else:
		date_text_2.text = str(today_hour) + ":0" + str(today_minute)
		
#	month_text_2.text = str(today_weekday)
#	age_text_2.text = "WEEK " + str(today_week)


func update_calendar_label():
	date_text.text = "WEEK " + str(today_week)
	month_text.text = "MONTH " + str(today_month)
	age_text.text = "AGE " + str(today_age)
	
	date_text_shop.text = "DAY " + str(today_day)
	month_text_shop.text = "MONTH " + str(today_month)
	age_text_shop.text = "AGE " + str(today_age)
	
	date_text_2.text = "DAY " + str(today_day)
	month_text_2.text = "MONTH " + str(today_month)
	age_text_2.text = "AGE " + str(today_age)


var crit_counter = 0


@onready var end_day_button = $TradeScreen/play_stop/EndDayButton
@onready var pay_debt = $TradeScreen/play_stop/PayDebt
@onready var play_stop = $TradeScreen/play_stop/PlayStop

@onready var next_button = $TradeScreen/play_stop/NextButtonControl/NextButton
@onready var next_button_control = $TradeScreen/play_stop/NextButtonControl


@onready var start_day_button = $TradeScreen/play_stop/StartButtonContro/StartDayButton

@onready var start_button_contro = $TradeScreen/play_stop/StartButtonContro

@onready var target_text = $TradeScreen/TradeAsset/targetText

	
var day_end_hour = 16:
	set(value):
		day_end_hour = value
		target_text.text = tr("[left]THIS WEEK'S TARGET")
		adjust_font_size(target_text, 18, 8, 317)
		
func update_game_time():
	
	if today_minute < 54:
		today_minute += 5
	else:
		today_minute = 0
		today_hour += 1
	
	
	if today_minute == 0 and today_hour >= day_end_hour:
#		if today_weekday == "FRIDAY":
#			#pay_debt.visible = true
#			unplayable = true
#		else:
		unplayable = true
		end_day_button.visible = true
			
			
		play_stop.visible = false
		play_button.button_pressed = false
					
					
	update_time_label()

var start_tick = 5
@onready var tick_hourglass = $TradeScreen/TickCounter/Control2/TickHourglass

var remaining_tick : float:
	set(value):
		remaining_tick = value
		if remaining_tick <= 9:
			remaining_tick_text.text = "0" + str(remaining_tick)
		else:
			remaining_tick_text.text = "" + str(remaining_tick)
			
		tick_hourglass.shake()
		remaining_tick_text.shake()
		
@onready var tick_text = $TradeScreen/Calendar/TickText
@onready var remaining_tick_text = $TradeScreen/TickCounter/Control/RemainingTickText

var temp_tick = 0:
	set(value):
		temp_tick = value
		if temp_tick == 0:
			enable_all_skill()
			#event_pickers_setup()
		else:
			disable_all_skill()

signal pre_pre_sell

func rework_update_game_time():
	if temp_tick == 0:
		if remaining_tick > 1:
			remaining_tick -= 1
			
		else:
			remaining_tick = 0
			pre_pre_sell.emit()
			
			sell_stack()
	else:
		temp_tick -= 1
	
	
func end_day():
	for x in all_pill_buttons:
		x.is_disabled = false
		
	on_pill = false
	
	queued_tick = 0
	remaining_tick = 0
	is_play_queued = false
	
	
	unplayable = true
	
	
	end_day_button.visible = true
	play_stop.visible = false
	play_button.button_pressed = false
	#tick_text.visible = false
	disable_all_skill()

	
	
	
	
func update_calendar():
	if today_day < 30:
		today_day += 1
		date_text.text = "DAY " + str(today_day)
		month_text.text = "MONTH " + str(today_month)
		
		date_text_shop.text = "DAY " + str(today_day)
		month_text_shop.text = "MONTH " + str(today_month)
		
		date_text_2.text = "DAY " + str(today_day)
		month_text_2.text = "MONTH " + str(today_month)
		
	else:
		today_day = 1
		date_text.text = "DAY " + str(today_day)
		date_text_shop.text = "DAY " + str(today_day)
		date_text_2.text = "DAY " + str(today_day)
		
		
		if today_month < 12:
			today_month += 1
			month_text.text = "MONTH " + str(today_month)
			month_text_shop.text = "MONTH " + str(today_month)
			month_text_2.text = "MONTH " + str(today_month)
			
			new_month()
			
		else:
			today_month = 1
			month_text.text = "MONTH " + str(today_month)
			month_text_shop.text = "MONTH " + str(today_month)
			
			#crit_counter += 1
			today_age += 1
			age_text.text = "AGE " + str(today_age)
			age_text_shop.text = "AGE " + str(today_age)
			
			new_month()
			#new_year()
	
	update_calendar_label()
	


var trade_screen_pos = Vector2(726, -440)

var profile_screen_pos = Vector2(2150, -440)

@onready var temp_text = $ProfileScreen/BLACK/tempText
@onready var next_phase_button = $TradeScreen/play_stop/NextPhaseButton


@onready var play_stop_frame = $TradeScreen/play_stop/PlayStop/PlayStopFrame


func new_month():
	
	if today_month == 4 or today_month == 7 or today_month == 10 or today_month == 1:
		show_message("QUARTER ENDING SOON", "CURRENT QUARTER IS COMING TOWARDS THE END.\nPREPARE SOME CASH TO DO SOME SHOPPING AND MANAGE POSSIBLE EVENTS.", "TRADEBOT")
		if today_month == 1:
			check_objective()
		play_button.visible = false
		stop_button.visible = false
		play_stop_frame.visible = false
		play_speed_1.visible = false
		play_speed_2.visible = false
		next_phase_button.visible = true
		phase_2_onready = true
		
		unplayable = true

var phase_2_onready = false

var low_bal_warning = true

func _on_next_phase_button_pressed():
	if low_bal_warning == true and balance < 100*4*((100 + inflation_rate)/100)*2 and today_age >= 21:
		show_message("WARNING!", "YOU ARE TRYING TO PROCEED TO SHOP PHASE WITH LOW BALANCE.\nYOU WILL NOT BE ABLE TO SELL STOCKS DURING THE SHOP PHASE, AND WILL HAVE LIMITED MEANS TO RECOVER YOUR STATS.\n\nIT IS ADVICED TO CASH OUT AT LEAST A SMALL PORTION OF HELD STOCKS.", "TRADEBOT")
		low_bal_warning = false
	else:
		play_button.visible = true
		stop_button.visible = true
		play_stop_frame.visible = true
		play_speed_1.visible = true
		play_speed_2.visible = true
		next_phase_button.visible = false
	
		var tween = self.create_tween()
		tween.tween_property(trade_bgm, "volume_db", 0, 3).from(-10)
		
		next_month_good.play()
		if enable_flash == true:
			newday_animation.play("NewPhase")
		else:
			newday_animation.play("NewPhase_noflash")
		await get_tree().create_timer(1).timeout
		
		
		
		if today_month == 4:
			#temp_text.text = "[center]END OF QUARTER 1"
			stop_button.button_pressed = true
		
			phase = 2
		

			
			main_camera.global_position = profile_screen_pos
			
			stop_button.button_pressed = true
			
		if today_month == 7:
			#temp_text.text = "[center]END OF QUARTER 2"
			stop_button.button_pressed = true
		
			phase = 2
		

			
			main_camera.global_position = profile_screen_pos
			
			stop_button.button_pressed = true
		
		if today_month == 10:
			#temp_text.text = "[center]END OF QUARTER 3"
			stop_button.button_pressed = true
		
			phase = 2
		

			
			main_camera.global_position = profile_screen_pos
			
			stop_button.button_pressed = true
			
		if today_month == 1:
			new_year()

func new_year():
	print("new year")
	
	#temp_text.text = "[center]END OF AN YEAR"
	stop_button.button_pressed = true
	
	phase = 2
	
	main_camera.global_position
#	if game_over_triggered == false:
#		ap.play("SceneSwap_2")
	main_camera.global_position = profile_screen_pos
	

var new_year_event = false
var demo_end = false:
	set(value):
		demo_end = value
		
		if demo_end == true and OS.has_feature("DEMO") == true and is_endless == false:
			can_save = false
			print("//save err: DEMOEND")

func new_year_message():
	
	if crit_counter <= 24 and rush_skill_enabled == false and today_age <= 22:
		if today_month == 1 and phase == 2:
			var popup_desc_1 = "YOU ARE NOW " + str(today_age) + " YEARS OLD"
			var popup_desc_2 = "-INFLATION GONE UP TO " + str(inflation) + "%"
			var popup_desc_3 = "-ALL PRICES INCREASED BY " + str(inflation) + "%"
			var popup_desc_4 = "-ALL STATS DECAY A LITTLE FASTER"
			
			var popup_desc_AIO = popup_desc_1 + "\n\n" + popup_desc_2 + "\n" + popup_desc_3 + "\n" + popup_desc_4
			
			
			new_year_event = true
			trigger_simple_popup("NEW YEAR HAS BEGUN", popup_desc_AIO)
	else:
		if phase == 2:
			demo_end = true
			newday_animation.play("ScreenShake_Green")
			pop_up_clear_button.text = "CONTINUE"
			sell_positive.play()
			var popup_desc_1 = "DEMO GAMEPLAY ENDS HERE(2 YEARS PASSED)."
			var popup_desc_2 = "THANK YOU FOR PLAYING.\nLEAVE A REVIEW ON YOUR EXPERIENCE IN THE STEAM DEMO PAGE."
			var popup_desc_3 = "YOUR FEEDBACK TRULY MATTERS."
			var popup_desc_4 = "YOU MAY REPLAY THE DEMO AS MUCH AS YOU WISH."
			var popup_desc_5 = "CHOOSING DIFFERENT 'PATH SKILLS' ON FIRST LEVEL UP WILL OFFER YOU A COMPLETELY DIFFERENT GAMEPLAY."
			
			var popup_desc_AIO = popup_desc_1 + "\n\n" + popup_desc_2 + "\n" + popup_desc_3
			
			trigger_simple_popup("DEMO PERIOD HAS ENDED", popup_desc_AIO)

@onready var pop_up_clear_button = $ProfileScreen/SecondaryButtons/ProfilePopUpWindow/SimplePopUpBox/PopUpClearButton

#SKILLS

@onready var levelup_dummy = $TradeScreen/LevelUp/LevelupDummy

@onready var level_up_flash = $TradeScreen/LevelUp/LevelUpFlash

func levelup_flash_pop():

	var tween = self.create_tween()
	await tween.tween_property(level_up_flash, "modulate:a", 1, 0.2).from(0.0)
	
	var tween2 = self.create_tween()
	await tween.tween_property(level_up_flash, "modulate:a", 0, 0.2).from(1)
	
var experience = 0:
	set(value):
		experience = value
		
		
		exp_progress.value = experience
		exp_progress.max_value = required_exp
		
		setup_lvl_up()
		
		if exp_progress.value == exp_progress.max_value:
			level_up_button.visible = true
			levelup_dummy.visible = true
			
			levelup_flash_pop()
			
			
		else:
			level_up_button.visible = false
			levelup_dummy.visible = false

var experience_mult : float = 1.0

var required_exp = 100:
	set(value):
		required_exp = value
		
		exp_progress.value = experience
		exp_progress.max_value = required_exp
		
		
		level_up.tooltip_label.text = "LEVEL: " + str(level)+ "[color=gray][font_size=20]\n(EXP: " + str( format_number_big(experience)) + "/" + str(format_number_big(required_exp)) + ")\n\n" + "[font_size=15][color=darkgray]YOU CAN EARN EXP THROUGH MAKING PROFIT IN TRADES.\nGAINED EXP SCALES WITH RETURN AMOUNT AND PERCENTAGE."
		setup_lvl_up()



@onready var level_title = $ProfileScreen/Skills/LevelTitle



var level = 0:
	set(value):
		level = value
		skill_reroll_count = max_skill_reroll_count
		if level == 0:
			required_exp = 150
		
		elif level == 1:
			required_exp = 1400
		elif level == 2:
			required_exp = 8000
		elif level == 3:
			required_exp = 20000
		else:
			required_exp = level * level * level * 1000
		#required_exp = level
		level_title.text = "[right]LV: " + str(level)
		
		#leverage_level = level
		
func setup_lvl_up():
	
	level_up.tooltip_label.text = "LEVEL: " + str(level)+ "[color=gray][font_size=20]\n(EXP: " + str( format_number_big(experience)) + "/" + str(format_number_big(required_exp)) + ")\n\n" + "[font_size=15][color=darkgray]YOU CAN EARN EXPTHROUGH MAKING PROFIT IN TRADES. \nEXP GAIN SCALES WITH PROFIT AMOUNT AND RATE OF RETURN."
	
		
@onready var exp_progress = $TradeScreen/LevelUp/EXPProgress
@onready var level_up_button = $TradeScreen/LevelUp/LevelUpButton
@onready var level_up = $TradeScreen/LevelUp


@onready var skillup_audio = $SFX/skillupAudio
@onready var skill_sel_audio = $SFX/skillSelAudio


func _on_level_up_button_pressed():
	
	#BUG
	
#	if slot1_skill == null:
#
#		level += 1
#
#		if experience < required_exp:
#			level_up_button.visible = false
#		else:
#			level_up_button.visible = true
	
	skillup_audio.play()
	
	stop_button.button_pressed = true
	unplayable = true
	
	load_new_skill()
	
	leverage.visible = false
	
var active_skills : Array[int]

@onready var choose_skill = $TradeScreen/ChooseSkill


@onready var skills_folder = $TradeScreen/ChooseSkill/SkillsFolder
@onready var skill_holder = $ProfileScreen/Skills/SkillThumbnails/SkillHolder

@onready var skill_thumbnails = $ProfileScreen/Skills/SkillThumbnails


@onready var skill_thumbnail_1 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect1/SkillThumbnail1
@onready var skill_name_1 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect1/SkillName1
@onready var skill_thumbnail_2 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect2/SkillThumbnail2
@onready var skill_name_2 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect2/SkillName2
@onready var skill_thumbnail_3 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect3/SkillThumbnail3
@onready var skill_name_3 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect3/SkillName3

@onready var skill_desc_1 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect1/SkillDesc1
@onready var skill_desc_2 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect2/SkillDesc2
@onready var skill_desc_3 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect3/SkillDesc3


var new_skill : Skill = null


var slot1_skill : Skill
var slot2_skill : Skill
var slot3_skill : Skill

@onready var skillpop_audio = $SFX/skillpopAudio


func load_new_skill():
	
	#choose_skill.visible = true
	newday_animation.stop()
	ap.play("RESET")
	ap.play("skill_show")
	#skillpop_audio.play()
	if slot1_skill == null:
	
		new_skill = null
		
		var whilechecker = 0
		var possible_skills : Array
		
		var skill_count = 58
		
		while skill_count != 0:
			
			if new_skill != null:
				new_skill.queue_free()
		
		
			var new_skill_location = "res://Skills/skill_" + str(skill_count) + ".tscn"
			var new_skill_load = load(new_skill_location)
			
			new_skill = new_skill_load.instantiate()
			
			new_skill.main_screen = self
			
			if new_skill.check() == true:
				
				possible_skills += [skill_count]
				
				
			skill_count -= 1
			
		if new_skill != null:
			new_skill.queue_free()
				
		
		var slot_count = 0
		for x in 3:
			slot_count += 1
			if possible_skills.size() >= 1:
				var picked_numb = possible_skills.pick_random()
				
				var new_skill_location = "res://Skills/skill_" + str(picked_numb) + ".tscn"
				var new_skill_load = load(new_skill_location)
				new_skill = new_skill_load.instantiate()
				
				new_skill.main_screen = self
				possible_skills.erase(picked_numb)
			
			else:
				var new_skill_load = load("res://Skills/skill_0.tscn")
				new_skill = new_skill_load.instantiate()
				new_skill.main_screen = self
				
			if slot_count == 1:
				
				new_skill.setup_desc()
				
				skill_thumbnail_1.texture = new_skill.thumbnail
				skill_name_1.text = "[center]" + new_skill.title
				skill_desc_1.text = "[center]" + new_skill.description
				slot1_skill = new_skill
			if slot_count == 2:
				
				new_skill.setup_desc()
				
				skill_thumbnail_2.texture = new_skill.thumbnail
				skill_name_2.text = "[center]" + new_skill.title
				skill_desc_2.text = "[center][color=grey]" + new_skill.description
				slot2_skill = new_skill
			if slot_count == 3:
				
				new_skill.setup_desc()
			
				skill_thumbnail_3.texture = new_skill.thumbnail
				skill_name_3.text = "[center]" + new_skill.title
				skill_desc_3.text = "[center][color=grey]" + new_skill.description
				slot3_skill = new_skill

@onready var skill_select_1 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect1
@onready var skill_select_2 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect2
@onready var skill_select_3 = $TradeScreen/ChooseSkill/TextureRect/SkillSelect3


func skill_selected():
	
	choose_skill.visible = false
	#skill_select_1.set_mouse_filter(2)
	#skill_select_2.set_mouse_filter(2)
	#skill_select_3.set_mouse_filter(2)
	unplayable = false
	slot1_skill = null
	slot2_skill = null
	slot3_skill = null

func _on_skill_select_1_pressed():
	
	skill_sel_audio.play()
	
	slot1_skill.skill_effect()

	#ap.play("skill_sel")
	ap.play("skill_sel")
	
	active_skills += [slot1_skill.skill_id]
	
	level += 1
	sp += level + 2

	var message = "YOU ARE NOW LEVEL " + str(level) + ".\n\n"
	

	message += "YOU HAVE GAINED +" + str(level + 2) + " SP (SKILL POINTS).\nYOU CAN USE THEM FOR UPGRADES AT THE SHOP.\n\n"
	
	if level == 2 or level == 3:
		message += "NEW SHOP ITEMS ARE NOW UNLOCKED.\n"
		
	
	
	

	if experience < required_exp:
		level_up_button.visible = false
		levelup_dummy.visible = false
	else:
		level_up_button.visible = true
		levelup_dummy.visible = true
		
		levelup_flash_pop()

	
	
	if active_skills.size() > 1:
		var sel_skill : skill_holder_class = skill_holder.duplicate()
		skill_holder.add_sibling(sel_skill)
		sel_skill.texture = slot1_skill.thumbnail
		
		slot1_skill.setup_desc_for_load()
		sel_skill.skill_tooltip_label.text = "[font_size=30]" + slot1_skill.title + "\n\n" + "[font_size=20][color=gray]" + slot1_skill.description
	
	else:
		skill_holder.texture = slot1_skill.thumbnail
		
		slot1_skill.setup_desc_for_load()
		skill_holder.skill_tooltip_label.text = "[font_size=30]" + slot1_skill.title + "\n\n" + "[font_size=20][color=gray]" + slot1_skill.description
	
	#print(active_skills)
	
	
	await get_tree().create_timer(0.75).timeout
	show_message("LEVEL UP", message, "TRADEBOT")
	leverage.visible = true
	

func _on_skill_select_2_pressed():
	skill_sel_audio.play()
	
	slot2_skill.skill_effect()

	ap.play("skill_sel")
	active_skills += [slot2_skill.skill_id]
	
	level += 1
	sp += level + 2

	var message = "YOU ARE NOW LEVEL " + str(level) + ".\n\n"
	

	message += "YOU HAVE GAINED +" + str(level + 2) + " SP (SKILL POINTS).\nYOU CAN USE THEM FOR UPGRADES AT THE SHOP.\n\n"
	
	if level == 2 or level == 3:
		message += "NEW SHOP ITEMS ARE NOW UNLOCKED.\n"
		
	
	
	
	

	if experience < required_exp:
		level_up_button.visible = false
		levelup_dummy.visible = false
	else:
		level_up_button.visible = true
		levelup_dummy.visible = true
	
		levelup_flash_pop()
	
	if active_skills.size() > 1:
		var sel_skill = skill_holder.duplicate()
		skill_holder.add_sibling(sel_skill)
		sel_skill.texture = slot2_skill.thumbnail
		
		slot2_skill.setup_desc_for_load()
		sel_skill.skill_tooltip_label.text = "[font_size=30]" + slot2_skill.title + "\n\n" + "[font_size=20][color=gray]" + slot2_skill.description
	
	else:
		skill_holder.texture = slot2_skill.thumbnail
		
		slot2_skill.setup_desc_for_load()
		skill_holder.skill_tooltip_label.text = "[font_size=30]" + slot2_skill.title + "\n\n" + "[font_size=20][color=gray]" + slot2_skill.description
		
	#print(active_skills)
	
	await get_tree().create_timer(0.75).timeout
	show_message("LEVEL UP", message, "TRADEBOT")
	leverage.visible = true
	

func _on_skill_select_3_pressed():
	skill_sel_audio.play()
	
	slot3_skill.skill_effect()

	ap.play("skill_sel")
	active_skills += [slot3_skill.skill_id]


	level += 1
	sp += level + 2

	var message = "YOU ARE NOW LEVEL " + str(level) + ".\n\n"
	

	message += "YOU HAVE GAINED +" + str(level + 2) + " SP (SKILL POINTS).\nYOU CAN USE THEM FOR UPGRADES AT THE SHOP.\n\n"
	
	if level == 2 or level == 3:
		message += "NEW SHOP ITEMS ARE NOW UNLOCKED.\n"
		
	
	
	

	if experience < required_exp:
		level_up_button.visible = false
		levelup_dummy.visible = false
	else:
		level_up_button.visible = true
		levelup_dummy.visible = true
	
	if active_skills.size() > 1:
		var sel_skill = skill_holder.duplicate()
		skill_holder.add_sibling(sel_skill)
		sel_skill.texture = slot3_skill.thumbnail
		
		slot3_skill.setup_desc_for_load()
		sel_skill.skill_tooltip_label.text = "[font_size=30]" + slot3_skill.title + "\n\n" + "[font_size=20][color=gray]" + slot3_skill.description
		
	
	else:
		skill_holder.texture = slot3_skill.thumbnail
		
		slot3_skill.setup_desc_for_load()
		skill_holder.skill_tooltip_label.text = "[font_size=30]" + slot3_skill.title + "\n\n" + "[font_size=20][color=gray]" + slot3_skill.description
	
	#print(active_skills)
	
	
	await get_tree().create_timer(0.75).timeout
	show_message("LEVEL UP", message, "TRADEBOT")
	leverage.visible = true


func loadup_skill(skill_index : int):
	var new_skill_location = "res://Skills/skill_" + str(skill_index) + ".tscn"
	var new_skill_load = load(new_skill_location)
	var load_skill = new_skill_load.instantiate()
		
	if active_skills.size() > 0:
		
		var load_skill_holder = skill_holder.duplicate()
		skill_holder.add_sibling(load_skill_holder)
		load_skill_holder.texture = load_skill.thumbnail
		load_skill.setup_desc_for_load()
		load_skill_holder.skill_tooltip_label.text = "[font_size=30]" + load_skill.title + "\n\n" + "[font_size=20][color=gray]" + load_skill.description
		
	else:
		load_skill.setup_desc_for_load()
		skill_holder.texture = load_skill.thumbnail
		skill_holder.skill_tooltip_label.text = "[font_size=30]" + load_skill.title + "\n\n" + "[font_size=20][color=gray]" + load_skill.description
	
	active_skills += [skill_index]
@onready var skill_reroll_button = $TradeScreen/ChooseSkill/SkillRerollButton

@onready var skill_reroll_count_label = $TradeScreen/ChooseSkill/SkillRerollButton/SkillRerollCountLabel

@onready var skill_reroll_audio = $SFX/skillRerollAudio

var max_skill_reroll_count = 0:
	set(value):
		max_skill_reroll_count = value
		skill_reroll_count_label.text = "[center]" + str(skill_reroll_count) + "/" + str(max_skill_reroll_count)
		if skill_reroll_count < 1:
			skill_reroll_button.disabled = true
		else:
			skill_reroll_button.disabled = false
		
		
var skill_reroll_count = 0:
	set(value):
		skill_reroll_count = value
		skill_reroll_count_label.text = "[center]" + str(skill_reroll_count) + "/" + str(max_skill_reroll_count)
		if skill_reroll_count < 1:
			skill_reroll_button.disabled = true
		else:
			skill_reroll_button.disabled = false
			
		if skill_reroll_count > max_skill_reroll_count:
			skill_reroll_count = max_skill_reroll_count



func _on_skill_reroll_button_pressed():
	
	skill_reroll_count -= 1
	if skill_reroll_count == 0:
		skill_reroll_button.disabled = true
	
	slot1_skill = null
	slot2_skill = null
	slot3_skill = null
	
	await get_tree().create_timer(0.2).timeout
	
	skill_reroll_audio.play()
	load_new_skill()



func _on_skill_coverer_pressed():
	choose_skill.visible = false
	
	unplayable = false
	
	#leverage.visible = true

###########################################################################
###########################################################################
###########################################################################
###########################################################################
###########################################################################


#PROFILE SCREEN



#POPUP ALERT

@onready var profile_pop_up_window = $ProfileScreen/SecondaryButtons/ProfilePopUpWindow
@onready var simple_pop_up_box = $ProfileScreen/SecondaryButtons/ProfilePopUpWindow/SimplePopUpBox

@onready var pop_up_title = $ProfileScreen/SecondaryButtons/ProfilePopUpWindow/SimplePopUpBox/PopUpTitle
@onready var pop_up_desc = $ProfileScreen/SecondaryButtons/ProfilePopUpWindow/SimplePopUpBox/PopUpDesc
@onready var noti_sender = $TradeScreen/TradeNotification/NotificationBox/NotiSender


@onready var message = $TradeScreen/Message

@onready var message_icon : message_class = $TradeScreen/Message/MessageIcon

@onready var new_message = $SFX/new_message

@onready var new_message_arrival = $SFX/new_message_arrival


var queued_messages = 0 :
	set(value):
		queued_messages = value
		if queued_messages == 1:
			message_icon.texture = load("res://Graphics/UI/mail/message.png")
		elif queued_messages > 1 and queued_messages < 10:
			message_icon.texture = load("res://Graphics/UI/mail/message" + str(queued_messages) + ".png")
		elif  queued_messages > 9:
			message_icon.texture = load("res://Graphics/UI/mail/message9+.png")
		
var queued_message_info : Dictionary

@onready var noti_thumbnail = $TradeScreen/TradeNotification/NotificationBox/NotiThumbnail

func show_message(title_text:String, desc_text:String, sender_text:String = "null", thumbnail:Resource = load("res://Graphics/UI/skills/bear.png")):
	pass
#	if phase == 1:
#		leverage_dropdown.visible = false
#		new_message_arrival.play()
#		#stop_button.button_pressed = true
#		#unplayable = true
#		queued_messages += 1
#
#		queued_message_info[queued_messages] = {
#			"title_text": title_text,
#			"desc_text": desc_text,
#			"sender_text": sender_text,
#			"queued_messages": queued_messages,
#		}
#		noti_thumbnail.texture = thumbnail
#		message.visible = true


func trigger_simple_popup(title_text:String, desc_text:String):
	
	pop_up_title.text = "[center]" + title_text
	pop_up_desc.text = "[center]" + desc_text
	
	var popup_desc_tween = pop_up_desc.create_tween()
	popup_desc_tween.tween_property(pop_up_desc, "visible_ratio", 1.0, 0.8).from(0.0)
	
	profile_pop_up_window.visible = true
	button_coverer.visible = true
	if new_year_event == true:
		button_coverer.visible = false
	
	
	

func _on_pop_up_clear_button_pressed():
	if demo_end == false:
		clear_open_buttons()
		
		if new_year_event == true:
			new_email()
			new_year_event = false
	else:
		clear_open_buttons()
		buy_sfx.play()
		victory(tr("END OF DEMO"))
		#game_over("END OF DEMO")
	
@onready var warning_pop_up_window_2 = $ProfileScreen/SecondaryButtons/WarningPopUpWindow2
	
@onready var warning_pop_up_title = $ProfileScreen/SecondaryButtons/WarningPopUpWindow2/WarningPopUpBox/WarningPopUpTitle
@onready var warning_pop_up_desc = $ProfileScreen/SecondaryButtons/WarningPopUpWindow2/WarningPopUpBox/WarningPopUpDesc

func _on_warning_pop_up_clear_button_2_pressed():
	clear_open_buttons()
	next_month_stat_change()


func trigger_warning_popup(title_text:String, desc_text:String):
	
	
	
	warning_pop_up_title.text = "[center]" + title_text
	warning_pop_up_desc.text = "[center]" + desc_text
	
	var popup_desc_tween = warning_pop_up_desc.create_tween()
	popup_desc_tween.tween_property(warning_pop_up_desc, "visible_ratio", 1.0, 0.8).from(0.0)
	
	warning_pop_up_window_2.visible = true
	button_coverer.visible = true
	
	dddd_audio.play()
	await get_tree().create_timer(0.8).timeout
	dddd_audio.stop()

#######################
##### STATUS BARS #####
#######################

func setup_status():
	health = preset_health
	max_health = preset_max_health
	health_modifier = all_stat_modifier
	
	sanity = preset_sanity
	max_sanity = preset_max_sanity
	sanity_modifier = all_stat_modifier
	
	reputation = preset_reputation
	max_reputation = preset_max_reputation
	reputation_modifier = all_stat_modifier
	
	excitement = preset_excitement
	max_excitement = preset_max_excitement
	excitement_modifier = all_stat_modifier

func reset_modifier():
	health_modifier = 0
	sanity_modifier = 0
	reputation_modifier = 0
	excitement_modifier = 0

#HEALTH
@onready var health_bar_1 = $ProfileScreen/StatusInfo/StatusBars/HealthBar1
@onready var health_tag = $ProfileScreen/StatusInfo/StatusBarTags/HealthTag
@onready var health_modifier_text = $ProfileScreen/StatusInfo/StatusBarsModifiers/HealthModifierText
@onready var health_current = $ProfileScreen/StatusInfo/StatusBarCurrent/HealthCurrent


@onready var trade_health_bar = $TradeScreen/BarsOnTrade/TradeHealthBar


var preset_health = 50
var preset_max_health = 50

var health_warned_date = 0
var health_warned_month = 0

var health = 50 :
	set(value):
		
		if value > max_health:
			value = max_health
		if value <= 0:
			value = 0
			print("ZERO")
			game_over("MALADY TOOK YOUR FATE")
		
		
		health = value
		
#		if health <= snapped(max_health/20 , 1) and phase == 1:
#			if health_warned_date < today_day - 10 or health_warned_month != today_month:
#				show_message("CRITICAL HEALTH WARNING", "YOUR HEALTH IS UNDER 5%.\nTHIS MAY CAUSE UNDESIRABLE EFFECTS.", "STAT TRACKER")
#				health_warned_date = today_day
#				health_warned_month = today_month
				
		var tween = health_bar_1.create_tween()
		tween.tween_property(health_bar_1, "value", value, 0.2).set_trans(Tween.TRANS_LINEAR)
		
		
		var tween2 = trade_health_bar.create_tween()
		tween.tween_property(trade_health_bar, "value", value, 0.2).set_trans(Tween.TRANS_LINEAR)
		
		health_current.text = "[right]" + str(health) + " / " + str(max_health)
	
var max_health = 50 :
	set(value):
		max_health = value
		health_bar_1.max_value = max_health
		trade_health_bar.max_value = max_health
		
		if health>max_health:
			health = max_health
		
		health_current.text = "[right]" + str(health) + " / " + str(max_health)

var health_modifier = 0 :
	set(value):
		health_modifier = value
		if health_modifier >= 0:
			health_modifier_text.text = "[right][color=green](" + str(snapped(health_modifier,1)) + ")"
		else:
			health_modifier_text.text = "[right][color=crimson](" + str(snapped(health_modifier,1)) + ")"

#SANITY
@onready var sanity_bar_2 = $ProfileScreen/StatusInfo/StatusBars/SanityBar2
@onready var sanity_tag_2 = $ProfileScreen/StatusInfo/StatusBarTags/SanityTag2
@onready var sanity_modifier_text = $ProfileScreen/StatusInfo/StatusBarsModifiers/SanityModifierText
@onready var sanity_current = $ProfileScreen/StatusInfo/StatusBarCurrent/SanityCurrent


@onready var trade_sanity_bar = $TradeScreen/BarsOnTrade/TradeSanityBar


var preset_sanity = 50
var preset_max_sanity = 50

var sanity_warned_date = 0
var sanity_warned_month = 0


var sanity : float = 50 :
	set(value):
		
		if value > max_sanity:
			value = max_sanity
		if value <= 0:
			value = 0
			game_over("YOU DROVE YOURSELF INSANE")
			
		sanity = value
		
#		if sanity <= snapped(max_sanity/20 , 1) and phase == 1:
#			if sanity_warned_date < today_day - 10 or sanity_warned_month != today_month:
#				show_message("CRITICAL SANITY WARNING", "YOUR SANITY IS UNDER 5%.\nTHIS MAY CAUSE UNDESIRABLE EFFECTS.", "STAT TRACKER")
#				sanity_warned_date = today_day
#				sanity_warned_month = today_month
				
		var tween = sanity_bar_2.create_tween()
		tween.tween_property(sanity_bar_2, "value", value, 0.2).set_trans(Tween.TRANS_LINEAR)
		
		var tween2 = trade_sanity_bar.create_tween()
		tween.tween_property(trade_sanity_bar, "value", value, 0.2).set_trans(Tween.TRANS_LINEAR)
		
		sanity_current.text = "[right]" + str(sanity) + " / " + str(max_sanity)
		
	
var max_sanity : float = 50 :
	set(value):
		max_sanity = value
		sanity_bar_2.max_value = max_sanity
		trade_sanity_bar.max_value = max_sanity
		
		if sanity > max_sanity:
			sanity = max_sanity
		
		sanity_current.text = "[right]" + str(sanity) + " / " + str(max_sanity)
		
var sanity_modifier = 0 :
	set(value):
		sanity_modifier = value
		if sanity_modifier >= 0:
			sanity_modifier_text.text = "[right][color=green](" + str(sanity_modifier) + ")"
		else:
			sanity_modifier_text.text = "[right][color=crimson](" + str(sanity_modifier) + ")"

#REPUTATION
@onready var reputation_bar_3 = $ProfileScreen/StatusInfo/StatusBars/ReputationBar3
@onready var reputation_tag_3 = $ProfileScreen/StatusInfo/StatusBarTags/ReputationTag3
@onready var reputation_modifier_text = $ProfileScreen/StatusInfo/StatusBarsModifiers/ReputationModifierText
@onready var reputation_current = $ProfileScreen/StatusInfo/StatusBarCurrent/ReputationCurrent


@onready var trade_reputation_bar = $TradeScreen/BarsOnTrade/TradeReputationBar


var preset_reputation = 50
var preset_max_reputation = 50


var reputation_warned_date = 0
var reputation_warned_month = 0


var reputation = 50 :
	set(value):
		
		if value > max_reputation:
			value = max_reputation
		if value <= 0:
			value = 0
			game_over("YOU WERE FORGOTTEN BY ALL MEN")
			
		reputation = value
		
		
#		if reputation <= snapped(max_reputation/20 , 1) and phase == 1:
#			if reputation_warned_date < today_day - 10 or reputation_warned_month != today_month:
#				show_message("CRITICAL REPUTATION WARNING", "YOUR REPUTATION IS UNDER 5%.\nTHIS MAY CAUSE UNDESIRABLE EFFECTS.", "STAT TRACKER")
#				reputation_warned_date = today_day
#				reputation_warned_month = today_month
		
		var tween = reputation_bar_3.create_tween()
		tween.tween_property(reputation_bar_3, "value", value, 0.2).set_trans(Tween.TRANS_LINEAR)
		
		
		var tween2 = trade_reputation_bar.create_tween()
		tween.tween_property(trade_reputation_bar, "value", value, 0.2).set_trans(Tween.TRANS_LINEAR)
		
		reputation_current.text = "[right]" + str(reputation) + " / " + str(max_reputation)
	
var max_reputation = 50 :
	set(value):
		max_reputation = value
		reputation_bar_3.max_value = max_reputation
		trade_reputation_bar.max_value = max_reputation
		
		
		if reputation > max_reputation:
			reputation = max_reputation
		
		reputation_current.text = "[right]" + str(reputation) + " / " + str(max_reputation)

var reputation_modifier = 0 :
	set(value):
		reputation_modifier = value
		if reputation_modifier >= 0:
			reputation_modifier_text.text = "[right][color=green](" + str(reputation_modifier) + ")"
		else:
			reputation_modifier_text.text = "[right][color=crimson](" + str(reputation_modifier) + ")"



#EXCITEMENT
@onready var excitement_bar_4 = $ProfileScreen/StatusInfo/StatusBars/ExcitementBar4
@onready var excitement_tag_4 = $ProfileScreen/StatusInfo/StatusBarTags/ExcitementTag4
@onready var excitement_modifier_text = $ProfileScreen/StatusInfo/StatusBarsModifiers/ExcitementModifierText
@onready var excitement_current = $ProfileScreen/StatusInfo/StatusBarCurrent/ExcitementCurrent


@onready var trade_excitement_bar = $TradeScreen/BarsOnTrade/TradeExcitementBar


var preset_excitement = 50
var preset_max_excitement = 50


var excitement_warned_date = 0
var excitement_warned_month = 0


var excitement = 50 :
	set(value):
		
		if value > max_excitement:
			value = max_excitement
		if value <= 0:
			value = 0
			game_over("YOU WERE BORED OUT OF YOUR MIND")
		
		excitement = value
		
#		if excitement <= snapped(max_excitement/20 , 1) and phase == 1:
#			if excitement_warned_date < today_day - 10 or excitement_warned_month != today_month:
#				show_message("CRITICAL EXCITEMENT WARNING", "YOUR EXCITEMENT IS UNDER 5%.\nTHIS MAY CAUSE UNDESIRABLE EFFECTS.", "STAT TRACKER")
#				excitement_warned_date = today_day
#				excitement_warned_month = today_month
		
		
		var tween = excitement_bar_4.create_tween()
		tween.tween_property(excitement_bar_4, "value", value, 0.2).set_trans(Tween.TRANS_LINEAR)
		
		var tween2 = trade_excitement_bar.create_tween()
		tween2.tween_property(trade_excitement_bar, "value", value, 0.2).set_trans(Tween.TRANS_LINEAR)
		
		excitement_current.text = "[right]" + str(excitement) + " / " + str(max_excitement)
		
		#excitement = value
	
	
var max_excitement = 50 :
	set(value):
		max_excitement = value
		excitement_bar_4.max_value = max_excitement
		trade_excitement_bar.max_value = max_excitement
		
		if excitement > max_excitement:
			excitement = max_excitement
			
		excitement_current.text = "[right]" + str(excitement) + " / " + str(max_excitement)

var excitement_modifier = 0 :
	set(value):
		excitement_modifier = value
		if excitement_modifier >= 0:
			excitement_modifier_text.text = "[right][color=green](" + str(excitement_modifier) + ")"
		else:
			excitement_modifier_text.text = "[right][color=crimson](" + str(excitement_modifier) + ")"



var game_over_triggered = false:
	set(value):
		game_over_triggered = value
		
		if game_over_triggered == true:
			can_save = false
			
			print("///save err: GAME OVER")

#@onready var game_over_screen = $ProfileScreen/GameOverScreen
@onready var game_over_screen = $GameOverScreen

@onready var game_over_sfx = $SFX/game_over_sfx
@onready var game_over_sfx_2 = $SFX/game_over_sfx2

@onready var game_over_desc = $GameOverScreen/GameOverFrame/GameOverDesc
@onready var game_over_desc_2 = $GameOverScreen/GameOverFrame/GameOverDesc2
@onready var game_over_desc_3 = $GameOverScreen/GameOverFrame/GameOverDesc3


@onready var game_over_text = $GameOverScreen/GameOverText
@onready var game_over_sfx_1 = $SFX/gameOverSfx1


func game_over_text_tween():
	var temptext_tween = game_over_text.create_tween()
	temptext_tween.tween_property(game_over_text, "visible_ratio", 1.0, 0.8).from(0.0)

func game_over(reason_of_death:String):
	var current_speed = Engine.time_scale
	
	for x in all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	Engine.time_scale = 1
	ap.speed_scale = 1
	newday_animation.speed_scale = 1
	animation_player_full_loop.speed_scale = 1
	screenshake_animation.speed_scale = 1
	var bg_shader = bg.material
	bg_shader.set("shader_parameter/spin_speed" , 10)
	start_day_button_shine.set("shader_parameter/speed", 0.7)
	move_mode_highlight.set("shader_parameter/Speed", 0.7)
	
	settings_button.disabled = true
	
	if game_over_triggered == false:
		
		
		game_over_triggered = true
		
		save()
		
		#continue_button.disabled = true
		start_day_button.disabled = true
		buy_queued_button.disabled = true
		skip_round_button.disabled = true
		short_queued_button.disabled = true
		
		move_mode_button.disabled = true
		remove_mode_button.disabled = true
		merge_mode_button.disabled = true
		
		buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
		skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
		short_queued_button.modulate = Color(0.5,0.5,0.5,1)
		
		if phase == 2:
			game_over_screen.position = Vector2(1528,-748)
		elif phase == 1:
			game_over_screen.position = Vector2(90,-748)
		
		stop_button.button_pressed = true
		
		
		#var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		
		var parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		
		#GAMEOVER DESC
		game_over_desc.text = "[center]" + reason_of_death
		game_over_desc.text += "\n" + tr(SaveNum.all_difficulties[str(SaveNum.difficulty)]["name"])
		
		var desc2_text : String
		
		total_play_time += (Time.get_unix_time_from_system() - start_time)
		
		var total_play_min : String = str(floori(total_play_time/60))
		if int(total_play_min) < 10:
			total_play_min = "0" + total_play_min
		
		var total_play_sec : String = str(floori(total_play_time - (int(total_play_min)*60)))
		if int(total_play_sec) < 10:
			total_play_sec = "0" + total_play_sec
		
		var desc2_line1 = tr("[center]PLAY TIME: ") + str(total_play_min) + ":" + str(total_play_sec)
		
		var desc2_line2 = tr("DAY: ") + str(today_rework_day)
		var desc2_line3 = tr("BALANCE: ") + "$" + str(format_number_big(fin_score))
		var desc2_line4 = tr("TOKENS: ") + str(tokens)
		
		
		desc2_line3 = loc_currency(desc2_line3)
		
		balance = fin_score
		
		desc2_text = desc2_line1 + "\n" + desc2_line2 + "\n" + desc2_line3 + "\n" + desc2_line4
		
		game_over_desc_2.text = desc2_text
		

		var new_win_rate: float = (parsed_save["win_count"] / (parsed_save["win_count"] + (parsed_save["lose_count"]+1))) * 100
		#global_save_data.win_rate = (global_save_data.win_count / (global_save_data.win_count + global_save_data.lose_count)) * 100
		new_win_rate = snapped(new_win_rate, 0.1)
		
		if parsed_save["lose_count"] + parsed_save["win_count"] == 0:
			parsed_save["win_rate"] = 0
		
		var desc3_line1 = tr("[center]WIN RATE: ") + str(new_win_rate) + "%"
		var desc3_line2 = "(" + str(parsed_save["win_count"]) + tr(" WINS ") + str(parsed_save["lose_count"]) + tr(" LOSSES)")
		
		
		
		
		#var old_global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
			#ResourceSaver.save(global_save_data, "user://savegame0.tres")

		if is_endless == false:
			parsed_save["win_rate"] = new_win_rate
			if portrait_id != 11:
				parsed_save["lose_count"] += 1
			
			var jsonstring = JSON.stringify(parsed_save)
			
		
			var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
			save_file.store_string(jsonstring)  # Writes your clean JSON
			save_file.close()
			
			
			
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		desc3_line2 = "(" + str(parsed_save["win_count"]) + tr(" WINS ") + str(parsed_save["lose_count"]) + tr(" LOSSES)")
		
		
		game_over_desc_3.text = desc3_line1 + "\n" + desc3_line2
		
		#ap.play("game_over")
		
		if enable_flash == true:
			ap.play("game_over")
		else:
			ap.play("game_over_noflash")
		
		recursive_update_button_focus(self, 0)
		
		if is_controller == true:
			replay_button_gameover.focus_mode = 2
			mainmenu_button_gameover.focus_mode = 2
			
			replay_button_gameover.grab_focus()
		
		
		end_message_label.text = tr("[shake][color=firebrick][center]FIRED")
		surrender_button.visible = false
		
		trade_bgm.stream_paused = true
		bgm_in.stream_paused = true
		rand_bgm_1.stream_paused = true
		rand_bgm_2.stream_paused = true
		rand_bgm_3.stream_paused = true
		rand_bgm_4.stream_paused = true
		rand_bgm_5.stream_paused = true
		rand_bgm_6.stream_paused = true
		rand_bgm_7.stream_paused = true
		rand_bgm_8.stream_paused = true
		rand_bgm_9.stream_paused = true
		rand_bgm_10.stream_paused = true
		
		
		await get_tree().create_timer(0.1).timeout
		game_over_sfx_1.play()
		#game_over_sfx_2.play()
		await get_tree().create_timer(1.6).timeout
		
		game_over_sfx.play()
		
		#game_over_sfx.finished
		await get_tree().create_timer(5).timeout
		trade_bgm.stream_paused = false
		bgm_in.stream_paused = false
		rand_bgm_1.stream_paused = false
		rand_bgm_2.stream_paused = false
		rand_bgm_3.stream_paused = false
		rand_bgm_4.stream_paused = false
		rand_bgm_5.stream_paused = false
		rand_bgm_6.stream_paused = false
		rand_bgm_7.stream_paused = false
		rand_bgm_8.stream_paused = false
		rand_bgm_9.stream_paused = false
		rand_bgm_10.stream_paused = false
#		var tween = self.create_tween()
#		tween.tween_property(trade_bgm, "volume_db", -20, 2).from(-5)
#		#trade_bgm.stop()
#		await get_tree().create_timer(0.2).timeout
		AudioServer.playback_speed_scale *= 0.8
		
		#game_over_sfx.play()
#		await get_tree().create_timer(2.5).timeout
		
		
		
		var tween2 = self.create_tween()
		tween2.tween_property(trade_bgm, "volume_db", 0, 2).from(-20)
		
#		
		format_new_log(tr("[shake][color=firebrick]YOU HAVE BEEN FIRED."))
#
#
#		for x in 10:
#			await get_tree().create_timer(0.2).timeout
#
#			AudioServer.playback_speed_scale *= 0.95

	Engine.time_scale = current_speed
	ap.speed_scale = 1/current_speed
	newday_animation.speed_scale = 1/current_speed
	animation_player_full_loop.speed_scale = 1/current_speed
	screenshake_animation.speed_scale = 1/current_speed
	bg_shader = bg.material
	bg_shader.set("shader_parameter/spin_speed" , 10/current_speed)
	var newn = 0.7/Engine.time_scale
	start_day_button_shine.set("shader_parameter/speed", newn)
	move_mode_highlight.set("shader_parameter/Speed", newn)
	
	settings_button.disabled = false

###############
### VICTORY ###
###############

@onready var victory_sfx = $SFX/victory_sfx
@onready var victory_screen = $VictoryScreen


@onready var victory_desc = $VictoryScreen/VictoryFrame/VictoryDesc
@onready var victory_title = $VictoryScreen/VictoryFrame/VictoryTitle

@onready var victory_desc_2 = $VictoryScreen/VictoryFrame/VictoryDesc2
@onready var victory_desc_3 = $VictoryScreen/VictoryFrame/VictoryDesc3
@onready var replay_button = $VictoryScreen/VictoryFrame/ReplayButton
@onready var continue_button = $VictoryScreen/VictoryFrame/ContinueButton


var has_won = false:
	set(value):
		has_won = value
		
		if has_won == true:
			can_save = false
			print("///SAVE ERR: victory")
		
var victory_sequence = false

@onready var surrender_button = $TradeScreen/DownBar/SurrenderButton


func victory(vic_cond : String):
	
	for x in all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	if OS.has_feature("DEMO"):
		set_achievement("ACH_DEMOEND")
		#Steam.uploadLeaderboardScore(fin_score)
		

		vic_text.text = tr("THANK YOU FOR PLAYING!")
		vic_text.text += tr("\nYOU'VE BEATEN THE DEMO.")
		vic_text.text += tr("\nIF YOU'VE ENJOYED PLAYING, BUY NOW TO EXPERIENCE FULL GAMEPLAY WITH ALL THE CARDS, PERKS, CHARACTERS, DIFFICULTIES, AND MORE!")
#
	if OS.has_feature("DEMO") == false:
		
		if full_deck.size() >= 100:
			ach_unlocked(3)
			set_achievement("ACH_ULC_APE")
		
		if max_pill >= 10:
			ach_unlocked(5)
			set_achievement("ACH_ULC_PHARM")
		
		if fin_score >= 1_000_000:
			ach_unlocked(6)
			set_achievement("ACH_ULC_KNIFE")
			
		
		if portrait_id == 1:
			set_achievement("ACH_INSIDER")
		elif portrait_id == 2:
			set_achievement("ACH_HAND")
		elif portrait_id == 3:
			set_achievement("ACH_APE")
		elif portrait_id == 4:
			set_achievement("ACH_SWAN")
		elif portrait_id == 5:
			set_achievement("ACH_PHARM")
		elif portrait_id == 6:
			set_achievement("ACH_KNIFE")
		elif portrait_id == 7:
			set_achievement("ACH_COMPUTER")
		elif portrait_id == 8:
			set_achievement("ACH_FLIES")
		elif portrait_id == 9:
			set_achievement("ACH_PLUTO")
		elif portrait_id == 10:
			set_achievement("ACH_CROWD")

		
		
		if SaveNum.difficulty == 0:
			ach_unlocked(1001)
			set_achievement("ACH_INTERN")
			
		elif SaveNum.difficulty == 1:
			ach_unlocked(1002)
			set_achievement("ACH_JUNIOR")
			
		elif SaveNum.difficulty == 2:
			ach_unlocked(1003)
			set_achievement("ACH_SENIOR")
			
		elif SaveNum.difficulty == 3:
			ach_unlocked(1004)
			set_achievement("ACH_DIRECTOR")
			
		elif SaveNum.difficulty == 4:
			ach_unlocked(1005)
			set_achievement("ACH_CHAIRMAN")
			
		elif SaveNum.difficulty == 5:
			
			ach_unlocked(7)
			set_achievement("ACH_ULC_COMPUTER")
			
			if portrait_id == 1:
				set_achievement("ACH_INSIDERX")
			elif portrait_id == 2:
				set_achievement("ACH_HANDX")
			elif portrait_id == 3:
				set_achievement("ACH_APEX")
			elif portrait_id == 4:
				set_achievement("ACH_SWANX")
			elif portrait_id == 5:
				set_achievement("ACH_PHARMX")
			elif portrait_id == 6:
				set_achievement("ACH_KNIFEX")
			elif portrait_id == 7:
				set_achievement("ACH_COMPUTERX")
			elif portrait_id == 8:
				set_achievement("ACH_FLIESX")
			elif portrait_id == 9:
				set_achievement("ACH_PLUTOX")
			elif portrait_id == 10:
				set_achievement("ACH_CROWDX")

#
#	if full_deck.keys().size() >= 30:
#
	
#	if fin_score >= 10000:
#
	
	var current_speed = Engine.time_scale
	
	Engine.time_scale = 1
	ap.speed_scale = 1
	newday_animation.speed_scale = 1
	animation_player_full_loop.speed_scale = 1
	screenshake_animation.speed_scale = 1
	var bg_shader = bg.material
	bg_shader.set("shader_parameter/spin_speed" , 10)
	start_day_button_shine.set("shader_parameter/speed", 0.7)
	move_mode_highlight.set("shader_parameter/Speed", 0.7)
	settings_button.disabled = true
		
	if demo_end == false:
		
		
		
		victory_sequence = true
		
		stop_button.button_pressed = true
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		
		var parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		if parsed_save.has("difficulty_status") == true:
			if parsed_save["difficulty_status"].has(str(difficulty)) == true:
				if parsed_save["difficulty_status"][str(difficulty)]["cleared_chars"].has(SaveNum.current_char) == false:
					parsed_save["difficulty_status"][str(difficulty)]["cleared_chars"] += [float(portrait_id)]
		
			for x in parsed_save["difficulty_status"]:
				SaveNum.all_difficulties[str(x)]["cleared_chars"] = parsed_save["difficulty_status"][str(x)]["cleared_chars"]
				SaveNum.all_difficulties[str(x)]["lock_status"] = parsed_save["difficulty_status"][str(x)]["lock_status"]
				
			
		
		if has_won == false and is_endless == false:
			
			if portrait_id != 11:
				parsed_save["win_count"] += 1
			
			var jsonstring = JSON.stringify(parsed_save)
		
			var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
			save_file.store_string(jsonstring)  # Writes your clean JSON
			save_file.close()
			
			if OS.has_feature("DEMO") == false:
				if parsed_save["ach_queue_dic"]["8"]["is_queued"] == 0:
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
						ach_unlocked(8)
						
				if parsed_save["win_count"] >= 3:
					ach_unlocked(9)
					set_achievement("ACH_ULC_PLU")
			
				
				
				
			
			
#			global_save_data = SafeResourceLoader.load("user://savegame0.tres") as global_save
#			global_save_data.win_count += 1
		
			has_won = true
			
			#continue_button.disabled = true
			start_day_button.disabled = true
			buy_queued_button.disabled = true
			skip_round_button.disabled = true
			short_queued_button.disabled = true
			
			move_mode_button.disabled = true
			remove_mode_button.disabled = true
			merge_mode_button.disabled = true
			
			buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
			skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
			short_queued_button.modulate = Color(0.5,0.5,0.5,1)
			
			surrender_button.visible = false
			end_message_label.text = tr("[shake][center]PROMOTED")
			#format_new_log(tr("[center]PROMOTED"))
			
			format_new_log(tr("[shake][color=green]CONGRATULATIONS. YOU HAVE BEEN PROMOTED"))
			
		
		
		global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		
		parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		victory_desc.text = "[center]" + vic_cond
		victory_desc.text += "\n" + tr(SaveNum.all_difficulties[str(SaveNum.difficulty)]["name"])
			
		var desc2_text : String
		
		
		total_play_time += (Time.get_unix_time_from_system() - start_time)
		
		var total_play_min : String = str(floori(total_play_time/60))
		if int(total_play_min) < 10:
			total_play_min = "0" + total_play_min
		
		var total_play_sec : String = str(floori(total_play_time - (int(total_play_min)*60)))
		if int(total_play_sec) < 10:
			total_play_sec = "0" + total_play_sec
		var desc2_line1 = tr("[center]PLAY TIME: ") + str(total_play_min) + ":" + str(total_play_sec)
	
		var desc2_line2 = tr("DAY: ") + str(today_rework_day)
		var desc2_line3 = tr("BALANCE: ") + "$" + str(format_number_big(fin_score))
		var desc2_line4 = tr("TOKENS:") + str(tokens)
		
		desc2_line3 = loc_currency(desc2_line3)
		
		balance = fin_score
		
		desc2_text = desc2_line1 + "\n" + desc2_line2 + "\n" + desc2_line3 + "\n" + desc2_line4
		
		victory_desc_2.text = desc2_text
		
		var new_rate : float = ((parsed_save["win_count"]) / ((parsed_save["win_count"]) + parsed_save["lose_count"])) * 100
		new_rate = snapped(new_rate, 0.01)
		
		if parsed_save["lose_count"] + parsed_save["win_count"] + 1== 0:
			new_rate = 0
		var desc3_line1 = tr("[center]WIN RATE: ") + str(new_rate) + "%"
		var desc3_line2 = "(" + str(parsed_save["win_count"]) + tr(" WINS ") + str(parsed_save["lose_count"]) + tr(" LOSSES)")
		
		victory_desc_3.text = desc3_line1 + "\n" + desc3_line2
		
		
		
		
		
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		parsed_save["win_rate"] = new_rate
		
		
		var jsonstring = JSON.stringify(parsed_save)
		
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
		

		
		trade_bgm.stream_paused = true
		bgm_in.stream_paused = true
		rand_bgm_1.stream_paused = true
		rand_bgm_2.stream_paused = true
		rand_bgm_3.stream_paused = true
		rand_bgm_4.stream_paused = true
		rand_bgm_5.stream_paused = true
		rand_bgm_6.stream_paused = true
		rand_bgm_7.stream_paused = true
		rand_bgm_8.stream_paused = true
		rand_bgm_9.stream_paused = true
		rand_bgm_10.stream_paused = true
		
		if has_new_ach == false and OS.has_feature("DEMO"):
			vic_text.text += tr("\n\nIF YOU'VE ENJOYED INSIDER TRADING, LEAVE YOUR THOUGHTS ON STEAM OR OUR DISCORD!")
		
		vic_text.visible_ratio = 1
		vic_desc_frame.size.y = vic_text.get_content_height() + 10
		vic_frame.size.y = vic_desc_frame.size.y + 30 + 20
		vic_text.visible_ratio = 0
	
		await get_tree().create_timer(0.5).timeout
		#ap.play("victory")
		
		
		if enable_flash == true:
			ap.play("victory")
		else:
			ap.play("victory_noflash")
		
		
		recursive_update_button_focus(self, 0)
		
		if is_controller == true:
			continue_button.focus_mode = 2
			replay_button.focus_mode = 2
			mainmenu_button.focus_mode = 2
		
			continue_button.grab_focus()
		
		
		
		victory_sfx.play()
		
		
		await get_tree().create_timer(7.5).timeout
		
		
		AudioServer.playback_speed_scale *= 1.2
		
		#game_over_sfx.play()
	#		await get_tree().create_timer(2.5).timeout
		
		trade_bgm.stream_paused = false
		bgm_in.stream_paused = false
		rand_bgm_1.stream_paused = false
		rand_bgm_2.stream_paused = false
		rand_bgm_3.stream_paused = false
		rand_bgm_4.stream_paused = false
		rand_bgm_5.stream_paused = false
		rand_bgm_6.stream_paused = false
		rand_bgm_7.stream_paused = false
		rand_bgm_8.stream_paused = false
		rand_bgm_9.stream_paused = false
		rand_bgm_10.stream_paused = false
		
		victory_sequence = false
		
		var tween2 = self.create_tween()
		tween2.tween_property(trade_bgm, "volume_db", 0, 2).from(-20)
	
	
	
	elif demo_end == true:
		has_won = true
		victory_sequence = true
		
		stop_button.button_pressed = true
		
		continue_button.disabled = true
		start_day_button.disabled = true
		buy_queued_button.disabled = true
		skip_round_button.disabled = true
		short_queued_button.disabled = true
		
		move_mode_button.disabled = true
		remove_mode_button.disabled = true
		merge_mode_button.disabled = true
		
		buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
		skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
		short_queued_button.modulate = Color(0.5,0.5,0.5,1)
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		
		var parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		#var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
		#global_save_data.win_count += 1
		
		victory_title.text = tr("[center]END OF DEMO")
		victory_desc.text = "[center]" + vic_cond
		
		
			
		var desc2_text : String
		
		
		total_play_time += (Time.get_unix_time_from_system() - start_time)
		
		var total_play_min : String = str(floori(total_play_time/60))
		if int(total_play_min) < 10:
			total_play_min = "0" + total_play_min
		
		var total_play_sec : String = str(floori(total_play_time - (int(total_play_min)*60)))
		if int(total_play_sec) < 10:
			total_play_sec = "0" + total_play_sec
		var desc2_line1 = tr("[center]PLAY TIME: ") + str(total_play_min) + ":" + str(total_play_sec)

		var desc2_line2 = tr("DAY: ") + str(today_rework_day)
		var desc2_line3 = tr("BALANCE: ") + "$" + str(format_number_big(fin_score))
		var desc2_line4 = tr("TOKENS:") + str(tokens)
		
		desc2_line3 = loc_currency(desc2_line3)
		
		balance = fin_score
		
		desc2_text = desc2_line1 + "\n" + desc2_line2 + "\n" + desc2_line3 + "\n" + desc2_line4
		
		victory_desc_2.text = desc2_text
		
		
		var new_rate : float = ((parsed_save["win_count"]) / (parsed_save["win_count"] + parsed_save["lose_count"])) * 100
		new_rate = snapped(new_rate, 0.01)
		
		if parsed_save["lose_count"] + parsed_save["win_count"] + 1 == 0:
			new_rate = 0
		var desc3_line1 = tr("[center]WIN RATE: ") + str(new_rate) + "%"
		var desc3_line2 = "(" + str(parsed_save["win_count"]) + tr(" WINS ") + str(parsed_save["lose_count"]) + tr(" LOSSES)")
		
		victory_desc_3.text = desc3_line1 + "\n" + desc3_line2
		
		
		
		

		
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		parsed_save["win_rate"] = new_rate
		#parsed_save["win_count"] += 1
		
		var jsonstring = JSON.stringify(parsed_save)
		

		
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
		
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		
		trade_bgm.stream_paused = true
		bgm_in.stream_paused = true
		rand_bgm_1.stream_paused = true
		rand_bgm_2.stream_paused = true
		rand_bgm_3.stream_paused = true
		rand_bgm_4.stream_paused = true
		rand_bgm_5.stream_paused = true
		rand_bgm_6.stream_paused = true
		rand_bgm_7.stream_paused = true
		rand_bgm_8.stream_paused = true
		rand_bgm_9.stream_paused = true
		rand_bgm_10.stream_paused = true
		
		victory_sequence = false
		
		await get_tree().create_timer(0.5).timeout
		#ap.play("victory")
		
		if enable_flash == true:
			ap.play("victory")
		else:
			ap.play("victory_noflash")
		
		recursive_update_button_focus(self, 0)
		
		if is_controller == true:
			continue_button.focus_mode = 2
			replay_button.focus_mode = 2
			mainmenu_button.focus_mode = 2
			
			continue_button.grab_focus()
		
		
		
		
		victory_sfx.play()
		
		
		await get_tree().create_timer(7.5).timeout
		
		
		AudioServer.playback_speed_scale *= 1.2
		
		#game_over_sfx.play()
	#		await get_tree().create_timer(2.5).timeout
		
		trade_bgm.stream_paused = false
		bgm_in.stream_paused = false
		rand_bgm_1.stream_paused = false
		rand_bgm_2.stream_paused = false
		rand_bgm_3.stream_paused = false
		rand_bgm_4.stream_paused = false
		rand_bgm_5.stream_paused = false
		rand_bgm_6.stream_paused = false
		rand_bgm_7.stream_paused = false
		rand_bgm_8.stream_paused = false
		rand_bgm_9.stream_paused = false
		rand_bgm_10.stream_paused = false
		
		victory_sequence = false
		
		var tween2 = self.create_tween()
		tween2.tween_property(trade_bgm, "volume_db", 0, 2).from(-20)

	
	
	Engine.time_scale = current_speed

	ap.speed_scale = 1/current_speed
	newday_animation.speed_scale = 1/current_speed
	animation_player_full_loop.speed_scale = 1/current_speed
	screenshake_animation.speed_scale = 1/current_speed
	bg_shader = bg.material
	bg_shader.set("shader_parameter/spin_speed" , 10/current_speed)
	
	start_day_button_shine.set("shader_parameter/speed", 0.7/Engine.time_scale)
	move_mode_highlight.set("shader_parameter/Speed", 0.7/Engine.time_scale)
	
	settings_button.disabled = false


var on_replay = false

func _on_replay_button_pressed():
	
	if OS.has_feature("DEMO") == true:
		ach_unlocked(2)
		
	ap.stop()
	ap.play("RESET")
	on_replay = true
	game_over_triggered = true
	#continue_button.disabled = true
	start_day_button.disabled = true
	buy_queued_button.disabled = true
	skip_round_button.disabled = true
	short_queued_button.disabled = true
	
	buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
	skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
	short_queued_button.modulate = Color(0.5,0.5,0.5,1)
	can_save = false
	print("///save err: IS ON REPLAY")
	
#	var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
#	global_save_data.game_count += 1
#	ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
	var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
	#ResourceSaver.save(global_save_data, "user://savegame0.tres")
	
	
	var parsed_save = JSON.parse_string(global_save_data.get_as_text())
	global_save_data.close()
	
	if portrait_id != 11:
		
		if parsed_save != null:
			parsed_save["game_count"] += 1
			
			
			if is_endless == false:
				parsed_save["lose_count"] += 1
		
	var jsonstring = JSON.stringify(parsed_save)
	
	var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
	save_file.store_string(jsonstring)  # Writes your clean JSON
	save_file.close()
		

	AudioServer.playback_speed_scale = 1
	
	#get_tree().reload_current_scene()
	Events.change_scene.emit("res://MainScreen.tscn")
	#get_tree().change_scene_to_file("res://scene_reloader.tscn")

func _on_mainmenu_button_pressed():
	if OS.has_feature("DEMO") == true:
		ach_unlocked(2)
		
	Input.set_custom_mouse_cursor(temp_cursor)
	can_save = false
	AudioServer.playback_speed_scale = 1
	#DirAccess.remove_absolute("user://save" + str(SaveNum.save_number) + "/savegame" + str(SaveNum.save_number) + ".tres")
	#get_tree().change_scene_to_file("res://start_screen.tscn")
	Events.change_scene.emit("res://start_screen.tscn")
	
var is_endless = false:
	set(value):
		is_endless = value
		
		if is_endless == true:
			can_save = true
		
@onready var end_visibility = $EndVisibility

func _on_continue_button_pressed():
	
	if is_controller == true:
		recursive_update_button_focus(self, 2)
	
	game_data_copy.visible = false
	
	is_endless = true
	end_visibility.visible = false
	surrender_button.visible = true
	AudioServer.playback_speed_scale = 1
	victory_screen.visible = false
	
	end_day()
	_on_reroll_hand()
	
	#today_rework_day += 1
	#alt_data += 0.1
	if cus_stacking_balance == true:
		balance -= week_due_debt
		
	else:
		balance = 1000
				
	if difficulty != -1:
		if daily_report.debt_days.has(str(today_rework_day)) == true :
			if cus_fluid_target_based_on_balance == false and portrait_id != 9:
				week_due_debt = daily_report.debt_days[str(today_rework_day)] * week_debt_mult
			elif portrait_id == 9:
				week_due_debt = daily_report.pluto_debt_days[str(today_rework_day)] * week_debt_mult
			else:
				week_due_debt = balance * daily_report.debt_days_multbased[str(today_rework_day)] * week_debt_mult
		else:
			week_due_debt *= (today_rework_day/2)
	else:
		if daily_report.debt_days_easy.has(str(today_rework_day)) == true :
			if cus_fluid_target_based_on_balance == false and portrait_id != 9:
				week_due_debt = daily_report.debt_days_easy[str(today_rework_day)] * week_debt_mult
			elif portrait_id == 9:
				week_due_debt = daily_report.pluto_debt_days_easy[str(today_rework_day)] * week_debt_mult
			else:
				week_due_debt = balance * daily_report.debt_days_multbased_easy[str(today_rework_day)] * week_debt_mult
		else:
			week_due_debt *= (today_rework_day/2)
			
		
	today_rework_day += 1
	alt_data += 0.1
			
	button_controls.visible = false
	next_button_control.visible = true
	
	next_button.grab_focus()
	
	
	
	#get_tree().reload_current_scene()

######SECONDARY BUTTON EXAMPLE#########

#func _on_test_button_1_pressed():
#	button_coverer.visible = true
#	test_button_2.visible = true
#
#
#
#func _on_test_button_2_pressed():
#
#	test_button_22.visible = true
#
#
#
#func _on_test_button_22_pressed():
#	clear_open_buttons()

#############################
#SECONDARY BUTTON MANAGEMENT#
#############################

@onready var button_coverer = $ProfileScreen/ButtonCoverer

@onready var secondary_buttons = $ProfileScreen/SecondaryButtons


func _on_button_coverer_pressed():
	clear_open_buttons()



func clear_open_buttons():
	var repeat_count = secondary_buttons.get_child_count()
	var child_index = 0
	
	for x in repeat_count:
			
		var sel_child = secondary_buttons.get_child(child_index)
		
		sel_child.visible = false
		
		child_index += 1
	
	button_coverer.visible = false


@onready var next_month_button = $ProfileScreen/NextMonthButton
@onready var full_coverer = $ProfileScreen/FullCoverer

#NEXT TURN BUTTON


var fatal_stat_count = 0


func _on_next_month_button_pressed():
	full_coverer.visible = true
	low_bal_warning = true
	fatal_stat_count = 0
	
	if health + health_modifier <= 0:
		fatal_stat_count += 1
		
	if sanity + sanity_modifier <= 0:
		fatal_stat_count += 1
	if reputation + reputation_modifier <= 0:
		fatal_stat_count += 1
	if excitement + excitement_modifier <= 0:
		fatal_stat_count += 1
	
	print(fatal_stat_count)
	
	if fatal_stat_count > 0:
		full_coverer.visible = false
		trigger_warning_popup("VITAL STATS CRITICAL", "YOU HAVE " + str(fatal_stat_count) + " VITAL STATS THAT ARE DANGEROUSLY LOW.\n" +"PROCEEDING WITH CURRENT VITAL STATS WILL RESULT IN UNDESIRABLE RESULTS.\nFILL IT UP WITH SHOP ITEMS.")

	else:
		next_month_stat_change()
	
	
	age_effects_updated = false

@onready var next_month_bad = $SFX/nextMonthBad
@onready var next_month_good = $SFX/nextMonthGood


func next_month_stat_change():
	
	health += health_modifier
	sanity += sanity_modifier
	reputation += reputation_modifier
	excitement += excitement_modifier
	
	if health > 0 and sanity > 0 and reputation > 0 and excitement > 0:
	
		apply_income()
		
		if game_over_triggered == false:
			if health_modifier + sanity_modifier + reputation_modifier + excitement_modifier <= 0:
				if enable_flash == true:
					newday_animation.play("NewPhase")
				else:
					newday_animation.play("NewPhase_noflash")
				var tween = self.create_tween()
				tween.tween_property(trade_bgm, "volume_db", 0, 3).from(-10)
				next_month_bad.play()
			else:
				if enable_flash == true:
					newday_animation.play("NewPhase")
				else:
					newday_animation.play("NewPhase_noflash")
				var tween = self.create_tween()
				tween.tween_property(trade_bgm, "volume_db", 0, 3).from(-10)
				next_month_good.play()
		await get_tree().create_timer(1).timeout
		
		main_camera.global_position = trade_screen_pos
		phase = 1
		phase_2_onready = false
		full_coverer.visible = false


#################
###AGE EFFECTS###
#################

#INFLATION

var inflation : float = 5:
	set(value):
		inflation = value
		age_effects_inflation.text = "INFLATION (+" + str(inflation) + "%) / ALL COSTS UP"
var inflation_rate = 2

var prev_inflation = 5

#ALL STAT MODIFIER

var all_stat_modifier = -15
var all_stat_modifier_add = 3

var prev_all_stat_modifier = -5

#AGE EFFECT UPDATE

@onready var age_effects_all_stats = $ProfileScreen/AgeEffects/AgeEffectsAllStats
@onready var age_effects_inflation = $ProfileScreen/AgeEffects/AgeEffectsInflation
@onready var age_text_profile = $ProfileScreen/Profile/AgeTextProfile


var age_effects_updated = false

func update_age_effects():
	
	
	
	if today_month == 1 and age_effects_updated == false:
		
		
		age_effects_updated = true
		
		
		if inflation != 0:
			inflation *= inflation_rate
		else:
			inflation = 5
			
		all_stat_modifier -= all_stat_modifier_add
		health_modifier -= all_stat_modifier_add
		sanity_modifier -= all_stat_modifier_add
		reputation_modifier -= all_stat_modifier_add
		excitement_modifier -= all_stat_modifier_add
	

	

	inflation = snapped(inflation, 0.1)
		
	
		
	age_text_profile.text = "AGE: " + str(today_age)
	age_effects_all_stats.text = "STAT DECAY (" + str(all_stat_modifier) + ") / QUARTER"
	age_effects_inflation.text = "INFLATION (+" + str(inflation) + "%) / ALL COSTS UP"

@onready var net_income_text = $ProfileScreen/Profile/NetIncomeText
@onready var income_text = $ProfileScreen/Profile/IncomeText



var net_income = 0:
	set(value):
		net_income = value
		#update_income()
		
var income = 0:
	set(value):
		income = value
		update_income()
		
var expense = 0:
	set(value):
		expense = value
		update_income()
		
func update_income():
	
	net_income = (income * income_mult) - expense
	net_income_text.text = "INCOME: $" + str(format_number_big_with_k(net_income))
	income_text.text = "[right] INCOME:(" + str(income*income_mult) + ") \n- EXPENSE: (" + str(expense) + ")"

func count_income(target_numb):
	net_income_text.text = "INCOME: $" + str(snapped(target_numb, 0.01))

func apply_income():
	balance += net_income
	var balance_tween = self.create_tween()
	balance_tween.tween_method(self.count_income, snapped(net_income, 0.1), snapped(0, 0.01), 0.5)
	




#####################
##### PROF MAIL #####
#####################

@onready var profile_mail = $ProfileScreen/ProfileMail
@onready var mail_closed : mail = $ProfileScreen/ProfileMail/MailClosed

@onready var new_mail_arrival = $SFX/new_mail_arrival
@onready var new_mail = $SFX/new_mail


func new_email():
	print("new email func")
	#new_mail_arrival.play()
	profile_mail.visible = true
	mail_closed.new_mail()


@onready var select_event_window = $ProfileScreen/SecondaryButtons/SelectEventWindow
@onready var simple_tick = $SFX/simple_tick
@onready var select_event_desc = $ProfileScreen/SecondaryButtons/SelectEventWindow/SelectEventBox/SelectEventDesc

@onready var select_event_choice_1 = $ProfileScreen/SecondaryButtons/SelectEventWindow/SelectEventBox/SelectEventChoice1
@onready var select_event_choice_4 = $ProfileScreen/SecondaryButtons/SelectEventWindow/SelectEventBox/SelectEventChoice4


var just_time_slipped = false
var pre_timeslip_bal = 0
var after_timeslip_bal = 0
var objective_ended = false
var objective_succeeded = false
var objective_lost = 0
var objective_gained_sp = 0

func open_event_selection():
	if just_time_slipped == false:
		select_event_window.visible = true
		
		if today_value_change >= 0:
			select_event_desc.text = "[center] FOR THE PAST QUARTER, YOU EARNED\n[color=green]$" + str(format_number_big(today_value_change)) + "(+" + str(snapped(total_value_percent, 0.1)) + "%)[/color] THROUGH TRADING STOCKS.\n\nASIDE FROM STOCKS, YOU SPENT TIME TRAINING YOUR STATS."
		else:
			select_event_desc.text = "[center] FOR THE PAST QUARTER, YOU LOST\n[color=firebrick]$" + str(format_number_big(today_value_change)) + "(" + str(snapped(total_value_percent, 0.1)) + "%)[/color] THROUGH TRADING STOCKS.\n\nASIDE FROM STOCKS, YOU SPENT TIME TRAINING YOUR STATS."
		
		
		
		if today_month == 1:
			select_event_choice_1.visible = false
			select_event_choice_4.visible = true
			
			if today_value_change >= 0:
				select_event_desc.text = "[center] FOR THE PAST QUARTER, YOU EARNED\n[color=green]$" + str(format_number_big(today_value_change)) + "(+" + str(snapped(total_value_percent, 0.1)) + "%)[/color] THROUGH TRADING STOCKS.\n\nAS THE NEW YEAR BEGINS, YOU DECIDED TO SET UP A OBJECTIVE."
			else:
				select_event_desc.text = "[center] FOR THE PAST QUARTER, YOU LOST\n[color=firebrick]$" + str(format_number_big(today_value_change)) + "(" + str(snapped(total_value_percent, 0.1)) + "%)[/color] THROUGH TRADING STOCKS.\n\nAS THE NEW YEAR BEGINS, YOU DECIDED TO SET UP A OBJECTIVE."
		
			
		else:
			select_event_choice_1.visible = true
			select_event_choice_2.visible = false
			select_event_choice_4.visible = false
			
			
			
	elif just_time_slipped == true:
		select_event_window.visible = true
		
		var message : String
		select_event_desc.text
		if after_timeslip_bal >= pre_timeslip_bal:
			message = "[center] WHILE YOU WERE AWAY, YOU GAINED\n[color=green]$" + str(format_number_big((after_timeslip_bal - pre_timeslip_bal))) + "(+" + str(snapped(((after_timeslip_bal - pre_timeslip_bal) / pre_timeslip_bal)*100, 0.1)) + "%)[/color] OF VALUE.\n\n"
		else:
			message = "[center] WHILE YOU WERE AWAY, YOU LOST\n[color=firebrick]$" + str(format_number_big((after_timeslip_bal - pre_timeslip_bal))) + "(" + str(snapped(((after_timeslip_bal - pre_timeslip_bal) / pre_timeslip_bal)*100, 0.1)) + "%)[/color] OF VALUE.\n\n"
		print(after_timeslip_bal)
		print(pre_timeslip_bal)
		
		if objective_ended == true:
			if objective_succeeded == false:
				message += "YOU FAILED ON YOUR YEARLY OBJECTIVE.\nALL MAX STATS DECREASED BY " + str(objective_lost) + "."
			if objective_succeeded == true:
				message += "YOU ALSO COMPLETED YOUR YEARLY OBJECTIVE.\nYOU GAINED +" + str(objective_gained_sp) + "SP."
			
		select_event_desc.text = message
		

		just_time_slipped = false
		pre_timeslip_bal = 0
		after_timeslip_bal = 0
		objective_ended = false
		objective_succeeded = false
		objective_lost = 0
		objective_gained_sp = 0
		
		select_event_choice_1.visible = false
		select_event_choice_2.visible = true
		select_event_choice_4.visible = false
		
		

func _on_select_event_choice_1_pressed():
	#TRAINING
	#WILL NEED 4 EVENTS FOR THIS, 11,12,13,14
	
	#1,2  1,4, 2,3  3,4  
	#FOUR EVENTS GROUPED LIKE SUCH.
	# 1=HEALTH 2=SANITY 3=REP 4=EXCIT
	#11
	load_new_event(11,11,0,0)
	select_event_window.visible = false
	simple_tick.play()
@onready var select_event_choice_2 = $ProfileScreen/SecondaryButtons/SelectEventWindow/SelectEventBox/SelectEventChoice2


func _on_select_event_choice_2_pressed():
	select_event_window.visible = false
	simple_tick.play()


func _on_select_event_choice_3_pressed():
	pass
	#NULL FOR NOW


func _on_select_event_choice_4_pressed():
	#NEW TRAIT
	#SLOTS 100 AND BEYOND
	#TRIGGERED ON YEAR START
	load_new_event(7,7,0,0)
	select_event_window.visible = false
	simple_tick.play()


##################
##### EVENTS #####
##################

var active_events : Array[Event]

var new_event : Event = null


@onready var event_holder = $ProfileScreen/Events/EventHolder

@onready var events_folder = $ProfileScreen/Events/EventsFolder
@onready var events_thumbnail_container = $ProfileScreen/Events/EventsThumbnailContainer


#func duration_turns_setup()
#	if phase == 1:
#		var current_event = null
#		var event_index = 0
#		for x in active_events.size():
#			current_event = active_events[event_index]
#			current_event.duration_turns-1
	
func load_new_event(event_id_from : int = 0, event_id_to : int = 0, choose: int = 0, duration: int = 0, has_triggered = false, personal_var = 0):
	var check_event = false
	new_event = null
	
	var whilechecker = 0
	
	while check_event == false and whilechecker != 10:
		
		whilechecker += 1
		
		if new_event != null:
			new_event.queue_free()
		
		var event_index
		if event_id_from == 0:
			event_index = randi_range(4,5)
		else:
			event_index = randi_range(event_id_from,event_id_to)
		
		var new_event_location = "res://Events/event_" + str(event_index) + ".tscn"
		var new_event_load = load(new_event_location)
		
		new_event = new_event_load.instantiate()
		
		new_event.main_screen = self
		
		if new_event.check() == true:
			check_event = true
		
	
	
	

	if whilechecker != 10:
		
		if personal_var != 0:
			new_event.personal_var = personal_var

		events_folder.add_child(new_event)
		
		var new_event_holder : EventHolder = event_holder.duplicate()
		events_thumbnail_container.add_child(new_event_holder)
		events_thumbnail_container.move_child(new_event_holder, 0)
		new_event_holder.visible = true
		
		
		if events_thumbnail_container.get_child_count() > 20:
			events_thumbnail_container.columns = 12
			events_thumbnail_container.scale.x = 0.20
			events_thumbnail_container.scale.y = 0.20
			
			var child_index = 0
			
			for x in events_thumbnail_container.get_child_count():
				if events_thumbnail_container.get_child(child_index) is EventHolder:
					events_thumbnail_container.get_child(child_index).tooltip.scale.x = 2.4*2.5
					events_thumbnail_container.get_child(child_index).tooltip.scale.y = 2.4*2.5
					
					child_index += 1
					
		elif events_thumbnail_container.get_child_count() > 7:
			events_thumbnail_container.columns = 10
			events_thumbnail_container.scale.x = 0.28
			events_thumbnail_container.scale.y = 0.28
			
			var child_index = 0
			
			for x in events_thumbnail_container.get_child_count():
				if events_thumbnail_container.get_child(child_index) is EventHolder:
					events_thumbnail_container.get_child(child_index).tooltip.scale.x = 1.56*2.5
					events_thumbnail_container.get_child(child_index).tooltip.scale.y = 1.56*2.5
					
					child_index += 1
						
		else:
			events_thumbnail_container.columns = 7
			events_thumbnail_container.scale.x = 0.4
			events_thumbnail_container.scale.y = 0.4
			
			var child_index = 0
			
			for x in events_thumbnail_container.get_child_count():
				if events_thumbnail_container.get_child(child_index) is EventHolder:
					events_thumbnail_container.get_child(child_index).tooltip.scale.x = 1.2*2.5
					events_thumbnail_container.get_child(child_index).tooltip.scale.y = 1.2*2.5
					
					child_index += 1
					
		new_event_holder.texture = new_event.thumbnail
		#new_event_holder.tooltip_text = str(new_event.description) + "\n [color=red]TURNS REMAINING:" + str(new_event.duration_turns)
		
		new_event.connected_thumbnail = new_event_holder
		
		new_event.event_setup()
		
		active_events += [new_event]
		
		if has_triggered == true:
			new_event.already_triggered = true
		
		if duration != 0:
			new_event.duration_turns = duration
		
		
		
		if choose != 0:
			new_event.choice_numb = choose
			new_event.choice_panel.queue_free()
			new_event.event_basic_function()
		
			
		
	
	else:
		print("no valid event")

	
	#button_coverer.visible = true
	
func trigger_all_event_functions():
	
	var current_event = null
	var event_index = 0
	
	for x in active_events.size():
		
		current_event = active_events[event_index]
		
		if current_event.duration_turns > 1:
			print(current_event)
			current_event.event_basic_function()
			print(current_event)
			event_index += 1
		
		else :
			active_events.remove_at(event_index)
			current_event.death()
		
		

func _on_new_event_button_pressed():
	new_email()
	#load_new_event(0,0)




############################
########## ASSETS ##########
############################



#VARIABLE SETUP SOMEWHAT SAME FOR ALL 4 ASSETS

############
####LOVE####
############

#THUMBNAIL IMAGE
@onready var love_thumbnail_small = $ProfileScreen/Assets/HBoxContainer/LoveFrame/LoveThumbnail

@export var love_thumbnail: Texture2D
#WHETHER HAVE OR NOT HAVE (ALSO FOR EVENT TRIGGERS)
var in_love = false
var love_tier : String = "-"
var love_level : int = 0
#HOW MUCH STAT EACH MODIFIES
var love_health_modifier = 0
var love_sanity_modifier = 0
var love_reputation_modifier = 0
var love_excitement_modifier = 0
var love_cash_modifier = 0
#AND THE NAME FOR IT... WHETHER IT MATTERS OR NOT
var lover_name = "JOE"
#COST TO FIND NEW LOVER.. AT LEAST THE BASE MULTIPLE
var love_cost = 1000
var max_love_cost = 1000

#LOVE STAT DESCRIPTION
var love_desc


@onready var love_button = $ProfileScreen/Assets/HBoxContainer/LoveFrame/LoveButton

func setup_love_desc():
	var health_desc = ""
	var sanity_desc = ""
	var reputation_desc = ""
	var excitement_desc = ""
	var cash_desc = ""

	health_desc = "LEVEL: " + str(love_level) + "\n +" + str(love_level*upgrade_stat_gain) + " HEALTH / TURN"
	
	
	
	love_desc = str(health_desc)

	
	

############
####JOB####
############

#THUMBNAIL IMAGE
@onready var job_thumbnail_small = $ProfileScreen/Assets/HBoxContainer/JobFrame/JobThumbnail



@export var job_thumbnail: Texture2D
#WHETHER HAVE OR NOT HAVE (ALSO FOR EVENT TRIGGERS)
var in_job = false
var job_tier : String = "-"
var job_level : int = 0
#HOW MUCH STAT EACH MODIFIES
var job_health_modifier = 0
var job_sanity_modifier = 0
var job_reputation_modifier = 0
var job_excitement_modifier = 0
var job_cash_modifier = 0
#AND THE NAME FOR IT... WHETHER IT MATTERS OR NOT
var job_name = "CLERK"
#COST TO FIND NEW JOB.. AT LEAST THE BASE MULTIPLE
var job_cost = 1000
var max_job_cost = 1000

#LOVE STAT DESCRIPTION
var job_desc

@onready var job_button = $ProfileScreen/Assets/HBoxContainer/JobFrame/JobButton


func setup_job_desc():
	var health_desc = ""
	var sanity_desc = ""
	var reputation_desc = ""
	var excitement_desc = ""
	var cash_desc = ""
	

	sanity_desc = "LEVEL: " + str(job_level) + "\n +" + str(job_sanity_modifier) + " SANITY / TURN"

	
	
	
	job_desc = str(sanity_desc)




############
####HOME####
############

#THUMBNAIL IMAGE

@onready var home_thumbnail_small = $ProfileScreen/Assets/HBoxContainer/HouseFrame/HomeThumbnail



@export var home_thumbnail: Texture2D
#WHETHER HAVE OR NOT HAVE (ALSO FOR EVENT TRIGGERS)
var in_home = false
var home_tier : String = "-"
var home_level : int = 0
#HOW MUCH STAT EACH MODIFIES
var home_health_modifier = 0
var home_sanity_modifier = 0
var home_reputation_modifier = 0
var home_excitement_modifier = 0
var home_cash_modifier = 0
#AND THE NAME FOR IT... WHETHER IT MATTERS OR NOT
var home_name = "CONDO"
#COST TO FIND NEW JOB.. AT LEAST THE BASE MULTIPLE
var home_cost = 1000
var max_home_cost = 1000

#LOVE STAT DESCRIPTION
var home_desc

@onready var home_button = $ProfileScreen/Assets/HBoxContainer/HouseFrame/HomeButton


func setup_home_desc():
	var health_desc = ""
	var sanity_desc = ""
	var reputation_desc = ""
	var excitement_desc = ""
	var cash_desc = ""


	reputation_desc = "LEVEL: " + str(home_level) + "\n +" + str(home_reputation_modifier) + " REPUTATION / TURN"

	
	
	home_desc = str(reputation_desc)




############
####CAR####
############

#THUMBNAIL IMAGE

@onready var car_thumbnail_small = $ProfileScreen/Assets/HBoxContainer/CarFrame/CarThumbnail



@export var car_thumbnail: Texture2D
#WHETHER HAVE OR NOT HAVE (ALSO FOR EVENT TRIGGERS)
var in_car = false
var car_tier : String = "-"
var car_level : int = 1
#HOW MUCH STAT EACH MODIFIES
var car_health_modifier = 0
var car_sanity_modifier = 0
var car_reputation_modifier = 0
var car_excitement_modifier = 0
var car_cash_modifier = 0
#AND THE NAME FOR IT... WHETHER IT MATTERS OR NOT
var car_name = "SUV"
#COST TO FIND NEW JOB.. AT LEAST THE BASE MULTIPLE
var car_cost = 1000
var max_car_cost = 1000

#LOVE STAT DESCRIPTION
var car_desc

@onready var car_button = $ProfileScreen/Assets/HBoxContainer/CarFrame/CarButton


func setup_car_desc():
	var health_desc = ""
	var sanity_desc = ""
	var reputation_desc = ""
	var excitement_desc = ""
	var cash_desc = ""

	
	excitement_desc = "LEVEL: " + str(car_level) + "\n +" + str(car_excitement_modifier) + " EXCITEMENT / TURN"


	car_desc = str(excitement_desc)




func setup_all_assets():
	#LOVE
	love_thumbnail_small.texture = love_thumbnail
	setup_love_desc()
	love_cost = max_love_cost
	
#	health_modifier += love_health_modifier
#	sanity_modifier += love_sanity_modifier
#	reputation_modifier += love_reputation_modifier
#	excitement_modifier += love_excitement_modifier
	
	#JOB
	job_thumbnail_small.texture = job_thumbnail
	setup_job_desc()
	job_cost = max_job_cost
	
#	health_modifier += job_health_modifier
#	sanity_modifier += job_sanity_modifier
#	reputation_modifier += job_reputation_modifier
#	excitement_modifier += job_excitement_modifier


	#HOME
	home_thumbnail_small.texture = home_thumbnail
	setup_home_desc()
	home_cost = max_home_cost
	
#	health_modifier += home_health_modifier
#	sanity_modifier += home_sanity_modifier
#	reputation_modifier += home_reputation_modifier
#	excitement_modifier += home_excitement_modifier
	
	#CAR
	car_thumbnail_small.texture = car_thumbnail
	setup_car_desc()
	car_cost = max_car_cost
	
#	health_modifier += car_health_modifier
#	sanity_modifier += car_sanity_modifier
#	reputation_modifier += car_reputation_modifier
#	excitement_modifier += car_excitement_modifier
	

func setup_all_assets_ready():
	#LOVE
	love_thumbnail_small.texture = love_thumbnail
	setup_love_desc()
	love_cost = max_love_cost
	
	
	#JOB
	job_thumbnail_small.texture = job_thumbnail
	setup_job_desc()
	job_cost = max_job_cost
	


	#HOME
	home_thumbnail_small.texture = home_thumbnail
	setup_home_desc()
	home_cost = max_home_cost
	
	
	#CAR
	car_thumbnail_small.texture = car_thumbnail
	setup_car_desc()
	car_cost = max_car_cost
	
	

func update_all_assets():
	health_modifier += love_health_modifier
	sanity_modifier += love_sanity_modifier
	reputation_modifier += love_reputation_modifier
	excitement_modifier += love_excitement_modifier

	health_modifier += job_health_modifier
	sanity_modifier += job_sanity_modifier
	reputation_modifier += job_reputation_modifier
	excitement_modifier += job_excitement_modifier
	
	health_modifier += home_health_modifier
	sanity_modifier += home_sanity_modifier
	reputation_modifier += home_reputation_modifier
	excitement_modifier += home_excitement_modifier
	
	health_modifier += car_health_modifier
	sanity_modifier += car_sanity_modifier
	reputation_modifier += car_reputation_modifier
	excitement_modifier += car_excitement_modifier

#THIS WILL POP UP ASSET WINDOW 1.
@onready var upgrade_shine_1 = $ProfileScreen/Assets/HBoxContainer/LoveFrame/upgradeShine1
@onready var upgrade_shine_2 = $ProfileScreen/Assets/HBoxContainer/JobFrame/upgradeShine2
@onready var upgrade_shine_3 = $ProfileScreen/Assets/HBoxContainer/HouseFrame/upgradeShine3

func _on_love_button_pressed():
#	setup_asset_window_1("love")
#	asset_window_1.visible = true
#	button_coverer.visible = true
	click_audio.play()
	show_upgrade_page(1)
	
	if sp <= 0:
		upgrade_shine_1.visible = false
		upgrade_shine_2.visible = false
		upgrade_shine_3.visible = false
	else:
		upgrade_shine_1.visible = true
		upgrade_shine_2.visible = true
		upgrade_shine_3.visible = true
		
#	if asset_tutorial_done == false:
#		trigger_simple_popup("STAT UPGRADES","IN THIS SCREEN, YOU CAN UPGRADE YOU FOUR ESSENTIAL STATS.\n\nUPGRADES WILL INCREASE THE MAXIMUM STAT AMOUNT AND STAT GAINED PER QUARTER.\nBEWARE AS UPGRADE COST AND CHANCE WILL DECREASE AS WELL.")
#		asset_tutorial_done = true

func _on_job_button_pressed():
#	setup_asset_window_1("job")
#	asset_window_1.visible = true
#	button_coverer.visible = true
	click_audio.play()
	show_upgrade_page(2)
	
	if sp <= 0:
		upgrade_shine_1.visible = false
		upgrade_shine_2.visible = false
		upgrade_shine_3.visible = false
	else:
		upgrade_shine_1.visible = true
		upgrade_shine_2.visible = true
		upgrade_shine_3.visible = true
	
func _on_home_button_pressed():
	#ach_unlocked(2)
#	setup_asset_window_1("home")
#	asset_window_1.visible = true
#	button_coverer.visible = true
	click_audio.play()
	show_upgrade_page(3)
	
func _on_car_button_pressed():
#	setup_asset_window_1("car")
#	asset_window_1.visible = true
#	button_coverer.visible = true
	click_audio.play()
	show_upgrade_page(1)
	
#SETUP FOR ASSET WINDOW 1
#EASY SETUPS ON TEXT AND IMAGE, WITH ARGUMENTS
@onready var asset_window_1 = $ProfileScreen/SecondaryButtons/AssetWindow1

@onready var asset_popup_thumbnail = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupBox/AssetPopupThumbnail
@onready var asset_popup_title = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupText/AssetPopupTitle
@onready var asset_popup_status = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupText/AssetPopupStatus

@onready var asset_popup_desc = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupText/AssetPopupDesc
@onready var asset_popup_tier_1 = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupText/AssetPopupTier1
@onready var asset_popup_level = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupText/AssetPopupLevel


var global_asset_type = "love"

func setup_asset_window_1(asset_type: String):
	
	
	#LOVE
	
#	if asset_type == "love":
#		global_asset_type = "love"
#		asset_popup_thumbnail.texture = love_thumbnail
#		#asset_popup_title.text = "PASSIVE HEALTH"
#		asset_popup_level.text =  "[right]LV: " + str(love_level)
#		asset_popup_status.text = "+" + str(love_level*upgrade_stat_gain) + " MAX HEALTH"
#
#	#JOB
#
#	if asset_type == "job":
#		global_asset_type = "job"
#		asset_popup_thumbnail.texture = job_thumbnail
#		asset_popup_title.text = "PASSIVE SANITY"
#		asset_popup_level.text =  "[right]LV: " + str(job_level)
#		asset_popup_status.text = "+" + str(job_level*upgrade_stat_gain) + " MAX SANITY"
#
#
#	#HOME
#
#	if asset_type == "home":
#		global_asset_type = "home"
#		asset_popup_thumbnail.texture = home_thumbnail
#		asset_popup_title.text = "PASSIVE REPUTATION"
#		asset_popup_level.text =  "[right]LV: " + str(home_level)
#		asset_popup_status.text = "+" + str(home_level*upgrade_stat_gain) + " MAX REPUTATION"
#
#	#CAR
#
#	if asset_type == "car":
#		global_asset_type = "car"
#		asset_popup_thumbnail.texture = car_thumbnail
#		asset_popup_title.text = "PASSIVE EXCITEMENT"
#		asset_popup_level.text =  "[right]LV: " + str(car_level)
#		asset_popup_status.text = "+" + str(car_level*upgrade_stat_gain) + " MAX EXCITEMENT"
#
	
	setup_popup_options()
	
@onready var asset_popup_option_1 = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupOption1
@onready var asset_popup_option_2 = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupOption2
@onready var asset_popup_option_3 = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupOption3

@onready var asset_choice_tooltip = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupOption2/AssetChoiceTooltip

@onready var asset_choice_tooltip_label = $ProfileScreen/SecondaryButtons/AssetWindow1/AssetPopupOption2/AssetChoiceTooltip/AssetChoice_tooltip_label


var asset_option_1_cost
var asset_option_2_cost
var asset_option_3_cost



func _on_asset_popup_option_2_mouse_entered():
	asset_choice_tooltip.visible = true


func _on_asset_popup_option_2_mouse_exited():
	asset_choice_tooltip.visible = false

var improve_chance : int = 100
var improve_chance_addition : int = 1

func setup_popup_options():
	pass
	
	#LOVE
#	if global_asset_type == "love":
#		asset_popup_option_1.visible = false
#		improve_chance = snapped((80 - (80*love_level*0.05)) + luck/2, 0.1)
#		asset_popup_option_2.text = "UPGRADE HEALTH"
#		asset_choice_tooltip_label.text = "[font_size=35]LV." + str(love_level) + " > LV." + str(love_level+1) + "[font_size=20][color=darkgray](" + str(improve_chance) + "%)\n\n[font_size=25]COST: $" + str(format_number_big(snapped(love_cost+(love_level*100)+((love_level*100+love_cost)*inflation*0.01),10)*2))
#		asset_popup_option_3.text = "BACK"	
#
#	#JOB
#	if global_asset_type == "job":
#		asset_popup_option_1.visible = false
#		improve_chance = snapped((80 - (80*job_level*0.05)) + luck/2, 0.1)
#		asset_popup_option_2.text = "UPGRADE SANITY"
#		asset_choice_tooltip_label.text = "[font_size=35]LV." + str(job_level) + " > LV." + str(job_level+1) + "[font_size=20][color=darkgray](" + str(improve_chance) + "%)\n\n[font_size=25]COST: $" + str(format_number_big(snapped(job_cost+(job_level*100)+((job_level*100+job_cost)*inflation*0.01),10)*2))
#		asset_popup_option_3.text = "BACK"	
#
#	#HOME
#	if global_asset_type == "home":
#		asset_popup_option_1.visible = false
#		improve_chance = snapped((80 - (80*home_level*0.05)) + luck/2, 0.1)
#		asset_popup_option_2.text = "UPGRADE REPUTATION"
#		asset_choice_tooltip_label.text = "[font_size=35]LV." + str(home_level) + " > LV." + str(home_level+1) + "[font_size=20][color=darkgray](" + str(improve_chance) + "%)\n\n[font_size=25]COST: $" + str(format_number_big(snapped(home_cost+(home_level*100)+((home_level*100+home_cost)*inflation*0.01),10)*2))
#		asset_popup_option_3.text = "BACK"	
#
#	#CAR
#	if global_asset_type == "car":
#		asset_popup_option_1.visible = false
#		improve_chance = snapped((80 - (80*car_level*0.05)) + luck/2, 0.1)
#		asset_popup_option_2.text = "UPGRADE EXCITEMENT"
#		asset_choice_tooltip_label.text = "[font_size=35]LV." + str(car_level) + " > LV." + str(car_level+1) + "[font_size=20][color=darkgray](" + str(improve_chance) + "%)\n\n[font_size=25]COST: $" + str(format_number_big(snapped(car_cost+(car_level*100)+((car_level*100+car_cost)*inflation*0.01),10)*2))
#		asset_popup_option_3.text = "BACK"	
	
@onready var asset_window_2 = $ProfileScreen/SecondaryButtons/AssetWindow2
@onready var asset_popup_thumbnail_2 = $ProfileScreen/SecondaryButtons/AssetWindow2/AssetPopupBox2/AssetPopupThumbnail2
@onready var asset_popup_title_2 = $ProfileScreen/SecondaryButtons/AssetWindow2/AssetPopupText2/AssetPopupTitle2
@onready var asset_popup_status_2 = $ProfileScreen/SecondaryButtons/AssetWindow2/AssetPopupText2/AssetPopupStatus2
@onready var asset_popup_desc_2 = $ProfileScreen/SecondaryButtons/AssetWindow2/AssetPopupText2/AssetPopupDesc2

@onready var asset_popup_confirm_text = $ProfileScreen/SecondaryButtons/AssetWindow2/AssetPopupText2/AssetPopupConfirmText

@onready var asset_popup_tier = $ProfileScreen/SecondaryButtons/AssetWindow2/AssetPopupText2/AssetPopupTier
@onready var asset_popup_level_2 = $ProfileScreen/SecondaryButtons/AssetWindow2/AssetPopupText2/AssetPopupLevel2


@onready var asset_popup_check = $ProfileScreen/SecondaryButtons/AssetWindow2/AssetPopupCheck
@onready var asset_popup_cross = $ProfileScreen/SecondaryButtons/AssetWindow2/AssetPopupCross



var random_names : Array[String] = ["JOE", "SEAN", "RACHEL", "MAX", "DOGG"]
var random_job : Array[String] = ["CLERK", "TOUR GUIDE", "YOUTUBER", "SECRETARY", "POLICE OFFICER"]
var random_home : Array[String] = ["APARTMENT", "CONDO", "DUPLEX", "PENTHOUSE", "BASEMENT"]
var random_car : Array[String] = ["SUV", "BUGGY", "SPORTS CAR", "TRUCK", "LIMO"]

@onready var levelup_success = $SFX/levelup_success
@onready var levelup_fail = $SFX/levelup_fail



var upgrade_stat_gain = 5

func _on_asset_popup_option_2_pressed():
	button_coverer.disabled = true
#	#THIS IS BUTTON 2
#	#THIS IS THE 'MEDIUM' OPTION WHEN 'HAVE ASSET' STATUS IS FALSE
#	#THIS IS THE 'IMPROVE' OPTION WHEN 'HAVE ASSET' STATUS IS TRUE
#
#	clear_open_buttons()
#	var skip = false
#
#
#	var selected_modifier = null
#
#
#
#
#	#LOVE
#	#IMPROVE LOVE
#	if global_asset_type == "love":
#		if balance > snapped(love_cost+(love_level*100)+((love_level*100+love_cost)*inflation*0.01),10)*2:
#			balance -= snapped(love_cost+(love_level*100)+((love_level*100+love_cost)*inflation*0.01),10)*2
#			love_cost *= 2
#			#LOAD THUMBNAIL IMAGE FROM A RANDOM POOL
#			new_asset_thumbnail = love_thumbnail
#			asset_popup_thumbnail_2.texture = love_thumbnail
#
#			if randi_range(0,99) < improve_chance:
#
#
#				newday_animation.play("ScreenShake_Green")
#				asset_popup_title_2.text = "UPGRADE SUCCESSFUL!"
#				levelup_success.play()
#				new_asset_name = lover_name
#				asset_popup_status_2.text = "MAX HEALTH +" + str(upgrade_stat_gain) + "\nHEALTH PER QUARTER +" + str(upgrade_stat_gain/5)
#
#
#
#				new_health_modifier = love_health_modifier
#				new_sanity_modifier = love_sanity_modifier
#				new_reputation_modifier = love_reputation_modifier
#				new_excitement_modifier = love_excitement_modifier
#				new_cash_modifier = love_cash_modifier
#
#				love_level += 1
#				new_health_modifier += upgrade_stat_gain/5
#				health_modifier += upgrade_stat_gain/5
#				max_health += upgrade_stat_gain
#
#			else:
#
#				if game_over_triggered == false:
#					newday_animation.play("ScreenShake")
#					levelup_fail.play()
#				new_asset_name = lover_name
#				asset_popup_title_2.text = "UPGRADE FAILED..."
#				asset_popup_status_2.text = "MAX HEALTH REMAINS UNCHANGED.\nHEALTH PER QUARTER REMAINS UNCHANGED"
#
#
#
#				new_health_modifier = love_health_modifier
#				new_sanity_modifier = love_sanity_modifier
#				new_reputation_modifier = love_reputation_modifier
#				new_excitement_modifier = love_excitement_modifier
#				new_cash_modifier = love_cash_modifier
#
#
#			asset_popup_level.text = "[right]" + str(love_level)
#			asset_popup_level_2.text = "[right]LV:" + str(love_level)
#
#		else:
#			skip = true
#
#
#
#
#
#
#	#JOB
#
#	#IMPROVE JOB
#	if global_asset_type == "job":
#		if balance > snapped(job_cost+(job_level*100)+((job_level*100+job_cost)*inflation*0.01),10)*2:
#			balance -= snapped(job_cost+(job_level*100)+((job_level*100+job_cost)*inflation*0.01),10)*2
#			job_cost *= 2
#			#LOAD THUMBNAIL IMAGE FROM A RANDOM POOL
#			new_asset_thumbnail = job_thumbnail
#			asset_popup_thumbnail_2.texture = job_thumbnail
#
#			if randi_range(0,99) < improve_chance:
#				pass
#				if game_over_triggered == false:
#					newday_animation.play("ScreenShake_Green")
#				asset_popup_title_2.text = "UPGRADE SUCCESSFUL!"
#				levelup_success.play()
#				new_asset_name = job_name
#				asset_popup_status_2.text = "MAX SANITY +" + str(upgrade_stat_gain) + "\nSANITY PER QUARTER +" + str(upgrade_stat_gain/5)
#
#
#
#				new_health_modifier = job_health_modifier
#				new_sanity_modifier = job_sanity_modifier
#				new_reputation_modifier = job_reputation_modifier
#				new_excitement_modifier = job_excitement_modifier
#				new_cash_modifier = job_cash_modifier
#
#				job_level += 1
#				new_sanity_modifier += upgrade_stat_gain/5
#				sanity_modifier += upgrade_stat_gain/5
#				max_sanity += upgrade_stat_gain
#
#			else:
#				if game_over_triggered == false:
#					newday_animation.play("ScreenShake")
#					levelup_fail.play()
#				new_asset_name = job_name
#				asset_popup_title_2.text = "UPGRADE FAILED..."
#				asset_popup_status_2.text = "MAX SANITY REMAINS UNCHANGED.\nSANITY PER QUARTER REMAINS UNCHANGED"
#
#
#				new_health_modifier = job_health_modifier
#				new_sanity_modifier = job_sanity_modifier
#				new_reputation_modifier = job_reputation_modifier
#				new_excitement_modifier = job_excitement_modifier
#				new_cash_modifier = job_cash_modifier
#
#
#
#			new_asset_tier = job_tier
#
#			asset_popup_tier.text = "[right]" + str(new_asset_tier)
#			asset_popup_level.text = "[right]" + str(job_level)
#
#			asset_popup_level_2.text = "[right]LV:" + str(job_level)
#
#
#
#		else:
#			skip = true
#
#
#
#	#HOME
#
#	#IMPROVE HOME
#	if global_asset_type == "home":
#		if balance > snapped(home_cost+(home_level*100)+((home_level*100+home_cost)*inflation*0.01),10)*2:
#			balance -= snapped(home_cost+(home_level*100)+((home_level*100+home_cost)*inflation*0.01),10)*2
#			home_cost *= 2
#			#LOAD THUMBNAIL IMAGE FROM A RANDOM POOL
#			new_asset_thumbnail = home_thumbnail
#			asset_popup_thumbnail_2.texture = home_thumbnail
#
#			if randi_range(0,99) < improve_chance:
#				pass
#				if game_over_triggered == false:
#					newday_animation.play("ScreenShake_Green")
#				asset_popup_title_2.text = "UPGRADE SUCCESSFUL!"
#				levelup_success.play()
#				new_asset_name = home_name
#				asset_popup_status_2.text = "MAX REPUTATION +" + str(upgrade_stat_gain) + "\nREPUTATION PER QUARTER +" + str(upgrade_stat_gain/5)
#
#
#
#				new_health_modifier = home_health_modifier
#				new_sanity_modifier = home_sanity_modifier
#				new_reputation_modifier = home_reputation_modifier
#				new_excitement_modifier = home_excitement_modifier
#				new_cash_modifier = home_cash_modifier
#
#				home_level += 1
#				new_reputation_modifier += upgrade_stat_gain/5
#				reputation_modifier += upgrade_stat_gain/5
#				max_reputation += upgrade_stat_gain
#
#			else:
#				newday_animation.play("ScreenShake")
#				levelup_fail.play()
#				new_asset_name = home_name
#
#				asset_popup_title_2.text = "UPGRADE FAILED..."
#				asset_popup_status_2.text = "MAX REPUTATION REMAINS UNCHANGED.\nREPUTATION PER QUARTER REMAINS UNCHANGED"
#
#
#				new_health_modifier = home_health_modifier
#				new_sanity_modifier = home_sanity_modifier
#				new_reputation_modifier = home_reputation_modifier
#				new_excitement_modifier = home_excitement_modifier
#				new_cash_modifier = home_cash_modifier
#
#
#			new_asset_tier = home_tier
#
#			asset_popup_tier.text = "[right]" + str(new_asset_tier)
#			asset_popup_level.text = "[right]" + str(home_level)
#
#			asset_popup_level_2.text = "[right]LV:" + str(home_level)
#
#
#
#		else:
#			skip = true
#
#
#
#	#car
#
#	#IMPROVE car
#	if global_asset_type == "car":
#		if balance > snapped(car_cost+(car_level*100)+((car_level*100+car_cost)*inflation*0.01),10)*2:
#			balance -= snapped(car_cost+(car_level*100)+((car_level*100+car_cost)*inflation*0.01),10)*2
#			car_cost *= 2
#			#LOAD THUMBNAIL IMAGE FROM A RANDOM POOL
#			new_asset_thumbnail = car_thumbnail
#			asset_popup_thumbnail_2.texture = car_thumbnail
#
#			if randi_range(0,99) < improve_chance:
#				pass
#				newday_animation.play("ScreenShake_Green")
#				asset_popup_title_2.text = "UPGRADE SUCCESSFUL!"
#				levelup_success.play()
#				new_asset_name = car_name
#				asset_popup_status_2.text = "MAX EXCITEMENT +" + str(upgrade_stat_gain) + "\nEXCITEMENT PER QUARTER +" + str(upgrade_stat_gain/5)
#
#
#
#
#				new_health_modifier = car_health_modifier
#				new_sanity_modifier = car_sanity_modifier
#				new_reputation_modifier = car_reputation_modifier
#				new_excitement_modifier = car_excitement_modifier
#				new_cash_modifier = car_cash_modifier
#
#				car_level += 1
#				new_excitement_modifier += upgrade_stat_gain/5
#				excitement_modifier += upgrade_stat_gain/5
#				max_excitement += upgrade_stat_gain
#
#
#			else:
#				newday_animation.play("ScreenShake")
#				levelup_fail.play() 
#				asset_popup_title_2.text = "FAILED..."
#				new_asset_name = home_name
#				asset_popup_status_2.text = "MAX REPUTATION REMAINS UNCHANGED.\nREPUTATION PER QUARTER REMAINS UNCHANGED"
#
#				new_health_modifier = car_health_modifier
#				new_sanity_modifier = car_sanity_modifier
#				new_reputation_modifier = car_reputation_modifier
#				new_excitement_modifier = car_excitement_modifier
#				new_cash_modifier = car_cash_modifier
#
#
#			new_asset_tier = car_tier
#
#			asset_popup_tier.text = "[right]" + str(new_asset_tier)
#			asset_popup_level.text = "[right]" + str(car_level)
#
#			asset_popup_level_2.text = "[right]LV:" + str(car_level)
#
#
#
#		else:
#			skip = true
#
#
#	if skip == false:
#		asset_window_2.visible = true
#		button_coverer.visible = true
#		asset_popup_check.visible = true
#
#	else:
#		trigger_simple_popup("NOT ENOUGH BALANCE", "YOU NEED MORE CASH.")
			


func _on_asset_popup_option_3_pressed():
	
	button_coverer.disabled = true
	
	clear_open_buttons()





#NEW THUMBNAIL FOR THE ASSET
var new_asset_thumbnail
#STATS THAT MAY OVERWRITE GLOBAL_ASSET_TYPE'S STATS
var new_health_modifier = 0
var new_sanity_modifier = 0
var new_reputation_modifier = 0
var new_excitement_modifier = 0
var new_cash_modifier = 0
#AND THE NAME FOR IT... WHETHER IT MATTERS OR NOT
var new_asset_name = "JOE"
#OTHERS
var new_in_asset = false
var new_asset_tier = "NONE"





#OVERWRITE NEW MODIFIERS AND NAMES WITH OLD ONES
func _on_asset_popup_check_pressed():
	
#	#love
#	health_modifier -= love_health_modifier
#	sanity_modifier -= love_sanity_modifier
#	reputation_modifier -= love_reputation_modifier
#	excitement_modifier -= love_excitement_modifier
#	#cash_modifier -= love_cash_modifier
#	#job
#	health_modifier -= job_health_modifier
#	sanity_modifier -= job_sanity_modifier
#	reputation_modifier -= job_reputation_modifier
#	excitement_modifier -= job_excitement_modifier
#	#cash_modifier -= job_cash_modifier
#	#home
#	health_modifier -= home_health_modifier
#	sanity_modifier -= home_sanity_modifier
#	reputation_modifier -= home_reputation_modifier
#	excitement_modifier -= home_excitement_modifier
#	#cash_modifier -= home_cash_modifier
#	#CAR
#	health_modifier -= car_health_modifier
#	sanity_modifier -= car_sanity_modifier
#	reputation_modifier -= car_reputation_modifier
#	excitement_modifier -= car_excitement_modifier
#	#cash_modifier -= car_cash_modifier
	
	
	
	#LOVE
	if global_asset_type == "love":
		love_thumbnail = new_asset_thumbnail
		love_thumbnail_small.texture = love_thumbnail
		
		
		
		love_health_modifier = new_health_modifier
		love_sanity_modifier = new_sanity_modifier
		love_reputation_modifier = new_reputation_modifier
		love_excitement_modifier = new_excitement_modifier
		love_cash_modifier = new_cash_modifier
		
		
		setup_love_desc()
		
		
	#JOB
	if global_asset_type == "job":
		job_thumbnail = new_asset_thumbnail
		job_thumbnail_small.texture = job_thumbnail
		
		
		
		job_health_modifier = new_health_modifier
		job_sanity_modifier = new_sanity_modifier
		job_reputation_modifier = new_reputation_modifier
		job_excitement_modifier = new_excitement_modifier
		job_cash_modifier = new_cash_modifier
		
	
		
		setup_job_desc()
	
	
	#HOME
	if global_asset_type == "home":
		home_thumbnail = new_asset_thumbnail
		home_thumbnail_small.texture = home_thumbnail
		
		
		
		home_health_modifier = new_health_modifier
		home_sanity_modifier = new_sanity_modifier
		home_reputation_modifier = new_reputation_modifier
		home_excitement_modifier = new_excitement_modifier
		home_cash_modifier = new_cash_modifier
		

		
		setup_home_desc()
	
	
	#CAR
	if global_asset_type == "car":
		car_thumbnail = new_asset_thumbnail
		car_thumbnail_small.texture = car_thumbnail
		
		
		
		car_health_modifier = new_health_modifier
		car_sanity_modifier = new_sanity_modifier
		car_reputation_modifier = new_reputation_modifier
		car_excitement_modifier = new_excitement_modifier
		car_cash_modifier = new_cash_modifier
		

		
		setup_car_desc()
	
	
	#ALL
	
	
	#rest
	clear_open_buttons()
	setup_all_assets()
	
	button_coverer.disabled = false


func _on_asset_popup_cross_pressed():
	clear_open_buttons()
	button_coverer.disabled = false








#######################################

############
### SHOP ###
############


@onready var shop_slot_1 = $ProfileScreen/Shop/ShopSlot1
@onready var shop_slot_2 = $ProfileScreen/Shop/ShopSlot2
@onready var shop_slot_3 = $ProfileScreen/Shop/ShopSlot3
@onready var shop_slot_4 = $ProfileScreen/Shop/ShopSlot4

@onready var shop_menu_1 = $ProfileScreen/Shop/VBoxContainer/ShopMenu1
@onready var shop_menu_2 = $ProfileScreen/Shop/VBoxContainer/ShopMenu2
@onready var shop_menu_3 = $ProfileScreen/Shop/VBoxContainer/ShopMenu3
@onready var shop_menu_4 = $ProfileScreen/Shop/VBoxContainer/ShopMenu4

var bought_array : Array[int]

func kill_shop():
	if shop_slot_1.get_child(0) != null:
		shop_slot_1.get_child(0).queue_free()
	if shop_slot_2.get_child(0) != null:
		shop_slot_2.get_child(0).queue_free()
	if shop_slot_3.get_child(0) != null:
		shop_slot_3.get_child(0).queue_free()
	if shop_slot_4.get_child(0) != null:
		shop_slot_4.get_child(0).queue_free()

func load_shop(slot1_index = 1,slot2_index = 2,slot3_index = 3,slot4_index = 4):
	shop_lock.visible = false
	
	var new1 = load("res://Shop/shop_item_" + str(slot1_index) + ".tscn")
	var new_shop_item1 : shop_item = new1.instantiate()
	new_shop_item1.main_screen = self
	shop_slot_1.add_child(new_shop_item1)
	
	new_shop_item1.apply_inflation()
	
	var new2 = load("res://Shop/shop_item_" + str(slot2_index) + ".tscn")
	var new_shop_item2 : shop_item = new2.instantiate()
	new_shop_item2.main_screen = self
	shop_slot_2.add_child(new_shop_item2)
	
	new_shop_item2.apply_inflation()
	
	
	
	var new3 = load("res://Shop/shop_item_" + str(slot3_index) + ".tscn")
	var new_shop_item3 : shop_item = new3.instantiate()
	new_shop_item3.main_screen = self
	shop_slot_3.add_child(new_shop_item3)
	
	new_shop_item3.apply_inflation()
	
	
	
	var new4 = load("res://Shop/shop_item_" + str(slot4_index) + ".tscn")
	var new_shop_item4 : shop_item = new4.instantiate()
	new_shop_item4.main_screen = self
	shop_slot_4.add_child(new_shop_item4)
	
	new_shop_item4.apply_inflation()


@onready var shop_lock = $ProfileScreen/Shop/ShopLock
@onready var shop_lock_label = $ProfileScreen/Shop/ShopLock/ShopLockLabel


func _on_shop_menu_1_pressed():
	kill_shop()
	load_shop()
	#shop_menu_1.grab_focus()
	
	generic_button_audio.play()
	
	shop_lock.visible = false




func _on_shop_menu_2_pressed():
	kill_shop()
	load_shop(5,6,7,8)
	generic_button_audio.play()
	
	if level <3:
		shop_lock.visible = true
		#shop_lock_label.text = "[center]SHOP UNLOCKED AT\nLEVEL: 3"
	else:
		shop_lock.visible = false




func _on_shop_menu_3_pressed():
	kill_shop()
	load_shop(9,10,11,12)
	generic_button_audio.play()
	
	
	if level <2:
		shop_lock.visible = true
		#shop_lock_label.text = "[center]SHOP UNLOCKED AT\nLEVEL: 2"
	else:
		shop_lock.visible = false



func _on_shop_menu_4_pressed():
	kill_shop()
	load_shop(13,15,14,16)
	
	generic_button_audio.play()
	
	shop_lock.visible = false






################
### PROF PIC ###
################

@onready var profile_pic = $ProfileScreen/Profile/ProfilePic

var portrait_id : int = 0











#################
##### STATS #####
#################

var trade_count : int = 0
var trade_amount : int = 0
#
#func _safe_change_to_start():
#	await get_tree().create_timer(0.05).timeout
#	#get_tree().quit()
#	get_tree().change_scene_to_file("res://start_screen.tscn")
#
func _on_back_to_home_button_pressed():
	print("??? going back to home")
	#get_tree().quit()
	#get_tree().change_scene_to_file("res://start_screen.tscn")
	AudioServer.playback_speed_scale = 1
	Events.change_scene.emit("res://start_screen.tscn")
	#call_deferred("_safe_change_to_start")

	#print("??? CHECKING", check)

@onready var setting_coverer_trade = $TradeScreen/SettingsHolderTrade/setting_coverer_trade
@onready var settings_holder_trade = $TradeScreen/SettingsHolderTrade

@onready var settings_button = $TradeScreen/DownBar/SettingsButton

@onready var back_to_home_button_2 = $ProfileScreen/DownBar/BackToHomeButton2
@onready var settings_button_2 = $ProfileScreen/DownBar/SettingsButton2


var settings_scene : settings
func _on_settings_button_pressed():
	
	recursive_update_button_focus(self, 0)
	
	settings_button.visible = false
	settings_button_2.visible = false
	
	leverage.visible = false
	var new = load("res://settings.tscn")
	settings_scene = new.instantiate()
	settings_holder_trade.add_child(settings_scene)
	settings_scene.mainscreen = self
	setting_coverer_trade.visible = true
	
	

func _on_setting_coverer_trade_pressed():
	if is_controller == true:
		recursive_update_button_focus(self, 2)
		
	settings_button.visible = true
	settings_button_2.visible = true
	
	#leverage.visible = true
	if settings_scene != null:
		setting_coverer_trade.visible = false
		settings_scene.queue_free()

@onready var settings_holder_shop = $ProfileScreen/SettingsHolderShop
@onready var setting_coverer_shop = $ProfileScreen/SettingsHolderShop/setting_coverer_shop


func _on_settings_button_2_pressed():
	settings_button.visible = false
	settings_button_2.visible = false
	
	leverage.visible = false
	var new = load("res://settings.tscn")
	settings_scene = new.instantiate()
	settings_holder_shop.add_child(settings_scene)
	settings_scene.mainscreen = self
	setting_coverer_shop.visible = true
	

func _on_setting_coverer_shop_pressed():
	settings_button.visible = true
	settings_button_2.visible = true
	
	leverage.visible = true
	if settings_scene != null:
		setting_coverer_shop.visible = false
		settings_scene.queue_free()


@onready var filter = $TradeScreen/Filter

@onready var filter_2 = $ProfileScreen/Filter2
@onready var world_environment = $WorldEnvironment

var global_setting_data : global_settings
@onready var animation_player_full_loop = $AnimationPlayerFullLoop
@onready var screenshake_animation = $screenshakeAnimation

var card_popup = true
var modify_reset = false
var confirm_action = false

var bigger_tooltips = false:
	set(value):
		bigger_tooltips = value
		
		
		for x in queued_skills.get_child_count():
			var tar = queued_skills.get_child(x)
			if tar is MySkillButton:
				if bigger_tooltips == true:
					tar.skill_tooltip.scale.x = 1.15
					tar.skill_tooltip.scale.y = 1.15
				else:
					tar.skill_tooltip.scale.x = 1
					tar.skill_tooltip.scale.y = 1
		
		for x in passive_my_skills.get_child_count():
			var tar = passive_my_skills.get_child(x)
			if tar is MyPassiveButton:
				if bigger_tooltips == true:
					tar.passive_tooltip.scale.x = 1.2
					tar.passive_tooltip.scale.y = 1.2
				else:
					tar.passive_tooltip.scale.x = 1
					tar.passive_tooltip.scale.y = 1
		
		if bigger_tooltips == true:
			weekly_passive_button.passive_tooltip.scale.x = 1.2
			weekly_passive_button.passive_tooltip.scale.y = 1.2
		else:
			weekly_passive_button.passive_tooltip.scale.x = 1
			weekly_passive_button.passive_tooltip.scale.y = 1
				
		if shop_loaded == true:
			end_day_shop.set_all_scales(bigger_tooltips)
		
		
		if deck_display_holder.get_child_count() > 0:
			var tar : deckdis = deck_display_holder.get_child(0)
			tar.set_all_scales(bigger_tooltips)


var old_bgm = false

func setup_settings():
	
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
			"modify_reset" : data.modify_reset,
			"confirm_action" : data.confirm_action,
			"positive_candle_color_new" : data.positive_candle_color_new,
			"negative_candle_color_new" : data.negative_candle_color_new,
			
			"advanced_chart_options" : data.advanced_chart_options,
			"day_separator" : data.day_separator,
			
			"desaturate" : data.desaturate,
			"old_bgm" : data.old_bgm
			}
		
		var jsonstring = JSON.stringify(settingsavedata)
		
		save_file.store_line(jsonstring)
		
		
	#var global_settings_data : global_settings = SafeResourceLoader.load("user://settings.tres")
	var savefile = FileAccess.open("user://settings_demo.save", FileAccess.READ_WRITE)
	
	var global_settings_data = JSON.parse_string(savefile.get_as_text())
	
	savefile.close()
	
	if global_settings_data["fullscreen"] == true:
		if DisplayServer.window_get_mode() != DisplayServer.WINDOW_MODE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	elif DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		
	if global_settings_data["filter"] == false:
		var filter_material = filter.material
		filter_material.set("shader_parameter/scanlines_opacity" , 0)
		filter_material.set("shader_parameter/scanlines_width" , 0)
		filter_material.set("shader_parameter/grille_opacity" , 0)
		

	else:
		var filter_material = filter.material
		filter_material.set("shader_parameter/scanlines_opacity" , 0.2)
		filter_material.set("shader_parameter/scanlines_width" , 0.1)
		filter_material.set("shader_parameter/grille_opacity" , 0.1)
	
	if global_settings_data["noise"] == true:
		var filter_material = filter.material
		filter_material.set("shader_parameter/static_noise_intensity" , 0.06)

	else:
		var filter_material = filter.material
		filter_material.set("shader_parameter/static_noise_intensity" , 0)
	
	if global_settings_data["big_tooltip"] == true:
		bigger_tooltips = true
	else:
		bigger_tooltips = false
	
	if global_settings_data["queued_time_mult"] == 2:
		queued_time_mult = 2
	else:
		queued_time_mult = 1
	
	if global_settings_data["card_popup"] == true:
		card_popup = true
	else:
		card_popup = false
	
	if global_settings_data["modify_reset"] == true:
		modify_reset = true
	else:
		modify_reset = false
	
	if global_settings_data["confirm_action"] == true:
		confirm_action = true
	else:
		confirm_action = false
		
	if global_settings_data["mouse_move"] == true:
		mouse_move = true
	else:
		mouse_move = false
	
	if global_settings_data["game_speed"] != 1:
		Engine.time_scale = global_settings_data["game_speed"]
		ap.speed_scale = 1/ Engine.time_scale
		newday_animation.speed_scale = 1/ Engine.time_scale
		animation_player_full_loop.speed_scale = 1/ Engine.time_scale
		screenshake_animation.speed_scale = 1/ Engine.time_scale
		var bg_shader = bg.material
		bg_shader.set("shader_parameter/spin_speed" , 10/Engine.time_scale)
		start_day_button_shine.set("shader_parameter/speed", 0.7/Engine.time_scale)
		move_mode_highlight.set("shader_parameter/Speed", 0.7/Engine.time_scale)
	else:
		Engine.time_scale = 1
		ap.speed_scale = 1
		newday_animation.speed_scale = 1
		animation_player_full_loop.speed_scale = 1
		screenshake_animation.speed_scale = 1
		var bg_shader = bg.material
		bg_shader.set("shader_parameter/spin_speed" , 10)
		start_day_button_shine.set("shader_parameter/speed", 0.7)
		move_mode_highlight.set("shader_parameter/Speed", 0.7)
		
	if global_settings_data["screenshake"] == true:
		enable_screenshake = true
		main_camera.enabled = true
		no_shake_camera.enabled = false
		
		ap.get_animation("shop_trigger_on").track_set_enabled(2, true)
		ap.get_animation("shop_trigger_off").track_set_enabled(2, true)
		ap.get_animation("shop_trigger_on_noflash").track_set_enabled(2, true)
		ap.get_animation("shop_trigger_off_noflash").track_set_enabled(2, true)
		
		
		print("TRACK INDEX IS ", ap.get_animation("shop_trigger_on").track_get_key_count(2))
		
	else:
		enable_screenshake = false
		main_camera.enabled = false
		no_shake_camera.enabled = true
		ap.get_animation("shop_trigger_on").track_set_enabled(2, false)
		ap.get_animation("shop_trigger_off").track_set_enabled(2, false)
		ap.get_animation("shop_trigger_on_noflash").track_set_enabled(2, false)
		ap.get_animation("shop_trigger_off_noflash").track_set_enabled(2, false)
	
	if global_settings_data["flash"] == true:
		enable_flash = true
	else:
		enable_flash = false
		#DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_RESIZE_DISABLED, false)
	#else:
		#DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_RESIZE_DISABLED, true)
		
		
	if global_settings_data["glow"] == true:
		world_environment.environment.glow_enabled = true
	else:
		world_environment.environment.glow_enabled = false
	
	if global_settings_data["advanced_chart_options"] == true:
		draw_line.visible = true
	else:
		draw_line.visible = false
	
	if global_settings_data["day_separator"] == false:
		toggle_day_seperator.button_pressed = false
		
		
	if global_settings_data["desaturate"] == true:
		world_environment.environment.adjustment_saturation = 0.8
	else:
		world_environment.environment.adjustment_saturation = 1.2
	
	
	if global_settings_data["old_bgm"] == true:
		old_bgm = true
	else:
		old_bgm = false
	
	AudioServer.set_bus_volume_db(0, db_convert(global_settings_data["master_vol"]))
	AudioServer.set_bus_volume_db(1, db_convert(global_settings_data["sfx_vol"]))
	AudioServer.set_bus_volume_db(2, db_convert(global_settings_data["bgm_vol"]))
	
#	if global_settings_data["master_vol"] == 0 or global_settings_data["bgm_vol"] == 0:
#		buffer_time = 1
#	else:
#		buffer_time = 0.01
	
	print(AudioServer.get_bus_volume_db(0))
	
	var jsonstring = JSON.stringify(global_settings_data)
	
	var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)  # Clears file
	save_file.store_string(jsonstring)  # Writes your clean JSON
	save_file.close()

var enable_screenshake = true
var enable_flash = true

func db_convert(value : float) -> float:
	return linear_to_db(value/50)
#	var min_db = -80.0
#	var max_db = 6.0
#	if value <= 50:
#		# Map the first half of the slider to -80 dB to 0 dB
#		return lerp(min_db, 0.0, value / 50.0)
#	else:
#		# Map the second half of the slider to 0 dB to 6 dB
#		return lerp(0.0, max_db, (value - 50) / 50.0)
#
	#var db_value = lerp(min_db, max_db, value / 100.0)
	
	#return db_value


@onready var toggle_day_seperator = $TradeScreen/ChartPanel/DrawLine/ToggleDaySeperator

func save_settings():
	
	var savefile = FileAccess.open("user://settings_demo.save", FileAccess.READ_WRITE)
	var global_settings_data = JSON.parse_string(savefile.get_as_text())
	savefile.close()
	#print("?????? SAVE SETTINGS 1")
	
	if global_settings_data["fullscreen"] == false:
		#global_settings_data["screen_res"] = DisplayServer.window_get_size()
		global_settings_data["screen_res_x"] = DisplayServer.window_get_size().x
		global_settings_data["screen_res_y"] = DisplayServer.window_get_size().y
		#print("?????? SAVE SETTINGS 2")
	
	if toggle_day_seperator.button_pressed == true:
		global_settings_data["day_separator"] = true
	else:
		global_settings_data["day_separator"] = false
	
	
	
	
	var jsonstring = JSON.stringify(global_settings_data)
	
	var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)  # Clears file
	save_file.store_string(jsonstring)  # Writes your clean JSON
	save_file.close()
	#print("?????? SAVE SETTINGS 3")
#	var global_settings_data : global_settings = SafeResourceLoader.load("user://settings.tres")
#
#	if global_settings_data.fullscreen == false:
#		global_settings_data.screen_res = DisplayServer.window_get_size()
#
#	ResourceSaver.save(global_settings_data, "user://settings.tres")





@onready var wishlist_add_button = $TradeScreen/Wishlist/WishlistTag/WishlistAddButton

var playtime_sec : float = 0 :
	set(value):
		playtime_sec = value
		if playtime_sec == 60:
			playtime_sec = 0
			playtime_min += 1
		
		if playtime_sec < 1 and playtime_min == 0 and playtime_hr == 0:
			wishlist_add_button.disabled = true
		else:
			wishlist_add_button.disabled = false
		
		
		
		playtime_format()
		
		
var playtime_min : int = 0:
	set(value):
		playtime_min = value
		if playtime_min == 60:
			playtime_min = 0
			playtime_hr += 1

var playtime_hr : int = 0

func _on_play_time_timeout():
	playtime_sec += 1 / (Engine.time_scale)
	

var playtime_total : String = "0:00"

func playtime_format():

	if playtime_min < 10:
		playtime_total = str(playtime_hr) + ":0" + str(playtime_min)
	else:
		playtime_total = str(playtime_hr) + ":" + str(playtime_min)



################
### TUTORIAL ###
################


var tutorial_enabled = true


#######################



###################
###### LOANS ######
###################

var loan_limit = 10000
var loan_limit_mult : float = 1

var loaned_amount = 0:
	set(value):
		loaned_amount = value
		set_objective_text()

signal loan_repaid

var on_loan = false

var loan_dur = 0
var loan_interest: float = 0.05
var applied_loan_interest : float = 1.0


#APPLIED AT THE START OF PHASE 2
func apply_loan():
	if on_loan == true:
		loan_dur += 1
		loaned_amount += applied_loan_interest
		loaned_amount = snapped(loaned_amount,1)





#############
### BONUS ###
#############

signal obj_finished

var on_bonus = false:
	set(value):
		on_bonus = value
		obj_finished.emit()

var bonus_goal = 0
#REPLACEMENT FOR QUESTING
#PLAYER CAN CHOOSE GOAL AMOUNT
#ONCE PLAYER EARNS THE GOAL AMOUNT, THEY GET A BONUS.
#FURTHER THE GOAL AMOUNT IS, FROM CURRENT STATE, HIGHER THE BONUS. 



var bonus_reward = 0
var bonus_reward_mult : float = 1.0

var goal_reached = false





################
### LEVERAGE ###
################

@onready var leverage = $Leverage


@onready var leverage_button = $Leverage/LeverageButton
@onready var leverage_dropdown = $Leverage/LeverageDropdown
@onready var leverage_button_1x = $Leverage/LeverageDropdown/LeverageButton1x
@onready var leverage_button_2x = $Leverage/LeverageDropdown/LeverageButton2x
@onready var leverage_button_5x = $Leverage/LeverageDropdown/LeverageButton5x
@onready var leverage_button_10x = $Leverage/LeverageDropdown/LeverageButton10x
@onready var leverage_button_20x = $Leverage/LeverageDropdown/LeverageButton20x


var leverage_rate : float = 1.0
var max_leverage_level = 5
var leverage_level = 1

func setup_leverage_rate():
	pass
	#leverage_button.text = "LEVERAGE: " + str(leverage_rate) + "x"

@onready var leverage_shiner = $Leverage/LeverageShiner

func check_leverage_button():
	var current_stock
	var current_stock_numb = 0
	
	var can_change_leverage = true
	
	leverage_shiner.visible = false
	
	for x in all_stocks.size():
		current_stock = all_stocks[current_stock_numb]

		if current_stock.equity != 0:
			can_change_leverage = false
			
		current_stock_numb += 1
		
		
	if can_change_leverage == false:
		leverage_dropdown.visible = false
		leverage_button.visible = true
		leverage_button.disabled = true
		leverage_shiner.visible = false
	else:
		leverage_button.disabled = false
		leverage_shiner.visible = true
		
	leverage_button_1x.disabled = false
	leverage_button_2x.disabled = true
	leverage_button_5x.disabled = true
	leverage_button_10x.disabled = true
	leverage_button_20x.disabled = true
	
	if leverage_level > 1:
		leverage_button_2x.disabled = false
		if leverage_level > 2:
			leverage_button_5x.disabled = false
			if leverage_level > 3:
				leverage_button_10x.disabled = false
				if leverage_level > 4:
					leverage_button_20x.disabled = false


func _on_leverage_button_pressed():
	
	if leverage_dropdown.visible == false:
		leverage_dropdown.visible = true
	else:
		leverage_dropdown.visible = false
	
	check_leverage_button()

func _on_leverage_button_1x_pressed():
	leverage_rate = 1
	leverage_dropdown.visible = false
	#leverage_button.text = "LEVERAGE: 1x"
	leverage_button.visible = true


func _on_leverage_button_2x_pressed():
	leverage_rate = 2
	leverage_dropdown.visible = false
	#leverage_button.text = "LEVERAGE: 2x"
	leverage_button.visible = true


func _on_leverage_button_5x_pressed():
	leverage_rate = 3
	leverage_dropdown.visible = false
	#leverage_button.text = "LEVERAGE: 3x"
	leverage_button.visible = true


func _on_leverage_button_10x_pressed():
	leverage_rate = 5
	leverage_dropdown.visible = false
	#leverage_button.text = "LEVERAGE: 5x"
	leverage_button.visible = true


func _on_leverage_button_20x_pressed():
	leverage_rate = 10
	leverage_dropdown.visible = false
	#leverage_button.text = "LEVERAGE: 10x"
	leverage_button.visible = true



func forced_liquidation_check():
	
	var current_stock
	var current_stock_numb = 0
	
	
	
	for x in all_stocks.size():
		current_stock = all_stocks[current_stock_numb]

		current_stock.equity = current_stock.shares * current_stock.my_data[str(current_stock.day)]["Close"] * current_stock.price_multiplier
		
		if (100*((current_stock.my_data[str(current_stock.day)]["Close"]*current_stock.price_multiplier) - current_stock.avg_cost)/current_stock.avg_cost)* leverage_rate < -100:
			forced_liquidation(current_stock)
			
		current_stock_numb += 1
		
	
	
func forced_liquidation(target_stock : stock):
	
	target_stock.equity = 0
	target_stock.amount_bought = 0
	target_stock.shares = 0
	target_stock.avg_cost = 0
	target_stock.total_return = 0
	target_stock.return_percentage = 0
	newday_animation.play("ScreenShake")
	target_stock.my_stocks_connected_button.update_labels()
	
	var message = "YOUR POSITION ON [color=" + str(target_stock.my_color) + "]" + str(target_stock.full_name) + " [/color]HAS BEEN FORCIBLY LIQUIDATED, AFTER LOSING -100%, ON " + str(leverage_rate) + "x LEVERAGE.\n\n*LIQUIDATION: FORCED SALE OF ASSETS DUE TO HEAVY LOSS"
	show_message("LIQUIDATED" , message, "LENDER")

@onready var leverage_tooltip = $Leverage/LeverageTooltip


func _on_leverage_button_mouse_entered():
	leverage_tooltip.visible = true


func _on_leverage_button_mouse_exited():
	leverage_tooltip.visible = false

################
### UPGRADES ###
################

@onready var upgrades_clear_button = $ProfileScreen/ExpUpgrades/UpgradesClearButton
@onready var exp_upgrades = $ProfileScreen/ExpUpgrades

@onready var upgrade_page_1 = $ProfileScreen/ExpUpgrades/UpgradePage1
@onready var upgrade_page_2 = $ProfileScreen/ExpUpgrades/UpgradePage2
@onready var upgrade_page_3 = $ProfileScreen/ExpUpgrades/UpgradePage3

@onready var sp_current_text = $ProfileScreen/Assets/SPCurrentText


var sp : int = 0:
	set(value):
		sp = value
		if sp == 0:
			sp_current_text.text = "[right][color=firebrick]SP: " + str(sp)
		else:
			sp_current_text.text = "[right][color=green]SP: " + str(sp)
		update_upgrade_page()

@onready var exp_page_numb = $ProfileScreen/ExpUpgrades/ExpPageButton/ExpPageNumb


var current_upgrade_page = 1:
	set(value):
		current_upgrade_page = value
		
		upgrade_page_1.visible = false
		upgrade_page_2.visible = false
		upgrade_page_3.visible = false
		
		if current_upgrade_page == 1:
			upgrade_page_2.visible = true
		elif current_upgrade_page == 2:
			upgrade_page_1.visible = true
		elif current_upgrade_page == 3:
			upgrade_page_3.visible = true
			
		exp_page_numb.text = "[center]" + str(current_upgrade_page)
			
var max_upgrade_page = 3
		
func show_upgrade_page(pagenumb):
	update_upgrade_page()
	current_upgrade_page = pagenumb
	
	exp_upgrades.visible = true

func _on_upgrades_clear_button_pressed():
	exp_upgrades.visible = false
	upgrade_page_1.visible = false
	upgrade_page_2.visible = true
	
func _on_exp_upgrades_visibility_changed():
	update_upgrade_page()



func _on_exp_page_button_next_pressed():
	if current_upgrade_page < max_upgrade_page:
		current_upgrade_page += 1
	else:
		current_upgrade_page = 1
	
	update_upgrade_page()

func _on_exp_page_button_prev_pressed():
	if current_upgrade_page > 1:
		current_upgrade_page -= 1
	else:
		current_upgrade_page = max_upgrade_page
		
	update_upgrade_page()
		
		

@onready var exp_frame_level = $ProfileScreen/ExpUpgrades/ExpFrameText/ExpFrameLevel
@onready var exp_frame_sp = $ProfileScreen/ExpUpgrades/ExpFrameText/ExpFrameSP



func update_upgrade_page():
	exp_frame_level.text = "LEVEL: " + str(level)
	exp_frame_sp.text = "[right]SP: " + str(sp)
	
	update_leverage_upgrades()
	update_wishlist_upgrades()
	update_loanlimit_upgrades()
	update_reroll_upgrades()
	update_health_upgrades()
	update_sanity_upgrades()
	update_reputation_upgrades()
	update_excitement_upgrades()
	
	update_luck_upgrades()
	update_income_upgrades()
	update_deflation_upgrades()
	update_charge_upgrades()
	
#LEV UPGRADES
@onready var leverage_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage1/LeverageUpgrade/LeverageUpgradeTitle
@onready var leverage_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage1/LeverageUpgrade/LeverageUpgradeDesc
@onready var leverage_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage1/LeverageUpgrade/LeverageUpgradeCost
var leverage_upgrade_required_sp = 1
@onready var leverage_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage1/LeverageUpgrade/LeverageUpgradeButton

func update_leverage_upgrades():
	leverage_upgrade_title.text = "LEVERAGE LIMIT " + str(leverage_level) + "/" + str(max_leverage_level)
	var current_lev_rate = 1
	if leverage_level > 1:
		current_lev_rate = 2
		if leverage_level > 2:
			current_lev_rate = 3
			if leverage_level > 3:
				current_lev_rate = 5
				if leverage_level > 4:
					current_lev_rate = 10
	
	leverage_upgrade_desc.text = "CURRENT LIMIT: " + str(current_lev_rate) + "x"
	
	if leverage_level == 0:
		leverage_upgrade_required_sp = 1
	elif leverage_level == 1:
		leverage_upgrade_required_sp = 2
	else:
		leverage_upgrade_required_sp = leverage_level * (leverage_level) * 2
	
	if leverage_level >= 5:
		leverage_upgrade_button.disabled = true
		leverage_upgrade_cost.text = "MAX"
	else:
		leverage_upgrade_cost.text = "COST: " + str(leverage_upgrade_required_sp) + " SP"


func _on_leverage_upgrade_button_pressed():
	if leverage_upgrade_required_sp <= sp:
		leverage_shiner.visible = true
		leverage_level += 1
		sp -= leverage_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()
		print(leverage_upgrade_required_sp)

	update_upgrade_page()



@onready var wishlist_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage1/WishlistUpgrade/WishlistUpgradeButton

@onready var wishlist_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage1/WishlistUpgrade/WishlistUpgradeTitle
@onready var wishlist_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage1/WishlistUpgrade/WishlistUpgradeDesc
@onready var wishlist_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage1/WishlistUpgrade/WishlistUpgradeCost
var wishlist_upgrade_required_sp : int = 1

func update_wishlist_upgrades():
	wishlist_upgrade_title.text = "WISHLIST LIMIT " + str(max_stock_current) + "/" + str(max_stock_count)

	wishlist_upgrade_desc.text = "CURRENT MAX WISHLISTS: " + str(max_stock_current)
	
	wishlist_upgrade_required_sp = (max_stock_current)
	
	if max_stock_current >= max_stock_count:
		wishlist_upgrade_button.disabled = true
		wishlist_upgrade_cost.text = "MAX"
	else:
		wishlist_upgrade_cost.text = "COST: " + str(wishlist_upgrade_required_sp) + " SP"


func _on_wishlist_upgrade_button_pressed():
	if wishlist_upgrade_required_sp <= sp:
		max_stock_current += 1
		sp -= wishlist_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()




@onready var loan_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage1/LoanUpgrade/LoanUpgradeButton
@onready var loan_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage1/LoanUpgrade/LoanUpgradeTitle
@onready var loan_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage1/LoanUpgrade/LoanUpgradeDesc
@onready var loan_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage1/LoanUpgrade/LoanUpgradeCost
var loan_upgrade_required_sp : int = 1

var loanlimit_lv = 1
var loanlimit_lv_max = 10

func update_loanlimit_upgrades():
	loan_upgrade_title.text = "LOAN LIMIT " + str(loanlimit_lv) + "/" + str(loanlimit_lv_max)

	loan_upgrade_desc.text = "CURRENT LIMIT $" + str(format_number_big_with_k(loan_limit*loan_limit_mult))
	
	loan_upgrade_required_sp = loanlimit_lv * 3
	
	if max_stock_current >= loanlimit_lv_max:
		wishlist_upgrade_button.disabled = true
		loan_upgrade_cost.text = "MAX"
	else:
		loan_upgrade_cost.text = "COST: " + str(loan_upgrade_required_sp) + " SP"



func _on_loan_upgrade_button_pressed():
	if loan_upgrade_required_sp <= sp:
		loan_limit += 5000
		loanlimit_lv += 1
		sp -= loan_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()




@onready var reroll_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage1/RerollUpgrade/RerollUpgradeButton
@onready var reroll_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage1/RerollUpgrade/RerollUpgradeTitle
@onready var reroll_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage1/RerollUpgrade/RerollUpgradeDesc
@onready var reroll_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage1/RerollUpgrade/RerollUpgradeCost
var reroll_upgrade_required_sp : int = 1

var reroll_lv = 0
var reroll_lv_max = 3


func update_reroll_upgrades():
	reroll_upgrade_title.text = "SKILL REROLL " + str(reroll_lv) + "/" + str(reroll_lv_max)

	reroll_upgrade_desc.text = "CURRENT REROLL: " + str(max_skill_reroll_count)
	
	if reroll_lv == 0:
		reroll_upgrade_required_sp = 1
	else:
		reroll_upgrade_required_sp = 1 + (reroll_lv * reroll_lv)
	
	if reroll_lv >= reroll_lv_max:
		reroll_upgrade_button.disabled = true
		reroll_upgrade_cost.text = "MAX"
	else:
		reroll_upgrade_cost.text = "COST: " + str(reroll_upgrade_required_sp) + " SP"



func _on_reroll_upgrade_button_pressed():
	if reroll_upgrade_required_sp <= sp:
		max_skill_reroll_count += 1
		skill_reroll_count += 1
		reroll_lv += 1
		sp -= reroll_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()



@onready var health_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage2/HealthUpgrade/HealthUpgradeButton
@onready var health_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage2/HealthUpgrade/HealthUpgradeTitle
@onready var health_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage2/HealthUpgrade/HealthUpgradeDesc
@onready var health_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage2/HealthUpgrade/HealthUpgradeCost

var health_upgrade_required_sp : int = 1

var health_lv = 1
var health_lv_max = 20


func update_health_upgrades():
	health_upgrade_title.text = "MAX HEALTH " + str(health_lv) + "/" + str(health_lv_max)

	health_upgrade_desc.text = "CURRENT HEALTH: " + str(health) + "/" + str(max_health)
	
	health_upgrade_required_sp = health_lv * 1.5


	if health_lv >= health_lv_max:
		health_upgrade_button.disabled = true
		health_upgrade_cost.text = "MAX"
	else:
		health_upgrade_cost.text = "COST: " + str(health_upgrade_required_sp) + " SP"



func _on_health_upgrade_button_pressed():
	if health_upgrade_required_sp <= sp:
		max_health += 5
		health += 5
		health_lv += 1
		sp -= health_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()




@onready var sanity_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage2/SanityUpgrade/SanityUpgradeButton
@onready var sanity_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage2/SanityUpgrade/SanityUpgradeTitle
@onready var sanity_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage2/SanityUpgrade/SanityUpgradeDesc
@onready var sanity_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage2/SanityUpgrade/SanityUpgradeCost

var sanity_upgrade_required_sp : int = 1

var sanity_lv = 1
var sanity_lv_max = 20

func update_sanity_upgrades():
	sanity_upgrade_title.text = "MAX SANITY " + str(sanity_lv) + "/" + str(sanity_lv_max)

	sanity_upgrade_desc.text = "CURRENT SANITY: " + str(sanity) + "/" + str(max_sanity)
	
	sanity_upgrade_required_sp = sanity_lv * 1.5


	if sanity_lv >= sanity_lv_max:
		sanity_upgrade_button.disabled = true
		sanity_upgrade_cost.text = "MAX"
	else:
		sanity_upgrade_cost.text = "COST: " + str(sanity_upgrade_required_sp) + " SP"



func _on_sanity_upgrade_button_pressed():
	if sanity_upgrade_required_sp <= sp:
		max_sanity += 5
		sanity += 5
		sanity_lv += 1
		sp -= sanity_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()
	
	
@onready var reputation_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage2/ReputationUpgrade/ReputationUpgradeButton
@onready var reputation_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage2/ReputationUpgrade/ReputationUpgradeTitle
@onready var reputation_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage2/ReputationUpgrade/ReputationUpgradeDesc
@onready var reputation_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage2/ReputationUpgrade/ReputationUpgradeCost
var reputation_upgrade_required_sp : int = 1

var reputation_lv = 1
var reputation_lv_max = 20

func update_reputation_upgrades():
	reputation_upgrade_title.text = "MAX REP. " + str(reputation_lv) + "/" + str(reputation_lv_max)

	reputation_upgrade_desc.text = "CURRENT REP: " + str(reputation) + "/" + str(max_reputation)
	
	reputation_upgrade_required_sp = reputation_lv * 1.5


	if reputation_lv >= reputation_lv_max:
		reputation_upgrade_button.disabled = true
		reputation_upgrade_cost.text = "MAX"
	else:
		reputation_upgrade_cost.text = "COST: " + str(reputation_upgrade_required_sp) + " SP"




func _on_reputation_upgrade_button_pressed():
	if reputation_upgrade_required_sp <= sp:
		max_reputation += 5
		reputation += 5
		reputation_lv += 1
		sp -= reputation_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()


@onready var excitement_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage2/ExcitementUpgrade/ExcitementUpgradeButton
@onready var excitement_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage2/ExcitementUpgrade/ExcitementUpgradeTitle
@onready var excitement_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage2/ExcitementUpgrade/ExcitementUpgradeDesc
@onready var excitement_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage2/ExcitementUpgrade/ExcitementUpgradeCost
var excitement_upgrade_required_sp : int = 1

var excitement_lv = 1
var excitement_lv_max = 20

func update_excitement_upgrades():
	excitement_upgrade_title.text = "MAX EXCITE. " + str(excitement_lv) + "/" + str(excitement_lv_max)

	excitement_upgrade_desc.text = "CURRENT EXCITE: " + str(excitement) + "/" + str(max_excitement)
	
	excitement_upgrade_required_sp = excitement_lv * 1.5


	if excitement_lv >= excitement_lv_max:
		excitement_upgrade_button.disabled = true
		excitement_upgrade_cost.text = "MAX"
	else:
		excitement_upgrade_cost.text = "COST: " + str(excitement_upgrade_required_sp) + " SP"


func _on_excitement_upgrade_button_pressed():
	if excitement_upgrade_required_sp <= sp:
		max_excitement += 5
		excitement += 5
		excitement_lv += 1
		sp -= excitement_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()




@onready var luck_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage3/LuckUpgrade/LuckUpgradeButton
@onready var luck_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage3/LuckUpgrade/LuckUpgradeTitle
@onready var luck_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage3/LuckUpgrade/LuckUpgradeDesc
@onready var luck_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage3/LuckUpgrade/LuckUpgradeCost
var luck_upgrade_required_sp : int = 1

var luck_lv = 1
var luck_lv_max = 5

func update_luck_upgrades():
	luck_upgrade_title.text = "LUCK+ " + str(luck_lv) + "/" + str(luck_lv_max)

	luck_upgrade_desc.text = "CURRENT LUCK: " + str(luck)
	
	luck_upgrade_required_sp = luck_lv * 3


	if luck_lv >= luck_lv_max:
		luck_upgrade_button.disabled = true
		luck_upgrade_cost.text = "MAX"
	else:
		luck_upgrade_cost.text = "COST: " + str(luck_upgrade_required_sp) + " SP"


func _on_luck_upgrade_button_pressed():
	if luck_upgrade_required_sp <= sp:
		luck += 3
		luck_lv += 1
		sp -= luck_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()
	
	
	
	
@onready var income_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage3/IncomeUpgrade/IncomeUpgradeButton
@onready var income_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage3/IncomeUpgrade/IncomeUpgradeTitle
@onready var income_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage3/IncomeUpgrade/IncomeUpgradeDesc
@onready var income_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage3/IncomeUpgrade/IncomeUpgradeCost
var income_upgrade_required_sp : int = 1

var income_lv = 1
var income_lv_max = 10

func update_income_upgrades():
	income_upgrade_title.text = "INCOME+ " + str(income_lv) + "/" + str(income_lv_max)

	income_upgrade_desc.text = "CURRENT INCOME: $" + str(format_number_big_with_k(income))
	
	income_upgrade_required_sp = income_lv * 2


	if income_lv >= income_lv_max:
		income_upgrade_button.disabled = true
		income_upgrade_cost.text = "MAX"
	else:
		income_upgrade_cost.text = "COST: " + str(income_upgrade_required_sp) + " SP"


func _on_income_upgrade_button_pressed():
	if income_upgrade_required_sp <= sp:
		income += 300
		income_lv += 1
		sp -= income_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()





@onready var deflation_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage3/DeflationUpgrade/DeflationUpgradeButton
@onready var deflation_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage3/DeflationUpgrade/DeflationUpgradeTitle
@onready var deflation_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage3/DeflationUpgrade/DeflationUpgradeDesc
@onready var deflation_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage3/DeflationUpgrade/DeflationUpgradeCost
var deflation_upgrade_required_sp : int = 1

var deflation_lv = 1
var deflation_lv_max = 10000

func update_deflation_upgrades():
	#deflation_upgrade_title.text = "DEFLATE MARKET"

	#deflation_upgrade_desc.text = "LOWER INFLATION RATE BY 30%"
	
	deflation_upgrade_required_sp = 10


	if deflation_lv >= deflation_lv_max:
		deflation_upgrade_button.disabled = true
		deflation_upgrade_cost.text = "MAX"
	else:
		deflation_upgrade_cost.text = "COST: " + str(deflation_upgrade_required_sp) + " SP"


func _on_deflation_upgrade_button_pressed():
	if deflation_upgrade_required_sp <= sp:
		inflation *= 0.7
		sp -= deflation_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()
	
	

@onready var charge_upgrade_button = $ProfileScreen/ExpUpgrades/UpgradePage3/ChargeUpgrade/ChargeUpgradeButton
@onready var charge_upgrade_title = $ProfileScreen/ExpUpgrades/UpgradePage3/ChargeUpgrade/ChargeUpgradeTitle
@onready var charge_upgrade_desc = $ProfileScreen/ExpUpgrades/UpgradePage3/ChargeUpgrade/ChargeUpgradeDesc
@onready var charge_upgrade_cost = $ProfileScreen/ExpUpgrades/UpgradePage3/ChargeUpgrade/ChargeUpgradeCost
var charge_upgrade_required_sp : int = 1

var charge_lv = 1
var charge_lv_max = 100000

func update_charge_upgrades():
	#charge_upgrade_title.text = "FULL CHARGE COUNT+1"

	#charge_upgrade_desc.text = "REMAINING FULL CHARGE: " + str(remaining_full_charge_count)
	
	charge_upgrade_required_sp = charge_lv * 5


	if charge_lv >= charge_lv_max:
		charge_upgrade_button.disabled = true
		charge_upgrade_cost.text = "MAX"
	else:
		charge_upgrade_cost.text = "COST: " + str(charge_upgrade_required_sp) + " SP"


func _on_charge_upgrade_button_pressed():
	if charge_upgrade_required_sp <= sp:
		remaining_full_charge_count += 1
		sp -= charge_upgrade_required_sp
		buy_sfx.play()
	
	else:
		nobuy_sfx.play()

	update_upgrade_page()

########################
### YEARLY OBJECTIVE ###
########################

@onready var objective_title = $TradeScreen/TradeAsset/ObjectiveTitle
@onready var objective_text = $TradeScreen/TradeAsset/ObjectiveTitle/ObjectiveText

var year_objective_amount = 0 :
	set(value):
		year_objective_amount = value
		set_objective_text()
		
var year_objective_percent = 0
var year_objective_reward = 0
var year_objective_penalty = 0

@onready var objective_text_profile = $ProfileScreen/Profile/ObjectiveTextProfile

func set_objective_text():
	pass
#	if year_objective_amount == 0:
#		objective_text.text = "[right]NO OBJECTIVE"
#		objective_text_profile.text = "YEARLY OBJECTIVE: NO OBJECTIVE"
#	else:
#		if total_value - loaned_amount >= year_objective_amount:
#
#			objective_text.text = "[right][color=green]$" + str(format_number_big_with_k(total_value - loaned_amount))+ " / $" + str(format_number_big_with_k(year_objective_amount))
#			objective_text_profile.text = "YEARLY OBJECTIVE: [color=green]$" + str(format_number_big_with_k(total_value - loaned_amount))+ " / $" + str(format_number_big_with_k(year_objective_amount))
#		else:
#			objective_text.text = "[right][color=firebrick]$" + str(format_number_big_with_k(total_value - loaned_amount))+ " / $" + str(format_number_big_with_k(year_objective_amount))
#			objective_text_profile.text ="YEARLY OBJECTIVE: [color=firebrick]$" + str(format_number_big_with_k(total_value - loaned_amount))+ " / $" + str(format_number_big_with_k(year_objective_amount))
#
func check_objective():
	if year_objective_amount != 0:
		if total_value - loaned_amount >= year_objective_amount:
			sp += year_objective_reward + bonus_reward_mult
			var message = "YOU HAVE SUCCESSFULLY REACHED THIS YEAR'S OBJECTIVE.\n\nYOU RECEIVED +" + str(year_objective_reward) + " SP AS A REWARD."
			show_message("OBJECTIVE COMPLETE!", message, "TRADEBOT")
			year_objective_amount  = 0
			year_objective_percent = 0
			year_objective_reward = 0
			year_objective_penalty = 0
			newday_animation.play("ScreenShake_Green")
			levelup_success.play()
		else:
			if max_health >= year_objective_penalty:
				max_health -= year_objective_penalty
			else:
				max_health = 1
				
			if max_sanity >= year_objective_penalty:
				max_sanity -= year_objective_penalty
			else:
				max_sanity = 1
			
			if max_reputation >= year_objective_penalty:
				max_reputation -= year_objective_penalty
			else:
				max_reputation = 1
					
			if max_excitement >= year_objective_penalty:
				max_excitement -= year_objective_penalty
			else:
				max_excitement = 1
				
				
			var message = "YOU HAVE FAILED ON REACHING THIS YEAR'S OBJECTIVE.\n\nALL MAX STATS ARE REDUCED BY [color=firebrick]" + str(year_objective_penalty) + "."
			show_message("OBJECTIVE FAILED!", message, "TRADEBOT")
			year_objective_amount  = 0
			year_objective_percent = 0
			year_objective_reward = 0
			year_objective_penalty = 0
			
			newday_animation.play("ScreenShake")
			levelup_fail.play()








###########################
### EXTRA SKILLS EVENTS ###
###########################


var discount_rate : float = 1.0
var skill_bullet_dodge_1_enabled = false
var skill_bullet_dodge_rate = 0.2

var shorts_enabled = false
var rush_skill_enabled = false
var insider_1_enabled = false
var insider_rate = 0.2

var sixth_sense_enabled = false
var sixth_sense_value = 5 #LOWER THE BETTER


##
var track_ownership_dur = false
var specialist_enabled = false
var stability_enabled = false

var dividend_mult = 1
var income_mult = 1

var add_income = 0

var skill_volatile = false
var skill_volatile_rate = 0.2

var consilience = false

var time_slip_mult = 1

var objective_mult = 1








#####
var profit_health_boost = 0
var profit_health_boost_month = 0
var profit_health_boost_year = 0

var profit_sanity_boost = 0
var profit_sanity_boost_month = 0
var profit_sanity_boost_year = 0

var profit_reputation_boost = 0
var profit_reputation_boost_month = 0
var profit_reputation_boost_year = 0

var profit_excitement_boost = 0
var profit_excitement_boost_month = 0
var profit_excitement_boost_year = 0

var profit_income_boost = 0
var profit_income_boost_month = 0
var profit_income_boost_year = 0

func profit_boost():
	
	
	if profit_health_boost !=0 or profit_sanity_boost !=0 or profit_excitement_boost != 0 or profit_reputation_boost != 0:
		var message
		message = "YOU HAVE MADE MORE THAN 10% RETURN FROM A TRADE."
		if profit_health_boost != 0:
			if today_month != profit_health_boost_month or today_age != profit_health_boost_year:
				max_health += profit_health_boost
				profit_health_boost_month = today_month
				profit_health_boost_year = today_age
				message += "\n\nYOU HAVE GAINED +" + str(profit_health_boost) + " MAX HEALTH."
			else:
				message += "\n\nYOU HAVE ALREADY GAINED MAX HEALTH THIS MONTH."
		if profit_sanity_boost != 0:
			if today_month != profit_sanity_boost_month or today_age != profit_sanity_boost_year:
				max_sanity += profit_sanity_boost
				profit_sanity_boost_month = today_month
				profit_sanity_boost_year = today_age
				message += "\nYOU HAVE GAINED +" + str(profit_sanity_boost) + " MAX SANITY."
			else:
				message += "\n\nYOU HAVE ALREADY GAINED MAX SANITY THIS MONTH."
		if profit_reputation_boost != 0:
			if today_month != profit_reputation_boost_month or today_age != profit_reputation_boost_year:
				max_reputation += profit_reputation_boost
				profit_reputation_boost_month = today_month
				profit_reputation_boost_year = today_age
				message += "\nYOU HAVE GAINED +" + str(profit_reputation_boost) + " MAX REPUTATION."
			else:
				message += "\n\nYOU HAVE ALREADY GAINED MAX REPUTATION THIS MONTH."
		if profit_excitement_boost != 0:
			if today_month != profit_excitement_boost_month or today_age != profit_excitement_boost_year:
				max_excitement += profit_excitement_boost
				profit_excitement_boost_month = today_month
				profit_excitement_boost_year = today_age
				message += "\nYOU HAVE GAINED +" + str(profit_excitement_boost) + " MAX EXCITEMENT."
			else:
				message += "\n\nYOU HAVE ALREADY GAINED MAX EXCITEMENT THIS MONTH."
		
		
		
		
		
		
		message += "\n\nSNOWBALL EFFECT WILL NOT TRIGGER UNTIL NEXT MONTH BEGINS."
		
		show_message("SNOWBALLER" , message, "TRADEBOT")
		
		
func profit_boost_income():
	
	var message
	message = "YOU HAVE MADE MORE THAN 20% RETURN FROM A TRADE."
	
	if profit_income_boost != 0:
		
		if today_month != profit_income_boost_month or today_age != profit_income_boost_year:
			income *= profit_income_boost
			profit_income_boost_month = today_month
			profit_income_boost_year = today_age
			message += "\nYOUR RECENT SUCCESS STORY ATTRACTED FOLLOWERS.\nYOUR QUARTERLY INCOME INCREASED BY +" + str(profit_income_boost) + "%."
		else:
			message += "\n\nYOU HAVE ALREADY GAINED INCOME BOOST THIS MONTH."
	
		
		
		message += "\n\nINFLUENCER EFFECT WILL NOT TRIGGER UNTIL NEXT MONTH BEGINS."
		show_message("INFLUENCER" , message, "TRADEBOT")
		
###


var second_wind_enabled = false
var second_wind_month = 0
var second_wind_year = 0
var second_wind_distance = 3



func second_wind():
	if second_wind_enabled == true:
		if second_wind_month != today_month or second_wind_year != today_age:
			var current_stock = all_stocks.pick_random()
			
			var index = 0
			var best_gain = -99999
			var best_stock_name
			var best_stock_color
			
			for x in all_stocks.size():
						
				current_stock = all_stocks[index]
				
				print(current_stock)
				
				if current_stock.my_data.has(str(current_stock.day + second_wind_distance)) == true:
					if ((current_stock.my_data[str(current_stock.day + second_wind_distance)]["Close"] - current_stock.my_data[str(current_stock.day)]["Close"])/current_stock.my_data[str(current_stock.day + second_wind_distance)]["Close"]) * 100 > best_gain:
						best_gain = ((current_stock.my_data[str(current_stock.day + second_wind_distance)]["Close"] - current_stock.my_data[str(current_stock.day)]["Close"])/current_stock.my_data[str(current_stock.day + second_wind_distance)]["Close"]) * 100
						best_stock_name = current_stock.full_name
						best_stock_color = current_stock.my_color
				
				index += 1
				
			
			
			best_gain = snapped(best_gain, 1)
			
			
			var message
			
			if best_gain > 0:
				message = "(YOU ARE RECIEVING THIS MESSAGE AS 'SECOND WIND' SKILL EFFECT)\n\nYOUR MINDS CLARIFY AFTER SUCH LOSS.\n[color=" + str(best_stock_color) + "]`" + str(best_stock_name) + "'[/color] IS GOING TO GAIN [color=green]" + str(best_gain) + "%[/color] OVER THE NEXT " + str(second_wind_distance) + " DAYS.\nNOTE, 'SECOND WIND' TRIGGERS ONLY ONCE A MONTH."
			else:
				message = "(YOU ARE RECIEVING THIS MESSAGE AS 'SECOND WIND' SKILL EFFECT)\n\nYOUR MINDS CLARIFY AFTER SUCH LOSS.\n[color=" + str(best_stock_color) + "]`" + str(best_stock_name) + "'[/color] IS GOING TO LOSE [color=firebrick]" + str(best_gain) + "%[/color] OVER THE NEXT " + str(second_wind_distance) + " DAYS.\nNOTE, 'SECOND WIND' TRIGGERS ONLY ONCE A MONTH."
				
			show_message("SECOND WIND" , message, "YOUR INTUITION")
			
			second_wind_month = today_month
			second_wind_year = today_age
		
		else:
			var message = "(YOU ARE RECIEVING THIS MESSAGE AS 'SECOND WIND' SKILL EFFECT)\n\nYOUR MIND FAILS TO CLARIFY. \nYOU NEED SOME TIME FOR 'SECOND WIND' TO TRIGGER AGAIN."
			show_message("SECOND WIND" , message, "YOUR INTUITION")
	
var luck : float = 1



var buffed_count = 0

var remaining_full_charge_count = 3



func extra_new_day_checker():
	
	
	#GENERAL NOTIFICATION

	
	if just_time_slipped == true:
		if today_month == 1 or today_month == 4 or today_month == 7 or today_month == 11:
			if today_day == 1:
				trigger_all_event_functions()
				balance += net_income

	#OWNED DUR UPDATE
	if today_day == 30:
		var index = 0
		var current_stock : stock
		for x in all_stocks.size():
			current_stock = all_stocks[index]
			if current_stock.amount_bought + ((current_stock.equity - current_stock.amount_bought)*leverage_rate) > total_value/4:
				current_stock.owned_dur += 1
				#show_message("ownership", str(current_stock.owned_dur) + " is now the owned dur", "test")
			else:
				current_stock.owned_dur = 0
				if track_ownership_dur == true:
					if current_stock.owned_dur >= 1:
						show_message("INSIGNIFICANT OWNERSHIP", str(current_stock.full_name) + " IS NOW AN INSIGNIFICANT PART OF YOUR PORTFOLIO. (LESS THAN QUARTER OF YOUR TOTAL VALUE)\nYOUR HOLDING PERIOD OF THIS STOCK HAS BEEN RESETTED TO ZERO.\nYOU WILL FAIL TO BENEFIT FROM RELATED SKILL EFFECTS UNTIL MORE IS BOUGHT.", "TRADEBOT")
				
			index += 1
					
	
	
	if skill_bullet_dodge_1_enabled == true:
		
		var current_stock
		var index = 0
		
		for x in all_stocks.size():
			
			current_stock = all_stocks[index]
			
			print(current_stock)
			
			if current_stock.delist_warning == false:
				if current_stock.my_data[str(current_stock.day)]["Close"] * (1-skill_bullet_dodge_rate) >= current_stock.my_data[str(current_stock.day + 1)]["Close"] : #and current_stock.bullet_dodge_1_warning == false:
					var message = "(YOU ARE RECIEVING THIS MESSAGE AS 'BULLET DODGED I' SKILL EFFECT)\n\n" + str(current_stock.full_name) + " IS FORECASTED TO DROP HEAVLY [color=firebrick](" + str(skill_bullet_dodge_rate*100) + "+%)[/color] TOMORROW. \nIT IS ADVISED TO MANAGE YOUR POSITION ON " + str(current_stock.full_name) + "."
					show_message("INSIDER WARNING" , message, "NAMELESS INSIDER")

			index += 1
			
	if skill_volatile == true:
		
		var current_stock
		var index = 0
		
		for x in all_stocks.size():
			
			current_stock = all_stocks[index]
			
			print(current_stock)
			
			if current_stock.delist_warning == false:
				if current_stock.my_data[str(current_stock.day)]["Volume"] * (skill_volatile_rate) <= current_stock.my_data[str(current_stock.day + 1)]["Volume"] : #and current_stock.bullet_dodge_1_warning == false:
					var message = "(YOU ARE RECIEVING THIS MESSAGE AS 'VOLATILE' SKILL EFFECT)\n\n" + str(current_stock.full_name) + " IS FORECASTED TO GAIN HIGH VOLUME [color=green](" + str(skill_volatile_rate*100) + "+%)[/color] TOMORROW. \nIT IS ADVISED TO MANAGE YOUR POSITION ON " + str(current_stock.full_name) + "."
					show_message("VOLATILITY WARNING" , message, "NAMELESS INSIDER")

			index += 1
	
	#INCOME INCREASE
	
	if add_income != 0:
		if today_day == 30 and today_month == 12:
			income += add_income
			var message = "YOUR QUARTERLY INCOME HAS BEEN RAISED BY +$" + str(format_number_big(add_income)) + ".\nYOUR QUARTERLY INCOME IS NOW +$" + str(income) + "." + "\n\nYOUR QUARTERLY EXPENSE STANDS AT -$" + str(expense) + "."
			show_message("PAY RAISE" , message, "TRADEBOT")
	
	#SHORTS
	if shorts_enabled == true:
		
	
		var current_stock
		var index = 0
		
		if today_day == 30:
			
			var worst_gain = 100000000.1
			var worst_stock = "NONE"
			var worst_stock_color = "blue"
			var worst_stock_stock : stock
			
			for x in all_stocks.size():
				
				current_stock = all_stocks[index]
				
				print(current_stock)
				
				if current_stock.my_data.has(str(current_stock.day + 30)) == true:
					if ((current_stock.my_data[str(current_stock.day + 30)]["Close"] - current_stock.my_data[str(current_stock.day)]["Close"])/current_stock.my_data[str(current_stock.day)]["Close"]) * 100 < worst_gain: #and current_stock.bullet_dodge_1_warning == false:
						worst_gain = ((current_stock.my_data[str(current_stock.day + 30)]["Close"] - current_stock.my_data[str(current_stock.day)]["Close"])/current_stock.my_data[str(current_stock.day + 30)]["Close"]) * 100
						worst_stock = current_stock.full_name
						worst_stock_color = current_stock.my_color
						worst_stock_stock = current_stock
						
				index += 1
				
			var message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE BEARS' SKILL EFFECT)\n\n[color=" + str(worst_stock_color) + "]`" + str(worst_stock) + "'[/color] IS FORECASTED TO BE THE BIGGEST LOSER NEXT MONTH. \nIT IS ADVISED TO MANAGE YOUR POSITION ON " + str(worst_stock) + "."
			show_message("PATH OF THE BEARS" , message, "FRIENDLY BEAR")
			if worst_stock_stock != null:
				worst_stock_stock.my_connected_button.add_tooltip_text("PATH OF THE BEARS", "THIS STOCK IS EXPECTED TO BE THE MOST BEARISH AMONG YOUR WISHLISTS THIS MONTH.")
			



	#SIXTH SENSE
	if sixth_sense_enabled == true:
		if today_day == 30:
			
			#var chance = snapped((sanity / max_sanity) * 100, 1)
			var chance = randi_range(50,70)
			var current_stock : stock = all_stocks.pick_random()
			if current_stock.my_data.has(str(current_stock.day + 30)) == true:
				var gain = snapped(((current_stock.my_data[str(current_stock.day + 30)]["Close"] - current_stock.my_data[str(current_stock.day)]["Close"])/current_stock.my_data[str(current_stock.day)]["Close"]) * 100, 1)
				
				if gain >= 20 or gain <= -20:
					chance -20
				
				print("chance" + str(chance))
				if chance > 75:
					chance = 75
					print("chance90 " + str(chance))
				if chance < 25:
					chance = 25
					print("chance10 " + str(chance))
				print("chancefin " + str(chance))
				
				if randi_range(1,100) > chance:
					gain *= -1
					if gain >= 100:
						gain = randi_range(70,100)
				
				
				var message
				if gain >= 0:
					message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE ORACLE' SKILL EFFECT)\n\nORACLE MESSAGED YOU [color=" + str(current_stock.my_color) + "]`" + str(current_stock.full_name) + "'[/color] IS GOING TO GAIN AROUND [color=green]" + str(gain) + "%[/color] NEXT MONTH. \nWHILE ORACLE HAS A HIGH ACCURACY, IT CANNOT ALWAYS BE TRUSTED. \nIT IS ADVICED TO USE ORACLE WITH YOUR OWN ANALYSIS."
					current_stock.my_connected_button.add_tooltip_text("PATH OF THE ORACLE", "ORACLE PREDICTS THIS STOCK TO GAIN AROUND +" + str(gain) + "% THIS MONTH.\nNOTE THAT ORACLE CANNOT BE FULLY TRUSTED.")
					
				
				else:
					message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE ORACLE' SKILL EFFECT)\n\nORACLE MESSAGED YOU [color=" + str(current_stock.my_color) + "]`" + str(current_stock.full_name) + "'[/color] IS GOING TO LOSE AROUND [color=firebrick]" + str(gain) + "%[/color] NEXT MONTH. \nWHILE ORACLE HAS A HIGH ACCURACY, IT CANNOT ALWAYS BE TRUSTED. \nIT IS ADVICED TO USE ORACLE WITH YOUR OWN ANALYSIS."
					current_stock.my_connected_button.add_tooltip_text("PATH OF THE ORACLE", "ORACLE PREDICTS THIS STOCK TO GAIN AROUND " + str(gain) + "% THIS MONTH.\nNOTE THAT ORACLE CANNOT BE FULLY TRUSTED.")
				show_message("PATH OF THE ORACLE" , message, "THE ORACLE")

				
			else:
				var message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE ORACLE' SKILL EFFECT)\n\nORACLE SEEMS TO BE QUIET THIS MONTH.\nYOU FAILED TO RECEIVE ANY USEFUL INFORMATION."
				show_message("PATH OF THE ORACLE" , message, "THE ORACLE")
			
			
	#SPECIALIST
	if specialist_enabled == true:
		if today_day == 30:
			
			var index = 0
			var current_stock : stock
			var message_counter = 0
			for x in all_stocks.size():
				current_stock = all_stocks[index]
				
				if current_stock.equity > 0:
					message_counter += 1
					var chance = snapped(50 + (current_stock.owned_dur * 3), 1)
					
					if chance > 80:
						chance = 80
					
					
					if current_stock.my_data.has(str(current_stock.day + 30)) == true:
						
						var gain = snapped(((current_stock.my_data[str(current_stock.day + 30)]["Close"] - current_stock.my_data[str(current_stock.day)]["Close"])/current_stock.my_data[str(current_stock.day)]["Close"]) * 100, 5)
					
						if randi_range(1,100) > chance:
							gain *= -1
						
						
						
						
						var message
						
						if gain >= 0:
							message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE SPECIALIST' SKILL EFFECT)\n\nYOU EXPECT [color=" + str(current_stock.my_color) + "]`" + str(current_stock.full_name) + "'[/color] TO GAIN [color=green]" + str(gain) + "%[/color] NEXT MONTH. \nNOTE, THIS NUMBER COMES FROM YOUR EXPERIENCE WITH THIS STOCK, AND HAS ONLY " + str(chance) + "% CHANCE TO BE ACCURATE. \nACCURACY IS SCALED WITH THE HOLDING PERIOD (" + str(current_stock.owned_dur) + " MONTHES) OF THIS STOCK."
							current_stock.my_connected_button.add_tooltip_text("PATH OF THE SPECIALIST", "THIS STOCK IS EXPECTED TO GAIN AROUND +" + str(gain) + "% THIS MONTH.\nPREDICTION ACCURACY IS AT " + str(chance) + "%.")
							
						
						else:
							message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE SPECIALIST' SKILL EFFECT)\n\nYOU EXPECT [color=" + str(current_stock.my_color) + "]`" + str(current_stock.full_name) + "'[/color] TO LOSE [color=firebrick]" + str(gain) + "%[/color] NEXT MONTH. \nNOTE, THIS NUMBER COMES FROM YOUR EXPERIENCE WITH THIS STOCK, AND HAS ONLY " + str(chance) + "% CHANCE TO BE ACCURATE. \nACCURACY IS SCALED WITH THE HOLDING PERIOD OF THIS STOCK."
							current_stock.my_connected_button.add_tooltip_text("PATH OF THE SPECIALIST", "THIS STOCK IS EXPECTED TO LOSE AROUND " + str(gain) + "% THIS MONTH.\nPREDICTION ACCURACY IS AT " + str(chance) + "%.")
					
						show_message("PATH OF THE SPECIALIST" , message, "ANALYSIS")

					
					else:
						var message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE SPECIALIST' SKILL EFFECT)\n\nYOU FEEL THAT THIS STOCK IS PREPARING FOR DELISTING."
						show_message("PATH OF THE SPECIALIST" , message, "ANALYSIS")
					
			
						
				index += 1
				
			
			if message_counter < 1:
				var message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE SPECIALIST' SKILL EFFECT)\n\nYOU FAILED TO FORECAST STOCK PRICES, AS YOU ARE NOT OWNING ANY."
				show_message("PATH OF THE SPECIALIST" , message, "ANALYSIS")


	#STABILITY
	if stability_enabled == true:
		if today_day == 30:
			
			var index = 0
			var current_stock : stock
			var message_counter = 0
			for x in all_stocks.size():
				current_stock = all_stocks[index]
				
				if current_stock.equity > 0:
					message_counter += 1
					var gain_percent = (0.001*current_stock.owned_dur*(current_stock.owned_dur/2)) * dividend_mult
					var gain : float = (current_stock.amount_bought + (current_stock.equity-current_stock.amount_bought)*leverage_rate) * (0.001*current_stock.owned_dur*(current_stock.owned_dur/2)) * dividend_mult
					
					var message
					
					if current_stock.owned_dur > 0:
						message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF STABILITY' SKILL EFFECT)\n\nYOU EARNED[color=green] $" + str(format_number_big(gain)) + "[/color] AS DIVIDENDS FROM [color=" + str(current_stock.my_color) + "]" + str(current_stock.full_name) + "[/color]. \nCURRENT DIVIDEND YIELD IS AT " + str(gain_percent*100) + "% A MONTH.\nDIVIDEND YIELD SCALED WITH YOUR HOLDING PERIOD\n(" + str(current_stock.owned_dur) + " MONTHES) OF THIS STOCK."
						current_stock.my_connected_button.add_tooltip_text("PATH OF STABILITY", "YOU HAVE GAINED +$" + str(format_number_big(gain)) + " AS DIVIDENDS THIS MONTH.\nCURRENT DIVIDEND YIELD IS AT " + str(gain_percent*100) + "%.")
					else:
						message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF STABILITY' SKILL EFFECT)\n\nYOU FAILED TO EARN DIVIDENDS FROM [color=" + str(current_stock.my_color) + "]" + str(current_stock.full_name) + "[/color] DUE TO INSIGNIFICANT OWNERSHIP. \nAT LEAST A QUARTER OF YOUR TOTAL VALUE MUST BE INVESTED IN THE FOLLOWING STOCK TO RECEIVE DIVIDENDS."
						current_stock.my_connected_button.add_tooltip_text("PATH OF STABILITY", "YOU FAILED TO GAIN DIVIDENDS DUE TO INSIGNIFICANT OWNERSHIP.\nAT LEAST A QUARTER OF YOUR TOTAL VALUE MUST BE INVESTED IN THE FOLLOWING STOCK.")
					balance += gain
					
					show_message("PATH OF STABILITY" , message, "TRADEBOT")

				
		
						
				index += 1
				
			
			if message_counter < 1:
				var message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE STABILITY' SKILL EFFECT)\n\nYOU FAILED TO EARN ANY DIVIDENDS, DUE TO NOT OWNING ANY STOCKS."
				show_message("PATH OF THE STABILITY" , message, "TRADEBOT")
							
				
				
	#INSIDER
	if insider_1_enabled == true:
		if today_day == 30:
			var current_stock
			var index = 0
			
			for x in all_stocks.size():
				
				current_stock = all_stocks[index]
				
				print(current_stock)
				
				if current_stock.my_data.has(str(current_stock.day + 30)) == true:
					if current_stock.my_data[str(current_stock.day)]["Close"] * (1 - insider_rate) >= current_stock.my_data[str(current_stock.day + 30)]["Close"] or current_stock.my_data[str(current_stock.day)]["Close"] * (1 + insider_rate) <= current_stock.my_data[str(current_stock.day + 30)]["Close"]: #and current_stock.bullet_dodge_1_warning == false:
						var message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE INSIDER' SKILL EFFECT)\n\n[color=" + str(current_stock.my_color) + "]" + str(current_stock.full_name) + " [/color]IS FORECASTED TO FLUCTUATE +/-(" + str(insider_rate*100) + "%) HEAVILY NEXT MONTH. \nIT IS ADVISED TO MANAGE YOUR POSITION ON " + str(current_stock.full_name) + "."
						current_stock.my_connected_button.add_tooltip_text("PATH OF THE INSIDER", "THIS STOCK IS PREDICTED TO FLUCTUATE " + str(insider_rate*100) + "% THIS MONTH.\nFLUCTUATIONS MAY HAPPEN IN EITHER DIRECTION.")
						show_message("PATH OF THE INSIDER" , message, "NAMELESS INSIDER")
					else:
						var message = "(YOU ARE RECIEVING THIS MESSAGE AS 'PATH OF THE INSIDER' SKILL EFFECT)\n\nLOW LEVEL OF FLUCTUATION IS EXPECTED FOR [color=" + str(current_stock.my_color) + "]" + str(current_stock.full_name) + "[/color] IN THE UPCOMING MONTH.\nPRICES WILL ONLY CHANGE FOR A SLIGHT AMOUNT."
						current_stock.my_connected_button.add_tooltip_text("PATH OF THE INSIDER", "LOW LEVEL OF FLUCTUATION IS EXPECTED WITH THIS STOCK.")
						show_message("PATH OF THE INSIDER" , message, "NAMELESS INSIDER")
				index += 1
				
	pass
	
#	if today_day == 30:
#		balance += 1000000
	

	if today_day == 30:
		var current_stock
		var index = 0
		
		var stock_desc : String = "MONTH " + str(today_month) + " IS COMING TOWARDS THE END.\nYOUR WISHLISTED STOCKS HAVE PERFORMED AS SO:\n\n"
		crit_counter += 1
		if crit_counter >= 24:
			rush_skill_enabled = true
		
		for x in all_stocks.size():
				
			current_stock = all_stocks[index]
			var desc_temp : String
					
			if current_stock.my_data[str(current_stock.day)]["Close"] >= current_stock.my_data[str(current_stock.day - 30)]["Close"] :
				desc_temp = "[color=green]" + str(current_stock.full_name) + " HAS GAINED " + str(snapped(((current_stock.my_data[str(current_stock.day)]["Close"]-current_stock.my_data[str(current_stock.day-30)]["Close"])*100)/current_stock.my_data[str(current_stock.day-30)]["Close"],0.01)) + "% OVER THE PAST 30 DAYS.\n"
				current_stock.my_connected_button.add_tooltip_text("MONTH " + str(today_month) + " REPORT", "THIS STOCK HAS GAINED [color=green]+" + str(snapped(((current_stock.my_data[str(current_stock.day)]["Close"]-current_stock.my_data[str(current_stock.day-30)]["Close"])*100)/current_stock.my_data[str(current_stock.day-30)]["Close"],0.01)) + "%[/color] IN THE PAST MONTH.")
			else:
				desc_temp = "[color=firebrick]" +  str(current_stock.full_name) + " HAS LOST " + str(snapped(((current_stock.my_data[str(current_stock.day)]["Close"]-current_stock.my_data[str(current_stock.day-30)]["Close"])*100)/current_stock.my_data[str(current_stock.day-30)]["Close"],0.01)) + "% OVER THE PAST 30 DAYS.\n"
				current_stock.my_connected_button.add_tooltip_text("MONTH " + str(today_month) + " REPORT", "THIS STOCK HAS LOST [color=firebrick]" + str(snapped(((current_stock.my_data[str(current_stock.day)]["Close"]-current_stock.my_data[str(current_stock.day-30)]["Close"])*100)/current_stock.my_data[str(current_stock.day-30)]["Close"],0.01)) + "%[/color] IN THE PAST MONTH.")
				
				
				
				
			stock_desc += desc_temp
						
			index += 1
		
			
		show_message("MONTH " + str(today_month) + " REVIEW" , stock_desc, "NEWSBOT")














###################
### GLOBAL SAVE ###
###################



func global_save_onload():
	pass
#	var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
#
#
#	ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
#	var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.WRITE)
#	#ResourceSaver.save(global_save_data, "user://savegame0.tres")
#	var parsed_save = JSON.parse_string(global_save_data.get_as_text())
#
#	var testsavedata = {
#		"tutorial_complete": parsed_save["tutorial_complete"],
#		"game_count": parsed_save["game_count"],
#		"win_rate": parsed_save["win_rate"],
#		"lose_count": parsed_save["lose_count"],
#		"win_count": parsed_save["win_count"],
#		}
#
#	var jsonstring = JSON.stringify(testsavedata)
#
#	global_save_data.store_line(jsonstring)
#	global_save_data.close()
	
var biggest_profit : int = 0
var highest_return : float = 0
var highest_total_value : int = 0




func global_save_onsave():
	
	pass
	
#	var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.WRITE)
#	#ResourceSaver.save(global_save_data, "user://savegame0.tres")
#	var parsed_save = JSON.parse_string(global_save_data.get_as_text())
#
#	var testsavedata = {
#		"tutorial_complete": parsed_save["tutorial_complete"],
#		"game_count": parsed_save["game_count"],
#		"win_rate": parsed_save["win_rate"],
#		"lose_count": parsed_save["lose_count"],
#		"win_count": parsed_save["win_count"],
#		}
#
#	var jsonstring = JSON.stringify(testsavedata)
#
#	global_save_data.store_line(jsonstring)
#	global_save_data.close()
	#var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
	
#	global_save_data.trade_count += trade_count
#	global_save_data.trade_amount += trade_amount
#
#
#
#
#
#	if today_age > global_save_data.highest_age:
#		global_save_data.highest_age = today_age
#
#	if level > global_save_data.highest_level:
#		global_save_data.highest_level = level
#
#	if biggest_profit > global_save_data.biggest_profit:
#		global_save_data.biggest_profit = biggest_profit
#
#	if highest_return > global_save_data.highest_return:
#		global_save_data.highest_return = highest_return
#
#	if total_value > global_save_data.highest_total_value:
#		global_save_data.highest_total_value = total_value
#
	#ResourceSaver.save(global_save_data, "user://savegame0.tres")


var last_trigger = 0

var buffer_time: float = 0.015

func _process(delta):
#	if trade_bgm.playing == true:
#		var current_time = snapped(trade_bgm.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
#		#var last_trigger = snapped(trade_bgm.get_playback_position(), 0.1)
#
#		if fmod(current_time, 0.533) < 0.01 and last_trigger != snapped(trade_bgm.get_playback_position(), 0.1):
#			#print("0.533 synced")
#			trade_bg_msyncer.stop()
#			trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(trade_bgm.get_playback_position(), 0.1)

#	if bgm_in.playing == true:
#		if snapped(bgm_in.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001) == snapped(bgm_in.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.533):
#			#print("0.533 synced")
#			trade_bg_msyncer.stop()
#			trade_bg_msyncer.start(0.267)
#
	var replay_bgm = false

	if trade_bgm.playing == true:
		var current_time = snapped(trade_bgm.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(trade_bgm.get_playback_position(), 0.1):
			print("0.533 synced")

			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()
			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(trade_bgm.get_playback_position(), 0.1)


#	else:
#		if replay_bgm == false:
#			replay_bgm = true
#			await get_tree().create_timer(0.533).timeout
#
#			trade_bgm.play()
#			replay_bgm = false


	if bgm_in.playing == true:
		var current_time = snapped(bgm_in.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(bgm_in.get_playback_position(), 0.1):
			print("0.533 synced")

			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()
			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(bgm_in.get_playback_position(), 0.1)


	if rand_bgm_1.playing == true:
		var current_time = snapped(rand_bgm_1.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(rand_bgm_1.get_playback_position(), 0.1):
			print("0.533 synced")
			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()

			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(rand_bgm_1.get_playback_position(), 0.1)

	if rand_bgm_2.playing == true:
		var current_time = snapped(rand_bgm_2.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_2.get_playback_position(), 0.1):
			print("0.533 synced")
			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()

			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(rand_bgm_2.get_playback_position(), 0.1)

	if rand_bgm_3.playing == true:
		var current_time = snapped(rand_bgm_3.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(rand_bgm_3.get_playback_position(), 0.1):
			print("0.533 synced")
			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()

			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(rand_bgm_3.get_playback_position(), 0.1)


	if rand_bgm_4.playing == true:
		var current_time = snapped(rand_bgm_4.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(rand_bgm_4.get_playback_position(), 0.1):
			print("0.533 synced")
			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()

			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(rand_bgm_4.get_playback_position(), 0.1)

	if rand_bgm_5.playing == true:
		var current_time = snapped(rand_bgm_5.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(rand_bgm_5.get_playback_position(), 0.1):
			print("0.533 synced")
			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()

			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(rand_bgm_5.get_playback_position(), 0.1)

	if rand_bgm_6.playing == true:
		var current_time = snapped(rand_bgm_6.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(rand_bgm_6.get_playback_position(), 0.1):
			print("0.533 synced")
			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()

			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(rand_bgm_6.get_playback_position(), 0.1)


	if rand_bgm_7.playing == true:
		var current_time = snapped(rand_bgm_7.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(rand_bgm_7.get_playback_position(), 0.1):
			print("0.533 synced")
			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()

			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(rand_bgm_7.get_playback_position(), 0.1)

	if rand_bgm_8.playing == true:
		var current_time = snapped(rand_bgm_8.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(rand_bgm_8.get_playback_position(), 0.1):
			print("0.533 synced")
			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()

			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(rand_bgm_8.get_playback_position(), 0.1)

	if rand_bgm_9.playing == true:
		var current_time = snapped(rand_bgm_9.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(rand_bgm_9.get_playback_position(), 0.1):
			print("0.533 synced")
			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()

			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(rand_bgm_9.get_playback_position(), 0.1)

	if rand_bgm_10.playing == true:
		var current_time = snapped(rand_bgm_10.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
		if fmod(current_time, 0.533) < buffer_time and last_trigger != snapped(rand_bgm_10.get_playback_position(), 0.1):
			print("0.533 synced")
			trade_bg_msyncer.stop()
			_on_trade_bg_msyncer_timeout()

			#trade_bg_msyncer.start(0.267)
			last_trigger = snapped(rand_bgm_10.get_playback_position(), 0.1)

#
#func _process(delta):
##	if trade_bgm.playing == true:
##		var current_time = snapped(trade_bgm.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001)
##		#var last_trigger = snapped(trade_bgm.get_playback_position(), 0.1)
##
##		if fmod(current_time, 0.533) < 0.01 and last_trigger != snapped(trade_bgm.get_playback_position(), 0.1):
##			#print("0.533 synced")
##			trade_bg_msyncer.stop()
##			trade_bg_msyncer.start(0.267)
##			last_trigger = snapped(trade_bgm.get_playback_position(), 0.1)
#
##	if bgm_in.playing == true:
##		if snapped(bgm_in.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001) == snapped(bgm_in.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.533):
##			#print("0.533 synced")
##			trade_bg_msyncer.stop()
##			trade_bg_msyncer.start(0.267)
##
#	var replay_bgm = false
#
#	if trade_bgm.playing == true:
#		var current_time = (trade_bgm.get_playback_position() - AudioServer.get_output_latency())
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(trade_bgm.get_playback_position(), 0.1):
#			print("0.533 synced")
#
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(trade_bgm.get_playback_position(), 0.1)
#
#
##	else:
##		if replay_bgm == false:
##			replay_bgm = true
##			await get_tree().create_timer(0.533).timeout
##
##			trade_bgm.play()
##			replay_bgm = false
#
#
#	if bgm_in.playing == true:
#		var current_time = snapped(bgm_in.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(bgm_in.get_playback_position(), 0.1):
#			print("0.533 synced")
#
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(bgm_in.get_playback_position(), 0.1)
#
#
#	if rand_bgm_1.playing == true:
#		var current_time = snapped(rand_bgm_1.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_1.get_playback_position(), 0.1):
#			print("0.533 synced")
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(rand_bgm_1.get_playback_position(), 0.1)
#
#	if rand_bgm_2.playing == true:
#		var current_time = snapped(rand_bgm_2.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_2.get_playback_position(), 0.1):
#			print("0.533 synced")
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(rand_bgm_2.get_playback_position(), 0.1)
#
#	if rand_bgm_3.playing == true:
#		var current_time = snapped(rand_bgm_3.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_3.get_playback_position(), 0.1):
#			print("0.533 synced")
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(rand_bgm_3.get_playback_position(), 0.1)
#
#
#	if rand_bgm_4.playing == true:
#		var current_time = snapped(rand_bgm_4.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_4.get_playback_position(), 0.1):
#			print("0.533 synced")
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(rand_bgm_4.get_playback_position(), 0.1)
#
#	if rand_bgm_5.playing == true:
#		var current_time = snapped(rand_bgm_5.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_5.get_playback_position(), 0.1):
#			print("0.533 synced")
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(rand_bgm_5.get_playback_position(), 0.1)
#
#	if rand_bgm_6.playing == true:
#		var current_time = snapped(rand_bgm_6.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_6.get_playback_position(), 0.1):
#			print("0.533 synced")
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(rand_bgm_6.get_playback_position(), 0.1)
#
#
#	if rand_bgm_7.playing == true:
#		var current_time = snapped(rand_bgm_7.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_7.get_playback_position(), 0.1):
#			print("0.533 synced")
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(rand_bgm_7.get_playback_position(), 0.1)
#
#	if rand_bgm_8.playing == true:
#		var current_time = snapped(rand_bgm_8.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_8.get_playback_position(), 0.1):
#			print("0.533 synced")
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(rand_bgm_8.get_playback_position(), 0.1)
#
#	if rand_bgm_9.playing == true:
#		var current_time = snapped(rand_bgm_9.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_9.get_playback_position(), 0.1):
#			print("0.533 synced")
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(rand_bgm_9.get_playback_position(), 0.1)
#
#	if rand_bgm_10.playing == true:
#		var current_time = snapped(rand_bgm_10.get_playback_position() - AudioServer.get_output_latency(), 0.001)
#		if fmod(current_time, 0.267) < buffer_time and last_trigger != snapped(rand_bgm_10.get_playback_position(), 0.1):
#			print("0.533 synced")
#			trade_bg_msyncer.stop()
#			_on_trade_bg_msyncer_timeout()
#
#			#trade_bg_msyncer.start(0.267)
#			last_trigger = snapped(rand_bgm_10.get_playback_position(), 0.1)
#


#	if bgm_in.playing == true:
#		if snapped(bgm_in.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001) == snapped(bgm_in.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.533):
#			#print("0.533 synced")
#			trade_bg_msyncer.stop()
#			trade_bg_msyncer.start(0.267)
#
#	if rand_bgm_1.playing == true:
#		if snapped(rand_bgm_1.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001) == snapped(rand_bgm_1.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.533):
#			#print("0.533 synced")
#			trade_bg_msyncer.stop()
#			trade_bg_msyncer.start(0.267)
#
#	if rand_bgm_2.playing == true:
#		if snapped(rand_bgm_2.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.001) == snapped(rand_bgm_2.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency(), 0.533):
#			#print("0.533 synced")
#			trade_bg_msyncer.stop()
#			trade_bg_msyncer.start(0.267)
#








#################
### SURRENDER ###
#################
@onready var giveup_screen = $giveupScreen


@onready var restart_blocker = $RestartBlocker
@onready var restart_timer_text = $RestartBlocker/RestartTimerText
@onready var restart_timer = $RestartBlocker/RestartTimer

var restart_time : float = 3.0:
	set(value):
		restart_time = snappedf(value, 0.01)
		
		
		var display_time : String = str(restart_time)
		
		if display_time.length() == 1:
			display_time += "."
		
		while display_time.length() < 4:
			display_time += "0"
		
		restart_timer_text.text = "[center]" + display_time

		
		if restart_time == 0:
			_on_replay_button_pressed()
	


@onready var giveup_text = $giveupScreen/giveupText
@onready var giveup_confirm = $giveupScreen/giveupConfirm

func _on_surrender_button_pressed():
	giveup_screen.visible = true
	giveup_screen.position = Vector2(431,-551)
	
	if is_endless == true:
		giveup_text.text = "[center]QUICK RESTART\n[font_size=20]\nTHIS WILL NOT INCREASE YOUR LIFETIME LOSS COUNT, AS YOU ARE IN INFINITY MODE."
		print("GIVING UP IN ENDLESS")
	else:
		giveup_text.text = "[center]QUICK RESTART\n[font_size=20]\nTHIS WILL INCREASE YOUR LIFETIME LOSS COUNT."
		print("GIVING UP IN NORMAL")
	
	
	giveup_confirm.grab_focus()
	

func _on_surrender_button_shop_pressed():
	giveup_screen.visible = true
	giveup_screen.position = Vector2(1855,-551)
	
	if is_endless == true:
		giveup_text.text = "[center]QUICK RESTART\n[font_size=20]\nTHIS WILL NOT INCREASE YOUR LIFETIME LOSS COUNT, AS YOU ARE IN INFINITY MODE."
		print("GIVING UP IN ENDLESS")
	else:
		giveup_text.text = "[center]QUICK RESTART\n[font_size=20]\nTHIS WILL INCREASE YOUR LIFETIME LOSS COUNT."
		print("GIVING UP IN NORMAL")
		
func _on_giveup_coverer_pressed():
	giveup_screen.visible = false


func _on_giveup_back_pressed():
	giveup_screen.visible = false


func _on_giveup_confirm_pressed():
	_on_replay_button_pressed()
	
#
#	game_over("YOU GAVE UP")
#	giveup_screen.visible = false




############
### TIPS ###
############


@onready var tips = $Tips

func _on_tips_button_pressed():
	tips.visible = true
	tips_shine.visible = false
	tips_seen = true
	

func _on_tips_close_pressed():
	tips.visible = false

var tips_current_page =1:
	set(value):
		tips_current_page = value
		update_tips_page()



var tips_max_page = 7
var tips_seen = false

@onready var tips_shine = $TradeScreen/DownBar/TipsButton/TipsShine

@onready var tips_text_page_minus_1 = $"Tips/TipsText/TipsTextPage-1"
@onready var tips_text_page_0 = $Tips/TipsText/TipsTextPage0
@onready var tips_text_page_1 = $Tips/TipsText/TipsTextPage1
@onready var tips_text_page_2 = $Tips/TipsText/TipsTextPage2
@onready var tips_text_page_3 = $Tips/TipsText/TipsTextPage3
@onready var tips_text_page_4 = $Tips/TipsText/TipsTextPage4
@onready var tips_text_page_5 = $Tips/TipsText/TipsTextPage5

@onready var tips_pages_text = $Tips/TipPage/TipsPagesText

func update_tips_page():
	tips_pages_text.text = str(tips_current_page) + "/" + str(tips_max_page)
	
	if tips_seen == true:
		tips_shine.visible = false
	else:
		tips_shine.visible = true
	
	tips_text_page_minus_1.visible = false
	tips_text_page_0.visible = false
	tips_text_page_1.visible = false
	tips_text_page_2.visible = false
	tips_text_page_3.visible = false
	tips_text_page_4.visible = false
	tips_text_page_5.visible = false
	
	if tips_current_page == 1:
		tips_text_page_minus_1.visible = true
	elif tips_current_page == 2:
		tips_text_page_0.visible = true
	elif tips_current_page == 3:
		tips_text_page_1.visible = true
	elif tips_current_page == 4:
		tips_text_page_2.visible = true
	elif tips_current_page == 5:
		tips_text_page_3.visible = true
	elif tips_current_page == 6:
		tips_text_page_4.visible = true
	elif tips_current_page == 7:
		tips_text_page_5.visible = true
		
		
		
func _on_tip_next_page_pressed():
	if tips_current_page >= tips_max_page:
		tips_current_page = tips_max_page
	else:
		tips_current_page += 1


func _on_tip_prev_page_pressed():
	if tips_current_page <= 1:
		tips_current_page = 1
	else:
		tips_current_page -= 1



###########################




#####################
### SECTOR CHANCE ###
#####################

var possible_sectors : Array[String]

func setup_sector_chance():
	if possible_sectors.size() == 0:
		for x in 10:
			possible_sectors.append("SMALLCAP")
		for x in 10:
			possible_sectors.append("LARGECAP")
		
		

##########################
### FORUM / PRICE EDIT ###
##########################

var fake_user_chance = 50


var loaded_forum : forum


func _on_forum_button_pressed():
	#load_forum()
	forum_holder.visible = true
	

	

@onready var forum_holder = $TradeScreen/ForumHolder

func load_forum():
	if loaded_forum == null:
		var new = load("res://forum/forum.tscn")
		loaded_forum = new.instantiate()
		loaded_forum.mainscreen = self
		
		forum_holder.add_child(loaded_forum)
		
		


var shitpost_rate = 0

#% chance for new post to spawn every day
var new_post_chance = 10

func create_new_post(change_percent, prediction_time_hr, sel_stock : stock):
	var current_stock : stock
	var current_stock_numb = 0
	

	if new_post_chance > randi_range(1,100):
		loaded_forum.gen_new_post(sel_stock, shitpost_rate, change_percent, prediction_time_hr)
		

#THIS IS A CHECKER FOR A SINGLE DAY
func price_change_checker(check_cutline = 3, days_checked_for_percent_change : float = 10):
	var current_stock : stock
	var current_stock_numb = 0
	
	for x in all_stocks.size():
		
		current_stock = all_stocks[current_stock_numb]
		
		var bars_until_day_end = ((day_end_hour*60) - ((today_hour * 60) + today_minute))/5
		
		#print("time left til day end is:" + str(bars_until_day_end*5))
		
		#if ((today_hour * 60) + today_minute) > (9.5*60) + (days_checked_for_percent_change *5):
			
		if current_stock.my_data.has(str(current_stock.day + bars_until_day_end)) == true:
			
			var loop = true
			var loopcheck : float = 1
			var is_postive_change = true
			var change_start_time : int
			
			#for y in bars_until_day_end:
			
			#LOOP UNTIL PRICE CHANGE IS CAUGHT.
			#THEN STOP CHECKING.
			#THIS WILL FORCE PREDICTIONS TO HAPPEN ON ONLY THE NEAREST PRICE CHANGES.	
			while loop == true:
				var gain = snapped(((current_stock.my_data[str(current_stock.day + (loopcheck))]["Close"] - current_stock.my_data[str(current_stock.day + (loopcheck - days_checked_for_percent_change))]["Close"])/current_stock.my_data[str(current_stock.day + (loopcheck - days_checked_for_percent_change))]["Close"]) * 100, 1)
				
				#IF TO MAKE SURE CHECK DOESN'T PASS TODAY
				if ((today_hour * 60) + today_minute) + (loopcheck*5) < day_end_hour*60 :
					
					#IF TO MAKE SURE ALL PAST PRICE CHANGES ARE NOT CAUGHT
					if (loopcheck - days_checked_for_percent_change)*5 >= 120 :
						if gain > check_cutline:
							create_new_post(gain, ceil(((loopcheck - days_checked_for_percent_change)*5)/60), current_stock)
							print("ceil" + str(ceil(((loopcheck - days_checked_for_percent_change)*5)/60)))
							print(str(current_stock.symbol) + " is expected to change " + str(gain) + "%, between " + str((loopcheck - days_checked_for_percent_change)*5) + "minutes later and " + str(loopcheck*5))
							loop = false
						elif gain < check_cutline * -1:
							create_new_post(gain, ceil(((loopcheck - days_checked_for_percent_change)*5)/60), current_stock)
							print("ceil" + str(ceil(((loopcheck - days_checked_for_percent_change)*5)/60)))
							print(str(current_stock.symbol) + " is expected to change " + str(gain) + "%, between " + str((loopcheck - days_checked_for_percent_change)*5) + "minutes later and " + str(loopcheck*5))
							loop = false
						#IF NO HEAVY PRICE CHANGE WAS CAUGHT FOR THE FOLLOWING TIME FRAME
						else:
							loopcheck += 1
					
					else:
						loopcheck += 1
					
				else:
					loop = false
				
		else:
			pass
			#delist is upcoming
		
		
		current_stock_numb += 1



@onready var news_holder = $TradeScreen/NewsHolder


var loaded_channel

func _on_news_button_pressed():
	if loaded_channel == null:
		var new = load("res://channel/my_channel.tscn")
		loaded_channel = new.instantiate()
		loaded_channel.mainscreen = self
		

		
		news_holder.add_child(loaded_channel)
	
	news_holder.visible = true



func _on_news_coverer_pressed():
	news_holder.visible = false

var modify_stock_price_cooldown = 0







func modify_stock_price(target_stock: stock, modify_multiplier: float, modify_dur: int, save_day_index = target_stock.day + 1):
	var file_name = "user://save" + str(SaveNum.save_number) + "/" + str(target_stock.rand_id) + ".save"
	
	if modify_stock_price_cooldown == 0 and FileAccess.file_exists(file_name) == true:
		var stocksavefile = FileAccess.open("user://save" + str(SaveNum.save_number) + "/" + str(target_stock.rand_id) + ".save", FileAccess.READ)
		
		var parsed_stock_data = JSON.parse_string(stocksavefile.get_as_text())
		
		stocksavefile.close()
		
		#new_stock.my_data = parsed_stock_data["stock_data_dic"]


		var targetfile = SaveStockData.new()
		targetfile.stock_data_dic = parsed_stock_data["stock_data_dic"]
		var target_data = targetfile.stock_data_dic
		var current_day = target_stock.day
		
		
		#var save_day_index = target_stock.day + 1
		var modifier_fixed = modify_multiplier
		var loop_count = modify_dur
		
		for x in modify_dur:
			if target_data[str(save_day_index)]["Close"] > target_data[str(save_day_index)]["Open"]:
				
				target_data[str(save_day_index)] = {
					"Close": target_data[str(save_day_index)]["Close"] * modifier_fixed,
					"Volume": target_data[str(save_day_index)]["Volume"] * modifier_fixed * randf_range(0.8, 2.0),
					"Open": target_data[str(save_day_index-1)]["Close"],
					"High": target_data[str(save_day_index)]["Close"] * modifier_fixed * randf_range(1.0, 1.07),
					"Low": target_data[str(save_day_index-1)]["Close"] * randf_range(0.93,1.0)
				}
			
			else:
				target_data[str(save_day_index)] = {
					"Close": target_data[str(save_day_index)]["Close"] * modifier_fixed,
					"Volume": target_data[str(save_day_index)]["Volume"] * modifier_fixed * randf_range(0.8, 2.0),
					"Open": target_data[str(save_day_index-1)]["Close"],
					"High": target_data[str(save_day_index-1)]["Close"] * modifier_fixed * randf_range(1.0, 1.07),
					"Low": target_data[str(save_day_index)]["Close"] * modifier_fixed * randf_range(0.93,1.0)
				}
			
			save_day_index += 1
			loop_count -= 1
			
			#modifier_fixed *= randf_range(0.8,1.2)
			
			var choice = randi_range(1,3)
			
			if loop_count <= 3:
				choice = randi_range(1,2)
			
			if choice == 1:
				#SLOWLY PULL MODIFIER_FIXED TOWARDS 1
				if modifier_fixed > 1:
					modifier_fixed -= (modifier_fixed - 1)/ randf_range(0.9,3)
				else:
					modifier_fixed += (1-modifier_fixed)/ randf_range(0.9,3)
			
			elif choice == 2:
				#OR KEEP MODIFIER FIXED AT AROUND THE SAME LEVEL
				modifier_fixed *= randf_range(0.95,1.05)
			
			elif choice == 3:
			#OR PUSH IT FURTHER
				if modifier_fixed > 1:
					modifier_fixed *= randf_range(1,modifier_fixed)
				else:
					modifier_fixed *= randf_range(modifier_fixed,1)
			
			
		
		target_data[str(save_day_index)] = {
			"Close": target_data[str(save_day_index+1)]["Open"],
			"Volume": target_data[str(save_day_index)]["Volume"],
			"Open": target_data[str(save_day_index-1)]["Close"],
			"High": target_data[str(save_day_index)]["High"],
			"Low": target_data[str(save_day_index)]["Low"]
			}
		
		
		targetfile.stock_data_dic = target_data.duplicate(true)
		
		#ResourceSaver.save(targetfile, file_name)	
		
		if DirAccess.dir_exists_absolute("user://save" + str(SaveNum.save_number)) == false:
			DirAccess.make_dir_absolute("user://save" + str(SaveNum.save_number))
		
		var save_file = FileAccess.open("user://save" + str(SaveNum.save_number) + "/" + str(target_stock.rand_id) + ".save", FileAccess.WRITE)
		
		var stocksavedata = {
			"stock_data_dic": targetfile.stock_data_dic,
			}
		
		var jsonstring = JSON.stringify(stocksavedata)
		
		
		save_file.store_line(jsonstring)
		print("MAINSCREEN ///Saving stock data with keys: ", stocksavedata["stock_data_dic"].keys())
		target_stock.my_data = targetfile.stock_data_dic
		
		save_file.close()
		
func add_stock_data(target_stock: stock, add_amont: int):
	var file_name = "user://save" + str(SaveNum.save_number) + "/" + str(target_stock.rand_id) + ".save"
	
	if modify_stock_price_cooldown == 0 and FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/" + str(target_stock.rand_id) + ".save") == true:
		
		var stocksavefile = FileAccess.open("user://save" + str(SaveNum.save_number) + "/" + str(target_stock.rand_id) + ".save", FileAccess.READ)
		
		var parsed_stock_data = JSON.parse_string(stocksavefile.get_as_text())
		stocksavefile.close()
		var targetfile = SaveStockData.new()
		
		targetfile.stock_data_dic = parsed_stock_data["stock_data_dic"]
		var target_data = targetfile.stock_data_dic
		
		var current_day = target_stock.day
		
				
		var save_day_index = target_data.size()
		
		var remaining_trend_date = randi_range(1,30)
		var trend_is_positive : bool
		if randi() % 2:
			trend_is_positive = true
		else:
			trend_is_positive = false
		
		var modifier: float = 1
		var volatility = randi_range(1,10)
		
		var remaining_loop = add_amont
		
		for x in add_amont:
			
			if trend_is_positive == true:
				if volatility < 10:
					modifier = randf_range(0.98,1.03)
				elif volatility == 10:
					modifier = randf_range(0.91,1.1)
			else:
				if volatility < 10:
					modifier = randf_range(0.97,1.02)
				elif volatility == 10:
					modifier = randf_range(0.90,1.09)
				
			target_data[str(save_day_index)] = {
				"Close": target_data[str(save_day_index-1)]["Close"] * modifier,
				"Volume": target_data[str(save_day_index-1)]["Volume"] * modifier,
				"Open": target_data[str(save_day_index-1)]["Close"] ,
				"High": target_data[str(save_day_index-1)]["High"] * modifier,
				"Low": target_data[str(save_day_index-1)]["Low"] * modifier
			}
			
			save_day_index += 1
			remaining_trend_date -= 1
			remaining_loop -= 1
			
			if randi() % 5:
				volatility = randi_range(1,10)
			
			if remaining_trend_date == 0:
				if trend_is_positive == true:
					trend_is_positive = false
				else:
					trend_is_positive = true
				
				remaining_trend_date = randi_range(1,30)
			
		
		
		
		targetfile.stock_data_dic = target_data.duplicate(true)
		
	
		if DirAccess.dir_exists_absolute("user://save" + str(SaveNum.save_number)) == false:
			DirAccess.make_dir_absolute("user://save" + str(SaveNum.save_number))
		
		var save_file = FileAccess.open("user://save" + str(SaveNum.save_number) + "/" + str(target_stock.rand_id) + ".save", FileAccess.WRITE)
		
		var stocksavedata = {
			"stock_data_dic": targetfile.stock_data_dic,
			}
		
		var jsonstring = JSON.stringify(stocksavedata)
		
		
		save_file.store_line(jsonstring)
		print("MAINSCREEN ADD STOCK DATA ///Saving stock data with keys: ", stocksavedata["stock_data_dic"].keys())
		target_stock.my_data = targetfile.stock_data_dic
		
		save_file.close()
		
var subscriber_count : int
var paid_subscriber_count : int
var my_reports : int
var next_report_penalty : int

var on_prediction = false
var prediction_stock : stock
var prediction_price : float

var myposts : Dictionary = {
	"0" : {
		"title" : "VIDEO TITLE",
		"thumbnail" : load("res://Graphics/UI/shop/shop8.png"),
		"views" : 93,
		"price" : 4999,
		"type" : "FAKE NEWS / PREDICTION / NEWS"
	},
}




###################
##### DAY END #####
###################
@onready var chart_panel = $TradeScreen/ChartPanel
@onready var lines = $TradeScreen/Lines


@onready var day_end_holder = $TradeScreen/DayEndHolder
var end_day_shop : dayend_shop

var daily_report #: dayend_report

signal new_day_started_complete

func on_day_start():
	temp_additional_perk_cost = 0
	phase_start_value = total_value
	#balance = start_balance
	remaining_sells = base_remaining_sells
	remaining_discards = base_remaining_discards
	cash_title.text = tr("AVAILABLE") # TRANSLATORS: 'AVAILABLE' HERE IS USED AS IS, $XXX 'AVAILABLE'
#	sell_queued_button.disabled = false
#	discard_queued_button.disabled = false
#	buy_queued_button.disabled = false
	
	if refresh_stock_count != refresh_stock_max:
		refresh_stock_count += 1
	
	if end_day_shop != null:
		end_day_shop.queue_free()
	
	chart_panel.visible = true
	lines.visible = true
	day_infos.visible = true
	stock_list.visible = true
	
	if enable_flash == true:
		ap.play("shop_trigger_off")
	else:
		ap.play("shop_trigger_off_noflash")
		
	var distort_tween = self.create_tween()
	distort_tween.tween_method(self.lowpass_bgm, 2000, 20500, 0.6)
	stop_button.button_pressed = true
	
	unplayable = false
	
	
	if shop_loaded == true:
		shop_loaded = false
		new_day_started_complete.emit()
	
	
	if today_rework_day == 1:
		save()


var game_just_started = true

@onready var draw_line = $TradeScreen/ChartPanel/DrawLine

var start_pool = true
@onready var mainmenu_button = $VictoryScreen/VictoryFrame/MainmenuButton
@onready var back_to_home_button = $TradeScreen/DownBar/BackToHomeButton

func _on_start_day_button_pressed():
	#mainmenu_button.disabled = true
	back_to_home_button.disabled = true
	hand_mode_norm = true
	
	trade_bgm.volume_db = 0
	bgm_in.volume_db = 0
	rand_bgm_1.volume_db  = 0
	rand_bgm_2.volume_db  = 0
	rand_bgm_3.volume_db  = 0
	rand_bgm_4.volume_db  = 0
	rand_bgm_5.volume_db  = 0
	rand_bgm_6.volume_db = 0
	rand_bgm_7.volume_db = 0
	rand_bgm_8.volume_db = 0
	rand_bgm_9.volume_db = 0
	rand_bgm_10.volume_db = 0
	
	
	
	if today_rework_day == 1 and tutorial_enabled == false and start_pool == true:
		alt_1001_start = false
		start_pool = false
		start_day_button.disabled = true
		alt_start_current_step += 1
		#ori_volume = AudioServer.get_bus_volume_db(1)
		#AudioServer.set_bus_volume_db(1, -80)
		#disable_ap = true
		shop_loaded = true
		start_day_button.disabled = true
		load_day_end_shop()
		disable_ap = false
		
		
		type_pool += ["7"]
		
	
	#ON NORMAL CIRCUMSTANCES
	elif OS.has_feature("DEMO") == false or (alt_data < end_alt_data and today_rework_day < (victory_day +1)):
		#start_day_button.visible = false
		start_button_contro.visible = false
		
		if shop_loaded == true or game_just_started == true:
			
			
			if today_rework_day == 1:
				opening_price = 100
			else:
				opening_price = current_price
			
				if (today_rework_day - 1)%5 == 0:
					week_start_price = current_price
			
			
			game_just_started = false
			#today_rework_day += 1
	#		today_hour = 9
	#		today_minute = 25
			
			reset_all_flags()
			
			new_day_signal.emit()
			
			
				
			if today_rework_day%5 == 0:
				friday_started.emit()
				print("***fri")
			elif (today_rework_day-1)%5 == 0:
				thursday_started.emit()
				print("***mon")
			elif (today_rework_day-2)%5 == 0:
				thursday_started.emit()
				print("***tue")
			elif (today_rework_day-3)%5 == 0:
				thursday_started.emit()
				print("***wed")
			elif (today_rework_day-4)%5 == 0:
				thursday_started.emit()
				print("***thu")
			
			
			
			for x in queued_skills.get_children():
				if x is MySkillButton:
					x.is_locked = false
					
			var skillbutton_count = 0
			for x in queued_skills.get_children():
				if x is MySkillButton:
					skillbutton_count += 1
			
			if skillbutton_count > skill_slot:
				for x in skillbutton_count - skill_slot:
					#if queued_skills.get_child(0) is MySkillButton:
					var tar
					
					tar = queued_skills.get_children().pick_random()
					
					while !(tar is MySkillButton):
						tar = queued_skills.get_children().pick_random()
					
					tar.free()
				
			starting_hand()
			
			
			
			
			last_used_skill = 9999999
			next_perk_cd -= 1
			
			if sell_enabled == 1:
				lev_stack = base_lev_stack
				share_stack = base_share_stack
				asset_modifier = 0
				
			remaining_tick = start_tick
			
			
				
			if tutorial_enabled == true and tuto_current_step == 6:
				tutorial.unhighlight_nodes()
				tuto_current_step += 1

			if tutorial_enabled == true and tuto_current_step == 23:
				#tutorial.visible = true
				tutorial.unhighlight_nodes()
				tuto_current_step += 1

			
			if tutorial_enabled == true and tuto_current_step == 32.1:
				tutorial.visible = true
				tutorial.unhighlight_nodes()
				tuto_current_step += 0.9
			
			
			await get_tree().create_timer(0.2).timeout
			
			if short_transition_queued == true:
				button_animation_player.play("trade_short_anim")
			
			
			if shop_loaded == false:
				buy_queued_button.disabled = true
				buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
				discard_queued_button.disabled = true
				skip_round_button.disabled = true
				short_queued_button.modulate = Color(0.5,0.5,0.5,1)
				short_queued_button.disabled = true
				
				skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
				stock_list.visible = true
				#draw_line.new_day_line()
				new_stock.add_bar(29, true)
				
				disable_all_skill()
			else:
				buy_queued_button.disabled = false
				buy_queued_button.modulate = Color(1, 1, 1, 1)
				discard_queued_button.disabled = false
				skip_round_button.disabled = false
				short_queued_button.modulate = Color(1,1,1,1)
				short_queued_button.disabled = false
				
				skip_round_button.modulate = Color(1, 1, 1, 1)
				
				hand_mode_norm = true
				move_mode_button.disabled = false
				remove_mode_button.disabled = false
				merge_mode_button.disabled = false
				
				draw_line.new_day_line()
				#today_rework_day += 1
				#alt_data += 0.1
				
	#	var bars_until_day_end = ((day_end_hour*60) - ((today_hour * 60) + today_minute))/5
	#	new_stock.check_data(bars_until_day_end)
			
		
		tick_text.text = "[right]" + str(remaining_tick) + " TICKS⧖  LEFT"
		play_button.button_pressed = true
		
		
		#tick_text.visible = true
		#play_stop.visible = true
		
	#	remaining_cards_button.disabled = false
	#	discard_cards_button.disabled = false
		#all_cards_button.visible = false
		
		selected_stock.gen_finished = true
		
		enable_all_skill()
		event_pickers_setup()
		on_day_start()
		save()
	
		button_controls.visible = true
		var logdesc = tr("MARKET OPEN. AWAITING ACTION.")
		format_new_log(logdesc)
	
	
	
	if share_stack == 0:
		day_start_grand_total = balance
	
	
	back_to_home_button.disabled = false
	#mainmenu_button.disabled = false
	
func _on_reroll_hand():
	if tuto_current_step == 37.1:
		tuto_current_step = 37.2
		tutorial.visible = true
		
	else:
		for x in queued_skills.get_children():
			if x is MySkillButton:
				x.conditional_arrow.visible = false
		
		#play_button.button_pressed = true
		trade_bgm.volume_db -= 5
		bgm_in.volume_db -= 5
		rand_bgm_1.volume_db -= 5
		rand_bgm_2.volume_db -= 5
		rand_bgm_3.volume_db -= 5
		rand_bgm_4.volume_db -= 5
		rand_bgm_5.volume_db -= 5
		rand_bgm_6.volume_db -= 5
		rand_bgm_7.volume_db -= 5
		rand_bgm_8.volume_db -= 5
		rand_bgm_9.volume_db -= 5
		rand_bgm_10.volume_db -= 5
		
		#today_weekday_numb += 1
		
		#THIS MAY BE EXECUTED ON DAY START/END EVENTS
		end_day_button.visible = false
	#	remaining_cards_button.disabled = true
	#	discard_cards_button.disabled = true
		
		var index = 0
		for x in queued_skills.get_children():
			if x.myindex != null:
				if ItemDic.has_method("on_day_end_" + str(x.myindex)) == true:
					var c = Callable(ItemDic, "on_day_end_" + str(x.myindex))
					c.call(self, x)
				
				if x.is_locked == false or x.remove_queued == true:
						
					remove_skill(x, false)
					await remove_skill_done
					index += 1
				
				

		#reroll_remaining_deck()
		
		
		day_ended()
		await get_tree().create_timer(1).timeout
		
	#	if today_weekday_numb == 1:
	#		pay_debt.visible = true
	#	else:
		
		#next_button.visible = true
		
		
		#start_day_button.visible = true
	
var shop_loaded = false

func _on_next_button_pressed():
	
	
	if (today_rework_day-1)%5 != 0 or daily_report.cur_page == 2:
		shop_loaded = true
		if tutorial_enabled == true and tuto_current_step == 17:
			
			await get_tree().create_timer(0.2).timeout
			
			tuto_current_step += 1
			tutorial.visible = true
			load_day_end_shop("212","2131","203","111","1103","1102","2002","2026","2049",null,null,null,null,null,9,3)
		
		elif tutorial_enabled == true and tuto_current_step == 32.1:
			
			await get_tree().create_timer(0.2).timeout
			tutorial.visible = false
			load_day_end_shop("212","2103","2102","1104","103","2104","2029","2011","2047",null,null,null,null,null,4,5)
			recursive_update_button_focus(self, 2)
			
		else:
			generic_button_audio.play()
			await get_tree().create_timer(0.1 * Engine.time_scale).timeout
			if (today_rework_day-1)%5 == 0:
				skill_sel_audio.play()
			load_day_end_shop()
			
	else:
		
		next_button.disabled = true
		next_button_shine.visible = false
		
		daily_report.inflation_display()
		
		
@onready var day_infos = $TradeScreen/TodayStatus/day_infos

func load_day_end_shop(index1 = null, index2 = null, index3 = null, index4 = null, index5 = null, index6 = null, indexp1 = null, indexp2 = null, indexp3 = null, indup1 = null, indup2 = null, indup3 = null, indexevent = null, pool_index1 = null, pool_index2 = null, indexpill1 = null, indexpill2 = null):
	next_button_control.visible = false
	#start_day_button.visible =true
	start_button_contro.visible = true
	chart_panel.visible = false
	lines.visible = false
	stock_list.visible = false
	day_infos.visible = false
#	trade_bgm.volume_db = -5
#	bgm_in.volume_db -= 5
#	rand_bgm_1.volume_db -= 5
#	rand_bgm_2.volume_db -= 5
#	rand_bgm_3.volume_db -= 5
#	rand_bgm_4.volume_db -= 5
#	rand_bgm_5.volume_db -= 5
#	rand_bgm_6.volume_db -= 5
#	rand_bgm_7.volume_db -= 5
	
	if daily_report != null:
		daily_report.queue_free()
	
	if disable_ap == false:
		if enable_flash == true:
			ap.play("shop_trigger_on")
		else:
			ap.play("shop_trigger_on_noflash")
	else:
		ap.play("intro_skip")
	if end_day_shop == null:
		var new = load("res://EndReports/day_end_shop.tscn")
		end_day_shop = new.instantiate()
		
		
		if index1 != null:
			end_day_shop.index1 = index1
		if index2 != null:
			end_day_shop.index2 = index2
		if index3 != null:
			end_day_shop.index3 = index3
		if index4 != null:
			end_day_shop.index4 = index4
		if index5 != null:
			end_day_shop.index5 = index5
		if index6 != null:
			end_day_shop.index6 = index6
		if indexp1 != null:
			end_day_shop.indexp1 = indexp1
		if indexp2 != null:
			end_day_shop.indexp2 = indexp2
		if indexp3 != null:
			end_day_shop.indexp3 = indexp3
		if indexevent != null:
			end_day_shop.indexevent = indexevent
		if pool_index1 != null:
			end_day_shop.pool_index1 = pool_index1
		if pool_index2 != null:
			end_day_shop.pool_index2 = pool_index2
		if indexpill1 != null:
			end_day_shop.indexpill1 = indexpill1
		if indexpill2 != null:
			end_day_shop.indexpill2 = indexpill2
			
		end_day_shop.mainscreen = self

		day_end_holder.add_child(end_day_shop)
	
	
	if disable_ap == false:
		if enable_flash == true:
			ap.play("shop_trigger_on")
		else:
			ap.play("shop_trigger_on_noflash")
	else:
		ap.play("intro_skip")
	
	await get_tree().create_timer(1).timeout
	
	#start_day_button.visible = true
	start_button_contro.visible = true
	
	next_button_control.visible = false
	chart_panel.visible = false
	lines.visible = false
	day_infos.visible = false
	stock_list.visible = false
#	trade_bgm.volume_db = -5
#	bgm_in.volume_db -= 5
#	rand_bgm_1.volume_db -= 5
#	rand_bgm_2.volume_db -= 5
#	rand_bgm_3.volume_db -= 5
#	rand_bgm_4.volume_db -= 5
#	rand_bgm_5.volume_db -= 5
#	rand_bgm_6.volume_db -= 5
#	rand_bgm_7.volume_db -= 5
	
	save()


func day_ended():
	#show_message("NEW DAY", "INSERT NEW DAY SCENE HERE.", "TEST")
	unplayable = true


	if daily_report == null:
		
		var newx = load("res://EndReports/daily_report.tscn")
		daily_report = newx.instantiate()
		
		daily_report.mainscreen = self
		
		day_end_holder.add_child(daily_report)
		
#		var new = load("res://EndReports/day_end_shop.tscn")
#		end_day_shop = new.instantiate()
#
#		end_day_shop.mainscreen = self
#
#		day_end_holder.add_child(end_day_shop)
		
		chart_panel.visible = false
		lines.visible = false
		day_infos.visible = false
		stock_list.visible = false
		
		if enable_flash == true:
			ap.play("shop_trigger_on")
		else:
			ap.play("shop_trigger_on_noflash")
		
		var distort_tween = self.create_tween()
		distort_tween.tween_method(self.lowpass_bgm, 20500, 2000, 0.6)
		
		var diff : float = ((current_price - opening_price) / opening_price) * 100
		diff = snappedf(diff, 0.1)
		
		price_var_text.text = "[right]$" + str(current_price)
		
		price_var_text.text = loc_numbers(price_var_text.text)
		price_var_text.text = loc_currency(price_var_text.text)
		
		if diff > 0 and diff < 999999999:
			price_var_text.text += " [color=green](+" + str(diff) + "%)"
		elif diff < 0:
			price_var_text.text += " [color=red](" + str(diff) + "%)"
		
		if current_price >= pow(10, 305):
			price_var_text.text = "[right]$" + str(INF)
		
		adjust_font_size(price_var_text, 25, 12, 9)
		
		price_var_frame.bounce()
		
	#day_start()
	


func week_ended():
	#show_message("WEEK ENDED", "INSERT WEEK END EVENT HERE.", "TEST")
	
	unplayable = true
	
	#on_day_end()
	
	#week_start()
	
func week_start():
	pass



############
### DEBT ###
############


@onready var debt_screen = $TradeScreen/DebtScreen
@onready var debt_desc = $TradeScreen/DebtScreen/DebtDesc


var debt_just_paid = false

func _on_pay_debt_pressed():
	debt_screen.visible = true
#
	if balance >= week_due_debt:
#		balance -= week_due_debt
#		debt_just_paid = true
#		debt_proceed.visible = false
#		debt_cancel.visible = false
#		debt_proceed_center.visible = true
#		pay_debt.visible = false
#
#		newday_animation.play("ScreenShake_Green")
		
		
		debt_proceed.visible = true
		debt_cancel.visible = true
		debt_proceed_center.visible = false
		
		debt_desc.text = "[center]YOUR WEEKLY BILL OF $" + str(format_number_big(week_due_debt)) + " IS DUE FOR PAYMENT.\n\n PAY NOW?"

	
	
	else:
		#debt_desc.text = "[center]YOUR BALANCE IS LOWER THAN THE OUTSTANDING BILL.\n DO YOU WISH TO GIVE UP?"
		debt_proceed.visible = true
		debt_cancel.visible = true
		debt_proceed_center.visible = false

	
	#pay_debt.visible = false
	


@onready var due_amount_label = $TradeScreen/TradeAsset/targetText/Control/due_amount_label

func count_debt(target_numb):
	due_amount_label.text = "[color=red]$" + str(format_number_big(snappedf(week_due_debt, 10)))

	due_amount_label.text = loc_currency(due_amount_label.text)
	
	due_amount_label.shake()

var early_week_debt_mult: float = 1.0
var week_debt_mult: float = 1.0
var week_due_debt = 1400:
	set(value):
		
		var balance_tween = self.create_tween()
		balance_tween.tween_method(self.count_debt, snapped(week_due_debt, 0.1), snapped(value, 0.01), 0.5)
		
		
		
		week_due_debt = value
		
		if week_due_debt == NAN:
			week_due_debt = INF
		
		
		
@onready var debt_proceed_center = $TradeScreen/DebtScreen/DebtProceedCenter

@onready var debt_proceed = $TradeScreen/DebtScreen/DebtProceed
@onready var debt_cancel = $TradeScreen/DebtScreen/DebtCancel

func _on_debt_proceed_pressed():
#	today_weekday_numb += 1
#	today_hour = 9
#	today_minute = 25
	
	#THIS MAY BE EXECUTED ON DAY START/END EVENTS

	debt_screen.visible = false
	
	if week_due_debt <= balance and debt_just_paid == false:
		balance -= week_due_debt
		debt_just_paid = true
		debt_proceed.visible = false
		debt_cancel.visible = false
		debt_proceed_center.visible = true
		pay_debt.visible = false
		
		newday_animation.play("ScreenShake_Green")
		
		debt_screen.visible = true
		
		if today_week < 8:
			week_due_debt *= (today_week+1) * today_week
			debt_desc.text = "[center]BILL " + str(today_week) + "/8 SUCCESSFULLY PAID.\n\nYOUR BILL DUE NEXT WEEK IS: $" + str(format_number_big(week_due_debt))
		else:
			week_due_debt *= today_week * today_week * (today_week/2)
			debt_desc.text = "[center]BILL " + str(today_week) + "/8 SUCCESSFULLY PAID.\n\nCONGRATULATIONS, YOU HAVE PAID YOUR FINAL BILL."

	
	elif debt_just_paid == true:
		debt_just_paid = false
		
		chart_panel.visible = false
		lines.visible = false
		day_infos.visible = false
		stock_list.visible = false
		
		if today_week != 8:
			if daily_report != null:
				daily_report.queue_free()
			
			if enable_flash == true:
				ap.play("shop_trigger_on")
			else:
				ap.play("shop_trigger_on_noflash")
			if end_day_shop == null:
				var new = load("res://EndReports/day_end_shop.tscn")
				end_day_shop = new.instantiate()

				end_day_shop.mainscreen = self

				day_end_holder.add_child(end_day_shop)
			
			if enable_flash == true:
				ap.play("shop_trigger_on")
			else:
				ap.play("shop_trigger_on_noflash")
			
			
			today_weekday_numb += 1
			today_hour = 9
			today_minute = 25
			
			await get_tree().create_timer(1).timeout
			
			#start_day_button.visible = true
			start_button_contro.visible = true
			
		else:
			victory("`THE MANIPULATOR'")
			if daily_report != null:
				daily_report.queue_free()
			
			if enable_flash == true:
				ap.play("shop_trigger_on")
			else:
				ap.play("shop_trigger_on_noflash")
			if end_day_shop == null:
				var new = load("res://EndReports/day_end_shop.tscn")
				end_day_shop = new.instantiate()

				end_day_shop.mainscreen = self

				day_end_holder.add_child(end_day_shop)
			
			if enable_flash == true:
				ap.play("shop_trigger_on")
			else:
				ap.play("shop_trigger_on_noflash")
			
			today_weekday_numb += 1
			today_hour = 9
			today_minute = 25
			
			await get_tree().create_timer(1).timeout
			
			#start_day_button.visible = true
			start_button_contro.visible = true
			
	else:
		game_over("FAILED TO PAY BILL ON WEEK" + str(today_week))
	

func _on_debt_cancel_pressed():
	debt_screen.visible = false



#############
### ITEMS ###
#############
@onready var inven_info_holder = $TradeScreen/InvenInfoHolder

var myitems_id : Array:
	set(value):
		myitems_id = value
		if inven_node != null:
			inven_node.refresh_inventory()

var inven_node :
	set(value):
		inven_node = value
		if value != null:
			inven_node.refresh_inventory()


var shop_price_mult : float = 1.0
var sell_price_mult : float = 1.0

####################
##### MY SKILL #####
####################

var all_skill_buttons : Array[MySkillButton]:
	set(value):
		all_skill_buttons = value

var queued_skill_buttons : Array[MySkillButton]

var all_skill_indexes : Array

var all_passive_buttons : Array[MyPassiveButton]:
	set(value):
		all_passive_buttons = value
		passive_module_count.text = "[right]ADVISOR SLOTS:  " + str(all_passive_buttons.size()) + "/" + str(passive_slot)

var all_passive_indexes : Array:
	set(value):
		all_passive_indexes = value
		passive_count_text.text = tr("SLOTS: ") + str(all_passive_indexes.size()) + "/" + str(passive_slot)


var prev_event_index : Array[int] = [10000]


@onready var my_skill_0 = $TradeScreen/MySkills/MySkill0
@onready var queued_skills = $TradeScreen/MySkills/AllSkillsBox/QueuedSkills

@onready var my_skills = $TradeScreen/MySkills

@onready var active_my_skills = $TradeScreen/MySkills/AllSkillsBox/ActiveMySkills

@onready var my_skill_1 = $TradeScreen/MySkills/AllSkillsBox/QueuedSkills/MySkill1
@onready var my_skill_2 = $TradeScreen/MySkills/AllSkillsBox/QueuedSkills/MySkill2
@onready var my_skill_3 = $TradeScreen/MySkills/AllSkillsBox/QueuedSkills/MySkill3
@onready var my_skill_4 = $TradeScreen/MySkills/AllSkillsBox/QueuedSkills/MySkill4
@onready var my_skill_5 = $TradeScreen/MySkills/AllSkillsBox/QueuedSkills/MySkill5
@onready var my_skill_6 = $TradeScreen/MySkills/AllSkillsBox/QueuedSkills/MySkill6
@onready var my_skill_7 = $TradeScreen/MySkills/AllSkillsBox/QueuedSkills/MySkill7
@onready var my_skill_8 = $TradeScreen/MySkills/AllSkillsBox/QueuedSkills/MySkill8


@onready var active_module_count = $TradeScreen/MySkills/ActiveModuleCount

#@onready var passive_my_skills = $TradeScreen/MySkills/PassiveMySkills

@onready var passive_module_count = $TradeScreen/MySkills/PassiveModuleCount


var skill_slot = 10:
	set(value):
		
		if value <= 2:
			value = 2
		
		var repeatcount = value - skill_slot
		
#		var skillbutton_count = 0
#		for x in queued_skills.get_children():
#			if x is MySkillButton:
#				skillbutton_count += 1
#
#		repeatcount = value - skillbutton_count
		
		skill_slot = value
		#var target: MySkillButton = get("my_skill_" + str(skill_slot))
		#if target == null:
		if repeatcount > 0:
			for dd in repeatcount:
				var x = load("res://MySkills/my_skill_0.tscn")
				#x = queued_skills.get_child(0)
				var target = x.instantiate()
				
				queued_skills.add_child(target)
				queued_skills.move_child(target, queued_skills.get_child_count())
				
				if queued_skills.get_child(0).myindex != null and shop_loaded == false:
					add_new_skill_button("NULL", false)
					queued_tick += 1
			
				target.setup_button()
				target.name = "my_skill_" + str(skill_slot)
				queued_skills.add_theme_constant_override("separation", 1)
				#print(active_my_skills.size.x)
				
				var seperation = 1
				
				queued_skills.add_theme_constant_override("separation", seperation)
				
				if queued_skills.size.x < 809:
					while queued_skills.size.x < 809 or skill_slot == 1:
						#print("updating seperation")
						queued_skills.add_theme_constant_override("separation", seperation)
						seperation += 1
						queued_skills.size.x = 0
				
				elif queued_skills.size.x > 810 or skill_slot == 1:
					while queued_skills.size.x > 810:
						#print("updating seperation")
						queued_skills.add_theme_constant_override("separation", seperation)
						seperation -= 1
						queued_skills.size.x = 809
						
#					if skill_slot >= 10:
#						var seperation = 1
#
#					while queued_skills.size.x > 810:
#						#print("updating seperation")
#						queued_skills.add_theme_constant_override("separation", seperation)
#						seperation -= 1
#						queued_skills.size.x = 809
			
			
			
			
		elif repeatcount < 0:
			
			
			for x in range(0, abs(repeatcount)):
				var target = queued_skills.get_child(queued_skills.get_child_count()-(x+1))
				
				while target is MySkillButton == false:
					target = queued_skills.get_children().pick_random()
				
				if target.myindex != null:
					current_hand.erase(target.mydictkey)
					all_skill_indexes.erase(target.myindex)
					all_skill_buttons.erase(target)
					
					new_tags = target.tags.duplicate(true)
					
					if target.remove_queued == false:
						current_trash_deck[target.mydictkey] = {"index": target.myindex,"stack": target.stack, "tags": new_tags, "level": target.level}
					
				
				if target != null:
					target.free()
			
			#if skill_slot < 10:
			var seperation = 1
			queued_skills.size.x = 0
			queued_skills.add_theme_constant_override("separation", seperation)
			
			if queued_skills.size.x < 809:
				while queued_skills.size.x < 809 or skill_slot == 1:
					#print("updating seperation")
					queued_skills.add_theme_constant_override("separation", seperation)
					seperation += 1
					queued_skills.size.x = 0
			
			elif queued_skills.size.x > 810 or skill_slot == 1:
				while queued_skills.size.x > 810:
					#print("updating seperation")
					queued_skills.add_theme_constant_override("separation", seperation)
					seperation -= 1
					queued_skills.size.x = 809
	
		#active_module_count.text = "[right]MODULES:  " + str(all_skill_buttons.size() - 1) + "/" + str(skill_slot)

@onready var passive_my_skills = $TradeScreen/TodayStatus/PassiveMySkills

var passive_slot = 999:
	set(value):
		var repeatcount = value - passive_slot
		passive_slot = value
		var target: MyPassiveButton = get("my_passive_" + str(passive_slot))
		if target == null:
			for dd in repeatcount:
				var x = load("res://MySkills/my_passive_0.tscn")
				target = x.instantiate()
				passive_my_skills.add_child(target)
				passive_my_skills.move_child(target, passive_my_skills.get_child_count())
				target.name = "my_passive_" + str(passive_slot)
				passive_my_skills.add_theme_constant_override("separation", 0)
				#print(passive_my_skills.size.x)
				
				var seperation = 4
				
				while passive_my_skills.size.x > 401:
					#("updating seperation")
					passive_my_skills.add_theme_constant_override("separation", seperation)
					seperation -= 1
					passive_my_skills.size.x = 400
		
		else:
			var seperation = 4
			passive_my_skills.size.x = 0
			
			while passive_my_skills.size.x < 390:
				#print("updating seperation too small")
				passive_my_skills.add_theme_constant_override("separation", seperation)
				seperation += 1
				#passive_my_skills.size.x = 400

		
		#passive_my_skills.pivot_offset.x = passive_my_skills.size.x
		#passive_my_skills.pivot_offset.y = passive_my_skills.size.y
		
		#passive_module_count.text = "[right]MODULES:  " + str(all_passive_buttons.size()) + "/" + str(passive_slot)



var character_skill_id : int = 11
var char_skill : MySkillButton

func add_character_skill_button():
	
#	if index == 0:
#		target = my_skill_0
#	else:
#		target = active_my_skills.get_child(index-1)
	
	if my_skill_0.myindex == null:
		char_skill = my_skill_0


		if char_skill != null:
			char_skill.myindex = character_skill_id
			all_skill_buttons += [char_skill]
			all_skill_indexes += [character_skill_id]
			char_skill.mainscreen = self
			char_skill.setup_button()
			
		else:
			print("NO NEW SKILL BUTTON TARGET")


func reroll_hand(how_many = queued_skills.get_child_count(), target_replace = 0):
	var index = 0
	
	remove_skill(queued_skills.get_child(target_replace), true)
	await get_tree().create_timer(0.25).timeout
	
	
	for x in how_many:
		remove_skill(queued_skills.get_child(0), true)
		await get_tree().create_timer(0.25).timeout
		index += 1

signal drawn_command

var monkey_add = 0
var monkey_mult = 1

func add_new_skill_button(dict_key: String, emit_draw_signal = true):
	var n = 0
	var target: MySkillButton
	
	for x in queued_skills.get_child_count():
		if queued_skills.get_child(n) is MySkillButton:
			if queued_skills.get_child(n).myindex == null:
				if target == null:
					target = queued_skills.get_child(n)
		
		n += 1

	
	if target != null and current_remaining_deck.has(dict_key):
		if emit_draw_signal == true:
			drawn_command.emit()
		target.mydictkey = dict_key
		target.myindex = current_remaining_deck[dict_key]["index"]
		print(target.myindex, " #TAGS1:", target.tags)
		target.tags = current_remaining_deck[dict_key]["tags"]
		print(target.myindex, " #TAGS2:", target.tags)
		
		target.stack = current_remaining_deck[dict_key]["stack"]
		target.level = current_remaining_deck[dict_key]["level"]
		if full_deck[dict_key]["tags"].has("last_trigger_day"):
			target.last_trigger_day = full_deck[dict_key]["tags"]["last_trigger_day"]
		
		all_skill_indexes += [current_remaining_deck[dict_key]["index"]]
		all_skill_buttons += [target]
		
		
		#ADD TYPED MODIFIERS
		
		
		target.mainscreen = self
		target.setup_button()
		target.remaining_repeat_count = target.level
		target.remaining_repeat_count += base_skill_repeat_count
		
		if target.id.has(8) == true:
			target.price_modifier_mult *= monkey_mult
			print("MONKEY MULTED")
			
		var new_tagss = target.tags.duplicate(true)
		current_hand[target.mydictkey] = {"index": target.myindex,"stack": target.stack, "tags": new_tagss, "level": target.level}
		
		current_remaining_deck.erase(dict_key)
	
	#PLACEHOLDER IF INSUFFICIENT CARD COUNT
	elif target != null and dict_key == "NULL":
		if emit_draw_signal == true:
			drawn_command.emit()
			
		target.mydictkey = str(randi_range(-100000,0))
		
		target.tags = {}
		target.myindex = 1000
		target.stack = 0
		target.level = 0
		
		all_skill_indexes += ["NULL"]
		all_skill_buttons += [target]
		
		target.mainscreen = self
		target.setup_button()
		var new_tagss = target.tags.duplicate(true)
		
		current_hand[target.mydictkey] = {"index": target.myindex,"stack": 0, "tags": new_tagss, "level": 0}
		
		if full_deck.has(target.mydictkey) == false:
			full_deck[str(target.mydictkey)] = {
				"index": target.myindex,
				"stack": target.stack,
				"tags": target.tags,
				"level": target.level
			}
	
	else:
		print("NO NEW SKILL BUTTON TARGET")
		
	
	enable_all_skill()
	event_pickers_setup()
	
func add_queued_skill(target: MySkillButton):
	target.reparent(queued_skills)
	target.myparent = queued_skills
	target.is_queued = true

func remove_queued_skill(target: MySkillButton):
	target.reparent(queued_skills)
	target.myparent = queued_skills
	target.is_queued = false
	
@onready var passive_count_text = $TradeScreen/TodayStatus/PassiveCountText

func add_new_passive_button(skill_index, temp_disabled = false):
	if int(skill_index) >= 10000 and int(skill_index) < 20000:
		add_new_weekly_passive_button(skill_index, temp_disabled)
	else:
		
		var is_dup = false
		var dup_target :MyPassiveButton
		
		for passives in all_passive_buttons:
			if passives.myindex == int(skill_index):
				is_dup = true
				dup_target = passives
		
		
		if is_dup == false:
			
			var index = all_passive_buttons.size()
			var target: MyPassiveButton
			
		#	if index == 0:
		#		target = my_skill_0
		#	else:
		#		target = active_my_skills.get_child(index-1)
			var total_size = 0
			
			for x in all_passive_buttons:
				if x.myindex < 10000 or x.myindex > 19999:
					total_size += 1
			
			if total_size >= passive_my_skills.get_child_count():
				for dd in 5:
					var x = load("res://MySkills/my_passive_0.tscn")
					var new = x.instantiate()
					passive_my_skills.add_child(new)
					passive_my_skills.move_child(new, passive_my_skills.get_child_count())
					passive_my_skills.add_theme_constant_override("v_separation", 0)
					
					passive_my_skills.position.x = -7
					passive_my_skills.position.y = -5
					
					var seperation = 0
						
					while passive_my_skills.size.y > 81:
						#("updating seperation")
						passive_my_skills.add_theme_constant_override("v_separation", seperation)
						seperation -= 1
						passive_my_skills.size.y = 80
						
			
			for x in all_passive_buttons.size():
				if all_passive_buttons[x].myindex != null:
					if all_passive_buttons[x].myindex > int(10000) and all_passive_buttons[x].myindex < int(20000):
						index -= 1
			
			target = passive_my_skills.get_child(index)
			
			#print(target)
			
			if target != null:
				target.visible = true
				if temp_disabled == true:
					target.temp_disabled = true
					
				target.myindex = skill_index
				

					
				all_passive_indexes += [int(skill_index)]
				all_passive_buttons += [target]
				target.setup_button()
				target.mainscreen = self
				
				target.perk_count += 1
				
				
				#target.connect_signal()
				
				
				if int(skill_index) >= 10000 and int(skill_index) < 20000:
					passive_my_skills.move_child(target, 0)
				
			else:
				print("NO NEW PASSIVE BUTTON TARGET")
			
		else:
			dup_target.perk_count += 1
			
		

@onready var weekly_passive_button = $TradeScreen/TodayStatus/WeeklyPassive/WeeklyPassiveButton

@onready var rework_calendar = $TradeScreen/ReworkCalendar


func add_new_weekly_passive_button(skill_index, temp_disabled = false):
	var index = all_passive_buttons.size()
	var target: MyPassiveButton = weekly_passive_button


	rework_calendar.position = Vector2(917,78)
	calendar_frame.size.x = 284
	weekly_passive.visible = true
	
	#print(target)
	
	if target != null:
		target.visible = true
		if temp_disabled == true:
			target.temp_disabled = true
			
		target.myindex = skill_index
		

			
		all_passive_indexes += [int(skill_index)]
		all_passive_buttons += [target]
		target.setup_button()
		target.mainscreen = self
		
		
		
		target.connect_signal()
		
	
	else:
		print("NO NEW PASSIVE BUTTON TARGET")

@onready var dummy_texture = $TradeScreen/MySkills/DummyTexture

var new_tags

signal remove_skill_done

var base_skill_repeat_count = 0


func remove_skill(target: MySkillButton, draw_new = true):
	var is_last = false
	if queued_skills.get_child_count() == target.get_index() + 1:
		is_last = true
	
	disable_all_skill()
	
	if draw_new == true and target.id.has(11):
		ideology_discarded.emit()
	
	if target.remaining_trigger_time > 0:
		target.remaining_trigger_time = 1
		target.update_cooldown()
	
	if draw_new == true and target.remove_queued == false:
		if ItemDic.has_method("on_discard_" + str(target.myindex)) == true:
			if target.temp_stack != 1:
				target.temp_stack = 1
				var c = Callable(ItemDic, "on_discard_" + str(target.myindex))
				c.call(self, target)
	
	
		
		
	current_hand.erase(target.mydictkey)
	all_skill_indexes.erase(target.myindex)
	all_skill_buttons.erase(target)
	
	new_tags = target.tags.duplicate(true)
	
	if target.remove_queued == false:
		current_trash_deck[target.mydictkey] = {"index": target.myindex,"stack": target.stack, "tags": new_tags, "level": target.level}
	
	delete_next_skill = false
	dup_next_skill = false
	
	####-----------------
	target.already_drawn = false
	target.is_locked = false
	target.mydictkey = null
	target.brand = []
	target.price_modifier_mult = 1
	target.price_modifier_add = 0
	target.starting_repeat_count = base_skill_repeat_count
	target.remaining_repeat_count = 0#target.starting_repeat_count
	target.stack = 0
	target.temp_stack = 0
	target.effect_already_triggered = false
	target.level = 0
	target.temp_level = 0
	target.myindex = null
	target.mycolor = "NULL"
	target.skill_thumbnail.texture = null
	target.cooldown_progress_bar.visible = false
	target.skill_shine.visible = false
	target.cooldown_progress_bar.value = 2
	target.use_button.disabled = false
	target.id = []
	target.remove_queued = false
	target.is_eternal = false
	target.deactivate = false
	target.long_deactivate = false
	target.immovable = false
	target.has_triggered_for = 0
	target.skill_tooltip.visible = false
	
	#target.tags.clear()
	####-----------------
	
	
	#TRIGGER ONE LAST TIME FOR TRIGGER ITEMS TO REMOVE THE CURRENT ONGOING EFFECT.
	
	var dummy = dummy_texture.duplicate()
	queued_skills.add_child(dummy)
	queued_skills.move_child(dummy, target.get_index())
	target.visible = false
	
	var sizetween = self.create_tween()
	sizetween.tween_property(dummy, "custom_minimum_size:x", 0, 0.1)
	await get_tree().create_timer(0.1).timeout
	
	queued_skills.move_child(target, queued_skills.get_child_count() - 1)
	dummy.queue_free()
	await get_tree().create_timer(0.1).timeout
	

	target.visible = true
	
	#active_module_count.text = "[right]MODULES:  " + str(all_skill_buttons.size() - 1) + "/" + str(skill_slot)
	
	remove_skill_done.emit()
	
	
	
	if draw_new == true:
		
		skill_used_2()
		event_pickers_setup()
	
	enable_all_skill()
	
	if is_last == true:
		target.grab_focus()
	
	for x in queued_skills.get_children():
		if x is MySkillButton:
			x.setup_focuses()
			
	
	
@onready var calendar_frame = $TradeScreen/ReworkCalendar/Control2/CalendarFrame
@onready var weekly_passive = $TradeScreen/TodayStatus/WeeklyPassive
	
func remove_passive(target: MyPassiveButton):
	
	if target.myindex > 10000 and target.myindex < 20000:
		rework_calendar.position = Vector2(980,78)
		calendar_frame.size.x = 226
		target.visible = false
		weekly_passive.visible = false
		
	else:
		passive_my_skills.move_child(target, passive_my_skills.get_child_count() - 1)
		
	all_passive_indexes.erase(int(target.myindex))
	
	target.disconnect_signal()
	
	target.myindex = null
	target.skill_thumbnail.texture = load("res://Graphics/UI/remakeperkicons/emptyperk.png")
	#target.cooldown_progress_bar.visible = false
	target.skill_shine.visible = false
	target.triggerable = false
	#target.cooldown_progress_bar.value = 2
	
	#TRIGGER ONE LAST TIME FOR TRIGGER ITEMS TO REMOVE THE CURRENT ONGOING EFFECT.
	
	
	all_passive_buttons.erase(target)
	
	
	
	#target.queue_free()
	
	passive_module_count.text = "[right]ADVISOR SLOTS:  " + str(all_passive_buttons.size()) + "/" + str(passive_slot)
	
	#weekly_passive.visible = false

	
func update_skill_button_cooldown():
	var index = 0
	var current_button : MySkillButton
	
	for x in all_skill_buttons.size():
		current_button = all_skill_buttons[index]
		
		current_button.update_cooldown()
		
		index += 1


var full_deck : Dictionary = {
	
	"1": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"2": {
		"index": 101,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"3": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"4": {
		"index": 102,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"5": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"6": {
		"index": 103,
		"stack": 0,
		"tags": {},
		"level": 0
	},

	"11": {
		"index": 111,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"12": {
		"index": 111,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"13": {
		"index": 112,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"14": {
		"index": 112,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"15": {
		"index": 113,
		"stack": 0,
		"tags": {},
		"level": 0
	},
	"16": {
		"index": 113,
		"stack": 0,
		"tags": {},
		"level": 0
	},

	}:
	set(value):
		full_deck = value
		
		
		
		print("LOG: FULL DECK IS, ",full_deck)
		
		
var current_remaining_deck : Dictionary
var current_trash_deck : Dictionary
var current_hand : Dictionary
@onready var asset_vars = $TradeScreen/Control/AssetVars

func starting_hand():
#	current_remaining_deck.clear()
#	current_remaining_deck.merge(full_deck)

	if current_remaining_deck.keys().size() == 0:
		current_trash_deck.clear()
		current_remaining_deck.merge(full_deck)
	
	if tutorial_enabled == true and tuto_current_step == 6:
		var tuto_hand = ["1","3","11","12","5","2","13","6","4","14"]
		var n = 0
		for x in skill_slot:
			
			if current_remaining_deck.size() > 0:
				var target = tuto_hand[n]
				add_new_skill_button(str(target), false)
			
			n += 1
			
	elif tutorial_enabled == true and tuto_current_step == 23:
		current_trash_deck.clear()
		current_remaining_deck.clear()
		current_remaining_deck.merge(full_deck)
		
		var tuto_hand = ["2","6","3","1","5","11","13","4",tuto_posi_dictkey,tuto_nega_dictkey]
		var n = 0
		for x in skill_slot:
			
			if current_remaining_deck.size() > 0:
				var target = tuto_hand[n]
				add_new_skill_button(str(target), false)
			
			n += 1
	
	elif tutorial_enabled == true and tuto_current_step == 32.1:
		current_trash_deck.clear()
		current_remaining_deck.clear()
		current_remaining_deck.merge(full_deck)
		
		var tuto_hand = []
		
		var lpbreaker = 0
		
		while tuto_hand.size() <5 and lpbreaker < 1000:
			var new = full_deck.keys().pick_random()
			var index = full_deck[new]["index"]
			
			if ItemDic.check_skill_color(self, str(index)) == "RED":
				if tuto_hand.has(new) == false:
					tuto_hand += [new]
			
			lpbreaker += 1
		
		lpbreaker =0
		
		while tuto_hand.size() == 5 and lpbreaker < 1000:
			var new = full_deck.keys().pick_random()
			var index = full_deck[new]["index"]
			
			if ItemDic.check_skill_color(self, str(index)) == "GREEN":
				if tuto_hand.has(new) == false:
					tuto_hand += [new]
			
			lpbreaker += 1
		lpbreaker = 0
			
		while tuto_hand.size() == 6 and lpbreaker < 1000:
			var new = full_deck.keys().pick_random()
			var index = full_deck[new]["index"]
			
			if ItemDic.check_skill_color(self, str(index)) == "RED":
				if tuto_hand.has(new) == false:
					tuto_hand += [new]
			lpbreaker += 1
		lpbreaker = 0
		
		while tuto_hand.size() == 7 and lpbreaker < 1000:
			var new = full_deck.keys().pick_random()
			var index = full_deck[new]["index"]
			
			if ItemDic.check_skill_color(self, str(index)) == "RED":
				if tuto_hand.has(new) == false:
					tuto_hand += [new]
			lpbreaker += 1
		lpbreaker = 0
		
		while tuto_hand.size() < 10 and lpbreaker < 1000:
			var new = full_deck.keys().pick_random()
			var index = full_deck[new]["index"]
			
			if ItemDic.check_skill_color(self, str(index)) == "GREEN":
				if tuto_hand.has(new) == false:
					tuto_hand += [new]
			
			lpbreaker += 1
		lpbreaker = 1000
				
		while tuto_hand.size() <10:
			var new = full_deck.keys().pick_random()
			if tuto_hand.has(new) == false:
				tuto_hand += [new]
					
#		if full_deck.keys().has("11"):
#			tuto_hand += ["11"]
#		if full_deck.keys().has("13"):
#			tuto_hand += ["13"]
#		if full_deck.keys().has("15"):
#			tuto_hand += ["15"]
#		if full_deck.keys().has(tuto_nega_dictkey):
#			tuto_hand += [tuto_nega_dictkey]
#		if full_deck.keys().has("16"):
#			tuto_hand += ["16"]
#
#		if tuto_hand.size() != 5:
#			if full_deck.keys().has("12"):
#				tuto_hand += ["12"]
#			if full_deck.keys().has("14"):
#				tuto_hand += ["14"]
#
#
#		if full_deck.keys().has("11"):
#			tuto_hand += ["11"]
#		if full_deck.keys().has("13"):
#			tuto_hand += ["13"]
#		if full_deck.keys().has(tuto_nega_dictkey):
#			tuto_hand += [tuto_nega_dictkey]
#		if full_deck.keys().has("12"):
#			tuto_hand += ["12"]
#		if full_deck.keys().has("15"):
#			tuto_hand += ["15"]
#
#		if tuto_hand.size() < 10:
#			tuto_hand += [tuto_posi_dictkey]
			
		var n = 0
		for x in skill_slot:
			
			if current_remaining_deck.size() > 0:
				var target = tuto_hand[n]
				add_new_skill_button(str(target), false)
			
			n += 1
				
	else:
		for x in skill_slot:
			if current_remaining_deck.size() > 0:
				var target = current_remaining_deck.keys().pick_random()
				add_new_skill_button(str(target), false)
			else:
				reroll_remaining_deck()
				if current_remaining_deck.size() > 0:
					var target = current_remaining_deck.keys().pick_random()
					print("RESHUFFLE / add new skill button")
					add_new_skill_button(str(target), false)
				else:
					print("add new NULL CARD")
					add_new_skill_button("NULL")
		
		
		#ADDED TO PREVENT NULL SLOTS HAPPENING
		for x in queued_skills.get_children():
			if x is MySkillButton:
				if x.myindex == null:
					if current_remaining_deck.size() > 0:
						var target = current_remaining_deck.keys().pick_random()
						add_new_skill_button(str(target), false)
					else:
						reroll_remaining_deck()
						if current_remaining_deck.size() > 0:
							var target = current_remaining_deck.keys().pick_random()
							print("RESHUFFLE / add new skill button")
							add_new_skill_button(str(target), false)
						else:
							print("add new NULL CARD")
							add_new_skill_button("NULL")
		
	hand_fully_drawn.emit()
	
var skill_triggered = false

func skill_used(target: MySkillButton, remove_skill = true):
	skill_triggered = true
	if remove_skill == true:
		remove_skill(target)
	print("trash size is ", current_trash_deck)

func skill_used_2():
	if current_remaining_deck.size() > 0:
		var new_skill = current_remaining_deck.keys().pick_random()
		#print("add new skill button")
		add_new_skill_button(str(new_skill))
		#print(current_remaining_deck)
		
		if current_remaining_deck.size() == 0:
			reroll_remaining_deck()
	else:
		reroll_remaining_deck()
		if current_remaining_deck.size() > 0:
			var new_skill = current_remaining_deck.keys().pick_random()
			print("RESHUFFLE / add new skill button")
			add_new_skill_button(str(new_skill))
		else:
			print("add new NULL CARD")
			add_new_skill_button("NULL")
			
		
		
		if current_remaining_deck.size() == 0:
			reroll_remaining_deck()

func reroll_remaining_deck():
	#new_message.play()
	print("reroll")
	current_remaining_deck.merge(current_trash_deck)
	#current_remaining_deck = current_trash_deck
	current_trash_deck.clear()
	#var new_skill = current_remaining_deck.keys().pick_random()
	#add_new_skill_button(new_skill)

#NEW TARGET

var refresh_stock_max = 50:
	set(value):
		refresh_stock_max = value
		
		if refresh_stock_count <= 0 and selected_stock.shares == 0:
			new_stock_button.disabled = true
		else:
			new_stock_button.disabled = false
		new_stock_button.text = "FIND NEW TARGET " + str(refresh_stock_count) + "/" + str(refresh_stock_max)


var refresh_stock_count = 50:
	set(value):
		refresh_stock_count = value
		
		if refresh_stock_count <= 0:
			new_stock_button.disabled = true
		else:
			new_stock_button.disabled = false
		new_stock_button.text = "FIND NEW TARGET " + str(refresh_stock_count) + "/" + str(refresh_stock_max)
	

@onready var new_stock_button = $TradeScreen/ChartPanel/NewStockButton


signal found_new_stock





var div_min = 1
var div_max = 5
@onready var stock_thumbnail_1 = $TradeScreen/ChooseStock/StockSelect1/StockThumbnail1
@onready var stock_name_1 = $TradeScreen/ChooseStock/StockSelect1/StockName1
@onready var stock_cap_1 = $TradeScreen/ChooseStock/StockSelect1/StockCap1
@onready var stock_div_1 = $TradeScreen/ChooseStock/StockSelect1/StockDiv1
@onready var stock_trait_1 = $TradeScreen/ChooseStock/StockSelect1/StockTrait1

@onready var stock_thumbnail_2 = $TradeScreen/ChooseStock/StockSelect2/StockThumbnail2
@onready var stock_name_2 = $TradeScreen/ChooseStock/StockSelect2/StockName2
@onready var stock_cap_2 = $TradeScreen/ChooseStock/StockSelect2/StockCap2
@onready var stock_div_2 = $TradeScreen/ChooseStock/StockSelect2/StockDiv2
@onready var stock_trait_2 = $TradeScreen/ChooseStock/StockSelect2/StockTrait2

@onready var stock_thumbnail_3 = $TradeScreen/ChooseStock/StockSelect3/StockThumbnail3
@onready var stock_name_3 = $TradeScreen/ChooseStock/StockSelect3/StockName3
@onready var stock_cap_3 = $TradeScreen/ChooseStock/StockSelect3/StockCap3
@onready var stock_div_3 = $TradeScreen/ChooseStock/StockSelect3/StockDiv3
@onready var stock_trait_3 = $TradeScreen/ChooseStock/StockSelect3/StockTrait3


var color1 : String
var color2 : String
var color3 : String

var stocktrait_chance = 5

func _on_new_stock_button_pressed():
	choose_stock.visible = true
#	stop_button.button_pressed = true
#	unplayable = true
#
#	stock_trait_tip_1.visible = false
#	stock_trait_tip_2.visible = false
#	stock_trait_tip_3.visible = false
#
#	if stock_choice_dic.size() > 0:
#		pass
#	else:
#		if randi_range(today_rework_day,stocktrait_chance+today_rework_day - 1) >= stocktrait_chance:
#			stock_choice_dic[0] = {
#				  "name": StockTraits.rand_name_1.pick_random() + " " + StockTraits.rand_name_2.pick_random(),
#				  "cap": possible_sectors.pick_random(),
#				  "div": randi_range(div_min, div_max),
#				  "trait": StockTraits.traits.keys().pick_random(),
#				#"stock_data": 188.767502,
#		   		}
#		else:
#			stock_choice_dic[0] = {
#				  "name": StockTraits.rand_name_1.pick_random() + " " + StockTraits.rand_name_2.pick_random(),
#				  "cap": possible_sectors.pick_random(),
#				  "div": randi_range(div_min, div_max),
#				  "trait": "NONE",
#				#"stock_data": 188.767502,
#		   		}
#		if randi_range(today_rework_day,stocktrait_chance+today_rework_day - 1) >= stocktrait_chance:
#			stock_choice_dic[1] = {
#				  "name": StockTraits.rand_name_1.pick_random() + " " + StockTraits.rand_name_2.pick_random(),
#				  "cap": possible_sectors.pick_random(),
#				  "div": randi_range(div_min, div_max),
#				  "trait": StockTraits.traits.keys().pick_random(),
#				#"stock_data": 188.767502,
#		   		}
#		else:
#			stock_choice_dic[1] = {
#			  "name": StockTraits.rand_name_1.pick_random() + " " + StockTraits.rand_name_2.pick_random(),
#			  "cap": possible_sectors.pick_random(),
#			  "div": randi_range(div_min, div_max),
#			  "trait": "NONE",
#			#"stock_data": 188.767502,
#	   		}
#
#		if randi_range(today_rework_day,stocktrait_chance+today_rework_day - 1) >= stocktrait_chance:
#			stock_choice_dic[2] = {
#				  "name": StockTraits.rand_name_1.pick_random() + " " + StockTraits.rand_name_2.pick_random(),
#				  "cap": possible_sectors.pick_random(),
#				  "div": randi_range(div_min, div_max),
#				  "trait": StockTraits.traits.keys().pick_random(),
#				#"stock_data": 188.767502,
#		   		}
#		else:
#			stock_choice_dic[2] = {
#				  "name": StockTraits.rand_name_1.pick_random() + " " + StockTraits.rand_name_2.pick_random(),
#				  "cap": possible_sectors.pick_random(),
#				  "div": randi_range(div_min, div_max),
#				  "trait": "NONE",
#				#"stock_data": 188.767502,
#		   		}
#
#		if stock_choice_dic[0]["cap"] == "SMALLCAP":
#			color1 = StockTraits.smallcap_color.pick_random()
#		elif stock_choice_dic[0]["cap"] == "LARGECAP":
#			color1 = StockTraits.largecap_color.pick_random()
#		if stock_choice_dic[1]["cap"] == "SMALLCAP":
#			color2 = StockTraits.smallcap_color.pick_random()
#		elif stock_choice_dic[1]["cap"] == "LARGECAP":
#			color2 = StockTraits.largecap_color.pick_random()
#		if stock_choice_dic[2]["cap"] == "SMALLCAP":
#			color3 = StockTraits.smallcap_color.pick_random()
#		elif stock_choice_dic[2]["cap"] == "LARGECAP":
#			color3 = StockTraits.largecap_color.pick_random()
#
#
#	#1
#	if stock_choice_dic[0]["cap"] == "SMALLCAP":
#		#color1 = smallcap_color.pick_random()
#		stock_thumbnail_1.texture = load("res://Graphics/UI/sector_icon/1.png")
#		stock_cap_1.text = "[color=lightblue]SMALL CAP"
#	elif stock_choice_dic[0]["cap"] == "LARGECAP":
#		#color1 = largecap_color.pick_random()
#		stock_thumbnail_1.texture = load("res://Graphics/UI/sector_icon/2.png")
#		stock_cap_1.text = "[color=lightyellow]LARGE CAP"
#
#	stock_name_1.text = "[color=" + color1 + "]" + stock_choice_dic[0]["name"]
#	stock_div_1.text = str(stock_choice_dic[0]["div"]) + "%/DAY"
#	stock_trait_1.text = "[color=" + StockTraits.traits[stock_choice_dic[0]["trait"]]["color"] + "]" + stock_choice_dic[0]["trait"]
#
#	#2	
#
#	if stock_choice_dic[1]["cap"] == "SMALLCAP":
#		#color2 = smallcap_color.pick_random()
#		stock_thumbnail_2.texture = load("res://Graphics/UI/sector_icon/1.png")
#		stock_cap_2.text = "[color=lightblue]SMALL CAP"
#	elif stock_choice_dic[1]["cap"] == "LARGECAP":
#		#color2 = largecap_color.pick_random()
#		stock_thumbnail_2.texture = load("res://Graphics/UI/sector_icon/2.png")
#		stock_cap_2.text = "[color=lightyellow]LARGE CAP"
#
#	stock_name_2.text = "[color=" + color2 + "]" + stock_choice_dic[1]["name"]
#	stock_div_2.text = str(stock_choice_dic[1]["div"]) + "%/DAY"
#	stock_trait_2.text = "[color=" + StockTraits.traits[stock_choice_dic[1]["trait"]]["color"] + "]" + stock_choice_dic[1]["trait"]
#
#	#3	
#
#	if stock_choice_dic[2]["cap"] == "SMALLCAP":
#		#color3 = smallcap_color.pick_random()
#		stock_thumbnail_3.texture = load("res://Graphics/UI/sector_icon/1.png")
#		stock_cap_3.text = "[color=lightblue]SMALL CAP"
#	elif stock_choice_dic[2]["cap"] == "LARGECAP":
#		#color3 = largecap_color.pick_random()
#		stock_thumbnail_3.texture = load("res://Graphics/UI/sector_icon/2.png")
#		stock_cap_3.text = "[color=lightyellow]LARGE CAP"
#
#	stock_name_3.text = "[color=" + color3 + "]" + stock_choice_dic[2]["name"]
#	stock_div_3.text = str(stock_choice_dic[2]["div"]) + "%/DAY"
#	stock_trait_3.text = "[color=" + StockTraits.traits[stock_choice_dic[2]["trait"]]["color"] + "]" + stock_choice_dic[2]["trait"]
#
#
@onready var choose_stock = $TradeScreen/ChooseStock

func _on_stock_coverer_pressed():
	choose_stock.visible = false
	unplayable = false
#	kill_stock(selected_stock)
#	add_new_stock()
#	update_ui()
#	setup_spinbox_buy()
#
#
#	refresh_stock_count -= 1
#	found_new_stock.emit()

	
var stock_choice_dic : Dictionary

func _on_stock_select_1_pressed():
	kill_stock(selected_stock)
	
	add_new_stock(0, stock_choice_dic[0]["name"], color1, 0, 0)

	
	update_ui()
	setup_spinbox_buy()
	
	var target : stock = all_stocks[0]
	target.symbol = target.full_name.left(2) + target.full_name.right(2)
	target.dividend = stock_choice_dic[0]["div"]
	target.my_sector = stock_choice_dic[0]["cap"]
	target.mytrait = stock_choice_dic[0]["trait"]
	
	target.my_connected_button.add_tooltip_text("TRAIT - [color=" + StockTraits.traits[stock_choice_dic[0]["trait"]]["color"] + "]" + stock_choice_dic[0]["trait"], StockTraits.traits[stock_choice_dic[0]["trait"]]["desc"], 999999)
	
	
	target.my_connected_button.update_labels()
	
	
	
	stock_choice_dic.clear()
	choose_stock.visible = false
	
	if current_page == 2:
		stock_wl_more_info.visible = false
		wishlist_tag_page_2.visible = false
		wishlist_percent_change.visible = true
		wishlist_price.visible = true
		selected_stock.my_connected_button.stock_wl_price.visible = true
		selected_stock.my_connected_button.stock_wl_change.visible = true
		current_page = 1
		
	
	refresh_stock_count -= 1
	found_new_stock.emit()
	unplayable = false

func _on_stock_select_2_pressed():
	kill_stock(selected_stock)
	add_new_stock(0, stock_choice_dic[1]["name"], color2, 0, 0)

		
	update_ui()
	setup_spinbox_buy()
	
	var target : stock = all_stocks[0]
	target.symbol = target.full_name.left(2) + target.full_name.right(2)
	target.dividend = stock_choice_dic[1]["div"]
	target.my_sector = stock_choice_dic[1]["cap"]
	target.mytrait = stock_choice_dic[1]["trait"]
	
	target.my_connected_button.add_tooltip_text("TRAIT - [color=" + StockTraits.traits[stock_choice_dic[1]["trait"]]["color"] + "]" + stock_choice_dic[1]["trait"], StockTraits.traits[stock_choice_dic[1]["trait"]]["desc"], 999999)
	
	target.my_connected_button.update_labels()
	
	stock_choice_dic.clear()
	choose_stock.visible = false
	
	if current_page == 2:
		stock_wl_more_info.visible = false
		wishlist_tag_page_2.visible = false
		wishlist_percent_change.visible = true
		wishlist_price.visible = true
		selected_stock.my_connected_button.stock_wl_price.visible = true
		selected_stock.my_connected_button.stock_wl_change.visible = true
		current_page = 1
		
	
	refresh_stock_count -= 1
	found_new_stock.emit()
	unplayable = false

func _on_stock_select_3_pressed():
	kill_stock(selected_stock)
	
	add_new_stock(0, stock_choice_dic[2]["name"], color3, 0, 0)
	

	
	update_ui()
	setup_spinbox_buy()
	
	var target : stock = all_stocks[0]
	target.symbol = target.full_name.left(2) + target.full_name.right(2)
	target.dividend = stock_choice_dic[2]["div"]
	target.my_sector = stock_choice_dic[2]["cap"]
	target.mytrait = stock_choice_dic[2]["trait"]
	
	target.my_connected_button.add_tooltip_text("TRAIT - [color=" + StockTraits.traits[stock_choice_dic[2]["trait"]]["color"] + "]" + stock_choice_dic[2]["trait"], StockTraits.traits[stock_choice_dic[2]["trait"]]["desc"], 999999)
	
	target.my_connected_button.update_labels()

	stock_choice_dic.clear()
	choose_stock.visible = false
	
	if current_page == 2:
		stock_wl_more_info.visible = false
		wishlist_tag_page_2.visible = false
		wishlist_percent_change.visible = true
		wishlist_price.visible = true
		selected_stock.my_connected_button.stock_wl_price.visible = true
		selected_stock.my_connected_button.stock_wl_change.visible = true
		current_page = 1
	
	refresh_stock_count -= 1
	found_new_stock.emit()
	unplayable = false


var bonus = 0

@onready var stock_trait_tip_1 = $TradeScreen/ChooseStock/StockSelect1/StockTraitTip1
@onready var stock_trait_tip_text_1 = $TradeScreen/ChooseStock/StockSelect1/StockTraitTip1/StockTraitTipText1
@onready var stock_trait_tip_2 = $TradeScreen/ChooseStock/StockSelect2/StockTraitTip2
@onready var stock_trait_tip_text_2 = $TradeScreen/ChooseStock/StockSelect2/StockTraitTip2/StockTraitTipText2
@onready var stock_trait_tip_3 = $TradeScreen/ChooseStock/StockSelect3/StockTraitTip3
@onready var stock_trait_tip_text_3 = $TradeScreen/ChooseStock/StockSelect3/StockTraitTip3/StockTraitTipText3
@onready var stock_select_1 = $TradeScreen/ChooseStock/StockSelect1
@onready var stock_select_2 = $TradeScreen/ChooseStock/StockSelect2
@onready var stock_select_3 = $TradeScreen/ChooseStock/StockSelect3

func _on_stock_select_1_mouse_entered():
	stock_trait_tip_text_1.text = "TRAIT - [color=" + StockTraits.traits[stock_choice_dic[0]["trait"]]["color"] + "]" + stock_choice_dic[0]["trait"] + ":\n[color=white]" + StockTraits.traits[stock_choice_dic[0]["trait"]]["desc"]
	stock_trait_tip_1.size.y = stock_trait_tip_text_1.get_content_height() + 40
	stock_trait_tip_1.global_position.y = stock_select_1.global_position.y - stock_trait_tip_1.size.y - 5
	stock_trait_tip_1.visible = true
	
func _on_stock_select_1_mouse_exited():
	stock_trait_tip_1.visible = false
	

func _on_stock_select_2_mouse_entered():
	stock_trait_tip_text_2.text = "TRAIT - [color=" + StockTraits.traits[stock_choice_dic[1]["trait"]]["color"] + "]" + stock_choice_dic[1]["trait"] + ":\n[color=white]" + StockTraits.traits[stock_choice_dic[1]["trait"]]["desc"]
	stock_trait_tip_2.size.y = stock_trait_tip_text_2.get_content_height() + 40
	stock_trait_tip_2.global_position.y = stock_select_2.global_position.y - stock_trait_tip_2.size.y - 5
	stock_trait_tip_2.visible = true


func _on_stock_select_2_mouse_exited():
	stock_trait_tip_2.visible = false


func _on_stock_select_3_mouse_entered():
	stock_trait_tip_text_3.text = "TRAIT - [color=" + StockTraits.traits[stock_choice_dic[2]["trait"]]["color"] + "]" + stock_choice_dic[2]["trait"] + ":\n[color=white]" + StockTraits.traits[stock_choice_dic[2]["trait"]]["desc"]
	stock_trait_tip_3.size.y = stock_trait_tip_text_3.get_content_height() + 40
	stock_trait_tip_3.global_position.y = stock_select_3.global_position.y - stock_trait_tip_3.size.y - 5
	stock_trait_tip_3.visible = true


func _on_stock_select_3_mouse_exited():
	stock_trait_tip_3.visible = false



var current_page = 1



@onready var stock_wl_price = $TradeScreen/Wishlist/SelectStockButton/StockWLPrice
@onready var stock_wl_change = $TradeScreen/Wishlist/SelectStockButton/StockWLChange
@onready var wishlist_tag_page_2 = $TradeScreen/Wishlist/WishlistTag/WishlistTagPage2
@onready var wishlist_percent_change = $TradeScreen/Wishlist/WishlistTag/WishlistPercentChange
@onready var wishlist_price = $TradeScreen/Wishlist/WishlistTag/WishlistPrice

@onready var stock_wl_more_info = $TradeScreen/Wishlist/StockWLMoreInfo
@onready var stock_wl_cap = $TradeScreen/Wishlist/StockWLMoreInfo/StockWLCap
@onready var stock_wl_dividend = $TradeScreen/Wishlist/StockWLMoreInfo/StockWLDividend
@onready var stock_wl_trait = $TradeScreen/Wishlist/StockWLMoreInfo/StockWLTrait


func _on_wishlist_show_info_button_pressed():
	var target_button : SelectStockButton = selected_stock.my_connected_button
	
	if current_page == 1:
		stock_wl_more_info.visible = true
		wishlist_tag_page_2.visible = true
		wishlist_percent_change.visible = false
		wishlist_price.visible = false
		target_button.stock_wl_price.visible = false
		target_button.stock_wl_change.visible = false
		

		if selected_stock.my_sector == "SMALLCAP":
			stock_wl_cap.text =  "[color=lightblue]SMALL"
		if selected_stock.my_sector == "LARGECAP":
			stock_wl_cap.text =  "[color=lightyellow]LARGE"
			
		stock_wl_dividend.text = str(selected_stock.dividend) + "%"
		stock_wl_trait.text = "[color=" + str(StockTraits.traits[selected_stock.mytrait]["color"]) + "]" + str(selected_stock.mytrait)
			
		current_page += 1
		
	elif current_page == 2:
		stock_wl_more_info.visible = false
		wishlist_tag_page_2.visible = false
		wishlist_percent_change.visible = true
		wishlist_price.visible = true
		target_button.stock_wl_price.visible = true
		target_button.stock_wl_change.visible = true
		current_page = 1



@onready var remaining_display = $TradeScreen/MySkills/RemainingCardsButton/RemainingDisplay
@onready var remaining_thumb_0 = $TradeScreen/MySkills/RemainingCardsButton/RemainingDisplay/RemainingDisplayFrame/HBoxRemaining/RemainingThumb0


@onready var discard_display = $TradeScreen/MySkills/DiscardCardsButton/DiscardDisplay
@onready var discard_thumb_0 = $TradeScreen/MySkills/DiscardCardsButton/DiscardDisplay/HBoxRemaining/DiscardThumb0

@onready var all_cards_display = $TradeScreen/MySkills/AllCardsButton/AllCardsDisplay
@onready var all_cards_thumb_0 = $TradeScreen/MySkills/AllCardsButton/AllCardsDisplay/HBoxRemaining/AllCardsThumb0



@onready var remaining_cards_button = $TradeScreen/MySkills/RemainingCardsButton
@onready var discard_cards_button = $TradeScreen/MySkills/DiscardCardsButton
@onready var all_cards_button = $TradeScreen/MySkills/AllCardsButton

@onready var deck_display_holder = $TradeScreen/DeckDisplayHolder


func _on_remaining_cards_button_pressed():
	
	if deck_display_holder.get_child_count() == 0:
		var new = load("res://deck_display.tscn")
		var deckdisplay : deckdis = new.instantiate()
		deck_display_holder.add_child(deckdisplay)
		print("LOG: DECK DISPLAY OPENED")
		deckdisplay.main_screen = self
		deckdisplay.setup_remain()

	else:
		deck_display_holder.get_child(0).queue_free()
		print("LOG: DECK DISPLAY CLOSED")
		temp_chart.visible = false

func _on_discard_cards_button_pressed():

	if deck_display_holder.get_child_count() == 0:
		var new = load("res://deck_display.tscn")
		var deckdisplay : deckdis = new.instantiate()
		deck_display_holder.add_child(deckdisplay)
		deckdisplay.main_screen = self
		deckdisplay.setup_discard()

	else:
		print("LOG: DECK DISPLAY CLOSED")
		deck_display_holder.get_child(0).queue_free()
		temp_chart.visible = false
@onready var temp_chart = $TradeScreen/TempChart

var edit_target_skill : MySkillButton

func _on_all_cards_button_pressed(card_select_mode = false):
	
	if deck_display_holder.get_child_count() == 0:
		var new = load("res://deck_display.tscn")
		var deckdisplay : deckdis = new.instantiate()
		deck_display_holder.add_child(deckdisplay)
		print("LOG: DECK DISPLAY OPENED")
		deckdisplay.main_screen = self
		deckdisplay.setup_deck()

	else:
		deck_display_holder.get_child(0).queue_free()
		print("LOG: DECK DISPLAY CLOSED")
		temp_chart.visible = false
		
#	if card_select_mode == false:
#		if deck_display_holder.get_child_count() == 0:
#			var new = load("res://deck_display.tscn")
#			var deckdisplay : deckdis = new.instantiate()
#			deck_display_holder.add_child(deckdisplay)
#			deckdisplay.main_screen = self
#			deckdisplay.setup_deck()
#
#			temp_chart.visible = true
#
#			print("LOG: DECK DISPLAY CLOSED")
#		else:
#			print("LOG: DECK DISPLAY CLOSED")
#			deck_display_holder.get_child(0).queue_free()
#			temp_chart.visible = false
#	else:
#
#		print("LOG: DECK DISPLAY OPENED FOR CARD SELECT")
#		if deck_display_holder.get_child_count() != 0:
#			deck_display_holder.get_child(0).queue_free()
#
#
#		var new = load("res://deck_display.tscn")
#		var deckdisplay : deckdis = new.instantiate()
#		deckdisplay.target_select_mode = true
#		deck_display_holder.add_child(deckdisplay)
#		deckdisplay.main_screen = self
#		deckdisplay.setup_deck()
#
#		temp_chart.visible = true
#
#
#		all_cards_button.disabled = true
#		remaining_cards_button.disabled = true
#		discard_cards_button.disabled = true


func _on_view_deck_prev_button_pressed():
	
	if all_cards_button.visible == true:
		all_cards_button.visible = false
		discard_cards_button.visible =  true
		
		if deck_display_holder.get_child_count() > 0:
			deck_display_holder.get_child(0).change_to_discard()
		
	elif remaining_cards_button.visible == true:
		remaining_cards_button.visible = false
		all_cards_button.visible = true
		
		if deck_display_holder.get_child_count() > 0:
			deck_display_holder.get_child(0).change_to_full()
			
		
		
	elif discard_cards_button.visible == true:
		discard_cards_button.visible = false
		remaining_cards_button.visible = true
		
		if deck_display_holder.get_child_count() > 0:
			deck_display_holder.get_child(0).change_to_remaining()
	
	

func _on_view_deck_next_button_pressed():
	if all_cards_button.visible == true:
		all_cards_button.visible = false
		remaining_cards_button.visible = true
		if deck_display_holder.get_child_count() > 0:
			deck_display_holder.get_child(0).current_page = 1
			deck_display_holder.get_child(0).change_to_remaining()
			
	elif remaining_cards_button.visible == true:
		remaining_cards_button.visible = false
		discard_cards_button.visible = true
		
		if deck_display_holder.get_child_count() > 0:
			deck_display_holder.get_child(0).current_page = 1
			deck_display_holder.get_child(0).change_to_discard()
		
	elif discard_cards_button.visible == true:
		discard_cards_button.visible = false
		all_cards_button.visible = true
		
		if deck_display_holder.get_child_count() > 0:
			deck_display_holder.get_child(0).current_page = 1
			deck_display_holder.get_child(0).change_to_full()
	
	
func switch_discard():
	deck_display_holder.get_child(0).queue_free()
	await get_tree().create_timer(0.05).timeout
	_on_discard_cards_button_pressed()


func switch_full():
	deck_display_holder.get_child(0).queue_free()
	await get_tree().create_timer(0.05).timeout
	_on_all_cards_button_pressed()


func switch_remaining():
	deck_display_holder.get_child(0).queue_free()
	await get_tree().create_timer(0.05).timeout
	_on_remaining_cards_button_pressed()


func disable_all_skill():
	var xx = 0
	
	for x in all_skill_buttons.size():
		all_skill_buttons[xx].disabled = true
		if all_skill_buttons[xx] is MySkillButton:
			all_skill_buttons[xx].conditional_viewer.visible = false
		xx += 1
	
	xx = 0
	
	for x in queued_skill_buttons.size():
		queued_skill_buttons[xx].disabled = true
		if all_skill_buttons[xx] is MySkillButton:
			all_skill_buttons[xx].conditional_viewer.visible = false
		xx += 1
		
func enable_all_skill():
	#await get_tree().create_timer(0.5).timeout
	#if new_day_timer.is_stopped() == true and remaining_tick > 0 and deck_display_holder.get_child_count() == 0 and temp_tick == 0 and start_day_button.visible == false and queued_passives.size() == 0:
	
	
	if remaining_tick > 0:
		
		print("$$$$$$$$ 1:", randi_range(1,9))
		var xx = 0
		
		for x in all_skill_buttons.size():
			print("$$$$$$$$ 2")
			all_skill_buttons[xx].disabled = false
			var index = all_skill_buttons[xx].myindex
			
			if ItemDic.norm_items[str(index)]["cost"] > remaining_tick:
				all_skill_buttons[xx].disabled = true
				
			xx += 1
		
		#save()
		#save()
	
	





#############



var base_lev_stack : float = 1
var lev_stack : float = 1:
	set(value):

		

		lev_var_frame.bounce()

		lev_stack = snappedf(value, 0.01)
		lev_var_text.text = "[right]x" + str(lev_stack)


			
var base_share_stack = 0
var share_stack : float = 0:
	set(value):
		
		

		share_var_frame.bounce()

		share_stack = snappedf(value, 1.0)
		share_var_text.text = "[right]" + str(share_stack)
		
		if share_stack > 1_000_000:
			share_var_text.text = "[right]" + format_number_big(share_stack)
		elif share_stack < -1_000_000:
			share_var_text.text = "[right]" + format_number_big(share_stack)
		
		if share_stack != 0:
			share_changed.emit()

				
		total_assets = ((asset_modifier + share_stack) * current_price)

#		var current_total = total_assets + balance
#		gain_percent = ((current_total - day_start_grand_total) / day_start_grand_total) * 100
#
signal share_changed
@onready var price_var = $TradeScreen/Control/AssetVars/PriceVar

@onready var cash_title = $TradeScreen/TradeAsset/CashTitle
@onready var share_var_text = $TradeScreen/Control/AssetVars/ShareVar/ShareVarFrame/ShareVarText
@onready var lev_var_text = $TradeScreen/Control/AssetVars/LevVar/LevVarFrame/LevVarText
@onready var price_tag_text = $TradeScreen/Control/AssetVars/PriceVar/PriceVarFrame/PriceTagFrame/PriceTagText
@onready var price_var_text = $TradeScreen/Control/AssetVars/PriceVar/PriceVarFrame/PriceVarText

@onready var total_assets_var = $TradeScreen/Control/AssetVars/TotalAssetsVar
@onready var total_assets_frame = $TradeScreen/Control/AssetVars/TotalAssetsVar/TotalAssetsFrame
@onready var total_assets_tag = $TradeScreen/Control/AssetVars/TotalAssetsVar/TotalAssetsFrame/TotalAssetsTag
@onready var total_assets_tag_text = $TradeScreen/Control/AssetVars/TotalAssetsVar/TotalAssetsFrame/TotalAssetsTag/TotalAssetsTagText
@onready var total_assets_text = $TradeScreen/Control/AssetVars/TotalAssetsVar/TotalAssetsFrame/TotalAssetsText


@onready var lev_var_frame = $TradeScreen/Control/AssetVars/LevVar/LevVarFrame
@onready var share_var_frame = $TradeScreen/Control/AssetVars/ShareVar/ShareVarFrame


var cashtobeadded = 0:
	set(value):
		
		

#		count_cash_added(value)
#
#		var add_tween = self.create_tween()
#		add_tween.tween_method(self.count_cash_added, snapped(cashtobeadded, 0.1), snapped(value, 0.01), 0.3)
#
		
		
			
		cashtobeadded = value
		
		if cashtobeadded == 0:
			cash_title.text = ""
		
func count_cash_added(target_numb):
	cash_title.text = "[color=green]$" + str(format_number_big(snapped(target_numb, 0.01)))
	
@onready var sells_remaining = $TradeScreen/TodayStatus/SellsBox/SellsTagBox/SellsRemaining
#
#var remaining_sells =  3:
#	set(value):
#		remaining_sells = value
#		sells_remaining.text = "[right]" + str(remaining_sells)
#var max_sells = 3


func sell_stack():
	
	#INSERT PRE AFTERMATH ANIMATION HERE
	
	
	
	disable_all_skill()
	
	
	await get_tree().create_timer(0.5).timeout
	pre_sell.emit()
	await get_tree().create_timer(0.3).timeout
	if queued_passives.size() > 0:
		#queued_passive_run(pre_sell_queued_passives)
		connect("all_skills_triggered" , sell_stack2)
	else:
		sell_stack2()
		
func sell_stack2():
	disconnect("all_skills_triggered" , sell_stack2)
	await get_tree().create_timer(0.1).timeout
#	await get_tree().create_timer(sell_wait_time).timeout
#	sell_wait_time = 0
	await get_tree().create_timer(0.5).timeout

	price_var_frame.bounce()
	cashtobeadded = current_price
	await get_tree().create_timer(0.5).timeout
	cashtobeadded *= lev_stack
	lev_stack = 1
	await get_tree().create_timer(0.5).timeout
	cashtobeadded *= share_stack
	share_stack = 0
	await get_tree().create_timer(1).timeout
	
	
	balance += cashtobeadded
	cashtobeadded = 0
	
	await get_tree().create_timer(0.4).timeout
	cash_text.shake()
	await get_tree().create_timer(0.8).timeout
	cash_title.text = tr("AVAILABLE")
	
	if balance >= week_due_debt:
		
		if today_rework_day != victory_day:
			newday_animation.play("ScreenShake_Green")
			sell_positive.play()
			
			await get_tree().create_timer(0.6).timeout
			
			end_day()
			_on_reroll_hand()
		else:
			newday_animation.play("ScreenShake_Green")
			sell_positive.play()
			
			await get_tree().create_timer(0.6).timeout
			
			victory(tr("GAME CLEAR"))
		
	else:
		
		game_over(tr("FAILED DAY ") + str(today_rework_day))
	
	day_over.emit()
	
signal day_over

@onready var token_text = $TradeScreen/Calendar/TokenControl/TokenText

var tokens: float = 5:
	set(value):
		tokens = value
		if tokens < 0:
			tokens = 0
		
		if current_queue_skill != null:
			event_pickers_setup()
			
		token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens))

var base_token_reward = 5
var max_token_interest = 5


@onready var remaining_tick_symbol = $TradeScreen/TickCounter/RemainingTickSymbol



signal pre_sell
signal passive_triggered
		


var current_passive : MyPassiveButton
var queued_passives : Dictionary

signal all_skills_triggered

var trigger_wait_time = 0.6

func trigger_next_passive(target: MyPassiveButton, sel_effect = 1, dic_index = "9999999999"):
	if current_passive == null:
		current_passive = target
		current_passive.animation_player.play("bounce")
		new_message_arrival.play()
		if sel_effect == 1:
			current_passive.passive_func()
		elif sel_effect == 2:
			current_passive.passive_func2()
		elif sel_effect == 3:
			current_passive.passive_func3()
		
		if target.myindex != 1005:
			passive_triggered.emit()
		
		if dic_index != "9999999999":
			queued_passives.erase(dic_index)
		
		await get_tree().create_timer(trigger_wait_time).timeout
		if new_day_timer.is_stopped() == false:
			await get_tree().create_timer((queued_time) + trade_bg_msyncer.time_left).timeout
			print("%%%%%%%%%%%%%%%%%%%%%%%%%%%")
		current_passive = null
		if queued_passives.size() > 0:
			var nextpassive = queued_passives.keys().pick_random()
			var next = queued_passives[str(nextpassive)]["target"]
			trigger_next_passive(next, queued_passives[str(nextpassive)]["effect"], nextpassive)
			
		else:
			all_skills_triggered.emit()
			enable_all_skill()
			trigger_wait_time = 0.6
	else:
		queued_passives[str(queued_passives.size()+1)] = {"target":target, "effect":sel_effect}
		
		if trigger_wait_time > 0.25:
			if trigger_wait_time == 0.6 or trigger_wait_time == 0.59 or trigger_wait_time == 0.58:
				trigger_wait_time -= 0.01
			else:
				trigger_wait_time -= 0.05
				print("WAIT TIME DECREASED")



#############
### PERKS ###
##############

var all_perk_indexes : Array[int]


var max_perk = 3

var perk_cd = 5
var next_perk_cd = 5

@onready var perk_2 = $TradeScreen/TodayStatus/Control/perk_2
@onready var perk_1 = $TradeScreen/TodayStatus/Control2/perk_1
@onready var perk_0 = $TradeScreen/TodayStatus/Control3/perk_0


func add_new_perk(index: int):
	perk_0.mainscreen = self
	perk_1.mainscreen = self
	perk_2.mainscreen = self
	
	if perk_0.myindex == null:
		perk_0.myindex = index
		all_perk_indexes += [index]
		perk_0.setup()
		print("PERK 0")
		
	elif perk_1.myindex == null:
		perk_1.myindex = index
		all_perk_indexes += [index]
		perk_1.setup()
		print("PERK 1")
		
	elif perk_2.myindex == null:
		perk_2.myindex = index
		all_perk_indexes += [index]
		perk_2.setup()
		print("PERK 2")
	
	else:
		print("NO SLOT")



#############
### PILLS ###
#############
@onready var pill_hbox = $TradeScreen/Consumable/PillHbox
@onready var pill_0 = $TradeScreen/Consumable/PillHbox/pill0
@onready var pill_1 = $TradeScreen/Consumable/PillHbox/pill1


var all_pill_indexes : Array[int]
var all_pill_buttons : Array[pill] = [pill_0, pill_1]

var max_pill = 2:
	set(value):
		if value > max_pill:
			for x in value - max_pill:
				var new = load("res://etcContent/pill_0.tscn")
				var newpill = new.instantiate()
				newpill.mainscreen = self
				
				pill_hbox.add_child(newpill)
				all_pill_buttons += [newpill]
				
				pill_hbox.move_child(newpill,0)
				#pill_hbox.position.x -= 36
				
			
				setup_pill_ui()
				
				#var dif = (max_pill-1)*(ori_size - pill_hbox.get_theme_constant("separation"))
				
				#pill_hbox.position.x = 91 + pill_hbox.size.x
					
#		if value < 0:
#			value = 0
			
		elif max_pill > value:
			#for xx in max_pill - value:
#				print("MAX PILL")
#				if value < 0:
#					value = 0
#				else:
			
			var repeat = max_pill - value
			
#			if repeat < 0:
#				repeat = max_pill
			if value > 0:
				for xxxx in repeat:
	#				var list : Array[pill]
	#				for x in all_pill_buttons:
	#					if x.myindex == null:
	#						list += [x]
					
					var target : pill = pill_hbox.get_child(0)
					
	#				var target: pill
	#				if list.size() > 0:
	#					target = list.pick_random()
	#
	#				else:
	#					target = all_pill_buttons.pick_random()
							
					all_pill_buttons.erase(target)
					all_pill_indexes.erase(target.myindex)
					target.audio_pill_delete.play()
					
					target.free()
					
					#await get_tree().process_frame
					
			else:
				for xxxx in max_pill:
	#				var list : Array[pill]
	#				for x in all_pill_buttons:
	#					if x.myindex == null:
	#						list += [x]
					
					var target : pill = pill_hbox.get_child(0)
					
					print("|| TARGET PILL ", target.get_index())
					print("|| TARGET INDEX ", target.myindex)
					
					
	#				var target: pill
	#				if list.size() > 0:
	#					target = list.pick_random()
	#
	#				else:
	#					target = all_pill_buttons.pick_random()
							
					all_pill_buttons.erase(target)
					all_pill_indexes.erase(target.myindex)
					target.audio_pill_delete.play()
					
					target.free()
					
					#await get_tree().process_frame
				
				
		if value < 0:
			value = 0
			
		max_pill = value
		
		
		setup_pill_ui()
		
func setup_pill_ui():
	var seperation = 36
				
	#var ori_size = pill_hbox.get_theme_constant("separation")
	
	pill_hbox.add_theme_constant_override("separation", seperation)
	
	while pill_hbox.size.x > 501:
		#("updating seperation")
		pill_hbox.add_theme_constant_override("separation", seperation)
		seperation -= 1
		
		passive_my_skills.size.x = 0


func add_new_pill(index: int):
	var done = false
	
	for x in pill_hbox.get_children():
		if x.myindex == null and done == false:
			
			if index == 3 and on_load == false:
				depressant_count += 1
		
			done = true
			x.mainscreen = self
			x.myindex = index
			all_pill_indexes += [index]
			x.setup()
			pill_hbox.move_child(x, pill_hbox.get_child_count()-1)
			
		else:
			print("NO SLOT IN ", x)


var delete_next_skill = false
var dup_next_skill = false


signal new_skill_used
signal consecutive_skill_used

var last_used_skill : int:
	set(value):
		if last_used_skill != null and value != 9999999:
			if last_used_skill != value:
				new_skill_used.emit()
			else:
				consecutive_skill_used.emit()
		last_used_skill = value
		print("LAST USED SKIL; --------", last_used_skill)

var start_reroll_cost = 2
var rare_reroll_cost = 5






#########################
###### HAND MAKING ######
#########################



	


@onready var sell_queued_button = $TradeScreen/MySkills/SellQueuedButton
@onready var discard_queued_button = $TradeScreen/MySkills/DiscardQueuedButton

@onready var buy_queued_button = $TradeScreen/MySkills/ButtonControls/BuyQueuedButton
@onready var skip_round_button = $TradeScreen/MySkills/ButtonControls/SkipRoundButton

var base_remaining_sells = 2
var base_remaining_discards = 3
var start_balance = 1000




var total_assets : float:
	set(value):
		total_assets = snappedf(value, 0.1)
		total_assets_text.text = "[right]$" + str(format_number_vanilla(total_assets))
		
		if total_assets > 1_000_000_000:
			total_assets_text.text = "[right]$" + str(format_number_big(total_assets))
		elif total_assets <= -1_000_000_000:
			total_assets_text.text = "[right]$" + str(format_number_big(total_assets))
		
		total_assets_text.text = loc_currency(total_assets_text.text)
		
		total_assets_text.text += "\n"
		
		total_assets = ((asset_modifier + share_stack) * current_price)
		
		var current_total = total_assets  + balance
		gain_percent = ((current_total - day_start_grand_total) / day_start_grand_total) * 100
		
		
#		if gain_percent < pow(10.0, 100):
#			if gain_percent >= 0:
#				total_assets_text.text += "[color=darkgreen](+" + str(gain_percent) + "%)"
#			else:
#				total_assets_text.text += "[color=firebrick](" + str(gain_percent) + "%)"
#		else:
#			total_assets_text.text += "[color=darkgreen](+0%)"


var gain_percent : float:
	set(value):
		gain_percent = snappedf(value, 0.01)
#		if short_sell_is >= 1:
#			gain_percent = snappedf(-value, 0.01)
			
		if total_assets == 0:
			gain_percent = 0
			
		total_assets_text.text = "[right]$" + str(format_number_vanilla(total_assets))
		
		if total_assets > 1_000_000_000:
			total_assets_text.text = "[right]$" + str(format_number_big(total_assets))
		elif total_assets <= 1_000_000_000_000:
			total_assets_text.text = "[right]$" + str(format_number_big(total_assets))
		
		total_assets_text.text = loc_currency(total_assets_text.text)
		
		total_assets_text.text += "\n"
		
		if gain_percent < pow(10.0, 100):
			if gain_percent >= 0:
				total_assets_text.text += "[color=green](+" + str(gain_percent) + "%)"
			else:
				total_assets_text.text += "[color=firebrick](" + str(gain_percent) + "%)"
		else:
			total_assets_text.text += "[color=green](+0%)"

		var new_v: float = 0.5
		
		var new_v_var : float = (200*today_rework_week)
		new_v_var = 1 / new_v_var
		
		if gain_percent < pow(10.0, 100) and gain_percent > 0:
			new_v = (new_v_var * gain_percent) + 0.5
		
		if new_v > 1.5:
			new_v = 1.5
		
		#total_assets_text.add_theme_color_override("default_color", Color.from_hsv(0.1,0.7-(new_v-0.49),1))
		total_assets_frame.modulate = Color.from_hsv(0.12,1,new_v)
		
		print("CURRENT TOTAL: ", balance + total_assets)
		
var buy_price : float
var bought_amount : float

var day_start_grand_total : float

		
func trigger_all():
	pass


@onready var deal_button_text = $TradeScreen/MySkills/ButtonControls/BuyQueuedButton/DealButtonText


@onready var discard_button_text = $TradeScreen/MySkills/ButtonControls/SkipRoundButton/DiscardButtonText
@onready var discard_remaining_frame = $TradeScreen/MySkills/ButtonControls/SkipRoundButton/Control/DiscardRemainingFrame


@onready var deal_remaining_frame = $TradeScreen/MySkills/ButtonControls/BuyQueuedButton/Control/DealRemainingFrame
@onready var deal_frame = $TradeScreen/MySkills/ButtonControls/Control/DealFrame
@onready var trade_reward_text = $TradeScreen/MySkills/ButtonControls/BuyQueuedButton/TradeRewardText
@onready var skip_reward_text = $TradeScreen/MySkills/ButtonControls/SkipRoundButton/Control/DiscardRemainingFrame/SkipRewardText


var remaining_sells = 2:
	set(value):
		deal_remaining_frame.bounce()
		remaining_sells = value
#		if remaining_sells > 1:
#			remaining_sells_text.text = "[center]SELLS: " + str(remaining_sells)
#		else:
#			remaining_sells_text.text = "[center]SELL: " + str(remaining_sells)

var remaining_discards = 3:
	set(value):
		discard_remaining_frame.bounce()
		remaining_discards = value
		
		#REMOVED AS DISCARDS HAS BEEN CHANGED TO SKIP ROUND
#		if remaining_discards > 1:
#			remaining_discardtext.text = "[center]DISCARDS: " + str(remaining_discards)
#		else:
#			remaining_discardtext.text = "[center]DISCARD: " + str(remaining_discards)
#		if remaining_discards <= 0:
#			discard_queued_button.disabled = true
#			skip_round_button.disabled = true

@onready var phase_title = $TradeScreen/MySkills/MyCardsFrame/FrameBone/PhaseTitle

var phase_is_buy = true:
	set(value):
		phase_is_buy = value
#		if phase_is_buy == false:
#			#deal_button_text.text = "[center]TRADE"
#			buy_queued_button.visible = false
#			sell_queued_button.visible = true
#			phase_title.text = "[center][color=green][wave amp=10]🠉SELL PHASE"
#		else:
#			#deal_button_text.text = "[center]TRADE"
#			phase_title.text = "[center][color=red][wave amp=10]🠋BUY PHASE"


#BUY_BUTTON

var day_start_cash = 1000

@onready var my_cards_frame = $TradeScreen/MySkills/MyCardsFrame
@onready var buy_button_tooltip_holder = $TradeScreen/MySkills/ButtonControls/BuyQueuedButton/BuyButtonTooltipHolder


var trade_tooltip
var mouse_in_buy_button = false

func _on_buy_queued_button_mouse_entered():
	
	mouse_in_buy_button = true
	if shop_loaded == false and queued_skills.get_child_count() > 0 and buy_queued_button.disabled == false:
		if queued_skills.get_child_count() <= max_card_count:
			
			
			
			var amount = "[color=green]+" + format_number_big(snappedf((balance + negative_buy_limit) / current_price, 1.0))
			
#			if short_sell_is >= 1:
#				amount = "[color=firebrick]" + format_number_big(-1.0 * snappedf(float((float((float(balance) * float(short_sell_lev))) + float(negative_buy_limit)) / current_price), 1.0))
#
#				var x = load("res://UIScripts/basic_tooltip.tscn")
#				var xx : basic_tooltip = x.instantiate()
#				xx.mainscreen = self
#				buy_button_tooltip_holder.add_child(xx)
#				var desc = tr("SHORT SELLING IS ENABLED!\n\nTHIS WEEK, BET ONLY WHEN YOU EXPECT THE PRICE TO FALL!")
#				var pos = Vector2(buy_queued_button.global_position.x + (buy_queued_button.size.x/2), buy_queued_button.global_position.y)
#				xx.setup_tooltip(desc, pos)
				
				
			share_var_text.text = "[right]" + str(share_stack) + "(" + str(amount) + ")"



func _on_buy_queued_button_mouse_exited():
	mouse_in_buy_button = false
	buy_queued_progress_button.value = 0
	#highlight_trade_button.visible = false

	if shop_loaded == false and queued_skills.get_child_count() > 0 and buy_queued_button.disabled == false:
		if queued_skills.get_child_count() <= max_card_count:

			share_var_text.text = "[right]" + str(share_stack)
	
	
	
	
var opening_price : float:
	set(value):
		opening_price = value
		var diff : float = ((current_price - opening_price) / opening_price) * 100
		diff = snappedf(diff, 0.1)
		
		if diff > 0 and diff < 999999999:
			price_var_text.text = "[right]$" + str(current_price)
		elif diff < 0:
			price_var_text.text = "[right]$" + str(current_price)
		else:
			price_var_text.text = "[right]$" + str(current_price)
			
		if current_price >= 99.98 and current_price <= 100.02:
			price_var_text.text = "[right]$100"
		
		price_var_text.text = loc_numbers(price_var_text.text)
		price_var_text.text = loc_currency(price_var_text.text)
		
		if current_price >= pow(10, 305):
			price_var_text.text = "[right]$" + str(INF)
			
		adjust_font_size(price_var_text, 25, 12, 9)
		
var week_start_price : float = 100

#var shorts_spawn_chance : float = 10
var shorts_spawned_count: int = 0

func shorts_spawn_chance() -> float:
	var base = 20
	var modifier : float = (current_price - week_start_price) / week_start_price
	modifier *= 100
	modifier /= 10
	
	
	var fin : float = base + modifier
	if prev_event_index.has(10001) == true:
		fin /= 4
	
	for x in shorts_spawned_count:
		fin /= 4
	
	
	if fin > 50:
		fin = 50
	elif fin < 2 and fin > -20:
		fin = 2
	
	if today_rework_week == victory_day/5:
		fin = 0
	
	print("SHORTS SPAWN CHANCE IS ", fin)
	return fin


func _on_buy_queued_button_pressed():
	if tokens + trade_reward >= 0 and queued_tick == 0:
		if shop_loaded == false and queued_skills.get_child_count() > 0:
			if queued_skills.get_child_count() <= max_card_count:
				if deck_display_holder.get_child_count() > 0:
					print("LOG: DECK DISPLAY CLOSED THROUGH BUY")
					deck_display_holder.get_child(0).queue_free()
					temp_chart.visible = false
				
				var totalred = 0
				var totalgreen = 0
				
				for x in queued_skills.get_children():
					if x is MySkillButton:
						if x.mycolor == "RED":
							totalred += 1
				
				if current_price > balance + negative_buy_limit and highlight_trade_button.visible == false and confirm_action == true:
					var x = load("res://UIScripts/basic_tooltip.tscn")
					var xx : basic_tooltip = x.instantiate()
					xx.mainscreen = self
					buy_button_tooltip_holder.add_child(xx)
					var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO TRADE TODAY?[/color]\n\n(YOU CAN'T AFFORD TO BUY ANY SHARES!)")
					var pos = Vector2(buy_button_tooltip_holder.global_position.x, short_queued_button.global_position.y)
					xx.setup_tooltip(desc, pos)
					highlight_trade_button.visible = true
					
					click_sfx.play()
					
					
				elif balance >= week_due_debt and short_queued_button.visible == false and highlight_trade_button.visible == false and confirm_action == true and portrait_id != 9:
					var x = load("res://UIScripts/basic_tooltip.tscn")
					var xx : basic_tooltip = x.instantiate()
					xx.mainscreen = self
					buy_button_tooltip_holder.add_child(xx)
					var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO TRADE TODAY?[/color]\n\n(YOU'VE ALREADY PASSED THE TARGET.)")
					var pos = Vector2(buy_button_tooltip_holder.global_position.x, short_queued_button.global_position.y)
					xx.setup_tooltip(desc, pos)
					highlight_trade_button.visible = true
					
					click_sfx.play()
				
				
				
				elif totalred >= (float(skill_slot) * 0.7) and highlight_trade_button.visible == false and confirm_action == true:
					var x = load("res://UIScripts/basic_tooltip.tscn")
					var xx : basic_tooltip = x.instantiate()
					xx.mainscreen = self
					buy_button_tooltip_holder.add_child(xx)
					var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO TRADE TODAY?[/color]\n\n(QUEUE SEEMS BEARISH.)")
					var pos = Vector2(buy_button_tooltip_holder.global_position.x, short_queued_button.global_position.y)
					xx.setup_tooltip(desc, pos)
					highlight_trade_button.visible = true
					
					click_sfx.play()
				
				
				
				
				else:
				
					if buy_button_tooltip_holder.get_child_count() > 0:
						for x in buy_button_tooltip_holder.get_child_count():
							buy_button_tooltip_holder.get_child(x).queue_free()
					
					highlight_trade_button.visible = false
					
					
					queued_tick = 0
					queued_passive_tick = 0
					combo_tick = 0
					queued_passive_list.clear()
					#opening_price = current_price
					
					my_cards_frame.modulate = Color(1,1,1,0.2)
					discard_queued_button.disabled = true
					skip_round_button.disabled = true
					skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
					buy_queued_button.disabled = true
					buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
					sell_queued_button.disabled = true
					short_queued_button.disabled = true
					short_queued_button.modulate = Color(0.5,0.5,0.5,1)
					
					all_cards_button.disabled = true
					discard_cards_button.disabled = true
					remaining_cards_button.disabled = true
						
					hand_mode_norm = true
					move_mode_button.disabled = true
					remove_mode_button.disabled = true
					merge_mode_button.disabled = true
					
					day_start_cash = balance
					if sell_enabled == 0 and (gain_percent < -99999999 or gain_percent > 99999999 or gain_percent == 0.00):
						day_start_cash = balance
						day_start_grand_total = balance
					else:
						day_start_grand_total = (share_stack * current_price) + balance
					tokens += trade_reward
		#			buy_queued_button.visible = false
		#			sell_queued_button.visible = true
					disable_all_skill()
					
					immediate_buy_trigger()
					
					
					
					if tutorial_enabled == true and tuto_current_step <= 13:
						pass

					else:
						await immediate_buy_end
						
						await get_tree().create_timer(0.533, true).timeout
						
						play_queued_cards()
	
	else:
		nobuy_sfx.play()


var short_reward = -5:
	set(value):
		short_reward = value
		short_reward_text.text = "[center]" + str(short_reward) + tr(" TOKENS")
		adjust_font_size(short_reward_text, 16, 8, 50)


var mouse_in_short_button = false

func _on_short_queued_button_pressed():
	if tokens + short_reward >= 0 and queued_tick == 0:
		if shop_loaded == false and queued_skills.get_child_count() > 0:
			if deck_display_holder.get_child_count() > 0:
				print("LOG: DECK DISPLAY CLOSED THROUGH BUY")
				deck_display_holder.get_child(0).queue_free()
				temp_chart.visible = false
			
			
			if queued_skills.get_child_count() <= max_card_count:
				
				if tutorial_enabled == true and tuto_current_step == 15:
					tutorial.unhighlight_nodes()
					#tutorial.highlighted_nodes.clear()
					
					tutorial.visible = false
					recursive_update_button_focus(self, 2)
				
				
				#opening_price = current_price

				
				#total_value_title.text = tr("SHORT POSITION")
				
				var totalred = 0
				var totalgreen = 0
				
				for x in queued_skills.get_children():
					if x is MySkillButton:
						if x.mycolor == "RED":
							totalred += 1
							
							
				if totalred <= (float(skill_slot) * 0.3) and highlight_short_button.visible == false and confirm_action == true:
					var x = load("res://UIScripts/basic_tooltip.tscn")
					var xx : basic_tooltip = x.instantiate()
					xx.mainscreen = self
					short_button_tooltip_holder.add_child(xx)
					var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO SHORT TODAY?[/color]\n\n(QUEUE SEEMS BULLISH.)")
					var pos = Vector2(short_button_tooltip_holder.global_position.x, short_button_tooltip_holder.global_position.y)
					xx.setup_tooltip_top_left(desc, pos)
					highlight_short_button.visible = true
					
					click_sfx.play()
				
				
				
				else:
				
					if short_button_tooltip_holder.get_child_count() > 0:
						for x in short_button_tooltip_holder.get_child_count():
							short_button_tooltip_holder.get_child(x).queue_free()
					
					highlight_short_button.visible = false
							
				
					my_cards_frame.modulate = Color(1,1,1,0.2)
					discard_queued_button.disabled = true
					skip_round_button.disabled = true
					skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
					buy_queued_button.disabled = true
					buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
					sell_queued_button.disabled = true
					short_queued_button.disabled = true
					short_queued_button.modulate = Color(0.5,0.5,0.5,1)
					
					all_cards_button.disabled = true
					discard_cards_button.disabled = true
					remaining_cards_button.disabled = true
						
					hand_mode_norm = true
					move_mode_button.disabled = true
					remove_mode_button.disabled = true
					merge_mode_button.disabled = true
					
					day_start_cash = balance
					if sell_enabled == 0 and (gain_percent < -99999999 or gain_percent > 99999999 or gain_percent == 0.00):
						day_start_cash = balance
						day_start_grand_total = balance
					else:
						day_start_grand_total = (share_stack * current_price) + balance
					
					
					tokens += short_reward
		#			buy_queued_button.visible = false
		#			sell_queued_button.visible = true
					disable_all_skill()
					
					
					
					immediate_buy_trigger(true)
					
					if tutorial_enabled == true and (tuto_current_step == 11 or tuto_current_step == 12):
						pass
					
					else:
						await immediate_buy_end
						await get_tree().create_timer(0.533, true).timeout
						play_queued_cards()
		
	else:
		nobuy_sfx.play()
		token_text.shake_hori()



func _on_short_queued_button_mouse_entered():
	mouse_in_short_button = true
#	if shop_loaded == false and queued_skills.get_child_count() > 0 and short_queued_button.disabled == false and short_reward < 0:
#		if queued_skills.get_child_count() <= max_card_count:
#
#			var amount = "[color=green]+" + format_number_big(floori((balance + negative_buy_limit) / current_price))
#
#			amount = "[color=firebrick]" + format_number_big(-floori(((balance * short_sell_lev) + negative_buy_limit) / current_price))
#
#			var x = load("res://UIScripts/basic_tooltip.tscn")
#			var xx : basic_tooltip = x.instantiate()
#			xx.mainscreen = self
#			short_button_tooltip_holder.add_child(xx)
#			var desc = tr("THIS ACTION WILL COST YOU " + str(short_reward * -1) + " TOKENS.\n\nSHORT SELLING WILL PROFIT YOU BY THE PERCENTAGE THE PRICE FALLS.")
#			var pos = Vector2(short_queued_button.global_position.x, short_queued_button.global_position.y + (short_queued_button.size.y/2))
#			xx.setup_tooltip_left(desc, pos)
#
#
#			share_var_text.text = "[right]" + str(share_stack) + "(" + str(amount) + ")"



func _on_short_queued_button_mouse_exited():
	mouse_in_short_button = false
#	if short_button_tooltip_holder.get_child_count() > 0:
#		for x in short_button_tooltip_holder.get_child_count():
#			short_button_tooltip_holder.get_child(x).queue_free()



func _on_sell_queued_button_pressed():
	if shop_loaded == false and queued_skills.get_child_count() > 0:
		if queued_skills.get_child_count() <= max_card_count:
			discard_queued_button.disabled = true
			skip_round_button.disabled = true
			short_queued_button.disabled = true
			short_queued_button.modulate = Color(0.5,0.5,0.5,1)
			skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
			buy_queued_button.disabled = true
			buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
			sell_queued_button.disabled = true
			
			remaining_sells -= 1
			disable_all_skill()
			play_queued_cards()
		
	

func _on_discard_queued_button_pressed():

			
	if queued_skills.get_child_count() <= max_card_count and queued_skills.get_child_count() != 0 and deck_display_holder.get_child_count() == 0:
		if remaining_discards > 0:
			disable_all_skill()
			remaining_discards -= 1
			
			discard_queued_button.disabled = true
			skip_round_button.disabled = true
			short_queued_button.disabled = true
			short_queued_button.modulate = Color(0.5,0.5,0.5,1)
			
			skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
			buy_queued_button.disabled = true
			buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
			sell_queued_button.disabled = true
			
			var index = 0
			for x in queued_skills.get_child_count():
				var target = queued_skills.get_child(0)
				if target is MySkillButton:
					remove_queued_skill(target)
					remove_skill(target)
				else:
					target.queue_free()
				await drawn_command
			
			
			if remaining_discards > 0 :
				discard_queued_button.disabled = false
				skip_round_button.disabled = false
				skip_round_button.modulate = Color(1, 1, 1, 1)
				short_queued_button.disabled = false
				short_queued_button.modulate = Color(1,1,1,1)
				
			buy_queued_button.disabled = false
			buy_queued_button.modulate = Color(1, 1, 1, 1)
			sell_queued_button.disabled = false
			
			await get_tree().create_timer(0.5).timeout
			
			
			enable_all_skill()
			

var trade_reward = 0:
	set(value):
		trade_reward = value
		if trade_reward >= 0:
			if trade_reward <= 1 and trade_reward >= -1:
				trade_reward_text.text = "[center]+" + str(trade_reward) + tr(" TOKEN")
			else:
				trade_reward_text.text = "[center]+" + str(trade_reward) + tr(" TOKENS")
		else:
			if trade_reward >= -1:
				trade_reward_text.text = "[center]" + str(trade_reward) + tr(" TOKEN")
			else:
				trade_reward_text.text = "[center]" + str(trade_reward) + tr(" TOKENS")

		adjust_font_size(trade_reward_text, 16, 8, 50)
		
@onready var manual_start_reward_text = $TradeScreen/MySkills/ButtonControls/ManualStartRoundButton/Control/DiscardRemainingFrame/ManualStartRewardText

var skip_reward = 10:
	set(value):
		skip_reward = value
		
		if skip_reward >= 0:
			if skip_reward <= 1:
				skip_reward_text.text = "[center]+" + str(skip_reward) + tr(" TOKEN")
				manual_start_reward_text.text = "[center]+" + str(skip_reward) + tr(" TOKEN")
			else:
				skip_reward_text.text = "[center]+" + str(skip_reward) + tr(" TOKENS")
				manual_start_reward_text.text = "[center]+" + str(skip_reward) + tr(" TOKENS")
		else:
			if skip_reward >= -1:
				skip_reward_text.text = "[center]" + str(skip_reward) + tr(" TOKEN")
				manual_start_reward_text.text = "[center]+" + str(skip_reward) + tr(" TOKEN")
			else:
				skip_reward_text.text = "[center]" + str(skip_reward) + tr(" TOKENS")
				manual_start_reward_text.text = "[center]+" + str(skip_reward) + tr(" TOKENS")
		adjust_font_size(skip_reward_text, 16, 8, 7)
		
var is_skipping = false
@onready var move_mode_button = $TradeScreen/MySkills/CardModes/move_mode_button
@onready var remove_mode_button = $TradeScreen/MySkills/CardModes/remove_mode_button
@onready var merge_mode_button = $TradeScreen/MySkills/CardModes/merge_mode_button

var mouse_in_skip_button = false
func _on_skip_round_button_mouse_entered():
	mouse_in_skip_button = true


func _on_skip_round_button_mouse_exited():
	mouse_in_skip_button = false


func _on_skip_round_button_pressed():
	if queued_tick == 0 and shop_loaded == false and queued_skills.get_child_count() > 0:
		if deck_display_holder.get_child_count() > 0:
			print("LOG: DECK DISPLAY CLOSED THROUGH SKIP")
			deck_display_holder.get_child(0).queue_free()
			temp_chart.visible = false
			
		if tutorial_enabled == true and tuto_current_step == 29:
			tutorial.unhighlight_nodes()
			tutorial.visible = false
			recursive_update_button_focus(self, 2)
			
		
		var totalred = 0
		var totalgreen = 0
		
		for x in queued_skills.get_children():
			if x is MySkillButton:
				if x.mycolor == "RED":
					totalred += 1
					
					
		if balance < week_due_debt and today_rework_day%5 == 0 and highlight_skip_button.visible == false and confirm_action == true:
			var x = load("res://UIScripts/basic_tooltip.tscn")
			var xx : basic_tooltip = x.instantiate()
			xx.mainscreen = self
			skip_button_tooltip_holder.add_child(xx)
			var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO SKIP TODAY?[/color]\n\n(THIS IS THE LAST DAY OF THE WEEK!)")
			var pos = Vector2(skip_button_tooltip_holder.global_position.x, skip_round_button.global_position.y)
			xx.setup_tooltip_top_left(desc, pos)
			highlight_skip_button.visible = true
			
			click_sfx.play()
		
		
		
		elif balance < week_due_debt and totalred <= (float(skill_slot) * 0.3) and highlight_skip_button.visible == false and confirm_action == true:
			var x = load("res://UIScripts/basic_tooltip.tscn")
			var xx : basic_tooltip = x.instantiate()
			xx.mainscreen = self
			skip_button_tooltip_holder.add_child(xx)
			var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO SKIP TODAY?[/color]\n\n(QUEUE SEEMS BULLISH.)")
			var pos = Vector2(skip_button_tooltip_holder.global_position.x, skip_round_button.global_position.y)
			xx.setup_tooltip_top_left(desc, pos)
			highlight_skip_button.visible = true
			
			click_sfx.play()
		
		
		
		else:
		
			if skip_button_tooltip_holder.get_child_count() > 0:
				for x in skip_button_tooltip_holder.get_child_count():
					skip_button_tooltip_holder.get_child(x).queue_free()
			
			highlight_skip_button.visible = false
					
			queued_tick = 0
			queued_passive_tick = 0
			combo_tick = 0
			combo_cards.clear()
			queued_passive_list.clear()
			
			my_cards_frame.modulate = Color(1,1,1,0.2)
			
			format_new_log(tr("SKIPPING DAY..."))
			#opening_price = current_price
			
			skip_round_button.disabled = true
			skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
			short_queued_button.disabled = true
			short_queued_button.modulate = Color(0.5,0.5,0.5,1)
			buy_queued_button.disabled = true
			buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
			
			all_cards_button.disabled = true
			discard_cards_button.disabled = true
			remaining_cards_button.disabled = true
			
			hand_mode_norm = true
			move_mode_button.disabled = true
			remove_mode_button.disabled = true
			merge_mode_button.disabled = true
			
			tokens += skip_reward
			is_skipping = true
			
			await get_tree().create_timer(0.533, true).timeout
			
			play_queued_cards()


func play_queued_cards():
	var n = 0
	var tickstoadd = 0
	var prev_id = 0
	
	trade_phase_start.emit()
	
#	queued_tick = 0
#	queued_passive_tick = 0
#	queued_passive_list.clear()
#	current_queue_skill = null
	
	for x in queued_skills.get_child_count():
		var target = queued_skills.get_child(n)
		if target is MySkillButton:
			tickstoadd += ItemDic.norm_items[str(target.myindex)]["cost"]
			n += 1
	
	
	queued_tick = tickstoadd
	
	play_next_skill()
	
	is_play_queued = true


var current_queue_skill : MySkillButton

@onready var log_text = $TradeScreen/ChartPanel/LogContainer/LogText

var new_log : RichTextLabel
var prev_log : String = ""



func format_new_log(text: String, bold = false):
	if prev_log == "" or  prev_log.begins_with("AWAITING") == true or prev_log.begins_with("PLAYING") == true or prev_log.begins_with("CORRECTING") == true or prev_log.begins_with("BOUGHT") == true or prev_log.begins_with("SOLD") == true or prev_log.begins_with("TRIGGERED") == true or prev_log.begins_with("MARKET") == true or prev_log.begins_with("MARKET") == true:
		
		if new_log != null:
			new_log.visible = false
			new_log.queue_free()
		
		prev_log = text
		
		new_log = log_text.duplicate()
		log_text.add_sibling(new_log)
		
		new_log.visible = true
		var newtext : String
#		if bold == true:
#			newtext += "[font_size=20]"
#
		newtext += "[center]" + text
		new_log.text = newtext
		
		new_log.custom_minimum_size.y = 30
		
		adjust_font_size(new_log, 20, 8)
		
		var size_tween = self.create_tween()
		size_tween.tween_property(new_log, "visible_ratio", 1, 0.7)
		
		print("///LOG: TODAY IS DAY ", str(today_rework_day))
		print("///LOG: FULL DECK IS ", str(full_deck))
		print("///LOG: PASSIVES ARE ", str(all_passive_indexes))
		print("///LOG: ", text)
		#var temptext_tween = self.create_tween()
		#await temptext_tween.tween_property(new_log, "modulate:a", 0.8, 10).finished
		#new_log.queue_free()
		
	else:
		prev_log = ""
	

@onready var cash_perk_sfx = $SFX/Node/CashPerkSfx
@onready var combo_sfx = $SFX/Node/ComboSfx
@onready var combo_sfx_3 = $SFX/Node/ComboSfx3
@onready var combo_sfx_2 = $SFX/Node/ComboSfx2

var combo_cards : Array[MySkillButton]
var combo_count = 0

func play_next_skill(not_skill = false):
	#LOAD 1ST BAR
	if not_skill == true:
		pass
	elif current_queue_skill == null:
#		queued_tick = 0
#		queued_passive_tick = 0
#		queued_passive_list.clear()
#		current_queue_skill = null
	
		print("&&&&&& NULL")
		current_queue_skill = queued_skills.get_child(0)
		current_queue_skill_set.emit()
		current_queue_skill._on_pressed_gen_chart()
	else:
		#TRIGGER FIRST OR LATER BAR
		
		print("&&&&&& ", current_queue_skill)
		for x in all_passive_buttons:
			if x.myindex == 2058:
				if current_queue_skill.has_triggered_for == 0 and x.stack == current_queue_skill.get_index():
					current_queue_skill.remaining_repeat_count += x.perk_count * 2
					
		var c = Callable(ItemDic, "on_visible_trigger_" + str(current_queue_skill.myindex))
		#THIS IS FOR BUTTON ANIMATION, STACK UPDATE, ETC.
		c.call(self, current_queue_skill)
		
		hand_sequence_ended.emit()
		
		
		var index = current_queue_skill.get_index() + 1
		var n = 2
		
		if queued_skills.get_child_count() >= index + 1:
			if current_queue_skill.get_index() != 0:
				#BELOW IS FOR COMBO BASED ON COLOR
#				var sum : int = 0
#				#IF THE NEXT CARD DOES NOT HAVE THE CHECKING ID:
#				if queued_skills.get_child(index).mycolor != "NULL" and queued_skills.get_child(index).mycolor != current_queue_skill.mycolor and current_queue_skill.has_repeated == false:
#					n = 2
#					#SUM = HOW MANY CARDS ARE IN COMBO
#					combo_cards.clear()
#
#					while queued_skills.get_child(index-n).mycolor == current_queue_skill.mycolor and n <= index:
#						if queued_skills.get_child(index-n).mycolor == current_queue_skill.mycolor and n <= index:
#							combo_cards += [queued_skills.get_child(index-n)]
#
#						n+=1
#						sum += 1
#
#						#print("///CURRENTLY CHECKING " + str(current_queue_skill.id[idindex]))
#						#print("///CURRENTLY CHECKING 2 " + str(sum))
#					if sum == 4:
#						five_row.emit()
#
#					if sum >= min_cards_for_combo:
#					#if n-2 >= min_cards_for_combo: 
#						combo_cards += [current_queue_skill]
#						current_queue_skill.has_repeated = true
##						combo_triggered.emit()
##						combo_sfx.play()
#						n -= 1
#
#						#RETRIGGER COMBO
#						#ADD QUEUED TICKS AND ROLL BACK QUEUED CARD TO FIRST IN COMBO
#						#queued_tick += sum
#						combo_triggered.emit()
#						queued_tick += n-1
#						current_queue_skill = queued_skills.get_child(index-n)
#						current_queue_skill.remaining_repeat_count += 1
#
#						combo_tick += 1
#
#
#
#
#						#TOKEN COMBO
##						combo_triggered.emit()
##						combo_tick += 1
#
#
#					else:
#						combo_cards.clear()
				#BELOW IS COMBO BASED ON TYPE
				#FOR EACH TAG THE CARD HAS:
				var idindex = 0
				for v in current_queue_skill.id.size():
					n = 2
					var sum : int = 0
					if current_queue_skill.id.size() > idindex:

						#IF THE NEXT CARD DOES NOT HAVE THE CHECKING ID:
						if queued_skills.get_child(index).id.has(current_queue_skill.id[idindex]) == false and current_queue_skill.has_repeated == false:


							#SUM = HOW MANY CARDS ARE IN COMBO
							combo_cards.clear()
							while queued_skills.get_child(index-n).id.has(current_queue_skill.id[idindex]) == true and n <= index:
								combo_cards += [queued_skills.get_child(index-n)]
								n+=1
								sum += 1
								#print("///CURRENTLY CHECKING " + str(current_queue_skill.id[idindex]))
								#print("///CURRENTLY CHECKING 2 " + str(sum))
							if sum == 4:
								five_row.emit()

							if sum >= min_cards_for_combo:
							#if n-2 >= min_cards_for_combo:
								combo_cards += [current_queue_skill]
								current_queue_skill.has_repeated = true
								combo_triggered.emit()
								#combo_sfx.play()
								n -= 1

								#ADD QUEUED TICKS AND ROLL BACK QUEUED CARD TO FIRST IN COMBO
								#queued_tick += sum
								queued_tick += n-1
								current_queue_skill = queued_skills.get_child(index-n)
								current_queue_skill.remaining_repeat_count += 1
								
								combo_tick += 1
								
								break
							else:
								combo_cards.clear()
								
						idindex += 1
		
		else:
			n = 2
			#BELOW FOR COLOR BASED COMBO
#			var idindex = 0
#
#			var sum : int = 0
#
#			if current_queue_skill.has_repeated == false:
#
#				combo_cards.clear()
#
#				while index-n >= 0 and queued_skills.get_child(index-n).mycolor != "NULL" and queued_skills.get_child(index-n).mycolor == current_queue_skill.mycolor:
#					if index-n >= 0 and queued_skills.get_child(index-n).mycolor != "NULL" and queued_skills.get_child(index-n).mycolor == current_queue_skill.mycolor:
#						combo_cards += [queued_skills.get_child(index-n)]
#
#					n+=1
#					sum += 1
#					print("REMAINING REPEAT IS " + str(current_queue_skill.remaining_repeat_count))
#
#				if sum == 4:
#					five_row.emit()
#
#				#COMBO IF 3 OR MORE CARDS ARE IN A ROW
#				if sum >= min_cards_for_combo:
#					combo_cards += [current_queue_skill]
#					current_queue_skill.has_repeated = true
#
#
#
#
#					combo_triggered.emit()
##					combo_sfx.play()
#					n -= 1
#
#					#already_triggered_skill = current_queue_skill
#					queued_tick += sum
#					current_queue_skill = queued_skills.get_child(index-n)
#					current_queue_skill.remaining_repeat_count += 1
#					combo_tick += 1
#
#				else:
#					combo_cards.clear()
			#BELOW FOR TYPE BASED COMBO
			var idindex = 0
			for v in current_queue_skill.id.size():

				n = 2
				var sum : int = 0

				if current_queue_skill.id.size() > idindex:
					if current_queue_skill.has_repeated == false:
						
						combo_cards.clear()

						while index-n >= 0 and queued_skills.get_child(index-n).id.has(current_queue_skill.id[idindex]) == true:
							combo_cards += [queued_skills.get_child(index-n)]
							n+=1
							sum += 1
							print("REMAINING REPEAT IS " + str(current_queue_skill.remaining_repeat_count))

						if sum == 4:
							five_row.emit()

						#COMBO IF 3 OR MORE CARDS ARE IN A ROW
						if sum >= min_cards_for_combo:
							combo_cards += [current_queue_skill]
							current_queue_skill.has_repeated = true
							combo_triggered.emit()
							#combo_sfx.play()
							n -= 1

							#already_triggered_skill = current_queue_skill
							queued_tick += sum
							current_queue_skill = queued_skills.get_child(index-n)
							current_queue_skill.remaining_repeat_count += 1
							
							combo_tick += 1
							
							break
							
							
							
						else:
							combo_cards.clear()
						

					idindex += 1
					
					
					
		
		card_triggered.emit()
			
		if current_queue_skill.id.has(0):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				bull_type_triggered.emit()
		
		if current_queue_skill.id.has(1):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				bear_type_triggered.emit()

		if current_queue_skill.id.has(3):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				bird_type_triggered.emit()
		
		if current_queue_skill.id.has(4):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				investor_type_triggered.emit()
				
		if current_queue_skill.id.has(6):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				pharma_type_triggered.emit()
		
		if current_queue_skill.id.has(7):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				glitch_type_triggered.emit()
				
		if current_queue_skill.id.has(8):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				if current_queue_skill.myindex != 2132:
					monkey_type_triggered.emit()
		
		if current_queue_skill.id.has(9):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				junk_type_triggered.emit()
		
		if current_queue_skill.id.has(11):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				ideology_type_triggered.emit()
				
		if current_queue_skill.id.has(12):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				tool_type_triggered.emit()
				
		if current_queue_skill.id.has(13):
			if current_queue_skill.remove_queued == false and current_queue_skill.deactivate == false and current_queue_skill.long_deactivate == false:
				authority_type_triggered.emit()
				
				
		if queued_skills.get_child_count() == 1:
			one_card_played.emit()
		
		
		
		if current_queue_skill.get_index() == 0:
			if current_queue_skill.remaining_repeat_count == 0:
				first_card_finished_trigger.emit()
		
		if current_queue_skill.mycolor == "RED":
			if current_queue_skill.remaining_repeat_count == 0:
				red_card_trigger.emit()
		
		if current_queue_skill.mycolor == "GREEN":
			if current_queue_skill.remaining_repeat_count == 0:
				green_card_trigger.emit()

		if current_queue_skill.get_index() == 7:
			if current_queue_skill.remaining_repeat_count == 0:
				eighth_card_finished_trigger.emit()
		if current_queue_skill.get_index() == 8:
			if current_queue_skill.remaining_repeat_count == 0:
				ninth_card_finished_trigger.emit()
		if current_queue_skill.get_index() == 9:
			if current_queue_skill.remaining_repeat_count == 0:
				tenth_card_finished_trigger.emit()
		
		
		if current_queue_skill.get_index() == skill_slot - 5:
			if current_queue_skill.remaining_repeat_count == 0:
				fifth_last_card_finished_trigger.emit()
				
		if current_queue_skill.get_index() == skill_slot - 4:
			if current_queue_skill.remaining_repeat_count == 0:
				fourth_last_card_finished_trigger.emit()
				
				
		if current_queue_skill.get_index() == skill_slot - 3:
			if current_queue_skill.remaining_repeat_count == 0:
				third_last_card_finished_trigger.emit()
				
		if current_queue_skill.get_index() == skill_slot - 2:
			if current_queue_skill.remaining_repeat_count == 0:
				sec_last_card_finished_trigger.emit()
				
		if current_queue_skill.get_index() == skill_slot - 1:
			if current_queue_skill.remaining_repeat_count == 0:
				last_card_finished_trigger.emit()
		
		
		
		
		
		if current_queue_skill.get_index() == 9:
			var i = 0
			var combo_is = true
			for x in queued_skills.get_child_count():
				if queued_skills.get_child(i) is MySkillButton:
					if queued_skills.get_child(i).myindex != current_queue_skill.myindex:
						combo_is = false
						i += 1
			
			if combo_is == true:
				ten_copies_in_queue.emit()
				
			
		#CHECK PASSIVE
		#INSIDE, WE CHOOSE NEXT BAR TO LOAD DATA
		
		#sort_queue_passives()
		if current_queue_skill.remaining_repeat_count <= 0:
			var tindex = current_queue_skill.get_index() + 1
			if queued_skills.get_child_count() < tindex + 1:
				final_card_triggered.emit()
				print("final_card_triggered EMITTED!")
				
		if queued_passive_list.size() == 0:
			play_next_skill2()


#MINIMUM CARDS NEEDED FOR COMBO IS mincardsforcombo + 1
var min_cards_for_combo = 4:
	set(value):
		min_cards_for_combo = value
		
		if min_cards_for_combo <= 1:
			min_cards_for_combo = 1

func play_next_skill2():

	
	var index = current_queue_skill.get_index() + 1
	
	
	#CHECKING COMBO IN GENERAL
#	if queued_skills.get_child_count() >= index + 1:
#		if current_queue_skill.id != queued_skills.get_child(index).id and current_queue_skill.has_repeated == false:
#			var n = 2
#			current_queue_skill.has_repeated = true
#
#			#COMBO POSSIBLE IF CURRENT QUEUE != FIRST IN QUEUE
#
#			if current_queue_skill.get_index() != 0:
#				var sum : int = 0
#				#SUM = HOW MANY CARDS ARE IN COMBO
#				while current_queue_skill.id == queued_skills.get_child(index-n).id and n <= index:
#					n+=1
#					sum += 1
#					print("REMAINING REPEAT IS " + str(current_queue_skill.remaining_repeat_count))
#
#				if sum == 4:
#					five_row.emit()
#
#
#
#				#COMBO IF 3 OR MORE CARDS ARE IN A ROW
#				if sum >= min_cards_for_combo: 
#
#					print("ADDING REPEATS AS " + str(current_queue_skill.mydictkey))
#					#current_queue_skill.remaining_repeat_count = 1
#
#					n -= 1
#
#					#ADD QUEUED TICKS AND ROLL BACK QUEUED CARD TO FIRST IN COMBO
#					queued_tick += sum
#					current_queue_skill = queued_skills.get_child(index-n)
#					current_queue_skill.remaining_repeat_count += 1
#
#
#
#	#CHECKING COMBO IF LAST IN QUEUE
#	elif current_queue_skill.has_repeated == false:
#		var n = 2
#		var sum : int = 0
#		current_queue_skill.has_repeated = true
#
#		while index-n >= 0 and current_queue_skill.id == queued_skills.get_child(index-n).id:
#			n+=1
#			sum += 1
#			print("REMAINING REPEAT IS " + str(current_queue_skill.remaining_repeat_count))
#
#		if sum == 4:
#			five_row.emit()
#
#		#COMBO IF 3 OR MORE CARDS ARE IN A ROW
##		if sum >= min_cards_for_combo: 
##
##			print("ADDING REPEATS AS " + str(current_queue_skill.mydictkey))
##			#current_queue_skill.remaining_repeat_count = 1
##
##			n -= 1
##
##			#ADD QUEUED TICKS AND ROLL BACK QUEUED CARD TO FIRST IN COMBO
##			queued_tick += sum
##			current_queue_skill = queued_skills.get_child(index-n)
##			current_queue_skill.remaining_repeat_count += 1
##
##
			
	#CHECK IF 'WHIPSAW' UPGRADE EXISTS
#	if current_queue_skill.tags.has("5") and current_queue_skill.tag2_done == false:
#		if current_queue_skill.get_index() != 0:
#			if current_queue_skill.brand != queued_skills.get_child(index-2).brand:
#				current_queue_skill.remaining_repeat_count += current_queue_skill.tags["5"]
#				current_queue_skill.tag2_done = true
#
	
	
	
	#REPEAT ON COMBO
	
	#IF REPEAT COUNT EXISTS, QUEUE SKILL REMAINS THE SAME
	if current_queue_skill.remaining_repeat_count > 0:
		queued_tick += 1
		current_queue_skill.remaining_repeat_count -= 1
		#newday_animation.play("NewPhase")
	
		
	elif queued_skills.get_child_count() >= index + 1:
		#IF NEXT QUEUED SKILL EXISTS, NEXT QUEUED SKILL = NEXT SKILL
		#current_queue_skill.write_log()
		current_queue_skill = queued_skills.get_child(index)
	else:
		#IF NEXT QUEUED SKILL DOES NOT EXIST, EXIT THE LOOP
		#current_queue_skill.write_log()
		
		all_skills_finished_triggering.emit()
		
		current_queue_skill = null
		
		
		
	#ALL THE SEQUENCE ABOVE IS MERELY TO CHOOSE WHAT SKILL TO PLAY NEXT
	if current_queue_skill != null:
		#IF LOOP HAS NOT FINISHED, PLAY NEXT SKILL
		#THIS GENERATES NEXT SLOT (I GUESS I MEANT TICK?)
		current_queue_skill._on_pressed_gen_chart()

	else:
		#print("QUUUUUUUUUUUUUUUUUUUEEEEEE0")
		
		
#		if phase_is_buy == true:
#			#FINISH TRIGGERING CARDS AND MOVE ON TO BUYING
#			buy_trigger()
#		else:
#			#...OR ALTERNATIVELY, SELLING
#			sell_trigger()
		
		if short_sell_is > 0 or portrait_id == 2 or portrait_id == 9 or cus_short_sell == true:

			total_value_title.text = tr("ASSETS / SHORT POSITION")
				
		else:
			total_value_title.text = tr("ASSETS")
		
		if tutorial_enabled == true and tuto_current_step == 14:
			tuto_current_step += 1
			tuto_next.visible = true
			#tuto_body.visible = true
			
		else:
			#PHASES UNITED IN ONE AFTER REWORK
			#NOW, SELL ONLY AS BUY HAPPENS ON BUTTON CLICK
			if share_stack != 0 and sell_enabled == 1:
				await get_tree().create_timer(1.0).timeout
				sell_trigger()
				
			#THIS ELIF EXISTS FOR ONESHOT EVENT ONLY
			elif sell_enabled == 0 and today_rework_day%5 == 0:
				await get_tree().create_timer(1.0).timeout
				sell_trigger()
				
			else:
				await get_tree().create_timer(0.25).timeout
				end_skill_play()
				is_skipping = false


#1 = true
#0 = false
var sell_enabled = 1

func show_combos_visually():
	var qq = 0
	var no_dummies = true
	for x in queued_skills.get_child_count():
		if queued_skills.get_child(qq) is MySkillButton:
			pass
		else:
			no_dummies = false
			
		qq += 1
	
	var target_skill : MySkillButton
	qq = 0
	
	if no_dummies == true:
		for x in queued_skills.get_child_count():
			target_skill = queued_skills.get_child(qq)
			
			var index = target_skill.get_index() + 1
			
			#FOR COLOR BASED COMBO
			#CHECKING COMBO IN GENERAL
			
			target_skill.skill_shine
			
			var shine_shader = target_skill.skill_shine
			shine_shader.set("shader_parameter/speed" , 0.7/Engine.time_scale)
			
			if queued_skills.get_child_count() >= index + 1:
				#FOR COLOR BASED COMBO
#				#IF LAST SKILL IN COMBO = IF NEXT SKILL DOESNT HAVE THE SAME TYPE
#				if queued_skills.get_child(index).mycolor != "NULL" and queued_skills.get_child(index).mycolor != target_skill.mycolor:
#					var n = 2
#
#					#COMBO POSSIBLE IF CURRENT QUEUE != FIRST IN QUEUE
#					if target_skill.get_index() != 0:
#						var sum : int = 0
#						#SUM = HOW MANY CARDS ARE IN COMBO
#						#WHILE PREV CARD HAS THE CHECKING TYPE
#						while queued_skills.get_child(index-n).mycolor == target_skill.mycolor and n <= index:
#							#queued_skills.get_child(index-n).skill_shine.visible = true
#							sum += 1
#							n += 1
#
#						n = 2
#
#						if sum >= min_cards_for_combo:
#							target_skill.skill_shine.visible = true
#
#							while queued_skills.get_child(index-n).mycolor == target_skill.mycolor and n <= index:
#								queued_skills.get_child(index-n).skill_shine.visible = true
#								n += 1
			
			
				#FOR TYPE BASED COMBO
				#CHECK FOR EACH typeID
				var idindex = 0
				for v in target_skill.id.size():
					#IF LAST SKILL IN COMBO = IF NEXT SKILL DOESNT HAVE THE SAME TYPE
					if queued_skills.get_child(index).id.has(target_skill.id[idindex]) == false:
						var n = 2

						#COMBO POSSIBLE IF CURRENT QUEUE != FIRST IN QUEUE
						if target_skill.get_index() != 0:
							var sum : int = 0
							#SUM = HOW MANY CARDS ARE IN COMBO
							#WHILE PREV CARD HAS THE CHECKING TYPE
							while queued_skills.get_child(index-n).id.has(target_skill.id[idindex]) == true and n <= index:
								#queued_skills.get_child(index-n).skill_shine.visible = true
								sum += 1
								n += 1

							n = 2

							if sum >= min_cards_for_combo:
								target_skill.skill_shine.visible = true

								while queued_skills.get_child(index-n).id.has(target_skill.id[idindex]) == true and n <= index:
									queued_skills.get_child(index-n).skill_shine.visible = true
									n += 1

					idindex += 1
			
			else:
#				var idindex = 0
#
#				for v in target_skill.id.size():
#					var n = 2
#
#					#COMBO POSSIBLE IF CURRENT QUEUE != FIRST IN QUEUE
#					if target_skill.get_index() != 0:
#						var sum : int = 0
#						#SUM = HOW MANY CARDS ARE IN COMBO
#						while queued_skills.get_child(index-n).mycolor != "NULL" and queued_skills.get_child(index-n).mycolor == target_skill.mycolor and n <= index:
#							#queued_skills.get_child(index-n).skill_shine.visible = true
#							sum += 1
#							n += 1
#
#						n = 2
#						if sum >= min_cards_for_combo:
#							target_skill.skill_shine.visible = true
#
#							while queued_skills.get_child(index-n).mycolor != "NULL" and n <= index and queued_skills.get_child(index-n).mycolor == target_skill.mycolor:
#								queued_skills.get_child(index-n).skill_shine.visible = true
#								n += 1
#
#					idindex += 1
				
				#TYPE BASED COMBO
				var idindex = 0

				for v in target_skill.id.size():
					var n = 2

					#COMBO POSSIBLE IF CURRENT QUEUE != FIRST IN QUEUE
					if target_skill.get_index() != 0:
						var sum : int = 0
						#SUM = HOW MANY CARDS ARE IN COMBO
						while queued_skills.get_child(index-n).id.has(target_skill.id[idindex]) == true and n <= index:
							#queued_skills.get_child(index-n).skill_shine.visible = true
							sum += 1
							n += 1

						n = 2
						if sum >= min_cards_for_combo:
							target_skill.skill_shine.visible = true

							while n <= index and queued_skills.get_child(index-n).id.has(target_skill.id[idindex]) == true:
								queued_skills.get_child(index-n).skill_shine.visible = true
								n += 1

					idindex += 1
					
			qq += 1
			
func hide_combos_visualy():
	var qq = 0
	var no_dummies = true
	for x in queued_skills.get_child_count():
		if queued_skills.get_child(qq) is MySkillButton:
			queued_skills.get_child(qq).skill_shine.visible = false
			
		qq += 1
		
signal immediate_buy_end

var negative_buy_limit : float = 0

var short_sell_is = 0:
	set(value):
		if value > 0 and short_sell_is == 0:
			if shop_loaded == true:
				short_transition_queued = true
			else:
				button_animation_player.play("trade_short_anim")
		elif short_sell_is > 0 and value == 0:
			if shop_loaded == true:
				short_transition_queued = true
			else:
				button_animation_player.play("trade_short_anim")
			
		short_sell_is = value
		
		
var short_transition_queued = false
@onready var button_animation_player = $TradeScreen/MySkills/ButtonControls/ButtonAnimationPlayer




@onready var asset_frame_bone = $TradeScreen/Control/AssetFrameBone
@onready var total_value_title = $TradeScreen/Control/AssetFrameBone/TotalValueTitle
@onready var shorts_tooltip = $TradeScreen/Control/AssetFrameBone/ShortsTooltip


var pickers_enabled = 0
var restructuring_enabled = 0
var marked_slot_2058: int = 9999

func event_pickers_setup():
	
	hide_combos_visualy()
	show_combos_visually()
	
	if all_passive_indexes.has(2058) and marked_slot_2058 != 9999:
		for x in queued_skills.get_children():
			if x is MySkillButton:
				if x.get_index() == marked_slot_2058:
					x.conditional_arrow.visible = true
				else:
					x.conditional_arrow.visible = false
					
	if pickers_enabled > 0:
		var pickercount: float  = queued_skills.get_child_count()
		pickercount = floori(pickercount/2)
		
		var n = 0
		#n = 0~4
		while n < pickercount:
			var target = queued_skills.get_child(n)
			if target is MySkillButton:
				target.long_deactivate = true
			
			n += 1
		
		while n < queued_skills.get_child_count():
			
			var target = queued_skills.get_child(n)
			if target is MySkillButton:
				target.long_deactivate = false
			
			n += 1
	
	if restructuring_enabled > 0:
		
		
		var n = 0
		#n = 0~4
		
		
		while n < queued_skills.get_child_count():
			
			var target = queued_skills.get_child(n)
			if target is MySkillButton:
				target.long_deactivate = false
			
			n += 1
			
		n = 1
		
		var target = queued_skills.get_child(queued_skills.get_child_count()-n)
		
		var found_last_green = false
		var found_last_red = false
		
		while n <= queued_skills.get_child_count() and found_last_green == false:
			target = queued_skills.get_child(queued_skills.get_child_count()-n)
			if target is MySkillButton:
				if target.mycolor == "GREEN":
					target.long_deactivate = true
					found_last_green = true
					
			n += 1
		
		n = 1
		while n <= queued_skills.get_child_count() and found_last_red == false:
			target = queued_skills.get_child(queued_skills.get_child_count()-n)
			if target is MySkillButton:
				if target.mycolor == "RED":
					target.long_deactivate = true
					found_last_red = true
			
			n += 1
	
	

	for x in queued_skills.get_children():
		if x is MySkillButton:
			#x.conditional_viewer.visible = true
			if ItemDic.check_condition(self, x) == true:
				x.conditional_viewer.visible = true
			else:
				x.conditional_viewer.visible = false


	#save()

func is_playing_thehand():
	total_value_title.text = tr("ASSETS / SHORT POSITION")
	shorts_tooltip.global_position.x = total_value_title.global_position.x + total_value_title.get_content_width() + 15
	shorts_tooltip.visible = true
	
func short_sell_transition():
	if short_sell_is > 0:

		#deal_button_text.text = tr("[center][shake]SHORT")
		total_value_title.text = tr("ASSETS / SHORT POSITION")
			
			
		shorts_tooltip.global_position.x = total_value_title.global_position.x + total_value_title.get_content_width() + 15
		shorts_tooltip.visible = true
		
		short_queued_button.visible = true
		skip_round_button.visible = false
		
#
#		total_value_title.add_theme_color_override("default_color", Color.html("80adff"))
#		asset_frame_bone.default_color = Color.html("80adff")
#
#
#		var new1 : StyleBoxTexture = buy_queued_button.get("theme_override_styles/normal")
#		new1.modulate_color = Color.html("005eff")
#
#		var new2 : StyleBoxTexture = buy_queued_button.get("theme_override_styles/hover")
#		new2.modulate_color = Color.html("3c7fff")
#
#		var new3 : StyleBoxTexture = buy_queued_button.get("theme_override_styles/pressed")
#		new3.modulate_color = Color.html("0044bd")
#
#		var new4 : StyleBoxTexture = buy_queued_button.get("theme_override_styles/disabled")
#		new4.modulate_color = Color.html("005eff")
#
#
#		deal_button_text.add_theme_color_override("default_color", Color.html("a8feff"))
#		trade_reward_text.add_theme_color_override("default_color", Color.html("3cecfa"))
#		deal_remaining_frame.self_modulate = Color.html("21008f")
#
			
	else:

		deal_button_text.text = tr("[center]TRADE")
		total_value_title.text = tr("ASSETS")
		shorts_tooltip.visible = false
		adjust_font_size_multline(deal_button_text, 32, 8, 7, 35)
		
		short_queued_button.visible = false
		skip_round_button.visible = true
		
#		total_value_title.add_theme_color_override("default_color", Color.html("8eff65"))
#		asset_frame_bone.default_color = Color.html("4fc978")
#
#		var new1 : StyleBoxTexture = buy_queued_button.get("theme_override_styles/normal")
#		new1.modulate_color = Color.html("009f3c")
#
#		var new2 : StyleBoxTexture = buy_queued_button.get("theme_override_styles/hover")
#		new2.modulate_color = Color.html("00cb4f")
#
#		var new3 : StyleBoxTexture = buy_queued_button.get("theme_override_styles/pressed")
#		new3.modulate_color = Color.html("006322")
#
#		var new4 : StyleBoxTexture = buy_queued_button.get("theme_override_styles/disabled")
#		new4.modulate_color = Color.html("009f3c")
#
#
#		deal_button_text.add_theme_color_override("default_color", Color.html("a8feae"))
#		trade_reward_text.add_theme_color_override("default_color", Color.html("3cec5e"))
#		deal_remaining_frame.self_modulate = Color.html("20772f")
#

func _on_shorts_tooltip_mouse_entered():
	var x = load("res://UIScripts/basic_tooltip.tscn")
	var xx : basic_tooltip = x.instantiate()
	xx.mainscreen = self
	shorts_tooltip.add_child(xx)
	var desc = tr("[b]HOW SHORT SELLING WORKS:[/b]\n\nSHORT SELLING FLIPS AROUND TRADING ORDER.\n\nYOU SELL THE SHARES FIRST, AND BUY THEM BACK AFTER THE CARDS TRIGGER.\nIF THE PRICE FALLS IN BETWEEN, THAT BECOMES YOUR PROFIT.")
	var pos = Vector2(shorts_tooltip.global_position.x + (shorts_tooltip.size.x/2), shorts_tooltip.global_position.y)
	xx.setup_tooltip(desc, pos)
	

func _on_shorts_tooltip_mouse_exited():
	if shorts_tooltip.get_child_count() > 0:
		for x in shorts_tooltip.get_child_count():
			shorts_tooltip.get_child(x).queue_free()


var short_sell_lev : float = 0

func immediate_buy_trigger(temp_shorting_now = false):
	
	
	var amount : float = floorf((balance + negative_buy_limit) / current_price)
	if tutorial_enabled == true and tuto_current_step == 11:
		disable_all_skill()
		await get_tree().create_timer(0.5).timeout
		if enable_flash == true:
			newday_animation.play("NewPhase")
		else:
			newday_animation.play("NewPhase_noflash")
			
			
		buy_stock_audio.play()
		tuto_current_step += 1
	
	else:
		if tutorial_enabled == true and tuto_current_step == 12:

			#tutorial.highlighted_nodes.clear()
			
			tuto_body.visible = false
			var timeforbuy = 1.1
			while balance >= current_price:
				await get_tree().create_timer(timeforbuy * Engine.time_scale).timeout
				
				share_stack += 1
				balance -= current_price
				
				total_assets = float(((float(asset_modifier) + float(share_stack)) * float(current_price)))
			
				buy_price = float(current_price)
				bought_amount = float(amount) * float(current_price)
				
				var current_total : float = float(total_assets) + float(balance)
				gain_percent = ((float(current_total) - float(day_start_grand_total)) / float(day_start_grand_total)) * 100.0
				
				timeforbuy -= 0.1

			
		else:
			
			disable_all_skill()
			await get_tree().create_timer(0.5).timeout
			if enable_flash == true:
				newday_animation.play("NewPhase")
			else:
				newday_animation.play("NewPhase_noflash")
			buy_stock_audio.play()
			
			
			if balance != INF and balance != NAN:
				if temp_shorting_now == true:
					
					amount = -1.0 * floorf(float((float((float(balance) * float(short_sell_lev))) + float(negative_buy_limit)) / current_price))
					print("ammmmmount ", amount)
			
			else:
				amount = 0
			
			share_stack += float(amount)
			balance -= float(amount) * float(current_price)
			
			total_assets = float(((float(asset_modifier) + float(share_stack)) * float(current_price)))
			
			buy_price = float(current_price)
			bought_amount = float(amount) * float(current_price)
			
			var current_total : float = float(total_assets) + float(balance)
			gain_percent = ((float(current_total) - float(day_start_grand_total)) / float(day_start_grand_total)) * 100.0

		
		
		var temla = tr("BOUGHT XXX SHARES!")
		temla = temla.replace("XXX", str(format_number_big(float(amount))))
		format_new_log(temla, true) # TRANSLATORS: CONTEXT HERE IS 'BOUGHT XXX NUMBER OF SHARES'
		
		
		queued_time = 0.533 * queued_time_mult
		
		if tutorial_enabled == true and tuto_current_step == 12:
			tuto_current_step += 1
			tuto_next.visible = true
			
		else:
			immediate_buy_end.emit()
	
func buy_trigger():
	disable_all_skill()
	await get_tree().create_timer(0.5).timeout
	
	var amount : float = floorf(balance / current_price)
	
	share_stack += amount
	balance -= amount * current_price
	
	total_assets = (asset_modifier + share_stack) * current_price
	buy_price = current_price
	bought_amount = amount * current_price
	
	var current_total = balance + total_assets
	gain_percent = ((current_total - day_start_grand_total) / day_start_grand_total) * 100
	
	if enable_flash == true:
		newday_animation.play("NewPhase")
	else:
		newday_animation.play("NewPhase_noflash")
	buy_sfx.play()
	
	var temla = tr("BOUGHT XXX SHARES!")
	temla = temla.replace("XXX", str(amount))
	format_new_log(temla, true) # TRANSLATORS: CONTEXT HERE IS 'BOUGHT XXX NUMBER OF SHARES'
	
	
#	buy_queued_button.visible = false
#	sell_queued_button.visible = true
	
	phase_is_buy = false
	
	queued_time = 0.533 * queued_time_mult

	end_skill_play()

func sell_trigger():
	disable_all_skill()
	skill_play_finished_pre_sell.emit()
	await get_tree().create_timer(0.5).timeout
	
	
	
	if gain_percent > 0:
		var temp = tr("SOLD FOR +XXX% !!!")
		
		if short_sell_is > 0:
			temp = tr("TRADED FOR +XXX%!!!")
		
		temp = temp.replace("XXX", str(gain_percent))
		format_new_log(temp, true)
	else:
		var temp = tr("SOLD FOR XXX% !!!")
		
		if short_sell_is > 0:
			temp = tr("TRADED FOR XXX%!!!")
			
		temp = temp.replace("XXX", str(gain_percent))
		format_new_log(temp, true)
	
	if gain_percent >= 0:
		if enable_flash == true:
			newday_animation.play("ScreenShake_Green")
		else:
			newday_animation.play("ScreenShake_Green_lessflash")
		sell_positive.play()
	else:
		if enable_flash == true:
			newday_animation.play("ScreenShake")
		else:
			newday_animation.play("ScreenShake_lessflash")
		sell_negative.play()
		
		
	balance += (total_assets)
	day_start_grand_total = balance
	
	var addedcash : float = balance - day_start_cash
	
	addedcash = snappedf(addedcash, 0.01)
	
	if addedcash > 0:
		cash_title.text = "+$" + format_number_big(addedcash)
	else:
		cash_title.text = "-$" + format_number_big(addedcash*-1)
	
	
		
		
	share_stack = 0
	asset_modifier = 0
	total_assets = 0
	buy_price = 100
	bought_amount = 0
	
	
	
	gain_percent = 0
	
	
	high_gain_ambience.stop()
	
	
	sell_complete.emit()
	
	
#	if remaining_sells >= 0:
#		buy_queued_button.visible = true
#		sell_queued_button.visible = false
		
#	else:
#		pass
#		#DAY END
	
	phase_is_buy = true
	
	queued_time = 0.533 * queued_time_mult
	
	
		
		
	if tutorial_enabled == true and tuto_current_step == 15:
		await get_tree().create_timer(1.5).timeout
		tuto_body.visible = true
		tuto_current_step += 1
		
	
	else:
		end_skill_play()
		vfx_ap.play("RESET")
		value_outline_2.visible = false
		value_outline_1.visible = false
		value_outline_highlight.visible = false

#exists to check for events only
var is_ending_skills = false

func end_skill_play():
	boost_display_setup()
	
	combo_sfx_lvl = 1
	card_sfx_level = 1
	card_sfx_low_level = 1
	
	
	consecutive_play_speed_stack = 0
	queued_time = 0.533 * queued_time_mult
	
	is_ending_skills = true
	skill_play_finished.emit()
	is_ending_skills = false
	print("SKILLPLAY_FIN EMITTED!")
	my_cards_frame.modulate = Color(1,1,1,1)
	await get_tree().create_timer(1).timeout
	#skill_reroll_audio.play()
	
	var index = 0
#	for x in queued_skills.get_child_count():
#		var target = queued_skills.get_child(0)
#		if target is MySkillButton:
#			remove_queued_skill(target)
#			remove_skill(target)
#		else:
#			target.queue_free()
#
#		await drawn_command
	
	await get_tree().create_timer(0.5).timeout

	#reset_to_intrinsic()
	
	#INTRINSIC HAS BEEN REMOVED
	#RATHER, USE 'ENDFULLTURN' FUNCTION TO COMPLETE A TURN
	
	end_full_turn()
	


func _on_queued_skills_child_exiting_tree(node):
	if queued_skills.get_child_count() < 1:
		sell_queued_button.disabled = true
	
			
	if queued_skills.get_child_count()-1 > max_card_count:
		
		active_module_count.text = tr("[right][color=red]QUEUED CARDS: ") + str(queued_skills.get_child_count()-1) + "/" + str(max_card_count)
	else:
		active_module_count.text = tr("[right][color=green]QUEUED CARDS: ") + str(queued_skills.get_child_count()-1) + "/" + str(max_card_count)

	
func _on_queued_skills_child_entered_tree(node):
	sell_queued_button.disabled = false
	buy_queued_button.disabled = false
	buy_queued_button.modulate = Color(1, 1, 1, 1)
			
	if queued_skills.get_child_count() > max_card_count:
		active_module_count.text = tr("[right][color=red]QUEUED CARDS: ") + str(queued_skills.get_child_count()) + "/" + str(max_card_count)
	else:
		active_module_count.text = tr("[right][color=green]QUEUED CARDS: ") + str(queued_skills.get_child_count()) + "/" + str(max_card_count)

var base_max_card_count = 99999
var max_card_count = 99999:
	set(value):
		max_card_count = value
		if queued_skills.get_child_count() > max_card_count:
			active_module_count.text = tr("[right][color=red]QUEUED CARDS: ") + str(queued_skills.get_child_count()) + "/" + str(max_card_count)
		else:
			active_module_count.text = tr("[right][color=green]QUEUED CARDS: ") + str(queued_skills.get_child_count()) + "/" + str(max_card_count)



var queued_passive_list : Array[MyPassiveButton]

func sort_queue_passives():
	var n = 0
	for x in all_passive_buttons.size():
		var target = all_passive_buttons[n]
		if target.queued_trigger == true:
			queued_passive_list += [target]
		
		n += 1
		
	#IF NO PASSIVES ARE CHARGED, PLAY NEXT SKILL
	if queued_passive_list.size() == 0:
		play_next_skill2()
	#OTHERWISE, EXIT LOOP AND AWAIT NEXT TIME QUE
	
@onready var frame_sprite_gain = $TradeScreen/vfx/FrameSpriteGain
		
func trigger_next_passive_rework():
	if queued_passive_list.size() > 0:
		var target = queued_passive_list[0]
		simple_tick.play()
		target.animation_player.stop()
		target.animation_player.play("bounce")
		target.trigger_passive()
		
		consecutive_play_speed_stack += 1
		if consecutive_play_speed_stack > 10 and consecutive_play_speed_stack <= 30:
			queued_time = 1.067/4 * queued_time_mult
			click_audio.play()
		elif consecutive_play_speed_stack > 30:
			click_audio.play()
			queued_time = 1.067/8 * queued_time_mult
		

		
		queued_passive_list.erase(target)
		
		#await get_tree().create_timer(0.1).timeout
		
		#sort_queue_passives()
		
		if queued_passive_list.size() == 0:
			play_next_skill2()
		
#		if queued_passive_list.size() > 0:
#			pass
##			trigger_next_passive_rework()
#
#
#		else:
#			if current_queue_skill == null:
#				await get_tree().create_timer(0.2).timeout
#				if queued_tick == 0 and queued_passive_tick == 0:
#
#					if phase_is_buy == true:
#						#FINISH TRIGGERING CARDS AND MOVE ON TO BUYING
#						buy_trigger()
#					else:
#						#...OR ALTERNATIVELY, SELLING
#						sell_trigger()
#			else:
#				play_next_skill2()
	


@onready var intrinsic_box = $TradeScreen/ChartPanel/IntrinsicNode/IntrinsicBox
@onready var intrinsic_text = $TradeScreen/ChartPanel/IntrinsicNode/IntrinsicBox/Control/IntrinsicText


var intrinsic_value = 0

var resetting_intrinsic = 0:
	set(value):
		if resetting_intrinsic > 0 and value == 0:
			intrinsic_box.modulate = Color.hex(0xffffff8b)
			
			if week_due_debt > balance:
				#FINISH SINGLE QUEUED LOOP
				discard_queued_button.disabled = false
				skip_round_button.disabled = false
				skip_round_button.modulate = Color(1, 1, 1, 1)
				
				short_queued_button.disabled = false
				short_queued_button.modulate = Color(1,1,1,1)
				buy_queued_button.disabled = false
				buy_queued_button.modulate = Color(1, 1, 1, 1)
				sell_queued_button.disabled = false
				
				await get_tree().create_timer(0.5).timeout
				if phase_is_buy == true and remaining_sells == 0:
					game_over(tr("FIRED ON DAY: ") + str(today_rework_day))
				
				save()
				reset_all_flags()
				
			elif phase_is_buy == true:
				await get_tree().create_timer(1).timeout
				#FULLY FINISH THE DAY
				if balance >= week_due_debt:
		
					if today_rework_day != victory_day:
						newday_animation.play("ScreenShake_Green")
						sell_positive.play()
						
						await get_tree().create_timer(0.6).timeout
						
						end_day()
						_on_reroll_hand()
					else:
						newday_animation.play("ScreenShake_Green")
						sell_positive.play()
						
						await get_tree().create_timer(0.6).timeout
						
						victory("GAME CLEAR")
					
				
	
				
				reset_all_flags()
			
		if value > 0:
			intrinsic_box.modulate = Color.WHITE
		
		
		resetting_intrinsic = value


#PASSIVE FLAGS
var passive_103_triggered = false

func reset_all_flags():
	var n = 0
	queued_time = 0.533 * queued_time_mult
	consecutive_play_speed_stack = 0
	max_card_count = base_max_card_count
	
	hand_modify_cost = base_hand_modify_cost
	#day_start_grand_total = balance
	changeamount = 0
	
	card_modif_mult -= card_modif_temp
	card_modif_temp = 0
	
	marked_slot_2058 = 9999
	
	all_cards_button.disabled = false
	discard_cards_button.disabled = false
	remaining_cards_button.disabled = false
	
	discarded_cards_today = 0
	
	if portrait_id == 10:
		free_hand_modif = 1
		
	hide_combos_visualy()
	
	for x in queued_skills.get_child_count():
		var target = queued_skills.get_child(n)
		if target is MySkillButton:
			if target.is_locked == false or target.remove_queued == false:
				target.conditional_arrow.visible = false
				target.already_drawn = false
				target.combo_effect.visible = false
				target.big_bounce_effect.visible = false
				target.remaining_repeat_count = 0#target.starting_repeat_count
				target.has_repeated = false
				target.skill_triggered = false
				target.draw_day = 0
		#		target.price_modifier_mult = 1
		#		target.price_modifier_add = 0
				
				#TAGS
				target.tag2_done == false
				target.tag101_done = false
				target.tag105_done = false
				target.tag106_done = false
				target.tag109_done = false
				
				
				n += 1
			
			
			target.draw_day = 0
				
				
	n = 0
	for x in all_passive_buttons.size():
		var target : MyPassiveButton = all_passive_buttons[n]

		target.applied_nodes.clear()
		target.temp_disabled = false
		target.temp_stacks = 0
		if target.to_be_deleted == true:
#			all_passive_buttons.erase(target)
#			all_passive_indexes.erase(target.myindex)
#			target.queue_free()
			
			remove_passive(target)
			target.visible = true
			target.to_be_deleted = false
			
		else:
			n+= 1
	
	enable_all_skill()


func end_full_turn():
	#IF TODAY IS NOT FRIDAY(NOT TARGET CHECKING DAY)
	
	if today_rework_day%5 != 0:
		discard_queued_button.disabled = true
		skip_round_button.disabled = true
		skip_round_button.modulate = Color(0.5, 0.5, 0.5, 1)
		buy_queued_button.disabled = true
		buy_queued_button.modulate = Color(0.5, 0.5, 0.5, 1)
		sell_queued_button.disabled = true
		short_queued_button.disabled = true
		short_queued_button.modulate = Color(0.5,0.5,0.5,1)
				
		#save()
		reset_all_flags()
		end_day()
		_on_reroll_hand()
		
		
		
		
	#IF TODAY IS FRIDAY(CHECKING DAY)
	else:
#		#LOSS
#		if week_due_debt > balance:
#			game_over("FIRED ON DAY " + str(today_rework_day)) 
#		#PASS - PROCEDE TO NEXT WEEK
#		elif today_rework_day != victory_day:
#			newday_animation.play("ScreenShake_Green")
#			sell_positive.play()
#
#			await get_tree().create_timer(0.6).timeout
#
#			end_day()
#			_on_reroll_hand()
#		#VICTORY
#		else:
#			newday_animation.play("ScreenShake_Green")
#			sell_positive.play()
#
#			await get_tree().create_timer(0.6).timeout
#
#			victory("GAME CLEAR")
		reset_all_flags()
		end_day()
		_on_reroll_hand()
	
	
	if tutorial_enabled == true and tuto_current_step == 18:
		tuto_body.visible = true
		#_on_tutorial_next_button_pressed()
		tuto_current_step += 1
		
func reset_to_intrinsic():
	
	queued_time = 0.533 * queued_time_mult
	
	format_new_log(tr("CORRECTING TO INTRINSIC VALUE..."))
	
	resetting_intrinsic = 3
	var xx = pow(100 / current_price, 0.33) -1
	
	var x = (pow(100 / current_price, 0.33333) -1)
	print(x, " XXXXXXXXXXXX")
	new_stock.base_volatility = x
	
	new_stock.check_data(3, 9)
	new_day_for(3)
	
	

@onready var boost_display = $TradeScreen/MySkills/MyCardsFrame/BoostDisplay
@onready var boost_display_frame = $TradeScreen/MySkills/MyCardsFrame/BoostDisplay/BoostDisplayFrame
@onready var boost_text = $TradeScreen/MySkills/MyCardsFrame/BoostDisplay/BoostDisplayFrame/BoostText
@onready var cards_title = $TradeScreen/MySkills/MyCardsFrame/FrameBone/CardsTitle

var card_modif_temp : float = 0


var card_modif_mult : float = 1:
	set(value):
		
		if card_modif_mult == 1 and value > 1:
			boost_display.global_position.x = cards_title.global_position.x + cards_title.get_content_width() + 5
			boost_display.visible = true
			boost_display_frame.bounce()
			
			
		card_modif_mult = snappedf(value, 0.01)
		
		
		var n = 0
		for x in queued_skills.get_child_count():
			var target = queued_skills.get_child(n)
			if target is MySkillButton:
				target.setup_button(false, true)

			n += 1
			
		
		#if card_modif_mult != 1.0:
		boost_display_setup()
			
		#else:
		#	boost_display.visible = false
		
			

func boost_display_setup():
	
			
	var actual_numb = snappedf(card_modif_mult - 1,0.01)
	
	if current_queue_skill != null:
		actual_numb = snappedf(current_queue_skill.price_modifier_mult - 1, 0.01)
		
	var displayed_numb : String = str(snappedf(card_modif_mult - 1,0.01))
	
	
	displayed_numb = str("%0.2f" % actual_numb)
	

	if float(displayed_numb) != 0 or boost_display.visible == true:
		boost_display.visible = true
	else:
		boost_display.visible = false
	
#	if displayed_numb.length() == 1:
#		displayed_numb += "."
#
#	while displayed_numb.length() < 4:
#		displayed_numb += "0"
	
	if card_modif_mult >= 1:
		boost_text.text = "[center]" + tr("BUFF") + "+" + displayed_numb + "X"
		boost_text.add_theme_color_override("default_color", Color.html("00b100d6"))
		boost_display_frame.self_modulate = Color.html("00c04a59")
		
	else:
		boost_text.text = "[center]" + tr("DEBUFF") + " " + displayed_numb + "X"
		boost_text.add_theme_color_override("default_color", Color.html("fe5b4ca3"))
		boost_display_frame.self_modulate = Color.html("a9070771")
		
	adjust_font_size(boost_text, 20, 8, 6)


var card_modif_add : float = 0

var upgrade_per_card = 3
var upgrade_bonus_0 = 0
var upgrade_bonus_1 = 0
var upgrade_bonus_2 = 0
var upgrade_bonus_3 = 0
var upgrade_bonus_4 = 0
var upgrade_bonus_5 = 0
var upgrade_bonus_6 = 0
var upgrade_bonus_7 = 0
var upgrade_bonus_8 = 0
var upgrade_bonus_9 = 0
var upgrade_bonus_10 = 0

@onready var modify_cost_text = $TradeScreen/MySkills/CardModes/ModifyCostText
var base_hand_modify_cost = 0

var rot_cost = 3:
	set(value):
		rot_cost = value
		merge_mode_button.text = tr("ROT") + " (-" + str(rot_cost) + ")"
		
		if hand_mode_merge == true:
			token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(rot_cost) + ")"

var free_hand_modif = 0

var hand_modify_cost = 0:
	set(value):
		hand_modify_cost = value
		
		move_mode_button.text = tr("MOVE") + " (-" + str(value) + ")"
		remove_mode_button.text = tr("DISCARD") + " (-" + str(value) + ")"
		
		var cost = 0
		
		if portrait_id == 6:
			if value > 0:
				cost = value * 10
			merge_mode_button.text = tr("UPGRADE") + " (-" + str(cost) + ")"
		elif portrait_id == 8:
			merge_mode_button.text = tr("ROT") + " (-" + str(rot_cost) + ")"
			
		var newsize = merge_mode_button.get_theme_font_size("font_size")
		while merge_mode_button.size.x > 120 and merge_mode_button.get_theme_font_size("font_size") > 12:
			merge_mode_button.add_theme_font_size_override("font_size", newsize)
			merge_mode_button.size.x = 120
			newsize -= 1
			
		if value > 1:
			modify_cost_text.text = tr("[right](MODIFY COST: ") + str(value) + tr(" TOKENS)")
		else:
			modify_cost_text.text = tr("[right](MODIFY COST: ") + str(value) + tr(" TOKEN)")
		
		
		adjust_font_size_button(move_mode_button, 16, 140, 140, false)
		adjust_font_size_button(remove_mode_button, 16, 140, 141, false)
		adjust_font_size_button(merge_mode_button, 16, 140, 141, false)
	
var temp_cursor = load("res://Graphics/UI/Cursors/cursor_none.png")
var remove_cursor = load("res://Graphics/UI/Cursors/cursor_remove.png")
var move_cursor = load("res://Graphics/UI/Cursors/cursor_move.png")
var merge_cursor = load("res://Graphics/UI/Cursors/cursor_merge.png")
var rot_cursor = load("res://Graphics/UI/Cursors/cursor_rot.png")

@onready var move_mode_highlight = $TradeScreen/MySkills/CardModes/move_mode_button/MoveModeHighlight
@onready var discard_mode_highlight = $TradeScreen/MySkills/CardModes/remove_mode_button/DiscardModeHighlight

var hand_mode_norm = false:
	set(value):
		hand_mode_norm = value
		
		if hand_mode_norm == true:
			token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens))
			hand_mode_move = false
			hand_mode_remove = false
			hand_mode_merge = false
			merge_mode_highlight.visible = false
			
			mode_move_target_1 = null
			mode_discard_target = null
			mode_merge_target = null
			Input.set_custom_mouse_cursor(temp_cursor)
			
			move_mode_highlight.visible = false
			discard_mode_highlight.visible = false
			
			for x in queued_skills.get_children():
				if x is MySkillButton:
					x.skillmode_thumb.visible = false
					x.skillmode_thumb_outline.visible = false
			
		else:
			if hand_modify_cost >= 0:
				if hand_mode_merge == true:
					if portrait_id == 6:
						var cost = 0
						if hand_modify_cost > 0:
							cost = hand_modify_cost * 10
							
						token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(cost) + ")"
					elif portrait_id == 8:
						token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(rot_cost) + ")"
						
				else:
					token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(hand_modify_cost) + ")"
					
var hand_mode_move = false:
	set(value):
		hand_mode_move = value
		
		if hand_mode_move == true:
			hand_mode_norm = false
			hand_mode_remove = false
			hand_mode_merge = false
			merge_mode_highlight.visible = false
			Input.set_custom_mouse_cursor(move_cursor)
			move_mode_highlight.visible = true
			discard_mode_highlight.visible = false
		else:
			mode_move_target_1 = null
			mode_discard_target = null
			mode_merge_target = null
		
		
		if hand_mode_norm == false:
			if hand_modify_cost >= 0:
				if hand_mode_merge == true:
					if portrait_id == 6:
						var cost = 0
						if hand_modify_cost > 0:
							cost = hand_modify_cost * 10
							
						token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(cost) + ")"
					elif portrait_id == 8:
						token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(rot_cost) + ")"
				
				else:
					token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(hand_modify_cost) + ")"
				
					
		
var hand_mode_remove = false:
	set(value):
		hand_mode_remove = value
		
		if hand_mode_remove == true:
			hand_mode_norm = false
			hand_mode_move = false
			hand_mode_merge = false
			merge_mode_highlight.visible = false
			Input.set_custom_mouse_cursor(remove_cursor)
			move_mode_highlight.visible = false
			discard_mode_highlight.visible = true
		
		if hand_mode_norm == false:
			if hand_modify_cost >= 0:
				if hand_mode_merge == true:
					if portrait_id == 6:
						var cost = 0
						if hand_modify_cost > 0:
							cost = hand_modify_cost * 10
							
						token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(cost) + ")"
					elif portrait_id == 8:
						token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(rot_cost) + ")"
				
				else:
					token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(hand_modify_cost) + ")"
				
				
			

var hand_mode_merge = false:
	set(value):
		hand_mode_merge = value
		
		if hand_mode_merge == true:
			hand_mode_norm = false
			hand_mode_remove = false
			hand_mode_move = false
			
			if portrait_id == 6:
				Input.set_custom_mouse_cursor(merge_cursor)
			elif portrait_id == 8:
				Input.set_custom_mouse_cursor(rot_cursor)
				
			merge_mode_highlight.visible = true
			discard_mode_highlight.visible = false
			move_mode_highlight.visible = false
		else:
			mode_move_target_1 = null
			mode_discard_target = null
			mode_merge_target = null
		
		if hand_mode_norm == false:
			if hand_modify_cost >= 0:
				if hand_mode_merge == true:
					if portrait_id == 6:
						var cost = 0
						if hand_modify_cost > 0:
							cost = hand_modify_cost * 10
							
						token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(cost) + ")"
					elif portrait_id == 8:
						token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(rot_cost) + ")"
				
				else:
					token_text.text = tr("[right]TOKENS: ") + str(format_number_big_with_k(tokens)) + " [color=firebrick](-" + str(hand_modify_cost) + ")"
				

@onready var move_confirmer = $TradeScreen/MySkills/MoveConfirmer
@onready var move_mode_change_confirm = $TradeScreen/MySkills/MoveConfirmer/MoveModeChangeConfirm
@onready var move_mode_text = $TradeScreen/MySkills/MoveConfirmer/MoveModeChangeConfirm/MoveModeText
@onready var move_mode_anim = $TradeScreen/MySkills/MoveConfirmer/MoveModeAnim



var mode_move_target_1 : MySkillButton:
	set(value):
		if value == null and mode_move_target_1 != null:
			mode_move_target_1.skillmode_thumb.visible = false
			mode_move_target_1.skillmode_thumb_outline.visible = false
		mode_move_target_1 = value
		
var mode_discard_target : MySkillButton:
	set(value):
		if value == null and mode_discard_target != null:
			mode_discard_target.skillmode_thumb.visible = false
			mode_discard_target.skillmode_thumb_outline.visible = false
		mode_discard_target = value

var mode_merge_target : MySkillButton:
	set(value):
		if value == null and mode_merge_target != null:
			mode_merge_target.skillmode_thumb.visible = false
			mode_merge_target.skillmode_thumb_outline.visible = false
		mode_merge_target = value

		



@onready var merge_mode_highlight = $TradeScreen/MySkills/CardModes/merge_mode_button/MergeModeHighlight

func _on_move_mode_button_pressed():
	if hand_mode_move == false:
		hand_mode_move = true
		mode_discard_target = null
		mode_merge_target = null
		move_mode_anim.speed_scale = 1/Engine.time_scale
		move_mode_text.text = tr("[center][color=aqua]SELECTED: MOVE[/color]
[font_size=16](RIGHT CLICK TO CANCEL)")
		#move_mode_anim.play("mode_change")
	else:
		hand_mode_norm = true
		mode_move_target_1 = null
		mode_discard_target = null
		mode_merge_target = null
	
	if tutorial_enabled == true and tuto_current_step == 31:
		if is_controller == true:
			queued_skills.get_child(5).grab_focus()
	
#	elif queued_skills.get_child_count() > 0:
#		if queued_skills.get_child(0) is MySkillButton:
#			queued_skills.get_child(0).grab_focus()
	
	
func _on_merge_mode_button_pressed():
	if hand_mode_merge == false:
		hand_mode_merge = true
		mode_move_target_1 = null
		mode_discard_target = null
		move_mode_anim.speed_scale = 1/Engine.time_scale
		if portrait_id == 6:
			move_mode_text.text = tr("[center][color=green]SELECTED: UPGRADE[/color]
[font_size=16](RIGHT CLICK TO CANCEL)")
			move_mode_anim.play("mode_change")
		else:
			move_mode_text.text = tr("[center][color=Darkviolet]SELECTED: ROT[/color]
[font_size=16](RIGHT CLICK TO CANCEL)")
			move_mode_anim.play("mode_change")	
	else:
		hand_mode_merge = true
		mode_move_target_1 = null
		mode_discard_target = null
		mode_merge_target = null
	
#	if queued_skills.get_child_count() > 0:
#		if queued_skills.get_child(0) is MySkillButton:
#			queued_skills.get_child(0).grab_focus()

func _on_remove_mode_button_pressed():
	if hand_mode_remove == false:
		hand_mode_remove = true
		mode_move_target_1 = null
		mode_merge_target = null
		
		move_mode_anim.speed_scale = 1/Engine.time_scale
		move_mode_text.text = tr("[center][color=red]SELECTED: REMOVE[/color]
[font_size=16](RIGHT CLICK TO CANCEL)")
		#move_mode_anim.play("mode_change")
		
	else:
		hand_mode_norm = true
		mode_move_target_1 = null
		mode_discard_target = null
		mode_merge_target = null

#	if queued_skills.get_child_count() > 0:
#		if queued_skills.get_child(0) is MySkillButton:
#			queued_skills.get_child(0).grab_focus()
			


#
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
#	target = target.replace("BULLS", tr("[color=Lime]BULLS[/color]"))
#	target = target.replace("BEARS", tr("[color=firebrick]BEARS[/color]"))
#	target = target.replace("BIRDS", tr("[color=Dodgerblue]BIRDS[/color]"))
#	target = target.replace("SYSTEMS", tr("[color=Peachpuff]SYSTEMS[/color]"))
#	target = target.replace("INVESTORS", tr("[color=Lightsalmon]INVESTORS[/color]"))
#	target = target.replace("TRAPS", tr("[color=Orchid]TRAPS[/color]"))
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
#	return target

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
#	target = target.replace(tr("("), "[color=darkgray]" + tr("("))
#	target = target.replace(tr(")"), tr(")") + "[/color]")
#
#	target = target.replace(tr("DISCARD PILE"), "[color=gold]" + tr("DISCARD PILE") + "[/color]")
#	target = target.replace(tr("DISCARDED"), "[color=gold]" + tr("DISCARDED") + "[/color]")
#	target = target.replace(tr("DISCARD"), "[color=gold]" + tr("DISCARD") + "[/color]")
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
#	target = target.replace(tr("SHARES"), "[color=Mediumaquamarine]" + tr("SHARES") + "[/color]")
#	target = target.replace(tr("SHARE"), "[color=Mediumaquamarine]" + tr("SHARE") + "[/color]")
#
#	target = target.replace(tr("LEVERAGE"), "[color=Darkorange]" + tr("LEVERAGE") + "[/color]")
#
#	target = target.replace(tr("PRICE"), "[color=Royalblue]" + tr("PRICE") + "[/color]")
#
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
	target = target.replace(tr("DISCARDING"), "[color=gold]" + tr("DISCARDING") + "[/color]")
	target = target.replace(tr("DISCARDS"), "[color=gold]" + tr("DISCARDS") + "[/color]")
	target = target.replace(tr("DISCARD"), "[color=gold]" + tr("DISCARD") + "[/color]")
	
#	target = target.replace(tr("MOVED"), "[color=gold]" + tr("MOVED") + "[/color]")
#	target = target.replace(tr("MOVING"), "[color=gold]" + tr("MOVING") + "[/color]")
#	target = target.replace(tr("MOVES"), "[color=gold]" + tr("MOVES") + "[/color]")
#	target = target.replace(tr("MOVE"), "[color=gold]" + tr("MOVE") + "[/color]")
#
	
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
	
	if target.find(tr("BEAR")) == 0 or target[target.find(tr("BEAR")) - 1] == " ":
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
	target = target.replace(tr("TRAINEE"), "[color=gold]" + tr("TRAINEE") + "[/color]")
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



#SIGNALS ETC

var remaining_rare_reroll = 100000000000000

#8, 10

#0108 update to 11, 8

var rare_shop_chance = 15

var cursed_shop_chance = 5


var card_removal_cost : int = 5
var card_upgrade_cost : int = 5
	
var perk_buy_cost : int = 15
var pill_buy_cost : int = 3:
	set(value):
		pill_buy_cost = value
		
		if shop_loaded == true:
			
			end_day_shop.pill_price_2.text = tr("[center]xxx TOKENS")
			end_day_shop.pill_price_2.text = end_day_shop.pill_price_2.text.replace("xxx", str(pill_buy_cost))
			end_day_shop.pill_price_1.text = tr("[center]xxx TOKENS")
			end_day_shop.pill_price_1.text = end_day_shop.pill_price_1.text.replace("xxx", str(pill_buy_cost))

var temp_additional_perk_cost : int = 0

var base_perk_stack = 1
var next_perk_stack = 1

var event_reroll_cost : int = 50


#TRIGGER CODES ON DAY END / DAY START
signal new_day_signal
signal hand_fully_drawn

#after initial trade/skip button press
signal trade_phase_start

signal monday_started
signal tuesday_started
signal wednesday_started
signal thursday_started
signal friday_started


#TRIGGERED ON REPORT SCREEN BEFORE WEEK END CHECK
signal week_finished

#TRIGGERS WHEN FIRST CARD IS CHARGED FOR TRIGGER
signal current_queue_skill_set

signal hand_sequence_ended
signal p1_card_used
signal p7_card_used
signal change_over_20p
signal one_card_played
signal five_row

signal shop_rerolled
signal target_beaten_100
signal pill_used

#EMITTED BY CARDS THAT REMOVE OTHER CARDS; TRIGGERED DIRECTLY FROM ITEMDIC
signal removed_card


#EMITTED WHEN FIRST CARD TRIGGERED ITS LAST TRIGGER
signal first_card_finished_trigger
signal eighth_card_finished_trigger
signal ninth_card_finished_trigger
signal tenth_card_finished_trigger

signal fifth_last_card_finished_trigger
signal fourth_last_card_finished_trigger
signal third_last_card_finished_trigger
signal sec_last_card_finished_trigger
signal last_card_finished_trigger

signal red_card_trigger
signal green_card_trigger

#EMITTED BEFORE THE CARD TRIGGERS, AFTER IT IS LOADED - THIS WILL SEND OUT A SIGNAL BEFORE THE CARD IS DELETED FROM ITS OWN EFFECT
signal pre_first_card_trigger
signal pre_second_card_trigger
signal pre_last_card_trigger
signal pre_card_the_police_trigger



#MOVE/REMOVE CARDS
signal moved_card
signal discarded_card
signal merged_card
signal locked_card

var discarded_cards_today = 0:
	set(value):
		discarded_cards_today = value
		
		if discarded_cards_today >= 30:
			ach_unlocked(10)
			set_achievement("ACH_ULC_CRW")
			
#SPECIFIC CARDS




#EMITTED WHEN SINGLE TICK CHANGES PRICE FOR +/-X%
signal price_dropped
signal price_raised
signal drop_over_10p
signal rise_over_5p
signal rise_over_10p
signal change_over_10p
#EMITTED EVERY TIME A CARD IS TRIGGERED 3 TIMES IN A ROW / EMITTED BY SKILLBUTTON DIRECTLY
signal retriggered_3_times
signal retriggered_5_times
#EMITTED WHEN CARD IS JUST TRIGGERED
signal card_triggered
#EMITTED EVERY TIME A 'TYPE' CARD IS TRIGGERED
signal bird_type_triggered
signal bull_type_triggered
signal bear_type_triggered
signal trap_type_triggered
signal investor_type_triggered
signal monkey_type_triggered
signal pharma_type_triggered
signal junk_type_triggered
signal authority_type_triggered
signal system_type_triggered
signal glitch_type_triggered
signal ideology_type_triggered
signal tool_type_triggered


signal ideology_discarded

#EMITTED WHEN LAST CARD TRIGGERS; IF ALL OTHER CARDS ARE EXACTLY THE SAME
signal ten_copies_in_queue

#EMITTED ON SELL; WHEN CASH IS ADDED AND ANIMATION PLAYS
signal sell_complete

#EMITTED AFTER ALL PASSIVES AND SKILLS FINISHED TRIGGERING, RIGHT BEFORE CURRENTSKILL RESETS TO NULL
#!!!DO NOT QUEUE PASSIVES WITH THIS! ONLY TRIGGER SHOOT OUT PASSIVES DIRECTLY!!!
signal all_skills_finished_triggering


#emitted when all skills finished playing
#on final card played finish
signal final_card_triggered
#pre selling:
signal skill_play_finished_pre_sell
#after selling:
signal skill_play_finished

#EMITTED ON COMBO
signal combo_triggered


#EMITTED ON SHOP INTERACTION
signal perk_selected
signal buy_perk_button_pressed
signal marked_card_sel


func _on_drawn_command():
	pass




func _on_target_beaten_100():
	print("NEW COMMAND DRAWN")











####################
##### TUTORIAL #####
####################



func tutorial_finished():
	if FileAccess.file_exists("user://savegame0.save") == true:
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		
		var parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()

		parsed_save["tutorial_complete"] = true
		
		var jsonstring = JSON.stringify(parsed_save)

		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
		
		
		
#		var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
#		global_save_data.tutorial_complete = true
#
#		ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
		
		print("GLOBAL SAVE UPDATED")

@onready var tuto_message_frame = $TradeScreen/Tutorial/TutoBody/TutoMessage/TutoMessageFrame
@onready var tuto_desc_frame = $TradeScreen/Tutorial/TutoBody/TutoMessage/TutoMessageFrame/TutoDesc/TutoDescFrame
@onready var tuto_message_dir = $TradeScreen/Tutorial/TutoBody/TutoMessage/TutoMessageFrame/TutoMessageDir
@onready var tuto_message = $TradeScreen/Tutorial/TutoBody/TutoMessage
@onready var tuto_portrait = $TradeScreen/Tutorial/TutoBody/TutoPortrait

@onready var tuto_body = $TradeScreen/Tutorial/TutoBody

@onready var tutorial : tutorial_class = $TradeScreen/Tutorial
@onready var tuto_desc_text = $TradeScreen/Tutorial/TutoBody/TutoMessage/TutoMessageFrame/TutoDesc/TutoDescFrame/TutoDescText
@onready var tutorial_next_button = $TradeScreen/Tutorial/TutoBody/TutoNext/TutorialNextButton
@onready var tuto_next = $TradeScreen/Tutorial/TutoBody/TutoNext


@onready var highlighted_nodes = $TradeScreen/Tutorial/HighlightedNodes

@onready var trade_asset = $TradeScreen/TradeAsset

@onready var arrow = $TradeScreen/Tutorial/Arrow

@onready var all_skills_box = $TradeScreen/MySkills/AllSkillsBox


@onready var mouse_blocker = $TradeScreen/MouseBlocker


@onready var button_controls = $TradeScreen/MySkills/ButtonControls

@onready var card_modes = $TradeScreen/MySkills/CardModes

var tuto_current_step : float = 0:
	set(value):
		tuto_current_step = value
		
		

		tutorial.trigger_next_tutorial()
		
		if tuto_next.visible == true:
			if tutorial_next_button.disabled == false:
				tutorial_next_button.grab_focus()
		
		elif tuto_current_step == 6:
			start_day_button.grab_focus()
#		elif tuto_current_step == 8:
#			queued_skills.get_child(0).grab_focus()
			
		elif tuto_current_step == 11:
			buy_queued_button.grab_focus()
		
		elif tuto_current_step == 19:
			end_day_shop.slot_1_button.grab_focus()
		
		elif tuto_current_step == 23:
			end_day_shop.pill_button_1.grab_focus()	
		
		elif tuto_current_step == 31:
			move_mode_button.grab_focus()	

				
			
		else:
			temp_focus_button.focus_mode = 2
			temp_focus_button.grab_focus()

@onready var temp_focus_button = $TempFocusButton


var alt_start_1_current_step : float = 0:
	set(value):
		alt_start_1_current_step = value
		
		#tutorial.trigger_alt_start_1()

var alt_start_current_step : float = 0:
	set(value):
		alt_start_current_step = value
		
		
		

signal tuto_next_pressed
@onready var tut_color_rect = $TradeScreen/Tutorial/TutColorRect

func _on_tutorial_next_button_pressed():
	tuto_next_pressed.emit()
	
	tuto_next.visible = false
	
	tuto_message_frame.bounce()
	simple_tick.play()
	
	arrow.visible = false
	
	if tuto_current_step >= 1:
#		if tuto_current_step == 4:
#			tuto_current_step += 0.1
#		elif tuto_current_step == 4.1:
#			tuto_current_step += 0.9
#
		if tuto_current_step == 12:
			#tutorial.visible = false
			if share_stack == 0:
				tuto_next.visible = false
				immediate_buy_trigger()
#			else:
#				tuto_current_step += 1
				
		elif tuto_current_step == 14:
			#tutorial.visible = false
			tuto_next.visible = false
			tutorial.highlight_node(chart_panel)
			tuto_body.visible = false
			play_queued_cards()
			
		elif tuto_current_step == 15:
			tuto_body.visible = false
			#tuto_next.visible = false
			sell_trigger()
			
		elif tuto_current_step == 17:
			tutorial.visible = false
			recursive_update_button_focus(self, 2)
			#tuto_next.visible = false
			end_skill_play()
		
		elif tuto_current_step == 18:
			tuto_current_step += 0.1
			
		elif tuto_current_step == 18.1:
			tuto_current_step += 0.9
			
		elif tuto_current_step == 18.2:
			tuto_current_step += 0.8
			
		elif tuto_current_step == 22:
			tuto_current_step += 0.1
		
		elif tuto_current_step == 22.1:
			tuto_current_step += 0.9
			
		elif tuto_current_step == 23:
			tutorial.unhighlight_nodes()
			tutorial.visible = false
			recursive_update_button_focus(self, 2)
			
			tutorial.tut_mouse_blocker.visible = false
			start_day_button.disabled = false
			#tuto_next.visible = false
			#end_skill_play()
			
			end_day_shop.pill_button_1.grab_focus()	
			
		elif tuto_current_step == 26:
			tuto_current_step += 0.1
		
		elif tuto_current_step == 26.1:
			tuto_current_step += 0.9
		
		elif tuto_current_step ==32:
			tuto_current_step += 0.1
			
				
		elif tuto_current_step == 32.1:
			tutorial.unhighlight_nodes()
			tutorial.visible = false
			
			buy_queued_button.disabled = false
			
			recursive_update_button_focus(self, 2)
			
			buy_queued_button.grab_focus()
			
		elif tuto_current_step == 37:
			tuto_current_step += 0.1
			
		elif tuto_current_step == 37.1:
			tutorial.unhighlight_nodes()
			tutorial.visible = false
			buy_queued_button.disabled = true
			skip_round_button.disabled = false
			
			recursive_update_button_focus(self, 2)
			skip_round_button.grab_focus()
			
		
		elif tuto_current_step == 37.2:
			tuto_current_step = 38
			
		elif tuto_current_step == 41:
			tuto_current_step += 2
			
			
		else:
			tuto_current_step += 1
		
	elif alt_start_1_current_step >= 1:
		alt_start_1_current_step += 1
	
	
var tuto_nega_dictkey : String

var tuto_posi_dictkey : String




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
	#print("WIDTH IS ", width)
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
	#print("RECEIVED ", text)
	var re := RegEx.new()
	re.compile("\\[/?[a-zA-Z0-9=#]+\\]")
	return re.sub(text, "", true)




#############
### STEAM ###
#############

func set_achievement(ach):
	if portrait_id != 11:
		var status = Steam.getAchievement(ach)
		if status["achieved"]:
			print(ach, " ALREADY ACHIEVED")
		else:
			Steam.setAchievement(ach)
			print(ach, " ACHIEVEMENT UNLOCKED")
			
			Steam.storeStats()




@onready var guide_combo = $TradeScreen/MySkills/MyCardsFrame/GuideCombo


func _on_guide_combo_mouse_entered():
	var x = load("res://UIScripts/basic_tooltip.tscn")
	var xx : basic_tooltip = x.instantiate()
	xx.mainscreen = self
	guide_combo.add_child(xx)
	var needs = tr("[b]CARDS NEEDED FOR COMBO: ") + str(min_cards_for_combo+1) + "\n\n[/b]"
	var desc = tr("COMBOS ARE CREATED WHEN CARDS OF THE SAME [color=gold]TYPE[/color] ARE SET IN A ROW.
ALL CARDS IN A COMBO WILL TRIGGER ONCE MORE.")
	var pos = Vector2(guide_combo.global_position.x + (guide_combo.size.x/2), guide_combo.global_position.y)
	xx.setup_tooltip(needs + desc, pos)



func _on_guide_combo_mouse_exited():
	if guide_combo.get_child_count() > 0:
		for x in guide_combo.get_child_count():
			guide_combo.get_child(x).queue_free()




#HOW MANY CARDS TO ADD FROM EACH SHOP
var add_count = 1



var zoomout_limit = 0.3


func _on_end_screen_visi_button_pressed():
	if victory_screen.visible == true or game_over_screen.visible == true:
		victory_screen.visible = false
		game_over_screen.visible = false
		draw_line.visible = true
		
		if daily_report != null:
			daily_report.visible = false
		if shop_loaded == true:
			day_end_holder.visible = false
		chart_panel.visible = true
		lines.visible = true
		day_infos.visible = true
		stock_list.visible = true
		
		zoomout_limit = 0
		
	else:
		if has_won == true:
			victory_screen.visible = true
			
		elif game_over_triggered == true:
			game_over_screen.visible = true
		
		
		draw_line.visible = false
		
		if daily_report != null:
			daily_report.visible = true
		if shop_loaded == true:
			day_end_holder.visible = true
		chart_panel.visible = false
		lines.visible = false
		day_infos.visible = false
		stock_list.visible = false
		
		zoomout_limit = 0

var prev_bgm = null


func play_next_bgm(target = null):
	
	
	var bgm_list : Array = [rand_bgm_1,rand_bgm_2,rand_bgm_3,rand_bgm_4,rand_bgm_5,rand_bgm_6,rand_bgm_7,rand_bgm_8,rand_bgm_9,rand_bgm_10]
	
	var new_bgm = bgm_list.pick_random()
	
	if target == null:
		
		while new_bgm == prev_bgm:
			new_bgm = bgm_list.pick_random()
	else:
		new_bgm = bgm_list[target]
			
	prev_bgm = new_bgm
	new_bgm.play()
	
	
func _on_bgm_in_finished():
	play_next_bgm(1)
	

func _on_rand_bgm_1_finished():
	play_next_bgm()


func _on_rand_bgm_2_finished():
	play_next_bgm()


func _on_rand_bgm_3_finished():
	play_next_bgm()


func _on_rand_bgm_4_finished():
	play_next_bgm()


func _on_rand_bgm_5_finished():
	play_next_bgm()


func _on_rand_bgm_6_finished():
	play_next_bgm()


func _on_rand_bgm_7_finished():
	play_next_bgm()


func _on_rand_bgm_8_finished():
	play_next_bgm()


func _on_rand_bgm_9_finished():
	play_next_bgm()


func _on_rand_bgm_10_finished():
	play_next_bgm()


func _on_trade_bgm_finished():
	#await get_tree().create_timer(0.267).timeout
	
	if game_over_triggered == false and victory_sequence == false:
		trade_bgm.play()
		
	elif is_archived == true:
		trade_bgm.play()


var has_new_ach = false

func ach_unlocked(target: int):
	if OS.has_feature("PLAYTEST") == false and portrait_id != 11:
		meta_backup()
		
		
		var save_file = FileAccess.open("user://savegame0.save", FileAccess.READ)
		
		var parsed_save = JSON.parse_string(save_file.get_as_text())
		
		save_file.close()
		
		
		if parsed_save["ach_queue_dic"][str(target)]["is_queued"] != 2 and parsed_save["ach_queue_dic"][str(target)]["is_queued"] != 1:
			parsed_save["ach_queue_dic"][str(target)]["is_queued"] = 1
			if has_new_ach == false:
				has_new_ach = true
				vic_text.text = tr("[color=gold]THE FOLLOWING HAS BEEN UNLOCKED:[/color]")
				vic_sender.text = tr("SYSTEM")
				
			if target == 1001:
				vic_text.text += "\n-" + tr("DIFFICULTY") + ": " + tr(str("JUNIOR"))
			elif target == 1002:
				vic_text.text += "\n-" + tr("DIFFICULTY") + ": " + tr(str("SENIOR"))
			elif target == 1003:
				vic_text.text += "\n-" + tr("DIFFICULTY") + ": " + tr(str("DIRECTOR"))
			elif target == 1004:
				vic_text.text += "\n-" + tr("DIFFICULTY") + ": " + tr(str("CHAIRMAN"))
			elif target == 1005:
				vic_text.text += "\n-" + tr("DIFFICULTY") + ": " + tr(str("OLIGARCH"))
				
			elif target == 2:
				vic_text.text += "\n-" + tr(str("THE HAND"))
			
			elif target == 3:
				vic_text.text += "\n-" + tr(str("APE"))
			
			elif target == 4:
				vic_text.text += "\n-" + tr(str("BLACK SWAN"))
				
			elif target == 5:
				vic_text.text += "\n-" + tr(str("BIG PHARMA"))
			
			elif target == 6:
				vic_text.text += "\n-" + tr(str("FALLING KNIFE"))
				
			elif target == 7:
				vic_text.text += "\n-" + tr(str("COMPUTER"))
			
			elif target == 8:
				vic_text.text += "\n-" + tr(str("LORD OF FLIES"))
			
			elif target == 9:
				vic_text.text += "\n-" + tr(str("PLUTOCRAT"))
			
			elif target == 10:
				vic_text.text += "\n-" + tr(str("THE CROWD"))
			
			elif target == 11:
				vic_text.text += "\n-" + tr(str("LIMITLESS"))
				
				
		var jsonstring = JSON.stringify(parsed_save)



		var new_save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		new_save_file.store_string(jsonstring)  # Writes your clean JSON
		new_save_file.close()

		
		
		meta_backup()


var id_pool : Array = []:
	set(value):
		
		id_pool = value
		rebuild_pool()

			
		
func rebuild_pool():
	ItemDic.norm_posi_pool.clear()
	ItemDic.rare_posi_pool.clear()
	ItemDic.legend_posi_pool.clear()
	ItemDic.norm_nega_pool.clear()
	ItemDic.rare_nega_pool.clear()
	ItemDic.legend_nega_pool.clear()
	
	
	
	print("::::::: NORM POSI ", ItemDic.norm_posi_pool)
	print(":::::::", id_pool)
	
	if id_pool.has(0):
		add_type_0()
	if id_pool.has(1):
		add_type_1()
	if id_pool.has(2):
		add_type_2()
	if id_pool.has(3):
		add_type_3()
	if id_pool.has(4):
		add_type_4()
	if id_pool.has(6):
		add_type_6()
	if id_pool.has(7):
		add_type_7()
	if id_pool.has(8):
		add_type_8()
	if id_pool.has(9):
		add_type_9()
	if id_pool.has(11):
		add_type_11()
	if id_pool.has(12):
		add_type_12()
	if id_pool.has(13):
		add_type_13()
	
	
var type_pool = []

#BULL
func add_type_0():
	
	type_pool.erase("0")
	
	ItemDic.norm_posi_pool += ["103", "111", "112"]
	ItemDic.rare_posi_pool += ["110",]
	ItemDic.legend_posi_pool += ["113"]

#BEAR
func add_type_1():
	type_pool.erase("1")
	
	ItemDic.norm_nega_pool += ["203", "211", "212"]
	ItemDic.rare_nega_pool += ["210",]
	ItemDic.legend_nega_pool += ["213"]

#SYSTEM
func add_type_2():
	type_pool.erase("2")
	
	ItemDic.norm_posi_pool += ["1108", "1109"]
	ItemDic.rare_posi_pool += ["1110","2109"]
	ItemDic.legend_posi_pool += ["1111","1159"]
	
	ItemDic.norm_nega_pool += ["2107","2108"]
	ItemDic.rare_nega_pool += ["2110"]
	ItemDic.legend_nega_pool += ["2112","2157"]
	
	if id_pool.has(7):
		if ItemDic.rare_nega_pool.has("2111") == false:
			ItemDic.rare_nega_pool += ["2111"]
	

#BIRD
func add_type_3():
	type_pool.erase("3")
	
	ItemDic.norm_posi_pool += ["1118", "1119"]
	ItemDic.rare_posi_pool += ["1121","1122"]
	ItemDic.legend_posi_pool += ["1155","1161"]
	
	ItemDic.norm_nega_pool += ["2117","2118"]
	ItemDic.rare_nega_pool += ["2119","1120"]
	ItemDic.legend_nega_pool += ["2120","2159"]


#INVESTOR
func add_type_4():
	type_pool.erase("4")
	
	ItemDic.norm_posi_pool += ["1102", "1103"]
	ItemDic.rare_posi_pool += ["1104","2104",]
	ItemDic.legend_posi_pool += ["1105","1158"]
	
	ItemDic.norm_nega_pool += ["2102","2131"]
	ItemDic.rare_nega_pool += ["2105","2103"]
	ItemDic.legend_nega_pool += ["1106","2156"]
	
	

#	if id_pool.has(8):
#		if ItemDic.rare_nega_pool.has("2115") == false:
#			ItemDic.rare_nega_pool += ["2115"]
			

#PHARMA
func add_type_6():
	type_pool.erase("6")
	
	ItemDic.norm_posi_pool += ["1133", "1134"]
	ItemDic.rare_posi_pool += ["1135","1136",]
	ItemDic.legend_posi_pool += ["1137","1163"]
	
	ItemDic.norm_nega_pool += ["2133","2134"]
	ItemDic.rare_nega_pool += ["2154","2136"]
	ItemDic.legend_nega_pool += ["2137","2161"]
	

	

#GLITCH
func add_type_7():
	type_pool.erase("7")
	
	ItemDic.norm_posi_pool += ["1132"]
	
	ItemDic.norm_nega_pool += ["2018"]
	
	ItemDic.legend_posi_pool += ["1128","1129","1130"]
	
	ItemDic.legend_nega_pool += ["2128","2129","2130"]
	
	if id_pool.has(2):
		if ItemDic.rare_nega_pool.has("2111") == false:
			ItemDic.rare_nega_pool += ["2111"]


#MONKEY
func add_type_8():
	type_pool.erase("8")
	
	ItemDic.norm_posi_pool += ["1113", "1114"]
	ItemDic.rare_posi_pool += ["1115","1116","1160"]
	ItemDic.legend_posi_pool += ["1117"]
	
	ItemDic.norm_nega_pool += ["2113","2132"]
	ItemDic.rare_nega_pool += ["2114","2115","2158"]
	ItemDic.legend_nega_pool += ["2116"]
	
#
#	if id_pool.has(4):
#		if ItemDic.rare_nega_pool.has() == false:
#			ItemDic.rare_nega_pool += ["2115"]


#JUNK
func add_type_9():
	type_pool.erase("9")
	
	ItemDic.norm_posi_pool += ["1124", "1125"]
	ItemDic.rare_posi_pool += ["2124","1127",]
	ItemDic.legend_posi_pool += ["2127","1162"]
	
	ItemDic.norm_nega_pool += ["2122", "2123"]
	ItemDic.rare_nega_pool += ["1126","2125"]
	ItemDic.legend_nega_pool += ["2126","2160"]
	
#
#	if id_pool.has(3):
#		if ItemDic.legend_nega_pool.has("2127") == false:
#			ItemDic.legend_nega_pool += ["2127"]
	


#IDEO
func add_type_11():
	type_pool.erase("11")
	
	ItemDic.norm_posi_pool += ["1138", "1139"]
	ItemDic.rare_posi_pool += ["2140","1141",]
	ItemDic.legend_posi_pool += ["1142","1164"]
	
	ItemDic.norm_nega_pool += ["2138","2139"]
	ItemDic.rare_nega_pool += ["1140","2141"]
	ItemDic.legend_nega_pool += ["2142","2162"]
	

#TOOL
func add_type_12():
	type_pool.erase("12")
	
	ItemDic.norm_posi_pool += ["1143", "1145"]
	ItemDic.rare_posi_pool += ["1144","1146",]
	ItemDic.legend_posi_pool += ["1147","1165"]
	
	ItemDic.norm_nega_pool += ["2143","2144"]
	ItemDic.rare_nega_pool += ["2145","2146"]
	ItemDic.legend_nega_pool += ["2147","2163"]
	

#AUTHORITY
func add_type_13():
	type_pool.erase("13")
	
	ItemDic.norm_posi_pool += ["1148", "1150"]
	ItemDic.rare_posi_pool += ["1149", "1151",]
	ItemDic.legend_posi_pool += ["1152","1166"]
	
	ItemDic.norm_nega_pool += ["2148","2149"]
	ItemDic.rare_nega_pool += ["2150","2151"]
	ItemDic.legend_nega_pool += ["2152","2164"]


var on_pill = false
var pill_sell_price = 2

var card_sfx_level = 1
var card_sfx_low_level = 1

@onready var card_sfx_1 = $SFX/CardPlay/CardSfx1
@onready var card_sfx_2 = $SFX/CardPlay/CardSfx2
@onready var card_sfx_3 = $SFX/CardPlay/CardSfx3
@onready var card_sfx_4 = $SFX/CardPlay/CardSfx4
@onready var card_sfx_5 = $SFX/CardPlay/CardSfx5
@onready var card_sfx_6 = $SFX/CardPlay/CardSfx6
@onready var card_sfx_7 = $SFX/CardPlay/CardSfx7
@onready var card_sfx_8 = $SFX/CardPlay/CardSfx8
@onready var card_sfx_9 = $SFX/CardPlay/CardSfx9
@onready var card_sfx_10 = $SFX/CardPlay/CardSfx10
@onready var card_sfx_11 = $SFX/CardPlay/CardSfx11
@onready var card_sfx_12 = $SFX/CardPlay/CardSfx12




@onready var card_sfx_low_1 = $SFX/CardPlay/CardSfxLow1
@onready var card_sfx_low_2 = $SFX/CardPlay/CardSfxLow2
@onready var card_sfx_low_3 = $SFX/CardPlay/CardSfxLow3
@onready var card_sfx_low_4 = $SFX/CardPlay/CardSfxLow4


func _on_high_gain_ambience_finished():
	if gain_percent > 200*today_rework_week:
		high_gain_ambience.play()


@onready var value_outline_2 = $TradeScreen/Control/AssetVars/TotalAssetsVar/valueOutline2
@onready var value_outline_1 = $TradeScreen/Control/AssetVars/TotalAssetsVar/valueOutline1
@onready var value_outline_highlight = $TradeScreen/Control/AssetVars/TotalAssetsVar/valueOutline1/ValueOutlineHighlight



var merge_tooltip = null

func _on_merge_mode_button_mouse_entered():
	if portrait_id == 6:
		var x = load("res://UIScripts/basic_tooltip.tscn")
		var xx : basic_tooltip = x.instantiate()
		xx.mainscreen = self
		merge_mode_button.add_child(xx)
		merge_tooltip = xx
		var desc = tr("CARDS MAY BE UPGRADED TO RECEIVE PERMANENT +1 TRIGGER COUNT.\nTHIS WILL COST 10X THE AMOUNT OF TOKENS NEEDED TO MOVE OR DISCARD CARDS.")
		desc = format_text(desc)
		var pos = Vector2(merge_mode_button.global_position.x + (merge_mode_button.size.x/2), merge_mode_button.global_position.y)
		xx.setup_tooltip(desc, pos)


func _on_merge_mode_button_mouse_exited():
	if merge_tooltip != null:
		merge_tooltip.queue_free()
		merge_tooltip = null

var prev_played_cards : Array = []

@onready var empty_node = $EmptyNode

var modify_cost_scale: int = 1
var is_currently_discarding = null

signal discarding_finished


@onready var click_blocker = $ClickBlocker






func autosize_font(label: RichTextLabel, max_font_size: int, min_font_size: int = 10):
	# 1. Start at the largest possible size
	var current_size = max_font_size
	
	# 2. Apply the size to the label's theme override
	label.add_theme_font_size_override("normal_font_size", current_size)
	
	# 3. Force the label to update its internal measurements
	label.get_v_scroll_bar().value = 0 # Reset scroll
	
	# 4. Loop to shrink the font until it fits
	# get_content_height() returns the height required to render the full text
	while label.get_content_height() > label.size.y and current_size > min_font_size:
		current_size -= 1
		label.add_theme_font_size_override("normal_font_size", current_size)
		
		# We must wait for the next frame or force a layout update 
		# so the content height recalculates correctly.
		await get_tree().process_frame




@onready var copy_run_data_button = $GameDataCopy/GameDataUI/CopyRunDataButton
@onready var open_playtest_link = $GameDataCopy/GameDataUI/OpenPlaytestLink
@onready var game_data_copy = $GameDataCopy

func _on_open_playtest_link_pressed():
	OS.shell_open("https://discord.com/channels/1294148055288905748/1453604724241862678")

var depressant_count = 0

func _on_copy_run_data_button_pressed():
	var total_log = ""
	
	
	var winloss = "----------\n**LOSS**\n\n"
	if has_won == true:
		winloss = "**WIN**\n\n"
	
	
	var character = "Char: " + str(SaveNum.char_info[str(portrait_id)]["name"])	 + "\n"
	var diff = "Difficulty: " + str(difficulty) + "\n"
	var week = "Week: " + str(today_rework_week) + "\n"
	var token_count = "Tokens: " + str(tokens) + "\n"
	var pillslot = "Pill Slots: " + str(max_pill) + "\n"
	var cardslot = "Buff Rate: " + str(card_modif_mult) + "\n"
	var depressant_counter = "d count: " + str(depressant_count) + "\n"
	
	
	
	total_log += winloss
	total_log += character
	total_log += diff
	total_log += week
	total_log += token_count
	total_log += pillslot
	total_log += cardslot
	total_log += depressant_counter
	
	var all_cards : Array
	
	for x in full_deck:
		var id = full_deck[x]["index"]
		var cardname: String = str(ItemDic.norm_items[str(id)]["name"])
		
		if full_deck[x]["stack"] != 0:
			cardname += "(" + str(full_deck[x]["stack"]) + ")"
		
		all_cards += [cardname]
		
	
	all_cards.sort()
	
	var cards = "\nDECK(" + str(full_deck.size()) +  "):\n"
	for x in all_cards:
		cards += "-" + str(x) + "\n"
	
	var all_perks : Array
	var perkcount = 0
	
	var event_id = 10001
	
	for x in all_passive_buttons:
		if x.myindex != null:
			if x.myindex < 10000:
				var index = x.myindex
				all_perks += [str(PassiveDic.norm_items[str(index)]["name"]) + "(x" + str(x.perk_count) + ")"]
				perkcount += x.perk_count
			elif x.myindex < 20000:
				event_id = x.myindex
			
	all_perks.sort()
	
	var perks = "\nPERKS(" + str(perkcount) + "):\n"
	for x in all_perks:
		perks += "-" + str(x) + "\n"
		
	
	var current_event = "EVENT: "
	if event_id == 10000:
		current_event += "NULL\n"
		
	else:
		current_event += str(PassiveDic.norm_items[str(event_id)]["name"]) + "\n"
	
	total_log += current_event
	total_log += cards
	total_log += perks
	
	total_log += "\n----------"
	
	DisplayServer.clipboard_set(total_log)
	copy_run_data_button.text = "RUN DATA COPIED TO CLIPBOARD!"
	
func show_infoshare():
	if OS.has_feature("PLAYTEST"):
		game_data_copy.visible = true


@onready var interest_tooltip = $TradeScreen/Calendar/TokenControl/InterestTooltip


var can_earn_interest = true

func _on_interest_tooltip_mouse_entered():
	var x = load("res://UIScripts/basic_tooltip.tscn")
	var xx : basic_tooltip = x.instantiate()
	xx.mainscreen = self
	interest_tooltip.add_child(xx)
	
	var needs = tr("[b]MAX INTEREST: ") + str(max_token_interest) + "\n[/b]"
	var expect : float = floorf(tokens/5)
	
	if expect > max_token_interest:
		expect = max_token_interest
		
	var needs2 = tr("[b]EXPECTED INTEREST: ") + str(expect) + "\n\n[/b]"
	if can_earn_interest == false:
		needs = tr("[b]MAX INTEREST: ") + str(0) + "\n[/b]"
		needs2 = tr("[b]EXPECTED INTEREST: ") + str(0) + "\n\n[/b]"

	var desc = tr("AT THE END OF EVERY DAY, EARN +1 TOKEN FOR EVERY 5 TOKENS HELD.")
	var pos = Vector2(interest_tooltip.global_position.x + (interest_tooltip.size.x/2), interest_tooltip.global_position.y)
	xx.setup_tooltip_top_left(needs + needs2 + desc, pos)



func _on_interest_tooltip_mouse_exited():
	if interest_tooltip.get_child_count() > 0:
		for x in interest_tooltip.get_child_count():
			interest_tooltip.get_child(x).queue_free()




var cards_selected_prevday : int = 0

#SETUP EMPOWER BUTTON FOR FALLING KNIFE

func setup_char_6():
	move_mode_button.size.x = 120
	move_mode_highlight.size.x = 120
	remove_mode_button.size.x = 120
	discard_mode_highlight.size.x = 120
	
	remove_mode_button.position.x = 103
	move_mode_button.position.x = -23
	
	merge_mode_button.visible = true
	
	merge_mode_button.add_theme_stylebox_override("normal", load("res://button_templates/merge_normal.tres"))
	merge_mode_button.add_theme_stylebox_override("hover", load("res://button_templates/merge_hover.tres"))
	merge_mode_button.add_theme_stylebox_override("pressed", load("res://button_templates/merge_pressed.tres"))
	merge_mode_button.add_theme_stylebox_override("disabled", load("res://button_templates/merge_disabled.tres"))
	merge_mode_button.add_theme_stylebox_override("focus", load("res://button_templates/merge_focus.tres"))
	

#SETUP ROT BUTTON FOR FALLING KNIFE

func setup_char_8():
	move_mode_button.size.x = 120
	move_mode_highlight.size.x = 120
	remove_mode_button.size.x = 120
	discard_mode_highlight.size.x = 120
	
	remove_mode_button.position.x = 103
	move_mode_button.position.x = -23
	
	merge_mode_button.visible = true
	
	merge_mode_button.text = tr("ROT") + " (-" + str(rot_cost) + ")"
	
	merge_mode_button.add_theme_stylebox_override("normal", load("res://button_templates/rot_normal.tres"))
	merge_mode_button.add_theme_stylebox_override("hover", load("res://button_templates/rot_hover.tres"))
	merge_mode_button.add_theme_stylebox_override("pressed", load("res://button_templates/rot_pressed.tres"))
	merge_mode_button.add_theme_stylebox_override("disabled", load("res://button_templates/rot_disabled.tres"))
	merge_mode_button.add_theme_stylebox_override("focus", load("res://button_templates/rot_focus.tres"))


func _on_steam_link_pressed():
	var isrunning = Steam.isSteamRunning()
	var has_product = Steam.isSubscribed()
	var id = 3166810#OS.get_environment("SteamAppID")
	print("gggggg", id)
	if isrunning == true and has_product == true:
		Steam.activateGameOverlayToStore(int(id))
	else:
		OS.shell_open("https://store.steampowered.com/app/" + str(id))


func check_show_vic_text():
	if vic_text.text == "":
		vic_body.visible = false
	else:
		vic_body.visible = true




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
	

func adjust_font_size_multline(target: RichTextLabel, original_size : int = 0, minimum_size : int = 8, y_pos: int = 0, initial_size = 0):
	if original_size == 0:
		original_size = target.get_theme_font_size("normal_font_size")
	else:
		target.add_theme_font_size_override("normal_font_size", original_size)
	
	if y_pos != 0:
		target.position.y = y_pos
		
	var initial_text : String = target.text
	var initial_offset : float = 0
	
	if initial_size != 0:
		initial_size = target.size.y
	
	print("xxxxx 1; ", target)
	
	
	target.text = "0"
	initial_offset = target.size.y - target.get_content_height()
	
	print("xxxxx size ; ", target.size.y)
	print("xxxxx height ; ", target.get_content_height())
	print("xxxxx ini offset ; ", initial_offset)
	
	target.text = initial_text
	
	
#	var max_line = 1
#
#	max_line += target.text.count(" ")
#
#
	
	if target.get_content_height() > initial_size:
		
		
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
	
	print("xxxxx position diff ", (new_offset - initial_offset) / 2)
	
	
	print("xxxxx position ", target.position.y)
	
func adjust_font_size_button(target: Button, original_font_size: int = 0, original_size : int = 0, max_size : int = 999, reset_size = true):
	if original_font_size == 0 or reset_size == false:
		original_font_size = target.get_theme_font_size("font_size")
		#original_size = target.get_theme_font_size("normal_font_size")
	else:
		target.add_theme_font_size_override("font_size", original_font_size)
	
	var initial_size = original_size
	var initial_text : String = target.text
	var initial_offset = 0
	
	
	if target.size.x > max_size or reset_size == false:
		var x = 0
		while target.size.x > max_size and target.get_theme_font_size("font_size") > 8:
			target.add_theme_font_size_override("font_size", original_font_size - x)
			x += 1
			target.size.x = 0
	else:
		target.size.x = original_size
	
	
	


func loc_numbers(target: String) -> String:
	
	if TranslationServer.get_locale() == "pl" or TranslationServer.get_locale() == "fr" or TranslationServer.get_locale() == "de" or TranslationServer.get_locale() == "ru":
		target = target.replace(",", " ")
		target = target.replace(".", ",")
	
	elif TranslationServer.get_locale() == "pt_BR" or TranslationServer.get_locale() == "it":
		# star(*) is temp
		target = target.replace(".", "*")
		target = target.replace(",", ".")
		target = target.replace("*", ",")
	
	
	return target
	
	
func loc_currency(target: String) -> String:
	
	if TranslationServer.get_locale() == "pl" or TranslationServer.get_locale() == "fr" or TranslationServer.get_locale() == "de" or TranslationServer.get_locale() == "it" or TranslationServer.get_locale() == "ru":
		target = target.replace("$", "")
		target += " $"
	
	elif TranslationServer.get_locale() == "pt_BR":
		target = target.replace("$", "$ ")
	
	return target
	

@onready var replay_button_gameover = $GameOverScreen/GameOverFrame/ReplayButtonGameover
@onready var mainmenu_button_gameover = $GameOverScreen/GameOverFrame/MainmenuButtonGameover


func setup_text_ui():
	
	adjust_font_size_button(replay_button_gameover, 30, 224, 225)
	adjust_font_size_button(mainmenu_button_gameover, 30, 224, 225)
	adjust_font_size_button(continue_button, 30, 224, 225)
	adjust_font_size_button(replay_button, 30, 224, 225)
	adjust_font_size_button(mainmenu_button, 30, 224, 225)
	
	
	adjust_font_size_multline(deal_button_text, 32, 8, 7, 35)
	adjust_font_size_multline(discard_button_text, 32, 8, 7, 35)
	adjust_font_size_multline(short_button_text, 32, 8, 6, 35)
	
	adjust_font_size(trade_reward_text, 16, 8, 50)
	adjust_font_size(skip_reward_text, 16, 8, 7)
	adjust_font_size(short_reward_text, 16, 8, 50)
	
	adjust_font_size(cards_title, 35, 8, -6)
	
	adjust_font_size(target_text, 18, 8, 317)
	
	adjust_font_size(boost_text, 20, 8, 6)
	
	adjust_font_size(load_text, 64, 8, 433)
	
	adjust_font_size(price_var_text, 25, 12, 9)
	
	adjust_font_size(day_text_3, 20, 8, 611)
	adjust_font_size(day_text_4, 20, 8, 631)
	
	adjust_font_size_button(move_mode_button, 16, 140, 141, false)
	adjust_font_size_button(remove_mode_button, 16, 140, 141, false)
	adjust_font_size_button(merge_mode_button, 16, 140, 141, false)
	
	#adjust_font_size_button(all_cards_button, 20, 207, 208, false)
	
	if TranslationServer.get_locale() == "ru":
		all_cards_button.add_theme_font_size_override("font_size", 16)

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
				

#@onready var buy_queued_progress_button = $TradeScreen/MySkills/ButtonControls/BuyQueuedButton/BuyQueuedProgressButton
@onready var highlight_trade_button = $TradeScreen/MySkills/ButtonControls/HighlightTradeButton
@onready var buy_queued_progress_button = $TradeScreen/MySkills/ButtonControls/BuyQueuedProgressButton
@onready var highlight_short_button = $TradeScreen/MySkills/ButtonControls/HighlightShortButton
@onready var highlight_skip_button = $TradeScreen/MySkills/ButtonControls/HighlightSkipButton
@onready var skip_button_tooltip_holder = $TradeScreen/MySkills/ButtonControls/SkipRoundButton/SkipButtonTooltipHolder






#CONTROLLER

var is_controller = false:
	set(value):
		
			is_controller = value
			
			if tutorial_enabled == false:
				if is_controller == true:
					toggle_controller()
					
				elif is_controller == false:
					untoggle_controller()
			
			elif tutorial_enabled == true:
				
				
				if tutorial.visible == false:
					recursive_update_button_focus(self, 2)
				else:
					recursive_update_button_focus(tutorial, 2)
				
					tutorial_next_button.grab_focus()
			
	
func untoggle_controller():
	
	recursive_update_button_focus(self, 0)

func toggle_controller():
	
	recursive_update_button_focus(self, 2)
	
	if tutorial_next_button.visible == true and tutorial_next_button.disabled == false:
		tutorial_next_button.grab_focus()
	elif start_button_contro.visible == true:
		start_day_button.focus_mode = 2
		start_day_button.grab_focus()
	elif next_button_control.visible == true:
		next_button.focus_mode = 2 
		next_button.grab_focus()
	elif queued_skills.get_child(0) is MySkillButton:
		queued_skills.get_child(0).grab_focus()
	else:
		temp_focus_button.grab_focus()
		
	

@onready var profile_screen = $ProfileScreen


func recursive_update_button_focus(target: Node, control_mode: int):
	if is_controller == true:
		if target != null and target != profile_screen and target != back_to_home_button and target != surrender_button and target != settings_button:
			if target is BaseButton:
				target.focus_mode = control_mode
				print(target)
			if target is MySkillButton or target is MyPassiveButton:
				if target.myindex != null:
					target.focus_mode = control_mode
				else:
					target.focus_mode = 0
					
					
			for x in target.get_children():
				recursive_update_button_focus(x, control_mode)
				
			
			
func _on_tuto_next_visibility_changed():
	if tuto_next.visible == true:
		if is_controller == true:
			tutorial_next_button.focus_mode = 2
			tutorial_next_button.grab_focus()

@onready var controller_pill_hotkey = $TradeScreen/Consumable/ControllerPillHotkey

func _on_pill_hbox_child_order_changed():
#	for x in pill_hbox.get_children():
#		if x is pill:
#			if x.get_index() == pill_hbox.get_child_count() - 1:
#				x.controller_pill_hotkey.visible = true
#			else:
#				x.controller_pill_hotkey.visible = false
#
	if controller_pill_hotkey != null:
		if pill_hbox.get_child_count() == 0 :
			controller_pill_hotkey.visible = false
		else:
			controller_pill_hotkey.visible = true
		
		
func _on_guide_combo_focus_entered():
	_on_guide_combo_mouse_entered()


func _on_guide_combo_focus_exited():
	_on_guide_combo_mouse_exited()
	


func _on_interest_tooltip_focus_entered():
	_on_interest_tooltip_mouse_entered()


func _on_interest_tooltip_focus_exited():
	_on_interest_tooltip_mouse_exited()


func _on_shorts_tooltip_focus_entered():
	_on_shorts_tooltip_mouse_entered()


func _on_shorts_tooltip_focus_exited():
	_on_shorts_tooltip_mouse_exited()



func _on_buy_queued_button_focus_entered():
	_on_buy_queued_button_mouse_entered()



func _on_buy_queued_button_focus_exited():
	_on_buy_queued_button_mouse_exited()
	#if mouse_in_buy_button == false:
	if buy_button_tooltip_holder.get_child_count() > 0:
		for x in buy_button_tooltip_holder.get_child_count():
			buy_button_tooltip_holder.get_child(x).queue_free()
	
	highlight_trade_button.visible = false
	
	print("trade exit focus", buy_queued_button.get_child_count())
	
	

func _on_skip_round_button_focus_entered():
	_on_skip_round_button_mouse_entered()

func _on_skip_round_button_focus_exited():
	_on_skip_round_button_mouse_exited()
	
		
	#if mouse_in_skip_button == false:
	if skip_button_tooltip_holder.get_child_count() > 0:
		for x in skip_button_tooltip_holder.get_child_count():
			skip_button_tooltip_holder.get_child(x).queue_free()
	
	highlight_skip_button.visible = false
	
	print("skip exit focus", skip_button_tooltip_holder.get_child_count())
	
func _on_short_queued_button_focus_entered():
	_on_short_queued_button_mouse_entered()

func _on_short_queued_button_focus_exited():
	_on_short_queued_button_mouse_exited()
	
	#if mouse_in_short_button == false:
	if short_button_tooltip_holder.get_child_count() > 0:
		for x in short_button_tooltip_holder.get_child_count():
			short_button_tooltip_holder.get_child(x).queue_free()
	
	highlight_short_button.visible = false







			


#func _on_queued_skills_child_order_changed():
#	for x in queued_skills.get_children():
#		if x is MySkillButton:
#			x.setup_focuses()


func _on_temp_focus_button_focus_exited():
	temp_focus_button.focus_mode = 0


func _on_cursor_hide_timer_timeout():
	if tutorial_enabled == true:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)



#CUSTOM OPTIONS
var cus_early_week_debt_mult = 0
var cus_week_debt_mult = 0

var cus_all_pool = false
var cus_short_sell = false
var cus_can_skip_card_sel = false

var cus_stacking_balance = false
var cus_fluid_target_based_on_balance = false
var cus_deduct_balance = false
