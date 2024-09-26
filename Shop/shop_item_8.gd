extends shop_item

   
   
func trigger():
	main_screen.balance -= price
	main_screen.excitement += 10
	
	animation_player.play("bought")


func apply_inflation():
	
	for x in main_screen.buffed_count:
		price *= 2
	
	
	price = original_price * (1+(main_screen.inflation/100))
