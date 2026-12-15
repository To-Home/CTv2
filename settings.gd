extends Control

class_name settings


@onready var setting_title = $Frame/SettingTitle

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
	

@onready var master_slider = $MasterSlider
@onready var sfx_slider = $SfxSlider
@onready var music_slider = $MusicSlider



func _ready():
	adjust_font_size(setting_title, 40, 8, -17)
	if FileAccess.file_exists("user://settings_demo.save") == false:
		
		var global_settings_data = global_settings.new()
		save_settings_as_json(global_settings_data)
		
#	if FileAccess.file_exists("user://settings.tres") == false:
#		global_settings_data = global_settings.new()
#		ResourceSaver.save(global_settings_data, "user://settings.tres")
#
	update_settings_load()

#	if mainscreen.is_controller == true:
#		setup_controller()
		
		
func setup_controller():
	legacy_bgm_button.focus_mode = 2
	
	display_mode_button.focus_mode = 2
	mouse_button.focus_mode = 2
	noise_button.focus_mode = 2
	crt_button.focus_mode = 2
	glow_button.focus_mode = 2
	desaturate_button.focus_mode = 2
	
	card_speed_button.focus_mode = 2
	confirm_action_button.focus_mode = 2
	modifyreset_button.focus_mode = 2
	card_popup_button.focus_mode = 2
	fov_button.focus_mode = 2
	flash_button.focus_mode = 2
	big_tooltip_button.focus_mode = 2
	chart_option_button.focus_mode = 2
	
	game_speed_button_1.focus_mode = 2
	game_speed_button_2.focus_mode = 2
	game_speed_button_4.focus_mode = 2
	
	#master_slider.focus_mode = 2
	#sfx_slider.focus_mode = 2
	#music_slider.focus_mode = 2
	
	
	master_slider_button_plus.focus_mode = 2
	master_slider_button_minus.focus_mode = 2
	sfx_slider_button_plus.focus_mode = 2
	sfx_slider_button_minus.focus_mode = 2
	music_slider_button_plus.focus_mode = 2
	music_slider_button_minus.focus_mode = 2


	legacy_bgm_button.grab_focus()
	






func save_settings_as_json(data):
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
	

@onready var master_volume_title = $Sound/MasterSound/MasterVolumeTitle
@onready var master_volume_current = $Sound/MasterSound/MasterVolumeCurrent

@onready var sfx_title = $Sound/SFX/SfxTitle
@onready var sfx_current = $Sound/SFX/SfxCurrent

@onready var music_title = $Sound/MUSIC/MusicTitle
@onready var music_current = $Sound/MUSIC/MusicCurrent

@onready var master_volume_bar = $Sound/MasterSound/MasterVolumeBar
@onready var sfx_volume_bar = $Sound/SFX/SfxVolumeBar
@onready var music_volume_button = $Sound/MUSIC/MusicVolumeButton


@onready var display_mode_button = $Display/VBoxContainer/DisplayMode/DisplayModeButton
@onready var mouse_button = $Display/VBoxContainer/MouseMovement/MouseButton
@onready var noise_button = $Display/VBoxContainer/NoiseFilter/NoiseButton
@onready var crt_button = $Display/VBoxContainer/CrtEffect/CrtButton
@onready var glow_button = $Display/VBoxContainer/GlowEffect/GlowButton
@onready var desaturate_button = $Display/VBoxContainer/Control/DesaturateButton


@onready var card_speed_button = $Gameplay/VBoxContainer/DisplayMode/card_speed_button
@onready var card_popup_button = $Gameplay/VBoxContainer/DisplayMode2/CardPopupButton
@onready var fov_button = $Gameplay/VBoxContainer/FovEffect/FovButton
@onready var big_tooltip_button = $Gameplay/VBoxContainer/DisplayMode4/BigTooltipButton

@onready var game_speed_button_1 = $Gameplay/VBoxContainer/GameSpeed/GameSpeedButton1
@onready var game_speed_button_2 = $Gameplay/VBoxContainer/GameSpeed/GameSpeedButton2
@onready var game_speed_button_4 = $Gameplay/VBoxContainer/GameSpeed/GameSpeedButton4


