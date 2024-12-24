extends Control

class_name dayend_shop


var mainscreen : main :
	set(value):
		mainscreen = value
		#setup()



@onready var slot_1_texture = $Shop/ShopSlots/Slot1/Slot1Texture
@onready var slot_2_texture = $Shop/ShopSlots/Slot2/Slot2Texture
@onready var slot_3_texture = $Shop/ShopSlots/Slot3/Slot3Texture
@onready var slot_4_texture = $Shop/ShopSlots/Slot4/Slot4Texture

@onready var slot_5_texture = $Shop/ShopSlots/Slot5/Slot5Texture
@onready var slot_6_texture = $Shop/ShopSlots/Slot6/Slot6Texture


@onready var slot_1_price = $Shop/ShopSlots/Slot1/Slot1Price
@onready var slot_2_price = $Shop/ShopSlots/Slot2/Slot2Price
@onready var slot_3_price = $Shop/ShopSlots/Slot3/Slot3Price
@onready var slot_4_price = $Shop/ShopSlots/Slot4/Slot4Price

@onready var slot_5_price = $Shop/ShopSlots/Slot5/Slot5Price
@onready var slot_6_price = $Shop/ShopSlots/Slot6/Slot6Price



var index1
var index2
var index3
var index4

var index5
var index6

@onready var inven_holder = $InvenHolder

var inventory : inven

var current_indexes : Array
var current_passive_indexes : Array

func _ready():
	
	var loopbreaker = 0
	
	if index1 == null:
		index1 = ItemDic.norm_items.keys().pick_random()
		
		while loopbreaker <= 999 and (current_indexes.has(index1) == true or mainscreen.all_skill_indexes.has(int(index1)) == true):
			index1 = ItemDic.norm_items.keys().pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index1 = 1000
		
		loopbreaker = 0
		
		current_indexes += [index1]
	
	if index2 == null:
		index2 = ItemDic.norm_items.keys().pick_random()
		
		while loopbreaker <= 999 and (current_indexes.has(index2) == true or mainscreen.all_skill_indexes.has(int(index2)) == true):
			index2 = ItemDic.norm_items.keys().pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index2 = 1000
		
		loopbreaker = 0
		
		current_indexes += [index2]
	
	if index3 == null:
		index3 = PassiveDic.norm_items.keys().pick_random()
		
		while loopbreaker <= 999 and (current_passive_indexes.has(index3) == true or mainscreen.all_passive_indexes.has(int(index3)) == true):
			index3 = PassiveDic.norm_items.keys().pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index3 = 1000
		loopbreaker = 0
			
		current_passive_indexes += [index3]
	
	if index4 == null:
		index4 = PassiveDic.norm_items.keys().pick_random()
		
		while loopbreaker <= 999 and (current_passive_indexes.has(index4) == true or mainscreen.all_passive_indexes.has(int(index4)) == true):
			index4 = PassiveDic.norm_items.keys().pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index4 = 1000
		loopbreaker = 0
		
		current_indexes += [index4]
	
	
	if index5 == null:
		index5 = PassiveDic.norm_items.keys().pick_random()
		while loopbreaker <= 999 and (current_passive_indexes.has(index5) == true or mainscreen.all_passive_indexes.has(int(index5)) == true):
			index5 = PassiveDic.norm_items.keys().pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index5 = 1000
		loopbreaker = 0
		
		current_indexes += [index5]
		
	if index6 == null:
		index6 = PassiveDic.norm_items.keys().pick_random()
		
		while loopbreaker <= 999 and (current_passive_indexes.has(index6) == true or mainscreen.all_passive_indexes.has(int(index6)) == true):
			index6 = PassiveDic.norm_items.keys().pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index6 = 1000
		loopbreaker = 0
		
		current_indexes += [index6]
	
	slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
	slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
	
	slot_3_texture.texture = PassiveDic.norm_items[str(index3)]["thumbnail"]
	slot_4_texture.texture = PassiveDic.norm_items[str(index4)]["thumbnail"]
	slot_5_texture.texture = PassiveDic.norm_items[str(index5)]["thumbnail"]
	slot_6_texture.texture = PassiveDic.norm_items[str(index6)]["thumbnail"]
	
	slot_1_price.text = "$" + str(ItemDic.norm_items[str(index1)]["price"]  * mainscreen.shop_price_mult) 
	slot_2_price.text = "$" + str(ItemDic.norm_items[str(index2)]["price"]  * mainscreen.shop_price_mult)
	
	slot_3_price.text = "$" + str(PassiveDic.norm_items[str(index3)]["price"]  * mainscreen.shop_price_mult)
	slot_4_price.text = "$" + str(PassiveDic.norm_items[str(index4)]["price"]  * mainscreen.shop_price_mult)
	slot_5_price.text = "$" + str(PassiveDic.norm_items[str(index5)]["price"]  * mainscreen.shop_price_mult)
	slot_6_price.text = "$" + str(PassiveDic.norm_items[str(index6)]["price"]  * mainscreen.shop_price_mult)
	
#	var x = load("res://EndReports/inventory.tscn")
#	inventory = x.instantiate()
#	inventory.mainscreen = self.mainscreen
#
#	inven_holder.add_child(inventory)
	
	
@onready var desc_popup = $DescPopup
var iteminfo_popup : iteminfo_pop
var passiveinfo_popup : passiveinfo_pop



