extends Control

class_name dayend_shop

@onready var animation_player = $AnimationPlayer

var mainscreen : main :
	set(value):
		mainscreen = value
		if mainscreen.is_controller == true:
			mainscreen.recursive_update_button_focus(self, 2)
			#slot_1_button.grab_focus()
			
		#setup()

@onready var confirm_panel = $Shop/ConfirmNode/ConfirmPanel



var nega_add_target: Array = []:
	set(value):
		nega_add_target = value
		
		confirm_enabler()
			#mainscreen.start_day_button.disabled = true

var posi_add_target: Array = []:
	set(value):
		posi_add_target = value
		confirm_enabler()
		
		
		
func confirm_enabler():
	if nega_add_target.size() == mainscreen.add_count and posi_add_target.size() == mainscreen.add_count:
		confirm_panel.modulate = Color(1, 1, 1, 1)
		confirm_shine.visible = true
		confirm_button.disabled = false
		confirm_button.modulate = Color(1, 1, 1, 1)
		#mainscreen.start_day_button.disabled = true
		
	else:
		if SaveNum.current_char == 3 or mainscreen.all_passive_indexes.has(10011) == true or (SaveNum.current_char == 11 and mainscreen.cus_can_skip_card_sel == true):
			confirm_panel.modulate = Color(1, 1, 1, 1)
			confirm_shine.visible = true
			confirm_button.disabled = false
			confirm_button.modulate = Color(1, 1, 1, 1)
			
		else:
			confirm_panel.modulate = Color(0.5, 0.5, 0.5, 1)
			confirm_shine.visible = false
			confirm_button.disabled = true
			confirm_button.modulate = Color(0.5, 0.5, 0.5, 1)
			
		#mainscreen.start_day_button.disabled = true


var upgrade_target: String


@onready var confirm_button = $Shop/ConfirmButton

@onready var confirm_shine = $Shop/ConfirmButton/ConfirmShine

@onready var rare_reroll_tag = $Shop/ShopSlots/CommandsPanel/RareRerollTag

@onready var upgrade_slot_1 = $Shop/ShopSlots/UpgradeSlot1
@onready var upgrade_slot_2 = $Shop/ShopSlots/UpgradeSlot2
@onready var upgrade_slot_3 = $Shop/ShopSlots/UpgradeSlot3

@onready var slot_1_texture = $Shop/ShopSlots/Slot1/Slot1Texture
@onready var slot_2_texture = $Shop/ShopSlots/Slot2/Slot2Texture
@onready var slot_3_texture = $Shop/ShopSlots/Slot3/Slot3Texture
@onready var slot_4_texture = $Shop/ShopSlots/Slot4/Slot4Texture
@onready var slot_5_texture = $Shop/ShopSlots/Slot5/Slot5Texture
@onready var slot_6_texture = $Shop/ShopSlots/Slot6/Slot6Texture




#@onready var slot_p_1_texture = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot1/SlotP1Texture
#@onready var slot_p_2_texture = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot2/SlotP2Texture
#@onready var slot_p_3_texture = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot3/SlotP3Texture

@onready var slot_p_1_texture = $Shop/ShopSlots/PassiveSlot1/SlotP1Texture
@onready var slot_p_2_texture = $Shop/ShopSlots/PassiveSlot2/SlotP2Texture
@onready var slot_p_3_texture = $Shop/ShopSlots/PassiveSlot3/SlotP3Texture


@onready var slot_event_texture = $Shop/WeeklyEvent/NewEventSlot/EventTextureSlot/SlotEventTexture
@onready var slot_event_roll_texture_1 = $Shop/WeeklyEvent/NewEventSlot/EventTextureSlot/SlotEventRollTexture1
@onready var slot_event_roll_texture_2 = $Shop/WeeklyEvent/NewEventSlot/EventTextureSlot/SlotEventRollTexture2


@onready var slot_1_price = $Shop/ShopSlots/Slot1/Slot1Price
@onready var slot_2_price = $Shop/ShopSlots/Slot2/Slot2Price
@onready var slot_3_price = $Shop/ShopSlots/Slot3/Slot3Price


@onready var slot_1_button = $Shop/ShopSlots/Slot1/Slot1Button
@onready var slot_2_button = $Shop/ShopSlots/Slot2/Slot2Button
@onready var slot_3_button = $Shop/ShopSlots/Slot3/Slot3Button
@onready var slot_4_button = $Shop/ShopSlots/Slot4/Slot4Button
@onready var slot_5_button = $Shop/ShopSlots/Slot5/Slot5Button
@onready var slot_6_button = $Shop/ShopSlots/Slot6/Slot6Button


#
#@onready var slot_p_1_button = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot1/SlotP1Button
#@onready var slot_p_2_button = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot2/SlotP2Button
#@onready var slot_p_3_button = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot3/SlotP3Button


@onready var slot_p_1_button = $Shop/ShopSlots/PassiveSlot1/SlotP1Button
@onready var slot_p_2_button = $Shop/ShopSlots/PassiveSlot2/SlotP2Button
@onready var slot_p_3_button = $Shop/ShopSlots/PassiveSlot3/SlotP3Button


@onready var slot_event_button = $Shop/WeeklyEvent/NewEventSlot/SlotEventButton


@onready var upgrade_texture_1 = $Shop/ShopSlots/UpgradeSlot1/UpgradeButton1/UpgradeTexture1
@onready var upgrade_title_1 = $Shop/ShopSlots/UpgradeSlot1/UpgradeButton1/UpgradeTitle1
@onready var upgrade_texture_2 = $Shop/ShopSlots/UpgradeSlot2/UpgradeButton2/UpgradeTexture2
@onready var upgrade_title_2 = $Shop/ShopSlots/UpgradeSlot2/UpgradeButton2/UpgradeTitle2
@onready var upgrade_texture_3 = $Shop/ShopSlots/UpgradeSlot3/UpgradeButton3/UpgradeTexture3
@onready var upgrade_title_3 = $Shop/ShopSlots/UpgradeSlot3/UpgradeButton3/UpgradeTitle3



@onready var pill_thumbnail_1 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot1/PillThumbnail1
@onready var pill_button_1 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot1/PillButton1
@onready var pill_price_1 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot1/PillPrice1

@onready var pill_thumbnail_2 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot2/PillThumbnail2
@onready var pill_button_2 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot2/PillButton2
@onready var pill_price_2 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot2/PillPrice2



@onready var perk_thumbnail = $Shop/ShopSlots/PerkSlot/PerkThumbnail
@onready var perk_button = $Shop/ShopSlots/PerkSlot/PerkButton
@onready var perk_desc_text = $Shop/ShopSlots/PerkPanel/PerkFrame/Control/PerkTitleFrame/PerkDescText

@onready var buy_sfx = $buy_sfx
@onready var nobuy_sfx = $nobuy_sfx


var index1
var index2
var index3
var index4
var index5
var index6

var indexp1
var indexp2
var indexp3

var indexpill1
var indexpill2

var indexevent

var upgrade_index1
var upgrade_index2
var upgrade_index3

var slot4index
var slot5index
var slot6index

var pool_index1
var pool_index2


@onready var inven_holder = $InvenHolder

var inventory : inven

var current_indexes : Array
var current_pill_indexes : Array
var current_passive_indexes : Array
var current_upgrade_indexes : Array
var current_pills_indexes : Array
var prev_pill_index : String

var possible_pool : Array

@onready var reroll_shop = $Shop/RerollShop

@onready var reroll_rare_shop = $Shop/RerollRareShop


@onready var type_desc_1 = $Shop/ShopSlots/Slot1/Slot1Button/SkillTooltip1/Type/TypeDesc1
@onready var type_desc_2 = $Shop/ShopSlots/Slot2/Slot2Button/SkillTooltip2/Type/TypeDesc2
@onready var type_desc_3 = $Shop/ShopSlots/Slot3/Slot3Button/SkillTooltip3/Type/TypeDesc3
@onready var type_desc_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/Type/TypeDesc4
@onready var type_desc_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/Type/TypeDesc5
@onready var type_desc_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/Type/TypeDesc6

@onready var reroll_cost_text = $Shop/RerollShop/RerollShopButton/RerollCostText

var reroll_cost :
	set(value):
		reroll_cost = value
		reroll_cost_text.text = tr("[center]") + str(reroll_cost) + tr(" TOKENS")
		adjust_font_size(reroll_cost_text, 18, 8, 55)
		
var rare_reroll_cost :
	set(value):
		rare_reroll_cost = value
		reroll_rare_shop.text = tr("[center]") + str(rare_reroll_cost) + tr(" TOKENS")




@onready var tag_icons_4 = $Shop/ShopSlots/Slot4/Slot4Texture/TagIcons4
@onready var tag_icons_5 = $Shop/ShopSlots/Slot5/Slot5Texture/TagIcons5
@onready var tag_icons_6 = $Shop/ShopSlots/Slot6/Slot6Texture/TagIcons6

@onready var tag_icon_0 = $Shop/ShopSlots/TagIcon0


@onready var nega_card_panel = $Shop/ShopSlots/RemovalPanel/NegaCardPanel
@onready var posi_card_panel = $Shop/ShopSlots/RemovalPanel/PosiCardPanel


func get_visual_width(text: String, target: RichTextLabel) -> int:
	var label := target.duplicate()
	label.text = text
	
	label.visible = false
	add_child(label)
	label.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	label.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	label.set_anchors_preset(Control.PRESET_TOP_LEFT)
	#await get_tree().process_frame  # Let layout update
	var width = label.get_minimum_size().x
	label.queue_free()
	return width
func wrap_text(target: RichTextLabel) -> String:
	#new_wrap_text(target)
	
	
	if TranslationServer.get_locale() == "ko":
		var original := target.text
		var font := target.get_theme_font("normal_font", "RichTextLabel")
		var stylebox := target.get_theme_stylebox("normal", "RichTextLabel")
		var max_width := target.size.x# - stylebox.get_margin(SIDE_LEFT) - stylebox.get_margin(SIDE_RIGHT)
		
		original = original.replace("\n\n", " #")
		
		var words := original.replace("\n", " *").split(" ", false)
		var result := ""
		var current_line := ""
		var current_width := 0
		
		for i in range(words.size()):
			words[i] = words[i].replace("#", "\n")
		
		for word in words:
			var visible_word := strip_bbcode(word)
			var word_width = await get_visual_width(visible_word, target)
			var space_width := await get_visual_width(" ", target)

			var needs_space = current_line != ""
			var projected_width = current_width + word_width
			if current_line != "":
				projected_width += space_width

			if projected_width > max_width or word.begins_with("\n") or word.begins_with("*"):
				# wrap before this word
				result += current_line + "\n"
				current_line = word
				current_width = word_width

			else:
				if needs_space:
					current_line += " "
					current_width += space_width
				current_line += word
				current_width += word_width

		result += current_line
		
		
		result = result.replace("*","")
		
		
		
		
		return result


	else:
		return target.text

func strip_bbcode(text: String) -> String:
	var re := RegEx.new()
	re.compile("\\[/?[a-zA-Z0-9=#]+\\]")
	return re.sub(text, "", true)
	

var perk_cursed = false:
	set(value):
		perk_cursed = value
		
		if perk_cursed == true:
			perk_shop_texture.texture = load("res://Graphics/UI/remakeperkicons/cursed_qmark.png")
			perk_buy_button.self_modulate = Color.html("8685eb")
			conditional_viewer.texture = load("res://Graphics/UI/remakeperkicons/cursed_skill_condition_met.gif")
			cursed_perk_buy_particle.emitting = true
			perk_buy_desc.text = "[center]BUY CURSED UPGRADES"
			
		else:
			perk_shop_texture.texture = load("res://Graphics/UI/remakeperkicons/qmark.png")
			perk_buy_button.self_modulate = Color.html("ffc165")
			conditional_viewer.texture = load("res://Graphics/UI/remakeperkicons/skill_condition_met.gif")
			cursed_perk_buy_particle.emitting = false
			perk_buy_desc.text = "[center]BUY PERMANENT UPGRADES"
			
			
			
@onready var perk_shop_texture = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/BuyPerkButton/Control/PerkShopTexture
@onready var perk_buy_button = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/BuyPerkButton/Control/PerkBuyButton

@onready var conditional_viewer = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/BuyPerkButton/Control/ConditionalViewer
@onready var cursed_perk_buy_particle = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/BuyPerkButton/Control/CursedPerkBuyParticle
@onready var perk_buy_desc = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/Control/PerkBuyDesc

@onready var card_sel_title_text = $Shop/ShopSlots/RemovalPanel/Control/RemovalTitleFrame/CardSelTitleText


func adjust_font_size(target: RichTextLabel, original_size : int = 0, minimum_size : int = 8, y_pos: int = 0):
	if original_size == 0:
		original_size = target.get_theme_font_size("normal_font_size")
		original_size = target.get_theme_font_size("bold_font_size")
	
	else:
		target.add_theme_font_size_override("normal_font_size", original_size)
		target.add_theme_font_size_override("bold_font_size", original_size)
	if y_pos != 0:
		target.position.y = y_pos
		
	var initial_text : String = target.text
	var initial_offset = 0
	
	target.text = "0"
	initial_offset = target.size.y - target.get_content_height()
	
	#print("BBBBBBBB get_content_height, ", target.get_content_height())
	#
	target.text = initial_text
	
	#print("BBBBBBBB linecount, ", target.get_line_count())
	
	
	if target.get_line_count() > 1:
		var x = 0
		#print("BBBBBBBB2")
		while target.get_line_count() > 1 and target.get_theme_font_size("normal_font_size") > minimum_size:
			#print("BBBBBBBB3")
			target.add_theme_font_size_override("normal_font_size", original_size - x)
			target.add_theme_font_size_override("bold_font_size", original_size - x)
			x += 1
			#print("BBBBBBBB font size ", target.get_theme_font_size("normal_font_size"))
			
	var new_offset = target.size.y - target.get_content_height()
	
	
		
	target.position.y += (new_offset - initial_offset) / 2	


func adjust_font_size_2_line(target: RichTextLabel, original_size : int = 0, minimum_size : int = 8, y_pos: int = 0):
	if original_size == 0:
		original_size = target.get_theme_font_size("normal_font_size")
	else:
		target.add_theme_font_size_override("normal_font_size", original_size)
	
	if y_pos != 0:
		target.position.y = y_pos
		
	var initial_text : String = target.text
	var initial_offset = 0
	
	target.text = "0\n0"
	initial_offset = target.size.y - target.get_content_height()
	
	print("BBBBBBBB get_content_height, ", target.get_content_height())
	
	target.text = initial_text
	
	
	if target.get_line_count() > 2:
		var x = 0
		while target.get_line_count() > 2 and target.get_theme_font_size("normal_font_size") > minimum_size:
			target.add_theme_font_size_override("normal_font_size", original_size - x)
			x += 1
			
	var new_offset = target.size.y - target.get_content_height()
	
	
		
	target.position.y += (new_offset - initial_offset) / 2	



func adjust_font_size_multline(target: RichTextLabel, original_size : int = 0, minimum_size : int = 8, y_pos: int = 0, initial_size = 0):
	if original_size == 0:
		original_size = target.get_theme_font_size("normal_font_size")
	else:
		target.add_theme_font_size_override("normal_font_size", original_size)
	
	if y_pos != 0:
		target.position.y = y_pos
		
	var initial_text : String = target.text
	var initial_offset : float = 0
	
	if initial_size != 0:
		initial_size = target.size.y
	
	print("xxxxx 1; ", target)
	
	
	target.text = "0"
	initial_offset = target.size.y - target.get_content_height()
	
	print("xxxxx size ; ", target.size.y)
	print("xxxxx height ; ", target.get_content_height())
	print("xxxxx ini offset ; ", initial_offset)
	
	target.text = initial_text
	
	
#	var max_line = 1
#
#	max_line += target.text.count(" ")
#
#
	
	if target.get_content_height() > initial_size:
		
		
		var x = 0
		
		if target.text.count(" ") == 1:
			print("xxxxx 2")
			target.text = target.text.replace(" ", "\n")
		
		while target.get_content_height() > initial_size and target.get_theme_font_size("normal_font_size") > minimum_size:
			print("xxxxx 3")
			print("xxxxx height ", target.get_content_height())
			print("xxxxx size", initial_size)
			target.add_theme_font_size_override("normal_font_size", original_size - x)
			x += 1
			print("xxxxx height ", target.get_content_height())
			print("xxxxx size", initial_size)
			
	var new_offset = initial_size - target.get_content_height()
	
	target.position.y += (new_offset - initial_offset) / 2
	
	print("xxxxx position diff ", (new_offset - initial_offset) / 2)
	
	
	print("xxxxx position ", target.position.y)
	
func adjust_font_size_button(target: Button, original_font_size: int = 0, original_size : int = 0, max_size : int = 999):
	if original_font_size == 0:
		target.get_theme_font_size("font_size")
		#original_size = target.get_theme_font_size("normal_font_size")
	else:
		target.add_theme_font_size_override("font_size", original_font_size)
	
	var initial_size = original_size
	var initial_text : String = target.text
	var initial_offset = 0
	

	if target.size.x > max_size:
		var x = 0
		while target.size.x > max_size and target.get_theme_font_size("font_size") > 8:
			target.add_theme_font_size_override("font_size", original_font_size - x)
			x += 1
			target.size.x = 0
	else:
		target.size.x = original_size
	
@onready var pool_gift = $Shop/SelectCardPool/PoolGift

func _input(event):
	

	if event.is_action_pressed("left_click"):


		
		if mouse_in_perk_buy == false:
			if perk_tooltip_holder.get_child_count() > 0:
				for x in perk_tooltip_holder.get_child_count():
					perk_tooltip_holder.get_child(x).queue_free()
			
			highlight_perk_button.visible = false
		
		if mouse_in_pill1 == false:
			if pill_1_tooltip_holder.get_child_count() > 0:
				for x in pill_1_tooltip_holder.get_child_count():
					pill_1_tooltip_holder.get_child(x).queue_free()
			
			highlight_pill_1_button.visible = false
		
		if mouse_in_pill2 == false:
			if pill_2_tooltip_holder.get_child_count() > 0:
				for x in pill_2_tooltip_holder.get_child_count():
					pill_2_tooltip_holder.get_child(x).queue_free()
			
			highlight_pill_2_button.visible = false
			
#	if event.is_action_released("left_click"):
#
#
	if event.is_action_pressed("right_click"):

		if mouse_in_perk_buy == false:
			if perk_tooltip_holder.get_child_count() > 0:
				for x in perk_tooltip_holder.get_child_count():
					perk_tooltip_holder.get_child(x).queue_free()
			
			highlight_perk_button.visible = false
		
		if mouse_in_pill1 == false:
			if pill_1_tooltip_holder.get_child_count() > 0:
				for x in pill_1_tooltip_holder.get_child_count():
					pill_1_tooltip_holder.get_child(x).queue_free()
			
			highlight_pill_1_button.visible = false
		
		if mouse_in_pill2 == false:
			if pill_2_tooltip_holder.get_child_count() > 0:
				for x in pill_2_tooltip_holder.get_child_count():
					pill_2_tooltip_holder.get_child(x).queue_free()
			
			highlight_pill_2_button.visible = false
			
			
	
	if event.is_action_pressed("ControllerX"):
		print("@@@@@@@@@@ 0")
		if select_delete_pool.visible == true:
			delete_pool_1_button.grab_focus()
			print("@@@@@@@@@@ 1")
		
		elif select_card_pool.visible == true:
			if pool_choice_1.visible == true:
				pool_choice_1_button.grab_focus()
				print("@@@@@@@@@@ 2")
			elif pool_gift.visible == true:
				gift_pill_button_1.grab_focus()
				print("@@@@@@@@@@ 3")
		
		elif weekly_event.visible == true:
			slot_event_button.grab_focus()
			print("@@@@@@@@@@ 4")
		elif real_shop.visible == true:
			pill_button_1.grab_focus()
			print("@@@@@@@@@@ 5")
		elif passive_slot_1.visible == true:
			slot_p_1_button.grab_focus()
			print("@@@@@@@@@@ 6")
		elif slot_1.visible == true:
			slot_1_button.grab_focus()
			print("@@@@@@@@@@ 7")
		
		print("@@@@@@@@@@@", get_viewport().gui_get_focus_owner())
	

	if event.is_action_pressed("ControllerRt"):
		if (mainscreen.start_button_contro.visible == false or mainscreen.start_day_button.disabled == true) and (mainscreen.next_button_control.visible == false or mainscreen.next_button.disabled == true):
			print("@@@@@@@@@@ 0")
			if select_delete_pool.visible == true:
				delete_confirm_pool_button.grab_focus()
				print("@@@@@@@@@@ 1")
			
			elif select_card_pool.visible == true:
				if confirm_pool_button.visible == true:
					confirm_pool_button.grab_focus()
					print("@@@@@@@@@@ 2")
				elif confirm_gift_pool_button.visible == true:
					confirm_gift_pool_button.grab_focus()
					print("@@@@@@@@@@ 3")
			
			elif weekly_event.visible == true:
				confirm_event_button.grab_focus()
				print("@@@@@@@@@@ 4")
				
			elif confirm_button.visible == true:
				confirm_button.grab_focus()
				print("@@@@@@@@@@ 6")
				
			elif passives_panel.visible == true:
				confirm_passive_button.grab_focus()
				print("@@@@@@@@@@ 7")
			
			print("@@@@@@@@@@@", get_viewport().gui_get_focus_owner())
		
		
			
			
		
