extends shop_item



func trigger():
	
	
	var global_save_data: global_save = load("user://savegame0.tres") as global_save
	
	global_save_data.superhuman_win += 1
	
	ResourceSaver.save(global_save_data, "user://savegame0.tres")
	
	main_screen.victory(" 'THE BILLIONAIRE' ")
	
	animation_player.play("bought")

func is_unlocked() -> bool:
	if main_screen.balance >= 1_000_000_000 and main_screen.has_won == false:
		return true
	else:
		return false
