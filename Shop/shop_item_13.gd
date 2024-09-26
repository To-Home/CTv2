extends shop_item



func trigger():
	main_screen.victory(" 'THE MILLIONAIRE' ")
	
	animation_player.play("bought")

func is_unlocked() -> bool:
	if main_screen.balance >= 1_000_000:
		return true
	else:
		return false
