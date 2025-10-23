extends Control

class_name iteminfo_pop


var mainscreen : main



@onready var thumbnail = $Thumbnail

#@onready var thumbnail = $Thumbnail
@onready var desc = $Desc
@onready var title = $Title
@onready var price = $Price


var is_shop_popup = true




var item_index : int:
	set(value):
		item_index = value
		setup_self(item_index)

@onready var buy_button = $BuyButton
@onready var cancel_button = $CancelButton
@onready var sell_button = $SellButton

func _ready():
	
	if is_shop_popup == true:
		buy_button.visible = true
		cancel_button.visible = true
		sell_button.visible = false
	else:
		sell_button.visible = true
		buy_button.visible = false
		cancel_button.visible = true	
		
		
	


func setup_self(index):
	thumbnail.texture = ItemDic.norm_items[str(index)]["thumbnail"]
	desc.text = ItemDic.norm_items[str(index)]["desc"]
	price.text = "$" + str(ItemDic.norm_items[str(index)]["price"] * mainscreen.shop_price_mult)
	title.text = ItemDic.norm_items[str(index)]["name"]

	if ItemDic.norm_items[str(index)]["char_skill"] == true:
		sell_button.disabled = true
	else:
		sell_button.disabled = false
	
	
func _on_buy_button_pressed():
	
	if mainscreen.balance >= ItemDic.norm_items[str(item_index)]["price"] * mainscreen.shop_price_mult:
		
		
		
#		var c = Callable(ItemDic, "add_item_" + str(item_index))
#		c.call(mainscreen)
#
#		mainscreen.balance -= ItemDic.norm_items[str(item_index)]["price"]
#
#		mainscreen.myitems_id += [item_index]
#		print("item array:" + str(mainscreen.myitems_id))
		
		#mainscreen.add_new_skill_button(item_index)
		
#		if mainscreen.all_skill_buttons.size() - 1 < mainscreen.skill_slot:
#			mainscreen.add_new_skill_button(item_index)
#			mainscreen.balance -= ItemDic.norm_items[str(item_index)]["price"] * mainscreen.shop_price_mult
#		else:
#			print("NOT ENOUGH SKILL SLOTS")
		var random_new_key = str(randi_range(1,100000))
		
		while mainscreen.full_deck.has(random_new_key) == true:
			random_new_key = str(randi_range(1,100000))
		
		
		mainscreen.full_deck[random_new_key] = {
			"index": item_index,
			"stack": 0
		}
		
		#mainscreen.current_remaining_deck = mainscreen.full_deck
		mainscreen.balance -= ItemDic.norm_items[str(item_index)]["price"] * mainscreen.shop_price_mult
		
		self.queue_free()

func _on_cancel_button_pressed():
	
	
	self.queue_free()
	


var connected_button : MySkillButton

func _on_sell_button_pressed():
	mainscreen.balance += ItemDic.norm_items[str(item_index)]["sellprice"] * mainscreen.sell_price_mult
	if connected_button != null:
		mainscreen.remove_skill(connected_button)
	self.queue_free()
