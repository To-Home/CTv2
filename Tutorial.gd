extends Control

class_name tutorial_class


#THIS IS WHERE THE TUTORIAL SCRIPT GOES

@export var mainscreen : main

var ex_highlighted_nodes : Dictionary= {
	
	1: {"node" : 0,
		"prev_parent" : 0,
		"child_index" : 0
		}
	
}

var highlighted_nodes : Dictionary

var prev_parent

func highlight_node(target_node):
	
	var newdictkey = highlighted_nodes.size()
	
	highlighted_nodes[newdictkey] = {
		"node" : target_node,
		"prev_parent" : target_node.get_parent(),
		"child_index" : target_node.get_index()
	}
	
	target_node.reparent(mainscreen.highlighted_nodes)

func unhighlight_nodes():
	var key = 0
	
	for x in highlighted_nodes.size():
		var target = highlighted_nodes[key]["node"]
		
		target.reparent(highlighted_nodes[key]["prev_parent"])
		highlighted_nodes[key]["prev_parent"].move_child(target, highlighted_nodes[key]["child_index"])
		
		highlighted_nodes.erase(key)
		
		key += 1
	

func resize_tuto_text():
	mainscreen.tuto_desc_frame.size.y = mainscreen.tuto_desc_text.get_content_height() + 10
	mainscreen.tuto_message_frame.size.y = mainscreen.tuto_desc_frame.size.y + 50

	mainscreen.tuto_message_dir.position.y = mainscreen.tuto_message_frame.size.y + 5
	
	mainscreen.tuto_message.position.y = mainscreen.tuto_portrait.position.y - (mainscreen.tuto_message_frame.size.y + 10)


signal tween_position_finished
func tween_position(target_pos : Vector2 = Vector2(466,193)):
	var pos_tween = mainscreen.tuto_body.create_tween()
	pos_tween.tween_property(mainscreen.tuto_body, "position", target_pos, 0.2).from(0.0)
		
	await get_tree().create_timer(0.2).timeout
	
	tween_position_finished.emit()

@onready var arrow = $Arrow
@onready var arrow_texture = $Arrow/ArrowTexture

func set_arrow_pos(arrow_pos: Vector2):
	
	arrow.position = arrow_pos
	arrow.visible = true
	
	

