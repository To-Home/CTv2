extends shop_item



func trigger():
	main_screen.balance -= price
	main_screen.reputation += 10
	
	animation_player.play("bought")
