extends shop_item

   


@export var reward_thumbnail: Texture2D

@onready var skill_tooltip_label = $ShopTooltip/Skill_tooltip_label


func _ready():
	animation_player.play("wiggle")
	if main_screen.bought_array.has(shop_id) == true:
		deactivate()
		
	if main_screen.on_bonus == true:
		original_price = 0
		price = 0
		
	if is_unlocked() == false:
		self.disabled = true
		shop_thumbnail.modulate = Color("ffffff91")
		lock_thumbnail.visible = true
	else:
		lock_thumbnail.visible = false
		
		
		
	if main_screen.on_bonus == true:
		shop_thumbnail.texture = reward_thumbnail
		
		if main_screen.goal_reached == true and main_screen.on_loan == false:
			
			
			var desc1 = "[font_size=30]OBJECTIVE COMPLETE[font_size=20]"
			var desc2 = "[color=white]CLAIM YOUR BONUS($" + main_screen.format_number_big_with_k(main_screen.bonus_reward) + ")\n[color=dark_gray](YOU MUST BE WITHOUT LOANS)"
			skill_tooltip_label.text = desc1 + "\n\n" + desc2
			
		else:
			
			var desc1 = "[font_size=30]INCOMPLETE OBJECTIVE[font_size=20]"
			var desc2 = "CURRENT OBJECTIVE: REACH $" + str(main_screen.format_number_big_with_k(main_screen.bonus_goal)) + "\n[color=dark_gray](YOU MUST BE WITHOUT LOANS)"
			skill_tooltip_label.text = desc1 + "\n\n" + desc2
	
	else:
		pass
  

func is_unlocked() -> bool:
	

	if main_screen.on_bonus == true:
		if main_screen.goal_reached == false or main_screen.on_loan == true:
			return false
		else:
			return true
	else:
		if main_screen.on_loan == false:
			return true
		else:
			return false
	


func trigger():
	
	main_screen.balance -= price
	
	if main_screen.on_bonus == false:
		main_screen.load_new_event(1003,1003)
		
		animation_player.play("bought")
		
		await get_tree().create_timer(0.5).timeout
		
		main_screen.kill_shop()
		main_screen.load_shop(1,2,3,4)
		
		
		
	else:
		animation_player.play("bought")
		
		await get_tree().create_timer(0.5).timeout
		
		main_screen.balance += main_screen.bonus_reward
		main_screen.on_bonus = false
		main_screen.bonus_goal = 0
		

		main_screen.bonus_reward = 0
		main_screen.goal_reached = false

		main_screen.newday_animation.play("ScreenShake_Green")	
		
		main_screen.kill_shop()
		main_screen.load_shop(1,2,3,4)
