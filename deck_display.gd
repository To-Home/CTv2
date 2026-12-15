extends Control

class_name deckdis

@onready var deck_display = $"."


@onready var deck_name = $DeckDisplayFrame/DeckName
@onready var h_box_cards = $DeckDisplayFrame/HBoxCards

@onready var deck_info = $DeckDisplayFrame/DeckInfo
@onready var card_thumb_0 = $DeckDisplayFrame/CardThumbButton0/CardThumb0


@onready var card_thumb_button_0 = $DeckDisplayFrame/CardThumbButton0
@onready var my_skill_0 = $DeckDisplayFrame/MySkill0

var main_screen : main:
	set(value):
		main_screen = value
		
		if main_screen.is_controller == true:
			main_screen.recursive_update_button_focus(self, 2)
			
var target_select_mode = false

func sort_grid():
	set_all_scales(main_screen.bigger_tooltips)
	
	var index = 0
	
	for x in h_box_cards.get_child_count():
		var target: MySkillButton = h_box_cards.get_child(index)
		
		var rearrange_target = index
		var index2 = 1
		

		
		for y in index:
			var compare_to = h_box_cards.get_child(index - index2)
			
			if target.id.size() > 0 and compare_to.id.size() > 0:
				if target.id[0] < compare_to.id[0]:
					rearrange_target = index - index2
				elif target.id[0] == compare_to.id[0]:
					if target.myindex < compare_to.myindex:
						rearrange_target = index - index2
			elif target.id.size() == 0:
				rearrange_target = 0
				
			index2 += 1

			
		h_box_cards.move_child(target, rearrange_target)
		
		
			
		check_extend()
		
		index += 1
		
	index = 0
	for x in h_box_cards.get_child_count():
		var target = h_box_cards.get_child(index)
		if index >= 20:
			target.visible = false
		index += 1
	
	var temp: float = h_box_cards.get_child_count()
	page_num_text.text = "[center]" + str(current_page) + "/" + str(ceil(temp/20))
	
	if h_box_cards.get_child_count() > current_page * 20:
		next_page_button.disabled = false
	else:
		next_page_button.disabled = true
	
#	main_screen.all_cards_button.disabled = false
#	main_screen.remaining_cards_button.disabled = false
#	main_screen.discard_cards_button.disabled = false
#
func setup_remain():
	#main_screen.disable_all_skill()
	main_screen.hand_mode_norm = true
	main_screen.move_mode_button.disabled = true
	main_screen.remove_mode_button.disabled = true
	main_screen.merge_mode_button.disabled = true
	var index = 0

	
	card_thumb_0.texture = null
	deck_name.text = tr("REMAINING")

	
	var numb = 0
	
	var all_keys : Array = main_screen.current_remaining_deck.keys()
	var all_cards : Array
	
	var xx = 0
	
	for x in main_screen.current_remaining_deck.keys():
		all_cards += [main_screen.current_remaining_deck[all_keys[xx]]["index"]]
		xx += 1
		
	all_cards.sort()
	
	if main_screen.current_remaining_deck.size() > 0:
		var cur_index = all_cards[numb]
		card_thumb_0.texture = ItemDic.norm_items[str(cur_index)]["thumbnail"]
		card_thumb_button_0.mainscreen = main_screen
		card_thumb_button_0.myindex = cur_index
		
		numb += 1
		
		var allkeys = main_screen.current_remaining_deck.keys()
		var n = 0
		
		for x in main_screen.current_remaining_deck.size():
			var target : MySkillButton = my_skill_0.duplicate()
			h_box_cards.add_child(target)
			
			var dict_key = str(allkeys[n])
			
			if dict_key != null:
				target.mydictkey = dict_key
			
				target.tags = main_screen.current_remaining_deck[dict_key]["tags"]
				target.myindex = main_screen.current_remaining_deck[dict_key]["index"]
				target.stack = main_screen.current_remaining_deck[dict_key]["stack"]
				target.level = main_screen.current_remaining_deck[dict_key]["level"]
				
				target.mainscreen = main_screen
				
				
				target.setup_button()
				
				target.visible = true
			
			n += 1
			
		sort_grid()
		
		remaining_button.disabled = true
		
		full_deck_button.disabled = false
		discarded_button.disabled = false
		deck_info.visible = false
		h_box_cards.visible = true
		
		if main_screen.is_controller == true:
			if h_box_cards.get_child(0) != null:
				if h_box_cards.get_child(0) is MySkillButton:
					h_box_cards.get_child(0).grab_focus()
					
	else:
		h_box_cards.visible = false
		deck_info.visible = true

