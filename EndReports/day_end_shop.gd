extends Control

class_name dayend_shop


var mainscreen : main :
	set(value):
		mainscreen = value
		#setup()



@onready var slot_1_texture = $Shop/ShopSlots/Slot1/Slot1Texture
@onready var slot_2_texture = $Shop/ShopSlots/Slot2/Slot2Texture
@onready var slot_3_texture = $Shop/ShopSlots/Slot3/Slot3Texture




@onready var slot_1_price = $Shop/ShopSlots/Slot1/Slot1Price
@onready var slot_2_price = $Shop/ShopSlots/Slot2/Slot2Price
@onready var slot_3_price = $Shop/ShopSlots/Slot3/Slot3Price


@onready var pill_thumbnail = $Shop/ShopSlots/PillSlot/PillThumbnail
@onready var pill_button = $Shop/ShopSlots/PillSlot/PillButton
@onready var pill_price = $Shop/ShopSlots/PillSlot/PillPrice


@onready var perk_thumbnail = $Shop/ShopSlots/PerkSlot/PerkThumbnail
@onready var perk_button = $Shop/ShopSlots/PerkSlot/PerkButton
@onready var perk_desc_text = $Shop/ShopSlots/PerkPanel/PerkFrame/Control/PerkTitleFrame/PerkDescText

@onready var buy_sfx = $buy_sfx
@onready var nobuy_sfx = $nobuy_sfx


var index1
var index2
var index3
var index4
var index6

@onready var inven_holder = $InvenHolder

var inventory : inven

var current_indexes : Array
var current_passive_indexes : Array
var current_pills_indexes : Array
@onready var reroll_shop = $Shop/RerollShop
@onready var reroll_rare_shop = $Shop/RerollRareShop


var reroll_cost :
	set(value):
		reroll_cost = value
		reroll_shop.text = "REROLL\n(" + str(reroll_cost) + " GOLD)"
		
var rare_reroll_cost :
	set(value):
		rare_reroll_cost = value
		reroll_rare_shop.text ="RARE\nSHOP\n(" + str(rare_reroll_cost) + " GOLD)"

func _ready():
	mainscreen.shop_rerolled.emit()
	reroll_cost = mainscreen.start_reroll_cost
	rare_reroll_cost = mainscreen.rare_reroll_cost
	
	reroll_shop.text = "REROLL\n(" + str(reroll_cost) + " GOLD)"
	reroll_rare_shop.text ="RARE\nSHOP\n(" + str(rare_reroll_cost) + " GOLD)"
	
	
	var loopbreaker = 0
	
	if index1 == null:
		index1 = ItemDic.norm_pool.pick_random()
		
		while loopbreaker <= 999 and (current_indexes.has(index1) == true):
			index1 = ItemDic.norm_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index1 = 1000
		
		loopbreaker = 0
		
		current_indexes += [index1]
	
	if index2 == null:
		index2 = ItemDic.norm_pool.pick_random()
		
		while loopbreaker <= 999 and (current_indexes.has(index2) == true):
			index2 = ItemDic.norm_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index2 = 1000
		
		loopbreaker = 0
		
		current_indexes += [index2]
	
	if index3 == null:
		index3 = PassiveDic.norm_pool.pick_random()
		
		while loopbreaker <= 999 and (current_passive_indexes.has(index3) == true or mainscreen.all_passive_indexes.has(int(index3)) == true):
			index3 = PassiveDic.norm_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index3 = 10000
		loopbreaker = 0
			
		current_passive_indexes += [index3]
	
	if index4 == null:
		index4 = PillsDic.norm_items.keys().pick_random()
		
		while loopbreaker <= 999 and (current_pills_indexes.has(index4) == true):
			index4 = PillsDic.norm_items.keys().pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index4 = 0
		loopbreaker = 0
			
		current_pills_indexes += [index4]
	
	if index6 == null:
		index6 = PerkDic.norm_items.keys().pick_random()
		
		while loopbreaker <= 999 and (mainscreen.all_perk_indexes.has(int(index6)) == true):
			index6 = PerkDic.norm_items.keys().pick_random()
			loopbreaker += 1
			
		if loopbreaker == 1000:
			index6 = 0
			
			
		index6 = int(index6)
		loopbreaker = 0
		
		
		
			
			
	slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
	slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
	
	slot_3_texture.texture = PassiveDic.norm_items[str(index3)]["thumbnail"]
	
	pill_thumbnail.texture = PillsDic.norm_items[str(index4)]["thumbnail"]
	perk_thumbnail.texture = PerkDic.norm_items[str(index6)]["thumbnail"]
	
	slot_1_price.text = "[center]" + str(ItemDic.norm_items[str(index1)]["price"]  * mainscreen.shop_price_mult) + " GOLD"
	slot_2_price.text = "[center]" + str(ItemDic.norm_items[str(index2)]["price"]  * mainscreen.shop_price_mult) + " GOLD"
	
	slot_3_price.text = "[center]" + str(PassiveDic.norm_items[str(index3)]["price"]  * mainscreen.shop_price_mult) + " GOLD"
	
	pill_price.text = "[center]" + str(PillsDic.norm_items[str(index4)]["cost"]  * mainscreen.shop_price_mult) + " GOLD"


	if mainscreen.all_perk_indexes.size() >= 3:
		perk_button.disabled = true
		perk_desc_text.text = "[center]ALL PERKS SELECTED"
		perk_lock.visible = true
		
	elif mainscreen.all_perk_indexes.has(int(index6)) == true:
		perk_button.disabled = true
		perk_desc_text.text = "[center]PERK ALREADY SELECTED"
		perk_lock.visible = true
		
	elif mainscreen.next_perk_cd > 0:
		perk_button.disabled = true
		perk_desc_text.text = "[center]NEXT PERK IN " + str(mainscreen.next_perk_cd) + " DAYS"
		perk_lock.visible = true

