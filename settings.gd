extends Control

class_name settings



func _ready():
	if FileAccess.file_exists("user://settings.save") == false:
		
		var global_settings_data = global_settings.new()
		save_settings_as_json(global_settings_data)
		
#	if FileAccess.file_exists("user://settings.tres") == false:
#		global_settings_data = global_settings.new()
#		ResourceSaver.save(global_settings_data, "user://settings.tres")
#
	update_settings_load()
	

func save_settings_as_json(data):
	var save_file = FileAccess.open("user://settings.save", FileAccess.WRITE)	
	var settingsavedata = {
		"master_vol" : data.master_vol,
		"sfx_vol" : data.sfx_vol,
		"bgm_vol" : data.bgm_vol,
		"fullscreen" : data.fullscreen,
		"filter" : data.filter,
		"fov" : data.fov,
		"resizable_window" : data.resizable_window,
		"glow" : data.glow,
		"mouse_move" : data.mouse_move,
		"screenshake" : data.screenshake,
		"game_speed" : data.game_speed,
		}
	
	var jsonstring = JSON.stringify(settingsavedata)
	
	save_file.store_line(jsonstring)
	

@onready var master_volume_title = $Sound/MasterSound/MasterVolumeTitle
@onready var master_volume_current = $Sound/MasterSound/MasterVolumeCurrent

@onready var sfx_title = $Sound/SFX/SfxTitle
@onready var sfx_current = $Sound/SFX/SfxCurrent

@onready var music_title = $Sound/MUSIC/MusicTitle
@onready var music_current = $Sound/MUSIC/MusicCurrent

@onready var master_volume_bar = $Sound/MasterSound/MasterVolumeBar
@onready var sfx_volume_bar = $Sound/SFX/SfxVolumeBar
@onready var music_volume_button = $Sound/MUSIC/MusicVolumeButton

@onready var display_mode_button = $Display/DisplayMode/DisplayModeButton
@onready var crt_button = $Display/CrtEffect/CrtButton
@onready var fov_button = $Display/FovEffect/FovButton
@onready var glow_button = $Display/GlowEffect/GlowButton
@onready var mouse_button = $Display/MouseMovement/MouseButton
@onready var game_speed_button = $Display/GameSpeed/GameSpeedButton


#SETUP UI BASED ON CURRENT SETTING
func update_settings_load():
	#var global_settings_data : global_settings = SafeResourceLoader.load("user://settings.tres")

	var savefile = FileAccess.open("user://settings.save", FileAccess.READ_WRITE)
	
	var global_settings_data = JSON.parse_string(savefile.get_as_text())
	
	if global_settings_data["fullscreen"] == true:
		display_mode_button.button_pressed = true
		#DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	#else:
		#DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		
	if global_settings_data["filter"] == true:
		crt_button.button_pressed = true
	
	if global_settings_data["screenshake"] == true:
		fov_button.button_pressed = true
		
	if global_settings_data["glow"] == true:
		glow_button.button_pressed = true
		
	if global_settings_data["mouse_move"] == true:
		mouse_button.button_pressed = true
	
	if global_settings_data["game_speed"] == 2:
		game_speed_button.button_pressed = true

	master_volume_bar.value = global_settings_data["master_vol"]
	sfx_volume_bar.value = global_settings_data["sfx_vol"]
	music_volume_button.value = global_settings_data["bgm_vol"]
	
	master_volume_current.text = "[right]" + str(global_settings_data["master_vol"]) + "%"
	sfx_current.text = "[right]" + str(global_settings_data["sfx_vol"]) + "%"
	music_current.text = "[right]" + str(global_settings_data["bgm_vol"]) + "%"

var mainscreen

func update_settings_save():
	#var global_settings_data : global_settings = SafeResourceLoader.load("user://settings.tres")
	
	var savefile = FileAccess.open("user://settings.save", FileAccess.READ_WRITE)
	
	var global_settings_data = JSON.parse_string(savefile.get_as_text())
	
	
	if display_mode_button.button_pressed == true:
		global_settings_data["fullscreen"] = true
		
	else:
		global_settings_data["fullscreen"] = false
		#DisplayServer.window_set_size(global_settings_data.screen_res)
	
		
	if crt_button.button_pressed == true:
		global_settings_data["filter"] = true
	else:
		global_settings_data["filter"] = false
	
	if fov_button.button_pressed  == true:
		global_settings_data["screenshake"] = true
	else:
		global_settings_data["screenshake"] = false
	
	if glow_button.button_pressed  == true:
		global_settings_data["glow"] = true
	else:
		global_settings_data["glow"] = false
	
	if mouse_button.button_pressed == true:
		global_settings_data["mouse_move"] = true
	else:
		global_settings_data["mouse_move"] = false
	
	if game_speed_button.button_pressed == true:
		global_settings_data["game_speed"] = 2
	else:
		global_settings_data["game_speed"] = 1

	
	global_settings_data["master_vol"] = master_volume_bar.value
	global_settings_data["sfx_vol"] = sfx_volume_bar.value
	global_settings_data["bgm_vol"] = music_volume_button.value
	
	#ResourceSaver.save(global_settings_data, "user://settings.tres")
	
	
	var jsonstring = JSON.stringify(global_settings_data)
	
	savefile.store_line(jsonstring)
	
	
	savefile.close()
	
	mainscreen.setup_settings()



func _on_h_slider_value_changed(value):
	master_volume_bar.value = value
	master_volume_current.text = "[right]" + str(value) + "%"
	#update_settings_save()
	
func _on_sfx_slider_value_changed(value):
	sfx_volume_bar.value = value
	sfx_current.text = "[right]" + str(value) + "%"
	#update_settings_save()
	

func _on_music_slider_value_changed(value):
	music_volume_button.value = value
	music_current.text = "[right]" + str(value) + "%"
	#update_settings_save()


func _on_display_mode_button_pressed():
	#var global_settings_data : global_settings = SafeResourceLoader.load("user://settings.tres")
	
	var savefile = FileAccess.open("user://settings.save", FileAccess.READ_WRITE)
	
	var global_settings_data = JSON.parse_string(savefile.get_as_text())
	
	
	if display_mode_button.button_pressed == true:
		global_settings_data["screen_res"] = DisplayServer.window_get_size()
		#DisplayServer.window_set_size(global_settings_data.screen_res)
	
	
	var jsonstring = JSON.stringify(global_settings_data)
	
	savefile.store_line(jsonstring)
	
	savefile.close()
	
	update_settings_save()


func _on_crt_button_pressed():
	update_settings_save()


func _on_fov_button_pressed():
	update_settings_save()


func _on_glow_button_pressed():
	update_settings_save()


func _on_master_slider_drag_ended(value_changed):
	if value_changed == true:
		update_settings_save()


func _on_sfx_slider_drag_ended(value_changed):
	if value_changed == true:
		update_settings_save()


func _on_music_slider_drag_ended(value_changed):
	if value_changed == true:
		update_settings_save()


func _on_mouse_button_pressed():
	update_settings_save()


func _on_game_speed_button_pressed():
	update_settings_save()
