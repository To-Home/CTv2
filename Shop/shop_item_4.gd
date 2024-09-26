extends shop_item

   
   
func trigger():
	main_screen.balance -= price
	main_screen.excitement += 10
	
	animation_player.play("bought")