#	var x = load("res://EndReports/inventory.tscn")
#	inventory = x.instantiate()
#	inventory.mainscreen = self.mainscreen
#
#	inven_holder.add_child(inventory)
	
@onready var perk_lock = $Shop/ShopSlots/PerkSlot/PerkThumbnail/PerkLock
	
@onready var desc_popup = $DescPopup
#var iteminfo_popup : iteminfo_pop
#var passiveinfo_popup : passiveinfo_pop
#
#
#
#func load_popup(index):
#	var new = load("res://EndReports/item_info_popup.tscn")
#	iteminfo_popup = new.instantiate()
#
#
#	if mainscreen.inven_info_holder.get_child_count() > 0:
#		mainscreen.inven_info_holder.get_child(0).queue_free()
#
#
#	mainscreen.inven_info_holder.add_child(iteminfo_popup)
#
#	iteminfo_popup.mainscreen = self.mainscreen
#	iteminfo_popup.item_index = index
#	iteminfo_popup.is_shop_popup = true
#
#func load_passive_popup(index):
#	var new = load("res://EndReports/passive_info_popup.tscn")
#	passiveinfo_popup = new.instantiate()
#
#	if mainscreen.inven_info_holder.get_child_count() > 0:
#		mainscreen.inven_info_holder.get_child(0).queue_free()
#
#
#	mainscreen.inven_info_holder.add_child(passiveinfo_popup)
#
#	passiveinfo_popup.mainscreen = self.mainscreen
#	passiveinfo_popup.item_index = index
#	passiveinfo_popup.is_shop_popup = true
#
	
func _on_slot_1_button_pressed():

	if mainscreen.tokens >= ItemDic.norm_items[str(index1)]["price"] * mainscreen.shop_price_mult:
		buy_sfx.play()
		var random_new_key = str(randi_range(1,100000))
		
		while mainscreen.full_deck.has(random_new_key) == true:
			random_new_key = str(randi_range(1,100000))
		
		
		mainscreen.full_deck[random_new_key] = {
			"index": int(index1),
			"stack": 0
		}
		
		#mainscreen.current_remaining_deck = mainscreen.full_deck
		mainscreen.tokens -= ItemDic.norm_items[str(index1)]["price"] * mainscreen.shop_price_mult
		
		current_indexes.erase(index1)
		var loopbreaker = 0
		
		if ItemDic.norm_pool.has(str(index1)):
			
		
			index1 = ItemDic.norm_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index1) == true):
				index1 = ItemDic.norm_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000:
				index1 = 1000
		
		else:
			index1 = ItemDic.rare_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index1) == true):
				index1 = ItemDic.rare_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000:
				index1 = 1000
		
		loopbreaker = 0
		
		current_indexes += [index1]
		
		slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
		slot_1_price.text = "[center]" + str(ItemDic.norm_items[str(index1)]["price"]  * mainscreen.shop_price_mult) + " GOLD"
	
	else:
		nobuy_sfx.play()
		