func _ready():
	
	set_all_scales(mainscreen.bigger_tooltips)
	
	select_upgrade_card.mainscreen = mainscreen
	
	card_upgrade_cost_text.text = "[center]" + str(mainscreen.card_upgrade_cost) + tr(" TOKENS")
	card_remove_cost_text.text =  "[center]" + str(mainscreen.card_removal_cost) + tr(" TOKENS")
	reroll_event_cost.text = tr("[center]") + str(mainscreen.event_reroll_cost) + tr(" TOKENS")
	
	if mainscreen.portrait_id == 7 or (mainscreen.cus_all_pool == true):
		card_sel_title_text.size.x = 250
	adjust_font_size(card_sel_title_text, 36,8,13)
	
	var perk_cost_real = mainscreen.perk_buy_cost + mainscreen.temp_additional_perk_cost
	if perk_cost_real < 0:
		perk_cost_real = 0
		
	if mainscreen.temp_additional_perk_cost == 0:
		perk_price_text.text = "[center]" + str(perk_cost_real) + tr(" TOKENS")
	else:
		perk_price_text.text = "[center][color=red]" + str(perk_cost_real) + "[/color]" + tr(" TOKENS")
		
	adjust_font_size(perk_price_text, 18, 8, 3)
		
	mainscreen.shop_rerolled.emit()
	reroll_cost = mainscreen.start_reroll_cost
	rare_reroll_cost = mainscreen.rare_reroll_cost
	
	reroll_cost_text.text = tr("[center]") + str(reroll_cost) + tr(" TOKENS")
	reroll_rare_shop.text = tr("RARE\nSHOP\n(") + str(rare_reroll_cost) + tr(" TOKEN)")
	adjust_font_size(reroll_cost_text, 18, 8, 55)
	#if mainscreen.difficulty > 0:
	if SaveNum.current_char == 3 or mainscreen.all_passive_indexes.has(10011) == true or (SaveNum.current_char == 11 and mainscreen.cus_can_skip_card_sel == true):
		confirm_panel.modulate = Color(1, 1, 1, 1)
		confirm_shine.visible = true
		confirm_button.disabled = false
		confirm_button.modulate = Color(1, 1, 1, 1)
		
	else:
		confirm_panel.modulate = Color(0.5, 0.5, 0.5, 1)
		confirm_shine.visible = false
		confirm_button.disabled = true
		confirm_button.modulate = Color(0.5, 0.5, 0.5, 1)
	
	setup_card_pool_display()
	
	
	var loopbreaker = 0
	
	if index1 == null:
		if mainscreen.rare_shop_chance < randi_range(1,100):
			loopbreaker = 0
			index1 = ItemDic.norm_nega_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index1) == true):
				index1 = ItemDic.norm_nega_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000 or index1 == null:
				index1 = 1000
			
			loopbreaker = 0
			
			current_indexes += [index1]
		
		elif randi_range(1,6) != 1:
			index1 = ItemDic.rare_nega_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index1) == true):
				index1 = ItemDic.rare_nega_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000 or index1 == null:
				loopbreaker = 0
				index1 = ItemDic.norm_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index1) == true):
					index1 = ItemDic.norm_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index1 == null:
					index1 = 1000

			
			loopbreaker = 0
			
			current_indexes += [index1]
		else:
			index1 = ItemDic.legend_nega_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index1) == true):
				index1 = ItemDic.legend_nega_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000 or index1 == null:
				loopbreaker = 0
				index1 = ItemDic.norm_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index1) == true):
					index1 = ItemDic.norm_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index1 == null:
					index1 = 1000
				
				
				
				
			
			loopbreaker = 0
			
			current_indexes += [index1]
		
	if index2 == null:
		if mainscreen.rare_shop_chance < randi_range(1,100):
			index2 = ItemDic.norm_nega_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index2) == true):
				index2 = ItemDic.norm_nega_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000 or index2 == null:
				index2 = 1000
			
			loopbreaker = 0
			
			current_indexes += [index2]
		elif randi_range(1,6) != 1:
			index2 = ItemDic.rare_nega_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index2) == true):
				index2 = ItemDic.rare_nega_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000 or index2 == null:
				loopbreaker = 0
				index2 = ItemDic.norm_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index2) == true):
					index2 = ItemDic.norm_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index2 == null:
					index2 = 1000
			
			loopbreaker = 0
			
			current_indexes += [index2]
		else:
			index2 = ItemDic.legend_nega_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index2) == true):
				index2 = ItemDic.legend_nega_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000 or index2 == null:
				loopbreaker = 0
				index2 = ItemDic.norm_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index2) == true):
					index2 = ItemDic.norm_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index2 == null:
					index2 = 1000
			
			loopbreaker = 0
			
			current_indexes += [index2]
			
	if index3 == null:
		if mainscreen.rare_shop_chance < randi_range(1,100):
			index3 = ItemDic.norm_nega_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index3) == true):
				index3 = ItemDic.norm_nega_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000 or index3 == null:
				index3 = 1000
				
			
			loopbreaker = 0
			
			current_indexes += [index3]
		elif randi_range(1,6) != 1:
			index3 = ItemDic.rare_nega_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index3) == true) :
				index3 = ItemDic.rare_nega_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000 or index3 == null:
				loopbreaker = 0
				index3 = ItemDic.norm_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index3) == true):
					index3 = ItemDic.norm_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index3 == null:
					index3 = 1000
			
			loopbreaker = 0
			
			current_indexes += [index3]
		else:
			index3 = ItemDic.legend_nega_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index3) == true):
				index3 = ItemDic.legend_nega_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000 or index3 == null:
				loopbreaker = 0
				index3 = ItemDic.norm_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index3) == true):
					index3 = ItemDic.norm_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index3 == null:
					index3 = 1000
			
			loopbreaker = 0
			
			current_indexes += [index3]
			
	if index4 == null:
		if mainscreen.rare_shop_chance < randi_range(1,100):
			index4 = ItemDic.norm_posi_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index4) == true):
				index4 = ItemDic.norm_posi_pool.pick_random()
				
				loopbreaker += 1
			
			if loopbreaker == 1000 or index4 == null:
				index4 = 1000
			
			
			#slot4index = mainscreen.full_deck[str(index4)]["index"]
			loopbreaker = 0
			
			current_indexes += [index4]	
		elif randi_range(1,6) != 1:
			index4 = ItemDic.rare_posi_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index4) == true):
				index4 = ItemDic.rare_posi_pool.pick_random()
				
				loopbreaker += 1
			
			if loopbreaker == 1000 or index4 == null:
				loopbreaker = 0
				index4 = ItemDic.norm_posi_pool.pick_random()
			
				while loopbreaker <= 999 and (current_indexes.has(index4) == true):
					index4 = ItemDic.norm_posi_pool.pick_random()
					
					loopbreaker += 1
				
				if loopbreaker == 1000 or index4 == null:
					index4 = 1000
			
			
			#slot4index = mainscreen.full_deck[str(index4)]["index"]
			loopbreaker = 0
			
			current_indexes += [index4]	
		
		else:
			index4 = ItemDic.legend_posi_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index4) == true):
				index4 = ItemDic.legend_posi_pool.pick_random()
				
				loopbreaker += 1
			
			if loopbreaker == 1000 or index4 == null:
				loopbreaker = 0
				index4 = ItemDic.norm_posi_pool.pick_random()
			
				while loopbreaker <= 999 and (current_indexes.has(index4) == true):
					index4 = ItemDic.norm_posi_pool.pick_random()
					
					loopbreaker += 1
				
				if loopbreaker == 1000 or index4 == null:
					index4 = 1000
				
			
			
			#slot4index = mainscreen.full_deck[str(index4)]["index"]
			loopbreaker = 0
			
			current_indexes += [index4]	
			
	if index5 == null:
		if mainscreen.rare_shop_chance < randi_range(1,100):
			index5 = ItemDic.norm_posi_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index5) == true):
				index5 = ItemDic.norm_posi_pool.pick_random()
				
				loopbreaker += 1
			
			if loopbreaker == 1000 or index5 == null:
				index5 = 1000
			
			#slot5index = mainscreen.full_deck[str(index5)]["index"]
			loopbreaker = 0
			
			current_indexes += [index5]	
		elif randi_range(1,6) != 1:
			index5 = ItemDic.rare_posi_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index5) == true):
				index5 = ItemDic.rare_posi_pool.pick_random()
				
				loopbreaker += 1
			
			if loopbreaker == 1000 or index5 == null:
				loopbreaker = 0
				index5 = ItemDic.norm_posi_pool.pick_random()
			
				while loopbreaker <= 999 and (current_indexes.has(index5) == true):
					index5 = ItemDic.norm_posi_pool.pick_random()
					
					loopbreaker += 1
				
				if loopbreaker == 1000 or index5 == null:
					index5 = 1000
			
			#slot5index = mainscreen.full_deck[str(index5)]["index"]
			loopbreaker = 0
			
			current_indexes += [index5]	
		else:
			index5 = ItemDic.legend_posi_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index5) == true):
				index5 = ItemDic.legend_posi_pool.pick_random()
				
				loopbreaker += 1
			
			if loopbreaker == 1000 or index5 == null:
				loopbreaker = 0
				index5 = ItemDic.norm_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index5) == true):
					index5 = ItemDic.norm_posi_pool.pick_random()
					
					loopbreaker += 1
				
				if loopbreaker == 1000 or index5 == null:
					index5 = 1000
			
			#slot5index = mainscreen.full_deck[str(index5)]["index"]
			loopbreaker = 0
			
			current_indexes += [index5]	
		
	if index6 == null:
		if mainscreen.rare_shop_chance < randi_range(1,100):
			index6 = ItemDic.norm_posi_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index6) == true):
				index6 = ItemDic.norm_posi_pool.pick_random()
				
				loopbreaker += 1
			
			if loopbreaker == 1000 or index6 == null:
				index6 = 1000
			
			#slot6index = mainscreen.full_deck[str(index6)]["index"]
			loopbreaker = 0
			
			current_indexes += [index6]	
		elif randi_range(1,6) != 1:
			index6 = ItemDic.rare_posi_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index6) == true):
				index6 = ItemDic.rare_posi_pool.pick_random()
				
				loopbreaker += 1
			
			if loopbreaker == 1000 or index6 == null:
				loopbreaker = 0
				index6 = ItemDic.norm_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index6) == true):
					index6 = ItemDic.norm_posi_pool.pick_random()
					
					loopbreaker += 1
				
				if loopbreaker == 1000 or index6 == null:
					index6 = 1000
			
			#slot6index = mainscreen.full_deck[str(index6)]["index"]
			loopbreaker = 0
			
			current_indexes += [index6]	
		else:
			index6 = ItemDic.legend_posi_pool.pick_random()
			
			while loopbreaker <= 999 and (current_indexes.has(index6) == true):
				index6 = ItemDic.legend_posi_pool.pick_random()
				
				loopbreaker += 1
			
			if loopbreaker == 1000 or index6 == null:
				loopbreaker = 0
				index6 = ItemDic.norm_posi_pool.pick_random()
			
				while loopbreaker <= 999 and (current_indexes.has(index6) == true):
					index6 = ItemDic.norm_posi_pool.pick_random()
					
					loopbreaker += 1
				
				if loopbreaker == 1000 or index6 == null:
					index6 = 1000
			
			#slot6index = mainscreen.full_deck[str(index6)]["index"]
			loopbreaker = 0
			
			current_indexes += [index6]	

	possible_pool = mainscreen.type_pool.duplicate(true)
	
	if mainscreen.portrait_id == 7 or (mainscreen.cus_all_pool == true):
		possible_pool = ItemDic.glitch_type_pool.duplicate(true)
		
	if pool_index1 == null:
		if possible_pool.size() > 0:
			pool_index1 = possible_pool.pick_random()
			possible_pool.erase(pool_index1)
			
		else:
			pool_index1 = "999"
	
	if pool_index2 == null:
		if possible_pool.size() > 0:
			pool_index2 = possible_pool.pick_random()
			
		else:
			pool_index2 = "999"
		
	
	var c
	var approved
	
	if indexpill1 == null:
		indexpill1 = PillsDic.norm_item_pool.pick_random()
		if randi_range(1, 133) == 1:
			indexpill1 = PillsDic.uncommon_pill_pool.pick_random()
			
		c = Callable(PillsDic, "can_be_spawned_" + str(indexpill1))
		approved = c.call(mainscreen)
	
		while loopbreaker <= 999 and (approved == false):
			indexpill1 = PillsDic.norm_item_pool.pick_random()
			if randi_range(1, 133) == 1:
				indexpill1 = PillsDic.uncommon_pill_pool.pick_random()
			
			c = Callable(PillsDic, "can_be_spawned_" + str(indexpill1))
			approved = c.call(mainscreen)
	
			loopbreaker += 1
		
		if loopbreaker == 1000:
			indexpill1 = "0"
		
		#slot6index = mainscreen.full_deck[str(index6)]["index"]
		loopbreaker = 0
		
		current_pill_indexes += [indexpill1]	
		prev_pill_index = indexpill1
		
	if indexpill2 == null:
		indexpill2 = PillsDic.norm_item_pool.pick_random()
		if randi_range(1, 133) == 1:
			indexpill2 = PillsDic.uncommon_pill_pool.pick_random()
			
		c = Callable(PillsDic, "can_be_spawned_" + str(indexpill2))
		approved = c.call(mainscreen)
	
		while loopbreaker <= 999 and (approved == false):
			indexpill2 = PillsDic.norm_item_pool.pick_random()
			if randi_range(1, 133) == 1:
				indexpill1 = PillsDic.uncommon_pill_pool.pick_random()
			
			c = Callable(PillsDic, "can_be_spawned_" + str(indexpill2))
			approved = c.call(mainscreen)
	
			loopbreaker += 1
		
		if loopbreaker == 1000:
			indexpill2 = "0"
		
		#slot6index = mainscreen.full_deck[str(index6)]["index"]
		loopbreaker = 0
		
		current_pill_indexes += [indexpill2]	
		prev_pill_index = indexpill2
		
#OBSOLETE
#METHOD FOR LOADING ONE OF THE PRE-EXISTING CARDS
#	if index6 == null:
#		index6 = mainscreen.full_deck.keys().pick_random()
#
#		while loopbreaker <= 999 and (current_indexes.has(index6) == true):
#			index6 = mainscreen.full_deck.keys().pick_random()
#
#			loopbreaker += 1
#
#		if loopbreaker == 1000:
#			index6 = mainscreen.full_deck.keys().pick_random()
#
#		slot6index = mainscreen.full_deck[str(index6)]["index"]
#		loopbreaker = 0
#
#		current_indexes += [index6]	
#	else:
#		slot6index = "0"
#		slot6index = mainscreen.full_deck[str(index6)]["index"]                                                                                                                                                                                 
#

	
	if perk_cursed == true or mainscreen.cursed_shop_chance > randf_range(1,100):
		perk_cursed = true
		perk_shop_texture.texture = load("res://Graphics/UI/remakeperkicons/cursed_qmark.png")
		perk_buy_button.self_modulate = Color.html("8685eb")
		conditional_viewer.texture = load("res://Graphics/UI/remakeperkicons/cursed_skill_condition_met.gif")
		cursed_perk_buy_particle.emitting = true
		perk_buy_desc.text = "[center]BUY CURSED UPGRADES"
		
	
	
	
	var norm_spawn_pool = []
	var rare_spawn_pool = []
	var legend_spawn_pool = []
	
	for x in PassiveDic.norm_pool:
		c = Callable(PassiveDic, "can_be_spawned_" + str(x))
		approved = c.call(mainscreen)
		
		if approved == true:
			norm_spawn_pool += [x]
	
	for x in PassiveDic.rare_pool:
		c = Callable(PassiveDic, "can_be_spawned_" + str(x))
		approved = c.call(mainscreen)
		
		if approved == true:
			rare_spawn_pool += [x]
			
	for x in PassiveDic.legendary_pool:
		c = Callable(PassiveDic, "can_be_spawned_" + str(x))
		approved = c.call(mainscreen)
		
		if approved == true:
			legend_spawn_pool += [x]
			
	#slot1
	if indexp1 == null:
		if mainscreen.rare_shop_chance*1.6 < randi_range(1,100):
			if norm_spawn_pool.size() > 0:
				indexp1 = norm_spawn_pool.pick_random()
				norm_spawn_pool.erase(indexp1)
			else:
				indexp1 = PassiveDic.norm_pool.pick_random()
			
		elif randi_range(1,4) != 1: 
			if rare_spawn_pool.size() > 0:
				indexp1 = rare_spawn_pool.pick_random()
				rare_spawn_pool.erase(indexp1)
			else:
				indexp1 = PassiveDic.norm_pool.pick_random()
			
		else:
			if legend_spawn_pool.size() > 0:
				indexp1 = legend_spawn_pool.pick_random()
				legend_spawn_pool.erase(indexp1)
			else:
				indexp1 = PassiveDic.norm_pool.pick_random()
			
	#slot2
	if indexp2 == null:
		if mainscreen.rare_shop_chance*1.6 < randi_range(1,100):
			if norm_spawn_pool.size() > 0:
				indexp2 = norm_spawn_pool.pick_random()
				norm_spawn_pool.erase(indexp2)
			else:
				indexp2 = PassiveDic.norm_pool.pick_random()
			
		elif randi_range(1,4) != 1: 
			if rare_spawn_pool.size() > 0:
				indexp2 = rare_spawn_pool.pick_random()
				rare_spawn_pool.erase(indexp2)
			else:
				indexp2 = PassiveDic.norm_pool.pick_random()
			
		else:
			if legend_spawn_pool.size() > 0:
				indexp2 = legend_spawn_pool.pick_random()
				legend_spawn_pool.erase(indexp2)
			else:
				indexp2 = PassiveDic.norm_pool.pick_random()
			
	#slot3
	if indexp3 == null:
		if mainscreen.rare_shop_chance*1.6 < randi_range(1,100):
			if norm_spawn_pool.size() > 0:
				indexp3 = norm_spawn_pool.pick_random()
				norm_spawn_pool.erase(indexp3)
			else:
				indexp3 = PassiveDic.norm_pool.pick_random()
			
		elif randi_range(1,4) != 1: 
			if rare_spawn_pool.size() > 0:
				indexp3 = rare_spawn_pool.pick_random()
				rare_spawn_pool.erase(indexp3)
			else:
				indexp3 = PassiveDic.norm_pool.pick_random()
			
		else:
			if legend_spawn_pool.size() > 0:
				indexp3 = legend_spawn_pool.pick_random()
				legend_spawn_pool.erase(indexp3)
			else:
				indexp3 = PassiveDic.norm_pool.pick_random()
	
	

			
	
	if indexevent == null:
		
		
		if mainscreen.prev_event_index.has(10003) == false and mainscreen.tuto_current_step > 0:
			indexevent = "10003"
		
#		elif mainscreen.tuto_current_step > 0 and mainscreen.prev_event_index.has(10001) == false:
#			indexevent = "10001"
			
		else:
			
#			if randi_range(1,100) > mainscreen.shorts_spawn_chance() or SaveNum.current_char == 2:
#
			indexevent = PassiveDic.event_pool.pick_random()
			

		
			while loopbreaker <= 999 and (PassiveDic.norm_items[str(indexevent)]["spawn_week"].has(mainscreen.today_rework_week) == false or PassiveDic.can_spawn_event(mainscreen, int(indexevent)) == false or current_passive_indexes.has(indexevent) == true or mainscreen.prev_event_index.has(int(indexevent)) == true):
				indexevent = PassiveDic.event_pool.pick_random()
				loopbreaker += 1

			if loopbreaker == 1000:
				indexevent = PassiveDic.event_pool.pick_random()
			loopbreaker = 0
			
			while loopbreaker <= 999 and (PassiveDic.can_spawn_event(mainscreen, int(indexevent)) == false or mainscreen.prev_event_index.has(int(indexevent)) == true):
					indexevent = PassiveDic.event_pool.pick_random()
					loopbreaker += 1

			if loopbreaker == 1000:
				indexevent = PassiveDic.event_pool.pick_random()
			loopbreaker = 0
				
				
#			else:
#				#SPAWN SHORT
#				indexevent = "10001"
		
		current_passive_indexes += [indexevent]
			
	
		
	if upgrade_index1 == null:
		upgrade_index1 = UpgradeDic.norm_pool.pick_random()
		
		while loopbreaker <= 999 and (current_upgrade_indexes.has(upgrade_index1) == true):
			upgrade_index1 = UpgradeDic.norm_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			upgrade_index1 = "0"
		loopbreaker = 0
		
		current_upgrade_indexes += [upgrade_index1]
		
	if upgrade_index2 == null:
		upgrade_index2 = UpgradeDic.norm_pool.pick_random()
		
		while loopbreaker <= 999 and (current_upgrade_indexes.has(upgrade_index2) == true):
			upgrade_index2 = UpgradeDic.norm_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			upgrade_index2 = "0"
		loopbreaker = 0
		
		current_upgrade_indexes += [upgrade_index2]
	
	if upgrade_index3 == null:
		upgrade_index3 = UpgradeDic.norm_pool.pick_random()
		
		while loopbreaker <= 999 and (current_upgrade_indexes.has(upgrade_index3) == true):
			upgrade_index3 = UpgradeDic.norm_pool.pick_random()
			loopbreaker += 1
		
		if loopbreaker == 1000:
			upgrade_index3 = "0"
		loopbreaker = 0
		
		current_upgrade_indexes += [upgrade_index3]
		
			
	slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
	slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
	slot_3_texture.texture = ItemDic.norm_items[str(index3)]["thumbnail"]
	
	slot_4_texture.texture = ItemDic.norm_items[str(index4)]["thumbnail"]
	slot_5_texture.texture = ItemDic.norm_items[str(index5)]["thumbnail"]
	slot_6_texture.texture = ItemDic.norm_items[str(index6)]["thumbnail"]
	
	birdmark_check()
	
#	slot_4_texture.texture = ItemDic.norm_items[str(slot4index)]["thumbnail"]
#	slot_5_texture.texture = ItemDic.norm_items[str(slot5index)]["thumbnail"]
#	slot_6_texture.texture = ItemDic.norm_items[str(slot6index)]["thumbnail"]
#
	slot_p_1_texture.texture = PassiveDic.norm_items[str(indexp1)]["thumbnail"]
	slot_p_2_texture.texture = PassiveDic.norm_items[str(indexp2)]["thumbnail"]
	slot_p_3_texture.texture = PassiveDic.norm_items[str(indexp3)]["thumbnail"]	
	
	slot_event_texture.texture = PassiveDic.norm_items[str(indexevent)]["thumbnail"]	
	
	
	slot_1_price.text = "[center]" + str(ItemDic.norm_items[str(index1)]["price"]  * mainscreen.shop_price_mult) + " GOLD"
	slot_2_price.text = "[center]" + str(ItemDic.norm_items[str(index2)]["price"]  * mainscreen.shop_price_mult) + " GOLD"
	slot_3_price.text = "[center]" + str(ItemDic.norm_items[str(index3)]["price"]  * mainscreen.shop_price_mult) + " GOLD"

	upgrade_texture_1.texture = UpgradeDic.norm_ups[str(upgrade_index1)]["thumbnail"]
	upgrade_texture_2.texture = UpgradeDic.norm_ups[str(upgrade_index2)]["thumbnail"]
	upgrade_texture_3.texture = UpgradeDic.norm_ups[str(upgrade_index3)]["thumbnail"]
	
	upgrade_title_1.text = "[right]" + tr(UpgradeDic.norm_ups[str(upgrade_index1)]["name"])
	upgrade_title_2.text = "[right]" + tr(UpgradeDic.norm_ups[str(upgrade_index2)]["name"])
	upgrade_title_3.text = "[right]" + tr(UpgradeDic.norm_ups[str(upgrade_index3)]["name"])

	
	pill_thumbnail_2.texture = PillsDic.norm_items[str(indexpill2)]["thumbnail"]
	pill_price_2.text = tr("[center]xxx TOKENS")
	pill_price_2.text = pill_price_2.text.replace("xxx", str(mainscreen.pill_buy_cost))
	
	pill_thumbnail_1.texture = PillsDic.norm_items[str(indexpill1)]["thumbnail"]

	pill_price_1.text = tr("[center]xxx TOKENS")
	pill_price_1.text = pill_price_1.text.replace("xxx", str(mainscreen.pill_buy_cost))

	
	perk_1_price = mainscreen.perk_buy_cost
	
	if PassiveDic.rare_pool.has(str(indexp1)):
		perk_1_price += 5
	
	elif PassiveDic.legendary_pool.has(str(indexp1)):
		perk_1_price += 10
	
	perk_price_text_1.text = tr("[center]") + str(perk_1_price) + tr(" TOKENS")
	
	
	perk_2_price = mainscreen.perk_buy_cost
	
	if PassiveDic.rare_pool.has(str(indexp2)):
		perk_2_price += 5
	
	elif PassiveDic.legendary_pool.has(str(indexp2)):
		perk_2_price += 10
	
	perk_price_text_2.text = tr("[center]") + str(perk_2_price) + tr(" TOKENS")

	
	#adjust_font_size(pill_price_1, 18, 8, 91)
	#adjust_font_size(pill_price_2, 18, 8, 91)
	adjust_font_size(pill_price_1, 16, 8, 91)
	adjust_font_size(pill_price_2, 16, 8, 91)

	update_card_collection()
	
	if mainscreen.today_rework_day != 1:
		update_pill_collection()
#	var tags: Dictionary  
#
#	tags = mainscreen.full_deck[str(index4)]["tags"]
#
#	if tags.size() > 0:
#
#
#
#		var numb = 0
#
#		for x in tags.size():
#			var index = tags.keys()[numb]
#			var new = tag_icon_0.duplicate()
#			tag_icons_4.add_child(new)
#			new.visible = true
#			new.texture =  UpgradeDic.norm_ups[str(index)]["thumbnail"]
#
#			numb+=1
#
#	tags = mainscreen.full_deck[str(index5)]["tags"]
#	if tags.size() > 0:
#		var numb = 0
#
#		for x in tags.size():
#			var index = tags.keys()[numb]
#			var new = tag_icon_0.duplicate()
#			tag_icons_5.add_child(new)
#			new.visible = true
#			new.texture =  UpgradeDic.norm_ups[str(index)]["thumbnail"]
#
#			numb+=1
#
#	tags = mainscreen.full_deck[str(index6)]["tags"]
#	if tags.size() > 0:
#		var numb = 0
#
#		for x in tags.size():
#			var index = tags.keys()[numb]
#			var new = tag_icon_0.duplicate()
#			tag_icons_6.add_child(new)
#			new.visible = true
#			new.texture =  UpgradeDic.norm_ups[str(index)]["thumbnail"]
#
#			numb+=1
	
	if mainscreen.next_perk_stack > 1:
		#perk_select_title.text = tr("[center]SELECT NEW PERK [shake](x" + str(mainscreen.next_perk_stack) + ")")
		passive_counter_text_1.visible = true
		passive_counter_text_2.visible = true
		passive_counter_text_3.visible = true
		
		passive_counter_text_1.text = "[right]x" + str(mainscreen.next_perk_stack)
		passive_counter_text_2.text = "[right]x" + str(mainscreen.next_perk_stack)
		passive_counter_text_3.text = "[right]x" + str(mainscreen.next_perk_stack)
		
	else:
		passive_counter_text_1.visible = false
		passive_counter_text_2.visible = false
		passive_counter_text_3.visible = false
		
		
	if mainscreen.add_count > 1:
		var nega = tr("[center]CHOOSE xxx NEGATIVE CARDS")
		var posi = tr("[center]CHOOSE xxx POSITIVE CARDS")
		
		nega = nega.replace("xxx", str(mainscreen.add_count))
		posi = posi.replace("xxx", str(mainscreen.add_count))
		
		nega_card_choose_tooltip.text = nega
		posi_card_choose_tooltip.text = posi
		
	if mainscreen.today_rework_day == 1:
		
		chart_title.text = tr("PREMARKET")
		pool_select_title.text = tr("[center]NEW BEGINNINGS")
		pool_desc.text = tr("[center]CHOOSE YOUR NEW CONNECTIONS")
		
		load_card_pool_selection()
		if mainscreen.portrait_id == 7 or (mainscreen.cus_all_pool == true):
			glitch_setup_pool()
		
	elif (mainscreen.today_rework_day - 1)%5 != 0:# or mainscreen.today_rework_day == 1):
		
		_on_new_cards_button_pressed()
		if slot_1_button.visible == true:
			slot_1_button.grab_focus()
			
		if mainscreen.tuto_current_step == 18 or mainscreen.tuto_current_step == 18.1 or mainscreen.tuto_current_step == 18.2:
			#confirm_button.disabled = true
			reroll_shop_button.disabled = true
			reroll_shop_button.modulate = Color(0.5, 0.5, 0.5, 1)
	
				
	
	elif event_already_sel == false:
		
		real_shop.visible = false
		shop_slots.visible = false
		shop_choice.visible = false
#		commands_panel.visible = false
		removal_panel.visible = false
#		upgrade_slot_1.visible = false
#		upgrade_slot_2.visible = false
#		upgrade_slot_3.visible = false
		slot_1.visible = false
		slot_2.visible = false
		slot_3.visible = false
		slot_4.visible = false
		slot_5.visible = false
		slot_6.visible = false
		reroll_shop.visible = false
		confirm_panel.visible = false
		confirm_button.visible = false
	
#		passive_slot_1.visible = false
#		passive_slot_2.visible = false
#		passive_slot_3.visible = false
		passives_panel.visible = false
		
		weekly_event.visible = true
		
		confirm_event_button.grab_focus()
		
		mainscreen.start_day_button.disabled = true
		mainscreen.start_day_button_shine.visible = false
		
		#
		#spin_new_event()
		update_event_collection()
		setup_unique_event()
		
		
		
	

	
#	elif pool_already_sel == false:
#		real_shop.visible = false
#		shop_slots.visible = false
#		shop_choice.visible = false
##		commands_panel.visible = false
#		removal_panel.visible = false
##		upgrade_slot_1.visible = false
##		upgrade_slot_2.visible = false
##		upgrade_slot_3.visible = false
#		slot_1.visible = false
#		slot_2.visible = false
#		slot_3.visible = false
#		slot_4.visible = false
#		slot_5.visible = false
#		slot_6.visible = false
#		reroll_shop.visible = false
#		confirm_panel.visible = false
#		confirm_button.visible = false
#
#		passive_slot_1.visible = false
#		passive_slot_2.visible = false
#		passive_slot_3.visible = false
#		passives_panel.visible = false
#
#		mainscreen.start_day_button.disabled = true
#		mainscreen.start_day_button_shine.visible = false
#
#		load_card_pool_selection()
		
	if mainscreen.is_controller == true:
		chart_title.text = "[img=35]res://Graphics/UI/controllerIcon/x_shop.tres[/img] " + tr(chart_title.text)
	
	
	setup_text_ui()
	setup_tooltip_ui()
	
	GodotLogger.info("SHOP LOADED", self)
	#_on_slot_4_button_pressed()
	
	
	
#		enter_shop_button.disabled = true
#		new_cards_button.disabled = true


func update_card_collection():
		
	if FileAccess.file_exists("user://savegame0.save") == true:
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		
		var global_parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		var seen_checker : Array[int]# = global_parsed_save["seen_cards"].duplicate()
		
		for x in global_parsed_save["seen_cards"]:
			seen_checker += [int(x)]
		
		for x in current_indexes:
			if seen_checker.has(int(x)) == false:
				global_parsed_save["seen_cards"] += [int(x)]
		
		
		var jsonstring = JSON.stringify(global_parsed_save)

		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
	
	
	
func update_pill_collection():
		
	if FileAccess.file_exists("user://savegame0.save") == true:
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		
		var global_parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		var seen_checker : Array[int]# = global_parsed_save["seen_pills"].duplicate()
		
		
		for x in global_parsed_save["seen_pills"]:
			seen_checker += [int(x)]
			
		for x in current_pill_indexes:
			if seen_checker.has(int(x)) == false:
				global_parsed_save["seen_pills"] += [int(x)]
		
		
		var jsonstring = JSON.stringify(global_parsed_save)

		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
	

func update_event_collection():
		
	if FileAccess.file_exists("user://savegame0.save") == true:
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		
		var global_parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		var seen_checker : Array[int]# = global_parsed_save["seen_perks"].duplicate()
		
		for x in global_parsed_save["seen_perks"]:
			seen_checker += [int(x)]
			
		if seen_checker.has(int(indexevent)) == false:
			global_parsed_save["seen_perks"] += [int(indexevent)]
		
		var jsonstring = JSON.stringify(global_parsed_save)


		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
		



func update_perk_collection():
		
	if FileAccess.file_exists("user://savegame0.save") == true:
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		
		var global_parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		var seen_checker : Array[int]# = global_parsed_save["seen_perks"].duplicate()
		
		for x in global_parsed_save["seen_perks"]:
			seen_checker += [int(x)]
			
		if seen_checker.has(int(indexp1)) == false:
			global_parsed_save["seen_perks"] += [int(indexp1)]
		
		if seen_checker.has(int(indexp2)) == false:
			global_parsed_save["seen_perks"] += [int(indexp2)]
			
		if seen_checker.has(int(indexp3)) == false:
			global_parsed_save["seen_perks"] += [int(indexp3)]
		
		
		var jsonstring = JSON.stringify(global_parsed_save)


		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
		

@onready var pool_h_box_container = $Shop/ShopSlots/RemovalPanel/Control/RemovalTitleFrame/PoolHBoxContainer
@onready var current_pool_tooltip = $Shop/ShopSlots/RemovalPanel/Control/RemovalTitleFrame/PoolHBoxContainer/PoolIcon0/CurrentPoolTooltip
@onready var current_pool_tooltip_descbox = $Shop/ShopSlots/RemovalPanel/Control/RemovalTitleFrame/PoolHBoxContainer/PoolIcon0/CurrentPoolTooltip/TooltipTitleHolder/CurrentPoolTooltipDescbox
@onready var current_pool_tooltip_desc = $Shop/ShopSlots/RemovalPanel/Control/RemovalTitleFrame/PoolHBoxContainer/PoolIcon0/CurrentPoolTooltip/CurrentPoolTooltipDesc
@onready var pool_icon_0 = $Shop/ShopSlots/RemovalPanel/Control/RemovalTitleFrame/PoolHBoxContainer/PoolIcon0
@onready var pool_frame_holder = $Shop/ShopSlots/RemovalPanel/Control/RemovalTitleFrame/PoolFrameHolder
@onready var pool_frame = $Shop/ShopSlots/RemovalPanel/Control/RemovalTitleFrame/PoolFrameHolder/PoolFrame


@onready var perk_price_text_1 = $Shop/RealShop/RealShopUI/ShopPerks/Control/PerkPriceC1/PerkPriceText1
@onready var perk_price_text_2 = $Shop/RealShop/RealShopUI/ShopPerks/Control/PerkPriceC2/PerkPriceText2

@onready var chart_title = $Shop/UI/ChartTitle
@onready var pool_select_title = $Shop/SelectCardPool/EventTitle/RemovalTitleFrame/PoolSelectTitle
@onready var pool_desc = $Shop/SelectCardPool/Control/RemovalTitleFrame/PoolDesc

