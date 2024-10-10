extends shop_item

   


@onready var skill_tooltip_label = $ShopTooltip/Skill_tooltip_label


func _ready():
	animation_player.play("wiggle")
	if main_screen.bought_array.has(shop_id) == true:
		deactivate()
		
	if is_unlocked() == false:
		self.disabled = true
		shop_thumbnail.modulate = Color("ffffff91")
		lock_thumbnail.visible = true
	else:
		lock_thumbnail.visible = false
	
	
	
	var desc1 = "[font_size=30]FULL CHARGE[font_size=20]"
	var desc2 = "[color=white]RECHARGE ALL STATS TO MAX\n[color=dark_gray]USES LEFT: " + str(main_screen.remaining_full_charge_count)
	skill_tooltip_label.text = desc1 + "\n\n" + desc2

		
func is_unlocked() -> bool:
	if main_screen.remaining_full_charge_count > 0:
		return true
	else:
		return false
func trigger():
	
	

	
	
	main_screen.health = main_screen.max_health
	main_screen.sanity = main_screen.max_sanity
	main_screen.reputation = main_screen.max_reputation
	main_screen.excitement = main_screen.max_excitement
	
	main_screen.remaining_full_charge_count -= 1
	
	animation_player.play("bought")
	
	await get_tree().create_timer(0.5).timeout
	
	
	main_screen.kill_shop()
	main_screen.load_shop(1,2,3,4)
		