func setup_discard():
	#main_screen.disable_all_skill()
	
	
	main_screen.hand_mode_norm = true
	main_screen.move_mode_button.disabled = true
	main_screen.remove_mode_button.disabled = true
	main_screen.merge_mode_button.disabled = true
	
	var index = 0
	deck_name.text = tr("DISCARDED")
	
	card_thumb_0.texture = null
	

	
	var numb = 0
	
	var all_keys : Array = main_screen.current_trash_deck.keys()
	var all_cards : Array
	
	var xx = 0
	
	for x in main_screen.current_trash_deck.keys():
		all_cards += [main_screen.current_trash_deck[all_keys[xx]]["index"]]
		xx += 1
		
	all_cards.sort()
	
	if main_screen.current_trash_deck.size() > 0:
		var cur_index = all_cards[numb]
		card_thumb_0.texture = ItemDic.norm_items[str(cur_index)]["thumbnail"]
		card_thumb_button_0.mainscreen = main_screen
		card_thumb_button_0.myindex = cur_index
		
		numb += 1
		
		var allkeys = main_screen.current_trash_deck.keys()
		var n = 0
		
		for x in main_screen.current_trash_deck.size():
			var target : MySkillButton = my_skill_0.duplicate()
			h_box_cards.add_child(target)
			
			var dict_key = str(allkeys[n])
			
			target.mydictkey = dict_key
		
			target.tags = main_screen.current_trash_deck[dict_key]["tags"]
			target.myindex = main_screen.current_trash_deck[dict_key]["index"]
			target.stack = main_screen.current_trash_deck[dict_key]["stack"]
			target.level = main_screen.current_trash_deck[dict_key]["level"]
			target.mainscreen = main_screen
			
			
			target.setup_button()
			
			target.visible = true
			
			n += 1
			
		sort_grid()
		
		discarded_button.disabled = true

		full_deck_button.disabled = false
		remaining_button.disabled = false
		deck_info.visible = false
		h_box_cards.visible = true
		
		if main_screen.is_controller == true:
			if h_box_cards.get_child(0) != null:
				if h_box_cards.get_child(0) is MySkillButton:
					h_box_cards.get_child(0).grab_focus()
					
	else:
		h_box_cards.visible = false
		deck_info.visible = true

