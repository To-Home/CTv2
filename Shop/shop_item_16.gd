extends shop_item



func trigger():
	var global_save_data: global_save = load("user://savegame0.tres") as global_save
	
	global_save_data.survivor_win += 1
	
	ResourceSaver.save(global_save_data, "user://savegame0.tres")
	
	main_screen.victory(" 'THE SURVIVOR' ")
	
	animation_player.play("bought")

func is_unlocked() -> bool:
	if main_screen.today_age >= 60 and main_screen.has_won == false:
		return true
	else:
		return false
