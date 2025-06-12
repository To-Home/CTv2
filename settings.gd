extends Control

class_name settings



func _ready():
	if FileAccess.file_exists("user://settings_demo.save") == false:
		
		var global_settings_data = global_settings.new()
		save_settings_as_json(global_settings_data)
		
#	if FileAccess.file_exists("user://settings.tres") == false:
#		global_settings_data = global_settings.new()
#		ResourceSaver.save(global_settings_data, "user://settings.tres")
#
	update_settings_load()
	

func save_settings_as_json(data):
	var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)	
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
		
		"noise" : data.noise,
		"big_tooltip" : data.big_tooltip,
		"queued_time_mult" : data.queued_time_mult,
		"card_popup" : data.card_popup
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
@onready var glow_button = $Display/GlowEffect/GlowButton
@onready var mouse_button = $Display/MouseMovement/MouseButton
@onready var game_speed_button = $Gameplay/GameSpeed/GameSpeedButton
@onready var fov_button = $Gameplay/FovEffect/FovButton

@onready var noise_button = $Display/NoiseFilter/NoiseButton
@onready var big_tooltip_button = $Gameplay/DisplayMode4/BigTooltipButton
@onready var card_speed_button = $Gameplay/DisplayMode/card_speed_button
@onready var card_popup_button = $Gameplay/DisplayMode2/CardPopupButton

@onready var lang_eng_button = $Language/HBoxContainer/LangEngButton
@onready var lang_kor_button = $Language/HBoxContainer/LangKorButton
@onready var lang_jpn_button = $Language/HBoxContainer/LangJpnButton
@onready var lang_chn_button = $Language/HBoxContainer/LangChnButton

@onready var lang_restart_button = $Language/LangRestartButton

#SETUP UI BASED ON CURRENT SETTING
func update_settings_load():
	#var global_settings_data : global_settings = SafeResourceLoader.load("user://settings.tres")

	var savefile = FileAccess.open("user://settings_demo.save", FileAccess.READ)
	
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
	
	
	if global_settings_data["noise"] == true:
		noise_button.button_pressed = true
	
	
	if global_settings_data["big_tooltip"] == true:
		big_tooltip_button.button_pressed = true
		tooltip.scale.x = 1.2
		tooltip.scale.y = 1.2
	
	if global_settings_data["queued_time_mult"] == 2:
		card_speed_button.button_pressed = true
	
	if global_settings_data["card_popup"] == true:
		card_popup_button.button_pressed = true
		
		
	master_volume_bar.value = global_settings_data["master_vol"]
	sfx_volume_bar.value = global_settings_data["sfx_vol"]
	music_volume_button.value = global_settings_data["bgm_vol"]
	
	master_volume_current.text = "[right]" + str(global_settings_data["master_vol"]) + "%"
	sfx_current.text = "[right]" + str(global_settings_data["sfx_vol"]) + "%"
	music_current.text = "[right]" + str(global_settings_data["bgm_vol"]) + "%"

var mainscreen

func update_settings_save():
	#var global_settings_data : global_settings = SafeResourceLoader.load("user://settings.tres")
	
	var savefile = FileAccess.open("user://settings_demo.save", FileAccess.READ_WRITE)
	
	var global_settings_data = JSON.parse_string(savefile.get_as_text())
	
	savefile.close()
	
