extends Button


class_name MyPassiveButton

@onready var skill_thumbnail = $SkillThumbnail


var mainscreen : main:
	set(value):
		mainscreen = value
		
		if mainscreen.is_controller == true:
			mainscreen.recursive_update_button_focus(self, 2)
			

var stack : float = 1

var alt_stack : float = 0

#RESETS ON 'RESET_ALL_FLAGS' CALL
var temp_stacks : float = 0

var sellprice

var applied_nodes : Array

@onready var traitsfx = $traitsfx
		

var temp_disabled = false

var to_be_deleted = false:
	set(value):
		to_be_deleted = value
		if value == true:
			skill_thumbnail.texture = load("res://Graphics/UI/remakeperkicons/emptyperk.png")

# NONE
# STABLE +30 SHARES
# RISK-TAKER 2X LEV
# MANIPULATOR +10% PRICE
# LOYAL +1 SLOT
# ECONOMIC +3 GOLD
# OBSESSIVE ALWAYS TRIGGER TWICE

var myindex :
	set(value):
		if value != null:
			myindex = int(value)
		else:
			myindex = value	
			
		
		if myindex == null:
			self.focus_mode = 0
			
		elif mainscreen != null:
			if mainscreen.is_controller == true:
				self.focus_mode = 2

#COUNTER FOR HOW MANY SAME PERKS WE HAVE
@onready var counter_text = $CounterText

var perk_count : float = 0:
	set(value):
		
		if value > perk_count:
			connect_signal()
			
		perk_count = value
		
		counter_text.text = "[right]x" + str(perk_count)
		
		if perk_count >= 100:
			counter_text.add_theme_font_size_override("normal_font_size", 12)
		else:
			counter_text.add_theme_font_size_override("normal_font_size", 16)
	
		if perk_count > 1:
			counter_text.visible = true
		else:
			counter_text.visible = false
		
		
		


func connect_signal():
	print("///ADDING PASSIVE: " +  str(myindex) + "myindex")
	var c = Callable(PassiveDic, "signal_passive_" + str(myindex))
	c.call(mainscreen, self)
	
	#mainscreen.connect("loan_repaid" , passive_func)

func disconnect_signal():
	print(str(myindex) + "myindex")
	var c = Callable(PassiveDic, "disconnect_passive_" + str(myindex))
	c.call(mainscreen, self)
	
	#mainscreen.connect("loan_repaid" , passive_func)

var queued_trigger = false

func reserve_passive():
	var c = Callable(PassiveDic, "reserve_passive_" + str(myindex))
	c.call(mainscreen, self)

func trigger_passive():
	var c = Callable(PassiveDic, "passive_item_" + str(myindex))
	c.call(mainscreen, self)


func alt_trigger_passive():

	var c = Callable(PassiveDic, "alt_trigger_" + str(myindex))
	c.call(mainscreen, self)

var queued_visual_trigger = 0


func _on_visual_trigger_timeout():
	if queued_visual_trigger > 0:
		queued_visual_trigger -= 1
		animation_player.stop()
		animation_player.play("bounce")
		mainscreen.click_audio.play()



@onready var visual_trigger = $VisualTrigger

@onready var no_skill_sfx = $NoSkillSFX
@onready var skill_shine = $SkillShine
@onready var animation_player = $AnimationPlayer


var triggerable = false

func setup_button():
	if myindex != null:
		skill_thumbnail.texture = PassiveDic.norm_items[str(myindex)]["thumbnail"]
		#remaining_trigger_time = ItemDic.norm_items[str(myindex)]["trigger_dur"]
		
		if sellprice == null:
			sellprice = PassiveDic.norm_items[str(myindex)]["sellprice"]
		
		
		stack = PassiveDic.norm_items[str(myindex)]["start_stack"]
		
		#triggerable = PassiveDic.norm_items[str(myindex)]["triggerable"]
		

@onready var passive_tooltip = $PassiveTooltip
@onready var tooltip_name = $PassiveTooltip/TooltipName
@onready var tooltip_desc = $PassiveTooltip/TooltipDesc
@onready var desc_tooltip_frame = $PassiveTooltip/TooltipTitleHolder/DescTooltipFrame
@onready var tooltip_trait = $PassiveTooltip/TooltipTrait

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
	

var tooltip_on_up = false

func _on_mouse_entered():
	if self.scale == Vector2(1,1):
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1.1,1.1), 0.1).from(Vector2(1,1))
		
		self.z_index = 1
		
		#skill_tooltip.visible = true
		
		grey_block.visible = false
		
		mouse_inside = true
		
		if myindex != null:
			passive_tooltip.visible = true
			
			
			tooltip_name.text = "[b]" + tr(str(PassiveDic.norm_items[str(myindex)]["name"]))
			
			if perk_count > 1:
				tooltip_name.text += " (x" + str(perk_count) + ")"

			
			
			var c = Callable(PassiveDic, "setup_desc_" + str(myindex))
			tooltip_desc.text = c.call(mainscreen, self)
			tooltip_desc.text = mainscreen.format_text(tooltip_desc.text)
			tooltip_desc.text = await mainscreen.wrap_text(tooltip_desc)
			
			if myindex > 10000 and myindex < 20000:
				desc_tooltip_frame.size.y = tooltip_desc.get_content_height() + 20
				passive_tooltip.size.y = desc_tooltip_frame.size.y + 60
				passive_tooltip.global_position.y = self.global_position.y - ((passive_tooltip.size.y * passive_tooltip.scale.y) + 5)
				passive_tooltip.global_position.x = self.global_position.x + 20 - ((passive_tooltip.size.x * passive_tooltip.scale.x)/2)

			else:
					
				desc_tooltip_frame.size.y = tooltip_desc.get_content_height() + 20
				passive_tooltip.size.y = desc_tooltip_frame.size.y + 60
				passive_tooltip.global_position.y = self.global_position.y 
				passive_tooltip.global_position.x = self.global_position.x - (passive_tooltip.size.x * passive_tooltip.scale.x)
			
			setup_text_ui()
			
		

