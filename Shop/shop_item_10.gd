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
		
		
  

func trigger():
	
	

	main_screen.load_new_event(1002,1002)
	
	animation_player.play("bought")
	
	await get_tree().create_timer(0.5).timeout
	
	main_screen.kill_shop()
	main_screen.load_shop(1,2,3,4)
		