#	var currenttheme : Theme = self.get_theme()
#	if TranslationServer.get_locale() == "en":
#		#print("///locale = korean")
#		var newfont: Font = load("res://fonts/BIOSfontII.ttf")
#		currenttheme.set_default_font(newfont)
#		lang_eng_button.button_pressed = true
#
#	elif TranslationServer.get_locale() == "ko":
#		#print("///locale = korean")
#		var newfont: Font = load("res://fonts/BIOSfontII.ttf")
#		currenttheme.set_default_font(newfont)
#		lang_kor_button.button_pressed = true
#	elif TranslationServer.get_locale() == "ja":
#		#print("///locale = korean")
#		var newfont: Font = load("res://fonts/Nosutaru-dotMPlusH-10-Regular.ttf")
#		currenttheme.set_default_font(newfont)
#		lang_jpn_button.button_pressed = true
#	elif TranslationServer.get_locale() == "cn":
#		#print("///locale = korean")
#		var newfont: Font = load("res://fonts/ark-pixel-10px-monospaced-zh_cn.ttf")
#		currenttheme.set_default_font(newfont)
#		lang_chn_button.button_pressed = true
#
#	var save_result = ResourceSaver.save(currenttheme, "res://UIScripts/BasicUiTheme.tres")
#
	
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
	
	if noise_button.button_pressed == true:
		global_settings_data["noise"] = true
	else:
		global_settings_data["noise"] = false
	
	if big_tooltip_button.button_pressed == true:
		global_settings_data["big_tooltip"] = true
		tooltip.scale.x = 1.2
		tooltip.scale.y = 1.2
	else:
		global_settings_data["big_tooltip"] = false
		tooltip.scale.x = 1
		tooltip.scale.y = 1
	
	if card_speed_button.button_pressed == true:
		global_settings_data["queued_time_mult"] = 2
	else:
		global_settings_data["queued_time_mult"] = 1
	
	
	if card_popup_button.button_pressed == true:
		global_settings_data["card_popup"] = true
	else:
		global_settings_data["card_popup"] = false
	
	
	
	global_settings_data["master_vol"] = master_volume_bar.value
	global_settings_data["sfx_vol"] = sfx_volume_bar.value
	global_settings_data["bgm_vol"] = music_volume_button.value
	
	#ResourceSaver.save(global_settings_data, "user://settings.tres")
	
	
	var jsonstring = JSON.stringify(global_settings_data)
	
	var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)  # Clears file
	save_file.store_string(jsonstring)  # Writes your clean JSON
	save_file.close()
	
	mainscreen.setup_settings()



func _on_h_slider_value_changed(value):
	master_volume_bar.value = value
	master_volume_current.text = "[right]" + str(value) + "%"
	update_settings_save()
	#update_settings_save()
	
func _on_sfx_slider_value_changed(value):
	sfx_volume_bar.value = value
	sfx_current.text = "[right]" + str(value) + "%"
	update_settings_save()
	#update_settings_save()
	

func _on_music_slider_value_changed(value):
	music_volume_button.value = value
	music_current.text = "[right]" + str(value) + "%"
	update_settings_save()
	#update_settings_save()


func _on_display_mode_button_pressed():
	#var global_settings_data : global_settings = SafeResourceLoader.load("user://settings.tres")
	
	var savefile = FileAccess.open("user://settings_demo.save", FileAccess.READ_WRITE)
	
	var global_settings_data = JSON.parse_string(savefile.get_as_text())
	
	savefile.close()
	
	if display_mode_button.button_pressed == true:
		#global_settings_data["screen_res"] = DisplayServer.window_get_size()
		global_settings_data["screen_res_x"] = DisplayServer.window_get_size().x
		global_settings_data["screen_res_y"] = DisplayServer.window_get_size().y
		#DisplayServer.window_set_size(global_settings_data.screen_res)
	
	
	var jsonstring = JSON.stringify(global_settings_data)
	
	var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)  # Clears file
	save_file.store_string(jsonstring)  # Writes your clean JSON
	save_file.close()
	
	update_settings_save()


func _on_crt_button_pressed():
	update_settings_save()


func _on_fov_button_pressed():
	update_settings_save()


func _on_noise_button_pressed():
	update_settings_save()


func _on_big_tooltip_button_pressed():
	update_settings_save()


func _on_card_speed_button_pressed():
	update_settings_save()


func _on_glow_button_pressed():
	update_settings_save()



func _on_card_popup_button_pressed():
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

func _on_lang_eng_button_pressed():
	if TranslationServer.get_locale() != "en":
		TranslationServer.set_locale("en")
		Events.change_scene.emit("res://start_screen.tscn")


func _on_lang_kor_button_pressed():
	if TranslationServer.get_locale() != "ko":
		TranslationServer.set_locale("ko")
		Events.change_scene.emit("res://start_screen.tscn")


func _on_lang_jpn_button_pressed():
	Events.change_scene.emit("res://start_screen.tscn")


func _on_lang_chn_button_pressed():
	Events.change_scene.emit("res://start_screen.tscn")


@onready var tooltip = $Tooltip
@onready var tuto_message_frame = $Tooltip/Control/TutoMessageFrame
@onready var desc_frame = $Tooltip/Control/TutoMessageFrame/Desc/DescFrame
@onready var tooltip_desc = $Tooltip/Control/TutoMessageFrame/Desc/DescFrame/TooltipDesc
@onready var tooltip_arrow = $Tooltip/Control/TutoMessageFrame/tooltipArrow


