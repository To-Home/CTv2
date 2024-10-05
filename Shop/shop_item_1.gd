extends shop_item



func _on_pressed():
	if main_screen.balance >= price:
		trigger()
	else:
		nobuy_sfx.play()
		animation_player.play("cant_buy")
   
func trigger():
	
	if main_screen.health < main_screen.max_health:
		buy_sfx.play()
		main_screen.balance -= price
		main_screen.health += 10
	
		
		animation_player.play("bought")
	else:
		nobuy_sfx.play()
