extends shop_item



func _on_pressed():
	if main_screen.balance >= price:
		trigger()
	else:
		nobuy_sfx.play()
		animation_player.play("cant_buy")
   
func trigger():
	
	if main_screen.reputation < main_screen.max_reputation:
		buy_sfx.play()
		main_screen.balance -= price
		main_screen.reputation += 10
	
		
		animation_player.play("bought")
	else:
		nobuy_sfx.play()