func setup_deck():
	#main_screen.disable_all_skill()
	
	
	main_screen.hand_mode_norm = true
	main_screen.move_mode_button.disabled = true
	main_screen.remove_mode_button.disabled = true
	main_screen.merge_mode_button.disabled = true
	
	var index = 0
	deck_name.text = tr("FULL DECK")
	
	card_thumb_0.texture = null
	

	
	var numb = 0
	
	var all_keys : Array = main_screen.full_deck.keys()
	var all_cards : Array
	
	var xx = 0
	
	for x in main_screen.full_deck.keys():
		all_cards += [main_screen.full_deck[all_keys[xx]]["index"]]
		xx += 1
		
	all_cards.sort()
	#print("SORT ", all_cards)
	#print("SORT ", all_cards[0])
	#print("SORT ", all_cards[1])
	#print("SORT ", all_cards[2])
	#print("SORT ", all_cards[3])
	
	if main_screen.full_deck.size() > 0:
		var cur_index = all_cards[numb]
		card_thumb_0.texture = ItemDic.norm_items[str(cur_index)]["thumbnail"]
		card_thumb_button_0.mainscreen = main_screen
		card_thumb_button_0.myindex = cur_index
		
		numb += 1
		
		var allkeys = main_screen.full_deck.keys()
		var n = 0
		
		for x in main_screen.full_deck.size():
			#var target : MySkillButton = my_skill_0.duplicate()
			
			var new = preload("res://MySkills/my_skill_0.tscn")
			var target : MySkillButton = new.instantiate()
			target.view_only = true
			if target_select_mode == true:
				target.target_select_mode = true
				
			h_box_cards.add_child(target)
			
			var dict_key = str(allkeys[n])
			
			target.mydictkey = dict_key
		
			target.tags = main_screen.full_deck[dict_key]["tags"]
			target.myindex = main_screen.full_deck[dict_key]["index"]
			target.stack = main_screen.full_deck[dict_key]["stack"]
			target.level = main_screen.full_deck[dict_key]["level"]
			
			target.mainscreen = main_screen
			
			
			target.setup_button()
			
			target.visible = true
			
			if main_screen.current_remaining_deck.keys().size() != 0:
				if main_screen.current_remaining_deck.has(dict_key) == false:
					target.modulate = Color(0.6, 0.6, 0.6, 1)
			else:
				if main_screen.current_trash_deck.has(dict_key) == false:
					target.modulate = Color(0.6, 0.6, 0.6, 1)
					
			n += 1
			
		sort_grid()
		
		full_deck_button.disabled = true
		
		discarded_button.disabled = false
		remaining_button.disabled = false
		deck_info.visible = false
		h_box_cards.visible = true
		
		
		if main_screen.is_controller == true:
			if h_box_cards.get_child(0) != null:
				if h_box_cards.get_child(0) is MySkillButton:
					h_box_cards.get_child(0).grab_focus()
					
		
	else:
		h_box_cards.visible = false
		deck_info.visible = true


func _on_tree_exited():
	#main_screen.enable_all_skill()
	main_screen.hand_mode_norm = true
	
	if main_screen.is_archived == false:
		main_screen.move_mode_button.disabled = false
		main_screen.remove_mode_button.disabled = false
		main_screen.merge_mode_button.disabled = false
		
@onready var color_rect = $ColorRect
@onready var deck_display_frame = $DeckDisplayFrame
@onready var expand_button = $ExpandButton


@onready var expand_arrow = $ExpandArrow

func _on_expand_arrow_2_pressed():
	if h_box_cards.get_child_count() > 20 and deck_display_frame.size.y == 328:
		expand_arrow.visible = false
		
		var tempfloat : float = h_box_cards.get_child_count()
		var target_size_y = 328 + ((ceili((tempfloat-20)/10)) * 80)
		
		var target_size_y2 = 233 + ((ceili((tempfloat-20)/10)) * 80)
		
		print("target size y is", target_size_y, "CEIL IS",  (h_box_cards.get_child_count()-20)/10)
		
		var tween0 = self.create_tween()
		
		tween0.tween_property(expand_button, "custom_minimum_size:y", target_size_y2, 0.2).from(233)
		
		
		var tween = self.create_tween()
		tween.tween_property(deck_display_frame, "custom_minimum_size:y", target_size_y, 0.2).from(328)
		
		var tween2 = self.create_tween()
		
		tween2.tween_property(color_rect, "custom_minimum_size:y", target_size_y2, 0.2).from(233)
		
		await tween2.finished
		
		
		var index = 0
		for x in h_box_cards.get_child_count():
			
			
			var target = h_box_cards.get_child(index)
			target.visible = true
			
			index += 1
			
		
		#unexpand_arrow.visible = true
		
		
		unexpand_arrow.global_position.y = color_rect.global_position.y + color_rect.size.y + 2
		

func check_extend():
	pass
#	if h_box_cards.get_child_count() > 20:
#
#		await get_tree().create_timer(0.2).timeout
#		_on_expand_arrow_2_pressed()

@onready var unexpand_arrow = $UnexpandArrow