@onready var chart_option_button = $Gameplay/VBoxContainer/ChartOptions/ChartOptionButton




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
	
	if global_settings_data["flash"] == true:
		flash_button.button_pressed = true
	
	
	if global_settings_data["glow"] == true:
		glow_button.button_pressed = true
	
	if global_settings_data["old_bgm"] == true:
		legacy_bgm_button.button_pressed = true
	
	if global_settings_data["desaturate"] == false:
		desaturate_button.button_pressed = true
	
	if global_settings_data["mouse_move"] == true:
		mouse_button.button_pressed = true
	
	if global_settings_data["game_speed"] == 1:
		game_speed_button_1.button_pressed = true	
		game_speed_button_2.button_pressed = false
		game_speed_button_4.button_pressed = false
		
	if global_settings_data["game_speed"] == 2:
		game_speed_button_1.button_pressed = false
		game_speed_button_2.button_pressed = true
		game_speed_button_4.button_pressed = false
	
	if global_settings_data["game_speed"] == 4:
		game_speed_button_1.button_pressed = false
		game_speed_button_2.button_pressed = false
		game_speed_button_4.button_pressed = true
		
		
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
	
	if global_settings_data["modify_reset"] == true:
		modifyreset_button.button_pressed = true
	
	if global_settings_data["confirm_action"] == true:
		confirm_action_button.button_pressed = true
	
	
	if global_settings_data["advanced_chart_options"] == true:
		chart_option_button.button_pressed = true
	
	
	master_volume_bar.value = global_settings_data["master_vol"]
	sfx_volume_bar.value = global_settings_data["sfx_vol"]
	music_volume_button.value = global_settings_data["bgm_vol"]
	
	master_slider.value = global_settings_data["master_vol"]
	sfx_slider.value = global_settings_data["sfx_vol"]
	music_slider.value = global_settings_data["bgm_vol"]
	
	
	
	master_volume_current.text = "[right]" + str(global_settings_data["master_vol"]) + "%"
	sfx_current.text = "[right]" + str(global_settings_data["sfx_vol"]) + "%"
	music_current.text = "[right]" + str(global_settings_data["bgm_vol"]) + "%"

var mainscreen:
	set(value):
		mainscreen = value
		
		if mainscreen.is_controller == true:
			setup_controller()
		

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
	
	if flash_button.button_pressed  == true:
		global_settings_data["flash"] = true
	else:
		global_settings_data["flash"] = false
		
		
	if glow_button.button_pressed  == true:
		global_settings_data["glow"] = true
	else:
		global_settings_data["glow"] = false
	
	if mouse_button.button_pressed == true:
		global_settings_data["mouse_move"] = true
	else:
		global_settings_data["mouse_move"] = false
	
	if game_speed_button_1.button_pressed == true:
		global_settings_data["game_speed"] = 1
		game_speed_button_2.button_pressed = false
		game_speed_button_4.button_pressed = false
		
	elif game_speed_button_2.button_pressed == true:
		global_settings_data["game_speed"] = 2
		game_speed_button_1.button_pressed = false
		game_speed_button_4.button_pressed = false
		
	elif game_speed_button_4.button_pressed == true:
		global_settings_data["game_speed"] = 4
		game_speed_button_1.button_pressed = false
		game_speed_button_2.button_pressed = false
	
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
	
	
	if legacy_bgm_button.button_pressed == true:
		global_settings_data["old_bgm"] = true
	else:
		global_settings_data["old_bgm"] = false
	
	
	
	if card_popup_button.button_pressed == true:
		global_settings_data["card_popup"] = true
	else:
		global_settings_data["card_popup"] = false
	
	if modifyreset_button.button_pressed == true:
		global_settings_data["modify_reset"] = true
	else:
		global_settings_data["modify_reset"] = false
	
	if confirm_action_button.button_pressed == true:
		global_settings_data["confirm_action"] = true
	else:
		global_settings_data["confirm_action"] = false
	
	
	
	
	if chart_option_button.button_pressed == true:
		global_settings_data["advanced_chart_options"] = true
	else:
		global_settings_data["advanced_chart_options"] = false
	
	if desaturate_button.button_pressed == true:
		global_settings_data["desaturate"] = false
	else:
		global_settings_data["desaturate"] = true
	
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
	
	if mainscreen != null:
		update_settings_save()
	#update_settings_save()
	
func _on_sfx_slider_value_changed(value):
	sfx_volume_bar.value = value
	sfx_current.text = "[right]" + str(value) + "%"
	if mainscreen != null:
		update_settings_save()
	#update_settings_save()
	

func _on_music_slider_value_changed(value):
	music_volume_button.value = value
	music_current.text = "[right]" + str(value) + "%"
	if mainscreen != null:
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


func _on_desaturate_button_pressed():
	update_settings_save()


func _on_big_tooltip_button_pressed():
	update_settings_save()


func _on_card_speed_button_pressed():
	update_settings_save()


func _on_modifyreset_button_pressed():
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



func _on_chart_option_button_pressed():
	update_settings_save()



func _on_confirm_action_button_pressed():
	update_settings_save()
	
	
