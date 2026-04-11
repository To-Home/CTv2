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
@onready var tut_mouse_blocker = $TutMouseBlocker

var prev_parent

func highlight_node(target_node):
	
	var newdictkey = highlighted_nodes.size()
	
	highlighted_nodes[newdictkey] = {
		"node" : target_node,
		"prev_parent" : target_node.get_parent(),
		"child_index" : target_node.get_index()
	}
	
	target_node.reparent(mainscreen.highlighted_nodes)
	
	if tut_mouse_blocker.visible == false:
		mainscreen.recursive_update_button_focus(target_node, 2)
	
func unhighlight_nodes():
	var key = 0
	
	for x in highlighted_nodes.size():
		mainscreen.recursive_update_button_focus(highlighted_nodes[key]["node"], 0)
		var target = highlighted_nodes[key]["node"]
		
		target.reparent(highlighted_nodes[key]["prev_parent"])
		highlighted_nodes[key]["prev_parent"].move_child(target, highlighted_nodes[key]["child_index"])
		
		highlighted_nodes.erase(key)
		
		key += 1
	
	
	#mainscreen.recursive_update_button_focus(self, 2)
	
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

@onready var arrow_2 = $Arrow2
@onready var arrow_texture_2 = $Arrow2/ArrowTexture2


func set_arrow_pos(arrow_pos: Vector2):
	
	arrow.position = arrow_pos
	arrow.visible = true
	

func set_arrow_pos2(arrow_pos: Vector2):
	
	arrow_2.position = arrow_pos
	arrow_2.visible = true
	

