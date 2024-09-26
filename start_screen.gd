extends Node2D



@onready var main_buttons = $MainButtons
@onready var title = $Title
@onready var select_data = $SelectData

@onready var stats_screen = $StatsScreen
@onready var confirm_screen = $ConfirmScreen

@onready var chart = $chart
@onready var chart_screen = $chart/ChartScreen


#audio
@onready var click_audio = $Audio/clickAudio
@onready var hover_audio = $Audio/hoverAudio



var bgstock : stock

var real_main = false


var zoom_level = 1
func _ready():
	var global_save_data : global_save
	
	if FileAccess.file_exists("user://savegame0.tres") == false:
		global_save_data = global_save.new()
		ResourceSaver.save(global_save_data, "user://savegame0.tres")
	
	
	
	var new = load("res://stock.tscn")
	bgstock = new.instantiate()
	bgstock.main_screen = self
	chart.add_child(bgstock)
	bgstock.add_bar(randi_range(100,120))
	bgstock.tween_time = 2
	bgstock.change_bar_zoom(1.5)
	
	var lowpass = AudioServer.get_bus_effect(2,0)
	lowpass.cutoff_hz = 2000
	var tween = self.create_tween()
	tween.tween_property(bgm, "volume_db", 0, 3).from(-3)
	
func _on_timer_timeout():
	bgstock.add_bar(1)
	if bgstock.my_data.has(str(bgstock.day + 1)) == false:
		bgstock.day -= 100

@onready var main_camera = $MainCamera

func _input(event):
	if event is InputEventMouseMotion:
		var drag_mult = 0.05
		main_camera.drag_horizontal_offset = (1*drag_mult)*((main_camera.global_position.x - get_global_mouse_position().x) - 640)/ (-640 - 640)-(0.5*drag_mult)
		main_camera.drag_vertical_offset = (1*drag_mult)*((main_camera.global_position.y - get_global_mouse_position().y) - 180)/ (-180 - 180)-(0.5*drag_mult)
	

	if event.is_action_pressed("ui_text_indent"):
		print("indent")
		TranslationServer.set_locale("en")
		
	if event.is_action_pressed("ui_redo"):
		print("redo")
		TranslationServer.set_locale("ko")
	
	
#MAIN
func _on_play_button_pressed():
	click_audio.play()
	main_buttons.visible = false
	title.visible = false
	
	select_data.visible = true

func _on_exit_button_pressed():
	click_audio.play()
	get_tree().quit()

func _on_stats_button_pressed():
	click_audio.play()
	main_buttons.visible = false
	title.visible = false
	
	update_stats()
	stats_screen.visible = true



#SELECT SAVE
@onready var confirm_text_data = $ConfirmScreen/ConfirmData/ConfirmTextData
@onready var confirm_data = $ConfirmScreen/ConfirmData
@onready var confirm_time_data = $ConfirmScreen/ConfirmData/ConfirmTimeData

@onready var confirm_no_data = $ConfirmScreen/ConfirmNoData
@onready var confirm_load = $ConfirmScreen/ConfirmButtons/ConfirmLoad
@onready var confirm_delete = $ConfirmScreen/ConfirmButtons/ConfirmDelete
@onready var profile_pic = $ConfirmScreen/ConfirmData/ProfilePic


func _on_save_1_pressed():
	click_audio.play()
	SaveNum.save_number = 1
	confirm_screen.visible = true
	select_data.visible = false
	
	if FileAccess.file_exists("user://savegame" + str(SaveNum.save_number) + ".tres"):
		var save_data : SaveLoader = load("user://savegame" + str(SaveNum.save_number) + ".tres") as SaveLoader
		
		
		profile_pic.texture = load("res://Graphics/Portraits/TempPort" + str(save_data.portrait_id) + ".png")
		
		confirm_time_data.text = "[right]" + str(save_data.playtime_total)
		confirm_text_data.text = "[right]$" + str(save_data.total_value) + "\n" + str(save_data.age) + "\n" + str(save_data.level)
		
		confirm_data.visible = true
		confirm_no_data.visible = false
		confirm_load.text = "LOAD"
		confirm_delete.disabled = false
	else:
		confirm_text_data.text = "[right]0\n0\n0\n"
		confirm_data.visible = false
		confirm_no_data.visible = true
		confirm_load.text = "NEW GAME"
		confirm_delete.disabled = true
		

func _on_save_2_pressed():
	click_audio.play()
	SaveNum.save_number = 2
	confirm_screen.visible = true
	select_data.visible = false
	
	if FileAccess.file_exists("user://savegame" + str(SaveNum.save_number) + ".tres"):
		var save_data : SaveLoader = load("user://savegame" + str(SaveNum.save_number) + ".tres") as SaveLoader
		
		profile_pic.texture = load("res://Graphics/Portraits/TempPort" + str(save_data.portrait_id) + ".png")
		confirm_time_data.text = "[right]" + str(save_data.playtime_total)
		confirm_text_data.text = "[right]$" + str(save_data.total_value) + "\n" + str(save_data.age) + "\n" + str(save_data.level)
		
		confirm_data.visible = true
		confirm_no_data.visible = false
		confirm_load.text = "LOAD"
		confirm_delete.disabled = false
	else:
		confirm_text_data.text = "[right]0\n0\n0\n"
		confirm_data.visible = false
		confirm_no_data.visible = true
		confirm_load.text = "NEW GAME"
		confirm_delete.disabled = true


