extends Control


class_name the_top

func _ready():
	if FileAccess.file_exists("user://settings_demo.save") == false:
		pass
	
	else:
		var savefile = FileAccess.open("user://settings_demo.save", FileAccess.READ_WRITE)

		var global_settings_data = JSON.parse_string(savefile.get_as_text())

		savefile.close()

		var preset_data = global_settings.new()
		
		if global_settings_data.has("lang") == false:
			global_settings_data["lang"] = preset_data.lang
		else:
			TranslationServer.set_locale(global_settings_data["lang"])
				
		var jsonstring = JSON.stringify(global_settings_data)

		var save_file = FileAccess.open("user://settings_demo.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
	
	
	setup_fonts()
		
		
	var new = load("res://start_screen.tscn")
	var new2 = new.instantiate()
	self.add_child(new2)
	
	
	Events.change_scene.connect(_change_scene)

func setup_fonts():
	var currenttheme : Theme = self.get_theme()

	if TranslationServer.get_locale() == "en":
		#print("///locale = korean")
		var newfont: Font = load("res://fonts/BIOSfontII.ttf")
		currenttheme.set_default_font(newfont)
	elif TranslationServer.get_locale() == "ko":
		#print("///locale = korean")
		var newfont: Font = load("res://fonts/BIOSfontII.ttf")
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