func _on_slot_2_button_pressed():
	if mainscreen.tokens >= ItemDic.norm_items[str(index2)]["price"] * mainscreen.shop_price_mult:
		buy_sfx.play()
		var random_new_key = str(randi_range(1,100000))
		
		while mainscreen.full_deck.has(random_new_key) == true:
			random_new_key = str(randi_range(1,100000))
		
		
		mainscreen.full_deck[random_new_key] = {
			"index": int(index2),
			"stack": 0
		}
		
		#mainscreen.current_remaining_deck = mainscreen.full_deck
		mainscreen.tokens -= ItemDic.norm_items[str(index2)]["price"] * mainscreen.shop_price_mult
		
		current_indexes.erase(index1)
		var loopbreaker = 0
		
		if ItemDic.norm_pool.has(str(index1)):
			
			index2 = ItemDic.norm_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index2) == true):
				index2 = ItemDic.norm_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000:
				index2 = 1000
		
		else:
			index1 = ItemDic.rare_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index2) == true):
				index2 = ItemDic.rare_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000:
				index2 = 1000
				
		loopbreaker = 0
		
		current_indexes += [index2]
		
		slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
		slot_2_price.text = "[center]" + str(ItemDic.norm_items[str(index2)]["price"]  * mainscreen.shop_price_mult) + " GOLD"

	else:
		nobuy_sfx.play()
		
func _on_slot_3_button_pressed():
	if mainscreen.tokens >= PassiveDic.norm_items[str(index3)]["price"] * mainscreen.shop_price_mult:
		
	
		if mainscreen.all_passive_buttons.size() < mainscreen.passive_slot:
			buy_sfx.play()
			mainscreen.add_new_passive_button(index3)
			mainscreen.tokens -= PassiveDic.norm_items[str(index3)]["price"] * mainscreen.shop_price_mult
		
			if ItemDic.norm_pool.has(str(index1)):
				index3 = PassiveDic.norm_pool.pick_random()
				
				var loopbreaker = 0
				while loopbreaker <= 999 and (current_passive_indexes.has(index3) == true or mainscreen.all_passive_indexes.has(int(index3)) == true):
					index3 = PassiveDic.norm_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000:
					index3 = 10000
				loopbreaker = 0
			
			else:
				index3 = PassiveDic.rare_pool.pick_random()
				
				var loopbreaker = 0
				while loopbreaker <= 999 and (current_passive_indexes.has(index3) == true or mainscreen.all_passive_indexes.has(int(index3)) == true):
					index3 = PassiveDic.rare_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000:
					index3 = 10000
				loopbreaker = 0
			
			current_passive_indexes += [index3]
			slot_3_texture.texture = PassiveDic.norm_items[str(index3)]["thumbnail"]
			slot_3_price.text = "[center]" + str(PassiveDic.norm_items[str(index3)]["price"]  * mainscreen.shop_price_mult)+ " GOLD"
				
					
		else:
			nobuy_sfx.play()
	else:
		nobuy_sfx.play()

func _on_pill_button_pressed():

	if mainscreen.tokens >= PillsDic.norm_items[str(index4)]["cost"] * mainscreen.shop_price_mult:
		
		
		if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
			buy_sfx.play()
			mainscreen.add_new_pill(int(index4))
			mainscreen.tokens -= PillsDic.norm_items[str(index4)]["cost"] * mainscreen.shop_price_mult
		
			index4 = PillsDic.norm_items.keys().pick_random()
			
			var loopbreaker = 0
			while loopbreaker <= 999 and (current_pills_indexes.has(index4) == true or mainscreen.all_passive_indexes.has(int(index4)) == true):
				index4 = PillsDic.norm_items.keys().pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000:
				index4 = 0
			loopbreaker = 0
				
			current_pills_indexes += [index4]
			pill_thumbnail.texture = PillsDic.norm_items[str(index4)]["thumbnail"]
			pill_price.text = "[center]" + str(PillsDic.norm_items[str(index4)]["cost"] * mainscreen.shop_price_mult)+ " GOLD"
			
			
				
		else:
			nobuy_sfx.play()
	else:
		nobuy_sfx.play()

	
		
func _on_perk_button_pressed():
	buy_sfx.play()
	mainscreen.add_new_perk(index6)
	perk_button.disabled = true
	perk_desc_text.text = "[center]PERK SELECTED"
	perk_lock.visible = true
	mainscreen.next_perk_cd = mainscreen.perk_cd

