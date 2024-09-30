extends Button

class_name shop_item


@onready var shop_thumbnail = $ShopThumbnail
@onready var animation_player = $AnimationPlayer
@onready var shop_name = $ShopName

@onready var lock_thumbnail = $LockThumbnail


@export var shop_id : int = 0
@export var original_price : int = 0
@export var is_infinite : bool = true



var price : int  = 9999:
	set(value):
		price = value
		if price == 0:
			shop_name.text = "[center]-"
		else:
			shop_name.text = "[center]$" + str(main_screen.format_number_big(price))





var main_screen : main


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
	



func apply_inflation():
	price = (original_price * (1+(main_screen.inflation/100))) * main_screen.discount_rate

func trigger():
	main_screen.balance -= price
	main_screen.excitement += 10
	
	animation_player.play("bought")

func is_unlocked() -> bool:
	return true
	


func deactivate():
	if is_infinite == false:
		main_screen.bought_array += [self.shop_id]
		self.disabled = true
		shop_thumbnail.modulate = Color("ffffff91")
	
	

@onready var buy_sfx = $buy_sfx
@onready var nobuy_sfx = $nobuy_sfx


func _on_pressed():
	if main_screen.balance >= price:
		buy_sfx.play()
		trigger()
	else:
		nobuy_sfx.play()
		animation_player.play("cant_buy")
	





@onready var shop_tooltip = $ShopTooltip

func _on_mouse_entered():
	shop_tooltip.visible = true
	



func _on_mouse_exited():
	shop_tooltip.visible = false
