extends shop_item



func trigger():
	var global_save_data: global_save = load("user://savegame0.tres") as global_save
	
	global_save_data.guru_win += 1
	
	ResourceSaver.save(global_save_data, "user://savegame0.tres")
	
	main_screen.victory(" 'THE GURU' ")
	
	animation_player.play("bought")
	
	

func is_unlocked() -> bool:
	if main_screen.level >= 30 and main_screen.has_won == false:
		return true
	else:
		return false