func _on_next_button_pressed():
	self.queue_free()




func _on_reroll_shop_pressed():
	
	if mainscreen.tokens >= reroll_cost:
		mainscreen.shop_rerolled.emit()
		mainscreen.tokens -= reroll_cost
		reroll_cost += 2
		current_indexes.clear()
		
		var loopbreaker = 0
		
		
		index1 = ItemDic.norm_pool.pick_random()
		
		while loopbreaker <= 999 and (current_indexes.has(index1) == true):
			index1 = ItemDic.norm_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index1 = 1000
		
		loopbreaker = 0
		
		current_indexes += [index1]
		
		index2 = ItemDic.norm_pool.pick_random()
		
		while loopbreaker <= 999 and (current_indexes.has(index2) == true):
			index2 = ItemDic.norm_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index2 = 1000
		
		loopbreaker = 0
		
		current_indexes += [index2]
		

		index3 = PassiveDic.norm_pool.pick_random()
		
		while loopbreaker <= 999 and (current_passive_indexes.has(index3) == true or mainscreen.all_passive_indexes.has(int(index3)) == true):
			index3 = PassiveDic.norm_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index3 = 10000
		loopbreaker = 0
		
		current_passive_indexes.clear()
		current_passive_indexes += [index3]
		
		
		
		index4 = PillsDic.norm_items.keys().pick_random()
		
		while loopbreaker <= 999 and (current_pills_indexes.has(index4) == true):
			index4 = PillsDic.norm_items.keys().pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index4 = 0
		loopbreaker = 0
		
		current_pills_indexes.clear()
		current_pills_indexes += [index4]
		
		
		slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
		slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
		
		slot_3_texture.texture = PassiveDic.norm_items[str(index3)]["thumbnail"]
		
		pill_thumbnail.texture = PillsDic.norm_items[str(index4)]["thumbnail"]
		
		
		slot_1_price.text = "[center]" + str(ItemDic.norm_items[str(index1)]["price"]  * mainscreen.shop_price_mult) + " GOLD"
		slot_2_price.text = "[center]" + str(ItemDic.norm_items[str(index2)]["price"]  * mainscreen.shop_price_mult)+ " GOLD"
		
		slot_3_price.text = "[center]" + str(PassiveDic.norm_items[str(index3)]["price"]  * mainscreen.shop_price_mult)+ " GOLD"
		
		pill_price.text = "[center]" + str(PillsDic.norm_items[str(index4)]["cost"]  * mainscreen.shop_price_mult) + " GOLD"
		

		
@onready var skill_tooltip_1 = $Shop/ShopSlots/Slot1/Slot1Button/SkillTooltip1
@onready var tooltip_name_1 = $Shop/ShopSlots/Slot1/Slot1Button/SkillTooltip1/TooltipName1
@onready var tooltip_cost_1 = $Shop/ShopSlots/Slot1/Slot1Button/SkillTooltip1/TooltipCost1
@onready var tooltip_desc_1 = $Shop/ShopSlots/Slot1/Slot1Button/SkillTooltip1/TooltipDesc1
@onready var desc_tooltip_frame_1 = $Shop/ShopSlots/Slot1/Slot1Button/SkillTooltip1/TooltipTitleHolder/DescTooltipFrame1

@onready var skill_tooltip_2 = $Shop/ShopSlots/Slot2/Slot2Button/SkillTooltip2
@onready var desc_tooltip_frame_2 = $Shop/ShopSlots/Slot2/Slot2Button/SkillTooltip2/TooltipTitleHolder/DescTooltipFrame2
@onready var tooltip_name_2 = $Shop/ShopSlots/Slot2/Slot2Button/SkillTooltip2/TooltipName2
@onready var tooltip_cost_2 = $Shop/ShopSlots/Slot2/Slot2Button/SkillTooltip2/TooltipCost2
@onready var tooltip_desc_2 = $Shop/ShopSlots/Slot2/Slot2Button/SkillTooltip2/TooltipDesc2


@onready var passive_tooltip_1 = $Shop/ShopSlots/Slot3/Slot3Button/PassiveTooltip1
@onready var passive_desc_tooltip_frame_1 = $Shop/ShopSlots/Slot3/Slot3Button/PassiveTooltip1/TooltipTitleHolder/PassiveDescTooltipFrame1
@onready var passive_tooltip_name_1 = $Shop/ShopSlots/Slot3/Slot3Button/PassiveTooltip1/PassiveTooltipName1
@onready var passive_tooltip_desc_1 = $Shop/ShopSlots/Slot3/Slot3Button/PassiveTooltip1/PassiveTooltipDesc1


