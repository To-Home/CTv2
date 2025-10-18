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
	if TranslationServer.get_locale() == "ko":
		var original := target.text
		var font := target.get_theme_font("normal_font", "RichTextLabel")
		var stylebox := target.get_theme_stylebox("normal", "RichTextLabel")
		var max_width := target.size.x - stylebox.get_margin(SIDE_LEFT) - stylebox.get_margin(SIDE_RIGHT)

		var words := original.split(" ", false)
		var result := ""
		var current_line := ""
		var current_width := 0

		for word in words:
			var visible_word := strip_bbcode(word)
			var word_width = await get_visual_width(visible_word, target)
			var space_width := await get_visual_width(" ", target)

			var needs_space = current_line != ""
			var projected_width = current_width + word_width
			if current_line != "":
				projected_width += space_width

			if projected_width > max_width:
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
		return result


	else:
		return target.text
	
func strip_bbcode(text: String) -> String:
	var re := RegEx.new()
	re.compile("\\[/?[a-zA-Z0-9=#]+\\]")
	return re.sub(text, "", true)
	

func resize_tuto_text():
	mainscreen.tuto_desc_text.text = await mainscreen.wrap_text(mainscreen.tuto_desc_text)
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
		
		#TUTORIAL COMPLETE
		if FileAccess.file_exists("user://savegame0.save") == false:
			#var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
			#global_save_data.tutorial_complete = true
			
			#ResourceSaver.save(global_save_data, "user://savegame0.tres")
			
			var global_save_data = global_save.new()
			#ResourceSaver.save(global_save_data, "user://savegame0.tres")
	

			var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)	
			var parsed_save = JSON.parse_string(global_save_data.get_as_text())
			
			
			
			var testsavedata = {
			"tutorial_complete": true,
			"game_count": global_save_data.game_count,
			"win_rate": global_save_data.win_rate,
			"lose_count": global_save_data.lose_count,
			"win_count": global_save_data.win_count,
			}
			
			var jsonstring = JSON.stringify(testsavedata)
	
			save_file.store_line(jsonstring)
			
			save_file.close()
		
		else:
#			var global_save_data = global_save.new()
#			global_save_data.tutorial_complete = true
#			ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
			var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
			
			var parsed_save = JSON.parse_string(global_save_data.get_as_text())
			
			global_save_data.close()
			
			
			parsed_save["tutorial_complete"] = true
		
			var jsonstring = JSON.stringify(parsed_save)

			var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
			save_file.store_string(jsonstring)  # Writes your clean JSON
			save_file.close()

		
		SaveNum.tutorial_enabled = false	
				
		tween_position()
		
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("HELLO, INTERN!")
		mainscreen.tuto_desc_text.text += tr("\nWELCOME TO THE TEAM.")
		mainscreen.tuto_desc_text.text += tr("\nI'M YOUR SUPERVISOR, AND I'LL GUIDE YOU THROUGH YOUR JOB.")
		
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
		mainscreen.tuto_desc_text.text = tr("YOUR GOAL IS TO MAKE MONEY OFF THE MARKET BY TRADING STOCKS.")
	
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
		mainscreen.tuto_desc_text.text = tr("AT THE END OF EVERY FRIDAY, WE'LL CHECK IF YOU OWN AT LEAST THE TARGET AMOUNT.")
	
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
		mainscreen.tuto_desc_text.text = tr("IF YOU FAIL TO MEET THE TARGET, YOUR CONTRACT WILL BE TERMINATED - IN OTHER WORDS, YOU'LL BE [color=firebrick]KICKED OUT[/color].")
	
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
		mainscreen.tuto_desc_text.text = tr("YOUR BALANCE WILL RESET TO $1000 EVERY WEEK; STILL, YOU'LL BE GIVEN A BONUS BASED ON YOUR OVERACHIEVEMENT.")
	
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
		#mainscreen.tuto_desc_text.text = "SURVIVE FOR 8 WEEKS, OR 40 DAYS, AND YOU'LL EARN A WELL-DESERVED [color=green]PROMOTION[/color]."
		mainscreen.tuto_desc_text.text = tr("FOR THE [color=gold]DEMO VERSION[/color], YOU MUST SURVIVE FOR 4 WEEKS, OR 20 DAYS, TO WIN YOUR [color=green]PROMOTION[/color].")
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_text)
		highlight_node(mainscreen.day_text_3)
		highlight_node(mainscreen.day_text_4)
		
		set_arrow_pos(Vector2(727,593))
		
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
		mainscreen.tuto_desc_text.text = tr("ENOUGH SAID, LET'S GET INTO WORK. CLICK START TO BEGIN YOUR DAY.")
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		
		unhighlight_nodes()
		highlight_node(mainscreen.start_day_button)
		#highlight_node(mainscreen.day_text_3)
		
		set_arrow_pos(Vector2(1102,490))
		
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
		mainscreen.start_day_button_shine.visible = true
		
	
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
		mainscreen.tuto_desc_text.text = tr("AT THE START OF EACH DAY, TEN CARDS WILL BE QUEUED, READY TO TRIGGER.")
	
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
		mainscreen.tuto_desc_text.text = tr("THESE CARDS WILL BE RANDOMLY PICKED FROM YOUR DECK.")
	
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
		mainscreen.tuto_desc_text.text = tr("DURING THE MARKET PHASE, YOU MAY TAKE ONE OF TWO ACTIONS: TRADE, OR SKIP.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.button_controls)
		
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = true
		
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
		mainscreen.tuto_desc_text.text = tr("IF YOU EXPECT TO MAKE PROFIT, `TRADE' WOULD BE THE PREFERRED OPTION. USUALLY, THAT'D BE WHEN THE PRICE IS EXPECTED TO RISE.")
		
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
		mainscreen.tuto_desc_text.text = tr("PRESSING THIS BUTTON WILL AUTOMATICALLY BUY MAXIMUM AMOUNT OF SHARES POSSIBLE, AND SELL THEM AFTER ALL THE QUEUED CARDS TRIGGER.")
		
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
		
		


	elif mainscreen.tuto_current_step == 12:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("ON THE OTHER HAND, IF YOU DON'T LIKE THE CARDS YOU SEE, YOU CAN SKIP THE DAY TO EARN BONUS TOKENS INSTEAD.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.button_controls)
		highlight_node(mainscreen.all_skills_box)
		highlight_node(mainscreen.token_text)	
		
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
		mainscreen.tuto_desc_text.text = tr("TOKENS CAN BE USED TO MODIFY YOUR QUEUE. WITH TOKENS, YOU MAY DISCARD OR [color=gold]MOVE[/color] YOUR CARDS.\nTRY IT!")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.token_text)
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
		mainscreen.tuto_desc_text.text = tr("FIRST MODIFICATION OF THE DAY IS ALWAYS FREE; BUT THE COST WILL RISE EVERY TIME YOU MAKE AN EDIT.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.modify_cost_text)
		highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
		#set_arrow_pos(Vector2(808,550))
		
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
		mainscreen.tuto_desc_text.text = tr("TO SEE WHAT TRADING FEELS LIKE, LET'S END THE MARKET PHASE BY PRESSING `TRADE'.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.my_skills)
		#highlight_node(mainscreen.all_skills_box)
		
		mainscreen.buy_queued_button.disabled = false
		mainscreen.skip_round_button.disabled = true
		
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
		mainscreen.tuto_desc_text.text = tr("AS THE MARKET CLOSES, YOU WILL BE GRANTED BONUS TOKENS.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.token_text)
		highlight_node(mainscreen.day_end_holder)
		
		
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
		mainscreen.tuto_desc_text.text = tr("PRESS NEXT TO PROCEED TO AFTERMARKET.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.next_button)
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(1102,501))
		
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
		mainscreen.tuto_desc_text.text = tr("IN AFTERMARKET, YOU CAN CHOOSE TWO CARDS TO ADD TO THE DECK - ONE THAT LIFTS THE PRICE, AND ANOTHER THAT LOWERS IT.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		
		unhighlight_nodes()
		
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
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
		mainscreen.tuto_desc_text.text = tr("MAKE YOUR CHOICE, AND PRESS CONFIRM TO CONTINUE.")
		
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
		mainscreen.tuto_desc_text.text = tr("AFTER YOU SELECT THE CARDS, YOU'LL BE DIRECTED TO THE SHOP.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true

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
		mainscreen.tuto_desc_text.text = tr("HERE, YOU CAN UPGRADE AND DELETE CARDS FROM YOUR DECK, OR BUY POWERFUL PERKS.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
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
		mainscreen.tuto_desc_text.text = tr("LET'S TRY BUYING A PERK.")
		
		if mainscreen.tokens < 10:
			mainscreen.tokens += 10
			mainscreen.tuto_desc_text.text += tr("\nI'LL GIVE YOU A FEW TOKENS SO YOU CAN GIVE IT A TRY.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		
		mainscreen.end_day_shop.buy_perk_button.disabled = false
		mainscreen.end_day_shop.buy_perk_button.modulate = Color(1, 1, 1, 1)
		
		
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
		
		tween_position(Vector2(70,400))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("PERKS ARE POWERFUL PASSIVES THAT WILL ASSIST YOUR TRADES. SELECT ONE, AND LET'S MOVE TO THE NEXT DAY.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		highlight_node(mainscreen.start_day_button)
		
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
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
		mainscreen.tuto_desc_text.text = ""
		await get_tree().create_timer(0.5).timeout
		self.visible = true
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		tween_position(Vector2(464,104))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("OK, THIS IS YOUR BRIGHT NEW DAY!\nBUT... IT SEEMS LIKE YOUR HAND IS QUITE UNFAVORABLE.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		
		
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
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
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		tween_position(Vector2(464,104))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WE ARE SEEING TOO MANY CARDS THAT WILL NEGATIVELY AFFECT THE PRICE.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		
		
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
		#set_arrow_pos(Vector2(751,124))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#mainscreen.end_day_shop.perk_button.disabled = true
		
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
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		tween_position(Vector2(464,104))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("THAT'S OK THOUGH! WE HAVE SOME TIME UNTIL FRIDAY.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		
		
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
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
		
		
	
	elif mainscreen.tuto_current_step == 27:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		tween_position(Vector2(464,104))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("SINCE MAKING MONEY SEEMS OUT OF REACH TODAY, LET'S TRY SKIPPING TO EARN SOME TOKENS INSTEAD.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		
		
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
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
		
	
	
	elif mainscreen.tuto_current_step == 28:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		tween_position(Vector2(464,104))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WHEN YOU SKIP, YOUR BALANCE WILL REMAIN UNCHANGED AS YOU WON'T BUY ANY SHARES. HOWEVER, ALL CARDS WILL STILL TRIGGER REGULARLY.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		
		
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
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
				
	
	elif mainscreen.tuto_current_step == 29:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		tween_position(Vector2(464,104))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("OK, LET'S CLICK SKIP AND MOVE ON.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		highlight_node(mainscreen.button_controls)
		
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = false
		
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		#arrow.visible = false
		set_arrow_pos(Vector2(1162,480))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true
				
				
	elif mainscreen.tuto_current_step == 30:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		mainscreen.tuto_desc_text.text = ""
		tween_position(Vector2(234,376))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("SKIPPING AT THE RIGHT MOMENTS FOR EXTRA TOKENS CAN BE CRUCIAL FOR YOUR SUCCESS.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.token_text)
		highlight_node(mainscreen.day_end_holder)
		#highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.button_controls)
		
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = false
		
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
		#set_arrow_pos(Vector2(770,393))
		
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
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		#tween_position(Vector2(464,104))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("AFTER ALL, IT'S TOKENS NOT DOLLARS THAT GETS YOU PERKS, BETTER CARDS, AND OPTIMAL HANDS.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.token_text)
		highlight_node(mainscreen.day_end_holder)
		#highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.button_controls)
		
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = false
		
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
		#set_arrow_pos(Vector2(770,393))
		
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
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		#tween_position(Vector2(464,104))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("OK, NOW TRY GOING THROUGH THE AFTERMARKET ON YOUR OWN. I'LL SEE YOU TOMORROW!")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		#highlight_node(mainscreen.token_text)
		#highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.button_controls)
		highlight_node(mainscreen.next_button)
		
		
		mainscreen.next_button.disabled = false
		
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(1102,501))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true		
		
	
	
	
	elif mainscreen.tuto_current_step == 33:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow.visible = false
		mainscreen.tuto_desc_text.text = ""
		tween_position(Vector2(464,104))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("DID YOU CHOOSE YOUR CARDS WISELY?\nWELL THEN, THERE'S JUST ONE MORE THING I GOTTA TELL YOU - THAT IS THE COMBO SYSTEM.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)

		
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
	
		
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
	
	
	
	elif mainscreen.tuto_current_step == 34:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("HAVING FIVE OR MORE CARDS OF THE SAME [color=gold]TYPE[/color] NEXT TO EACH OTHER, WILL CREATE A COMBO.")
		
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
	
	
	elif mainscreen.tuto_current_step == 35:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("ALL CARDS THAT MAKE UP THE COMBO WILL TRIGGER TWICE.")
		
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
	
	elif mainscreen.tuto_current_step == 36:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("BE MINDFUL OF THESE COMBOS!\nTHEY CAN HAVE A GREAT IMPACT IN THE MARKET.")
		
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
	
	
	elif mainscreen.tuto_current_step == 37:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WELL THEN...")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)

		
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
	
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


	
	elif mainscreen.tuto_current_step == 38:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("I GUESS THAT'S IT FOR ME!")
		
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


	
	elif mainscreen.tuto_current_step == 39:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("I'LL LEAVE THE REST FOR YOU TO DISCOVER ON YOUR OWN.")
		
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

	
	
	elif mainscreen.tuto_current_step == 40:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("NOW REMEMBER, ALTHOUGH YOUR GOAL IS TO HIT THE TARGET BEFORE THE END OF EVERY FRIDAY...")
		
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

	elif mainscreen.tuto_current_step == 41:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		tween_position(Vector2(466,220))
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("...DON'T GET RECKLESS TO A POINT THE PRICE EXCEEDS YOUR BALANCE. YOU WON'T BE ABLE TO BUY ANYTHING ONCE THAT HAPPENS.\n\nBE SELF-AWARE OF YOUR ACTIONS, OK?")

		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.price_var)
		
		
	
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
	
	
	elif mainscreen.tuto_current_step == 42:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("I HOPE TO SEE YOU FOR A LONG TIME.\nI WISH YOU THE BEST OF LUCK!")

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

	
	
	elif mainscreen.tuto_current_step == 43:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		mainscreen.tutorial_enabled = false
		mainscreen.next_month_good.play()
		mainscreen.ap.play("shop_trigger_off")
		
		unhighlight_nodes()
		
		mainscreen.set_achievement("ACH_TUTOEND")
		self.visible = false
		
		
		#TUTORIAL COMPLETE
		#ran this script at start
#		if FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/savegame" + str(SaveNum.save_number) + ".tres") == false:
#			var global_save_data: global_save = SafeResourceLoader.load("user://savegame0.tres") as global_save
#			global_save_data.tutorial_complete = true
#
#			ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
#		else:
#			var global_save_data = global_save.new()
#			global_save_data.tutorial_complete = true
#			ResourceSaver.save(global_save_data, "user://savegame0.tres")
#
				
		
@onready var tut_color_rect = $TutColorRect


func trigger_alt_start_1():
	if mainscreen.alt_start_1_current_step == 1:
		
		tween_position()
		
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WE MEET AGAIN, INTERN!")
		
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

	
	
	elif mainscreen.alt_start_1_current_step == 2:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("OR PERHAPS, I SHOULDN'T BE CALLING YOU THAT ANYMORE.")
		mainscreen.tuto_desc_text.text += tr("\nYOU ARE NOW FULLY ONE OF US, AFTER ALL.")
	
		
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
		
	
	
	elif mainscreen.alt_start_1_current_step == 3:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("ANYHOW...\nI HAD A NEWS TO DELIVER.")
	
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
	
	
	elif mainscreen.alt_start_1_current_step == 4:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("AS YOU'VE GAINED SOME EXPERIENCE NOW, THE TEAM EXPECTS A SLIGHT MORE FROM YOU.")
	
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
		
	elif mainscreen.alt_start_1_current_step == 5:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("THIS MEANS HIGHER TARGET, AND LOWER TOKENS.")
	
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
	
	
	
	elif mainscreen.alt_start_1_current_step == 6:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("BUT THAT'S NOT ALL!")
	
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
	
	elif mainscreen.alt_start_1_current_step == 7:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("YOU SEE, A FEW OF OUR CLIENTS HAS TAKEN NOTICE OF YOUR RECENT SUCCESS.")
	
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
		
	
	
	elif mainscreen.alt_start_1_current_step == 8:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("THEY'D LIKE TO GET TO KNOW YOU BETTER.")
	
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
		
	
	elif mainscreen.alt_start_1_current_step == 9:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("YOU'LL BE STARTING WITH AN EXTRA CONNECTION FROM NOW ON.")
		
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
		
		
		mainscreen.load_day_end_shop()
		mainscreen.shop_loaded = true
		
		tween_position(Vector2(476,372))
	
	
	elif mainscreen.alt_start_1_current_step == 10:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("NO NEED TO BE SHY.\nI'M SURE THIS WILL LEAD TO... GREAT OPPORTUNITIES.")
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

	
	elif mainscreen.alt_start_1_current_step == 11:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("YOU KNOW, WE WON'T HAVE MUCH CARDS ON THE TABLE IF IT WEREN'T FOR THEM.")
		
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
	
	
	elif mainscreen.alt_start_1_current_step == 12:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("...")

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
		
		
	elif mainscreen.alt_start_1_current_step == 13:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WELL, THAT'S ALL I HAD TO SAY FOR NOW.")
		mainscreen.tuto_desc_text.text += tr("\n\nBE SAFE, TIL WE MEET AGAIN!")
		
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

	
	
	elif mainscreen.alt_start_1_current_step == 14:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.next_month_good.play()
		mainscreen.ap.play("shop_trigger_off")
		
		unhighlight_nodes()
		
		self.visible = false
		
		mainscreen.alt_start_1_current_step = 0
		mainscreen.start_day_button.disabled = true