func trigger_next_tutorial():
	if mainscreen.tuto_current_step == 1:
		tween_position()
		
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "HELLO, INTERN!"
		mainscreen.tuto_desc_text.text += "\nWELCOME TO THE TEAM."
		mainscreen.tuto_desc_text.text += "\nI'M YOUR SUPERVISOR, AND I'LL GUIDE YOU THROUGH YOUR JOB."
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		mainscreen.tuto_next.visible = false
		#arrow.visible = false
		
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	elif mainscreen.tuto_current_step == 2:
		
		
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "YOUR GOAL IS TO MAKE MONEY OFF THE MARKET BY TRADING STOCKS."
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	elif mainscreen.tuto_current_step == 3:
		
		
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "AT THE END OF EVERY FRIDAY, WE'LL DEDUCT THE SET TARGET AMOUNT FROM YOUR BALANCE."
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		highlight_node(mainscreen.trade_asset)
		
		set_arrow_pos(Vector2(1107,126))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	elif mainscreen.tuto_current_step == 4:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "IF YOU FAIL TO MEET THE TARGET, YOUR CONTRACT WILL BE TERMINATED - IN OTHER WORDS, YOU'LL BE [color=firebrick]FIRED[/color]."
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		#unhighlight_nodes()
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	elif mainscreen.tuto_current_step == 4.1:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "YOUR BALANCE WILL RESET TO $1000 EVERY WEEK; STILL, YOU'LL BE GIVEN A BONUS BASED ON YOUR OVERACHIEVEMENT."
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		#unhighlight_nodes()
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	
	
	elif mainscreen.tuto_current_step == 5:
		
		tween_position(Vector2(819,366))
		await tween_position_finished
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "SURVIVE FOR 8 WEEKS, OR 40 DAYS, AND YOU'LL EARN A WELL-DESERVED [color=green]PROMOTION[/color]."
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_text)
		highlight_node(mainscreen.day_text_3)
		
		set_arrow_pos(Vector2(813,206))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	elif mainscreen.tuto_current_step == 6:
		mainscreen.tuto_desc_text.text = ""
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		tween_position(Vector2(466,193))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "ENOUGH SAID, LET'S GET IT TO WORK. CLICK START TO BEGIN YOUR DAY."
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		
		unhighlight_nodes()
		highlight_node(mainscreen.start_day_button)
		#highlight_node(mainscreen.day_text_3)
		
		set_arrow_pos(Vector2(674,580))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true
		
		mainscreen.start_day_button.disabled = false
		
	
	elif mainscreen.tuto_current_step == 7:
		self.visible = false
		mainscreen.mouse_blocker.visible = true
		arrow.visible = false
		mainscreen.tuto_desc_text.text = ""
		
		await get_tree().create_timer(2.5).timeout
		
		self.visible = true
		
		mainscreen.mouse_blocker.visible = false
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		tween_position(Vector2(809,93))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "AT THE START OF EACH DAY, TEN CARDS WILL BE QUEUED, READY TO TRIGGER."
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
#		mainscreen.buy_queued_button.disabled = true
#		mainscreen.skip_round_button.disabled = true
#		mainscreen.all_cards_button.disabled = true
#		mainscreen.remaining_cards_button.disabled = true
#		mainscreen.discard_cards_button.disabled = true
#
		#highlight_node(mainscreen.day_text_3)
		
		set_arrow_pos(Vector2(521,459))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
		


	elif mainscreen.tuto_current_step == 8:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		tween_position()
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "THESE CARDS WILL BE RANDOMLY PICKED FROM YOUR DECK."
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		
		
		#unhighlight_nodes()
		highlight_node(mainscreen.all_cards_button)
		highlight_node(mainscreen.deck_display_holder)
		highlight_node(mainscreen.discard_cards_button)
		highlight_node(mainscreen.remaining_cards_button)