@onready var perk_select_title = $Shop/ShopSlots/PassivesPanel/PriceVarFrame/Control/PriceVarFrame/PerkSelectTitle


@onready var passive_counter_text_1 = $Shop/ShopSlots/PassiveSlot1/PassiveCounterText1
@onready var passive_counter_text_2 = $Shop/ShopSlots/PassiveSlot2/PassiveCounterText2
@onready var passive_counter_text_3 = $Shop/ShopSlots/PassiveSlot3/PassiveCounterText3


func setup_card_pool_display():
	for x in mainscreen.id_pool.size():
		#pool_icon_0.texture = ItemDic.type_data[str(mainscreen.id_pool[x])]["thumbnail"]
		#pool_icon_0.add_theme_stylebox_override()
		
		var new : poolicon = pool_icon_0.duplicate()
		pool_icon_0.add_sibling(new)
		
		new.myid = mainscreen.id_pool[x]
		
		new.mainscreen = self.mainscreen
		new.setup_self()
		
		new.visible = true
	
	pool_h_box_container.size.x = 0
	
	#var space = ((pool_h_box_container.get_child_count() - 1) * 32) + ((pool_h_box_container.get_child_count() - 2) * 10)
	
	pool_h_box_container.position.x = 779 - (pool_h_box_container.size.x + 18)
		
	pool_frame_holder.position.x = pool_h_box_container.position.x - 10
	pool_frame.size.x = pool_h_box_container.size.x + 20
	
	pool_frame_holder.visible = true


@onready var nega_card_choose_tooltip = $Shop/ShopSlots/RemovalPanel/NegaCardPanel/RemovalFrame/NegaCardChooseTooltip
@onready var posi_card_choose_tooltip = $Shop/ShopSlots/RemovalPanel/PosiCardPanel/PosiCardChooseTooltip


@onready var event_roll_audio = $EventRollAudio
@onready var event_fin_audio = $EventFinAudio
@onready var slot_event_flash = $Shop/WeeklyEvent/NewEventSlot/EventTextureSlot/SlotEventFlash


@onready var perk_unique_desc = $Shop/WeeklyEvent/EventBody/TextureRect/PerkUniqueDesc
@onready var perk_frame_desc = $Shop/WeeklyEvent/EventBody/TextureRect/PerkFrameDesc
@onready var event_frame_title = $Shop/WeeklyEvent/EventTitle/RemovalTitleFrame/EventFrameTitle



func setup_unique_event():
	
	update_event_collection()
	
	
#	pass
#	#IF EVENT = SHORT SELL
#	if int(indexevent) == 10001:
#		perk_frame_desc.visible = false
#		perk_unique_desc.visible = true
#		event_frame_title.text = "[center][shake]SPECIAL[/shake] WEEKLY EVENT"
#
#	else:
#		perk_frame_desc.visible = true
#		perk_unique_desc.visible = false
#		event_frame_title.text = "[center]NEW WEEKLY EVENT"
#
	perk_frame_desc.visible = true
	perk_unique_desc.visible = false
	event_frame_title.text = "[center]NEW WEEKLY EVENT"
		

func spin_new_event():
	#THIS IS FOR EVENT SPINNING ANIMATION
	
	slot_event_button.disabled = true
	
	var spin_time = 0.025
	
	var newid = PassiveDic.event_pool.pick_random()
	slot_event_roll_texture_1.texture = PassiveDic.norm_items[str(newid)]["thumbnail"]
	
	var newid2 = PassiveDic.event_pool.pick_random()
	
	while newid == newid2:
		newid2 = PassiveDic.event_pool.pick_random()
		
	slot_event_roll_texture_2.texture = PassiveDic.norm_items[str(newid2)]["thumbnail"]
	
	for x in 10:
		
		event_roll_audio.play()
		
		
		slot_event_roll_texture_1.position = Vector2.ZERO
		slot_event_roll_texture_2.position.x = slot_event_roll_texture_1.position.x
		slot_event_roll_texture_2.position.y = slot_event_roll_texture_1.position.y - 76
		
		var tween = self.create_tween()
		tween.tween_property(slot_event_roll_texture_1, "position:y", 76, spin_time)
		
		var tween2 = self.create_tween()
		tween2.tween_property(slot_event_roll_texture_2, "position:y", 0, spin_time)
		
		await get_tree().create_timer(spin_time).timeout
	
		event_roll_audio.play()
	
		await tween.finished
		newid = PassiveDic.event_pool.pick_random()
		slot_event_roll_texture_1.texture = PassiveDic.norm_items[str(newid)]["thumbnail"]
		
		slot_event_roll_texture_2.position = Vector2.ZERO
		slot_event_roll_texture_1.position.y = slot_event_roll_texture_2.position.y - 76
		
		var tween3 = self.create_tween()
		tween3.tween_property(slot_event_roll_texture_2, "position:y", 76, spin_time)
		
		var tween4 = self.create_tween()
		tween4.tween_property(slot_event_roll_texture_1, "position:y", 0, spin_time)
		
		await get_tree().create_timer(spin_time).timeout
	
		event_roll_audio.play()
		
		await tween3.finished
		
		newid2 = PassiveDic.event_pool.pick_random()
		
		while newid == newid2:
			newid2 = PassiveDic.event_pool.pick_random()
		
		slot_event_roll_texture_2.texture = PassiveDic.norm_items[str(newid2)]["thumbnail"]
		
		#await tween.finished
		
		spin_time *= 1.2
		
	#ROLL BACK TO FINAL 'SLOT_EVENT_TEXTURE' WITH ACTUAL EVENT
	
	spin_time *= 2
	
	slot_event_roll_texture_1.position = Vector2.ZERO
	slot_event_roll_texture_2.position.y = slot_event_roll_texture_1.position.y - 76
	slot_event_texture.global_position = slot_event_roll_texture_2.global_position
	slot_event_texture.position.y = slot_event_roll_texture_2.position.y - 76
	
	var tween = self.create_tween()
	tween.tween_property(slot_event_roll_texture_1, "position:y", 76*2, spin_time*2)
	
	var tween2 = self.create_tween()
	tween2.tween_property(slot_event_roll_texture_2, "position:y", 76, spin_time*2)
	
	var tween3 = self.create_tween()
	tween3.tween_property(slot_event_texture, "position:y", 0, spin_time*2)
	
	await get_tree().create_timer(spin_time).timeout
	
	
	event_roll_audio.play()
	
	await tween.finished
	
	await get_tree().create_timer(0.2).timeout
	
	event_fin_audio.play()
	
	for x in 3:
		slot_event_flash.visible = true
		await get_tree().create_timer(0.1).timeout
		slot_event_flash.visible = false
		await get_tree().create_timer(0.1).timeout
		
	
	#slot_event_roll_texture_2.position = Vector2.ZERO
	#slot_event_roll_texture_1.position.x = slot_event_roll_texture_2.position.x + 76
		
		
	slot_event_button.disabled = false

var event_already_sel = false
var pool_already_sel = false

@onready var shop_slots = $Shop/ShopSlots
@onready var shop_choice = $Shop/ShopChoice

		
@onready var passives_panel = $Shop/ShopSlots/PassivesPanel

@onready var commands_panel = $Shop/ShopSlots/CommandsPanel
@onready var removal_panel = $Shop/ShopSlots/RemovalPanel
@onready var slot_1 = $Shop/ShopSlots/Slot1
@onready var slot_2 = $Shop/ShopSlots/Slot2
@onready var slot_3 = $Shop/ShopSlots/Slot3
@onready var slot_4 = $Shop/ShopSlots/Slot4
@onready var slot_5 = $Shop/ShopSlots/Slot5
@onready var slot_6 = $Shop/ShopSlots/Slot6
#
#@onready var passive_slot_1 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot1
#@onready var passive_slot_2 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot2
#@onready var passive_slot_3 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot3

@onready var passive_slot_1 = $Shop/ShopSlots/PassiveSlot1
@onready var passive_slot_2 = $Shop/ShopSlots/PassiveSlot2
@onready var passive_slot_3 = $Shop/ShopSlots/PassiveSlot3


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
	click_sfx.play()
	
	if slot_1_texture.modulate != Color(1, 1, 1, 1):
		nega_add_target += [str(index1)]
		
		while nega_add_target.size() > mainscreen.add_count:
			nega_add_target.remove_at(0)
		
		if nega_add_target.has(str(index1)):
			slot_1_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_1_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
		if nega_add_target.has(str(index2)):
			slot_2_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
			
		if nega_add_target.has(str(index3)):
			slot_3_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	else:
		nega_add_target.erase(str(index1))
		slot_1_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	
	confirm_enabler()
		
#	slot_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
#	slot_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	
	
#	buy_sfx.play()
#	var random_new_key = str(randi_range(1,100000))
#
#	while mainscreen.full_deck.has(random_new_key) == true:
#		random_new_key = str(randi_range(1,100000))
#
#
#	mainscreen.full_deck[random_new_key] = {
#		"index": int(index1),
#		"stack": 0,
#		"tags": {}
#	}
#
#
#	slot_1_button.disabled = true
#	slot_2_button.disabled = true
#	slot_3_button.disabled = true
#	mainscreen.save()
#
#
func _on_slot_2_button_pressed():
	click_sfx.play()
	
	if slot_2_texture.modulate != Color(1, 1, 1, 1):
		nega_add_target += [str(index2)]
		
		while nega_add_target.size() > mainscreen.add_count:
			nega_add_target.remove_at(0)
		
		if nega_add_target.has(str(index1)):
			slot_1_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_1_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
		if nega_add_target.has(str(index2)):
			slot_2_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
			
		if nega_add_target.has(str(index3)):
			slot_3_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	else:
		nega_add_target.erase(str(index2))
		slot_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	confirm_enabler()
#	buy_sfx.play()
#	var random_new_key = str(randi_range(1,100000))
#
#	while mainscreen.full_deck.has(random_new_key) == true:
#		random_new_key = str(randi_range(1,100000))
#
#
#	mainscreen.full_deck[random_new_key] = {
#		"index": int(index2),
#		"stack": 0,
#		"tags": {}
#	}
#
#
#	slot_1_button.disabled = true
#	slot_2_button.disabled = true
#	slot_3_button.disabled = true
#	mainscreen.save()
#
func _on_slot_3_button_pressed():
	click_sfx.play()
	
	if slot_3_texture.modulate != Color(1, 1, 1, 1):
		
		nega_add_target += [str(index3)]
		
		while nega_add_target.size() > mainscreen.add_count:
			nega_add_target.remove_at(0)
		
		if nega_add_target.has(str(index1)):
			slot_1_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_1_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
		if nega_add_target.has(str(index2)):
			slot_2_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
			
		if nega_add_target.has(str(index3)):
			slot_3_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	else:
		nega_add_target.erase(str(index3))
		slot_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
	confirm_enabler()
#	buy_sfx.play()
#	var random_new_key = str(randi_range(1,100000))
#
#	while mainscreen.full_deck.has(random_new_key) == true:
#		random_new_key = str(randi_range(1,100000))
#
#
#	mainscreen.full_deck[random_new_key] = {
#		"index": int(index3),
#		"stack": 0,
#		"tags": {}
#	}
#
#
#	slot_1_button.disabled = true
#	slot_2_button.disabled = true
#	slot_3_button.disabled = true
#	mainscreen.save()



@onready var click_sfx = $click_sfx


func _on_slot_4_button_pressed():
	click_sfx.play()
	
	if slot_4_texture.modulate != Color(1, 1, 1, 1):
		posi_add_target += [str(index4)]
		
		while posi_add_target.size() > mainscreen.add_count:
			posi_add_target.remove_at(0)
		
		if posi_add_target.has(str(index4)):
			slot_4_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_4_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
		if posi_add_target.has(str(index5)):
			slot_5_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_5_texture.modulate = Color(0.5, 0.5, 0.5, 1)
			
		if posi_add_target.has(str(index6)):
			slot_6_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_6_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	else:
		posi_add_target.erase(str(index4))
		slot_4_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
		
	confirm_enabler()	
		
#	posi_add_target = str(index4)
#
#	slot_4_texture.modulate = Color(1, 1, 1, 1)
#	slot_5_texture.modulate = Color(0.5, 0.5, 0.5, 1)
#	slot_6_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
#	mainscreen.full_deck.erase(index4)
#
#
#	slot_4_button.disabled = true
#	slot_4_texture.modulate = Color.hex(0xffffff7f)
#
#	slot_5_button.disabled = true
#	slot_5_texture.modulate = Color.hex(0xffffff7f)
#
#	slot_6_button.disabled = true
#	slot_6_texture.modulate = Color.hex(0xffffff7f)
#	mainscreen.save()

func _on_slot_5_button_pressed():
	click_sfx.play()
	if slot_5_texture.modulate != Color(1, 1, 1, 1):
		posi_add_target += [str(index5)]
		
		while posi_add_target.size() > mainscreen.add_count:
			posi_add_target.remove_at(0)
		
		if posi_add_target.has(str(index4)):
			slot_4_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_4_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
		if posi_add_target.has(str(index5)):
			slot_5_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_5_texture.modulate = Color(0.5, 0.5, 0.5, 1)
			
		if posi_add_target.has(str(index6)):
			slot_6_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_6_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	else:
		posi_add_target.erase(str(index5))
		slot_5_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
	confirm_enabler()
#	mainscreen.full_deck.erase(index5)
#
#	slot_4_button.disabled = true
#	slot_5_button.disabled = true
#	slot_6_button.disabled = true
#	slot_4_texture.modulate = Color.hex(0xffffff7f)
#	slot_5_texture.modulate = Color.hex(0xffffff7f)
#	slot_6_texture.modulate = Color.hex(0xffffff7f)
#	mainscreen.save()
	
func _on_slot_6_button_pressed():
	click_sfx.play()
	if slot_6_texture.modulate != Color(1, 1, 1, 1):
		posi_add_target += [str(index6)]
		
		while posi_add_target.size() > mainscreen.add_count:
			posi_add_target.remove_at(0)
		
		if posi_add_target.has(str(index4)):
			slot_4_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_4_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
		if posi_add_target.has(str(index5)):
			slot_5_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_5_texture.modulate = Color(0.5, 0.5, 0.5, 1)
			
		if posi_add_target.has(str(index6)):
			slot_6_texture.modulate = Color(1, 1, 1, 1)
		else:
			slot_6_texture.modulate = Color(0.5, 0.5, 0.5, 1)
			
	
	else:
		posi_add_target.erase(str(index6))
		slot_6_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
	confirm_enabler()
#	mainscreen.full_deck.erase(index6)
#
#	slot_4_button.disabled = true
#	slot_5_button.disabled = true
#	slot_6_button.disabled = true
#	slot_4_texture.modulate = Color.hex(0xffffff7f)
#	slot_5_texture.modulate = Color.hex(0xffffff7f)
#	slot_6_texture.modulate = Color.hex(0xffffff7f)
#	mainscreen.save()



func _on_slot_p_1_button_pressed():
	click_sfx.play()
	
	slot_p_1_texture.modulate = Color(1, 1, 1, 1)
	slot_p_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	slot_p_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	passive_add_target = str(indexp1)
	
#	if mainscreen.tokens >= perk_1_price:
#		mainscreen.tokens -= perk_1_price
#		buy_sfx.play()
#
#		mainscreen.add_new_passive_button(indexp1)
#
#		slot_p_1_button.disabled = true
#
#	else:
#		nobuy_sfx.play()
	
#	click_sfx.play()
#
#	slot_p_1_texture.modulate = Color(1, 1, 1, 1)
#	slot_p_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
#	slot_p_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
#
#	passive_add_target = str(indexp1)
		
func _on_slot_p_2_button_pressed():
	click_sfx.play()
	
	slot_p_1_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	slot_p_2_texture.modulate = Color(1, 1, 1, 1)
	slot_p_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	passive_add_target = str(indexp2)
	
#	if mainscreen.tokens >= perk_2_price:
#		mainscreen.tokens -= perk_2_price
#
#		buy_sfx.play()
#
#		mainscreen.add_new_passive_button(indexp2)
#
#		slot_p_2_button.disabled = true
#
#	else:
#		nobuy_sfx.play()
#	click_sfx.play()
#
#	slot_p_1_texture.modulate = Color(0.5, 0.5, 0.5, 1)
#	slot_p_2_texture.modulate = Color(1, 1, 1, 1)
#	slot_p_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
#
#	passive_add_target = str(indexp2)
	
func _on_slot_p_3_button_pressed():
	
	click_sfx.play()
	
	slot_p_1_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	slot_p_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	slot_p_3_texture.modulate = Color(1, 1, 1, 1)
	
	passive_add_target = str(indexp3)
		
		

@onready var confirm_passive_shine = $Shop/ShopSlots/PassivesPanel/ConfirmPassiveButton/ConfirmPassiveShine

var passive_add_target: String = "":
	set(value):
		passive_add_target = value
		
		if passive_add_target != "":
			confirm_passive_button.modulate = Color(1, 1, 1, 1)
			confirm_passive_shine.visible = true
			confirm_passive_button.disabled = false
			#mainscreen.start_day_button.disabled = false
		else:
			confirm_passive_button.modulate = Color(0.5, 0.5, 0.5, 1)
			confirm_passive_shine.visible = false
			confirm_passive_button.disabled = true
			#mainscreen.start_day_button.disabled = true


func _on_skip_passive_button_pressed():
	
	mainscreen.tokens += refund_token
	
	click_sfx.play()
	
	
	real_shop.visible = true
	
	shop_slots.visible = false
#	passive_slot_1.visible = false
#	passive_slot_2.visible = false
#	passive_slot_3.visible = false
	passives_panel.visible = false
	
#	buy_perk_button.disabled = true
#	buy_perk_button.modulate = Color(0.5, 0.5, 0.5, 1)
#
	mainscreen.start_day_button.disabled = false
	#mainscreen.start_day_button_shine.visible = true
	if mainscreen.enable_flash == true:
		mainscreen.ap.play("shop_trigger_off")
	else:
		mainscreen.ap.play("shop_trigger_off_noflash")
	
	
	slot_p_1_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	slot_p_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	slot_p_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	confirm_passive_button.modulate = Color(0.5, 0.5, 0.5, 1)
	confirm_passive_shine.visible = false
	confirm_passive_button.disabled = true
	reroll_perks()
	
	mainscreen.save()
	
	
	
func _on_confirm_passive_button_pressed():
	buy_sfx.play()
	mainscreen.perk_selected.emit()
	
	var add_amount = mainscreen.next_perk_stack
	
	mainscreen.next_perk_stack = mainscreen.base_perk_stack
	
	for x in add_amount:
		mainscreen.add_new_passive_button(passive_add_target)
		
	
	
	real_shop.visible = true
	
	shop_slots.visible = false
#	passive_slot_1.visible = false
#	passive_slot_2.visible = false
#	passive_slot_3.visible = false
	passives_panel.visible = false
	
#	buy_perk_button.disabled = true
#	buy_perk_button.modulate = Color(0.5, 0.5, 0.5, 1)
#
	mainscreen.start_day_button.disabled = false
	#mainscreen.start_day_button_shine.visible = true
	if mainscreen.enable_flash == true:
		mainscreen.ap.play("shop_trigger_off")
	else:
		mainscreen.ap.play("shop_trigger_off_noflash")
	
	
	slot_p_1_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	slot_p_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	slot_p_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
	
	passive_add_target = str(indexp1)
	
	confirm_passive_button.modulate = Color(0.5, 0.5, 0.5, 1)
	confirm_passive_shine.visible = false
	confirm_passive_button.disabled = true
	
	
	
	reroll_perks()
	
	
	
	
	
	mainscreen.save()

#	if mainscreen.tuto_current_step == 23:
#		#mainscreen.start_day_button.visible = true
#		mainscreen.start_button_contro.visible = true
#		mainscreen.tutorial.set_arrow_pos(Vector2(1103,480))



@onready var confirm_passive_button = $Shop/ShopSlots/PassivesPanel/ConfirmPassiveButton


@onready var upgrade_button_1 = $Shop/ShopSlots/UpgradeSlot1/UpgradeButton1
@onready var upgrade_button_2 = $Shop/ShopSlots/UpgradeSlot2/UpgradeButton2
@onready var upgrade_button_3 = $Shop/ShopSlots/UpgradeSlot3/UpgradeButton3



var already_upgraded = false:
	set(value):
		already_upgraded = value
		if already_upgraded == true:
			upgrade_button_1.disabled = true
			upgrade_button_2.disabled = true
			upgrade_button_3.disabled = true
			upgrade_button_1.modulate = Color(0.2,0.2,0.2,1)
			upgrade_button_2.modulate = Color(0.2,0.2,0.2,1)
			upgrade_button_3.modulate = Color(0.2,0.2,0.2,1)
		else:
			upgrade_button_1.disabled = false
			upgrade_button_2.disabled = false
			upgrade_button_3.disabled = false
			upgrade_button_1.modulate = Color(1,1,1,1)
			upgrade_button_2.modulate = Color(1,1,1,1)
			upgrade_button_3.modulate = Color(1,1,1,1)

func _on_upgrade_button_1_pressed():
	var maxupgrades_for_target = mainscreen.upgrade_per_card
	
	
	var index = mainscreen.full_deck[str(upgrade_target)]["index"]
	var id = ItemDic.norm_items[str(index)]["id"].duplicate()
	if id == 0:
		maxupgrades_for_target += mainscreen.upgrade_bonus_0
	if id == 1:
		maxupgrades_for_target += mainscreen.upgrade_bonus_1
	if id == 2:
		maxupgrades_for_target += mainscreen.upgrade_bonus_2
	if id == 3:
		maxupgrades_for_target += mainscreen.upgrade_bonus_3
	if id == 4:
		maxupgrades_for_target += mainscreen.upgrade_bonus_4
	if id == 5:
		maxupgrades_for_target += mainscreen.upgrade_bonus_5
	if id == 6:
		maxupgrades_for_target += mainscreen.upgrade_bonus_6
	if id == 7:
		maxupgrades_for_target += mainscreen.upgrade_bonus_7
	if id == 8:
		maxupgrades_for_target += mainscreen.upgrade_bonus_8
	if id == 9:
		maxupgrades_for_target += mainscreen.upgrade_bonus_9
	if id == 10:
		maxupgrades_for_target += mainscreen.upgrade_bonus_10
		
	
	if mainscreen.full_deck[str(upgrade_target)]["tags"].keys().size() < maxupgrades_for_target or mainscreen.full_deck[str(upgrade_target)]["tags"].keys().has(str(upgrade_index1)) == true:
		var c = Callable(UpgradeDic, "upgrade_" + str(upgrade_index1))

		c.call(mainscreen, str(upgrade_target), self)
		
	else:
		nobuy_sfx.play()
		mainscreen.token_text.shake_hori()

func _on_upgrade_button_2_pressed():
	var maxupgrades_for_target = mainscreen.upgrade_per_card
	
	var index = mainscreen.full_deck[str(upgrade_target)]["index"]
	var id = ItemDic.norm_items[str(index)]["id"].duplicate()
	if id == 0:
		maxupgrades_for_target += mainscreen.upgrade_bonus_0
	if id == 1:
		maxupgrades_for_target += mainscreen.upgrade_bonus_1
	if id == 2:
		maxupgrades_for_target += mainscreen.upgrade_bonus_2
	if id == 3:
		maxupgrades_for_target += mainscreen.upgrade_bonus_3
	if id == 4:
		maxupgrades_for_target += mainscreen.upgrade_bonus_4
	if id == 5:
		maxupgrades_for_target += mainscreen.upgrade_bonus_5
	if id == 6:
		maxupgrades_for_target += mainscreen.upgrade_bonus_6
	if id == 7:
		maxupgrades_for_target += mainscreen.upgrade_bonus_7
	if id == 8:
		maxupgrades_for_target += mainscreen.upgrade_bonus_8
	if id == 9:
		maxupgrades_for_target += mainscreen.upgrade_bonus_9
	if id == 10:
		maxupgrades_for_target += mainscreen.upgrade_bonus_10
	
	if mainscreen.full_deck[str(upgrade_target)]["tags"].keys().size() < maxupgrades_for_target or mainscreen.full_deck[str(upgrade_target)]["tags"].keys().has(str(upgrade_index2)) == true:
		var c = Callable(UpgradeDic, "upgrade_" + str(upgrade_index2))

		c.call(mainscreen, str(upgrade_target), self)
		
	else:
		nobuy_sfx.play()
		mainscreen.token_text.shake_hori()

func _on_upgrade_button_3_pressed():
	var maxupgrades_for_target = mainscreen.upgrade_per_card
	
	var index = mainscreen.full_deck[str(upgrade_target)]["index"]
	var id = ItemDic.norm_items[str(index)]["id"].duplicate()
	if id == 0:
		maxupgrades_for_target += mainscreen.upgrade_bonus_0
	if id == 1:
		maxupgrades_for_target += mainscreen.upgrade_bonus_1
	if id == 2:
		maxupgrades_for_target += mainscreen.upgrade_bonus_2
	if id == 3:
		maxupgrades_for_target += mainscreen.upgrade_bonus_3
	if id == 4:
		maxupgrades_for_target += mainscreen.upgrade_bonus_4
	if id == 5:
		maxupgrades_for_target += mainscreen.upgrade_bonus_5
	if id == 6:
		maxupgrades_for_target += mainscreen.upgrade_bonus_6
	if id == 7:
		maxupgrades_for_target += mainscreen.upgrade_bonus_7
	if id == 8:
		maxupgrades_for_target += mainscreen.upgrade_bonus_8
	if id == 9:
		maxupgrades_for_target += mainscreen.upgrade_bonus_9
	if id == 10:
		maxupgrades_for_target += mainscreen.upgrade_bonus_10
		
	
	if mainscreen.full_deck[str(upgrade_target)]["tags"].keys().size() < maxupgrades_for_target or mainscreen.full_deck[str(upgrade_target)]["tags"].keys().has(str(upgrade_index3)) == true:
		var c = Callable(UpgradeDic, "upgrade_" + str(upgrade_index3))

		c.call(mainscreen, str(upgrade_target), self)
		
	else:
		nobuy_sfx.play()
		mainscreen.token_text.shake_hori()
				

@onready var pill_1_tooltip_holder = $Shop/RealShop/RealShopUI/ShopCardUpgrade/Pill1TooltipHolder
@onready var highlight_pill_1_button = $Shop/RealShop/RealShopUI/ShopCardUpgrade/HighlightPill1Button
@onready var pill_2_tooltip_holder = $Shop/RealShop/RealShopUI/ShopCardUpgrade/Pill2TooltipHolder
@onready var highlight_pill_2_button = $Shop/RealShop/RealShopUI/ShopCardUpgrade/HighlightPill2Button


func _on_pill_button_pressed():

	if mainscreen.tokens >= mainscreen.pill_buy_cost:
		
		
		if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
			if mainscreen.tokens <= mainscreen.pill_buy_cost + 5 and highlight_pill_1_button.visible == false and mainscreen.confirm_action == true:
				var x = load("res://UIScripts/basic_tooltip.tscn")
				var xx : basic_tooltip = x.instantiate()
				xx.mainscreen = mainscreen
				pill_1_tooltip_holder.add_child(xx)
				var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO BUY?[/color]\n\n(THIS WILL LEAVE YOU WITH LOW AMOUNT OF TOKENS!)")
				var pos = Vector2(pill_1_tooltip_holder.global_position.x, pill_1_tooltip_holder.global_position.y)
				xx.setup_tooltip(desc, pos)
				highlight_pill_1_button.visible = true
				
				click_sfx.play()
			
			
			
			else:
			
				if pill_1_tooltip_holder.get_child_count() > 0:
					for x in pill_1_tooltip_holder.get_child_count():
						pill_1_tooltip_holder.get_child(x).queue_free()
				
				highlight_pill_1_button.visible = false
				
				buy_sfx.play()
				mainscreen.add_new_pill(int(indexpill1))
				mainscreen.tokens -= mainscreen.pill_buy_cost
				pill_button_1.disabled = true	
			
				
		else:
			nobuy_sfx.play()
			#mainscreen.token_text.shake_hori()
	else:
		nobuy_sfx.play()
		mainscreen.token_text.shake_hori()



