extends shop_item



func trigger():
	main_screen.victory(" 'THE UBERMENSCH' ")
	
	animation_player.play("bought")

func is_unlocked() -> bool:
	if main_screen.love_level >= 20 and main_screen.car_level >= 20 and main_screen.home_level >= 20 and main_screen.job_level >= 20:
		return true
	else:
		return false