func _on_unexpand_arrow_pressed():
	var index = 0
	
	unexpand_arrow.visible = false
	
	
	for x in h_box_cards.get_child_count():
		
		
		if index >= 20:
			var target = h_box_cards.get_child(index)
			target.visible = false
		
		index += 1
		
	
	var tween0 = self.create_tween()
	
	tween0.tween_property(expand_button, "custom_minimum_size:y", 233, 0.2)
	
	
	var tween = self.create_tween()
	tween.tween_property(deck_display_frame, "custom_minimum_size:y", 328, 0.2)
	
	var tween2 = self.create_tween()
	
	tween2.tween_property(color_rect, "custom_minimum_size:y", 233, 0.2)
	
	await tween2.finished
	
	#expand_arrow.visible = true
	

@onready var full_deck_button = $FullDeckButton
@onready var discarded_button = $DiscardedButton
@onready var remaining_button = $RemainingButton



func _on_full_deck_button_pressed():
	main_screen.switch_full()
	


func _on_discarded_button_pressed():
	main_screen.switch_discard()

func _on_remaining_button_pressed():
	main_screen.switch_remaining()

@onready var close_button = $CloseButton


func _on_close_button_pressed():

	main_screen.temp_chart.visible = false
	self.queue_free()



var current_page = 1:
	set(value):
		current_page = value
		
		var temp: float = h_box_cards.get_child_count()
		page_num_text.text = "[center]" + str(current_page) + "/" + str(ceil(temp/20))
		
		if value >= 2:
			prev_page_button.disabled = false
		else:
			prev_page_button.disabled = true
		
		if h_box_cards.get_child_count() > current_page * 20:
			next_page_button.disabled = false
		else:
			next_page_button.disabled = true

@onready var prev_page_button = $DeckDisplayFrame/Control/PrevPageButton
@onready var next_page_button = $DeckDisplayFrame/Control/NextPageButton


@onready var page_num_text = $DeckDisplayFrame/Control/PageNumText


func _on_prev_page_button_pressed():
	if current_page > 1:
		var n = 0
		
		for x in h_box_cards.get_child_count():
			h_box_cards.get_child(n).visible = false
			n += 1
		
		n = 0
		
		current_page -= 1
		
		for x in 20:
			h_box_cards.get_child((current_page - 1)*20 + n).visible = true
			n += 1
		


func _on_next_page_button_pressed():
	if h_box_cards.get_child_count() > current_page * 20:
		
		var repeat_count = 20
		
		if h_box_cards.get_child_count() < (current_page + 1) * 20:
			repeat_count = h_box_cards.get_child_count() - ((current_page) * 20)
		
		var n = 0
		
		for x in h_box_cards.get_child_count():
			h_box_cards.get_child(n).visible = false
			n += 1
		
		n = 0
			
		for x in repeat_count:
			h_box_cards.get_child((current_page * 20) + n).visible = true
			
			n += 1
		
		current_page += 1



func set_all_scales(is_large : bool):
	if is_large == true:
		for x in h_box_cards.get_child_count():
			var tar = h_box_cards.get_child(x)
			tar.skill_tooltip.scale.x = 1.15
			tar.skill_tooltip.scale.y = 1.15
	else:
		for x in h_box_cards.get_child_count():
			var tar = h_box_cards.get_child(x)
			tar.skill_tooltip.scale.x = 1
			tar.skill_tooltip.scale.y = 1



func change_to_remaining():
	if h_box_cards.get_child_count() > 0:
		for x in h_box_cards.get_child_count():
			h_box_cards.get_child(0).free()
			
		
	setup_remain()

func change_to_full():
	if h_box_cards.get_child_count() > 0:
		for x in h_box_cards.get_child_count():
			h_box_cards.get_child(0).free()
			
	
	setup_deck()

func change_to_discard():
	if h_box_cards.get_child_count() > 0:
		for x in h_box_cards.get_child_count():
			h_box_cards.get_child(0).free()
		
	
	setup_discard()
