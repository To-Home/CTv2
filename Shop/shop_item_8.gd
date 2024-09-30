extends shop_item

   
   
func trigger():
	main_screen.balance -= price
	
	animation_player.play("bought")
	
	main_screen.buffed_count += 1
	
	main_screen.load_new_event(28,28)
	
	await get_tree().create_timer(0.5).timeout
	main_screen.kill_shop()
	main_screen.load_shop(5,6,7,8)


#func apply_inflation():
#
#	for x in main_screen.buffed_count:
#		print(main_screen.buffed_count)
#		original_price *= 2
#
#
#	price = original_price * (1+(main_screen.inflation/100))
#
	
	
	