func _on_pill_button_2_pressed():
	if mainscreen.tokens >= mainscreen.pill_buy_cost:
		
		
		if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
			
			if mainscreen.tokens <= mainscreen.pill_buy_cost + 5 and highlight_pill_2_button.visible == false and mainscreen.confirm_action == true:
				var x = load("res://UIScripts/basic_tooltip.tscn")
				var xx : basic_tooltip = x.instantiate()
				xx.mainscreen = mainscreen
				pill_2_tooltip_holder.add_child(xx)
				var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO BUY?[/color]\n\n(THIS WILL LEAVE YOU WITH LOW AMOUNT OF TOKENS!)")
				var pos = Vector2(pill_2_tooltip_holder.global_position.x, pill_2_tooltip_holder.global_position.y)
				xx.setup_tooltip(desc, pos)
				highlight_pill_2_button.visible = true
				
				click_sfx.play()
			
			
			
			else:
			
				if pill_2_tooltip_holder.get_child_count() > 0:
					for x in pill_2_tooltip_holder.get_child_count():
						pill_2_tooltip_holder.get_child(x).queue_free()
				
				highlight_pill_2_button.visible = false
					
					
				buy_sfx.play()
				mainscreen.add_new_pill(int(indexpill2))
				mainscreen.tokens -= mainscreen.pill_buy_cost
				pill_button_2.disabled = true	
			
				
		else:
			nobuy_sfx.play()
			#mainscreen.token_text.shake_hori()
	else:
		nobuy_sfx.play()
		mainscreen.token_text.shake_hori()


		
func _on_perk_button_pressed():
	buy_sfx.play()
	mainscreen.add_new_perk(index6)
	perk_button.disabled = true
	perk_desc_text.text = tr("[center]PERK SELECTED")
	perk_lock.visible = true
	mainscreen.next_perk_cd = mainscreen.perk_cd

func _on_next_button_pressed():
	self.queue_free()



@onready var skill_reroll_audio = $skillRerollAudio

func _on_reroll_shop_pressed(free = false, allrare = false):
	
	if mainscreen.tokens >= reroll_cost or free == true:
#		already_upgraded = false
#		slot_1_button.disabled = false
#		slot_2_button.disabled = false
#		slot_3_button.disabled = false
		
		slot_1_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		slot_2_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		slot_3_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		slot_4_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		slot_5_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		slot_6_texture.modulate = Color(0.5, 0.5, 0.5, 1)
		
		posi_add_target.clear()
		nega_add_target.clear()
		
		confirm_enabler()
		
		#mainscreen.remaining_rare_reroll -= 1 
		if mainscreen.remaining_rare_reroll > 0:
			rare_reroll_tag.text = tr("[center]RARE UPGRADES IN ") + str(mainscreen.remaining_rare_reroll) + tr(" REROLLS")
			if free == false:
				mainscreen.shop_rerolled.emit()
				mainscreen.tokens -= reroll_cost
				reroll_cost += 1
			current_indexes.clear()
			current_upgrade_indexes.clear()
			
			var loopbreaker = 0
			
			if mainscreen.rare_shop_chance < randi_range(1,100) and allrare == false:
				index1 = ItemDic.norm_nega_pool.pick_random()
				
				while loopbreaker <= 999 and ((current_indexes.has(index1) == true)):
					index1 = ItemDic.norm_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index1 == null:
					index1 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index1]
			elif randi_range(1,6) != 1 and allrare == false:
				index1 = ItemDic.rare_nega_pool.pick_random()
				
				while loopbreaker <= 999 and ((current_indexes.has(index1) == true)):
					index1 = ItemDic.rare_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index1 == null:
					loopbreaker = 0
					index1 = ItemDic.norm_nega_pool.pick_random()
					
					while loopbreaker <= 999 and ((current_indexes.has(index1) == true)):
						index1 = ItemDic.norm_nega_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index1 == null:
						index1 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index1]
			else:
				index1 = ItemDic.legend_nega_pool.pick_random()
				
				while loopbreaker <= 999 and ((current_indexes.has(index1) == true)):
					index1 = ItemDic.legend_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index1 == null:
					loopbreaker = 0
					index1 = ItemDic.norm_nega_pool.pick_random()
					
					while loopbreaker <= 999 and ((current_indexes.has(index1) == true)):
						index1 = ItemDic.norm_nega_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index1 == null:
						index1 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index1]
				
			if mainscreen.rare_shop_chance < randi_range(1,100) and allrare == false:
				index2 = ItemDic.norm_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index2) == true):
					index2 = ItemDic.norm_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index2 == null:
					index2 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index2]
			elif randi_range(1,6) != 1 and allrare == false:
				index2 = ItemDic.rare_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index2) == true):
					index2 = ItemDic.rare_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index2 == null:
					loopbreaker = 0
					index2 = ItemDic.norm_nega_pool.pick_random()
					
					while loopbreaker <= 999 and (current_indexes.has(index2) == true):
						index2 = ItemDic.norm_nega_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index2 == null:
						index2 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index2]
			else:
				index2 = ItemDic.legend_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index2) == true):
					index2 = ItemDic.legend_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index2 == null:
					loopbreaker = 0
					index2 = ItemDic.norm_nega_pool.pick_random()
					
					while loopbreaker <= 999 and (current_indexes.has(index2) == true):
						index2 = ItemDic.norm_nega_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index2 == null:
						index2 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index2]
			
			
			if mainscreen.rare_shop_chance < randi_range(1,100) and allrare == false and allrare == false:
				index3 = ItemDic.norm_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index3) == true):
					index3 = ItemDic.norm_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index3 == null:
					index3 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index3]
			elif randi_range(1,6) != 1 and allrare == false:
				index3 = ItemDic.rare_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index3) == true):
					index3 = ItemDic.rare_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index3 == null:
					loopbreaker = 0
					index3 = ItemDic.norm_nega_pool.pick_random()
				
					while loopbreaker <= 999 and (current_indexes.has(index3) == true):
						index3 = ItemDic.norm_nega_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index3 == null:
						index3 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index3]
			else:
				index3 = ItemDic.legend_nega_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index3) == true):
					index3 = ItemDic.legend_nega_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index3 == null:
					loopbreaker = 0
					index3 = ItemDic.norm_nega_pool.pick_random()
				
					while loopbreaker <= 999 and (current_indexes.has(index3) == true):
						index3 = ItemDic.norm_nega_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index3 == null:
						index3 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index3]
			
			
			if mainscreen.rare_shop_chance < randi_range(1,100) and allrare == false:
				index4 = ItemDic.norm_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index4) == true):
					index4 = ItemDic.norm_posi_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index4 == null:
					index4 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index4]
			elif randi_range(1,6) != 1 and allrare == false:
				index4 = ItemDic.rare_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index4) == true):
					index4 = ItemDic.rare_posi_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index4 == null:
					
					loopbreaker = 0
					index4 = ItemDic.norm_posi_pool.pick_random()
				
					while loopbreaker <= 999 and (current_indexes.has(index4) == true):
						index4 = ItemDic.norm_posi_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index4 == null:
						index4 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index4]
			else:
				index4 = ItemDic.legend_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index4) == true):
					index4 = ItemDic.legend_posi_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index4 == null:
					loopbreaker = 0
					index4 = ItemDic.norm_posi_pool.pick_random()
				
					while loopbreaker <= 999 and (current_indexes.has(index4) == true):
						index4 = ItemDic.norm_posi_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index4 == null:
						index4 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index4]
			
			
			if mainscreen.rare_shop_chance < randi_range(1,100) and allrare == false:
				index5 = ItemDic.norm_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index5) == true):
					index5 = ItemDic.norm_posi_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index5 == null:
					index5 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index5]
				
			elif randi_range(1,6) != 1 and allrare == false:
				index5 = ItemDic.rare_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index5) == true):
					index5 = ItemDic.rare_posi_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index5 == null:
					loopbreaker = 0
					index5 = ItemDic.norm_posi_pool.pick_random()
				
					while loopbreaker <= 999 and (current_indexes.has(index5) == true):
						index5 = ItemDic.norm_posi_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index5 == null:
						index5 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index5]
			
			else:
				index5 = ItemDic.legend_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index5) == true):
					index5 = ItemDic.legend_posi_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index5 == null:
					loopbreaker = 0
					index5 = ItemDic.norm_posi_pool.pick_random()
				
					while loopbreaker <= 999 and (current_indexes.has(index5) == true):
						index5 = ItemDic.norm_posi_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index5 == null:
						index5 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index5]
			
			if mainscreen.rare_shop_chance < randi_range(1,100) and allrare == false:
				index6 = ItemDic.norm_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index6) == true):
					index6 = ItemDic.norm_posi_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index6 == null:
					index6 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index6]
			elif randi_range(1,6) != 1 and allrare == false:
				index6 = ItemDic.rare_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index6) == true):
					index6 = ItemDic.rare_posi_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index6 == null:
					loopbreaker = 0
					index6 = ItemDic.norm_posi_pool.pick_random()
					
					while loopbreaker <= 999 and (current_indexes.has(index6) == true):
						index6 = ItemDic.norm_posi_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index6 == null:
						index6 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index6]
			else:
				index6 = ItemDic.legend_posi_pool.pick_random()
				
				while loopbreaker <= 999 and (current_indexes.has(index6) == true):
					index6 = ItemDic.legend_posi_pool.pick_random()
					loopbreaker += 1
				
				if loopbreaker == 1000 or index6 == null:
					loopbreaker = 0
					index6 = ItemDic.norm_posi_pool.pick_random()
					
					while loopbreaker <= 999 and (current_indexes.has(index6) == true):
						index6 = ItemDic.norm_posi_pool.pick_random()
						loopbreaker += 1
					
					if loopbreaker == 1000 or index6 == null:
						index6 = 1000
				
				loopbreaker = 0
				
				current_indexes += [index6]
	#		index3 = PassiveDic.norm_pool.pick_random()
	#
	#		while loopbreaker <= 999 and (current_passive_indexes.has(index3) == true or mainscreen.all_passive_indexes.has(int(index3)) == true):
	#			index3 = PassiveDic.norm_pool.pick_random()
	#			loopbreaker += 1
	#
	#		if loopbreaker == 1000:
	#			index3 = 10000
	#		loopbreaker = 0
	#
	#		current_passive_indexes.clear()
	#		current_passive_indexes += [index3]
			
			
			upgrade_index1 = UpgradeDic.norm_pool.pick_random()
			
			while loopbreaker <= 999 and (current_upgrade_indexes.has(upgrade_index1) == true):
				upgrade_index1 = UpgradeDic.norm_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000:
				upgrade_index1 = "0"
			loopbreaker = 0
			
			current_upgrade_indexes += [upgrade_index1]
		

			upgrade_index2 = UpgradeDic.norm_pool.pick_random()
			
			while loopbreaker <= 999 and (current_upgrade_indexes.has(upgrade_index2) == true):
				upgrade_index2 = UpgradeDic.norm_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000:
				upgrade_index2 = "0"
			loopbreaker = 0
			
			current_upgrade_indexes += [upgrade_index2]
	

			upgrade_index3 = UpgradeDic.norm_pool.pick_random()
			
			while loopbreaker <= 999 and (current_upgrade_indexes.has(upgrade_index3) == true):
				upgrade_index3 = UpgradeDic.norm_pool.pick_random()
				loopbreaker += 1
			
			if loopbreaker == 1000:
				upgrade_index3 = "0"
			loopbreaker = 0
			
			current_upgrade_indexes += [upgrade_index3]
			
			
			slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
			slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
			slot_3_texture.texture = ItemDic.norm_items[str(index3)]["thumbnail"]
			
			slot_4_texture.texture = ItemDic.norm_items[str(index4)]["thumbnail"]
			slot_5_texture.texture = ItemDic.norm_items[str(index5)]["thumbnail"]
			slot_6_texture.texture = ItemDic.norm_items[str(index6)]["thumbnail"]

			birdmark_check()
		
			slot_1_price.text = "[center]" + str(ItemDic.norm_items[str(index1)]["price"]  * mainscreen.shop_price_mult) + " GOLD"
			slot_2_price.text = "[center]" + str(ItemDic.norm_items[str(index2)]["price"]  * mainscreen.shop_price_mult)+ " GOLD"
			slot_3_price.text = "[center]" + str(ItemDic.norm_items[str(index3)]["price"]  * mainscreen.shop_price_mult)+ " GOLD"
			
			
			upgrade_texture_1.texture = UpgradeDic.norm_ups[str(upgrade_index1)]["thumbnail"]
			upgrade_texture_2.texture = UpgradeDic.norm_ups[str(upgrade_index2)]["thumbnail"]
			upgrade_texture_3.texture = UpgradeDic.norm_ups[str(upgrade_index3)]["thumbnail"]
			
			upgrade_title_1.text = "[right]" + UpgradeDic.norm_ups[str(upgrade_index1)]["name"]
			upgrade_title_2.text = "[right]" + UpgradeDic.norm_ups[str(upgrade_index2)]["name"]
			upgrade_title_3.text = "[right]" + UpgradeDic.norm_ups[str(upgrade_index3)]["name"]
			
			if free == false:
				skill_reroll_audio.play()
				animation_player.play("reroll_cards")
			
			update_card_collection()
			setup_tooltip_ui()
			
			mainscreen.save()
		else:
			
			_on_reroll_rare_shop_pressed()

		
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


@onready var skill_tooltip_3 = $Shop/ShopSlots/Slot3/Slot3Button/SkillTooltip3
@onready var tooltip_name_3 = $Shop/ShopSlots/Slot3/Slot3Button/SkillTooltip3/TooltipName3
@onready var tooltip_cost_3 = $Shop/ShopSlots/Slot3/Slot3Button/SkillTooltip3/TooltipCost3
@onready var tooltip_desc_3 = $Shop/ShopSlots/Slot3/Slot3Button/SkillTooltip3/TooltipDesc3
@onready var desc_tooltip_frame_3 = $Shop/ShopSlots/Slot3/Slot3Button/SkillTooltip3/TooltipTitleHolder/DescTooltipFrame3


@onready var skill_tooltip_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4
@onready var tooltip_name_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/TooltipName4
@onready var tooltip_cost_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/TooltipCost4
@onready var tooltip_desc_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/TooltipDesc4
@onready var desc_tooltip_frame_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/TooltipTitleHolder/DescTooltipFrame4


@onready var skill_tooltip_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5
@onready var desc_tooltip_frame_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/TooltipTitleHolder/DescTooltipFrame5
@onready var tooltip_name_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/TooltipName5
@onready var tooltip_cost_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/TooltipCost5
@onready var tooltip_desc_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/TooltipDesc5


@onready var skill_tooltip_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6
@onready var desc_tooltip_frame_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/TooltipTitleHolder/DescTooltipFrame6
@onready var tooltip_name_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/TooltipName6
@onready var tooltip_cost_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/TooltipCost6
@onready var tooltip_desc_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/TooltipDesc6



#
#@onready var passive_tooltip_1 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot1/SlotP1Button/PassiveTooltip1
#@onready var passive_desc_tooltip_frame_1 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot1/SlotP1Button/PassiveTooltip1/TooltipTitleHolder/PassiveDescTooltipFrame1
#@onready var passive_tooltip_name_1 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot1/SlotP1Button/PassiveTooltip1/PassiveTooltipName1
#@onready var passive_tooltip_cost_1 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot1/SlotP1Button/PassiveTooltip1/PassiveTooltipCost1
#@onready var passive_tooltip_desc_1 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot1/SlotP1Button/PassiveTooltip1/PassiveTooltipDesc1
#

@onready var passive_tooltip_1 = $Shop/ShopSlots/PassiveSlot1/SlotP1Button/PassiveTooltip1
@onready var passive_desc_tooltip_frame_1 = $Shop/ShopSlots/PassiveSlot1/SlotP1Button/PassiveTooltip1/TooltipTitleHolder/PassiveDescTooltipFrame1
@onready var passive_tooltip_name_1 = $Shop/ShopSlots/PassiveSlot1/SlotP1Button/PassiveTooltip1/PassiveTooltipName1
@onready var passive_tooltip_cost_1 = $Shop/ShopSlots/PassiveSlot1/SlotP1Button/PassiveTooltip1/PassiveTooltipCost1
@onready var passive_tooltip_desc_1 = $Shop/ShopSlots/PassiveSlot1/SlotP1Button/PassiveTooltip1/PassiveTooltipDesc1



#@onready var passive_tooltip_2 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot2/SlotP2Button/PassiveTooltip2
#@onready var passive_desc_tooltip_frame_2 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot2/SlotP2Button/PassiveTooltip2/TooltipTitleHolder/PassiveDescTooltipFrame2
#@onready var passive_tooltip_name_2 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot2/SlotP2Button/PassiveTooltip2/PassiveTooltipName2
#@onready var passive_tooltip_cost_2 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot2/SlotP2Button/PassiveTooltip2/PassiveTooltipCost2
#@onready var passive_tooltip_desc_2 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot2/SlotP2Button/PassiveTooltip2/PassiveTooltipDesc2

@onready var passive_tooltip_2 = $Shop/ShopSlots/PassiveSlot2/SlotP2Button/PassiveTooltip2
@onready var passive_desc_tooltip_frame_2 = $Shop/ShopSlots/PassiveSlot2/SlotP2Button/PassiveTooltip2/TooltipTitleHolder/PassiveDescTooltipFrame2
@onready var passive_tooltip_name_2 = $Shop/ShopSlots/PassiveSlot2/SlotP2Button/PassiveTooltip2/PassiveTooltipName2
@onready var passive_tooltip_cost_2 = $Shop/ShopSlots/PassiveSlot2/SlotP2Button/PassiveTooltip2/PassiveTooltipCost2
@onready var passive_tooltip_desc_2 = $Shop/ShopSlots/PassiveSlot2/SlotP2Button/PassiveTooltip2/PassiveTooltipDesc2


#
#@onready var passive_tooltip_3 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot3/SlotP3Button/PassiveTooltip3
#@onready var passive_desc_tooltip_frame_3 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot3/SlotP3Button/PassiveTooltip3/TooltipTitleHolder/PassiveDescTooltipFrame3
#@onready var passive_tooltip_name_3 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot3/SlotP3Button/PassiveTooltip3/PassiveTooltipName3
#@onready var passive_tooltip_cost_3 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot3/SlotP3Button/PassiveTooltip3/PassiveTooltipCost3
#@onready var passive_tooltip_desc_3 = $Shop/RealShop/RealShopUI/ShopPerks/PassiveSlot3/SlotP3Button/PassiveTooltip3/PassiveTooltipDesc3


@onready var passive_tooltip_3 = $Shop/ShopSlots/PassiveSlot3/SlotP3Button/PassiveTooltip3
@onready var passive_desc_tooltip_frame_3 = $Shop/ShopSlots/PassiveSlot3/SlotP3Button/PassiveTooltip3/TooltipTitleHolder/PassiveDescTooltipFrame3
@onready var passive_tooltip_name_3 = $Shop/ShopSlots/PassiveSlot3/SlotP3Button/PassiveTooltip3/PassiveTooltipName3
@onready var passive_tooltip_cost_3 = $Shop/ShopSlots/PassiveSlot3/SlotP3Button/PassiveTooltip3/PassiveTooltipCost3
@onready var passive_tooltip_desc_3 = $Shop/ShopSlots/PassiveSlot3/SlotP3Button/PassiveTooltip3/PassiveTooltipDesc3




func _on_slot_1_button_mouse_entered():
	skill_tooltip_1.visible = true

	tooltip_name_1.text = "[b]" + tr(str(ItemDic.norm_items[str(index1)]["name"]))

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
	type_desc_1.text = mainscreen.format_text(type_desc_1.text)
	
	
	
	var n = 0
	type_desc_1.text = ""
	for x in ItemDic.norm_items[str(index1)]["brand"].size():
		if n == 0:
			type_desc_1.text += ItemDic.norm_items[str(index1)]["brand"][n]
		else:
			type_desc_1.text += ", " + ItemDic.norm_items[str(index1)]["brand"][n]
		
		n += 1
		
	tooltip_desc_1.text = mainscreen.format_text(tooltip_desc_1.text)
	type_desc_1.text = mainscreen.format_text(type_desc_1.text)
	
	tooltip_desc_1.text = await mainscreen.wrap_text(tooltip_desc_1)
	
	desc_tooltip_frame_1.size.y = tooltip_desc_1.get_content_height() + 15
	skill_tooltip_1.size.y = desc_tooltip_frame_1.size.y + 105
	
	setup_tooltip_ui()
	
func _on_slot_1_button_mouse_exited():
	skill_tooltip_1.visible = false





func _on_slot_2_button_mouse_entered():
	skill_tooltip_2.visible = true

	tooltip_name_2.text = "[b]" + tr(str(ItemDic.norm_items[str(index2)]["name"]))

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
	type_desc_2.text = mainscreen.format_text(type_desc_2.text)
	
	
	var n = 0
	type_desc_2.text = ""
	for x in ItemDic.norm_items[str(index2)]["brand"].size():
		if n == 0:
			type_desc_2.text += ItemDic.norm_items[str(index2)]["brand"][n]
		else:
			type_desc_2.text += ", " + ItemDic.norm_items[str(index2)]["brand"][n]
		
		n += 1
	
	tooltip_desc_2.text = mainscreen.format_text(tooltip_desc_2.text)
	type_desc_2.text = mainscreen.format_text(type_desc_2.text)
	
	tooltip_desc_2.text = await mainscreen.wrap_text(tooltip_desc_2)
	
	desc_tooltip_frame_2.size.y = tooltip_desc_2.get_content_height() + 15
	skill_tooltip_2.size.y = desc_tooltip_frame_2.size.y + 105


	setup_tooltip_ui()
	
func _on_slot_2_button_mouse_exited():
	skill_tooltip_2.visible = false




func _on_slot_3_button_mouse_entered():
	skill_tooltip_3.visible = true

	tooltip_name_3.text = "[b]" + tr(str(ItemDic.norm_items[str(index3)]["name"]))

	var modify : String = "(0%)"
	
	if ItemDic.norm_items[str(index3)]["modify"] >= 0:
		modify = "[color=green](+" + str(ItemDic.norm_items[str(index3)]["modify"]) + "%)"
	else:
		modify = "[color=red](" + str(ItemDic.norm_items[str(index3)]["modify"]) + "%)"
		
	if ItemDic.norm_items[str(index3)]["cost"] > 1:
		tooltip_cost_3.text = str(ItemDic.norm_items[str(index3)]["cost"]) + " TICKS x "  + str(modify)
	else:
		tooltip_cost_3.text = str(ItemDic.norm_items[str(index3)]["cost"]) + " TICK x " + str(modify)
	
	
	var c = Callable(ItemDic, "setup_desc_" + str(index3))
	tooltip_desc_3.text = c.call(mainscreen)
	tooltip_desc_3.text = await mainscreen.wrap_text(tooltip_desc_3)
	
	desc_tooltip_frame_3.size.y = tooltip_desc_3.get_content_height() + 15
	skill_tooltip_3.size.y = desc_tooltip_frame_3.size.y + 105
	
	
	var n = 0
	type_desc_3.text = ""
	for x in ItemDic.norm_items[str(index3)]["brand"].size():
		if n == 0:
			type_desc_3.text += ItemDic.norm_items[str(index3)]["brand"][n]
		else:
			type_desc_3.text += ", " + ItemDic.norm_items[str(index3)]["brand"][n]
		
		n += 1
		
	tooltip_desc_3.text = mainscreen.format_text(tooltip_desc_3.text)
	type_desc_3.text = mainscreen.format_text(type_desc_3.text)
	
	setup_tooltip_ui()

func _on_slot_3_button_mouse_exited():
	skill_tooltip_3.visible = false



@onready var tag_0 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/Tag0
@onready var tag_0_title = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/Tag0/Tag0Title
@onready var tag_0_desc = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/Tag0/Tag0Desc
@onready var tag_desc_container_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/TagDescContainer4

@onready var upgrade_tooltip_frame_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/TooltipTitleHolder/UpgradeTooltipFrame4
@onready var tooltip_up_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/TooltipUp4


func _on_slot_4_button_mouse_entered():
	skill_tooltip_4.visible = true

	tooltip_name_4.text = "[b]" + tr(str(ItemDic.norm_items[str(index4)]["name"]))

	var modify : String = "(0%)"
	
	if ItemDic.norm_items[str(index4)]["modify"] >= 0:
		modify = "[color=green](+" + str(ItemDic.norm_items[str(index4)]["modify"]) + "%)"
	else:
		modify = "[color=red](" + str(ItemDic.norm_items[str(index4)]["modify"]) + "%)"
		
	if ItemDic.norm_items[str(index4)]["cost"] > 1:
		tooltip_cost_4.text = str(ItemDic.norm_items[str(index4)]["cost"]) + " TICKS x "  + str(modify)
	else:
		tooltip_cost_4.text = str(ItemDic.norm_items[str(index4)]["cost"]) + " TICK x " + str(modify)
	
	
	var c = Callable(ItemDic, "setup_desc_" + str(index4))
	tooltip_desc_4.text = c.call(mainscreen)
	tooltip_desc_4.text = await mainscreen.wrap_text(tooltip_desc_4)
	
	desc_tooltip_frame_4.size.y = tooltip_desc_4.get_content_height() + 15
	skill_tooltip_4.size.y = desc_tooltip_frame_4.size.y + 105
	
	var n = 0
	type_desc_4.text = ""
	for x in ItemDic.norm_items[str(index4)]["brand"].size():
		if n == 0:
			type_desc_4.text += ItemDic.norm_items[str(index4)]["brand"][n]
		else:
			type_desc_4.text += ", " + ItemDic.norm_items[str(index4)]["brand"][n]
		
		n += 1
	
	tooltip_desc_4.text = mainscreen.format_text(tooltip_desc_4.text)
	type_desc_4.text = mainscreen.format_text(type_desc_4.text)
	
	setup_tooltip_ui()
	
	
#	OBSOLETE, TO BE USED WITH TAGS
#	skill_tooltip_4.visible = true
#
#	tooltip_name_4.text = "[b]" + str(ItemDic.norm_items[str(slot4index)]["name"])
#
#	var modify : String = "(0%)"
#
#	if ItemDic.norm_items[str(slot4index)]["modify"] >= 0:
#		modify = "[color=green](+" + str(ItemDic.norm_items[str(slot4index)]["modify"]) + "%)"
#	else:
#		modify = "[color=red](" + str(ItemDic.norm_items[str(slot4index)]["modify"]) + "%)"
#
#	if ItemDic.norm_items[str(slot4index)]["cost"] > 1:
#		tooltip_cost_4.text = str(ItemDic.norm_items[str(slot4index)]["cost"]) + " TICKS x "  + str(modify)
#	else:
#		tooltip_cost_4.text = str(ItemDic.norm_items[str(slot4index)]["cost"]) + " TICK x " + str(modify)
#
#
##	var c = Callable(ItemDic, "setup_desc_" + str(slot4index))
##	tooltip_desc_4.text = c.call(mainscreen)
#	tooltip_desc_4.text = ""
#
#	var tags: Dictionary = mainscreen.full_deck[str(index4)]["tags"]
#
#	var price_modifier_mult : float = 1
#	var price_modifier_add : float = 0
#
#	price_modifier_add += mainscreen.card_modif_add
#	price_modifier_mult *= mainscreen.card_modif_mult
#
#	#"6" = MADNESS
#	if tags.keys().has("6") == true:
#		price_modifier_mult *= 10 * tags["6"]
#
#	#"100" = VOLATILE
#	if tags.keys().has("100") == true:
#		price_modifier_mult *= 1.5 * tags["100"]
#
#	#"102" = VOLATILE
#	if tags.keys().has("102") == true:
#		price_modifier_mult *= 10 * tags["102"]
#
#
#	var modif_final : float = (ItemDic.norm_items[str(slot4index)]["modify"] + (price_modifier_add)) * price_modifier_mult
#
#	if modif_final > 0:
#		tooltip_desc_4.text = "PRICE +" + str(modif_final) + "%"
#	else:
#		tooltip_desc_4.text = "PRICE " + str(modif_final) + "%"
#
#	var maxtags = mainscreen.upgrade_per_card
#
#	var id = ItemDic.norm_items[str(slot4index)]["id"]
#
#	if id == 0:
#		maxtags += mainscreen.upgrade_bonus_0
#	if id == 1:
#		maxtags += mainscreen.upgrade_bonus_1
#	if id == 2:
#		maxtags += mainscreen.upgrade_bonus_2
#	if id == 3:
#		maxtags += mainscreen.upgrade_bonus_3
#	if id == 4:
#		maxtags += mainscreen.upgrade_bonus_4
#	if id == 5:
#		maxtags += mainscreen.upgrade_bonus_5
#	if id == 6:
#		maxtags += mainscreen.upgrade_bonus_6
#	if id == 7:
#		maxtags += mainscreen.upgrade_bonus_7
#	if id == 8:
#		maxtags += mainscreen.upgrade_bonus_8
#	if id == 9:
#		maxtags += mainscreen.upgrade_bonus_9
#	if id == 10:
#		maxtags += mainscreen.upgrade_bonus_10
#
#	tooltip_up_4.text = "[color=grey]UPGRADES: " + str(tags.size()) + "/" + str(maxtags) + "[/color]\n"
#
#	if tags.size() > 0:
#		tooltip_desc_4.text += "\n\n"
#
#		var numb = 0
#
#		for x in tags.size():
#			var index = tags.keys()[numb]
#			if tags[index] == 1:
#				tooltip_up_4.text += str(UpgradeDic.norm_ups[str(index)]["name"]) + "[/color]"
#
#
#			else:
#				tooltip_up_4.text += str(UpgradeDic.norm_ups[str(index)]["name"]) + "+" + str(tags[index]) + "[/color]"
#
#			#UPGRADE +INFO SETUP
#			tag_0_title.text = str(UpgradeDic.norm_ups[str(index)]["name"]) + "[/color]"
#			var a = Callable(UpgradeDic, "setup_desc_" + str(index))
#			tag_0_desc.text =  a.call(mainscreen, self, tags[index])
#
#			tag_0_title.text = mainscreen.format_text(tag_0_title.text)
#			tag_0_desc.text = mainscreen.format_text(tag_0_desc.text)
#			tag_0.custom_minimum_size.y = tag_0_desc.get_content_height() + 55
#
#			var new = tag_0.duplicate()
#			tag_desc_container_4.add_child(new)
#			new.visible = true
#
#			numb += 1
#
#			if numb != tags.size():
#				tooltip_up_4.text += ", "
#
#		tooltip_desc_4.text = mainscreen.format_text(tooltip_desc_4.text)
#		tooltip_up_4.text = mainscreen.format_text(tooltip_up_4.text)
#
#		desc_tooltip_frame_4.size.y = tooltip_desc_4.get_content_height() + 2
#		upgrade_tooltip_frame_4.size.y = tooltip_up_4.get_content_height() + 18
#
#	#desc_tooltip_frame_4.size.y = tooltip_desc_4.get_content_height() + 15
#	#skill_tooltip_4.size.y = desc_tooltip_frame_4.size.y + 60
#
#	skill_tooltip_4.size.y = upgrade_tooltip_frame_4.size.y + desc_tooltip_frame_4.size.y + 67
#	#skill_tooltip_4.global_position.y = self.global_position.y - (skill_tooltip_4.size.y + 20)
#