func _on_game_speed_button_1_pressed():
	if game_speed_button_2.button_pressed == false and game_speed_button_4.button_pressed == false:
		game_speed_button_1.button_pressed = true
	else:
		game_speed_button_2.button_pressed = false
		game_speed_button_4.button_pressed = false
	
	update_settings_save()

func _on_game_speed_button_2_pressed():
	if game_speed_button_1.button_pressed == false and game_speed_button_4.button_pressed == false:
		game_speed_button_2.button_pressed = true
	else:
		game_speed_button_1.button_pressed = false
		game_speed_button_4.button_pressed = false

	update_settings_save()
	
func _on_game_speed_button_4_pressed():
	if game_speed_button_1.button_pressed == false and game_speed_button_4.button_pressed == false:
		game_speed_button_4.button_pressed = true
	else:
		game_speed_button_2.button_pressed = false
		game_speed_button_1.button_pressed = false
	
	update_settings_save()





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
	

func show_tooltip(desc: String, newposition: Vector2):
	tooltip.global_position = newposition
	tooltip.global_position.x += 1.5
	tooltip.global_position.y += 10
	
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



func _on_game_speed_button_1_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, THE GAME WILL RUN IN NORMAL SPEED."), game_speed_button_1.global_position)


func _on_game_speed_button_1_mouse_exited():
	tooltip.visible = false


func _on_game_speed_button_2_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, THE GAME WILL RUN IN 2X SPEED."), game_speed_button_2.global_position)


func _on_game_speed_button_2_mouse_exited():
	tooltip.visible = false


func _on_game_speed_button_4_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, THE GAME WILL RUN IN 4X SPEED."), game_speed_button_4.global_position)


func _on_game_speed_button_4_mouse_exited():
	tooltip.visible = false




func _on_chart_option_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, ADVANCED OPTIONS WILL BE DISPLAYED IN CHART"), chart_option_button.global_position)


func _on_chart_option_button_mouse_exited():
	tooltip.visible = false












func _on_desaturate_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, COLORS WILL BE MORE SATURATED"), desaturate_button.global_position)


func _on_desaturate_button_mouse_exited():
	tooltip.visible = false


@onready var legacy_bgm_button = $Sound/LegacyBgmMode/LegacyBgmButton


func _on_legacy_bgm_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, ONLY THE MAIN THEME WILL PLAY IN THE BACKGROUND.\nYOU MUST RELOAD THE SAVE TO APPLY THIS CHANGE."), legacy_bgm_button.global_position)


func _on_legacy_bgm_button_mouse_exited():
	tooltip.visible = false


func _on_legacy_bgm_button_pressed():
	update_settings_save()


@onready var flash_button = $Gameplay/VBoxContainer/FovEffect2/FlashButton


func _on_flash_button_pressed():
	update_settings_save()


func _on_flash_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, ALL SCREEN FLASH ANIMATIONS WILL BE ENABLED."), flash_button.global_position)


func _on_flash_button_mouse_exited():
	tooltip.visible = false



@onready var modifyreset_button = $Gameplay/VBoxContainer/MoveMode/modifyreset_button

func _on_modifyreset_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, CARD MOVE/DISCARD MODE WILL RESET AFTER MAKING EACH MOVE INSTEAD OF STAYING IN THE SAME MODE."), modifyreset_button.global_position)


func _on_modifyreset_button_mouse_exited():
	tooltip.visible = false


@onready var confirm_action_button = $Gameplay/VBoxContainer/ConfirmPress/ConfirmActionButton


func _on_confirm_action_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, CERTAIN ACTIONS WILL ASK FOR CLICKING ONCE MORE TO PROCEED IN SUBOPTIMAL SITUATIONS."), confirm_action_button.global_position)

@onready var master_slider_button_plus = $MasterSlider/MasterSliderButtonPlus
@onready var master_slider_button_minus = $MasterSlider/MasterSliderButtonMinus
@onready var sfx_slider_button_plus = $SfxSlider/SfxSliderButtonPlus
@onready var sfx_slider_button_minus = $SfxSlider/SfxSliderButtonMinus
@onready var music_slider_button_plus = $MusicSlider/MusicSliderButtonPlus
@onready var music_slider_button_minus = $MusicSlider/MusicSliderButtonMinus

func _on_confirm_action_button_mouse_exited():
	tooltip.visible = false


func _on_master_slider_button_plus_pressed():
	master_slider.value += 5


func _on_master_slider_button_minus_pressed():
	master_slider.value -= 5
	


func _on_sfx_slider_button_plus_pressed():
	sfx_slider.value += 5


func _on_sfx_slider_button_minus_pressed():
	sfx_slider.value -= 5


func _on_music_slider_button_plus_pressed():
	music_slider.value += 5


func _on_music_slider_button_minus_pressed():
	music_slider.value -= 5