func _on_slot_1_button_mouse_entered():
	skill_tooltip_1.visible = true

	tooltip_name_1.text = "[b]" + str(ItemDic.norm_items[str(index1)]["name"])

	var modify : String = "(0%)"
	
	if ItemDic.norm_items[str(index1)]["modify"] >= 0:
		modify = "[color=green](+" + str(ItemDic.norm_items[str(index1)]["modify"]) + "%)"
	else:
		modify = "[color=red](" + str(ItemDic.norm_items[str(index1)]["modify"]) + "%)"
		
	if ItemDic.norm_items[str(index1)]["cost"] > 1:
		tooltip_cost_1.text = str(ItemDic.norm_items[str(index1)]["cost"]) + " TICKS x "  + str(modify)
	else:
		tooltip_cost_1.text = str(ItemDic.norm_items[str(index1)]["cost"]) + " TICK x " + str(modify)
	
	
	var c = Callable(ItemDic, "setup_desc_" + str(index1))
	tooltip_desc_1.text = c.call(mainscreen)
	
	
	desc_tooltip_frame_1.size.y = tooltip_desc_1.get_content_height() + 15
	skill_tooltip_1.size.y = desc_tooltip_frame_1.size.y + 105

func _on_slot_1_button_mouse_exited():
	skill_tooltip_1.visible = false





func _on_slot_2_button_mouse_entered():
	skill_tooltip_2.visible = true

	tooltip_name_2.text = "[b]" + str(ItemDic.norm_items[str(index2)]["name"])

	var modify : String = "(0%)"
	
	if ItemDic.norm_items[str(index2)]["modify"] >= 0:
		modify = "[color=green](+" + str(ItemDic.norm_items[str(index2)]["modify"]) + "%)"
	else:
		modify = "[color=red](" + str(ItemDic.norm_items[str(index2)]["modify"]) + "%)"
		
	if ItemDic.norm_items[str(index2)]["cost"] > 1:
		tooltip_cost_2.text = str(ItemDic.norm_items[str(index2)]["cost"]) + " TICKS x "  + str(modify)
	else:
		tooltip_cost_2.text = str(ItemDic.norm_items[str(index2)]["cost"]) + " TICK x " + str(modify)
	
	
	var c = Callable(ItemDic, "setup_desc_" + str(index2))
	tooltip_desc_2.text = c.call(mainscreen)
	
	
	desc_tooltip_frame_2.size.y = tooltip_desc_2.get_content_height() + 15
	skill_tooltip_2.size.y = desc_tooltip_frame_2.size.y + 105



func _on_slot_2_button_mouse_exited():
	skill_tooltip_2.visible = false


func _on_slot_3_button_mouse_entered():

	passive_tooltip_1.visible = true
	passive_tooltip_name_1.text = "[b]" + str(PassiveDic.norm_items[str(index3)]["name"])
	

	
	
	var c = Callable(PassiveDic, "setup_desc_" + str(index3))
	passive_tooltip_desc_1.text = c.call(mainscreen, self)
	
	passive_desc_tooltip_frame_1.size.y = passive_tooltip_desc_1.get_content_height() + 20
	passive_tooltip_1.size.y = passive_desc_tooltip_frame_1.size.y + 112



func _on_slot_3_button_mouse_exited():
	passive_tooltip_1.visible = false






@onready var pill_thumbnail_blocker = $Shop/ShopSlots/PillSlot/PillThumbnail/PillThumbnailBlocker

@onready var pill_tooltip = $Shop/ShopSlots/PillSlot/PillTooltip
@onready var pill_desc_tooltip_frame = $Shop/ShopSlots/PillSlot/PillTooltip/TooltipTitleHolder/PillDescTooltipFrame
@onready var pill_tooltip_name = $Shop/ShopSlots/PillSlot/PillTooltip/PillTooltipName
@onready var pill_tooltip_desc = $Shop/ShopSlots/PillSlot/PillTooltip/PillTooltipDesc



func _on_pill_thumbnail_mouse_entered():
	pill_thumbnail_blocker.visible = false
	
	


func _on_pill_thumbnail_mouse_exited():
	pill_thumbnail_blocker.visible = true
	