func _on_slot_4_button_mouse_exited():
	
	skill_tooltip_4.visible = false

				

@onready var tag_desc_container_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/TagDescContainer5
@onready var upgrade_tooltip_frame_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/TooltipTitleHolder/UpgradeTooltipFrame5
@onready var tooltip_up_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/TooltipUp5
@onready var upgrade_tooltip_frame_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/TooltipTitleHolder/UpgradeTooltipFrame6
@onready var tooltip_up_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/TooltipUp6


func _on_slot_5_button_mouse_entered():
	skill_tooltip_5.visible = true

	tooltip_name_5.text = "[b]" + tr(str(ItemDic.norm_items[str(index5)]["name"]))

	var modify : String = "(0%)"
	
	if ItemDic.norm_items[str(index5)]["modify"] >= 0:
		modify = "[color=green](+" + str(ItemDic.norm_items[str(index5)]["modify"]) + "%)"
	else:
		modify = "[color=red](" + str(ItemDic.norm_items[str(index5)]["modify"]) + "%)"
		
	if ItemDic.norm_items[str(index5)]["cost"] > 1:
		tooltip_cost_5.text = str(ItemDic.norm_items[str(index5)]["cost"]) + " TICKS x "  + str(modify)
	else:
		tooltip_cost_5.text = str(ItemDic.norm_items[str(index5)]["cost"]) + " TICK x " + str(modify)
	
	
	var c = Callable(ItemDic, "setup_desc_" + str(index5))
	tooltip_desc_5.text = c.call(mainscreen)
	tooltip_desc_5.text = await mainscreen.wrap_text(tooltip_desc_5)
	
	desc_tooltip_frame_5.size.y = tooltip_desc_5.get_content_height() + 15
	skill_tooltip_5.size.y = desc_tooltip_frame_5.size.y + 105
	
	var n = 0
	type_desc_5.text = ""
	for x in ItemDic.norm_items[str(index5)]["brand"].size():
		if n == 0:
			type_desc_5.text += ItemDic.norm_items[str(index5)]["brand"][n]
		else:
			type_desc_5.text += ", " + ItemDic.norm_items[str(index5)]["brand"][n]
		
		n += 1
		
	tooltip_desc_5.text = mainscreen.format_text(tooltip_desc_5.text)
	type_desc_5.text = mainscreen.format_text(type_desc_5.text)
	
	setup_tooltip_ui()
func _on_slot_5_button_mouse_exited():
	skill_tooltip_5.visible = false

		
@onready var tag_desc_container_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/TagDescContainer6

func _on_slot_6_button_mouse_entered():
	skill_tooltip_6.visible = true

	tooltip_name_6.text = "[b]" + tr(str(ItemDic.norm_items[str(index6)]["name"]))

	var modify : String = "(0%)"
	
	if ItemDic.norm_items[str(index6)]["modify"] >= 0:
		modify = "[color=green](+" + str(ItemDic.norm_items[str(index6)]["modify"]) + "%)"
	else:
		modify = "[color=red](" + str(ItemDic.norm_items[str(index6)]["modify"]) + "%)"
		
	if ItemDic.norm_items[str(index4)]["cost"] > 1:
		tooltip_cost_6.text = str(ItemDic.norm_items[str(index6)]["cost"]) + " TICKS x "  + str(modify)
	else:
		tooltip_cost_6.text = str(ItemDic.norm_items[str(index6)]["cost"]) + " TICK x " + str(modify)
	
	
	var c = Callable(ItemDic, "setup_desc_" + str(index6))
	tooltip_desc_6.text = c.call(mainscreen)
	tooltip_desc_6.text = await mainscreen.wrap_text(tooltip_desc_6)
	
	desc_tooltip_frame_6.size.y = tooltip_desc_6.get_content_height() + 15
	skill_tooltip_6.size.y = desc_tooltip_frame_6.size.y + 105
	
	var n = 0
	type_desc_6.text = ""
	for x in ItemDic.norm_items[str(index6)]["brand"].size():
		if n == 0:
			type_desc_6.text += ItemDic.norm_items[str(index6)]["brand"][n]
		else:
			type_desc_6.text += ", " + ItemDic.norm_items[str(index6)]["brand"][n]
		
		n += 1
		
	tooltip_desc_6.text = mainscreen.format_text(tooltip_desc_6.text)
	type_desc_6.text = mainscreen.format_text(type_desc_6.text)
	
	setup_tooltip_ui()
func _on_slot_6_button_mouse_exited():
	skill_tooltip_6.visible = false






func _on_slot_p_1_button_mouse_entered():
	passive_tooltip_1.visible = true
	passive_tooltip_name_1.text = "[b]" + tr(str(PassiveDic.norm_items[str(indexp1)]["name"]))




	var c = Callable(PassiveDic, "setup_desc_" + str(indexp1))
	passive_tooltip_desc_1.text = c.call(mainscreen, self)
	passive_tooltip_desc_1.text = mainscreen.format_text(passive_tooltip_desc_1.text)
	
	passive_tooltip_desc_1.text = await mainscreen.wrap_text(passive_tooltip_desc_1)
	
	passive_desc_tooltip_frame_1.size.y = passive_tooltip_desc_1.get_content_height() + 20
	passive_tooltip_1.size.y = passive_desc_tooltip_frame_1.size.y + 60

	setup_tooltip_ui()


func _on_slot_p_1_button_mouse_exited():
	passive_tooltip_1.visible = false


func _on_slot_p_2_button_mouse_entered():
	passive_tooltip_2.visible = true
	passive_tooltip_name_2.text = "[b]" + tr(str(PassiveDic.norm_items[str(indexp2)]["name"]))




	var c = Callable(PassiveDic, "setup_desc_" + str(indexp2))
	passive_tooltip_desc_2.text = c.call(mainscreen, self)
	passive_tooltip_desc_2.text = mainscreen.format_text(passive_tooltip_desc_2.text)
	passive_tooltip_desc_2.text = await mainscreen.wrap_text(passive_tooltip_desc_2)

	passive_desc_tooltip_frame_2.size.y = passive_tooltip_desc_2.get_content_height() + 20
	passive_tooltip_2.size.y = passive_desc_tooltip_frame_2.size.y + 60


	setup_tooltip_ui()

func _on_slot_p_2_button_mouse_exited():
	passive_tooltip_2.visible = false


func _on_slot_p_3_button_mouse_entered():
	passive_tooltip_3.visible = true
	passive_tooltip_name_3.text = "[b]" + tr(str(PassiveDic.norm_items[str(indexp3)]["name"]))




	var c = Callable(PassiveDic, "setup_desc_" + str(indexp3))
	passive_tooltip_desc_3.text = c.call(mainscreen, self)
	
	passive_tooltip_desc_3.text = mainscreen.format_text(passive_tooltip_desc_3.text)
	
	passive_tooltip_desc_3.text = await mainscreen.wrap_text(passive_tooltip_desc_3)

	passive_desc_tooltip_frame_3.size.y = passive_tooltip_desc_3.get_content_height() + 20
	passive_tooltip_3.size.y = passive_desc_tooltip_frame_3.size.y + 60

	setup_tooltip_ui()


func _on_slot_p_3_button_mouse_exited():
	passive_tooltip_3.visible = false



@onready var tag_1 = $Shop/ShopSlots/UpgradeSlot1/Tag1
@onready var tag_1_title = $Shop/ShopSlots/UpgradeSlot1/Tag1/Tag1Title
@onready var tag_1_desc = $Shop/ShopSlots/UpgradeSlot1/Tag1/Tag1Desc
@onready var tag_2 = $Shop/ShopSlots/UpgradeSlot2/Tag2
@onready var tag_2_title = $Shop/ShopSlots/UpgradeSlot2/Tag2/Tag2Title
@onready var tag_2_desc = $Shop/ShopSlots/UpgradeSlot2/Tag2/Tag2Desc
@onready var tag_3 = $Shop/ShopSlots/UpgradeSlot3/Tag3
@onready var tag_3_title = $Shop/ShopSlots/UpgradeSlot3/Tag3/Tag3Title
@onready var tag_3_desc = $Shop/ShopSlots/UpgradeSlot3/Tag3/Tag3Desc


func _on_upgrade_button_1_mouse_entered():
	tag_1.visible = true
	tag_1_title.text = "[color=" + str(UpgradeDic.norm_ups[str(upgrade_index1)]["mycolor"]) + "]" + str(UpgradeDic.norm_ups[str(upgrade_index1)]["name"])
	
	var c = Callable(UpgradeDic, "setup_desc_" + str(upgrade_index1))
	tag_1_desc.text = c.call(mainscreen)
	
	tag_1_desc.text = await mainscreen.wrap_text(tag_1_desc)
	
	tag_1.size.y = tag_1_desc.get_content_height() + 50
	
func _on_upgrade_button_2_mouse_entered():
	tag_2.visible = true
	tag_2_title.text = "[color=" + str(UpgradeDic.norm_ups[str(upgrade_index2)]["mycolor"]) + "]" + str(UpgradeDic.norm_ups[str(upgrade_index2)]["name"])
	
	var c = Callable(UpgradeDic, "setup_desc_" + str(upgrade_index2))
	tag_2_desc.text = c.call(mainscreen)
	
	mainscreen.wrap_text(tag_2_desc)
	
	tag_2.size.y = tag_2_desc.get_content_height() + 50


func _on_upgrade_button_3_mouse_entered():
	tag_3.visible = true
	tag_3_title.text = "[color=" + str(UpgradeDic.norm_ups[str(upgrade_index3)]["mycolor"]) + "]" + str(UpgradeDic.norm_ups[str(upgrade_index3)]["name"])
	
	var c = Callable(UpgradeDic, "setup_desc_" + str(upgrade_index3))
	tag_3_desc.text = c.call(mainscreen)
	
	mainscreen.wrap_text(tag_3_desc)
	
	tag_3.size.y = tag_3_desc.get_content_height() + 50


func _on_upgrade_button_1_mouse_exited():
	tag_1.visible = false


func _on_upgrade_button_2_mouse_exited():
	tag_2.visible = false


func _on_upgrade_button_3_mouse_exited():
	tag_3.visible = false
	


@onready var pill_thumbnail_blocker_1 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot1/PillThumbnail1/PillThumbnailBlocker1

@onready var pill_tooltip_1 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot1/PillTooltip1
@onready var pill_desc_tooltip_frame_1 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot1/PillTooltip1/TooltipTitleHolder/PillDescTooltipFrame1
@onready var pill_tooltip_name_1 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot1/PillTooltip1/PillTooltipName1
@onready var pill_tooltip_desc_1 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot1/PillTooltip1/PillTooltipDesc1

@onready var pill_thumbnail_blocker_2 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot2/PillThumbnail2/PillThumbnailBlocker2
@onready var pill_tooltip_2 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot2/PillTooltip2
@onready var pill_desc_tooltip_frame_2 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot2/PillTooltip2/TooltipTitleHolder/PillDescTooltipFrame2
@onready var pill_tooltip_name_2 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot2/PillTooltip2/PillTooltipName2
@onready var pill_tooltip_desc_2 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot2/PillTooltip2/PillTooltipDesc2




func _on_pill_thumbnail_mouse_entered():
	#pill_thumbnail_blocker_1.visible = false
	pass

func _on_pill_thumbnail_mouse_exited():
	#pill_thumbnail_blocker_1.visible = true
	pass


func _on_pill_thumbnail_2_mouse_entered():
	pill_thumbnail_blocker_2.visible = false


func _on_pill_thumbnail_2_mouse_exited():
	pill_thumbnail_blocker_2.visible = true
	
	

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


var mouse_in_pill1 = false
var mouse_in_pill2 = false

func _on_pill_button_mouse_entered():
	mouse_in_pill1 = true
	if indexpill1 != null:
		pill_tooltip_1.visible = true
		pill_tooltip_name_1.text = "[b]" + tr(str(PillsDic.norm_items[str(indexpill1)]["name"]))
		

		
		
		var c = Callable(PillsDic, "setup_desc_" + str(indexpill1))
		pill_tooltip_desc_1.text = c.call(mainscreen, self)
		pill_tooltip_desc_1.text = mainscreen.format_text(pill_tooltip_desc_1.text)
		pill_tooltip_desc_1.text = await mainscreen.wrap_text(pill_tooltip_desc_1)

		pill_desc_tooltip_frame_1.size.y = pill_tooltip_desc_1.get_content_height() + 18
		pill_tooltip_1.size.y = pill_desc_tooltip_frame_1.size.y + 58
		#pill_tooltip.global_position.y = self.global_position.y - (pill_tooltip.size.y + 10)

		setup_tooltip_ui()

func _on_pill_button_mouse_exited():
	mouse_in_pill1 = false
	pill_tooltip_1.visible = false





func _on_pill_button_2_mouse_entered():
	mouse_in_pill2 = true
	if indexpill2 != null:
		pill_tooltip_2.visible = true
		pill_tooltip_name_2.text = "[b]" + tr(str(PillsDic.norm_items[str(indexpill2)]["name"]))
		

		
		
		var c = Callable(PillsDic, "setup_desc_" + str(indexpill2))
		pill_tooltip_desc_2.text = c.call(mainscreen, self)
		pill_tooltip_desc_2.text = mainscreen.format_text(pill_tooltip_desc_2.text)
		pill_tooltip_desc_2.text = await mainscreen.wrap_text(pill_tooltip_desc_2)

		pill_desc_tooltip_frame_2.size.y = pill_tooltip_desc_2.get_content_height() + 18
		pill_tooltip_2.size.y = pill_desc_tooltip_frame_2.size.y + 58
		#pill_tooltip.global_position.y = self.global_position.y - (pill_tooltip.size.y + 10)

		setup_tooltip_ui()

func _on_pill_button_2_mouse_exited():
	mouse_in_pill2 = false
	pill_tooltip_2.visible = false





@onready var rareshop_sfx = $rareshop_sfx


func _on_reroll_rare_shop_pressed():
	#mainscreen.remaining_rare_reroll = 10
	rare_reroll_tag.text = tr("[center][color=lightgreen]RARE CARDS HAVE SPAWNED")
			
	current_indexes.clear()
	current_upgrade_indexes.clear()
	
	var loopbreaker = 0
	
	rareshop_sfx.play()
	mainscreen.newday_animation.play("NewPhase")
	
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
	
	
	current_indexes += [index3]
	
	index3 = ItemDic.rare_pool.pick_random()
	
	while loopbreaker <= 999 and (current_indexes.has(index3) == true):
		index3 = ItemDic.rare_pool.pick_random()
		loopbreaker += 1
	
	if loopbreaker == 1000:
		index3 = 1000
	
	loopbreaker = 0
	
	current_indexes += [index3]


#	index3 = PassiveDic.rare_pool.pick_random()
#
#	while loopbreaker <= 999 and (current_passive_indexes.has(index3) == true or mainscreen.all_passive_indexes.has(int(index3)) == true):
#		index3 = PassiveDic.rare_pool.pick_random()
#		loopbreaker += 1
#
#	if loopbreaker == 1000:
#		index3 = 10000
#	loopbreaker = 0
#
#	current_passive_indexes.clear()
#	current_passive_indexes += [index3]
#
	upgrade_index1 = UpgradeDic.rare_pool.pick_random()
			
	while loopbreaker <= 999 and (current_upgrade_indexes.has(upgrade_index1) == true):
		upgrade_index1 = UpgradeDic.rare_pool.pick_random()
		loopbreaker += 1
	
	if loopbreaker == 1000:
		upgrade_index1 = "0"
	loopbreaker = 0
	
	current_upgrade_indexes += [upgrade_index1]


	upgrade_index2 = UpgradeDic.rare_pool.pick_random()
	
	while loopbreaker <= 999 and (current_upgrade_indexes.has(upgrade_index2) == true):
		upgrade_index2 = UpgradeDic.rare_pool.pick_random()
		loopbreaker += 1
	
	if loopbreaker == 1000:
		upgrade_index2 = "0"
	loopbreaker = 0
	
	current_upgrade_indexes += [upgrade_index2]


	upgrade_index3 = UpgradeDic.rare_pool.pick_random()
	
	while loopbreaker <= 999 and (current_upgrade_indexes.has(upgrade_index3) == true):
		upgrade_index3 = UpgradeDic.rare_pool.pick_random()
		loopbreaker += 1
	
	if loopbreaker == 1000:
		upgrade_index3 = "0"
	loopbreaker = 0
	
	current_upgrade_indexes += [upgrade_index3]
	
	
	slot_1_texture.texture = ItemDic.norm_items[str(index1)]["thumbnail"]
	slot_2_texture.texture = ItemDic.norm_items[str(index2)]["thumbnail"]
	slot_3_texture.texture = ItemDic.norm_items[str(index3)]["thumbnail"]

	
	slot_1_price.text = "[center]" + str(ItemDic.norm_items[str(index1)]["price"]  * mainscreen.shop_price_mult) + " GOLD"
	slot_2_price.text = "[center]" + str(ItemDic.norm_items[str(index2)]["price"]  * mainscreen.shop_price_mult)+ " GOLD"
	slot_3_price.text = "[center]" + str(ItemDic.norm_items[str(index3)]["price"]  * mainscreen.shop_price_mult)+ " GOLD"
	
	upgrade_texture_1.texture = UpgradeDic.norm_ups[str(upgrade_index1)]["thumbnail"]
	upgrade_texture_2.texture = UpgradeDic.norm_ups[str(upgrade_index2)]["thumbnail"]
	upgrade_texture_3.texture = UpgradeDic.norm_ups[str(upgrade_index3)]["thumbnail"]
	
	upgrade_title_1.text = "[right]" + UpgradeDic.norm_ups[str(upgrade_index1)]["name"]
	upgrade_title_2.text = "[right]" + UpgradeDic.norm_ups[str(upgrade_index2)]["name"]
	upgrade_title_3.text = "[right]" +  UpgradeDic.norm_ups[str(upgrade_index3)]["name"]
	

	mainscreen.save()





func update_my_slots():
	
	
	slot4index = mainscreen.full_deck[str(index4)]["index"]
	slot5index = mainscreen.full_deck[str(index5)]["index"]
	slot6index = mainscreen.full_deck[str(index6)]["index"]

	slot_4_texture.texture = ItemDic.norm_items[str(slot4index)]["thumbnail"]
	slot_5_texture.texture = ItemDic.norm_items[str(slot5index)]["thumbnail"]
	slot_6_texture.texture = ItemDic.norm_items[str(slot6index)]["thumbnail"]


	var tags: Dictionary  
	
	tags = mainscreen.full_deck[str(index4)]["tags"]
	
	if tags.size() > 0:
		for x in tag_icons_4.get_children():
			tag_icons_4.remove_child(x)
			x.queue_free()
		
		var numb = 0
		
		for x in tags.size():
			var index = tags.keys()[numb]
			var new = tag_icon_0.duplicate()
			tag_icons_4.add_child(new)
			new.visible = true
			new.texture =  UpgradeDic.norm_ups[str(index)]["thumbnail"]
			
			numb+=1
	
	tags = mainscreen.full_deck[str(index5)]["tags"]
	if tags.size() > 0:
		
		for x in tag_icons_5.get_children():
			tag_icons_5.remove_child(x)
			x.queue_free()
			
			
		var numb = 0
		
		for x in tags.size():
			var index = tags.keys()[numb]
			var new = tag_icon_0.duplicate()
			tag_icons_5.add_child(new)
			new.visible = true
			new.texture =  UpgradeDic.norm_ups[str(index)]["thumbnail"]
			
			numb+=1
			
	tags = mainscreen.full_deck[str(index6)]["tags"]
	if tags.size() > 0:
		
		for x in tag_icons_6.get_children():
			tag_icons_6.remove_child(x)
			x.queue_free()
			
		var numb = 0
		
		for x in tags.size():
			var index = tags.keys()[numb]
			var new = tag_icon_0.duplicate()
			tag_icons_6.add_child(new)
			new.visible = true
			new.texture =  UpgradeDic.norm_ups[str(index)]["thumbnail"]
			
			numb+=1


@onready var real_shop_reroll_button = $Shop/RealShop/RealShopUI/ShopReroll/RealShopRerollButton


func _on_confirm_button_pressed():
	
	if mainscreen.tuto_current_step != 18 and mainscreen.tuto_current_step != 18.1 and mainscreen.tuto_current_step != 18.2:
		buy_sfx.play()
		
		
		var random_new_key = str(randi_range(1,100000))
		
		for x in nega_add_target.size():
			
			while mainscreen.full_deck.has(random_new_key) == true:
				random_new_key = str(randi_range(1,100000))

			
			
			var start_stack = ItemDic.norm_items[str(nega_add_target[x])]["start_stack"]
			
			mainscreen.full_deck[random_new_key] = {
				"index": int(nega_add_target[x]),
				"stack": start_stack,
				"tags": {},
				"level": 0
				
			}
			
			mainscreen.current_remaining_deck[random_new_key] = {
				"index": int(nega_add_target[x]),
				"stack": start_stack,
				"tags": {},
				"level": 0
			}
			
			
			mainscreen.tuto_nega_dictkey = random_new_key
		
		
		random_new_key = str(randi_range(1,100000))
		
		for x in posi_add_target.size():
			
			while mainscreen.full_deck.has(random_new_key) == true:
				random_new_key = str(randi_range(1,100000))

			var start_stack = ItemDic.norm_items[str(posi_add_target[x])]["start_stack"]

			mainscreen.full_deck[random_new_key] = {
				"index": int(posi_add_target[x]),
				"stack": start_stack,
				"tags": {},
				"level": 0
			}
			mainscreen.current_remaining_deck[random_new_key] = {
				"index": int(posi_add_target[x]),
				"stack": start_stack,
				"tags": {},
				"level": 0
			}
			
			mainscreen.tuto_posi_dictkey = random_new_key
		
		
		mainscreen.cards_selected_prevday = nega_add_target.size() + posi_add_target.size()
		
		slot_1.visible = false
		slot_1_button.disabled = true
		slot_2_button.disabled = true
		slot_3_button.disabled = true
		slot_4_button.disabled = true
		slot_5_button.disabled = true
		slot_6_button.disabled = true
		
		reroll_shop_button.disabled = true
		reroll_shop_button.modulate = Color(0.5, 0.5, 0.5, 1)
		
		#if mainscreen.difficulty > 0:
		if SaveNum.current_char == 3 or mainscreen.all_passive_indexes.has(10011) == true or (SaveNum.current_char == 11 and mainscreen.cus_can_skip_card_sel == true):
			confirm_panel.modulate = Color(1, 1, 1, 1)
			confirm_shine.visible = true
			confirm_button.disabled = false
			confirm_button.modulate = Color(1, 1, 1, 1)
			
		else:
			confirm_panel.modulate = Color(0.5, 0.5, 0.5, 1)
			confirm_shine.visible = false
			confirm_button.disabled = true
			confirm_button.modulate = Color(0.5, 0.5, 0.5, 1)
		
		#await get_tree().create_timer(0.2).timeout 
		
		shop_slots.visible = false
		
		birdmark_reward()
		
		_on_enter_shop_button_pressed()
		
		mainscreen.start_day_button.disabled = false
		#mainscreen.start_day_button_shine.visible = true
		pill_button_1.grab_focus()
		mainscreen.save()
		
	if mainscreen.tuto_current_step == 19:
		mainscreen.tuto_current_step += 1
		
#		buy_perk_button.disabled = true
#		buy_perk_button.modulate = Color(0.5, 0.5, 0.5, 1)
#
		select_upgrade_card.disabled = true
		mainscreen.start_day_button.disabled = true
		mainscreen.start_day_button_shine.visible = false
		
		
@onready var reroll_shop_button = $Shop/RerollShop/RerollShopButton

@onready var confirm_node = $Shop/ConfirmNode
@onready var new_cards_button = $Shop/ShopChoice/ConfirmNode2/NewCardsButton

@onready var select_card_pool = $Shop/SelectCardPool

@onready var pool_choice_1 = $Shop/SelectCardPool/PoolChoice1
@onready var pool_choice_1_button = $Shop/SelectCardPool/PoolChoice1/hold1/PoolChoice1Button
@onready var pool_1_thumbnail = $Shop/SelectCardPool/PoolChoice1/hold1/PoolChoice1Button/Pool1Thumbnail
@onready var pool_1_title = $Shop/SelectCardPool/PoolChoice1/hold1/PoolChoice1Button/Pool1Title
@onready var pool_1_desc = $Shop/SelectCardPool/PoolChoice1/hold1/PoolChoice1Button/Pool1Desc

@onready var pt_holder_1 = $Shop/SelectCardPool/PoolChoice1/PTHolder1
@onready var pool_tooltip = $Shop/SelectCardPool/PoolChoice1/PTHolder1/PoolTooltip
@onready var pool_tooltip_descbox = $Shop/SelectCardPool/PoolChoice1/PTHolder1/PoolTooltip/TooltipTitleHolder/PoolTooltipDescbox
@onready var pool_tooltip_desc = $Shop/SelectCardPool/PoolChoice1/PTHolder1/PoolTooltip/PoolTooltipDesc



@onready var pool_choice_2 = $Shop/SelectCardPool/PoolChoice2
@onready var pool_choice_2_button = $Shop/SelectCardPool/PoolChoice2/Control2/PoolChoice2Button
@onready var pool_2_thumbnail = $Shop/SelectCardPool/PoolChoice2/Control2/PoolChoice2Button/Pool2Thumbnail
@onready var pool_2_title = $Shop/SelectCardPool/PoolChoice2/Control2/PoolChoice2Button/Pool2Title
@onready var pool_2_desc = $Shop/SelectCardPool/PoolChoice2/Control2/PoolChoice2Button/Pool2Desc
@onready var pt_holder_2 = $Shop/SelectCardPool/PoolChoice2/PTHolder2
@onready var pool_tooltip_2 = $Shop/SelectCardPool/PoolChoice2/PTHolder2/PoolTooltip2
@onready var pool_tooltip_descbox_2 = $Shop/SelectCardPool/PoolChoice2/PTHolder2/PoolTooltip2/TooltipTitleHolder/PoolTooltipDescbox2
@onready var pool_tooltip_desc_2 = $Shop/SelectCardPool/PoolChoice2/PTHolder2/PoolTooltip2/PoolTooltipDesc2



