extends Control

class_name deckdis

@onready var deck_display = $"."


@onready var deck_name = $DeckDisplayFrame/DeckName
@onready var h_box_cards = $DeckDisplayFrame/HBoxCards

@onready var deck_info = $DeckDisplayFrame/DeckInfo
@onready var card_thumb_0 = $DeckDisplayFrame/CardThumbButton0/CardThumb0


@onready var card_thumb_button_0 = $DeckDisplayFrame/CardThumbButton0
@onready var my_skill_0 = $DeckDisplayFrame/MySkill0

var main_screen : main

func sort_grid():
	var index = 0
	
	for x in h_box_cards.get_child_count():
		var target: MySkillButton = h_box_cards.get_child(index)
		
		var rearrange_target = index
		var index2 = 1
		

		
		for y in index:
			var compare_to = h_box_cards.get_child(index - index2)
			
			if target.myindex < compare_to.myindex:
				rearrange_target = index - index2
			
			index2 += 1
			print("GIRD SORTINGGGGG")
			
		h_box_cards.move_child(target, rearrange_target)
		
		
			
		check_extend()
		
		index += 1
		
	index = 0
	for x in h_box_cards.get_child_count():
		var target = h_box_cards.get_child(index)
		if index >= 18:
			target.visible = false
		index += 1
	
func setup_remain():
	main_screen.disable_all_skill()
	
	var index = 0

	
	card_thumb_0.texture = null
	deck_name.text = "DRAW PILE"

	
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
			
			target.mydictkey = dict_key
		
			target.tags = main_screen.current_remaining_deck[dict_key]["tags"]
			target.myindex = main_screen.current_remaining_deck[dict_key]["index"]
			target.stack = main_screen.current_remaining_deck[dict_key]["stack"]
			
			target.mainscreen = main_screen
			
			
			target.setup_button()
			
			target.visible = true
			
			n += 1
			
		sort_grid()
	
	else:
		h_box_cards.visible = false
		deck_info.visible = true

func setup_discard():
	main_screen.disable_all_skill()
	
	var index = 0
	deck_name.text = "DISCARD PILE"
	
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
			
			target.mainscreen = main_screen
			
			
			target.setup_button()
			
			target.visible = true
			
			n += 1
			
		sort_grid()
	
	else:
		h_box_cards.visible = false
		deck_info.visible = true

func setup_deck():
	main_screen.disable_all_skill()
	
	
	var index = 0
	deck_name.text = "MY DECK"
	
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
			var target : MySkillButton = my_skill_0.duplicate()
			h_box_cards.add_child(target)
			
			var dict_key = str(allkeys[n])
			
			target.mydictkey = dict_key
		
			target.tags = main_screen.full_deck[dict_key]["tags"]
			target.myindex = main_screen.full_deck[dict_key]["index"]
			target.stack = main_screen.full_deck[dict_key]["stack"]
			
			target.mainscreen = main_screen
			
			
			target.setup_button()
			
			target.visible = true
			
			n += 1
			
		sort_grid()
	
	else:
		h_box_cards.visible = false
		deck_info.visible = true


func _on_tree_exited():
	main_screen.enable_all_skill()

@onready var color_rect = $ColorRect
@onready var deck_display_frame = $DeckDisplayFrame
@onready var expand_button = $ExpandButton


@onready var expand_arrow = $ExpandArrow

func _on_expand_arrow_2_pressed():
	if h_box_cards.get_child_count() > 18 and deck_display_frame.size.y == 328:
		expand_arrow.visible = false
		
		var tempfloat : float = h_box_cards.get_child_count()
		var target_size_y = 328 + ((ceili((tempfloat-18)/9)) * 80)
		
		var target_size_y2 = 233 + ((ceili((tempfloat-18)/9)) * 80)
		
		print("target size y is", target_size_y, "CEIL IS",  (h_box_cards.get_child_count()-18)/9)
		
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
			
		
		unexpand_arrow.visible = true
		
		
		unexpand_arrow.global_position.y = color_rect.global_position.y + color_rect.size.y + 2
		

func check_extend():
	if h_box_cards.get_child_count() > 18:
		
		await get_tree().create_timer(0.2).timeout
		_on_expand_arrow_2_pressed()

@onready var unexpand_arrow = $UnexpandArrow


func _on_unexpand_arrow_pressed():
	var index = 0
	
	unexpand_arrow.visible = false
	
	
	for x in h_box_cards.get_child_count():
		
		
		if index >= 18:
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
	
	expand_arrow.visible = true
	