func _on_mouse_exited():
	if interact_button.visible == false:
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
		
		self.z_index = 0
		
		passive_tooltip.visible = false
		
		grey_block.visible = true
	
	mouse_inside = false

var mouse_inside = false


@onready var grey_block = $GreyBlock
@onready var interact_button = $InteractButton
@onready var info_button = $InteractButton/InfoButton

func _input(event):
	if myindex != null:
#		if (event.is_action_pressed("right_click") or event.is_action_pressed("left_click")) and mouse_inside == true:
#			var x = load("res://EndReports/passive_info_popup.tscn")
#			var desc = x.instantiate()
#
#			desc.is_shop_popup = false
#
#			mainscreen.inven_info_holder.add_child(desc)
#
#
#			desc.mainscreen = self.mainscreen
#			desc.connected_button = self
#			desc.item_index = myindex

			
		if event.is_action_released("left_click"):
			pass
#			if mouse_inside == true:
#				interact_button.visible = true
#				passive_tooltip.visible = false
#
#			elif self.scale > Vector2(1,1):
#
#				var tween = self.create_tween()
#				tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
#
#				self.z_index = 0
#
#				grey_block.visible = true
#				interact_button.visible = false
#



func _on_info_button_pressed():
	var x = load("res://EndReports/passive_info_popup.tscn")
	var desc = x.instantiate()
	
	desc.is_shop_popup = false
	
	if mainscreen.inven_info_holder.get_child_count() > 0:
		mainscreen.inven_info_holder.get_child(0).queue_free()
	
	mainscreen.inven_info_holder.add_child(desc)
	
	mainscreen.inven_info_holder.add_child(desc)
	
	
	desc.mainscreen = self.mainscreen
	desc.connected_button = self
	desc.item_index = myindex
	
	interact_button.visible = false
	var tween = self.create_tween()
	tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
	
	self.z_index = 0
	
	grey_block.visible = true


func _on_sell_button_pressed():
	mainscreen.tokens += sellprice * mainscreen.sell_price_mult
	animation_player.process_mode = 0
	stack = 1
	if myindex != null:
		mainscreen.remove_passive(self)
		skill_shine.visible = false






@onready var effect_ui = $EffectUI
@onready var effect_text_vbox = $EffectUI/EffectTextVbox

@onready var effect_text = $EffectUI/EffectText

#var effect_tween 
func show_effect(text_color: Color, displayed_text: String):
	if mainscreen.card_popup == true:
#		if effect_tween == null:
#			effect_tween = self.create_tween()
#		else:
#			effect_tween.stop()

		#var target = effect_text
		
		var target = effect_text.duplicate()
		effect_text_vbox.add_child(target)
		
#		target.tween_self(text_color, displa)
#
#		var effect_tween = target.create_tween()
#		effect_tween.set_trans(Tween.TRANS_EXPO)
		
		target.modulate = Color(1,1,1,0)
		target.modulate = Color(1,1,1,1)
		
		target.add_theme_color_override("default_color", text_color)
		target.text = "[center]" + displayed_text
		
		target.custom_minimum_size.y = target.get_content_height()# + 2
		target.size.y = target.custom_minimum_size.y
		
		var move_dist = 0
		
		var ind = 0
		
		for x in effect_text_vbox.get_child_count():
			move_dist += effect_text_vbox.get_child(ind).size.y + 6
			ind += 1
			
		effect_text_vbox.size.y = 0
		effect_text_vbox.global_position.y = self.global_position.y - (move_dist)
		
#		effect_tween.tween_property(target, "modulate:a", 0, 3*Engine.time_scale).set_trans(Tween.TRANS_CIRC)
#		effect_tween.play()
#
#		await effect_tween.finished
#
#		if target != effect_text:
#			target.queue_free()
		await get_tree().create_timer(3*Engine.time_scale).timeout
		
		target.queue_free()
		
		move_dist = 0
		
		ind = 0
		
		await get_tree().create_timer(0.05).timeout
		
		for x in effect_text_vbox.get_child_count():
			move_dist += effect_text_vbox.get_child(ind).size.y + 6
			ind += 1
			
		effect_text_vbox.size.y = 0

		effect_text_vbox.global_position.y = self.global_position.y - (move_dist)
		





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
	
	
@onready var tooltip_name_tag = $PassiveTooltip/TooltipNameTag
@onready var tooltip_desc_tag = $PassiveTooltip/TooltipDescTag
	
func setup_text_ui():
	adjust_font_size(tooltip_name_tag, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag, 16, 8, 59)
	adjust_font_size(tooltip_name, 20, 8, 14)


func _on_focus_entered():
	_on_mouse_entered()
	
	var par = get_parent()
	var ind = get_index()
	
	if par.get_child(ind + 1) != null:
		focus_neighbor_right = par.get_child(ind + 1).get_path()
	else:
		focus_neighbor_right = NodePath("")
		
	if ind != 0:
		focus_neighbor_left = par.get_child(ind - 1).get_path()
	else:
		focus_neighbor_left = NodePath("")
		

func _on_focus_exited():
	_on_mouse_exited()
