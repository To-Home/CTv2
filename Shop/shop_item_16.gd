extends shop_item



func trigger():
	main_screen.victory(" 'THE ELDER' ")
	
	animation_player.play("bought")

func is_unlocked() -> bool:
	if main_screen.today_age >= 60:
		return true
	else:
		return false
