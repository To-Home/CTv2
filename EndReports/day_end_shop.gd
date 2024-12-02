extends Control

class_name dayend_shop


var mainscreen : main



@onready var slot_1_texture = $Shop/ShopSlots/Slot1/Slot1Texture
@onready var slot_2_texture = $Shop/ShopSlots/Slot2/Slot2Texture
@onready var slot_3_texture = $Shop/ShopSlots/Slot3/Slot3Texture
@onready var slot_4_texture = $Shop/ShopSlots/Slot4/Slot4Texture

@onready var slot_1_price = $Shop/ShopSlots/Slot1/Slot1Price
@onready var slot_2_price = $Shop/ShopSlots/Slot2/Slot2Price
@onready var slot_3_price = $Shop/ShopSlots/Slot3/Slot3Price
@onready var slot_4_price = $Shop/ShopSlots/Slot4/Slot4Price


var index1
var index2
var index3
var index4

@onready var inven_holder = $InvenHolder

var inventory : inven

func _ready():
	index1 = ItemDic.norm_items.keys().pick_random()
	index2 = ItemDic.norm_items.keys().pick_random()
	index3 = ItemDic.norm_items.keys().pick_random()
	index4 = ItemDic.norm_items.keys().pick_random()
	
	
	slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
	slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
	slot_3_texture.texture = ItemDic.norm_items[str(index3)]["thumbnail"]
	slot_4_texture.texture = ItemDic.norm_items[str(index4)]["thumbnail"]
	
	
	slot_1_price.text = "$" + str(ItemDic.norm_items[str(index1)]["price"])
	slot_2_price.text = "$" + str(ItemDic.norm_items[str(index2)]["price"])
	slot_3_price.text = "$" + str(ItemDic.norm_items[str(index3)]["price"])
	slot_4_price.text = "$" + str(ItemDic.norm_items[str(index4)]["price"])
	
	
	var x = load("res://EndReports/inventory.tscn")
	inventory = x.instantiate()
	inventory.mainscreen = self.mainscreen
	
	inven_holder.add_child(inventory)
	
	
@onready var desc_popup = $DescPopup
var iteminfo_popup : iteminfo_pop



func load_popup(index):
	var new = load("res://EndReports/item_info_popup.tscn")
	iteminfo_popup = new.instantiate()
	
	
	
	mainscreen.inven_info_holder.add_child(iteminfo_popup)
	
	iteminfo_popup.item_index = index
	iteminfo_popup.mainscreen = self.mainscreen
	iteminfo_popup.is_shop_popup = true
	
	
func _on_slot_1_button_pressed():
	load_popup(index1)


func _on_slot_2_button_pressed():
	load_popup(index2)


func _on_slot_3_button_pressed():
	load_popup(index3)


func _on_slot_4_button_pressed():
	load_popup(index4)


func _on_next_button_pressed():
	self.queue_free()




func _on_reroll_shop_pressed():
	index1 = ItemDic.norm_items.keys().pick_random()
	index2 = ItemDic.norm_items.keys().pick_random()
	index3 = ItemDic.norm_items.keys().pick_random()
	index4 = ItemDic.norm_items.keys().pick_random()
	
	
	slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
	slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
	slot_3_texture.texture = ItemDic.norm_items[str(index3)]["thumbnail"]
	slot_4_texture.texture = ItemDic.norm_items[str(index4)]["thumbnail"]
	
	
	slot_1_price.text = "$" + str(ItemDic.norm_items[str(index1)]["price"])
	slot_2_price.text = "$" + str(ItemDic.norm_items[str(index2)]["price"])
	slot_3_price.text = "$" + str(ItemDic.norm_items[str(index3)]["price"])
	slot_4_price.text = "$" + str(ItemDic.norm_items[str(index4)]["price"])
