extends shop_item

   


@export var repay_thumbnail: Texture2D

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
		
		
	if main_screen.on_loan == true:
		shop_thumbnail.texture = repay_thumbnail
		
		var desc1 = "[font_size=30][color=LIGHT_]REPAY CURRENT LOAN[font_size=20]"
		var desc2 = "[color=dark_gray]EFFECT:\n[color=white]REPAY CURRENT LOAN: $" + str(main_screen.format_number_big(main_screen.loaned_amount))
		skill_tooltip_label.text = desc1 + "\n\n" + desc2
		
		original_price = main_screen.loaned_amount
		price = main_screen.loaned_amount
	
	else:
		price = 0
  
func apply_inflation():
	pass

func trigger():
	
	
	if main_screen.on_loan == false:
		main_screen.load_new_event(1001,1001)
		
		animation_player.play("bought")
		
		await get_tree().create_timer(0.5).timeout
		
		main_screen.kill_shop()
		main_screen.load_shop(1,2,3,4)
		
		
		
	else:
		animation_player.play("bought")
		
		await get_tree().create_timer(0.5).timeout
		
		main_screen.balance -= price
		
		main_screen.loaned_amount = 0
		main_screen.loan_dur = 0
		main_screen.on_loan = false
		main_screen.loan_repaid.emit()
		
		
		main_screen.kill_shop()
		main_screen.load_shop(1,2,3,4)