var spawned_card_pool : Array



func load_card_pool_selection():
	if mainscreen.enable_flash == true:
		mainscreen.ap.play("shop_trigger_off")
	else:
		mainscreen.ap.play("shop_trigger_off_noflash")
	mainscreen.skill_sel_audio.play()
	
	pool_1_thumbnail.texture = ItemDic.type_data[pool_index1]["thumbnail"]
	pool_1_title.text = "[right]" + tr(ItemDic.type_data[pool_index1]["name"])
	pool_1_desc.text = tr("[right]ADD TO SHOP:\n xxx TYPE CARDS")
	if mainscreen.portrait_id == 7 or (mainscreen.cus_all_pool == true): 
		pool_1_desc.text = tr("[right]YOU ARE OFFERED A GIFT:\nNEW PILL")
	pool_1_desc.text = pool_1_desc.text.replace("xxx", tr(ItemDic.type_data[pool_index1]["short_name"]))
	
	
	var tempstring = tr(ItemDic.type_data[pool_index1]["specialty"])
	
	
	pool_tooltip_desc.text = mainscreen.format_text(tempstring)

	pool_tooltip_descbox.size.y = pool_tooltip_desc.get_content_height() + 15
	pool_tooltip.size.y = pool_tooltip_descbox.size.y + 15
	
	pt_holder_1.position = Vector2(-91,-56)
	
	
	pool_2_title.text = "[right]" + tr(ItemDic.type_data[pool_index2]["name"])
	pool_2_thumbnail.texture = ItemDic.type_data[pool_index2]["thumbnail"]
	
	pool_2_desc.text = tr("[right]ADD TO SHOP:\n xxx TYPE CARDS")
	if mainscreen.portrait_id == 7 or (mainscreen.cus_all_pool == true): 
		pool_2_desc.text = tr("[right]YOU ARE OFFERED A GIFT:\nNEW PILL")
		
	pool_2_desc.text = pool_2_desc.text.replace("xxx", tr(ItemDic.type_data[pool_index2]["short_name"]))
	
	
	
	tempstring = tr(ItemDic.type_data[pool_index2]["specialty"])
	
	pool_tooltip_desc_2.text = mainscreen.format_text(tempstring)

	pool_tooltip_descbox_2.size.y = pool_tooltip_desc_2.get_content_height() + 15
	pool_tooltip_2.size.y = pool_tooltip_descbox_2.size.y + 15
	
	pt_holder_2.position = Vector2(328,106)
	
	adjust_font_size(pool_1_title, 24, 8, 13)
	adjust_font_size(pool_2_title, 24, 8, 13)
	
	adjust_font_size_2_line(pool_1_desc, 16, 8, 56)
	adjust_font_size_2_line(pool_2_desc, 16, 8, 56)
	
	
	select_card_pool.visible = true
	pool_choice_1_button.grab_focus()
	
	


@onready var select_delete_pool = $Shop/SelectDeletePool


@onready var delete_pool_1_thumbnail = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice1/hold1/DeletePool1Button/DeletePool1Thumbnail

@onready var delete_pt_holder_1 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice1/DeletePTHolder1
@onready var pool_delete_tooltip_1 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice1/DeletePTHolder1/PoolDeleteTooltip1
@onready var pool_delete_tooltip_descbox_1 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice1/DeletePTHolder1/PoolDeleteTooltip1/TooltipTitleHolder/PoolDeleteTooltipDescbox1
@onready var delete_pool_tooltip_desc_1 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice1/DeletePTHolder1/PoolDeleteTooltip1/DeletePoolTooltipDesc1
@onready var delete_pool_1_button = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice1/hold1/DeletePool1Button


@onready var delete_pool_2_button = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice2/hold1/DeletePool2Button
@onready var delete_pool_2_thumbnail = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice2/hold1/DeletePool2Button/DeletePool2Thumbnail
@onready var delete_pt_holder_2 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice2/DeletePTHolder2
@onready var pool_delete_tooltip_2 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice2/DeletePTHolder2/PoolDeleteTooltip2
@onready var pool_delete_tooltip_descbox_2 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice2/DeletePTHolder2/PoolDeleteTooltip2/TooltipTitleHolder/PoolDeleteTooltipDescbox2
@onready var delete_pool_tooltip_desc_2 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice2/DeletePTHolder2/PoolDeleteTooltip2/DeletePoolTooltipDesc2

@onready var delete_pool_3_button = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice3/hold1/DeletePool3Button
@onready var delete_pool_3_thumbnail = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice3/hold1/DeletePool3Button/DeletePool3Thumbnail
@onready var delete_pt_holder_3 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice3/DeletePTHolder3
@onready var pool_delete_tooltip_3 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice3/DeletePTHolder3/PoolDeleteTooltip3
@onready var pool_delete_tooltip_descbox_3 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice3/DeletePTHolder3/PoolDeleteTooltip3/TooltipTitleHolder/PoolDeleteTooltipDescbox3
@onready var delete_pool_tooltip_desc_3 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice3/DeletePTHolder3/PoolDeleteTooltip3/DeletePoolTooltipDesc3

@onready var delete_pool_4_button = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice4/hold1/DeletePool4Button
@onready var delete_pool_4_thumbnail = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice4/hold1/DeletePool4Button/DeletePool4Thumbnail
@onready var delete_pt_holder_4 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice4/DeletePTHolder4
@onready var pool_delete_tooltip_4 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice4/DeletePTHolder4/PoolDeleteTooltip4
@onready var pool_delete_tooltip_descbox_4 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice4/DeletePTHolder4/PoolDeleteTooltip4/TooltipTitleHolder/PoolDeleteTooltipDescbox4
@onready var delete_pool_tooltip_desc_4 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice4/DeletePTHolder4/PoolDeleteTooltip4/DeletePoolTooltipDesc4

@onready var delete_pool_choice_5 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice5
@onready var delete_pool_5_button = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice5/hold1/DeletePool5Button
@onready var delete_pool_5_thumbnail = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice5/hold1/DeletePool5Button/DeletePool5Thumbnail
@onready var delete_pt_holder_5 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice5/DeletePTHolder5
@onready var pool_delete_tooltip_5 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice5/DeletePTHolder5/PoolDeleteTooltip5
@onready var pool_delete_tooltip_descbox_5 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice5/DeletePTHolder5/PoolDeleteTooltip5/TooltipTitleHolder/PoolDeleteTooltipDescbox5
@onready var delete_pool_tooltip_desc_5 = $Shop/SelectDeletePool/HBoxContainer/DeletePoolChoice5/DeletePTHolder5/PoolDeleteTooltip5/DeletePoolTooltipDesc5


@onready var h_box_container = $Shop/SelectDeletePool/HBoxContainer


func load_delete_pool_screen():
	if mainscreen.enable_flash == true:
		mainscreen.ap.play("shop_trigger_off")
	else:
		mainscreen.ap.play("shop_trigger_off_noflash")
	mainscreen.skill_sel_audio.play()
	
	var target_id = str(mainscreen.id_pool[0])
	delete_pool_1_thumbnail.texture = ItemDic.type_data[target_id]["thumbnail"]
	
	var tempstring = tr("REMOVE xxx TYPE CARDS FROM THE SHOP.")
	tempstring = tempstring.replace("xxx", tr(ItemDic.type_data[target_id]["short_name"]))
	
	delete_pool_tooltip_desc_1.text = mainscreen.format_text(tempstring)

	pool_delete_tooltip_descbox_1.size.y = delete_pool_tooltip_desc_1.get_content_height() + 15
	pool_delete_tooltip_1.size.y = pool_delete_tooltip_descbox_1.size.y + 15
	
	
	
	target_id = str(mainscreen.id_pool[1])
	delete_pool_2_thumbnail.texture = ItemDic.type_data[target_id]["thumbnail"]
	
	tempstring = tr("REMOVE xxx TYPE CARDS FROM THE SHOP.")
	tempstring = tempstring.replace("xxx", tr(ItemDic.type_data[target_id]["short_name"]))
	
	delete_pool_tooltip_desc_2.text = mainscreen.format_text(tempstring)

	pool_delete_tooltip_descbox_2.size.y = delete_pool_tooltip_desc_2.get_content_height() + 15
	pool_delete_tooltip_2.size.y = pool_delete_tooltip_descbox_2.size.y + 15
	
	
	target_id = str(mainscreen.id_pool[2])
	delete_pool_3_thumbnail.texture = ItemDic.type_data[target_id]["thumbnail"]
	
	tempstring = tr("REMOVE xxx TYPE CARDS FROM THE SHOP.")
	tempstring = tempstring.replace("xxx", tr(ItemDic.type_data[target_id]["short_name"]))
	
	delete_pool_tooltip_desc_3.text = mainscreen.format_text(tempstring)

	pool_delete_tooltip_descbox_3.size.y = delete_pool_tooltip_desc_3.get_content_height() + 15
	pool_delete_tooltip_3.size.y = pool_delete_tooltip_descbox_3.size.y + 15
	
	
	target_id = str(mainscreen.id_pool[3])
	delete_pool_4_thumbnail.texture = ItemDic.type_data[target_id]["thumbnail"]
	
	tempstring = tr("REMOVE xxx TYPE CARDS FROM THE SHOP.")
	tempstring = tempstring.replace("xxx", tr(ItemDic.type_data[target_id]["short_name"]))
	
	delete_pool_tooltip_desc_4.text = mainscreen.format_text(tempstring)

	pool_delete_tooltip_descbox_4.size.y = delete_pool_tooltip_desc_4.get_content_height() + 15
	pool_delete_tooltip_4.size.y = pool_delete_tooltip_descbox_4.size.y + 15
	
	
	if mainscreen.id_pool.size() == 5:
		delete_pool_choice_5.visible = true
		h_box_container.add_theme_constant_override("separation", 135)
		target_id = str(mainscreen.id_pool[4])
		delete_pool_5_thumbnail.texture = ItemDic.type_data[target_id]["thumbnail"]
		
		tempstring = tr("REMOVE xxx TYPE CARDS FROM THE SHOP.")
		tempstring = tempstring.replace("xxx", tr(ItemDic.type_data[target_id]["short_name"]))
		
		delete_pool_tooltip_desc_5.text = mainscreen.format_text(tempstring)

		pool_delete_tooltip_descbox_5.size.y = delete_pool_tooltip_desc_5.get_content_height() + 15
		pool_delete_tooltip_5.size.y = pool_delete_tooltip_descbox_5.size.y + 15
		
		
	
	
	select_delete_pool.visible = true
	delete_pool_1_button.grab_focus()
	
	
@onready var confirm_pool_button = $Shop/SelectCardPool/ConfirmPool/ConfirmPoolButton
@onready var confirm_pool_shine = $Shop/SelectCardPool/ConfirmPool/ConfirmPoolButton/ConfirmPoolShine

@onready var delete_confirm_pool_button = $Shop/SelectDeletePool/ConfirmPool/DeleteConfirmPoolButton
@onready var delete_confirm_pool_shine = $Shop/SelectDeletePool/ConfirmPool/DeleteConfirmPoolButton/DeleteConfirmPoolShine

var selected_pool:
	set(value):
		selected_pool = value
		
		if selected_pool == null:
			confirm_pool_button.disabled = true
			confirm_pool_shine.visible = false
			delete_confirm_pool_button.disabled = true
			delete_confirm_pool_shine.visible = false
			
		else:
			confirm_pool_button.disabled = false
			confirm_pool_shine.visible = true
			delete_confirm_pool_button.disabled = false
			delete_confirm_pool_shine.visible = true
			






func _on_pool_choice_1_button_toggled(button_pressed):
	
	if button_pressed == true:
		click_sfx.play()
		
		
		pool_choice_2_button.button_pressed = false
		selected_pool = int(pool_index1)
		
		pool_choice_1_button.modulate = Color.html("ffffff")
	
	else:
		pool_choice_1_button.modulate = Color.html("7e7e7e")
		
		if pool_choice_2_button.button_pressed == false:
			click_sfx.play()
			selected_pool = null
			

func _on_pool_choice_2_button_toggled(button_pressed):
	if button_pressed == true:
		click_sfx.play()
		
		
		pool_choice_1_button.button_pressed = false
		selected_pool = int(pool_index2)
		pool_choice_2_button.modulate = Color.html("ffffff")
	
	
	else:
		pool_choice_2_button.modulate = Color.html("7e7e7e")
		
		if pool_choice_1_button.button_pressed == false:
			click_sfx.play()
			selected_pool = null
		


func _on_delete_pool_1_button_toggled(button_pressed):
	if button_pressed == true:
		click_sfx.play()
		
		
		delete_pool_2_button.button_pressed = false
		delete_pool_3_button.button_pressed = false
		delete_pool_4_button.button_pressed = false
		
		delete_pool_1_button.modulate = Color.html("ffffff")
		selected_pool = int(mainscreen.id_pool[0])
		
		
		
		
		
	
	
	else:
		if delete_pool_2_button.button_pressed == false or delete_pool_3_button.button_pressed == false or delete_pool_4_button.button_pressed == false:
			click_sfx.play()
			selected_pool = null
			
		delete_pool_1_button.modulate = Color.html("7e7e7e")
		
		
		



func _on_delete_pool_2_button_toggled(button_pressed):
	if button_pressed == true:
		click_sfx.play()
		
		
		delete_pool_1_button.button_pressed = false
		delete_pool_3_button.button_pressed = false
		delete_pool_4_button.button_pressed = false
		delete_pool_5_button.button_pressed = false
		
		delete_pool_2_button.modulate = Color.html("ffffff")
		selected_pool = int(mainscreen.id_pool[1])
		
		
		
	
	else:
		if delete_pool_1_button.button_pressed == false or delete_pool_3_button.button_pressed == false or delete_pool_4_button.button_pressed == false or delete_pool_5_button.button_pressed == false:
			selected_pool = null
			click_sfx.play()
			
		delete_pool_2_button.modulate = Color.html("7e7e7e")
		

func _on_delete_pool_3_button_toggled(button_pressed):
	if button_pressed == true:
		click_sfx.play()
		
		delete_pool_1_button.button_pressed = false
		delete_pool_2_button.button_pressed = false
		delete_pool_4_button.button_pressed = false
		delete_pool_5_button.button_pressed = false
		
		delete_pool_3_button.modulate = Color.html("ffffff")
		selected_pool = int(mainscreen.id_pool[2])
		
		
		
		
		
	
	
	else:
		if delete_pool_1_button.button_pressed == false or delete_pool_2_button.button_pressed == false or delete_pool_4_button.button_pressed == false or delete_pool_5_button.button_pressed == false:
			selected_pool = null
			click_sfx.play()
			
		delete_pool_3_button.modulate = Color.html("7e7e7e")
		
func _on_delete_pool_4_button_toggled(button_pressed):
	if button_pressed == true:
		click_sfx.play()
		
		
		delete_pool_1_button.button_pressed = false
		delete_pool_2_button.button_pressed = false
		delete_pool_3_button.button_pressed = false
		delete_pool_5_button.button_pressed = false
		
		delete_pool_4_button.modulate = Color.html("ffffff")
		selected_pool = int(mainscreen.id_pool[3])
		
		
		
	
	else:
		if delete_pool_1_button.button_pressed == false or delete_pool_2_button.button_pressed == false or delete_pool_3_button.button_pressed == false or delete_pool_5_button.button_pressed == false: 
			selected_pool = null
			click_sfx.play()
			
		delete_pool_4_button.modulate = Color.html("7e7e7e")
		


func _on_delete_pool_5_button_toggled(button_pressed):
	if button_pressed == true:
		click_sfx.play()
		
		
		delete_pool_1_button.button_pressed = false
		delete_pool_2_button.button_pressed = false
		delete_pool_3_button.button_pressed = false
		delete_pool_4_button.button_pressed = false
		
		delete_pool_5_button.modulate = Color.html("ffffff")
		selected_pool = int(mainscreen.id_pool[4])
		
		
		
	
	else:
		if delete_pool_1_button.button_pressed == false or delete_pool_2_button.button_pressed == false or delete_pool_3_button.button_pressed == false or delete_pool_4_button.button_pressed == false:
			selected_pool = null
			click_sfx.play()
			
		delete_pool_5_button.modulate = Color.html("7e7e7e")
		



func _on_pool_choice_1_button_mouse_entered():
	
	
	pool_choice_1_button.modulate = Color.html("ffffff")
	pool_tooltip.visible = true
	
	

func _on_pool_choice_1_button_mouse_exited():
	if pool_choice_1_button.button_pressed == false:
		pool_choice_1_button.modulate = Color.html("7e7e7e")
	
	pool_tooltip.visible = false


func _on_delete_pool_1_button_mouse_entered():
	delete_pool_1_button.modulate = Color.html("ffffff")
	pool_delete_tooltip_1.visible = true


func _on_delete_pool_1_button_mouse_exited():
	if delete_pool_1_button.button_pressed == false:
		delete_pool_1_button.modulate = Color.html("7e7e7e")
	
	pool_delete_tooltip_1.visible = false


func _on_delete_pool_2_button_mouse_entered():
	delete_pool_2_button.modulate = Color.html("ffffff")
	pool_delete_tooltip_2.visible = true


func _on_delete_pool_2_button_mouse_exited():
	if delete_pool_2_button.button_pressed == false:
		delete_pool_2_button.modulate = Color.html("7e7e7e")
	
	pool_delete_tooltip_2.visible = false


func _on_delete_pool_3_button_mouse_entered():
	delete_pool_3_button.modulate = Color.html("ffffff")
	pool_delete_tooltip_3.visible = true


func _on_delete_pool_3_button_mouse_exited():
	if delete_pool_3_button.button_pressed == false:
		delete_pool_3_button.modulate = Color.html("7e7e7e")
	
	pool_delete_tooltip_3.visible = false


func _on_delete_pool_4_button_mouse_entered():
	delete_pool_4_button.modulate = Color.html("ffffff")
	pool_delete_tooltip_4.visible = true


func _on_delete_pool_4_button_mouse_exited():
	if delete_pool_4_button.button_pressed == false:
		delete_pool_4_button.modulate = Color.html("7e7e7e")
	
	pool_delete_tooltip_4.visible = false



func _on_delete_pool_5_button_mouse_entered():
	delete_pool_5_button.modulate = Color.html("ffffff")
	pool_delete_tooltip_5.visible = true


func _on_delete_pool_5_button_mouse_exited():
	if delete_pool_5_button.button_pressed == false:
		delete_pool_5_button.modulate = Color.html("7e7e7e")
	
	pool_delete_tooltip_5.visible = false




func _on_pool_choice_2_button_mouse_entered():
	pool_choice_2_button.modulate = Color.html("ffffff")
	pool_tooltip_2.visible = true


func _on_pool_choice_2_button_mouse_exited():
	if pool_choice_2_button.button_pressed == false:
		pool_choice_2_button.modulate = Color.html("7e7e7e")
	pool_tooltip_2.visible = false

signal wipe_done

func wipe_pool_preview():
	for x in pool_h_box_container.get_children():
		if x.name != "PoolIcon0":
			x.free()
			
	
	#wipe_done.emit()
@onready var pool_gift_ani = $Shop/SelectCardPool/PoolGift/PoolGiftAni


@onready var gift_pill_thumbnail_1 = $Shop/SelectCardPool/PoolGift/Control/PoolGiftFrame/GiftPillSlot1/GiftPillThumbnail1
@onready var gift_pill_tooltip_uni = $Shop/SelectCardPool/PoolGift/GiftPillTooltipUni

@onready var gift_pill_tooltip_name_1 = $Shop/SelectCardPool/PoolGift/GiftPillTooltipUni/GiftPillTooltipName1
@onready var gift_pill_tooltip_desc_1 = $Shop/SelectCardPool/PoolGift/GiftPillTooltipUni/GiftPillTooltipDesc1

@onready var gift_pill_desc_tooltip_frame_1 = $Shop/SelectCardPool/PoolGift/GiftPillTooltipUni/TooltipTitleHolder/GiftPillDescTooltipFrame1

func _on_confirm_pool_button_pressed():
	if mainscreen.today_rework_day == 1:
		gift_pill_id = int(PillsDic.norm_item_pool.pick_random())
		gift_pill_thumbnail_1.texture = PillsDic.norm_items[str(gift_pill_id)]["thumbnail"]
	
	else:
		gift_pill_id = int(PillsDic.rare_pill_pool.pick_random())
		gift_pill_thumbnail_1.texture = PillsDic.norm_items[str(gift_pill_id)]["thumbnail"]
	
	
	pool_gift_ani.speed_scale = 1 / Engine.time_scale
	pool_gift_ani.play("PoolGiftTransition")
	
	refund_token = 10
	
	confirm_label_discard_gift.text = tr("[center]SKIP") + "\n(+" + str(refund_token) + tr(" TOKENS") + ")"

	event_fin_audio.play()

			

var gift_pill_id = 0
@onready var gift_tooltip_pos = $Shop/SelectCardPool/PoolGift/Control/PoolGiftFrame/GiftPillSlot1/GiftPillButton1/GiftTooltipPos


func _on_gift_pill_button_1_mouse_entered():
	if gift_pill_id != null:
		gift_pill_tooltip_uni.global_position = gift_tooltip_pos.global_position
		gift_pill_tooltip_uni.visible = true
		gift_pill_tooltip_name_1.text = "[b]" + tr(str(PillsDic.norm_items[str(gift_pill_id)]["name"]))
		

		
		
		var c = Callable(PillsDic, "setup_desc_" + str(gift_pill_id))
		gift_pill_tooltip_desc_1.text = c.call(mainscreen, self)
		gift_pill_tooltip_desc_1.text = mainscreen.format_text(gift_pill_tooltip_desc_1.text)
		gift_pill_tooltip_desc_1.text = await mainscreen.wrap_text(gift_pill_tooltip_desc_1)

		gift_pill_desc_tooltip_frame_1.size.y = gift_pill_tooltip_desc_1.get_content_height() + 18
		gift_pill_tooltip_uni.size.y = gift_pill_desc_tooltip_frame_1.size.y + 58
		#pill_tooltip.global_position.y = self.global_position.y - (pill_tooltip.size.y + 10)



func _on_gift_pill_button_1_mouse_exited():
	gift_pill_tooltip_uni.visible = false
	
	

func update_pill_gift_collection():
		
	if FileAccess.file_exists("user://savegame0.save") == true:
		
		var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
		
		var global_parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		global_save_data.close()
		
		var seen_checker : Array[int]# = global_parsed_save["seen_pills"].duplicate()
		
		
		for x in global_parsed_save["seen_pills"]:
			seen_checker += [int(x)]
		
		
		if mainscreen.portrait_id == 7 or (mainscreen.cus_all_pool == true):
			if seen_checker.has(int(pool_index1) - 1000) == false:
				global_parsed_save["seen_pills"] += [int(pool_index1) - 1000]
			if seen_checker.has(int(pool_index2) - 1000) == false:
				global_parsed_save["seen_pills"] += [int(pool_index2) - 1000]
				
				
		else:
			if seen_checker.has(int(gift_pill_id)) == false:
				global_parsed_save["seen_pills"] += [int(gift_pill_id)]
		
		
		
		var jsonstring = JSON.stringify(global_parsed_save)

		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
		save_file.store_string(jsonstring)  # Writes your clean JSON
		save_file.close()
	
	
	
func _on_confirm_gift_pool_button_pressed():
	if mainscreen.portrait_id == 7 or (mainscreen.cus_all_pool == true):	
		update_pill_gift_collection()
		
		if selected_pool != null and mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
			event_fin_audio.play()
			
			mainscreen.add_new_pill(int(selected_pool) - 1000)
			
			if mainscreen.today_rework_day == 1:
				mainscreen.start_day_button.disabled = false
				mainscreen.on_day_start()
			
			else:
				pool_already_sel = true
				select_card_pool.visible = false
				_on_reroll_shop_pressed(true)
				_on_new_cards_button_pressed()
				
				wipe_pool_preview()
				setup_card_pool_display()
		
		else:
			nobuy_sfx.play()
			
			
	else:
		update_pill_gift_collection()
		
		if mainscreen.all_pill_indexes.size() < mainscreen.max_pill:
			event_fin_audio.play()
			mainscreen.add_new_pill(int(gift_pill_id))
			
			if mainscreen.today_rework_day == 1:
				if selected_pool < 999:
					mainscreen.id_pool += [selected_pool]
				mainscreen.start_day_button.disabled = false
				mainscreen.on_day_start()
				
			else:
				pool_already_sel = true
				select_card_pool.visible = false
				if selected_pool < 999:
					mainscreen.id_pool += [selected_pool]
				_on_reroll_shop_pressed(true)
				_on_new_cards_button_pressed()
				
				
				wipe_pool_preview()
				
				#await wipe_done
				
				setup_card_pool_display()
#			indexpill1 = PillsDic.norm_items.keys().pick_random()
#
#			var loopbreaker = 0
#			while loopbreaker <= 999 and (current_pills_indexes.has(index4) == true):# or mainscreen.all_passive_indexes.has(int(index4)) == true):
#				index4 = PillsDic.norm_items.keys().pick_random()
#				loopbreaker += 1
#
#			if loopbreaker == 1000:
#				index4 = 0
#			loopbreaker = 0
#
#			current_pills_indexes += [index4]
#			pill_thumbnail.texture = PillsDic.norm_items[str(index4)]["thumbnail"]
#			pill_price.text = "[center]" + str(PillsDic.norm_items[str(index4)]["cost"] * mainscreen.shop_price_mult)+ " GOLD"
#
		
				
		else:
			nobuy_sfx.play()
			
			
	
	


func _on_discard_gift_pool_button_pressed():
	
	update_pill_gift_collection()
	
	event_fin_audio.play()
	pool_already_sel = true
	
	mainscreen.tokens += refund_token
	
	if mainscreen.today_rework_day == 1:
		if selected_pool != null and selected_pool < 999:
			mainscreen.id_pool += [selected_pool]
		mainscreen.start_day_button.disabled = false
		mainscreen.on_day_start()

	else:
		select_card_pool.visible = false
		if selected_pool != null and selected_pool < 999:
			mainscreen.id_pool += [selected_pool]
		_on_reroll_shop_pressed(true)
		_on_new_cards_button_pressed()
		
		
		wipe_pool_preview()
	
	#await wipe_done
	
	setup_card_pool_display()
	


func _on_delete_confirm_pool_button_pressed():
	
	event_fin_audio.play()
	pool_already_sel = true
	select_delete_pool.visible = false
	mainscreen.id_pool.erase(selected_pool)
	
	mainscreen.rebuild_pool()
	
	_on_reroll_shop_pressed(true)
	_on_new_cards_button_pressed()
	
	
	wipe_pool_preview()
	
	#await wipe_done
	
	setup_card_pool_display()
	
	
	
func _on_new_cards_button_pressed():

		
		if mainscreen.enable_flash == true:
			mainscreen.ap.play("shop_trigger_off")
		else:
			mainscreen.ap.play("shop_trigger_off_noflash")
		mainscreen.skill_sel_audio.play()
		#mainscreen.tokens += 5
		
		shop_slots.visible = true
		shop_choice.visible = false
		
		confirm_button.visible = true
		#confirm_node.visible = true
		
		#commands_panel.visible = true
		removal_panel.visible = true
		
		nega_card_panel.visible = true
		posi_card_panel.visible = true
		
		slot_1.visible = true
		slot_2.visible = true
		slot_3.visible = true
		
		slot_4.visible = true
		slot_5.visible = true
		slot_6.visible = true
		reroll_shop.visible = true
		confirm_panel.visible = true
		confirm_button.visible = true
		
		#mainscreen.remaining_rare_reroll -= 1
		
		if mainscreen.remaining_rare_reroll <= 0:
			_on_reroll_rare_shop_pressed()
		else:
			rare_reroll_tag.text = tr("[center]RARE UPGRADES IN ") + str(mainscreen.remaining_rare_reroll) + tr(" REROLLS")
			