#		mainscreen.buy_queued_button.disabled = true
#		mainscreen.skip_round_button.disabled = true
#		mainscreen.all_cards_button.disabled = true
#		mainscreen.remaining_cards_button.disabled = true
#		mainscreen.discard_cards_button.disabled = true
#
		#highlight_node(mainscreen.day_text_3)
		
		set_arrow_pos(Vector2(1103,434))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
		

	elif mainscreen.tuto_current_step == 9:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		if mainscreen.deck_display_holder.get_child_count() > 0:
			mainscreen.deck_display_holder.get_child(0).queue_free()
			mainscreen.temp_chart.visible = false
		
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "DURING THE MARKET PHASE, YOU MAY TAKE ONE OF TWO ACTIONS: TRADE, OR SKIP."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.button_controls)
		
		
		
		set_arrow_pos(Vector2(1100,476))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
		
	
	
	elif mainscreen.tuto_current_step == 10:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "IF YOU EXPECT THE QUEUED CARDS TO LIFT THE PRICE, `TRADE' WOULD BE THE PREFERRED OPTION."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.button_controls)
		highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(1048,476))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	elif mainscreen.tuto_current_step == 11:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "PRESSING THIS BUTTON WILL AUTOMATICALLY BUY MAXIMUM AMOUNT OF SHARES POSSIBLE, AND SELL THEM AFTER ALL THE QUEUED CARDS TRIGGER."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		#highlight_node(mainscreen.button_controls)
		highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(1048,476))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
		


	elif mainscreen.tuto_current_step == 12:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "ON THE OTHER HAND, IF YOU DON'T LIKE THE CARDS YOU SEE, YOU CAN SKIP THE DAY TO EARN BONUS TOKENS INSTEAD."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		#unhighlight_nodes()
		#highlight_node(mainscreen.button_controls)
		#highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(1158,476))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
		


	elif mainscreen.tuto_current_step == 13:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "TOKENS CAN BE USED TO MODIFY YOUR QUEUE. WITH TOKENS, YOU MAY DISCARD OR [color=gold]MOVE[/color] YOUR CARDS.\nTRY IT!"
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.card_modes)
		highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(808,435))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true
		
		


	elif mainscreen.tuto_current_step == 14:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "FIRST MODIFICATION OF THE DAY IS ALWAYS FREE; BUT THE COST WILL RISE EVERY TIME YOU MAKE AN EDIT."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.modify_cost_text)
		highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(808,550))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
	
		
		
	elif mainscreen.tuto_current_step == 15:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		tween_position(Vector2(876,64))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "TO SEE WHAT TRADING FEELS LIKE, LET'S END THE MARKET PHASE BY PRESSING `TRADE'."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.my_skills)
		#highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(1050,480))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true
		
	
	
	elif mainscreen.tuto_current_step == 16:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		arrow.visible = false
		
		tween_position()
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "AS THE MARKET CLOSES, YOU WILL BE GRANTED BONUS TOKENS."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.token_text)
		#highlight_node(mainscreen.all_skills_box)
		
		
		set_arrow_pos(Vector2(1053,600))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
	
	elif mainscreen.tuto_current_step == 17:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "PRESS NEXT TO PROCEED TO AFTERMARKET."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.next_button)
		mainscreen.next_button.disabled = false
		
		#highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(674,598))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true
		
	
	elif mainscreen.tuto_current_step == 18:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow.visible = false
		
		tween_position(Vector2(876,64))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "IN AFTERMARKET, YOU CAN CHOOSE TWO CARDS TO ADD TO THE DECK - ONE THAT LIFTS THE PRICE, AND ANOTHER THAT LOWERS IT."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		
		unhighlight_nodes()
		
		mainscreen.next_button.disabled = false
		
		#highlight_node(mainscreen.all_skills_box)
		
		
		#set_arrow_pos(Vector2(674,598))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		highlight_node(mainscreen.day_end_holder)
		
		
		mainscreen.tuto_next.visible = true
		
	
	elif mainscreen.tuto_current_step == 19:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "MAKE YOUR CHOICE, AND PRESS CONFIRM TO CONTINUE."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		
		#mainscreen.end_day_shop.confirm_button.disabled = false
		
		#highlight_node(mainscreen.all_skills_box)
		
		#arrow.visible = false
		set_arrow_pos(Vector2(850,175))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		#mainscreen.end_day_shop.confirm_button.disabled = true
		#mainscreen.end_day_shop.reroll_shop_button.disabled = true	

		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true
		
	
	
	elif mainscreen.tuto_current_step == 20:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "AFTER YOU SELECT THE CARDS, YOU'LL BE DIRECTED TO THE SHOP."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		
		mainscreen.next_button.disabled = false

		#highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
		#set_arrow_pos(Vector2(853,163))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0

		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
	
	elif mainscreen.tuto_current_step == 21:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "HERE, YOU CAN UPGRADE AND DELETE CARDS FROM YOUR DECK, OR BUY POWERFUL PERKS."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		
		mainscreen.next_button.disabled = false
		
		#highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
		#set_arrow_pos(Vector2(853,163))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		

		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
	
	elif mainscreen.tuto_current_step == 22:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "LET'S TRY BUYING A PERK."
		
		if mainscreen.tokens < 10:
			mainscreen.tokens += 10
			mainscreen.tuto_desc_text.text += "\nI'LL GIVE YOU A FEW TOKENS SO YOU CAN GIVE IT A TRY."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		
		mainscreen.end_day_shop.buy_perk_button.disabled = false
		
		#highlight_node(mainscreen.all_skills_box)
		
		#arrow.visible = false
		arrow_texture.rotation_degrees = -90
		set_arrow_pos(Vector2(716,395))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		mainscreen.end_day_shop.perk_button.disabled = true
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true
	
	elif mainscreen.tuto_current_step == 23:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		tween_position(Vector2(844,372))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "PERKS ARE POWERFUL PASSIVES THAT WILL ASSIST YOUR TRADES. SELECT ONE, AND LET'S MOVE TO THE NEXT DAY."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		highlight_node(mainscreen.start_day_button)
		
		mainscreen.next_button.disabled = false
		
		#highlight_node(mainscreen.all_skills_box)
		
		#set_arrow_pos(Vector2(751,124))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		mainscreen.end_day_shop.perk_button.disabled = true
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true
	
	
	
	elif mainscreen.tuto_current_step == 24:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow.visible = false
		
		tween_position(Vector2(464,104))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "ONE LAST THING TO KNOW IS THE COMBO SYSTEM."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)

		
		mainscreen.next_button.disabled = false
		
	
		
		#set_arrow_pos(Vector2(751,124))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		

		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	
	
	elif mainscreen.tuto_current_step == 25:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "HAVING FIVE OR MORE CARDS OF THE SAME TYPE NEXT TO EACH OTHER, WILL CREATE A COMBO."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)

		
		
		
	
		#arrow.visible = false
		set_arrow_pos(Vector2(318,480))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		

		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	
	elif mainscreen.tuto_current_step == 26:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "ALL CARDS THAT MAKE UP THE COMBO WILL TRIGGER TWICE."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)

		
		
		
	
		#arrow.visible = false
		set_arrow_pos(Vector2(318,490))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		

		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	elif mainscreen.tuto_current_step == 27:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "BE MINDFUL OF THESE COMBOS!\nTHEY CAN HAVE A GREAT IMPACT IN THE MARKET."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)

		
		
		
	
		#arrow.visible = false
		set_arrow_pos(Vector2(318,490))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		

		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	
	elif mainscreen.tuto_current_step == 28:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "OK, THEN..."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)

		
		mainscreen.next_button.disabled = false
		
	
		arrow.visible = false
		#set_arrow_pos(Vector2(318,490))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		

		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true


	
	elif mainscreen.tuto_current_step == 29:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "I THINK I'VE SAID ENOUGH."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)

		
		
	
		arrow.visible = false
		#set_arrow_pos(Vector2(318,490))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		

		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true


	
	elif mainscreen.tuto_current_step == 30:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "I'LL LEAVE THE REST FOR YOU TO DISCOVER ON YOUR OWN."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)

		
		
	
		arrow.visible = false
		#set_arrow_pos(Vector2(318,490))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		

		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true

	
	
	elif mainscreen.tuto_current_step == 31:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "JUST REMEMBER, THE TARGET AMOUNT WILL BE DEDUCTED FROM YOUR BALANCE AT THE END OF EVERY FRIDAY."
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.trade_asset)

		
		
	
		arrow.visible = false
		#set_arrow_pos(Vector2(318,490))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		

		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true

	
	elif mainscreen.tuto_current_step == 32:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = "...PLEASE TRY NOT TO GET FIRED.\nI WISH YOU THE BEST OF LUCK!"
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()

		
		
	
		arrow.visible = false
		#set_arrow_pos(Vector2(318,490))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0

		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true

	
	
	elif mainscreen.tuto_current_step == 33:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.next_month_good.play()
		mainscreen.ap.play("shop_trigger_off")
		
		unhighlight_nodes()
		
		
		self.visible = false
		
		
		#TUTORIAL COMPLETE
		if FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/savegame" + str(SaveNum.save_number) + ".tres") == false:
			var global_save_data: global_save = load("user://savegame0.tres") as global_save
			global_save_data.tutorial_complete = true
			
			ResourceSaver.save(global_save_data, "user://savegame0.tres")
			
		else:
			var global_save_data = global_save.new()
			global_save_data.tutorial_complete = true
			ResourceSaver.save(global_save_data, "user://savegame0.tres")
		
				
		
	
	
	
	
	
	
