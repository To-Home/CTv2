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
@onready var cancel_solo_button = $CancelSoloButton

func _ready():
	
	if is_shop_popup == true:
		buy_button.visible = true
		cancel_button.visible = true
		cancel_solo_button.visible = false
	else:
		cancel_solo_button.visible = true
		buy_button.visible = false
		cancel_button.visible = false	


func setup_self(index):
	thumbnail.texture = ItemDic.norm_items[str(index)]["thumbnail"]
	desc.text = ItemDic.norm_items[str(index)]["desc"]
	price.text = "$" + str(ItemDic.norm_items[str(index)]["price"])
	title.text = ItemDic.norm_items[str(index)]["name"]

		
	
func _on_buy_button_pressed():
	
	if mainscreen.balance >= ItemDic.norm_items[str(item_index)]["price"]:
	
		var c = Callable(ItemDic, "add_item_" + str(item_index))
		c.call(mainscreen)
		
		mainscreen.balance -= ItemDic.norm_items[str(item_index)]["price"]
		
		mainscreen.myitems_id += [item_index]
		print("item array:" + str(mainscreen.myitems_id))
		
		self.queue_free()

func _on_cancel_button_pressed():
	self.queue_free()
