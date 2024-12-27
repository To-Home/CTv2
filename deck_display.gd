extends Control

class_name deckdis

@onready var deck_display = $"."


@onready var deck_name = $DeckDisplayFrame/DeckName
@onready var h_box_cards = $DeckDisplayFrame/HBoxCards
@onready var card_thumb_button_0 = $DeckDisplayFrame/HBoxCards/CardThumbButton0
@onready var card_thumb_0 = $DeckDisplayFrame/HBoxCards/CardThumbButton0/CardThumb0

var main_screen : main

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
		
		
		for x in main_screen.current_remaining_deck.size() - 1:
			
			var newdup = card_thumb_button_0.duplicate()
			card_thumb_button_0.add_sibling(newdup)
			h_box_cards.move_child(newdup, 0)
			
			var current = all_cards[numb]
			
			newdup.mainscreen = main_screen
			newdup.myindex = current
			newdup.get_child(0).texture = ItemDic.norm_items[str(current)]["thumbnail"]
			newdup.get_child(0).mouse_filter = 2
			numb += 1
	
	else:
		h_box_cards.visible = false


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
		
		
		for x in main_screen.current_trash_deck.size() - 1:
			
			var newdup = card_thumb_button_0.duplicate()
			card_thumb_button_0.add_sibling(newdup)
			h_box_cards.move_child(newdup, 0)
			
			var current = all_cards[numb]
			
			newdup.mainscreen = main_screen
			newdup.myindex = current
			newdup.get_child(0).texture = ItemDic.norm_items[str(current)]["thumbnail"]
			newdup.get_child(0).mouse_filter = 2
			numb += 1
			
	else:
		h_box_cards.visible = false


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
	print("SORT ", all_cards)
	print("SORT ", all_cards[0])
	print("SORT ", all_cards[1])
	print("SORT ", all_cards[2])
	print("SORT ", all_cards[	3])
	
	if main_screen.full_deck.size() > 0:
		var cur_index = all_cards[numb]
		card_thumb_0.texture = ItemDic.norm_items[str(cur_index)]["thumbnail"]
		card_thumb_button_0.mainscreen = main_screen
		card_thumb_button_0.myindex = cur_index
		
		numb += 1
		
		
		for x in main_screen.full_deck.size() - 1:
			
			var newdup = card_thumb_button_0.duplicate()
			card_thumb_button_0.add_sibling(newdup)
			h_box_cards.move_child(newdup, 0)
			
			var current = all_cards[numb]
			
			newdup.mainscreen = main_screen
			newdup.myindex = current
			newdup.get_child(0).texture = ItemDic.norm_items[str(current)]["thumbnail"]
			newdup.get_child(0).mouse_filter = 2
			
			
			numb += 1
			
	else:
		h_box_cards.visible = false
			


func _on_tree_exited():
	main_screen.enable_all_skill()