#	elif mainscreen.tuto_current_step == 18:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		#mainscreen.mouse_blocker.visible = true
#
#		tween_position(Vector2(903,286))
#		await tween_position_finished
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = "IN AFTERMARKET, YOU CAN CHOOSE TO EITHER FIND NEW CARDS, OR VISIT THE SHOP."
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		unhighlight_nodes()
#		highlight_node(mainscreen.day_end_holder)
#
#
#
#		#highlight_node(mainscreen.all_skills_box)
#
#		#set_arrow_pos(Vector2(674,598))
#		arrow.visible = false
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		#DISPLAY TEXT
#		mainscreen.new_message.play()
#		var desc_tween = mainscreen.tuto_desc_text.create_tween()
#		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
#
#		await get_tree().create_timer(0.4).timeout
#		mainscreen.new_message.stop()
#
#		mainscreen.tuto_next.visible = true
#
#
#	elif mainscreen.tuto_current_step == 19:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		#mainscreen.mouse_blocker.visible = false
#		mainscreen.end_day_shop.new_cards_button.disabled = false
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = "AS WE ARE CURRENTLY SHORT ON TOKENS, LET'S LOOK FOR SOME CARDS."
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		unhighlight_nodes()
#		highlight_node(mainscreen.day_end_holder)
#
#
#
#		#highlight_node(mainscreen.all_skills_box)
#
#		set_arrow_pos(Vector2(300,96))
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		#DISPLAY TEXT
#		mainscreen.new_message.play()
#		var desc_tween = mainscreen.tuto_desc_text.create_tween()
#		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
#
#		await get_tree().create_timer(0.4).timeout
#		mainscreen.new_message.stop()
#
#		#mainscreen.tuto_next.visible = true
#
#
#	elif mainscreen.tuto_current_step == 20:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#		arrow.visible = false
#
#		await get_tree().create_timer(0.2).timeout
#		self.visible = true
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = "YOU MUST ALWAYS PICK TWO CARDS IN THIS SCREEN: ONE CARD THAT LIFTS THE PRICE, AND THE OTHER THAT LOWERS IT."
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		unhighlight_nodes()
#		highlight_node(mainscreen.day_end_holder)
#
#
#
#		#highlight_node(mainscreen.all_skills_box)
#
#		#set_arrow_pos(Vector2(349,96))
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		#DISPLAY TEXT
#		mainscreen.new_message.play()
#		var desc_tween = mainscreen.tuto_desc_text.create_tween()
#		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
#
#		await get_tree().create_timer(0.4).timeout
#		mainscreen.new_message.stop()
#
#		mainscreen.tuto_next.visible = true
#
#
#	elif mainscreen.tuto_current_step == 21:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#		arrow.visible = false
#
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = "MAKE YOUR CHOICE, PRESS CONFIRM, AND LET'S MOVE ON TO THE NEXT DAY."
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		unhighlight_nodes()
#		highlight_node(mainscreen.day_end_holder)
#		highlight_node(mainscreen.start_day_button)
#
#		#mainscreen.end_day_shop.confirm_button.disabled = false
#		mainscreen.end_day_shop.reroll_shop_button.disabled = false
#		#highlight_node(mainscreen.all_skills_box)
#
#		#set_arrow_pos(Vector2(349,96))
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		#DISPLAY TEXT
#		mainscreen.new_message.play()
#		var desc_tween = mainscreen.tuto_desc_text.create_tween()
#		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
#
#		await get_tree().create_timer(0.4).timeout
#		mainscreen.new_message.stop()
#
#		#mainscreen.tuto_next.visible = true
#
#
#
#	elif mainscreen.tuto_current_step == 22:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		tween_position()
#		await tween_position_finished
#
#
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = "ONE LAST THING TO KNOW ABOUT THE CARDS ARE COMBOS."
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		unhighlight_nodes()
#
#
#		#set_arrow_pos(Vector2(349,96))
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		#DISPLAY TEXT
#		mainscreen.new_message.play()
#		var desc_tween = mainscreen.tuto_desc_text.create_tween()
#		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
#
#		await get_tree().create_timer(0.4).timeout
#		mainscreen.new_message.stop()
#
#		mainscreen.tuto_next.visible = true
#
#
#	elif mainscreen.tuto_current_step == 23:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = "PLACING THREE OR MORE CARDS OF THE SAME TYPE NEXT TO EACH OTHER, WILL CREATE A COMBO."
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		unhighlight_nodes()
#		highlight_node(mainscreen.all_skills_box)
#
#
#		#set_arrow_pos(Vector2(349,96))
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		#DISPLAY TEXT
#		mainscreen.new_message.play()
#		var desc_tween = mainscreen.tuto_desc_text.create_tween()
#		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
#
#		await get_tree().create_timer(0.4).timeout
#		mainscreen.new_message.stop()
#
#		mainscreen.tuto_next.visible = true
#
#
#	elif mainscreen.tuto_current_step == 24:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = "COMBOS WILL RETRIGGER ALL CARDS INSIDE THAT COMBO."
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		unhighlight_nodes()
#		highlight_node(mainscreen.all_skills_box)
#
#
#		#set_arrow_pos(Vector2(349,96))
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		#DISPLAY TEXT
#		mainscreen.new_message.play()
#		var desc_tween = mainscreen.tuto_desc_text.create_tween()
#		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
#
#		await get_tree().create_timer(0.4).timeout
#		mainscreen.new_message.stop()
#
#		mainscreen.tuto_next.visible = true
#
#
#
#	elif mainscreen.tuto_current_step == 25:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = "CARDS THAT MAKE A COMBO WILL SHINE WHEN YOU HOVER YOUR MOUSE OVER IT."
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		unhighlight_nodes()
#		highlight_node(mainscreen.all_skills_box)
#
#
#		set_arrow_pos(Vector2(238,482))
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		#DISPLAY TEXT
#		mainscreen.new_message.play()
#		var desc_tween = mainscreen.tuto_desc_text.create_tween()
#		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
#
#		await get_tree().create_timer(0.4).timeout
#		mainscreen.new_message.stop()
#
#		mainscreen.tuto_next.visible = true
#
#
#	elif mainscreen.tuto_current_step == 26:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = "OK, NOW I'LL LEAVE YOU TO GO THROUGH THE DAY ON YOUR OWN."
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		unhighlight_nodes()
#		highlight_node(mainscreen.all_skills_box)
#
#
#		set_arrow_pos(Vector2(238,482))
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		#DISPLAY TEXT
#		mainscreen.new_message.play()
#		var desc_tween = mainscreen.tuto_desc_text.create_tween()
#		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
#
#		await get_tree().create_timer(0.4).timeout
#		mainscreen.new_message.stop()
#
#		mainscreen.tuto_next.visible = true
#
#
#	elif mainscreen.tuto_current_step == 27:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = "OK, NOW I'LL LEAVE YOU TO GO THROUGH THE DAY ON YOUR OWN."
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		unhighlight_nodes()
#		#highlight_node(mainscreen.all_skills_box)
#
#
#		#set_arrow_pos(Vector2(238,482))
#
#		self.visible = false
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		#DISPLAY TEXT
#		mainscreen.new_message.play()
#		var desc_tween = mainscreen.tuto_desc_text.create_tween()
#		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
#
#		await get_tree().create_timer(0.4).timeout
#		mainscreen.new_message.stop()
#
#		#mainscreen.tuto_next.visible = true
#
#
#
#
#
#