#		passive_slot_1.visible = false
#		passive_slot_2.visible = false
#		passive_slot_3.visible = false
		passives_panel.visible = false
		
		mainscreen.start_day_button.disabled = true
		mainscreen.start_day_button_shine.visible = false



@onready var real_shop = $Shop/RealShop


@onready var enter_shop_button = $Shop/ShopChoice/ConfirmNode/EnterShopButton

var perk_1_price : float:
	set(value):
		perk_1_price = value
		perk_1_price = roundi(perk_1_price)
var perk_2_price : float:
	set(value):
		perk_2_price = value
		perk_2_price = roundi(perk_2_price)

@onready var real_shop_reroll_text = $Shop/RealShop/RealShopUI/ShopReroll/RealShopRerollText

var realshop_reroll_cost = 10:
	set(value):
		realshop_reroll_cost = value
		real_shop_reroll_text.text = "[center]" + str(realshop_reroll_cost) + tr(" TOKENS")

func reroll_perks():

	slot_p_1_button.disabled = false
	slot_p_2_button.disabled = false
	#buy_perk_button.disabled = false
	
	var c
	var approved
	var loopbreaker = 0
	
	current_passive_indexes.clear()
	
	var norm_spawn_pool = []
	var rare_spawn_pool = []
	var legend_spawn_pool = []
	
	for x in PassiveDic.norm_pool:
		c = Callable(PassiveDic, "can_be_spawned_" + str(x))
		approved = c.call(mainscreen)
		
		if approved == true:
			norm_spawn_pool += [x]
	
	for x in PassiveDic.rare_pool:
		c = Callable(PassiveDic, "can_be_spawned_" + str(x))
		approved = c.call(mainscreen)
		
		if approved == true:
			rare_spawn_pool += [x]
			
	for x in PassiveDic.legendary_pool:
		c = Callable(PassiveDic, "can_be_spawned_" + str(x))
		approved = c.call(mainscreen)
		
		if approved == true:
			legend_spawn_pool += [x]
			
	#slot1
	if mainscreen.rare_shop_chance*1.6 < randi_range(1,100):
		if norm_spawn_pool.size() > 0:
			indexp1 = norm_spawn_pool.pick_random()
			norm_spawn_pool.erase(indexp1)
		else:
			indexp1 = PassiveDic.norm_pool.pick_random()
		
	elif randi_range(1,4) != 1: 
		if rare_spawn_pool.size() > 0:
			indexp1 = rare_spawn_pool.pick_random()
			rare_spawn_pool.erase(indexp1)
		else:
			indexp1 = PassiveDic.norm_pool.pick_random()
		
	else:
		if legend_spawn_pool.size() > 0:
			indexp1 = legend_spawn_pool.pick_random()
			legend_spawn_pool.erase(indexp1)
		else:
			indexp1 = PassiveDic.norm_pool.pick_random()
			
	#slot2
	if mainscreen.rare_shop_chance*1.6 < randi_range(1,100):
		if norm_spawn_pool.size() > 0:
			indexp2 = norm_spawn_pool.pick_random()
			norm_spawn_pool.erase(indexp2)
		else:
			indexp2 = PassiveDic.norm_pool.pick_random()
		
	elif randi_range(1,4) != 1: 
		if rare_spawn_pool.size() > 0:
			indexp2 = rare_spawn_pool.pick_random()
			rare_spawn_pool.erase(indexp2)
		else:
			indexp2 = PassiveDic.norm_pool.pick_random()
		
	else:
		if legend_spawn_pool.size() > 0:
			indexp2 = legend_spawn_pool.pick_random()
			legend_spawn_pool.erase(indexp2)
		else:
			indexp2 = PassiveDic.norm_pool.pick_random()
			
	#slot3
	if mainscreen.rare_shop_chance*1.6 < randi_range(1,100):
		if norm_spawn_pool.size() > 0:
			indexp3 = norm_spawn_pool.pick_random()
			norm_spawn_pool.erase(indexp3)
		else:
			indexp3 = PassiveDic.norm_pool.pick_random()
		
	elif randi_range(1,4) != 1: 
		if rare_spawn_pool.size() > 0:
			indexp3 = rare_spawn_pool.pick_random()
			rare_spawn_pool.erase(indexp3)
		else:
			indexp3 = PassiveDic.norm_pool.pick_random()
		
	else:
		if legend_spawn_pool.size() > 0:
			indexp3 = legend_spawn_pool.pick_random()
			legend_spawn_pool.erase(indexp3)
		else:
			indexp3 = PassiveDic.norm_pool.pick_random()
			
			
	
	slot_p_1_texture.texture = PassiveDic.norm_items[str(indexp1)]["thumbnail"]
	slot_p_2_texture.texture = PassiveDic.norm_items[str(indexp2)]["thumbnail"]
	slot_p_3_texture.texture = PassiveDic.norm_items[str(indexp3)]["thumbnail"]	
	
	perk_1_price = mainscreen.perk_buy_cost
	
	if PassiveDic.rare_pool.has(str(indexp1)):
		perk_1_price += 5
	
	elif PassiveDic.legendary_pool.has(str(indexp1)):
		perk_1_price += 10
	
	perk_price_text_1.text = tr("[center]") + str(perk_1_price) + tr(" TOKENS")
	
	
	perk_2_price = mainscreen.perk_buy_cost
	
	if PassiveDic.rare_pool.has(str(indexp2)):
		perk_2_price += 5
	
	elif PassiveDic.legendary_pool.has(str(indexp2)):
		perk_2_price += 10
	
	perk_price_text_2.text = tr("[center]") + str(perk_2_price) + tr(" TOKENS")
	
	setup_tooltip_ui()

func reroll_cursed_perks():
	slot_p_1_button.disabled = false
	slot_p_2_button.disabled = false
	#buy_perk_button.disabled = false
	
	var c
	var approved
	var loopbreaker = 0
	
	current_passive_indexes.clear()
	
	var spawn_pool = []
	
	for x in PassiveDic.cursed_pool:
		c = Callable(PassiveDic, "can_be_spawned_" + str(x))
		approved = c.call(mainscreen)
		
		if approved == true:
			spawn_pool += [x]

	
	if spawn_pool.size() > 0:
		indexp1 = spawn_pool.pick_random()
		spawn_pool.erase(indexp1)
	else:
		indexp1 = PassiveDic.cursed_pool.pick_random()
	
	
	if spawn_pool.size() > 0:
		indexp2 = spawn_pool.pick_random()
		spawn_pool.erase(indexp2)
	else:
		indexp2 = PassiveDic.cursed_pool.pick_random()
	
	
	if spawn_pool.size() > 0:
		indexp3 = spawn_pool.pick_random()
		spawn_pool.erase(indexp3)
	else:
		indexp3 = PassiveDic.cursed_pool.pick_random()

	
	slot_p_1_texture.texture = PassiveDic.norm_items[str(indexp1)]["thumbnail"]
	slot_p_2_texture.texture = PassiveDic.norm_items[str(indexp2)]["thumbnail"]
	slot_p_3_texture.texture = PassiveDic.norm_items[str(indexp3)]["thumbnail"]	
	
	perk_1_price = mainscreen.perk_buy_cost
	
	if PassiveDic.rare_pool.has(str(indexp1)):
		perk_1_price += 5
	
	elif PassiveDic.legendary_pool.has(str(indexp1)):
		perk_1_price += 10
	
	perk_price_text_1.text = tr("[center]") + str(perk_1_price) + tr(" TOKENS")
	
	
	perk_2_price = mainscreen.perk_buy_cost
	
	if PassiveDic.rare_pool.has(str(indexp2)):
		perk_2_price += 5
	
	elif PassiveDic.legendary_pool.has(str(indexp2)):
		perk_2_price += 10
	
	perk_price_text_2.text = tr("[center]") + str(perk_2_price) + tr(" TOKENS")
	
	setup_tooltip_ui()
	


func reroll_real_shop():
	
	slot_p_1_button.disabled = false
	slot_p_2_button.disabled = false
	buy_perk_button.disabled = false
	
	var c
	var approved
	var loopbreaker = 0
	
	current_passive_indexes.clear()
	
	if mainscreen.rare_shop_chance*1.6 < randi_range(1,100):
		indexp1 = PassiveDic.norm_pool.pick_random()
		c = Callable(PassiveDic, "can_be_spawned_" + str(indexp1))
		approved = c.call(mainscreen)
		
		while loopbreaker <= 999 and ((current_passive_indexes.has(indexp1) == true) or approved == false):# or mainscreen.all_passive_indexes.has(int(indexp1)) == true):
			indexp1 = PassiveDic.norm_pool.pick_random()
			loopbreaker += 1
			
			c = Callable(PassiveDic, "can_be_spawned_" + str(indexp1))
			approved = c.call(mainscreen)
		
			

		if loopbreaker == 1000:
			indexp1 = PassiveDic.norm_pool.pick_random()
		loopbreaker = 0

		current_passive_indexes += [indexp1]
		
	elif randi_range(1,4) != 1: 
		indexp1 = PassiveDic.rare_pool.pick_random()
		
		
		c = Callable(PassiveDic, "can_be_spawned_" + str(indexp1))
		approved = c.call(mainscreen)
		
		while loopbreaker <= 999 and ((current_passive_indexes.has(indexp1) == true) or approved == false):# or mainscreen.all_passive_indexes.has(int(indexp1)) == true):
			indexp1 = PassiveDic.rare_pool.pick_random()
			loopbreaker += 1
			c = Callable(PassiveDic, "can_be_spawned_" + str(indexp1))
			approved = c.call(mainscreen)

		if loopbreaker == 1000:
			indexp1 = PassiveDic.rare_pool.pick_random()
		loopbreaker = 0

		current_passive_indexes += [indexp1]
		
	else:
		indexp1 = PassiveDic.legendary_pool.pick_random()
		c = Callable(PassiveDic, "can_be_spawned_" + str(indexp1))
		approved = c.call(mainscreen)
		
		while loopbreaker <= 999 and ((current_passive_indexes.has(indexp1) == true) or approved == false):# or mainscreen.all_passive_indexes.has(int(indexp1)) == true):
			indexp1 = PassiveDic.legendary_pool.pick_random()
			loopbreaker += 1
			c = Callable(PassiveDic, "can_be_spawned_" + str(indexp1))
			approved = c.call(mainscreen)

		if loopbreaker == 1000:
			indexp1 = PassiveDic.legendary_pool.pick_random()
		loopbreaker = 0

		current_passive_indexes += [indexp1]
	

	if mainscreen.rare_shop_chance*1.6 < randi_range(1,100):
		indexp2 = PassiveDic.norm_pool.pick_random()
		c = Callable(PassiveDic, "can_be_spawned_" + str(indexp2))
		approved = c.call(mainscreen)
		
		while loopbreaker <= 999 and (approved == false or (current_passive_indexes.has(indexp2) == true)):# or mainscreen.all_passive_indexes.has(int(indexp2)) == true):
			indexp2 = PassiveDic.norm_pool.pick_random()
			loopbreaker += 1
			c = Callable(PassiveDic, "can_be_spawned_" + str(indexp2))
			approved = c.call(mainscreen)
			
		if loopbreaker == 1000:
			indexp2 = PassiveDic.norm_pool.pick_random()
		loopbreaker = 0

		current_passive_indexes += [indexp2]
		
	elif randi_range(1,4) != 1: 
		indexp2 = PassiveDic.rare_pool.pick_random()
		c = Callable(PassiveDic, "can_be_spawned_" + str(indexp2))
		approved = c.call(mainscreen)

		while loopbreaker <= 999 and ((current_passive_indexes.has(indexp2) == true) or approved == false):# or mainscreen.all_passive_indexes.has(int(indexp2)) == true):
			indexp2 = PassiveDic.rare_pool.pick_random()
			loopbreaker += 1
			c = Callable(PassiveDic, "can_be_spawned_" + str(indexp2))
			approved = c.call(mainscreen)

		if loopbreaker == 1000:
			indexp2 = PassiveDic.rare_pool.pick_random()
		loopbreaker = 0

		current_passive_indexes += [indexp2]
	
	else:
		indexp2 = PassiveDic.legendary_pool.pick_random()
		c = Callable(PassiveDic, "can_be_spawned_" + str(indexp2))
		approved = c.call(mainscreen)
		
		while loopbreaker <= 999 and ((current_passive_indexes.has(indexp2) == true) or approved == false):# or mainscreen.all_passive_indexes.has(int(indexp2)) == true):
			indexp2 = PassiveDic.legendary_pool.pick_random()
			loopbreaker += 1
			c = Callable(PassiveDic, "can_be_spawned_" + str(indexp2))
			approved = c.call(mainscreen)

		if loopbreaker == 1000:
			indexp2 = PassiveDic.legendary_pool.pick_random()
		loopbreaker = 0

		current_passive_indexes += [indexp2]
		
			
	if mainscreen.rare_shop_chance*1.6 < randi_range(1,100):
		indexp3 = PassiveDic.norm_pool.pick_random()
		c = Callable(PassiveDic, "can_be_spawned_" + str(indexp3))
		approved = c.call(mainscreen)
		
		while loopbreaker <= 999 and ((current_passive_indexes.has(indexp3) == true) or approved == false):# or mainscreen.all_passive_indexes.has(int(indexp3)) == true):
			indexp3 = PassiveDic.norm_pool.pick_random()
			loopbreaker += 1
			c = Callable(PassiveDic, "can_be_spawned_" + str(indexp3))
			approved = c.call(mainscreen)

		if loopbreaker == 1000:
			indexp3 = PassiveDic.norm_pool.pick_random()
		loopbreaker = 0

		current_passive_indexes += [indexp3]
	elif randi_range(1,4) != 1: 
		indexp3 = PassiveDic.rare_pool.pick_random()
		c = Callable(PassiveDic, "can_be_spawned_" + str(indexp3))
		approved = c.call(mainscreen)
		
		while loopbreaker <= 999 and ((current_passive_indexes.has(indexp3) == true) or approved == false):# or mainscreen.all_passive_indexes.has(int(indexp3)) == true):
			indexp3 = PassiveDic.rare_pool.pick_random()
			loopbreaker += 1
			c = Callable(PassiveDic, "can_be_spawned_" + str(indexp3))
			approved = c.call(mainscreen)
			
		if loopbreaker == 1000:
			indexp3 = PassiveDic.rare_pool.pick_random()
		loopbreaker = 0

		current_passive_indexes += [indexp3]
	else:
		indexp3 = PassiveDic.legendary_pool.pick_random()
		c = Callable(PassiveDic, "can_be_spawned_" + str(indexp3))
		approved = c.call(mainscreen)
		
		while loopbreaker <= 999 and ((current_passive_indexes.has(indexp3) == true) or approved == false):# or mainscreen.all_passive_indexes.has(int(indexp3)) == true):
			indexp3 = PassiveDic.legendary_pool.pick_random()
			loopbreaker += 1
			c = Callable(PassiveDic, "can_be_spawned_" + str(indexp3))
		approved = c.call(mainscreen)

		if loopbreaker == 1000:
			indexp3 = PassiveDic.legendary_pool.pick_random()
		loopbreaker = 0

		current_passive_indexes += [indexp3]

	
	slot_p_1_texture.texture = PassiveDic.norm_items[str(indexp1)]["thumbnail"]
	slot_p_2_texture.texture = PassiveDic.norm_items[str(indexp2)]["thumbnail"]
	slot_p_3_texture.texture = PassiveDic.norm_items[str(indexp3)]["thumbnail"]	
	
	perk_1_price = mainscreen.perk_buy_cost
	
	if PassiveDic.rare_pool.has(str(indexp1)):
		perk_1_price += 5
	
	elif PassiveDic.legendary_pool.has(str(indexp1)):
		perk_1_price += 10
	
	perk_price_text_1.text = tr("[center]") + str(perk_1_price) + tr(" TOKENS")
	
	
	perk_2_price = mainscreen.perk_buy_cost
	
	if PassiveDic.rare_pool.has(str(indexp2)):
		perk_2_price += 5
	
	elif PassiveDic.legendary_pool.has(str(indexp2)):
		perk_2_price += 10
	
	perk_price_text_2.text = tr("[center]") + str(perk_2_price) + tr(" TOKENS")

	
	
	#############
	### PILLS ###
	#############
	
	pill_button_1.disabled = false
	
	loopbreaker = 0
	current_pills_indexes.clear()
	current_pill_indexes.clear()
	
	indexpill1 = PillsDic.norm_item_pool.pick_random()
	
	c = Callable(PillsDic, "can_be_spawned_" + str(indexpill1))
	approved = c.call(mainscreen)
			
	while loopbreaker <= 999 and (prev_pill_index == indexpill1 or approved == false):
		indexpill1 = PillsDic.norm_item_pool.pick_random()
		c = Callable(PillsDic, "can_be_spawned_" + str(indexpill1))
		approved = c.call(mainscreen)
	
		loopbreaker += 1
#
#	if loopbreaker == 1000:
#		indexpill1 = "0"

	#slot6index = mainscreen.full_deck[str(index6)]["index"]
	loopbreaker = 0
	
	prev_pill_index = indexpill1
	current_pill_indexes += [indexpill1]	
	
	indexpill2 = PillsDic.norm_item_pool.pick_random()
	
	while loopbreaker <= 999 and (current_pill_indexes.has(indexpill2) == true):
		indexpill2 = PillsDic.norm_item_pool.pick_random()
		
		loopbreaker += 1
	
	if loopbreaker == 1000:
		indexpill2 = "0"
	
	#slot6index = mainscreen.full_deck[str(index6)]["index"]
	loopbreaker = 0
	
	current_pill_indexes += [indexpill2]	
		
	
	pill_thumbnail_1.texture = PillsDic.norm_items[str(indexpill1)]["thumbnail"]

	pill_price_1.text = tr("[center]xxx TOKENS")
	pill_price_1.text = pill_price_1.text.replace("xxx", str(mainscreen.pill_buy_cost))

	adjust_font_size(pill_price_1, 16, 8, 91)
	adjust_font_size(pill_price_2, 16, 8, 91)

func _on_enter_shop_button_pressed():
		if mainscreen.enable_flash == true:
			mainscreen.ap.play("shop_trigger_off")
		else:
			mainscreen.ap.play("shop_trigger_off_noflash")
		#mainscreen.skill_sel_audio.play()
		
		mainscreen.start_day_button.disabled = false	
		shop_choice.visible = false
		shop_slots.visible = false
		reroll_shop.visible = false
		confirm_button.visible = false
		
		real_shop.visible = true
		
		
		
		
		mainscreen.edit_target_skill = select_upgrade_card
		
@onready var select_upgrade_card = $Shop/RealShop/RealShopUI/ShopCardUpgrade/ShopSelectedCard/select_upgrade_card
	
func _on_select_upgrade_card_pressed():
	select_upgrade_card.text = ""
	


func _on_remove_selected_card_button_pressed():
	if select_upgrade_card.myindex != null:
		if mainscreen.tokens >= mainscreen.card_removal_cost:
			mainscreen.full_deck.erase(select_upgrade_card.mydictkey)
			
			if mainscreen.current_trash_deck.keys().has(select_upgrade_card.mydictkey):
				mainscreen.current_trash_deck.erase(select_upgrade_card.mydictkey)
				
			elif mainscreen.current_remaining_deck.keys().has(select_upgrade_card.mydictkey):
				mainscreen.current_remaining_deck.erase(select_upgrade_card.mydictkey)
			
			select_upgrade_card.disabled = true
			remove_selected_card_button.disabled = true
			upgrade_selected_card_button.disabled = true
			
			remove_selected_card_button.modulate = Color(0.5, 0.5, 0.5, 1)
			upgrade_selected_card_button.modulate = Color(0.5, 0.5, 0.5, 1)
			
			
			mainscreen.tokens -= mainscreen.card_removal_cost
			mainscreen.card_removal_cost *= 2
			buy_sfx.play()
			
			card_upgrade_cost_text.text = "[center]" + str(mainscreen.card_upgrade_cost) + tr(" TOKENS")
			card_remove_cost_text.text =  "[center]" + str(mainscreen.card_removal_cost) + tr(" TOKENS")

			card_remove_cost_panel.bounce()
		else:
			nobuy_sfx.play()
			mainscreen.token_text.shake_hori()
		
@onready var card_upgrade_cost_panel = $Shop/RealShop/RealShopUI/ShopCardUpgrade/ShopUpgrade/UpgradeSelectedCardButton/ShopRemove/CardUpgradeCostPanel
@onready var card_remove_cost_panel = $Shop/RealShop/RealShopUI/ShopCardUpgrade/ShopRemove/RemoveSelectedCardButton/ShopRemove/CardRemoveCostPanel


@onready var card_upgrade_cost_text = $Shop/RealShop/RealShopUI/ShopCardUpgrade/ShopUpgrade/UpgradeSelectedCardButton/ShopRemove/CardUpgradeCostPanel/CardUpgradeCostText
@onready var card_remove_cost_text = $Shop/RealShop/RealShopUI/ShopCardUpgrade/ShopRemove/RemoveSelectedCardButton/ShopRemove/CardRemoveCostPanel/CardRemoveCostText

	
@onready var remove_selected_card_button = $Shop/RealShop/RealShopUI/ShopCardUpgrade/ShopRemove/RemoveSelectedCardButton
@onready var upgrade_selected_card_button = $Shop/RealShop/RealShopUI/ShopCardUpgrade/ShopUpgrade/UpgradeSelectedCardButton



func _on_upgrade_selected_card_button_pressed():
	if select_upgrade_card.myindex != null:
		if mainscreen.tokens >= mainscreen.card_upgrade_cost:
			
			select_upgrade_card.level += 1
			
	#		mainscreen.full_deck.erase(select_upgrade_card.mydictkey)
	#
	#
	#		mainscreen.full_deck[select_upgrade_card.mydictkey] = {
	#			"index": select_upgrade_card.myindex,
	#			"stack": select_upgrade_card.stack,
	#			"tags": {},
	#			"level": select_upgrade_card.level
	#		}
	#
			if mainscreen.current_trash_deck.keys().has(select_upgrade_card.mydictkey):
				mainscreen.current_trash_deck.erase(select_upgrade_card.mydictkey)
				
				mainscreen.current_trash_deck[select_upgrade_card.mydictkey] = {
					"index": select_upgrade_card.myindex,
					"stack": select_upgrade_card.stack,
					"tags": {},
					"level": select_upgrade_card.level
				}
				
			elif mainscreen.current_remaining_deck.keys().has(select_upgrade_card.mydictkey):
				mainscreen.current_remaining_deck.erase(select_upgrade_card.mydictkey)
			
			
				mainscreen.current_remaining_deck[select_upgrade_card.mydictkey] = {
					"index": select_upgrade_card.myindex,
					"stack": select_upgrade_card.stack,
					"tags": {},
					"level": select_upgrade_card.level
				}
			
			
			select_upgrade_card.disabled = true
			remove_selected_card_button.disabled = true
			upgrade_selected_card_button.disabled = true
			remove_selected_card_button.modulate = Color(0.5, 0.5, 0.5, 1)
			upgrade_selected_card_button.modulate = Color(0.5, 0.5, 0.5, 1)
			
			mainscreen.tokens -= mainscreen.card_upgrade_cost
			mainscreen.card_upgrade_cost *= 2
			buy_sfx.play()
			
			card_upgrade_cost_text.text = "[center]" + str(mainscreen.card_upgrade_cost) + tr(" TOKENS")
			card_remove_cost_text.text =  "[center]" + str(mainscreen.card_removal_cost) + tr(" TOKENS")

			card_upgrade_cost_panel.bounce()
		else:
			nobuy_sfx.play()
			mainscreen.token_text.shake_hori()
			
@onready var shop_perk_buy_panel = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel

@onready var shop_perk_panel = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/BuyPerkButton/ShopPerkPanel
@onready var buy_perk_button = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/BuyPerkButton
@onready var perk_price_text = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/BuyPerkButton/Control2/PerkPriceText

@onready var perk_curse_particle_1 = $Shop/ShopSlots/PassiveSlot1/PerkCurseParticle1
@onready var perk_curse_particle_2 = $Shop/ShopSlots/PassiveSlot2/PerkCurseParticle2
@onready var perk_curse_particle_3 = $Shop/ShopSlots/PassiveSlot3/PerkCurseParticle3



var mouse_in_perk_buy = false
func _on_perk_buy_button_mouse_entered():
	mouse_in_perk_buy = true


func _on_perk_buy_button_mouse_exited():
	mouse_in_perk_buy = false


@onready var highlight_perk_button = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/BuyPerkButton/Control/HighlightPerkButton
@onready var perk_tooltip_holder = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/BuyPerkButton/Control/PerkTooltipHolder

var refund_token = 10

func _on_buy_perk_button_pressed():
	var perk_cost_real = mainscreen.perk_buy_cost + mainscreen.temp_additional_perk_cost
	if perk_cost_real < 0:
		perk_cost_real = 0
		
	if perk_cost_real <= mainscreen.tokens:
		mainscreen.buy_perk_button_pressed.emit()
		
		#update_perk_collection()
		
		if (mainscreen.tokens <= perk_cost_real + 5 or (mainscreen.today_rework_day == 2 and mainscreen.tokens < perk_cost_real + 10)) and highlight_perk_button.visible == false and mainscreen.confirm_action == true:
			var x = load("res://UIScripts/basic_tooltip.tscn")
			var xx : basic_tooltip = x.instantiate()
			xx.mainscreen = mainscreen
			perk_tooltip_holder.add_child(xx)
			var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO BUY?[/color]\n\n(THIS WILL LEAVE YOU WITH LOW AMOUNT OF TOKENS!)")
			var pos = Vector2(perk_tooltip_holder.global_position.x, perk_tooltip_holder.global_position.y)
			xx.setup_tooltip(desc, pos)
			highlight_perk_button.visible = true
			
			click_sfx.play()
		
		
		
		else:
		
			if perk_tooltip_holder.get_child_count() > 0:
				for x in perk_tooltip_holder.get_child_count():
					perk_tooltip_holder.get_child(x).queue_free()
			
			highlight_perk_button.visible = false
			
			
			if mainscreen.next_perk_stack > 1:
				#perk_select_title.text = tr("[center]SELECT NEW PERK [shake](x" + str(mainscreen.next_perk_stack) + ")")
				passive_counter_text_1.visible = true
				passive_counter_text_2.visible = true
				passive_counter_text_3.visible = true
				
				passive_counter_text_1.text = "[right]x" + str(mainscreen.next_perk_stack)
				passive_counter_text_2.text = "[right]x" + str(mainscreen.next_perk_stack)
				passive_counter_text_3.text = "[right]x" + str(mainscreen.next_perk_stack)
				
			else:
				passive_counter_text_1.visible = false
				passive_counter_text_2.visible = false
				passive_counter_text_3.visible = false
			
			rareshop_sfx.play()
			mainscreen.tokens -= perk_cost_real
			
			var ttt = roundi(float(perk_cost_real) * 0.5)
			refund_token = ttt
			
			
			skip_perk_label.text = tr("[center]SKIP") + "\n(+" + str(refund_token) + tr(" TOKENS") + ")"
			
			mainscreen.temp_additional_perk_cost += 5
			
			if perk_cursed == true:
				reroll_cursed_perks()
				perk_curse_particle_1.emitting = true
				perk_curse_particle_2.emitting = true
				perk_curse_particle_3.emitting = true
				
				slot_p_1_button.self_modulate = Color.html("8685eb")
				slot_p_2_button.self_modulate = Color.html("8685eb")
				slot_p_3_button.self_modulate = Color.html("8685eb")
				
			else:
				perk_curse_particle_1.emitting = false
				perk_curse_particle_2.emitting = false
				perk_curse_particle_3.emitting = false
				slot_p_1_button.self_modulate = Color.html("ffc165")
				slot_p_2_button.self_modulate = Color.html("ffc165")
				slot_p_3_button.self_modulate = Color.html("ffc165")
			
			if mainscreen.cursed_shop_chance > randf_range(1,100):
				perk_cursed = true
			else:
				perk_cursed = false
			
			perk_cost_real = mainscreen.perk_buy_cost + mainscreen.temp_additional_perk_cost
			if perk_cost_real < 0:
				perk_cost_real = 0
			
			perk_price_text.text = "[center][color=red]" + str(perk_cost_real) + tr("[/color] TOKENS")
			
			adjust_font_size(perk_price_text, 18, 8, 3)
			
			#shop_perk_panel.bounce()
			#buy_perk_button.disabled = true
	#		buy_perk_button.modulate = Color(0.5, 0.5, 0.5, 1)
	#
			#shop_perk_buy_panel.modulate = Color.DARK_GRAY
			
			if mainscreen.enable_flash == true:
				mainscreen.ap.play("shop_trigger_off")
			else:
				mainscreen.ap.play("shop_trigger_off_noflash")

			#await get_tree().create_timer(0.1).timeout 
			
			show_passive_selection_screen()
			update_perk_collection()
			
			if mainscreen.tuto_current_step == 22:
				mainscreen.tuto_current_step += 1
			
			
		
	else:
		nobuy_sfx.play()
		mainscreen.token_text.shake_hori()


