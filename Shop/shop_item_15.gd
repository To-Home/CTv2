extends shop_item



func trigger():
	
	
	var global_save_data: global_save = load("user://savegame0.tres") as global_save
	
	global_save_data.superhuman_win += 1
	
	ResourceSaver.save(global_save_data, "user://savegame0.tres")
	
	main_screen.victory(" 'THE SUPERHUMAN' ")
	
	animation_player.play("bought")

func is_unlocked() -> bool:
	if main_screen.love_level >= 20 and main_screen.car_level >= 20 and main_screen.home_level >= 20 and main_screen.job_level >= 20 and main_screen.has_won == false:
		return true
	else:
		return false