@onready var perk_tooltip = $Shop/ShopSlots/PerkSlot/PerkTooltip
@onready var perk_desc_tooltip_frame = $Shop/ShopSlots/PerkSlot/PerkTooltip/TooltipTitleHolder/PerkDescTooltipFrame
@onready var perk_tooltip_name = $Shop/ShopSlots/PerkSlot/PerkTooltip/PerkTooltipName
@onready var perk_tooltip_desc = $Shop/ShopSlots/PerkSlot/PerkTooltip/PerkTooltipDesc

func _on_perk_button_mouse_entered():
	if index6 != null and perk_lock.visible == false:
		perk_tooltip.visible = true
		perk_tooltip_name.text = "[b]" + str(PerkDic.norm_items[str(index6)]["name"])
		

		
		
		var c = Callable(PerkDic, "setup_desc_" + str(index6))
		perk_tooltip_desc.text = c.call(mainscreen, self)
		
		perk_desc_tooltip_frame.size.y = perk_tooltip_desc.get_content_height() + 15
		perk_tooltip.size.y = perk_desc_tooltip_frame.size.y + 58
		#perk_tooltip.global_position.y = self.global_position.y - (perk_tooltip.size.y + 20)



func _on_perk_button_mouse_exited():
	perk_tooltip.visible = false


func _on_pill_button_mouse_entered():
	if index4 != null:
		pill_tooltip.visible = true
		pill_tooltip_name.text = "[b]" + str(PillsDic.norm_items[str(index4)]["name"])
		

		
		
		var c = Callable(PillsDic, "setup_desc_" + str(index4))
		pill_tooltip_desc.text = c.call(mainscreen, self)
		
		pill_desc_tooltip_frame.size.y = pill_tooltip_desc.get_content_height() + 15
		pill_tooltip.size.y = pill_desc_tooltip_frame.size.y + 58
		#pill_tooltip.global_position.y = self.global_position.y - (pill_tooltip.size.y + 10)



func _on_pill_button_mouse_exited():
	pill_tooltip.visible = false








func _on_reroll_rare_shop_pressed():
	if mainscreen.tokens >= rare_reroll_cost:
		mainscreen.tokens -= rare_reroll_cost
		rare_reroll_cost += 5
		
		current_indexes.clear()
		
		var loopbreaker = 0
		
		
		index1 = ItemDic.rare_pool.pick_random()
		
		while loopbreaker <= 999 and (current_indexes.has(index1) == true):
			index1 = ItemDic.rare_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index1 = 1000
		
		loopbreaker = 0
		
		current_indexes += [index1]
		
		index2 = ItemDic.rare_pool.pick_random()
		
		while loopbreaker <= 999 and (current_indexes.has(index2) == true):
			index2 = ItemDic.rare_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index2 = 1000
		
		loopbreaker = 0
		
		current_indexes += [index2]
		

		index3 = PassiveDic.rare_pool.pick_random()
		
		while loopbreaker <= 999 and (current_passive_indexes.has(index3) == true or mainscreen.all_passive_indexes.has(int(index3)) == true):
			index3 = PassiveDic.rare_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index3 = 10000
		loopbreaker = 0
		
		current_passive_indexes.clear()
		current_passive_indexes += [index3]
		
		
		
		index4 = PillsDic.norm_items.keys().pick_random()
		
		while loopbreaker <= 999 and (current_pills_indexes.has(index4) == true):
			index4 = PillsDic.norm_items.keys().pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			index4 = 0
		loopbreaker = 0
		
		current_pills_indexes.clear()
		current_pills_indexes += [index4]
		
		
		slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
		slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
		
		slot_3_texture.texture = PassiveDic.norm_items[str(index3)]["thumbnail"]
		
		pill_thumbnail.texture = PillsDic.norm_items[str(index4)]["thumbnail"]
		
		
		slot_1_price.text = "[center]" + str(ItemDic.norm_items[str(index1)]["price"]  * mainscreen.shop_price_mult) + " GOLD"
		slot_2_price.text = "[center]" + str(ItemDic.norm_items[str(index2)]["price"]  * mainscreen.shop_price_mult)+ " GOLD"
		
		slot_3_price.text = "[center]" + str(PassiveDic.norm_items[str(index3)]["price"]  * mainscreen.shop_price_mult)+ " GOLD"
		
		pill_price.text = "[center]" + str(PillsDic.norm_items[str(index4)]["cost"]  * mainscreen.shop_price_mult) + " GOLD"