func show_passive_selection_screen():
		real_shop.visible = false
		shop_choice.visible = false
		shop_slots.visible = true
		removal_panel.visible = false
		slot_1.visible = false
		slot_2.visible = false
		slot_3.visible = false
		slot_4.visible = false
		slot_5.visible = false
		slot_6.visible = false
		reroll_shop.visible = false
		confirm_panel.visible = false
		confirm_button.visible = false

		passive_slot_1.visible = true
		passive_slot_2.visible = true
		passive_slot_3.visible = true
		passives_panel.visible = true
		
		slot_p_1_button.grab_focus()
		
		
		mainscreen.start_day_button.disabled = true
		mainscreen.start_day_button_shine.visible = false


@onready var weekly_event = $Shop/WeeklyEvent



@onready var event_tooltip = $Shop/WeeklyEvent/NewEventSlot/SlotEventButton/EventTooltip
@onready var event_tooltip_name = $Shop/WeeklyEvent/NewEventSlot/SlotEventButton/EventTooltip/EventTooltipName
@onready var event_tooltip_desc = $Shop/WeeklyEvent/NewEventSlot/SlotEventButton/EventTooltip/EventTooltipDesc
@onready var event_desc_tooltip_frame = $Shop/WeeklyEvent/NewEventSlot/SlotEventButton/EventTooltip/TooltipTitleHolder/EventDescTooltipFrame


func _on_slot_event_button_mouse_entered():
	event_tooltip.visible = true
	event_tooltip_name.text = "[b]" + tr(str(PassiveDic.norm_items[str(indexevent)]["name"]))
	
	var c = Callable(PassiveDic, "setup_desc_" + str(indexevent))
	event_tooltip_desc.text = c.call(mainscreen)
	event_tooltip_desc.text = mainscreen.format_text(event_tooltip_desc.text)
	event_tooltip_desc.text = await mainscreen.wrap_text(event_tooltip_desc)
	
	event_desc_tooltip_frame.size.y = event_tooltip_desc.get_content_height() + 20
	event_tooltip.size.y = event_desc_tooltip_frame.size.y + 60
	
	setup_tooltip_ui()


func _on_slot_event_button_mouse_exited():
	event_tooltip.visible = false

@onready var confirm_event_button = $Shop/WeeklyEvent/ConfirmEvent/ConfirmEventButton
@onready var reroll_event_button = $Shop/WeeklyEvent/RerollEvent/RerollEventButton

func _on_confirm_event_button_pressed():
	#buy_sfx.play()
	mainscreen.add_new_passive_button(indexevent)
	
	mainscreen.prev_event_index += [int(indexevent)]
	PassiveDic.event_pool.erase(str(indexevent))
	if PassiveDic.event_pool.size() == 0:
		PassiveDic.event_pool = PassiveDic.all_event_pool.duplicate()
		
		
#	if str(indexevent) == "10001":
#		mainscreen.shorts_spawned_count += 1
		
	confirm_event_button.disabled = true
	reroll_event_button.disabled = true

	slot_event_texture.modulate = Color.hex(0xffffff7f)

	#mainscreen.start_day_button.disabled = false
	

	mainscreen.save()
	
	weekly_event.visible = false
		
	#if int(mainscreen.today_rework_week)%2 == 0:
	if mainscreen.id_pool.size() == 3 or mainscreen.portrait_id == 7 or (mainscreen.cus_all_pool == true):
		load_card_pool_selection()
		
		if mainscreen.portrait_id == 7 or (mainscreen.cus_all_pool == true):
			glitch_setup_pool()
		
	else:
		load_delete_pool_screen()
		
#	else:
#		if mainscreen.tuto_current_step 
#		load_card_pool_selection()
		#_on_new_cards_button_pressed()
	
	
	if mainscreen.add_count > 1:
		var nega = tr("[center]CHOOSE xxx NEGATIVE CARDS")
		var posi = tr("[center]CHOOSE xxx POSITIVE CARDS")
		
		nega = nega.replace("xxx", str(mainscreen.add_count))
		posi = posi.replace("xxx", str(mainscreen.add_count))
		
		nega_card_choose_tooltip.text = nega
		posi_card_choose_tooltip.text = posi
		

@onready var reroll_event_cost = $Shop/WeeklyEvent/RerollEvent/RerollEventButton/RerollEventCost


func _on_reroll_event_button_pressed(free = false):
	if free == true or mainscreen.tokens >= mainscreen.event_reroll_cost:
		
		if free == false:
			mainscreen.tokens -= mainscreen.event_reroll_cost
		
#		if randi_range(1,100) > mainscreen.shorts_spawn_chance() or current_passive_indexes.has("10001") == true or SaveNum.current_char == 2:
#
#
		indexevent = PassiveDic.event_pool.pick_random()
		
		var loopbreaker = 0
		
		#LOOP REROLL EVENT WHILE CURRENT EVENT IS NOT 'RIGHT'
		while loopbreaker <= 999 and (PassiveDic.norm_items[str(indexevent)]["spawn_week"].has(mainscreen.today_rework_week) == false or PassiveDic.can_spawn_event(mainscreen, int(indexevent)) == false or current_passive_indexes.has(indexevent) == true or mainscreen.prev_event_index.has(int(indexevent)) == true):
		#while loopbreaker <= 999 and (PassiveDic.norm_items[str(indexevent)]["spawn_week"].has(mainscreen.today_rework_week) == false or PassiveDic.can_spawn_event(mainscreen, int(indexevent)) == false or current_passive_indexes.has(indexevent) == true):
			indexevent = PassiveDic.event_pool.pick_random()
			loopbreaker += 1

		if loopbreaker == 1000:
			indexevent = PassiveDic.event_pool.pick_random()
		
		loopbreaker = 0
		
		while loopbreaker <= 999 and (PassiveDic.can_spawn_event(mainscreen, int(indexevent)) == false or current_passive_indexes.has(indexevent) == true):
			indexevent = PassiveDic.event_pool.pick_random()
			loopbreaker += 1
			
		if loopbreaker == 1000:
			indexevent = PassiveDic.event_pool.pick_random()
		loopbreaker = 0
		
		
		if current_passive_indexes.size() == PassiveDic.event_pool.size():
			current_passive_indexes.clear()
			
#		else:
#			indexevent = "10001"
		
		current_passive_indexes += [indexevent]
		
		
		
		slot_event_texture.texture = PassiveDic.norm_items[str(indexevent)]["thumbnail"]
		skill_reroll_audio.play()	
		animation_player.play("reroll_event")
		
		update_event_collection()
		
		setup_unique_event()
		setup_tooltip_ui()
		
	reroll_event_cost.text = tr("[center]") + str(mainscreen.event_reroll_cost) + tr(" TOKENS")
		


func set_all_scales(is_large: bool):
	if is_large == true:
		skill_tooltip_1.scale.x = 1.2
		skill_tooltip_1.scale.y = 1.2
		skill_tooltip_2.scale.x = 1.2
		skill_tooltip_2.scale.y = 1.2
		skill_tooltip_3.scale.x = 1.2
		skill_tooltip_3.scale.y = 1.2
		skill_tooltip_4.scale.x = 1.2
		skill_tooltip_4.scale.y = 1.2
		skill_tooltip_5.scale.x = 1.2
		skill_tooltip_5.scale.y = 1.2
		skill_tooltip_6.scale.x = 1.2
		skill_tooltip_6.scale.y = 1.2
		
		passive_tooltip_1.scale.x = 1.2
		passive_tooltip_1.scale.y = 1.2
		
		passive_tooltip_2.scale.x = 1.2
		passive_tooltip_2.scale.y = 1.2
		
		passive_tooltip_3.scale.x = 1.2
		passive_tooltip_3.scale.y = 1.2
		
		event_tooltip.scale.x = 1.2
		event_tooltip.scale.y = 1.2
		
		select_upgrade_card.skill_tooltip.scale.x = 1.15
		select_upgrade_card.skill_tooltip.scale.y = 1.15

	else:
		skill_tooltip_1.scale.x = 1
		skill_tooltip_1.scale.y = 1
		skill_tooltip_2.scale.x = 1
		skill_tooltip_2.scale.y = 1
		skill_tooltip_3.scale.x = 1
		skill_tooltip_3.scale.y = 1
		skill_tooltip_4.scale.x = 1
		skill_tooltip_4.scale.y = 1
		skill_tooltip_5.scale.x = 1
		skill_tooltip_5.scale.y = 1
		skill_tooltip_6.scale.x = 1
		skill_tooltip_6.scale.y = 1
		
		passive_tooltip_1.scale.x = 1
		passive_tooltip_1.scale.y = 1
		
		passive_tooltip_2.scale.x = 1
		passive_tooltip_2.scale.y = 1
		
		passive_tooltip_3.scale.x = 1
		passive_tooltip_3.scale.y = 1
		
		event_tooltip.scale.x = 1
		event_tooltip.scale.y = 1
		
		select_upgrade_card.skill_tooltip.scale.x = 1
		select_upgrade_card.skill_tooltip.scale.y = 1


func _on_tree_exiting():
	GodotLogger.info("SHOP EXITED", self)














func _on_real_shop_reroll_button_pressed():
	if mainscreen.tutorial_enabled != true:
		if mainscreen.tokens >= realshop_reroll_cost:
			animation_player.play("reroll_shop")
			skill_reroll_audio.play()
			mainscreen.tokens -= realshop_reroll_cost
			reroll_real_shop()
			
			realshop_reroll_cost += 5
			
		else:
			nobuy_sfx.play()
	
	else:
		nobuy_sfx.play()


func _on_real_shop_reroll_button_mouse_entered():
	if mainscreen.tutorial_enabled == true:
		var x = load("res://UIScripts/basic_tooltip.tscn")
		var xx : basic_tooltip = x.instantiate()
		xx.mainscreen = mainscreen
		real_shop_reroll_button.add_child(xx)
		
		var desc = tr("REROLLING IS DISABLED IN TUTORIAL.")
		var pos = Vector2(real_shop_reroll_button.global_position.x + (real_shop_reroll_button.size.x/2), real_shop_reroll_button.global_position.y)
		xx.setup_tooltip(desc, pos)


func _on_real_shop_reroll_button_mouse_exited():
	if real_shop_reroll_button.get_child_count() > 0:
		for x in real_shop_reroll_button.get_child_count():
			real_shop_reroll_button.get_child(x).queue_free()



func _on_confirm_passive_button_2_pressed():
	pass # Replace with function body.



@onready var slot_1_birdmark = $Shop/ShopSlots/Slot1/Slot1Birdmark
@onready var slot_2_birdmark = $Shop/ShopSlots/Slot2/Slot2Birdmark
@onready var slot_3_birdmark = $Shop/ShopSlots/Slot3/Slot3Birdmark
@onready var slot_4_birdmark = $Shop/ShopSlots/Slot4/Slot4Birdmark
@onready var slot_5_birdmark = $Shop/ShopSlots/Slot5/Slot5Birdmark
@onready var slot_6_birdmark = $Shop/ShopSlots/Slot6/Slot6Birdmark


var posi_birdcard = 0
var nega_birdcard = 0


func birdmark_check():
	if mainscreen.portrait_id == 4:
		
		if mainscreen.on_load == false:
			posi_birdcard = randi_range(0,3)
			nega_birdcard = randi_range(0,3)
		
		slot_1_birdmark.visible= false
		slot_2_birdmark.visible= false
		slot_3_birdmark.visible= false
		slot_4_birdmark.visible= false
		slot_5_birdmark.visible= false
		slot_6_birdmark.visible= false
		
		if posi_birdcard == 1:
			slot_4_birdmark.visible = true
		if posi_birdcard == 2:
			slot_5_birdmark.visible = true
		if posi_birdcard == 3:
			slot_6_birdmark.visible = true
		
		if nega_birdcard == 1:
			slot_1_birdmark.visible = true
		if nega_birdcard == 2:
			slot_2_birdmark.visible = true
		if nega_birdcard == 3:
			slot_3_birdmark.visible = true
		
		
		
		

func birdmark_reward():
	if slot_1_texture.modulate == Color(1, 1, 1, 1):
		if nega_birdcard == 1:
			mainscreen.marked_card_sel.emit()
	
	if slot_2_texture.modulate == Color(1, 1, 1, 1):
		if nega_birdcard == 2:
			mainscreen.marked_card_sel.emit()
	
	if slot_3_texture.modulate == Color(1, 1, 1, 1):
		if nega_birdcard == 3:
			mainscreen.marked_card_sel.emit()
			
	
	if slot_4_texture.modulate == Color(1, 1, 1, 1):
		if posi_birdcard == 1:
			mainscreen.marked_card_sel.emit()
	
	if slot_5_texture.modulate == Color(1, 1, 1, 1):
		if posi_birdcard == 2:
			mainscreen.marked_card_sel.emit()
	
	if slot_6_texture.modulate == Color(1, 1, 1, 1):
		if posi_birdcard == 3:
			mainscreen.marked_card_sel.emit()


@onready var confirm_gift_pool_button = $Shop/SelectCardPool/ConfirmPool/ConfirmGiftPoolButton
@onready var discard_gift_pool_button = $Shop/SelectCardPool/ConfirmPool/DiscardGiftPoolButton

func glitch_setup_pool():
	pool_select_title.text = tr("[center]NEW GIFT")
	pool_desc.text = tr("[center]YOUR CONNECTIONS OFFER YOU OPTIONS")
	confirm_pool_button.visible = false
	confirm_gift_pool_button.disabled = false
	discard_gift_pool_button.disabled = false
	
	confirm_gift_pool_button.visible = true
	discard_gift_pool_button.visible = true
	
	confirm_gift_pool_button.focus_neighbor_left = pool_choice_2_button.get_path()
	discard_gift_pool_button.focus_neighbor_left = pool_choice_2_button.get_path()
	
	mainscreen.start_day_button.disabled = true
	
@onready var pill_title = $Shop/RealShop/RealShopUI/ShopCardUpgrade/Control/Control/PriceVarFrame/PillTitle
@onready var perk_title = $Shop/RealShop/RealShopUI/ShopPerkBuyPanel/Control/Control/PriceVarFrame/PerkTitle

@onready var confirm_label_gift = $Shop/SelectCardPool/ConfirmPool/ConfirmGiftPoolButton/ConfirmLabelGift
@onready var confirm_label_discard_gift = $Shop/SelectCardPool/ConfirmPool/DiscardGiftPoolButton/ConfirmLabelDiscardGift

@onready var confirm_label_main = $Shop/ConfirmButton/ConfirmLabelMain

@onready var confirm_label_event = $Shop/WeeklyEvent/ConfirmEvent/ConfirmEventButton/ConfirmLabelEvent

@onready var confirm_label_lost = $Shop/SelectDeletePool/ConfirmPool/DeleteConfirmPoolButton/ConfirmLabelLost

@onready var confirm_perk_label = $Shop/ShopSlots/PassivesPanel/ConfirmPassiveButton/ConfirmPerkLabel
@onready var skip_perk_label = $Shop/ShopSlots/PassivesPanel/SkipPassiveButton/SkipPerkLabel


func setup_text_ui():
	adjust_font_size(pill_title, 48, 8, 19)
	adjust_font_size(perk_title, 48, 8, 19)
	
	#adjust_font_size(pill_price_1, 18, 8, 91)
	#adjust_font_size(pill_price_2, 18, 8, 91)
	adjust_font_size(pill_price_1, 16, 8, 91)
	adjust_font_size(pill_price_2, 16, 8, 91)
	adjust_font_size(perk_price_text, 18, 8, 3)
	
	adjust_font_size(reroll_cost_text, 18, 8, 55)
	
	adjust_font_size(nega_card_choose_tooltip, 20, 8, 107)
	adjust_font_size(posi_card_choose_tooltip, 20, 8, 107)
	
	adjust_font_size(chart_title, 35, 8, 231)

	adjust_font_size(confirm_label_gift, 20, 8, 22)	
	adjust_font_size_2_line(confirm_label_discard_gift, 20, 8, 12)
	adjust_font_size(confirm_label_main, 20, 8, 15)
	adjust_font_size(confirm_label_event, 20, 8, 61)
	adjust_font_size(confirm_label_lost, 20, 8, 61)
	
	adjust_font_size(pool_1_title, 24, 8, 13)
	adjust_font_size(pool_2_title, 24, 8, 13)
	
	adjust_font_size_2_line(pool_1_desc, 16, 8, 56)
	adjust_font_size_2_line(pool_2_desc, 16, 8, 56)
	
	
	adjust_font_size(confirm_perk_label, 24, 8, 23)
	adjust_font_size_2_line(skip_perk_label, 24, 8, 12)
	
@onready var tooltip_name_tag_pill_1 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot1/PillTooltip1/TooltipNameTagPill1
@onready var tooltip_desc_tag_pill_1 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot1/PillTooltip1/TooltipDescTagPill1
@onready var tooltip_name_tag_pill_2 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot2/PillTooltip2/TooltipNameTagPill2
@onready var tooltip_desc_tag_pill_2 = $Shop/RealShop/RealShopUI/ShopCardUpgrade/PillSlot2/PillTooltip2/TooltipDescTagPill2

@onready var tooltip_name_tag_1 = $Shop/ShopSlots/Slot1/Slot1Button/SkillTooltip1/TooltipNameTag1
@onready var tooltip_desc_tag_1 = $Shop/ShopSlots/Slot1/Slot1Button/SkillTooltip1/TooltipDescTag1
@onready var type_tag_1 = $Shop/ShopSlots/Slot1/Slot1Button/SkillTooltip1/Type/TypeTag1

@onready var tooltip_name_tag_2 = $Shop/ShopSlots/Slot2/Slot2Button/SkillTooltip2/TooltipNameTag2
@onready var tooltip_desc_tag_2 = $Shop/ShopSlots/Slot2/Slot2Button/SkillTooltip2/TooltipDescTag2
@onready var type_tag_2 = $Shop/ShopSlots/Slot2/Slot2Button/SkillTooltip2/Type/TypeTag2

@onready var tooltip_name_tag_3 = $Shop/ShopSlots/Slot3/Slot3Button/SkillTooltip3/TooltipNameTag3
@onready var tooltip_desc_tag_3 = $Shop/ShopSlots/Slot3/Slot3Button/SkillTooltip3/TooltipDescTag3
@onready var type_tag_3 = $Shop/ShopSlots/Slot3/Slot3Button/SkillTooltip3/Type/TypeTag3

@onready var tooltip_name_tag_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/TooltipNameTag4
@onready var tooltip_desc_tag_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/TooltipDescTag4
@onready var type_tag_4 = $Shop/ShopSlots/Slot4/Slot4Button/SkillTooltip4/Type/TypeTag4

@onready var tooltip_name_tag_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/TooltipNameTag5
@onready var tooltip_desc_tag_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/TooltipDescTag5
@onready var type_tag_5 = $Shop/ShopSlots/Slot5/Slot5Button/SkillTooltip5/Type/TypeTag5

@onready var tooltip_name_tag_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/TooltipNameTag6
@onready var tooltip_desc_tag_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/TooltipDescTag6
@onready var type_tag_6 = $Shop/ShopSlots/Slot6/Slot6Button/SkillTooltip6/TypeTag6

@onready var tooltip_name_tag_p_1 = $Shop/ShopSlots/PassiveSlot1/SlotP1Button/PassiveTooltip1/TooltipNameTagP1
@onready var tooltip_desc_tag_p_1 = $Shop/ShopSlots/PassiveSlot1/SlotP1Button/PassiveTooltip1/TooltipDescTagP1
@onready var tooltip_name_tag_p_2 = $Shop/ShopSlots/PassiveSlot2/SlotP2Button/PassiveTooltip2/TooltipNameTagP2
@onready var tooltip_desc_tag_p_2 = $Shop/ShopSlots/PassiveSlot2/SlotP2Button/PassiveTooltip2/TooltipDescTagP2
@onready var tooltip_name_tag_p_3 = $Shop/ShopSlots/PassiveSlot3/SlotP3Button/PassiveTooltip3/TooltipNameTagP3
@onready var tooltip_desc_tag_p_3 = $Shop/ShopSlots/PassiveSlot3/SlotP3Button/PassiveTooltip3/TooltipDescTagP3

@onready var tooltip_name_tag_event = $Shop/WeeklyEvent/NewEventSlot/SlotEventButton/EventTooltip/TooltipNameTagEvent
@onready var tooltip_desc_tag_event = $Shop/WeeklyEvent/NewEventSlot/SlotEventButton/EventTooltip/TooltipDescTagEvent

@onready var tooltip_name_tag_g_ift = $Shop/SelectCardPool/PoolGift/GiftPillTooltipUni/TooltipNameTagGIft
@onready var tooltip_desc_tag_gift = $Shop/SelectCardPool/PoolGift/GiftPillTooltipUni/TooltipDescTagGift


func setup_tooltip_ui():
	adjust_font_size(tooltip_name_tag_pill_1, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_pill_1, 16, 8, 59)
	adjust_font_size(pill_tooltip_name_1, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_pill_2, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_pill_2, 16, 8, 59)
	adjust_font_size(pill_tooltip_name_2, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_1, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_1, 16, 8, 104)
	adjust_font_size(type_tag_1, 16, 8, 16)
	adjust_font_size(tooltip_name_1, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_2, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_2, 16, 8, 104)
	adjust_font_size(type_tag_2, 16, 8, 16)
	adjust_font_size(tooltip_name_2, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_3, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_3, 16, 8, 104)
	adjust_font_size(type_tag_3, 16, 8, 16)
	adjust_font_size(tooltip_name_3, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_4, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_4, 16, 8, 104)
	adjust_font_size(type_tag_4, 16, 8, 16)
	adjust_font_size(tooltip_name_4, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_5, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_5, 16, 8, 104)
	adjust_font_size(type_tag_5, 16, 8, 16)
	adjust_font_size(tooltip_name_5, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_6, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_6, 16, 8, 104)
	adjust_font_size(type_tag_6, 16, 8, 60)
	adjust_font_size(tooltip_name_6, 20, 8, 14)
	
	
	adjust_font_size(tooltip_name_tag_p_1, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_p_1, 16, 8, 60)
	adjust_font_size(passive_tooltip_name_1, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_p_2, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_p_2, 16, 8, 60)
	adjust_font_size(passive_tooltip_name_2, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_p_3, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_p_3, 16, 8, 60)
	adjust_font_size(passive_tooltip_name_3, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_event, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_event, 16, 8, 60)
	adjust_font_size(event_tooltip_name, 20, 8, 14)
	
	adjust_font_size(tooltip_name_tag_g_ift, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag_gift, 16, 8, 60)
	adjust_font_size(gift_pill_tooltip_name_1, 16, 8, 14)
	



func _on_slot_1_button_focus_entered():
	_on_slot_1_button_mouse_entered()


func _on_slot_1_button_focus_exited():
	_on_slot_1_button_mouse_exited()


func _on_slot_2_button_focus_entered():
	_on_slot_2_button_mouse_entered()


func _on_slot_2_button_focus_exited():
	_on_slot_2_button_mouse_exited()
	

func _on_slot_3_button_focus_entered():
	_on_slot_3_button_mouse_entered()


func _on_slot_3_button_focus_exited():
	_on_slot_3_button_mouse_exited()


func _on_slot_4_button_focus_entered():
	_on_slot_4_button_mouse_entered()


func _on_slot_4_button_focus_exited():
	_on_slot_4_button_mouse_exited()
	

func _on_slot_5_button_focus_entered():
	_on_slot_5_button_mouse_entered()


func _on_slot_5_button_focus_exited():
	_on_slot_5_button_mouse_exited()


func _on_slot_6_button_focus_entered():
	_on_slot_6_button_mouse_entered()


func _on_slot_6_button_focus_exited():
	_on_slot_6_button_mouse_exited()



func _on_slot_event_button_focus_entered():
	_on_slot_event_button_mouse_entered()


func _on_slot_event_button_focus_exited():
	_on_slot_event_button_mouse_exited()




func _on_slot_p_1_button_focus_entered():
	_on_slot_p_1_button_mouse_entered()


func _on_slot_p_1_button_focus_exited():
	_on_slot_p_1_button_mouse_exited()



func _on_slot_p_2_button_focus_entered():
	_on_slot_p_2_button_mouse_entered()


func _on_slot_p_2_button_focus_exited():
	_on_slot_p_2_button_mouse_exited()


func _on_slot_p_3_button_focus_entered():
	_on_slot_p_3_button_mouse_entered()


func _on_slot_p_3_button_focus_exited():
	_on_slot_p_3_button_mouse_exited()


func _on_pill_button_1_focus_entered():
	_on_pill_button_mouse_entered()

func _on_pill_button_1_focus_exited():
	_on_pill_button_mouse_exited()
	
	if mouse_in_pill1 == false:
		if pill_1_tooltip_holder.get_child_count() > 0:
			for x in pill_1_tooltip_holder.get_child_count():
				pill_1_tooltip_holder.get_child(x).queue_free()
		
		highlight_pill_1_button.visible = false
	
	

func _on_pill_button_2_focus_entered():
	_on_pill_button_2_mouse_entered()


func _on_pill_button_2_focus_exited():
	_on_pill_button_2_mouse_exited()
	
	if mouse_in_pill2 == false:
		if pill_2_tooltip_holder.get_child_count() > 0:
			for x in pill_2_tooltip_holder.get_child_count():
				pill_2_tooltip_holder.get_child(x).queue_free()
		
		highlight_pill_2_button.visible = false
		

func _on_pool_choice_1_button_focus_entered():
	_on_pool_choice_1_button_mouse_entered()


func _on_pool_choice_1_button_focus_exited():
	_on_pool_choice_1_button_mouse_exited()


func _on_pool_choice_2_button_focus_entered():
	_on_pool_choice_2_button_mouse_entered()


func _on_pool_choice_2_button_focus_exited():
	_on_pool_choice_2_button_mouse_exited()
	
	


func _on_gift_pill_button_1_focus_entered():
	_on_gift_pill_button_1_mouse_entered()


func _on_gift_pill_button_1_focus_exited():
	_on_gift_pill_button_1_mouse_exited()



func _on_delete_pool_1_button_focus_entered():
	_on_delete_pool_1_button_mouse_entered()


func _on_delete_pool_1_button_focus_exited():
	_on_delete_pool_1_button_mouse_exited()


func _on_delete_pool_2_button_focus_entered():
	_on_delete_pool_2_button_mouse_entered()


func _on_delete_pool_2_button_focus_exited():
	_on_delete_pool_2_button_mouse_exited()


func _on_delete_pool_3_button_focus_entered():
	_on_delete_pool_3_button_mouse_entered()


func _on_delete_pool_3_button_focus_exited():
	_on_delete_pool_3_button_mouse_exited()


func _on_delete_pool_4_button_focus_entered():
	_on_delete_pool_4_button_mouse_entered()


func _on_delete_pool_4_button_focus_exited():
	_on_delete_pool_4_button_mouse_exited()
	
@onready var gift_pill_button_1 = $Shop/SelectCardPool/PoolGift/Control/PoolGiftFrame/GiftPillSlot1/GiftPillButton1

func grabfocus_to_giftpill():
	gift_pill_button_1.grab_focus()




func _on_perk_buy_button_focus_entered():
	if mainscreen != null:
		perk_buy_button.focus_neighbor_right = mainscreen.start_day_button.get_path()

func _on_perk_buy_button_focus_exited():
	if mouse_in_perk_buy == false:
		if perk_tooltip_holder.get_child_count() > 0:
			for x in perk_tooltip_holder.get_child_count():
				perk_tooltip_holder.get_child(x).queue_free()
		
		highlight_perk_button.visible = false