func load_popup(index):
	var new = load("res://EndReports/item_info_popup.tscn")
	iteminfo_popup = new.instantiate()
	
	
	if mainscreen.inven_info_holder.get_child_count() > 0:
		mainscreen.inven_info_holder.get_child(0).queue_free()

	
	mainscreen.inven_info_holder.add_child(iteminfo_popup)
	
	iteminfo_popup.mainscreen = self.mainscreen
	iteminfo_popup.item_index = index
	iteminfo_popup.is_shop_popup = true

func load_passive_popup(index):
	var new = load("res://EndReports/passive_info_popup.tscn")
	passiveinfo_popup = new.instantiate()
	
	if mainscreen.inven_info_holder.get_child_count() > 0:
		mainscreen.inven_info_holder.get_child(0).queue_free()
		
	
	mainscreen.inven_info_holder.add_child(passiveinfo_popup)
	
	passiveinfo_popup.mainscreen = self.mainscreen
	passiveinfo_popup.item_index = index
	passiveinfo_popup.is_shop_popup = true
	
	
func _on_slot_1_button_pressed():
	load_popup(index1)


func _on_slot_2_button_pressed():
	load_popup(index2)


func _on_slot_3_button_pressed():
	load_passive_popup(index3)


func _on_slot_4_button_pressed():
	load_passive_popup(index4)


func _on_slot_5_button_pressed():
	load_passive_popup(index5)


func _on_slot_6_button_pressed():
	load_passive_popup(index6)




func _on_next_button_pressed():
	self.queue_free()




func _on_reroll_shop_pressed():
	
	current_indexes.clear()
	
	var loopbreaker = 0
	
	
	index1 = ItemDic.norm_items.keys().pick_random()
	
	while loopbreaker <= 999 and (current_indexes.has(index1) == true or mainscreen.all_skill_indexes.has(int(index1)) == true):
		index1 = ItemDic.norm_items.keys().pick_random()
		loopbreaker += 1
	
	if loopbreaker == 1000:
		index1 = 1000
	
	loopbreaker = 0
	
	current_indexes += [index1]
	
	index2 = ItemDic.norm_items.keys().pick_random()
	
	while loopbreaker <= 999 and (current_indexes.has(index2) == true or mainscreen.all_skill_indexes.has(int(index2)) == true):
		index2 = ItemDic.norm_items.keys().pick_random()
		loopbreaker += 1
	
	if loopbreaker == 1000:
		index2 = 1000
	
	loopbreaker = 0
	
	current_indexes += [index2]
	

	index3 = PassiveDic.norm_items.keys().pick_random()
	
	while loopbreaker <= 999 and (current_passive_indexes.has(index3) == true or mainscreen.all_passive_indexes.has(int(index3)) == true):
		index3 = PassiveDic.norm_items.keys().pick_random()
		loopbreaker += 1
	
	if loopbreaker == 1000:
		index3 = 1000
	loopbreaker = 0
		
	current_passive_indexes += [index3]
	

	index4 = PassiveDic.norm_items.keys().pick_random()
	
	while loopbreaker <= 999 and (current_passive_indexes.has(index4) == true or mainscreen.all_passive_indexes.has(int(index4)) == true):
		index4 = PassiveDic.norm_items.keys().pick_random()
		loopbreaker += 1
	
	if loopbreaker == 1000:
		index4 = 1000
	loopbreaker = 0
	
	current_indexes += [index4]
	

	index5 = PassiveDic.norm_items.keys().pick_random()
	while loopbreaker <= 999 and (current_passive_indexes.has(index5) == true or mainscreen.all_passive_indexes.has(int(index5)) == true):
		index5 = PassiveDic.norm_items.keys().pick_random()
		loopbreaker += 1
	
	if loopbreaker == 1000:
		index5 = 1000
	loopbreaker = 0
	
	current_indexes += [index5]

	index6 = PassiveDic.norm_items.keys().pick_random()
	
	while loopbreaker <= 999 and (current_passive_indexes.has(index6) == true or mainscreen.all_passive_indexes.has(int(index6)) == true):
		index6 = PassiveDic.norm_items.keys().pick_random()
		loopbreaker += 1
	
	if loopbreaker == 1000:
		index6 = 1000
	loopbreaker = 0
	
	current_indexes += [index6]
	
	slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
	slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
	
	slot_3_texture.texture = PassiveDic.norm_items[str(index3)]["thumbnail"]
	slot_4_texture.texture = PassiveDic.norm_items[str(index4)]["thumbnail"]
	slot_5_texture.texture = PassiveDic.norm_items[str(index5)]["thumbnail"]
	slot_6_texture.texture = PassiveDic.norm_items[str(index6)]["thumbnail"]
	
	slot_1_price.text = "$" + str(ItemDic.norm_items[str(index1)]["price"]  * mainscreen.shop_price_mult) 
	slot_2_price.text = "$" + str(ItemDic.norm_items[str(index2)]["price"]  * mainscreen.shop_price_mult)
	
	slot_3_price.text = "$" + str(PassiveDic.norm_items[str(index3)]["price"]  * mainscreen.shop_price_mult)
	slot_4_price.text = "$" + str(PassiveDic.norm_items[str(index4)]["price"]  * mainscreen.shop_price_mult)
	slot_5_price.text = "$" + str(PassiveDic.norm_items[str(index5)]["price"]  * mainscreen.shop_price_mult)
	slot_6_price.text = "$" + str(PassiveDic.norm_items[str(index6)]["price"]  * mainscreen.shop_price_mult)
	