func _on_save_3_pressed():
	click_audio.play()
	SaveNum.save_number = 3
	confirm_screen.visible = true
	select_data.visible = false
	
	if FileAccess.file_exists("user://savegame" + str(SaveNum.save_number) + ".tres"):
		var save_data : SaveLoader = load("user://savegame" + str(SaveNum.save_number) + ".tres") as SaveLoader
		
		
		profile_pic.texture = load("res://Graphics/Portraits/TempPort" + str(save_data.portrait_id) + ".png")
		confirm_time_data.text = "[right]" + str(save_data.playtime_total)
		confirm_text_data.text = "[right]$" + str(save_data.total_value) + "\n" + str(save_data.age) + "\n" + str(save_data.level)
		
		confirm_data.visible = true
		confirm_no_data.visible = false
		confirm_load.text = "LOAD"
		confirm_delete.disabled = false
	else:
		confirm_text_data.text = "[right]0\n0\n0\n"
		confirm_data.visible = false
		confirm_no_data.visible = true
		confirm_load.text = "NEW GAME"
		confirm_delete.disabled = true


@onready var select_profile_pic = $ConfirmScreen/ConfirmNoData/SelectProfilePic

var portrait_id : int = 0
var max_portrait_id = 3

func _on_next_profile_image_pressed():
	#click_audio.play()
	if portrait_id < max_portrait_id:
		portrait_id += 1
	else:
		portrait_id = 0	
	
	update_portrait()


func _on_prev_profile_image_pressed():
	#click_audio.play()
	if portrait_id > 0:
		portrait_id -= 1
	else:
		portrait_id = max_portrait_id	
	
	update_portrait()

func update_portrait():
	select_profile_pic.texture = load("res://Graphics/Portraits/TempPort" + str(portrait_id) + ".png")
	SaveNum.new_prof_pic = portrait_id

func _on_select_back_pressed():
	back_audio.play()
	select_data.visible = false
	title.visible = true
	main_buttons.visible = true




#CONFIRM SAVE
@onready var animation_player = $AnimationPlayer
@onready var bgm = $BGM

@onready var play_audio = $Audio/playAudio
@onready var back_audio = $Audio/backAudio


func _on_confirm_load_pressed():
	play_audio.play()
	var tween = self.create_tween()
	tween.tween_property(bgm, "volume_db", -100, 2).set_trans(Tween.TRANS_LINEAR)
	animation_player.play("load")
	
	
func load_game():
	
	if FileAccess.file_exists("user://savegame" + str(SaveNum.save_number) + ".tres") == false:
		var global_save_data: global_save = load("user://savegame0.tres") as global_save
		global_save_data.game_count += 1
		
		ResourceSaver.save(global_save_data, "user://savegame0.tres")
	
	get_tree().change_scene_to_file("res://MainScreen.tscn")
	

func _on_confirm_delete_pressed():
	back_audio.play()
	selected_file = "user://savegame" + str(SaveNum.save_number) + ".tres"
	confirm_screen.visible = false
	trigger_simple_popup("DELETE SAVE "  + str(SaveNum.save_number), "DO YOU REALLY WISH TO DELETE SAVE AND PERMANENTLY ERASE ALL ITS DATA?")

func _on_confirm_back_pressed():
	back_audio.play()
	confirm_screen.visible = false
	select_data.visible = true





#STATS

@onready var stats_text_data = $StatsScreen/StatsDataLeft/StatsTextData
@onready var stats_reset_button = $StatsScreen/StatsButtons/StatsResetButton

func update_stats():
	var global_save_data : global_save
	
	if FileAccess.file_exists("user://savegame0.tres") == false:
		stats_text_data.text = "[right]0\n0\n0\n"
		stats_reset_button.disabled = true
	else:
		global_save_data = load("user://savegame0.tres") as global_save
		stats_reset_button.disabled = false

	
		stats_text_data.text = "[right]" + str(global_save_data.game_count) + "\n$" + str(global_save_data.trade_amount) + "\n" + str(global_save_data.trade_count) + "\n"
	

func _on_stats_reset_button_pressed():
	click_audio.play()
	selected_file = "user://savegame0.tres"
	stats_screen.visible = false
	trigger_simple_popup("DELETE LIFETIME STATISTICS", "DO YOU REALLY WISH TO DELETE AND PERMANENTLY ERASE ALL YOUR LIFETIME DATA?")


func _on_stats_close_button_pressed():
	click_audio.play()
	stats_screen.visible = false
	title.visible = true
	main_buttons.visible = true



func delete_save(delete_link : String):
	if FileAccess.file_exists(delete_link):
		DirAccess.remove_absolute(delete_link)		

	var global_save_data : global_save
	
	if FileAccess.file_exists("user://savegame0.tres") == false:
		global_save_data = global_save.new()
		ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		
		
		
		
@onready var pop_up_title = $ProfilePopUpWindow/SimplePopUpBox/PopUpTitle
@onready var pop_up_desc = $ProfilePopUpWindow/SimplePopUpBox/PopUpDesc
@onready var pop_up_clear_button = $ProfilePopUpWindow/SimplePopUpBox/PopUpClearButton
@onready var profile_pop_up_window = $ProfilePopUpWindow
@onready var button_coverer = $ButtonCoverer


		
func trigger_simple_popup(title_text:String, desc_text:String):
	
	pop_up_title.text = "[center]" + title_text
	pop_up_desc.text = "[center]" + desc_text
	
	var popup_desc_tween = pop_up_desc.create_tween()
	popup_desc_tween.tween_property(pop_up_desc, "visible_ratio", 1.0, 0.8).from(0.0)
	
	profile_pop_up_window.visible = true
	button_coverer.visible = true

var selected_file : String

func _on_pop_up_clear_button_pressed():
	click_audio.play()
	delete_save(selected_file)
	profile_pop_up_window.visible = false
	title.visible = true
	main_buttons.visible = true
	
func _on_pop_up_clear_button_2_pressed():
	click_audio.play()
	profile_pop_up_window.visible = false
	select_data.visible = true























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