func get_visual_width(text: String, target: RichTextLabel) -> int:
	var label := target.duplicate()
	label.text = text
	
	label.visible = false
	add_child(label)
	label.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	label.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	label.set_anchors_preset(Control.PRESET_TOP_LEFT)
	#await get_tree().process_frame  # Let layout update
	var width = label.get_minimum_size().x
	label.queue_free()
	return width


func wrap_text(target: RichTextLabel) -> String:
	if TranslationServer.get_locale() == "ko":
		var original := target.text
		var font := target.get_theme_font("normal_font", "RichTextLabel")
		var stylebox := target.get_theme_stylebox("normal", "RichTextLabel")
		var max_width := target.size.x - stylebox.get_margin(SIDE_LEFT) - stylebox.get_margin(SIDE_RIGHT)

		var words := original.split(" ", false)
		var result := ""
		var current_line := ""
		var current_width := 0

		for word in words:
			var visible_word := strip_bbcode(word)
			var word_width = await get_visual_width(visible_word, target)
			var space_width := await get_visual_width(" ", target)

			var needs_space = current_line != ""
			var projected_width = current_width + word_width
			if current_line != "":
				projected_width += space_width

			if projected_width > max_width:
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
		return result


	else:
		return target.text
	
func strip_bbcode(text: String) -> String:
	var re := RegEx.new()
	re.compile("\\[/?[a-zA-Z0-9=#]+\\]")
	return re.sub(text, "", true)
	

func show_tooltip(desc: String, newposition: Vector2):
	tooltip.global_position = newposition
	
	tooltip_desc.text = desc
	
	tooltip_desc.text = await mainscreen.wrap_text(tooltip_desc)
	
	tooltip.visible = true
	
	desc_frame.size.y = tooltip_desc.get_content_height() + 10
	tuto_message_frame.size.y = tooltip_desc.get_content_height() + 22
	
	
	tuto_message_frame.position.y = 0 - (tuto_message_frame.size.y + 35)
	tooltip_arrow.position.y = (tuto_message_frame.size.y)



func _on_display_mode_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, GAME WILL BE DISPLAYED IN FULLSCREEN MODE."), display_mode_button.global_position)


func _on_display_mode_button_mouse_exited():
	tooltip.visible = false


func _on_mouse_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, SCREEN WILL SHIFT BASED ON THE CURSOR MOVEMENT.\n\nDISABLING IS RECOMMENDED ON SMALLER DISPLAYS."), mouse_button.global_position)


func _on_mouse_button_mouse_exited():
	tooltip.visible = false



func _on_noise_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, NOISE EFFECT WILL OVERLAY THE SCREEN."), noise_button.global_position)


func _on_noise_button_mouse_exited():
	tooltip.visible = false



func _on_crt_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, GRILLE EFFECT WILL OVERLAY THE SCREEN.\n\nDISABLING IS RECOMMENDED ON SMALLER DISPLAYS."), crt_button.global_position)


func _on_crt_button_mouse_exited():
	tooltip.visible = false




func _on_glow_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, GLOW EFFECT WILL OVERLAY THE SCREEN."), glow_button.global_position)


func _on_glow_button_mouse_exited():
	tooltip.visible = false



func _on_card_speed_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, CARDS AND PERKS WILL TRIGGER WITH LONGER DELAYS IN BETWEEN."), card_speed_button.global_position)


func _on_card_speed_button_mouse_exited():
	tooltip.visible = false



func _on_card_popup_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, POPUPS SHOWING PRICE CHANGES WILL BE DISPLAYED OVER CARDS WHEN THEY TRIGGER."), card_popup_button.global_position)


func _on_card_popup_button_mouse_exited():
	tooltip.visible = false




func _on_fov_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, SCREEN WILL HAVE A SLIGHT SHAKE ANIMATION EACH TIME CARD'S TRIGGER."), fov_button.global_position)


func _on_fov_button_mouse_exited():
	tooltip.visible = false



func _on_big_tooltip_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, TOOLTIPS ON PERKS, CARDS, AND EVENTS WILL BE ENLARGED."), big_tooltip_button.global_position)


func _on_big_tooltip_button_mouse_exited():
	tooltip.visible = false



func _on_game_speed_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, THE GAME WILL RUN IN 2X SPEED."), game_speed_button.global_position)


func _on_game_speed_button_mouse_exited():
	tooltip.visible = false



