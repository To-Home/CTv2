extends Control

class_name passiveinfo_pop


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
		
		
	

@onready var sell_price_tag = $SellPriceTag

func setup_self(index):
	thumbnail.texture = PassiveDic.norm_items[str(index)]["thumbnail"]
	desc.text = PassiveDic.norm_items[str(index)]["desc"]
	price.text = "$" + str(PassiveDic.norm_items[str(index)]["price"] * mainscreen.shop_price_mult)
	title.text = PassiveDic.norm_items[str(index)]["name"]
	if connected_button != null:
		sell_price_tag.visible = true
		sell_price_tag.text = "SELL: $" + str(mainscreen.format_number_big(connected_button.sellprice))
	else:
		sell_price_tag.visible = false
	
	if PassiveDic.norm_items[str(index)]["char_skill"] == true:
		sell_button.disabled = true
	else:
		sell_button.disabled = false
	
	
func _on_buy_button_pressed():
	
	if mainscreen.balance >= PassiveDic.norm_items[str(item_index)]["price"] * mainscreen.shop_price_mult:
		
		
		
#		var c = Callable(ItemDic, "add_item_" + str(item_index))
#		c.call(mainscreen)
#
#		mainscreen.balance -= ItemDic.norm_items[str(item_index)]["price"]
#
#		mainscreen.myitems_id += [item_index]
#		print("item array:" + str(mainscreen.myitems_id))
		
		#mainscreen.add_new_skill_button(item_index)
		
		if mainscreen.all_passive_buttons.size() < mainscreen.passive_slot:
			mainscreen.add_new_passive_button(item_index)
			mainscreen.balance -= PassiveDic.norm_items[str(item_index)]["price"] * mainscreen.shop_price_mult
		else:
			print("NOT ENOUGH SKILL SLOTS")
			
		self.queue_free()

func _on_cancel_button_pressed():
	self.queue_free()



var connected_button : MyPassiveButton

func _on_sell_button_pressed():
	mainscreen.balance += connected_button.sellprice * mainscreen.sell_price_mult
	if connected_button != null:
		mainscreen.remove_passive(connected_button)
	self.queue_free()
