extends Control


class_name the_top

@onready var color_rect = $ColorRect

var appid = "3166810" #FULL
#var appid = "3271420" #DEMO
#var appid = "4096040" #playtest

func _init():
	if OS.has_feature("DEMO") == true:
		appid = "3271420"
	
	elif OS.has_feature("PLAYTEST") == true:
		appid = "4096040"
	
	OS.set_environment("SteamAppID", appid)
	OS.set_environment("SteamGameID", appid)
	var initial = Steam.steamInit(true)
	print(initial)
	
#	Steam.clearAchievement("ACH_STARTGAME")
#	Steam.clearAchievement("ACH_DEMOEND")
#	Steam.clearAchievement("ACH_TUTOEND")
	
func _ready():
	print("CURRENT VERSION IS 1.0")
	AudioServer.set_bus_volume_db(0, -72)
	
	if FileAccess.file_exists("user://settings_demo.save") == false:
		pass
	
	else:
		
		var savefile = FileAccess.open("user://settings_demo.save", FileAccess.READ_WRITE)

		var global_settings_data = JSON.parse_string(savefile.get_as_text())

		savefile.close()
		if global_settings_data != null:
			print("///GLOBAL SETTINGS DATA ", global_settings_data)
			
			var preset_data = global_settings.new()
			
			if global_settings_data.has("lang") == false:
				global_settings_data["lang"] = preset_data.lang
			else:
				TranslationServer.set_locale(global_settings_data["lang"])
					
			var jsonstring = JSON.stringify(global_settings_data)

			var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)  # Clears file
			save_file.store_string(jsonstring)  # Writes your clean JSON
			save_file.close()
			
		else:
			DirAccess.remove_absolute("user://settings_demo.save")
	
	setup_fonts()
		
		
	var new = load("res://start_screen.tscn")
	var new2 = new.instantiate()
	self.add_child(new2)
	
	
	
	
	Events.change_scene.connect(_change_scene)
	
	color_rect.visible = false
	
func setup_fonts():
	var currenttheme : Theme = self.get_theme()

	if TranslationServer.get_locale() == "en":
		#print("///locale = korean")
		var newfont: Font = load("res://fonts/BIOSfontII-Medium.otf")
		currenttheme.set_default_font(newfont)
	elif TranslationServer.get_locale() == "ko":
		#print("///locale = korean")
		var newfont: Font = load("res://fonts/BIOSfontII-Medium.otf")
		currenttheme.set_default_font(newfont)
	elif TranslationServer.get_locale() == "pt_BR":
		#print("///locale = korean")
		var newfont: Font = load("res://fonts/BIOSfontII-Medium.otf")
		currenttheme.set_default_font(newfont)
		
	elif TranslationServer.get_locale() == "zh_CN":
		#print("///locale = korean")
		var newfont: Font = load("res://fonts/fusion-pixel-12px-monospaced-zh_hans.ttf")
		currenttheme.set_default_font(newfont)
	elif TranslationServer.get_locale() == "zh_TW":
		#print("///locale = korean")
		var newfont: Font = load("res://fonts/fusion-pixel-12px-monospaced-zh_hant.ttf")
		currenttheme.set_default_font(newfont)
	elif TranslationServer.get_locale() == "ja":
		#print("///locale = korean")
		var newfont: Font = load("res://fonts/fusion-pixel-12px-monospaced-ja.ttf")
		currenttheme.set_default_font(newfont)
	elif TranslationServer.get_locale() == "pl":
		#print("///locale = korean")
		var newfont: Font = load("res://fonts/Kubasta-Medium.otf")
		currenttheme.set_default_font(newfont)
	
	elif TranslationServer.get_locale() == "ru":
		#print("///locale = korean")
		var newfont: Font = load("res://fonts/fusion-pixel-12px-monospaced-ko.ttf")
		currenttheme.set_default_font(newfont)
	
	else:
		var newfont: Font = load("res://fonts/BIOSfontII.ttf")
		currenttheme.set_default_font(newfont)
		
	var save_result = ResourceSaver.save(currenttheme, "res://UIScripts/BasicUiTheme.tres")
	if save_result != OK:
		print("Failed to save updated ItemProtoset resource to:")
	else:
		print("ItemProtoset resource updated and saved successfully to:")


func _change_scene(path_to_scene):
	for child in get_children():
		remove_child(child) # Crashes without explicitly removing from the scene.
		child.queue_free()
	
	setup_fonts()
	
	var new_scene = load(path_to_scene).instantiate()
	add_child(new_scene)


func _on_tree_exiting():
	for child in get_children():
		remove_child(child) # Crashes without explicitly removing from the scene.
		child.queue_free()