func trigger_next_tutorial():
	mainscreen.recursive_update_button_focus(mainscreen, 0)
	mainscreen.recursive_update_button_focus(self, 2)
		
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
			"tutorial_complete": global_save_data.tutorial_complete,
			"game_count": global_save_data.game_count,
			"win_rate": global_save_data.win_rate,
			"lose_count": global_save_data.lose_count,
			"win_count": global_save_data.win_count,
			
			"char1_locked": global_save_data.char1_locked,
			"char2_locked": global_save_data.char2_locked,
			"char3_locked": global_save_data.char3_locked,
			"char4_locked": global_save_data.char4_locked,
			"char5_locked": global_save_data.char5_locked,
			"char6_locked": global_save_data.char6_locked,
			"char7_locked": global_save_data.char7_locked,
			"char8_locked": global_save_data.char8_locked,
			"char9_locked": global_save_data.char9_locked,
			"char10_locked": global_save_data.char10_locked,
			"char11_locked": global_save_data.char11_locked,
			"char12_locked": global_save_data.char12_locked,
			
			
			"meta1001_locked": global_save_data.meta1001_locked,
			
			"ach_queue_dic": global_save_data.ach_queue_dic.duplicate(),
			"difficulty_status": global_save_data.difficulty_status.duplicate(),
			
			
			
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
		arrow.visible = false
			
		tween_position()
		
		mainscreen.cursed_shop_chance = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("HELLO, INTERN!")
		mainscreen.tuto_desc_text.text += tr("\nWELCOME TO THE TEAM.")
		mainscreen.tuto_desc_text.text += tr("\nI'M YOUR SUPERVISOR, AND I'LL GUIDE YOU THROUGH YOUR JOB.")
		
		if mainscreen.difficulty == -1:
			mainscreen.tuto_desc_text.text = mainscreen.tuto_desc_text.text.replace(tr("INTERN"), tr("TRAINEE"))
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
		mainscreen.tuto_desc_text.text = tr("AT THE END OF EVERY FRIDAY, WE'LL CHECK IF YOUR BALANCE AT LEAST MEETS THE TARGET AMOUNT.")
	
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
		mainscreen.tuto_desc_text.text = tr("IF YOU FAIL TO REACH THE TARGET, YOU'LL BE [color=firebrick]FIRED[/color], IMMEDIATELY.")
	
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
		if OS.has_feature("DEMO"):
			mainscreen.tuto_desc_text.text = tr("FOR THE [color=gold]DEMO VERSION[/color], YOU MUST SURVIVE 3 WEEKS, OR 15 DAYS, TO WIN YOUR [color=green]PROMOTION[/color].")
		else:
			mainscreen.tuto_desc_text.text = tr("AS AN [color=gold]INTERN[/color], YOU MUST SURVIVE 6 WEEKS, OR 30 DAYS, TO WIN YOUR [color=green]PROMOTION[/color].")
		
			if mainscreen.difficulty == -1:
				mainscreen.tuto_desc_text.text = tr("AS A [color=gold]TRAINEE[/color], YOU MUST SURVIVE 6 WEEKS, OR 30 DAYS, TO WIN YOUR [color=green]PROMOTION[/color].")
			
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
		tween_position(Vector2(466,125))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("AT THE START OF EACH DAY, TEN CARDS WILL BE DRAWN FROM YOUR DECK.")
	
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
		#tween_position()
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WE CONTROL THE DAILY STOCK PRICES THROUGH THESE CARDS. HOVER OVER THEM, TO SEE EACH OF THEIR EFFECTS.")
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		
		
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.deck_display_holder)
		#highlight_node(mainscreen.discard_cards_button)
		#highlight_node(mainscreen.remaining_cards_button)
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
		
		#mainscreen.tuto_next.visible = true
		
		if mainscreen.is_controller == true:
			mainscreen.tuto_next.visible = true
			
		

	elif mainscreen.tuto_current_step == 9:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		if mainscreen.deck_display_holder.get_child_count() > 0:
			mainscreen.deck_display_holder.get_child(0).queue_free()
			mainscreen.temp_chart.visible = false
		
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("CARDS WILL TRIGGER FROM LEFT TO RIGHT ONCE THE MARKET OPENS.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = true
		
		#set_arrow_pos(Vector2(1100,476))
		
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
		mainscreen.tuto_desc_text.text = tr("GENERALLY, YOU'D WANT TO `TRADE' WHEN THE PRICE IS EXPECTED TO RISE, AND `SKIP' IF NOT.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.button_controls)
		#highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(1103,480))
		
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
		
		tween_position(Vector2(772,76))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("AS WE ARE SEEING A LOT OF BULLS TODAY, LET'S GIVE `TRADE' A TRY.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.button_controls)
		highlight_node(mainscreen.all_skills_box)
		
		set_arrow_pos(Vector2(1048,476))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.buy_queued_button.disabled = false
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true
		
		


	elif mainscreen.tuto_current_step == 12:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		tween_position(Vector2(200,76))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("NOW WATCH HOW THESE NUMBERS MOVE, AS YOU MAKE YOUR PURCHASE...")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.button_controls)
		highlight_node(mainscreen.all_skills_box)
		highlight_node(mainscreen.cash_title)
		highlight_node(mainscreen.asset_vars)
		
		#highlight_node(mainscreen.token_text)	
		
		set_arrow_pos(Vector2(1104,313))
		set_arrow_pos2(Vector2(538,314))
		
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
		mainscreen.tuto_body.visible = true
		mainscreen.tuto_next.visible = true
		
		arrow_2.visible = false
		arrow.visible = false
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("CLICKING 'TRADE' WILL BUY AS MANY SHARES AS YOU CAN AFFORD WITH YOUR BALANCE.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.button_controls)
		highlight_node(mainscreen.all_skills_box)
		highlight_node(mainscreen.cash_title)
		highlight_node(mainscreen.asset_vars)
		
		#set_arrow_pos(Vector2(808,435))
		
		resize_tuto_text()
		
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
		


	elif mainscreen.tuto_current_step == 14:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		tween_position()
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("AFTERWARDS, YOUR CARDS WILL TRIGGER ONE BY ONE, AFFECTING THE PRICE. LET'S SEE THEM GO!")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.button_controls)
		highlight_node(mainscreen.all_skills_box)
		highlight_node(mainscreen.cash_title)
		highlight_node(mainscreen.asset_vars)
		highlight_node(mainscreen.stock_list)
		
		arrow.visible = false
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
		
	
		
		
	elif mainscreen.tuto_current_step == 15:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		tween_position(Vector2(772,76))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("ONCE THE CARDS FINISH TRIGGERING, ALL YOUR SHARES WILL BE SOLD AT A NEW PRICE. LOOK!")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.button_controls)
		highlight_node(mainscreen.all_skills_box)
		highlight_node(mainscreen.cash_title)
		highlight_node(mainscreen.asset_vars)
		highlight_node(mainscreen.stock_list)
		#highlight_node(mainscreen.all_skills_box)
		
		#mainscreen.buy_queued_button.disabled = false
		#mainscreen.skip_round_button.disabled = true
		
		#set_arrow_pos(Vector2(1050,480))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_body.visible = true
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
	
	
	elif mainscreen.tuto_current_step == 16:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		mainscreen.tuto_desc_text.text = ""
		arrow.visible = false
		
		tween_position()
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("SPLENDID!\nHONEST PAY, FOR HONEST WORK.\nYOU MADE [color=gold]$60[/color], JUST LIKE THAT.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.cash_title)
		#highlight_node(mainscreen.token_text)
		#highlight_node(mainscreen.day_end_holder)
		
		
		#set_arrow_pos(Vector2(1053,600))
		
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
		
		tween_position()
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("OK, NOW LET'S HEAD OVER TO THE AFTERMARKET.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		#highlight_node(mainscreen.next_button)
		#mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		#set_arrow_pos(Vector2(1102,490))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
		
	
	elif mainscreen.tuto_current_step == 18:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow.visible = false
		
		tween_position(Vector2(876,64))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WHEN EACH DAY IS OVER, YOU'LL GET TO CHOOSE TWO NEW CARDS TO ADD TO YOUR DECK.")
		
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
		
	elif mainscreen.tuto_current_step == 18.1:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow.visible = false
		
#		tween_position(Vector2(876,64))
#		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("GREEN CARDS WILL HELP YOU RAISE THE PRICE; RED CARDS WILL HELP YOU CRASH IT.")
		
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
		
	elif mainscreen.tuto_current_step == 18.2:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow.visible = false
		
#		tween_position(Vector2(876,64))
#		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WE'LL GET TO IT LATER, BUT THE ABILITY TO CRASH THE MARKET IS JUST AS IMPORTANT TO BECOMING A SUCCESSFUL INSIDER.")
		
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
		mainscreen.tuto_desc_text.text = tr("SELECT ONE RED CARD, AND ONE GREEN CARD.\nTHEN, PRESS CONFIRM TO CONTINUE.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		
		#mainscreen.end_day_shop.confirm_button.disabled = false
		
		#highlight_node(mainscreen.all_skills_box)
		
		#arrow.visible = false
		set_arrow_pos(Vector2(852,175))
		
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
		
		tut_mouse_blocker.visible = true
		#mainscreen.end_day_shop.real_shop_reroll_button.disabled = true
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("NEXT, WE HAVE THE SHOP.")
		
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
		mainscreen.tuto_desc_text.text = tr("HERE, YOU CAN BUY UPGRADES USING TOKENS.")
		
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
		mainscreen.tuto_desc_text.text = tr("PILLS OVER HERE ARE SINGLE USE...")
		
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		
		#mainscreen.end_day_shop.buy_perk_button.disabled = false
		#mainscreen.end_day_shop.buy_perk_button.modulate = Color(1, 1, 1, 1)
		
		
		#highlight_node(mainscreen.all_skills_box)
		
		#arrow.visible = false
		#arrow_texture.rotation_degrees = -90
		set_arrow_pos(Vector2(360,118))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		mainscreen.end_day_shop.perk_button.disabled = true
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	elif mainscreen.tuto_current_step == 22.1:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("AND PERKS HERE, LAST FOREVER.")
		mainscreen.tuto_desc_text.text += tr("\nTHERE'S NO LIMIT TO HOW MANY PERKS YOU CAN OWN.")
	
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.day_end_holder)
		
		#mainscreen.end_day_shop.buy_perk_button.disabled = false
		#mainscreen.end_day_shop.buy_perk_button.modulate = Color(1, 1, 1, 1)
		
		
		#highlight_node(mainscreen.all_skills_box)
		
		#arrow.visible = false
		#arrow_texture.rotation_degrees = -90
		set_arrow_pos(Vector2(730,118))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		mainscreen.end_day_shop.perk_button.disabled = true
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true
	
	elif mainscreen.tuto_current_step == 23:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		tween_position()
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("I'LL GIVE YOU A FEW TOKENS, SO YOU CAN GET A FEEL FOR THINGS.\nWHEN YOU ARE READY, HEAD ON OVER TO THE NEXT DAY.")
		
		mainscreen.tokens = 15
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.token_text)
		#highlight_node(mainscreen.start_day_button)
		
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
		
		mainscreen.tuto_next.visible = true
	
	
	
	elif mainscreen.tuto_current_step == 24:
		mainscreen.tuto_desc_text.text = ""
		await get_tree().create_timer(0.5).timeout
		self.visible = true
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		#tween_position(Vector2(464,104))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WELCOME TO YET ANOTHER WONDERFUL DAY!")
		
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
		#arrow_texture.rotation_degrees = 90
		#arrow.visible = false
		
		#tween_position(Vector2(464,104))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("SOMETHING SEEMS A BIT DIFFERENT TODAY, DOESN'T IT? THOSE CARDS ARE [color=gold][shake]SHINY!")
		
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
		#arrow_texture.rotation_degrees = 90
		#arrow.visible = false
		
		#tween_position(Vector2(464,104))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WHEN FIVE OR MORE CARDS WITH THE SAME TYPES CONNECT, THEY FORM A COMBO.")
		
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
		
	elif mainscreen.tuto_current_step == 26.1:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		#arrow_texture.rotation_degrees = 90
		#arrow.visible = false
		
		#tween_position(Vector2(464,104))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("CAREFUL, I'M NOT TALKING ABOUT COLORS.\nI'M TALKING ABOUT TYPES, AS IN BULLS, BEARS, OR INVESTORS!")
		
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
		#arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		#tween_position(Vector2(464,104))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("ALL CARDS IN A COMBO WILL TRIGGER TWICE, AND GIVE YOU +2 TOKENS AS A BONUS.")
		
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
		
		#tween_position(Vector2(464,104))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("USE THESE COMBOS TO YOUR ADVANTAGE!\nMARKET IS ALL ABOUT RIDING THAT MOMENTUM.")
		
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
		#arrow_texture.rotation_degrees = 90
		#arrow.visible = false
		
		#tween_position(Vector2(745,121))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("NOW, BEFORE YOU CLICK THAT TRADE BUTTON, I'D ADVISE YOU TO PUSH THIS COMBO EVEN FURTHER.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.card_modes)
		
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = false
		
		mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		#arrow.visible = false
		#set_arrow_pos(Vector2(1162,480))
		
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
		#arrow_texture.rotation_degrees = 90
		tut_mouse_blocker.visible = true
		arrow.visible = false
		mainscreen.tuto_desc_text.text = ""
		tween_position(Vector2(745,121))
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("YOU CAN MOVE OR DISCARD CARDS IN YOUR HAND BY USING TOKENS.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		highlight_node(mainscreen.token_text)
		highlight_node(mainscreen.card_modes)
		#highlight_node(mainscreen.day_end_holder)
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
		tut_mouse_blocker.visible = false
		
		#arrow_texture.rotation_degrees = 90
		#arrow.visible = false
		
		#tween_position(Vector2(464,104))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("FIRST ACTION EACH DAY IS FREE.\n[color=gold]MOVE[/color] THE HIGHLIGHTED CARDS TO EXTEND THE COMBO.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		
		highlight_node(mainscreen.token_text)
		highlight_node(mainscreen.card_modes)
		
		mainscreen.recursive_update_button_focus(mainscreen.all_skills_box, 0)
		
		for x in mainscreen.queued_skills.get_children():
			x.disabled = true
			x.modulate = Color(0.5,0.5,0.5,1)
			
			if x.get_index() == 5 or x.get_index() == 7:
				if mainscreen.is_controller == true:
					x.focus_mode = 2
					
				x.disabled = false
				x.modulate = Color(1,1,1,1)
			
		mainscreen.remove_mode_button.disabled = true
		
		#highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.button_controls)
		
		#mainscreen.buy_queued_button.disabled = true
		#mainscreen.skip_round_button.disabled = false
		
		#mainscreen.next_button.disabled = false
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		arrow.visible = false
		set_arrow_pos(Vector2(710,420))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		#mainscreen.tuto_next.visible = true		
	
	
	
	elif mainscreen.tuto_current_step == 32:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		#arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		tween_position()
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WONDERFUL!\nNOW, CLICK TRADE WHEN YOU ARE READY, AND GO THROUGH THE REST OF THE DAY ALONE.\nI'LL COME SEE YOU TOMORROW.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		mainscreen.hand_mode_norm = true
		unhighlight_nodes()
		highlight_node(mainscreen.buy_queued_button)
		#highlight_node(mainscreen.buy_queued_button)
		#highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.button_controls)
		#highlight_node(mainscreen.next_button)
		mainscreen.enable_all_skill()
		mainscreen.remove_mode_button.disabled = false
		
		for x in mainscreen.queued_skills.get_children():
			x.modulate = Color(1,1,1,1)

		
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = true
		
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		#set_arrow_pos(Vector2(1048,476))
		
		resize_tuto_text()
		
		mainscreen.tuto_desc_text.visible_ratio = 0
		
		#DISPLAY TEXT
		mainscreen.new_message.play()
		var desc_tween = mainscreen.tuto_desc_text.create_tween()
		desc_tween.tween_property(mainscreen.tuto_desc_text, "visible_ratio", 1, 0.4).from(0.0)
		
		await get_tree().create_timer(0.4).timeout
		mainscreen.new_message.stop()
		
		mainscreen.tuto_next.visible = true		
		
	elif mainscreen.tuto_current_step == 32.1:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		#arrow_texture.rotation_degrees = 90
		arrow.visible = false
		
		tween_position()
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("JUST REMEMBER NOT TO OVERSPEND YOUR TOKENS LATER IN THE SHOP.\nYOU’LL ALWAYS WANT TO SAVE A FEW FOR NEXT DAY'S '[color=gold]MOVES[/color]' AND 'DISCARDS'.\n\nPLAN AHEAD!")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		mainscreen.hand_mode_norm = true
		unhighlight_nodes()
		highlight_node(mainscreen.buy_queued_button)
		#highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.button_controls)
		#highlight_node(mainscreen.next_button)
		mainscreen.enable_all_skill()
		mainscreen.remove_mode_button.disabled = false
		
		for x in mainscreen.queued_skills.get_children():
			x.modulate = Color(1,1,1,1)

		
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = true
		
		#mainscreen.next_button_shine.visible = true
		
		#highlight_node(mainscreen.all_skills_box)
		
		#set_arrow_pos(Vector2(1048,476))
		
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
		arrow.visible = false
		mainscreen.tuto_desc_text.text = ""
		#tween_position(Vector2(464,104))
		#await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("YOU SEEM TO BEING DOING WELL SO FAR.")
		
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
		mainscreen.tuto_desc_text.text = tr("BUT WAIT, YOUR CARDS SEEM TO BE ON THE [color=firebrick]BEARISH[/color] SIDE TODAY.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)

		
		
		
	
		#arrow.visible = false
		#set_arrow_pos(Vector2(318,480))
		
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
		arrow.visible = false
		#set_arrow_pos(Vector2(228,67))

		mainscreen.tuto_desc_text.text = ""
		
#		if mainscreen.balance < mainscreen.week_due_debt:
#			mainscreen.tuto_desc_text.text = tr("WELL, THAT'S NOTHING TO WORRY ABOUT! WE STILL HAVE A FEW MORE DAYS TO GO THIS WEEK, AND THE TARGET SEEMS WITHIN REACH.")
#		else:
#			mainscreen.tuto_desc_text.text = tr("WELL, THAT'S NOTHING TO WORRY ABOUT! WE STILL HAVE A FEW MORE DAYS TO GO THIS WEEK, AND YOU'VE ALREADY REACHED THE TARGET!")
#
		mainscreen.tuto_desc_text.text = tr("WELL, HOW CONVENIENT!\nTHIS GIVES US A PERFECT OPPORTUNITY TO LET THE RED CARDS SHINE WHILE WE COLLECT EXTRA TOKENS AND SKIP THE DAY!")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		highlight_node(mainscreen.trade_asset)
		
		
		
	
		#arrow.visible = false
		set_arrow_pos(Vector2(1159,492))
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
	
	elif mainscreen.tuto_current_step == 36:
		
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("THIS IS THE PERFECT OPPORTUNITY TO LAY BACK, AND `SKIP' TRADING.")
		mainscreen.tuto_desc_text.text = tr("YOUR BALANCE RESETS EVERY WEEK TO $1,000, BUT WE DON'T GET ANYTHING FOR EXCEEDING THE TARGET.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		highlight_node(mainscreen.trade_asset)
		#highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.button_controls)
		
		
		mainscreen.buy_queued_button.disabled = true
		mainscreen.skip_round_button.disabled = true
	
		arrow.visible = false
		#set_arrow_pos(Vector2(1159,492))
		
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
		#mainscreen.tuto_desc_text.text = tr("YOUR BALANCE RESETS TO $1000 AT THE END OF EVERY WEEK, MEANING YOU DON'T NEED TO TRADE EVERY DAY.")
		
		mainscreen.tuto_desc_text.text = tr("SO, IDEALLY, YOU WANT TO DO THE BARE MINIMUM TO HIT THE TARGET AND SPEND THE OTHER DAYS SKIPPING AND CRASHING THE MARKET.")
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.all_skills_box)
		highlight_node(mainscreen.trade_asset)
		
		
		#mainscreen.next_button.disabled = false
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

	
	elif mainscreen.tuto_current_step == 37.1:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		#mainscreen.tuto_desc_text.text = tr("YOUR BALANCE RESETS TO $1000 AT THE END OF EVERY WEEK, MEANING YOU DON'T NEED TO TRADE EVERY DAY.")
		
		mainscreen.tuto_desc_text.text = tr("WHEN YOU ARE READY, PRESS SKIP AND WITNESS THE PRICE DROP.")
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.skip_round_button)
		#highlight_node(mainscreen.trade_asset)
		
		
		#mainscreen.next_button.disabled = false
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

	elif mainscreen.tuto_current_step == 37.2:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		
		
		
		mainscreen.tuto_desc_text.text = ""
		#mainscreen.tuto_desc_text.text = tr("MY ADVICE IS TO SKIP WHENEVER YOU CAN. DOING SO WILL EVEN GIVE YOU 10 EXTRA TOKENS.")
		mainscreen.tuto_desc_text.text = tr("THAT WAS A CLEAN PRICE CORRECTION!\n\nNOW, YOU MAY STILL BE WONDERING THOUGH... WHY SHOULD ONE CRASH THE MARKET WHEN YOU SKIP?")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		#highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.token_text)
		highlight_node(mainscreen.price_var)
		highlight_node(mainscreen.cash_title)
		
	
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
		#mainscreen.tuto_desc_text.text = tr("MY ADVICE IS TO SKIP WHENEVER YOU CAN. DOING SO WILL EVEN GIVE YOU 10 EXTRA TOKENS.")
		mainscreen.tuto_desc_text.text = tr("AND I'LL TELL YOU - IT'S BECAUSE IF THE PRICE GOES HIGHER THAN YOUR BALANCE, YOU WON'T BE ABLE TO BUY ANY STOCKS!")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		#highlight_node(mainscreen.all_skills_box)
		#highlight_node(mainscreen.token_text)
		highlight_node(mainscreen.price_var)
		highlight_node(mainscreen.cash_title)
		
	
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
		
		tween_position()
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		#mainscreen.tuto_desc_text.text = tr("AS A TIP... IT'S BETTER TO LOWER THE PRICE WHEN YOU'RE SKIPPING.")
		mainscreen.tuto_desc_text.text = tr("SINCE OUR BALANCE RESETS TO $1,000 EVERY WEEK, YOU’D GENERALLY WANT TO KEEP THE PRICE BELOW $1,000.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		#highlight_node(mainscreen.all_skills_box)

		highlight_node(mainscreen.price_var)
		highlight_node(mainscreen.cash_title)
		
	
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
		
		tween_position(Vector2(772,120))
		await tween_position_finished
		

		mainscreen.tuto_desc_text.text = ""
		#mainscreen.tuto_desc_text.text = tr("THERE ONCE WAS AN INTERN THAT WENT NUTS AND MADE THE STOCK MORE EXPENSIVE THAN THEY COULD AFFORD!\nYOU DON'T WANT TO BE IN THAT POSITION, DO YOU?")
		mainscreen.tuto_desc_text.text = tr("IF THIS SOUNDS CONFUSING RIGHT NOW, JUST REMEMBER THIS:\nCRASH THE PRICE AS HARD AS YOU CAN WHEN YOU SKIP, AND RAISE THE PRICE AS MUCH AS YOU CAN WHEN YOU TRADE.")
		
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.price_var)
		#highlight_node(mainscreen.cash_title)
		#highlight_node(mainscreen.asset_vars)
		#highlight_node(mainscreen.cash_title)

		
		
	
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
		
		#tween_position(Vector2(466,220))
		
		mainscreen.tuto_desc_text.text = ""
		#mainscreen.tuto_desc_text.text = tr("REMEMBER, YOUR BALANCE RESETS EVERY WEEK, BUT THE PRICE DOESN'T.")
		mainscreen.tuto_desc_text.text = tr("VOLATILITY IS OUR BEST FRIEND.\nJUICY RED CARDS CAN BE AS USEFUL AS JUICY GREEN CARDS.")
		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		highlight_node(mainscreen.stock_list)
		#highlight_node(mainscreen.price_var)
		#highlight_node(mainscreen.cash_title)

	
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
		
		#tween_position(Vector2(466,220))
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("DON'T WORRY IF THIS SOUNDS CONFUSING AT THE MOMENT.\nALL WILL MAKE SENSE IN TIME.")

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
		
		tween_position()
		await tween_position_finished
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("WELL THEN, THAT'S ALL I HAD TO SAY FOR NOW.\nI'LL LEAVE THE REST FOR YOU TO FIGURE OUT ON YOUR OWN.")

		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		#highlight_node(mainscreen.price_var)
		
		
	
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
	
	
	elif mainscreen.tuto_current_step == 440:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		
		#tween_position(Vector2(466,220))
		
		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("THANKS FOR HEARING ME OUT.")

		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
		
		unhighlight_nodes()
		#highlight_node(mainscreen.price_var)
		
		
	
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
	
	elif mainscreen.tuto_current_step == 44:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		

		mainscreen.tuto_desc_text.text = ""
		mainscreen.tuto_desc_text.text = tr("PLEASE TRY NOT TO GET FIRED.\nI WISH YOU THE BEST OF LUCK!")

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
		
		mainscreen.buy_queued_button.disabled = false
		mainscreen.skip_round_button.disabled = false
	
	
	elif mainscreen.tuto_current_step == 45:
		#SETUP TEXT + HIGHLIGHTS
		#mainscreen.tuto_desc_text.visible_ratio = 0
		mainscreen.tutorial_enabled = false
		
		mainscreen.next_month_good.play()
		if mainscreen.enable_flash == true:
			mainscreen.ap.play("shop_trigger_off")
		else:
			mainscreen.ap.play("shop_trigger_off_noflash")
		
		unhighlight_nodes()
		
		if OS.has_feature("DEMO"):
			mainscreen.set_achievement("ACH_TUTOEND")
		else:
			mainscreen.set_achievement("ACH_TUTO")
		self.visible = false
		
		await get_tree().create_timer(0.5).timeout
		mainscreen._on_reroll_hand()
		
		if mainscreen.is_controller == true:
			mainscreen.toggle_controller()
		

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

#
#func trigger_alt_start_1():
#	if mainscreen.alt_start_1_current_step == 1:
#
#		tween_position()
#
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("WE MEET AGAIN, INTERN!")
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
#
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#
#		mainscreen.tuto_next.visible = false
#		#arrow.visible = false
#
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
#	elif mainscreen.alt_start_1_current_step == 2:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("OR PERHAPS, I SHOULDN'T BE CALLING YOU THAT ANYMORE.")
#		mainscreen.tuto_desc_text.text += tr("\nYOU ARE NOW FULLY ONE OF US, AFTER ALL.")
#
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 3:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("ANYHOW...\nI HAD A NEWS TO DELIVER.")
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 4:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("AS YOU'VE GAINED SOME EXPERIENCE NOW, THE TEAM EXPECTS A SLIGHT MORE FROM YOU.")
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 5:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("THIS MEANS HIGHER TARGET, AND LOWER TOKENS.")
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 6:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("BUT THAT'S NOT ALL!")
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 7:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("YOU SEE, A FEW OF OUR CLIENTS HAS TAKEN NOTICE OF YOUR RECENT SUCCESS.")
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 8:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("THEY'D LIKE TO GET TO KNOW YOU BETTER.")
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 9:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("YOU'LL BE STARTING WITH AN EXTRA CONNECTION FROM NOW ON.")
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#		mainscreen.load_day_end_shop()
#		mainscreen.shop_loaded = true
#
#		tween_position(Vector2(476,372))
#
#
#	elif mainscreen.alt_start_1_current_step == 10:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("NO NEED TO BE SHY.\nI'M SURE THIS WILL LEAD TO... GREAT OPPORTUNITIES.")
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 11:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("YOU KNOW, WE WON'T HAVE MUCH CARDS ON THE TABLE IF IT WEREN'T FOR THEM.")
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 12:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("...")
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 13:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.tuto_desc_text.text = ""
#		mainscreen.tuto_desc_text.text = tr("WELL, THAT'S ALL I HAD TO SAY FOR NOW.")
#		mainscreen.tuto_desc_text.text += tr("\n\nBE SAFE, TIL WE MEET AGAIN!")
#
#		mainscreen.tuto_desc_text.text = mainscreen.format_text(mainscreen.tuto_desc_text.text)
#
#		#unhighlight_nodes()
#
#		resize_tuto_text()
#
#		mainscreen.tuto_desc_text.visible_ratio = 0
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
#	elif mainscreen.alt_start_1_current_step == 14:
#		#SETUP TEXT + HIGHLIGHTS
#		#mainscreen.tuto_desc_text.visible_ratio = 0
#
#		mainscreen.next_month_good.play()
#		if mainscreen.enable_flash == true:
#			mainscreen.ap.play("shop_trigger_off")
#		else:
#			mainscreen.ap.play("shop_trigger_off_noflash")
#
#		unhighlight_nodes()
#
#		self.visible = false
#
#		mainscreen.alt_start_1_current_step = 0
#		mainscreen.start_day_button.disabled = true
#
#
