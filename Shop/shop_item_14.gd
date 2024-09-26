extends shop_item



func trigger():
	main_screen.victory(" 'THE GURU' ")
	
	animation_player.play("bought")

func is_unlocked() -> bool:
	if main_screen.level >= 10:
		return true
	else:
		return false
